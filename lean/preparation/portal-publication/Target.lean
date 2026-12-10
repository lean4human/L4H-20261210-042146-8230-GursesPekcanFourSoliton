import Mathlib.Algebra.Group.Prod
import Mathlib.Data.Real.Basic

/- Definitions adapted from TrureTuring at 60e05b8f00446405fcf3d4251896a4c004852ef7.
   D5/S3/FluidDynamics/Solitons/GursesPekcanFourSoliton.lean
   The fifth term of (1.5) uses the sign pattern (+, +, +, -). -/

def GursesPekcanFourSolitonTarget.hirotaP (α₁ α₂ : ℝ) (m : ℕ) (p : ℝ × ℝ × ℝ) : ℝ :=
  p.1 * (p.1 ^ 3 + α₁ * p.2.1 + α₂ * p.2.2) ^ m

def GursesPekcanFourSolitonTarget.dispersion (α₁ α₂ : ℝ) (p : ℝ × ℝ × ℝ) : Prop :=
  p.1 ^ 3 + α₁ * p.2.1 + α₂ * p.2.2 = 0

def GursesPekcanFourSolitonTarget.fourSC {E : Type*} [AddCommGroup E] (P : E → ℝ) (p : Fin 4 → E) : ℝ :=
  P (p 0 - p 1) * P (p 0 - p 2) * P (p 0 - p 3) * P (p 1 - p 2) * P (p 1 - p 3) *
      P (p 2 - p 3) * P (p 0 + p 1 + p 2 + p 3)
    - P (p 1 - p 2) * P (p 1 - p 3) * P (p 2 - p 3) * P (p 0 + p 2) * P (p 0 + p 1) *
      P (p 0 + p 3) * P (p 0 - p 1 - p 2 - p 3)
    - P (p 0 - p 2) * P (p 0 - p 3) * P (p 2 - p 3) * P (p 0 + p 1) * P (p 1 + p 2) *
      P (p 1 + p 3) * P (p 0 - p 1 + p 2 + p 3)
    - P (p 0 - p 1) * P (p 0 - p 3) * P (p 1 - p 3) * P (p 0 + p 2) * P (p 1 + p 2) *
      P (p 2 + p 3) * P (p 0 + p 1 - p 2 + p 3)
    - P (p 0 - p 1) * P (p 0 - p 2) * P (p 1 - p 2) * P (p 0 + p 3) * P (p 1 + p 3) *
      P (p 2 + p 3) * P (p 0 + p 1 + p 2 - p 3)
    + P (p 0 - p 1) * P (p 2 - p 3) * P (p 0 + p 2) * P (p 0 + p 3) * P (p 1 + p 2) *
      P (p 1 + p 3) * P (p 0 + p 1 - p 2 - p 3)
    + P (p 0 - p 2) * P (p 1 - p 3) * P (p 0 + p 1) * P (p 0 + p 3) * P (p 1 + p 2) *
      P (p 2 + p 3) * P (p 0 - p 1 + p 2 - p 3)
    + P (p 0 - p 3) * P (p 1 - p 2) * P (p 0 + p 1) * P (p 0 + p 2) * P (p 1 + p 3) *
      P (p 2 + p 3) * P (p 0 - p 1 - p 2 + p 3)

/-- Gürses and Pekcan, arXiv:2511.18466v1, Lemma 2.3. -/
def wishpool_target_prop : Prop :=
  (∀ α₁ α₂ : ℝ, (α₁, α₂) ≠ (0, 0) → ∀ p : Fin 4 → ℝ × ℝ × ℝ,
      (∀ i, GursesPekcanFourSolitonTarget.dispersion α₁ α₂ (p i)) → GursesPekcanFourSolitonTarget.fourSC (GursesPekcanFourSolitonTarget.hirotaP α₁ α₂ 1) p = 0) ∧
    ∀ α₁ α₂ : ℝ, (α₁, α₂) ≠ (0, 0) → ∀ k : ℕ, 1 ≤ k →
      ∃ p : Fin 4 → ℝ × ℝ × ℝ, (∀ i, GursesPekcanFourSolitonTarget.dispersion α₁ α₂ (p i)) ∧
        GursesPekcanFourSolitonTarget.fourSC (GursesPekcanFourSolitonTarget.hirotaP α₁ α₂ (2 * k + 1)) p ≠ 0
