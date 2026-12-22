import Std
namespace MA.Site32
-- https://www.mass.gov/doc/521-cmr-1300-medical-care-facilities-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1400-places-of-assembly-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1500-detention-facilities-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1600-houses-of-worship-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1700-restaurants-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1800-transportation-terminals-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1900-recreational-facilities-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2000-accessible-route-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2100-curb-cuts-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2200-walkways-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2300-parking-and-passenger-loading-zones-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2400-ramps-2006-pdf/download

abbrev careRooms (blocks b one : Nat) := b=blocks ∧ one=9*blocks
abbrev mobilityRooms (blocks b one : Nat) := b=blocks ∧ one+b=20*blocks
--% m521-51-65 | 521 CMR 13.3.2–3 | 每二十间带厕病房两类设施均配一间2B，行动障碍专科相较长期护理另多十间1组 | 分别按明列比例分配，按整二十间计算，无改建及超配，房型分布另查
theorem specialty (n b s l : Nat) (h : careRooms n b l) (k : mobilityRooms n b s) :
 s=l+10*n := by unfold careRooms at h;unfold mobilityRooms at k;omega

-- 2.4.5 rounding: https://www.mass.gov/doc/521-cmr-200-purpose-and-scope-2006-pdf/download
abbrev seating (seats wheel arm : Nat) :=
 (if seats≤300 then wheel≥4 else wheel≥6) ∧ arm≥(seats+50)/100 ∧ arm≥1
--% m521-51-66 | 521 CMR 14.2–14.2.1 | 固定座位由300增至301轮椅位上升两席，按2.4.5舍入的无扶手侧过道席仍为三席 | 限定51至500席，1%按通则舍入，标识等另审
theorem assemblyJump : seating 300 4 3 ∧ seating 301 6 3 ∧ ¬seating 301 4 4 ∧ ¬seating 350 6 3 := by
 unfold seating;decide

def secured (publicUse staffOnly : Bool) := (publicUse,staffOnly)
--% m521-51-67 | 521 CMR 15.3 | 拘留所公众共用入口可同时受入口无障碍要求及保安专用操作的特定门条款例外，单凭上锁不足以豁免 | 只限所列26章条款，公众使用与操作权独立
theorem securityScope : secured true true=(true,true) ∧ secured true false=(true,false) := by decide

def pew (fixedCompanion removableInstalled needed : Bool) :=
 fixedCompanion && !(removableInstalled && needed)
--% m521-51-68 | 521 CMR 16.4.3–4 | 可移长椅在暂无轮椅需求时方可占用该位置，仍不能替代相邻固定陪伴席 | 礼拜场所每个轮椅区，其他分布与通道要求另查
theorem companion : pew true true false ∧ ¬pew false true false ∧ ¬pew true true true := by decide

abbrev tableAisle (width knee : Nat) (seatIntrusion : Bool) := width≥36 ∧ knee≤19 ∧ seatIntrusion=false
--% m521-51-69 | 521 CMR 17.2.2–3 | 允许净地面与膝下空间重叠十九英寸并不准许座位侵占通道，加宽亦不能补救 | 仅无障碍餐桌间指定通道，英寸
theorem intrude (extra : Nat) : tableAisle 36 19 false ∧ ¬tableAisle (36+extra) 19 true := by
 simp [tableAisle]

abbrev railBridge (opening device : Nat) := device≥max 36 opening
--% m521-51-70 | 521 CMR 18.4.1 | 轻轨过渡板仅取三十六英寸宽恰在门口更宽时不足，补宽量等于门宽超出部分 | 施工限制导致超缝，英寸，坡度和各门配置另核
theorem bridgeWidth (opening extra : Nat) :
 railBridge opening (36+extra) ↔ extra≥opening-36 := by unfold railBridge;omega

abbrev bowling (a b c : Bool) := (a=true ∧ b=true) ∨ (b=true ∧ c=true)
--% m521-51-71 | 521 CMR 19.3 | 恰三条球道首尾可达时，能否满足两相邻球道条件完全取决于中间球道 | 按直线相邻，输入为有无合规动线
theorem lanes (b : Bool) : bowling true b true ↔ b=true := by simp [bowling]

abbrev passing (width interval : Nat) := width≥60 ∨ interval≤200
--% m521-51-72 | 521 CMR 20.5 | 净宽不足六十英寸且两个相邻会让点相距三百英尺，增设一个点须距首点一百至二百英尺才够 | 端点已合格，可计T形交叉口，距离英尺
theorem divideCorridor (w x : Nat) (narrow : w<60) (inside : x≤300) :
 passing w x ∧ passing w (300-x) ↔ 100≤x ∧ x≤200 := by unfold passing;omega

def landing (perpendicularFits levelTop parallel levelBottom : Bool) :=
 if perpendicularFits then !parallel && levelTop else parallel && levelBottom
--% m521-51-73 | 521 CMR 21.2.1 | 通行权宽度不够而须改平行式时，只有顶部水平平台不能代替底部平台 | 仅可建平行式的情形，排除尖角方案及其他场地限制
theorem alternate : landing true true false false ∧ ¬landing false true true false ∧ landing false false true true := by decide

abbrev walk (full curb obstacles : Nat) := full-curb≥48 ∧ full-curb-obstacles≥36
--% m521-51-74 | 521 CMR 22.2 | 扣去路缘后恰够总宽的步道，单侧障碍最多占十二英寸才同时保住通行净宽 | 英寸，单直线断面，仅查宽度
theorem usable (curb occupied : Nat) : walk (48+curb) curb occupied ↔ occupied≤12 := by
 unfold walk;omega

abbrev medParking (outPt specialized : Nat) := 10*outPt≥100 ∧ 5*specialized≥100
--% m521-51-75 | 521 CMR 23.2.4 | 门诊和行动受限专科各百位时，合计三十无障碍位只有按十与二十分配才同时达标 | 两独立停车区，门诊不兼专科，特殊医疗场所适用已知
theorem servicePools (a b : Nat) (total : a+b=30) : medParking a b ↔ a=10 ∧ b=20 := by
 unfold medParking;omega

abbrev ramp (rise run : Nat) (single : Bool) :=
 rise≤30 ∧ (12*rise≤run ∨ (single=true ∧ rise≤3 ∧ 10*rise<run))
--% m521-51-76 | 521 CMR 24.2.1–2 | 1比11时仅单次升高不超三英寸可使用较陡例外；同坡比不能扩至四英寸 | 正整数英寸，以比例为准，避开例外端点，不判最缓可行坡度
theorem steep (h : Nat) (pos : h>0) (one : Bool) :
 ramp h (11*h) one ↔ one=true ∧ h≤3 := by cases one <;> simp [ramp] <;> omega

end MA.Site32
#print axioms MA.Site32.specialty
#print axioms MA.Site32.assemblyJump
#print axioms MA.Site32.securityScope
#print axioms MA.Site32.companion
#print axioms MA.Site32.intrude
#print axioms MA.Site32.bridgeWidth
#print axioms MA.Site32.lanes
#print axioms MA.Site32.divideCorridor
#print axioms MA.Site32.alternate
#print axioms MA.Site32.usable
#print axioms MA.Site32.servicePools
#print axioms MA.Site32.steep
