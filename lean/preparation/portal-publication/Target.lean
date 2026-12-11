import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let bell (n k : ℕ) (s : ℕ → ℝ) : ℝ :=
    let profiles : Finset (Fin (n - k + 1) → Fin (k + 1)) :=
      Finset.univ.filter fun j =>
        (∑ r : Fin (n - k + 1), (j r).val) = k ∧
        (∑ r : Fin (n - k + 1), (r.val + 1) * (j r).val) = n
    ∑ j ∈ profiles,
      ((k.factorial : ℝ) / (∏ r : Fin (n - k + 1), ((j r).val.factorial : ℝ))) *
        (∏ r : Fin (n - k + 1), s (r.val + 1) ^ (j r).val)
  let s₂ (k : ℕ) : ℝ := -(bernoulli k : ℝ) / (k : ℝ)
  let p (n : ℕ) (t : ℝ) : ℝ :=
    ∑ k ∈ Finset.range (n + 1),
      (-1 : ℝ)^k / (k.factorial : ℝ) * bell n k s₂ * t^k
  let r (α : ℝ) (l : ℕ) : ℝ :=
    (-1 : ℝ)^l * ((2 : ℝ)^l - 2 * Real.cos (2 * α)) / (l.factorial : ℝ)
  let c (α : ℝ) (j : ℕ) : ℝ :=
    (1 / (2 * Real.sin α)) * ∑ n ∈ Finset.range (j + 1),
      ((-1 : ℝ)^n * ((2 * n).factorial : ℝ) /
        ((16 : ℝ)^n * (n.factorial : ℝ)^2 * (Real.sin α)^(2 * n))) *
        bell j n (r α)
  let d (α : ℝ) (j k : ℕ) : ℝ :=
    if k = 0 then
      if j = 0 then 1 else 0
    else
      (1 / ((2 * j).factorial : ℝ)) * ∑ l ∈ Finset.Icc k j,
        ((Nat.choose (l - 1) (k - 1) : ℝ) * (-1 : ℝ)^(l - k) /
          ((4 : ℝ)^l * (Real.sin α)^(2 * l))) *
          ∑ v ∈ Finset.range (2 * l + 1),
            (-1 : ℝ)^v * (Nat.choose (2 * l) v : ℝ) * ((l : ℝ) - (v : ℝ))^(2 * j)
  let b (α : ℝ) (i k : ℕ) : ℝ :=
    ∑ j ∈ Finset.range (i / 2 + 1), d α (k + j) k * c α (i - 2 * j)
  let w (k : ℕ) : ℝ :=
    (∏ v ∈ Finset.range k, ((1 / 2 : ℝ) + (v : ℝ)))^2 / (k.factorial : ℝ)^2
  let secondLine (m : ℕ) (α : ℝ) : ℝ :=
    (1 / 2 : ℝ) * ∑ l ∈ Finset.range (m + 1),
      (-1 : ℝ)^l * (l.factorial : ℝ) * p (m - l) (-(m : ℝ)) *
        ∑ k ∈ Finset.range (l / 2 + 1), w k * b α (l - 2 * k) k
  ∀ (m : ℕ) (α : ℝ), 0 < α → α < Real.pi →
    (Odd m → secondLine m α = 0) ∧ (Even m → secondLine m α ≠ 0)
