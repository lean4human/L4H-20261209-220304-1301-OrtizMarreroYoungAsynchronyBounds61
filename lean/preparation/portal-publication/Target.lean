import Mathlib

open scoped ENNReal NNReal

/-- A coordinate is a block index and a coordinate within that block. -/
abbrev AsynchronySpectralRadius.Vtx {ℓ : ℕ} (n : Fin ℓ → ℕ) := Σ i : Fin ℓ, Fin (n i)

/-- The history state has the newest iterate in slot zero. -/
noncomputable def AsynchronySpectralRadius.asyncMatrix {ℓ : ℕ} {n : Fin ℓ → ℕ}
    (M : Matrix (AsynchronySpectralRadius.Vtx n) (AsynchronySpectralRadius.Vtx n) ℝ)
    (δ : Fin ℓ → Fin ℓ → ℕ) (k : ℕ) :
    Matrix (Fin (k + 1) × AsynchronySpectralRadius.Vtx n)
      (Fin (k + 1) × AsynchronySpectralRadius.Vtx n) ℝ :=
  fun rp sq =>
    if rp.1.val = 0 then
      if sq.1.val = δ sq.2.1 rp.2.1 then M rp.2 sq.2 else 0
    else if sq.1.val + 1 = rp.1.val ∧ sq.2 = rp.2 then 1 else 0

/-- The spectral radius is taken after extension of scalars to the complex numbers. -/
noncomputable def AsynchronySpectralRadius.radius {ι : Type*} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι ℝ) : ℝ≥0∞ :=
  spectralRadius ℂ (M.map (algebraMap ℝ ℂ))

/-- Nonempty blocks, zero local delay, bounded positive remote delays, and a stable radius. -/
def AsynchronySpectralRadius.Admissible (ℓ : ℕ) (n : Fin ℓ → ℕ) (k : ℕ)
    (M : Matrix (AsynchronySpectralRadius.Vtx n) (AsynchronySpectralRadius.Vtx n) ℝ)
    (δ : Fin ℓ → Fin ℓ → ℕ) (lambda : ℝ) : Prop :=
  (∀ i, 0 < n i) ∧ (∀ i, δ i i = 0) ∧
    (∀ i j, i ≠ j → 1 ≤ δ i j ∧ δ i j ≤ k) ∧
    0 < lambda ∧ lambda < 1 ∧ AsynchronySpectralRadius.radius M = ENNReal.ofReal lambda

/-- The proposed power bound, uniformly over block arrays and admissible delays. -/
def AsynchronySpectralRadius.Q1 : Prop :=
  ∀ (ℓ : ℕ) (n : Fin ℓ → ℕ) (k : ℕ)
    (M : Matrix (AsynchronySpectralRadius.Vtx n) (AsynchronySpectralRadius.Vtx n) ℝ)
    (δ : Fin ℓ → Fin ℓ → ℕ) (lambda : ℝ),
    AsynchronySpectralRadius.Admissible ℓ n k M δ lambda →
      AsynchronySpectralRadius.radius (AsynchronySpectralRadius.asyncMatrix M δ k) ≤
        ENNReal.ofReal (lambda ^ ((1 : ℝ) / (k + 1)))

/-- A uniformly subunit bound depending only on the original radius and maximum delay. -/
def AsynchronySpectralRadius.Q2 : Prop :=
  ∃ f : ℝ → ℕ → ℝ,
    (∀ lambda k, 0 < lambda → lambda < 1 → 0 < f lambda k ∧ f lambda k < 1) ∧
    ∀ (ℓ : ℕ) (n : Fin ℓ → ℕ) (k : ℕ)
      (M : Matrix (AsynchronySpectralRadius.Vtx n) (AsynchronySpectralRadius.Vtx n) ℝ)
      (δ : Fin ℓ → Fin ℓ → ℕ) (lambda : ℝ),
      AsynchronySpectralRadius.Admissible ℓ n k M δ lambda →
        AsynchronySpectralRadius.radius (AsynchronySpectralRadius.asyncMatrix M δ k) ≤ ENNReal.ofReal (f lambda k)

/-- At least one of the two proposed bounds for the price of asynchrony holds. -/
def wishpool_target_prop : Prop := AsynchronySpectralRadius.Q1 ∨ AsynchronySpectralRadius.Q2
