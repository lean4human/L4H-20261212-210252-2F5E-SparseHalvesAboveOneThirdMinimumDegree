import Mathlib

def HasSparseHalf {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ S : Finset (Fin n), S.card = n / 2 ∧
    50 * (G.induce (↑S : Set (Fin n))).edgeSet.ncard ≤ n ^ 2

def OneThirdMinimumDegree {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ u, n < 3 * (G.neighborSet u).ncard

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.CliqueFree 3 →
    OneThirdMinimumDegree G → HasSparseHalf G
