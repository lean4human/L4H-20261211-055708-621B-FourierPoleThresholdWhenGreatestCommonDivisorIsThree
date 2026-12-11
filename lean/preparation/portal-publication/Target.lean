import Mathlib

open scoped ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (_hk : 1 ≤ k) (hkn : k < n), Nat.gcd n k = 3 →
    ∀ α β : ℂ, ‖α‖ ^ 2 + ‖β‖ ^ 2 = 1 → (α = 0 ∨ β = 0) →
      letI : NeZero n := ⟨ne_of_gt (lt_of_le_of_lt (Nat.zero_le k) hkn)⟩
      let shift : Matrix (Fin n) (Fin n) ℂ :=
        Matrix.of fun i j => if i = j + 1 then 1 else 0
      let diagonalPart (X : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
        Matrix.diagonal fun i => X i i
      let tau (X : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
        ((n : ℂ) - (k : ℂ)) • diagonalPart X +
          Finset.sum (Finset.Icc 1 k) (fun i =>
            diagonalPart ((shift ^ i) * X * Matrix.conjTranspose (shift ^ i))) - X
      let fourier (r : ℕ) (j : Fin n) : ℂ :=
        Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (r : ℂ) * ((j : ℕ) : ℂ) / 3) /
          (Real.sqrt (n : ℝ) : ℂ)
      let v (j : Fin n) : ℂ := α * fourier 1 j + β * fourier 2 j
      let hadamard (X : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
        Matrix.hadamard (Matrix.vecMulVec v (star v)) X
      IsGreatest
        {lam : ℝ | 0 ≤ lam ∧
          ∀ X : Matrix (Fin n) (Fin n) ℂ, X.PosSemidef →
            (tau X - (lam : ℂ) • hadamard X).PosSemidef}
        ((n : ℝ) - (k : ℝ))
