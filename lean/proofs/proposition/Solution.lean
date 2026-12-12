-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.PrimeForms.SternBrocot.AdamsonSternFareyInverse

open D5.S3.PrimeForms.SternBrocot.AdamsonSternFareyInverse
  (stern mediant fareyRow fareyEntry fareyNum fareyDen result)

private theorem stern_eq_upstream (n : ℕ) :
    adamsonA002487Stern n = stern n := by
  rewrite [adamsonA002487Stern, stern]
  by_cases hzero : n = 0
  · simp only [if_pos hzero]
  by_cases hone : n = 1
  · simp only [if_neg hzero, if_pos hone]
  have hhalf : adamsonA002487Stern (n / 2) = stern (n / 2) :=
    stern_eq_upstream (n / 2)
  by_cases heven : n % 2 = 0
  · simp only [if_neg hzero, if_neg hone, if_pos heven, hhalf]
  · have hnext : adamsonA002487Stern (n / 2 + 1) = stern (n / 2 + 1) :=
      stern_eq_upstream (n / 2 + 1)
    simp only [if_neg hzero, if_neg hone, if_neg heven, hhalf, hnext]
termination_by n
decreasing_by all_goals omega

private theorem fareyRow_eq_upstream (m j : ℕ) :
    adamsonA002487FareyRow m j = fareyRow m j := by
  induction m generalizing j with
  | zero => rw [adamsonA002487FareyRow, fareyRow]
  | succ m ih =>
      rewrite [adamsonA002487FareyRow, fareyRow]
      simp only [ih, adamsonA002487Mediant, mediant]

private theorem fareyEntry_eq_upstream (r : ℕ) :
    adamsonA002487FareyEntry r = fareyEntry r := by
  simp only [adamsonA002487FareyEntry, fareyEntry, fareyRow_eq_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [stern_eq_upstream, adamsonA002487FareyNum, adamsonA002487FareyDen,
    fareyEntry_eq_upstream, fareyNum, fareyDen] using result n hn
