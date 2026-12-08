import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Data.Nat.Totient

open scoped BigOperators

/-- Zelinsky and Zhang, equation (6). -/
noncomputable def zzQuestionOneKL (n : ℕ) : ℝ :=
  ∑ d ∈ n.divisors, (d : ℝ) * Real.log ((d : ℝ) / (2 * (Nat.totient d : ℝ)))

/-- A non-deficient number whose positive proper divisors are all deficient. -/
def zzQuestionOnePrimitiveNonDeficient (n : ℕ) : Prop :=
  2 * n ≤ ArithmeticFunction.sigma 1 n ∧
    ∀ d ∈ n.divisors, d < n → ArithmeticFunction.sigma 1 d < 2 * d

/-- Zelinsky and Zhang, Definition 1. -/
def zzQuestionOneKLPrimitive (n : ℕ) : Prop :=
  0 ≤ zzQuestionOneKL n ∧
    ∀ d ∈ n.divisors, d < n → zzQuestionOneKL d < 0

/-- Zelinsky and Zhang, arXiv:2501.04209v2, Question 1. -/
def wishpool_target_prop : Prop :=
  ∀ B : ℕ, ∃ n : ℕ, B < n ∧ 0 < n ∧
    zzQuestionOnePrimitiveNonDeficient n ∧ zzQuestionOneKLPrimitive n
