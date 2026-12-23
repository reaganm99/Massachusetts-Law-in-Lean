import Std
namespace MA.Notices46
/- Day 0 is actual receipt of the intended-action notice. The official
   notice of action taken arrives lag days later. Model only filings
   after both notices arrive. Neither receipt is inferred from the other. -/
def board (roll day : Nat) := day ≤ 60+roll
def division (lag day : Nat) := lag ≤ day ∧ day ≤ lag+30
--@ 33053 7901 7913 | 书面上诉同日到两机构且不早于两份通知时，至少存在一个只通过规章期限的日子，恰当两通知间隔短于三十日加规章顺延 | 拟行动先通知，正式行动通知滞后，不把两个事件等同；州法末日开放，普通路径
theorem boardOnly (lag roll : Nat) :
    (∃ day, lag ≤ day ∧ board roll day ∧ ¬division lag day) ↔ lag < 30+roll := by
  unfold board division
  constructor
  · rintro ⟨d,h,g,k⟩;omega
  · intro h;exact ⟨lag+31,by omega⟩
--@ 33053 7901 7913 | 反方向也能成立，只通过州法三十日测试的日子存在恰当正式通知迟于拟行动通知超过三十日加规章顺延 | 正式通知不早于拟行动通知；只比两个收件期限，未认定实际适用
theorem divisionOnly (lag roll : Nat) :
    (∃ day, division lag day ∧ ¬board roll day) ↔ 30+roll < lag := by
  unfold board division
  constructor
  · rintro ⟨d,h,g⟩;omega
  · intro h;exact ⟨lag+30,by omega⟩
--@ 33053 7901 | 两个期限对全部不早于后通知的日期给出相同结论的必要充分条件是通知日相差三十日加规章顺延 | 两机构同日收件；不测试早期上诉的受理
theorem equalTests (lag roll : Nat) :
    (∀ day, lag ≤ day → (board roll day ↔ division lag day)) ↔ lag = 30+roll := by
  constructor
  · intro h
    have a := h (lag+30) (by omega)
    have b := h (lag+31) (by omega)
    unfold board division at a b
    omega
  · intro h day g
    unfold board division;omega
--@ 33053 7901 7913 | 先给拟行动通知，正式行动通知晚四十日，拟通知后第六十一日书面上诉通过州法时限却超过规章时限 | 同日收到上诉、无顺延、普通事项且未用特殊延长
theorem reverseExample :
    division 40 61 ∧ ¬board 0 61 := by unfold division board;decide
--@ 33053 7901 7913 | 正式通知至迟第六十日时，若以书面提交日为自变量而两机构收件各有延误，前述三十日平衡点也随收件差改变 | 两机构均有足够剩余时间容纳投递，申请在正式通知后送出，末日均开放，延误为整日
theorem receiptLag (lag boardDelay divisionDelay : Nat)
    (h : lag+boardDelay ≤ 60) (g : divisionDelay ≤ 30) :
    ((∀ send, lag ≤ send →
       (board 0 (send+boardDelay) ↔ division lag (send+divisionDelay)))) ↔
    lag+boardDelay = 30+divisionDelay := by
  constructor
  · intro same
    have a := same (60-boardDelay) (by omega)
    have b := same (lag+30-divisionDelay) (by omega)
    unfold board division at a b
    omega
  · intro k d e
    unfold board division;omega
--@ 33053 7901 | 若正式通知与行动同日收到，拟通知提前十日寄出且第五日推定收到，分歧整日数由三十减至二十五 | 两份通知分立，仅作时点假设，落款与邮寄同日，无反证、顺延及特别情形
theorem mailed (day : Nat) :
    (10 ≤ day ∧ day ≤ 5+60 ∧ ¬division 10 day) ↔
      ∃ n : Nat, n < 25 ∧ day = 41+n := by
  unfold division
  constructor
  · intro h; exact ⟨day-41,by omega⟩
  · rintro ⟨n,h,e⟩;omega

end MA.Notices46
#print axioms MA.Notices46.boardOnly
#print axioms MA.Notices46.divisionOnly
#print axioms MA.Notices46.equalTests
#print axioms MA.Notices46.reverseExample
#print axioms MA.Notices46.receiptLag
#print axioms MA.Notices46.mailed
