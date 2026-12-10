import Mathlib

open Matrix
open scoped BigOperators

/-- The heights of the site basis letters u, f, d in that order. -/
def motzkinHeight : Fin 3 → ℤ := ![1, 0, -1]

/-- The local raising matrix in (2.1). -/
def motzkinSpinRaise : Matrix (Fin 3) (Fin 3) ℂ := !![0, 1, 0; 0, 0, 1; 0, 0, 0]

/-- The local lowering matrix in (2.1). -/
def motzkinSpinLower : Matrix (Fin 3) (Fin 3) ℂ := !![0, 0, 0; 1, 0, 0; 0, 1, 0]

/-- The local powers in (3.7), for exponents from −2 to 2. -/
def motzkinSpinPower : Fin 5 → Matrix (Fin 3) (Fin 3) ℂ
  | 0 => motzkinSpinLower ^ 2
  | 1 => motzkinSpinLower
  | 2 => 1
  | 3 => motzkinSpinRaise
  | 4 => motzkinSpinRaise ^ 2

def motzkinExponent (r : Fin 5) : ℤ := r.val - 2

/-- Apply A on the indicated site and the identity on all other sites. -/
def motzkinOnSite {N : ℕ} (i : Fin N) (A : Matrix (Fin 3) (Fin 3) ℂ) :
    Matrix (Fin N → Fin 3) (Fin N → Fin 3) ℂ :=
  fun a b => if ∀ j, j ≠ i → a j = b j then A (a i) (b i) else 0

/-- The operator Σ⁺ for e = 1 and Σ⁻ for e = −1 in (3.7). -/
noncomputable def motzkinSigma (N : ℕ) (e : ℤ) : Matrix (Fin N → Fin 3) (Fin N → Fin 3) ℂ :=
  ∑ r ∈ (Finset.univ.filter fun r : Fin N → Fin 5 => ∑ i, motzkinExponent (r i) = e),
    (List.ofFn fun i => motzkinOnSite i (motzkinSpinPower (r i))).prod

def motzkinTotalHeight {N : ℕ} (a : Fin N → Fin 3) : ℤ := ∑ i, motzkinHeight (a i)

def motzkinPairKet (x y : Fin 3) : Fin 3 × Fin 3 → ℂ := Pi.single (x, y) 1

/-- For each real difference vector w in (2.4), this gives the projector ½ |w⟩⟨w|. -/
noncomputable def motzkinDifferenceProjector (w : Fin 3 × Fin 3 → ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  (1 / 2 : ℂ) • Matrix.vecMulVec w w

/-- The local projector Π = U + D + F from (2.4). -/
noncomputable def motzkinLocalProjector : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  motzkinDifferenceProjector (motzkinPairKet 0 1 - motzkinPairKet 1 0) +
    motzkinDifferenceProjector (motzkinPairKet 2 1 - motzkinPairKet 1 2) +
    motzkinDifferenceProjector (motzkinPairKet 0 2 - motzkinPairKet 1 1)

/-- The first factor acts on i and the second acts on j. -/
def motzkinOnPair {N : ℕ} (i j : Fin N)
    (P : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) :
    Matrix (Fin N → Fin 3) (Fin N → Fin 3) ℂ :=
  fun a b => if ∀ k, k ≠ i → k ≠ j → a k = b k then P (a i, a j) (b i, b j) else 0

/-- The periodic Hamiltonian in (3.1), with the closing bond ordered from N to 1. -/
noncomputable def motzkinHamiltonian (N : ℕ) : Matrix (Fin N → Fin 3) (Fin N → Fin 3) ℂ :=
  ∑ i : Fin N, motzkinOnPair i (finRotate N i) motzkinLocalProjector

/-- The sum of all basis words with total height m. -/
def motzkinSectorVector (N : ℕ) (m : ℤ) : (Fin N → Fin 3) → ℂ :=
  fun a => if motzkinTotalHeight a = m then 1 else 0

/-- Conjecture 2 of arXiv:2504.00835v3, equations (3.5)–(3.7). -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 2 ≤ N →
    motzkinSigma N 1 * motzkinHamiltonian N = motzkinHamiltonian N * motzkinSigma N 1 ∧
    motzkinSigma N (-1) * motzkinHamiltonian N = motzkinHamiltonian N * motzkinSigma N (-1) ∧
      (∀ m : ℤ, -(N : ℤ) ≤ m → m < N →
        ∃ c : ℂ, c ≠ 0 ∧ motzkinSigma N 1 *ᵥ motzkinSectorVector N m =
          c • motzkinSectorVector N (m + 1)) ∧
      (∀ m : ℤ, -(N : ℤ) < m → m ≤ N →
        ∃ c : ℂ, c ≠ 0 ∧ motzkinSigma N (-1) *ᵥ motzkinSectorVector N m =
          c • motzkinSectorVector N (m - 1)) ∧
      motzkinSigma N 1 *ᵥ motzkinSectorVector N N = 0 ∧
      motzkinSigma N (-1) *ᵥ motzkinSectorVector N (-N) = 0
