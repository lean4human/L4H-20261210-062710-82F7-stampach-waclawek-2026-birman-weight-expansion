import Mathlib

noncomputable def birmanExpansionParameter (ℓ : ℕ) (p : ℝ) (n : ℤ) : ℝ :=
  if 0 ≤ n then (n : ℝ) ^ (1 - 1 / p) *
    ∏ j ∈ Finset.Icc 1 (ℓ - 1), ((n : ℝ) - j) else 0

noncomputable def birmanExpansionGradient (u : ℤ → ℝ) (n : ℤ) : ℝ := u n - u (n - 1)

noncomputable def birmanExpansionDivergence (u : ℤ → ℝ) (n : ℤ) : ℝ := fwdDiff (1 : ℤ) u n

noncomputable def birmanExpansionSignedPower (a ν : ℝ) : ℝ :=
  if ν = 0 then 0 else ν * |ν| ^ (a - 1)

noncomputable def birmanExpansionWeight (ℓ : ℕ) (p : ℝ) (n : ℤ) : ℝ :=
  ((-1 : ℝ) ^ ℓ * (birmanExpansionDivergence^[ℓ] (fun m => birmanExpansionSignedPower (p - 1)
    ((birmanExpansionGradient^[ℓ] (birmanExpansionParameter ℓ p)) m))) n) /
    (birmanExpansionParameter ℓ p n) ^ (p - 1)

/-- Štampach–Waclawek Conjecture 5.6(iii) with the normalization of (2.15). -/
def wishpool_target_prop : Prop :=
  ∀ ℓ : ℕ, ℓ ≥ 1 → ∀ p : ℝ, p > 1 →
    ∃ c : ℕ → ℝ, (∀ k, 0 ≤ c k) ∧
      c 0 = (∏ j ∈ Finset.range ℓ, (1 - 1 / p + (j : ℝ))) ^ p ∧
      ∀ n : ℕ, ℓ ≤ n →
        HasSum (fun k => c k / (n : ℝ) ^ k)
          ((n : ℝ) ^ ((ℓ : ℝ) * p) * birmanExpansionWeight ℓ p n)
