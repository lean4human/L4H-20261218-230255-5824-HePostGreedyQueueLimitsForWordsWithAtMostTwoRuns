import Mathlib

open Filter
open scoped Topology

/-- The greedy queue deletes a matching head and otherwise appends the incoming bit. -/
def HePostLimit.step : List Bool → Bool → List Bool
  | [], bit => [bit]
  | head :: tail, bit => if bit = head then tail else (head :: tail) ++ [bit]

/-- The probability of ending at `word` from an empty queue under uniform length-`n` input. -/
noncomputable def HePostLimit.q (n : ℕ) (word : List Bool) : ℝ :=
  (Nat.card {input : List.Vector Bool n // input.val.foldl HePostLimit.step [] = word} : ℝ) /
    (2 : ℝ) ^ n

/-- The nonempty words in the question have a positive first run and an optional second run. -/
def HePostLimit.twoRuns (bit : Bool) (a b : ℕ) : List Bool :=
  List.replicate a bit ++ List.replicate b (!bit)

/-- He–Post, arXiv:2512.12077v1, Section 5, page 21, the question for all of Sigma₂. -/
def wishpool_target_prop : Prop :=
  Tendsto (fun t : ℕ => HePostLimit.q (2 * t) [] / HePostLimit.q (2 * t) []) atTop (𝓝 (1 : ℝ)) ∧
    ∀ (bit : Bool) (a b : ℕ), 0 < a →
      Tendsto (fun t : ℕ =>
        HePostLimit.q (2 * t + a + b) (HePostLimit.twoRuns bit a b) / HePostLimit.q (2 * t) [])
        atTop (𝓝 (∑' h : ℕ, (h : ℝ) ^ (a - 1) * ((h : ℝ) + 1) ^ b /
          (((h : ℝ) + 1) ^ a * ((h : ℝ) + 2) ^ (b + 1))))
