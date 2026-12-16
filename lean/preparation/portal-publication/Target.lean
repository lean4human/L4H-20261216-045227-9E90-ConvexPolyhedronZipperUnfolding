import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.Data.List.Chain

abbrev Plane77 := EuclideanSpace ℝ (Fin 2)
abbrev Space77 := EuclideanSpace ℝ (Fin 3)

def vertices77 (V : Set Space77) : Prop :=
  V.Finite ∧ (interior (convexHull ℝ V)).Nonempty ∧
  ∀ v ∈ V, v ∉ convexHull ℝ (V \ {v})

def disk77 : Set Plane77 := {p | ∀ i, 0 ≤ p i ∧ p i ≤ 1}

noncomputable def flip77 (p : Plane77) : Plane77 := !₂[p 1, p 0]

def development77 (V : Set Space77) (X : Plane77 → Space77) (Y : Plane77 → Plane77) : Prop :=
  X '' disk77 = frontier (convexHull ℝ V) ∧
  V ⊆ X '' frontier disk77 ∧
  (∀ a ∈ disk77, ∀ b ∈ disk77,
    X a = X b ↔ a = b ∨ (a ∈ frontier disk77 ∧ b = flip77 a)) ∧
  (∀ a ∈ interior disk77, ∀ b ∈ disk77, Y a = Y b → a = b) ∧
  ∃ C : Set (Set Plane77), C.Finite ∧ ⋃₀ C = disk77 ∧
    ∀ T ∈ C, (interior T).Nonempty ∧
      (∃ a b c : Plane77, T = convexHull ℝ {a,b,c}) ∧
      (∃ F : Plane77 →ᵃ[ℝ] Space77, Set.EqOn X F T) ∧
      (∃ F : Plane77 →ᵃ[ℝ] Plane77, Set.EqOn Y F T) ∧
      ∀ a ∈ T, ∀ b ∈ T, dist (X a) (X b) = dist (Y a) (Y b)

def wishpool_target_prop : Prop :=
  ∀ V, vertices77 V → ∃ X Y, development77 V X Y