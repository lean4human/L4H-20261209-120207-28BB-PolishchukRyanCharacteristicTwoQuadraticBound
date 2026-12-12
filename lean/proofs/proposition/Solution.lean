-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.LinearAlgebra.PolishchukRyanCharTwo

theorem wishpool_solution : wishpool_target_prop := by
  intro k _ _ R
  let n := R + 1
  let q := 3 ^ n
  have hPrimePower : IsPrimePow q := ⟨3, n, Nat.prime_three.prime, Nat.succ_pos R, rfl⟩
  have hOdd : Odd q := (show Odd (3 : ℕ) from ⟨1, rfl⟩).pow
  have hLarge : R < q :=
    (Nat.lt_succ_self R).trans_le
      ((Nat.lt_two_pow_self (n := n)).le.trans (Nat.pow_le_pow_left (by decide) n))
  obtain ⟨P, G, _, _, _, _, A, _, hPair, hDistinct, _, hReverse⟩ :=
    PolishchukRyan.charTwo_one_sided_lower_bound k q hPrimePower hOdd
  let ρ : G →* ((P → k) ≃ₗ[k] (P → k)) := PolishchukRyan.permutationRepresentation k
  refine ⟨q, P → k, inferInstance, inferInstance, inferInstance, hLarge, ?_⟩
  refine ⟨G, inferInstance, inferInstance, ρ, A, hDistinct, hPair, ?_⟩
  intro W hInvariant hSmall
  apply hReverse W ?_ hSmall
  intro g w hw
  change ρ g w ∈ W
  rw [← hInvariant g]
  exact ⟨w, hw, rfl⟩
