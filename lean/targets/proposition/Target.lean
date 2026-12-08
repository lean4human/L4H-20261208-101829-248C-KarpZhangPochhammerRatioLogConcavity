import Mathlib

open Finset

/-- The sequence conditions in Karp and Zhang's Definition 1.1. -/
def KarpZhangRatio.IsLogConcave (y : ℕ → ℝ) : Prop :=
  (∀ k, 0 ≤ y k) ∧
  (∃ k, y k ≠ 0) ∧
  (∀ k, 1 ≤ k → y (k - 1) * y (k + 1) ≤ y k ^ 2) ∧
  (∀ N, y N = 0 → (∀ i, y (N + i) = 0) ∨ (∀ i ≤ N, y (N - i) = 0))

/-- The Pochhammer ratio `(2t)_k / ((t)_k k!)`. -/
noncomputable def KarpZhangRatio.coeff (k : ℕ) (t : ℝ) : ℝ :=
  (ascPochhammer ℝ k).eval (2 * t) /
    ((ascPochhammer ℝ k).eval t * (k.factorial : ℝ))

/-- The degree-`m` coefficient of the generalized Turánian in equation (2). -/
noncomputable def KarpZhangRatio.turanianCoeff (y : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ range (m + 1), y k * y (m - k) *
    (KarpZhangRatio.coeff k (μ + α) * KarpZhangRatio.coeff (m - k) (μ + β) -
      KarpZhangRatio.coeff k μ * KarpZhangRatio.coeff (m - k) (μ + α + β))

/-- The reciprocal-series assertion of Karp and Zhang's Conjecture 5.2. -/
def wishpool_target_prop : Prop :=
  ∀ y : ℕ → ℝ, KarpZhangRatio.IsLogConcave y →
    ∀ μ α β : ℝ, 0 < μ → 0 ≤ α → 0 ≤ β →
      ∀ m : ℕ, 0 ≤ KarpZhangRatio.turanianCoeff y μ α β m
