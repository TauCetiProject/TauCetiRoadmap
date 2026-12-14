import Mathlib
import TauCeti.RepresentationTheory.ClassicalGroups.Rational
import TauCeti.Geometry.Lie.Exponential.Units.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.WeylModule.Rational
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Block.Succ
import TauCeti.RepresentationTheory.ClassicalGroups.GelfandTsetlin.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.WeylDimension.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.Rational.SpecialLinear
import TauCeti.RepresentationTheory.ClassicalGroups.ExteriorPower
import TauCeti.RepresentationTheory.ClassicalGroups.SymmetricPower.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.Weight.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Symmetric

/-!
# Finite-dimensional representations of the classical groups: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned APIs, with admissions for their proofs.

The headlines are rational complete reducibility and unique GL classification;
the Schur-module isomorphism; representation-level GL branching; SO/Sp rational classification and character formulas; normalized
GL/SO/Sp GT bases and their operator formulas; and diagonal-overgroup classification
with restriction of external tensor products. The tensor-square isomorphism
and signed-pattern count are consumed from the native declarations listed in
README.md. The full Schur-character and rational Weyl-dimension comparisons
are acceptance theorems here.

The normalized GT basis and Capelli-action theorems cannot yet be stated on the
specified operators: the pins lack the differentiated action on the rational Weyl
models and the source-normalized lowering construction. The SO/Sp classification,
character and branching statements lack their rational highest-weight models and
the comparison from group differentiation to the abstract Lie modules; the
symplectic multiplicity basis additionally lacks the Mickelsson operators on those
models. The group/Lie bridge of README §3A.2 on the matrix-group representations
lacks a differentiation of a rational `Representation`; its comodule-level form is
the native `Submodule.exists_subcomodule_iff_forall_differential_mem`, consumed and
not restated. These constructions remain README
targets; no unspecified representation, vector or endomorphism replaces them.
The tensor-multiplicity theorem of Layer 4 is stated on the native Schur images
and Schur polynomials: the multiplicity of a Schur module in a tensor product of
two Schur modules is the coefficient of its Schur polynomial in the product of
theirs; the tableau formula for that coefficient is not stated here.
Sections 3.6 and 4.4–4.8 are stated on the same native carriers: homogeneous components and
rational `SLₙ` semisimplicity; the matrix form of a representation, rationality of composites,
symmetric powers as composites and the character of a composite at the torus; multiplicities as
Schur coordinates; characteristic polynomials and characters at every element; the ring `Ξₙ`
with its Schur basis and the determination of rational `SLₙ` representations by their characters
on the determinant-one torus; and the multiplicities in `Symᵈ(V ⊕ Λ²V)`. The plethystic form of
the character of a composite is not stated here, plethysm on the symmetric functions not being
built at the pins.
-/

namespace TauCetiRoadmap.RepresentationTheory.ClassicalGroups

open Matrix CategoryTheory
open scoped TensorProduct

universe u

/-! ## Layer 0: rational representations -/

/-- Every finite-dimensional rational complex GL representation is semisimple. -/
theorem rationalRep_isSemisimple {n : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    [FiniteDimensional ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W)
    (h : TauCeti.IsRationalRep ρ) :
    IsSemisimpleModule (MonoidAlgebra ℂ (GL (Fin n) ℂ)) ρ.asModule := sorry

/-! ## Layer 3: highest-weight classification -/

/-- Every simple rational GL module has exactly one dominant integer highest weight,
including all integer characters in rank one and the empty weight in rank zero. -/
theorem rational_irreducible_classification (n : ℕ) (W : FDRep ℂ (GL (Fin n) ℂ))
    [Simple W] (hW : TauCeti.IsRationalRep W.ρ) :
    ∃! l : TauCeti.DominantWeight n, Nonempty (W ≅ TauCeti.rationalWeylFDRep ℂ n l) := sorry

/-- A Schur module of admissible height is the rational Weyl module of its row weight. -/
theorem nonempty_schurFunctor_iso_rationalWeylFDRep (n : ℕ) (μ : YoungDiagram)
    (hμ : μ.colLen 0 ≤ n) :
    Nonempty (TauCeti.schurFunctor n μ ≅
      TauCeti.rationalWeylFDRep ℂ n (TauCeti.weightOfShape n μ)) := sorry

/-! ### §3.6: homogeneous components and complete reducibility for `SLₙ` -/

/-- The homogeneous component of degree `k` of a representation of `GLₙ` (§3.6): the sum of the
weight spaces of the weights with coordinate sum `k`. -/
def homogeneousComponent {n : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    (ρ : Representation ℂ (GL (Fin n) ℂ) W) (k : ℤ) : Submodule ℂ W :=
  ⨆ (l : Fin n → ℤ) (_ : ∑ i, l i = k), TauCeti.weightSpace ρ l

/-- **Homogeneous decomposition** (§3.6): a rational representation is the direct sum of its
homogeneous components. -/
theorem isInternal_homogeneousComponent {n : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    (ρ : Representation ℂ (GL (Fin n) ℂ) W) (h : TauCeti.IsRationalRep ρ) :
    DirectSum.IsInternal (homogeneousComponent ρ) := by
  sorry

/-- The scalar matrix `z` acts on the homogeneous component of degree `k` by `zᵏ` (§3.6). -/
theorem apply_scalar_of_mem_homogeneousComponent {n : ℕ} {W : Type u} [AddCommGroup W]
    [Module ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W) {k : ℤ} {w : W}
    (hw : w ∈ homogeneousComponent ρ k) (z : ℂˣ) :
    ρ (Matrix.GeneralLinearGroup.scalar (Fin n) z) w = ((z : ℂ) ^ k) • w := by
  sorry

/-- **Complete reducibility for `SLₙ`** (§3.6). -/
theorem IsRationalSLRep.isSemisimpleRepresentation {n : ℕ} {W : Type u} [AddCommGroup W]
    [Module ℂ W] (ρ : Representation ℂ (SpecialLinearGroup (Fin n) ℂ) W)
    (h : TauCeti.IsRationalSLRep ρ) : ρ.IsSemisimpleRepresentation := by
  sorry

/-! ## Layer 4: characters and Schur polynomials -/

/-- The character of every Schur image on the diagonal torus is its Schur
polynomial, including shapes taller than the dimension, when both sides vanish. -/
theorem schur_character (n : ℕ) (μ : YoungDiagram) (t : Fin n → ℂˣ) :
    (TauCeti.schurFunctor n μ).character (TauCeti.diagGL t) =
      MvPolynomial.eval (fun i => (t i : ℂ))
        (TauCeti.diagramSchurPoly n ℂ μ) := sorry

section TensorMultiplicity
open scoped MonoidalCategory

/-- The multiplicity of the Schur module of shape ν in the tensor product of the Schur
modules of shapes λ and μ is the coefficient of its Schur polynomial in the expansion of
the product of theirs over shapes of height at most n. Shapes taller than n have zero
Schur polynomial and zero Schur module, so the support bound makes the coefficients
unique; the hypothesis fixes them without choosing a formula for them. -/
theorem schurFunctor_tensor_multiplicity (n : ℕ) (l m : YoungDiagram)
    (c : YoungDiagram →₀ ℕ) (hsupp : ∀ ν ∈ c.support, ν.colLen 0 ≤ n)
    (hc : TauCeti.diagramSchurPoly n ℂ l * TauCeti.diagramSchurPoly n ℂ m =
      c.sum (fun ν k => (k : ℂ) • TauCeti.diagramSchurPoly n ℂ ν))
    (ν : YoungDiagram) :
    Module.finrank ℂ
      (TauCeti.schurFunctor n ν ⟶ TauCeti.schurFunctor n l ⊗ TauCeti.schurFunctor n m) =
      c ν := sorry

end TensorMultiplicity

/-! ### §§4.4–4.8: composites, multiplicities, characters at every element, `SLₙ`-characters and
the model `S(V ⊕ Λ²V)` -/

/-- The matrix form `GLₙ → GL_N` of a representation on a space with a basis indexed by
`Fin N` (§4.4). -/
noncomputable def matrixHom {n N : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    (ρ : Representation ℂ (GL (Fin n) ℂ) W) (b : Module.Basis (Fin N) ℂ W) :
    GL (Fin n) ℂ →* GL (Fin N) ℂ :=
  Matrix.GeneralLinearGroup.toLin.symm.toMonoidHom.comp
    ((LinearMap.GeneralLinearGroup.congrLinearEquiv b.equivFun).toMonoidHom.comp ρ.asGroupHom)

/-- **A composite of rational representations is rational** (§4.4). -/
theorem IsRationalRep.comp_matrixHom {n N : ℕ} {W U : Type u} [AddCommGroup W] [Module ℂ W]
    [AddCommGroup U] [Module ℂ U] {ρ : Representation ℂ (GL (Fin n) ℂ) W}
    {ψ : Representation ℂ (GL (Fin N) ℂ) U} (hρ : TauCeti.IsRationalRep ρ)
    (hψ : TauCeti.IsRationalRep ψ) (b : Module.Basis (Fin N) ℂ W) :
    TauCeti.IsRationalRep (ψ.comp (matrixHom ρ b)) := by
  sorry

/-- **A composite of polynomial representations is polynomial** (§4.4). -/
theorem IsPolynomialRep.comp_matrixHom {n N : ℕ} {W U : Type u} [AddCommGroup W] [Module ℂ W]
    [AddCommGroup U] [Module ℂ U] {ρ : Representation ℂ (GL (Fin n) ℂ) W}
    {ψ : Representation ℂ (GL (Fin N) ℂ) U} (hρ : TauCeti.IsPolynomialRep ρ)
    (hψ : TauCeti.IsPolynomialRep ψ) (b : Module.Basis (Fin N) ℂ W) :
    TauCeti.IsPolynomialRep (ψ.comp (matrixHom ρ b)) := by
  sorry

/-- **The symmetric power of a representation is a composite** (§4.4): in a basis `b`, the
`d`-th symmetric power of `ρ` is the `d`-th symmetric power of the standard representation of
`GL_N` composed with the matrix form of `ρ`. -/
theorem nonempty_equiv_symmetricPower_comp_matrixHom {n N : ℕ} {W : Type u} [AddCommGroup W]
    [Module ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W) (b : Module.Basis (Fin N) ℂ W) (d : ℕ) :
    Nonempty ((ρ.symmetricPower d).Equiv ((TauCeti.symPowerRep ℂ N d).comp (matrixHom ρ b))) := by
  sorry

/-- **The character of a composite** (§4.4, Stanley (A2.159)): in a basis of weight vectors of
weights `a j`, the torus character of `ψ ∘ ρ` at `t` is that of `ψ` at the monomials `t^(a j)`. -/
theorem character_comp_matrixHom_diagGL {n N : ℕ} {W U : Type u} [AddCommGroup W] [Module ℂ W]
    [AddCommGroup U] [Module ℂ U] (ρ : Representation ℂ (GL (Fin n) ℂ) W)
    (ψ : Representation ℂ (GL (Fin N) ℂ) U) (b : Module.Basis (Fin N) ℂ W)
    (a : Fin N → Fin n → ℤ) (hb : ∀ j, b j ∈ TauCeti.weightSpace ρ (a j)) (t : Fin n → ℂˣ) :
    Representation.character (ψ.comp (matrixHom ρ b)) (TauCeti.diagGL t) =
      ψ.character (TauCeti.diagGL fun j => ∏ i, t i ^ a j i) := by
  sorry

/-- **The Schur functor of a representation** (§4.4): its torus character is the Schur
polynomial evaluated at the monomials of the weights. -/
theorem character_schurFunctor_comp_matrixHom_diagGL {n N : ℕ} {W : Type u} [AddCommGroup W]
    [Module ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W) (b : Module.Basis (Fin N) ℂ W)
    (a : Fin N → Fin n → ℤ) (hb : ∀ j, b j ∈ TauCeti.weightSpace ρ (a j)) (μ : YoungDiagram)
    (t : Fin n → ℂˣ) :
    Representation.character ((TauCeti.schurFunctor N μ).ρ.comp (matrixHom ρ b)) (TauCeti.diagGL t) =
      MvPolynomial.eval (fun j => ((∏ i, t i ^ a j i : ℂˣ) : ℂ))
        (TauCeti.diagramSchurPoly N ℂ μ) := by
  sorry

/-- **Multiplicities are Schur coordinates** (§4.5): for a polynomial representation whose torus
character is `∑_ν c_ν s_ν(x₁, …, xₙ)`, over shapes of height at most `n`, the multiplicity of the
Schur module of shape `μ` is `c_μ`. -/
theorem finrank_hom_schurFunctor {n : ℕ} (V : FDRep ℂ (GL (Fin n) ℂ))
    (hV : TauCeti.IsPolynomialRep V.ρ) (c : YoungDiagram →₀ ℕ)
    (hsupp : ∀ ν ∈ c.support, ν.colLen 0 ≤ n)
    (hc : ∀ t : Fin n → ℂˣ, V.character (TauCeti.diagGL t) =
      c.sum fun ν m => (m : ℂ) * MvPolynomial.eval (fun i => (t i : ℂ))
        (TauCeti.diagramSchurPoly n ℂ ν))
    (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n) :
    Module.finrank ℂ (TauCeti.schurFunctor n μ ⟶ V) = c μ := by
  sorry

/-- **Eigenvalues and trace at every element** (§4.6, Stanley Prop A2.3 and (A2.153)): if the
eigenvalues of `g` are `θ₁, …, θₙ`, the characteristic polynomial of `ρ g` is the product of
`(X − θ^a)^(dim W_a)` over the weights `a`. -/
theorem charpoly_eq_finprod {n : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    [FiniteDimensional ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W)
    (h : TauCeti.IsRationalRep ρ) (g : GL (Fin n) ℂ) (θ : Fin n → ℂˣ)
    (hθ : (g : Matrix (Fin n) (Fin n) ℂ).charpoly = ∏ i, (Polynomial.X - Polynomial.C (θ i : ℂ))) :
    LinearMap.charpoly (ρ g) =
      ∏ᶠ l : Fin n → ℤ, (Polynomial.X - Polynomial.C ((∏ i, θ i ^ l i : ℂˣ) : ℂ)) ^
        Module.finrank ℂ (TauCeti.weightSpace ρ l) := by
  sorry

/-- The trace form of `charpoly_eq_finprod` (§4.6). -/
theorem character_eq_finsum {n : ℕ} {W : Type u} [AddCommGroup W] [Module ℂ W]
    [FiniteDimensional ℂ W] (ρ : Representation ℂ (GL (Fin n) ℂ) W)
    (h : TauCeti.IsRationalRep ρ) (g : GL (Fin n) ℂ) (θ : Fin n → ℂˣ)
    (hθ : (g : Matrix (Fin n) (Fin n) ℂ).charpoly = ∏ i, (Polynomial.X - Polynomial.C (θ i : ℂ))) :
    ρ.character g =
      ∑ᶠ l : Fin n → ℤ, (Module.finrank ℂ (TauCeti.weightSpace ρ l) : ℂ) *
        ((∏ i, θ i ^ l i : ℂˣ) : ℂ) := by
  sorry

/-- The ring `Ξₙ = Λₙ ⧸ (eₙ − 1)` of `SLₙ`-characters (§4.7). -/
abbrev Xi (n : ℕ) : Type :=
  MvPolynomial.symmetricSubalgebra (Fin n) ℂ ⧸
    Ideal.span {(⟨MvPolynomial.esymm (Fin n) ℂ n, MvPolynomial.esymm_isSymmetric _ _ _⟩ :
      MvPolynomial.symmetricSubalgebra (Fin n) ℂ) - 1}

/-- **The Schur basis of `Ξₙ`** (§4.7): the classes of the Schur polynomials of the shapes with
fewer than `n` rows. -/
theorem exists_basis_xi (n : ℕ) (hn : n ≠ 0) :
    ∃ b : Module.Basis {μ : YoungDiagram // μ.colLen 0 < n} ℂ (Xi n),
      ∀ μ, b μ = Ideal.Quotient.mk _
        ⟨TauCeti.diagramSchurPoly n ℂ μ.1, TauCeti.isSymmetric_diagramSchurPoly n ℂ μ.1⟩ := by
  sorry

/-- The diagonal element of `SLₙ` with entries `t`, when `∏ tᵢ = 1`. -/
def diagSL {n : ℕ} (t : Fin n → ℂˣ) (ht : ∏ i, t i = 1) : SpecialLinearGroup (Fin n) ℂ :=
  ⟨Matrix.diagonal fun i => (t i : ℂ), by
    rw [Matrix.det_diagonal, ← Units.coe_prod, ht, Units.val_one]⟩

/-- **The `Ξₙ`-character of an `SLₙ`-representation exists, is unique and determines the
representation** (§4.7): characters of rational `SLₙ`-representations agreeing on the diagonal
elements of determinant one come from equivalent representations. -/
theorem IsRationalSLRep.nonempty_equiv_of_character_diagSL_eq {n : ℕ} {W W' : Type u}
    [AddCommGroup W] [Module ℂ W] [AddCommGroup W'] [Module ℂ W']
    {ρ : Representation ℂ (SpecialLinearGroup (Fin n) ℂ) W}
    {ρ' : Representation ℂ (SpecialLinearGroup (Fin n) ℂ) W'}
    (h : TauCeti.IsRationalSLRep ρ) (h' : TauCeti.IsRationalSLRep ρ')
    (hc : ∀ (t : Fin n → ℂˣ) (ht : ∏ i, t i = 1),
      ρ.character (diagSL t ht) = ρ'.character (diagSL t ht)) :
    Nonempty (ρ.Equiv ρ') := by
  sorry

/-- The representation `V ⊕ Λ²V` of `GLₙ` (§4.8). -/
noncomputable abbrev modelRep (n : ℕ) :
    Representation ℂ (GL (Fin n) ℂ) ((Fin n → ℂ) × ⋀[ℂ]^2 (Fin n → ℂ)) :=
  (TauCeti.stdRep ℂ n).prod (TauCeti.extPowerRep ℂ n 2)

/-- The number of columns of odd length of a diagram. -/
def oddColumnCount (μ : YoungDiagram) : ℕ :=
  ((Finset.range (μ.rowLen 0)).filter fun j => Odd (μ.colLen j)).card

/-- **The model `S(V ⊕ Λ²V)`** (§4.8): the Schur module of shape `μ`, `ℓ(μ) ≤ n`, occurs in
`Symᵈ(V ⊕ Λ²V)` exactly once when `2d = |μ| + (number of odd columns of μ)`, and not otherwise. -/
theorem finrank_hom_schurFunctor_symmetricPower_modelRep (n d : ℕ) (μ : YoungDiagram)
    (hμ : μ.colLen 0 ≤ n) :
    Module.finrank ℂ (Representation.IntertwiningMap (TauCeti.schurFunctor n μ).ρ
        ((modelRep n).symmetricPower d)) =
      if 2 * d = μ.card + oddColumnCount μ then 1 else 0 := by
  sorry

/-- No rational irreducible with a negative weight coordinate occurs in `Symᵈ(V ⊕ Λ²V)` (§4.8). -/
theorem finrank_hom_rationalWeylFDRep_symmetricPower_modelRep_eq_zero (n d : ℕ)
    (l : TauCeti.DominantWeight n) (hl : ∃ i, l.1 i < 0) :
    Module.finrank ℂ
      (Representation.IntertwiningMap (TauCeti.rationalWeylFDRep ℂ n l).ρ
        ((modelRep n).symmetricPower d)) = 0 := by
  sorry

/-! ## Layer 5: the Weyl dimension formula -/

/-- Every rational Weyl module has the Weyl product dimension, for all dominant
integer weights; common determinant shifts leave this dimension unchanged. -/
theorem rational_dimension (n : ℕ) (l : TauCeti.DominantWeight n) :
    Module.finrank ℂ (TauCeti.rationalWeylFDRep ℂ n l) =
      TauCeti.weylDimension l := sorry

/-! ## Layer 6: branching and Gelfand–Tsetlin dimensions -/

/-- Restriction along the upper-left block is the direct sum of all interlacing
rational Weyl modules, each once, including negative determinant weights. -/
theorem rationalWeyl_branching (n : ℕ) (l : TauCeti.DominantWeight (n + 1)) :
    Nonempty (Representation.Equiv
      ((TauCeti.rationalWeylFDRep ℂ (n + 1) l).ρ.comp (TauCeti.glBlockSucc ℂ n))
      (Representation.directSum
        (fun m : {m : TauCeti.DominantWeight n // TauCeti.Interlaces l.1 m.1} =>
          (TauCeti.rationalWeylFDRep ℂ n m.1).ρ))) := sorry

/-! ## Layer 6A: diagonal overgroups and restriction -/

namespace DiagonalOvergroups
open scoped Matrix.Norms.Operator
attribute [local instance] TauCeti.normedAlgebraRatOfReal

/-- The complex general linear group in rank n. -/
abbrev G (n : ℕ) := Matrix.GeneralLinearGroup (Fin n) ℂ

/-- The product of two copies of the complex general linear group. -/
abbrev P (n : ℕ) := G n × G n

/-- The diagonal homomorphism g ↦ (g,g). -/
def diagonalMap (n : ℕ) : G n →* P n :=
  (MonoidHom.id (G n)).prod (MonoidHom.id (G n))

/-- The diagonal subgroup, the image of the diagonal homomorphism. -/
def diagonal (n : ℕ) : Subgroup (P n) := (diagonalMap n).range

/-- The determinant ratio (g,h) ↦ det(g)/det(h). -/
def determinantRatio (n : ℕ) : P n →* ℂˣ where
  toFun p := Matrix.GeneralLinearGroup.det p.1 / Matrix.GeneralLinearGroup.det p.2
  map_one' := by simp
  map_mul' x y := by simp [div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm]

/-- The subgroup of pairs with equal determinant. -/
def determinantEqual (n : ℕ) : Subgroup (P n) := (determinantRatio n).ker

/-- The homomorphism (g,u) ↦ (u g,g), using the central scalar action. -/
def scalarDiagonalMap (n : ℕ) : (G n × ℂˣ) →* P n where
  toFun p := (Matrix.GeneralLinearGroup.scalar (Fin n) p.2 * p.1, p.1)
  map_one' := by simp
  map_mul' := by
    intro x y
    apply Prod.ext
    · change Matrix.GeneralLinearGroup.scalar (Fin n) (x.2*y.2) * (x.1*y.1) =
        (Matrix.GeneralLinearGroup.scalar (Fin n) x.2 * x.1) *
          (Matrix.GeneralLinearGroup.scalar (Fin n) y.2 * y.1)
      rw [map_mul]
      calc
        _ = Matrix.GeneralLinearGroup.scalar (Fin n) x.2 *
            ((Matrix.GeneralLinearGroup.scalar (Fin n) y.2 * x.1) * y.1) := by group
        _ = Matrix.GeneralLinearGroup.scalar (Fin n) x.2 *
            ((x.1 * Matrix.GeneralLinearGroup.scalar (Fin n) y.2) * y.1) := by
              rw [Matrix.GeneralLinearGroup.scalar_commute y.2 x.1]
        _ = _ := by group
    · rfl

/-- The subgroup of pairs differing by a central scalar. -/
def scalarDiagonal (n : ℕ) : Subgroup (P n) := (scalarDiagonalMap n).range

/-- The product of the two native matrix exponentials, valued in GL × GL. -/
noncomputable def pairExp {n : ℕ} (X : Matrix (Fin n) (Fin n) ℂ × Matrix (Fin n) (Fin n) ℂ) : P n :=
  (TauCeti.expUnit X.1, TauCeti.expUnit X.2)

/-- The pairs of matrices whose entire real one-parameter subgroup lies in H. -/
def realDirections {n : ℕ} (H : Subgroup (P n)) : Set (Matrix (Fin n) (Fin n) ℂ × Matrix (Fin n) (Fin n) ℂ) :=
  {X | ∀ t : ℝ, pairExp (t • X) ∈ H}

/-- Every closed connected complex diagonal overgroup is one of the diagonal,
scalar-diagonal, determinant-equal, or full product groups. In rank at least two the
four are distinct; in rank one the determinant-equal group is the diagonal and the
scalar-diagonal group is the product, and in rank zero all four are trivial. -/
theorem connected_complex_overgroup (n : ℕ) (H : Subgroup (P n))
    (hd : diagonal n ≤ H) (hc : IsClosed (H : Set (P n)))
    (hconn : IsPreconnected (H : Set (P n)))
    (hcomplex : ∀ X ∈ realDirections H, ∀ z : ℂ, pairExp (z • X) ∈ H) :
    H = diagonal n ∨ H = scalarDiagonal n ∨ H = determinantEqual n ∨ H = ⊤ := by sorry

section Restriction
variable {V W : Type*} [AddCommGroup V] [Module ℂ V]
  [AddCommGroup W] [Module ℂ W]

/-- The external tensor product on GL × GL, with the two factors acting separately. -/
noncomputable def external {n : ℕ} (ρ : Representation ℂ (G n) V)
    (σ : Representation ℂ (G n) W) : Representation ℂ (P n) (V ⊗[ℂ] W) :=
  Representation.tprod (ρ.comp (MonoidHom.fst (G n) (G n)))
    (σ.comp (MonoidHom.snd (G n) (G n)))

/-- For a factor with scalar central character, restriction to the scalar-diagonal
subgroup and to the diagonal have the same subrepresentation lattice, on the same subspaces. -/
theorem scalarRestriction_exists_orderIso {n : ℕ}
    (ρ : Representation ℂ (G n) V) (σ : Representation ℂ (G n) W) (a : ℤ)
    (hρ : ∀ u : ℂˣ, ρ (Matrix.GeneralLinearGroup.scalar (Fin n) u) =
      ((u^a : ℂˣ) : ℂ) • (1 : Module.End ℂ V)) :
    ∃ e : Subrepresentation ((external ρ σ).comp (scalarDiagonal n).subtype) ≃o
        Subrepresentation (ρ.tprod σ),
      ∀ S, (e S).toSubmodule = S.toSubmodule := sorry

/-- Restriction of a finite-dimensional irreducible GL module to SL is irreducible:
scalar matrices act by scalars (Schur's lemma) and GL is generated by SL and the scalars.
No rationality is needed, so none is assumed. -/
theorem restrict_specialLinear_irreducible {n : ℕ} [FiniteDimensional ℂ V]
    (ρ : Representation ℂ (G n) V) [Representation.IsIrreducible ρ] :
    Representation.IsIrreducible (ρ.comp Matrix.SpecialLinearGroup.toGL) := by sorry

/-- The external tensor product of two finite-dimensional irreducible GL modules remains
irreducible on the subgroup of pairs with equal determinant, which contains SL × SL;
no rationality is needed, so none is assumed. -/
theorem external_determinantEqual_irreducible {n : ℕ} [FiniteDimensional ℂ V]
    [FiniteDimensional ℂ W] (ρ : Representation ℂ (G n) V)
    (σ : Representation ℂ (G n) W)
    [Representation.IsIrreducible ρ] [Representation.IsIrreducible σ] :
    Representation.IsIrreducible ((external ρ σ).comp (determinantEqual n).subtype) := by sorry

end Restriction
end DiagonalOvergroups

end TauCetiRoadmap.RepresentationTheory.ClassicalGroups
