-- trureturing-ref: 4cd398eb543adf3da5e9ccb979124f8553f3e889
import Target
import D5.S3.Combinatorics.Probability.HePostExcursionStages

open Filter
open scoped Topology
open D5.S3.Combinatorics.Probability.HePostGreedyQueue (q card_ending_empty tendsto_twoRuns)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · change Tendsto (fun t : ℕ => q (2 * t) [] / q (2 * t) []) atTop (𝓝 (1 : ℝ))
    have hpos (t : ℕ) : 0 < q (2 * t) [] := by
      rw [q, card_ending_empty, ← Nat.centralBinom_eq_two_mul_choose]
      exact div_pos (by exact_mod_cast Nat.centralBinom_pos t) (by positivity)
    have hratio : (fun t : ℕ => q (2 * t) [] / q (2 * t) []) = fun _ => (1 : ℝ) :=
      funext fun t => div_self (hpos t).ne'
    rw [hratio]
    exact tendsto_const_nhds
  · intro bit a b ha
    exact tendsto_twoRuns bit a b ha
