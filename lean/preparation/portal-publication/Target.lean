import Mathlib

open scoped Classical

def wishpool_target_prop : Prop :=
  let Plane := EuclideanSpace ℝ (Fin 2)
  let pinnedCount (A : Finset Plane) (x : Plane) : ℕ :=
    ((A.erase x).image (fun y => dist x y)).card
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, 2 ≤ N ∧ ∀ A : Finset Plane, N ≤ A.card →
      ∃ x ∈ A, (A.card : ℝ) ^ (1 - ε) ≤ (pinnedCount A x : ℝ)
