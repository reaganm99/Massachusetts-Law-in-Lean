import Std
namespace MA.Arbitration38
-- https://www.mass.gov/doc/201-cmr-11-new-and-used-motor-vehicle-arbitration/download
-- Events in elapsed calendar days except parameters explicitly given as business days.
-- A missed time target alone does not invalidate a decision under 11.11(4).
def schedule (notice hearing sent : Nat) :=
  notice ≤ 7 ∧ notice+21 ≤ hearing ∧ hearing ≤ 44 ∧ hearing ≤ sent ∧ sent ≤ 45
--@ 7989 7990 7997 | 通知在受理后七日内且双方未同意提前，听证日可安排范围为通知后第21日至受理后第44日，按时寄出书面裁决的最长听后时间恰为24天减通知偏移 | 受理为零，通知当日寄发，听证安排通知亦可同日发出，忽略改期；不推定超期使决定无效
theorem available (n lag : Nat) (hn : n ≤ 7) :
    (∃ h, schedule n h (h+lag)) ↔ n+lag ≤ 24 := by
  constructor
  · rintro ⟨h,g⟩
    unfold schedule at g
    omega
  · intro h
    exact ⟨n+21, by unfold schedule; omega⟩
--@ 7989 7997 | 同一请求若把收件戳误当受理戳，会将最后若干天的按期寄出误标为逾期，误判区间精确为收件后45日之外且受理后45日之内 | 首次收件至受理为非负间隔，假设后来完整合规受理，寄发时点不早于受理；不计误受理撤回
theorem receiptStamp (gap offset : Nat) :
    (offset ≤ 45 ∧ 45 < gap+offset) ↔ offset ≤ 45 ∧ gap > 45-offset := by omega
--@ 7990 7996 7997 | 最迟第44日开庭且未获消费者书面延迟同意时，若确需庭后补证，第45日寄出的上界只容补证与制发共花一天 | 补证由仲裁员要求且双方取得，工序串行，假设无其他延期，超时不当然无效
theorem openRecord (evidence drafting : Nat) :
    44+evidence+drafting ≤ 45 ↔
    (evidence=0 ∧ drafting≤1) ∨ (evidence=1 ∧ drafting=0) := by omega

def priorRequest (r h : Nat) (cause : Prop) := r < h ∧ cause
def defaulted (r h : Nat) (absent : Prop) := absent ∨ r = h
--@ 7991 7992 | 同日改期请求即使有正当理由也不进入事前申请路径，而触发缺席裁判路径，随后三个工作日内可凭正当理由撤销 | 限当事人提出改期，假设实际到场、事后正当理由另证，无依职权改期
theorem dayOf (r h delay : Nat) (proved : Prop) :
    (¬priorRequest r h True ∧ defaulted r h False ∧ delay ≤ 3 ∧ proved) ↔
    r=h ∧ delay≤3 ∧ proved := by
  unfold priorRequest defaulted
  grind

--@ 7993 7997 | 若听证当日已有口头结论、书面决定尚未寄出，仍可撤回申请但可能需要对方同意方可再次参加，时间区间精确到寄发前 | 已过听证开始且无自愿同意，撤回与收件同日，以严格先于寄发日为子情形，不裁定同日事件顺序
theorem withdrawal (hearing sent : Nat) :
    (∃ day, hearing ≤ day ∧ day < sent ∧ ¬day < hearing) ↔ hearing < sent := by
  constructor
  · rintro ⟨d,h,t,_⟩
    omega
  · intro h
    exact ⟨hearing,by omega⟩

--@ 7990 7995 7996 | 已向两个机构提出书面回避申请的时间要求与电话听证通知不同。按原定日倒推，仲裁员与对方收到通知距听证一至六日时，事前回避仍可能及时，电话参与已缺七日通知条件 | 已知回避事由且有合理根据，两种通知假设同日到达，电话另需正当理由及同意，不判准许
theorem priorButLate (n h : Nat) (scheduled : h ≤ 44) :
    (n < h ∧ ¬n+7 ≤ h) ↔ n ≤ 43 ∧ 1 ≤ h-n ∧ h-n ≤ 6 := by omega

--@ 7997 7998 7999 | 书面更正申请第十四日两处均收齐，若错把更正处理天数顺加在正常顺延的上诉期之后，恰在处理期内误延期限 | 21日末日如非工作日已依日历顺延，等待期按此后增量测，不将更正或投诉视为上诉
theorem correction (roll wait elapsed : Nat) :
    (21+roll < elapsed ∧ elapsed ≤ 21+roll+wait) ↔
      1 ≤ elapsed-(21+roll) ∧ elapsed-(21+roll) ≤ wait := by omega
--@ 7998 7999 | 第十四日送达主管机关而第十五日送达仲裁机构不满足双收件；若第二十一日为非工作日且下个工作日是第二十三日，仍有八天到顺延截止 | 书面裁决寄发为零，示例第21和22日连续非工作日，其余时钟另查，不暂停上诉时钟
theorem twoAddresses :
    ¬((14:Nat) ≤ 14 ∧ (15:Nat) ≤ 14) ∧ (21:Nat)+2-15=8 := by decide
--@ 8000 7999 | 仅就争议损害提出延后给付申请但尚未获准，不能据此延后原给付或上诉节点。将申请等同批准会漏掉的恰为到期仍未给付或上诉且未获准的待处理申请 | 限仲裁员未解决的损害、有效书面申请；适用截止日预先按工作日顺延，不推出准予即可延长上诉
theorem damage (requested allowed paid appealed : Prop) :
    let live := ¬allowed ∧ ¬paid ∧ ¬appealed
    let shortcut := ¬requested ∧ ¬paid ∧ ¬appealed
    (live ∧ ¬shortcut) ↔ requested ∧ ¬allowed ∧ ¬paid ∧ ¬appealed := by
  dsimp
  grind
--@ 8005 | 期限回购要约的五工作日最低期与争议核价通知后一个工作日要求，按两者均为下限和按后一替代两种解释，恰在通知早于第4工作日时产生不同截止点 | 只比较最短要约、双方同日收到核价通知，核价金额不变；第4项明示受第6项约束，未决定能否缩短
theorem offer (answer : Nat) :
    (max 5 (answer+1) ≠ answer+1) ↔ answer ≤ 3 := by omega
inductive Rejected where | purchaseOffer | award
def repairRight (kind : Rejected) (amount full : Nat) (otherwiseValid : Prop) :=
  match kind with
  | .purchaseOffer => amount < full ∨ ¬otherwiseValid
  | .award => False
--@ 8005 7999 | 同一人若分别面对回购要约或仲裁裁决，拒绝后仍保留修理权的两种结果分离，恰在要约欠额或其他合规条件不具备时 | 仅对比两情景，假设要约不高于全额且足额合规标准一致，非核价中或撤回，未断定其他独立救济
theorem repairAfter (amount full : Nat) (valid : Prop) (_cap : amount ≤ full) :
    (¬(repairRight .purchaseOffer amount full valid ↔ repairRight .award amount full valid)) ↔
      amount ≠ full ∨ ¬valid := by
  simp only [repairRight]
  grind
end MA.Arbitration38
#print axioms MA.Arbitration38.available
#print axioms MA.Arbitration38.receiptStamp
#print axioms MA.Arbitration38.openRecord
#print axioms MA.Arbitration38.dayOf
#print axioms MA.Arbitration38.withdrawal
#print axioms MA.Arbitration38.priorButLate
#print axioms MA.Arbitration38.correction
#print axioms MA.Arbitration38.twoAddresses
#print axioms MA.Arbitration38.damage
#print axioms MA.Arbitration38.offer
#print axioms MA.Arbitration38.repairAfter
