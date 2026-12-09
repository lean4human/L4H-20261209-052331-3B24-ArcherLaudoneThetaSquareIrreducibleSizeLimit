import Mathlib.Data.List.GetD
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.List.Range
import Mathlib.Logic.Function.Iterate

/-- The image of the label `x` in a one-line permutation of `{1, …, n}`. -/
def ArcherLaudoneThetaSquare.image (p : List ℕ) (x : ℕ) : ℕ :=
  p.getD (x - 1) 0

/-- Read the cycle from `m` up to its first return to `m`. -/
def ArcherLaudoneThetaSquare.cycleFrom (p : List ℕ) (m : ℕ) : List ℕ :=
  m :: ((List.range p.length).map fun i => (image p)^[i + 1] m).takeWhile (· ≠ m)

/-- A cycle leader is the largest element of its cycle. -/
def ArcherLaudoneThetaSquare.IsLeader (p : List ℕ) (m : ℕ) : Prop :=
  ∀ y ∈ cycleFrom p m, y ≤ m

instance (p : List ℕ) (m : ℕ) : Decidable (ArcherLaudoneThetaSquare.IsLeader p m) := by
  unfold ArcherLaudoneThetaSquare.IsLeader
  infer_instance

/-- The fundamental bijection reads the cycles in increasing order of their leaders. -/
def ArcherLaudoneThetaSquare.theta (p : List ℕ) : List ℕ :=
  ((List.range' 1 p.length).filter fun m => decide (IsLeader p m)).flatMap (cycleFrom p)

/-- A permutation is irreducible if no nonempty proper prefix permutes the first labels. -/
def ArcherLaudoneThetaSquare.Irreducible (p : List ℕ) : Prop :=
  ∀ k ∈ List.range' 1 (p.length - 1), ¬ (p.take k).Perm (List.range' 1 k)

/-- Archer–Laudone, arXiv:2407.06338v1, the question after Proposition 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 10 ≤ n → ∀ p : List ℕ, p.Perm (List.range' 1 n) →
    ArcherLaudoneThetaSquare.Irreducible p →
    ArcherLaudoneThetaSquare.theta (ArcherLaudoneThetaSquare.theta p) ≠ p
