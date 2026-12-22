import Std
namespace MA.Controls27
def exempt (directed working required safe official officialNeed : Bool) :=
  directed || (working && required && safe) || (official && officialNeed)
--@ 15161|does not endanger|道路作业偏离须工作必要且不危及人或物，按主管或警员指令另有路径|仅罚则豁免前三分支；官方急救车辆及其他法律后果外判|+A(N(a),b,c,N(d),N(e),N(O(a,A(b,c,d),A(e,f))))
theorem necessity : ¬ exempt false true true false false false ∧
    exempt true false false false false false ∧ exempt false true true true false false := by decide
def appealMail (receipt outcome : Nat) (denial explained : Bool) :=
  decide (receipt ≤ 60 ∧ receipt ≤ outcome ∧ outcome ≤ receipt+60) && (!denial || explained)
--@ 15273|within 60 days of receipt|停车罚单邮寄上诉须按期收到，收件后另起60天书面处理，驳回须说明理由，最迟第120天可达|从开单日起，假定载明截止日为第60日，无暂停，结果按寄送日计|-A(x>=0,x<=60,y>=x,y<=x+60,y>120)
theorem outerDecision (r t : Nat) (d e : Bool) (ok : appealMail r t d e) :
    t ≤ 120 ∧ appealMail 60 120 true true ∧ ¬ appealMail 60 120 true false := by
  simp [appealMail] at *;omega
def range (sameParagraph : Nat) := if sameParagraph = 0 then (50,100)
  else if sameParagraph = 1 then (150,250) else (300,500)
--@ 15425|not be cumulated|机场24.05不同编号段不得合并累计，错并可将个人首次50至100误作300至500|美元，十二月窗口前次已外判，营运人合算代理雇员另处理|+A(x==0,y>=2,z.If(x==0,100,250)<z.If(x+y>=2,300,50))
theorem paragraphOnly (other : Nat) (h : 2 ≤ other) :
    (range 0).2 < (range (0+other)).1 ∧ range 1 = (150,250) := by
  have h1 : other ≠ 0 := by omega
  have h2 : other ≠ 1 := by omega
  simp [range,h1,h2]
def peak (reportRequired alternateBilling waived : Bool) :=
  (reportRequired, !reportRequired && alternateBilling && waived)
--@ 15470|direct invoice|高峰附加费报表通常随起降费报告，改直接开票导致免交后者仍不等于已获行政总裁豁免|仅明确通常义务与已获裁量豁免两状态，其余留空|+A(N(a),b,N(c),N(A(N(a),b,c)))
theorem billing : peak false true false = (false,false) ∧ peak false true true = (false,true) ∧
    peak true false false = (true,false) := by decide
def score (interested submitted requested _successful : Bool) := interested && submitted && requested
def challenge (arbitrary capricious fraud collusion preponderance : Bool) :=
  (arbitrary || capricious || fraud || collusion) && preponderance
--@ 16345|preponderance of evidence|未预审通过者书面请求仍可取评分，推翻决定须证明任一法定事由达优势证据|提交资审材料且有利益者，证明责任在异议方，仅例外门槛|+A(a,b,c,N(d),e,N(f),A(a,b,c),N(A(e,f)))
theorem noAutomaticAppeal : score true true true false ∧
    ¬ challenge true false false false false ∧ challenge false false false true true := by decide
end MA.Controls27
#print axioms MA.Controls27.necessity
#print axioms MA.Controls27.outerDecision
#print axioms MA.Controls27.paragraphOnly
#print axioms MA.Controls27.billing
#print axioms MA.Controls27.noAutomaticAppeal
