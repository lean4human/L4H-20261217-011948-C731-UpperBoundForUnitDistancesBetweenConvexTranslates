import Mathlib

private abbrev Plane := EuclideanSpace ℝ (Fin 2)

private def translate (body : Set Plane) (site : Plane) : Set Plane :=
  {p | ∃ q ∈ body, p = q + site}

private noncomputable def setDistance (A B : Set Plane) : ℝ :=
  sInf {r : ℝ | ∃ a ∈ A, ∃ b ∈ B, dist a b = r}

private def IsPacking {n : ℕ} (body : Set Plane) (sites : Fin n → Plane) : Prop :=
  body.Nonempty ∧ IsCompact body ∧ Convex ℝ body ∧ Function.Injective sites ∧
    ∀ i j, i ≠ j → Disjoint (translate body (sites i)) (translate body (sites j))

private noncomputable def unitPairCount {n : ℕ} (body : Set Plane)
    (sites : Fin n → Plane) : ℕ := by
  classical
  exact ((Finset.univ : Finset (Fin n × Fin n)).filter fun p =>
    p.1 < p.2 ∧ setDistance (translate body (sites p.1)) (translate body (sites p.2)) = 1).card

def wishpool_target_prop : Prop :=
  ∃ (K : ℝ) (N : ℕ), 0 < K ∧
    ∀ (n : ℕ), N ≤ n →
      ∀ (body : Set Plane) (sites : Fin n → Plane), IsPacking body sites →
        (unitPairCount body sites : ℝ) ≤ K * (n : ℝ) ^ (4 / 3 : ℝ)
