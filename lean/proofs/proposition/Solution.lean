import Target

/-- An irreducible permutation of size 12 fixed by the second iterate of `theta`. -/
private def counterexample : List ℕ :=
  [3, 6, 11, 9, 7, 10, 4, 12, 8, 5, 2, 1]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hSize : 10 ≤ (12 : ℕ) := by decide
  have hPerm : counterexample.Perm (List.range' 1 12) := by decide
  have hIrreducible : ArcherLaudoneThetaSquare.Irreducible counterexample := by
    unfold ArcherLaudoneThetaSquare.Irreducible
    decide
  have hFixed :
      ArcherLaudoneThetaSquare.theta (ArcherLaudoneThetaSquare.theta counterexample) =
        counterexample := by decide
  exact h 12 hSize counterexample hPerm hIrreducible hFixed
