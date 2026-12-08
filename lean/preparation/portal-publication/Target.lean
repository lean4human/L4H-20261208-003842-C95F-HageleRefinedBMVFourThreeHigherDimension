import Mathlib.Analysis.Normed.Algebra.MatrixExponential

/-!
The word enumeration and evaluation are adapted from trureturing, Apache-2.0.
Source: D5/S3/Quantum/Analysis/RefinedBMVWords.lean at
5946c2135a8058501e3e5253290a7f766ae1443c.
-/

open NormedSpace

/-- Generate the ordered words with a given number of first and second letters.
The Boolean letters true and false represent the first and second matrices. -/
def Hagele43.words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (words 0 b).map (false :: ·)
  | a + 1, 0 => (words a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (words a (b + 1)).map (true :: ·) ++ (words (a + 1) b).map (false :: ·)

/-- Multiply the matrices in the order of the letters. -/
noncomputable def Hagele43.evalWord {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * evalWord A B w
  | false :: w => B * evalWord A B w

/-- The unnormalized traces of all 35 words, averaged over the words. -/
noncomputable def Hagele43.meanTrace {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℂ :=
  ((Hagele43.words 4 3).map (fun w => Matrix.trace (Hagele43.evalWord A B w))).sum / 35

/-- The high-dimensional (4,3) case of Hägele's equation (1), §7(iii). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 4 ≤ d → ∀ (H K : Matrix (Fin d) (Fin d) ℂ),
    H.IsHermitian → K.IsHermitian →
    (Matrix.trace (exp ((4 : ℝ) • H + (3 : ℝ) • K))).re ≤
      (Hagele43.meanTrace (exp H) (exp K)).re
