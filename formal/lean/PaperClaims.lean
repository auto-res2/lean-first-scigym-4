import Declarations
/-! 論文の主張。TP がメインの主張で、判定の結果 judged から論文 paper を作る。判定の結果を置いた commit が決まってから書く。 -/
open MlReliabilityConditions

-- 判定の結果（ターゲット主張の Lean の式、値、判定）を置いた commit
def judged : JudgedTargetClaims := { commit := "24cb3e105dbffebd39b9c839709e7b98c290d66d" }

-- 論文のファイルと、メインの主張（ツリーの根の T）
def paper : DeclaredPaper := { source := "paper/main.tex", mainClaim := "T0" }

-- 判定の結果 judged から、論文 paper を作る
def TP (record : Record) : Prop := WritesPaper record judged paper
