import Mathlib

def linFuAvoidsVincular2314 {n : ℕ} (w : Fin n → ℕ) : Prop :=
  ¬ ∃ i j k l : Fin n,
    j.val = i.val + 1 ∧ j < k ∧ k < l ∧ w k < w i ∧ w i < w j ∧ w j < w l

def linFuAvoidsVincular120 {n : ℕ} (w : Fin n → ℕ) : Prop :=
  ¬ ∃ i j k : Fin n,
    j.val = i.val + 1 ∧ j < k ∧ w k < w i ∧ w i < w j

def linFuPermutationWord {n : ℕ} (p : Equiv.Perm (Fin n)) (i : Fin n) : ℕ :=
  (p i).val + 1

def linFuInversionWord {n : ℕ} (e : (i : Fin n) → Fin (i.val + 1)) (i : Fin n) : ℕ :=
  (e i).val

noncomputable def linFuRightToLeftMaxima {n : ℕ} (w : Fin n → ℕ) : ℕ :=
  Nat.card {i : Fin n // ∀ j : Fin n, i < j → w j < w i}

noncomputable def linFuRightToLeftMinima {n : ℕ} (w : Fin n → ℕ) : ℕ :=
  Nat.card {i : Fin n // ∀ j : Fin n, i < j → w i < w j}

-- The length n + 1 ranges over all positive lengths.
def wishpool_target_prop : Prop :=
  ∀ n a b : ℕ,
    Nat.card {p : Equiv.Perm (Fin (n + 1)) //
      let w := linFuPermutationWord p
      linFuAvoidsVincular2314 w ∧
        n + 1 - w (Fin.last n) = a ∧ linFuRightToLeftMaxima w = b} =
    Nat.card {e : (i : Fin (n + 1)) → Fin (i.val + 1) //
      let w := linFuInversionWord e
      linFuAvoidsVincular120 w ∧
        w (Fin.last n) = a ∧ linFuRightToLeftMinima w = b}
