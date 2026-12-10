import Mathlib

/-- Horizontal and antidiagonal neighbors have value sum different from two. -/
def hardinA233152Legal {n : ℕ} (f : Fin n × Fin 5 → Fin 3) : Prop :=
  (∀ (i : Fin n) (j : Fin 5) (hj : j.val + 1 < 5),
    (f (i, j)).val + (f (i, ⟨j.val + 1, hj⟩)).val ≠ 2) ∧
  (∀ (i : Fin n) (hi : i.val + 1 < n) (j : Fin 5) (hj : j.val + 1 < 5),
    (f (i, ⟨j.val + 1, hj⟩)).val + (f (⟨i.val + 1, hi⟩, j)).val ≠ 2)

/-- Count every legal array of height n and width five. -/
noncomputable def hardinA233152Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun f : Fin n × Fin 5 → Fin 3 => hardinA233152Legal f)).card

/-- OEIS A233152, FORMULA. The first left-hand index is three. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (hardinA233152Count (n + 3) : ℤ) =
    15 * (hardinA233152Count (n + 2) : ℤ) - 18 * (hardinA233152Count (n + 1) : ℤ)
