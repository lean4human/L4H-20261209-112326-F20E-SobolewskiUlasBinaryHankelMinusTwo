import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Nat.Digits.Defs

/-- The weighted sum of binary digits, starting with the least significant digit. -/
def SobolewskiUlasBinaryHankelMinusTwo.digitSum (u : ℕ) (t : ℤ) : ℤ :=
  ((Nat.digits 2 u).mapIdx fun j d => (d : ℤ) * t ^ j).sum

/-- The Hankel determinant of the weighted binary digit sums. -/
def SobolewskiUlasBinaryHankelMinusTwo.hankel (n : ℕ) (t : ℤ) : ℤ :=
  (Matrix.of fun i j : Fin n => digitSum (i + j) t).det

/-- The ceiling of 2^(k+2)/3. -/
def SobolewskiUlasBinaryHankelMinusTwo.threshold (k : ℕ) : ℕ :=
  (2 ^ (k + 2) + 2) / 3

open SobolewskiUlasBinaryHankelMinusTwo

/-- Sobolewski–Ulas Conjecture 5.7 for the primitive second root of unity. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    (hankel n (-2) ≠ 0 ↔
      ∃ k : ℕ, n + 1 = threshold k ∨ n = threshold k ∨ n = threshold k + 1)
