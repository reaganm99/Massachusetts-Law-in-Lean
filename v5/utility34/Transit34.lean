import Std
namespace MA.Transit34
-- https://www.mass.gov/files/220_cmr_155.00_final_8_7_09.pdf
-- https://www.mass.gov/files/220_cmr_250.00_3_25_16.pdf
-- https://www.mass.gov/files/220_cmr_260_00_12_5_14.pdf
-- https://www.mass.gov/files/220_cmr_274_00_final_9-22-17_1.pdf
-- https://www.mass.gov/doc/801-cmr-402-fees-for-licenses-permits-and-services-charged-by-the-dpu/download?_ga=2.116251842.555897595.1538051840-168840037.1522095186
-- https://www.mass.gov/files/220_cmr_152.00_final_10_3_08.pdf

def cover (seats : Nat) (tourOrCharter : Bool) :=
  if seats ≤ 15 ∨ (tourOrCharter = true ∧ seats ≤ 32) then 1500000 else 5000000
--% m220-99 | 220 CMR 152.02 | 观光或包车证例外恰在16至32客座改变最低保障额，差350万美元 | 1997标注的州内有偿客运表，以乘客容量和证下经营为准
theorem charterBand (n : Nat) :
    (cover n false - cover n true = 3500000 ↔ 16 ≤ n ∧ n ≤ 32) := by
  simp [cover]
  split <;> split <;> omega
--% m220-100 | 220 CMR 155.02 | 同一车先取证后续证与两次原始取证的表列费差20美元，不应将同车自动等同可转证 | 以两个申请期比较，未推定转让后可续证，忽略其他收费
theorem renewalSaving (original renew : Nat) :
    60*(original+renew) - (60*original+40*renew) = 20*renew := by omega
--% m220-102 | 220 CMR 250.06 | 仅看先收件机关会过早确认按期上诉，误差恰发生在两机关分处第二十日前后 | 两方均须提交，按命令日起整数日，另须理由与送达，未断言自动停止执行
theorem appealSplit (secretary director : Nat) :
    (min secretary director ≤ 20 ∧ ¬max secretary director ≤ 20) ↔
      (secretary ≤ 20 ∧ 20 < director) ∨ (director ≤ 20 ∧ 20 < secretary) := by omega
--% m220-103 | 220 CMR 260.01(4) | 运价表三十日内提交仍可能晚于预定开业，两个日期条件须同时核 | 按决定书起算，假设同日不算事先，营业日为正，未断言提交后自动发证
theorem tariffs (file opening : Nat) (h : 0 < opening) :
    (file ≤ 30 ∧ file < opening) ↔ file ≤ min 30 (opening-1) := by omega
def breakDue (a b : Nat) := 12 ≤ a+b
--% m220-105 | 220 CMR 274.07(1)–(2) | 两个由真实间隔分开的服务段未超过连续十二小时而累计已触发退出政策的准确区间 | 同一24小时内整数小时，不存在额外候单，未获八小时休整，未按五分钟推定补造服务
theorem splitDriving (a b : Nat) :
    (max a b ≤ 12 ∧ breakDue a b) ↔ a ≤ 12 ∧ 12-a ≤ b ∧ b ≤ 12 := by
  unfold breakDue
  omega
--% m220-105 | 220 CMR 274.07(2)–(3) | 八小时退出长度不能替代已确认违反本节后的平台禁入，差异为八至二十三小时 | 假定两时段同起，无论何项违反，禁入与自主退出主体不同
theorem violationBar (h : Nat) : (8 ≤ h ∧ ¬24 ≤ h) ↔ 8 ≤ h ∧ h ≤ 23 := by omega
def excessFee (usd : Nat) := 750 + 15*((usd-1000000+99999)/100000)
--% m220-109 | 801 CMR 4.02 部门220 (11)(e)–(f) | 一百万美元以上新增零头也按一档计，追加费用恰在超出每十万整档的首美元跳升 | 正文是801，基费沿用末档，金额整美元，假定追加计费，未核历史表现行性
theorem issueFee (n : Nat) :
    excessFee (1000000 + 100000*n + 1) = excessFee (1000000 + 100000*n) + 15 := by
  unfold excessFee
  omega

end MA.Transit34
#print axioms MA.Transit34.charterBand
#print axioms MA.Transit34.renewalSaving
#print axioms MA.Transit34.appealSplit
#print axioms MA.Transit34.tariffs
#print axioms MA.Transit34.splitDriving
#print axioms MA.Transit34.violationBar
#print axioms MA.Transit34.issueFee
