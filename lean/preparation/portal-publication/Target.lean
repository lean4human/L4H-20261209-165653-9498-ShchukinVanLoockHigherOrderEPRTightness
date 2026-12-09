import Mathlib

/- The finite occupation-basis definitions follow TrureTuring,
   D5/S3/Quantum/FockSpace/HigherOrderEPRTightness.lean at
   0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- Squared Hilbert norm in the two-mode occupation basis. -/
noncomputable def HigherOrderEPRFiniteTarget.normSq (ψ : ℕ × ℕ →₀ ℂ) : ℝ :=
  ψ.sum fun _ z => ‖z‖ ^ 2

/-- The power of the annihilation operator of the first mode. -/
noncomputable def HigherOrderEPRFiniteTarget.annihilateA (n : ℕ) :
    (ℕ × ℕ →₀ ℂ) →ₗ[ℂ] (ℕ × ℕ →₀ ℂ) :=
  Finsupp.linearCombination ℂ fun p =>
    if n ≤ p.1 then Finsupp.single (p.1 - n, p.2)
      (Real.sqrt ((p.1.factorial : ℝ) / (p.1 - n).factorial) : ℂ) else 0

/-- The power of the creation operator of the second mode. -/
noncomputable def HigherOrderEPRFiniteTarget.createB (n : ℕ) :
    (ℕ × ℕ →₀ ℂ) →ₗ[ℂ] (ℕ × ℕ →₀ ℂ) :=
  Finsupp.linearCombination ℂ fun p =>
    Finsupp.single (p.1, p.2 + n)
      (Real.sqrt (((p.2 + n).factorial : ℝ) / p.2.factorial) : ℂ)

/-- The zero bound is tight for either sign and every positive order. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ σ : ℂ, (σ = 1 ∨ σ = -1) →
    ∀ ε : ℝ, 0 < ε → ∃ ψ : ℕ × ℕ →₀ ℂ,
      HigherOrderEPRFiniteTarget.normSq ψ = 1 ∧
        HigherOrderEPRFiniteTarget.normSq
          (HigherOrderEPRFiniteTarget.annihilateA n ψ +
            σ • HigherOrderEPRFiniteTarget.createB n ψ) < ε
