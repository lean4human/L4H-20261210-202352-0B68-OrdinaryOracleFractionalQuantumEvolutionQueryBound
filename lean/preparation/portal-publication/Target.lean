import Mathlib

open Matrix
open scoped ComplexOrder ENNReal Kronecker MatrixOrder

abbrev OrdinaryFractionalEvolution.MatrixMap (A B R : Type*) [Semiring R] :=
  Matrix A A R →ₗ[R] Matrix B B R

/- The tensor product of matrix maps, with rows and columns indexed by the
   corresponding pairs of systems. -/
noncomputable def OrdinaryFractionalEvolution.kron
    {A B C D R : Type*} [Fintype A] [DecidableEq A] [Fintype B]
    [Fintype C] [Fintype D] [DecidableEq C] [CommSemiring R]
    (M₁ : OrdinaryFractionalEvolution.MatrixMap A B R)
    (M₂ : OrdinaryFractionalEvolution.MatrixMap C D R) :
    OrdinaryFractionalEvolution.MatrixMap (A × C) (B × D) R :=
  let h₁ := LinearMap.toMatrix
    (Module.Basis.tensorProduct (Matrix.stdBasis R A A) (Matrix.stdBasis R C C))
    (Module.Basis.tensorProduct (Matrix.stdBasis R B B) (Matrix.stdBasis R D D))
    (TensorProduct.map M₁ M₂)
  let r₁ := Equiv.prodProdProdComm B B D D
  let r₂ := Equiv.prodProdProdComm A A C C
  let h₂ := Matrix.reindex r₁ r₂ h₁
  Matrix.toLin (Matrix.stdBasis R (A × C) (A × C)) (Matrix.stdBasis R (B × D) (B × D)) h₂

noncomputable def OrdinaryFractionalEvolution.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open Classical MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

noncomputable def OrdinaryFractionalEvolution.conj
    {A B R : Type*} [Fintype A] [DecidableEq A] [Star R] [CommSemiring R]
    (M : Matrix B A R) : OrdinaryFractionalEvolution.MatrixMap A B R where
  toFun X := M * X * M.conjTranspose
  map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by rw [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]

/-- Unhalved diamond norm on channel differences, using an input-sized reference. -/
noncomputable def OrdinaryFractionalEvolution.diamondNorm
    {A B : Type} [Fintype A] [DecidableEq A] [Fintype B]
    (φ : OrdinaryFractionalEvolution.MatrixMap A B ℂ) : ℝ≥0∞ :=
  sSup {r | ∃ ρ : Matrix (A × A) (A × A) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧
      r = ENNReal.ofReal (OrdinaryFractionalEvolution.traceNorm
        (OrdinaryFractionalEvolution.kron φ
          (LinearMap.id : OrdinaryFractionalEvolution.MatrixMap A A ℂ) ρ))}

def OrdinaryFractionalEvolution.query {d : ℕ} (negative : Bool)
    (U : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  if negative then U.conjTranspose else U

def OrdinaryFractionalEvolution.run {d m N : ℕ}
    (W : Fin (N + 1) → Matrix.unitaryGroup (Fin (m + 1) × Fin d) ℂ)
    (negative : Fin N → Bool) (U : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin (m + 1) × Fin d) (Fin (m + 1) × Fin d) ℂ :=
  (List.ofFn (fun j : Fin N => j)).foldl
    (fun acc j => (W j.succ).val *
      ((1 : Matrix (Fin (m + 1)) (Fin (m + 1)) ℂ) ⊗ₖ
        OrdinaryFractionalEvolution.query (negative j) U) * acc)
    (W 0).val

def OrdinaryFractionalEvolution.initialization (d m : ℕ) :
    Matrix (Fin (m + 1) × Fin d) (Fin d) ℂ :=
  fun p j => if p.1 = 0 ∧ p.2 = j then 1 else 0

def OrdinaryFractionalEvolution.Successful {d m N : ℕ}
    (W : Fin (N + 1) → Matrix.unitaryGroup (Fin (m + 1) × Fin d) ℂ)
    (negative : Fin N → Bool) (t δ ε : ℝ) : Prop :=
  ∀ (U H : Matrix (Fin d) (Fin d) ℂ),
    U = NormedSpace.exp (Complex.I • H) →
    H.IsHermitian →
    (∀ x : ℝ, x ∈ spectrum ℝ H → δ ≤ x ∧ x < 2 * Real.pi) →
    OrdinaryFractionalEvolution.diamondNorm
      (OrdinaryFractionalEvolution.conj
          (OrdinaryFractionalEvolution.run W negative U *
            OrdinaryFractionalEvolution.initialization d m) -
        OrdinaryFractionalEvolution.conj
          (OrdinaryFractionalEvolution.initialization d m *
            NormedSpace.exp (((t : ℂ) * Complex.I) • H))) ≤ ENNReal.ofReal ε

/-- The positive answer to the uncontrolled-access question in Section V. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    ∀ (t δ ε : ℝ), 0 < t → t < 1 → 0 < δ → δ < 1 → 0 < ε → ε < 1 / 2 →
      ∀ d : ℕ, 0 < d →
        ∃ (m N : ℕ)
          (W : Fin (N + 1) → Matrix.unitaryGroup (Fin (m + 1) × Fin d) ℂ)
          (negative : Fin N → Bool),
          (N : ℝ) ≤ C * (δ⁻¹ * Real.log (ε⁻¹)) ∧
            OrdinaryFractionalEvolution.Successful W negative t δ ε
