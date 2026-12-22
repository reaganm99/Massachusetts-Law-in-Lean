import Std
namespace MA.Forms33
-- https://www.mass.gov/regulations/840-CMR-200-retirement-board-travel
-- https://www.mass.gov/regulations/840-CMR-1500-miscellaneous
-- https://www.mass.gov/regulations/840-CMR-2800-electronic-signatures

def smallClaim (cents : Nat) (receipt described certified : Prop) :=
  receipt ∨ (cents < 1000 ∧ described ∧ certified)
--% m840-54 | 840 CMR 2.04 | 若把小额自证视为收据例外，相比仍要求收据，分歧恰在不足十美元、已详述且合格自证却缺收据 | 两种读法并列，should与must不同，不据此主张足以获报销
theorem selfCertificate (n : Nat) (receipt details cert : Prop) :
    (smallClaim n receipt details cert ∧ ¬receipt) ↔
      n ≤ 999 ∧ details ∧ cert ∧ ¬receipt := by
  unfold smallClaim
  grind
--% m840-54 | 840 CMR 2.04 | 单一跨日活动从最后一笔支出日起算，逐笔六十日会误拒最早支出的一段申请日期 | 只测外限，其他合理时间、签字、批准、实际垫付条件仍须核实
theorem eventPeriod (first last sent : Nat) (h : first ≤ last) :
    (sent ≤ last+60 ∧ ¬sent ≤ first+60) ↔
      0 < sent-(first+60) ∧ sent-(first+60) ≤ last-first := by omega
def missingCardReceipt (elapsed : Nat) (submitted : Prop) := elapsed > 10 ∧ ¬submitted
--% m840-67 | 840 CMR 15.05 对照 2.04 | 九美元小费即使在差旅个人垫付宽读下可凭自证，同额董事会信用卡项仍可能触发无收据返还 | 对照两笔不同支付，获准差旅及卡，月结单后十一工作日仍未交收据，未假定个人报销实际批准
theorem distinctPayment :
    smallClaim 900 False True True ∧ missingCardReceipt 11 False ∧
    ¬smallClaim 1000 False True True := by
  simp [smallClaim,missingCardReceipt]
--% m840-67 | 840 CMR 15.05–15.06 | 合法授权使用信用卡的采购即使具备批准，也不能用同一授权改成借记卡 | 限定委员会采购货物服务，不涉及个人垫付或信用卡禁止交易
theorem noDebitSubstitution (authorized credit debit : Prop) (h : ¬(credit ∧ debit)) :
    (authorized ∧ (credit ∨ debit) ∧ ¬(authorized ∧ credit)) ↔ authorized ∧ debit := by grind

def witnessRelief (peracForm requiresWitness electronic procedure : Prop) :=
  peracForm ∧ requiresWitness ∧ electronic ∧ procedure
def needsWet (approved : Prop) := ¬approved
--% m840-80 | 840 CMR 28.07–28.08 | 未获电子签名授权时仍可能同时出现必须手签与免书面见证，二者针对不同签名 | 假定手签后电子提交有效且使用规定安全程序，表由PERAC颁布且原须见证，不推电子签名可代手签
theorem wetWithRelief : needsWet False ∧ witnessRelief True True True True := by
  simp [needsWet,witnessRelief]
--% m840-80 | 840 CMR 28.02、28.08 | 把所有需PERAC批准的董事会表格都视同PERAC颁布，额外免见证的正是仅董事会制发且满足其余要件者 | 假定表格属于定义内两类之一，比较签署免除范围，不判表格效力
theorem boardForms (issued approvedOnly written electronic procedure : Prop) :
    (witnessRelief (issued ∨ approvedOnly) written electronic procedure ∧
     ¬witnessRelief issued written electronic procedure) ↔
    approvedOnly ∧ ¬issued ∧ written ∧ electronic ∧ procedure := by
  unfold witnessRelief
  grind
--% m840-80 | 840 CMR 28.02、28.07 | 把原件已手签且签字清晰视为扫描件足够清晰，会在文件正文不清时错纳电子签名分支 | 本人按规定手签且扫描件送达机关，未解决28.03的交叉引用或证明文件获准
theorem scannedOriginal (wet sent signatureReadable recordReadable : Prop) :
    ((wet ∧ sent ∧ signatureReadable) ∧ ¬(sent ∧ signatureReadable ∧ recordReadable)) ↔
    wet ∧ sent ∧ signatureReadable ∧ ¬recordReadable := by grind

end MA.Forms33
#print axioms MA.Forms33.selfCertificate
#print axioms MA.Forms33.eventPeriod
#print axioms MA.Forms33.distinctPayment
#print axioms MA.Forms33.noDebitSubstitution
#print axioms MA.Forms33.wetWithRelief
#print axioms MA.Forms33.boardForms
#print axioms MA.Forms33.scannedOriginal
