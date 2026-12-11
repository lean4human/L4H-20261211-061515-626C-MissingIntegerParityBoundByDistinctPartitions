import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 10 < n →
    let partitions : Finset (Nat.Partition n) := Finset.univ
    let missing : Nat.Partition n → ℕ := fun p =>
      ((Finset.Ico (1 : ℕ) (p.parts.toFinset.sup id)).filter
        (fun a => a ∉ p.parts.toFinset)).card
    let evenCount := (partitions.filter (fun p => missing p % 2 = 0)).card
    let oddCount := (partitions.filter (fun p => missing p % 2 = 1)).card
    let distinctCount :=
      (partitions.filter (fun p => p.parts.toFinset.card = p.parts.card)).card
    (evenCount : ℤ) - (oddCount : ℤ) < (distinctCount : ℤ)
