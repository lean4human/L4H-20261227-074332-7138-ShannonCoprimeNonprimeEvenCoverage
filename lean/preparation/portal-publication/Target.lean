import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Order.Lattice.Nat

noncomputable def shannonNext (xs : List ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧
    Nat.Coprime (xs.sum + k) (xs.prod * k) ∧
    ¬ Nat.Prime (xs.sum + k) ∧ ¬ Nat.Prime (xs.prod * k)}

noncomputable def shannonPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | n + 2 =>
    let xs := shannonPrefix (n + 1)
    shannonNext xs :: xs

noncomputable def shannonTerm (n : ℕ) : ℕ :=
  (shannonPrefix n).headD 0

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k → k % 2 = 0 → ∃ n : ℕ, 1 ≤ n ∧ shannonTerm n = k
