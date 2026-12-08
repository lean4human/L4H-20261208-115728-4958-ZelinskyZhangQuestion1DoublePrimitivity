-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Arith.Abundancy.ZelinskyZhangDoublePrimitive

open D5.S3.Arith.Abundancy

theorem wishpool_solution : wishpool_target_prop := by
  intro B
  obtain ⟨n, hnB, hn, hNonDeficient, hKL⟩ := ZelinskyZhangDoublePrimitive.result B
  refine ⟨n, hnB, hn, ⟨?_, ?_⟩, hKL⟩
  · have h : (2 : ℝ) * (n : ℝ) ≤ (ArithmeticFunction.sigma 1 n : ℝ) :=
      le_of_not_gt hNonDeficient.1
    exact_mod_cast h
  · intro d hd hdn
    have h : (ArithmeticFunction.sigma 1 d : ℝ) < (2 : ℝ) * (d : ℝ) :=
      hNonDeficient.2 d hd hdn
    exact_mod_cast h
