import Mathlib

def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n →
    let Left : Type := {i : Fin m // 0 < i.val}
    let Config : Type := (Left → Fin n) × (Fin n → Fin m)
    let recurrent : Config → Prop := fun c =>
      ∃ orient : Fin m → Fin n → Bool,
        (∀ i : Left,
          (Finset.univ.filter (fun j : Fin n => orient i.val j = true)).card ≤
            (c.1 i).val) ∧
        (∀ j : Fin n,
          (Finset.univ.filter (fun i : Fin m => orient i j = false)).card ≤
            (c.2 j).val)
    let lacking : Config → ℕ := fun c =>
      (Finset.univ.sum (fun i : Left => n - (c.1 i).val - 1)) +
        (Finset.univ.sum (fun j : Fin n => m - (c.2 j).val - 1))
    let coeff : ℕ → ℕ := fun k =>
      Nat.card {c : Config // recurrent c ∧ lacking c = k}
    ∃ peak : ℕ,
      (∀ k : ℕ, k < peak → coeff k ≤ coeff (k + 1)) ∧
      (∀ k : ℕ, peak ≤ k → coeff (k + 1) ≤ coeff k)
