-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV43

open NormedSpace
open scoped ComplexOrder

private theorem evalWord_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) (w : List Bool) :
    Hagele43.evalWord A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [Hagele43.evalWord, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro d _ H K hH hK
  have hWords : Hagele43.words 4 3 = RefinedBMV.balancedWords 4 3 := by
    simp only [Hagele43.words, RefinedBMV.balancedWords, List.map_cons, List.map_nil,
      List.cons_append, List.nil_append]
  have h := RefinedBMV.L43_all H K hH hK
  rw [RefinedBMV.mean43_eq_enumerated] at h
  simpa only [Hagele43.meanTrace, hWords, evalWord_eq] using (Complex.le_def.mp h).1
