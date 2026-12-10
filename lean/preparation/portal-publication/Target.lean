import Mathlib

open scoped BigOperators

/-- The k-th complex moment of a finite set. -/
def MisawaNishimuraHarmonicStrengthPair.momentSum (X : Finset ℂ) (k : ℕ) : ℂ :=
  ∑ x ∈ X, x ^ k

/-- The full set of vanishing moment degrees. -/
def MisawaNishimuraHarmonicStrengthPair.harmonicStrength (X : Finset ℂ) : Set ℕ :=
  {k | MisawaNishimuraHarmonicStrengthPair.momentSum X k = 0}

/-- Every point of the set has modulus one. -/
def MisawaNishimuraHarmonicStrengthPair.OnUnitCircle (X : Finset ℂ) : Prop :=
  ∀ x ∈ X, ‖x‖ = 1

/-- The least attainable cardinality for an exact harmonic strength. -/
noncomputable def MisawaNishimuraHarmonicStrengthPair.minimumSize (T : Set ℕ) : ℕ :=
  sInf {n : ℕ | ∃ X : Finset ℂ,
    MisawaNishimuraHarmonicStrengthPair.OnUnitCircle X ∧
    MisawaNishimuraHarmonicStrengthPair.harmonicStrength X = T ∧ X.card = n}

/-- Misawa–Nishimura, arXiv:2505.06893v2, Conjecture 3.3. -/
def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, 1 < p → 1 < q → p ≠ q →
    MisawaNishimuraHarmonicStrengthPair.minimumSize {p, q} = 5
