import Mathlib

def hardin233158RowLegal {k : ℕ} (r : Fin k → Fin 3) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r j).val + (r ⟨j.val + 1, h⟩).val ≠ 2

def hardin233158Compatible {k : ℕ} (r s : Fin k → Fin 3) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r ⟨j.val + 1, h⟩).val + (s j).val ≠ 2

def hardin233158Legal {k r : ℕ} (f : Fin r × Fin k → Fin 3) : Prop :=
  (∀ i, hardin233158RowLegal (fun j => f (i, j))) ∧
  (∀ (i : Fin r) (h : i.val + 1 < r),
    hardin233158Compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, h⟩, j)))

noncomputable def hardin233158Count (n : ℕ) : ℕ :=
  Nat.card {f : Fin 5 × Fin n → Fin 3 // hardin233158Legal f}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (hardin233158Count (n + 12) : ℤ) =
    16 * (hardin233158Count (n + 11) : ℤ) -
    64 * (hardin233158Count (n + 10) : ℤ) +
    76 * (hardin233158Count (n + 9) : ℤ) +
    17 * (hardin233158Count (n + 8) : ℤ) -
    84 * (hardin233158Count (n + 7) : ℤ) +
    48 * (hardin233158Count (n + 6) : ℤ) -
    8 * (hardin233158Count (n + 5) : ℤ)
