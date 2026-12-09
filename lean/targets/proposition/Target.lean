import Mathlib

/-!
The whole-carrier conjugation and good-map definitions are adapted from
Trureturing (Apache-2.0), `D5/S3/FiniteGroups/Quandles/ConjugationSubquandle.lean`
and `TaThreeInvariantRefutation.lean` at 837f9c718ae0607cf45876459311ba4677717d22.
-/

/-- Conjugation by `x` in the whole-group quandle of Ta, Example 2.6. -/
private def wholeConj {G : Type*} [Group G] [Fintype G]
    (x y : (Finset.univ : Finset G)) : (Finset.univ : Finset G) :=
  ⟨x.val * y.val * x.val⁻¹, Finset.mem_univ _⟩

/-- The number of good involutions of the whole conjugation quandle.
The two inverse laws express `s_(ρ x) = (s_x)⁻¹` in Definition 3.8. -/
private noncomputable def wholeGoodCount (G : Type*) [Group G] [Fintype G] : ℕ :=
  let X : Finset G := Finset.univ
  Nat.card {ρ : X → X // Function.Involutive ρ ∧ ∀ x : X,
    ρ ∘ wholeConj x = wholeConj x ∘ ρ ∧
      Function.LeftInverse (wholeConj (ρ x)) (wholeConj x) ∧
      Function.RightInverse (wholeConj (ρ x)) (wholeConj x)}

/-- The determination assertion in Ta, Problem 11.6. -/
def wishpool_target_prop : Prop :=
  ∀ (G K : Type) [Group G] [Group K] [Fintype G] [Fintype K]
    [DecidableEq G] [DecidableEq K],
    (∃ x y : G, x * y ≠ y * x) → (∃ x y : K, x * y ≠ y * x) →
    Nat.card G = Nat.card K →
    Nat.card (Subgroup.center G) = Nat.card (Subgroup.center K) →
    Nat.card (ConjClasses G) = Nat.card (ConjClasses K) →
    wholeGoodCount G = wholeGoodCount K
