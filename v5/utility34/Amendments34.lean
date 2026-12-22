import Std
namespace MA.Amendments34
-- https://www.mass.gov/doc/massachusetts-527-cmr-100-2021-edition-effective-may-12-2023/download
-- https://www.mass.gov/doc/527-cmr-1200-massachusetts-electrical-code-effective-42426/download
-- https://www.mass.gov/doc/emergency-amendment-for-article-23085-emergency-disconnects/download

def oldPresumption (prior original approved retroactive : Prop) :=
  prior ∧ original ∧ approved ∧ ¬retroactive
--% m527-54-55 | 527 CMR 1.05 §1.1 | 旧安装满足当时规范且经批准仍可与主管机关因紧迫危险提出合规要求的权限并存 | 2023版，未明示追溯，权限不等于已下令，未主张旧合规永久有效
theorem oldButUrgent (prior orig approval retro danger : Prop) :
    (oldPresumption prior orig approval retro ∧ ¬(prior ∧ orig ∧ approval ∧ ¬retro ∧ ¬danger)) ↔
    prior ∧ orig ∧ approval ∧ ¬retro ∧ danger := by
  unfold oldPresumption
  grind
def changeRule (work newBreach increased : Prop) :=
  work ∧ ¬newBreach ∧ ¬increased
--% m527-55-54 | 527 CMR 12.00 Rule 3 | 要求其余部分全合规才通过改造这一项会多拒绝本次改造合规且未新增或加剧违反的旧设施 | 2026修订本，只测本规则，实际危害通知与其他要求另核
theorem broaderDemand (work rest fresh worse : Prop) :
    (changeRule work fresh worse ∧ ¬(work ∧ rest ∧ ¬fresh ∧ ¬worse)) ↔
    work ∧ ¬rest ∧ ¬fresh ∧ ¬worse := by
  unfold changeRule
  grind
--% m527-55-58 | 527 CMR 12.00 Article 230.85 (3)–(4) | 原一户住宅非整体更换时，仅按整体更换筛选会漏掉安培额定容量提高的情形 | 2020年6月26日紧急修订，排除新建和分割，不移用于2026版本
theorem olderTrigger (allChanged : Prop) (old updated : Nat) :
    ((allChanged ∨ old < updated) ∧ ¬allChanged) ↔
    ¬allChanged ∧ old < updated := by grind

end MA.Amendments34
#print axioms MA.Amendments34.oldButUrgent
#print axioms MA.Amendments34.broaderDemand
#print axioms MA.Amendments34.olderTrigger
