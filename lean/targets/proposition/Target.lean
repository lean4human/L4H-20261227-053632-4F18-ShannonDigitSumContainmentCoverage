import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Order.Lattice.Nat

def shannonContains (s k : ℕ) : Prop :=
  ∀ d ∈ Nat.digits 10 s, d ∈ Nat.digits 10 k

noncomputable def shannonChoice (xs : List ℕ) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ k ∉ xs ∧ shannonContains xs.sum k}

noncomputable def shannonDigitsPrefix : ℕ → List ℕ
  | 0 => []
  | 1 => [1]
  | n + 2 =>
    let xs := shannonDigitsPrefix (n + 1)
    shannonChoice xs :: xs

noncomputable def shannonDigitsTerm (n : ℕ) : ℕ :=
  (shannonDigitsPrefix n).headD 0

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∃ n : ℕ, 1 ≤ n ∧ shannonDigitsTerm n = m
