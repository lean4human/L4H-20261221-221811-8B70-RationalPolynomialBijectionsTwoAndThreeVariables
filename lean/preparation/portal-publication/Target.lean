import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.Rat.Defs

def hasRationalPolynomialBijection (n : ℕ) : Prop :=
  ∃ P : MvPolynomial (Fin n) ℚ,
    Function.Bijective (fun x : Fin n → ℚ => MvPolynomial.eval x P)

def wishpool_target_prop : Prop :=
  ¬ hasRationalPolynomialBijection 2 → ¬ hasRationalPolynomialBijection 3
