import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker Matrix

abbrev QutritASAPPT.LocalMatrix := Matrix (Fin 3) (Fin 3) ℂ

abbrev QutritASAPPT.PairMatrix := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ

/-- A finite convex combination of products of local density matrices. -/
def QutritASAPPT.separable (σ : QutritASAPPT.PairMatrix) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (A B : Fin k → QutritASAPPT.LocalMatrix),
    (∀ i, 0 ≤ p i) ∧
      (∑ i, p i) = 1 ∧
      (∀ i, (A i).PosSemidef ∧ (A i).trace = 1 ∧
        (B i).PosSemidef ∧ (B i).trace = 1) ∧
      σ = ∑ i, p i • (A i ⊗ₖ B i)

/-- Transpose the second tensor factor in the standard product basis. -/
def QutritASAPPT.partialTranspose (σ : QutritASAPPT.PairMatrix) :
    QutritASAPPT.PairMatrix :=
  fun i j => σ (i.1, j.2) (j.1, i.2)

def QutritASAPPT.absolutelySeparable (ρ : QutritASAPPT.PairMatrix) : Prop :=
  ∀ U : Matrix.unitaryGroup (Fin 3 × Fin 3) ℂ,
    QutritASAPPT.separable (U.val * ρ * U.valᴴ)

def QutritASAPPT.absolutelyPPT (ρ : QutritASAPPT.PairMatrix) : Prop :=
  ∀ U : Matrix.unitaryGroup (Fin 3 × Fin 3) ℂ,
    (QutritASAPPT.partialTranspose (U.val * ρ * U.valᴴ)).PosSemidef

/-- The absolutely separable and absolutely PPT sets of two-qutrit states coincide. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : QutritASAPPT.PairMatrix, ρ.PosSemidef → ρ.trace = 1 →
    (QutritASAPPT.absolutelySeparable ρ ↔ QutritASAPPT.absolutelyPPT ρ)
