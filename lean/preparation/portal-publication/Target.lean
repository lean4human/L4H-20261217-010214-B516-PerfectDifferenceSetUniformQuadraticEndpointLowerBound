import Mathlib

def IsPositivePerfectDifferenceSet (A : Set ℕ) : Prop :=
  0 ∉ A ∧
    ∀ n : ℕ, 0 < n →
      ∃! p : ℕ × ℕ, p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 = p.2 + n

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ A : Set ℕ, IsPositivePerfectDifferenceSet A →
      ∀ N : ℕ, ∃ n a b : ℕ,
        0 < n ∧ N ≤ n ∧ a ∈ A ∧ b ∈ A ∧ a = b + n ∧
          c * (n : ℝ) ^ 2 ≤ (a : ℝ)
