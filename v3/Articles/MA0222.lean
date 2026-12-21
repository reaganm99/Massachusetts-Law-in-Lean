import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 950 CMR 104.12 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art16997p0 : Array Rule := #[
  -- (1) Two or more corporations organized under the General Laws of the Commonwealth may consolidate to form a new corporation or merge into a single corporation which may be any one of the constituent corporations pursuant to M.G.L. c. 156B, § 78.
  ⟨.permission, "Two or more corporations organized under the General Laws of the Commonwealth", .yes, .no, "consolidate to form a new corporation or merge into a single corporation which may be any one of the constituent corporations pursuant to M.G.L. c. 156B, § 78", [], (.fact "consolidate to form a new corporation or merge into a single corporation which may be any one of the constituent corporations pursuant to M.G.L. c. 156B, § 78"), .review, 302025⟩,
  -- The Articles of Consolidation or Merger shall set forth:
  ⟨.duty, "The Articles of Consolidation or Merger", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302026⟩,
  -- (a) the due adoption of an agreement of consolidation or merger in accordance with M.G.L. c. 156 B, §§ 78(b) and (c);
  ⟨.statement, "", .yes, .no, "(a) the due adoption of an agreement of consolidation or merger in accordance with M.G.L. c. 156 B, §§ 78(b) and (c);", [], (.fact "(a) the due adoption of an agreement of consolidation or merger in accordance with M.G.L. c. 156 B, §§ 78(b) and (c);"), .nonoperative, 302027⟩,
  -- (b) the exact names of the constituent corporations and the exact name of the resulting or surviving corporation;
  ⟨.statement, "", .yes, .no, "(b) the exact names of the constituent corporations and the exact name of the resulting or surviving corporation;", [], (.fact "(b) the exact names of the constituent corporations and the exact name of the resulting or surviving corporation;"), .nonoperative, 302028⟩,
  -- (c) the effective date of the consolidation or merger which may be the date of filing the articles of consolidation or merger with the Division or any specified date not more than 30 days after the day of filing;
  ⟨.permission, "the effective date of the consolidation or merger", (.fact "which"), .no, "be the date of filing the articles of consolidation or merger with the Division or any specified date not more than 30 days after the day of filing", [⟨"not more than 30 days",.le,30,1,"day"⟩], (.fact "be the date of filing the articles of consolidation or merger with the Division or any specified date not more than 30 days after the day of filing"), .review, 302029⟩,
  -- (d) that the resulting or surviving corporation will furnish a copy of the agreement of consolidation or merger to any of its stockholders or to any person who was a stockholder of any constituent corporation upon request and without charge;
  ⟨.procedure, "that the resulting or surviving corporation", (.fact "upon request and without charge"), .no, "furnish a copy of the agreement of consolidation or merger to any of its stockholders or to any person who was a stockholder of any constituent corporation", [], (.fact "furnish a copy of the agreement of consolidation or merger to any of its stockholders or to any person who was a stockholder of any constituent corporation"), .review, 302030⟩,
  -- (e) in the case of a merger, any amendments to the articles of organization of the surviving corporation;
  ⟨.statement, "", .yes, .no, "(e) in the case of a merger, any amendments to the articles of organization of the surviving corporation;", [], (.fact "(e) in the case of a merger, any amendments to the articles of organization of the surviving corporation;"), .nonoperative, 302031⟩,
  -- and (f) in the case of a consolidation 1. the purposes of the resulting corporation;
  ⟨.statement, "", .yes, .no, "and (f) in the case of a consolidation 1. the purposes of the resulting corporation;", [], (.fact "and (f) in the case of a consolidation 1. the purposes of the resulting corporation;"), .nonoperative, 302032⟩,
  -- 2. the total number of shares and the par value, if any, of each class of stock which the corporation is authorized to issue;
  ⟨.permission, "2. the total number of shares and the par value, of each class of stock", (.both (.fact "if any") (.fact "which the corporation")), .no, "issue", [], (.fact "issue"), .review, 302033⟩,
  -- 3. if more than one class of stock is to be authorized, a description of each class with the preferences, voting powers, qualifications, special or relative rights or privileges as to each class and any series thereof then established;
  ⟨.statement, "", .yes, .no, "3. if more than one class of stock is to be authorized, a description of each class with the preferences, voting powers, qualifications, special or relative rights or privileges as to each class and any series thereof then established;", [], (.fact "3. if more than one class of stock is to be authorized, a description of each class with the preferences, voting powers, qualifications, special or relative rights or privileges as to each class and any series thereof then established;"), .nonoperative, 302034⟩,
  -- 4. such other provisions as may have been included in the Articles of Organization pursuant to M.G.L. c. 156B, § 13 and are contained in the agreement of consolidation.
  ⟨.permission, "4. such other provisions as", .yes, .no, "have been included in the Articles of Organization pursuant to M.G.L. c. 156B, § 13 and are contained in the agreement of consolidation", [], (.fact "have been included in the Articles of Organization pursuant to M.G.L. c. 156B, § 13 and are contained in the agreement of consolidation"), .review, 302035⟩,
  -- In addition, the articles of consolidation or merger will contain the following information which shall not for any purpose be treated as a permanent part of the articles of organization of the resulting or surviving corporation:
  ⟨.ban, "In addition, the articles of consolidation or merger will contain the following information", (.fact "which"), .no, "for any purpose be treated as a permanent part of the articles of organization of the resulting or surviving corporation", [], (.fact "for any purpose be treated as a permanent part of the articles of organization of the resulting or surviving corporation"), .review, 302036⟩,
  -- (g) the street address of the principal office of the resulting or surviving corporation in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(g) the street address of the principal office of the resulting or surviving corporation in the Commonwealth;", [], (.fact "(g) the street address of the principal office of the resulting or surviving corporation in the Commonwealth;"), .nonoperative, 302037⟩,
  -- (h) the name, residence, and post office address of each of the directors and president, treasurer, and clerk of the resulting or surviving corporation;
  ⟨.statement, "", .yes, .no, "(h) the name, residence, and post office address of each of the directors and president, treasurer, and clerk of the resulting or surviving corporation;", [], (.fact "(h) the name, residence, and post office address of each of the directors and president, treasurer, and clerk of the resulting or surviving corporation;"), .nonoperative, 302038⟩,
  -- (i) the fiscal year of the resulting or surviving corporation.
  ⟨.statement, "", .yes, .no, "(i) the fiscal year of the resulting or surviving corporation.", [], (.fact "(i) the fiscal year of the resulting or surviving corporation."), .nonoperative, 302039⟩,
  -- (2) The Articles of Consolidation or Merger shall be signed by the president or a vice president or the clerk or assistant clerk of each constituent corporation.
  ⟨.duty, "The Articles of Consolidation or Merger", .yes, .no, "be signed by the president or a vice president or the clerk or assistant clerk of each constituent corporation", [], (.fact "be signed by the president or a vice president or the clerk or assistant clerk of each constituent corporation"), .review, 302040⟩
]
def art16997 : Article := ⟨16997,"950 CMR 104.12",art16997p0⟩

-- 950 CMR 104.13 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art16998p0 : Array Rule := #[
  -- Under the terms of M.G.L. c. 156B, § 79, one or more corporations organized under the General Laws of the Commonwealth may consolidate or merge with one or more corporations organized under the laws of any other state or states of the United States, if the laws of such other state or states permit.
  ⟨.permission, "Under the terms of M.G.L. c. 156B, § 79, one or more corporations organized under the General Laws of the Commonwealth", (.fact "if the laws of such other state or states permit"), .no, "consolidate or merge with one or more corporations organized under the laws of any other state or states of the United States", [], (.fact "consolidate or merge with one or more corporations organized under the laws of any other state or states of the United States"), .review, 302041⟩,
  -- The constituent corporations may consolidate to form a new corporation, which may be a corporation of the state under the laws of which any one of the constituent corporations is organized, or they may merge into a single corporation which may be any one of the constituent corporations.
  ⟨.permission, "The constituent corporations", .yes, .no, "consolidate to form a new corporation, which may be a corporation of the state under the laws of which any one of the constituent corporations is organized, or they may merge into a single corporation which may be any one of the constituent corporations", [], (.fact "consolidate to form a new corporation, which may be a corporation of the state under the laws of which any one of the constituent corporations is organized, or they may merge into a single corporation which may be any one of the constituent corporations"), .review, 302042⟩,
  -- If a foreign corporation is the resulting or surviving corporation after the consolidation or merger then the Agreement of Consolidation of Merger shall comply with the applicable provisions of the laws of such other state.
  ⟨.duty, "", (.fact "If a foreign corporation is the resulting or surviving corporation after the consolidation or merger then the Agreement of Consolidation of Merger"), .no, "comply with the applicable provisions of the laws of such other state", [], (.fact "comply with the applicable provisions of the laws of such other state"), .review, 302043⟩,
  -- Under the terms of M.G.L. c. 156B, § 79, such a resulting or surviving foreign corporation shall assume the legal liabilities of the constituent corporations and shall agree to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process.
  ⟨.duty, "Under the terms of M.G.L. c. 156B, § 79, such a resulting or surviving foreign corporation", .yes, .no, "assume the legal liabilities of the constituent corporations and shall agree to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process", [], (.both (.fact "assume the legal liabilities of the constituent corporations") (.fact "agree to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process")), .review, 302044⟩,
  -- If a corporation organized under the General Laws of the Commonwealth is the resulting or surviving corporation then all the substantive and filing requirements relative to the Agreement of Consolidation or Merger must be in compliance with M.G.L. c. 156B, § 78, and 950 CMR 104.12.
  ⟨.duty, "", (.fact "If a corporation organized under the General Laws of the Commonwealth is the resulting or surviving corporation then all the substantive and filing requirements relative to the Agreement of Consolidation or Merger"), .no, "be in compliance with M.G.L. c. 156B, § 78, and 950 CMR 104.12", [], (.fact "be in compliance with M.G.L. c. 156B, § 78, and 950 CMR 104.12"), .review, 302045⟩
]
def art16998 : Article := ⟨16998,"950 CMR 104.13",art16998p0⟩

-- 950 CMR 104.14 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art16999p0 : Array Rule := #[
  -- Pursuant to M.G.L. c. 156B, § 82, a parent corporation may merge a subsidiary corporation or corporations into itself by vote of its directors if the parent corporation owns at least 90% of the outstanding shares of each class of stock of the subsidiary corporation(s).
  ⟨.permission, "Pursuant to M.G.L. c. 156B, § 82, a parent corporation", (.fact "if the parent corporation owns at least 90% of the outstanding shares of each class of stock of the subsidiary corporation(s)"), .no, "merge a subsidiary corporation or corporations into itself by vote of its directors", [], (.fact "merge a subsidiary corporation or corporations into itself by vote of its directors"), .review, 302046⟩,
  -- The parent corporation may be organized under the laws of the Commonwealth or under the laws of any other state of the United States if such other laws permit.
  ⟨.permission, "The parent corporation", (.fact "if such other laws permit"), .no, "be organized under the laws of the Commonwealth or under the laws of any other state of the United States", [], (.fact "be organized under the laws of the Commonwealth or under the laws of any other state of the United States"), .review, 302047⟩,
  -- Articles of Merger shall be submitted to the Division and shall include the vote of the directors of the parent corporation and clearly state the effective date of the merger.
  ⟨.duty, "Articles of Merger", .yes, .no, "be submitted to the Division and shall include the vote of the directors of the parent corporation and clearly state the effective date of the merger", [], (.both (.fact "be submitted to the Division") (.fact "include the vote of the directors of the parent corporation and clearly state the effective date of the merger")), .review, 302048⟩,
  -- If the parent corporation is organized under the laws of another state then the Articles of Merger shall also include an agreement by such corporation to assume the legal liabilities of any corporation organized under the General Laws of the Commonwealth with which it has merged, and to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process.
  ⟨.duty, "", (.fact "If the parent corporation is organized under the laws of another state then the Articles of Merger"), .no, "also include an agreement by such corporation to assume the legal liabilities of any corporation organized under the General Laws of the Commonwealth with which it has merged, and to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process", [], (.fact "also include an agreement by such corporation to assume the legal liabilities of any corporation organized under the General Laws of the Commonwealth with which it has merged, and to comply with the provisions of M.G.L. c. 181 most notably in respect to service of process"), .review, 302049⟩,
  -- The Articles of Merger shall be signed under penalties of perjury by the president or a vice president and the clerk or an assistant clerk of the parent corporation or in the case of a parent corporation organized under the laws of another state by officers having corresponding powers and duties pursuant to M.G.L. c. 156B, § 82(b).
  ⟨.duty, "The Articles of Merger", .yes, .no, "be signed under penalties of perjury by the president or a vice president and the clerk or an assistant clerk of the parent corporation or in the case of a parent corporation organized under the laws of another state by officers having corresponding powers and duties pursuant to M.G.L. c. 156B, § 82(b)", [], (.fact "be signed under penalties of perjury by the president or a vice president and the clerk or an assistant clerk of the parent corporation or in the case of a parent corporation organized under the laws of another state by officers having corresponding powers and duties pursuant to M.G.L. c. 156B, § 82(b)"), .review, 302050⟩,
  -- A parent corporation may not be merged into a subsidiary corporation under M.G.L. c. 156B, § 82.
  ⟨.ban, "A parent corporation", .yes, .no, "be merged into a subsidiary corporation under M.G.L. c. 156B, § 82", [], (.fact "be merged into a subsidiary corporation under M.G.L. c. 156B, § 82"), .review, 302051⟩,
  -- This so-called "downstream merger" must be effected in accordance with the provisions of M.G.L. c. 156B, §§ 78 or 79.
  ⟨.duty, "This so-called \"downstream merger\"", .yes, .no, "be effected in accordance with the provisions of M.G.L. c. 156B, §§ 78 or 79", [], (.fact "be effected in accordance with the provisions of M.G.L. c. 156B, §§ 78 or 79"), .review, 302052⟩,
  -- Under M.G.L. c. 156B, § 82, the only corporate action required is the vote of directors of the parent corporation.
  ⟨.statement, "", .yes, .no, "Under M.G.L. c. 156B, § 82, the only corporate action required is the vote of directors of the parent corporation.", [], (.fact "Under M.G.L. c. 156B, § 82, the only corporate action required is the vote of directors of the parent corporation."), .nonoperative, 302053⟩,
  -- Thus, no amendments may be made to the articles of organization.
  ⟨.permission, "Thus, no amendments", .yes, .no, "be made to the articles of organization", [], (.fact "be made to the articles of organization"), .review, 302054⟩,
  -- Neither stockholder action nor director action of the subsidiary is required.
  ⟨.statement, "", .yes, .no, "Neither stockholder action nor director action of the subsidiary is required.", [], (.fact "Neither stockholder action nor director action of the subsidiary is required."), .nonoperative, 302055⟩
]
def art16999 : Article := ⟨16999,"950 CMR 104.14",art16999p0⟩

-- 950 CMR 104.15 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17000p0 : Array Rule := #[
  -- Under the terms of M.G.L. c. 156B, § 83, in order to merge an association or trust into a corporation organized under the General Laws of the Commonwealth, either the association or trust must own at least 90% of the outstanding shares of each class of stock of the corporation or the corporation must own at least 90% of each class of the outstanding certificates of participation or shares of the association or trust.
  ⟨.duty, "Under the terms of M.G.L. c. 156B, § 83, in order to merge an association or trust into a corporation organized under the General Laws of the Commonwealth, either the association or trust", .yes, .no, "own at least 90% of the outstanding shares of each class of stock of the corporation or the corporation must own at least 90% of each class of the outstanding certificates of participation or shares of the association or trust", [], (.fact "own at least 90% of the outstanding shares of each class of stock of the corporation or the corporation must own at least 90% of each class of the outstanding certificates of participation or shares of the association or trust"), .review, 302056⟩,
  -- The declaration of trust must be filed with the state secretary and must specifically state that the association or trust has the ability to merge into a corporation.
  ⟨.duty, "The declaration of trust", .yes, .no, "be filed with the state secretary and must specifically state that the association or trust has the ability to merge into a corporation", [], (.both (.fact "be filed with the state secretary") (.fact "specifically state that the association or trust has the ability to merge into a corporation")), .review, 302057⟩,
  -- Articles of Merger shall be submitted to the Division and shall state the name of the association or trust and the corporation, the effective date of the merger, that the corporation will furnish a copy of the agreement of merger to any stockholder of the corporation or any person who was an owner of a certificate of participation or shares of the association or trust upon written request and without charge, and be signed under penalties of perjury by the president or a vice president and the clerk or an assistant clerk of the corporation and by the persons authorized to execute such a merger for the association or trust.
  ⟨.duty, "Articles of Merger", (.fact "upon written request and without charge, and be signed under penalties of perjury by the president or a vice president and the clerk or an assistant clerk of the corporation and by the persons authorized to execute such a merger for the association or trust"), .no, "be submitted to the Division and shall state the name of the association or trust and the corporation, the effective date of the merger, that the corporation will furnish a copy of the agreement of merger to any stockholder of the corporation or any person who was an owner of a certificate of participation or shares of the association or trust", [], (.both (.fact "be submitted to the Division") (.fact "state the name of the association or trust and the corporation, the effective date of the merger, that the corporation will furnish a copy of the agreement of merger to any stockholder of the corporation or any person who was an owner of a certificate of participation or shares of the association or trust")), .review, 302058⟩,
  -- The merger shall become effective upon the proper filing of the Articles of Merger.
  ⟨.duty, "The merger", (.fact "upon the proper filing of the Articles of Merger"), .no, "become effective", [], (.fact "become effective"), .draft, 302059⟩,
  -- However, a later date of not more than 30 days after filing may be allowed in accordance with M.G.L. c. 156B, § 83.
  ⟨.permission, "However, a later date of not more than 30 days after filing", .yes, .no, "be allowed in accordance with M.G.L. c. 156B, § 83", [⟨"not more than 30 days",.le,30,1,"day"⟩], (.fact "be allowed in accordance with M.G.L. c. 156B, § 83"), .review, 302060⟩,
  -- Only one association or trust may be merged in one Articles of Merger.
  ⟨.permission, "Only one association or trust", .yes, .no, "be merged in one Articles of Merger", [], (.fact "be merged in one Articles of Merger"), .review, 302061⟩
]
def art17000 : Article := ⟨17000,"950 CMR 104.15",art17000p0⟩

-- 950 CMR 104.16 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17001p0 : Array Rule := #[
  -- The following is the procedure which shall be used to voluntarily dissolve a corporation in accordance with M.G.L. c. 156B, § 100:
  ⟨.duty, "The following is the procedure", (.fact "which"), .no, "be used to voluntarily dissolve a corporation in accordance with M.G.L. c. 156B, § 100", [], (.fact "be used to voluntarily dissolve a corporation in accordance with M.G.L. c. 156B, § 100"), .review, 302062⟩,
  -- (1) Dissolution may be authorized:
  ⟨.permission, "Dissolution", .yes, .no, "be authorized", [], (.fact "be authorized"), .review, 302063⟩,
  -- (a) by two thirds vote of each class of stock outstanding and entitled to vote;
  ⟨.statement, "", .yes, .no, "(a) by two thirds vote of each class of stock outstanding and entitled to vote;", [], (.fact "(a) by two thirds vote of each class of stock outstanding and entitled to vote;"), .nonoperative, 302064⟩,
  -- or (b) by compliance with provisions of its Articles of Organization;
  ⟨.statement, "", .yes, .no, "or (b) by compliance with provisions of its Articles of Organization;", [], (.fact "or (b) by compliance with provisions of its Articles of Organization;"), .nonoperative, 302065⟩,
  -- (2) Within 30 days of the date of such authorization, the corporation shall mail notice of dissolution to the Commissioner of Revenue;
  ⟨.duty, "the corporation", (.fact "Within 30 days of the date of such authorization"), .no, "mail notice of dissolution to the Commissioner of Revenue", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "mail notice of dissolution to the Commissioner of Revenue"), .review, 302066⟩,
  -- (3) Annual reports must be filed for the previous ten fiscal year ends that occur prior to the filing of articles of dissolution;
  ⟨.duty, "Annual reports", .yes, .no, "be filed for the previous ten fiscal year ends that occur prior to the filing of articles of dissolution", [], (.fact "be filed for the previous ten fiscal year ends that occur prior to the filing of articles of dissolution"), .review, 302067⟩,
  -- (4) If dissolution occurs prior to the end of the fiscal year, a final annual report must be filed if the corporation is six months or more into its fiscal year or if it has issued stock during that partial fiscal year;
  ⟨.duty, "a final annual report", (.both (.fact "If dissolution occurs prior to the end of the fiscal year") (.either (.fact "if the corporation is six months or more into its fiscal year") (.fact "if it has issued stock during that partial fiscal year"))), .no, "be filed", [⟨"six months or more",.ge,6,1,"month"⟩], (.fact "be filed"), .review, 302068⟩,
  -- (5) Any amendments or changes that have taken place during the partial fiscal year must be filed on the appropriate forms;
  ⟨.duty, "Any amendments or changes", (.fact "that have taken place during the partial fiscal year"), .no, "be filed on the appropriate forms", [], (.fact "be filed on the appropriate forms"), .review, 302069⟩,
  -- (6) After fulfilling the notice requirements, the corporation shall submit to the Division the articles of dissolution which shall contain the following information:
  ⟨.duty, "the corporation", (.fact "After fulfilling the notice requirements"), .no, "submit to the Division the articles of dissolution which shall contain the following information", [], (.fact "submit to the Division the articles of dissolution which shall contain the following information"), .review, 302070⟩,
  -- (a) the name of corporation; (b) the street address of its principal office in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the name of corporation; (b) the street address of its principal office in the Commonwealth;", [], (.fact "(a) the name of corporation; (b) the street address of its principal office in the Commonwealth;"), .nonoperative, 302071⟩,
  -- (c) the name and post office address of each of the directors and officers of the corporation;
  ⟨.statement, "", .yes, .no, "(c) the name and post office address of each of the directors and officers of the corporation;", [], (.fact "(c) the name and post office address of each of the directors and officers of the corporation;"), .nonoperative, 302072⟩,
  -- (d) a statement that dissolution was duly authorized and the date of such action;
  ⟨.statement, "", .yes, .no, "(d) a statement that dissolution was duly authorized and the date of such action;", [], (.fact "(d) a statement that dissolution was duly authorized and the date of such action;"), .nonoperative, 302073⟩,
  -- (e) a statement that notice of the proposed dissolution was properly given to the Commissioner of Revenue as required by law;
  ⟨.statement, "", .yes, .no, "(e) a statement that notice of the proposed dissolution was properly given to the Commissioner of Revenue as required by law;", [], (.fact "(e) a statement that notice of the proposed dissolution was properly given to the Commissioner of Revenue as required by law;"), .nonoperative, 302074⟩,
  -- (f) any other provision deemed necessary for corporations dissolution;
  ⟨.statement, "", .yes, .no, "(f) any other provision deemed necessary for corporations dissolution;", [], (.fact "(f) any other provision deemed necessary for corporations dissolution;"), .nonoperative, 302075⟩,
  -- and (g) the effective date of dissolution which shall be the date they are filed with the Division unless said articles specify a later effective date not more than 30 days after such filing.
  ⟨.construction, "and (g) the effective date of dissolution", (.fact "which"), (.fact "unless said articles specify a later effective date not more than 30 days after such filing"), "be the date they are filed with the Division", [⟨"not more than 30 days",.le,30,1,"day"⟩], (.fact "be the date they are filed with the Division"), .review, 302076⟩,
  -- (7) The articles of dissolution shall constitute an amendment of the Articles of Organization as in 950 CMR 104.09.
  ⟨.construction, "The articles of dissolution", .yes, .no, "constitute an amendment of the Articles of Organization as in 950 CMR 104.09", [], (.fact "constitute an amendment of the Articles of Organization as in 950 CMR 104.09"), .review, 302077⟩,
  -- (8) At any time before the filing of the articles of dissolution, the corporation may authorize the abandonment of the dissolution proceedings.
  ⟨.permission, "At any time before the filing of the articles of dissolution, the corporation", .yes, .no, "authorize the abandonment of the dissolution proceedings", [], (.fact "authorize the abandonment of the dissolution proceedings"), .draft, 302078⟩
]
def art17001 : Article := ⟨17001,"950 CMR 104.16",art17001p0⟩

-- 950 CMR 104.17 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17002p0 : Array Rule := #[
  -- If a corporation has failed to comply with the provisions of the General Laws requiring the filing of annual reports with the Division or tax returns with the Commissioner of Revenue or the payment of any taxes under M.G.L. c. 62C for two or more consecutive years, or if the Director is satisfied that a corporation has become inactive and that its dissolution would be in the public interest, the Division may dissolve the corporation.
  ⟨.permission, "or the Division", (.both (.fact "If a corporation has failed to comply with the provisions of the General Laws requiring the filing of annual reports with the Division or tax returns with the Commissioner of Revenue or the payment of any taxes under M.G.L. c. 62C for two or more consecutive years") (.fact "if the Director is satisfied that a corporation has become inactive and that its dissolution would be in the public interest")), .no, "dissolve the corporation", [], (.fact "dissolve the corporation"), .review, 302079⟩,
  -- The Division shall give the corporation at least 90 days notice of the proposed dissolution.
  ⟨.duty, "The Division", .yes, .no, "give the corporation at least 90 days notice of the proposed dissolution", [⟨"at least 90 days",.ge,90,1,"day"⟩], (.fact "give the corporation at least 90 days notice of the proposed dissolution"), .review, 302080⟩,
  -- The notice shall be sent to the corporation at the address of its principal office as shown in the records of the Division.
  ⟨.duty, "The notice", .yes, .no, "be sent to the corporation at the address of its principal office as shown in the records of the Division", [], (.fact "be sent to the corporation at the address of its principal office as shown in the records of the Division"), .review, 302081⟩,
  -- The notice shall state that the corporation will be dissolved 90 days from the date of the notice, or at such later date as the director shall order, the reasons for the proposed dissolution, and that the corporation may, within 60 days of the notice, request a hearing to show cause why it should not be dissolved.
  ⟨.duty, "The notice", .yes, .no, "state that the corporation will be dissolved 90 days from the date of the notice, or at such later date as the director shall order, the reasons for the proposed dissolution, and that the corporation may, within 60 days of the notice, request a hearing to show cause why it should not be dissolved", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "state that the corporation will be dissolved 90 days from the date of the notice, or at such later date as the director shall order, the reasons for the proposed dissolution, and that the corporation may, within 60 days of the notice, request a hearing to show cause why it should not be dissolved"), .review, 302082⟩,
  -- If a corporation does not request such a hearing, it shall be dissolved as of the date stated in the notice.
  ⟨.duty, "it", (.fact "If a corporation does not request such a hearing"), .no, "be dissolved as of the date stated in the notice", [], (.fact "be dissolved as of the date stated in the notice"), .review, 302083⟩,
  -- If the corporation requests such a hearing and at or after the hearing there is a finding that there is cause for dissolution, the corporation shall be dissolved 30 days after the date notice of such finding is given to the corporation.
  ⟨.duty, "the corporation", (.fact "If the corporation requests such a hearing and at or after the hearing there is a finding that there is cause for dissolution"), .no, "be dissolved 30 days after the date notice of such finding is given to the corporation", [], (.fact "be dissolved 30 days after the date notice of such finding is given to the corporation"), .review, 302084⟩,
  -- Notwithstanding the foregoing, a corporation shall not be dissolved if the reports that gave rise to the notice have been filed at least ten days before the effective date of dissolution, or, if the tax returns or tax payments that gave rise to the Secretary's notice have been filed, paid or provided for at least ten days before the effective date of dissolution and the division has received a certificate of good standing issued by the Commissioner of Revenue indicating the corporation is in good standing with respect to any and all returns and taxes payable to the Commissioner, or if the Director determines before the effective date of dissolution that the dissolution would not be in the public interest.
  ⟨.ban, "a corporation", (.both (.fact "Notwithstanding the foregoing") (.either (.fact "if the reports that gave rise to the notice have been filed at least ten days before the effective date of dissolution, or, if the tax returns or tax payments that gave rise to the Secretary's notice have been filed, paid or provided for at least ten days before the effective date of dissolution and the division has received a certificate of good standing issued by the Commissioner of Revenue indicating the corporation is in good standing with respect to any and all returns and taxes payable to the Commissioner,") (.fact "if the Director determines before the effective date of dissolution that the dissolution would not be in the public interest"))), .no, "be dissolved", [⟨"at least ten days",.ge,10,1,"day"⟩, ⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "be dissolved"), .review, 302085⟩
]
def art17002 : Article := ⟨17002,"950 CMR 104.17",art17002p0⟩

-- 950 CMR 104.18 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17003p0 : Array Rule := #[
  -- A corporation which has been terminated in anymanner maybe revived by the Division upon application by an interested party.
  ⟨.statement, "", .yes, .no, "A corporation which has been terminated in anymanner maybe revived by the Division upon application by an interested party.", [], (.fact "A corporation which has been terminated in anymanner maybe revived by the Division upon application by an interested party."), .nonoperative, 302086⟩,
  -- The application for revival shall contain the following information:
  ⟨.duty, "The application for revival", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 302087⟩,
  -- (a) name of corporation; (b) name and address of applicant;
  ⟨.statement, "", .yes, .no, "(a) name of corporation; (b) name and address of applicant;", [], (.fact "(a) name of corporation; (b) name and address of applicant;"), .nonoperative, 302088⟩,
  -- (c) interest of applicant in the revival of the corporation;
  ⟨.statement, "", .yes, .no, "(c) interest of applicant in the revival of the corporation;", [], (.fact "(c) interest of applicant in the revival of the corporation;"), .nonoperative, 302089⟩,
  -- (d) date of termination; circumstances of termination;
  ⟨.statement, "", .yes, .no, "(d) date of termination; circumstances of termination;", [], (.fact "(d) date of termination; circumstances of termination;"), .nonoperative, 302090⟩,
  -- and provisions of General Laws under which termination was effected;
  ⟨.statement, "", .yes, .no, "and provisions of General Laws under which termination was effected;", [], (.fact "and provisions of General Laws under which termination was effected;"), .nonoperative, 302091⟩,
  -- (e) a complete description of the activities of the corporation since its termination;
  ⟨.statement, "", .yes, .no, "(e) a complete description of the activities of the corporation since its termination;", [], (.fact "(e) a complete description of the activities of the corporation since its termination;"), .nonoperative, 302092⟩,
  -- (f) reason or reasons for revival of corporation;
  ⟨.statement, "", .yes, .no, "(f) reason or reasons for revival of corporation;", [], (.fact "(f) reason or reasons for revival of corporation;"), .nonoperative, 302093⟩,
  -- (g) period of time sought for revival;
  ⟨.statement, "", .yes, .no, "(g) period of time sought for revival;", [], (.fact "(g) period of time sought for revival;"), .nonoperative, 302094⟩,
  -- (i) signature of applicant under penalties of perjury.
  ⟨.statement, "", .yes, .no, "(i) signature of applicant under penalties of perjury.", [], (.fact "(i) signature of applicant under penalties of perjury."), .nonoperative, 302095⟩,
  -- (2) Upon acceptance of the application and payment of the proper fee or fees the Division shall file a Revival Certificate in its offices reviving the corporation pursuant to M.G.L. c 156B, § 108.
  ⟨.duty, "", (.fact "Upon acceptance of the application and payment of the proper fee or fees the Division"), .no, "file a Revival Certificate in its offices reviving the corporation pursuant to M.G.L. c 156B, § 108", [], (.fact "file a Revival Certificate in its offices reviving the corporation pursuant to M.G.L. c 156B, § 108"), .review, 302096⟩,
  -- A corporation may be revived for an indefinite time by general revival, or for a limited period of time not to exceed one year.
  ⟨.permission, "A corporation", .yes, .no, "be revived for an indefinite time by general revival, or for a limited period of time not to exceed one year", [⟨"not to exceed one year",.le,1,1,"year"⟩], (.fact "be revived for an indefinite time by general revival, or for a limited period of time not to exceed one year"), .review, 302097⟩,
  -- In the case of a general revival, annual reports must be filed for the previous ten fiscal years before the Division will revive the corporation.
  ⟨.duty, "annual reports", (.fact "In the case of a general revival"), .no, "be filed for the previous ten fiscal years before the Division will revive the corporation", [], (.fact "be filed for the previous ten fiscal years before the Division will revive the corporation"), .review, 302098⟩,
  -- In the case of a limited revival the corporation shall stand revived for the time defined, or for the accomplishment of such purpose or purposes, in accordance with the Revival Certificate.
  ⟨.duty, "In the case of a limited revival the corporation", .yes, .no, "stand revived for the time defined, or for the accomplishment of such purpose or purposes, in accordance with the Revival Certificate", [], (.fact "stand revived for the time defined, or for the accomplishment of such purpose or purposes, in accordance with the Revival Certificate"), .review, 302099⟩,
  -- Upon the filing of a general revival the corporation shall stand revived with the same powers, duties, and obligations as if it had not been dissolved, except as otherwise provided in the Revival Certificate.
  ⟨.duty, "", (.both (.fact "Upon the filing of a general revival the corporation") (.fact "if it had not been dissolved, except as otherwise provided in the Revival Certificate")), .no, "stand revived with the same powers, duties, and obligations as", [], (.fact "stand revived with the same powers, duties, and obligations as"), .review, 302100⟩,
  -- A Revival Certificate filed by the Division shall constitute an amendment as in 950 CMR 104.09.
  ⟨.construction, "A Revival Certificate filed by the Division", .yes, .no, "constitute an amendment as in 950 CMR 104.09", [], (.fact "constitute an amendment as in 950 CMR 104.09"), .review, 302101⟩,
  -- For all revivals, if non-permanent information, such as names and addresses of officers, location of principal office, the name and address of the resident agent or fiscal year have been changed, the corporation must file the appropriate change form with the Division.
  ⟨.duty, "For all revivals, such as names and addresses of officers, location of principal office, the name and address of the resident agent or fiscal year have been changed, the corporation", (.fact "if non-permanent information"), .no, "file the appropriate change form with the Division", [], (.fact "file the appropriate change form with the Division"), .review, 302102⟩
]
def art17003 : Article := ⟨17003,"950 CMR 104.18",art17003p0⟩

-- 950 CMR 104.19 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17004p0 : Array Rule := #[
  -- (1) Every corporation shall annually file with the Division, on or before the 15th day of the third month following the close of its fiscal year, an annual report.
  ⟨.duty, "Every corporation", .yes, .no, "annually file with the Division, on or before the 15th day of the third month following the close of its fiscal year, an annual report", [], (.fact "annually file with the Division, on or before the 15th day of the third month following the close of its fiscal year, an annual report"), .review, 302103⟩,
  -- The clerks of the Division in their examination of the annual report have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the annual report have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the annual report have been directed to check for the following information:"), .nonoperative, 302104⟩,
  -- (a) exact name of the corporation;
  ⟨.statement, "", .yes, .no, "(a) exact name of the corporation;", [], (.fact "(a) exact name of the corporation;"), .nonoperative, 302105⟩,
  -- (b) location with street address of its principal office in the Commonwealth and elsewhere in the case of a corporation organized to do business wholly outside the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) location with street address of its principal office in the Commonwealth and elsewhere in the case of a corporation organized to do business wholly outside the Commonwealth;", [], (.fact "(b) location with street address of its principal office in the Commonwealth and elsewhere in the case of a corporation organized to do business wholly outside the Commonwealth;"), .nonoperative, 302106⟩,
  -- (c) total amount of its authorized capital stock so far as it consists of shares with par value, and the total number of its shares without par value authorized to be issued;
  ⟨.statement, "", .yes, .no, "(c) total amount of its authorized capital stock so far as it consists of shares with par value, and the total number of its shares without par value authorized to be issued;", [], (.fact "(c) total amount of its authorized capital stock so far as it consists of shares with par value, and the total number of its shares without par value authorized to be issued;"), .nonoperative, 302107⟩,
  -- the amount of stock with par value, and the number of shares without par value, issued and outstanding;
  ⟨.statement, "", .yes, .no, "the amount of stock with par value, and the number of shares without par value, issued and outstanding;", [], (.fact "the amount of stock with par value, and the number of shares without par value, issued and outstanding;"), .nonoperative, 302108⟩,
  -- the class or classes and series, if any, into which it is divided;
  ⟨.statement, "", .yes, .no, "the class or classes and series, if any, into which it is divided;", [], (.fact "the class or classes and series, if any, into which it is divided;"), .nonoperative, 302109⟩,
  -- the par value, if any, and the number of shares;
  ⟨.statement, "", .yes, .no, "the par value, if any, and the number of shares;", [], (.fact "the par value, if any, and the number of shares;"), .nonoperative, 302110⟩,
  -- (d) the names and addresses of the president, treasurer, clerk, and all the directors of the corporation, and the date at which the term of office of each expires;
  ⟨.statement, "", .yes, .no, "(d) the names and addresses of the president, treasurer, clerk, and all the directors of the corporation, and the date at which the term of office of each expires;", [], (.fact "(d) the names and addresses of the president, treasurer, clerk, and all the directors of the corporation, and the date at which the term of office of each expires;"), .nonoperative, 302111⟩,
  -- and (e) the name and address of the resident agent, if any.
  ⟨.statement, "", .yes, .no, "and (e) the name and address of the resident agent, if any.", [], (.fact "and (e) the name and address of the resident agent, if any."), .nonoperative, 302112⟩,
  -- (2) The annual report of a corporation shall be signed under penalties of perjury by an officer of the corporation.
  ⟨.duty, "The annual report of a corporation", .yes, .no, "be signed under penalties of perjury by an officer of the corporation", [], (.fact "be signed under penalties of perjury by an officer of the corporation"), .review, 302113⟩,
  -- That person must be listed as an officer on the report.
  ⟨.duty, "That person", .yes, .no, "be listed as an officer on the report", [], (.fact "be listed as an officer on the report"), .review, 302114⟩,
  -- If the corporation fails or refuses to file its annual report within the time prescribed above the state secretary will assess an additional fee of $25.00 or such amount as determined by the secretary of administration and finance pursuant to the provisions of chapter seven.
  ⟨.procedure, "", (.fact "If the corporation fails or refuses to file its annual report within the time prescribed above the state secretary"), .no, "assess an additional fee of $25.00 or such amount as determined by the secretary of administration and finance pursuant to the provisions of chapter seven", [], (.fact "assess an additional fee of $25.00 or such amount as determined by the secretary of administration and finance pursuant to the provisions of chapter seven"), .review, 302115⟩
]
def art17004 : Article := ⟨17004,"950 CMR 104.19",art17004p0⟩

-- 950 CMR 104.20 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17005p0 : Array Rule := #[
  -- The commissioner of administration shall determine annually the fees for filing documents with the Division - pursuant to M.G.L. c. 156B, § 114.
  ⟨.duty, "The commissioner of administration", .yes, .no, "determine annually the fees for filing documents with the Division - pursuant to M.G.L. c. 156B, § 114", [], (.fact "determine annually the fees for filing documents with the Division - pursuant to M.G.L. c. 156B, § 114"), .review, 302116⟩,
  -- Fee schedules are available from the Division upon request without charge.
  ⟨.statement, "", .yes, .no, "Fee schedules are available from the Division upon request without charge.", [], (.fact "Fee schedules are available from the Division upon request without charge."), .nonoperative, 302117⟩
]
def art17005 : Article := ⟨17005,"950 CMR 104.20",art17005p0⟩

-- 950 CMR 104.21 https://www.mass.gov/regulations/950-CMR-10400-business-corporations
def art17006p0 : Array Rule := #[
  -- The records of the Division pertaining to certain business corporations shall be available for public inspection during regular business hours.
  ⟨.duty, "The records of the Division pertaining to certain business corporations", .yes, .no, "be available for public inspection during regular business hours", [], (.fact "be available for public inspection during regular business hours"), .review, 302118⟩,
  -- REGULATORY AUTHORITY 950 CMR 104.00: M.G.L. c. 156B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 104.00: M.G.L. c. 156B.", [], (.fact "REGULATORY AUTHORITY 950 CMR 104.00: M.G.L. c. 156B."), .nonoperative, 302119⟩
]
def art17006 : Article := ⟨17006,"950 CMR 104.21",art17006p0⟩

-- 950 CMR 105.01 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17007p0 : Array Rule := #[
  -- The regulations in 950 CMR 105.00 implement the responsibilities of the Secretary of the Commonwealth pursuant to M.G.L. c. 156A, concerning professional corporations.
  ⟨.statement, "", .yes, .no, "The regulations in 950 CMR 105.00 implement the responsibilities of the Secretary of the Commonwealth pursuant to M.G.L. c. 156A, concerning professional corporations.", [], (.fact "The regulations in 950 CMR 105.00 implement the responsibilities of the Secretary of the Commonwealth pursuant to M.G.L. c. 156A, concerning professional corporations."), .nonoperative, 302120⟩
]
def art17007 : Article := ⟨17007,"950 CMR 105.01",art17007p0⟩

-- 950 CMR 105.02 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17008p0 : Array Rule := #[
  -- Foreign professional corporation means a corporation organized for the purpose of rendering professional service under a law other than the law of the commonwealth.
  ⟨.definition, "Foreign professional corporation", .yes, (.fact "other than the law of the commonwealth"), "a corporation organized for the purpose of rendering professional service under a law", [], (.fact "a corporation organized for the purpose of rendering professional service under a law"), .draft, 302121⟩,
  -- Professional corporation means a corporation organized under M.G.L. c. 156A for the purpose of rendering one or more professional services.
  ⟨.definition, "Professional corporation", .yes, .no, "a corporation organized under M.G.L. c. 156A for the purpose of rendering one or more professional services", [], (.fact "a corporation organized under M.G.L. c. 156A for the purpose of rendering one or more professional services"), .review, 302122⟩,
  -- It may also include a foreignprofessional corporation if the provisions of M.G.L. c. 156A require or allow such inclusion.
  ⟨.permission, "It", (.fact "if the provisions of M.G.L. c. 156A require or allow such inclusion"), .no, "also include a foreignprofessional corporation", [], (.fact "also include a foreignprofessional corporation"), .review, 302123⟩,
  -- Professional service means the service performed byregistered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists and acupuncturists licensed or registered under the provisions of M.G.L. c. 112;
  ⟨.definition, "Professional service", .yes, .no, "the service performed byregistered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists and acupuncturists licensed or registered under the provisions of M.G.L. c. 112", [], (.fact "the service performed byregistered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists and acupuncturists licensed or registered under the provisions of M.G.L. c. 112"), .review, 302124⟩,
  -- and by attorneys-at-law admitted to practice in the courts of the commonwealth under M.G.L. c. 221;
  ⟨.statement, "", .yes, .no, "and by attorneys-at-law admitted to practice in the courts of the commonwealth under M.G.L. c. 221;", [], (.fact "and by attorneys-at-law admitted to practice in the courts of the commonwealth under M.G.L. c. 221;"), .nonoperative, 302125⟩,
  -- and any other type of service which may be rendered only pursuant to a license pursuant to the laws of the commonwealth, if the applicable regulating boards permit the person to incorporate his profession under M.G.L. c. 156A or ifsuchincorporation is not prohibited by law or by regulations of the applicable regulating board.
  ⟨.permission, "and any other type of service", (.both (.fact "if the applicable regulating boards permit the person to incorporate his profession under M.G.L. c. 156A or ifsuchincorporation is not prohibited by law or by regulations of the applicable regulating board") (.fact "which")), .no, "be rendered only pursuant to a license pursuant to the laws of the commonwealth", [], (.fact "be rendered only pursuant to a license pursuant to the laws of the commonwealth"), .review, 302126⟩,
  -- Regulating board means a board or governing authority which is charged with licensing and regulating the profession of any person performing a professional service.
  ⟨.definition, "Regulating board", .yes, .no, "a board or governing authority which is charged with licensing and regulating the profession of any person performing a professional service", [], (.fact "a board or governing authority which is charged with licensing and regulating the profession of any person performing a professional service"), .review, 302127⟩
]
def art17008 : Article := ⟨17008,"950 CMR 105.02",art17008p0⟩

-- 950 CMR 105.03 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17009p0 : Array Rule := #[
  -- One or more individuals each of whom is licensed to perform a professional service may organize a professional corporation.
  ⟨.permission, "One or more individuals each of whom is licensed to perform a professional service", .yes, .no, "organize a professional corporation", [], (.fact "organize a professional corporation"), .draft, 302128⟩,
  -- The corporation may be organized for the purpose of rendering professional services within two or more professions except to the extent expressly prohibited by the licensing laws of the commonwealth applicable to such professions or the regulations of any of the applicable regulating boards;
  ⟨.permission, "The corporation", .yes, (.fact "except to the extent expressly prohibited by the licensing laws of the commonwealth applicable to such professions or the regulations of any of the applicable regulating boards"), "be organized for the purpose of rendering professional services within two or more professions", [], (.fact "be organized for the purpose of rendering professional services within two or more professions"), .review, 302129⟩,
  -- provided that there must be an incorporator licensed in each profession authorized by the articles of organization.
  ⟨.construction, "", (.fact "provided that there"), .no, "be an incorporator licensed in each profession authorized by the articles of organization", [], (.fact "be an incorporator licensed in each profession authorized by the articles of organization"), .review, 302130⟩
]
def art17009 : Article := ⟨17009,"950 CMR 105.03",art17009p0⟩

-- 950 CMR 105.04 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17010p0 : Array Rule := #[
  -- One or more individuals each of whom is licensed to perform a professional service may organize a professional corporation by filing Articles of Organization with the Division.
  ⟨.permission, "One or more individuals each of whom is licensed to perform a professional service", .yes, .no, "organize a professional corporation by filing Articles of Organization with the Division", [], (.fact "organize a professional corporation by filing Articles of Organization with the Division"), .draft, 302131⟩,
  -- Theclerks of the Division intheir examinationofthe Articles of Organization have been directed to ascertain that the requirements of M.G.L. c. 156B (See 950 CMR 105.03) are met and also that the Articles contain the following additional information:
  ⟨.statement, "", .yes, .no, "Theclerks of the Division intheir examinationofthe Articles of Organization have been directed to ascertain that the requirements of M.G.L. c. 156B (See 950 CMR 105.03) are met and also that the Articles contain the following additional information:", [], (.fact "Theclerks of the Division intheir examinationofthe Articles of Organization have been directed to ascertain that the requirements of M.G.L. c. 156B (See 950 CMR 105.03) are met and also that the Articles contain the following additional information:"), .nonoperative, 302132⟩,
  -- (a) The name of every professional corporation shall end with the word or words "Professional Corporation," "Corporation," or "Incorporated," or the abbreviation "P.C.," "Corp.," or "Inc.;" provided that a regulating board may adopt further requirements;
  ⟨.duty, "The name of every professional corporation", (.fact "provided that a regulating board may adopt further requirements"), .no, "end with the word or words \"Professional Corporation,\" \"Corporation,\" or \"Incorporated,\" or the abbreviation \"P.C.,\" \"Corp.,\" or \"Inc.;\"", [], (.fact "end with the word or words \"Professional Corporation,\" \"Corporation,\" or \"Incorporated,\" or the abbreviation \"P.C.,\" \"Corp.,\" or \"Inc.;\""), .review, 302133⟩,
  -- (b) The professional service to be rendered;
  ⟨.statement, "", .yes, .no, "(b) The professional service to be rendered;", [], (.fact "(b) The professional service to be rendered;"), .nonoperative, 302134⟩,
  -- (c) The names and residence addresses ofallofthe originalshareholders, directors, and officers of the corporation;
  ⟨.statement, "", .yes, .no, "(c) The names and residence addresses ofallofthe originalshareholders, directors, and officers of the corporation;", [], (.fact "(c) The names and residence addresses ofallofthe originalshareholders, directors, and officers of the corporation;"), .nonoperative, 302135⟩,
  -- and (d) A certificate by the appropriate regulating board that each of the incorporators, the president and any vice presidents, a majority of the directors and each shareholder is duly licensed to render a professional service permitted by the Articles of Organization.
  ⟨.statement, "", .yes, .no, "and (d) A certificate by the appropriate regulating board that each of the incorporators, the president and any vice presidents, a majority of the directors and each shareholder is duly licensed to render a professional service permitted by the Articles of Organization.", [], (.fact "and (d) A certificate by the appropriate regulating board that each of the incorporators, the president and any vice presidents, a majority of the directors and each shareholder is duly licensed to render a professional service permitted by the Articles of Organization."), .nonoperative, 302136⟩
]
def art17010 : Article := ⟨17010,"950 CMR 105.04",art17010p0⟩

-- 950 CMR 105.05 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17011p0 : Array Rule := #[
  -- The provisions of M.G.L. c. 156B shallbe applicable to professional corporations and they shall enjoy the powers and privileges and be subject to the duties, restrictions, and liabilities of other corporations, except where inconsistent with the letter and purpose of the provisions of M.G.L. c. 156A.
  ⟨.duty, "The provisions of M.G.L. c. 156B shallbe applicable to professional corporations and they", (.fact "subject to the duties, restrictions, and liabilities of other corporations, except where inconsistent with the letter and purpose of the provisions of M.G.L. c. 156A"), .no, "enjoy the powers and privileges and be", [], (.fact "enjoy the powers and privileges and be"), .review, 302137⟩,
  -- In the event of any conflict between the provisions of M.G.L. c. 156A and M.G.L. c. 156B, the provisions of M.G.L. c. 156A shall take precedence.
  ⟨.duty, "In the event of any conflict between the provisions of M.G.L. c. 156A and M.G.L. c. 156B, the provisions of M.G.L. c. 156A", .yes, .no, "take precedence", [], (.fact "take precedence"), .draft, 302138⟩
]
def art17011 : Article := ⟨17011,"950 CMR 105.05",art17011p0⟩

-- 950 CMR 105.06 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17012p0 : Array Rule := #[
  -- A majority of the directors, and all of itsofficers, except the treasurer, clerk, secretary and assistant treasurer, assistant clerk, or assistant secretary shall be licensed in the Commonwealth to render a professional service permitted by the Articles of Organization.
  ⟨.duty, "A majority of the directors, and all of itsofficers, clerk, secretary and assistant treasurer, assistant clerk, or assistant secretary", .yes, (.fact "except the treasurer"), "be licensed in the Commonwealth to render a professional service permitted by the Articles of Organization", [], (.fact "be licensed in the Commonwealth to render a professional service permitted by the Articles of Organization"), .review, 302139⟩,
  -- Also the resident agent, if any, need not be a licensed professional.
  ⟨.statement, "", .yes, .no, "Also the resident agent, if any, need not be a licensed professional.", [], (.fact "Also the resident agent, if any, need not be a licensed professional."), .nonoperative, 302140⟩
]
def art17012 : Article := ⟨17012,"950 CMR 105.06",art17012p0⟩

-- 950 CMR 105.07 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17013p0 : Array Rule := #[
  -- Effective July 1, 1986 professional corporations are not required to file shareholders reports with the division.
  ⟨.statement, "", .yes, .no, "Effective July 1, 1986 professional corporations are not required to file shareholders reports with the division.", [], (.fact "Effective July 1, 1986 professional corporations are not required to file shareholders reports with the division."), .nonoperative, 302141⟩,
  -- Previously shareholder reports were due on the first day of each fiscal year.
  ⟨.statement, "", .yes, .no, "Previously shareholder reports were due on the first day of each fiscal year.", [], (.fact "Previously shareholder reports were due on the first day of each fiscal year."), .nonoperative, 302142⟩,
  -- A professional corporation will be deemed to be in good standing if it files allshareholder reports owed from January 1, 1980 through June 30, 1986.
  ⟨.procedure, "A professional corporation", (.fact "if it files allshareholder reports owed from January 1, 1980 through June 30, 1986"), .no, "be deemed to be in good standing", [], (.fact "be deemed to be in good standing"), .review, 302143⟩
]
def art17013 : Article := ⟨17013,"950 CMR 105.07",art17013p0⟩

-- 950 CMR 105.08 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17014p0 : Array Rule := #[
  -- Every professional corporation must file an annual report with the division as required by M.G.L. c. 156B, § 109.
  ⟨.duty, "Every professional corporation", .yes, .no, "file an annual report with the division as required by M.G.L. c. 156B, § 109", [], (.fact "file an annual report with the division as required by M.G.L. c. 156B, § 109"), .draft, 302144⟩,
  -- In addition to the information required by M.G.L. c. 156, § 109, the report must list the names and residence addresses of all shareholders and shall contain a certification that all shareholders, or all of the partners of a shareholder which is a general partnership, are duly licensed to render one or more professional services for which the corporation was organized, or are professional corporations authorized to render such professional services.
  ⟨.duty, "In addition to the information required by M.G.L. c. 156, § 109, the report", .yes, .no, "list the names and residence addresses of all shareholders and shall contain a certification that all shareholders, or all of the partners of a shareholder which is a general partnership, are duly licensed to render one or more professional services for which the corporation was organized, or are professional corporations authorized to render such professional services", [], (.both (.fact "list the names and residence addresses of all shareholders") (.fact "contain a certification that all shareholders, or all of the partners of a shareholder which is a general partnership, are duly licensed to render one or more professional services for which the corporation was organized, or are professional corporations authorized to render such professional services")), .review, 302145⟩
]
def art17014 : Article := ⟨17014,"950 CMR 105.08",art17014p0⟩

-- 950 CMR 105.09 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17015p0 : Array Rule := #[
  -- A professional corporation which has ceased to render any professional service or which is permitted to render professional services as a business corporation may change its status by merging or consolidating with a business corporation pursuant to M.G.L. c. 156B, § 78 and 950 CMR 104.12 or by filing articles of amendment to change its name, where necessary, and purposes to those of a business corporation.
  ⟨.permission, "A professional corporation", (.both (.fact "where necessary, and purposes to those of a business corporation") (.fact "which has ceased to render any professional service or which is permitted to render professional services as a business corporation")), .no, "change its status by merging or consolidating with a business corporation pursuant to M.G.L. c. 156B, § 78 and 950 CMR 104.12 or by filing articles of amendment to change its name", [], (.fact "change its status by merging or consolidating with a business corporation pursuant to M.G.L. c. 156B, § 78 and 950 CMR 104.12 or by filing articles of amendment to change its name"), .review, 302146⟩,
  -- The articlesofamendmentshall be authorized pursuant to M.G.L. c. 156B, § 71 and executed and filed in accordance with M.G.L. c. 156B, § 72 and 950 CMR 104.09.
  ⟨.statement, "", .yes, .no, "The articlesofamendmentshall be authorized pursuant to M.G.L. c. 156B, § 71 and executed and filed in accordance with M.G.L. c. 156B, § 72 and 950 CMR 104.09.", [], (.fact "The articlesofamendmentshall be authorized pursuant to M.G.L. c. 156B, § 71 and executed and filed in accordance with M.G.L. c. 156B, § 72 and 950 CMR 104.09."), .nonoperative, 302147⟩
]
def art17015 : Article := ⟨17015,"950 CMR 105.09",art17015p0⟩

-- 950 CMR 105.10 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17016p0 : Array Rule := #[
  -- Except where a professional corporation has ceased to render professional services as provided in M.G.L. c. 156A, § 14 and 950 CMR 105.09, a professional corporation may merge only with another corporation, domestic or foreign, if every shareholder of the surviving or resulting corporation is an individual licensed to render a professional service permitted by the articles of organization, a general partnership in which all of the partners are so licensed, or a professional corporation authorized to render a professional service permitted by the articles.
  ⟨.permission, "§ 14 and 950 CMR 105.09, a professional corporation", (.fact "if every shareholder of the surviving or resulting corporation is an individual licensed to render a professional service permitted by the articles of organization, a general partnership in which all of the partners are so licensed, or a professional corporation authorized to render a professional service permitted by the articles"), (.fact "Except where a professional corporation has ceased to render professional services as provided in M.G.L. c. 156A"), "merge only with another corporation, domestic or foreign", [], (.fact "merge only with another corporation, domestic or foreign"), .review, 302148⟩,
  -- The provisions of M.G.L. c. 156A and the regulations contained herein will apply to all corporations which will render professional services in the Commonwealth.
  ⟨.scope, "The provisions of M.G.L. c. 156A and the regulations contained herein", .yes, .no, "all corporations which will render professional services in the Commonwealth", [], (.fact "all corporations which will render professional services in the Commonwealth"), .review, 302149⟩
]
def art17016 : Article := ⟨17016,"950 CMR 105.10",art17016p0⟩

-- 950 CMR 105.11 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17017p0 : Array Rule := #[
  -- (1) A professional corporation may be involuntarily dissolved by the state secretary if:
  ⟨.permission, "A professional corporation", (.fact "if"), .no, "be involuntarily dissolved by the state secretary", [], (.fact "be involuntarily dissolved by the state secretary"), .review, 302150⟩,
  -- (a) a redemption transfer of shares, or a merger of a professional corporation is required by M.G.L. c. 156A, §§ 12 or 13 and such action is not completed timely;
  ⟨.statement, "", .yes, .no, "(a) a redemption transfer of shares, or a merger of a professional corporation is required by M.G.L. c. 156A, §§ 12 or 13 and such action is not completed timely;", [], (.fact "(a) a redemption transfer of shares, or a merger of a professional corporation is required by M.G.L. c. 156A, §§ 12 or 13 and such action is not completed timely;"), .nonoperative, 302151⟩,
  -- (b) the corporation fails to comply with any provisions of M.G.L. c. 156A;
  ⟨.statement, "", .yes, .no, "(b) the corporation fails to comply with any provisions of M.G.L. c. 156A;", [], (.fact "(b) the corporation fails to comply with any provisions of M.G.L. c. 156A;"), .nonoperative, 302152⟩,
  -- or (C) the corporation is subject to dissolution pursuant to the provisions of M.G.L. c. 156B, § 101.
  ⟨.scope, "or (C) the corporation", .yes, .no, "dissolution pursuant to the provisions of M.G.L. c. 156B, § 101", [], (.fact "dissolution pursuant to the provisions of M.G.L. c. 156B, § 101"), .review, 302153⟩,
  -- (2) In those instances the state secretary will give the corporation at least 90 days notice of the proposed dissolution.
  ⟨.procedure, "In those instances the state secretary", .yes, .no, "give the corporation at least 90 days notice of the proposed dissolution", [⟨"at least 90 days",.ge,90,1,"day"⟩], (.fact "give the corporation at least 90 days notice of the proposed dissolution"), .review, 302154⟩,
  -- The notice will be sent by mail to the principal office as listed in the state secretary's records.
  ⟨.procedure, "The notice", .yes, .no, "be sent by mail to the principal office as listed in the state secretary's records", [], (.fact "be sent by mail to the principal office as listed in the state secretary's records"), .review, 302155⟩,
  -- The notice will state the reasons for the proposed dissolution, and that the corporation may within 60 days of the date of the notice, request a hearing to show cause why it should not be dissolved.
  ⟨.permission, "The notice will state the reasons for the proposed dissolution, and", (.fact "that the corporation"), .no, "within 60 days of the date of the notice, request a hearing to show cause why it should not be dissolved", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "within 60 days of the date of the notice, request a hearing to show cause why it should not be dissolved"), .review, 302156⟩,
  -- If a corporation does not request a hearing, it shallbe dissolved as ofthe date stated in the notice, unless the state secretary determines before the effective date that the dissolution would not be in the public interest or unless the reports which gave rise to the notice have been filed at least ten days prior to the effective date of the dissolution, or the tax returns or tax payments that gave rise to the notice have been paid or provided for at least ten days before the effective date of dissolution and the state secretary has received a certificate of good standing relative to the corporation issued by the commissioner of revenue.
  ⟨.statement, "", .yes, .no, "If a corporation does not request a hearing, it shallbe dissolved as ofthe date stated in the notice, unless the state secretary determines before the effective date that the dissolution would not be in the public interest or unless the reports which gave rise to the notice have been filed at least ten days prior to the effective date of the dissolution, or the tax returns or tax payments that gave rise to the notice have been paid or provided for at least ten days before the effective date of dissolution and the state secretary has received a certificate of good standing relative to the corporation issued by the commissioner of revenue.", [⟨"at least ten days",.ge,10,1,"day"⟩, ⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "If a corporation does not request a hearing, it shallbe dissolved as ofthe date stated in the notice, unless the state secretary determines before the effective date that the dissolution would not be in the public interest or unless the reports which gave rise to the notice have been filed at least ten days prior to the effective date of the dissolution, or the tax returns or tax payments that gave rise to the notice have been paid or provided for at least ten days before the effective date of dissolution and the state secretary has received a certificate of good standing relative to the corporation issued by the commissioner of revenue."), .nonoperative, 302157⟩,
  -- The state secretary may also involuntarily dissolve a professional corporation upon receipt of a certificate from any regulating board with jurisdiction stating the corporation has failed to comply with the requirements of the board so as to give cause for its dissolution, and stating facts sufficient to support that position.
  ⟨.permission, "The state secretary", (.fact "upon receipt of a certificate from any regulating board with jurisdiction stating the corporation has failed to comply with the requirements of the board so as to give cause for its dissolution, and stating facts sufficient to support that position"), .no, "also involuntarily dissolve a professional corporation", [], (.fact "also involuntarily dissolve a professional corporation"), .review, 302158⟩,
  -- Acopyofthe certificate must be givento the corporation at least 60 days prior to the dissolution.
  ⟨.duty, "Acopyofthe certificate", .yes, .no, "be givento the corporation at least 60 days prior to the dissolution", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "be givento the corporation at least 60 days prior to the dissolution"), .review, 302159⟩
]
def art17017 : Article := ⟨17017,"950 CMR 105.11",art17017p0⟩

-- 950 CMR 105.12 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17018p0 : Array Rule := #[
  -- A foreign professional corporations must register pursuant to M.G.L. c. 156A, § 17 if it will maintain an office in the Commonwealth, or if any of its shareholders, officers, or directors conduct activity on behalf of the corporationinthe commonwealth as to require licensing under the provisions of M.G.L. c. 112 or M.G.L. c. 221.
  ⟨.duty, "A foreign professional corporations", (.either (.fact "if it will maintain an office in the Commonwealth,") (.fact "if any of its shareholders, officers, or directors conduct activity on behalf of the corporationinthe commonwealth as to require licensing under the provisions of M.G.L. c. 112 or M.G.L. c. 221")), .no, "register pursuant to M.G.L. c. 156A, § 17", [], (.fact "register pursuant to M.G.L. c. 156A, § 17"), .review, 302160⟩,
  -- A foreign professionalcorporationshall register to practice in the Commonwealth by filing a foreign corporation certificate;
  ⟨.statement, "", .yes, .no, "A foreign professionalcorporationshall register to practice in the Commonwealth by filing a foreign corporation certificate;", [], (.fact "A foreign professionalcorporationshall register to practice in the Commonwealth by filing a foreign corporation certificate;"), .nonoperative, 302161⟩,
  -- a certificate oflegalexistence issued bythe state of incorporation dated within 60 days;
  ⟨.statement, "", .yes, .no, "a certificate oflegalexistence issued bythe state of incorporation dated within 60 days;", [], (.fact "a certificate oflegalexistence issued bythe state of incorporation dated within 60 days;"), .nonoperative, 302162⟩,
  -- and an exhibit to the foreign corporation certificate.
  ⟨.statement, "", .yes, .no, "and an exhibit to the foreign corporation certificate.", [], (.fact "and an exhibit to the foreign corporation certificate."), .nonoperative, 302163⟩,
  -- The exhibit shall contain a description of the professional services to be rendered in the Commonwealth, the names and residential addresses of all directors, officers and shareholders, designations of which of them will render professional services in the Commonwealth, and a statement that a majority of the directors and all ofthe officers, (except the treasurer, clerk, secretary and any assistant treasurer, assistant clerk and assistant secretary) are natural persons who are licensed in a state or territory of the United States or the District of Columbia to render a professional service authorized by the corporation's articles of organization, and that all of the shareholders are such persons, or professional corporations authorized to render professional services.
  ⟨.duty, "The exhibit", .yes, (.fact "except the treasurer, clerk, secretary and any assistant treasurer, assistant clerk and assistant secretary) are natural persons who are licensed in a state or territory of the United States or the District of Columbia to render a professional service authorized by the corporation's articles of organization, and that all of the shareholders are such persons, or professional corporations authorized to render professional services"), "contain a description of the professional services to be rendered in the Commonwealth, the names and residential addresses of all directors, officers and shareholders, designations of which of them will render professional services in the Commonwealth, and a statement that a majority of the directors and all ofthe officers, (", [], (.fact "contain a description of the professional services to be rendered in the Commonwealth, the names and residential addresses of all directors, officers and shareholders, designations of which of them will render professional services in the Commonwealth, and a statement that a majority of the directors and all ofthe officers, ("), .review, 302164⟩,
  -- The certificate of qualification shall be accompanied by a certificate of the appropriate regulating body that all of the persons who will render professional services in the Commonwealth are licensed to do so.
  ⟨.duty, "The certificate of qualification", .yes, .no, "be accompanied by a certificate of the appropriate regulating body that all of the persons who will render professional services in the Commonwealth are licensed to do so", [], (.fact "be accompanied by a certificate of the appropriate regulating body that all of the persons who will render professional services in the Commonwealth are licensed to do so"), .review, 302165⟩
]
def art17018 : Article := ⟨17018,"950 CMR 105.12",art17018p0⟩

-- 950 CMR 105.13 https://www.mass.gov/regulations/950-CMR-10500-professional-corporations
def art17019p0 : Array Rule := #[
  -- The state secretary may revoke the certificate ofregistrationof a foreign professional corporation if it fails to comply with any provisions of M.G.L. c. 156A or if the state secretary receives notice from any appropriate regulating board that the corporation has failed to comply with its requirements so as to give due cause for revocation of the registration, and the notice states the facts sufficient to support the revocation.
  ⟨.permission, "The state secretary", (.either (.fact "if it fails to comply with any provisions of M.G.L. c. 156A") (.fact "if the state secretary receives notice from any appropriate regulating board that the corporation has failed to comply with its requirements so as to give due cause for revocation of the registration, and the notice states the facts sufficient to support the revocation")), .no, "revoke the certificate ofregistrationof a foreign professional corporation", [], (.fact "revoke the certificate ofregistrationof a foreign professional corporation"), .review, 302166⟩,
  -- The certificate of registration will be revoked if the state secretary has given the corporation at least 60 days notice of the revocation and the reasons therefore, and the corporation has failed to correct such noncompliance.
  ⟨.procedure, "The certificate of registration", (.fact "if the state secretary has given the corporation at least 60 days notice of the revocation and the reasons therefore, and the corporation has failed to correct such noncompliance"), .no, "be revoked", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "be revoked"), .review, 302167⟩,
  -- REGULATORY AUTHORITY 950 CMR 105.000: M.G.L. c. 156A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 105.000: M.G.L. c. 156A.", [], (.fact "REGULATORY AUTHORITY 950 CMR 105.000: M.G.L. c. 156A."), .nonoperative, 302168⟩
]
def art17019 : Article := ⟨17019,"950 CMR 105.13",art17019p0⟩

-- 950 CMR 106.01 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17020p0 : Array Rule := #[
  -- The regulations in 950 CMR 106.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 180, concerning corporations organized for non-profit purposes.
  ⟨.statement, "", .yes, .no, "The regulations in 950 CMR 106.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 180, concerning corporations organized for non-profit purposes.", [], (.fact "The regulations in 950 CMR 106.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 180, concerning corporations organized for non-profit purposes."), .nonoperative, 302169⟩
]
def art17020 : Article := ⟨17020,"950 CMR 106.01",art17020p0⟩

-- 950 CMR 106.02 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17021p0 : Array Rule := #[
  -- For the purposes of 950 CMR 106.00 and the forms issued to implement it, unless the context otherwise indicates: "non-profit corporation" means all corporations organized for a purpose consistent with M.G.L. c. 180, § 4, except for corporations organized prior to March 11, 1831.
  ⟨.definition, "For the purposes of 950 CMR 106.00 and the forms issued to implement it", .yes, (.either (.fact "unless the context otherwise indicates: \"non-profit corporation\"") (.fact "except for corporations organized prior to March 11, 1831")), "all corporations organized for a purpose consistent with M.G.L. c. 180, § 4", [], (.fact "all corporations organized for a purpose consistent with M.G.L. c. 180, § 4"), .review, 302170⟩
]
def art17021 : Article := ⟨17021,"950 CMR 106.02",art17021p0⟩

-- 950 CMR 106.03 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17022p0 : Array Rule := #[
  -- A non-profit corporation shall be formed in the same manner as provided in M.G.L. c. 156B, §§ 11, 12, and 13, and 950 CMR 106.03.
  ⟨.duty, "A non-profit corporation", .yes, .no, "be formed in the same manner as provided in M.G.L. c. 156B, §§ 11, 12, and 13, and 950 CMR 106.03", [], (.fact "be formed in the same manner as provided in M.G.L. c. 156B, §§ 11, 12, and 13, and 950 CMR 106.03"), .review, 302171⟩,
  -- However, the clerks of the Division in their examination of the Articles of Organization have been directed to check for the following additional information:
  ⟨.statement, "", .yes, .no, "However, the clerks of the Division in their examination of the Articles of Organization have been directed to check for the following additional information:", [], (.fact "However, the clerks of the Division in their examination of the Articles of Organization have been directed to check for the following additional information:"), .nonoperative, 302172⟩,
  -- (a) The non-profit corporation shall have no capital stock and the Articles of Organization shall omit references to stock and stockholders;
  ⟨.duty, "The non-profit corporation", .yes, .no, "have no capital stock and the Articles of Organization shall omit references to stock and stockholders", [], (.fact "have no capital stock and the Articles of Organization shall omit references to stock and stockholders"), .review, 302173⟩,
  -- (b) The purposes for which the non-profit corporation is formed shall be clearly stated subject to the provisions of M.G.L. c. 180, § 4;
  ⟨.duty, "The purposes for", (.both (.fact "subject to the provisions of M.G.L. c. 180, § 4") (.fact "which the non-profit corporation is formed")), .no, "be clearly stated", [], (.fact "be clearly stated"), .review, 302174⟩,
  -- (c) The non-profit corporation may not assume a name that is misleading as to its corporate purposes, thus, the names shall include the word "incorporated" or "corporation" oranabbreviation thereof;
  ⟨.ban, "The non-profit corporation", .yes, .no, "assume a name that is misleading as to its corporate purposes, thus, the names shall include the word \"incorporated\" or \"corporation\" oranabbreviation thereof", [], (.fact "assume a name that is misleading as to its corporate purposes, thus, the names shall include the word \"incorporated\" or \"corporation\" oranabbreviation thereof"), .review, 302175⟩,
  -- except that a church, religious society, or other body organized for religious purposes, shall be exempt from this requirement;
  ⟨.duty, "religious society, or other body organized for religious purposes", .yes, (.fact "except that a church"), "be exempt from this requirement", [], (.fact "be exempt from this requirement"), .review, 302176⟩,
  -- (d) A sworn statement relative to certain criminal convictions must be signed by the incorporators (See 950 CMR 106.06);
  ⟨.duty, "A sworn statement relative to certain criminal convictions", .yes, .no, "be signed by the incorporators (See 950 CMR 106.06)", [], (.fact "be signed by the incorporators (See 950 CMR 106.06)"), .review, 302177⟩,
  -- (e) Any date for an annual meeting shall be acceptable to the Division.
  ⟨.duty, "Any date for an annual meeting", .yes, .no, "be acceptable to the Division", [], (.fact "be acceptable to the Division"), .review, 302178⟩,
  -- The Division shall send a copy of the approved Articles ofOrganizationto the corporation within 30 days of approval.
  ⟨.duty, "The Division", .yes, .no, "send a copy of the approved Articles ofOrganizationto the corporation within 30 days of approval", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "send a copy of the approved Articles ofOrganizationto the corporation") (.quantity "elapsed | within 30 days of approval" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 302179⟩,
  -- This copy of the Articles shall be sent in place of the previously used special charter.
  ⟨.duty, "This copy of the Articles", .yes, .no, "be sent in place of the previously used special charter", [], (.fact "be sent in place of the previously used special charter"), .review, 302180⟩,
  -- However, special charters are available to the incorporators upon request and payment of an additional ten dollar fee.
  ⟨.statement, "", .yes, .no, "However, special charters are available to the incorporators upon request and payment of an additional ten dollar fee.", [], (.fact "However, special charters are available to the incorporators upon request and payment of an additional ten dollar fee."), .nonoperative, 302181⟩
]
def art17022 : Article := ⟨17022,"950 CMR 106.03",art17022p0⟩

-- 950 CMR 106.04 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17023p0 : Array Rule := #[
  -- A non-profit corporation may be formed for any one or more of the following purposes pursuant to M.G.L. c. 180, § 4:
  ⟨.permission, "A non-profit corporation", .yes, .no, "be formed for any one or more of the following purposes pursuant to M.G.L. c. 180, § 4", [], (.fact "be formed for any one or more of the following purposes pursuant to M.G.L. c. 180, § 4"), .review, 302182⟩,
  -- (a) For any civic, educational, charitable, benevolent, or religious purpose;
  ⟨.statement, "", .yes, .no, "(a) For any civic, educational, charitable, benevolent, or religious purpose;", [], (.fact "(a) For any civic, educational, charitable, benevolent, or religious purpose;"), .nonoperative, 302183⟩,
  -- (b) For the prosecution of any antiquarian, historical, literary, scientific, medical, chiropractic, artistic, monumental, or musical purpose;
  ⟨.statement, "", .yes, .no, "(b) For the prosecution of any antiquarian, historical, literary, scientific, medical, chiropractic, artistic, monumental, or musical purpose;", [], (.fact "(b) For the prosecution of any antiquarian, historical, literary, scientific, medical, chiropractic, artistic, monumental, or musical purpose;"), .nonoperative, 302184⟩,
  -- (c) For establishing and maintaining libraries;
  ⟨.statement, "", .yes, .no, "(c) For establishing and maintaining libraries;", [], (.fact "(c) For establishing and maintaining libraries;"), .nonoperative, 302185⟩,
  -- (d) For supporting any missionary enterprise having for its object the dissemination of religious or educational instruction in foreign countries;
  ⟨.statement, "", .yes, .no, "(d) For supporting any missionary enterprise having for its object the dissemination of religious or educational instruction in foreign countries;", [], (.fact "(d) For supporting any missionary enterprise having for its object the dissemination of religious or educational instruction in foreign countries;"), .nonoperative, 302186⟩,
  -- (e) For promoting temperance or morality in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(e) For promoting temperance or morality in the Commonwealth;", [], (.fact "(e) For promoting temperance or morality in the Commonwealth;"), .nonoperative, 302187⟩,
  -- (f) For fostering, encouraging, or engaging in athletic exercises or yachting;
  ⟨.statement, "", .yes, .no, "(f) For fostering, encouraging, or engaging in athletic exercises or yachting;", [], (.fact "(f) For fostering, encouraging, or engaging in athletic exercises or yachting;"), .nonoperative, 302188⟩,
  -- (g) For encouraging the raising of choice breeds of domestic animals and poultry;
  ⟨.statement, "", .yes, .no, "(g) For encouraging the raising of choice breeds of domestic animals and poultry;", [], (.fact "(g) For encouraging the raising of choice breeds of domestic animals and poultry;"), .nonoperative, 302189⟩,
  -- (h) The association and accommodation of societies of Free Masons, Odd Fellows, Knights of Pythias or other charitable or social bodies of a like character and purpose;
  ⟨.statement, "", .yes, .no, "(h) The association and accommodation of societies of Free Masons, Odd Fellows, Knights of Pythias or other charitable or social bodies of a like character and purpose;", [], (.fact "(h) The association and accommodation of societies of Free Masons, Odd Fellows, Knights of Pythias or other charitable or social bodies of a like character and purpose;"), .nonoperative, 302190⟩,
  -- (i) For the establishment and maintenance of places for reading rooms, libraries, or social meetings;
  ⟨.statement, "", .yes, .no, "(i) For the establishment and maintenance of places for reading rooms, libraries, or social meetings;", [], (.fact "(i) For the establishment and maintenance of places for reading rooms, libraries, or social meetings;"), .nonoperative, 302191⟩,
  -- (j) For establishing boards of trade, chambers of commerce and bodies of like nature;
  ⟨.statement, "", .yes, .no, "(j) For establishing boards of trade, chambers of commerce and bodies of like nature;", [], (.fact "(j) For establishing boards of trade, chambers of commerce and bodies of like nature;"), .nonoperative, 302192⟩,
  -- (k) For providing non-profit credit counseling services, as defined in M.G.L. c. 180, § 4A;
  ⟨.definition, "For providing non-profit credit counseling services", .yes, .no, "M.G.L. c. 180, § 4A", [], (.fact "M.G.L. c. 180, § 4A"), .review, 302193⟩,
  -- (l) For encouraging agriculture or horticulture;
  ⟨.statement, "", .yes, .no, "(l) For encouraging agriculture or horticulture;", [], (.fact "(l) For encouraging agriculture or horticulture;"), .nonoperative, 302194⟩,
  -- for improving and ornamenting the streets and public squares of any city or town by planting and cultivating ornamental trees therein and also otherwise improving the physical aspects of such city or town and furthering the recreation and enjoyment of the inhabitants thereof.
  ⟨.statement, "", .yes, .no, "for improving and ornamenting the streets and public squares of any city or town by planting and cultivating ornamental trees therein and also otherwise improving the physical aspects of such city or town and furthering the recreation and enjoyment of the inhabitants thereof.", [], (.fact "for improving and ornamenting the streets and public squares of any city or town by planting and cultivating ornamental trees therein and also otherwise improving the physical aspects of such city or town and furthering the recreation and enjoyment of the inhabitants thereof."), .nonoperative, 302195⟩
]
def art17023 : Article := ⟨17023,"950 CMR 106.04",art17023p0⟩

-- 950 CMR 106.05 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17024p0 : Array Rule := #[
  -- M.G.L. c. 180 does not set out in full the various provisions of M.G.L. c. 156B which are made applicable to non-profit corporations.
  ⟨.scope, "M.G.L. c. 180 does not set out in full the various provisions of M.G.L. c. 156B", (.fact "which are made"), .no, "non-profit corporations", [], (.fact "non-profit corporations"), .review, 302196⟩,
  -- However, M.G.L. c. 180, § 10A, specifically states that non-profit corporations shall be subject to the following sections of M.G.L. c. 156B: 6, 8, 10, 11, 14, 32, 35, 37, 38, 43, 49, 56, 57, 58, 59, 68, 69, 102, 104, 105, and 115 except that the provisions of M.G.L. c. 156Bpertainingto stock, stockholders, and the like, shall be applicable as nearly as possible to members of a non-profit corporation.
  ⟨.status, "However, M.G.L. c. 180, § 10A, specifically states", (.both (.fact "subject to the following sections of M.G.L. c. 156B: 6, 8, 10, 11, 14, 32, 35, 37, 38, 43, 49, 56, 57, 58, 59, 68, 69, 102, 104, 105, and 115 except that the provisions of M.G.L. c. 156Bpertainingto stock, stockholders, and the like, shall be applicable as nearly as possible to members of a non-profit corporation") (.fact "that non-profit corporations")), .no, "shall be", [], (.fact "shall be"), .review, 302197⟩
]
def art17024 : Article := ⟨17024,"950 CMR 106.05",art17024p0⟩

-- 950 CMR 106.06 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17025p0 : Array Rule := #[
  -- Under the provisions of M.G.L. c. 180, § 5, the Secretary may initiate a local investigation of incorporators relative to certain criminal convictions, and inthe past the Division has chosen to follow such a policy.
  ⟨.permission, "Under the provisions of M.G.L. c. 180, § 5, the Secretary", .yes, .no, "initiate a local investigation of incorporators relative to certain criminal convictions, and inthe past the Division has chosen to follow such a policy", [], (.fact "initiate a local investigation of incorporators relative to certain criminal convictions, and inthe past the Division has chosen to follow such a policy"), .review, 302198⟩,
  -- In the future, the Division shall dispense with such local investigation provided that the incorporators sign the following statement: "I/We the below signed INCORPORATORS, do hereby certify under the pains and penalties of perjury that I/We have not been convicted of any crimes relating to alcohol or gaming within the past ten years;
  ⟨.duty, "In the future, the Division", (.fact "provided that the incorporators sign the following statement: \"I/We the below signed INCORPORATORS, do hereby certify under the pains and penalties of perjury that I/We have not been convicted of any crimes relating to alcohol or gaming within the past ten years"), .no, "dispense with such local investigation", [], (.fact "dispense with such local investigation"), .review, 302199⟩,
  -- I/We do hereby further certify that to the best of my/our knowledge the above named principal officers have not been similarly convicted.
  ⟨.statement, "", .yes, .no, "I/We do hereby further certify that to the best of my/our knowledge the above named principal officers have not been similarly convicted.", [], (.fact "I/We do hereby further certify that to the best of my/our knowledge the above named principal officers have not been similarly convicted."), .nonoperative, 302200⟩,
  -- If so convicted, explain." The Division shall, however, continue the practice of notifying local authorities as to the original location or change of location of any non-profit corporation as set out in M.G.L. c. 180, §§ 5 and 26.
  ⟨.duty, "explain.\" The Division", (.fact "If so convicted"), .no, "however, continue the practice of notifying local authorities as to the original location or change of location of any non-profit corporation as set out in M.G.L. c. 180, §§ 5 and 26", [], (.fact "however, continue the practice of notifying local authorities as to the original location or change of location of any non-profit corporation as set out in M.G.L. c. 180, §§ 5 and 26"), .review, 302201⟩,
  -- If the local authorities do not object to the locationwithin30 days ofthe date of the notice sent by the Division, the corporation's location or change of location shall be approved.
  ⟨.duty, "the corporation's location or change of location", (.fact "If the local authorities do not object to the locationwithin30 days ofthe date of the notice sent by the Division"), .no, "be approved", [], (.fact "be approved"), .review, 302202⟩,
  -- The local authorities may, however, request in writing that such 30 day period be extended, and the Director in his discretion may agree to a reasonable extension prior to approval.
  ⟨.permission, "The local authorities", .yes, .no, "however, request in writing that such 30 day period be extended, and the Director in his discretion may agree to a reasonable extension prior to approval", [], (.fact "however, request in writing that such 30 day period be extended, and the Director in his discretion may agree to a reasonable extension prior to approval"), .review, 302203⟩
]
def art17025 : Article := ⟨17025,"950 CMR 106.06",art17025p0⟩

-- 950 CMR 106.07 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17026p0 : Array Rule := #[
  -- The name of non-profit corporation, available for corporate use under the laws of the Commonwealth, may be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant.
  ⟨.permission, "The name of non-profit corporation, available for corporate use under the laws of the Commonwealth", .yes, .no, "be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant", [], (.fact "be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant"), .review, 302204⟩,
  -- The fee shall be ten dollars for such a reservation.
  ⟨.duty, "The fee", .yes, .no, "be ten dollars for such a reservation", [], (.fact "be ten dollars for such a reservation"), .review, 302205⟩,
  -- The reservation may be extended by the Division for an additional 30 days upon the written request of the applicant and the payment of an additional ten dollar fee.
  ⟨.permission, "The reservation", (.fact "upon the written request of the applicant and the payment of an additional ten dollar fee"), .no, "be extended by the Division for an additional 30 days", [], (.fact "be extended by the Division for an additional 30 days"), .review, 302206⟩,
  -- A name may be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID bythe Division.
  ⟨.permission, "A name", .yes, .no, "be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID bythe Division", [], (.fact "be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID bythe Division"), .review, 302207⟩,
  -- The reservation of a name becomes effective only upon the receipt bythe Divisionof a written request and the payment of the proper fee.
  ⟨.statement, "", .yes, .no, "The reservation of a name becomes effective only upon the receipt bythe Divisionof a written request and the payment of the proper fee.", [], (.fact "The reservation of a name becomes effective only upon the receipt bythe Divisionof a written request and the payment of the proper fee."), .nonoperative, 302208⟩
]
def art17026 : Article := ⟨17026,"950 CMR 106.07",art17026p0⟩

-- 950 CMR 106.08 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17027p0 : Array Rule := #[
  -- It shall be a policy of the Division to accept for filing and approve non-profit corporations which may have only one director.
  ⟨.construction, "It", .yes, .no, "be a policy of the Division to accept for filing and approve non-profit corporations which may have only one director", [], (.fact "be a policy of the Division to accept for filing and approve non-profit corporations which may have only one director"), .review, 302209⟩
]
def art17027 : Article := ⟨17027,"950 CMR 106.08",art17027p0⟩

-- 950 CMR 106.09 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17028p0 : Array Rule := #[
  -- A non-profit corporation may amend its Articles of Organization at a meeting duly called for the purpose by a vote of two thirds of its members legally qualified to vote.
  ⟨.permission, "A non-profit corporation", .yes, .no, "amend its Articles of Organization at a meeting duly called for the purpose by a vote of two thirds of its members legally qualified to vote", [], (.fact "amend its Articles of Organization at a meeting duly called for the purpose by a vote of two thirds of its members legally qualified to vote"), .draft, 302210⟩,
  -- Such amendments may include a change of purposes, or a change of name, or a restatement of the Articles of Organization.
  ⟨.permission, "Such amendments", .yes, .no, "include a change of purposes, or a change of name, or a restatement of the Articles of Organization", [], (.fact "include a change of purposes, or a change of name, or a restatement of the Articles of Organization"), .review, 302211⟩,
  -- Amendments must be filed with the Division in conformity with the requirements of M.G.L. c. 156B, § 72, and 950 CMR 104.09, and restated Articles of Organization must conform to M.G.L. c. 156B, § 74, and 950 CMR 104.11.
  ⟨.duty, "Amendments", .yes, .no, "be filed with the Division in conformity with the requirements of M.G.L. c. 156B, § 72, and 950 CMR 104.09, and restated Articles of Organization must conform to M.G.L. c. 156B, § 74, and 950 CMR 104.11", [], (.fact "be filed with the Division in conformity with the requirements of M.G.L. c. 156B, § 72, and 950 CMR 104.09, and restated Articles of Organization must conform to M.G.L. c. 156B, § 74, and 950 CMR 104.11"), .review, 302212⟩,
  -- However, no such amendment or restatement shall be approved and filed by the Division:
  ⟨.duty, "However, no such amendment or restatement", .yes, .no, "be approved and filed by the Division", [], (.fact "be approved and filed by the Division"), .review, 302213⟩,
  -- (a) If as a result thereof the name of a non-profit corporation subject to the provisions of M.G.L. c. 180, § 26 would be changed, until after approval of such change by the Division;
  ⟨.statement, "", .yes, .no, "(a) If as a result thereof the name of a non-profit corporation subject to the provisions of M.G.L. c. 180, § 26 would be changed, until after approval of such change by the Division;", [], (.fact "(a) If as a result thereof the name of a non-profit corporation subject to the provisions of M.G.L. c. 180, § 26 would be changed, until after approval of such change by the Division;"), .nonoperative, 302214⟩,
  -- (b) If the purposes change so as to require the approval of another department or officer of the Commonwealth, until after such approval.
  ⟨.statement, "", .yes, .no, "(b) If the purposes change so as to require the approval of another department or officer of the Commonwealth, until after such approval.", [], (.fact "(b) If the purposes change so as to require the approval of another department or officer of the Commonwealth, until after such approval."), .nonoperative, 302215⟩
]
def art17028 : Article := ⟨17028,"950 CMR 106.09",art17028p0⟩

-- 950 CMR 106.10 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17029p0 : Array Rule := #[
  -- As in the case of Articles of Organization, amendments and restated Articles, the requirements relative to consolidation and merger of a nonprofit corporation are based substantially on M.G.L. c. 156B.
  ⟨.statement, "", .yes, .no, "As in the case of Articles of Organization, amendments and restated Articles, the requirements relative to consolidation and merger of a nonprofit corporation are based substantially on M.G.L. c. 156B.", [], (.fact "As in the case of Articles of Organization, amendments and restated Articles, the requirements relative to consolidation and merger of a nonprofit corporation are based substantially on M.G.L. c. 156B."), .nonoperative, 302216⟩,
  -- The applicable sections of M.G.L. c. 156B relative to consolidation and merger are §§ 78, 79, and 80.
  ⟨.statement, "", .yes, .no, "The applicable sections of M.G.L. c. 156B relative to consolidation and merger are §§ 78, 79, and 80.", [], (.fact "The applicable sections of M.G.L. c. 156B relative to consolidation and merger are §§ 78, 79, and 80."), .nonoperative, 302217⟩,
  -- However, no such consolidation or merger shall be approved and filed by the Division:
  ⟨.duty, "However, no such consolidation or merger", .yes, .no, "be approved and filed by the Division", [], (.fact "be approved and filed by the Division"), .review, 302218⟩,
  -- (a) If as a result thereof the name of a constituent corporation subject to the provisions of M.G.L. c. 180, § 26, would be changed, until after approval of such change by the Division;
  ⟨.statement, "", .yes, .no, "(a) If as a result thereof the name of a constituent corporation subject to the provisions of M.G.L. c. 180, § 26, would be changed, until after approval of such change by the Division;", [], (.fact "(a) If as a result thereof the name of a constituent corporation subject to the provisions of M.G.L. c. 180, § 26, would be changed, until after approval of such change by the Division;"), .nonoperative, 302219⟩,
  -- (b) If the purposes of the resulting or surviving corporation are such so as to require the approval of another department or officer of the Commonwealth, until after such approval.
  ⟨.statement, "", .yes, .no, "(b) If the purposes of the resulting or surviving corporation are such so as to require the approval of another department or officer of the Commonwealth, until after such approval.", [], (.fact "(b) If the purposes of the resulting or surviving corporation are such so as to require the approval of another department or officer of the Commonwealth, until after such approval."), .nonoperative, 302220⟩,
  -- Under the provisions of M.G.L. c. 180, § 10, corporations organized under the laws of state other than the Commonwealth may merge into a non-profit corporation organized under M.G.L. c. 180.
  ⟨.permission, "Under the provisions of M.G.L. c. 180, § 10, corporations organized under the laws of state", .yes, (.fact "other than the Commonwealth"), "merge into a non-profit corporation organized under M.G.L. c. 180", [], (.fact "merge into a non-profit corporation organized under M.G.L. c. 180"), .draft, 302221⟩,
  -- However, a corporation organized under M.G.L. c. 180 may not merge into a corporation organized under the laws of another state.
  ⟨.ban, "However, a corporation organized under M.G.L. c. 180", .yes, .no, "merge into a corporation organized under the laws of another state", [], (.fact "merge into a corporation organized under the laws of another state"), .draft, 302222⟩
]
def art17029 : Article := ⟨17029,"950 CMR 106.10",art17029p0⟩

-- 950 CMR 106.11 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17030p0 : Array Rule := #[
  -- A non-profit corporation that is unable to comply with the requirements of M.G.L. 180, §§ 7, or 10, relative to an amendment, restatement of its Articles of Organization, consolidation or merger, may petition the Division for such approval under the terms of M.G.L. c. 180, § 7A.
  ⟨.permission, "A non-profit corporation", (.fact "that is unable to comply with the requirements of M.G.L. 180, §§ 7, or 10, relative to an amendment, restatement of its Articles of Organization, consolidation or merger"), .no, "petition the Division for such approval under the terms of M.G.L. c. 180, § 7A", [], (.fact "petition the Division for such approval under the terms of M.G.L. c. 180, § 7A"), .review, 302223⟩,
  -- The petition shall contain the following information:
  ⟨.duty, "The petition", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 302224⟩,
  -- (a) Statement of the relief sought and the reason for inability to comply;
  ⟨.statement, "", .yes, .no, "(a) Statement of the relief sought and the reason for inability to comply;", [], (.fact "(a) Statement of the relief sought and the reason for inability to comply;"), .nonoperative, 302225⟩,
  -- (b) A list of the officers and members of the non-profit corporation so far as they are known;
  ⟨.statement, "", .yes, .no, "(b) A list of the officers and members of the non-profit corporation so far as they are known;", [], (.fact "(b) A list of the officers and members of the non-profit corporation so far as they are known;"), .nonoperative, 302226⟩,
  -- (c) Signature under penalties of perjury of an officer or member.
  ⟨.statement, "", .yes, .no, "(c) Signature under penalties of perjury of an officer or member.", [], (.fact "(c) Signature under penalties of perjury of an officer or member."), .nonoperative, 302227⟩,
  -- The Director may require the petitioner to supply additional information.
  ⟨.permission, "The Director", .yes, .no, "require the petitioner to supply additional information", [], (.fact "require the petitioner to supply additional information"), .draft, 302228⟩,
  -- Once all the requirements of M.G.L. c. 180, § 7A are satisfactorily met by the non-profit corporation the document shall be approved and filed and treated in all respects as an amendment to or restatement of the Articles of Organization, or as articles of consolidation or merger as the case may be.
  ⟨.duty, "Once all the requirements of M.G.L. c. 180, § 7A are satisfactorily met by the non-profit corporation the document", .yes, .no, "be approved and filed and treated in all respects as an amendment to or restatement of the Articles of Organization, or as articles of consolidation or merger as the case may be", [], (.fact "be approved and filed and treated in all respects as an amendment to or restatement of the Articles of Organization, or as articles of consolidation or merger as the case may be"), .review, 302229⟩
]
def art17030 : Article := ⟨17030,"950 CMR 106.11",art17030p0⟩

-- 950 CMR 106.12 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17031p0 : Array Rule := #[
  -- Under the provisions of M.G.L. c. 180, § 9, any civic, educational, charitable, benevolent, church, or cemetery organization organized under the General Laws, the evidence of corporate existence of which is not on file in the Division, by reason of the destruction of the records or because it was organized before such recording was required, may file such evidence withthe Division.
  ⟨.permission, "Under the provisions of M.G.L. c. 180, § 9, any civic, educational, charitable, benevolent, church, or cemetery organization organized under the General Laws, the evidence of corporate existence of", (.fact "which is not on file in the Division, by reason of the destruction of the records or because it was organized before such recording was required"), .no, "file such evidence withthe Division", [], (.fact "file such evidence withthe Division"), .review, 302230⟩,
  -- Once satisfied of its corporate existence the Division shall approve the evidence submitted, and upon payment of a five dollar ($5.00) fee, issue a certificate of incorporation.
  ⟨.duty, "Once satisfied of its corporate existence the Division", (.fact "upon payment of a five dollar ($5.00) fee, issue a certificate of incorporation"), .no, "approve the evidence submitted, and", [], (.fact "approve the evidence submitted, and"), .review, 302231⟩
]
def art17031 : Article := ⟨17031,"950 CMR 106.12",art17031p0⟩

-- 950 CMR 106.13 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17032p0 : Array Rule := #[
  -- Under the provisions ofM.G.L. c. 180, § 26A, every non-profit corporation shall, annually on or before November 1st, file an Annual Report with the Division.
  ⟨.duty, "Under the provisions ofM.G.L. c. 180, § 26A, every non-profit corporation", .yes, .no, "annually on or before November 1st, file an Annual Report with the Division", [], (.fact "annually on or before November 1st, file an Annual Report with the Division"), .review, 302232⟩,
  -- The clerks of the Division in their examination of the Annual Report have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the Annual Report have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the Annual Report have been directed to check for the following information:"), .nonoperative, 302233⟩,
  -- (a) The name of the non-profit corporation;
  ⟨.statement, "", .yes, .no, "(a) The name of the non-profit corporation;", [], (.fact "(a) The name of the non-profit corporation;"), .nonoperative, 302234⟩,
  -- (b) The location, with street address, of its principal office;
  ⟨.statement, "", .yes, .no, "(b) The location, with street address, of its principal office;", [], (.fact "(b) The location, with street address, of its principal office;"), .nonoperative, 302235⟩,
  -- (c) The date of its last preceding annual meeting;
  ⟨.statement, "", .yes, .no, "(c) The date of its last preceding annual meeting;", [], (.fact "(c) The date of its last preceding annual meeting;"), .nonoperative, 302236⟩,
  -- (d) The names and addresses of all the officers and directors, or officers having the powers of directors, of the non-profit corporation, and the date at which the term of office of each expires.
  ⟨.statement, "", .yes, .no, "(d) The names and addresses of all the officers and directors, or officers having the powers of directors, of the non-profit corporation, and the date at which the term of office of each expires.", [], (.fact "(d) The names and addresses of all the officers and directors, or officers having the powers of directors, of the non-profit corporation, and the date at which the term of office of each expires."), .nonoperative, 302237⟩,
  -- The Annual Report of a non-profit corporation shall be signed and sworn to by its president and treasurer, or its presiding and financial officers having the powers of president and treasurer, and a majority of its directors, or officers having the powers of directors but if such a majority is more than five,then by five at least.
  ⟨.duty, "The Annual Report of a non-profit corporation", (.fact "if such a majority is more than five,then by five at least"), .no, "be signed and sworn to by its president and treasurer, or its presiding and financial officers having the powers of president and treasurer, and a majority of its directors, or officers having the powers of directors but", [], (.fact "be signed and sworn to by its president and treasurer, or its presiding and financial officers having the powers of president and treasurer, and a majority of its directors, or officers having the powers of directors but"), .review, 302238⟩,
  -- The requirement to file such an Annual Report shall not apply to the following:
  ⟨.exceptionRule, "The requirement to file such an Annual Report", .yes, .no, "to the following", [], (.fact "to the following"), .review, 302239⟩,
  -- (a) Church or religious organization;
  ⟨.statement, "", .yes, .no, "(a) Church or religious organization;", [], (.fact "(a) Church or religious organization;"), .nonoperative, 302240⟩,
  -- (b) Non-profit school or college;
  ⟨.statement, "", .yes, .no, "(b) Non-profit school or college;", [], (.fact "(b) Non-profit school or college;"), .nonoperative, 302241⟩,
  -- (c) Corporation organized prior to January 1, 1923 under the General Laws and having the name of a political party as a part of its name;
  ⟨.statement, "", .yes, .no, "(c) Corporation organized prior to January 1, 1923 under the General Laws and having the name of a political party as a part of its name;", [], (.fact "(c) Corporation organized prior to January 1, 1923 under the General Laws and having the name of a political party as a part of its name;"), .nonoperative, 302242⟩,
  -- (d) Charitable hospital; (e) Library association whose real or personal property is exempt from taxation.
  ⟨.exceptionRule, "Charitable hospital; (e) Library association", (.fact "whose real or personal property"), .no, "taxation", [], (.fact "taxation"), .review, 302243⟩
]
def art17032 : Article := ⟨17032,"950 CMR 106.13",art17032p0⟩

-- 950 CMR 106.14 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17033p0 : Array Rule := #[
  -- If a non-profit corporation fails to file its Annual Report for two successive years, the Division shall notify the delinquent corporation by mail of such default.
  ⟨.duty, "the Division", (.fact "If a non-profit corporation fails to file its Annual Report for two successive years"), .no, "notify the delinquent corporation by mail of such default", [], (.fact "notify the delinquent corporation by mail of such default"), .draft, 302244⟩,
  -- If such a non-profit corporation then fails to file its Annual Report within 90 days after the notice of default has been given, its charter may be revoked by the Secretary under the provisions of M.G.L. c. 180, § 26A.
  ⟨.permission, "its charter", (.fact "If such a non-profit corporation then fails to file its Annual Report within 90 days after the notice of default has been given"), .no, "be revoked by the Secretary under the provisions of M.G.L. c. 180, § 26A", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "be revoked by the Secretary under the provisions of M.G.L. c. 180, § 26A"), .review, 302245⟩
]
def art17033 : Article := ⟨17033,"950 CMR 106.14",art17033p0⟩

-- 950 CMR 106.15 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17034p0 : Array Rule := #[
  -- All fees for filing the particular forms to which they pertain shall be paid, prior to filing, by cash, check, draft, or money order made payable to the "CommonwealthofMassachusetts" in accordance with the following: Table 1
  ⟨.duty, "All fees for filing the particular forms to", (.fact "which they pertain"), .no, "be paid, prior to filing, by cash, check, draft, or money order made payable to the \"CommonwealthofMassachusetts\" in accordance with the following: Table 1", [], (.fact "be paid, prior to filing, by cash, check, draft, or money order made payable to the \"CommonwealthofMassachusetts\" in accordance with the following: Table 1"), .review, 302246⟩,
  -- (a) Articles of Organization $30.00
  ⟨.statement, "", .yes, .no, "(a) Articles of Organization $30.00", [], (.fact "(a) Articles of Organization $30.00"), .nonoperative, 302247⟩,
  -- (b) Restated Articles of Organization $30.00
  ⟨.statement, "", .yes, .no, "(b) Restated Articles of Organization $30.00", [], (.fact "(b) Restated Articles of Organization $30.00"), .nonoperative, 302248⟩,
  -- (c) Petition Pursuant to Section 7A $30.00
  ⟨.statement, "", .yes, .no, "(c) Petition Pursuant to Section 7A $30.00", [], (.fact "(c) Petition Pursuant to Section 7A $30.00"), .nonoperative, 302249⟩,
  -- (d) Amendment $10.00 (e) Consolidation or Merger $30.00
  ⟨.statement, "", .yes, .no, "(d) Amendment $10.00 (e) Consolidation or Merger $30.00", [], (.fact "(d) Amendment $10.00 (e) Consolidation or Merger $30.00"), .nonoperative, 302250⟩,
  -- (f) Annual Report $10.00 (g) Reservation of Name $10.00
  ⟨.statement, "", .yes, .no, "(f) Annual Report $10.00 (g) Reservation of Name $10.00", [], (.fact "(f) Annual Report $10.00 (g) Reservation of Name $10.00"), .nonoperative, 302251⟩,
  -- (h) Certificate of Evidence (Rule 4.12) $ 5.00
  ⟨.statement, "", .yes, .no, "(h) Certificate of Evidence (Rule 4.12) $ 5.00", [], (.fact "(h) Certificate of Evidence (Rule 4.12) $ 5.00"), .nonoperative, 302252⟩,
  -- (i) Revival $35.00 The filing fee for all other certificates, statements, or reports required by M.G.L. c. 180 shall be ten dollars for each certificate, statement, or report unless another filing fee is specifically provided therefor.
  ⟨.duty, "Revival $35.00 The filing fee for all other certificates, statements, or reports required by M.G.L. c. 180", .yes, (.fact "unless another filing fee is specifically provided therefor"), "be ten dollars for each certificate, statement, or report", [], (.fact "be ten dollars for each certificate, statement, or report"), .review, 302253⟩,
  -- The Division also issues certain certificates relative to non-profit corporations in accordance with the following: Table 2
  ⟨.statement, "", .yes, .no, "The Division also issues certain certificates relative to non-profit corporations in accordance with the following: Table 2", [], (.fact "The Division also issues certain certificates relative to non-profit corporations in accordance with the following: Table 2"), .nonoperative, 302254⟩,
  -- (1) Certificate of Legal Existence $ 5.00 (short form) (up to one name change)
  ⟨.statement, "", .yes, .no, "(1) Certificate of Legal Existence $ 5.00 (short form) (up to one name change)", [], (.fact "(1) Certificate of Legal Existence $ 5.00 (short form) (up to one name change)"), .nonoperative, 302255⟩,
  -- (2) Certificate of Legal Existence $ 10.00 (2 or more name changes or listing officers)
  ⟨.statement, "", .yes, .no, "(2) Certificate of Legal Existence $ 10.00 (2 or more name changes or listing officers)", [], (.fact "(2) Certificate of Legal Existence $ 10.00 (2 or more name changes or listing officers)"), .nonoperative, 302256⟩,
  -- (3) Long Form Certificates of legal $ 15.00 Existence
  ⟨.statement, "", .yes, .no, "(3) Long Form Certificates of legal $ 15.00 Existence", [], (.fact "(3) Long Form Certificates of legal $ 15.00 Existence"), .nonoperative, 302257⟩,
  -- (4) Certificate of Merger $ 15.00 (5) Certificate of Good Standing $ 10.00 For purposes of this fee schedule, "Item" is defined as any single unit of information listed on a certificate, for example, a change of name or a date of amendment.
  ⟨.definition, "Certificate of Merger $ 15.00 (5) Certificate of Good Standing $ 10.00 For purposes of this fee schedule, \"Item\"", .yes, .no, "any single unit of information listed on a certificate, for example, a change of name or a date of amendment", [], (.fact "any single unit of information listed on a certificate, for example, a change of name or a date of amendment"), .review, 302258⟩
]
def art17034 : Article := ⟨17034,"950 CMR 106.15",art17034p0⟩

-- 950 CMR 106.16 https://www.mass.gov/regulations/950-CMR-10600-non-profit-corporations
def art17035p0 : Array Rule := #[
  -- The records of the Division pertaining to non-profit corporations shall be available for public inspection during regular business hours.
  ⟨.duty, "The records of the Division pertaining to non-profit corporations", .yes, .no, "be available for public inspection during regular business hours", [], (.fact "be available for public inspection during regular business hours"), .review, 302259⟩,
  -- REGULATORY AUTHORITY 950 CMR 106.00: M.G.L. c. 180.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 106.00: M.G.L. c. 180.", [], (.fact "REGULATORY AUTHORITY 950 CMR 106.00: M.G.L. c. 180."), .nonoperative, 302260⟩
]
def art17035 : Article := ⟨17035,"950 CMR 106.16",art17035p0⟩

-- 950 CMR 107.01 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17036p0 : Array Rule := #[
  -- The regulations in 950 CMR 107.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 181, concerning foreign corporations.
  ⟨.statement, "", .yes, .no, "The regulations in 950 CMR 107.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 181, concerning foreign corporations.", [], (.fact "The regulations in 950 CMR 107.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 181, concerning foreign corporations."), .nonoperative, 302261⟩
]
def art17036 : Article := ⟨17036,"950 CMR 107.01",art17036p0⟩

-- 950 CMR 107.02 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17037p0 : Array Rule := #[
  -- For the purposes of 950 CMR 107.00 and the forms issued to implement it, unless the context otherwise indicates: "foreign corporation" means a corporation that has been established, organized, or chartered under laws other than those of the Commonwealth.
  ⟨.definition, "For the purposes of 950 CMR 107.00 and the forms issued to implement it", .yes, (.either (.fact "unless the context otherwise indicates: \"foreign corporation\"") (.fact "other than those of the Commonwealth")), "a corporation that has been established, organized, or chartered under laws", [], (.fact "a corporation that has been established, organized, or chartered under laws"), .review, 302262⟩
]
def art17037 : Article := ⟨17037,"950 CMR 107.02",art17037p0⟩

-- 950 CMR 107.03 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17038p0 : Array Rule := #[
  -- Every foreign corporation within ten days after it commences doing business in the Commonwealth shall file with the Division, a Foreign Corporation Certificate.
  ⟨.duty, "Every foreign corporation within ten days after it commences doing business in the Commonwealth", .yes, .no, "file with the Division, a Foreign Corporation Certificate", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "file with the Division, a Foreign Corporation Certificate"), .draft, 302263⟩,
  -- The clerks of the Division in their examination of the Foreign Corporation Certificate have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the Foreign Corporation Certificate have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the Foreign Corporation Certificate have been directed to check for the following information:"), .nonoperative, 302264⟩,
  -- (a) Exact name of the foreign corporation;
  ⟨.statement, "", .yes, .no, "(a) Exact name of the foreign corporation;", [], (.fact "(a) Exact name of the foreign corporation;"), .nonoperative, 302265⟩,
  -- (b) Location of its principal office;
  ⟨.statement, "", .yes, .no, "(b) Location of its principal office;", [], (.fact "(b) Location of its principal office;"), .nonoperative, 302266⟩,
  -- (c) Brief description of its activities within the Commonwealth;
  ⟨.statement, "", .yes, .no, "(c) Brief description of its activities within the Commonwealth;", [], (.fact "(c) Brief description of its activities within the Commonwealth;"), .nonoperative, 302267⟩,
  -- (d) Location of its local office, if any;
  ⟨.statement, "", .yes, .no, "(d) Location of its local office, if any;", [], (.fact "(d) Location of its local office, if any;"), .nonoperative, 302268⟩,
  -- (e) Name and address of its resident agent, if any;
  ⟨.statement, "", .yes, .no, "(e) Name and address of its resident agent, if any;", [], (.fact "(e) Name and address of its resident agent, if any;"), .nonoperative, 302269⟩,
  -- (f) Names and addresses of its president, treasurer, clerk or secretary, and directors;
  ⟨.statement, "", .yes, .no, "(f) Names and addresses of its president, treasurer, clerk or secretary, and directors;", [], (.fact "(f) Names and addresses of its president, treasurer, clerk or secretary, and directors;"), .nonoperative, 302270⟩,
  -- (g) Date of its fiscal year; (h) Date of its organization;
  ⟨.statement, "", .yes, .no, "(g) Date of its fiscal year; (h) Date of its organization;", [], (.fact "(g) Date of its fiscal year; (h) Date of its organization;"), .nonoperative, 302271⟩,
  -- (i) Jurisdiction under the laws of which it is organized;
  ⟨.statement, "", .yes, .no, "(i) Jurisdiction under the laws of which it is organized;", [], (.fact "(i) Jurisdiction under the laws of which it is organized;"), .nonoperative, 302272⟩,
  -- (j) Statement of the fees imposed by the laws of the State wherein it is incorporated upon Massachusetts corporations doing business in that State.
  ⟨.statement, "", .yes, .no, "(j) Statement of the fees imposed by the laws of the State wherein it is incorporated upon Massachusetts corporations doing business in that State.", [], (.fact "(j) Statement of the fees imposed by the laws of the State wherein it is incorporated upon Massachusetts corporations doing business in that State."), .nonoperative, 302273⟩,
  -- The Foreign Corporation Certificate shall be signed under penalties of perjurybythe president or vice-president and clerk or assistant clerk, or secretaryor anassistant secretary.
  ⟨.duty, "The Foreign Corporation Certificate", .yes, .no, "be signed under penalties of perjurybythe president or vice-president and clerk or assistant clerk, or secretaryor anassistant secretary", [], (.fact "be signed under penalties of perjurybythe president or vice-president and clerk or assistant clerk, or secretaryor anassistant secretary"), .review, 302274⟩,
  -- In addition, through the ForeignCorporationCertificate the foreign corporation shall appoint the Secretary to be its attorney upon whom the services of legal process may be made in certain matters (See 950 CMR 112.00).
  ⟨.duty, "In addition, through the ForeignCorporationCertificate the foreign corporation", (.fact "upon whom the services of legal process may be made in certain matters (See 950 CMR 112.00)"), .no, "appoint the Secretary to be its attorney", [], (.fact "appoint the Secretary to be its attorney"), .review, 302275⟩
]
def art17038 : Article := ⟨17038,"950 CMR 107.03",art17038p0⟩

-- 950 CMR 107.04 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17039p0 : Array Rule := #[
  -- Every foreign corporation shall file with the Division an Amended Foreign Corporation Certificate within 60 days of the effective date of any of the following changes in the Foreign Corporation Certificate:
  ⟨.duty, "Every foreign corporation", .yes, .no, "file with the Division an Amended Foreign Corporation Certificate within 60 days of the effective date of any of the following changes in the Foreign Corporation Certificate", [⟨"within 60 days",.le,60,1,"day"⟩], (.both (.fact "file with the Division an Amended Foreign Corporation Certificate") (.quantity "elapsed | within 60 days of the effective date of any of the following changes in the Foreign Corporation Certificate" ⟨"within 60 days",.le,60,1,"day"⟩)), .review, 302276⟩,
  -- (a) Change of name; (b) Change of principal office;
  ⟨.statement, "", .yes, .no, "(a) Change of name; (b) Change of principal office;", [], (.fact "(a) Change of name; (b) Change of principal office;"), .nonoperative, 302277⟩,
  -- (c) Change in description of corporate activities.
  ⟨.statement, "", .yes, .no, "(c) Change in description of corporate activities.", [], (.fact "(c) Change in description of corporate activities."), .nonoperative, 302278⟩,
  -- All certificates of condition must be filed up-to-date before any amendments will be accepted for filing with the Division.
  ⟨.duty, "All certificates of condition", .yes, .no, "be filed up-to-date before any amendments will be accepted for filing with the Division", [], (.fact "be filed up-to-date before any amendments will be accepted for filing with the Division"), .review, 302279⟩,
  -- The Amended Foreign Corporation Certificate shall be signed under penalties of perjury by the president or a vice-president and a clerk or an assistant clerk, or a secretary or an assistant secretary of the foreign corporation.
  ⟨.duty, "The Amended Foreign Corporation Certificate", .yes, .no, "be signed under penalties of perjury by the president or a vice-president and a clerk or an assistant clerk, or a secretary or an assistant secretary of the foreign corporation", [], (.fact "be signed under penalties of perjury by the president or a vice-president and a clerk or an assistant clerk, or a secretary or an assistant secretary of the foreign corporation"), .review, 302280⟩
]
def art17039 : Article := ⟨17039,"950 CMR 107.04",art17039p0⟩

-- 950 CMR 107.05 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17040p0 : Array Rule := #[
  -- Every foreign corporation doing business in the Commonwealth shall annually file with the Division, withinsixmonths of the close of its fiscal year, a certificate of condition.
  ⟨.duty, "Every foreign corporation doing business in the Commonwealth", .yes, .no, "annually file with the Division, withinsixmonths of the close of its fiscal year, a certificate of condition", [], (.fact "annually file with the Division, withinsixmonths of the close of its fiscal year, a certificate of condition"), .draft, 302281⟩,
  -- The clerks of the Division in their examination of the certificate of condition have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the certificate of condition have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the certificate of condition have been directed to check for the following information:"), .nonoperative, 302282⟩,
  -- (a) Exact name of the foreign corporation;
  ⟨.statement, "", .yes, .no, "(a) Exact name of the foreign corporation;", [], (.fact "(a) Exact name of the foreign corporation;"), .nonoperative, 302283⟩,
  -- (b) Location of its principal office;
  ⟨.statement, "", .yes, .no, "(b) Location of its principal office;", [], (.fact "(b) Location of its principal office;"), .nonoperative, 302284⟩,
  -- (c) Location of its local office, if any;
  ⟨.statement, "", .yes, .no, "(c) Location of its local office, if any;", [], (.fact "(c) Location of its local office, if any;"), .nonoperative, 302285⟩,
  -- (d) Name and address of its resident agent, if any;
  ⟨.statement, "", .yes, .no, "(d) Name and address of its resident agent, if any;", [], (.fact "(d) Name and address of its resident agent, if any;"), .nonoperative, 302286⟩,
  -- (e) Names and addresses of its president, treasurer, and clerk or secretary and all the directors and date upon which the term of office of each expires;
  ⟨.statement, "", .yes, .no, "(e) Names and addresses of its president, treasurer, and clerk or secretary and all the directors and date upon which the term of office of each expires;", [], (.fact "(e) Names and addresses of its president, treasurer, and clerk or secretary and all the directors and date upon which the term of office of each expires;"), .nonoperative, 302287⟩,
  -- (f) Amount of capital stock authorized and issued, including the number and par value, if any, of its shares, and the amount paid thereon;
  ⟨.statement, "", .yes, .no, "(f) Amount of capital stock authorized and issued, including the number and par value, if any, of its shares, and the amount paid thereon;", [], (.fact "(f) Amount of capital stock authorized and issued, including the number and par value, if any, of its shares, and the amount paid thereon;"), .nonoperative, 302288⟩,
  -- The certificate of condition of a foreign corporation shall be signed under penalties of perjury by a responsible officer of the corporation.
  ⟨.duty, "The certificate of condition of a foreign corporation", .yes, .no, "be signed under penalties of perjury by a responsible officer of the corporation", [], (.fact "be signed under penalties of perjury by a responsible officer of the corporation"), .review, 302289⟩,
  -- Photocopies of certificates of condition are acceptable for filing with the Division, however, photocopied signatures are NOT acceptable.
  ⟨.statement, "", .yes, .no, "Photocopies of certificates of condition are acceptable for filing with the Division, however, photocopied signatures are NOT acceptable.", [], (.fact "Photocopies of certificates of condition are acceptable for filing with the Division, however, photocopied signatures are NOT acceptable."), .nonoperative, 302290⟩,
  -- All information on the certificate of condition may be copied, and that copy filed, but the signatures must be original.
  ⟨.permission, "All information on the certificate of condition", .yes, .no, "be copied, and that copy filed, but the signatures must be original", [], (.fact "be copied, and that copy filed, but the signatures must be original"), .review, 302291⟩,
  -- The Division shall accept for filing with certificate of condition only the section or sections of the foreign corporation's Annual Report that deal with the requirements of the certificate of condition.
  ⟨.duty, "The Division", .yes, .no, "accept for filing with certificate of condition only the section or sections of the foreign corporation's Annual Report that deal with the requirements of the certificate of condition", [], (.fact "accept for filing with certificate of condition only the section or sections of the foreign corporation's Annual Report that deal with the requirements of the certificate of condition"), .review, 302292⟩,
  -- The foreign corporation should NOT send its entire Annual Report to the Division for filing with the certificate of condition.
  ⟨.procedure, "The foreign corporation", .yes, .no, "send its entire Annual Report to the Division for filing with the certificate of condition", [], (.fact "send its entire Annual Report to the Division for filing with the certificate of condition"), .review, 302293⟩
]
def art17040 : Article := ⟨17040,"950 CMR 107.05",art17040p0⟩

-- 950 CMR 107.06 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17041p0 : Array Rule := #[
  -- Extensions for the filing of certificates of condition of foreign corporations may be granted by the Division upon receipt of a written request and only for good and adequate cause.
  ⟨.permission, "Extensions for the filing of certificates of condition of foreign corporations", (.fact "upon receipt of a written request and only for good and adequate cause"), .no, "be granted by the Division", [], (.fact "be granted by the Division"), .review, 302294⟩,
  -- Extensions may only be granted for a maximum of 60 days.
  ⟨.permission, "Extensions", .yes, .no, "only be granted for a maximum of 60 days", [], (.fact "only be granted for a maximum of 60 days"), .review, 302295⟩
]
def art17041 : Article := ⟨17041,"950 CMR 107.06",art17041p0⟩

-- 950 CMR 107.07 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17042p0 : Array Rule := #[
  -- The name of a foreign corporation, available for corporate use under the laws of the Commonwealth, may be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant.
  ⟨.permission, "The name of a foreign corporation, available for corporate use under the laws of the Commonwealth", .yes, .no, "be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant", [], (.fact "be reserved for a period of 30 days by the filing of a written application or request to reserve a specific name signed by the applicant"), .review, 302296⟩,
  -- The fee shall be two dollars for such a reservation.
  ⟨.duty, "The fee", .yes, .no, "be two dollars for such a reservation", [], (.fact "be two dollars for such a reservation"), .review, 302297⟩,
  -- The reservation may be extended by the Division for an additional 30 days upon the written request of the applicant and the payment of an additional two dollar fee.
  ⟨.permission, "The reservation", (.fact "upon the written request of the applicant and the payment of an additional two dollar fee"), .no, "be extended by the Division for an additional 30 days", [], (.fact "be extended by the Division for an additional 30 days"), .review, 302298⟩,
  -- A name may be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID by the Division.
  ⟨.permission, "A name", .yes, .no, "be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID by the Division", [], (.fact "be checked relative to its availability for use by telephone but a name may NOT be reserved by a telephone request, and any such attempted reservation shall be considered INVALID by the Division"), .review, 302299⟩,
  -- The reservation of a name becomes effective onlyuponthe receipt bythe Division of a written request and the payment of the proper fee.
  ⟨.statement, "", .yes, .no, "The reservation of a name becomes effective onlyuponthe receipt bythe Division of a written request and the payment of the proper fee.", [], (.fact "The reservation of a name becomes effective onlyuponthe receipt bythe Division of a written request and the payment of the proper fee."), .nonoperative, 302300⟩
]
def art17042 : Article := ⟨17042,"950 CMR 107.07",art17042p0⟩

-- 950 CMR 107.08 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17043p0 : Array Rule := #[
  -- In the event of a controversy arising over the use ofa particular name bya foreigncorporation, all the parties involved have a right to a hearing before the Division pursuant to M.G.L. c. 181, § 5.
  ⟨.right, "In the event of a controversy arising over the use ofa particular name bya foreigncorporation, all the parties involved", .yes, .no, "a hearing before the Division pursuant to M.G.L. c. 181, § 5", [], (.fact "a hearing before the Division pursuant to M.G.L. c. 181, § 5"), .review, 302301⟩,
  -- The protest must be inwriting and must be filed with the Division within 30 days after the date when aninitialcertificate, or anamended certificate effecting change of name, of the foreign corporation has been filed with the Division.
  ⟨.duty, "The protest", (.fact "when aninitialcertificate, or anamended certificate effecting change of name, of the foreign corporation has been filed with the Division"), .no, "be inwriting and must be filed with the Division within 30 days after the date", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be inwriting") (.fact "be filed with the Division within 30 days after the date")), .review, 302302⟩,
  -- The regulations governing the hearing procedures followed by the Division are established by 950 CMR 101.00 ("Rules for Adjudicatory Proceedings Conducted by the Corporations Division" which were adopted July 22, 1975).
  ⟨.definition, "The regulations governing the hearing procedures followed by the Division", .yes, .no, "950 CMR 101.00 (\"Rules for Adjudicatory Proceedings Conducted by the Corporations Division\" which were adopted July 22, 1975)", [], (.fact "950 CMR 101.00 (\"Rules for Adjudicatory Proceedings Conducted by the Corporations Division\" which were adopted July 22, 1975)"), .review, 302303⟩,
  -- These Rules are available from the Division upon request and payment of a 60¢ fee.
  ⟨.statement, "", .yes, .no, "These Rules are available from the Division upon request and payment of a 60¢ fee.", [], (.fact "These Rules are available from the Division upon request and payment of a 60¢ fee."), .nonoperative, 302304⟩
]
def art17043 : Article := ⟨17043,"950 CMR 107.08",art17043p0⟩

-- 950 CMR 107.09 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17044p0 : Array Rule := #[
  -- A foreign corporation no longer doing business in the Commonwealth may withdraw from the Commonwealth by filing with the Division a Certificate of Withdrawal.
  ⟨.permission, "A foreign corporation no longer doing business in the Commonwealth", .yes, .no, "withdraw from the Commonwealth by filing with the Division a Certificate of Withdrawal", [], (.fact "withdraw from the Commonwealth by filing with the Division a Certificate of Withdrawal"), .draft, 302305⟩,
  -- The clerks of the Division in their examination of the Certificate of Withdrawal have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the Certificate of Withdrawal have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the Certificate of Withdrawal have been directed to check for the following information:"), .nonoperative, 302306⟩,
  -- (a) Exact name of the foreign corporation;
  ⟨.statement, "", .yes, .no, "(a) Exact name of the foreign corporation;", [], (.fact "(a) Exact name of the foreign corporation;"), .nonoperative, 302307⟩,
  -- (b) Location of its principal office;
  ⟨.statement, "", .yes, .no, "(b) Location of its principal office;", [], (.fact "(b) Location of its principal office;"), .nonoperative, 302308⟩,
  -- (c) Names and addresses of its president, treasurer, clerk or secretary and directors;
  ⟨.statement, "", .yes, .no, "(c) Names and addresses of its president, treasurer, clerk or secretary and directors;", [], (.fact "(c) Names and addresses of its president, treasurer, clerk or secretary and directors;"), .nonoperative, 302309⟩,
  -- (d) Date of its fiscal year; (e) Statement that the foreign corporation is not doing business in the Commonwealth.
  ⟨.statement, "", .yes, .no, "(d) Date of its fiscal year; (e) Statement that the foreign corporation is not doing business in the Commonwealth.", [], (.fact "(d) Date of its fiscal year; (e) Statement that the foreign corporation is not doing business in the Commonwealth."), .nonoperative, 302310⟩,
  -- The Certificate of Withdrawal shall be signed under penalties of perjury by the president or a vice-president, and the clerk or an assistant clerk or the secretary or an assistant secretary or, if the foreign corporation is in the hands of a receiver or trustee, by such receiver or trustee.
  ⟨.duty, "The Certificate of Withdrawal", (.fact "if the foreign corporation is in the hands of a receiver or trustee, by such receiver or trustee"), .no, "be signed under penalties of perjury by the president or a vice-president, and the clerk or an assistant clerk or the secretary or an assistant secretary or", [], (.fact "be signed under penalties of perjury by the president or a vice-president, and the clerk or an assistant clerk or the secretary or an assistant secretary or"), .review, 302311⟩,
  -- The Certificate of Withdrawal shall be accompanied by a certificate from the Commissioner of Corporations and Taxation that all taxes due and payable to the Commonwealth have been paid.
  ⟨.duty, "The Certificate of Withdrawal", .yes, .no, "be accompanied by a certificate from the Commissioner of Corporations and Taxation that all taxes due and payable to the Commonwealth have been paid", [], (.fact "be accompanied by a certificate from the Commissioner of Corporations and Taxation that all taxes due and payable to the Commonwealth have been paid"), .review, 302312⟩,
  -- In addition, all certificates of condition must be filed up-to-date with the Division before the Certificate of Withdrawal may be accepted by the Division.
  ⟨.duty, "In addition, all certificates of condition", .yes, .no, "be filed up-to-date with the Division before the Certificate of Withdrawal may be accepted by the Division", [], (.fact "be filed up-to-date with the Division before the Certificate of Withdrawal may be accepted by the Division"), .review, 302313⟩
]
def art17044 : Article := ⟨17044,"950 CMR 107.09",art17044p0⟩

-- 950 CMR 107.10 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17045p0 : Array Rule := #[
  -- Every foreign corporation which fails to file a Foreign Corporation Certificate as required by M.G.L. c. 181, § 4, and 950 CMR 107.03, or an Amended Foreign Corporation Certificate as required by M.G.L. c. 181, § 4, and 950 CMR 107.04, shall be fined not more than $500.00 for each such failure and for each year that such failure shall continue.
  ⟨.duty, "Every foreign corporation", (.fact "which fails to file a Foreign Corporation Certificate as required by M.G.L. c. 181, § 4, and 950 CMR 107.03, or an Amended Foreign Corporation Certificate as required by M.G.L. c. 181, § 4, and 950 CMR 107.04"), .no, "be fined not more than $500.00 for each such failure and for each year that such failure shall continue", [], (.fact "be fined not more than $500.00 for each such failure and for each year that such failure shall continue"), .review, 302314⟩,
  -- Every foreign corporation which fails to file an annual report of condition as required by M.G.L. c. 181, § 4, and 950 CMR 107.05, and then fails to file after proper notice is served in accordance with M.G.L. c. 182, § 9, shallbe fined not more thantendollars for each day for fifteen days after the expiration of the 30-day grace period granted by M.G.L. c. 182, § 9, and not more than $200.00 for each day thereafter during which such default continues, or any lesser sum that the court may deem just and equitable.
  ⟨.permission, "Every foreign corporation", (.fact "which fails to file an annual report of condition as required by M.G.L. c. 181, § 4, and 950 CMR 107.05, and then fails to file after proper notice is served in accordance with M.G.L. c. 182, § 9, shallbe fined not more thantendollars for each day for fifteen days after the expiration of the 30-day grace period granted by M.G.L. c. 182, § 9, and not more than $200.00 for each day thereafter during which such default continues, or any lesser sum that the court"), .no, "deem just and equitable", [], (.fact "deem just and equitable"), .review, 302315⟩,
  -- The Supreme Judicial Court in Suffolk County may issue an injunction restraining further prosecution of the business of the foreign corporation, and further exercise of any corporate rights, privileges or franchises in the Commonwealth, until such penalties, as described above, with interest and cost have been paid and untilthe foreigncorporationhas filed the required certificates or reports.
  ⟨.permission, "The Supreme Judicial Court in Suffolk County", .yes, .no, "issue an injunction restraining further prosecution of the business of the foreign corporation, and further exercise of any corporate rights, privileges or franchises in the Commonwealth, until such penalties, as described above, with interest and cost have been paid and untilthe foreigncorporationhas filed the required certificates or reports", [], (.fact "issue an injunction restraining further prosecution of the business of the foreign corporation, and further exercise of any corporate rights, privileges or franchises in the Commonwealth, until such penalties, as described above, with interest and cost have been paid and untilthe foreigncorporationhas filed the required certificates or reports"), .review, 302316⟩,
  -- Whoever knowingly makes, executes, files or publishes any report or statement required by law of the Commonwealth or of another state or country to be made, executed, filed, or published by a foreign corporation, which report or statement is false inanymaterialrepresentationshallbe punished by a fine of not more than $5,000.00 or by imprisonment for not more than three years, or both, pursuant to M.G.L. c. 181, §§ 13 and 14.
  ⟨.statement, "", .yes, .no, "Whoever knowingly makes, executes, files or publishes any report or statement required by law of the Commonwealth or of another state or country to be made, executed, filed, or published by a foreign corporation, which report or statement is false inanymaterialrepresentationshallbe punished by a fine of not more than $5,000.00 or by imprisonment for not more than three years, or both, pursuant to M.G.L. c. 181, §§ 13 and 14.", [⟨"not more than three years",.le,3,1,"year"⟩], (.fact "Whoever knowingly makes, executes, files or publishes any report or statement required by law of the Commonwealth or of another state or country to be made, executed, filed, or published by a foreign corporation, which report or statement is false inanymaterialrepresentationshallbe punished by a fine of not more than $5,000.00 or by imprisonment for not more than three years, or both, pursuant to M.G.L. c. 181, §§ 13 and 14."), .nonoperative, 302317⟩
]
def art17045 : Article := ⟨17045,"950 CMR 107.10",art17045p0⟩

-- 950 CMR 107.11 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17046p0 : Array Rule := #[
  -- All fees for filing the particular forms to which they pertain shall be paid, prior to filing, by cash, check, draft, or money order made payable to the "CommonwealthofMassachusetts"inaccordance with the following: Table 1
  ⟨.duty, "All fees for filing the particular forms to", (.fact "which they pertain"), .no, "be paid, prior to filing, by cash, check, draft, or money order made payable to the \"CommonwealthofMassachusetts\"inaccordance with the following: Table 1", [], (.fact "be paid, prior to filing, by cash, check, draft, or money order made payable to the \"CommonwealthofMassachusetts\"inaccordance with the following: Table 1"), .review, 302318⟩,
  -- (a) Foreign Corporation $250.00 Minimum Certificate (See M.G.L. c. 181, § 8)
  ⟨.statement, "", .yes, .no, "(a) Foreign Corporation $250.00 Minimum Certificate (See M.G.L. c. 181, § 8)", [], (.fact "(a) Foreign Corporation $250.00 Minimum Certificate (See M.G.L. c. 181, § 8)"), .nonoperative, 302319⟩,
  -- (b) Amended Foreign Corporation $ 75.00 Certificate
  ⟨.statement, "", .yes, .no, "(b) Amended Foreign Corporation $ 75.00 Certificate", [], (.fact "(b) Amended Foreign Corporation $ 75.00 Certificate"), .nonoperative, 302320⟩,
  -- (c) Certificate of Withdrawal $ 75.00
  ⟨.statement, "", .yes, .no, "(c) Certificate of Withdrawal $ 75.00", [], (.fact "(c) Certificate of Withdrawal $ 75.00"), .nonoperative, 302321⟩,
  -- (d) Reservation of Name $ 10.00 The Division also issues certain certificates relative to foreign corporations in accordance with the following: Table 2
  ⟨.statement, "", .yes, .no, "(d) Reservation of Name $ 10.00 The Division also issues certain certificates relative to foreign corporations in accordance with the following: Table 2", [], (.fact "(d) Reservation of Name $ 10.00 The Division also issues certain certificates relative to foreign corporations in accordance with the following: Table 2"), .nonoperative, 302322⟩,
  -- (a) Certificate of Registration $ 5.00
  ⟨.statement, "", .yes, .no, "(a) Certificate of Registration $ 5.00", [], (.fact "(a) Certificate of Registration $ 5.00"), .nonoperative, 302323⟩,
  -- (b) Certificate of Registration $ 10.00 (with one name change)
  ⟨.statement, "", .yes, .no, "(b) Certificate of Registration $ 10.00 (with one name change)", [], (.fact "(b) Certificate of Registration $ 10.00 (with one name change)"), .nonoperative, 302324⟩,
  -- (c) Certificate of Good Standing $ 10.00
  ⟨.statement, "", .yes, .no, "(c) Certificate of Good Standing $ 10.00", [], (.fact "(c) Certificate of Good Standing $ 10.00"), .nonoperative, 302325⟩,
  -- (d) Certificate of Withdrawal $ 10.00
  ⟨.statement, "", .yes, .no, "(d) Certificate of Withdrawal $ 10.00", [], (.fact "(d) Certificate of Withdrawal $ 10.00"), .nonoperative, 302326⟩
]
def art17046 : Article := ⟨17046,"950 CMR 107.11",art17046p0⟩

-- 950 CMR 107.12 https://www.mass.gov/regulations/950-CMR-10700-foreign-corporations
def art17047p0 : Array Rule := #[
  -- Therecords of the Division pertaining to foreign corporations shall beavailableforpublicinspection during regular business hours.
  ⟨.duty, "Therecords of the Division pertaining to foreign corporations", .yes, .no, "beavailableforpublicinspection during regular business hours", [], (.fact "beavailableforpublicinspection during regular business hours"), .draft, 302327⟩,
  -- REGULATORY AUTHORITY 950 CMR 107.00: M.G.L. c. 181.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 107.00: M.G.L. c. 181.", [], (.fact "REGULATORY AUTHORITY 950 CMR 107.00: M.G.L. c. 181."), .nonoperative, 302328⟩
]
def art17047 : Article := ⟨17047,"950 CMR 107.12",art17047p0⟩

-- 950 CMR 108.01 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17048p0 : Array Rule := #[
  -- (I) 950 CMR 108.00 describes the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 109: Limited Partnerships.
  ⟨.purpose, "950 CMR 108.00", .yes, .no, "the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 109: Limited Partnerships", [], (.fact "the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 109: Limited Partnerships"), .review, 302329⟩,
  -- (2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of Massachusetts General Laws pertaining to limited partnerships.
  ⟨.statement, "", .yes, .no, "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of Massachusetts General Laws pertaining to limited partnerships.", [], (.fact "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of Massachusetts General Laws pertaining to limited partnerships."), .nonoperative, 302330⟩,
  -- The chief executive officer of the Corporations Division has the title, "Director of the Corporations Division".
  ⟨.statement, "", .yes, .no, "The chief executive officer of the Corporations Division has the title, \"Director of the Corporations Division\".", [], (.fact "The chief executive officer of the Corporations Division has the title, \"Director of the Corporations Division\"."), .nonoperative, 302331⟩,
  -- The Director may, subject to the approval of the Secretary, make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes.
  ⟨.permission, "The Director", (.fact "subject to the approval of the Secretary"), .no, "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes", [], (.fact "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes"), .review, 302332⟩,
  -- The Director is empowered to hear, examine and investigate matters subject to the provisions of the Massachusetts General Laws.
  ⟨.statement, "", .yes, .no, "The Director is empowered to hear, examine and investigate matters subject to the provisions of the Massachusetts General Laws.", [], (.fact "The Director is empowered to hear, examine and investigate matters subject to the provisions of the Massachusetts General Laws."), .nonoperative, 302333⟩,
  -- (3) From time to time, the Director may authorize any exceptions to 950 CMR 108.00 with respect to any specific requirement provided that such exceptions to 950 CMR I 08.00 are in conformity with the provisions of the Massachusetts General Laws.
  ⟨.permission, "From time to time, the Director", (.fact "provided that such exceptions to 950 CMR I 08.00 are in conformity with the provisions of the Massachusetts General Laws"), .no, "authorize any exceptions to 950 CMR 108.00 with respect to any specific requirement", [], (.fact "authorize any exceptions to 950 CMR 108.00 with respect to any specific requirement"), .review, 302334⟩
]
def art17048 : Article := ⟨17048,"950 CMR 108.01",art17048p0⟩

-- 950 CMR 108.02 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17049p0 : Array Rule := #[
  -- For the purposes of950 CMR 108.00, the following words and abbreviations shall, unless the context otherwise indicates, have the following meanings: 10/30/09 950 CMR · 367 Foreign Entity means an entity formed under a law other than the laws of the Commonwealth, including without limitation, any state, country or jurisdiction.
  ⟨.duty, "For the purposes of950 CMR 108.00, the following words and abbreviations", .yes, (.either (.fact "unless the context otherwise indicates") (.fact "other than the laws of the Commonwealth, including without limitation, any state, country or jurisdiction")), "have the following meanings: 10/30/09 950 CMR · 367 Foreign Entity means an entity formed under a law", [], (.fact "have the following meanings: 10/30/09 950 CMR · 367 Foreign Entity means an entity formed under a law"), .review, 302335⟩,
  -- For purposes of 950 CMR I 08.00, the term foreign entity includes limited partnership, limited liability companies, business trusts and corporations, including business, professional and non-profit corporations.
  ⟨.inclusion, "For purposes of 950 CMR I 08.00, the term foreign entity", .yes, .no, "limited partnership, limited liability companies, business trusts and corporations, including business, professional and non-profit corporations", [], (.fact "limited partnership, limited liability companies, business trusts and corporations, including business, professional and non-profit corporations"), .review, 302336⟩,
  -- Foreign Limited Partnership means a partnership formed under a law other than that of the Commonwealth, including \vithout limitation, any state, country or jurisdiction, and denominated as such under the laws of such state, foreign country or other foreign jurisdiction.
  ⟨.definition, "Foreign Limited Partnership", .yes, (.fact "other than that of the Commonwealth, including \\vithout limitation, any state, country or jurisdiction, and denominated as such under the laws of such state, foreign country or other foreign jurisdiction"), "a partnership formed under a law", [], (.fact "a partnership formed under a law"), .review, 302337⟩,
  -- General Partner means a person who has been admitted to a limited partnership as a general partner in accordance with the partnership agreement and named in the certificate of limited partnership as a general partner.
  ⟨.definition, "General Partner", .yes, .no, "a person who has been admitted to a limited partnership as a general partner in accordance with the partnership agreement and named in the certificate of limited partnership as a general partner", [], (.fact "a person who has been admitted to a limited partnership as a general partner in accordance with the partnership agreement and named in the certificate of limited partnership as a general partner"), .review, 302338⟩,
  -- Limited Partner means a person who has been admitted to a limited partnership as a limited partner in accordance with the partnership agreement.
  ⟨.definition, "Limited Partner", .yes, .no, "a person who has been admitted to a limited partnership as a limited partner in accordance with the partnership agreement", [], (.fact "a person who has been admitted to a limited partnership as a limited partner in accordance with the partnership agreement"), .draft, 302339⟩,
  -- Limited Partnership and Domestic Limited Partnership means a partnership formed by two or more persons under the laws of the Commonwealth and having one or more general partners and one or more limited partners.
  ⟨.definition, "Limited Partnership and Domestic Limited Partnership", .yes, .no, "a partnership formed by two or more persons under the laws of the Commonwealth and having one or more general partners and one or more limited partners", [], (.fact "a partnership formed by two or more persons under the laws of the Commonwealth and having one or more general partners and one or more limited partners"), .review, 302340⟩,
  -- Other Business Entity means a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156D.
  ⟨.definition, "Other Business Entity", .yes, .no, "a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156D", [], (.fact "a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156D"), .review, 302341⟩,
  -- Subdivision D, § 1 .40, an association or a trust as defined in M.G .L. c. 182, § 1 of that has filed a copy of its declaration of trust with the Division, a foreign partnership whether general or limited as defined respectively in M.G.L. c. 108A, § 6 and M.G.L. c. 109, § 1 and a domestic or foreign limited liability company as defined in M.G.L. c. 156C, § 2. means a limited or general partner.
  ⟨.definition, "Subdivision D, § 1 .40, an association or a trust as defined in M.G .L. c. 182, § 1 of", (.fact "that has filed a copy of its declaration of trust with the Division, a foreign partnership whether general or limited as defined respectively in M.G.L. c. 108A, § 6 and M.G.L. c. 109, § 1 and a domestic or foreign limited liability company as defined in M.G.L. c. 156C, § 2"), .no, "a limited or general partner", [], (.fact "a limited or general partner"), .review, 302342⟩,
  -- Personal Information means any information concerning an individual not required by law or regulation to be included in a document.
  ⟨.definition, "Personal Information", .yes, .no, "any information concerning an individual not required by law or regulation to be included in a document", [], (.fact "any information concerning an individual not required by law or regulation to be included in a document"), .review, 302343⟩,
  -- Examples of such information include social security number, driver's license number and date of birth.
  ⟨.inclusion, "Examples of such information", .yes, .no, "social security number, driver's license number and date of birth", [], (.fact "social security number, driver's license number and date of birth"), .review, 302344⟩,
  -- It may include residential address if such is not required by law.
  ⟨.permission, "It", (.fact "if such is not required by law"), .no, "include residential address", [], (.fact "include residential address"), .review, 302345⟩,
  -- Records means the records required to be maintained by a limited partnership pursuant to M.G.L. C. 109, § 5.
  ⟨.definition, "Records", .yes, .no, "the records required to be maintained by a limited partnership pursuant to M.G.L. C. 109, § 5", [], (.fact "the records required to be maintained by a limited partnership pursuant to M.G.L. C. 109, § 5"), .review, 302346⟩,
  -- Singular and Plural Forms - singular nouns shall include plural nouns and plural nouns shall include the singular unless the context otherwise requires.
  ⟨.inclusion, "Singular and Plural Forms - singular nouns", .yes, (.fact "unless the context otherwise requires"), "plural nouns and plural nouns shall include the singular", [], (.fact "plural nouns and plural nouns shall include the singular"), .review, 302347⟩
]
def art17049 : Article := ⟨17049,"950 CMR 108.02",art17049p0⟩

-- 950 CMR 108.03 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17050p0 : Array Rule := #[
  -- Documents shall be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Partnership Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512.
  ⟨.duty, "Documents", .yes, .no, "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Partnership Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512", [], (.fact "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Partnership Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512"), .review, 302348⟩,
  -- If the document is mailed, the envelope shall clearly identify the type of document enclosed.
  ⟨.duty, "the envelope", (.fact "If the document is mailed"), .no, "clearly identify the type of document enclosed", [], (.fact "clearly identify the type of document enclosed"), .draft, 302349⟩,
  -- Documents submitted to any other area of the office or to any district office will not be considered received until received by the Division at the address noted above.
  ⟨.construction, "Documents submitted to any other area of the office or to any district office", .yes, .no, "be considered received until received by the Division at the address noted above", [], (.fact "be considered received until received by the Division at the address noted above"), .review, 302350⟩
]
def art17050 : Article := ⟨17050,"950 CMR 108.03",art17050p0⟩

-- 950 CMR 108.04 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17051p0 : Array Rule := #[
  -- (1) The Division also offers online services at the Division's website.
  ⟨.statement, "", .yes, .no, "(1) The Division also offers online services at the Division's website.", [], (.fact "(1) The Division also offers online services at the Division's website."), .nonoperative, 302351⟩,
  -- Services offered online include filing documents, ordering certificates and certified copies and searching Division records.
  ⟨.inclusion, "Services offered online", .yes, .no, "filing documents, ordering certificates and certified copies and searching Division records", [], (.fact "filing documents, ordering certificates and certified copies and searching Division records"), .review, 302352⟩,
  -- (2) General inqumes to the Division may also be made by electronic mail to corpinfo@sec.state.ma.us.
  ⟨.permission, "General inqumes to the Division", .yes, .no, "also be made by electronic mail to corpinfo@sec.state.ma.us", [], (.fact "also be made by electronic mail to corpinfo@sec.state.ma.us"), .draft, 302353⟩,
  -- Electronic mail cannot be used to file limited partnership documents, request certificates, certified copies or searches of the records.
  ⟨.ban, "Electronic mail", .yes, .no, "be used to file limited partnership documents, request certificates, certified copies or searches of the records", [], (.fact "be used to file limited partnership documents, request certificates, certified copies or searches of the records"), .review, 302354⟩
]
def art17051 : Article := ⟨17051,"950 CMR 108.04",art17051p0⟩

-- 950 CMR 108.05 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17052p0 : Array Rule := #[
  -- (1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.", [], (.fact "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays."), .nonoperative, 302355⟩,
  -- The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.", [], (.fact "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays."), .nonoperative, 302356⟩,
  -- (2) Authorized facsimile and electronic transmissions may be made 24 hours per day, 365 days per year, except for scheduled maintenance and unscheduled interruptions of service.
  ⟨.permission, "Authorized facsimile and electronic transmissions", .yes, (.fact "except for scheduled maintenance and unscheduled interruptions of service"), "be made 24 hours per day, 365 days per year", [], (.fact "be made 24 hours per day, 365 days per year"), .review, 302357⟩,
  -- I 08.06: General Filing Requirements
  ⟨.statement, "", .yes, .no, "I 08.06: General Filing Requirements", [], (.fact "I 08.06: General Filing Requirements"), .nonoperative, 302358⟩,
  -- (1) A document shall be submitted in the English language except that a limited partnership's name need not be in English if\\Titten in English letters or Arabic or Roman numerals.
  ⟨.duty, "A document", .yes, (.fact "except that a limited partnership's name need not be in English if\\\\Titten in English letters or Arabic or Roman numerals"), "be submitted in the English language", [], (.fact "be submitted in the English language"), .review, 302359⟩,
  -- (2) A document shall be typed or printed.
  ⟨.duty, "A document", .yes, .no, "be typed or printed", [], (.fact "be typed or printed"), .review, 302360⟩,
  -- It may not be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 109 and 950 CMR 108.00.
  ⟨.ban, "It", .yes, .no, "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 109 and 950 CMR 108.00", [], (.fact "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 109 and 950 CMR 108.00"), .review, 302361⟩,
  -- It may also contain other information relevant to the business affairs of the limited partnership, except that the Division, in its discretion, may reject or redact a document containing any personal information.
  ⟨.permission, "It", .yes, (.fact "except that the Division, in its discretion, may reject or redact a document containing any personal information"), "also contain other information relevant to the business affairs of the limited partnership", [], (.fact "also contain other information relevant to the business affairs of the limited partnership"), .review, 302362⟩,
  -- ( 4) The execution of a certificate by a general partner constitutes an affirmation, under penalties of perjury, that the facts stated therein are true.
  ⟨.statement, "", .yes, .no, "( 4) The execution of a certificate by a general partner constitutes an affirmation, under penalties of perjury, that the facts stated therein are true.", [], (.fact "( 4) The execution of a certificate by a general partner constitutes an affirmation, under penalties of perjury, that the facts stated therein are true."), .nonoperative, 302363⟩,
  -- (a) An original certificate of limited partnership must be signed by all general partners;
  ⟨.duty, "An original certificate of limited partnership", .yes, .no, "be signed by all general partners", [], (.fact "be signed by all general partners"), .review, 302364⟩,
  -- (b) A certificate of amendment must be signed by at least one general partner and by each other general partner designated in the certificate as a new general partner;
  ⟨.duty, "A certificate of amendment", .yes, .no, "be signed by at least one general partner and by each other general partner designated in the certificate as a new general partner", [], (.fact "be signed by at least one general partner and by each other general partner designated in the certificate as a new general partner"), .review, 302365⟩,
  -- and (c) A certificate of cancellation must be signed by all general partners.
  ⟨.duty, "and (c) A certificate of cancellation", .yes, .no, "be signed by all general partners", [], (.fact "be signed by all general partners"), .review, 302366⟩,
  -- (5) .Any person may sign a certificate as an attorney-in-fact, but a power of attorney to sign a certificate relating to the admission of a general partner must specifically describe the admission.
  ⟨.permission, "Any person", .yes, .no, "sign a certificate as an attorney-in-fact, but a power of attorney to sign a certificate relating to the admission of a general partner must specifically describe the admission", [], (.fact "sign a certificate as an attorney-in-fact, but a power of attorney to sign a certificate relating to the admission of a general partner must specifically describe the admission"), .review, 302367⟩,
  -- (6) A foreign entity that is a general partner of a domestic limited partnership or of a foreign limited partnership doing business in the Commonwealth, must register to do business with the Corporations Division by filing an Application for Registration pursuant to M.G .L. c. 109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D §, 15.03 and M.G.L. c. 182.
  ⟨.duty, "A foreign entity", (.fact "that is a general partner of a domestic limited partnership or of a foreign limited partnership doing business in the Commonwealth"), .no, "register to do business with the Corporations Division by filing an Application for Registration pursuant to M.G .L. c. 109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D §, 15.03 and M.G.L. c. 182", [], (.fact "register to do business with the Corporations Division by filing an Application for Registration pursuant to M.G .L. c. 109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D §, 15.03 and M.G.L. c. 182"), .review, 302368⟩
]
def art17052 : Article := ⟨17052,"950 CMR 108.05",art17052p0⟩

-- 950 CMR 108.07 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17053p0 : Array Rule := #[
  -- The Division may supply forms for documents required to be filed with the Division.
  ⟨.permission, "The Division", .yes, .no, "supply forms for documents required to be filed with the Division", [], (.fact "supply forms for documents required to be filed with the Division"), .draft, 302369⟩,
  -- The use of official forms is optional.
  ⟨.statement, "", .yes, .no, "The use of official forms is optional.", [], (.fact "The use of official forms is optional."), .nonoperative, 302370⟩,
  -- Copies of the forms are available on the Division's website.
  ⟨.statement, "", .yes, .no, "Copies of the forms are available on the Division's website.", [], (.fact "Copies of the forms are available on the Division's website."), .nonoperative, 302371⟩,
  -- Any document submitted to the Division not on an official form must be on standard size paper, 8½ by I 1 inches and follow the format specifications contained in 950 CMR 108.00.
  ⟨.duty, "Any document submitted to the Division not on an official form", .yes, .no, "be on standard size paper, 8½ by I 1 inches and follow the format specifications contained in 950 CMR 108.00", [], (.fact "be on standard size paper, 8½ by I 1 inches and follow the format specifications contained in 950 CMR 108.00"), .review, 302372⟩,
  -- The minimum font size is ten. A document which does not comply with size requirements, format specifications or font size will be rejected.
  ⟨.procedure, "The minimum font size is ten. A document", (.fact "which does not comply with size requirements, format specifications or font size"), .no, "be rejected", [], (.fact "be rejected"), .review, 302373⟩
]
def art17053 : Article := ⟨17053,"950 CMR 108.07",art17053p0⟩

-- 950 CMR 108.08 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17054p0 : Array Rule := #[
  -- Documents submitted to the Division need not be accompanied by a duplicate original.
  ⟨.statement, "", .yes, .no, "Documents submitted to the Division need not be accompanied by a duplicate original.", [], (.fact "Documents submitted to the Division need not be accompanied by a duplicate original."), .nonoperative, 302374⟩,
  -- If a duplicate original is submitted, the Division will return the filed duplicate original by mail to the filer only if the filer has provided a self-addressed postage pre-paid return envelope.
  ⟨.procedure, "the Division", (.both (.fact "If a duplicate original is submitted") (.fact "only if the filer has provided a self-addressed postage pre-paid return envelope")), .no, "return the filed duplicate original by mail to the filer", [], (.fact "return the filed duplicate original by mail to the filer"), .review, 302375⟩,
  -- If the Secretary finds that the document submitted to him complies with law, he shall endorse on the document the word "filed" and the day, month, year and time of filing.
  ⟨.duty, "he", (.fact "If the Secretary finds that the document submitted to him complies with law"), .no, "endorse on the document the word \"filed\" and the day, month, year and time of filing", [], (.fact "endorse on the document the word \"filed\" and the day, month, year and time of filing"), .review, 302376⟩,
  -- A copy of all filed documents may be obtained from the Division's website.
  ⟨.permission, "A copy of all filed documents", .yes, .no, "be obtained from the Division's website", [], (.fact "be obtained from the Division's website"), .review, 302377⟩
]
def art17054 : Article := ⟨17054,"950 CMR 108.08",art17054p0⟩

-- 950 CMR 108.09 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17055p0 : Array Rule := #[
  -- A document may be tendered for filing by:
  ⟨.permission, "A document", .yes, .no, "be tendered for filing by", [], (.fact "be tendered for filing by"), .review, 302378⟩,
  -- (1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;
  ⟨.statement, "", .yes, .no, "(1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;", [], (.fact "(1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;"), .nonoperative, 302379⟩,
  -- (2) postal service delivery addressed One Ashburton Place, Room 1717, Boston, MA 02108;
  ⟨.statement, "", .yes, .no, "(2) postal service delivery addressed One Ashburton Place, Room 1717, Boston, MA 02108;", [], (.fact "(2) postal service delivery addressed One Ashburton Place, Room 1717, Boston, MA 02108;"), .nonoperative, 302380⟩,
  -- (3) facsimile delivery in a manner authorized by the Division on its website;
  ⟨.statement, "", .yes, .no, "(3) facsimile delivery in a manner authorized by the Division on its website;", [], (.fact "(3) facsimile delivery in a manner authorized by the Division on its website;"), .nonoperative, 302381⟩,
  -- or (4) electronic transmission in the manner authorized by the Division on its website.
  ⟨.statement, "", .yes, .no, "or (4) electronic transmission in the manner authorized by the Division on its website.", [], (.fact "or (4) electronic transmission in the manner authorized by the Division on its website."), .nonoperative, 302382⟩
]
def art17055 : Article := ⟨17055,"950 CMR 108.09",art17055p0⟩

-- 950 CMR 108.10 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17056p0 : Array Rule := #[
  -- Documents are effective on the date approved by the Division, unless M.G.L. c. 109 authorizes and the document specifies a later effective date, which shall be a date certain.
  ⟨.construction, "Documents are effective on the date approved by the Division", (.fact "which"), (.fact "unless M.G.L. c. 109 authorizes and the document specifies a later effective date"), "be a date certain", [], (.fact "be a date certain"), .review, 302383⟩
]
def art17056 : Article := ⟨17056,"950 CMR 108.10",art17056p0⟩

-- 950 CMR 108.11 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17057p0 : Array Rule := #[
  -- (1) In order to form a domestic limited partnership, all general partners must execute a certificate of limited partnership.
  ⟨.duty, "In order to form a domestic limited partnership, all general partners", .yes, .no, "execute a certificate of limited partnership", [], (.fact "execute a certificate of limited partnership"), .draft, 302384⟩,
  -- The certificate shall set forth in the order provided in 950 CMR 108.1 l(l)(a) through (g):
  ⟨.duty, "The certificate", .yes, .no, "set forth in the order provided in 950 CMR 108.1 l(l)(a) through (g)", [], (.fact "set forth in the order provided in 950 CMR 108.1 l(l)(a) through (g)"), .review, 302385⟩,
  -- (a) the name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the name of the limited partnership;", [], (.fact "(a) the name of the limited partnership;"), .nonoperative, 302386⟩,
  -- (b) the general character of its business;
  ⟨.statement, "", .yes, .no, "(b) the general character of its business;", [], (.fact "(b) the general character of its business;"), .nonoperative, 302387⟩,
  -- (c) the street address of the office in the Commonwealth at which its records will be maintained;
  ⟨.procedure, "the street address of the office in the Commonwealth at", (.fact "which its records"), .no, "be maintained", [], (.fact "be maintained"), .review, 302388⟩,
  -- ( d) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 109, § 4 and the agent's written consent to the appointment either on the certificate or attached thereto.
  ⟨.statement, "", .yes, .no, "( d) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 109, § 4 and the agent's written consent to the appointment either on the certificate or attached thereto.", [], (.fact "( d) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 109, § 4 and the agent's written consent to the appointment either on the certificate or attached thereto."), .nonoperative, 302389⟩,
  -- ( e) the name of each general partner and, if different from the office location, their business address.
  ⟨.statement, "", .yes, .no, "( e) the name of each general partner and, if different from the office location, their business address.", [], (.fact "( e) the name of each general partner and, if different from the office location, their business address."), .nonoperative, 302390⟩,
  -- (f) the latest date of dissolution, which shall be a date certain;
  ⟨.construction, "the latest date of dissolution", (.fact "which"), .no, "be a date certain", [], (.fact "be a date certain"), .review, 302391⟩,
  -- and (g) any other matters the general partners determine to include therein.
  ⟨.inclusion, "and (g) any other matters the general partners determine to", .yes, .no, "therein", [], (.fact "therein"), .review, 302392⟩,
  -- The fee for filing the certificate of limited partnership shall be $200.00.
  ⟨.duty, "The fee for filing the certificate of limited partnership", .yes, .no, "be $200.00", [], (.fact "be $200.00"), .review, 302393⟩,
  -- (2) A limited partnership is formed at the time offiling of the certificate oflimited partnership with the Division or at any later time specified in the certificate oflimited partnership if, in either case, there has been substantial compliance with the requirements ofM.G.L. c. 109, § 8.
  ⟨.statement, "", .yes, .no, "(2) A limited partnership is formed at the time offiling of the certificate oflimited partnership with the Division or at any later time specified in the certificate oflimited partnership if, in either case, there has been substantial compliance with the requirements ofM.G.L. c. 109, § 8.", [], (.fact "(2) A limited partnership is formed at the time offiling of the certificate oflimited partnership with the Division or at any later time specified in the certificate oflimited partnership if, in either case, there has been substantial compliance with the requirements ofM.G.L. c. 109, § 8."), .nonoperative, 302394⟩
]
def art17057 : Article := ⟨17057,"950 CMR 108.11",art17057p0⟩

-- 950 CMR 108.12 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17058p0 : Array Rule := #[
  -- (1) The name of the limited partnership:
  ⟨.statement, "", .yes, .no, "(1) The name of the limited partnership:", [], (.fact "(1) The name of the limited partnership:"), .nonoperative, 302395⟩,
  -- (a) shall contain the words "limited partnership" without abbreviation;
  ⟨.duty, "", .yes, .no, "contain the words \"limited partnership\" without abbreviation", [], (.fact "contain the words \"limited partnership\" without abbreviation"), .review, 302396⟩,
  -- (b) may not contain the name or surname of a limited partner unless it is also the surname of a general partner, or prior to the admission of the limited partner, the business had been carried on under a name in which his surname appeared;
  ⟨.ban, "", .yes, (.fact "unless it is also the surname of a general partner, or prior to the admission of the limited partner, the business had been carried on under a name in which his surname appeared"), "contain the name or surname of a limited partner", [], (.fact "contain the name or surname of a limited partner"), .review, 302397⟩,
  -- (c) may not indicate that the partnership is organized other than for a purpose stated in a certificate oflimited partnership;
  ⟨.ban, "", .yes, (.fact "other than for a purpose stated in a certificate oflimited partnership"), "indicate that the partnership is organized", [], (.fact "indicate that the partnership is organized"), .review, 302398⟩,
  -- and (d) may not be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division, except with the written consent of the corporation, limited partnership, limited liability company, business trust or owner of the mark previously filed with the Division. l 08. l 2: continued
  ⟨.construction, "and (d)", .yes, (.fact "except with the written consent of the corporation, limited partnership, limited liability company, business trust or owner of the mark previously filed with the Division. l 08. l 2: continued"), "be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division", [], (.fact "be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division"), .review, 302399⟩,
  -- (2) Any person intending to organize a limited partnership, any domestic limited partnership or foreign limited partnership registered in the Commonwealth or any foreign limited liability company intending to register in the Commonwealth may reserve the exclusive right to use a name, if available under the laws of the Commonwealth.
  ⟨.permission, "Any person intending to organize a limited partnership, any domestic limited partnership or foreign limited partnership registered in the Commonwealth or any foreign limited liability company intending to register in the Commonwealth", (.fact "if available under the laws of the Commonwealth"), .no, "reserve the exclusive right to use a name", [], (.fact "reserve the exclusive right to use a name"), .review, 302400⟩,
  -- The reservation shall be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant.
  ⟨.duty, "The reservation", .yes, .no, "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant", [], (.fact "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant"), .review, 302401⟩,
  -- The application must be accompanied by a $30.00 filing fee.
  ⟨.duty, "The application", .yes, .no, "be accompanied by a $30.00 filing fee", [], (.fact "be accompanied by a $30.00 filing fee"), .review, 302402⟩,
  -- The name shall be reserved for a period of 60 days.
  ⟨.duty, "The name", .yes, .no, "be reserved for a period of 60 days", [], (.fact "be reserved for a period of 60 days"), .review, 302403⟩,
  -- The reservation may be extended for an additional 60 day period upon written request of the applicant and payment of an additional $30.00 fee.
  ⟨.permission, "The reservation", (.fact "upon written request of the applicant and payment of an additional $30.00 fee"), .no, "be extended for an additional 60 day period", [], (.fact "be extended for an additional 60 day period"), .review, 302404⟩,
  -- The right to the exclusive use of a reserved name may be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of$30.00.
  ⟨.permission, "The right to the exclusive use of a reserved name", .yes, .no, "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of$30.00", [], (.fact "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of$30.00"), .review, 302405⟩,
  -- (1) Each domestic and foreign limited partnership authorized to transact business in the Commonwealth must continuously maintain a resident agent and office in the Commonwealth.
  ⟨.duty, "Each domestic and foreign limited partnership authorized to transact business in the Commonwealth", .yes, .no, "continuously maintain a resident agent and office in the Commonwealth", [], (.fact "continuously maintain a resident agent and office in the Commonwealth"), .review, 302406⟩,
  -- (2) The office address of the resident agent must be a street address.
  ⟨.construction, "The office address of the resident agent", .yes, .no, "be a street address", [], (.fact "be a street address"), .review, 302407⟩,
  -- A post office address is not sufficient.
  ⟨.statement, "", .yes, .no, "A post office address is not sufficient.", [], (.fact "A post office address is not sufficient."), .nonoperative, 302408⟩,
  -- (3) The resident agent may be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth.
  ⟨.permission, "The resident agent", .yes, .no, "be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth", [], (.fact "be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth"), .review, 302409⟩,
  -- (4) A domestic limited partnership or a foreign limited partnership authorized to transact business in the Commonwealth shall change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address.
  ⟨.duty, "A domestic limited partnership or a foreign limited partnership authorized to transact business in the Commonwealth", .yes, .no, "change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address", [], (.fact "change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address"), .review, 302410⟩,
  -- Such certificate shall set forth:
  ⟨.duty, "Such certificate", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302411⟩,
  -- (a) the exact name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the limited partnership;", [], (.fact "(a) the exact name of the limited partnership;"), .nonoperative, 302412⟩,
  -- (b) the current street address of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the current street address of the resident agent;", [], (.fact "(b) the current street address of the resident agent;"), .nonoperative, 302413⟩,
  -- ( c) the new street address of the resident agent;
  ⟨.statement, "", .yes, .no, "( c) the new street address of the resident agent;", [], (.fact "( c) the new street address of the resident agent;"), .nonoperative, 302414⟩,
  -- (d) the name of the current resident agent;
  ⟨.statement, "", .yes, .no, "(d) the name of the current resident agent;", [], (.fact "(d) the name of the current resident agent;"), .nonoperative, 302415⟩,
  -- ( e) the name of the new resident agent if the current resident is to be changed;
  ⟨.statement, "", .yes, .no, "( e) the name of the new resident agent if the current resident is to be changed;", [], (.fact "( e) the name of the new resident agent if the current resident is to be changed;"), .nonoperative, 302416⟩,
  -- and (f) the new resident agent's ~Titten consent to the appointment if the certificate sets forth the name of a new resident agent.
  ⟨.purpose, "and (f) the new resident agent's ~Titten consent to the appointment", (.fact "if the certificate"), .no, "the name of a new resident agent", [], (.fact "the name of a new resident agent"), .review, 302417⟩,
  -- (5) A resident agent shall change his street address for any domestic limited partnership or foreign limited partnership authorized to transact business in the Commonwealth for which he is a resident by filing a statement of change of resident office.
  ⟨.duty, "A resident agent", .yes, .no, "change his street address for any domestic limited partnership or foreign limited partnership authorized to transact business in the Commonwealth for which he is a resident by filing a statement of change of resident office", [], (.fact "change his street address for any domestic limited partnership or foreign limited partnership authorized to transact business in the Commonwealth for which he is a resident by filing a statement of change of resident office"), .review, 302418⟩
]
def art17058p1 : Array Rule := #[
  -- The statement of change shall set forth:
  ⟨.duty, "The statement of change", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302419⟩,
  -- (a) the name of the agent; (b) the exact name of each domestic or foreign limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the name of the agent; (b) the exact name of each domestic or foreign limited partnership;", [], (.fact "(a) the name of the agent; (b) the exact name of each domestic or foreign limited partnership;"), .nonoperative, 302420⟩,
  -- (c) the current office address; ( d) the new office address;
  ⟨.statement, "", .yes, .no, "(c) the current office address; ( d) the new office address;", [], (.fact "(c) the current office address; ( d) the new office address;"), .nonoperative, 302421⟩,
  -- and ( e) a certification that each limited partnership listed herein has been notified in writing of the change as required by M.G.L. c.109, §§ 4 and 52.
  ⟨.statement, "", .yes, .no, "and ( e) a certification that each limited partnership listed herein has been notified in writing of the change as required by M.G.L. c.109, §§ 4 and 52.", [], (.fact "and ( e) a certification that each limited partnership listed herein has been notified in writing of the change as required by M.G.L. c.109, §§ 4 and 52."), .nonoperative, 302422⟩,
  -- The Statement of Change must be signed by the resident agent.
  ⟨.duty, "The Statement of Change", .yes, .no, "be signed by the resident agent", [], (.fact "be signed by the resident agent"), .review, 302423⟩,
  -- It is effective on the time and date approved by the Division.
  ⟨.commencement, "It", .yes, .no, "on the time and date approved by the Division", [], (.fact "on the time and date approved by the Division"), .review, 302424⟩,
  -- ( 6) A resident agent shall resign his appointment by filing a statement of resignation with the Division.
  ⟨.duty, "( 6) A resident agent", .yes, .no, "resign his appointment by filing a statement of resignation with the Division", [], (.fact "resign his appointment by filing a statement of resignation with the Division"), .draft, 302425⟩,
  -- The statement of resignation shall set forth:
  ⟨.duty, "The statement of resignation", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302426⟩,
  -- (a) the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(a) the name of the resident agent;", [], (.fact "(a) the name of the resident agent;"), .nonoperative, 302427⟩,
  -- (b) the exact name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(b) the exact name of the limited partnership;", [], (.fact "(b) the exact name of the limited partnership;"), .nonoperative, 302428⟩,
  -- (c) the current office address of the resident agent;
  ⟨.statement, "", .yes, .no, "(c) the current office address of the resident agent;", [], (.fact "(c) the current office address of the resident agent;"), .nonoperative, 302429⟩,
  -- ( d) a statement that the agent hereby resigns his appointment as resident agent of the limited partnership;
  ⟨.statement, "", .yes, .no, "( d) a statement that the agent hereby resigns his appointment as resident agent of the limited partnership;", [], (.fact "( d) a statement that the agent hereby resigns his appointment as resident agent of the limited partnership;"), .nonoperative, 302430⟩,
  -- I 08.13: continued (e) a statement indicating whether the resident agent office address will be discontinued;
  ⟨.procedure, "I 08.13: continued (e) a statement indicating whether the resident agent office address", .yes, .no, "be discontinued", [], (.fact "be discontinued"), .review, 302431⟩,
  -- and (f) a statement that a copy of the resignation has been furnished to the limited partnership.
  ⟨.statement, "", .yes, .no, "and (f) a statement that a copy of the resignation has been furnished to the limited partnership.", [], (.fact "and (f) a statement that a copy of the resignation has been furnished to the limited partnership."), .nonoperative, 302432⟩,
  -- The statement of resignation must be signed by the resident agent.
  ⟨.duty, "The statement of resignation", .yes, .no, "be signed by the resident agent", [], (.fact "be signed by the resident agent"), .review, 302433⟩,
  -- The signature may be original or facsimile.
  ⟨.permission, "The signature", .yes, .no, "be original or facsimile", [], (.fact "be original or facsimile"), .review, 302434⟩,
  -- The resignation, and if applicable, the discontinuance of the office address, shall be effective on the 31 st day after the date on which the statement was filed.
  ⟨.construction, "The resignation, and the discontinuance of the office address", (.fact "if applicable"), .no, "be effective on the 31 st day after the date on which the statement was filed", [], (.fact "be effective on the 31 st day after the date on which the statement was filed"), .review, 302435⟩
]
def art17058 : Article := ⟨17058,"950 CMR 108.12",(art17058p0 ++ art17058p1)⟩

-- 950 CMR 108.14 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17059p0 : Array Rule := #[
  -- Each limited partnership shall file an annual report with the Division on or before the anniversary date of the filing of its original certificate of partnership.
  ⟨.duty, "Each limited partnership", .yes, .no, "file an annual report with the Division on or before the anniversary date of the filing of its original certificate of partnership", [], (.fact "file an annual report with the Division on or before the anniversary date of the filing of its original certificate of partnership"), .review, 302436⟩,
  -- The report shall be titled "Annual Report", specify the year, contain, in the order provided in 950 CMR I 08.11, all information required to be included in the certificate, and any other matters the general partners determine to include therein.
  ⟨.duty, "The report", .yes, .no, "be titled \"Annual Report\", specify the year, contain, in the order provided in 950 CMR I 08.11, all information required to be included in the certificate, and any other matters the general partners determine to include therein", [], (.fact "be titled \"Annual Report\", specify the year, contain, in the order provided in 950 CMR I 08.11, all information required to be included in the certificate, and any other matters the general partners determine to include therein"), .review, 302437⟩,
  -- The annual report may amend any information in the certificate, except that any change pertaining to resident agent or office must be made as provided in 950 CMR I 08.13.
  ⟨.permission, "The annual report", .yes, (.fact "except that any change pertaining to resident agent or office must be made as provided in 950 CMR I 08.13"), "amend any information in the certificate", [], (.fact "amend any information in the certificate"), .review, 302438⟩,
  -- The report shall specifically identify each amendment and must be signed in the manner set forth in 950 CMR I 08.6( 4)(b ).
  ⟨.duty, "The report", .yes, .no, "specifically identify each amendment and must be signed in the manner set forth in 950 CMR I 08.6( 4)(b )", [], (.both (.fact "specifically identify each amendment") (.fact "be signed in the manner set forth in 950 CMR I 08.6( 4)(b )")), .review, 302439⟩,
  -- The annual report shall be accompanied by a fee of $500.00.
  ⟨.duty, "The annual report", .yes, .no, "be accompanied by a fee of $500.00", [], (.fact "be accompanied by a fee of $500.00"), .review, 302440⟩,
  -- I 08.15: Certificate of Amendment
  ⟨.statement, "", .yes, .no, "I 08.15: Certificate of Amendment", [], (.fact "I 08.15: Certificate of Amendment"), .nonoperative, 302441⟩,
  -- (I) A certificate of limited partnership may be amended by filing a certificate of amendment with the Division.
  ⟨.permission, "A certificate of limited partnership", .yes, .no, "be amended by filing a certificate of amendment with the Division", [], (.fact "be amended by filing a certificate of amendment with the Division"), .review, 302442⟩,
  -- An amendment to the certificate must be made within 30 days after the following events to reflect:
  ⟨.duty, "An amendment to the certificate", .yes, .no, "be made within 30 days after the following events to reflect", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be made") (.quantity "elapsed | within 30 days after the following events to reflect" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 302443⟩,
  -- (a) the admission of a new general partner;
  ⟨.statement, "", .yes, .no, "(a) the admission of a new general partner;", [], (.fact "(a) the admission of a new general partner;"), .nonoperative, 302444⟩,
  -- (b) the withdrawal of a general partner;
  ⟨.statement, "", .yes, .no, "(b) the withdrawal of a general partner;", [], (.fact "(b) the withdrawal of a general partner;"), .nonoperative, 302445⟩,
  -- or (c) the continuation of the business as provided in M.G.L. c. 109, § 44 after the event of withdrawal of a general partner.
  ⟨.statement, "", .yes, .no, "or (c) the continuation of the business as provided in M.G.L. c. 109, § 44 after the event of withdrawal of a general partner.", [], (.fact "or (c) the continuation of the business as provided in M.G.L. c. 109, § 44 after the event of withdrawal of a general partner."), .nonoperative, 302446⟩,
  -- (2) A general partner who becomes aware that any statement in a certificate of limited partnership was false when made, or that any matter described in the certificate limited partnership has changed, making the certificate false in any material respect, shall promptly amend the certificate to correct such matter, except that any change pertaining to the resident agent or office of the resident agent shall be made as provided in 9 50 CMR 108 .13.
  ⟨.duty, "A general partner", (.both (.fact "when made") (.fact "who becomes aware that any statement in a certificate of limited partnership was false or that any matter described in the certificate limited partnership has changed, making the certificate false in any material respect")), (.fact "except that any change pertaining to the resident agent or office of the resident agent shall be made as provided in 9 50 CMR 108 .13"), "promptly amend the certificate to correct such matter", [], (.fact "promptly amend the certificate to correct such matter"), .review, 302447⟩,
  -- (3) A certificate oflimited partnership may be amended at any other time for any other purpose.
  ⟨.permission, "A certificate oflimited partnership", .yes, .no, "be amended at any other time for any other purpose", [], (.fact "be amended at any other time for any other purpose"), .review, 302448⟩,
  -- ( 4) The certificate of amendment shall set forth in the order provided 950 CMR I 08.15( 4 )( a) through (e):
  ⟨.duty, "( 4) The certificate of amendment", .yes, .no, "set forth in the order provided 950 CMR I 08.15( 4 )( a) through (e)", [], (.fact "set forth in the order provided 950 CMR I 08.15( 4 )( a) through (e)"), .review, 302449⟩,
  -- (a) the name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the name of the limited partnership;", [], (.fact "(a) the name of the limited partnership;"), .nonoperative, 302450⟩,
  -- ( c) the date of filing of the original certificate;
  ⟨.statement, "", .yes, .no, "( c) the date of filing of the original certificate;", [], (.fact "( c) the date of filing of the original certificate;"), .nonoperative, 302451⟩,
  -- and (d) the name of each general partner and the business address if different from its office address.
  ⟨.statement, "", .yes, .no, "and (d) the name of each general partner and the business address if different from its office address.", [], (.fact "and (d) the name of each general partner and the business address if different from its office address."), .nonoperative, 302452⟩,
  -- (e) the amendment to the certificate.
  ⟨.statement, "", .yes, .no, "(e) the amendment to the certificate.", [], (.fact "(e) the amendment to the certificate."), .nonoperative, 302453⟩,
  -- (5) The certificate of amendment shall be accompanied by payment of a $100.00 fee.
  ⟨.duty, "The certificate of amendment", .yes, .no, "be accompanied by payment of a $100.00 fee", [], (.fact "be accompanied by payment of a $100.00 fee"), .review, 302454⟩,
  -- (6) Limited partnerships formed prior to March I, 1989 shall include in their first certificate of amendment filed after that date, a statement of the last date certain upon which the limited partnership is to dissolve.
  ⟨.inclusion, "Limited partnerships formed prior to March I, 1989", (.fact "upon which the limited partnership is to dissolve"), .no, "in their first certificate of amendment filed after that date, a statement of the last date certain", [], (.fact "in their first certificate of amendment filed after that date, a statement of the last date certain"), .draft, 302455⟩,
  -- (1) A limited partnership may at any time integrate into a single instrument all of ilie provisions of its certificate oflimited partnership which are then in effect and operative and may at ilie same time amend its certificate of limited partnership.
  ⟨.permission, "A limited partnership", .yes, .no, "at any time integrate into a single instrument all of ilie provisions of its certificate oflimited partnership which are then in effect and operative and may at ilie same time amend its certificate of limited partnership", [], (.fact "at any time integrate into a single instrument all of ilie provisions of its certificate oflimited partnership which are then in effect and operative and may at ilie same time amend its certificate of limited partnership"), .review, 302456⟩,
  -- If ilie restated certificate merely restates and integrates ilie existing provisions of the certificate of organization it shall be designated as a "restated certificate of organization".
  ⟨.duty, "", (.fact "If ilie restated certificate merely restates and integrates ilie existing provisions of the certificate of organization it"), .no, "be designated as a \"restated certificate of organization\"", [], (.fact "be designated as a \"restated certificate of organization\""), .review, 302457⟩,
  -- If in addition, ilie restatement amends some or all of the information as provided in 950 CMR I 08.
  ⟨.statement, "", .yes, .no, "If in addition, ilie restatement amends some or all of the information as provided in 950 CMR I 08.", [], (.fact "If in addition, ilie restatement amends some or all of the information as provided in 950 CMR I 08."), .nonoperative, 302458⟩,
  -- I 5, it shall be designated as an "amended and restated certificate of organization".
  ⟨.duty, "I 5, it", .yes, .no, "be designated as an \"amended and restated certificate of organization\"", [], (.fact "be designated as an \"amended and restated certificate of organization\""), .review, 302459⟩
]
def art17059p1 : Array Rule := #[
  -- (2) The certificate of organization for a limited partnership may be restated by filing a restated certificate with ilie Division.
  ⟨.permission, "The certificate of organization for a limited partnership", .yes, .no, "be restated by filing a restated certificate with ilie Division", [], (.fact "be restated by filing a restated certificate with ilie Division"), .review, 302460⟩,
  -- The restated certificate shall be designated in ilie manner provided above and shall set forth:
  ⟨.duty, "The restated certificate", .yes, .no, "be designated in ilie manner provided above and shall set forth", [], (.both (.fact "be designated in ilie manner provided above") (.fact "set forth")), .review, 302461⟩,
  -- (a) the nan1e of the limited partnership, and if such name has been changed, ilie name under which it was originally filed;
  ⟨.statement, "", .yes, .no, "(a) the nan1e of the limited partnership, and if such name has been changed, ilie name under which it was originally filed;", [], (.fact "(a) the nan1e of the limited partnership, and if such name has been changed, ilie name under which it was originally filed;"), .nonoperative, 302462⟩,
  -- (b) the date of filing of the original certificate of limited partnership;
  ⟨.statement, "", .yes, .no, "(b) the date of filing of the original certificate of limited partnership;", [], (.fact "(b) the date of filing of the original certificate of limited partnership;"), .nonoperative, 302463⟩,
  -- (c) all information required to be set forth in the original certificate of limited partnership in ilie order provided in 950 CMR I 08.11, except that any change pertaining to ilie resident agent or office of ilie resident agent shall be made as provided in 950 CMR 108.13;
  ⟨.duty, "all information required to be set forth in the original certificate of limited partnership in ilie order provided in 950 CMR I 08.11", .yes, (.fact "except that any change pertaining to ilie resident agent or office of ilie resident agent"), "be made as provided in 950 CMR 108.13", [], (.fact "be made as provided in 950 CMR 108.13"), .review, 302464⟩,
  -- and ( d) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to iliat effect;
  ⟨.statement, "", .yes, .no, "and ( d) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to iliat effect;", [], (.fact "and ( d) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to iliat effect;"), .nonoperative, 302465⟩,
  -- (3) The fee for filing ilie restated certificate shall be $ 100.
  ⟨.duty, "The fee for filing ilie restated certificate", .yes, .no, "be $ 100", [], (.fact "be $ 100"), .review, 302466⟩,
  -- 00. ( 4) Upon filing or upon ilie future effective date, the restated certificate shall supersede ilie initial certificate oflimited partnership as theretofore amended or supplemented, and shall be the certificate of limited partnership.
  ⟨.duty, "00. ( 4) the restated certificate", (.either (.fact "Upon filing") (.fact "upon ilie future effective date")), .no, "supersede ilie initial certificate oflimited partnership as theretofore amended or supplemented, and shall be the certificate of limited partnership", [], (.both (.fact "supersede ilie initial certificate oflimited partnership as theretofore amended or supplemented,") (.fact "be the certificate of limited partnership")), .review, 302467⟩
]
def art17059 : Article := ⟨17059,"950 CMR 108.14",(art17059p0 ++ art17059p1)⟩

-- 950 CMR 108.17 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17060p0 : Array Rule := #[
  -- (1) A limited partnership may merge or consolidate wiili or into one or more limited partnerships or other business entities formed or organized underilie laws ofilie Commonwealth or any oilier state of the United States, or any foreign country or oilier foreign jurisdiction, with such limited partnership or other business entity being ilie resulting or surviving limited partnership or oilier business entity.
  ⟨.permission, "A limited partnership", .yes, .no, "merge or consolidate wiili or into one or more limited partnerships or other business entities formed or organized underilie laws ofilie Commonwealth or any oilier state of the United States, or any foreign country or oilier foreign jurisdiction, with such limited partnership or other business entity being ilie resulting or surviving limited partnership or oilier business entity", [], (.fact "merge or consolidate wiili or into one or more limited partnerships or other business entities formed or organized underilie laws ofilie Commonwealth or any oilier state of the United States, or any foreign country or oilier foreign jurisdiction, with such limited partnership or other business entity being ilie resulting or surviving limited partnership or oilier business entity"), .review, 302468⟩,
  -- (2) A limited partnership which is involved in a consolidation or merger shall file a certificate of consolidation or merger with the Division as provided herein.
  ⟨.duty, "A limited partnership", (.fact "which is involved in a consolidation or merger"), .no, "file a certificate of consolidation or merger with the Division as provided herein", [], (.fact "file a certificate of consolidation or merger with the Division as provided herein"), .review, 302469⟩,
  -- If the limited partnership is involved in a consolidation or merger wiili a domestic oilier business entity which is required to make a filing wiili the Division in order to effectuate ilie merger or consolidation, ilie surviving entity involved in ilie merger or consolidation may submit a combined filing which contains the information and is accompanied by ilie fee required by law for each domestic entity involved.
  ⟨.duty, "", (.fact "If the limited partnership is involved in a consolidation or merger wiili a domestic oilier business entity which"), .no, "make a filing wiili the Division in order to effectuate ilie merger or consolidation, ilie surviving entity involved in ilie merger or consolidation may submit a combined filing which contains the information and is accompanied by ilie fee required by law for each domestic entity involved", [], (.fact "make a filing wiili the Division in order to effectuate ilie merger or consolidation, ilie surviving entity involved in ilie merger or consolidation may submit a combined filing which contains the information and is accompanied by ilie fee required by law for each domestic entity involved"), .review, 302470⟩,
  -- The filing shall be designated and formatted in ilie manner established by law and regulation for ilie surviving entity.
  ⟨.duty, "The filing", .yes, .no, "be designated and formatted in ilie manner established by law and regulation for ilie surviving entity", [], (.fact "be designated and formatted in ilie manner established by law and regulation for ilie surviving entity"), .review, 302471⟩,
  -- The certificate shall set forth: (a) the name, date and jurisdiction of formation or organization, and office location of each limited partnership or other business entity involved in ilie merger or consolidation;
  ⟨.duty, "The certificate", .yes, .no, "set forth: (a) the name, date and jurisdiction of formation or organization, and office location of each limited partnership or other business entity involved in ilie merger or consolidation", [], (.fact "set forth: (a) the name, date and jurisdiction of formation or organization, and office location of each limited partnership or other business entity involved in ilie merger or consolidation"), .review, 302472⟩,
  -- (b) the name of the resulting or surviving domestic limited partnership or oilier business entity;
  ⟨.statement, "", .yes, .no, "(b) the name of the resulting or surviving domestic limited partnership or oilier business entity;", [], (.fact "(b) the name of the resulting or surviving domestic limited partnership or oilier business entity;"), .nonoperative, 302473⟩,
  -- ( c) a statement that ilie merger or consolidation has been duly adopted in accordance with ilie law under which it is organized or formed;
  ⟨.statement, "", .yes, .no, "( c) a statement that ilie merger or consolidation has been duly adopted in accordance with ilie law under which it is organized or formed;", [], (.fact "( c) a statement that ilie merger or consolidation has been duly adopted in accordance with ilie law under which it is organized or formed;"), .nonoperative, 302474⟩,
  -- (d) if the consolidation or merger is to be effective at a later date, ilie effective date of the merger or consolidation;
  ⟨.statement, "", .yes, .no, "(d) if the consolidation or merger is to be effective at a later date, ilie effective date of the merger or consolidation;", [], (.fact "(d) if the consolidation or merger is to be effective at a later date, ilie effective date of the merger or consolidation;"), .nonoperative, 302475⟩,
  -- (e) a statement that the agreement of consolidation or merger will be kept on file at ilie office ofilie resulting or surviving limited partnership or oilier business entity, and the street address of that office;
  ⟨.procedure, "a statement", (.fact "that the agreement of consolidation or merger"), .no, "be kept on file at ilie office ofilie resulting or surviving limited partnership or oilier business entity, and the street address of that office", [], (.fact "be kept on file at ilie office ofilie resulting or surviving limited partnership or oilier business entity, and the street address of that office"), .review, 302476⟩,
  -- (t) a statement 1hat a copy of the agreement of consolidation or merger will be furnished by ilie resulting or surviving limited partnership or other business entity on request and without cost to any partner of the limited partnership or to any person holding an interest in any other business entity;
  ⟨.procedure, "a statement 1hat a copy of the agreement of consolidation or merger", .yes, .no, "be furnished by ilie resulting or surviving limited partnership or other business entity on request and without cost to any partner of the limited partnership or to any person holding an interest in any other business entity", [], (.fact "be furnished by ilie resulting or surviving limited partnership or other business entity on request and without cost to any partner of the limited partnership or to any person holding an interest in any other business entity"), .review, 302477⟩,
  -- 10/30/09 950 CMR - 3 72.l (g) if the resulting or surviving limited partnership or other business entity is not an entity organized under the laws of the Commonwealth, a statement that such resulting or surviving entity agrees that, if such entity does not continually maintain an agent for service of process in the Commonwealth, to appoint irrevocably the Secretary of the Commonwealth to be its true and lav.ful attorney upon whom all lav.ful process in any action or proceeding in the Commonwealth may be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10;
  ⟨.permission, "10/30/09 950 CMR - 3 72.l (g) a statement", (.both (.both (.fact "if the resulting or surviving limited partnership or other business entity is not an entity organized under the laws of the Commonwealth") (.fact "if such entity does not continually maintain an agent for service of process in the Commonwealth")) (.both (.fact "upon whom all lav.ful process in any action or proceeding in the Commonwealth") (.fact "that such resulting or surviving entity agrees that, to appoint irrevocably the Secretary of the Commonwealth to be its true and lav.ful attorney"))), .no, "be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10", [], (.fact "be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10"), .review, 302478⟩,
  -- (h) if the resulting or surviving entity is a limited partnership governed by 950 CMR 108.00, the certificate of merger/consolidation shall include: 1. the name of each general partner and business address, if different from the office location.
  ⟨.inclusion, "the certificate of merger/consolidation", (.both (.fact "if the resulting or surviving entity is a limited partnership governed by 950 CMR 108.00") (.fact "if different from the office location")), .no, "1. the name of each general partner and business address", [], (.fact "1. the name of each general partner and business address"), .review, 302479⟩,
  -- 2. any amendment to the limited partnership certificate of the surviving limited partnership to be effected pursuant to the agreement of merger, or in the case of a resulting limited partnership, all other information required to be included in the certificate of limited partnership to 950 CMR 108.11.
  ⟨.statement, "", .yes, .no, "2. any amendment to the limited partnership certificate of the surviving limited partnership to be effected pursuant to the agreement of merger, or in the case of a resulting limited partnership, all other information required to be included in the certificate of limited partnership to 950 CMR 108.11.", [], (.fact "2. any amendment to the limited partnership certificate of the surviving limited partnership to be effected pursuant to the agreement of merger, or in the case of a resulting limited partnership, all other information required to be included in the certificate of limited partnership to 950 CMR 108.11."), .nonoperative, 302480⟩,
  -- (3) The fee for filing the consolidation or merger shall be $100.00, plus the fee assessed by law for each domestic other business entity.
  ⟨.duty, "The fee for filing the consolidation or merger", .yes, .no, "be $100.00, plus the fee assessed by law for each domestic other business entity", [], (.fact "be $100.00, plus the fee assessed by law for each domestic other business entity"), .review, 302481⟩,
  -- ( 4) In order to file a certificate of consolidation or merger, each limited partnership involved shall file all annual reports and pay all fees required by law to be filed and paid.
  ⟨.duty, "( 4) In order to file a certificate of consolidation or merger, each limited partnership involved", .yes, .no, "file all annual reports and pay all fees required by law to be filed and paid", [], (.fact "file all annual reports and pay all fees required by law to be filed and paid"), .review, 302482⟩,
  -- I 08.18: Execution of Certificate Ordered by Court If a person required to execute a certificate fails or refuses to do so, any other person who is adversely affected by the failure may petition the superior court department of the trial court to direct the execution of the certificate.
  ⟨.permission, "I 08.18: Execution of Certificate Ordered by Court any other person", (.both (.fact "If a person required to execute a certificate fails or refuses to do so") (.fact "who is adversely affected by the failure")), .no, "petition the superior court department of the trial court to direct the execution of the certificate", [], (.fact "petition the superior court department of the trial court to direct the execution of the certificate"), .review, 302483⟩,
  -- If the court finds that it is proper for the certificate to be executed and that any person so designated has failed or refused to execute the certificate, it shall order the Secretary to record an appropriate certificate.
  ⟨.duty, "it", (.fact "If the court finds that it is proper for the certificate to be executed and that any person so designated has failed or refused to execute the certificate"), .no, "order the Secretary to record an appropriate certificate", [], (.fact "order the Secretary to record an appropriate certificate"), .review, 302484⟩,
  -- The limited partnership certificate shall be considered amended or canceled, as the case may be, when a certified copy of such order is filed with the Division.
  ⟨.construction, "The limited partnership certificate", (.fact "when a certified copy of such order is filed with the Division"), .no, "be considered amended or canceled, as the case may be", [], (.fact "be considered amended or canceled, as the case may be"), .review, 302485⟩
]
def art17060 : Article := ⟨17060,"950 CMR 108.17",art17060p0⟩

-- 950 CMR 108.19 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17061p0 : Array Rule := #[
  -- (1) A certificate of limited partnership shall be canceled upon the dissolution and commencement of the winding up of the partnership, or at any time there are no limited partners.
  ⟨.duty, "A certificate of limited partnership", (.fact "upon the dissolution and commencement of the winding up of the partnership, or at any time there are no limited partners"), .no, "be canceled", [], (.fact "be canceled"), .review, 302486⟩,
  -- A certificate of cancellation shall be filed with the Division and shall set forth:
  ⟨.duty, "A certificate of cancellation", .yes, .no, "be filed with the Division and shall set forth", [], (.both (.fact "be filed with the Division") (.fact "set forth")), .review, 302487⟩,
  -- (a) the name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the name of the limited partnership;", [], (.fact "(a) the name of the limited partnership;"), .nonoperative, 302488⟩,
  -- (b) the date of filing of the original certificate oflimited partnership;
  ⟨.statement, "", .yes, .no, "(b) the date of filing of the original certificate oflimited partnership;", [], (.fact "(b) the date of filing of the original certificate oflimited partnership;"), .nonoperative, 302489⟩,
  -- ( c) the reason for filing the certificate of cancellation;
  ⟨.statement, "", .yes, .no, "( c) the reason for filing the certificate of cancellation;", [], (.fact "( c) the reason for filing the certificate of cancellation;"), .nonoperative, 302490⟩,
  -- ( d) if the certificate of cancellation is to be effective at a later date, the effective date;
  ⟨.statement, "", .yes, .no, "( d) if the certificate of cancellation is to be effective at a later date, the effective date;", [], (.fact "( d) if the certificate of cancellation is to be effective at a later date, the effective date;"), .nonoperative, 302491⟩,
  -- (e) any other information the general partners filing the certificate determine to include therein.
  ⟨.inclusion, "any other information the general partners filing the certificate determine to", .yes, .no, "therein", [], (.fact "therein"), .review, 302492⟩,
  -- (2) The fee for filing a certificate of cancellation shall be $100.00.
  ⟨.duty, "The fee for filing a certificate of cancellation", .yes, .no, "be $100.00", [], (.fact "be $100.00"), .review, 302493⟩,
  -- (3) In order to file a certificate of cancellation, the limited partnership shall file all annual reports and pay all fees required by Jaw to be filed and paid. l 08.20: Administrative Dissolution of a Limited Partnership ( 1) If a limited partnership has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the limited partnership has become inactive and its dissolution would be in the public interest, the Division may commence a proceeding to dissolve the limited partnership pursuant to M.G .L. c. l 09, § 64.
  ⟨.duty, "In order to file a certificate of cancellation, the limited partnership", (.either (.fact "If a limited partnership has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports") (.fact "if the Director is satisfied that the limited partnership has become inactive and its dissolution would be in the public interest, the Division may commence a proceeding to dissolve the limited partnership pursuant to M.G .L. c. l 09, § 64")), .no, "file all annual reports and pay all fees required by Jaw to be filed and paid. l 08.20: Administrative Dissolution of a Limited Partnership ( 1)", [], (.fact "file all annual reports and pay all fees required by Jaw to be filed and paid. l 08.20: Administrative Dissolution of a Limited Partnership ( 1)"), .review, 302494⟩,
  -- I 08.20: continued (2) A limited partnership may be considered inactive and its dissolution in the public interest, if the limited partnership fails to appoint a resident agent within 60 days after notice from the Division to the limited partnership of the requirement to maintain a resident agent and office in the commonwealth.
  ⟨.permission, "I 08.20: continued (2) A limited partnership", (.fact "if the limited partnership fails to appoint a resident agent within 60 days after notice from the Division to the limited partnership of the requirement to maintain a resident agent and office in the commonwealth"), .no, "be considered inactive and its dissolution in the public interest", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "be considered inactive and its dissolution in the public interest"), .review, 302495⟩,
  -- (3) The Division shall give written notice to the limited partnership that one or more grounds exist for administrative dissolution.
  ⟨.duty, "The Division", .yes, .no, "give written notice to the limited partnership that one or more grounds exist for administrative dissolution", [], (.fact "give written notice to the limited partnership that one or more grounds exist for administrative dissolution"), .review, 302496⟩,
  -- The notice shall be sent by mail postage prepaid to the office required to be maintained by M.G.L. c.l 09, § 4.
  ⟨.duty, "The notice", .yes, .no, "be sent by mail postage prepaid to the office required to be maintained by M.G.L. c.l 09, § 4", [], (.fact "be sent by mail postage prepaid to the office required to be maintained by M.G.L. c.l 09, § 4"), .review, 302497⟩,
  -- If the limited partnership does not correct each ground for dissolution or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively dissolve the limited partnership.
  ⟨.duty, "the Division", (.fact "If the limited partnership does not correct each ground for dissolution or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice"), .no, "administratively dissolve the limited partnership", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "administratively dissolve the limited partnership"), .review, 302498⟩,
  -- I 08.21: Reinstatement Following Administrative Dissolution
  ⟨.statement, "", .yes, .no, "I 08.21: Reinstatement Following Administrative Dissolution", [], (.fact "I 08.21: Reinstatement Following Administrative Dissolution"), .nonoperative, 302499⟩,
  -- (1) A limited partnership that has been administratively dissolved by the Division may apply for reinstatement at any time.
  ⟨.permission, "A limited partnership", (.fact "that has been administratively dissolved by the Division"), .no, "apply for reinstatement at any time", [], (.fact "apply for reinstatement at any time"), .review, 302500⟩,
  -- (2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 302501⟩,
  -- The application for reinstatement shall set forth:
  ⟨.duty, "The application for reinstatement", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302502⟩,
  -- (a) the exact name of the limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the limited partnership;", [], (.fact "(a) the exact name of the limited partnership;"), .nonoperative, 302503⟩,
  -- (b) the street address of the resident agent's office and the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the street address of the resident agent's office and the name of the resident agent;", [], (.fact "(b) the street address of the resident agent's office and the name of the resident agent;"), .nonoperative, 302504⟩,
  -- (c) the effective date of the limited partnership's administrative dissolution;
  ⟨.statement, "", .yes, .no, "(c) the effective date of the limited partnership's administrative dissolution;", [], (.fact "(c) the effective date of the limited partnership's administrative dissolution;"), .nonoperative, 302505⟩,
  -- ( d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;
  ⟨.statement, "", .yes, .no, "( d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;", [], (.fact "( d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;"), .nonoperative, 302506⟩,
  -- and (e) a statement that the name of the limited partnership satisfies the requirements of M.G.L c. 109, § 2 or the limited partnership shall simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements.
  ⟨.duty, "and (e) a statement", (.fact "that the name of the limited partnership satisfies the requirements of M.G.L c. 109, § 2 or the limited partnership"), .no, "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements", [], (.fact "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements"), .review, 302507⟩,
  -- The reinstatement shall be effective at the time and on the date approved by the Division.
  ⟨.construction, "The reinstatement", .yes, .no, "be effective at the time and on the date approved by the Division", [], (.fact "be effective at the time and on the date approved by the Division"), .review, 302508⟩
]
def art17061 : Article := ⟨17061,"950 CMR 108.19",art17061p0⟩

-- 950 CMR 108.21 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17063p0 : Array Rule := #[
  -- I 08.22 Registration of Foreign Limited Partnership I 08.23: Foreign Limited Partnership: Amendment to Registration I 08.24: Revocation of Authority to Transact Business in the Commonwealth I 08.25 Reinstatement of Authority to Transact Business I 08.26: Foreign Limited Partnership: Cancellation or Withdrawal 108.27: Foreign Limited Partnership: Annual Report I 08.28: Certificates Issued Pertaining to Limited Partnership 108.29: Fees and Methods of Payment
  ⟨.statement, "", .yes, .no, "I 08.22 Registration of Foreign Limited Partnership I 08.23: Foreign Limited Partnership: Amendment to Registration I 08.24: Revocation of Authority to Transact Business in the Commonwealth I 08.25 Reinstatement of Authority to Transact Business I 08.26: Foreign Limited Partnership: Cancellation or Withdrawal 108.27: Foreign Limited Partnership: Annual Report I 08.28: Certificates Issued Pertaining to Limited Partnership 108.29: Fees and Methods of Payment", [], (.fact "I 08.22 Registration of Foreign Limited Partnership I 08.23: Foreign Limited Partnership: Amendment to Registration I 08.24: Revocation of Authority to Transact Business in the Commonwealth I 08.25 Reinstatement of Authority to Transact Business I 08.26: Foreign Limited Partnership: Cancellation or Withdrawal 108.27: Foreign Limited Partnership: Annual Report I 08.28: Certificates Issued Pertaining to Limited Partnership 108.29: Fees and Methods of Payment"), .nonoperative, 302509⟩
]
def art17063 : Article := ⟨17063,"950 CMR 108.21",art17063p0⟩

-- 950 CMR 108.22 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17064p0 : Array Rule := #[
  -- (]) A foreign limited partnership doing business in the Commonwealth shall submit to the Division within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited partnership.
  ⟨.duty, "(]) A foreign limited partnership doing business in the Commonwealth", .yes, .no, "submit to the Division within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited partnership", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "submit to the Division") (.quantity "elapsed | within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited partnership" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 302510⟩,
  -- The application shall be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited partnership, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction where the foreign limited partnership is organized.
  ⟨.duty, "The application", (.fact "where the foreign limited partnership is organized"), .no, "be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited partnership, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited partnership, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction"), .review, 302511⟩,
  -- If the certificate or such evidence is in a foreign language, a translation thereof, under oath of the translator, shall be attached.
  ⟨.duty, "a translation thereof, under oath of the translator", (.fact "If the certificate or such evidence is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 302512⟩,
  -- The application shall set forth in the order provided in 950 CMR 108.22( I)( a) through (h), the following:
  ⟨.duty, "The application", .yes, .no, "set forth in the order provided in 950 CMR 108.22( I)( a) through (h), the following", [], (.fact "set forth in the order provided in 950 CMR 108.22( I)( a) through (h), the following"), .review, 302513⟩,
  -- (a) the name of the foreign limited partnership and, if different, the name under which it proposes to do business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the name of the foreign limited partnership and, if different, the name under which it proposes to do business in the Commonwealth;", [], (.fact "(a) the name of the foreign limited partnership and, if different, the name under which it proposes to do business in the Commonwealth;"), .nonoperative, 302514⟩,
  -- (b) the jurisdiction where such limited partnership was organized and the date of its organization;
  ⟨.statement, "", .yes, .no, "(b) the jurisdiction where such limited partnership was organized and the date of its organization;", [], (.fact "(b) the jurisdiction where such limited partnership was organized and the date of its organization;"), .nonoperative, 302515⟩,
  -- ( c) the general character of the business the foreign limited partnership proposes to do in the Commonwealth;
  ⟨.statement, "", .yes, .no, "( c) the general character of the business the foreign limited partnership proposes to do in the Commonwealth;", [], (.fact "( c) the general character of the business the foreign limited partnership proposes to do in the Commonwealth;"), .nonoperative, 302516⟩,
  -- ( d) the business address of its principal office;
  ⟨.statement, "", .yes, .no, "( d) the business address of its principal office;", [], (.fact "( d) the business address of its principal office;"), .nonoperative, 302517⟩,
  -- ( e) the name, business address and residence address of its general partners;
  ⟨.statement, "", .yes, .no, "( e) the name, business address and residence address of its general partners;", [], (.fact "( e) the name, business address and residence address of its general partners;"), .nonoperative, 302518⟩,
  -- (f) the business address of its principal office in the Commonwealth, if any;
  ⟨.statement, "", .yes, .no, "(f) the business address of its principal office in the Commonwealth, if any;", [], (.fact "(f) the business address of its principal office in the Commonwealth, if any;"), .nonoperative, 302519⟩,
  -- (g) the name and street address of the agent for service of process in the Commonwealth and the agent's written consent to the appointment either on the certificate or attached thereto;
  ⟨.statement, "", .yes, .no, "(g) the name and street address of the agent for service of process in the Commonwealth and the agent's written consent to the appointment either on the certificate or attached thereto;", [], (.fact "(g) the name and street address of the agent for service of process in the Commonwealth and the agent's written consent to the appointment either on the certificate or attached thereto;"), .nonoperative, 302520⟩,
  -- (h) the address of the office at which is kept a list of the names and addresses of the limited partners and their capital contributions, together v.'ith an undertaking by the foreign limited partnership to keep those records until the foreign limited partnership's registration in the Commonwealth is cancelled.
  ⟨.statement, "", .yes, .no, "(h) the address of the office at which is kept a list of the names and addresses of the limited partners and their capital contributions, together v.'ith an undertaking by the foreign limited partnership to keep those records until the foreign limited partnership's registration in the Commonwealth is cancelled.", [], (.fact "(h) the address of the office at which is kept a list of the names and addresses of the limited partners and their capital contributions, together v.'ith an undertaking by the foreign limited partnership to keep those records until the foreign limited partnership's registration in the Commonwealth is cancelled."), .nonoperative, 302521⟩,
  -- I 08.22: continued (2) If the foreign limited partnership's certificate from its jurisdiction of organization sets forth any part of the information required to be set forth in the application for registration, the foreign limited partnership may submit a certified copy of such certificate, with a sworn translation, if necessary, in lieu of such part of the application for registration.
  ⟨.permission, "I 08.22: continued (2) the foreign limited partnership", (.both (.fact "If the foreign limited partnership's certificate from its jurisdiction of organization sets forth any part of the information required to be set forth in the application for registration") (.fact "if necessary, in lieu of such part of the application for registration")), .no, "submit a certified copy of such certificate, with a sworn translation", [], (.fact "submit a certified copy of such certificate, with a sworn translation"), .review, 302522⟩,
  -- (3) The fee for filing the application ofregistration shall be $200.00.
  ⟨.duty, "The fee for filing the application ofregistration", .yes, .no, "be $200.00", [], (.fact "be $200.00"), .review, 302523⟩
]
def art17064 : Article := ⟨17064,"950 CMR 108.22",art17064p0⟩

-- 950 CMR 108.23 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17065p0 : Array Rule := #[
  -- If any statement in the application for registration of a foreign limited partnership was false when made or any arrangement or other facts described have changed, making the application inaccurate in any respect, the foreign limited partnership shall promptly file with the Division a certificate signed by a general partner correcting or amending such statement.
  ⟨.duty, "making the application inaccurate in any respect, the foreign limited partnership", (.fact "If any statement in the application for registration of a foreign limited partnership was false when made or any arrangement or other facts described have changed"), .no, "promptly file with the Division a certificate signed by a general partner correcting or amending such statement", [], (.fact "promptly file with the Division a certificate signed by a general partner correcting or amending such statement"), .review, 302524⟩,
  -- The fee for filing the amendment shall be $100.00.
  ⟨.duty, "The fee for filing the amendment", .yes, .no, "be $100.00", [], (.fact "be $100.00"), .review, 302525⟩
]
def art17065 : Article := ⟨17065,"950 CMR 108.23",art17065p0⟩

-- 950 CMR 108.24 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17066p0 : Array Rule := #[
  -- (1) If a foreign limited partnership has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the revocation of the foreign limited partnership's authority to transact business in the Commonwealth would be in the public interest, the Division may commence a proceeding to revoke the authority of the foreign limited partnership to transact business in the Commonwealth.
  ⟨.inactive, "", .yes, .no, "(1) If a foreign limited partnership has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the revocation of the foreign limited partnership's authority to transact business in the Commonwealth would be in the public interest, the Division may commence a proceeding to revoke the authority of the foreign limited partnership to transact business in the Commonwealth.", [], (.fact "(1) If a foreign limited partnership has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the revocation of the foreign limited partnership's authority to transact business in the Commonwealth would be in the public interest, the Division may commence a proceeding to revoke the authority of the foreign limited partnership to transact business in the Commonwealth."), .withheld, 302526⟩,
  -- (2) The revocation of authority of a foreign limited partnership shall be deemed to be in the public interest, if the foreign limited partnership fails to appoint a resident agent within 60 days after notice from the Division to the foreign limited partnership of the requirement to maintain a resident agent and office in the commonwealth.
  ⟨.inactive, "", .yes, .no, "(2) The revocation of authority of a foreign limited partnership shall be deemed to be in the public interest, if the foreign limited partnership fails to appoint a resident agent within 60 days after notice from the Division to the foreign limited partnership of the requirement to maintain a resident agent and office in the commonwealth.", [], (.fact "(2) The revocation of authority of a foreign limited partnership shall be deemed to be in the public interest, if the foreign limited partnership fails to appoint a resident agent within 60 days after notice from the Division to the foreign limited partnership of the requirement to maintain a resident agent and office in the commonwealth."), .withheld, 302527⟩,
  -- (3) The Division shall give written notice to the foreign limited partnership that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth.
  ⟨.inactive, "", .yes, .no, "(3) The Division shall give written notice to the foreign limited partnership that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth.", [], (.fact "(3) The Division shall give written notice to the foreign limited partnership that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth."), .withheld, 302528⟩,
  -- The notice shall be sent by mail postage prepaid to the address of the foreign limited partnership in the Division records.
  ⟨.inactive, "", .yes, .no, "The notice shall be sent by mail postage prepaid to the address of the foreign limited partnership in the Division records.", [], (.fact "The notice shall be sent by mail postage prepaid to the address of the foreign limited partnership in the Division records."), .withheld, 302529⟩,
  -- If the foreign limited partnership does not correct each ground for revocation or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively revoke the authority of the foreign limited partnership to transact business in the Commonwealth.
  ⟨.inactive, "", .yes, .no, "If the foreign limited partnership does not correct each ground for revocation or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively revoke the authority of the foreign limited partnership to transact business in the Commonwealth.", [], (.fact "If the foreign limited partnership does not correct each ground for revocation or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively revoke the authority of the foreign limited partnership to transact business in the Commonwealth."), .withheld, 302530⟩
]
def art17066 : Article := ⟨17066,"950 CMR 108.24",art17066p0⟩

-- 950 CMR 108.25 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17067p0 : Array Rule := #[
  -- (1) A foreign limited partnership whose authority to transact business in the Commonwealth was revoked may apply to the Division for reinstatement.
  ⟨.permission, "A foreign limited partnership", (.fact "whose authority to transact business in the Commonwealth was revoked"), .no, "apply to the Division for reinstatement", [], (.fact "apply to the Division for reinstatement"), .review, 302531⟩,
  -- (2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 302532⟩,
  -- The application for reinstatement shall set forth:
  ⟨.duty, "The application for reinstatement", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302533⟩,
  -- (a) the exact name of the foreign limited partnership;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the foreign limited partnership;", [], (.fact "(a) the exact name of the foreign limited partnership;"), .nonoperative, 302534⟩,
  -- (b) the street address of the resident agent's office and the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the street address of the resident agent's office and the name of the resident agent;", [], (.fact "(b) the street address of the resident agent's office and the name of the resident agent;"), .nonoperative, 302535⟩,
  -- (c) the effective date of the foreign limited partnership's administrative revocation;
  ⟨.statement, "", .yes, .no, "(c) the effective date of the foreign limited partnership's administrative revocation;", [], (.fact "(c) the effective date of the foreign limited partnership's administrative revocation;"), .nonoperative, 302536⟩,
  -- ( d) that the grounds for administrative revocation did not exist or have been eliminated;
  ⟨.statement, "", .yes, .no, "( d) that the grounds for administrative revocation did not exist or have been eliminated;", [], (.fact "( d) that the grounds for administrative revocation did not exist or have been eliminated;"), .nonoperative, 302537⟩,
  -- and (e) that the name of the foreign limited partnership satisfies the requirements ofM.G.L. c. 109, § 2 or the foreign limited partnership will simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements.
  ⟨.procedure, "and (e)", (.fact "that the name of the foreign limited partnership satisfies the requirements ofM.G.L. c. 109, § 2 or the foreign limited partnership"), .no, "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements", [], (.fact "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements"), .review, 302538⟩,
  -- (f) The application for reinstatement shall be accompanied by an original certificate oflegal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization.
  ⟨.duty, "The application for reinstatement", .yes, .no, "be accompanied by an original certificate oflegal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by an original certificate oflegal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization"), .review, 302539⟩,
  -- If the certificate is in a foreign language, a translation under oath of the translator shall be attached.
  ⟨.duty, "a translation under oath of the translator", (.fact "If the certificate is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 302540⟩,
  -- The reinstatement shall be effective at the time and on the date approved by the Division.
  ⟨.construction, "The reinstatement", .yes, .no, "be effective at the time and on the date approved by the Division", [], (.fact "be effective at the time and on the date approved by the Division"), .review, 302541⟩
]
def art17067 : Article := ⟨17067,"950 CMR 108.25",art17067p0⟩

-- 950 CMR 108.26 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17068p0 : Array Rule := #[
  -- (1) The registration of a foreign limited partnership doing business in the Commonwealth shall be canceled in the same manner and at such times as are provided in M.G.L. c. 109, §§ 10 and 54 and 950 CMR 108.19, except that the certificate of cancellation shall be signed by a general partner and shall set forth either that all taxes and fees owed the Commonwealth have been paid or provided for.
  ⟨.duty, "The registration of a foreign limited partnership doing business in the Commonwealth", .yes, (.fact "except that the certificate of cancellation shall be signed by a general partner and shall set forth either that all taxes and fees owed the Commonwealth have been paid or provided for"), "be canceled in the same manner and at such times as are provided in M.G.L. c. 109, §§ 10 and 54 and 950 CMR 108.19", [], (.fact "be canceled in the same manner and at such times as are provided in M.G.L. c. 109, §§ 10 and 54 and 950 CMR 108.19"), .review, 302542⟩,
  -- In order to file a certificate of cancellation, the foreign limited partnership must have filed all annual reports and paid all fees required by law to be filed and paid.
  ⟨.duty, "In order to file a certificate of cancellation, the foreign limited partnership", .yes, .no, "have filed all annual reports and paid all fees required by law to be filed and paid", [], (.fact "have filed all annual reports and paid all fees required by law to be filed and paid"), .review, 302543⟩,
  -- (2) A foreign limited partnership doing business in the Commonwealth may withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by a general partner stating:
  ⟨.permission, "A foreign limited partnership doing business in the Commonwealth", .yes, .no, "withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by a general partner stating", [], (.fact "withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by a general partner stating"), .review, 302544⟩,
  -- (a) the name of the foreign limited partnership, and if different, the name under which it is registered and doing business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the name of the foreign limited partnership, and if different, the name under which it is registered and doing business in the Commonwealth;", [], (.fact "(a) the name of the foreign limited partnership, and if different, the name under which it is registered and doing business in the Commonwealth;"), .nonoperative, 302545⟩,
  -- (b) the business address of its principal office;
  ⟨.statement, "", .yes, .no, "(b) the business address of its principal office;", [], (.fact "(b) the business address of its principal office;"), .nonoperative, 302546⟩,
  -- { c) the business address of its principal office in the Commonwealth, if any;
  ⟨.statement, "", .yes, .no, "{ c) the business address of its principal office in the Commonwealth, if any;", [], (.fact "{ c) the business address of its principal office in the Commonwealth, if any;"), .nonoperative, 302547⟩,
  -- (d) the name and business address of its resident agent;
  ⟨.statement, "", .yes, .no, "(d) the name and business address of its resident agent;", [], (.fact "(d) the name and business address of its resident agent;"), .nonoperative, 302548⟩,
  -- (e) that the foreign limited partnership is not doing business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(e) that the foreign limited partnership is not doing business in the Commonwealth;", [], (.fact "(e) that the foreign limited partnership is not doing business in the Commonwealth;"), .nonoperative, 302549⟩,
  -- and (g) that all taxes have been paid or provided for.
  ⟨.statement, "", .yes, .no, "and (g) that all taxes have been paid or provided for.", [], (.fact "and (g) that all taxes have been paid or provided for."), .nonoperative, 302550⟩,
  -- In order to file a certificate of withdrawal, the foreign limited partnership must have filed all annual reports and paid all fees required by law to be filed and paid.
  ⟨.duty, "In order to file a certificate of withdrawal, the foreign limited partnership", .yes, .no, "have filed all annual reports and paid all fees required by law to be filed and paid", [], (.fact "have filed all annual reports and paid all fees required by law to be filed and paid"), .review, 302551⟩
]
def art17068 : Article := ⟨17068,"950 CMR 108.26",art17068p0⟩

-- 950 CMR 108.27 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17069p0 : Array Rule := #[
  -- Every foreign limited partnership shall file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth.
  ⟨.duty, "Every foreign limited partnership", .yes, .no, "file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth", [], (.fact "file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth"), .review, 302552⟩,
  -- The report shall contain in the order provided in 950 CMR 108.22, all information required to be included in the certificate, and any other matter the general partner determines to include therein.
  ⟨.duty, "The report", .yes, .no, "contain in the order provided in 950 CMR 108.22, all information required to be included in the certificate, and any other matter the general partner determines to include therein", [], (.fact "contain in the order provided in 950 CMR 108.22, all information required to be included in the certificate, and any other matter the general partner determines to include therein"), .review, 302553⟩,
  -- The annual report may amend any information in the certificate except that any change pertaining to resident agent or office must be made as provided in 950 CMR 108.13.
  ⟨.permission, "The annual report", .yes, (.fact "except that any change pertaining to resident agent or office must be made as provided in 950 CMR 108.13"), "amend any information in the certificate", [], (.fact "amend any information in the certificate"), .review, 302554⟩,
  -- The report shall specifically identify each amendment.
  ⟨.duty, "The report", .yes, .no, "specifically identify each amendment", [], (.fact "specifically identify each amendment"), .draft, 302555⟩,
  -- The fee for filing the annual report shall be $500.00.
  ⟨.duty, "The fee for filing the annual report", .yes, .no, "be $500.00", [], (.fact "be $500.00"), .review, 302556⟩
]
def art17069 : Article := ⟨17069,"950 CMR 108.27",art17069p0⟩

-- 950 CMR 108.28 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17070p0 : Array Rule := #[
  -- The following certificates are available from the Division upon payment of the required fee.
  ⟨.statement, "", .yes, .no, "The following certificates are available from the Division upon payment of the required fee.", [], (.fact "The following certificates are available from the Division upon payment of the required fee."), .nonoperative, 302557⟩,
  -- The Division shall: ( l) issue a certificate of existence to any limited partnership if it appears from the records of the Division that the limited partnership has legal existence, no certificate of cancellation has been filed with respect to the limited partnership and the limited partnership has not been administratively dissolved;
  ⟨.duty, "The Division", (.fact "if it appears from the records of the Division that the limited partnership has legal existence, no certificate of cancellation has been filed with respect to the limited partnership and the limited partnership has not been administratively dissolved"), .no, "( l) issue a certificate of existence to any limited partnership", [], (.fact "( l) issue a certificate of existence to any limited partnership"), .review, 302558⟩,
  -- (2) issue a certificate of good standing concerning any limited partnership ifit appears from the Division records that the limited partnership has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited partnership, and the limited partnership has not been administratively dissolved.
  ⟨.statement, "", .yes, .no, "(2) issue a certificate of good standing concerning any limited partnership ifit appears from the Division records that the limited partnership has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited partnership, and the limited partnership has not been administratively dissolved.", [], (.fact "(2) issue a certificate of good standing concerning any limited partnership ifit appears from the Division records that the limited partnership has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited partnership, and the limited partnership has not been administratively dissolved."), .nonoperative, 302559⟩,
  -- The certificate shall indicate the existence and good standing status of the limited partnership, and shall provide the identity of all general partners named in the most recent filing made with the Division.
  ⟨.duty, "The certificate", .yes, .no, "indicate the existence and good standing status of the limited partnership, and shall provide the identity of all general partners named in the most recent filing made with the Division", [], (.both (.fact "indicate the existence and good standing status of the limited partnership,") (.fact "provide the identity of all general partners named in the most recent filing made with the Division")), .review, 302560⟩,
  -- (3) issue a certificate of registration to any foreign limited partnership which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked.
  ⟨.statement, "", .yes, .no, "(3) issue a certificate of registration to any foreign limited partnership which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked.", [], (.fact "(3) issue a certificate of registration to any foreign limited partnership which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked."), .nonoperative, 302561⟩,
  -- ( 4) issue a certificate of good standing concerning any foreign limited partnership if it appears from the Division records that the foreign limited partnership has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked.
  ⟨.statement, "", .yes, .no, "( 4) issue a certificate of good standing concerning any foreign limited partnership if it appears from the Division records that the foreign limited partnership has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked.", [], (.fact "( 4) issue a certificate of good standing concerning any foreign limited partnership if it appears from the Division records that the foreign limited partnership has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked."), .nonoperative, 302562⟩,
  -- The certificate shall indicate the existence and good standing status of the foreign limited partnership, and shall provide the identity of all general partners named in the most recent filing made v.ith the Division.
  ⟨.duty, "The certificate", .yes, .no, "indicate the existence and good standing status of the foreign limited partnership, and shall provide the identity of all general partners named in the most recent filing made v.ith the Division", [], (.both (.fact "indicate the existence and good standing status of the foreign limited partnership,") (.fact "provide the identity of all general partners named in the most recent filing made v.ith the Division")), .review, 302563⟩,
  -- (5) issue a certificate of legal existence to any limited partnership listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division ifit appears from the records of the Division that the limited partnership has legal existence and has not been cancelled or dissolved;
  ⟨.statement, "", .yes, .no, "(5) issue a certificate of legal existence to any limited partnership listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division ifit appears from the records of the Division that the limited partnership has legal existence and has not been cancelled or dissolved;", [], (.fact "(5) issue a certificate of legal existence to any limited partnership listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division ifit appears from the records of the Division that the limited partnership has legal existence and has not been cancelled or dissolved;"), .nonoperative, 302564⟩,
  -- ( 6) issue a certificate of registration listing the dates of all certificates of amendment* that have been filed or stating that no certificates of amendment have been filed to any foreign limited partnership which appears from the records of the Division to have been duly registered and not withdrawn, cancelled or revoked. *Does not include amendments made within an annual report.
  ⟨.exclusion, "( 6) issue a certificate of registration listing the dates of all certificates of amendment*", (.fact "that have been filed or stating that no certificates of amendment have been filed to any foreign limited partnership which appears from the records of the Division to have been duly registered and not withdrawn, cancelled or revoked. *"), .no, "amendments made within an annual report", [], (.fact "amendments made within an annual report"), .review, 302565⟩
]
def art17070 : Article := ⟨17070,"950 CMR 108.28",art17070p0⟩

-- 950 CMR 108.29 https://www.mass.gov/regulations/950-CMR-10800-limited-partnerships
def art17071p0 : Array Rule := #[
  -- (1) The fees relative to limited partnership are as follows: Certificate of Limited Partnership $200.00 Annual Report $500.00 Name Reservation/Transfer $ 30.00 Amendment $100.00 Restated Certificate $100.00 Certificate of Merger/Consolidation $100.00 Certificate of Cancellation $100.00 Foreign Registration $200.00 Foreign Amendment $100.00 Foreign Annual Report $500.00 Foreign Cancellation $100.00 Foreign Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00 Certificate of Registration $ 12.00 Certificate of Legal Existence w/amendments $ 25.00 Certificate of Registration w/amendments $ 25.00
  ⟨.statement, "", .yes, .no, "(1) The fees relative to limited partnership are as follows: Certificate of Limited Partnership $200.00 Annual Report $500.00 Name Reservation/Transfer $ 30.00 Amendment $100.00 Restated Certificate $100.00 Certificate of Merger/Consolidation $100.00 Certificate of Cancellation $100.00 Foreign Registration $200.00 Foreign Amendment $100.00 Foreign Annual Report $500.00 Foreign Cancellation $100.00 Foreign Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00 Certificate of Registration $ 12.00 Certificate of Legal Existence w/amendments $ 25.00 Certificate of Registration w/amendments $ 25.00", [], (.fact "(1) The fees relative to limited partnership are as follows: Certificate of Limited Partnership $200.00 Annual Report $500.00 Name Reservation/Transfer $ 30.00 Amendment $100.00 Restated Certificate $100.00 Certificate of Merger/Consolidation $100.00 Certificate of Cancellation $100.00 Foreign Registration $200.00 Foreign Amendment $100.00 Foreign Annual Report $500.00 Foreign Cancellation $100.00 Foreign Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00 Certificate of Registration $ 12.00 Certificate of Legal Existence w/amendments $ 25.00 Certificate of Registration w/amendments $ 25.00"), .nonoperative, 302566⟩,
  -- (2) Filing fees, and fees for the copying of documents and the issuance of certificates may be paid for by the following methods:
  ⟨.permission, "Filing fees, and fees for the copying of documents and the issuance of certificates", .yes, .no, "be paid for by the following methods", [], (.fact "be paid for by the following methods"), .review, 302567⟩,
  -- (a) In person: cash, personal or cashier's check, or money order;
  ⟨.statement, "", .yes, .no, "(a) In person: cash, personal or cashier's check, or money order;", [], (.fact "(a) In person: cash, personal or cashier's check, or money order;"), .nonoperative, 302568⟩,
  -- (b) By mail: personal or cashier's check, or money order;
  ⟨.statement, "", .yes, .no, "(b) By mail: personal or cashier's check, or money order;", [], (.fact "(b) By mail: personal or cashier's check, or money order;"), .nonoperative, 302569⟩,
  -- or ( c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card.
  ⟨.statement, "", .yes, .no, "or ( c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card.", [], (.fact "or ( c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card."), .nonoperative, 302570⟩,
  -- (3) Personal checks, cashiers checks, and money orders must be payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Personal checks, cashiers checks, and money orders", .yes, .no, "be payable to the Commonwealth of Massachusetts", [], (.fact "be payable to the Commonwealth of Massachusetts"), .review, 302571⟩,
  -- The drawer must be acceptable to the filing office.
  ⟨.duty, "The drawer", .yes, .no, "be acceptable to the filing office", [], (.fact "be acceptable to the filing office"), .review, 302572⟩,
  -- Each check must be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office.
  ⟨.duty, "Each check", .yes, .no, "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office", [], (.fact "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office"), .review, 302573⟩,
  -- (4) Payment by MasterCard, Visa or debit card shall be accepted by the filing office for electronic or facsimile transactions.
  ⟨.duty, "Payment by MasterCard, Visa or debit card", .yes, .no, "be accepted by the filing office for electronic or facsimile transactions", [], (.fact "be accepted by the filing office for electronic or facsimile transactions"), .review, 302574⟩,
  -- Remitters shall provide the Division with the following information:
  ⟨.duty, "Remitters", .yes, .no, "provide the Division with the following information", [], (.fact "provide the Division with the following information"), .review, 302575⟩,
  -- (a) The card number; (b) The expiration date of the card;
  ⟨.statement, "", .yes, .no, "(a) The card number; (b) The expiration date of the card;", [], (.fact "(a) The card number; (b) The expiration date of the card;"), .nonoperative, 302576⟩,
  -- ( c) The name of the card issuer; ( d) The name of the person or entity to whom the card was issued;
  ⟨.statement, "", .yes, .no, "( c) The name of the card issuer; ( d) The name of the person or entity to whom the card was issued;", [], (.fact "( c) The name of the card issuer; ( d) The name of the person or entity to whom the card was issued;"), .nonoperative, 302577⟩,
  -- and ( e) The billing address for the card.
  ⟨.statement, "", .yes, .no, "and ( e) The billing address for the card.", [], (.fact "and ( e) The billing address for the card."), .nonoperative, 302578⟩,
  -- ( 5) Payment by electronic funds transfer under National Automated Clearing House Association
  ⟨.statement, "", .yes, .no, "( 5) Payment by electronic funds transfer under National Automated Clearing House Association", [], (.fact "( 5) Payment by electronic funds transfer under National Automated Clearing House Association"), .nonoperative, 302579⟩,
  -- (NACHA) Rules from remitters who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00, will be accepted only for facsimile and electronic transmissions.
  ⟨.procedure, "Rules from remitters", (.fact "who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00"), .no, "be accepted only for facsimile and electronic transmissions", [], (.fact "be accepted only for facsimile and electronic transmissions"), .review, 302580⟩,
  -- (6) Payment will not be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming. l 08.30: Public Inspection of Records The records of the Division pertaining to limited partnerships shall be available for inspection during regular business hours.
  ⟨.duty, "Payment will not be deemed tendered until the issuer or agent has confirmed to the filing office", (.fact "that payment will be forthcoming. l 08.30: Public Inspection of Records The records of the Division pertaining to limited partnerships"), .no, "be available for inspection during regular business hours", [], (.fact "be available for inspection during regular business hours"), .review, 302581⟩,
  -- REGULATORY AUTHOR1TY 950 CMR 108.00: M.G.L. c. 109.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHOR1TY 950 CMR 108.00: M.G.L. c. 109.", [], (.fact "REGULATORY AUTHOR1TY 950 CMR 108.00: M.G.L. c. 109."), .nonoperative, 302582⟩
]
def art17071 : Article := ⟨17071,"950 CMR 108.29",art17071p0⟩

-- 950 CMR 109.01 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17073p0 : Array Rule := #[
  -- The regulations in 950 CMR 109.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 182, concerning voluntary associations and certain trusts.
  ⟨.statement, "", .yes, .no, "The regulations in 950 CMR 109.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 182, concerning voluntary associations and certain trusts.", [], (.fact "The regulations in 950 CMR 109.00 implement the responsibilities of the Secretary of the Commonwealth under M.G.L. c. 182, concerning voluntary associations and certain trusts."), .nonoperative, 302583⟩
]
def art17073 : Article := ⟨17073,"950 CMR 109.01",art17073p0⟩

-- 950 CMR 109.02 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17074p0 : Array Rule := #[
  -- For the purpose of 950 CMR 109.00 and the forms issued to implement it, unless the context otherwise indicates:
  ⟨.purpose, "For the", .yes, (.fact "unless the context otherwise indicates"), "950 CMR 109.00 and the forms issued to implement it", [], (.fact "950 CMR 109.00 and the forms issued to implement it"), .review, 302584⟩,
  -- (1) "Association" means a voluntary association under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares;
  ⟨.definition, "\"Association\"", .yes, .no, "a voluntary association under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares", [], (.fact "a voluntary association under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares"), .review, 302585⟩,
  -- (2) "Trust" means a trust under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares, other than a trust established for the sole purpose of exercising the voting rights pertaining to corporate stock or other securities in accordance with the terms of a written instrument;
  ⟨.definition, "\"Trust\"", .yes, (.fact "other than a trust established for the sole purpose of exercising the voting rights pertaining to corporate stock or other securities in accordance with the terms of a written instrument"), "a trust under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares", [], (.fact "a trust under a written instrument or declaration of trust, the beneficial interest under which is divided into transferable certificates of participation or shares"), .review, 302586⟩,
  -- (3) "Declaration of trust" means the written instrument or declaration which creates a voluntary association or trust.
  ⟨.definition, "\"Declaration of trust\"", .yes, .no, "the written instrument or declaration which creates a voluntary association or trust", [], (.fact "the written instrument or declaration which creates a voluntary association or trust"), .review, 302587⟩
]
def art17074 : Article := ⟨17074,"950 CMR 109.02",art17074p0⟩

-- 950 CMR 109.03 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17075p0 : Array Rule := #[
  -- The trustees of an association or trust shall file with the Division a copy of the Declaration of Trust.
  ⟨.duty, "The trustees of an association or trust", .yes, .no, "file with the Division a copy of the Declaration of Trust", [], (.fact "file with the Division a copy of the Declaration of Trust"), .draft, 302588⟩,
  -- The clerks ofthe Divisionintheir examinationof the Declaration of Trust have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks ofthe Divisionintheir examinationof the Declaration of Trust have been directed to check for the following information:", [], (.fact "The clerks ofthe Divisionintheir examinationof the Declaration of Trust have been directed to check for the following information:"), .nonoperative, 302589⟩,
  -- (a) Name of association or trust; (b) Date of organization;
  ⟨.statement, "", .yes, .no, "(a) Name of association or trust; (b) Date of organization;", [], (.fact "(a) Name of association or trust; (b) Date of organization;"), .nonoperative, 302590⟩,
  -- (c) Names and addresses of the trustees;
  ⟨.statement, "", .yes, .no, "(c) Names and addresses of the trustees;", [], (.fact "(c) Names and addresses of the trustees;"), .nonoperative, 302591⟩,
  -- (d) Original signatures of all trustees;
  ⟨.statement, "", .yes, .no, "(d) Original signatures of all trustees;", [], (.fact "(d) Original signatures of all trustees;"), .nonoperative, 302592⟩,
  -- (e) Principle place of business; (f) Statement that beneficial interest is divided into transferable certificates of participation or shares;
  ⟨.statement, "", .yes, .no, "(e) Principle place of business; (f) Statement that beneficial interest is divided into transferable certificates of participation or shares;", [], (.fact "(e) Principle place of business; (f) Statement that beneficial interest is divided into transferable certificates of participation or shares;"), .nonoperative, 302593⟩,
  -- (g) Ability to merge (if ability is so desired).
  ⟨.statement, "", .yes, .no, "(g) Ability to merge (if ability is so desired).", [], (.fact "(g) Ability to merge (if ability is so desired)."), .nonoperative, 302594⟩,
  -- If the association or trust is organized under the laws ofa state other than Massachusetts, then the Declaration of Trust shall include a clause indicating the association or trust is in compliance and will continue to comply with Massachusetts Law.
  ⟨.inclusion, "then the Declaration of Trust", (.fact "If the association or trust is organized under the laws ofa state other than Massachusetts"), .no, "a clause indicating the association or trust is in compliance and will continue to comply with Massachusetts Law", [], (.fact "a clause indicating the association or trust is in compliance and will continue to comply with Massachusetts Law"), .review, 302595⟩,
  -- If none of the trustees list their address as a Massachusetts address, then the Declaration of Trust shall further include the name and address of a resident agent.
  ⟨.duty, "then the Declaration of Trust", (.fact "If none of the trustees list their address as a Massachusetts address"), .no, "further include the name and address of a resident agent", [], (.fact "further include the name and address of a resident agent"), .review, 302596⟩
]
def art17075 : Article := ⟨17075,"950 CMR 109.03",art17075p0⟩

-- 950 CMR 109.04 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17076p0 : Array Rule := #[
  -- The trustees of an association or trust shall file a copy of any amendment of the Declarationof Trust with the Division within 30 days of the adoption of each amendment.
  ⟨.duty, "The trustees of an association or trust", .yes, .no, "file a copy of any amendment of the Declarationof Trust with the Division within 30 days of the adoption of each amendment", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "file a copy of any amendment of the Declarationof Trust with the Division") (.quantity "elapsed | within 30 days of the adoption of each amendment" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 302597⟩
]
def art17076 : Article := ⟨17076,"950 CMR 109.04",art17076p0⟩

-- 950 CMR 109.05 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17077p0 : Array Rule := #[
  -- The trustees of an association or trust must file an annual report with the Division on or before June 1st for each year of existence of the association or trust.
  ⟨.duty, "The trustees of an association or trust", .yes, .no, "file an annual report with the Division on or before June 1st for each year of existence of the association or trust", [], (.fact "file an annual report with the Division on or before June 1st for each year of existence of the association or trust"), .review, 302598⟩,
  -- The clerks of the Division in their examination of the annual report have been directed to check for the following information:
  ⟨.statement, "", .yes, .no, "The clerks of the Division in their examination of the annual report have been directed to check for the following information:", [], (.fact "The clerks of the Division in their examination of the annual report have been directed to check for the following information:"), .nonoperative, 302599⟩,
  -- (a) The name of the association or trust;
  ⟨.statement, "", .yes, .no, "(a) The name of the association or trust;", [], (.fact "(a) The name of the association or trust;"), .nonoperative, 302600⟩,
  -- (b) The principal place of business in Massachusetts and elsewhere if applicable;
  ⟨.statement, "", .yes, .no, "(b) The principal place of business in Massachusetts and elsewhere if applicable;", [], (.fact "(b) The principal place of business in Massachusetts and elsewhere if applicable;"), .nonoperative, 302601⟩,
  -- (c) The number of its issued and outstanding transferable shares;
  ⟨.statement, "", .yes, .no, "(c) The number of its issued and outstanding transferable shares;", [], (.fact "(c) The number of its issued and outstanding transferable shares;"), .nonoperative, 302602⟩,
  -- (d) The names and addresses of the trustees.
  ⟨.statement, "", .yes, .no, "(d) The names and addresses of the trustees.", [], (.fact "(d) The names and addresses of the trustees."), .nonoperative, 302603⟩,
  -- The trustee, or if more than one trustee, then at least two trustees shall sign the annual report under the penalties of perjury.
  ⟨.duty, "The trustee, or then at least two trustees", (.fact "if more than one trustee"), .no, "sign the annual report under the penalties of perjury", [], (.fact "sign the annual report under the penalties of perjury"), .review, 302604⟩
]
def art17077 : Article := ⟨17077,"950 CMR 109.05",art17077p0⟩

-- 950 CMR 109.06 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17078p0 : Array Rule := #[
  -- Pursuant to M.G.L. c. 182, § 4, the trustees of an association or trust who own or control a majorityofthe capital stock of a railroad, street railway, electric railroad, elevated railway, gas, electric or water company, or corporation engaged in the common carriages of passengers by motor vehicle, shall file with the Division annually on or before April 1st a statement containing the following information:
  ⟨.duty, "Pursuant to M.G.L. c. 182, § 4, the trustees of an association or trust", (.fact "who own or control a majorityofthe capital stock of a railroad, street railway, electric railroad, elevated railway, gas, electric or water company, or corporation engaged in the common carriages of passengers by motor vehicle"), .no, "file with the Division annually on or before April 1st a statement containing the following information", [], (.fact "file with the Division annually on or before April 1st a statement containing the following information"), .review, 302605⟩,
  -- (a) Number of shares of such company or corporation;
  ⟨.statement, "", .yes, .no, "(a) Number of shares of such company or corporation;", [], (.fact "(a) Number of shares of such company or corporation;"), .nonoperative, 302606⟩,
  -- (b) The stockholders of record on the books of such company or corporation in whose name such shares are held.
  ⟨.statement, "", .yes, .no, "(b) The stockholders of record on the books of such company or corporation in whose name such shares are held.", [], (.fact "(b) The stockholders of record on the books of such company or corporation in whose name such shares are held."), .nonoperative, 302607⟩
]
def art17078 : Article := ⟨17078,"950 CMR 109.06",art17078p0⟩

-- 950 CMR 109.07 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17079p0 : Array Rule := #[
  -- Inorder to properlyterminate an association or trust the trustees shall file with the Divisiona copy of their vote to terminate the trust whichshallinclude the exact date of termination.
  ⟨.duty, "Inorder to properlyterminate an association or trust the trustees", .yes, .no, "file with the Divisiona copy of their vote to terminate the trust whichshallinclude the exact date of termination", [], (.fact "file with the Divisiona copy of their vote to terminate the trust whichshallinclude the exact date of termination"), .draft, 302608⟩,
  -- The trustees must also file all the appropriate annual reports up to the date of termination.
  ⟨.duty, "The trustees", .yes, .no, "also file all the appropriate annual reports up to the date of termination", [], (.fact "also file all the appropriate annual reports up to the date of termination"), .draft, 302609⟩
]
def art17079 : Article := ⟨17079,"950 CMR 109.07",art17079p0⟩

-- 950 CMR 109.08 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17080p0 : Array Rule := #[
  -- Anytrustee who fails to file a declaration of trust as required by M.G.L. c. 182, § 2, and 950 CMR 109.03, shall be punished by a fine of not more than $500.00 or by imprisonment for not more than three months.
  ⟨.sanction, "Anytrustee", (.fact "who fails to file a declaration of trust as required by M.G.L. c. 182, § 2, and 950 CMR 109.03"), .no, "shall be punished by a fine of not more than $500.00 or by imprisonment for not more than three months", [⟨"not more than three months",.le,3,1,"month"⟩], (.fact "shall be punished by a fine of not more than $500.00 or by imprisonment for not more than three months"), .review, 302610⟩,
  -- Any trustee who fails to file an annual report as required by M.G.L. c. 182, § 4, and 950 CMR 109.05, shall be punished by a fine of not more than $500.00 or by imprisonment for three months.
  ⟨.sanction, "Any trustee", (.fact "who fails to file an annual report as required by M.G.L. c. 182, § 4, and 950 CMR 109.05"), .no, "shall be punished by a fine of not more than $500.00 or by imprisonment for three months", [], (.fact "shall be punished by a fine of not more than $500.00 or by imprisonment for three months"), .review, 302611⟩,
  -- Anytrustee or associationwhich fails to file an annual report as required by M.G.L. c. 182, § 12, and 950 CMR 109.05 within 30 days after notice of default sent by the Division, as provided in M.G.L. c. 182, § 14, shall forfeit to the Commonwealth not less than $5.00 nor more than $10.00 for each day during which the default continues.
  ⟨.duty, "Anytrustee or associationwhich fails to file an annual report as required by M.G.L. c. 182, § 12, and 950 CMR 109.05 within 30 days after notice of default sent by the Division, as provided in M.G.L. c. 182, § 14", .yes, .no, "forfeit to the Commonwealth not less than $5.00 nor more than $10.00 for each day during which the default continues", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "forfeit to the Commonwealth not less than $5.00 nor more than $10.00 for each day during which the default continues"), .review, 302612⟩,
  -- The Supreme Judicial Court in Suffolk County may issue an injunction restraining the further prosecution of the business of the trust or association until such forfeiture, with interest and costs, has been paid and until such annual report has been filed.
  ⟨.permission, "The Supreme Judicial Court in Suffolk County", .yes, .no, "issue an injunction restraining the further prosecution of the business of the trust or association until such forfeiture, with interest and costs, has been paid and until such annual report has been filed", [], (.fact "issue an injunction restraining the further prosecution of the business of the trust or association until such forfeiture, with interest and costs, has been paid and until such annual report has been filed"), .review, 302613⟩
]
def art17080 : Article := ⟨17080,"950 CMR 109.08",art17080p0⟩

-- 950 CMR 109.09 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17081p0 : Array Rule := #[
  -- All fees for filing the particular forms to which they pertain shall be paid, prior to filing, by cash, check, draft, or moneyorder made payable to the "Commonwealth of Massachusetts" in accordance with the following: Table 1
  ⟨.duty, "All fees for filing the particular forms to", (.fact "which they pertain"), .no, "be paid, prior to filing, by cash, check, draft, or moneyorder made payable to the \"Commonwealth of Massachusetts\" in accordance with the following: Table 1", [], (.fact "be paid, prior to filing, by cash, check, draft, or moneyorder made payable to the \"Commonwealth of Massachusetts\" in accordance with the following: Table 1"), .review, 302614⟩,
  -- (a) Declaration of Trust $150.00 (No form - See 950 CMR 101.03)
  ⟨.statement, "", .yes, .no, "(a) Declaration of Trust $150.00 (No form - See 950 CMR 101.03)", [], (.fact "(a) Declaration of Trust $150.00 (No form - See 950 CMR 101.03)"), .nonoperative, 302615⟩,
  -- (b) Annual Report $ 50.00 The Division also issues certain certificates relative to associations or trusts in accordance with the following: Table 2
  ⟨.statement, "", .yes, .no, "(b) Annual Report $ 50.00 The Division also issues certain certificates relative to associations or trusts in accordance with the following: Table 2", [], (.fact "(b) Annual Report $ 50.00 The Division also issues certain certificates relative to associations or trusts in accordance with the following: Table 2"), .nonoperative, 302616⟩,
  -- (a) Certificate of Legal Existence $ 5.00
  ⟨.statement, "", .yes, .no, "(a) Certificate of Legal Existence $ 5.00", [], (.fact "(a) Certificate of Legal Existence $ 5.00"), .nonoperative, 302617⟩,
  -- (b) Long Form Certificate of $ 15.00 Legal Existence
  ⟨.statement, "", .yes, .no, "(b) Long Form Certificate of $ 15.00 Legal Existence", [], (.fact "(b) Long Form Certificate of $ 15.00 Legal Existence"), .nonoperative, 302618⟩,
  -- (c) Certificate of Good Standing $ 10.00
  ⟨.statement, "", .yes, .no, "(c) Certificate of Good Standing $ 10.00", [], (.fact "(c) Certificate of Good Standing $ 10.00"), .nonoperative, 302619⟩,
  -- (d) Certificate of Termination $ 10.00 For purposes of this fee schedule, "Item" is defined as any single unit of information listed on a certificate, for example, a change of name or a date of amendment.
  ⟨.definition, "Certificate of Termination $ 10.00 For purposes of this fee schedule, \"Item\"", .yes, .no, "any single unit of information listed on a certificate, for example, a change of name or a date of amendment", [], (.fact "any single unit of information listed on a certificate, for example, a change of name or a date of amendment"), .review, 302620⟩
]
def art17081 : Article := ⟨17081,"950 CMR 109.09",art17081p0⟩

-- 950 CMR 109.10 https://www.mass.gov/regulations/950-CMR-10900-voluntary-associations-and-certain-trusts
def art17082p0 : Array Rule := #[
  -- The records of the Division pertaining to associations or trusts shall be available for public inspection during regular business hours.
  ⟨.duty, "The records of the Division pertaining to associations or trusts", .yes, .no, "be available for public inspection during regular business hours", [], (.fact "be available for public inspection during regular business hours"), .review, 302621⟩,
  -- REGULATORY AUTHORITY 950 CMR 109.00: M.G.L. c. 182.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 109.00: M.G.L. c. 182.", [], (.fact "REGULATORY AUTHORITY 950 CMR 109.00: M.G.L. c. 182."), .nonoperative, 302622⟩
]
def art17082 : Article := ⟨17082,"950 CMR 109.10",art17082p0⟩

-- 950 CMR 110.01 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17083p0 : Array Rule := #[
  -- The regulations in 950 CMR 110.00 implement the responsibilities of the Secretary of the Commonwealthunder M.G.L. c. 181, § 15, M.G.L. c. 223, § 37, and M.G.L. c. 227, § 5, concerning the service of legal process.
  ⟨.statement, "", .yes, .no, "The regulations in 950 CMR 110.00 implement the responsibilities of the Secretary of the Commonwealthunder M.G.L. c. 181, § 15, M.G.L. c. 223, § 37, and M.G.L. c. 227, § 5, concerning the service of legal process.", [], (.fact "The regulations in 950 CMR 110.00 implement the responsibilities of the Secretary of the Commonwealthunder M.G.L. c. 181, § 15, M.G.L. c. 223, § 37, and M.G.L. c. 227, § 5, concerning the service of legal process."), .nonoperative, 302623⟩
]
def art17083 : Article := ⟨17083,"950 CMR 110.01",art17083p0⟩

-- 950 CMR 110.02 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17084p0 : Array Rule := #[
  -- For the purposes of 950 CMR 110.00 and the forms issued to implement it, unless the context otherwise indicates:
  ⟨.statement, "", .yes, .no, "For the purposes of 950 CMR 110.00 and the forms issued to implement it, unless the context otherwise indicates:", [], (.fact "For the purposes of 950 CMR 110.00 and the forms issued to implement it, unless the context otherwise indicates:"), .nonoperative, 302624⟩,
  -- (a) "domestic corporation" means a corporation that has been established, organized, orchartered under the laws of the Commonwealth.
  ⟨.definition, "\"domestic corporation\"", .yes, .no, "a corporation that has been established, organized, orchartered under the laws of the Commonwealth", [], (.fact "a corporation that has been established, organized, orchartered under the laws of the Commonwealth"), .draft, 302625⟩,
  -- (b) "foreign corporation" means a corporation that has beenestablished, organized, or chartered under laws other than those of the Commonwealth.
  ⟨.definition, "\"foreign corporation\"", .yes, (.fact "other than those of the Commonwealth"), "a corporation that has beenestablished, organized, or chartered under laws", [], (.fact "a corporation that has beenestablished, organized, or chartered under laws"), .review, 302626⟩
]
def art17084 : Article := ⟨17084,"950 CMR 110.02",art17084p0⟩

-- 950 CMR 110.03 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17085p0 : Array Rule := #[
  -- In an action against a domestic corporation, (other than a county, city, town, parish, or religious society, or the proprietors of wharves, general fields, or real estate lying in common who are incorporated ) service of legal processshallbemade according to the following guidelines derived from M.G.L. c. 223, § 37:
  ⟨.statement, "", .yes, .no, "In an action against a domestic corporation, (other than a county, city, town, parish, or religious society, or the proprietors of wharves, general fields, or real estate lying in common who are incorporated ) service of legal processshallbemade according to the following guidelines derived from M.G.L. c. 223, § 37:", [], (.fact "In an action against a domestic corporation, (other than a county, city, town, parish, or religious society, or the proprietors of wharves, general fields, or real estate lying in common who are incorporated ) service of legal processshallbemade according to the following guidelines derived from M.G.L. c. 223, § 37:"), .nonoperative, 302627⟩,
  -- (1) The person desiring to initiate the action, hereinafter referred to as the plaintiff, should first contact an officer authorized to serve legal process;
  ⟨.procedure, "The person desiring to initiate the action, hereinafter referred to as the plaintiff", .yes, .no, "first contact an officer authorized to serve legal process", [], (.fact "first contact an officer authorized to serve legal process"), .review, 302628⟩,
  -- (2) Care should be taken to be certain that the correct corporate name is being used;
  ⟨.procedure, "Care", .yes, .no, "be taken to be certain that the correct corporate name is being used", [], (.fact "be taken to be certain that the correct corporate name is being used"), .review, 302629⟩,
  -- (3) If the said officer after a diligent search can find no one upon whomhe canlawfullymake service he shall note this on his return of process;
  ⟨.duty, "", (.fact "If the said officer after a diligent search can find no one upon whomhe canlawfullymake service he"), .no, "note this on his return of process", [], (.fact "note this on his return of process"), .review, 302630⟩,
  -- (4) The court to which such process is returned may, uponapplicationofthe plaintiff, issue an order of notice to the domestic corporation, directing it to appear and answer within a designated period;
  ⟨.permission, "The court to", (.fact "which such process is returned"), .no, "uponapplicationofthe plaintiff, issue an order of notice to the domestic corporation, directing it to appear and answer within a designated period", [], (.fact "uponapplicationofthe plaintiff, issue an order of notice to the domestic corporation, directing it to appear and answer within a designated period"), .review, 302631⟩,
  -- (5) The plaintiff shall then deliver a copy of such order in duplicate, that is, including two copies of the summons and two copies of the complaint, to the Division;
  ⟨.duty, "The plaintiff", .yes, .no, "then deliver a copy of such order in duplicate, that is, including two copies of the summons and two copies of the complaint, to the Division", [], (.fact "then deliver a copy of such order in duplicate, that is, including two copies of the summons and two copies of the complaint, to the Division"), .review, 302632⟩,
  -- (6) At this time a fee of $5.00 shall be paid to the Division;
  ⟨.duty, "At this time a fee of $5.00", .yes, .no, "be paid to the Division", [], (.fact "be paid to the Division"), .review, 302633⟩,
  -- (7) The Division shall forthwith send the copies by certified mail, return receipt requested, to such domestic corporation at the appropriate address on file;
  ⟨.duty, "The Division", .yes, .no, "forthwith send the copies by certified mail, return receipt requested, to such domestic corporation at the appropriate address on file", [], (.fact "forthwith send the copies by certified mail, return receipt requested, to such domestic corporation at the appropriate address on file"), .review, 302634⟩,
  -- (8) As soon as may be after such mailing the Division shall send a certificate of compliance to the court attaching to it either the return receipt or the undelivered copies, as the case may be;
  ⟨.permission, "As soon as", .yes, .no, "be after such mailing the Division shall send a certificate of compliance to the court attaching to it either the return receipt or the undelivered copies, as the case may be", [], (.fact "be after such mailing the Division shall send a certificate of compliance to the court attaching to it either the return receipt or the undelivered copies, as the case may be"), .review, 302635⟩,
  -- (9) Duplicate copies of the legal process shall be kept on file in the Division for a period of at least three years.
  ⟨.duty, "Duplicate copies of the legal process", .yes, .no, "be kept on file in the Division for a period of at least three years", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "be kept on file in the Division for a period of at least three years"), .review, 302636⟩
]
def art17085 : Article := ⟨17085,"950 CMR 110.03",art17085p0⟩

-- 950 CMR 110.04 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17086p0 : Array Rule := #[
  -- Service of legal process in all judicial and administrative proceedings against a foreign corporation doingbusiness in the Commonwealth shall be made by an officer authorized to servelegalprocessupon the Division.
  ⟨.duty, "Service of legal process in all judicial and administrative proceedings against a foreign corporation doingbusiness in the Commonwealth", .yes, .no, "be made by an officer authorized to servelegalprocessupon the Division", [], (.fact "be made by an officer authorized to servelegalprocessupon the Division"), .review, 302637⟩,
  -- Service of legal process may be made upon the Division against a foreign corporation no longer doing business in the Commonwealth if the proceeding involves a liability alleged to have been incurred by the foreign corporation while it was doing business in the Commonwealth.
  ⟨.permission, "Service of legal process", (.fact "upon the Division against a foreign corporation no longer doing business in the Commonwealth if the proceeding involves a liability alleged to have been incurred by the foreign corporation while it was doing business in the Commonwealth"), .no, "be made", [], (.fact "be made"), .review, 302638⟩,
  -- If the foreign corporation has designated a resident agent in its most recent certificate filed with the Division then service of process shall not be deemed to have been completed until the resident agent has received the service of process from the Division, unless the resident agent cannot be found at the designated address or unless the resident agent refuses to act as such.
  ⟨.construction, "", (.fact "If the foreign corporation has designated a resident agent in its most recent certificate filed with the Division then service of process"), (.either (.fact "unless the resident agent cannot be found at the designated address") (.fact "unless the resident agent refuses to act as such")), "be deemed to have been completed until the resident agent has received the service of process from the Division", [], (.fact "be deemed to have been completed until the resident agent has received the service of process from the Division"), .review, 302639⟩,
  -- When legal process is served upon the Division by an officer authorized to serve such process, the Division shall take the following steps pursuant to M.G.L. c. 181, § 15:
  ⟨.duty, "the Division", (.fact "When legal process is served upon the Division by an officer authorized to serve such process"), .no, "take the following steps pursuant to M.G.L. c. 181, § 15", [], (.fact "take the following steps pursuant to M.G.L. c. 181, § 15"), .review, 302640⟩,
  -- (1) Notice ofsuchservice and a copy of the legal process shall be sent to the foreign corporationby regular mail;
  ⟨.duty, "Notice ofsuchservice and a copy of the legal process", .yes, .no, "be sent to the foreign corporationby regular mail", [], (.fact "be sent to the foreign corporationby regular mail"), .review, 302641⟩,
  -- (2) A fee of five dollars shall be paid to the Division and an additional fee of five dollars shall be paid to the Division in order to receive a certificate from the Division indicating compliance with the law;
  ⟨.duty, "A fee of five dollars", .yes, .no, "be paid to the Division and an additional fee of five dollars shall be paid to the Division in order to receive a certificate from the Division indicating compliance with the law", [], (.fact "be paid to the Division and an additional fee of five dollars shall be paid to the Division in order to receive a certificate from the Division indicating compliance with the law"), .review, 302642⟩,
  -- (3) The Division shall keep a record of all such process which shall show the day and hour of service.
  ⟨.duty, "The Division", .yes, .no, "keep a record of all such process which shall show the day and hour of service", [], (.fact "keep a record of all such process which shall show the day and hour of service"), .review, 302643⟩,
  -- In the event that the foreign corporation is not registered to do business in the Commonwealth and the plaintiff or his attorney has not furnished the address of the foreign corporation, the Division shall return the notice and copies of the process to the plaintiff or his attorney.
  ⟨.duty, "the Division", (.fact "In the event that the foreign corporation is not registered to do business in the Commonwealth and the plaintiff or his attorney has not furnished the address of the foreign corporation"), .no, "return the notice and copies of the process to the plaintiff or his attorney", [], (.fact "return the notice and copies of the process to the plaintiff or his attorney"), .review, 302644⟩
]
def art17086 : Article := ⟨17086,"950 CMR 110.04",art17086p0⟩

-- 950 CMR 110.05 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17087p0 : Array Rule := #[
  -- The service of legal process by the Division upon a foreign corporation for violation of any criminal law of the Commonwealth may be made pursuant to M.G.L. c. 181, § 15, and 950 CMR 118.04.
  ⟨.permission, "The service of legal process by the Division", (.fact "upon a foreign corporation for violation of any criminal law of the Commonwealth"), .no, "be made pursuant to M.G.L. c. 181, § 15, and 950 CMR 118.04", [], (.fact "be made pursuant to M.G.L. c. 181, § 15, and 950 CMR 118.04"), .review, 302645⟩,
  -- However, in the case of such criminal service no fee shall be paid to the Division.
  ⟨.duty, "However, in the case of such criminal service no fee", .yes, .no, "be paid to the Division", [], (.fact "be paid to the Division"), .review, 302646⟩
]
def art17087 : Article := ⟨17087,"950 CMR 110.05",art17087p0⟩

-- 950 CMR 110.06 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17088p0 : Array Rule := #[
  -- Every individual not an inhabitant of the Commonwealth and every partnership composed of persons not such inhabitants, having a usual place of business in the Commonwealth or engaged in the constructionerection, alterationorrepairof a building, bridge, railroad, railway or structure of any kind, shall, before doing business in the Commonwealth, appoint a resident agent to accept legal process in a writing filed with the Division in accordance with M.G.L. c. 227, § 5.
  ⟨.duty, "Every individual not an inhabitant of the Commonwealth and every partnership composed of persons not such inhabitants, having a usual place of business in the Commonwealth or engaged in the constructionerection, alterationorrepairof a building, bridge, railroad, railway or structure of any kind", .yes, .no, "before doing business in the Commonwealth, appoint a resident agent to accept legal process in a writing filed with the Division in accordance with M.G.L. c. 227, § 5", [], (.fact "before doing business in the Commonwealth, appoint a resident agent to accept legal process in a writing filed with the Division in accordance with M.G.L. c. 227, § 5"), .review, 302647⟩,
  -- If such an individual or partnership fails to appoint such resident agent, then service of process shall be made according to the following guideline derived from M.G.L. c. 227, § 5:
  ⟨.duty, "then service of process", (.fact "If such an individual or partnership fails to appoint such resident agent"), .no, "be made according to the following guideline derived from M.G.L. c. 227, § 5", [], (.fact "be made according to the following guideline derived from M.G.L. c. 227, § 5"), .review, 302648⟩,
  -- (1) Service of process, in duplicate, that is, including two copies of the summons and two copies of the complaint, may be made upon the Division by an officer authorized to serve such legal process;
  ⟨.permission, "Service of process, in duplicate", (.both (.fact "upon the Division by an officer authorized to serve such legal process") (.fact "that is, including two copies of the summons and two copies of the complaint")), .no, "be made", [], (.fact "be made"), .review, 302649⟩,
  -- (2) The plaintiff or his attorney shall furnish the Division with the defendant foreign individual or partnership's last known address;
  ⟨.duty, "The plaintiff or his attorney", .yes, .no, "furnish the Division with the defendant foreign individual or partnership's last known address", [], (.fact "furnish the Division with the defendant foreign individual or partnership's last known address"), .review, 302650⟩,
  -- (3) Copies of the legal process shall be sent to such address by the Division by certified mail, return receipt requested;
  ⟨.duty, "Copies of the legal process", .yes, .no, "be sent to such address by the Division by certified mail, return receipt requested", [], (.fact "be sent to such address by the Division by certified mail, return receipt requested"), .review, 302651⟩,
  -- (4) Signed receipt or undelivered copies shall be kept on file by the Division;
  ⟨.duty, "Signed receipt or undelivered copies", .yes, .no, "be kept on file by the Division", [], (.fact "be kept on file by the Division"), .review, 302652⟩,
  -- (5) A fee of five dollars shall be paid to the Division by the plaintiff.
  ⟨.duty, "A fee of five dollars", .yes, .no, "be paid to the Division by the plaintiff", [], (.fact "be paid to the Division by the plaintiff"), .review, 302653⟩
]
def art17088 : Article := ⟨17088,"950 CMR 110.06",art17088p0⟩

-- 950 CMR 110.07 https://www.mass.gov/regulations/950-CMR-11000-service-of-legal-process
def art17089p0 : Array Rule := #[
  -- The records of the Division pertaining to service of legal process shall be available for public inspection during regular business hours.
  ⟨.duty, "The records of the Division pertaining to service of legal process", .yes, .no, "be available for public inspection during regular business hours", [], (.fact "be available for public inspection during regular business hours"), .review, 302654⟩,
  -- REGULATORY AUTHORITY 950 CMR 110.00: M.G.L. c. 181, § 15.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 110.00: M.G.L. c. 181, § 15.", [], (.fact "REGULATORY AUTHORITY 950 CMR 110.00: M.G.L. c. 181, § 15."), .nonoperative, 302655⟩
]
def art17089 : Article := ⟨17089,"950 CMR 110.07",art17089p0⟩

-- 950 CMR 111.01 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17090p0 : Array Rule := #[
  -- 950 CMR 111.00 describes the practices and procedures followed by the Corporations Division in the Office of the Secretary of the Commonwealth regarding the administration of M.G.L. c. 108A concerning Registered Limited Liability Partnerships, Registered Professional Limited Liability Partnerships, and Registered Foreign Limited Liability Partnerships.
  ⟨.purpose, "950 CMR 111.00", .yes, .no, "the practices and procedures followed by the Corporations Division in the Office of the Secretary of the Commonwealth regarding the administration of M.G.L. c. 108A concerning Registered Limited Liability Partnerships, Registered Professional Limited Liability Partnerships, and Registered Foreign Limited Liability Partnerships", [], (.fact "the practices and procedures followed by the Corporations Division in the Office of the Secretary of the Commonwealth regarding the administration of M.G.L. c. 108A concerning Registered Limited Liability Partnerships, Registered Professional Limited Liability Partnerships, and Registered Foreign Limited Liability Partnerships"), .review, 302656⟩
]
def art17090 : Article := ⟨17090,"950 CMR 111.01",art17090p0⟩

-- 950 CMR 111.02 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17091p0 : Array Rule := #[
  -- For the purpose of 950 CMR 111.00 the following words shall, unless the context otherwise indicates, have the following meanings: Filed means the Division has reviewed the document and found that it conforms to law, and the required fee has been paid.
  ⟨.duty, "For the purpose of 950 CMR 111.00 the following words", .yes, (.fact "unless the context otherwise indicates"), "have the following meanings: Filed means the Division has reviewed the document and found that it conforms to law, and the required fee has been paid", [], (.fact "have the following meanings: Filed means the Division has reviewed the document and found that it conforms to law, and the required fee has been paid"), .review, 302657⟩,
  -- Partnership means a Registered Limited Liability Partnership, a Registered Professional Limited Liability Partnership, or a Foreign Registered Limited Liability Partnership.
  ⟨.definition, "Partnership", .yes, .no, "a Registered Limited Liability Partnership, a Registered Professional Limited Liability Partnership, or a Foreign Registered Limited Liability Partnership", [], (.fact "a Registered Limited Liability Partnership, a Registered Professional Limited Liability Partnership, or a Foreign Registered Limited Liability Partnership"), .review, 302658⟩,
  -- Professional Service means a service defined in M.G.L. c. 156A, specifically, the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, public accountants, dentists, veterinarians, optometrists and acupuncturists registered or licensed under the provisions of M.G.L. c. 112, by attorneys-at-law admitted to practice in the courts of the Commonwealth under M.G.L. c. 221, or any other type of service which may be rendered only pursuant to a license pursuant to the laws of the Commonwealth.
  ⟨.definition, "Professional Service", .yes, .no, "a service defined in M.G.L. c. 156A, specifically, the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, public accountants, dentists, veterinarians, optometrists and acupuncturists registered or licensed under the provisions of M.G.L. c. 112, by attorneys-at-law admitted to practice in the courts of the Commonwealth under M.G.L. c. 221, or any other type of service which may be rendered only pursuant to a license pursuant to the laws of the Commonwealth", [], (.fact "a service defined in M.G.L. c. 156A, specifically, the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, public accountants, dentists, veterinarians, optometrists and acupuncturists registered or licensed under the provisions of M.G.L. c. 112, by attorneys-at-law admitted to practice in the courts of the Commonwealth under M.G.L. c. 221, or any other type of service which may be rendered only pursuant to a license pursuant to the laws of the Commonwealth"), .review, 302659⟩,
  -- Register in the Same manner as Limited Liability Partnerships as provided in M.G.L. c. 108A, § 47(4) and 950 CMR 111.05 means the initial registration application and all annual filings as required in M.G.L. c. 108A, § 45(2) and (3).
  ⟨.definition, "Register in the Same manner as Limited Liability Partnerships as provided in M.G.L. c. 108A, § 47(4) and 950 CMR 111.05", .yes, .no, "the initial registration application and all annual filings as required in M.G.L. c. 108A, § 45(2) and (3)", [], (.fact "the initial registration application and all annual filings as required in M.G.L. c. 108A, § 45(2) and (3)"), .review, 302660⟩,
  -- Registered Foreign Limited Liability Partnership means a registered limited liability partnership or a limited liability partnership formed pursuant to an agreement governed by the laws of another jurisdiction.
  ⟨.definition, "Registered Foreign Limited Liability Partnership", .yes, .no, "a registered limited liability partnership or a limited liability partnership formed pursuant to an agreement governed by the laws of another jurisdiction", [], (.fact "a registered limited liability partnership or a limited liability partnership formed pursuant to an agreement governed by the laws of another jurisdiction"), .review, 302661⟩,
  -- Registered Limited Liability Partnership means a partnership registered under the provisions of M.G.L. c. 108A, § 45 which complies with M.G.L. c. 108A, § 46 and which does not render professional service in the Commonwealth.
  ⟨.definition, "Registered Limited Liability Partnership", .yes, .no, "a partnership registered under the provisions of M.G.L. c. 108A, § 45 which complies with M.G.L. c. 108A, § 46 and which does not render professional service in the Commonwealth", [], (.fact "a partnership registered under the provisions of M.G.L. c. 108A, § 45 which complies with M.G.L. c. 108A, § 46 and which does not render professional service in the Commonwealth"), .review, 302662⟩,
  -- Registered Professional Limited Liability Partnership means a partnership registered under the provisions of M.G.L. c. 108A, § 45 which renders professional services in the Commonwealth.
  ⟨.definition, "Registered Professional Limited Liability Partnership", .yes, .no, "a partnership registered under the provisions of M.G.L. c. 108A, § 45 which renders professional services in the Commonwealth", [], (.fact "a partnership registered under the provisions of M.G.L. c. 108A, § 45 which renders professional services in the Commonwealth"), .draft, 302663⟩
]
def art17091 : Article := ⟨17091,"950 CMR 111.02",art17091p0⟩

-- 950 CMR 111.03 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17092p0 : Array Rule := #[
  -- (1) In order to become a Registered Limited Liability Partnership, a partnership shall file with the Division a registration executed by one or more partners and authorized by a majority of partners.
  ⟨.duty, "In order to become a Registered Limited Liability Partnership, a partnership", .yes, .no, "file with the Division a registration executed by one or more partners and authorized by a majority of partners", [], (.fact "file with the Division a registration executed by one or more partners and authorized by a majority of partners"), .review, 302664⟩,
  -- The registration shall set forth in the order provided herein:
  ⟨.duty, "The registration", .yes, .no, "set forth in the order provided herein", [], (.fact "set forth in the order provided herein"), .review, 302665⟩,
  -- (a) the federal employer identification number of the partnership;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number of the partnership;", [], (.fact "(a) the federal employer identification number of the partnership;"), .nonoperative, 302666⟩,
  -- (b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;", [], (.fact "(b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;"), .nonoperative, 302667⟩,
  -- and (d) a brief statement of the business in which the partnership is engaged.
  ⟨.statement, "", .yes, .no, "and (d) a brief statement of the business in which the partnership is engaged.", [], (.fact "and (d) a brief statement of the business in which the partnership is engaged."), .nonoperative, 302668⟩,
  -- The registration, in addition, may include:
  ⟨.permission, "The registration, in addition", .yes, .no, "include", [], (.fact "include"), .review, 302669⟩,
  -- (e) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any instrument purporting to affect any interest in real property;
  ⟨.statement, "", .yes, .no, "(e) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any instrument purporting to affect any interest in real property;", [], (.fact "(e) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any instrument purporting to affect any interest in real property;"), .nonoperative, 302670⟩,
  -- and (f) the name and street address of its registered agent in the Commonwealth.
  ⟨.statement, "", .yes, .no, "and (f) the name and street address of its registered agent in the Commonwealth.", [], (.fact "and (f) the name and street address of its registered agent in the Commonwealth."), .nonoperative, 302671⟩,
  -- (2) The status of the Registered Limited Liability Partnership is effective upon the filing of the registration and payment of the required fee.
  ⟨.commencement, "The status of the Registered Limited Liability Partnership", .yes, .no, "upon the filing of the registration and payment of the required fee", [], (.fact "upon the filing of the registration and payment of the required fee"), .review, 302672⟩,
  -- The fee for filing the certificate of registration is $500.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of registration is $500.00.", [], (.fact "The fee for filing the certificate of registration is $500.00."), .nonoperative, 302673⟩,
  -- (3) Every limited liability partnership shall renew its registration by filing an annual report on or before the last day of February in each year following the year of registration.
  ⟨.duty, "Every limited liability partnership", .yes, .no, "renew its registration by filing an annual report on or before the last day of February in each year following the year of registration", [], (.fact "renew its registration by filing an annual report on or before the last day of February in each year following the year of registration"), .review, 302674⟩,
  -- The report shall include all information required or allowed in the registration, shall be signed by at least one partner, and be accompanied by the appropriate fee.
  ⟨.inclusion, "The report", .yes, .no, "all information required or allowed in the registration, shall be signed by at least one partner, and be accompanied by the appropriate fee", [], (.fact "all information required or allowed in the registration, shall be signed by at least one partner, and be accompanied by the appropriate fee"), .review, 302675⟩,
  -- The fee for filing the annual report is $500.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the annual report is $500.00.", [], (.fact "The fee for filing the annual report is $500.00."), .nonoperative, 302676⟩,
  -- (4) A limited liability partnership may amend its registration by filing a certificate of amendment.
  ⟨.permission, "A limited liability partnership", .yes, .no, "amend its registration by filing a certificate of amendment", [], (.fact "amend its registration by filing a certificate of amendment"), .draft, 302677⟩,
  -- The certificate of amendment shall be signed by at least one partner and set forth in the order provided herein:
  ⟨.duty, "The certificate of amendment", .yes, .no, "be signed by at least one partner and set forth in the order provided herein", [], (.fact "be signed by at least one partner and set forth in the order provided herein"), .review, 302678⟩,
  -- (a) its federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal employer identification number;", [], (.fact "(a) its federal employer identification number;"), .nonoperative, 302679⟩,
  -- (b) the name of the limited liability partnership;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability partnership;", [], (.fact "(b) the name of the limited liability partnership;"), .nonoperative, 302680⟩,
  -- (c) the date of filing of the original registration;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original registration;", [], (.fact "(c) the date of filing of the original registration;"), .nonoperative, 302681⟩,
  -- (d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;
  ⟨.statement, "", .yes, .no, "(d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;", [], (.fact "(d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;"), .nonoperative, 302682⟩,
  -- and (e) the amendment. The amendment is effective upon filing the certificate of amendment and payment of the required fee.
  ⟨.commencement, "and (e) the amendment. The amendment", .yes, .no, "upon filing the certificate of amendment and payment of the required fee", [], (.fact "upon filing the certificate of amendment and payment of the required fee"), .review, 302683⟩,
  -- The fee for filing the certificate of amendment is $100.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of amendment is $100.00.", [], (.fact "The fee for filing the certificate of amendment is $100.00."), .nonoperative, 302684⟩
]
def art17092 : Article := ⟨17092,"950 CMR 111.03",art17092p0⟩

-- 950 CMR 111.04 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17093p0 : Array Rule := #[
  -- (1) A Limited Liability Partnership which renders professional services in the Commonwealth must register as a Registered Professional Limited Liability Partnership.
  ⟨.duty, "A Limited Liability Partnership", (.fact "which renders professional services in the Commonwealth"), .no, "register as a Registered Professional Limited Liability Partnership", [], (.fact "register as a Registered Professional Limited Liability Partnership"), .review, 302685⟩,
  -- (2) In order to become a Registered Professional Limited Liability Partnership, a partnership shall file a registration with the Division executed by one or more partners and authorized by a majority of partners.
  ⟨.duty, "In order to become a Registered Professional Limited Liability Partnership, a partnership", .yes, .no, "file a registration with the Division executed by one or more partners and authorized by a majority of partners", [], (.fact "file a registration with the Division executed by one or more partners and authorized by a majority of partners"), .review, 302686⟩,
  -- The registration shall contain in the order provided herein:
  ⟨.duty, "The registration", .yes, .no, "contain in the order provided herein", [], (.fact "contain in the order provided herein"), .review, 302687⟩,
  -- (a) the federal employer identification number of the partnership;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number of the partnership;", [], (.fact "(a) the federal employer identification number of the partnership;"), .nonoperative, 302688⟩,
  -- (b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;", [], (.fact "(b) the name of the partnership; (c) the street address of its principal office in the Commonwealth;"), .nonoperative, 302689⟩,
  -- (d) a description of the professional service(s) in which the partnership is engaged;
  ⟨.statement, "", .yes, .no, "(d) a description of the professional service(s) in which the partnership is engaged;", [], (.fact "(d) a description of the professional service(s) in which the partnership is engaged;"), .nonoperative, 302690⟩,
  -- (e) the name and business address, if different from the principal office location, of each partner who will render a professional service on behalf of the partnership in the Commonwealth;
  ⟨.procedure, "the name and business address, of each partner", (.both (.fact "if different from the principal office location") (.fact "who")), .no, "render a professional service on behalf of the partnership in the Commonwealth", [], (.fact "render a professional service on behalf of the partnership in the Commonwealth"), .review, 302691⟩,
  -- and (f) a statement that the partnership has complied with any rule(s) of its regulating board relative to liability insurance or permissible alternatives.
  ⟨.statement, "", .yes, .no, "and (f) a statement that the partnership has complied with any rule(s) of its regulating board relative to liability insurance or permissible alternatives.", [], (.fact "and (f) a statement that the partnership has complied with any rule(s) of its regulating board relative to liability insurance or permissible alternatives."), .nonoperative, 302692⟩,
  -- The registration, in addition, may include:
  ⟨.permission, "The registration, in addition", .yes, .no, "include", [], (.fact "include"), .review, 302693⟩,
  -- (g) the name, and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property;
  ⟨.statement, "", .yes, .no, "(g) the name, and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property;", [], (.fact "(g) the name, and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property;"), .nonoperative, 302694⟩,
  -- and (h) the name and street address of its registered agent in the Commonwealth.
  ⟨.statement, "", .yes, .no, "and (h) the name and street address of its registered agent in the Commonwealth.", [], (.fact "and (h) the name and street address of its registered agent in the Commonwealth."), .nonoperative, 302695⟩,
  -- The registration must be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service.
  ⟨.duty, "The registration", .yes, .no, "be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service", [], (.fact "be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service"), .review, 302696⟩,
  -- (3) The status of the Registered Professional Limited Liability Partnership is effective upon filing of the registration and payment of the required fee.
  ⟨.commencement, "The status of the Registered Professional Limited Liability Partnership", .yes, .no, "upon filing of the registration and payment of the required fee", [], (.fact "upon filing of the registration and payment of the required fee"), .review, 302697⟩,
  -- The fee for filing the certificate of registration is $500.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of registration is $500.00.", [], (.fact "The fee for filing the certificate of registration is $500.00."), .nonoperative, 302698⟩,
  -- (4) Every Registered Professional Limited Liability Partnership shall renew its registration by filing an annual report on or before the last day of February in each year following the year of registration.
  ⟨.duty, "Every Registered Professional Limited Liability Partnership", .yes, .no, "renew its registration by filing an annual report on or before the last day of February in each year following the year of registration", [], (.fact "renew its registration by filing an annual report on or before the last day of February in each year following the year of registration"), .review, 302699⟩,
  -- The report shall include all information required or allowed in the registration, contain a certification that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service, be signed by at least one partner, and be accompanied by a fee of $500.00.
  ⟨.inclusion, "The report", .yes, .no, "all information required or allowed in the registration, contain a certification that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service, be signed by at least one partner, and be accompanied by a fee of $500.00", [], (.fact "all information required or allowed in the registration, contain a certification that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service, be signed by at least one partner, and be accompanied by a fee of $500.00"), .review, 302700⟩,
  -- (5) A registered professional limited liability partnership may amend its registration by filing a certificate of amendment.
  ⟨.permission, "A registered professional limited liability partnership", .yes, .no, "amend its registration by filing a certificate of amendment", [], (.fact "amend its registration by filing a certificate of amendment"), .draft, 302701⟩,
  -- The certificate of amendment shall be signed by at least one partner and set forth in the order provided herein:
  ⟨.duty, "The certificate of amendment", .yes, .no, "be signed by at least one partner and set forth in the order provided herein", [], (.fact "be signed by at least one partner and set forth in the order provided herein"), .review, 302702⟩,
  -- (a) its federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal employer identification number;", [], (.fact "(a) its federal employer identification number;"), .nonoperative, 302703⟩,
  -- (b) the name of the limited liability partnership;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability partnership;", [], (.fact "(b) the name of the limited liability partnership;"), .nonoperative, 302704⟩,
  -- (c) the date of filing of the original registration;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original registration;", [], (.fact "(c) the date of filing of the original registration;"), .nonoperative, 302705⟩,
  -- (d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;
  ⟨.statement, "", .yes, .no, "(d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;", [], (.fact "(d) the names and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;"), .nonoperative, 302706⟩,
  -- and (e) the amendment. The amendment is effective upon filing the certificate of amendment and payment of the required fee.
  ⟨.commencement, "and (e) the amendment. The amendment", .yes, .no, "upon filing the certificate of amendment and payment of the required fee", [], (.fact "upon filing the certificate of amendment and payment of the required fee"), .review, 302707⟩,
  -- The fee for filing the certificate of amendment is $100.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of amendment is $100.00.", [], (.fact "The fee for filing the certificate of amendment is $100.00."), .nonoperative, 302708⟩
]
def art17093 : Article := ⟨17093,"950 CMR 111.04",art17093p0⟩

-- 950 CMR 111.05 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17094p0 : Array Rule := #[
  -- (1) Foreign Registered Limited Liability Partnerships may do business in the Commonwealth and shall be required to register with the Division in the same manner as a registered limited liability partnership.
  ⟨.permission, "Foreign Registered Limited Liability Partnerships", .yes, .no, "do business in the Commonwealth and shall be required to register with the Division in the same manner as a registered limited liability partnership", [], (.fact "do business in the Commonwealth and shall be required to register with the Division in the same manner as a registered limited liability partnership"), .review, 302709⟩,
  -- (2) In order to register a Registered Foreign Limited Liability Partnership shall file a registration executed by one or more partners and authorized by a majority of partners.
  ⟨.duty, "In order to register a Registered Foreign Limited Liability Partnership", .yes, .no, "file a registration executed by one or more partners and authorized by a majority of partners", [], (.fact "file a registration executed by one or more partners and authorized by a majority of partners"), .review, 302710⟩,
  -- The registration shall set forth in the order herein:
  ⟨.duty, "The registration", .yes, .no, "set forth in the order herein", [], (.fact "set forth in the order herein"), .review, 302711⟩,
  -- (a) the federal employer identification number of the partnership;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number of the partnership;", [], (.fact "(a) the federal employer identification number of the partnership;"), .nonoperative, 302712⟩,
  -- (b) the name of the partnership; (c) the state under which it is formed and registered;
  ⟨.statement, "", .yes, .no, "(b) the name of the partnership; (c) the state under which it is formed and registered;", [], (.fact "(b) the name of the partnership; (c) the state under which it is formed and registered;"), .nonoperative, 302713⟩,
  -- (d) the street address of its principal office;
  ⟨.statement, "", .yes, .no, "(d) the street address of its principal office;", [], (.fact "(d) the street address of its principal office;"), .nonoperative, 302714⟩,
  -- (e) a brief statement of the business in which the partnership is engaged;
  ⟨.statement, "", .yes, .no, "(e) a brief statement of the business in which the partnership is engaged;", [], (.fact "(e) a brief statement of the business in which the partnership is engaged;"), .nonoperative, 302715⟩,
  -- and if the partnership is to render professional service in the Commonwealth, the information required by 950 CMR 111.04(2)(d), (e), and (f);
  ⟨.statement, "", .yes, .no, "and if the partnership is to render professional service in the Commonwealth, the information required by 950 CMR 111.04(2)(d), (e), and (f);", [], (.fact "and if the partnership is to render professional service in the Commonwealth, the information required by 950 CMR 111.04(2)(d), (e), and (f);"), .nonoperative, 302716⟩,
  -- and (f) the name and street address of its resident agent in the Commonwealth.
  ⟨.statement, "", .yes, .no, "and (f) the name and street address of its resident agent in the Commonwealth.", [], (.fact "and (f) the name and street address of its resident agent in the Commonwealth."), .nonoperative, 302717⟩,
  -- The registration, in addition, may include:
  ⟨.permission, "The registration, in addition", .yes, .no, "include", [], (.fact "include"), .review, 302718⟩,
  -- (g) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property.
  ⟨.statement, "", .yes, .no, "(g) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property.", [], (.fact "(g) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property."), .nonoperative, 302719⟩,
  -- In the case of a partnership which renders professional services in the Commonwealth, the registration must be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service.
  ⟨.duty, "the registration", (.fact "In the case of a partnership which renders professional services in the Commonwealth"), .no, "be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service", [], (.fact "be accompanied by a certificate of the appropriate regulating board or boards indicating that each partner who renders a professional service on behalf of the partnership in the Commonwealth at the time of filing is duly licensed to render such service"), .review, 302720⟩,
  -- (3) The status of the Registered Foreign Limited Liability Partnership is effective upon the filing of the registration and payment of the required fee.
  ⟨.commencement, "The status of the Registered Foreign Limited Liability Partnership", .yes, .no, "upon the filing of the registration and payment of the required fee", [], (.fact "upon the filing of the registration and payment of the required fee"), .review, 302721⟩,
  -- The fee for filing a certificate of registration is $500.00.
  ⟨.statement, "", .yes, .no, "The fee for filing a certificate of registration is $500.00.", [], (.fact "The fee for filing a certificate of registration is $500.00."), .nonoperative, 302722⟩,
  -- (4) Every Registered Foreign Limited Liability Partnership shall renew its registration by filing an annual report on or before the last day of February of each year.
  ⟨.duty, "Every Registered Foreign Limited Liability Partnership", .yes, .no, "renew its registration by filing an annual report on or before the last day of February of each year", [], (.fact "renew its registration by filing an annual report on or before the last day of February of each year"), .review, 302723⟩,
  -- The report shall include all information required or allowed in the registration, be signed by at least one partner and be accompanied by the required fee.
  ⟨.inclusion, "The report", .yes, .no, "all information required or allowed in the registration, be signed by at least one partner and be accompanied by the required fee", [], (.fact "all information required or allowed in the registration, be signed by at least one partner and be accompanied by the required fee"), .review, 302724⟩,
  -- In the case of a partnership which renders professional services in the Commonwealth, the annual report must contain a certification that each partner who renders a professional service in the Commonwealth at the time of filing is duly licensed to render such service.
  ⟨.duty, "the annual report", (.fact "In the case of a partnership which renders professional services in the Commonwealth"), .no, "contain a certification that each partner who renders a professional service in the Commonwealth at the time of filing is duly licensed to render such service", [], (.fact "contain a certification that each partner who renders a professional service in the Commonwealth at the time of filing is duly licensed to render such service"), .review, 302725⟩,
  -- The fee for filing an annual report is $500.00.
  ⟨.statement, "", .yes, .no, "The fee for filing an annual report is $500.00.", [], (.fact "The fee for filing an annual report is $500.00."), .nonoperative, 302726⟩,
  -- (5) A registered foreign limited liability partnership may amend its registration by filing a certificate of amendment.
  ⟨.permission, "A registered foreign limited liability partnership", .yes, .no, "amend its registration by filing a certificate of amendment", [], (.fact "amend its registration by filing a certificate of amendment"), .draft, 302727⟩,
  -- The certificate of amendment shall be signed by at least one partner and set forth in the order provided herein:
  ⟨.duty, "The certificate of amendment", .yes, .no, "be signed by at least one partner and set forth in the order provided herein", [], (.fact "be signed by at least one partner and set forth in the order provided herein"), .review, 302728⟩,
  -- (a) its federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal employer identification number;", [], (.fact "(a) its federal employer identification number;"), .nonoperative, 302729⟩,
  -- (b) the name of the limited liability partnership;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability partnership;", [], (.fact "(b) the name of the limited liability partnership;"), .nonoperative, 302730⟩,
  -- (c) the date of filing of the original registration;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original registration;", [], (.fact "(c) the date of filing of the original registration;"), .nonoperative, 302731⟩,
  -- (d) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;
  ⟨.statement, "", .yes, .no, "(d) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;", [], (.fact "(d) the name and business address, if different from the principal office location, of each partner authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect any interest in real property, if any;"), .nonoperative, 302732⟩
]
def art17094p1 : Array Rule := #[
  -- and (e) the amendment. The amendment is effective upon filing the certificate of amendment and payment of the required fee.
  ⟨.commencement, "and (e) the amendment. The amendment", .yes, .no, "upon filing the certificate of amendment and payment of the required fee", [], (.fact "upon filing the certificate of amendment and payment of the required fee"), .review, 302733⟩,
  -- The fee for filing the certificate of amendment is $100.00.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of amendment is $100.00.", [], (.fact "The fee for filing the certificate of amendment is $100.00."), .nonoperative, 302734⟩
]
def art17094 : Article := ⟨17094,"950 CMR 111.05",(art17094p0 ++ art17094p1)⟩

-- 950 CMR 111.06 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17095p0 : Array Rule := #[
  -- (1) The name of every Registered Limited Liability Partnership shall end with the words "registered limited liability partnership", "limited liability partnership", or the abbreviation L.L.P. or LLP.
  ⟨.duty, "The name of every Registered Limited Liability Partnership", .yes, .no, "end with the words \"registered limited liability partnership\", \"limited liability partnership\", or the abbreviation L.L.P. or LLP", [], (.fact "end with the words \"registered limited liability partnership\", \"limited liability partnership\", or the abbreviation L.L.P. or LLP"), .review, 302735⟩,
  -- (2) The name of every Registered Professional Limited Liability Partnership shall end with the words "registered professional limited liability partnership", "professional limited liability partnership", "registered limited liability partnership", "limited liability partnership" or the abbreviation L.L.P. or LLP.
  ⟨.duty, "The name of every Registered Professional Limited Liability Partnership", .yes, .no, "end with the words \"registered professional limited liability partnership\", \"professional limited liability partnership\", \"registered limited liability partnership\", \"limited liability partnership\" or the abbreviation L.L.P. or LLP", [], (.fact "end with the words \"registered professional limited liability partnership\", \"professional limited liability partnership\", \"registered limited liability partnership\", \"limited liability partnership\" or the abbreviation L.L.P. or LLP"), .review, 302736⟩,
  -- (3) The name of every Registered Foreign Limited Liability Partnership shall contain the words "registered limited liability partnership", "limited liability partnership", or the abbreviation L.L.P. or LLP as the last words or letters of its name or such other similar words or abbreviation as may be required or authorized by the law of the state where the partnership is registered.
  ⟨.duty, "The name of every Registered Foreign Limited Liability Partnership", (.fact "where the partnership is registered"), .no, "contain the words \"registered limited liability partnership\", \"limited liability partnership\", or the abbreviation L.L.P. or LLP as the last words or letters of its name or such other similar words or abbreviation as may be required or authorized by the law of the state", [], (.fact "contain the words \"registered limited liability partnership\", \"limited liability partnership\", or the abbreviation L.L.P. or LLP as the last words or letters of its name or such other similar words or abbreviation as may be required or authorized by the law of the state"), .review, 302737⟩,
  -- (4) Any person intending to register a partnership may reserve the right to use the name, if available, under the laws of the Commonwealth.
  ⟨.permission, "Any person intending to register a partnership", (.fact "if available, under the laws of the Commonwealth"), .no, "reserve the right to use the name", [], (.fact "reserve the right to use the name"), .draft, 302738⟩,
  -- The reservation shall be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant.
  ⟨.duty, "The reservation", .yes, .no, "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant", [], (.fact "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant"), .review, 302739⟩,
  -- The application must be accompanied by a $15.00 filing fee.
  ⟨.duty, "The application", .yes, .no, "be accompanied by a $15.00 filing fee", [], (.fact "be accompanied by a $15.00 filing fee"), .review, 302740⟩,
  -- The name shall be reserved for a period of 30 days.
  ⟨.duty, "The name", .yes, .no, "be reserved for a period of 30 days", [], (.fact "be reserved for a period of 30 days"), .review, 302741⟩,
  -- The reservation may be extended for an additional 30 day period upon written request of the applicant and payment of an additional $15.00 fee.
  ⟨.permission, "The reservation", (.fact "upon written request of the applicant and payment of an additional $15.00 fee"), .no, "be extended for an additional 30 day period", [], (.fact "be extended for an additional 30 day period"), .review, 302742⟩,
  -- The right to use of a reserved name may be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $15.00.
  ⟨.permission, "The right to use of a reserved name", .yes, .no, "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $15.00", [], (.fact "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $15.00"), .review, 302743⟩
]
def art17095 : Article := ⟨17095,"950 CMR 111.06",art17095p0⟩

-- 950 CMR 111.07 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17096p0 : Array Rule := #[
  -- Every registered limited liability partnership and professional registered limited liability partnership may change its principal office location in the Commonwealth by filing a certificate of such change signed by a partner and specifying the street address of its new principal office.
  ⟨.permission, "Every registered limited liability partnership and professional registered limited liability partnership", .yes, .no, "change its principal office location in the Commonwealth by filing a certificate of such change signed by a partner and specifying the street address of its new principal office", [], (.fact "change its principal office location in the Commonwealth by filing a certificate of such change signed by a partner and specifying the street address of its new principal office"), .review, 302744⟩
]
def art17096 : Article := ⟨17096,"950 CMR 111.07",art17096p0⟩

-- 950 CMR 111.08 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17097p0 : Array Rule := #[
  -- (1) Every Registered Limited Liability Partnership and Professional Limited Liability Partnership may, and every Foreign Limited Liability Partnership shall, appoint a resident agent as its true and lawful attorney upon whom all lawful process may be served.
  ⟨.permission, "Every Registered Limited Liability Partnership and Professional Limited Liability Partnership", (.fact "upon whom all lawful process may be served"), .no, "and every Foreign Limited Liability Partnership shall, appoint a resident agent as its true and lawful attorney", [], (.fact "and every Foreign Limited Liability Partnership shall, appoint a resident agent as its true and lawful attorney"), .review, 302745⟩,
  -- Such resident agent shall be an individual who has a residence and a business address in the Commonwealth, a domestic corporation or a foreign corporation registered to do business in the Commonwealth under M.G.L. c. 181 and which has an office in the Commonwealth.
  ⟨.construction, "Such resident agent", .yes, .no, "be an individual who has a residence and a business address in the Commonwealth, a domestic corporation or a foreign corporation registered to do business in the Commonwealth under M.G.L. c. 181 and which has an office in the Commonwealth", [], (.fact "be an individual who has a residence and a business address in the Commonwealth, a domestic corporation or a foreign corporation registered to do business in the Commonwealth under M.G.L. c. 181 and which has an office in the Commonwealth"), .review, 302746⟩,
  -- (2) The appointment of the resident agent shall become effective upon filing with the Division a registration, an annual report or certificate of appointment signed by at least one partner and which contains the name and business address of the resident agent.
  ⟨.duty, "The appointment of the resident agent", (.fact "upon filing with the Division a registration, an annual report or certificate of appointment signed by at least one partner and which contains the name and business address of the resident agent"), .no, "become effective", [], (.fact "become effective"), .review, 302747⟩,
  -- (3) An appointment of resident agent may be revoked by filing a certificate of revocation with the Division.
  ⟨.permission, "An appointment of resident agent", .yes, .no, "be revoked by filing a certificate of revocation with the Division", [], (.fact "be revoked by filing a certificate of revocation with the Division"), .review, 302748⟩,
  -- The certificate of revocation shall be signed by at least one partner, shall state the name and business address of the resident agent and the effective date of revocation.
  ⟨.duty, "The certificate of revocation", .yes, .no, "be signed by at least one partner, shall state the name and business address of the resident agent and the effective date of revocation", [], (.fact "be signed by at least one partner, shall state the name and business address of the resident agent and the effective date of revocation"), .review, 302749⟩,
  -- If the limited liability partnership is a foreign registered limited liability partnership the certificate shall include the name and business address of its new resident agent.
  ⟨.inclusion, "", (.fact "If the limited liability partnership is a foreign registered limited liability partnership the certificate"), .no, "the name and business address of its new resident agent", [], (.fact "the name and business address of its new resident agent"), .review, 302750⟩,
  -- (4) A resident agent may resign by filing with the Division a certificate of resignation signed by the resident agent.
  ⟨.permission, "A resident agent", .yes, .no, "resign by filing with the Division a certificate of resignation signed by the resident agent", [], (.fact "resign by filing with the Division a certificate of resignation signed by the resident agent"), .draft, 302751⟩,
  -- The certificate shall include: (a) the effective date of resignation which shall not be less than 30 days after the effective date of filing such certificate;
  ⟨.inclusion, "The certificate", .yes, .no, "(a) the effective date of resignation which shall not be less than 30 days after the effective date of filing such certificate", [⟨"less than 30 days",.lt,30,1,"day"⟩], (.fact "(a) the effective date of resignation which shall not be less than 30 days after the effective date of filing such certificate"), .review, 302752⟩,
  -- (b) a statement that a copy of the certificate has been mailed postage prepaid to the registered limited liability partnership to the last known address on file with the Division and if different, to the address most recently furnished to the agent by the limited liability partnership as the address to which copies of all process served upon him as agent are to be forwarded.
  ⟨.statement, "", .yes, .no, "(b) a statement that a copy of the certificate has been mailed postage prepaid to the registered limited liability partnership to the last known address on file with the Division and if different, to the address most recently furnished to the agent by the limited liability partnership as the address to which copies of all process served upon him as agent are to be forwarded.", [], (.fact "(b) a statement that a copy of the certificate has been mailed postage prepaid to the registered limited liability partnership to the last known address on file with the Division and if different, to the address most recently furnished to the agent by the limited liability partnership as the address to which copies of all process served upon him as agent are to be forwarded."), .nonoperative, 302753⟩
]
def art17097 : Article := ⟨17097,"950 CMR 111.08",art17097p0⟩

-- 950 CMR 111.09 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17098p0 : Array Rule := #[
  -- If a partnership fails to file an annual report when due or to pay the required fee the Division may revoke the registration of the partnership.
  ⟨.permission, "", (.fact "If a partnership fails to file an annual report when due or to pay the required fee the Division"), .no, "revoke the registration of the partnership", [], (.fact "revoke the registration of the partnership"), .review, 302754⟩,
  -- The Division shall give notice by mail to the partnership at least 60 days prior to revocation.
  ⟨.duty, "The Division", .yes, .no, "give notice by mail to the partnership at least 60 days prior to revocation", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "give notice by mail to the partnership at least 60 days prior to revocation"), .review, 302755⟩,
  -- The notice shall be mailed to the principal office address shown in Division records and shall specify which reports have not been filed, which fees have not been paid, and the effective date of revocation.
  ⟨.duty, "The notice", .yes, .no, "be mailed to the principal office address shown in Division records and shall specify which reports have not been filed, which fees have not been paid, and the effective date of revocation", [], (.both (.fact "be mailed to the principal office address shown in Division records") (.fact "specify which reports have not been filed, which fees have not been paid, and the effective date of revocation")), .review, 302756⟩,
  -- The revocation shall not be effective if the specified annual reports are filed and the specified fees paid prior to the effective date of revocation.
  ⟨.construction, "The revocation", (.fact "if the specified annual reports are filed and the specified fees paid prior to the effective date of revocation"), .no, "be effective", [], (.fact "be effective"), .review, 302757⟩
]
def art17098 : Article := ⟨17098,"950 CMR 111.09",art17098p0⟩

-- 950 CMR 111.10 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17099p0 : Array Rule := #[
  -- (1) The registration of a partnership may be voluntarily withdrawn by filing a written notice of withdrawal executed by one or more partners and authorized by 2/3 of the partners with the Secretary of the Commonwealth.
  ⟨.permission, "The registration of a partnership", .yes, .no, "be voluntarily withdrawn by filing a written notice of withdrawal executed by one or more partners and authorized by 2/3 of the partners with the Secretary of the Commonwealth", [], (.fact "be voluntarily withdrawn by filing a written notice of withdrawal executed by one or more partners and authorized by 2/3 of the partners with the Secretary of the Commonwealth"), .review, 302758⟩,
  -- The withdrawal shall set forth in the order herein:
  ⟨.duty, "The withdrawal", .yes, .no, "set forth in the order herein", [], (.fact "set forth in the order herein"), .review, 302759⟩,
  -- (a) the federal identification number;
  ⟨.statement, "", .yes, .no, "(a) the federal identification number;", [], (.fact "(a) the federal identification number;"), .nonoperative, 302760⟩,
  -- (b) the name of the limited liability partnership;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability partnership;", [], (.fact "(b) the name of the limited liability partnership;"), .nonoperative, 302761⟩,
  -- and (c) the location of its principal office.
  ⟨.statement, "", .yes, .no, "and (c) the location of its principal office.", [], (.fact "and (c) the location of its principal office."), .nonoperative, 302762⟩,
  -- (2) The withdrawal of a partnership shall become effective when the certificate of withdrawal is filed unless said certificate specifies a later effective date not more than 30 days from the date of filing.
  ⟨.duty, "The withdrawal of a partnership", (.fact "when the certificate of withdrawal is filed unless said certificate specifies a later effective date not more than 30 days from the date of filing"), .no, "become effective", [⟨"not more than 30 days",.le,30,1,"day"⟩], (.fact "become effective"), .review, 302763⟩,
  -- The fee for filing a certificate of withdrawal is $100.00.
  ⟨.statement, "", .yes, .no, "The fee for filing a certificate of withdrawal is $100.00.", [], (.fact "The fee for filing a certificate of withdrawal is $100.00."), .nonoperative, 302764⟩
]
def art17099 : Article := ⟨17099,"950 CMR 111.10",art17099p0⟩

-- 950 CMR 111.11 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17100p0 : Array Rule := #[
  -- The Secretary of the Commonwealth shall, upon payment of the required fee, issue a good standing certificate to any registered limited liability partnership or registered professional limited liability partnership which appears from the records of the Secretary to have been duly registered, has filed all annual reports and paid all fees due with respect to such reports, and the partnership has not been withdrawn or revoked.
  ⟨.duty, "The Secretary of the Commonwealth", (.fact "upon payment of the required fee"), .no, "issue a good standing certificate to any registered limited liability partnership or registered professional limited liability partnership which appears from the records of the Secretary to have been duly registered, has filed all annual reports and paid all fees due with respect to such reports, and the partnership has not been withdrawn or revoked", [], (.fact "issue a good standing certificate to any registered limited liability partnership or registered professional limited liability partnership which appears from the records of the Secretary to have been duly registered, has filed all annual reports and paid all fees due with respect to such reports, and the partnership has not been withdrawn or revoked"), .review, 302765⟩,
  -- The certificate shall indicate the existence of the registered limited liability partnership, that it is in good standing, and shall list the names, if available, of those partners who are authorized to act with respect to real property instruments and who are named in the most recent applicable document filed with the Division.
  ⟨.duty, "The certificate", (.fact "if available, of those partners who are authorized to act with respect to real property instruments and who are named in the most recent applicable document filed with the Division"), .no, "indicate the existence of the registered limited liability partnership, that it is in good standing, and shall list the names", [], (.both (.fact "indicate the existence of the registered limited liability partnership, that it is in good standing,") (.fact "list the names")), .review, 302766⟩
]
def art17100 : Article := ⟨17100,"950 CMR 111.11",art17100p0⟩

-- 950 CMR 111.12 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17101p0 : Array Rule := #[
  -- The State Secretary shall, upon payment of the required fee, issue a certificate of registration to any registered limited liability partnership which appears from the records of the Secretary to have been duly registered and not withdrawn or revoked.
  ⟨.duty, "The State Secretary", (.fact "upon payment of the required fee"), .no, "issue a certificate of registration to any registered limited liability partnership which appears from the records of the Secretary to have been duly registered and not withdrawn or revoked", [], (.fact "issue a certificate of registration to any registered limited liability partnership which appears from the records of the Secretary to have been duly registered and not withdrawn or revoked"), .review, 302767⟩
]
def art17101 : Article := ⟨17101,"950 CMR 111.12",art17101p0⟩

-- 950 CMR 111.13 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17102p0 : Array Rule := #[
  -- The Division may supply blank forms for the documents required to be filed with the Division.
  ⟨.permission, "The Division", .yes, .no, "supply blank forms for the documents required to be filed with the Division", [], (.fact "supply blank forms for the documents required to be filed with the Division"), .draft, 302768⟩,
  -- The use of such forms is optional.
  ⟨.statement, "", .yes, .no, "The use of such forms is optional.", [], (.fact "The use of such forms is optional."), .nonoperative, 302769⟩,
  -- All documents submitted to the Division shall be submitted on standard size paper, 8 1/2 by 11 inches.
  ⟨.duty, "All documents submitted to the Division", .yes, .no, "be submitted on standard size paper, 8 1/2 by 11 inches", [], (.fact "be submitted on standard size paper, 8 1/2 by 11 inches"), .review, 302770⟩,
  -- Such documents shall be printed, lithographed, mimeographed, typewritten, or prepared by a similar process which, in the opinion of the director, produces copies suitable for a permanent record.
  ⟨.duty, "Such documents", .yes, .no, "be printed, lithographed, mimeographed, typewritten, or prepared by a similar process which, in the opinion of the director, produces copies suitable for a permanent record", [], (.fact "be printed, lithographed, mimeographed, typewritten, or prepared by a similar process which, in the opinion of the director, produces copies suitable for a permanent record"), .review, 302771⟩,
  -- All forms and documents shall be clear, easily readable, on heavy stock paper, and suitable for microfilming and repeated copying.
  ⟨.duty, "All forms and documents", .yes, .no, "be clear, easily readable, on heavy stock paper, and suitable for microfilming and repeated copying", [], (.fact "be clear, easily readable, on heavy stock paper, and suitable for microfilming and repeated copying"), .review, 302772⟩,
  -- The fees relative to limited liability partnerships are as follows: Registration $500.00 Annual Report $500.00 Amendments $100.00 Name Reservation/Transfer $ 15.00 Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00
  ⟨.statement, "", .yes, .no, "The fees relative to limited liability partnerships are as follows: Registration $500.00 Annual Report $500.00 Amendments $100.00 Name Reservation/Transfer $ 15.00 Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00", [], (.fact "The fees relative to limited liability partnerships are as follows: Registration $500.00 Annual Report $500.00 Amendments $100.00 Name Reservation/Transfer $ 15.00 Withdrawal $100.00 Certificate of Good Standing $ 25.00 Certificate of Existence $ 12.00"), .nonoperative, 302773⟩
]
def art17102 : Article := ⟨17102,"950 CMR 111.13",art17102p0⟩

-- 950 CMR 111.14 https://www.mass.gov/regulations/950-CMR-11100-limited-liability-partnerships
def art17103p0 : Array Rule := #[
  -- The records of the Division pertaining to limited liability partnerships shall be available for inspection during regular business hours.
  ⟨.duty, "The records of the Division pertaining to limited liability partnerships", .yes, .no, "be available for inspection during regular business hours", [], (.fact "be available for inspection during regular business hours"), .review, 302774⟩,
  -- REGULATORY AUTHORITY 950 CMR 111.00: MGL c. 108A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 111.00: MGL c. 108A.", [], (.fact "REGULATORY AUTHORITY 950 CMR 111.00: MGL c. 108A."), .nonoperative, 302775⟩
]
def art17103 : Article := ⟨17103,"950 CMR 111.14",art17103p0⟩

-- 950 CMR 112.01 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17104p0 : Array Rule := #[
  -- (1) 950 CMR 112.00 describes the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 156C, limited liability companies.
  ⟨.purpose, "950 CMR 112.00", .yes, .no, "the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 156C, limited liability companies", [], (.fact "the practices and procedures of the Corporations Division in the Office of the Secretary of the Commonwealth relative to M.G.L. c. 156C, limited liability companies"), .review, 302776⟩,
  -- (2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth administers the provisions of Massachusetts General Laws pertaining to limited liability companies.
  ⟨.statement, "", .yes, .no, "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth administers the provisions of Massachusetts General Laws pertaining to limited liability companies.", [], (.fact "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth administers the provisions of Massachusetts General Laws pertaining to limited liability companies."), .nonoperative, 302777⟩,
  -- The chief executive officer of the Corporations Division has the title, "Director of the Corporations Division".
  ⟨.statement, "", .yes, .no, "The chief executive officer of the Corporations Division has the title, \"Director of the Corporations Division\".", [], (.fact "The chief executive officer of the Corporations Division has the title, \"Director of the Corporations Division\"."), .nonoperative, 302778⟩,
  -- The Director may, subject to the approval of the Secretary, make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes.
  ⟨.permission, "The Director", (.fact "subject to the approval of the Secretary"), .no, "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes", [], (.fact "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and are necessary to carry out their purposes"), .review, 302779⟩,
  -- The Director is empowered to hear, examine and investigate matters subject to the provisions of the Massachusetts General Laws.
  ⟨.permission, "The Director", (.fact "subject to the provisions of the Massachusetts General Laws"), .no, "hear, examine and investigate matters", [], (.fact "hear, examine and investigate matters"), .review, 302780⟩,
  -- (3) From time to time, the Director may authorize any exceptions to 950 CMR 112.00 with respect to any specific requirement provided that such exceptions to 950 CMR 112.00 are in conformity with the provisions of the Massachusetts General Laws.
  ⟨.permission, "From time to time, the Director", (.fact "provided that such exceptions to 950 CMR 112.00 are in conformity with the provisions of the Massachusetts General Laws"), .no, "authorize any exceptions to 950 CMR 112.00 with respect to any specific requirement", [], (.fact "authorize any exceptions to 950 CMR 112.00 with respect to any specific requirement"), .review, 302781⟩
]
def art17104 : Article := ⟨17104,"950 CMR 112.01",art17104p0⟩

-- 950 CMR 112.02 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17105p0 : Array Rule := #[
  -- For the purposes of950 CMR 112.00, the following words and abbreviations shall, unless the context otherwise indicates, have the following meanings: Authorized Person means a manager or any person designated in the certificate of organization, any amendments thereto, or the most recent annual report as authorized to execute documents to be filed with the Division.
  ⟨.duty, "For the purposes of950 CMR 112.00, the following words and abbreviations", .yes, (.fact "unless the context otherwise indicates"), "have the following meanings: Authorized Person means a manager or any person designated in the certificate of organization, any amendments thereto, or the most recent annual report as authorized to execute documents to be filed with the Division", [], (.fact "have the following meanings: Authorized Person means a manager or any person designated in the certificate of organization, any amendments thereto, or the most recent annual report as authorized to execute documents to be filed with the Division"), .review, 302782⟩,
  -- If the LLC has not been formed, authorized person means the person forming the LLC, or, if the LLC is in the hands of a receiver, trustee or other court-appointed fiduciary, such receiver, trustee or fiduciary.
  ⟨.definition, "authorized person", (.both (.fact "If the LLC has not been formed") (.fact "if the LLC is in the hands of a receiver, trustee or other court-appointed fiduciary, such receiver, trustee or fiduciary")), .no, "the person forming the LLC, or", [], (.fact "the person forming the LLC, or"), .review, 302783⟩,
  -- Foreign Entity means an entity formed under a law other than the laws of the Commonwealth, including without limitation, any state, country or jurisdiction.
  ⟨.definition, "Foreign Entity", .yes, (.fact "other than the laws of the Commonwealth, including without limitation, any state, country or jurisdiction"), "an entity formed under a law", [], (.fact "an entity formed under a law"), .review, 302784⟩,
  -- For purposes of 950 CMR 112.00, the term foreign entity includes limited partnerships, limited liability companies, business trusts and corporations, including business, professional and non- profit corporations.
  ⟨.inclusion, "For purposes of 950 CMR 112.00, the term foreign entity", .yes, .no, "limited partnerships, limited liability companies, business trusts and corporations, including business, professional and non- profit corporations", [], (.fact "limited partnerships, limited liability companies, business trusts and corporations, including business, professional and non- profit corporations"), .review, 302785⟩,
  -- Foreign Limited Liability Company means a limited liability company formed under a law other than that of the Commonwealth, including without limitation, any state, country or jurisdiction, and denominated as such under the laws of such state, foreign country or other foreign jurisdiction.
  ⟨.definition, "Foreign Limited Liability Company", .yes, (.fact "other than that of the Commonwealth, including without limitation, any state, country or jurisdiction, and denominated as such under the laws of such state, foreign country or other foreign jurisdiction"), "a limited liability company formed under a law", [], (.fact "a limited liability company formed under a law"), .review, 302786⟩,
  -- Limited Liability Company and Domestic Limited Liability Company means an unincorporated organization having one more members and formed pursuant to M.G.L. c. 156C.
  ⟨.definition, "Limited Liability Company and Domestic Limited Liability Company", .yes, .no, "an unincorporated organization having one more members and formed pursuant to M.G.L. c. 156C", [], (.fact "an unincorporated organization having one more members and formed pursuant to M.G.L. c. 156C"), .review, 302787⟩,
  -- Manager means a person designated in the operating agreement or otherwise of a manager-managed limited liability company that is responsible alone or in concert with other managers for the management and conduct of the activities of the company.
  ⟨.definition, "Manager", .yes, .no, "a person designated in the operating agreement or otherwise of a manager-managed limited liability company that is responsible alone or in concert with other managers for the management and conduct of the activities of the company", [], (.fact "a person designated in the operating agreement or otherwise of a manager-managed limited liability company that is responsible alone or in concert with other managers for the management and conduct of the activities of the company"), .review, 302788⟩,
  -- Other Business Entity means a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156B, § 1.40, an association or a trust as defined in M.G.L. c. 182, § 1 that has filed a copy of its declaration of trust with the Division, a partnership whether general or limited and whether domestic or foreign, as defined respectively in M.G.L. c.108A, § 6 and MG.L. c. 109, § 1 and a foreign limited liability company as defined in 950 CMR 112.02.
  ⟨.definition, "Other Business Entity", .yes, .no, "a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156B, § 1.40, an association or a trust as defined in M.G.L. c. 182, § 1 that has filed a copy of its declaration of trust with the Division, a partnership whether general or limited and whether domestic or foreign, as defined respectively in M.G.L. c.108A, § 6 and MG.L. c. 109, § 1 and a foreign limited liability company as defined in 950 CMR 112.02", [], (.fact "a corporation to which M.G.L. c. 156D, Part 17, § 17.01 applies, a professional corporation and a foreign professional corporation each as defined in M.G.L. c. 156A, § 2, a foreign corporation as defined in M.G.L. c. 156B, § 1.40, an association or a trust as defined in M.G.L. c. 182, § 1 that has filed a copy of its declaration of trust with the Division, a partnership whether general or limited and whether domestic or foreign, as defined respectively in M.G.L. c.108A, § 6 and MG.L. c. 109, § 1 and a foreign limited liability company as defined in 950 CMR 112.02"), .review, 302789⟩,
  -- Person means a natural person, partnership, whether general or limited and whether domestic or foreign, limited liability company, foreign limited liability company, trust, estate, association, corporation, custodian, nominee or any other individual or entity in its own or any representative capacity.
  ⟨.definition, "Person", .yes, .no, "a natural person, partnership, whether general or limited and whether domestic or foreign, limited liability company, foreign limited liability company, trust, estate, association, corporation, custodian, nominee or any other individual or entity in its own or any representative capacity", [], (.fact "a natural person, partnership, whether general or limited and whether domestic or foreign, limited liability company, foreign limited liability company, trust, estate, association, corporation, custodian, nominee or any other individual or entity in its own or any representative capacity"), .review, 302790⟩,
  -- Personal Information means any information concerning an individual not required by law or regulation to be included in a document.
  ⟨.definition, "Personal Information", .yes, .no, "any information concerning an individual not required by law or regulation to be included in a document", [], (.fact "any information concerning an individual not required by law or regulation to be included in a document"), .review, 302791⟩,
  -- Examples of such information include social security number, driver's license number and date of birth.
  ⟨.inclusion, "Examples of such information", .yes, .no, "social security number, driver's license number and date of birth", [], (.fact "social security number, driver's license number and date of birth"), .review, 302792⟩,
  -- It may include residential address if such is not required by law.
  ⟨.permission, "It", (.fact "if such is not required by law"), .no, "include residential address", [], (.fact "include residential address"), .review, 302793⟩,
  -- Professional Service means the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists, acupuncturists and registered nurses, so long as the foregoing are licensed under the provisions of M.G.L. c. 112;
  ⟨.definition, "Professional Service", .yes, .no, "the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists, acupuncturists and registered nurses, so long as the foregoing are licensed under the provisions of M.G.L. c. 112", [], (.fact "the service performed by registered physicians and surgeons, chiropractors, podiatrists, engineers, electrologists, physical therapists, psychologists, certified public accountants, dentists, veterinarians, optometrists, acupuncturists and registered nurses, so long as the foregoing are licensed under the provisions of M.G.L. c. 112"), .review, 302794⟩,
  -- and by attorneys at law admitted to practice in the courts of the commonwealth under M.G .L. c. 111;
  ⟨.statement, "", .yes, .no, "and by attorneys at law admitted to practice in the courts of the commonwealth under M.G .L. c. 111;", [], (.fact "and by attorneys at law admitted to practice in the courts of the commonwealth under M.G .L. c. 111;"), .nonoperative, 302795⟩,
  -- and any other type of service which may be rendered only pursuant to a license under the laws of the commonwealth.
  ⟨.permission, "and any other type of service", (.fact "which"), .no, "be rendered only pursuant to a license under the laws of the commonwealth", [], (.fact "be rendered only pursuant to a license under the laws of the commonwealth"), .review, 302796⟩,
  -- Records means the records required to be maintained by a limited liability company pursuant to M.G.L. c. 156C, § 9.
  ⟨.definition, "Records", .yes, .no, "the records required to be maintained by a limited liability company pursuant to M.G.L. c. 156C, § 9", [], (.fact "the records required to be maintained by a limited liability company pursuant to M.G.L. c. 156C, § 9"), .review, 302797⟩,
  -- Singular and Plural Forms -singular nouns shall include plural nouns and plural nouns shall include the singular unless the context otherwise requires.
  ⟨.inclusion, "Singular and Plural Forms -singular nouns", .yes, (.fact "unless the context otherwise requires"), "plural nouns and plural nouns shall include the singular", [], (.fact "plural nouns and plural nouns shall include the singular"), .review, 302798⟩
]
def art17105 : Article := ⟨17105,"950 CMR 112.02",art17105p0⟩

-- 950 CMR 112.03 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17106p0 : Array Rule := #[
  -- Documents shall be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Liability Company Section, One Ashburton Place, l7th Floor, Boston, MA 02108-1512 If the document is mailed, the envelope shall clearly identify the type of document enclosed.
  ⟨.duty, "Documents", (.fact "If the document is mailed, the envelope shall clearly identify the type of document enclosed"), .no, "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Liability Company Section, One Ashburton Place, l7th Floor, Boston, MA 02108-1512", [], (.fact "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Limited Liability Company Section, One Ashburton Place, l7th Floor, Boston, MA 02108-1512"), .review, 302799⟩,
  -- Documents submitted to any other area of the office or to any district office will not be considered received until received by the Division at the address noted above.
  ⟨.construction, "Documents submitted to any other area of the office or to any district office", .yes, .no, "be considered received until received by the Division at the address noted above", [], (.fact "be considered received until received by the Division at the address noted above"), .review, 302800⟩
]
def art17106 : Article := ⟨17106,"950 CMR 112.03",art17106p0⟩

-- 950 CMR 112.04 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17107p0 : Array Rule := #[
  -- (1) The Division also offers online services at the Division's website.
  ⟨.statement, "", .yes, .no, "(1) The Division also offers online services at the Division's website.", [], (.fact "(1) The Division also offers online services at the Division's website."), .nonoperative, 302801⟩,
  -- Services offered online include filing documents, ordering certificates and certified copies and searching Division records.
  ⟨.inclusion, "Services offered online", .yes, .no, "filing documents, ordering certificates and certified copies and searching Division records", [], (.fact "filing documents, ordering certificates and certified copies and searching Division records"), .review, 302802⟩,
  -- (2) General inquiries to the Division may also be made by electronic mail to corpinfo@sec.state.ma.us.
  ⟨.permission, "General inquiries to the Division", .yes, .no, "also be made by electronic mail to corpinfo@sec.state.ma.us", [], (.fact "also be made by electronic mail to corpinfo@sec.state.ma.us"), .draft, 302803⟩,
  -- Electronic mail cannot be used to file limited liability company documents, request certificates, certified copies or searches of the records.
  ⟨.ban, "Electronic mail", .yes, .no, "be used to file limited liability company documents, request certificates, certified copies or searches of the records", [], (.fact "be used to file limited liability company documents, request certificates, certified copies or searches of the records"), .review, 302804⟩
]
def art17107 : Article := ⟨17107,"950 CMR 112.04",art17107p0⟩

-- 950 CMR 112.05 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17108p0 : Array Rule := #[
  -- (1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.", [], (.fact "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays."), .nonoperative, 302805⟩,
  -- The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.", [], (.fact "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays."), .nonoperative, 302806⟩,
  -- (2) Authorized facsimile and electronic transmissions may be made 24 hours per day, 365 days per year, except for scheduled maintenance and unscheduled interruptions of service.
  ⟨.permission, "Authorized facsimile and electronic transmissions", .yes, (.fact "except for scheduled maintenance and unscheduled interruptions of service"), "be made 24 hours per day, 365 days per year", [], (.fact "be made 24 hours per day, 365 days per year"), .review, 302807⟩
]
def art17108 : Article := ⟨17108,"950 CMR 112.05",art17108p0⟩

-- 950 CMR 112.06 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17109p0 : Array Rule := #[
  -- (1) A document shall be submitted in the English language except that an LLC name need not be in English if written in English letters or Arabic or Roman numerals.
  ⟨.duty, "A document", .yes, (.fact "except that an LLC name need not be in English if written in English letters or Arabic or Roman numerals"), "be submitted in the English language", [], (.fact "be submitted in the English language"), .review, 302808⟩,
  -- (2) A document shall be typed or printed.
  ⟨.duty, "A document", .yes, .no, "be typed or printed", [], (.fact "be typed or printed"), .review, 302809⟩,
  -- It may not be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156C and 950 CMR 112.00.
  ⟨.ban, "It", .yes, .no, "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156C and 950 CMR 112.00", [], (.fact "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156C and 950 CMR 112.00"), .review, 302810⟩,
  -- It may also contain other information relevant to the business affairs of the LLC, except that the Division, in its discretion, may reject or redact a document containing any personal information.
  ⟨.permission, "It", .yes, (.fact "except that the Division, in its discretion, may reject or redact a document containing any personal information"), "also contain other information relevant to the business affairs of the LLC", [], (.fact "also contain other information relevant to the business affairs of the LLC"), .review, 302811⟩,
  -- (4) The execution of a certificate by an authorized person constitutes an affirmation, under penalties of perjury, that the facts stated therein are true.
  ⟨.statement, "", .yes, .no, "(4) The execution of a certificate by an authorized person constitutes an affirmation, under penalties of perjury, that the facts stated therein are true.", [], (.fact "(4) The execution of a certificate by an authorized person constitutes an affirmation, under penalties of perjury, that the facts stated therein are true."), .nonoperative, 302812⟩,
  -- (5) Each certificate required to be filed with the Division pursuant to M.G.L. c. 156C shall be originally signed by:
  ⟨.duty, "Each certificate required to be filed with the Division pursuant to M.G.L. c. 156C", .yes, .no, "be originally signed by", [], (.fact "be originally signed by"), .review, 302813⟩,
  -- (a) the person forming the limited liability company, if the limited liability company has not been formed;
  ⟨.statement, "", .yes, .no, "(a) the person forming the limited liability company, if the limited liability company has not been formed;", [], (.fact "(a) the person forming the limited liability company, if the limited liability company has not been formed;"), .nonoperative, 302814⟩,
  -- (b) any manager, if the limited liability company has managers, or by any other person authorized to file documents with the Division as set forth in the certificate of organization, any amendment thereto or the most recent annual report;
  ⟨.statement, "", .yes, .no, "(b) any manager, if the limited liability company has managers, or by any other person authorized to file documents with the Division as set forth in the certificate of organization, any amendment thereto or the most recent annual report;", [], (.fact "(b) any manager, if the limited liability company has managers, or by any other person authorized to file documents with the Division as set forth in the certificate of organization, any amendment thereto or the most recent annual report;"), .nonoperative, 302815⟩,
  -- or (c) a receiver, trustee, or other court appointed fiduciary.
  ⟨.statement, "", .yes, .no, "or (c) a receiver, trustee, or other court appointed fiduciary.", [], (.fact "or (c) a receiver, trustee, or other court appointed fiduciary."), .nonoperative, 302816⟩,
  -- (6) Unless otherwise provided in the operating agreement any person may sign a certificate as an agent, including an attorney-in-fact.
  ⟨.permission, "", .yes, (.fact "Unless otherwise provided in the operating agreement any person"), "sign a certificate as an agent, including an attorney-in-fact", [], (.fact "sign a certificate as an agent, including an attorney-in-fact"), .review, 302817⟩,
  -- The certificate must specify if a person is signing as an agent, and the name of the agent.
  ⟨.duty, "The certificate", (.fact "if a person is signing as an agent, and the name of the agent"), .no, "specify", [], (.fact "specify"), .review, 302818⟩,
  -- (7) (a) A foreign entity that is a manager of a domestic lin1ited liability company or of a foreign limited liability company doing business in the Commonwealth, must register to do business with the Corporations Division by filing an Application for Registration pursuant to M.
  ⟨.duty, "A foreign entity", (.fact "that is a manager of a domestic lin1ited liability company or of a foreign limited liability company doing business in the Commonwealth"), .no, "register to do business with the Corporations Division by filing an Application for Registration pursuant to M", [], (.fact "register to do business with the Corporations Division by filing an Application for Registration pursuant to M"), .review, 302819⟩,
  -- G .L. c.109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D, § 15.03 and M.G.L. c. 182.
  ⟨.statement, "", .yes, .no, "G .L. c.109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D, § 15.03 and M.G.L. c. 182.", [], (.fact "G .L. c.109, § 49, M.G.L. c. 156C, § 48, M.G.L. c. 156D, § 15.03 and M.G.L. c. 182."), .nonoperative, 302820⟩,
  -- (b) Notwithstanding the foregoing, a foreign entity is not required to register if: 1. it is the manager of a domestic limited liability company that is organized to do business wholly outside of Massachusetts and a. the certificate of organization for the domestic limited liability company includes a provision in the certificate stating that fact and b. the date of formation and legal existence of the manager is verifiable on a public website without charge or the limited liability company provides a certificate from the home jurisdiction of the manager reflecting said information;
  ⟨.inclusion, "a foreign entity is not required to register", (.both (.fact "Notwithstanding the foregoing") (.fact "if: 1. it is the manager of a domestic limited liability company that is organized to do business wholly outside of Massachusetts and a. the certificate of organization for the domestic limited liability company")), .no, "a provision in the certificate stating that fact and b. the date of formation and legal existence of the manager is verifiable on a public website without charge or the limited liability company provides a certificate from the home jurisdiction of the manager reflecting said information", [], (.fact "a provision in the certificate stating that fact and b. the date of formation and legal existence of the manager is verifiable on a public website without charge or the limited liability company provides a certificate from the home jurisdiction of the manager reflecting said information"), .review, 302821⟩,
  -- or 2. it is a manager of a foreign entity that has registered to manage another entity and the management of that entity is the sole activity of the foreign entity in the Commonwealth.
  ⟨.statement, "", .yes, .no, "or 2. it is a manager of a foreign entity that has registered to manage another entity and the management of that entity is the sole activity of the foreign entity in the Commonwealth.", [], (.fact "or 2. it is a manager of a foreign entity that has registered to manage another entity and the management of that entity is the sole activity of the foreign entity in the Commonwealth."), .nonoperative, 302822⟩
]
def art17109 : Article := ⟨17109,"950 CMR 112.06",art17109p0⟩

-- 950 CMR 112.07 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17110p0 : Array Rule := #[
  -- The Division may supply forms for documents required to be filed with the Division.
  ⟨.permission, "The Division", .yes, .no, "supply forms for documents required to be filed with the Division", [], (.fact "supply forms for documents required to be filed with the Division"), .draft, 302823⟩,
  -- The use of official forms is optional.
  ⟨.statement, "", .yes, .no, "The use of official forms is optional.", [], (.fact "The use of official forms is optional."), .nonoperative, 302824⟩,
  -- Copies of the forms are available on the Division's website.
  ⟨.statement, "", .yes, .no, "Copies of the forms are available on the Division's website.", [], (.fact "Copies of the forms are available on the Division's website."), .nonoperative, 302825⟩,
  -- Any document submitted to the Division not on an official form must be on standard size paper, 8 ½ by 11 inches and follow the format specifications contained in 950 CMR 112.00.
  ⟨.duty, "Any document submitted to the Division not on an official form", .yes, .no, "be on standard size paper, 8 ½ by 11 inches and follow the format specifications contained in 950 CMR 112.00", [], (.fact "be on standard size paper, 8 ½ by 11 inches and follow the format specifications contained in 950 CMR 112.00"), .review, 302826⟩,
  -- The minimum font size is ten. A document which does not comply with size requirements, format specifications or font size will be rejected.
  ⟨.definition, "The minimum font size is ten", .yes, .no, "A document which does not comply with size requirements, format specifications or font size will be rejected", [], (.fact "A document which does not comply with size requirements, format specifications or font size will be rejected"), .review, 302827⟩
]
def art17110 : Article := ⟨17110,"950 CMR 112.07",art17110p0⟩

-- 950 CMR 112.08 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17111p0 : Array Rule := #[
  -- Documents submitted to the Division need not be accompanied by a photo copy or duplicate original.
  ⟨.statement, "", .yes, .no, "Documents submitted to the Division need not be accompanied by a photo copy or duplicate original.", [], (.fact "Documents submitted to the Division need not be accompanied by a photo copy or duplicate original."), .nonoperative, 302828⟩,
  -- If a photocopy or duplicate original is submitted, the Division will return the filed duplicate original or photocopy by mail to the filer only if the filer has provided a self -addressed postage pre-paid return envelope.
  ⟨.procedure, "the Division", (.both (.fact "If a photocopy or duplicate original is submitted") (.fact "only if the filer has provided a self -addressed postage pre-paid return envelope")), .no, "return the filed duplicate original or photocopy by mail to the filer", [], (.fact "return the filed duplicate original or photocopy by mail to the filer"), .review, 302829⟩,
  -- If the Secretary finds that the document submitted to him complies with law, he shall endorse on the document the word "filed" and the day, month, year and time of filing.
  ⟨.duty, "he", (.fact "If the Secretary finds that the document submitted to him complies with law"), .no, "endorse on the document the word \"filed\" and the day, month, year and time of filing", [], (.fact "endorse on the document the word \"filed\" and the day, month, year and time of filing"), .review, 302830⟩,
  -- A copy of all filed documents may be obtained from the Division's website.
  ⟨.permission, "A copy of all filed documents", .yes, .no, "be obtained from the Division's website", [], (.fact "be obtained from the Division's website"), .review, 302831⟩
]
def art17111 : Article := ⟨17111,"950 CMR 112.08",art17111p0⟩

-- 950 CMR 112.09 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17112p0 : Array Rule := #[
  -- A document may be tendered for filing by:
  ⟨.permission, "A document", .yes, .no, "be tendered for filing by", [], (.fact "be tendered for filing by"), .review, 302832⟩,
  -- (1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;
  ⟨.statement, "", .yes, .no, "(1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;", [], (.fact "(1) personal or courier delivery to the Division at One Ashburton Place, Room 1717, Boston, MA during regular business hours;"), .nonoperative, 302833⟩,
  -- (2) postal service delivery addressed One Ashburton Place, Room 171 7, Boston, MA 02108;
  ⟨.statement, "", .yes, .no, "(2) postal service delivery addressed One Ashburton Place, Room 171 7, Boston, MA 02108;", [], (.fact "(2) postal service delivery addressed One Ashburton Place, Room 171 7, Boston, MA 02108;"), .nonoperative, 302834⟩,
  -- (3) facsimile delivery in a manner authorized by the Division on its website;
  ⟨.statement, "", .yes, .no, "(3) facsimile delivery in a manner authorized by the Division on its website;", [], (.fact "(3) facsimile delivery in a manner authorized by the Division on its website;"), .nonoperative, 302835⟩,
  -- or (4) electronic transmission in the manner authorized by the Division on its website.
  ⟨.statement, "", .yes, .no, "or (4) electronic transmission in the manner authorized by the Division on its website.", [], (.fact "or (4) electronic transmission in the manner authorized by the Division on its website."), .nonoperative, 302836⟩
]
def art17112 : Article := ⟨17112,"950 CMR 112.09",art17112p0⟩

-- 950 CMR 112.10 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17113p0 : Array Rule := #[
  -- Documents are effective on the date approved by the Division, unless M.G.L. c. 156C authorizes and the document specifies a later effective date, which shall be a date certain.
  ⟨.construction, "Documents are effective on the date approved by the Division", (.fact "which"), (.fact "unless M.G.L. c. 156C authorizes and the document specifies a later effective date"), "be a date certain", [], (.fact "be a date certain"), .review, 302837⟩
]
def art17113 : Article := ⟨17113,"950 CMR 112.10",art17113p0⟩

-- 950 CMR 112.11 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17114p0 : Array Rule := #[
  -- (1) In order to form a domestic limited liability company, one or more persons must execute a certificate of organization.
  ⟨.duty, "In order to form a domestic limited liability company, one or more persons", .yes, .no, "execute a certificate of organization", [], (.fact "execute a certificate of organization"), .draft, 302838⟩,
  -- The certificate shall set forth in the order provided in 950 CMR 112.11(a) through G):
  ⟨.duty, "The certificate", .yes, .no, "set forth in the order provided in 950 CMR 112.11(a) through G)", [], (.fact "set forth in the order provided in 950 CMR 112.11(a) through G)"), .review, 302839⟩,
  -- (a) the federal employer identification number, if available;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number, if available;", [], (.fact "(a) the federal employer identification number, if available;"), .nonoperative, 302840⟩,
  -- (b ) the name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(b ) the name of the limited liability company;", [], (.fact "(b ) the name of the limited liability company;"), .nonoperative, 302841⟩,
  -- (c) the street address of the office in the Commonwealth at which its records will be maintained;
  ⟨.procedure, "the street address of the office in the Commonwealth at", (.fact "which its records"), .no, "be maintained", [], (.fact "be maintained"), .review, 302842⟩,
  -- (d) the general character of its business, and if the limited liability company is organized to render a professional service, the service to be rendered, the name and address of each member or manager who will render a service in the Commonwealth, and a statement that the limited liability company will abide by and be subject to any conditions or limitations established by any applicable regulating board, including the provisions of liability insurance required by M.G.L. c. 156C, § 65.
  ⟨.procedure, "the general character of its business, and the service to be rendered, the name and address of each member or manager", (.both (.fact "if the limited liability company is organized to render a professional service") (.both (.fact "subject to any conditions or limitations established by any applicable regulating board, including the provisions of liability insurance required by M.G.L. c. 156C, § 65") (.fact "who"))), .no, "render a service in the Commonwealth, and a statement that the limited liability company will abide by and be", [], (.fact "render a service in the Commonwealth, and a statement that the limited liability company will abide by and be"), .review, 302843⟩,
  -- If the limited liability company is to render a professional service, the certificate of organization shall be accompanied by a certificate of any applicable regulating board that each member or manager who will render a professional service in the Commonwealth is duly licensed;
  ⟨.duty, "the certificate of organization", (.fact "If the limited liability company is to render a professional service"), .no, "be accompanied by a certificate of any applicable regulating board that each member or manager who will render a professional service in the Commonwealth is duly licensed", [], (.fact "be accompanied by a certificate of any applicable regulating board that each member or manager who will render a professional service in the Commonwealth is duly licensed"), .review, 302844⟩,
  -- (e) the latest date of dissolution, if specified;
  ⟨.statement, "", .yes, .no, "(e) the latest date of dissolution, if specified;", [], (.fact "(e) the latest date of dissolution, if specified;"), .nonoperative, 302845⟩,
  -- (f) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 156C, § 5 and the agent's written consent to the appointment either on the certificate or attached thereto.
  ⟨.statement, "", .yes, .no, "(f) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 156C, § 5 and the agent's written consent to the appointment either on the certificate or attached thereto.", [], (.fact "(f) the name and street address of the resident agent for service of process in the Commonwealth required to be maintained by M.G.L. c. 156C, § 5 and the agent's written consent to the appointment either on the certificate or attached thereto."), .nonoperative, 302846⟩,
  -- (g) the name of each manager and, if different from the office location, their business address.
  ⟨.statement, "", .yes, .no, "(g) the name of each manager and, if different from the office location, their business address.", [], (.fact "(g) the name of each manager and, if different from the office location, their business address."), .nonoperative, 302847⟩,
  -- If there are no managers, include a statement to that effect;
  ⟨.inclusion, "", (.fact "If there are no managers"), .no, "a statement to that effect", [], (.fact "a statement to that effect"), .review, 302848⟩,
  -- and (h) the name of each person in addition to the manager who is authorized to execute documents to be filed with the Division., and their business address if different from the office location.
  ⟨.permission, "and (h) the name of each person in addition to the manager", (.both (.fact "if different from the office location") (.fact "who")), .no, "execute documents to be filed with the Division., and their business address", [], (.fact "execute documents to be filed with the Division., and their business address"), .review, 302849⟩,
  -- At least one person shall be named if there are no managers.
  ⟨.duty, "At least one person", (.fact "if there are no managers"), .no, "be named", [⟨"At least one person",.ge,1,1,"person"⟩], (.fact "be named"), .review, 302850⟩,
  -- The registration may, in addition, include:
  ⟨.permission, "The registration", .yes, .no, "in addition, include", [], (.fact "in addition, include"), .review, 302851⟩,
  -- (i) the name of each person authorized to execute, acknowledge, deliver, and record any recordable instrument purporting to affect an interest in real property and their business address if different from the office location;
  ⟨.statement, "", .yes, .no, "(i) the name of each person authorized to execute, acknowledge, deliver, and record any recordable instrument purporting to affect an interest in real property and their business address if different from the office location;", [], (.fact "(i) the name of each person authorized to execute, acknowledge, deliver, and record any recordable instrument purporting to affect an interest in real property and their business address if different from the office location;"), .nonoperative, 302852⟩,
  -- and (j) any other matters the authorized persons determine to include therein.
  ⟨.inclusion, "and (j) any other matters the authorized persons determine to", .yes, .no, "therein", [], (.fact "therein"), .review, 302853⟩,
  -- The fee for filing the certificate of registration shall be $500.00.
  ⟨.duty, "The fee for filing the certificate of registration", .yes, .no, "be $500.00", [], (.fact "be $500.00"), .review, 302854⟩,
  -- (2) A limited liability company is formed at the time of filing of the certificate of organization with the Division or at any later time specified in the certificate of organization if, in either case, there has been substantial compliance with the requirements of M.G.L. c. 156C, § 12.
  ⟨.statement, "", .yes, .no, "(2) A limited liability company is formed at the time of filing of the certificate of organization with the Division or at any later time specified in the certificate of organization if, in either case, there has been substantial compliance with the requirements of M.G.L. c. 156C, § 12.", [], (.fact "(2) A limited liability company is formed at the time of filing of the certificate of organization with the Division or at any later time specified in the certificate of organization if, in either case, there has been substantial compliance with the requirements of M.G.L. c. 156C, § 12."), .nonoperative, 302855⟩
]
def art17114 : Article := ⟨17114,"950 CMR 112.11",art17114p0⟩

-- 950 CMR 112.12 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17115p0 : Array Rule := #[
  -- (1) the name of the limited liability company:
  ⟨.statement, "", .yes, .no, "(1) the name of the limited liability company:", [], (.fact "(1) the name of the limited liability company:"), .nonoperative, 302856⟩,
  -- (a) shall contain the words "limited liability company", "limited company", or the abbreviation "L.L.C.", "L.C.", "LLC" or "LC";
  ⟨.duty, "", .yes, .no, "contain the words \"limited liability company\", \"limited company\", or the abbreviation \"L.L.C.\", \"L.C.\", \"LLC\" or \"LC\"", [], (.fact "contain the words \"limited liability company\", \"limited company\", or the abbreviation \"L.L.C.\", \"L.C.\", \"LLC\" or \"LC\""), .review, 302857⟩,
  -- (b) may contain the name of a member or manager;
  ⟨.permission, "", .yes, .no, "contain the name of a member or manager", [], (.fact "contain the name of a member or manager"), .review, 302858⟩,
  -- and (c) may not be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division, except with the written consent of the corporation, limited partnership, limited liability company, business trust or owner of the mark previously filed with the Division.
  ⟨.construction, "and (c)", .yes, (.fact "except with the written consent of the corporation, limited partnership, limited liability company, business trust or owner of the mark previously filed with the Division"), "be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division", [], (.fact "be the same as, or deceptively similar to the name of any corporation, limited partnership, or limited liability company reserved or organized under the laws of the Commonwealth or registered as a foreign corporation, foreign limited partnership, or foreign limited liability company in the commonwealth, business trust or trademark/service mark filed with the Division"), .review, 302859⟩,
  -- (2) Any person intending to organize a limited liability company, any domestic limited liability company or foreign limited liability company registered in the Commonwealth or any foreign limited liability company intending to register in the Commonwealth may reserve the exclusive right to use a name, if available under the laws of the Commonwealth.
  ⟨.permission, "Any person intending to organize a limited liability company, any domestic limited liability company or foreign limited liability company registered in the Commonwealth or any foreign limited liability company intending to register in the Commonwealth", (.fact "if available under the laws of the Commonwealth"), .no, "reserve the exclusive right to use a name", [], (.fact "reserve the exclusive right to use a name"), .review, 302860⟩,
  -- The reservation shall be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant.
  ⟨.duty, "The reservation", .yes, .no, "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant", [], (.fact "be made by filing an application with the Division specifying the name to be reserved and the name and address of the applicant"), .review, 302861⟩,
  -- The application must be accompanied by a $30.00 filing fee.
  ⟨.duty, "The application", .yes, .no, "be accompanied by a $30.00 filing fee", [], (.fact "be accompanied by a $30.00 filing fee"), .review, 302862⟩,
  -- The name shall be reserved for a period of 60 days.
  ⟨.duty, "The name", .yes, .no, "be reserved for a period of 60 days", [], (.fact "be reserved for a period of 60 days"), .review, 302863⟩,
  -- The reservation may be extended for an additiona160 day period upon written request of the applicant and payment of an additional $30.00 fee.
  ⟨.permission, "The reservation", (.fact "upon written request of the applicant and payment of an additional $30.00 fee"), .no, "be extended for an additiona160 day period", [], (.fact "be extended for an additiona160 day period"), .review, 302864⟩,
  -- The right to the exclusive use of a reserved name may be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $30.00.
  ⟨.permission, "The right to the exclusive use of a reserved name", .yes, .no, "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $30.00", [], (.fact "be transferred to any other person by filing a notice of the transfer, executed by the applicant for whom the name was reserved, specifying the name and address of the transferee and accompanied by a fee of $30.00"), .review, 302865⟩
]
def art17115 : Article := ⟨17115,"950 CMR 112.12",art17115p0⟩

-- 950 CMR 112.13 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17116p0 : Array Rule := #[
  -- (1) Each domestic and foreign limited liability company authorized to transact business in the Commonwealth must continuously maintain a resident agent and office in the Commonwealth.
  ⟨.duty, "Each domestic and foreign limited liability company authorized to transact business in the Commonwealth", .yes, .no, "continuously maintain a resident agent and office in the Commonwealth", [], (.fact "continuously maintain a resident agent and office in the Commonwealth"), .review, 302866⟩,
  -- (2) The office address of the resident agent must be a street address.
  ⟨.construction, "The office address of the resident agent", .yes, .no, "be a street address", [], (.fact "be a street address"), .review, 302867⟩,
  -- A post office address is not sufficient.
  ⟨.statement, "", .yes, .no, "A post office address is not sufficient.", [], (.fact "A post office address is not sufficient."), .nonoperative, 302868⟩,
  -- (3) The registered agent may be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth.
  ⟨.permission, "The registered agent", .yes, .no, "be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth", [], (.fact "be an individual, a domestic corporation, a domestic not for profit corporation, a domestic other business entity authorized by law, a foreign corporation qualified to do business in the Commonwealth or a foreign other business entity authorized by law and qualified to do business in the Commonwealth"), .review, 302869⟩,
  -- (4) A domestic limited liability company or a foreign limited liability company authorized to transact business in the Commonwealth shall change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address.
  ⟨.duty, "A domestic limited liability company or a foreign limited liability company authorized to transact business in the Commonwealth", .yes, .no, "change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address", [], (.fact "change its resident agent or the street address of the resident agent by filing a certificate of change of agent/office address"), .review, 302870⟩,
  -- Such certificate shall set forth:
  ⟨.duty, "Such certificate", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302871⟩,
  -- (a) the exact name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the limited liability company;", [], (.fact "(a) the exact name of the limited liability company;"), .nonoperative, 302872⟩,
  -- (b) the current street address of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the current street address of the resident agent;", [], (.fact "(b) the current street address of the resident agent;"), .nonoperative, 302873⟩,
  -- (c) the new street address of the resident agent;
  ⟨.statement, "", .yes, .no, "(c) the new street address of the resident agent;", [], (.fact "(c) the new street address of the resident agent;"), .nonoperative, 302874⟩,
  -- (d) the name of the current resident agent;
  ⟨.statement, "", .yes, .no, "(d) the name of the current resident agent;", [], (.fact "(d) the name of the current resident agent;"), .nonoperative, 302875⟩,
  -- (e) the name of the new resident agent if the current resident is to be changed;
  ⟨.statement, "", .yes, .no, "(e) the name of the new resident agent if the current resident is to be changed;", [], (.fact "(e) the name of the new resident agent if the current resident is to be changed;"), .nonoperative, 302876⟩,
  -- and (f) the new resident agent's written consent to the appointment if the certificate sets forth the name of a new resident agent.
  ⟨.purpose, "and (f) the new resident agent's written consent to the appointment", (.fact "if the certificate"), .no, "the name of a new resident agent", [], (.fact "the name of a new resident agent"), .review, 302877⟩,
  -- (5) A resident agent shall change the street address of his office of any domestic limited liability company or foreign limited liability company authorized to transact business in the Commonwealth for which he is a resident agent by filing a statement of change of resident office.
  ⟨.duty, "A resident agent", .yes, .no, "change the street address of his office of any domestic limited liability company or foreign limited liability company authorized to transact business in the Commonwealth for which he is a resident agent by filing a statement of change of resident office", [], (.fact "change the street address of his office of any domestic limited liability company or foreign limited liability company authorized to transact business in the Commonwealth for which he is a resident agent by filing a statement of change of resident office"), .review, 302878⟩,
  -- The statement of change shall set forth:
  ⟨.duty, "The statement of change", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302879⟩,
  -- (a) the name of the agent; (b) the exact name of each domestic or foreign limited liability company;
  ⟨.statement, "", .yes, .no, "(a) the name of the agent; (b) the exact name of each domestic or foreign limited liability company;", [], (.fact "(a) the name of the agent; (b) the exact name of each domestic or foreign limited liability company;"), .nonoperative, 302880⟩,
  -- (c) the current office address; (d) the new office address;
  ⟨.statement, "", .yes, .no, "(c) the current office address; (d) the new office address;", [], (.fact "(c) the current office address; (d) the new office address;"), .nonoperative, 302881⟩,
  -- and (e) a certification that each limited liability company listed therein has been notified in writing of the change as required by M.G.L. c. 156C, §§ 5A and 51.
  ⟨.statement, "", .yes, .no, "and (e) a certification that each limited liability company listed therein has been notified in writing of the change as required by M.G.L. c. 156C, §§ 5A and 51.", [], (.fact "and (e) a certification that each limited liability company listed therein has been notified in writing of the change as required by M.G.L. c. 156C, §§ 5A and 51."), .nonoperative, 302882⟩,
  -- The Statement of Change must be signed by the resident agent.
  ⟨.duty, "The Statement of Change", .yes, .no, "be signed by the resident agent", [], (.fact "be signed by the resident agent"), .review, 302883⟩,
  -- It is effective on the time and date approved by the Division.
  ⟨.commencement, "It", .yes, .no, "on the time and date approved by the Division", [], (.fact "on the time and date approved by the Division"), .review, 302884⟩,
  -- (6) A resident agent shall resign his appointment filing a statement of resignation with the Division.
  ⟨.duty, "A resident agent", .yes, .no, "resign his appointment filing a statement of resignation with the Division", [], (.fact "resign his appointment filing a statement of resignation with the Division"), .draft, 302885⟩,
  -- The statement of resignation shall set forth:
  ⟨.duty, "The statement of resignation", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302886⟩,
  -- (a) the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(a) the name of the resident agent;", [], (.fact "(a) the name of the resident agent;"), .nonoperative, 302887⟩,
  -- (b) the exact name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(b) the exact name of the limited liability company;", [], (.fact "(b) the exact name of the limited liability company;"), .nonoperative, 302888⟩,
  -- ( c) the current office address of the resident agent;
  ⟨.statement, "", .yes, .no, "( c) the current office address of the resident agent;", [], (.fact "( c) the current office address of the resident agent;"), .nonoperative, 302889⟩
]
def art17116p1 : Array Rule := #[
  -- (d) a statement that the agent resigns his appointment as resident agent of the limited liability company;
  ⟨.statement, "", .yes, .no, "(d) a statement that the agent resigns his appointment as resident agent of the limited liability company;", [], (.fact "(d) a statement that the agent resigns his appointment as resident agent of the limited liability company;"), .nonoperative, 302890⟩,
  -- (e) a statement indicating whether the resident agent office address will be discontinued;
  ⟨.procedure, "a statement indicating whether the resident agent office address", .yes, .no, "be discontinued", [], (.fact "be discontinued"), .review, 302891⟩,
  -- and (f) a statement that a copy of the resignation has been furnished to the limited liability company.
  ⟨.statement, "", .yes, .no, "and (f) a statement that a copy of the resignation has been furnished to the limited liability company.", [], (.fact "and (f) a statement that a copy of the resignation has been furnished to the limited liability company."), .nonoperative, 302892⟩,
  -- The statement of resignation must be signed by the registered agent.
  ⟨.duty, "The statement of resignation", .yes, .no, "be signed by the registered agent", [], (.fact "be signed by the registered agent"), .review, 302893⟩,
  -- The signature may be original or facsimile.
  ⟨.permission, "The signature", .yes, .no, "be original or facsimile", [], (.fact "be original or facsimile"), .review, 302894⟩,
  -- The resignation, and if applicable, the discontinuance of the office address, shall be effective on the 31st day after the date on which the statement was filed.
  ⟨.construction, "The resignation, and the discontinuance of the office address", (.fact "if applicable"), .no, "be effective on the 31st day after the date on which the statement was filed", [], (.fact "be effective on the 31st day after the date on which the statement was filed"), .review, 302895⟩
]
def art17116 : Article := ⟨17116,"950 CMR 112.13",(art17116p0 ++ art17116p1)⟩

-- 950 CMR 112.14 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17117p0 : Array Rule := #[
  -- Each limited liability company shall file an annual report with the Division on or before the anniversary date of the filing of its original certificate of organization.
  ⟨.duty, "Each limited liability company", .yes, .no, "file an annual report with the Division on or before the anniversary date of the filing of its original certificate of organization", [], (.fact "file an annual report with the Division on or before the anniversary date of the filing of its original certificate of organization"), .review, 302896⟩,
  -- The report shall be titled "Annual Report", specify the year, contain, in the order provided in 950 CMR 112.11, all information required to be included in the certificate, and any other matters the authorized person(s) determine to include therein.
  ⟨.duty, "The report", .yes, .no, "be titled \"Annual Report\", specify the year, contain, in the order provided in 950 CMR 112.11, all information required to be included in the certificate, and any other matters the authorized person(s) determine to include therein", [], (.fact "be titled \"Annual Report\", specify the year, contain, in the order provided in 950 CMR 112.11, all information required to be included in the certificate, and any other matters the authorized person(s) determine to include therein"), .review, 302897⟩,
  -- The annual report may amend any information in the certificate, except that any change pertaining to registered agent or office must be made as provided in 950 CMR 112.13.
  ⟨.permission, "The annual report", .yes, (.fact "except that any change pertaining to registered agent or office must be made as provided in 950 CMR 112.13"), "amend any information in the certificate", [], (.fact "amend any information in the certificate"), .review, 302898⟩,
  -- The report shall specifically identify each amendment.
  ⟨.duty, "The report", .yes, .no, "specifically identify each amendment", [], (.fact "specifically identify each amendment"), .draft, 302899⟩,
  -- The annual report shall be accompanied by a fee of $500.00.
  ⟨.duty, "The annual report", .yes, .no, "be accompanied by a fee of $500.00", [], (.fact "be accompanied by a fee of $500.00"), .review, 302900⟩
]
def art17117 : Article := ⟨17117,"950 CMR 112.14",art17117p0⟩

-- 950 CMR 112.15 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17118p0 : Array Rule := #[
  -- (1) A certificate of organization may be amended by filing a certificate of amendment with the Division.
  ⟨.permission, "A certificate of organization", .yes, .no, "be amended by filing a certificate of amendment with the Division", [], (.fact "be amended by filing a certificate of amendment with the Division"), .review, 302901⟩,
  -- An amendment to the certificate must be made to reflect:
  ⟨.duty, "An amendment to the certificate", .yes, .no, "be made to reflect", [], (.fact "be made to reflect"), .review, 302902⟩,
  -- (a) the designation of managers of a limited liability company which theretofore did not have managers;
  ⟨.statement, "", .yes, .no, "(a) the designation of managers of a limited liability company which theretofore did not have managers;", [], (.fact "(a) the designation of managers of a limited liability company which theretofore did not have managers;"), .nonoperative, 302903⟩,
  -- (b) any change in the managers of a limited liability company or authorized signatories;
  ⟨.statement, "", .yes, .no, "(b) any change in the managers of a limited liability company or authorized signatories;", [], (.fact "(b) any change in the managers of a limited liability company or authorized signatories;"), .nonoperative, 302904⟩,
  -- and (c) any change to any other information required to be included in the original certificate, except that any change pertaining to the resident agent or resident agent office, shall be made as provided in 950 CMR 112.13.
  ⟨.duty, "and (c) any change to any other information required to be included in the original certificate", .yes, (.fact "except that any change pertaining to the resident agent or resident agent office"), "be made as provided in 950 CMR 112.13", [], (.fact "be made as provided in 950 CMR 112.13"), .review, 302905⟩,
  -- A manager, or, if there is no manager, then any member, who becomes aware that any statement in a certificate of organization was false when made, or that any matter described in the certificate of organization has changed, making the certificate false in any material respect, shall promptly amend the certificate to correct such matter.
  ⟨.duty, "A manager, or, then any member", (.both (.fact "if there is no manager") (.both (.fact "when made") (.fact "who becomes aware that any statement in a certificate of organization was false or that any matter described in the certificate of organization has changed, making the certificate false in any material respect"))), .no, "promptly amend the certificate to correct such matter", [], (.fact "promptly amend the certificate to correct such matter"), .review, 302906⟩,
  -- A certificate of organization may be amended at any other time for any other purpose.
  ⟨.permission, "A certificate of organization", .yes, .no, "be amended at any other time for any other purpose", [], (.fact "be amended at any other time for any other purpose"), .review, 302907⟩,
  -- (2) The certificate of amendment shall set forth in the order provided in 950 CMR 112.15(2)(a) through (g):
  ⟨.duty, "The certificate of amendment", .yes, .no, "set forth in the order provided in 950 CMR 112.15(2)(a) through (g)", [], (.fact "set forth in the order provided in 950 CMR 112.15(2)(a) through (g)"), .review, 302908⟩,
  -- (a) the federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number;", [], (.fact "(a) the federal employer identification number;"), .nonoperative, 302909⟩,
  -- (b) the name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability company;", [], (.fact "(b) the name of the limited liability company;"), .nonoperative, 302910⟩,
  -- (c) the date of filing of the original certificate;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original certificate;", [], (.fact "(c) the date of filing of the original certificate;"), .nonoperative, 302911⟩,
  -- (d) the name of each manager and the business address if different from its office address.
  ⟨.statement, "", .yes, .no, "(d) the name of each manager and the business address if different from its office address.", [], (.fact "(d) the name of each manager and the business address if different from its office address."), .nonoperative, 302912⟩,
  -- If there are no managers, include a statement to that effect;
  ⟨.inclusion, "", (.fact "If there are no managers"), .no, "a statement to that effect", [], (.fact "a statement to that effect"), .review, 302913⟩,
  -- (e) the name of each person authorized to execute documents to be filed with the Division and business address if different from the office address.
  ⟨.statement, "", .yes, .no, "(e) the name of each person authorized to execute documents to be filed with the Division and business address if different from the office address.", [], (.fact "(e) the name of each person authorized to execute documents to be filed with the Division and business address if different from the office address."), .nonoperative, 302914⟩,
  -- At least one person shall be named if there are no managers;
  ⟨.duty, "At least one person", (.fact "if there are no managers"), .no, "be named", [⟨"At least one person",.ge,1,1,"person"⟩], (.fact "be named"), .review, 302915⟩,
  -- (f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address if different from the office address;
  ⟨.statement, "", .yes, .no, "(f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address if different from the office address;", [], (.fact "(f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address if different from the office address;"), .nonoperative, 302916⟩,
  -- and (g) the amendment to the certificate.
  ⟨.statement, "", .yes, .no, "and (g) the amendment to the certificate.", [], (.fact "and (g) the amendment to the certificate."), .nonoperative, 302917⟩,
  -- (3) The certificate of amendment shall be accompanied by payment of a $100.00 fee.
  ⟨.duty, "The certificate of amendment", .yes, .no, "be accompanied by payment of a $100.00 fee", [], (.fact "be accompanied by payment of a $100.00 fee"), .review, 302918⟩
]
def art17118 : Article := ⟨17118,"950 CMR 112.15",art17118p0⟩

-- 950 CMR 112.16 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17119p0 : Array Rule := #[
  -- (1) A limited liability company may at any time integrate into a single instrument all of the provisions of its certificate of organization which are then in effect and operative and may at the same time amend its certificate of organization.
  ⟨.permission, "A limited liability company", .yes, .no, "at any time integrate into a single instrument all of the provisions of its certificate of organization which are then in effect and operative and may at the same time amend its certificate of organization", [], (.fact "at any time integrate into a single instrument all of the provisions of its certificate of organization which are then in effect and operative and may at the same time amend its certificate of organization"), .review, 302919⟩,
  -- If the restated certificate merely restates and integrates the existing provisions of the certificate of organization it shall be designated as a "restated certificate of organization".
  ⟨.duty, "", (.fact "If the restated certificate merely restates and integrates the existing provisions of the certificate of organization it"), .no, "be designated as a \"restated certificate of organization\"", [], (.fact "be designated as a \"restated certificate of organization\""), .review, 302920⟩,
  -- If in addition, the restatement amends some or all of the information as provided in 950 CMR 112.15, it shall be designated as an "amended and restated certificate of organization".
  ⟨.duty, "the restatement amends some or all of the information as provided in 950 CMR 112.15, it", (.fact "If in addition"), .no, "be designated as an \"amended and restated certificate of organization\"", [], (.fact "be designated as an \"amended and restated certificate of organization\""), .review, 302921⟩,
  -- (2) The certificate of organization for a limited liability company may be restated by filing a restated certificate with the Division.
  ⟨.permission, "The certificate of organization for a limited liability company", .yes, .no, "be restated by filing a restated certificate with the Division", [], (.fact "be restated by filing a restated certificate with the Division"), .review, 302922⟩,
  -- The restated certificate shall be designated in the manner provided above and shall set forth:
  ⟨.duty, "The restated certificate", .yes, .no, "be designated in the manner provided above and shall set forth", [], (.both (.fact "be designated in the manner provided above") (.fact "set forth")), .review, 302923⟩,
  -- (a) its federal identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal identification number;", [], (.fact "(a) its federal identification number;"), .nonoperative, 302924⟩,
  -- (b) the name of the limited liability company, and if such name has been changed, the name under which it was originally filed;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability company, and if such name has been changed, the name under which it was originally filed;", [], (.fact "(b) the name of the limited liability company, and if such name has been changed, the name under which it was originally filed;"), .nonoperative, 302925⟩,
  -- (c) the date of filing of the original certificate of organization;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original certificate of organization;", [], (.fact "(c) the date of filing of the original certificate of organization;"), .nonoperative, 302926⟩,
  -- (d) all information required to be set forth in the original certificate of organization in the order provided in 950 CMR 112.11 ;
  ⟨.statement, "", .yes, .no, "(d) all information required to be set forth in the original certificate of organization in the order provided in 950 CMR 112.11 ;", [], (.fact "(d) all information required to be set forth in the original certificate of organization in the order provided in 950 CMR 112.11 ;"), .nonoperative, 302927⟩,
  -- (e) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to that affect;
  ⟨.statement, "", .yes, .no, "(e) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to that affect;", [], (.fact "(e) a clear indication of any amendments to be effected by the restated certificate, and if none, a statement to that affect;"), .nonoperative, 302928⟩,
  -- and (f) that it was duly executed and is being filed in accordance with M.
  ⟨.statement, "", .yes, .no, "and (f) that it was duly executed and is being filed in accordance with M.", [], (.fact "and (f) that it was duly executed and is being filed in accordance with M."), .nonoperative, 302929⟩,
  -- G .L. c. 156C, § 19. (3) The fee for filing the restated certificate shall be $100.00.
  ⟨.duty, "G .L. c. 156C, § 19. (3) The fee for filing the restated certificate", .yes, .no, "be $100.00", [], (.fact "be $100.00"), .review, 302930⟩,
  -- (4) Upon filing or upon the future effective date, the restated certificate shall supersede the initial certificate of organization as theretofore amended or supplemented, and shall be the certificate of organization.
  ⟨.duty, "the restated certificate", (.either (.fact "Upon filing") (.fact "upon the future effective date")), .no, "supersede the initial certificate of organization as theretofore amended or supplemented, and shall be the certificate of organization", [], (.both (.fact "supersede the initial certificate of organization as theretofore amended or supplemented,") (.fact "be the certificate of organization")), .review, 302931⟩
]
def art17119 : Article := ⟨17119,"950 CMR 112.16",art17119p0⟩

-- 950 CMR 112.17 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17120p0 : Array Rule := #[
  -- (1) A limited liability company may merge or consolidate with or into one or more limited liability companies or other business entities formed or organized under the laws of the Commonwealth or any other state of the United States, or any foreign country or other foreign jurisdiction, with such limited liability company or other business entity being the resulting or surviving limited liability company or other business entity.
  ⟨.permission, "A limited liability company", .yes, .no, "merge or consolidate with or into one or more limited liability companies or other business entities formed or organized under the laws of the Commonwealth or any other state of the United States, or any foreign country or other foreign jurisdiction, with such limited liability company or other business entity being the resulting or surviving limited liability company or other business entity", [], (.fact "merge or consolidate with or into one or more limited liability companies or other business entities formed or organized under the laws of the Commonwealth or any other state of the United States, or any foreign country or other foreign jurisdiction, with such limited liability company or other business entity being the resulting or surviving limited liability company or other business entity"), .review, 302932⟩,
  -- (2) A limited liability company which is involved in a consolidation or merger shall file a certificate of consolidation or merger with the Division as provided in 950 CMR 112.17.
  ⟨.duty, "A limited liability company", (.fact "which is involved in a consolidation or merger"), .no, "file a certificate of consolidation or merger with the Division as provided in 950 CMR 112.17", [], (.fact "file a certificate of consolidation or merger with the Division as provided in 950 CMR 112.17"), .review, 302933⟩,
  -- If the limited liability company is involved in a consolidation or merger with a domestic other business entity which is required to make a filing with the Division in order to effectuate the merger or consolidation, the surviving entity involved in the merger or consolidation may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved.
  ⟨.duty, "", (.fact "If the limited liability company is involved in a consolidation or merger with a domestic other business entity which"), .no, "make a filing with the Division in order to effectuate the merger or consolidation, the surviving entity involved in the merger or consolidation may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved", [], (.fact "make a filing with the Division in order to effectuate the merger or consolidation, the surviving entity involved in the merger or consolidation may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved"), .review, 302934⟩,
  -- The filing shall be designated and formatted in the manner established by law and regulation for the surviving entity.
  ⟨.duty, "The filing", .yes, .no, "be designated and formatted in the manner established by law and regulation for the surviving entity", [], (.fact "be designated and formatted in the manner established by law and regulation for the surviving entity"), .review, 302935⟩,
  -- The certificate shall set forth: (a) the name, federal identification number, date and jurisdiction of formation or organization, and office location of each limited liability company or other business entity involved in the merger or consolidation;
  ⟨.duty, "The certificate", .yes, .no, "set forth: (a) the name, federal identification number, date and jurisdiction of formation or organization, and office location of each limited liability company or other business entity involved in the merger or consolidation", [], (.fact "set forth: (a) the name, federal identification number, date and jurisdiction of formation or organization, and office location of each limited liability company or other business entity involved in the merger or consolidation"), .review, 302936⟩,
  -- (b) the name of the resulting or surviving domestic limited liability company or other business entity;
  ⟨.statement, "", .yes, .no, "(b) the name of the resulting or surviving domestic limited liability company or other business entity;", [], (.fact "(b) the name of the resulting or surviving domestic limited liability company or other business entity;"), .nonoperative, 302937⟩,
  -- (c) a statement that the merger or consolidation has been duly adopted in accordance with the law under which it is organized or formed and, if applicable, in accordance with the provisions of the operating agreement;
  ⟨.statement, "", .yes, .no, "(c) a statement that the merger or consolidation has been duly adopted in accordance with the law under which it is organized or formed and, if applicable, in accordance with the provisions of the operating agreement;", [], (.fact "(c) a statement that the merger or consolidation has been duly adopted in accordance with the law under which it is organized or formed and, if applicable, in accordance with the provisions of the operating agreement;"), .nonoperative, 302938⟩,
  -- (d) if the consolidation or merger is to be effective at a later date, the effective date of the merger or consolidation;
  ⟨.statement, "", .yes, .no, "(d) if the consolidation or merger is to be effective at a later date, the effective date of the merger or consolidation;", [], (.fact "(d) if the consolidation or merger is to be effective at a later date, the effective date of the merger or consolidation;"), .nonoperative, 302939⟩,
  -- (e) a statement that the agreement of consolidation or merger will be kept on file at the office of the resulting or surviving limited liability company or other business entity, and the street address of that office;
  ⟨.procedure, "a statement", (.fact "that the agreement of consolidation or merger"), .no, "be kept on file at the office of the resulting or surviving limited liability company or other business entity, and the street address of that office", [], (.fact "be kept on file at the office of the resulting or surviving limited liability company or other business entity, and the street address of that office"), .review, 302940⟩,
  -- (f) a statement that a copy of the agreement of consolidation or merger will be furnished by the resulting or surviving limited liability company or other business entity on request and without cost to any member of the limited liability company or to any person holding an interest in any other business entity;
  ⟨.procedure, "a statement", (.fact "that a copy of the agreement of consolidation or merger"), .no, "be furnished by the resulting or surviving limited liability company or other business entity on request and without cost to any member of the limited liability company or to any person holding an interest in any other business entity", [], (.fact "be furnished by the resulting or surviving limited liability company or other business entity on request and without cost to any member of the limited liability company or to any person holding an interest in any other business entity"), .review, 302941⟩,
  -- (g) if the resulting or surviving limited liability company or other business entity is not an entity organized under the laws of the Commonwealth, a statement that such resulting or surviving entity agrees that, if such entity does not continually maintain an agent for service of process in the Commonwealth, to appoint irrevocably the Secretary of the Commonwealth to be its true and lawful attorney upon whom all lawful process in any action or proceeding in the Commonwealth may be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10;
  ⟨.permission, "a statement", (.both (.both (.fact "if the resulting or surviving limited liability company or other business entity is not an entity organized under the laws of the Commonwealth") (.fact "if such entity does not continually maintain an agent for service of process in the Commonwealth")) (.both (.fact "upon whom all lawful process in any action or proceeding in the Commonwealth") (.fact "that such resulting or surviving entity agrees that, to appoint irrevocably the Secretary of the Commonwealth to be its true and lawful attorney"))), .no, "be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10", [], (.fact "be served in the manner set forth in M.G.L. c. 156D, Part 15, § 15.10"), .review, 302942⟩,
  -- (h) if the resulting or surviving entity is a limited liability company governed by 950 CMR 112.00, the certificate of merger/consolidation shall include: 1. the name of each manager and business address, if different from the office location.
  ⟨.inclusion, "the certificate of merger/consolidation", (.both (.fact "if the resulting or surviving entity is a limited liability company governed by 950 CMR 112.00") (.fact "if different from the office location")), .no, "1. the name of each manager and business address", [], (.fact "1. the name of each manager and business address"), .review, 302943⟩,
  -- If there are no managers, include a statement to that effect;
  ⟨.inclusion, "", (.fact "If there are no managers"), .no, "a statement to that effect", [], (.fact "a statement to that effect"), .review, 302944⟩,
  -- 2. the name of each person authorized to execute documents to be filed with the Division and business address, if different from the office location.
  ⟨.statement, "", .yes, .no, "2. the name of each person authorized to execute documents to be filed with the Division and business address, if different from the office location.", [], (.fact "2. the name of each person authorized to execute documents to be filed with the Division and business address, if different from the office location."), .nonoperative, 302945⟩,
  -- At least one person shall be named if there are no managers;
  ⟨.duty, "At least one person", (.fact "if there are no managers"), .no, "be named", [⟨"At least one person",.ge,1,1,"person"⟩], (.fact "be named"), .review, 302946⟩,
  -- 3. the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property and business address, if different from the office location;
  ⟨.statement, "", .yes, .no, "3. the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property and business address, if different from the office location;", [], (.fact "3. the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property and business address, if different from the office location;"), .nonoperative, 302947⟩,
  -- and 4. any amendment to the certificate of organization of the surviving limited liability company to be effected pursuant to the agreement of merger, or in the case of a resulting limited liability company, all other information required to be included in the certificate of organization pursuant to 950 CMR 112.11.
  ⟨.statement, "", .yes, .no, "and 4. any amendment to the certificate of organization of the surviving limited liability company to be effected pursuant to the agreement of merger, or in the case of a resulting limited liability company, all other information required to be included in the certificate of organization pursuant to 950 CMR 112.11.", [], (.fact "and 4. any amendment to the certificate of organization of the surviving limited liability company to be effected pursuant to the agreement of merger, or in the case of a resulting limited liability company, all other information required to be included in the certificate of organization pursuant to 950 CMR 112.11."), .nonoperative, 302948⟩,
  -- (3) The fee for filing the consolidation or merger shall be $100.00 plus the fee assessed by law for each domestic other business entity.
  ⟨.duty, "The fee for filing the consolidation or merger", .yes, .no, "be $100.00 plus the fee assessed by law for each domestic other business entity", [], (.fact "be $100.00 plus the fee assessed by law for each domestic other business entity"), .review, 302949⟩,
  -- (4) In order to file a certificate of consolidation or merger, each non-surviving limited liability company involved shall file all annual reports and pay all fees required by law to be filed and paid for the most recent ten years.
  ⟨.duty, "In order to file a certificate of consolidation or merger, each non-surviving limited liability company involved", .yes, .no, "file all annual reports and pay all fees required by law to be filed and paid for the most recent ten years", [], (.fact "file all annual reports and pay all fees required by law to be filed and paid for the most recent ten years"), .review, 302950⟩
]
def art17120 : Article := ⟨17120,"950 CMR 112.17",art17120p0⟩

-- 950 CMR 112.18 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17121p0 : Array Rule := #[
  -- (1) Any other business entity may convert to a domestic limited liability company by filing a certificate of conversion with the Division.
  ⟨.permission, "Any other business entity", .yes, .no, "convert to a domestic limited liability company by filing a certificate of conversion with the Division", [], (.fact "convert to a domestic limited liability company by filing a certificate of conversion with the Division"), .draft, 302951⟩,
  -- If a domestic other business entity is required to make a filing with the Division in order to effectuate the conversion, the surviving limited liability company may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved.
  ⟨.duty, "", (.fact "If a domestic other business entity"), .no, "make a filing with the Division in order to effectuate the conversion, the surviving limited liability company may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved", [], (.fact "make a filing with the Division in order to effectuate the conversion, the surviving limited liability company may submit a combined filing which contains the information and is accompanied by the fee required by law for each domestic entity involved"), .review, 302952⟩,
  -- (2) The certificate of conversion shall set forth:
  ⟨.duty, "The certificate of conversion", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302953⟩,
  -- (a) the name, federal identification number, date and jurisdiction of formation or organization of the other business entity immediately prior to its conversion to a domestic limited liability company;
  ⟨.statement, "", .yes, .no, "(a) the name, federal identification number, date and jurisdiction of formation or organization of the other business entity immediately prior to its conversion to a domestic limited liability company;", [], (.fact "(a) the name, federal identification number, date and jurisdiction of formation or organization of the other business entity immediately prior to its conversion to a domestic limited liability company;"), .nonoperative, 302954⟩,
  -- (b) the name of the limited liability company as set forth in the certificate of organization attached to the certificate of conversion;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability company as set forth in the certificate of organization attached to the certificate of conversion;", [], (.fact "(b) the name of the limited liability company as set forth in the certificate of organization attached to the certificate of conversion;"), .nonoperative, 302955⟩,
  -- (c) the future effective date, which shall be a date certain, of the conversion if it is not to be effective upon filing of the certificate of conversion;
  ⟨.construction, "the future effective date", (.both (.fact "if it is not to be effective upon filing of the certificate of conversion") (.fact "which")), .no, "be a date certain, of the conversion", [], (.fact "be a date certain, of the conversion"), .review, 302956⟩,
  -- (d) The certificate of conversion shall be accompanied by a certificate of organization for the limited liability company.
  ⟨.duty, "The certificate of conversion", .yes, .no, "be accompanied by a certificate of organization for the limited liability company", [], (.fact "be accompanied by a certificate of organization for the limited liability company"), .review, 302957⟩,
  -- The certificate of organization must comply with 950 CMR 112.11.
  ⟨.duty, "The certificate of organization", .yes, .no, "comply with 950 CMR 112.11", [], (.fact "comply with 950 CMR 112.11"), .review, 302958⟩,
  -- (3) The fee for filing the certificate of conversion shall be $100 plus the fee assessed by law for each domestic other entity.
  ⟨.duty, "The fee for filing the certificate of conversion", .yes, .no, "be $100 plus the fee assessed by law for each domestic other entity", [], (.fact "be $100 plus the fee assessed by law for each domestic other entity"), .review, 302959⟩,
  -- The fee for filing the certificate of organization is $500.
  ⟨.statement, "", .yes, .no, "The fee for filing the certificate of organization is $500.", [], (.fact "The fee for filing the certificate of organization is $500."), .nonoperative, 302960⟩
]
def art17121 : Article := ⟨17121,"950 CMR 112.18",art17121p0⟩

-- 950 CMR 112.19 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17122p0 : Array Rule := #[
  -- (1) A certificate of organization of a limited liability company shall be canceled upon the dissolution and completion of the winding up of a limited liability company, or at any time there are no members.
  ⟨.duty, "A certificate of organization of a limited liability company", (.fact "upon the dissolution and completion of the winding up of a limited liability company, or at any time there are no members"), .no, "be canceled", [], (.fact "be canceled"), .review, 302961⟩,
  -- A certificate of cancellation shall be filed with the Division and shall set forth:
  ⟨.duty, "A certificate of cancellation", .yes, .no, "be filed with the Division and shall set forth", [], (.both (.fact "be filed with the Division") (.fact "set forth")), .review, 302962⟩,
  -- (a) its federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal employer identification number;", [], (.fact "(a) its federal employer identification number;"), .nonoperative, 302963⟩,
  -- (b) the name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(b) the name of the limited liability company;", [], (.fact "(b) the name of the limited liability company;"), .nonoperative, 302964⟩,
  -- (c) the date of filing of the original certificate of organization;
  ⟨.statement, "", .yes, .no, "(c) the date of filing of the original certificate of organization;", [], (.fact "(c) the date of filing of the original certificate of organization;"), .nonoperative, 302965⟩,
  -- (d) the reason for filing the certificate of cancellation;
  ⟨.statement, "", .yes, .no, "(d) the reason for filing the certificate of cancellation;", [], (.fact "(d) the reason for filing the certificate of cancellation;"), .nonoperative, 302966⟩,
  -- (e) if the certificate of cancellation is to be effective at a later date, the effective date;
  ⟨.statement, "", .yes, .no, "(e) if the certificate of cancellation is to be effective at a later date, the effective date;", [], (.fact "(e) if the certificate of cancellation is to be effective at a later date, the effective date;"), .nonoperative, 302967⟩,
  -- (f) any other information the person filing the certificate determines to include therein.
  ⟨.inclusion, "any other information the person filing the certificate determines to", .yes, .no, "therein", [], (.fact "therein"), .review, 302968⟩,
  -- (2) The fee for filing a certificate of cancellation shall be $100.00.
  ⟨.duty, "The fee for filing a certificate of cancellation", .yes, .no, "be $100.00", [], (.fact "be $100.00"), .review, 302969⟩,
  -- 10/30/09 950 CMR 394.1 (3) In order to file a certificate of cancellation, the limited liability company shall file all annual reports and pay all fees required by law to be filed and paid.
  ⟨.duty, "10/30/09 950 CMR 394.1 (3) In order to file a certificate of cancellation, the limited liability company", .yes, .no, "file all annual reports and pay all fees required by law to be filed and paid", [], (.fact "file all annual reports and pay all fees required by law to be filed and paid"), .review, 302970⟩
]
def art17122 : Article := ⟨17122,"950 CMR 112.19",art17122p0⟩

-- 950 CMR 112.20 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17123p0 : Array Rule := #[
  -- (1) If a limited liability company has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the limited liability company has become inactive and its dissolution would be in the public interest, the Division may commence a proceeding to dissolve the limited liability company pursuant to M.G.L. c. 156C § 70.
  ⟨.permission, "the Division", (.either (.fact "If a limited liability company has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports") (.fact "if the Director is satisfied that the limited liability company has become inactive and its dissolution would be in the public interest")), .no, "commence a proceeding to dissolve the limited liability company pursuant to M.G.L. c. 156C § 70", [], (.fact "commence a proceeding to dissolve the limited liability company pursuant to M.G.L. c. 156C § 70"), .review, 302971⟩,
  -- (2) A limited liability company may be considered inactive and its dissolution in the public interest, if the limited liability company fails to appoint a resident agent within 60 days after notice from the Division to the limited liability company of the requirement to maintain a resident agent and office in the commonwealth.
  ⟨.permission, "A limited liability company", (.fact "if the limited liability company fails to appoint a resident agent within 60 days after notice from the Division to the limited liability company of the requirement to maintain a resident agent and office in the commonwealth"), .no, "be considered inactive and its dissolution in the public interest", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "be considered inactive and its dissolution in the public interest"), .review, 302972⟩,
  -- (3) The Division shall give written notice to the limited liability company that one or more grounds exist for administrative dissolution.
  ⟨.duty, "The Division", .yes, .no, "give written notice to the limited liability company that one or more grounds exist for administrative dissolution", [], (.fact "give written notice to the limited liability company that one or more grounds exist for administrative dissolution"), .review, 302973⟩,
  -- The notice shall be sent by mail postage prepaid to the office required to be maintained by M.G.L. c. 156C, § 5(1).
  ⟨.duty, "The notice", .yes, .no, "be sent by mail postage prepaid to the office required to be maintained by M.G.L. c. 156C, § 5(1)", [], (.fact "be sent by mail postage prepaid to the office required to be maintained by M.G.L. c. 156C, § 5(1)"), .review, 302974⟩,
  -- If the limited liability company does not correct each ground for dissolution or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively dissolve the limited liability company.
  ⟨.duty, "the Division", (.fact "If the limited liability company does not correct each ground for dissolution or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice"), .no, "administratively dissolve the limited liability company", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "administratively dissolve the limited liability company"), .review, 302975⟩
]
def art17123 : Article := ⟨17123,"950 CMR 112.20",art17123p0⟩

-- 950 CMR 112.21 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17124p0 : Array Rule := #[
  -- (1) A limited liability company that has been administratively dissolved by the Division may apply for reinstatement at any time.
  ⟨.permission, "A limited liability company", (.fact "that has been administratively dissolved by the Division"), .no, "apply for reinstatement at any time", [], (.fact "apply for reinstatement at any time"), .review, 302976⟩,
  -- (2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 302977⟩,
  -- The application for reinstatement shall set forth:
  ⟨.duty, "The application for reinstatement", .yes, .no, "set forth", [], (.fact "set forth"), .review, 302978⟩,
  -- (a) the exact name of the limited liability company;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the limited liability company;", [], (.fact "(a) the exact name of the limited liability company;"), .nonoperative, 302979⟩,
  -- (b) the street address of the resident agent's office and the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the street address of the resident agent's office and the name of the resident agent;", [], (.fact "(b) the street address of the resident agent's office and the name of the resident agent;"), .nonoperative, 302980⟩,
  -- (c) the effective date of the limited liability company's administrative dissolution;
  ⟨.statement, "", .yes, .no, "(c) the effective date of the limited liability company's administrative dissolution;", [], (.fact "(c) the effective date of the limited liability company's administrative dissolution;"), .nonoperative, 302981⟩,
  -- (d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;
  ⟨.statement, "", .yes, .no, "(d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;", [], (.fact "(d) a statement that the grounds for administrative dissolution did not exist or have been eliminated;"), .nonoperative, 302982⟩,
  -- and (e) a statement that the name of the limited liability company satisfies the requirements of M.G.L. c. 156C, § 3 or the limited liability company shall simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements.
  ⟨.duty, "and (e) a statement", (.fact "that the name of the limited liability company satisfies the requirements of M.G.L. c. 156C, § 3 or the limited liability company"), .no, "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements", [], (.fact "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements"), .review, 302983⟩,
  -- The reinstatement shall be effective at the time and on the date approved by the Division.
  ⟨.construction, "The reinstatement", .yes, .no, "be effective at the time and on the date approved by the Division", [], (.fact "be effective at the time and on the date approved by the Division"), .review, 302984⟩
]
def art17124 : Article := ⟨17124,"950 CMR 112.21",art17124p0⟩

-- 950 CMR 112.22 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17125p0 : Array Rule := #[
  -- (1) A foreign limited liability company doing business in the Commonwealth shall submit to the Division within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited liability company.
  ⟨.duty, "A foreign limited liability company doing business in the Commonwealth", .yes, .no, "submit to the Division within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited liability company", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "submit to the Division") (.quantity "elapsed | within ten days after it commences doing business in the commonwealth, an application for registration as a foreign limited liability company" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 302985⟩,
  -- The application shall be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited liability company, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction where the foreign limited liability company is organized.
  ⟨.duty, "The application", (.fact "where the foreign limited liability company is organized"), .no, "be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited liability company, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by a certificate of legal existence or a certificate of good standing of the foreign limited liability company, issued not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction"), .review, 302986⟩,
  -- If the certificate or such evidence is in a foreign language, a translation thereof, under oath of the translator, shall be attached.
  ⟨.duty, "a translation thereof, under oath of the translator", (.fact "If the certificate or such evidence is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 302987⟩,
  -- The application shall set forth in the order provided in 950 CMR 112.22(1)(a) through (k) the following:
  ⟨.duty, "The application", .yes, .no, "set forth in the order provided in 950 CMR 112.22(1)(a) through (k) the following", [], (.fact "set forth in the order provided in 950 CMR 112.22(1)(a) through (k) the following"), .review, 302988⟩,
  -- (a) the federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number;", [], (.fact "(a) the federal employer identification number;"), .nonoperative, 302989⟩,
  -- (b) the name of the foreign limited liability company and, if different, the name under which it proposes to do business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) the name of the foreign limited liability company and, if different, the name under which it proposes to do business in the Commonwealth;", [], (.fact "(b) the name of the foreign limited liability company and, if different, the name under which it proposes to do business in the Commonwealth;"), .nonoperative, 302990⟩,
  -- (c) the jurisdiction where such limited liability company was organized and the date of its organization;
  ⟨.statement, "", .yes, .no, "(c) the jurisdiction where such limited liability company was organized and the date of its organization;", [], (.fact "(c) the jurisdiction where such limited liability company was organized and the date of its organization;"), .nonoperative, 302991⟩,
  -- (d) the general character of the business the foreign limited liability company proposes to do in the Commonwealth, and if the foreign limited liability company is to render professional service(s) in the Commonwealth, each service to be rendered, the name and address of each member or manager who will render a service in the Commonwealth, and a statement that the limited liability company will abide by and be subject to any conditions or limitations established by any applicable regulating board, including the provisions of liability insurance.
  ⟨.procedure, "the general character of the business the foreign limited liability company proposes to do in the Commonwealth, and each service to be rendered, the name and address of each member or manager", (.both (.fact "if the foreign limited liability company is to render professional service(s) in the Commonwealth") (.both (.fact "subject to any conditions or limitations established by any applicable regulating board, including the provisions of liability insurance") (.fact "who"))), .no, "render a service in the Commonwealth, and a statement that the limited liability company will abide by and be", [], (.fact "render a service in the Commonwealth, and a statement that the limited liability company will abide by and be"), .review, 302992⟩,
  -- If the limited liability company is to render professional service(s), the certificate of organization shall be accompanied by a certificate of each applicable regulating board indicating that each member or manager who will render a professional service in the commonwealth is duly licensed to do so.;
  ⟨.duty, "the certificate of organization", (.fact "If the limited liability company is to render professional service(s)"), .no, "be accompanied by a certificate of each applicable regulating board indicating that each member or manager who will render a professional service in the commonwealth is duly licensed to do so", [], (.fact "be accompanied by a certificate of each applicable regulating board indicating that each member or manager who will render a professional service in the commonwealth is duly licensed to do so"), .review, 302993⟩,
  -- (e) the business address of its principal office;
  ⟨.statement, "", .yes, .no, "(e) the business address of its principal office;", [], (.fact "(e) the business address of its principal office;"), .nonoperative, 302994⟩,
  -- (f) the name of each manager, if any, and business address, if different from the principal office location.
  ⟨.statement, "", .yes, .no, "(f) the name of each manager, if any, and business address, if different from the principal office location.", [], (.fact "(f) the name of each manager, if any, and business address, if different from the principal office location."), .nonoperative, 302995⟩,
  -- If there are no managers, include a statement to that effect;
  ⟨.inclusion, "", (.fact "If there are no managers"), .no, "a statement to that effect", [], (.fact "a statement to that effect"), .review, 302996⟩,
  -- (g) the business address of its principal office in the Commonwealth, if any;
  ⟨.statement, "", .yes, .no, "(g) the business address of its principal office in the Commonwealth, if any;", [], (.fact "(g) the business address of its principal office in the Commonwealth, if any;"), .nonoperative, 302997⟩,
  -- (h) the name and street address of the agent for service of process in the Commonwealth, and the agent's written consent to the appointment either on the certificate or attached thereto;
  ⟨.statement, "", .yes, .no, "(h) the name and street address of the agent for service of process in the Commonwealth, and the agent's written consent to the appointment either on the certificate or attached thereto;", [], (.fact "(h) the name and street address of the agent for service of process in the Commonwealth, and the agent's written consent to the appointment either on the certificate or attached thereto;"), .nonoperative, 302998⟩,
  -- (i) if the foreign limited liability company has a specific date of dissolution, the latest date on which the limited liability company is to dissolve;
  ⟨.statement, "", .yes, .no, "(i) if the foreign limited liability company has a specific date of dissolution, the latest date on which the limited liability company is to dissolve;", [], (.fact "(i) if the foreign limited liability company has a specific date of dissolution, the latest date on which the limited liability company is to dissolve;"), .nonoperative, 302999⟩,
  -- and (k) if desired, the name of one or more persons authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property, whether to be recorded in the registry of deeds or a district office of the land court and their business address, if different from principal office location.
  ⟨.statement, "", .yes, .no, "and (k) if desired, the name of one or more persons authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property, whether to be recorded in the registry of deeds or a district office of the land court and their business address, if different from principal office location.", [], (.fact "and (k) if desired, the name of one or more persons authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property, whether to be recorded in the registry of deeds or a district office of the land court and their business address, if different from principal office location."), .nonoperative, 303000⟩,
  -- (2) If the foreign limited liability company's certificate of organization from its jurisdiction of organization sets forth any part of the information required to be set forth in the application for registration, the foreign limited liability company may submit a certified copy of such certificate, with a sworn translation, if necessary, in lieu of such part of the application for registration.
  ⟨.permission, "the foreign limited liability company", (.both (.fact "If the foreign limited liability company's certificate of organization from its jurisdiction of organization sets forth any part of the information required to be set forth in the application for registration") (.fact "if necessary, in lieu of such part of the application for registration")), .no, "submit a certified copy of such certificate, with a sworn translation", [], (.fact "submit a certified copy of such certificate, with a sworn translation"), .review, 303001⟩,
  -- (3) The fee for filing the application of registration shall be $500.00.
  ⟨.duty, "The fee for filing the application of registration", .yes, .no, "be $500.00", [], (.fact "be $500.00"), .review, 303002⟩
]
def art17125 : Article := ⟨17125,"950 CMR 112.22",art17125p0⟩

-- 950 CMR 112.23 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17126p0 : Array Rule := #[
  -- (1) If any statement in the application for registration of a foreign limited liability company was false when made or any arrangement or other facts described have changed, making the application inaccurate in any respect, the foreign limited liability company shall promptly file with the Division a certificate signed and sworn to by an authorized person correcting or amending such statement.
  ⟨.duty, "making the application inaccurate in any respect, the foreign limited liability company", (.fact "If any statement in the application for registration of a foreign limited liability company was false when made or any arrangement or other facts described have changed"), .no, "promptly file with the Division a certificate signed and sworn to by an authorized person correcting or amending such statement", [], (.fact "promptly file with the Division a certificate signed and sworn to by an authorized person correcting or amending such statement"), .review, 303003⟩,
  -- (2) The application for registration shall be amended by filing an amended registration certificate.
  ⟨.duty, "The application for registration", .yes, .no, "be amended by filing an amended registration certificate", [], (.fact "be amended by filing an amended registration certificate"), .review, 303004⟩,
  -- An amendment to the registration certificate must be made to reflect:
  ⟨.duty, "An amendment to the registration certificate", .yes, .no, "be made to reflect", [], (.fact "be made to reflect"), .review, 303005⟩,
  -- (a) the designation of managers of a foreign limited liability company which theretofore did not have managers;
  ⟨.statement, "", .yes, .no, "(a) the designation of managers of a foreign limited liability company which theretofore did not have managers;", [], (.fact "(a) the designation of managers of a foreign limited liability company which theretofore did not have managers;"), .nonoperative, 303006⟩,
  -- (b) any change in the managers or authorized signatories;
  ⟨.statement, "", .yes, .no, "(b) any change in the managers or authorized signatories;", [], (.fact "(b) any change in the managers or authorized signatories;"), .nonoperative, 303007⟩,
  -- and (c) any change to any other information required to be included in the original registration certificate, except that any change to the registered agent or registered office, shall be made as provided in 950 CMR 112.13.
  ⟨.duty, "and (c) any change to any other information required to be included in the original registration certificate", .yes, (.fact "except that any change to the registered agent or registered office"), "be made as provided in 950 CMR 112.13", [], (.fact "be made as provided in 950 CMR 112.13"), .review, 303008⟩,
  -- (3) The amended registration certificate shall set forth in the order provided in 950 CMR 112.23(3)(a) through (h).
  ⟨.duty, "The amended registration certificate", .yes, .no, "set forth in the order provided in 950 CMR 112.23(3)(a) through (h)", [], (.fact "set forth in the order provided in 950 CMR 112.23(3)(a) through (h)"), .review, 303009⟩,
  -- (a) the federal employer identification number;
  ⟨.statement, "", .yes, .no, "(a) the federal employer identification number;", [], (.fact "(a) the federal employer identification number;"), .nonoperative, 303010⟩,
  -- (b) the name of the foreign limited liability company, and if different, the name under which it proposes to do business in the commonwealth;
  ⟨.statement, "", .yes, .no, "(b) the name of the foreign limited liability company, and if different, the name under which it proposes to do business in the commonwealth;", [], (.fact "(b) the name of the foreign limited liability company, and if different, the name under which it proposes to do business in the commonwealth;"), .nonoperative, 303011⟩,
  -- (c) the jurisdiction where the foreign limited liability company was organized and the date of its organization;
  ⟨.statement, "", .yes, .no, "(c) the jurisdiction where the foreign limited liability company was organized and the date of its organization;", [], (.fact "(c) the jurisdiction where the foreign limited liability company was organized and the date of its organization;"), .nonoperative, 303012⟩,
  -- (d) the date it registered to do business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(d) the date it registered to do business in the Commonwealth;", [], (.fact "(d) the date it registered to do business in the Commonwealth;"), .nonoperative, 303013⟩,
  -- (e) the name of each manager and the business address, if different from its principal office location.
  ⟨.statement, "", .yes, .no, "(e) the name of each manager and the business address, if different from its principal office location.", [], (.fact "(e) the name of each manager and the business address, if different from its principal office location."), .nonoperative, 303014⟩,
  -- If there are no managers, include a statement to that effect.
  ⟨.inclusion, "", (.fact "If there are no managers"), .no, "a statement to that effect", [], (.fact "a statement to that effect"), .review, 303015⟩,
  -- (f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address, if different from its principal office location;
  ⟨.statement, "", .yes, .no, "(f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address, if different from its principal office location;", [], (.fact "(f) the name of each person authorized to execute, acknowledge, deliver and record any recordable instrument purporting to affect an interest in real property whether to be filed with the registry of deeds or a district office of the land court, if any, and the business address, if different from its principal office location;"), .nonoperative, 303016⟩,
  -- (g) the amendment to the registration certificate;
  ⟨.statement, "", .yes, .no, "(g) the amendment to the registration certificate;", [], (.fact "(g) the amendment to the registration certificate;"), .nonoperative, 303017⟩,
  -- and (h) if the amendment includes a change of the limited liability company's name, or the state or country of its formation, the amended registration certificate will be accompanied by an original certificate evidencing the changes issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of formation.
  ⟨.inclusion, "and (h)", (.fact "if the amendment"), .no, "a change of the limited liability company's name, or the state or country of its formation, the amended registration certificate will be accompanied by an original certificate evidencing the changes issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of formation", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "a change of the limited liability company's name, or the state or country of its formation, the amended registration certificate will be accompanied by an original certificate evidencing the changes issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of formation"), .review, 303018⟩,
  -- If the certificate is in a foreign language, a translation thereof under oath of the translator shall be attached.
  ⟨.duty, "a translation thereof under oath of the translator", (.fact "If the certificate is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 303019⟩,
  -- (4) The fee for filing an amendment to registration shall be $100.00.
  ⟨.duty, "The fee for filing an amendment to registration", .yes, .no, "be $100.00", [], (.fact "be $100.00"), .review, 303020⟩
]
def art17126 : Article := ⟨17126,"950 CMR 112.23",art17126p0⟩

-- 950 CMR 112.24 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17127p0 : Array Rule := #[
  -- (1) If a foreign limited liability company has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports or if the Director is satisfied that the revocation of the foreign limited liability company's authority to transact business in the Commonwealth would be in the public interest, the Division may commence a proceeding to revoke the authority of the foreign limited liability company to transact business in the Commonwealth.
  ⟨.permission, "the Division", (.either (.fact "If a foreign limited liability company has failed for two consecutive years to comply with the provisions of law requiring the filing of annual reports") (.fact "if the Director is satisfied that the revocation of the foreign limited liability company's authority to transact business in the Commonwealth would be in the public interest")), .no, "commence a proceeding to revoke the authority of the foreign limited liability company to transact business in the Commonwealth", [], (.fact "commence a proceeding to revoke the authority of the foreign limited liability company to transact business in the Commonwealth"), .draft, 303021⟩,
  -- (2) The revocation of authority of a foreign limited liability company shall be deemed to be in the public interest, if the foreign limited liability company fails to appoint a resident agent within 60 days after notice from the Division to the foreign limited liability company of the requirement to maintain a resident agent and office in the commonwealth.
  ⟨.construction, "The revocation of authority of a foreign limited liability company", (.fact "if the foreign limited liability company fails to appoint a resident agent within 60 days after notice from the Division to the foreign limited liability company of the requirement to maintain a resident agent and office in the commonwealth"), .no, "shall be deemed to be in the public interest", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "shall be deemed to be in the public interest"), .review, 303022⟩,
  -- (3) The Division shall give written notice to the foreign limited liability company that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth.
  ⟨.duty, "The Division", .yes, .no, "give written notice to the foreign limited liability company that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth", [], (.fact "give written notice to the foreign limited liability company that one or more grounds exist for administrative revocation of its authority to transact business in the Commonwealth"), .review, 303023⟩,
  -- The notice shall be sent by mail postage prepaid to the address of the foreign limited liability company in the Division records.
  ⟨.duty, "The notice", .yes, .no, "be sent by mail postage prepaid to the address of the foreign limited liability company in the Division records", [], (.fact "be sent by mail postage prepaid to the address of the foreign limited liability company in the Division records"), .review, 303024⟩,
  -- If the foreign limited liability company does not correct each ground for revocation or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice, the Division shall administratively revoke the authority of the foreign limited liability company to transact business in the Commonwealth.
  ⟨.duty, "the Division", (.fact "If the foreign limited liability company does not correct each ground for revocation or demonstrate to the reasonable satisfaction of the Division that each ground does not exist within 90 days after the date of the notice"), .no, "administratively revoke the authority of the foreign limited liability company to transact business in the Commonwealth", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "administratively revoke the authority of the foreign limited liability company to transact business in the Commonwealth"), .review, 303025⟩
]
def art17127 : Article := ⟨17127,"950 CMR 112.24",art17127p0⟩

-- 950 CMR 112.25 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17128p0 : Array Rule := #[
  -- (1) A foreign limited liability company whose authority to transact business in the Commonwealth was revoked may apply to the Division for reinstatement at any time.
  ⟨.permission, "A foreign limited liability company", (.fact "whose authority to transact business in the Commonwealth was revoked"), .no, "apply to the Division for reinstatement at any time", [], (.fact "apply to the Division for reinstatement at any time"), .review, 303026⟩,
  -- (2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The application for reinstatement consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303027⟩,
  -- The application for reinstatement shall set forth:
  ⟨.duty, "The application for reinstatement", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303028⟩,
  -- (a) the exact name of the foreign limited liability company;
  ⟨.statement, "", .yes, .no, "(a) the exact name of the foreign limited liability company;", [], (.fact "(a) the exact name of the foreign limited liability company;"), .nonoperative, 303029⟩,
  -- (b) the street address of the resident agent's office and the name of the resident agent;
  ⟨.statement, "", .yes, .no, "(b) the street address of the resident agent's office and the name of the resident agent;", [], (.fact "(b) the street address of the resident agent's office and the name of the resident agent;"), .nonoperative, 303030⟩,
  -- (c) the effective date of the foreign limited liability company's administrative revocation;
  ⟨.statement, "", .yes, .no, "(c) the effective date of the foreign limited liability company's administrative revocation;", [], (.fact "(c) the effective date of the foreign limited liability company's administrative revocation;"), .nonoperative, 303031⟩,
  -- (d) that the grounds for administrative revocation did not exist or have been eliminated;
  ⟨.statement, "", .yes, .no, "(d) that the grounds for administrative revocation did not exist or have been eliminated;", [], (.fact "(d) that the grounds for administrative revocation did not exist or have been eliminated;"), .nonoperative, 303032⟩,
  -- and (e) that the name of the foreign limited liability company satisfies the requirements of M.G.L. c. 156C, § 3 or the foreign limited liability company will simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements.
  ⟨.procedure, "and (e)", (.fact "that the name of the foreign limited liability company satisfies the requirements of M.G.L. c. 156C, § 3 or the foreign limited liability company"), .no, "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements", [], (.fact "simultaneously submit a certificate of amendment to change its name to a name that satisfies the requirements"), .review, 303033⟩,
  -- (f) The application for reinstatement shall be accompanied by an original certificate of legal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization.
  ⟨.duty, "The application for reinstatement", .yes, .no, "be accompanied by an original certificate of legal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by an original certificate of legal existence or a certificate of good standing issued not more than 90 days prior to such submission by an officer of agency properly authorized in the jurisdiction of the organization"), .review, 303034⟩,
  -- If the certificate is in a foreign language, a translation under oath of the translator shall be attached.
  ⟨.duty, "a translation under oath of the translator", (.fact "If the certificate is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 303035⟩,
  -- The reinstatement shall be effective at the time and on the date approved by the Division.
  ⟨.construction, "The reinstatement", .yes, .no, "be effective at the time and on the date approved by the Division", [], (.fact "be effective at the time and on the date approved by the Division"), .review, 303036⟩
]
def art17128 : Article := ⟨17128,"950 CMR 112.25",art17128p0⟩

-- 950 CMR 112.26 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17129p0 : Array Rule := #[
  -- (1) The registration of a foreign limited liability company doing business in the Commonwealth shall be canceled in the same manner and at such times as are provided in M.G.L. c. 156C, §§ 14 and 53 and 950 CMR 112.19, except that the certificate of cancellation shall set forth either that all taxes and fees owed the Commonwealth have been paid or provided for.
  ⟨.duty, "The registration of a foreign limited liability company doing business in the Commonwealth", .yes, (.fact "except that the certificate of cancellation shall set forth either that all taxes and fees owed the Commonwealth have been paid or provided for"), "be canceled in the same manner and at such times as are provided in M.G.L. c. 156C, §§ 14 and 53 and 950 CMR 112.19", [], (.fact "be canceled in the same manner and at such times as are provided in M.G.L. c. 156C, §§ 14 and 53 and 950 CMR 112.19"), .review, 303037⟩,
  -- In order to file a certificate of cancellation, the foreign limited liability company must have filed all annual reports and paid all fees required by law.
  ⟨.duty, "In order to file a certificate of cancellation, the foreign limited liability company", .yes, .no, "have filed all annual reports and paid all fees required by law", [], (.fact "have filed all annual reports and paid all fees required by law"), .review, 303038⟩,
  -- (2) A foreign limited liability company doing business in the Commonwealth may withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by an authorized person stating:
  ⟨.permission, "A foreign limited liability company doing business in the Commonwealth", .yes, .no, "withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by an authorized person stating", [], (.fact "withdraw from the Commonwealth by submitting to the Division a certificate of withdrawal signed and sworn to by an authorized person stating"), .review, 303039⟩,
  -- (a) its federal identification number;
  ⟨.statement, "", .yes, .no, "(a) its federal identification number;", [], (.fact "(a) its federal identification number;"), .nonoperative, 303040⟩,
  -- (b) the name of the foreign limited liability company, and if different, the name under which it is registered and doing business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) the name of the foreign limited liability company, and if different, the name under which it is registered and doing business in the Commonwealth;", [], (.fact "(b) the name of the foreign limited liability company, and if different, the name under which it is registered and doing business in the Commonwealth;"), .nonoperative, 303041⟩,
  -- (c) the business address of its principal office;
  ⟨.statement, "", .yes, .no, "(c) the business address of its principal office;", [], (.fact "(c) the business address of its principal office;"), .nonoperative, 303042⟩,
  -- (d) the business address of its principal office in the Commonwealth, if any;
  ⟨.statement, "", .yes, .no, "(d) the business address of its principal office in the Commonwealth, if any;", [], (.fact "(d) the business address of its principal office in the Commonwealth, if any;"), .nonoperative, 303043⟩,
  -- (e) the name and business address of its resident agent;
  ⟨.statement, "", .yes, .no, "(e) the name and business address of its resident agent;", [], (.fact "(e) the name and business address of its resident agent;"), .nonoperative, 303044⟩,
  -- (f) that the foreign limited liability company is not doing business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(f) that the foreign limited liability company is not doing business in the Commonwealth;", [], (.fact "(f) that the foreign limited liability company is not doing business in the Commonwealth;"), .nonoperative, 303045⟩,
  -- and (g) that all taxes have been paid or provided for.
  ⟨.statement, "", .yes, .no, "and (g) that all taxes have been paid or provided for.", [], (.fact "and (g) that all taxes have been paid or provided for."), .nonoperative, 303046⟩,
  -- In order to file a certificate of withdrawal, the foreign limited liability company must have filed all annual reports and paid all fees required by law.
  ⟨.duty, "In order to file a certificate of withdrawal, the foreign limited liability company", .yes, .no, "have filed all annual reports and paid all fees required by law", [], (.fact "have filed all annual reports and paid all fees required by law"), .review, 303047⟩
]
def art17129 : Article := ⟨17129,"950 CMR 112.26",art17129p0⟩

-- 950 CMR 112.27 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17130p0 : Array Rule := #[
  -- Every foreign limited liability company shall file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth.
  ⟨.duty, "Every foreign limited liability company", .yes, .no, "file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth", [], (.fact "file an annual report with the Division on or before the anniversary date of the filing of its registration to do business in the Commonwealth"), .review, 303048⟩,
  -- The report shall contain in the order provided in 950 CMR 112.22, all information required to be included in the certificate, and any other matters the authorized person determine to include therein.
  ⟨.duty, "The report", .yes, .no, "contain in the order provided in 950 CMR 112.22, all information required to be included in the certificate, and any other matters the authorized person determine to include therein", [], (.fact "contain in the order provided in 950 CMR 112.22, all information required to be included in the certificate, and any other matters the authorized person determine to include therein"), .review, 303049⟩,
  -- The annual report may amend any information in the certificate except that any change pertaining to registered agent or office must be made as provided in 950 CMR 112.13.
  ⟨.permission, "The annual report", .yes, (.fact "except that any change pertaining to registered agent or office must be made as provided in 950 CMR 112.13"), "amend any information in the certificate", [], (.fact "amend any information in the certificate"), .review, 303050⟩,
  -- The report shall specifically identify each amendment.
  ⟨.duty, "The report", .yes, .no, "specifically identify each amendment", [], (.fact "specifically identify each amendment"), .draft, 303051⟩,
  -- The fee for filing the annual report shall be $500.00.
  ⟨.duty, "The fee for filing the annual report", .yes, .no, "be $500.00", [], (.fact "be $500.00"), .review, 303052⟩
]
def art17130 : Article := ⟨17130,"950 CMR 112.27",art17130p0⟩

-- 950 CMR 112.28 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17131p0 : Array Rule := #[
  -- The following certificates are available from the Division upon payment of the required fee.
  ⟨.statement, "", .yes, .no, "The following certificates are available from the Division upon payment of the required fee.", [], (.fact "The following certificates are available from the Division upon payment of the required fee."), .nonoperative, 303053⟩,
  -- The Division shall: (1) issue a certificate of existence to any limited liability company if it appears from the records of the Division that the limited liability company has legal existence, no certificate of cancellation has been filed with respect to the limited liability company and the limited liability company has not been administratively dissolved;
  ⟨.duty, "The Division", (.fact "if it appears from the records of the Division that the limited liability company has legal existence, no certificate of cancellation has been filed with respect to the limited liability company and the limited liability company has not been administratively dissolved"), .no, "(1) issue a certificate of existence to any limited liability company", [], (.fact "(1) issue a certificate of existence to any limited liability company"), .review, 303054⟩,
  -- (2) issue a certificate of good standing concerning any limited liability company if it appears from the Division records that the limited liability company has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited liability company, and the limited liability company has not been administratively dissolved.
  ⟨.statement, "", .yes, .no, "(2) issue a certificate of good standing concerning any limited liability company if it appears from the Division records that the limited liability company has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited liability company, and the limited liability company has not been administratively dissolved.", [], (.fact "(2) issue a certificate of good standing concerning any limited liability company if it appears from the Division records that the limited liability company has legal existence, has filed all annual reports due and paid all fees with respect to such reports, no certificate of cancellation has been filed with respect to the limited liability company, and the limited liability company has not been administratively dissolved."), .nonoperative, 303055⟩,
  -- The certificate shall indicate the existence and good standing status of the limited liability company, and shall provide the identity of all managers and persons authorized to act with respect to documents filed with the Division and with respect to real property instruments who are named in the most recent filing made with the Division.
  ⟨.duty, "The certificate", .yes, .no, "indicate the existence and good standing status of the limited liability company, and shall provide the identity of all managers and persons authorized to act with respect to documents filed with the Division and with respect to real property instruments who are named in the most recent filing made with the Division", [], (.both (.fact "indicate the existence and good standing status of the limited liability company,") (.fact "provide the identity of all managers and persons authorized to act with respect to documents filed with the Division and with respect to real property instruments who are named in the most recent filing made with the Division")), .review, 303056⟩,
  -- (3) issue a certificate of registration to any foreign limited liability company which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked.
  ⟨.statement, "", .yes, .no, "(3) issue a certificate of registration to any foreign limited liability company which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked.", [], (.fact "(3) issue a certificate of registration to any foreign limited liability company which appears from the records of the Division to have been duly registered and not withdrawn, canceled or revoked."), .nonoperative, 303057⟩,
  -- (4) issue a certificate of good standing concerning any foreign limited liability company if it appears from the Division records that the foreign limited liability company has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked.
  ⟨.statement, "", .yes, .no, "(4) issue a certificate of good standing concerning any foreign limited liability company if it appears from the Division records that the foreign limited liability company has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked.", [], (.fact "(4) issue a certificate of good standing concerning any foreign limited liability company if it appears from the Division records that the foreign limited liability company has been duly registered, has filed all annual reports due and paid all fees with respect to such reports, and its registration has not been withdrawn, cancelled or revoked."), .nonoperative, 303058⟩,
  -- The certificate shall indicate the existence and good standing status of the foreign limited liability company, and shall provide the identity of all managers and persons authorized to act with respect to real property instruments who are named in the most recent filing made with the Division.
  ⟨.duty, "The certificate", .yes, .no, "indicate the existence and good standing status of the foreign limited liability company, and shall provide the identity of all managers and persons authorized to act with respect to real property instruments who are named in the most recent filing made with the Division", [], (.both (.fact "indicate the existence and good standing status of the foreign limited liability company,") (.fact "provide the identity of all managers and persons authorized to act with respect to real property instruments who are named in the most recent filing made with the Division")), .review, 303059⟩,
  -- (5) issue a certificate of legal existence to any limited liability company listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division if it appears from the records of the Division that the limited liability company has legal existence and has not been cancelled or dissolved;
  ⟨.statement, "", .yes, .no, "(5) issue a certificate of legal existence to any limited liability company listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division if it appears from the records of the Division that the limited liability company has legal existence and has not been cancelled or dissolved;", [], (.fact "(5) issue a certificate of legal existence to any limited liability company listing the date of all certificates of amendment* filed or stating that there have been no certificates of amendment filed with the Division if it appears from the records of the Division that the limited liability company has legal existence and has not been cancelled or dissolved;"), .nonoperative, 303060⟩,
  -- (6) issue a certificate of registration listing the dates of all certificates of amendment* that have been filed or stating that no certificates of amendment have been filed to any foreign limited liability company which appears from the records of the Division to have been duly registered and not withdrawn, cancelled or revoked. *Does not include amendments made within an annual report.
  ⟨.exclusion, "issue a certificate of registration listing the dates of all certificates of amendment*", (.fact "that have been filed or stating that no certificates of amendment have been filed to any foreign limited liability company which appears from the records of the Division to have been duly registered and not withdrawn, cancelled or revoked. *"), .no, "amendments made within an annual report", [], (.fact "amendments made within an annual report"), .review, 303061⟩
]
def art17131 : Article := ⟨17131,"950 CMR 112.28",art17131p0⟩

-- 950 CMR 112.29 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17132p0 : Array Rule := #[
  -- (1) The fees relative to limited liability companies are as follows:
  ⟨.statement, "", .yes, .no, "(1) The fees relative to limited liability companies are as follows:", [], (.fact "(1) The fees relative to limited liability companies are as follows:"), .nonoperative, 303062⟩,
  -- (a) Certificate of Organization $500.00
  ⟨.statement, "", .yes, .no, "(a) Certificate of Organization $500.00", [], (.fact "(a) Certificate of Organization $500.00"), .nonoperative, 303063⟩,
  -- (b) Annual Report $500.00 (c) Name Reservation/Transfer $ 30.00
  ⟨.statement, "", .yes, .no, "(b) Annual Report $500.00 (c) Name Reservation/Transfer $ 30.00", [], (.fact "(b) Annual Report $500.00 (c) Name Reservation/Transfer $ 30.00"), .nonoperative, 303064⟩,
  -- (d) Amendment $100.00 (e) Restated Certificate $100.00
  ⟨.statement, "", .yes, .no, "(d) Amendment $100.00 (e) Restated Certificate $100.00", [], (.fact "(d) Amendment $100.00 (e) Restated Certificate $100.00"), .nonoperative, 303065⟩,
  -- (f) Certificate of Merger/Consolidation $100.00
  ⟨.statement, "", .yes, .no, "(f) Certificate of Merger/Consolidation $100.00", [], (.fact "(f) Certificate of Merger/Consolidation $100.00"), .nonoperative, 303066⟩,
  -- (g) Certificate of Cancellation $100.00
  ⟨.statement, "", .yes, .no, "(g) Certificate of Cancellation $100.00", [], (.fact "(g) Certificate of Cancellation $100.00"), .nonoperative, 303067⟩,
  -- (h) Foreign Registration $500.00 (i) Foreign Amendment $100.00
  ⟨.statement, "", .yes, .no, "(h) Foreign Registration $500.00 (i) Foreign Amendment $100.00", [], (.fact "(h) Foreign Registration $500.00 (i) Foreign Amendment $100.00"), .nonoperative, 303068⟩,
  -- (j) Foreign Annual Report $500.00 (k) Foreign Cancellation $100.00
  ⟨.statement, "", .yes, .no, "(j) Foreign Annual Report $500.00 (k) Foreign Cancellation $100.00", [], (.fact "(j) Foreign Annual Report $500.00 (k) Foreign Cancellation $100.00"), .nonoperative, 303069⟩,
  -- (l) Foreign Withdrawal $100.00 (m) Certificate of Good Standing $ 25.00
  ⟨.statement, "", .yes, .no, "(l) Foreign Withdrawal $100.00 (m) Certificate of Good Standing $ 25.00", [], (.fact "(l) Foreign Withdrawal $100.00 (m) Certificate of Good Standing $ 25.00"), .nonoperative, 303070⟩,
  -- (n) Certificate of Existence $ 12.00
  ⟨.statement, "", .yes, .no, "(n) Certificate of Existence $ 12.00", [], (.fact "(n) Certificate of Existence $ 12.00"), .nonoperative, 303071⟩,
  -- (o) Certificate of Registration $ 12.00
  ⟨.statement, "", .yes, .no, "(o) Certificate of Registration $ 12.00", [], (.fact "(o) Certificate of Registration $ 12.00"), .nonoperative, 303072⟩,
  -- (p) Certificate of Legal Existence w/amendments $ 25.00
  ⟨.statement, "", .yes, .no, "(p) Certificate of Legal Existence w/amendments $ 25.00", [], (.fact "(p) Certificate of Legal Existence w/amendments $ 25.00"), .nonoperative, 303073⟩,
  -- (q) Certificate of Registration w/amendments $ 25.00
  ⟨.statement, "", .yes, .no, "(q) Certificate of Registration w/amendments $ 25.00", [], (.fact "(q) Certificate of Registration w/amendments $ 25.00"), .nonoperative, 303074⟩,
  -- (2) Filing fees, and fees for the copying of documents and the issuance of documents may be paid for by the following methods:
  ⟨.permission, "Filing fees, and fees for the copying of documents and the issuance of documents", .yes, .no, "be paid for by the following methods", [], (.fact "be paid for by the following methods"), .review, 303075⟩,
  -- (a) In Person: cash, personal or cashier's check, or money order;
  ⟨.statement, "", .yes, .no, "(a) In Person: cash, personal or cashier's check, or money order;", [], (.fact "(a) In Person: cash, personal or cashier's check, or money order;"), .nonoperative, 303076⟩,
  -- (b) By Mail: personal or cashier's check, or money order;
  ⟨.statement, "", .yes, .no, "(b) By Mail: personal or cashier's check, or money order;", [], (.fact "(b) By Mail: personal or cashier's check, or money order;"), .nonoperative, 303077⟩,
  -- or (c) By Electronic Transmission or Facsimile: MasterCard, Visa, electronic funds transfer or debit card.
  ⟨.statement, "", .yes, .no, "or (c) By Electronic Transmission or Facsimile: MasterCard, Visa, electronic funds transfer or debit card.", [], (.fact "or (c) By Electronic Transmission or Facsimile: MasterCard, Visa, electronic funds transfer or debit card."), .nonoperative, 303078⟩,
  -- (3) Personal checks, cashiers checks, and money orders must be payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Personal checks, cashiers checks, and money orders", .yes, .no, "be payable to the Commonwealth of Massachusetts", [], (.fact "be payable to the Commonwealth of Massachusetts"), .review, 303079⟩,
  -- The drawer must be acceptable to the filing office.
  ⟨.duty, "The drawer", .yes, .no, "be acceptable to the filing office", [], (.fact "be acceptable to the filing office"), .review, 303080⟩,
  -- Each check must be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office.
  ⟨.duty, "Each check", .yes, .no, "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office", [], (.fact "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office"), .review, 303081⟩,
  -- (4) Payment by MasterCard, Visa or debit card shall be accepted by the filing office for electronic or facsimile transactions.
  ⟨.duty, "Payment by MasterCard, Visa or debit card", .yes, .no, "be accepted by the filing office for electronic or facsimile transactions", [], (.fact "be accepted by the filing office for electronic or facsimile transactions"), .review, 303082⟩,
  -- Remitters shall provide the Division with the following information:
  ⟨.duty, "Remitters", .yes, .no, "provide the Division with the following information", [], (.fact "provide the Division with the following information"), .review, 303083⟩,
  -- (a) The card number; (b) The expiration date of the card;
  ⟨.statement, "", .yes, .no, "(a) The card number; (b) The expiration date of the card;", [], (.fact "(a) The card number; (b) The expiration date of the card;"), .nonoperative, 303084⟩,
  -- (c) The name of the card issuer; (d) The name of the person or entity to whom the card was issued;
  ⟨.statement, "", .yes, .no, "(c) The name of the card issuer; (d) The name of the person or entity to whom the card was issued;", [], (.fact "(c) The name of the card issuer; (d) The name of the person or entity to whom the card was issued;"), .nonoperative, 303085⟩
]
def art17132p1 : Array Rule := #[
  -- and (e) The billing address for the card.
  ⟨.statement, "", .yes, .no, "and (e) The billing address for the card.", [], (.fact "and (e) The billing address for the card."), .nonoperative, 303086⟩,
  -- (5) Payment by electronic funds transfer under National Automated Clearing House Association (NACHA) Rules from remitters who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00, will be accepted only for facsimile and electronic transmissions.
  ⟨.procedure, "Payment by electronic funds transfer under National Automated Clearing House Association (NACHA) Rules from remitters", (.fact "who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00"), .no, "be accepted only for facsimile and electronic transmissions", [], (.fact "be accepted only for facsimile and electronic transmissions"), .review, 303087⟩,
  -- (6) Payment will not be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming.
  ⟨.construction, "Payment", .yes, .no, "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming", [], (.fact "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming"), .review, 303088⟩
]
def art17132 : Article := ⟨17132,"950 CMR 112.29",(art17132p0 ++ art17132p1)⟩

-- 950 CMR 112.30 https://www.mass.gov/regulations/950-CMR-11200-limited-liability-companies
def art17133p0 : Array Rule := #[
  -- The records of the Division pertaining to limited liability companies shall be available for inspection during regular business hours
  ⟨.duty, "The records of the Division pertaining to limited liability companies", .yes, .no, "be available for inspection during regular business hours", [], (.fact "be available for inspection during regular business hours"), .review, 303089⟩,
  -- REGULATORY AUTHORITY 950 CMR 112.00: M.G.L. c. 156C.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 112.00: M.G.L. c. 156C.", [], (.fact "REGULATORY AUTHORITY 950 CMR 112.00: M.G.L. c. 156C."), .nonoperative, 303090⟩
]
def art17133 : Article := ⟨17133,"950 CMR 112.30",art17133p0⟩

-- 950 CMR 113.01 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17134p0 : Array Rule := #[
  -- (1) 950 CMR 113.00 describes the practices and procedures of the Secretary of the Commonwealth relative to M.G.L. c. 156D: The Massachusetts Business Corporation Act.
  ⟨.purpose, "950 CMR 113.00", .yes, .no, "the practices and procedures of the Secretary of the Commonwealth relative to M.G.L. c. 156D: The Massachusetts Business Corporation Act", [], (.fact "the practices and procedures of the Secretary of the Commonwealth relative to M.G.L. c. 156D: The Massachusetts Business Corporation Act"), .review, 303091⟩,
  -- (2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of the Massachusetts General Laws pertaining to certain corporations and related matters.
  ⟨.statement, "", .yes, .no, "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of the Massachusetts General Laws pertaining to certain corporations and related matters.", [], (.fact "(2) The Corporations Division, which is under the supervision of the Secretary of the Commonwealth, administers the provisions of the Massachusetts General Laws pertaining to certain corporations and related matters."), .nonoperative, 303092⟩,
  -- The chief executive officer of the Corporations Division has the title, “Director of the Corporations Division”.
  ⟨.statement, "", .yes, .no, "The chief executive officer of the Corporations Division has the title, “Director of the Corporations Division”.", [], (.fact "The chief executive officer of the Corporations Division has the title, “Director of the Corporations Division”."), .nonoperative, 303093⟩,
  -- The Director may, subject to the approval of the Secretary, make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and as are necessary to carry out their purposes.
  ⟨.permission, "The Director", (.fact "subject to the approval of the Secretary"), .no, "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and as are necessary to carry out their purposes", [], (.fact "make, amend and rescind such rules, forms and orders as are contemplated by the provisions of the Massachusetts General Laws and as are necessary to carry out their purposes"), .review, 303094⟩,
  -- The Director is empowered to hear, examine and investigate matters subject to the provisions of the Massachusetts General Laws.
  ⟨.permission, "The Director", (.fact "subject to the provisions of the Massachusetts General Laws"), .no, "hear, examine and investigate matters", [], (.fact "hear, examine and investigate matters"), .review, 303095⟩,
  -- (3) From time to time, the Director may authorize exceptions to 950 CMR 113.00 with respect to any specific requirement provided that such exceptions to 950 CMR 113.00 are in conformity with the provisions of the Massachusetts General Laws.
  ⟨.permission, "From time to time, the Director", (.fact "provided that such exceptions to 950 CMR 113.00 are in conformity with the provisions of the Massachusetts General Laws"), .no, "authorize exceptions to 950 CMR 113.00 with respect to any specific requirement", [], (.fact "authorize exceptions to 950 CMR 113.00 with respect to any specific requirement"), .review, 303096⟩
]
def art17134 : Article := ⟨17134,"950 CMR 113.01",art17134p0⟩

-- 950 CMR 113.02 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17135p0 : Array Rule := #[
  -- For purposes of 950 CMR 113.00 unless the context otherwise requires, the following terms shall have the meanings indicated: Articles of Amendment means any document filed with the Division which amends the permanent information contained in the articles of organization, including articles of dissolution and certificates of reinstatement.
  ⟨.duty, "For purposes of 950 CMR 113.00 the following terms", .yes, (.fact "unless the context otherwise requires"), "have the meanings indicated: Articles of Amendment means any document filed with the Division which amends the permanent information contained in the articles of organization, including articles of dissolution and certificates of reinstatement", [], (.fact "have the meanings indicated: Articles of Amendment means any document filed with the Division which amends the permanent information contained in the articles of organization, including articles of dissolution and certificates of reinstatement"), .review, 303097⟩,
  -- Articles of Organization means the original and any amended and restated articles of organization, articles of merger and special acts of incorporation, articles of domestication, articles of domestication and conversion, and articles of entity conversion filed with the Division.
  ⟨.definition, "Articles of Organization", .yes, .no, "the original and any amended and restated articles of organization, articles of merger and special acts of incorporation, articles of domestication, articles of domestication and conversion, and articles of entity conversion filed with the Division", [], (.fact "the original and any amended and restated articles of organization, articles of merger and special acts of incorporation, articles of domestication, articles of domestication and conversion, and articles of entity conversion filed with the Division"), .review, 303098⟩,
  -- Authorized Person means a person authorized to execute documents.
  ⟨.definition, "Authorized Person", .yes, .no, "a person authorized to execute documents", [], (.fact "a person authorized to execute documents"), .draft, 303099⟩,
  -- An authorized person may be: (a) the chairman of the board of directors;
  ⟨.permission, "An authorized person", .yes, .no, "be: (a) the chairman of the board of directors", [], (.fact "be: (a) the chairman of the board of directors"), .review, 303100⟩,
  -- (b) the president or other officer of the corporation;
  ⟨.statement, "", .yes, .no, "(b) the president or other officer of the corporation;", [], (.fact "(b) the president or other officer of the corporation;"), .nonoperative, 303101⟩,
  -- (c) if directors have not been selected or the corporation has not been formed, the incorporator or incorporators;
  ⟨.statement, "", .yes, .no, "(c) if directors have not been selected or the corporation has not been formed, the incorporator or incorporators;", [], (.fact "(c) if directors have not been selected or the corporation has not been formed, the incorporator or incorporators;"), .nonoperative, 303102⟩,
  -- or (d) a receiver, trustee or other court appointed fiduciary.
  ⟨.statement, "", .yes, .no, "or (d) a receiver, trustee or other court appointed fiduciary.", [], (.fact "or (d) a receiver, trustee or other court appointed fiduciary."), .nonoperative, 303103⟩,
  -- Corporation or Domestic Corporation means a corporation established, organized, or chartered under the Massachusetts General Laws having capital stock whether established before or after July 1, 2004 for the purpose of carrying on business for profit with the following exceptions:
  ⟨.definition, "Corporation or Domestic Corporation", .yes, .no, "a corporation established, organized, or chartered under the Massachusetts General Laws having capital stock whether established before or after July 1, 2004 for the purpose of carrying on business for profit with the following exceptions", [], (.fact "a corporation established, organized, or chartered under the Massachusetts General Laws having capital stock whether established before or after July 1, 2004 for the purpose of carrying on business for profit with the following exceptions"), .review, 303104⟩,
  -- (a) corporations established by any special acts of incorporation enacted before March 11, 1831 and not subject to amendment, alteration or repeal by the general court if application of M.G.L. c. 156D would be inconsistent with provisions still in force of any special act of incorporation;
  ⟨.statement, "", .yes, .no, "(a) corporations established by any special acts of incorporation enacted before March 11, 1831 and not subject to amendment, alteration or repeal by the general court if application of M.G.L. c. 156D would be inconsistent with provisions still in force of any special act of incorporation;", [], (.fact "(a) corporations established by any special acts of incorporation enacted before March 11, 1831 and not subject to amendment, alteration or repeal by the general court if application of M.G.L. c. 156D would be inconsistent with provisions still in force of any special act of incorporation;"), .nonoperative, 303105⟩,
  -- (b) professional corporations subject to M.G.L. c. 156A if application of M.G.L. c. 156D would be inconsistent with the provisions of M.G.L. c.156A;
  ⟨.statement, "", .yes, .no, "(b) professional corporations subject to M.G.L. c. 156A if application of M.G.L. c. 156D would be inconsistent with the provisions of M.G.L. c.156A;", [], (.fact "(b) professional corporations subject to M.G.L. c. 156A if application of M.G.L. c. 156D would be inconsistent with the provisions of M.G.L. c.156A;"), .nonoperative, 303106⟩,
  -- (c) corporations organized for the purpose of carrying on the business of a bank, savings bank, cooperative bank, trust company, credit union, surety or indemnity company, or safe deposit company, or for the purpose of carrying on within the Commonwealth the business of an insurance company, railroad, electric railroad, street railway or trolley motor company, telegraph or telephone company, gas or electric light, heat or power company, canal, aqueduct or water company, cemetery or crematory company, and any other corporations which on October 1, 1965 have or may thereafter have the right to take land within the Commonwealth by eminent domain or to exercise franchises in public ways granted by the Commonwealth or by any county, city or town and corporations subject to M.G.L. c. 157 and M.G.L. c. 157A.
  ⟨.permission, "corporations organized for the purpose of carrying on the business of a bank, savings bank, cooperative bank, trust company, credit union, surety or indemnity company, or safe deposit company, or for the purpose of carrying on within the Commonwealth the business of an insurance company, railroad, electric railroad, street railway or trolley motor company, telegraph or telephone company, gas or electric light, heat or power company, canal, aqueduct or water company, cemetery or crematory company, and any other corporations", (.both (.fact "subject to M.G.L. c. 157 and M.G.L. c. 157A") (.fact "which on October 1, 1965 have or")), .no, "thereafter have the right to take land within the Commonwealth by eminent domain or to exercise franchises in public ways granted by the Commonwealth or by any county, city or town and corporations", [], (.fact "thereafter have the right to take land within the Commonwealth by eminent domain or to exercise franchises in public ways granted by the Commonwealth or by any county, city or town and corporations"), .review, 303107⟩,
  -- Director means the Director of the Corporations Division.
  ⟨.definition, "Director", .yes, .no, "the Director of the Corporations Division", [], (.fact "the Director of the Corporations Division"), .draft, 303108⟩,
  -- Division means the Corporations Division in the Office of the Secretary of the Commonwealth.
  ⟨.definition, "Division", .yes, .no, "the Corporations Division in the Office of the Secretary of the Commonwealth", [], (.fact "the Corporations Division in the Office of the Secretary of the Commonwealth"), .draft, 303109⟩,
  -- Division’s Website means the Secretary of the Commonwealth’s website at www.sec.state.ma.us.
  ⟨.definition, "Division’s Website", .yes, .no, "the Secretary of the Commonwealth’s website at www.sec.state.ma.us", [], (.fact "the Secretary of the Commonwealth’s website at www.sec.state.ma.us"), .draft, 303110⟩,
  -- Document means a filing required or permitted to be filed with the Division pursuant to M.G.L. c. 156D or to 950 CMR 113.00.
  ⟨.definition, "Document", .yes, .no, "a filing required or permitted to be filed with the Division pursuant to M.G.L. c. 156D or to 950 CMR 113.00", [], (.fact "a filing required or permitted to be filed with the Division pursuant to M.G.L. c. 156D or to 950 CMR 113.00"), .review, 303111⟩,
  -- Foreign Corporation means a for-profit or non-profit corporation incorporated under a law other than the laws of the Commonwealth.
  ⟨.definition, "Foreign Corporation", .yes, (.fact "other than the laws of the Commonwealth"), "a for-profit or non-profit corporation incorporated under a law", [], (.fact "a for-profit or non-profit corporation incorporated under a law"), .review, 303112⟩,
  -- Other Entity means any association or entity other than a domestic or foreign business corporation, a domestic or foreign non-profit corporation or a governmental or quasi- governmental organization.
  ⟨.definition, "Other Entity", .yes, (.fact "other than a domestic or foreign business corporation, a domestic or foreign non-profit corporation or a governmental or quasi- governmental organization"), "any association or entity", [], (.fact "any association or entity"), .review, 303113⟩,
  -- The term includes, without limitation, limited partnerships, general partnerships, limited liability partnerships, limited liability companies, joint ventures, joint stock companies, business trusts and profit and non-profit unincorporated associations.
  ⟨.inclusion, "The term", .yes, .no, "without limitation, limited partnerships, general partnerships, limited liability partnerships, limited liability companies, joint ventures, joint stock companies, business trusts and profit and non-profit unincorporated associations", [], (.fact "without limitation, limited partnerships, general partnerships, limited liability partnerships, limited liability companies, joint ventures, joint stock companies, business trusts and profit and non-profit unincorporated associations"), .review, 303114⟩,
  -- Personal Information means any information concerning an individual not required by law or regulation to be included in a document.
  ⟨.definition, "Personal Information", .yes, .no, "any information concerning an individual not required by law or regulation to be included in a document", [], (.fact "any information concerning an individual not required by law or regulation to be included in a document"), .review, 303115⟩,
  -- Examples of such information include social security number, drivers license number, and date of birth.
  ⟨.inclusion, "Examples of such information", .yes, .no, "social security number, drivers license number, and date of birth", [], (.fact "social security number, drivers license number, and date of birth"), .review, 303116⟩,
  -- It may also include a residential address if such is not required by law.
  ⟨.permission, "It", (.fact "if such is not required by law"), .no, "also include a residential address", [], (.fact "also include a residential address"), .review, 303117⟩,
  -- Refusal to File means the determination by the Division that a document does not comply with the relevant provisions of law or regulation.
  ⟨.definition, "Refusal to File", .yes, .no, "the determination by the Division that a document does not comply with the relevant provisions of law or regulation", [], (.fact "the determination by the Division that a document does not comply with the relevant provisions of law or regulation"), .review, 303118⟩,
  -- A document may be refused because it does not contain supplemental information required by 950 CMR 113.00.
  ⟨.permission, "A document", .yes, .no, "be refused because it does not contain supplemental information required by 950 CMR 113.00", [], (.fact "be refused because it does not contain supplemental information required by 950 CMR 113.00"), .review, 303119⟩,
  -- Secretary means the Secretary of the Commonwealth.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth", [], (.fact "the Secretary of the Commonwealth"), .draft, 303120⟩
]
def art17135p1 : Array Rule := #[
  -- Singular and Plural Forms Singular nouns shall include the plural form and plural nouns shall include the singular unless the context otherwise requires.
  ⟨.inclusion, "Singular and Plural Forms Singular nouns", .yes, (.fact "unless the context otherwise requires"), "the plural form and plural nouns shall include the singular", [], (.fact "the plural form and plural nouns shall include the singular"), .review, 303121⟩
]
def art17135 : Article := ⟨17135,"950 CMR 113.02",(art17135p0 ++ art17135p1)⟩

-- 950 CMR 113.03 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17136p0 : Array Rule := #[
  -- Documents shall be mailed or delivered to the Division at: Secretary of the Commonwealth Corporations Division, Input Section th One Ashburton Place, 17 Floor Boston, MA 02108-1512 If the document is mailed, the envelope shall clearly identify the type of document enclosed.
  ⟨.duty, "Documents", (.fact "If the document is mailed, the envelope shall clearly identify the type of document enclosed"), .no, "be mailed or delivered to the Division at: Secretary of the Commonwealth Corporations Division, Input Section th One Ashburton Place, 17 Floor Boston, MA 02108-1512", [], (.fact "be mailed or delivered to the Division at: Secretary of the Commonwealth Corporations Division, Input Section th One Ashburton Place, 17 Floor Boston, MA 02108-1512"), .review, 303122⟩,
  -- Documents submitted to any other area of the office, to any district office or not properly addressed will not be considered received until received by the Division at the address noted above.
  ⟨.construction, "Documents submitted to any other area of the office, to any district office or not properly addressed", .yes, .no, "be considered received until received by the Division at the address noted above", [], (.fact "be considered received until received by the Division at the address noted above"), .review, 303123⟩
]
def art17136 : Article := ⟨17136,"950 CMR 113.03",art17136p0⟩

-- 950 CMR 113.04 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17137p0 : Array Rule := #[
  -- (1) The Division also offers online services at the Division’s website.
  ⟨.statement, "", .yes, .no, "(1) The Division also offers online services at the Division’s website.", [], (.fact "(1) The Division also offers online services at the Division’s website."), .nonoperative, 303124⟩,
  -- Services offered online include filing documents, ordering certificates and certified copies and searching records.
  ⟨.inclusion, "Services offered online", .yes, .no, "filing documents, ordering certificates and certified copies and searching records", [], (.fact "filing documents, ordering certificates and certified copies and searching records"), .review, 303125⟩,
  -- (2) General inquiries to the Division may also be made by electronic mail to corpinfo@sec.state.ma.us.
  ⟨.permission, "General inquiries to the Division", .yes, .no, "also be made by electronic mail to corpinfo@sec.state.ma.us", [], (.fact "also be made by electronic mail to corpinfo@sec.state.ma.us"), .draft, 303126⟩,
  -- Electronic mail cannot be used to file corporate documents, request certificates or searches of the records.
  ⟨.ban, "Electronic mail", .yes, .no, "be used to file corporate documents, request certificates or searches of the records", [], (.fact "be used to file corporate documents, request certificates or searches of the records"), .review, 303127⟩
]
def art17137 : Article := ⟨17137,"950 CMR 113.04",art17137p0⟩

-- 950 CMR 113.05 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17138p0 : Array Rule := #[
  -- (1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays.", [], (.fact "(1) The regular business hours of the filing and certificate rooms are Monday through Friday from 8:45 A.M. to 4:00 P.M., excluding holidays."), .nonoperative, 303128⟩,
  -- The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays.", [], (.fact "The regular business hours of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M., excluding holidays."), .nonoperative, 303129⟩,
  -- (2) Authorized facsimile and electronic transmissions may be made 24 hours per day, 365 days per year, except for scheduled maintenance and unscheduled interruptions of service.
  ⟨.permission, "Authorized facsimile and electronic transmissions", .yes, (.fact "except for scheduled maintenance and unscheduled interruptions of service"), "be made 24 hours per day, 365 days per year", [], (.fact "be made 24 hours per day, 365 days per year"), .review, 303130⟩
]
def art17138 : Article := ⟨17138,"950 CMR 113.05",art17138p0⟩

-- 950 CMR 113.06 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17139p0 : Array Rule := #[
  -- (1) A document shall be submitted in the English language unless otherwise provided by M.G.L. c. 156D or 950 CMR 113.00.
  ⟨.duty, "A document", .yes, (.fact "unless otherwise provided by M.G.L. c. 156D or 950 CMR 113.00"), "be submitted in the English language", [], (.fact "be submitted in the English language"), .review, 303131⟩,
  -- (2) A document shall be typed or printed.
  ⟨.duty, "A document", .yes, .no, "be typed or printed", [], (.fact "be typed or printed"), .review, 303132⟩,
  -- It may not be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156D and 950 CMR 113.00.
  ⟨.ban, "It", .yes, .no, "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156D and 950 CMR 113.00", [], (.fact "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 156D and 950 CMR 113.00"), .review, 303133⟩,
  -- It may also contain other information relevant to the business affairs of the corporation, except that the Division, in its discretion, may reject or redact a document containing any personal information.
  ⟨.permission, "It", .yes, (.fact "except that the Division, in its discretion, may reject or redact a document containing any personal information"), "also contain other information relevant to the business affairs of the corporation", [], (.fact "also contain other information relevant to the business affairs of the corporation"), .review, 303134⟩,
  -- (4) A document shall be signed by an authorized person, and further, unless submitted by authorized electronic or facsimile transmission, such signature must be original.
  ⟨.duty, "A document", .yes, (.fact "unless submitted by authorized electronic or facsimile transmission, such signature must be original"), "be signed by an authorized person, and further", [], (.fact "be signed by an authorized person, and further"), .review, 303135⟩,
  -- The authorized person must state beneath or opposite his signature his name, the capacity in which he signs and the date.
  ⟨.duty, "The authorized person", .yes, .no, "state beneath or opposite his signature his name, the capacity in which he signs and the date", [], (.fact "state beneath or opposite his signature his name, the capacity in which he signs and the date"), .review, 303136⟩
]
def art17139 : Article := ⟨17139,"950 CMR 113.06",art17139p0⟩

-- 950 CMR 113.07 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17140p0 : Array Rule := #[
  -- The Division supplies forms for documents required to be filed with the Division.
  ⟨.statement, "", .yes, .no, "The Division supplies forms for documents required to be filed with the Division.", [], (.fact "The Division supplies forms for documents required to be filed with the Division."), .nonoperative, 303137⟩,
  -- The use of official forms is optional.
  ⟨.statement, "", .yes, .no, "The use of official forms is optional.", [], (.fact "The use of official forms is optional."), .nonoperative, 303138⟩,
  -- Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website.
  ⟨.statement, "", .yes, .no, "Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website.", [], (.fact "Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website."), .nonoperative, 303139⟩,
  -- Any document submitted to the Division not on an official form must be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 113.00.
  ⟨.duty, "Any document submitted to the Division not on an official form", .yes, .no, "be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 113.00", [], (.fact "be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 113.00"), .review, 303140⟩,
  -- The minimum font size is 10. A document which does not comply with size requirements, format specifications or font size will be rejected.
  ⟨.definition, "The minimum font size is 10", .yes, .no, "A document which does not comply with size requirements, format specifications or font size will be rejected", [], (.fact "A document which does not comply with size requirements, format specifications or font size will be rejected"), .review, 303141⟩
]
def art17140 : Article := ⟨17140,"950 CMR 113.07",art17140p0⟩

-- 950 CMR 113.08 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17141p0 : Array Rule := #[
  -- Documents submitted to the Division need not be accompanied by an exact or conformed copy.
  ⟨.statement, "", .yes, .no, "Documents submitted to the Division need not be accompanied by an exact or conformed copy.", [], (.fact "Documents submitted to the Division need not be accompanied by an exact or conformed copy."), .nonoperative, 303142⟩,
  -- A copy of all filed documents may be obtained from the Division’s website.
  ⟨.permission, "A copy of all filed documents", .yes, .no, "be obtained from the Division’s website", [], (.fact "be obtained from the Division’s website"), .review, 303143⟩
]
def art17141 : Article := ⟨17141,"950 CMR 113.08",art17141p0⟩

-- 950 CMR 113.09 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17142p0 : Array Rule := #[
  -- A document may be tendered for filing by:
  ⟨.permission, "A document", .yes, .no, "be tendered for filing by", [], (.fact "be tendered for filing by"), .review, 303144⟩,
  -- (1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Input Section, One Ashburton Place, 17 Floor, Boston, MA during regular business hours;
  ⟨.statement, "", .yes, .no, "(1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Input Section, One Ashburton Place, 17 Floor, Boston, MA during regular business hours;", [], (.fact "(1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Input Section, One Ashburton Place, 17 Floor, Boston, MA during regular business hours;"), .nonoperative, 303145⟩,
  -- (2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, th Input Section, One Ashburton Place, 17 Floor, Boston, MA 02108.
  ⟨.statement, "", .yes, .no, "(2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, th Input Section, One Ashburton Place, 17 Floor, Boston, MA 02108.", [], (.fact "(2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, th Input Section, One Ashburton Place, 17 Floor, Boston, MA 02108."), .nonoperative, 303146⟩,
  -- Additionally, the envelope must identify the type of document enclosed.
  ⟨.duty, "Additionally, the envelope", .yes, .no, "identify the type of document enclosed", [], (.fact "identify the type of document enclosed"), .draft, 303147⟩,
  -- (3) facsimile delivery in a manner authorized by the Division on its website;
  ⟨.statement, "", .yes, .no, "(3) facsimile delivery in a manner authorized by the Division on its website;", [], (.fact "(3) facsimile delivery in a manner authorized by the Division on its website;"), .nonoperative, 303148⟩,
  -- or (4) electronic transmission in the manner authorized by the Division on its website.
  ⟨.statement, "", .yes, .no, "or (4) electronic transmission in the manner authorized by the Division on its website.", [], (.fact "or (4) electronic transmission in the manner authorized by the Division on its website."), .nonoperative, 303149⟩
]
def art17142 : Article := ⟨17142,"950 CMR 113.09",art17142p0⟩

-- 950 CMR 113.10 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17143p0 : Array Rule := #[
  -- (1) Articles of organization, amendment and merger are effective at the time and on the date received unless the filing is rejected and written notice is provided to the submitter within five days of receipt.
  ⟨.commencement, "Articles of organization, amendment and merger", .yes, (.fact "unless the filing is rejected and written notice is provided to the submitter within five days of receipt"), "at the time and on the date received", [⟨"within five days",.le,5,1,"day"⟩], (.fact "at the time and on the date received"), .review, 303150⟩,
  -- If the above documents are delivered in person before the Filing Room is open for business, or after the close of business, or on a day the filing office is not open for business, the document will be deemed received at the time and on the date the filing office is next open for business.
  ⟨.procedure, "or after the close of business, or on a day the filing office is not open for business, the document", (.fact "If the above documents are delivered in person before the Filing Room is open for business"), .no, "be deemed received at the time and on the date the filing office is next open for business", [], (.fact "be deemed received at the time and on the date the filing office is next open for business"), .review, 303151⟩,
  -- If any of the above documents are delivered by mail and properly addressed, the time and date of receipt is the time and date the mail is opened, but not later than the close of business on the day of receipt.
  ⟨.statement, "", .yes, .no, "If any of the above documents are delivered by mail and properly addressed, the time and date of receipt is the time and date the mail is opened, but not later than the close of business on the day of receipt.", [], (.fact "If any of the above documents are delivered by mail and properly addressed, the time and date of receipt is the time and date the mail is opened, but not later than the close of business on the day of receipt."), .nonoperative, 303152⟩,
  -- If the envelope is not properly addressed, the time of receipt will be the time and date the mail is opened.
  ⟨.procedure, "the time of receipt", (.fact "If the envelope is not properly addressed"), .no, "be the time and date the mail is opened", [], (.fact "be the time and date the mail is opened"), .review, 303153⟩,
  -- (2) All other documents are effective at the time and on the date approved by the Division.
  ⟨.commencement, "All other documents", .yes, .no, "at the time and on the date approved by the Division", [], (.fact "at the time and on the date approved by the Division"), .review, 303154⟩,
  -- (3) Notwithstanding the foregoing, a document may specify a delayed effective time and date th not later than the 90 day after the date it was received for filing by the Division.
  ⟨.permission, "a document", (.fact "Notwithstanding the foregoing"), .no, "specify a delayed effective time and date th not later than the 90 day after the date it was received for filing by the Division", [], (.fact "specify a delayed effective time and date th not later than the 90 day after the date it was received for filing by the Division"), .review, 303155⟩,
  -- If a delayed effective date but no time is specified, the document is effective at the close of business on that date.
  ⟨.commencement, "the document", (.fact "If a delayed effective date but no time is specified"), .no, "at the close of business on that date", [], (.fact "at the close of business on that date"), .review, 303156⟩
]
def art17143 : Article := ⟨17143,"950 CMR 113.10",art17143p0⟩

-- 950 CMR 113.11 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17144p0 : Array Rule := #[
  -- If the Division finds that a document does not comply with law or contain the information required by 950 CMR 113.00, the Division shall notify the submitter within 90 days of receipt in the case of annual reports or within five days after receipt in the case of all other documents.
  ⟨.duty, "the Division", (.fact "If the Division finds that a document does not comply with law or contain the information required by 950 CMR 113.00"), .no, "notify the submitter within 90 days of receipt in the case of annual reports or within five days after receipt in the case of all other documents", [⟨"within 90 days",.le,90,1,"day"⟩, ⟨"within five days",.le,5,1,"day"⟩], (.fact "notify the submitter within 90 days of receipt in the case of annual reports or within five days after receipt in the case of all other documents"), .review, 303157⟩,
  -- The notice shall be in writing and specify the reason for refusal.
  ⟨.duty, "The notice", .yes, .no, "be in writing and specify the reason for refusal", [], (.fact "be in writing and specify the reason for refusal"), .review, 303158⟩,
  -- The notice may be posted on the Division website and/or sent by mail, postage prepaid, to the address provided by the submitter, or if the submitter has provided the Division with an electronic mail address, to such address.
  ⟨.permission, "The notice", (.fact "if the submitter has provided the Division with an electronic mail address, to such address"), .no, "be posted on the Division website and/or sent by mail, postage prepaid, to the address provided by the submitter, or", [], (.fact "be posted on the Division website and/or sent by mail, postage prepaid, to the address provided by the submitter, or"), .review, 303159⟩,
  -- Where annual reports are not filed electronically, the only notice will be sent by mail.
  ⟨.procedure, "the only notice", (.fact "Where annual reports are not filed electronically"), .no, "be sent by mail", [], (.fact "be sent by mail"), .review, 303160⟩
]
def art17144 : Article := ⟨17144,"950 CMR 113.11",art17144p0⟩

-- 950 CMR 113.12 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17145p0 : Array Rule := #[
  -- (1) A domestic or foreign corporation may correct a filed document if the document:
  ⟨.permission, "A domestic or foreign corporation", (.fact "if the document"), .no, "correct a filed document", [], (.fact "correct a filed document"), .review, 303161⟩,
  -- (a) contains a typographical error or an incorrect statement;
  ⟨.statement, "", .yes, .no, "(a) contains a typographical error or an incorrect statement;", [], (.fact "(a) contains a typographical error or an incorrect statement;"), .nonoperative, 303162⟩,
  -- or (b) was defectively executed, attested, sealed, verified or acknowledged.
  ⟨.statement, "", .yes, .no, "or (b) was defectively executed, attested, sealed, verified or acknowledged.", [], (.fact "or (b) was defectively executed, attested, sealed, verified or acknowledged."), .nonoperative, 303163⟩,
  -- (2) The articles of correction consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of correction consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of correction consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303164⟩,
  -- The articles of correction shall set forth:
  ⟨.duty, "The articles of correction", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303165⟩,
  -- (a) the name of the corporation; (b) the street address of the registered office in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of the registered office in the Commonwealth;", [], (.fact "(a) the name of the corporation; (b) the street address of the registered office in the Commonwealth;"), .nonoperative, 303166⟩,
  -- (c) a description of the document to be corrected;
  ⟨.statement, "", .yes, .no, "(c) a description of the document to be corrected;", [], (.fact "(c) a description of the document to be corrected;"), .nonoperative, 303167⟩,
  -- (d) the date the document was filed;
  ⟨.statement, "", .yes, .no, "(d) the date the document was filed;", [], (.fact "(d) the date the document was filed;"), .nonoperative, 303168⟩,
  -- (e) the typographical error, the incorrect statement and the reason it is incorrect or the manner in which the execution was defective;
  ⟨.statement, "", .yes, .no, "(e) the typographical error, the incorrect statement and the reason it is incorrect or the manner in which the execution was defective;", [], (.fact "(e) the typographical error, the incorrect statement and the reason it is incorrect or the manner in which the execution was defective;"), .nonoperative, 303169⟩,
  -- and (f) the correction of the typographical error, incorrect statement or defective execution.
  ⟨.statement, "", .yes, .no, "and (f) the correction of the typographical error, incorrect statement or defective execution.", [], (.fact "and (f) the correction of the typographical error, incorrect statement or defective execution."), .nonoperative, 303170⟩,
  -- (3) Articles of correction are effective on the effective date of the document except as to persons relying on and adversely affected by the correction.
  ⟨.commencement, "Articles of correction", .yes, (.fact "except as to persons relying on and adversely affected by the correction"), "on the effective date of the document", [], (.fact "on the effective date of the document"), .review, 303171⟩,
  -- As to those persons, articles of correction are effective when filed.
  ⟨.commencement, "As to those persons, articles of correction", .yes, .no, "when filed", [], (.fact "when filed"), .review, 303172⟩,
  -- (4) Articles of correction cannot be used to change the effective date of a filed document provided that if a document has been filed with a delayed effective date, articles of correction may be filed to:
  ⟨.ban, "Articles of correction", (.fact "provided that if a document has been filed with a delayed effective date, articles of correction may be filed to"), .no, "be used to change the effective date of a filed document", [], (.fact "be used to change the effective date of a filed document"), .review, 303173⟩,
  -- (a) accelerate the effective date to a date not earlier than filing the articles of correction;
  ⟨.statement, "", .yes, .no, "(a) accelerate the effective date to a date not earlier than filing the articles of correction;", [], (.fact "(a) accelerate the effective date to a date not earlier than filing the articles of correction;"), .nonoperative, 303174⟩,
  -- or (b) to abandon a merger or amendment to the articles of organization if authority to do so is granted by the merger agreement or the persons approving the amendment.
  ⟨.statement, "", .yes, .no, "or (b) to abandon a merger or amendment to the articles of organization if authority to do so is granted by the merger agreement or the persons approving the amendment.", [], (.fact "or (b) to abandon a merger or amendment to the articles of organization if authority to do so is granted by the merger agreement or the persons approving the amendment."), .nonoperative, 303175⟩,
  -- (5) Articles of correction cannot be used to correct a substantive error or omission.
  ⟨.ban, "Articles of correction", .yes, .no, "be used to correct a substantive error or omission", [], (.fact "be used to correct a substantive error or omission"), .review, 303176⟩,
  -- (6) The Division has the authority to determine whether articles of correction are appropriate under the circumstances.
  ⟨.permission, "The Division", .yes, .no, "determine whether articles of correction are appropriate under the circumstances", [], (.fact "determine whether articles of correction are appropriate under the circumstances"), .review, 303177⟩
]
def art17145 : Article := ⟨17145,"950 CMR 113.12",art17145p0⟩

-- 950 CMR 113.13 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17146p0 : Array Rule := #[
  -- (1) The fees for filing and copying documents, the issuance of certificates, and service of process are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance.
  ⟨.statement, "", .yes, .no, "(1) The fees for filing and copying documents, the issuance of certificates, and service of process are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance.", [], (.fact "(1) The fees for filing and copying documents, the issuance of certificates, and service of process are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance."), .nonoperative, 303178⟩,
  -- (2) Filing fees, and fees for the copying of documents and the issuance of documents may be paid for by the following methods:
  ⟨.permission, "Filing fees, and fees for the copying of documents and the issuance of documents", .yes, .no, "be paid for by the following methods", [], (.fact "be paid for by the following methods"), .review, 303179⟩,
  -- (a) In person: cash, personal or cashier’s check, or money order;
  ⟨.statement, "", .yes, .no, "(a) In person: cash, personal or cashier’s check, or money order;", [], (.fact "(a) In person: cash, personal or cashier’s check, or money order;"), .nonoperative, 303180⟩,
  -- (b) By mail: personal or cashier’s check, or money order;
  ⟨.statement, "", .yes, .no, "(b) By mail: personal or cashier’s check, or money order;", [], (.fact "(b) By mail: personal or cashier’s check, or money order;"), .nonoperative, 303181⟩,
  -- or (c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card.
  ⟨.statement, "", .yes, .no, "or (c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card.", [], (.fact "or (c) By electronic transmission or facsimile: MasterCard, Visa, electronic funds transfer or debit card."), .nonoperative, 303182⟩,
  -- (3) Personal checks, cashiers checks, and money orders must be payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Personal checks, cashiers checks, and money orders", .yes, .no, "be payable to the Commonwealth of Massachusetts", [], (.fact "be payable to the Commonwealth of Massachusetts"), .review, 303183⟩,
  -- The drawer must be acceptable to the filing office.
  ⟨.duty, "The drawer", .yes, .no, "be acceptable to the filing office", [], (.fact "be acceptable to the filing office"), .review, 303184⟩,
  -- Each check must be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office.
  ⟨.duty, "Each check", .yes, .no, "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office", [], (.fact "be for an amount equal to the cost of the service and be drawn on a bank acceptable to the filing office"), .review, 303185⟩,
  -- (4) Payment by MasterCard, Visa or debit card shall be accepted by the filing office for electronic or facsimile transactions.
  ⟨.duty, "Payment by MasterCard, Visa or debit card", .yes, .no, "be accepted by the filing office for electronic or facsimile transactions", [], (.fact "be accepted by the filing office for electronic or facsimile transactions"), .review, 303186⟩,
  -- Remitters shall provide the Division with the following information:
  ⟨.duty, "Remitters", .yes, .no, "provide the Division with the following information", [], (.fact "provide the Division with the following information"), .review, 303187⟩,
  -- (a) The card number; (b) The expiration date of the card;
  ⟨.statement, "", .yes, .no, "(a) The card number; (b) The expiration date of the card;", [], (.fact "(a) The card number; (b) The expiration date of the card;"), .nonoperative, 303188⟩,
  -- (c) The name of the approved card issuer;
  ⟨.statement, "", .yes, .no, "(c) The name of the approved card issuer;", [], (.fact "(c) The name of the approved card issuer;"), .nonoperative, 303189⟩,
  -- (d) The name of the person or entity to whom the card was issued;
  ⟨.statement, "", .yes, .no, "(d) The name of the person or entity to whom the card was issued;", [], (.fact "(d) The name of the person or entity to whom the card was issued;"), .nonoperative, 303190⟩,
  -- and (e) The billing address for the card.
  ⟨.statement, "", .yes, .no, "and (e) The billing address for the card.", [], (.fact "and (e) The billing address for the card."), .nonoperative, 303191⟩,
  -- (5) Payment by electronic funds transfer under National Automated Clearing House Association
  ⟨.statement, "", .yes, .no, "(5) Payment by electronic funds transfer under National Automated Clearing House Association", [], (.fact "(5) Payment by electronic funds transfer under National Automated Clearing House Association"), .nonoperative, 303192⟩,
  -- (NACHA) Rules from remitters who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00, will be accepted only for facsimile and electronic transmissions.
  ⟨.procedure, "Rules from remitters", (.fact "who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 113.00"), .no, "be accepted only for facsimile and electronic transmissions", [], (.fact "be accepted only for facsimile and electronic transmissions"), .review, 303193⟩,
  -- (6) Payment will not be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming.
  ⟨.construction, "Payment", .yes, .no, "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming", [], (.fact "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming"), .review, 303194⟩
]
def art17146 : Article := ⟨17146,"950 CMR 113.13",art17146p0⟩

-- 950 CMR 113.14 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17147p0 : Array Rule := #[
  -- Computation of any period of time referred to in 950 CMR 113.00 shall begin with the first day following the act which initiates such period of time.
  ⟨.duty, "Computation of any period of time referred to in 950 CMR 113.00", .yes, .no, "begin with the first day following the act which initiates such period of time", [], (.fact "begin with the first day following the act which initiates such period of time"), .review, 303195⟩,
  -- When the last day of the period so computed is a day on which the Division is closed, the period shall run until the end of business on the date the Division is next open for business.
  ⟨.duty, "the period", (.fact "When the last day of the period so computed is a day on which the Division is closed"), .no, "run until the end of business on the date the Division is next open for business", [], (.fact "run until the end of business on the date the Division is next open for business"), .draft, 303196⟩,
  -- When such period of time, with intervening Saturdays, Sundays and legal holidays counted is five days or less, then said Saturdays, Sundays and legal holidays shall be excluded from the computation.
  ⟨.duty, "with intervening Saturdays, Sundays and legal holidays counted is five days or less, then said Saturdays, Sundays and legal holidays", (.fact "When such period of time"), .no, "be excluded from the computation", [⟨"five days or less",.le,5,1,"day"⟩], (.fact "be excluded from the computation"), .review, 303197⟩
]
def art17147 : Article := ⟨17147,"950 CMR 113.14",art17147p0⟩

-- 950 CMR 113.15 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17148p0 : Array Rule := #[
  -- The following methods are available for obtaining copies of corporate documents and data from the corporation information management systems.
  ⟨.statement, "", .yes, .no, "The following methods are available for obtaining copies of corporate documents and data from the corporation information management systems.", [], (.fact "The following methods are available for obtaining copies of corporate documents and data from the corporation information management systems."), .nonoperative, 303198⟩,
  -- (1) Individually Identified Documents.
  ⟨.statement, "", .yes, .no, "(1) Individually Identified Documents.", [], (.fact "(1) Individually Identified Documents."), .nonoperative, 303199⟩,
  -- Copies of individually identified corporate documents are available in the following forms:
  ⟨.statement, "", .yes, .no, "Copies of individually identified corporate documents are available in the following forms:", [], (.fact "Copies of individually identified corporate documents are available in the following forms:"), .nonoperative, 303200⟩,
  -- (a) Paper (b) PDF files (2) Bulk Copies of Documents.
  ⟨.statement, "", .yes, .no, "(a) Paper (b) PDF files (2) Bulk Copies of Documents.", [], (.fact "(a) Paper (b) PDF files (2) Bulk Copies of Documents."), .nonoperative, 303201⟩,
  -- Bulk copies of corporate documents, filed on or after August 27, 2001 are available in a PDF format on CD ROM.
  ⟨.statement, "", .yes, .no, "Bulk copies of corporate documents, filed on or after August 27, 2001 are available in a PDF format on CD ROM.", [], (.fact "Bulk copies of corporate documents, filed on or after August 27, 2001 are available in a PDF format on CD ROM."), .nonoperative, 303202⟩,
  -- (3) Data from the Information Management System.
  ⟨.statement, "", .yes, .no, "(3) Data from the Information Management System.", [], (.fact "(3) Data from the Information Management System."), .nonoperative, 303203⟩,
  -- A list of available data elements from the Corporations Information Management System and the file layout of the data elements are available from the filing office upon request.
  ⟨.statement, "", .yes, .no, "A list of available data elements from the Corporations Information Management System and the file layout of the data elements are available from the filing office upon request.", [], (.fact "A list of available data elements from the Corporations Information Management System and the file layout of the data elements are available from the filing office upon request."), .nonoperative, 303204⟩,
  -- Data from the Information Management System is available as follows:
  ⟨.statement, "", .yes, .no, "Data from the Information Management System is available as follows:", [], (.fact "Data from the Information Management System is available as follows:"), .nonoperative, 303205⟩,
  -- (a) Full extract – a bulk data extract of information from the Corporations Information Management System is available on a monthly basis in weekly increments.
  ⟨.statement, "", .yes, .no, "(a) Full extract – a bulk data extract of information from the Corporations Information Management System is available on a monthly basis in weekly increments.", [], (.fact "(a) Full extract – a bulk data extract of information from the Corporations Information Management System is available on a monthly basis in weekly increments."), .nonoperative, 303206⟩,
  -- The cost is $4800 per year or $100 per week.
  ⟨.statement, "", .yes, .no, "The cost is $4800 per year or $100 per week.", [], (.fact "The cost is $4800 per year or $100 per week."), .nonoperative, 303207⟩,
  -- Images are available on a monthly basis for an additional $1200 per year or $150 per month.
  ⟨.statement, "", .yes, .no, "Images are available on a monthly basis for an additional $1200 per year or $150 per month.", [], (.fact "Images are available on a monthly basis for an additional $1200 per year or $150 per month."), .nonoperative, 303208⟩,
  -- (b) The Corporations Information Management System is available on the Internet at the Division’s website.
  ⟨.statement, "", .yes, .no, "(b) The Corporations Information Management System is available on the Internet at the Division’s website.", [], (.fact "(b) The Corporations Information Management System is available on the Internet at the Division’s website."), .nonoperative, 303209⟩,
  -- PART 2 - INCORPORATION
  ⟨.statement, "", .yes, .no, "PART 2 - INCORPORATION", [], (.fact "PART 2 - INCORPORATION"), .nonoperative, 303210⟩
]
def art17148 : Article := ⟨17148,"950 CMR 113.15",art17148p0⟩

-- 950 CMR 113.16 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17149p0 : Array Rule := #[
  -- (1) The existence of a corporation begins when its articles of organization become effective.
  ⟨.statement, "", .yes, .no, "(1) The existence of a corporation begins when its articles of organization become effective.", [], (.fact "(1) The existence of a corporation begins when its articles of organization become effective."), .nonoperative, 303211⟩,
  -- (2) The articles of organization consist of a form supplied by the Division or a document formatted in the same manner as the Division form which when filed with the Division with the proper fee becomes evidence of incorporation.
  ⟨.statement, "", .yes, .no, "(2) The articles of organization consist of a form supplied by the Division or a document formatted in the same manner as the Division form which when filed with the Division with the proper fee becomes evidence of incorporation.", [], (.fact "(2) The articles of organization consist of a form supplied by the Division or a document formatted in the same manner as the Division form which when filed with the Division with the proper fee becomes evidence of incorporation."), .nonoperative, 303212⟩,
  -- (3) The articles of organization must contain the following eight articles:
  ⟨.duty, "The articles of organization", .yes, .no, "contain the following eight articles", [], (.fact "contain the following eight articles"), .review, 303213⟩,
  -- (a) Article 1 - Corporate Name. The articles of organization must set forth the exact name of the corporation.
  ⟨.duty, "Article 1 - Corporate Name. The articles of organization", .yes, .no, "set forth the exact name of the corporation", [], (.fact "set forth the exact name of the corporation"), .review, 303214⟩,
  -- The name must include the word “corporation”, “incorporated”, “company” or “limited” or an abbreviation thereof, or words or abbreviations of like import in another language.
  ⟨.duty, "The name", .yes, .no, "include the word “corporation”, “incorporated”, “company” or “limited” or an abbreviation thereof, or words or abbreviations of like import in another language", [], (.fact "include the word “corporation”, “incorporated”, “company” or “limited” or an abbreviation thereof, or words or abbreviations of like import in another language"), .review, 303215⟩,
  -- The name need not be in English if it is written in English letters or Arabic or Roman numerals.
  ⟨.statement, "", .yes, .no, "The name need not be in English if it is written in English letters or Arabic or Roman numerals.", [], (.fact "The name need not be in English if it is written in English letters or Arabic or Roman numerals."), .nonoperative, 303216⟩,
  -- It cannot contain language implying that it is organized for a purpose other than permitted by M.G.L. c. 156D or its articles of organization.
  ⟨.ban, "It", .yes, (.fact "other than permitted by M.G.L. c. 156D or its articles of organization"), "contain language implying that it is organized for a purpose", [], (.fact "contain language implying that it is organized for a purpose"), .review, 303217⟩,
  -- The name cannot be the same as the name of another corporate or other entity lawfully conducting business in the commonwealth or so similar to the name of such a corporation or other entity as to be likely to be mistaken therefore, or a name reserved under M.G.L. c. 156D, § 4.02, or on or after September 1, 2004, a trademark or servicemark registered with the Division, except with the written consent of the other entity or a certified copy of the final judgment of a court of competent jurisdiction establishing the applicant’s right to use the name in the commonwealth.
  ⟨.construction, "The name", .yes, (.fact "except with the written consent of the other entity or a certified copy of the final judgment of a court of competent jurisdiction establishing the applicant’s right to use the name in the commonwealth"), "be the same as the name of another corporate or other entity lawfully conducting business in the commonwealth or so similar to the name of such a corporation or other entity as to be likely to be mistaken therefore, or a name reserved under M.G.L. c. 156D, § 4.02, or on or after September 1, 2004, a trademark or servicemark registered with the Division", [], (.fact "be the same as the name of another corporate or other entity lawfully conducting business in the commonwealth or so similar to the name of such a corporation or other entity as to be likely to be mistaken therefore, or a name reserved under M.G.L. c. 156D, § 4.02, or on or after September 1, 2004, a trademark or servicemark registered with the Division"), .review, 303218⟩,
  -- A corporation may use the name of another entity without written consent if the corporation has merged with the other entity and the articles of merger are filed with the Division.
  ⟨.permission, "A corporation", (.fact "if the corporation has merged with the other entity and the articles of merger are filed with the Division"), .no, "use the name of another entity without written consent", [], (.fact "use the name of another entity without written consent"), .review, 303219⟩,
  -- A corporation may also use the name of an entity if it has been formed by the reorganization of the other entity or has acquired all or substantially all of the assets, including the name and marks of the other entity and provides the Division documentation to that effect.
  ⟨.permission, "A corporation", (.fact "if it has been formed by the reorganization of the other entity or has acquired all or substantially all of the assets, including the name and marks of the other entity and provides the Division documentation to that effect"), .no, "also use the name of an entity", [], (.fact "also use the name of an entity"), .review, 303220⟩,
  -- (b) Article II – Purpose. Unless the articles of organization otherwise provide, all corporations formed pursuant to M.G.L. c. 156D have the purpose of engaging in any lawful business.
  ⟨.purpose, "Article II – Purpose. all corporations formed pursuant to M.G.L. c. 156D have the", .yes, (.fact "Unless the articles of organization otherwise provide"), "engaging in any lawful business", [], (.fact "engaging in any lawful business"), .review, 303221⟩,
  -- There is no requirement to specify a particular purpose;
  ⟨.statement, "", .yes, .no, "There is no requirement to specify a particular purpose;", [], (.fact "There is no requirement to specify a particular purpose;"), .nonoperative, 303222⟩,
  -- if the incorporators wish to limit the purpose of the corporation, a more limited purpose may be specified.
  ⟨.permission, "a more limited purpose", (.fact "if the incorporators wish to limit the purpose of the corporation"), .no, "be specified", [], (.fact "be specified"), .review, 303223⟩,
  -- (c) Article III – Authorized Shares.
  ⟨.statement, "", .yes, .no, "(c) Article III – Authorized Shares.", [], (.fact "(c) Article III – Authorized Shares."), .nonoperative, 303224⟩,
  -- State the total number of shares the corporation is authorized to issue.
  ⟨.permission, "State the total number of shares the corporation", .yes, .no, "issue", [], (.fact "issue"), .review, 303225⟩,
  -- All corporations must authorize stock.
  ⟨.duty, "All corporations", .yes, .no, "authorize stock", [], (.fact "authorize stock"), .draft, 303226⟩,
  -- If only one class of stock is authorized, it is not necessary to specify any particular designation.
  ⟨.statement, "", .yes, .no, "If only one class of stock is authorized, it is not necessary to specify any particular designation.", [], (.fact "If only one class of stock is authorized, it is not necessary to specify any particular designation."), .nonoperative, 303227⟩,
  -- M.G.L. c. 156D eliminates the concept of par value.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 156D eliminates the concept of par value.", [], (.fact "M.G.L. c. 156D eliminates the concept of par value."), .nonoperative, 303228⟩,
  -- However, a corporation may specify a par value in Article III.
  ⟨.permission, "However, a corporation", .yes, .no, "specify a par value in Article III", [], (.fact "specify a par value in Article III"), .draft, 303229⟩,
  -- A reference to par value shall not by itself be deemed to be a specification of the minimum amount for which shares can be issued.
  ⟨.ban, "A reference to par value", .yes, .no, "by itself be deemed to be a specification of the minimum amount for which shares can be issued", [], (.fact "by itself be deemed to be a specification of the minimum amount for which shares can be issued"), .draft, 303230⟩,
  -- In order to establish a minimum amount at which the shares can be issued, that amount must be stated explicitly in Article IV.
  ⟨.duty, "In order to establish a minimum amount at", (.fact "which the shares can be issued, that amount"), .no, "be stated explicitly in Article IV", [], (.fact "be stated explicitly in Article IV"), .review, 303231⟩,
  -- If the corporation authorizes more than one class of stock, it must specify a distinguishing designation for each class.
  ⟨.duty, "it", (.fact "If the corporation authorizes more than one class of stock"), .no, "specify a distinguishing designation for each class", [], (.fact "specify a distinguishing designation for each class"), .review, 303232⟩,
  -- (d) Article IV – Preferences, Limitations and Rights of Any Class or Series.
  ⟨.statement, "", .yes, .no, "(d) Article IV – Preferences, Limitations and Rights of Any Class or Series.", [], (.fact "(d) Article IV – Preferences, Limitations and Rights of Any Class or Series."), .nonoperative, 303233⟩,
  -- Prior to the issuance of shares of any class or series, the articles of organization must set forth the preferences, limitations and relative rights of that class or series.
  ⟨.duty, "Prior to the issuance of shares of any class or series, the articles of organization", .yes, .no, "set forth the preferences, limitations and relative rights of that class or series", [], (.fact "set forth the preferences, limitations and relative rights of that class or series"), .review, 303234⟩
]
def art17149p1 : Array Rule := #[
  -- The articles may also limit the type or specify the minimum amount of consideration for which shares of any class or series may be issued.
  ⟨.permission, "The articles", .yes, .no, "also limit the type or specify the minimum amount of consideration for which shares of any class or series may be issued", [], (.fact "also limit the type or specify the minimum amount of consideration for which shares of any class or series may be issued"), .review, 303235⟩,
  -- If more than one class or series of shares are authorized, this Article must set forth the preferences, limitations and relative rights of each class or series, and if desired, the required type and minimum amount of consideration to be received.
  ⟨.duty, "this Article", (.both (.fact "If more than one class or series of shares are authorized") (.fact "if desired, the required type and minimum amount of consideration to be received")), .no, "set forth the preferences, limitations and relative rights of each class or series, and", [], (.fact "set forth the preferences, limitations and relative rights of each class or series, and"), .review, 303236⟩,
  -- (e) Article V – Restrictions on Transfer.
  ⟨.statement, "", .yes, .no, "(e) Article V – Restrictions on Transfer.", [], (.fact "(e) Article V – Restrictions on Transfer."), .nonoperative, 303237⟩,
  -- State the restrictions, if any, imposed by the articles of organization upon the transfer of shares of stock.
  ⟨.statement, "", .yes, .no, "State the restrictions, if any, imposed by the articles of organization upon the transfer of shares of stock.", [], (.fact "State the restrictions, if any, imposed by the articles of organization upon the transfer of shares of stock."), .nonoperative, 303238⟩,
  -- Restrictions on transfer may also be set forth in the by-laws or in an agreement.
  ⟨.permission, "Restrictions on transfer", .yes, .no, "also be set forth in the by-laws or in an agreement", [], (.fact "also be set forth in the by-laws or in an agreement"), .review, 303239⟩,
  -- If there are no restrictions on transfer imposed by the articles of organization, this section may be left blank or state “None”.
  ⟨.permission, "this section", (.fact "If there are no restrictions on transfer imposed by the articles of organization"), .no, "be left blank or state “None”", [], (.fact "be left blank or state “None”"), .review, 303240⟩,
  -- (f) Article VI – Other Lawful Provisions.
  ⟨.statement, "", .yes, .no, "(f) Article VI – Other Lawful Provisions.", [], (.fact "(f) Article VI – Other Lawful Provisions."), .nonoperative, 303241⟩,
  -- Specify any provisions not inconsistent with law that the incorporators desire to include in the articles of organization.
  ⟨.inclusion, "Specify any provisions not inconsistent with law", (.fact "that the incorporators desire to"), .no, "in the articles of organization", [], (.fact "in the articles of organization"), .review, 303242⟩,
  -- If there are no such provisions, this article may be left blank or state “None”.
  ⟨.permission, "this article", (.fact "If there are no such provisions"), .no, "be left blank or state “None”", [], (.fact "be left blank or state “None”"), .review, 303243⟩,
  -- (g) Article VII – Effective Date. Unless otherwise provided in the articles of organization, the effective date of organization of the corporation is the date and the time the articles were received for filing unless the articles are rejected within the time prescribed by law and 950 CMR 113.00.
  ⟨.statement, "", .yes, .no, "(g) Article VII – Effective Date. Unless otherwise provided in the articles of organization, the effective date of organization of the corporation is the date and the time the articles were received for filing unless the articles are rejected within the time prescribed by law and 950 CMR 113.00.", [], (.fact "(g) Article VII – Effective Date. Unless otherwise provided in the articles of organization, the effective date of organization of the corporation is the date and the time the articles were received for filing unless the articles are rejected within the time prescribed by law and 950 CMR 113.00."), .nonoperative, 303244⟩,
  -- If a later date or time is desired, specify such date and/or time, which may th not be later than the 90 day after the day the articles are received for filing.
  ⟨.permission, "specify such date and/or time", (.both (.fact "If a later date or time is desired") (.fact "which")), .no, "th not be later than the 90 day after the day the articles are received for filing", [], (.fact "th not be later than the 90 day after the day the articles are received for filing"), .review, 303245⟩,
  -- If a delayed effective date but no time is specified, the articles of organization will be effective at the close of business on that date.
  ⟨.procedure, "the articles of organization", (.fact "If a delayed effective date but no time is specified"), .no, "be effective at the close of business on that date", [], (.fact "be effective at the close of business on that date"), .review, 303246⟩,
  -- (h) Article VIII – Supplemental Information.
  ⟨.statement, "", .yes, .no, "(h) Article VIII – Supplemental Information.", [], (.fact "(h) Article VIII – Supplemental Information."), .nonoperative, 303247⟩,
  -- The articles of organization must include the following supplemental information in the order provided in 950 CMR 113.16(3)(h)1. through 7.: 1. the street address of the initial registered office of the corporation in the commonwealth, a post office box is not a sufficient address.
  ⟨.duty, "The articles of organization", .yes, .no, "include the following supplemental information in the order provided in 950 CMR 113.16(3)(h)1. through 7.: 1. the street address of the initial registered office of the corporation in the commonwealth, a post office box is not a sufficient address", [], (.fact "include the following supplemental information in the order provided in 950 CMR 113.16(3)(h)1. through 7.: 1. the street address of the initial registered office of the corporation in the commonwealth, a post office box is not a sufficient address"), .review, 303248⟩,
  -- 2. the name of its initial registered agent at its registered office.
  ⟨.statement, "", .yes, .no, "2. the name of its initial registered agent at its registered office.", [], (.fact "2. the name of its initial registered agent at its registered office."), .nonoperative, 303249⟩,
  -- All corporations must have a registered agent.
  ⟨.duty, "All corporations", .yes, .no, "have a registered agent", [], (.fact "have a registered agent"), .draft, 303250⟩,
  -- The agent may be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law and whose business address is also the registered office of the corporation;
  ⟨.permission, "The agent", .yes, .no, "be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law and whose business address is also the registered office of the corporation", [], (.fact "be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law and whose business address is also the registered office of the corporation"), .review, 303251⟩,
  -- 3. the names and addresses of the individuals who will serve as the initial president, treasurer, secretary and directors of the corporation.
  ⟨.procedure, "3. the names and addresses of the individuals", (.fact "who"), .no, "serve as the initial president, treasurer, secretary and directors of the corporation", [], (.fact "serve as the initial president, treasurer, secretary and directors of the corporation"), .review, 303252⟩,
  -- An individual may simultaneously hold more than one office in the corporation and may, in fact, hold all offices.
  ⟨.permission, "An individual", .yes, .no, "simultaneously hold more than one office in the corporation and may, in fact, hold all offices", [], (.fact "simultaneously hold more than one office in the corporation and may, in fact, hold all offices"), .review, 303253⟩,
  -- The corporation may have other officers if appointed by the board of directors or described in its bylaws.
  ⟨.permission, "The corporation", (.fact "if appointed by the board of directors or described in its bylaws"), .no, "have other officers", [], (.fact "have other officers"), .review, 303254⟩,
  -- Such officers need not be specified in the articles of organization.
  ⟨.statement, "", .yes, .no, "Such officers need not be specified in the articles of organization.", [], (.fact "Such officers need not be specified in the articles of organization."), .nonoperative, 303255⟩,
  -- A corporation must have at least three directors if it has three or more shareholders, provided that if permitted by its articles of organization it may have as few as a single director regardless of the number of its shareholders.
  ⟨.duty, "A corporation", (.fact "if it has three or more shareholders, provided that if permitted by its articles of organization it may have as few as a single director regardless of the number of its shareholders"), .no, "have at least three directors", [], (.fact "have at least three directors"), .review, 303256⟩,
  -- If the corporation has eliminated the board of directors in the manner provided in M.G.L. c. 156D, § 7.32, the articles of organization must specify the persons who will exercise the powers of the directors;
  ⟨.duty, "§ 7.32, the articles of organization", (.fact "If the corporation has eliminated the board of directors in the manner provided in M.G.L. c. 156D"), .no, "specify the persons who will exercise the powers of the directors", [], (.fact "specify the persons who will exercise the powers of the directors"), .review, 303257⟩,
  -- The address of the officers or directors may be either a home or business street address.
  ⟨.permission, "The address of the officers or directors", .yes, .no, "be either a home or business street address", [], (.fact "be either a home or business street address"), .review, 303258⟩
]
def art17149p2 : Array Rule := #[
  -- A post office box is not a sufficient address.
  ⟨.statement, "", .yes, .no, "A post office box is not a sufficient address.", [], (.fact "A post office box is not a sufficient address."), .nonoperative, 303259⟩,
  -- An address need not be specified if the business address of the officers and directors is the same as the principal office location;
  ⟨.statement, "", .yes, .no, "An address need not be specified if the business address of the officers and directors is the same as the principal office location;", [], (.fact "An address need not be specified if the business address of the officers and directors is the same as the principal office location;"), .nonoperative, 303260⟩,
  -- 4. the fiscal year end of the corporation;
  ⟨.statement, "", .yes, .no, "4. the fiscal year end of the corporation;", [], (.fact "4. the fiscal year end of the corporation;"), .nonoperative, 303261⟩,
  -- 5. a brief description of the type of business in which the corporation intends to engage;
  ⟨.statement, "", .yes, .no, "5. a brief description of the type of business in which the corporation intends to engage;", [], (.fact "5. a brief description of the type of business in which the corporation intends to engage;"), .nonoperative, 303262⟩,
  -- 6. the street address of the corporation’s principal office;
  ⟨.statement, "", .yes, .no, "6. the street address of the corporation’s principal office;", [], (.fact "6. the street address of the corporation’s principal office;"), .nonoperative, 303263⟩,
  -- and 7. the street address where the records of the corporation required to be kept in the commonwealth by M.G.L. c. 156D, § 16.01 are located.
  ⟨.statement, "", .yes, .no, "and 7. the street address where the records of the corporation required to be kept in the commonwealth by M.G.L. c. 156D, § 16.01 are located.", [], (.fact "and 7. the street address where the records of the corporation required to be kept in the commonwealth by M.G.L. c. 156D, § 16.01 are located."), .nonoperative, 303264⟩,
  -- The information in Article VIII is not considered a permanent part of the articles.
  ⟨.statement, "", .yes, .no, "The information in Article VIII is not considered a permanent part of the articles.", [], (.fact "The information in Article VIII is not considered a permanent part of the articles."), .nonoperative, 303265⟩,
  -- PART 3 - SUPPLEMENTAL INFORMATION IN THE ARTICLES OF ORGANIZATION
  ⟨.statement, "", .yes, .no, "PART 3 - SUPPLEMENTAL INFORMATION IN THE ARTICLES OF ORGANIZATION", [], (.fact "PART 3 - SUPPLEMENTAL INFORMATION IN THE ARTICLES OF ORGANIZATION"), .nonoperative, 303266⟩
]
def art17149 : Article := ⟨17149,"950 CMR 113.16",(art17149p0 ++ (art17149p1 ++ art17149p2))⟩

-- 950 CMR 113.17 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17150p0 : Array Rule := #[
  -- (1) Supplemental information may be changed by filing a statement of such change with the Division or by noting such change on an annual report that is filed electronically.
  ⟨.permission, "Supplemental information", .yes, .no, "be changed by filing a statement of such change with the Division or by noting such change on an annual report that is filed electronically", [], (.fact "be changed by filing a statement of such change with the Division or by noting such change on an annual report that is filed electronically"), .review, 303267⟩,
  -- If the annual report is filed electronically, the following supplemental information may be changed: the names and business addresses of the directors and officers;
  ⟨.permission, "the following supplemental information", (.fact "If the annual report is filed electronically"), .no, "be changed: the names and business addresses of the directors and officers", [], (.fact "be changed: the names and business addresses of the directors and officers"), .review, 303268⟩,
  -- street address of the corporation’s principal office;
  ⟨.statement, "", .yes, .no, "street address of the corporation’s principal office;", [], (.fact "street address of the corporation’s principal office;"), .nonoperative, 303269⟩,
  -- the description of the type of business in which the corporation engages;
  ⟨.statement, "", .yes, .no, "the description of the type of business in which the corporation engages;", [], (.fact "the description of the type of business in which the corporation engages;"), .nonoperative, 303270⟩,
  -- and the street address where the records of the corporation are required to be kept in the commonwealth.
  ⟨.duty, "and the street address", (.fact "where the records of the corporation"), .no, "be kept in the commonwealth", [], (.fact "be kept in the commonwealth"), .review, 303271⟩,
  -- (2) A statement of change consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) A statement of change consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) A statement of change consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303272⟩,
  -- A statement of supplemental change shall set forth:
  ⟨.duty, "A statement of supplemental change", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303273⟩,
  -- (a) the name of the corporation; (b) the street address of the corporation’s registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of the corporation’s registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of the corporation’s registered office;"), .nonoperative, 303274⟩,
  -- and (c) the change to the supplemental information.
  ⟨.statement, "", .yes, .no, "and (c) the change to the supplemental information.", [], (.fact "and (c) the change to the supplemental information."), .nonoperative, 303275⟩,
  -- (3) If a corporation fails or refuses to file a statement of change of supplemental information within 30 days following a change in officers or directors of the corporation, any director or officer involved in such change or the personal representative of any deceased director or officer so involved, may evidence such change by filing a certificate of change or resignation with the Division signed under the penalties of perjury including a statement that a copy of the certificate has been delivered to the corporation or has been mailed to the principal office of the corporation postage prepaid.
  ⟨.permission, "any director or officer involved in such change or the personal representative of any deceased director or officer so involved", (.fact "If a corporation fails or refuses to file a statement of change of supplemental information within 30 days following a change in officers or directors of the corporation"), .no, "evidence such change by filing a certificate of change or resignation with the Division signed under the penalties of perjury including a statement that a copy of the certificate has been delivered to the corporation or has been mailed to the principal office of the corporation postage prepaid", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "evidence such change by filing a certificate of change or resignation with the Division signed under the penalties of perjury including a statement that a copy of the certificate has been delivered to the corporation or has been mailed to the principal office of the corporation postage prepaid"), .review, 303276⟩,
  -- A certificate of change or resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "A certificate of change or resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "A certificate of change or resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303277⟩,
  -- A certificate of change or resignation filed by a director, officer or personal representative pursuant to 950 CMR 113.17(3) shall set forth:
  ⟨.duty, "A certificate of change or resignation filed by a director, officer or personal representative pursuant to 950 CMR 113.17(3)", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303278⟩,
  -- (a) the name of the corporation; (b) the street address of the corporation’s registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of the corporation’s registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of the corporation’s registered office;"), .nonoperative, 303279⟩,
  -- (c) a statement that the corporation has failed, or refused to, file a statement of change in officers and directors within 30 days following a change in directors or officers;
  ⟨.statement, "", .yes, .no, "(c) a statement that the corporation has failed, or refused to, file a statement of change in officers and directors within 30 days following a change in directors or officers;", [], (.fact "(c) a statement that the corporation has failed, or refused to, file a statement of change in officers and directors within 30 days following a change in directors or officers;"), .nonoperative, 303280⟩,
  -- (d) the change in the officers and directors;
  ⟨.statement, "", .yes, .no, "(d) the change in the officers and directors;", [], (.fact "(d) the change in the officers and directors;"), .nonoperative, 303281⟩,
  -- The certificate must be signed by a director or officer involved in the change or the personal representative of any deceased director or officer.
  ⟨.duty, "The certificate", .yes, .no, "be signed by a director or officer involved in the change or the personal representative of any deceased director or officer", [], (.fact "be signed by a director or officer involved in the change or the personal representative of any deceased director or officer"), .review, 303282⟩,
  -- PART 4 - CORPORATE NAME
  ⟨.statement, "", .yes, .no, "PART 4 - CORPORATE NAME", [], (.fact "PART 4 - CORPORATE NAME"), .nonoperative, 303283⟩
]
def art17150 : Article := ⟨17150,"950 CMR 113.17",art17150p0⟩

-- 950 CMR 113.18 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17151p0 : Array Rule := #[
  -- The exclusive use of a name may be reserved with the Division for a period of 60 days.
  ⟨.permission, "The exclusive use of a name", .yes, .no, "be reserved with the Division for a period of 60 days", [], (.fact "be reserved with the Division for a period of 60 days"), .review, 303284⟩,
  -- (1) The Division will approve the exclusive use of a name where the name is not the same or so similar that it is likely to be mistaken for:
  ⟨.procedure, "The Division", (.fact "where the name is not the same or so similar that it is likely to be mistaken for"), .no, "approve the exclusive use of a name", [], (.fact "approve the exclusive use of a name"), .review, 303285⟩,
  -- (a) the corporate name or trade name of a corporation organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the corporate name or trade name of a corporation organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;", [], (.fact "(a) the corporate name or trade name of a corporation organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;"), .nonoperative, 303286⟩,
  -- (b) a corporate name under reservation;
  ⟨.statement, "", .yes, .no, "(b) a corporate name under reservation;", [], (.fact "(b) a corporate name under reservation;"), .nonoperative, 303287⟩,
  -- (c) the fictitious name adopted by a foreign corporation or other entity authorized to transact business or otherwise lawfully conducting business in the commonwealth because its real or trade name is unavailable;
  ⟨.statement, "", .yes, .no, "(c) the fictitious name adopted by a foreign corporation or other entity authorized to transact business or otherwise lawfully conducting business in the commonwealth because its real or trade name is unavailable;", [], (.fact "(c) the fictitious name adopted by a foreign corporation or other entity authorized to transact business or otherwise lawfully conducting business in the commonwealth because its real or trade name is unavailable;"), .nonoperative, 303288⟩,
  -- (d) the corporate name or trade name of a not-for-profit corporation organized, authorized to conduct its activities or otherwise lawfully conducting activities in the commonwealth;
  ⟨.statement, "", .yes, .no, "(d) the corporate name or trade name of a not-for-profit corporation organized, authorized to conduct its activities or otherwise lawfully conducting activities in the commonwealth;", [], (.fact "(d) the corporate name or trade name of a not-for-profit corporation organized, authorized to conduct its activities or otherwise lawfully conducting activities in the commonwealth;"), .nonoperative, 303289⟩,
  -- (e) the name or trade name of a partnership, business trust or other entity organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;
  ⟨.statement, "", .yes, .no, "(e) the name or trade name of a partnership, business trust or other entity organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;", [], (.fact "(e) the name or trade name of a partnership, business trust or other entity organized, authorized to transact business or otherwise lawfully conducting business in the commonwealth;"), .nonoperative, 303290⟩,
  -- or (f) on or after September 1, 2004, a trademark or servicemark registered with the Division under M.G.L. c. 110B or M.G.L. c. 110H.
  ⟨.statement, "", .yes, .no, "or (f) on or after September 1, 2004, a trademark or servicemark registered with the Division under M.G.L. c. 110B or M.G.L. c. 110H.", [], (.fact "or (f) on or after September 1, 2004, a trademark or servicemark registered with the Division under M.G.L. c. 110B or M.G.L. c. 110H."), .nonoperative, 303291⟩,
  -- (2) Prior to submitting an application for reservation, the applicant shall determine that the name is available for use in the commonwealth.
  ⟨.duty, "Prior to submitting an application for reservation, the applicant", .yes, .no, "determine that the name is available for use in the commonwealth", [], (.fact "determine that the name is available for use in the commonwealth"), .draft, 303292⟩,
  -- The Division records may be searched on the Division’s website or by telephone at (617)727-9640.
  ⟨.permission, "The Division records", .yes, .no, "be searched on the Division’s website or by telephone at (617)727-9640", [], (.fact "be searched on the Division’s website or by telephone at (617)727-9640"), .review, 303293⟩,
  -- A name checked by telephone is preliminary and should not be relied upon.
  ⟨.procedure, "A name checked by telephone is preliminary and", (.fact "upon"), .no, "be relied", [], (.fact "be relied"), .review, 303294⟩,
  -- A name may not be reserved by telephone.
  ⟨.ban, "A name", .yes, .no, "be reserved by telephone", [], (.fact "be reserved by telephone"), .review, 303295⟩,
  -- (3) The application shall set forth the name and address of the applicant and the name to be reserved, and be accompanied by the appropriate fee.
  ⟨.duty, "The application", .yes, .no, "set forth the name and address of the applicant and the name to be reserved, and be accompanied by the appropriate fee", [], (.fact "set forth the name and address of the applicant and the name to be reserved, and be accompanied by the appropriate fee"), .review, 303296⟩,
  -- Upon receipt of an application, the Division will check its records.
  ⟨.procedure, "the Division", (.fact "Upon receipt of an application"), .no, "check its records", [], (.fact "check its records"), .review, 303297⟩,
  -- If it finds that the name is available and the fee has been paid, it shall reserve the name for the applicant’s use for a period of 60 days.
  ⟨.duty, "it", (.fact "If it finds that the name is available and the fee has been paid"), .no, "reserve the name for the applicant’s use for a period of 60 days", [], (.fact "reserve the name for the applicant’s use for a period of 60 days"), .review, 303298⟩,
  -- The reservation may be extended by the Division for an additional 60 days upon payment of an additional fee.
  ⟨.permission, "The reservation", (.fact "upon payment of an additional fee"), .no, "be extended by the Division for an additional 60 days", [], (.fact "be extended by the Division for an additional 60 days"), .review, 303299⟩,
  -- If the reserving party wishes to reserve the name for a third or subsequent time, one business day must lapse between the expiration of the reservation and the beginning of the next reservation period.
  ⟨.duty, "one business day", (.fact "If the reserving party wishes to reserve the name for a third or subsequent time"), .no, "lapse between the expiration of the reservation and the beginning of the next reservation period", [], (.fact "lapse between the expiration of the reservation and the beginning of the next reservation period"), .review, 303300⟩,
  -- If the reserving party files articles of organization or amendment during the reservation period, he must submit the name reservation receipt to the clerk at the time the articles of organization or amendment are presented.
  ⟨.duty, "he", (.fact "If the reserving party files articles of organization or amendment during the reservation period"), .no, "submit the name reservation receipt to the clerk at the time the articles of organization or amendment are presented", [], (.fact "submit the name reservation receipt to the clerk at the time the articles of organization or amendment are presented"), .review, 303301⟩
]
def art17151 : Article := ⟨17151,"950 CMR 113.18",art17151p0⟩

-- 950 CMR 113.19 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17152p0 : Array Rule := #[
  -- Any person who is registered, qualified or otherwise carrying on business in the commonwealth at the time or who has a name under reservation may protest to the Division that the name assumed by a corporation is the same as or so similar that it is likely to be mistaken for the name of such person.
  ⟨.permission, "Any person", (.fact "who is registered, qualified or otherwise carrying on business in the commonwealth at the time or who has a name under reservation"), .no, "protest to the Division that the name assumed by a corporation is the same as or so similar that it is likely to be mistaken for the name of such person", [], (.fact "protest to the Division that the name assumed by a corporation is the same as or so similar that it is likely to be mistaken for the name of such person"), .review, 303302⟩,
  -- The protest must be in writing and must be received by the Division within 90 days after the articles of organization or articles of amendment affecting a change in the name of a corporation have been filed with the Division.
  ⟨.duty, "The protest", .yes, .no, "be in writing and must be received by the Division within 90 days after the articles of organization or articles of amendment affecting a change in the name of a corporation have been filed with the Division", [⟨"within 90 days",.le,90,1,"day"⟩], (.both (.fact "be in writing") (.fact "be received by the Division within 90 days after the articles of organization or articles of amendment affecting a change in the name of a corporation have been filed with the Division")), .review, 303303⟩,
  -- The regulations governing the hearing procedures followed by the Division are located in 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division.
  ⟨.statement, "", .yes, .no, "The regulations governing the hearing procedures followed by the Division are located in 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division.", [], (.fact "The regulations governing the hearing procedures followed by the Division are located in 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division."), .nonoperative, 303304⟩,
  -- PART 5 - OFFICE AND AGENT
  ⟨.statement, "", .yes, .no, "PART 5 - OFFICE AND AGENT", [], (.fact "PART 5 - OFFICE AND AGENT"), .nonoperative, 303305⟩
]
def art17152 : Article := ⟨17152,"950 CMR 113.19",art17152p0⟩

-- 950 CMR 113.20 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17153p0 : Array Rule := #[
  -- (1) Each domestic corporation and each foreign corporation authorized to transact business in the commonwealth must continuously maintain a registered office in the commonwealth and a registered agent at that office.
  ⟨.duty, "Each domestic corporation and each foreign corporation authorized to transact business in the commonwealth", .yes, .no, "continuously maintain a registered office in the commonwealth and a registered agent at that office", [], (.fact "continuously maintain a registered office in the commonwealth and a registered agent at that office"), .review, 303306⟩,
  -- (2) The registered office must be a street address.
  ⟨.construction, "The registered office", .yes, .no, "be a street address", [], (.fact "be a street address"), .review, 303307⟩,
  -- A post office box address is not sufficient.
  ⟨.statement, "", .yes, .no, "A post office box address is not sufficient.", [], (.fact "A post office box address is not sufficient."), .nonoperative, 303308⟩,
  -- The registered office may, but need not be, the corporation’s principal office or its place of business.
  ⟨.permission, "The registered office", .yes, .no, "but need not be, the corporation’s principal office or its place of business", [], (.fact "but need not be, the corporation’s principal office or its place of business"), .review, 303309⟩,
  -- (3) The registered agent may be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law.
  ⟨.permission, "The registered agent", .yes, .no, "be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law", [], (.fact "be an individual, a domestic corporation, a domestic not-for-profit corporation, a foreign corporation qualified to do business in the commonwealth, or other entity authorized by law"), .review, 303310⟩,
  -- (4) A domestic corporation that has not previously appointed a registered agent shall file an appointment of registered agent and registered office with the Division.
  ⟨.duty, "A domestic corporation", (.fact "that has not previously appointed a registered agent"), .no, "file an appointment of registered agent and registered office with the Division", [], (.fact "file an appointment of registered agent and registered office with the Division"), .review, 303311⟩,
  -- (5) The appointment of registered agent/registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(5) The appointment of registered agent/registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(5) The appointment of registered agent/registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303312⟩,
  -- Such appointment shall set forth:
  ⟨.duty, "Such appointment", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303313⟩,
  -- (a) the name of the corporation; (b) the street address of its registered office in the commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of its registered office in the commonwealth;", [], (.fact "(a) the name of the corporation; (b) the street address of its registered office in the commonwealth;"), .nonoperative, 303314⟩,
  -- (c) the name of the registered agent at that office;
  ⟨.statement, "", .yes, .no, "(c) the name of the registered agent at that office;", [], (.fact "(c) the name of the registered agent at that office;"), .nonoperative, 303315⟩,
  -- and (d) the written consent of the registered agent to the appointment.
  ⟨.statement, "", .yes, .no, "and (d) the written consent of the registered agent to the appointment.", [], (.fact "and (d) the written consent of the registered agent to the appointment."), .nonoperative, 303316⟩
]
def art17153 : Article := ⟨17153,"950 CMR 113.20",art17153p0⟩

-- 950 CMR 113.21 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17154p0 : Array Rule := #[
  -- (1) A domestic corporation or an authorized foreign corporation may change its registered office or registered agent by filing a statement of change of registered office/registered agent.
  ⟨.permission, "A domestic corporation or an authorized foreign corporation", .yes, .no, "change its registered office or registered agent by filing a statement of change of registered office/registered agent", [], (.fact "change its registered office or registered agent by filing a statement of change of registered office/registered agent"), .review, 303317⟩,
  -- (2) The statement of change of registered office/registered agent consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The statement of change of registered office/registered agent consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The statement of change of registered office/registered agent consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303318⟩,
  -- Such change statement shall set forth:
  ⟨.duty, "Such change statement", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303319⟩,
  -- (a) the name of the corporation; (b) the street address of its current registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of its current registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of its current registered office;"), .nonoperative, 303320⟩,
  -- (c) the street address of the new registered office if the current registered office is to be changed;
  ⟨.statement, "", .yes, .no, "(c) the street address of the new registered office if the current registered office is to be changed;", [], (.fact "(c) the street address of the new registered office if the current registered office is to be changed;"), .nonoperative, 303321⟩,
  -- and (d) the name of the current registered agent;
  ⟨.statement, "", .yes, .no, "and (d) the name of the current registered agent;", [], (.fact "and (d) the name of the current registered agent;"), .nonoperative, 303322⟩,
  -- (e) the name of the new registered agent if the current registered agent is to be changed;
  ⟨.statement, "", .yes, .no, "(e) the name of the new registered agent if the current registered agent is to be changed;", [], (.fact "(e) the name of the new registered agent if the current registered agent is to be changed;"), .nonoperative, 303323⟩,
  -- and (f) a statement that after the changes are made, the street address of its registered office and the business address of its registered agent will be identical.
  ⟨.procedure, "and (f) a statement", (.fact "that after the changes are made, the street address of its registered office and the business address of its registered agent"), .no, "be identical", [], (.fact "be identical"), .review, 303324⟩,
  -- (3) If the statement sets forth the name of a new registered agent, the agent must consent in writing to the appointment.
  ⟨.duty, "the agent", (.fact "If the statement sets forth the name of a new registered agent"), .no, "consent in writing to the appointment", [], (.fact "consent in writing to the appointment"), .draft, 303325⟩
]
def art17154 : Article := ⟨17154,"950 CMR 113.21",art17154p0⟩

-- 950 CMR 113.22 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17155p0 : Array Rule := #[
  -- (1) A registered agent may change the street address of the registered office for any corporation for which he is a registered agent by filing a statement of change of registered office.
  ⟨.permission, "A registered agent", .yes, .no, "change the street address of the registered office for any corporation for which he is a registered agent by filing a statement of change of registered office", [], (.fact "change the street address of the registered office for any corporation for which he is a registered agent by filing a statement of change of registered office"), .draft, 303326⟩,
  -- (2) The statement of change of registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The statement of change of registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The statement of change of registered office consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303327⟩,
  -- The statement of change shall set forth:
  ⟨.duty, "The statement of change", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303328⟩,
  -- (a) the name of the registered agent;
  ⟨.statement, "", .yes, .no, "(a) the name of the registered agent;", [], (.fact "(a) the name of the registered agent;"), .nonoperative, 303329⟩,
  -- (b) the name of each corporation whose street address is to be changed;
  ⟨.statement, "", .yes, .no, "(b) the name of each corporation whose street address is to be changed;", [], (.fact "(b) the name of each corporation whose street address is to be changed;"), .nonoperative, 303330⟩,
  -- (c) the street addresses of each corporation’s current registered office;
  ⟨.statement, "", .yes, .no, "(c) the street addresses of each corporation’s current registered office;", [], (.fact "(c) the street addresses of each corporation’s current registered office;"), .nonoperative, 303331⟩,
  -- (d) the street address of each corporation’s new registered office;
  ⟨.statement, "", .yes, .no, "(d) the street address of each corporation’s new registered office;", [], (.fact "(d) the street address of each corporation’s new registered office;"), .nonoperative, 303332⟩,
  -- (e) a statement that after the change is made, the street address of its registered office and the business address of the registered agent will be identical;
  ⟨.procedure, "a statement", (.fact "that after the change is made, the street address of its registered office and the business address of the registered agent"), .no, "be identical", [], (.fact "be identical"), .review, 303333⟩,
  -- and (f) a statement that each corporation has been notified in writing of such change.
  ⟨.statement, "", .yes, .no, "and (f) a statement that each corporation has been notified in writing of such change.", [], (.fact "and (f) a statement that each corporation has been notified in writing of such change."), .nonoperative, 303334⟩,
  -- (3) The statement of change must be signed by the registered agent.
  ⟨.duty, "The statement of change", .yes, .no, "be signed by the registered agent", [], (.fact "be signed by the registered agent"), .review, 303335⟩,
  -- The signature may be an original or by facsimile.
  ⟨.permission, "The signature", .yes, .no, "be an original or by facsimile", [], (.fact "be an original or by facsimile"), .review, 303336⟩
]
def art17155 : Article := ⟨17155,"950 CMR 113.22",art17155p0⟩

-- 950 CMR 113.23 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17156p0 : Array Rule := #[
  -- (1) A registered agent may resign by filing a statement of resignation with the Division.
  ⟨.permission, "A registered agent", .yes, .no, "resign by filing a statement of resignation with the Division", [], (.fact "resign by filing a statement of resignation with the Division"), .draft, 303337⟩,
  -- (2) The statement of change of resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The statement of change of resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The statement of change of resignation consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303338⟩,
  -- The statement of resignation shall set forth:
  ⟨.duty, "The statement of resignation", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303339⟩,
  -- (a) the name of the registered agent;
  ⟨.statement, "", .yes, .no, "(a) the name of the registered agent;", [], (.fact "(a) the name of the registered agent;"), .nonoperative, 303340⟩,
  -- (b) the name of the corporation; (c) the street address of the corporation’s current registered office;
  ⟨.statement, "", .yes, .no, "(b) the name of the corporation; (c) the street address of the corporation’s current registered office;", [], (.fact "(b) the name of the corporation; (c) the street address of the corporation’s current registered office;"), .nonoperative, 303341⟩,
  -- (d) a statement that the registered agent has resigned;
  ⟨.statement, "", .yes, .no, "(d) a statement that the registered agent has resigned;", [], (.fact "(d) a statement that the registered agent has resigned;"), .nonoperative, 303342⟩,
  -- (e) a statement indicating whether the registered office address will be discontinued;
  ⟨.procedure, "a statement indicating whether the registered office address", .yes, .no, "be discontinued", [], (.fact "be discontinued"), .review, 303343⟩,
  -- and (f) a statement that a copy of the resignation has been furnished to the corporation.
  ⟨.statement, "", .yes, .no, "and (f) a statement that a copy of the resignation has been furnished to the corporation.", [], (.fact "and (f) a statement that a copy of the resignation has been furnished to the corporation."), .nonoperative, 303344⟩,
  -- (3) The resignation and, if applicable, the discontinuance of the registered office shall be st effective on the 31 day after the date on which the statement was filed.
  ⟨.duty, "The resignation and, the discontinuance of the registered office", (.fact "if applicable"), .no, "be st effective on the 31 day after the date on which the statement was filed", [], (.fact "be st effective on the 31 day after the date on which the statement was filed"), .review, 303345⟩,
  -- (4) The statement of resignation must be signed by the registered agent.
  ⟨.duty, "The statement of resignation", .yes, .no, "be signed by the registered agent", [], (.fact "be signed by the registered agent"), .review, 303346⟩,
  -- The signature may be original or by facsimile.
  ⟨.permission, "The signature", .yes, .no, "be original or by facsimile", [], (.fact "be original or by facsimile"), .review, 303347⟩,
  -- PART 9 – DOMESTICATION AND CONVERSION
  ⟨.statement, "", .yes, .no, "PART 9 – DOMESTICATION AND CONVERSION", [], (.fact "PART 9 – DOMESTICATION AND CONVERSION"), .nonoperative, 303348⟩
]
def art17156 : Article := ⟨17156,"950 CMR 113.23",art17156p0⟩

-- 950 CMR 113.24 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17157p0 : Array Rule := #[
  -- (1) A foreign business corporation may become a domestic business corporation by filing articles of domestication with the Division.
  ⟨.permission, "A foreign business corporation", .yes, .no, "become a domestic business corporation by filing articles of domestication with the Division", [], (.fact "become a domestic business corporation by filing articles of domestication with the Division"), .draft, 303349⟩,
  -- (2) The articles of domestication consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of domestication consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of domestication consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303350⟩,
  -- The articles of domestication shall set forth:
  ⟨.duty, "The articles of domestication", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303351⟩,
  -- (a) the current name of the corporation in the jurisdiction of organization;
  ⟨.statement, "", .yes, .no, "(a) the current name of the corporation in the jurisdiction of organization;", [], (.fact "(a) the current name of the corporation in the jurisdiction of organization;"), .nonoperative, 303352⟩,
  -- (b) a name that satisfies the requirements of M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth, or the corporation desires to change its name;
  ⟨.statement, "", .yes, .no, "(b) a name that satisfies the requirements of M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth, or the corporation desires to change its name;", [], (.fact "(b) a name that satisfies the requirements of M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth, or the corporation desires to change its name;"), .nonoperative, 303353⟩,
  -- (c) the jurisdiction of incorporation;
  ⟨.statement, "", .yes, .no, "(c) the jurisdiction of incorporation;", [], (.fact "(c) the jurisdiction of incorporation;"), .nonoperative, 303354⟩,
  -- (d) the date the corporation was incorporated in that jurisdiction;
  ⟨.statement, "", .yes, .no, "(d) the date the corporation was incorporated in that jurisdiction;", [], (.fact "(d) the date the corporation was incorporated in that jurisdiction;"), .nonoperative, 303355⟩,
  -- (e) whether the corporation was authorized to transact business in the commonwealth;
  ⟨.statement, "", .yes, .no, "(e) whether the corporation was authorized to transact business in the commonwealth;", [], (.fact "(e) whether the corporation was authorized to transact business in the commonwealth;"), .nonoperative, 303356⟩,
  -- (f) a statement that the domestication of the corporation in the commonwealth was duly authorized as required by the laws of jurisdiction in which the corporation was incorporated;
  ⟨.statement, "", .yes, .no, "(f) a statement that the domestication of the corporation in the commonwealth was duly authorized as required by the laws of jurisdiction in which the corporation was incorporated;", [], (.fact "(f) a statement that the domestication of the corporation in the commonwealth was duly authorized as required by the laws of jurisdiction in which the corporation was incorporated;"), .nonoperative, 303357⟩,
  -- (g) all of the information required to be in the original articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);
  ⟨.statement, "", .yes, .no, "(g) all of the information required to be in the original articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);", [], (.fact "(g) all of the information required to be in the original articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);"), .nonoperative, 303358⟩,
  -- (h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;
  ⟨.statement, "", .yes, .no, "(h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;", [], (.fact "(h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;"), .nonoperative, 303359⟩,
  -- and (i) the date and time the articles of domestication will be effective if the articles of domestication are to be effective at a later date and/or time, not more than 90 days after the date and time of filing.
  ⟨.procedure, "and (i) the date and time the articles of domestication", (.fact "if the articles of domestication are to be effective at a later date and/or time, not more than 90 days after the date and time of filing"), .no, "be effective", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be effective"), .review, 303360⟩,
  -- (3) The articles of domestication shall be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization.
  ⟨.duty, "The articles of domestication", .yes, .no, "be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization"), .review, 303361⟩,
  -- If the certificate is in a foreign language, a translation thereof under oath of the translator shall be attached.
  ⟨.duty, "a translation thereof under oath of the translator", (.fact "If the certificate is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 303362⟩
]
def art17157 : Article := ⟨17157,"950 CMR 113.24",art17157p0⟩

-- 950 CMR 113.25 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17158p0 : Array Rule := #[
  -- (1) A domestic corporation may domesticate in a foreign jurisdiction by filing articles of charter surrender with the Division.
  ⟨.permission, "A domestic corporation", .yes, .no, "domesticate in a foreign jurisdiction by filing articles of charter surrender with the Division", [], (.fact "domesticate in a foreign jurisdiction by filing articles of charter surrender with the Division"), .draft, 303363⟩,
  -- (2) The articles of charter surrender consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of charter surrender consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of charter surrender consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303364⟩,
  -- The articles of charter surrender shall set forth:
  ⟨.duty, "The articles of charter surrender", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303365⟩,
  -- (a) the name of the corporation; (b) the street address of the corporation’s registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of the corporation’s registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of the corporation’s registered office;"), .nonoperative, 303366⟩,
  -- (c) a statement that the articles of charter surrender are being filed in connection with the domestication of the corporation in a foreign jurisdiction;
  ⟨.statement, "", .yes, .no, "(c) a statement that the articles of charter surrender are being filed in connection with the domestication of the corporation in a foreign jurisdiction;", [], (.fact "(c) a statement that the articles of charter surrender are being filed in connection with the domestication of the corporation in a foreign jurisdiction;"), .nonoperative, 303367⟩,
  -- (d) a statement that the domestication was duly approved by the shareholders, and if voting by any separate group was required, by each separate voting group, in the manner required by M.G.L. c. 156D and the articles or organization;
  ⟨.statement, "", .yes, .no, "(d) a statement that the domestication was duly approved by the shareholders, and if voting by any separate group was required, by each separate voting group, in the manner required by M.G.L. c. 156D and the articles or organization;", [], (.fact "(d) a statement that the domestication was duly approved by the shareholders, and if voting by any separate group was required, by each separate voting group, in the manner required by M.G.L. c. 156D and the articles or organization;"), .nonoperative, 303368⟩,
  -- (e) the corporation’s new name and jurisdiction of incorporation;
  ⟨.statement, "", .yes, .no, "(e) the corporation’s new name and jurisdiction of incorporation;", [], (.fact "(e) the corporation’s new name and jurisdiction of incorporation;"), .nonoperative, 303369⟩,
  -- (f) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the domestication;
  ⟨.statement, "", .yes, .no, "(f) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the domestication;", [], (.fact "(f) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the domestication;"), .nonoperative, 303370⟩,
  -- and (g) the date and time the articles of charter surrender will be effective if the articles of charter surrender are to be effective at a later date and/or time, not more than 90 days after the date and time of filing.
  ⟨.procedure, "and (g) the date and time the articles of charter surrender", (.fact "if the articles of charter surrender are to be effective at a later date and/or time, not more than 90 days after the date and time of filing"), .no, "be effective", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be effective"), .review, 303371⟩
]
def art17158 : Article := ⟨17158,"950 CMR 113.25",art17158p0⟩

-- 950 CMR 113.26 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17159p0 : Array Rule := #[
  -- (1) A domestic business corporation may become a domestic non-profit corporation by filing articles of non-profit conversion with the Division.
  ⟨.permission, "A domestic business corporation", .yes, .no, "become a domestic non-profit corporation by filing articles of non-profit conversion with the Division", [], (.fact "become a domestic non-profit corporation by filing articles of non-profit conversion with the Division"), .draft, 303372⟩,
  -- (2) The articles of non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303373⟩,
  -- The articles of non-profit conversion shall set forth:
  ⟨.duty, "The articles of non-profit conversion", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303374⟩,
  -- (a) the name of the corporation immediately before filing articles of non-profit conversion;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation immediately before filing articles of non-profit conversion;", [], (.fact "(a) the name of the corporation immediately before filing articles of non-profit conversion;"), .nonoperative, 303375⟩,
  -- (b) a name that satisfies the requirements of M.G.L. c. 180 if the name of the corporation does not satisfy the requirements of M.G.L. c. 180 or the corporation desires to change its name in connection with the conversion;
  ⟨.statement, "", .yes, .no, "(b) a name that satisfies the requirements of M.G.L. c. 180 if the name of the corporation does not satisfy the requirements of M.G.L. c. 180 or the corporation desires to change its name in connection with the conversion;", [], (.fact "(b) a name that satisfies the requirements of M.G.L. c. 180 if the name of the corporation does not satisfy the requirements of M.G.L. c. 180 or the corporation desires to change its name in connection with the conversion;"), .nonoperative, 303376⟩,
  -- (c) a statement that the plan of non-profit conversion was duly approved by the shareholders and, if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;
  ⟨.statement, "", .yes, .no, "(c) a statement that the plan of non-profit conversion was duly approved by the shareholders and, if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;", [], (.fact "(c) a statement that the plan of non-profit conversion was duly approved by the shareholders and, if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;"), .nonoperative, 303377⟩,
  -- (d) a statement that the plan of nonprofit conversion was duly approved in accordance with the organic law of the domestic nonprofit corporation;
  ⟨.statement, "", .yes, .no, "(d) a statement that the plan of nonprofit conversion was duly approved in accordance with the organic law of the domestic nonprofit corporation;", [], (.fact "(d) a statement that the plan of nonprofit conversion was duly approved in accordance with the organic law of the domestic nonprofit corporation;"), .nonoperative, 303378⟩,
  -- (e) all of the information required to be set forth in the articles of organization and any other desired provisions permitted by M.G.L. c. 180;
  ⟨.statement, "", .yes, .no, "(e) all of the information required to be set forth in the articles of organization and any other desired provisions permitted by M.G.L. c. 180;", [], (.fact "(e) all of the information required to be set forth in the articles of organization and any other desired provisions permitted by M.G.L. c. 180;"), .nonoperative, 303379⟩,
  -- and (f) the date and time the articles of non-profit conversion will be effective if the articles of non-profit conversion are to be effective at a later date and/or time, in accordance with M.G.L. c. 180.
  ⟨.procedure, "and (f) the date and time the articles of non-profit conversion", (.fact "if the articles of non-profit conversion are to be effective at a later date and/or time, in accordance with M.G.L. c. 180"), .no, "be effective", [], (.fact "be effective"), .review, 303380⟩
]
def art17159 : Article := ⟨17159,"950 CMR 113.26",art17159p0⟩

-- 950 CMR 113.27 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17160p0 : Array Rule := #[
  -- (1) A domestic business corporation may become a foreign non-profit corporation by filing articles of charter surrender upon foreign non-profit conversion with the Division.
  ⟨.permission, "A domestic business corporation", (.fact "upon foreign non-profit conversion with the Division"), .no, "become a foreign non-profit corporation by filing articles of charter surrender", [], (.fact "become a foreign non-profit corporation by filing articles of charter surrender"), .draft, 303381⟩,
  -- (2) The articles of charter surrender upon foreign non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of charter surrender upon foreign non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of charter surrender upon foreign non-profit conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303382⟩,
  -- The articles of charter surrender upon foreign non-profit conversion shall state:
  ⟨.duty, "The articles of charter surrender", (.fact "upon foreign non-profit conversion"), .no, "state", [], (.fact "state"), .review, 303383⟩,
  -- (a) the name of the corporation; (b) the street address of the corporation’s registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of the corporation’s registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of the corporation’s registered office;"), .nonoperative, 303384⟩,
  -- (c) a statement that the articles of charter surrender are being filed in connection with the conversion of the corporation to a foreign non-profit corporation;
  ⟨.statement, "", .yes, .no, "(c) a statement that the articles of charter surrender are being filed in connection with the conversion of the corporation to a foreign non-profit corporation;", [], (.fact "(c) a statement that the articles of charter surrender are being filed in connection with the conversion of the corporation to a foreign non-profit corporation;"), .nonoperative, 303385⟩,
  -- (d) a statement that the conversion is permitted by the laws of the foreign jurisdiction;
  ⟨.statement, "", .yes, .no, "(d) a statement that the conversion is permitted by the laws of the foreign jurisdiction;", [], (.fact "(d) a statement that the conversion is permitted by the laws of the foreign jurisdiction;"), .nonoperative, 303386⟩,
  -- (e) the corporation’s new name and jurisdiction of incorporation;
  ⟨.statement, "", .yes, .no, "(e) the corporation’s new name and jurisdiction of incorporation;", [], (.fact "(e) the corporation’s new name and jurisdiction of incorporation;"), .nonoperative, 303387⟩,
  -- (f) a statement that the foreign non-profit conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each such separate voting group, in the manner required by M.G.L. c. 156D and the articles of organization;
  ⟨.statement, "", .yes, .no, "(f) a statement that the foreign non-profit conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each such separate voting group, in the manner required by M.G.L. c. 156D and the articles of organization;", [], (.fact "(f) a statement that the foreign non-profit conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each such separate voting group, in the manner required by M.G.L. c. 156D and the articles of organization;"), .nonoperative, 303388⟩,
  -- (g) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the conversion;
  ⟨.statement, "", .yes, .no, "(g) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the conversion;", [], (.fact "(g) that the corporation appoints the Secretary of the Commonwealth as its agent for service of process in any proceeding to enforce the rights of shareholders who exercise appraisal rights in connection with the conversion;"), .nonoperative, 303389⟩,
  -- and (h) the date and time the articles of non-profit conversion will be effective if the articles of non-profit conversion are to be effective at a later date and/or time, but not more than 90 days after the date and time of filing.
  ⟨.procedure, "and (h) the date and time the articles of non-profit conversion", (.fact "if the articles of non-profit conversion are to be effective at a later date and/or time, but not more than 90 days after the date and time of filing"), .no, "be effective", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be effective"), .review, 303390⟩
]
def art17160 : Article := ⟨17160,"950 CMR 113.27",art17160p0⟩

-- 950 CMR 113.28 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17161p0 : Array Rule := #[
  -- (1) A foreign non-profit corporation may become a domestic business corporation by filing articles of domestication and conversion with the Division.
  ⟨.permission, "A foreign non-profit corporation", .yes, .no, "become a domestic business corporation by filing articles of domestication and conversion with the Division", [], (.fact "become a domestic business corporation by filing articles of domestication and conversion with the Division"), .review, 303391⟩,
  -- (2) The articles of domestication and conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of domestication and conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of domestication and conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303392⟩,
  -- The articles of domestication and conversion shall set forth:
  ⟨.duty, "The articles of domestication and conversion", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303393⟩,
  -- (a) the name of the corporation in the jurisdiction of organization;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation in the jurisdiction of organization;", [], (.fact "(a) the name of the corporation in the jurisdiction of organization;"), .nonoperative, 303394⟩,
  -- (b) a corporate name that satisfies M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth or the corporation desires to change its name;
  ⟨.statement, "", .yes, .no, "(b) a corporate name that satisfies M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth or the corporation desires to change its name;", [], (.fact "(b) a corporate name that satisfies M.G.L. c. 156D, § 4.01 if the name of the corporation is unavailable for use in the commonwealth or the corporation desires to change its name;"), .nonoperative, 303395⟩,
  -- (c) the jurisdiction of incorporation;
  ⟨.statement, "", .yes, .no, "(c) the jurisdiction of incorporation;", [], (.fact "(c) the jurisdiction of incorporation;"), .nonoperative, 303396⟩,
  -- (d) the date the corporation was incorporated in the jurisdiction;
  ⟨.statement, "", .yes, .no, "(d) the date the corporation was incorporated in the jurisdiction;", [], (.fact "(d) the date the corporation was incorporated in the jurisdiction;"), .nonoperative, 303397⟩,
  -- (e) whether the corporation was authorized to transact business in the Commonwealth;
  ⟨.statement, "", .yes, .no, "(e) whether the corporation was authorized to transact business in the Commonwealth;", [], (.fact "(e) whether the corporation was authorized to transact business in the Commonwealth;"), .nonoperative, 303398⟩,
  -- (f) a statement that the domestication and conversion of the corporation was duly authorized as required by the laws of the jurisdiction in which the corporation was incorporated.
  ⟨.statement, "", .yes, .no, "(f) a statement that the domestication and conversion of the corporation was duly authorized as required by the laws of the jurisdiction in which the corporation was incorporated.", [], (.fact "(f) a statement that the domestication and conversion of the corporation was duly authorized as required by the laws of the jurisdiction in which the corporation was incorporated."), .nonoperative, 303399⟩,
  -- (g) All of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);
  ⟨.statement, "", .yes, .no, "(g) All of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);", [], (.fact "(g) All of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted to be included in the articles of organization by M.G.L. c. 156D, § 2.02(b);"), .nonoperative, 303400⟩,
  -- (h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;
  ⟨.statement, "", .yes, .no, "(h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;", [], (.fact "(h) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;"), .nonoperative, 303401⟩,
  -- and (i) the date and time the articles of domestication and conversion will be effective if the articles of domestication and conversion are to be effective at a later date and/or time, not more than 90 days after the date and time of filing.
  ⟨.procedure, "and (i) the date and time the articles of domestication and conversion", (.fact "if the articles of domestication and conversion are to be effective at a later date and/or time, not more than 90 days after the date and time of filing"), .no, "be effective", [], (.fact "be effective"), .review, 303402⟩,
  -- (3) The articles of domestication and conversion shall be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization.
  ⟨.duty, "The articles of domestication and conversion", .yes, .no, "be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be accompanied by an original certificate of legal existence or a certificate of good standing issued, not more than 90 days prior to submission, by an officer or agency properly authorized in the jurisdiction of organization"), .review, 303403⟩,
  -- If the certificate is in a foreign language, a translation thereof under oath of the translator shall be attached.
  ⟨.duty, "a translation thereof under oath of the translator", (.fact "If the certificate is in a foreign language"), .no, "be attached", [], (.fact "be attached"), .review, 303404⟩
]
def art17161 : Article := ⟨17161,"950 CMR 113.28",art17161p0⟩

-- 950 CMR 113.29 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17162p0 : Array Rule := #[
  -- (1) A domestic business corporation may become a domestic other entity by filing articles of entity conversion with the Division.
  ⟨.permission, "A domestic business corporation", .yes, .no, "become a domestic other entity by filing articles of entity conversion with the Division", [], (.fact "become a domestic other entity by filing articles of entity conversion with the Division"), .draft, 303405⟩,
  -- (2) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303406⟩,
  -- Articles of entity conversion shall set forth:
  ⟨.duty, "Articles of entity conversion", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303407⟩,
  -- (a) the name of the corporation; (b) the street address of its registered office;
  ⟨.statement, "", .yes, .no, "(a) the name of the corporation; (b) the street address of its registered office;", [], (.fact "(a) the name of the corporation; (b) the street address of its registered office;"), .nonoperative, 303408⟩,
  -- (c) the name of the converted entity which shall be a name that satisfies the organic law of the surviving entity;
  ⟨.construction, "the name of the converted entity", (.fact "which"), .no, "be a name that satisfies the organic law of the surviving entity", [], (.fact "be a name that satisfies the organic law of the surviving entity"), .review, 303409⟩,
  -- (d) the type of entity that the surviving entity will be;
  ⟨.procedure, "the type of entity", (.fact "that the surviving entity"), .no, "be", [], (.fact "be"), .review, 303410⟩,
  -- (e) a statement that the plan of entity conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;
  ⟨.statement, "", .yes, .no, "(e) a statement that the plan of entity conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;", [], (.fact "(e) a statement that the plan of entity conversion was duly approved by the shareholders and if voting by any separate voting group was required, by each separate voting group in the manner required by M.G.L. c. 156D and the articles of organization;"), .nonoperative, 303411⟩,
  -- (f) all of the information required to be set forth in the public organic document of the surviving entity;
  ⟨.statement, "", .yes, .no, "(f) all of the information required to be set forth in the public organic document of the surviving entity;", [], (.fact "(f) all of the information required to be set forth in the public organic document of the surviving entity;"), .nonoperative, 303412⟩,
  -- and (g) the date and time the articles of entity conversion will be effective if the articles of entity conversion are to be effective at a later date and/or time, in accordance with the organic law of the surviving entity.
  ⟨.procedure, "and (g) the date and time the articles of entity conversion", (.fact "if the articles of entity conversion are to be effective at a later date and/or time, in accordance with the organic law of the surviving entity"), .no, "be effective", [], (.fact "be effective"), .review, 303413⟩
]
def art17162 : Article := ⟨17162,"950 CMR 113.29",art17162p0⟩

-- 950 CMR 113.30 https://www.mass.gov/regulations/950-CMR-11300-the-massachusetts-business-corporation-act-mgl-c-156d
def art17163p0 : Array Rule := #[
  -- (1) A domestic other entity may convert to a domestic business corporation by filing articles of entity conversion with the Division.
  ⟨.permission, "A domestic other entity", .yes, .no, "convert to a domestic business corporation by filing articles of entity conversion with the Division", [], (.fact "convert to a domestic business corporation by filing articles of entity conversion with the Division"), .draft, 303414⟩,
  -- (b) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(b) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(b) The articles of entity conversion consist of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 303415⟩,
  -- The articles of entity conversion shall set forth:
  ⟨.duty, "The articles of entity conversion", .yes, .no, "set forth", [], (.fact "set forth"), .review, 303416⟩,
  -- (a) the name of the other entity; (b) the name to which the name of the other entity is to be changed, which shall satisfy M.G.L. c. 156D, § 4.01;
  ⟨.duty, "the name of the other entity; (b) the name to", (.fact "which the name of the other entity is to be changed, which"), .no, "satisfy M.G.L. c. 156D, § 4.01", [], (.fact "satisfy M.G.L. c. 156D, § 4.01"), .review, 303417⟩,
  -- (c) a statement that the plan of entity conversion was duly approved in accordance with the organic law of the other entity;
  ⟨.statement, "", .yes, .no, "(c) a statement that the plan of entity conversion was duly approved in accordance with the organic law of the other entity;", [], (.fact "(c) a statement that the plan of entity conversion was duly approved in accordance with the organic law of the other entity;"), .nonoperative, 303418⟩,
  -- (d) all of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted by M.G.L. c. 156D, § 2.02(b);
  ⟨.statement, "", .yes, .no, "(d) all of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted by M.G.L. c. 156D, § 2.02(b);", [], (.fact "(d) all of the information required to be in the articles of organization by M.G.L. c. 156D, § 2.02(a) or permitted by M.G.L. c. 156D, § 2.02(b);"), .nonoperative, 303419⟩,
  -- (e) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;
  ⟨.statement, "", .yes, .no, "(e) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;", [], (.fact "(e) the supplemental information required by 950 CMR 113.00 to be included in the articles of organization;"), .nonoperative, 303420⟩,
  -- and (f) the date and time the articles of entity conversion will be effective if the articles of entity conversion are to be effective at a later date and/or time, not more than 90 days after the date and time of filing.
  ⟨.procedure, "and (f) the date and time the articles of entity conversion", (.fact "if the articles of entity conversion are to be effective at a later date and/or time, not more than 90 days after the date and time of filing"), .no, "be effective", [⟨"not more than 90 days",.le,90,1,"day"⟩], (.fact "be effective"), .review, 303421⟩
]
def art17163 : Article := ⟨17163,"950 CMR 113.30",art17163p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art16997, art16998, art16999, art17000, art17001, art17002, art17003, art17004, art17005, art17006, art17007, art17008, art17009, art17010, art17011, art17012, art17013, art17014, art17015, art17016, art17017, art17018, art17019, art17020, art17021, art17022, art17023, art17024, art17025, art17026, art17027, art17028, art17029, art17030, art17031, art17032, art17033, art17034, art17035, art17036, art17037, art17038, art17039, art17040, art17041, art17042, art17043, art17044, art17045, art17046, art17047, art17048, art17049, art17050, art17051, art17052, art17053, art17054, art17055, art17056, art17057, art17058, art17059, art17060, art17061, art17063, art17064, art17065, art17066, art17067, art17068, art17069, art17070, art17071, art17073, art17074, art17075, art17076, art17077, art17078, art17079, art17080, art17081, art17082, art17083, art17084, art17085, art17086, art17087, art17088, art17089, art17090, art17091, art17092, art17093, art17094, art17095, art17096, art17097, art17098, art17099, art17100, art17101, art17102, art17103, art17104, art17105, art17106, art17107, art17108, art17109, art17110, art17111, art17112, art17113, art17114, art17115, art17116, art17117, art17118, art17119, art17120, art17121, art17122, art17123, art17124, art17125, art17126, art17127, art17128, art17129, art17130, art17131, art17132, art17133, art17134, art17135, art17136, art17137, art17138, art17139, art17140, art17141, art17142, art17143, art17144, art17145, art17146, art17147, art17148, art17149, art17150, art17151, art17152, art17153, art17154, art17155, art17156, art17157, art17158, art17159, art17160, art17161, art17162, art17163]
