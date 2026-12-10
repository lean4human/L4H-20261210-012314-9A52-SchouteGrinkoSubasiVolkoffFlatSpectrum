import Mathlib

/- Definitions adapted from TrureTuring at 127a4c4469f9961df7d842b65d95551a569210a7.
   The coefficient is from DampedSpinKernelPositivityRefutation.lean.
   The coherent sum and proposition are from SGVFlatSpectrum.lean. -/

open scoped BigOperators

/-- Admissibility of doubled spin and magnetic quantum numbers. -/
def SGVFlatSpectrumTarget.SpinValid (j m : ℤ) : Prop := 0 ≤ j ∧ -j ≤ m ∧ m ≤ j ∧ (j - m) % 2 = 0

/-- All selection rules, including the triangle and parity conditions. -/
def SGVFlatSpectrumTarget.CGValid (j₁ m₁ j₂ m₂ J M : ℤ) : Prop :=
  SGVFlatSpectrumTarget.SpinValid j₁ m₁ ∧ SGVFlatSpectrumTarget.SpinValid j₂ m₂ ∧
  SGVFlatSpectrumTarget.SpinValid J M ∧ M = m₁ + m₂ ∧
  J ≤ j₁ + j₂ ∧ j₁ - j₂ ≤ J ∧ j₂ - j₁ ≤ J ∧ (j₁ + j₂ + J) % 2 = 0

/- The Condon–Shortley Clebsch–Gordan coefficient from Racah's formula.
   Every argument is doubled. The prefactor combines two square roots.
   The sum omits terms with negative factorial arguments. -/
open scoped Classical in
noncomputable def SGVFlatSpectrumTarget.CG (j₁ m₁ j₂ m₂ J M : ℤ) : ℝ :=
  if SGVFlatSpectrumTarget.CGValid j₁ m₁ j₂ m₂ J M then
    let fac (a : ℤ) : ℝ := (a.toNat.factorial : ℝ)
    let A := (j₁ + j₂ - J) / 2
    let B := (j₁ - m₁) / 2
    let C := (j₂ + m₂) / 2
    let D := (J - j₂ + m₁) / 2
    let E := (J - j₁ - m₂) / 2
    Real.sqrt (((J + 1 : ℤ) : ℝ) *
      fac ((J + j₁ - j₂) / 2) * fac ((J - j₁ + j₂) / 2) * fac A /
      fac ((j₁ + j₂ + J) / 2 + 1) *
      fac ((J + M) / 2) * fac ((J - M) / 2) *
      fac ((j₁ + m₁) / 2) * fac B * fac C * fac ((j₂ - m₂) / 2)) *
      ∑ z ∈ Finset.range (A.toNat + 1),
        if (z : ℤ) ≤ A ∧ (z : ℤ) ≤ B ∧ (z : ℤ) ≤ C ∧
          0 ≤ D + z ∧ 0 ≤ E + z then
          (-1 : ℝ) ^ z /
            (fac z * fac (A - z) * fac (B - z) * fac (C - z) *
              fac (D + z) * fac (E + z))
        else 0
  else 0

/-- The coherent magnetic sum with tj = 2j and m = j - i for i = 0, …, 2j. -/
noncomputable def SGVFlatSpectrumTarget.S (tj J : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (tj + 1),
    SGVFlatSpectrumTarget.CG
      tj ((tj : ℤ) - 2 * i) tj (2 * (i : ℤ) - tj) (2 * J) 0

/-- Conjecture 4.6 in the form of Eq. (183). The index k represents j = n/2 - k. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ q : ℕ → ℝ,
    (∀ k ≤ n / 2, 0 ≤ q k) ∧ (∑ k ∈ Finset.range (n / 2 + 1), q k) = 1 ∧
    ∀ J ≤ n, J % 2 = n % 2 →
      (2 * (J : ℝ) + 1) / (Nat.choose (n + 2) 2 : ℝ) =
        ∑ k ∈ Finset.range (n / 2 + 1),
          if J ≤ n - 2 * k then
            q k / ((n - 2 * k : ℕ) + 1 : ℝ) * (SGVFlatSpectrumTarget.S (n - 2 * k) J) ^ 2
          else 0
