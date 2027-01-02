module

public import Mathlib.Algebra.Lie.OfAssociative
public import Mathlib.Algebra.Lie.SkewAdjoint
public import Mathlib.FieldTheory.Separable
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.QuadraticForm.TensorProduct
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import TauCeti.Algebra.Ring.CayleyChart
public import TauCeti.LinearAlgebra.End.JordanChain.Partition
public import TauCeti.LinearAlgebra.End.Nilpotent.Centralizer
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.HyperbolicPair
public import TauCeti.LinearAlgebra.QuadraticForm.Radical
public import TauCeti.LinearAlgebra.QuadraticForm.RegularFormClass.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.Representation
public import TauCeti.LinearAlgebra.QuadraticForm.Witt.Decomposition
public import TauCeti.LinearAlgebra.SesquilinearForm.SignedHermitianSpace.Basic
public import TauCeti.LinearAlgebra.SesquilinearForm.SignedHermitianSpace.SkewHermitian

/-!
# Conjugacy classes in orthogonal groups over a field: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`. This file
gives suggested Lean target signatures against the pinned Mathlib and Tau Ceti, reusing Tau Ceti's
carriers for quadratic forms, orthogonal and special orthogonal groups, Witt decomposition, signed
hermitian spaces, Jordan partitions, and the Cayley transform.

Every section (§§1.1–5.6) has at least one signature below. The following parts of `README.md` are
left in prose and not stated here:
- **§1.1:** identities, composites and inverses of isomorphisms and transport of centralizers; the
  conjugacy characterization on a fixed `(V, Q)`; orthogonal sums and splitting of adjoint-stable
  nondegenerate subspaces; scalar extension preserving `T ∈ O(V)`, `X ∈ so(V)` and nilpotency
  (the dimension invariance `dim_K so(V)_A = dim_L so(V_L)_(A_L)` is stated).
- **§1.3:** the direct-sum decomposition `V = ⨁ V_(p)`, `p(0) ≠ 0`, total isotropy and duality of
  `V_(p)` and `V_(p*)` for `p ≠ p*`, centralizer stability of `V_(p)`, the hyperbolic descriptions
  `T₀ ⊕ (T₀⁻¹)^∨` and `X₀ ⊕ (−X₀^∨)`, and nondegeneracy of `V_(p)` for `p = p†` (orthogonality for
  `T` and `X`, and nondegeneracy of `V_(p)` for `p = p*`, are stated).
- **§2.1:** compatibility of `h ↦ λ ∘ h` with orthogonal sums, isometries and adjoints, and change
  of invariant functional `λ′(x) = λ(cx)` (existence of `λ` and the bijection are stated).
- **§2.2:** existence from an arbitrary finite-support family of hermitian spaces over varying
  residue fields `E_p = K[X]/(p)` (omitted to avoid an artificial universe-bundled dependent
  carrier), and additivity of invariants under orthogonal sums (uniqueness is stated).
- **§2.3:** explicit product decompositions of `O(V)_T` and `so(V)_T` (the centralizer dimension
  formula and `SO(V)` splitting criterion are stated).
- **§2.5:** existence from invariants, product decompositions of `O(V)_X` and `so(V)_X`, and Witt
  cancellation/extension for semisimple `X ∈ so(V)` (`V = ker X ⊥ im X`, parity of `dim im X`,
  uniqueness, the centralizer dimension formula, and `SO(V)` splitting are stated).
- **§3.1:** nondegeneracy of `V_0`, duality of `V_i` and `V_(−i)`, the cocharacter
  `μ : K^× → SO(V)`, the grading element in `so(V)`, and the stabilizer product description
  (classification, Witt-index existence bound, and `SO(V)` splitting are stated).
- **§3.2:** linear independence, `V = P_F ⊥ P_F^⊥`, maximal totally isotropic subspaces,
  `S_F ≅ (K^×)^r`, and the `O(P_F^⊥)` factor in the centralizer (existence, the `|K| > 3`
  centralizer action on the frame lines, `O(V)`/`SO(V)` transitivity and two-orbit case, and
  `SO(V)`-conjugacy of `S_F` are stated).
- **§5.1:** functoriality of `W_i` under isomorphisms, orthogonal sums and scalar extension
  (dimension = Jordan multiplicity and the induced nondegenerate form `b_i` are stated).
- **§5.2:** the explicit normal-form block construction `J_i(β)` and `(V, Q, N) ≅ ⊥_i J_i(b_i)`
  (uniqueness and Witt/anisotropic-part existence are stated).
- **§5.3:** surjectivity of `O(V)_N → ∏ O(W_i, q_i) × ∏ Sp(W_i, b_i)` and unipotency of its kernel
  (the determinant formula `det g = ∏_(i odd) det g_i`, the `SO(V)` splitting criterion, and
  hyperbolicity with `4 ∣ dim V` are stated).
-/

public section

noncomputable section

open Polynomial
open TauCeti
open TauCeti.QuadraticMap (orthogonalGroup specialOrthogonalGroup)

attribute [local instance 100] LieRing.ofAssociativeRing

namespace TauCetiRoadmap.OrthogonalConjugacyClasses

universe u v w

/-! ## Layer 1: quadratic spaces with an operator -/

section Layer1

variable {K : Type u} [Field K] [Invertible (2 : K)]
  {V : Type v} [AddCommGroup V] [Module K V]
  {V' : Type w} [AddCommGroup V'] [Module K V']

/-- **§1.1**: isomorphism of quadratic spaces with an indexed family of endomorphisms. -/
@[expose] def OperatorEquivalent {ι : Type*} (Q : QuadraticForm K V) (A : ι → Module.End K V)
    (Q' : QuadraticForm K V') (A' : ι → Module.End K V') : Prop :=
  ∃ g : Q.IsometryEquiv Q', ∀ s x, g (A s x) = A' s (g x)

/-- **§1.1**: isomorphism of quadratic spaces with a single endomorphism. -/
abbrev SingleOperatorEquivalent (Q : QuadraticForm K V) (A : Module.End K V)
    (Q' : QuadraticForm K V') (A' : Module.End K V') : Prop :=
  OperatorEquivalent Q (fun _ : Unit => A) Q' (fun _ : Unit => A')

/-- **§1.1**: centralizer `O(V)_A` of a family of endomorphisms in `O(V)`. -/
@[expose] def orthogonalCentralizer {ι : Type*} (Q : QuadraticForm K V) (A : ι → Module.End K V) :
    Subgroup (V ≃ₗ[K] V) where
  carrier := {g | g ∈ orthogonalGroup Q ∧ ∀ s x, g (A s x) = A s (g x)}
  one_mem' := ⟨Subgroup.one_mem _, fun _ _ => rfl⟩
  mul_mem' {g h} hg hh :=
    ⟨Subgroup.mul_mem _ hg.1 hh.1, fun s x => by
      change g (h (A s x)) = A s (g (h x))
      rw [hh.2, hg.2]⟩
  inv_mem' {g} hg :=
    ⟨Subgroup.inv_mem _ hg.1, fun s x => by
      have h := congrArg g.symm (hg.2 s (g.symm x))
      simpa using h.symm⟩

/-- **§1.1**: centralizer `SO(V)_A` of a family of endomorphisms in `SO(V)`. -/
def specialOrthogonalCentralizer {ι : Type*} (Q : QuadraticForm K V) (A : ι → Module.End K V) :
    Subgroup (V ≃ₗ[K] V) :=
  specialOrthogonalGroup Q ⊓ orthogonalCentralizer Q A

/-- **§1.1**: centralizer `so(V)_A` of a family of endomorphisms in `so(V)`. -/
def soCentralizer {ι : Type*} (Q : QuadraticForm K V) (A : ι → Module.End K V) :
    Submodule K (Module.End K V) :=
  (skewAdjointLieSubalgebra Q.polarBilin).toSubmodule ⊓
    Subalgebra.toSubmodule (Subalgebra.centralizer K (Set.range A))

/-- **§1.1**: centralizer `so(V)_S` of a set of endomorphisms in `so(V)`. -/
def soCentralizerSet (Q : QuadraticForm K V) (S : Set (Module.End K V)) :
    Submodule K (Module.End K V) :=
  (skewAdjointLieSubalgebra Q.polarBilin).toSubmodule ⊓
    Subalgebra.toSubmodule (Subalgebra.centralizer K S)

/-- **§1.1**: `dim_K so(V)_A = dim_L so(V_L)_(A_L)` under scalar extension `L/K`. -/
theorem finrank_soCentralizer_baseChange [FiniteDimensional K V]
    {L : Type*} [Field L] [Algebra K L] {ι : Type*}
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (A : ι → Module.End K V) :
    Module.finrank L (soCentralizer (Q.baseChange L) (fun s => (A s).baseChange L)) =
      Module.finrank K (soCentralizer Q A) :=
  sorry

/-- **§1.2**: when `V ≠ 0`, the `O(V)`-class of `A` is a single `SO(V)`-class if and only if
`O(V)_A` contains an element of determinant `-1`. -/
theorem specialOrthogonal_conj_iff_exists_det_neg_one [FiniteDimensional K V] [Nontrivial V]
    {ι : Type*} (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (A : ι → Module.End K V) :
    (∀ g ∈ orthogonalGroup Q, ∃ h ∈ specialOrthogonalGroup Q,
        ∀ s x, g (A s (g.symm x)) = h (A s (h.symm x))) ↔
      ∃ k ∈ orthogonalCentralizer Q A, LinearEquiv.det k = (-1 : Kˣ) :=
  sorry

/-- **§1.2**: when `V ≠ 0` and `O(V)_A` has no element of determinant `-1`, the `O(V)`-class of
`A` splits into exactly two `SO(V)`-classes. -/
theorem specialOrthogonal_two_orbits_of_forall_det_one [FiniteDimensional K V] [Nontrivial V]
    {ι : Type*} (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (A : ι → Module.End K V)
    (hdet : ∀ k ∈ orthogonalCentralizer Q A, LinearEquiv.det k = 1) :
    ∃ A' : ι → Module.End K V,
      (∃ g ∈ orthogonalGroup Q, ∀ s x, A' s x = g (A s (g.symm x))) ∧
      (¬ ∃ h ∈ specialOrthogonalGroup Q, ∀ s x, A' s x = h (A s (h.symm x))) ∧
      ∀ g ∈ orthogonalGroup Q,
        (∃ h ∈ specialOrthogonalGroup Q, ∀ s x, g (A s (g.symm x)) = h (A s (h.symm x))) ∨
        (∃ h ∈ specialOrthogonalGroup Q, ∀ s x, g (A s (g.symm x)) = h (A' s (h.symm x))) :=
  sorry

/-- **Conventions / §1.3**: the reciprocal dual polynomial `p*(X) = p(0)⁻¹ X^(deg p) p(1/X)`. -/
def dualPoly (p : K[X]) : K[X] :=
  Polynomial.C (p.eval 0)⁻¹ * p.reverse

/-- **Conventions / §1.3**: the negative-root dual polynomial `p†(X) = (-1)^(deg p) p(-X)`. -/
def negPoly (p : K[X]) : K[X] :=
  Polynomial.C ((-1 : K) ^ p.natDegree) * p.comp (-Polynomial.X)

/-- **§1.3**: the `p`-primary component `V_(p) = ⋃_k ker(p(T)^k)` of an endomorphism `T`. -/
def primaryComponent (T : Module.End K V) (p : K[X]) : Submodule K V :=
  ⨆ k : ℕ, LinearMap.ker (Polynomial.aeval T p ^ k)

/-- **§1.3**: for `T ∈ O(V)` and monic irreducible `p, q`, `V_(p)` is orthogonal to `V_(q)`
unless `q = p*`. -/
theorem isOrtho_primaryComponent_of_ne_dualPoly [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (T : orthogonalGroup Q)
    {p q : K[X]} (hp : p.Monic) (hpi : Irreducible p) (hq : q.Monic) (hqi : Irreducible q)
    (hp0 : p.eval 0 ≠ 0) (hne : q ≠ dualPoly p) :
    ∀ x ∈ primaryComponent (T : V ≃ₗ[K] V).toLinearMap p,
      ∀ y ∈ primaryComponent (T : V ≃ₗ[K] V).toLinearMap q,
        QuadraticMap.associated (R := K) Q x y = 0 :=
  sorry

/-- **§1.3**: for `T ∈ O(V)` and self-reciprocal monic irreducible `p = p*`, `V_(p)` is
nondegenerate. -/
theorem nondegenerate_primaryComponent_of_dualPoly_eq [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (T : orthogonalGroup Q)
    {p : K[X]} (hp : p.Monic) (hpi : Irreducible p) (hp0 : p.eval 0 ≠ 0)
    (hself : dualPoly p = p) :
    (Q.restrict (primaryComponent (T : V ≃ₗ[K] V).toLinearMap p)).Nondegenerate :=
  sorry

/-- **§1.3**: for `X ∈ so(V)` and monic irreducible `p, q`, `V_(p)` is orthogonal to `V_(q)`
unless `q = p†`. -/
theorem isOrtho_primaryComponent_of_ne_negPoly [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {X : Module.End K V} (hX : X ∈ skewAdjointLieSubalgebra Q.polarBilin)
    {p q : K[X]} (hp : p.Monic) (hpi : Irreducible p) (hq : q.Monic) (hqi : Irreducible q)
    (hne : q ≠ negPoly p) :
    ∀ x ∈ primaryComponent X p, ∀ y ∈ primaryComponent X q,
      QuadraticMap.associated (R := K) Q x y = 0 :=
  sorry

/-- **§1.4**: for `T, g ∈ O(V)` commuting, `det g = det(g | V₊) · det(g | V₋)`. -/
theorem det_eq_det_genEigenspace_mul [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (T g : orthogonalGroup Q) (h : Commute T g)
    (h₁ : Set.MapsTo (g : V ≃ₗ[K] V).toLinearMap
      (Module.End.maxGenEigenspace (T : V ≃ₗ[K] V).toLinearMap 1)
      (Module.End.maxGenEigenspace (T : V ≃ₗ[K] V).toLinearMap 1))
    (h₂ : Set.MapsTo (g : V ≃ₗ[K] V).toLinearMap
      (Module.End.maxGenEigenspace (T : V ≃ₗ[K] V).toLinearMap (-1))
      (Module.End.maxGenEigenspace (T : V ≃ₗ[K] V).toLinearMap (-1))) :
    LinearMap.det (g : V ≃ₗ[K] V).toLinearMap =
      LinearMap.det ((g : V ≃ₗ[K] V).toLinearMap.restrict h₁) *
      LinearMap.det ((g : V ≃ₗ[K] V).toLinearMap.restrict h₂) :=
  sorry

/-- **§1.4**: for `T ∈ O(V)`, `det T = (-1)^(dim V₋)`. -/
theorem det_eq_neg_one_pow_finrank_genEigenspace [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (T : orthogonalGroup Q) :
    LinearMap.det (T : V ≃ₗ[K] V).toLinearMap =
      (-1 : K) ^ Module.finrank K
        (Module.End.maxGenEigenspace (T : V ≃ₗ[K] V).toLinearMap (-1)) :=
  sorry

/-- **§1.4**: for `X ∈ so(V)` and `g ∈ O(V)_X`, `det g = det(g | V₀)` and `dim V - dim V₀` is
even, where `V₀` is the generalized kernel of `X`. -/
theorem det_eq_det_genKer_of_mem_skewAdjoint [FiniteDimensional K V]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {X : Module.End K V} (hX : X ∈ skewAdjointLieSubalgebra Q.polarBilin)
    (g : orthogonalGroup Q) (h : Commute (g : V ≃ₗ[K] V).toLinearMap X)
    (h₀ : Set.MapsTo (g : V ≃ₗ[K] V).toLinearMap
      (Module.End.maxGenEigenspace X 0) (Module.End.maxGenEigenspace X 0)) :
    LinearMap.det (g : V ≃ₗ[K] V).toLinearMap =
      LinearMap.det ((g : V ≃ₗ[K] V).toLinearMap.restrict h₀) ∧
    Even (Module.finrank K V - Module.finrank K (Module.End.maxGenEigenspace X 0)) :=
  sorry

end Layer1

/-! ## Layer 2: semisimple classes -/

section Layer2

variable {K : Type u} [Field K] [Invertible (2 : K)]
  {V : Type v} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  {V' : Type w} [AddCommGroup V'] [Module K V'] [FiniteDimensional K V']

/-- **§2.1**: existence of a nonzero `σ`-invariant `K`-linear functional on a finite extension
`E/K` with `K`-algebra involution `σ`. -/
theorem exists_invariant_functional {E : Type*} [Field E] [Algebra K E] [FiniteDimensional K E]
    (σ : E ≃ₐ[K] E) (hσ : ∀ x, σ (σ x) = x) :
    ∃ l : E →ₗ[K] K, l ≠ 0 ∧ ∀ x, l (σ x) = l x :=
  sorry

/-- **§2.1**: `h ↦ λ ∘ h` is a bijection from nondegenerate hermitian forms for `σ` on `M` to
nondegenerate symmetric `K`-bilinear forms `β` on `M` satisfying `β(ax, y) = β(x, σ(a)y)`. -/
theorem transfer_bijective {E M : Type*} [Field E] [Algebra K E] [FiniteDimensional K E]
    [AddCommGroup M] [Module E M] [Module K M] [IsScalarTower K E M] [FiniteDimensional E M]
    (σ : E ≃ₐ[K] E) (hσ : ∀ x, σ (σ x) = x)
    (l : E →ₗ[K] K) (hl : l ≠ 0) (hlσ : ∀ x, l (σ x) = l x) :
    (∀ H : SignedHermitianSpace E M (σ : E →+* E) 1,
      let β := H.traceForm l (fun a => σ.commutes a)
      β.IsSymm ∧ β.Nondegenerate ∧ ∀ (a : E) (x y : M), β (a • x) y = β x (σ a • y)) ∧
    (∀ β : LinearMap.BilinForm K M,
      β.IsSymm → β.Nondegenerate → (∀ (a : E) (x y : M), β (a • x) y = β x (σ a • y)) →
      ∃! H : SignedHermitianSpace E M (σ : E →+* E) 1,
        H.traceForm l (fun a => σ.commutes a) = β) :=
  sorry

/-- **§2.2**: uniqueness for semisimple isometries. Two semisimple isometries `(V, Q, T)` and
`(V', Q', T')` are isomorphic if and only if their `1`- and `-1`-eigenspaces are isometric, their
primary components for every self-reciprocal monic irreducible `p = p*` of degree at least `2` are
isomorphic as quadratic spaces with operator (equivalently, have isometric hermitian transfers over
`E_p = K[X]/(p)`), and their primary components for every other monic irreducible `p` with
`p(0) ≠ 0` have the same dimension. -/
theorem semisimple_operatorEquivalent_iff
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (Q' : QuadraticForm K V') (hQ' : Q'.Nondegenerate)
    (T : orthogonalGroup Q) (T' : orthogonalGroup Q')
    (hT : Module.End.IsSemisimple (T : V ≃ₗ[K] V).toLinearMap)
    (hT' : Module.End.IsSemisimple (T' : V' ≃ₗ[K] V').toLinearMap) :
    SingleOperatorEquivalent Q (T : V ≃ₗ[K] V).toLinearMap Q' (T' : V' ≃ₗ[K] V').toLinearMap ↔
      (Q.restrict (LinearMap.ker ((T : V ≃ₗ[K] V).toLinearMap - 1))).Equivalent
        (Q'.restrict (LinearMap.ker ((T' : V' ≃ₗ[K] V').toLinearMap - 1))) ∧
      (Q.restrict (LinearMap.ker ((T : V ≃ₗ[K] V).toLinearMap + 1))).Equivalent
        (Q'.restrict (LinearMap.ker ((T' : V' ≃ₗ[K] V').toLinearMap + 1))) ∧
      (∀ p : K[X], p.Monic → Irreducible p → p.eval 0 ≠ 0 → 2 ≤ p.natDegree → dualPoly p = p →
        ∃ e : (Q.restrict (primaryComponent (T : V ≃ₗ[K] V).toLinearMap p)).IsometryEquiv
          (Q'.restrict (primaryComponent (T' : V' ≃ₗ[K] V').toLinearMap p)),
          ∀ x y : primaryComponent (T : V ≃ₗ[K] V).toLinearMap p,
            (y : V) = (T : V ≃ₗ[K] V) (x : V) →
              (e y : V') = (T' : V' ≃ₗ[K] V') (e x : V')) ∧
      (∀ p : K[X], p.Monic → Irreducible p → p.eval 0 ≠ 0 → dualPoly p ≠ p →
        Module.finrank K (primaryComponent (T : V ≃ₗ[K] V).toLinearMap p) =
          Module.finrank K (primaryComponent (T' : V' ≃ₗ[K] V').toLinearMap p)) :=
  sorry

open scoped Classical in
/-- **§2.3**: centralizer dimension formula for a semisimple isometry `T ∈ O(V)` (written as
`2 * dim_K so(V)_T`, where each non-self-reciprocal pair `{p, p*}` contributes twice). -/
theorem two_mul_finrank_soCentralizer_semisimple (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (T : orthogonalGroup Q) (hT : Module.End.IsSemisimple (T : V ≃ₗ[K] V).toLinearMap) :
    let T₀ := (T : V ≃ₗ[K] V).toLinearMap
    let mp := Module.finrank K (LinearMap.ker (T₀ - 1))
    let mm := Module.finrank K (LinearMap.ker (T₀ + 1))
    2 * Module.finrank K (soCentralizerSet Q {T₀}) =
      mp * (mp - 1) + mm * (mm - 1) +
        ∑ p ∈ (UniqueFactorizationMonoid.normalizedFactors (minpoly K T₀)).toFinset.filter
            (fun p => p ≠ X - 1 ∧ p ≠ X + 1),
          p.natDegree * (Module.finrank K (primaryComponent T₀ p) / p.natDegree) ^ 2 :=
  sorry

/-- **§2.3**: the `O(V)`-class of a semisimple `T ∈ O(V)` splits into two `SO(V)`-classes if and
only if `V ≠ 0` and `ker(T - 1) = ker(T + 1) = 0`. -/
theorem semisimple_splits_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (T : orthogonalGroup Q) (hT : Module.End.IsSemisimple (T : V ≃ₗ[K] V).toLinearMap) :
    (Nontrivial V ∧ ∀ k ∈ orthogonalCentralizer Q (fun _ : Unit => (T : V ≃ₗ[K] V).toLinearMap),
        LinearEquiv.det k = 1) ↔
      Nontrivial V ∧
        LinearMap.ker ((T : V ≃ₗ[K] V).toLinearMap - 1) = ⊥ ∧
        LinearMap.ker ((T : V ≃ₗ[K] V).toLinearMap + 1) = ⊥ :=
  sorry

/-- **§2.4**: Witt cancellation for quadratic spaces with a semisimple isometry. -/
theorem operatorEquivalent_of_prod_semisimple
    {U : Type*} [AddCommGroup U] [Module K U] [FiniteDimensional K U]
    {q : QuadraticForm K U} (hq : q.Nondegenerate)
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (Q' : QuadraticForm K V') (hQ' : Q'.Nondegenerate)
    (t : orthogonalGroup q) (T : orthogonalGroup Q) (T' : orthogonalGroup Q')
    (ht : Module.End.IsSemisimple (t : U ≃ₗ[K] U).toLinearMap)
    (hT : Module.End.IsSemisimple (T : V ≃ₗ[K] V).toLinearMap)
    (hT' : Module.End.IsSemisimple (T' : V' ≃ₗ[K] V').toLinearMap)
    (h : SingleOperatorEquivalent
      (q.prod Q) ((t : U ≃ₗ[K] U).toLinearMap.prodMap (T : V ≃ₗ[K] V).toLinearMap)
      (q.prod Q') ((t : U ≃ₗ[K] U).toLinearMap.prodMap (T' : V' ≃ₗ[K] V').toLinearMap)) :
    SingleOperatorEquivalent Q (T : V ≃ₗ[K] V).toLinearMap Q' (T' : V' ≃ₗ[K] V').toLinearMap :=
  sorry

/-- **§2.4**: Witt extension for nondegenerate `T`-stable subspaces and a semisimple isometry. -/
theorem exists_extension_semisimple
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (T : orthogonalGroup Q) (hT : Module.End.IsSemisimple (T : V ≃ₗ[K] V).toLinearMap)
    (W W' : Submodule K V)
    (hW : (Q.restrict W).Nondegenerate) (hW' : (Q.restrict W').Nondegenerate)
    (hWT : ∀ x ∈ W, (T : V ≃ₗ[K] V) x ∈ W) (hW'T : ∀ x ∈ W', (T : V ≃ₗ[K] V) x ∈ W')
    (f : (Q.restrict W).IsometryEquiv (Q.restrict W'))
    (hfT : ∀ x : W, (f ⟨(T : V ≃ₗ[K] V) x, hWT x x.2⟩ : V) = (T : V ≃ₗ[K] V) (f x)) :
    ∃ g ∈ orthogonalCentralizer Q (fun _ : Unit => (T : V ≃ₗ[K] V).toLinearMap),
      ∀ x : W, g x = f x :=
  sorry

/-- **§2.5**: for semisimple `X ∈ so(V)`, `V = ker X ⊥ im X`, `dim im X` is even, and the
`O(V)`-class of `X` splits if and only if `V ≠ 0` and `X` is invertible. -/
theorem skew_semisimple_basic (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {X : Module.End K V} (hX : X ∈ skewAdjointLieSubalgebra Q.polarBilin)
    (hXs : Module.End.IsSemisimple X) :
    IsCompl (LinearMap.ker X) (LinearMap.range X) ∧
    (∀ x ∈ LinearMap.ker X, ∀ y ∈ LinearMap.range X, QuadraticMap.associated (R := K) Q x y = 0) ∧
    Even (Module.finrank K (LinearMap.range X)) ∧
    ((Nontrivial V ∧ ∀ k ∈ orthogonalCentralizer Q (fun _ : Unit => X), LinearEquiv.det k = 1) ↔
      Nontrivial V ∧ LinearMap.ker X = ⊥) :=
  sorry

/-- **§2.5**: uniqueness for semisimple elements of `so(V)`. -/
theorem skew_semisimple_operatorEquivalent_iff
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (Q' : QuadraticForm K V') (hQ' : Q'.Nondegenerate)
    {Y : Module.End K V} (hY : Y ∈ skewAdjointLieSubalgebra Q.polarBilin)
    (hYs : Module.End.IsSemisimple Y)
    {Y' : Module.End K V'} (hY' : Y' ∈ skewAdjointLieSubalgebra Q'.polarBilin)
    (hY's : Module.End.IsSemisimple Y') :
    SingleOperatorEquivalent Q Y Q' Y' ↔
      (Q.restrict (LinearMap.ker Y)).Equivalent (Q'.restrict (LinearMap.ker Y')) ∧
      (∀ p : K[X], p.Monic → Irreducible p → p ≠ Polynomial.X → negPoly p = p →
        ∃ e : (Q.restrict (primaryComponent Y p)).IsometryEquiv
          (Q'.restrict (primaryComponent Y' p)),
          ∀ x y : primaryComponent Y p, (y : V) = Y (x : V) → (e y : V') = Y' (e x : V')) ∧
      (∀ p : K[X], p.Monic → Irreducible p → negPoly p ≠ p →
        Module.finrank K (primaryComponent Y p) = Module.finrank K (primaryComponent Y' p)) :=
  sorry

open scoped Classical in
/-- **§2.5**: centralizer dimension formula for a semisimple `Y ∈ so(V)` (written as
`2 * dim_K so(V)_Y`, where each non-self-dual pair `{p, p†}` contributes twice). -/
theorem two_mul_finrank_soCentralizer_skew_semisimple (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {Y : Module.End K V} (hY : Y ∈ skewAdjointLieSubalgebra Q.polarBilin)
    (hYs : Module.End.IsSemisimple Y) :
    let m0 := Module.finrank K (LinearMap.ker Y)
    2 * Module.finrank K (soCentralizerSet Q {Y}) =
      m0 * (m0 - 1) +
        ∑ p ∈ (UniqueFactorizationMonoid.normalizedFactors (minpoly K Y)).toFinset.filter
            (fun p => p ≠ Polynomial.X),
          p.natDegree * (Module.finrank K (primaryComponent Y p) / p.natDegree) ^ 2 :=
  sorry

/-- **§2.6**: for commuting absolutely semisimple `T ∈ SO(V)` and `X ∈ so(V)`, the joint
centralizer `𝔠 = so(V)_(T, X)` has `dim 𝔠 ≥ ⌊dim V / 2⌋`, with equality if and only if `𝔠` is
commutative; in that case every element of `𝔠` is absolutely semisimple (no nonzero nilpotent
in `𝔠`, and no nontrivial unipotent in `O(V)_(T, X)`). -/
theorem half_finrank_le_finrank_soCentralizer (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (T : specialOrthogonalGroup Q) {X : Module.End K V}
    (hX : X ∈ skewAdjointLieSubalgebra Q.polarBilin)
    (hTX : Commute (T : V ≃ₗ[K] V).toLinearMap X)
    (hT : (minpoly K (T : V ≃ₗ[K] V).toLinearMap).Separable)
    (hXs : (minpoly K X).Separable) :
    let T₀ := (T : V ≃ₗ[K] V).toLinearMap
    let c := soCentralizerSet Q {T₀, X}
    Module.finrank K V / 2 ≤ Module.finrank K c ∧
    (Module.finrank K c = Module.finrank K V / 2 ↔
      ∀ A ∈ c, ∀ B ∈ c, Commute A B) ∧
    ((∀ A ∈ c, ∀ B ∈ c, Commute A B) →
      (∀ A ∈ c, (minpoly K A).Separable) ∧
      (∀ A ∈ c, IsNilpotent A → A = 0) ∧
      (∀ u ∈ orthogonalCentralizer Q (fun b : Bool => if b then T₀ else X),
        IsNilpotent ((u : V ≃ₗ[K] V).toLinearMap - 1) → u = 1)) :=
  sorry

end Layer2

/-! ## Layer 3: gradings and split tori -/

section Layer3

variable {K : Type u} [Field K] [Invertible (2 : K)]
  {V : Type v} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- **§3.1**: an isometry grading `V = ⨁_(i ∈ ℤ) V_i` with `b(V_i, V_j) = 0` whenever
`i + j ≠ 0`. -/
structure IsIsometryGrading (Q : QuadraticForm K V) (W : ℤ → Submodule K V) : Prop where
  isInternal : DirectSum.IsInternal W
  ortho : ∀ i j, i + j ≠ 0 →
    ∀ x ∈ W i, ∀ y ∈ W j, QuadraticMap.associated (R := K) Q x y = 0

/-- **§3.1**: classification of isometry gradings under `O(V)`. -/
theorem isometryGrading_conj_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {W W' : ℤ → Submodule K V}
    (hW : IsIsometryGrading Q W) (hW' : IsIsometryGrading Q W') :
    (∃ g ∈ orthogonalGroup Q, ∀ i : ℤ, (W i).map g.toLinearMap = W' i) ↔
      ∀ i : ℤ, 0 < i → Module.finrank K (W i) = Module.finrank K (W' i) :=
  sorry

/-- **§3.1**: a finitely supported family of nonnegative integers `(d_i)_(i > 0)` occurs as the
positive-degree dimensions of an isometry grading of `V` if and only if `∑ d_i ≤ wittIndex(V)`. -/
theorem exists_isometryGrading_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (d : ℕ+ →₀ ℕ) :
    (∃ W : ℤ → Submodule K V, IsIsometryGrading Q W ∧
        ∀ i : ℕ+, Module.finrank K (W i) = d i) ↔
      d.sum (fun _ n => n) ≤ (TauCeti.formClass Q hQ).wittIndex :=
  sorry

/-- **§3.1**: an `O(V)`-class of isometry gradings splits into two `SO(V)`-classes if and only
if `V ≠ 0` and `W 0 = ⊥`. -/
theorem isometryGrading_splits_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {W : ℤ → Submodule K V} (hW : IsIsometryGrading Q W) :
    (Nontrivial V ∧ ∀ g ∈ orthogonalGroup Q,
        (∀ i : ℤ, (W i).map g.toLinearMap = W i) → LinearEquiv.det g = 1) ↔
      Nontrivial V ∧ W 0 = ⊥ :=
  sorry

/-- **§3.2**: a hyperbolic frame of size `r` in `(V, Q)`, normalized by the polar form
`2b(x_i, y_j) = δ_ij`. -/
structure IsHyperbolicFrame (Q : QuadraticForm K V) {r : ℕ} (x y : Fin r → V) : Prop where
  ortho_x : ∀ i j, QuadraticMap.associated (R := K) Q (x i) (x j) = 0
  ortho_y : ∀ i j, QuadraticMap.associated (R := K) Q (y i) (y j) = 0
  polar_xy : ∀ i j, QuadraticMap.polar Q (x i) (y j) = if i = j then 1 else 0

/-- **§3.2**: the split torus `S_F ⊆ O(V)` of a hyperbolic frame `F = (x, y)`, generated by the
pair tori `TauCeti.QuadraticMap.hyperbolicPairTorus`. -/
def frameTorus (Q : QuadraticForm K V) {r : ℕ} {x y : Fin r → V}
    (hF : IsHyperbolicFrame Q x y) : Subgroup (V ≃ₗ[K] V) :=
  Subgroup.closure
    (⋃ i : Fin r, Set.range fun t : Kˣ =>
      (TauCeti.QuadraticMap.hyperbolicPairTorus Q
        (by rw [← QuadraticMap.associated_eq_self_apply (S := K) Q]; exact hF.ortho_x i i)
        (by rw [← QuadraticMap.associated_eq_self_apply (S := K) Q]; exact hF.ortho_y i i)
        (by simpa using hF.polar_xy i i) t : V ≃ₗ[K] V))

/-- **§3.2**: a hyperbolic frame of size `r` exists if and only if `r ≤ wittIndex(V)`. -/
theorem exists_isHyperbolicFrame_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) (r : ℕ) :
    (∃ x y : Fin r → V, IsHyperbolicFrame Q x y) ↔
      r ≤ (TauCeti.formClass Q hQ).wittIndex :=
  sorry

/-- **§3.2**: for `|K| > 3`, the centralizer of `S_F` in `O(V)` consists of the isometries
preserving every line `K x_i` and `K y_i`. -/
theorem centralizer_frameTorus_of_three_lt_card (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (hK : 3 < ENat.card K) {r : ℕ} {x y : Fin r → V} (hF : IsHyperbolicFrame Q x y)
    (g : orthogonalGroup Q) :
    (∀ s ∈ frameTorus Q hF, Commute (g : V ≃ₗ[K] V) s) ↔
      (∀ i, ∃ a : Kˣ, (g : V ≃ₗ[K] V) (x i) = (a : K) • x i ∧
        (g : V ≃ₗ[K] V) (y i) = ((a⁻¹ : Kˣ) : K) • y i) :=
  sorry

/-- **§3.2**: `O(V)` acts transitively on frames of size `r`; `SO(V)` acts transitively unless
`2r = dim V > 0`, in which case it has two orbits (represented by `(x, y)` and swapping `x 0` with
`y 0`); and `S_F` and `S_F'` are always conjugate under `SO(V)`. -/
theorem frame_transitivity_and_torus_conj (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {r : ℕ} {x y x' y' : Fin r → V}
    (hF : IsHyperbolicFrame Q x y) (hF' : IsHyperbolicFrame Q x' y') :
    (∃ g ∈ orthogonalGroup Q, (∀ i, g (x i) = x' i) ∧ (∀ i, g (y i) = y' i)) ∧
    ((2 * r < Module.finrank K V ∨ r = 0) →
      ∃ g ∈ specialOrthogonalGroup Q, (∀ i, g (x i) = x' i) ∧ (∀ i, g (y i) = y' i)) ∧
    ((2 * r = Module.finrank K V ∧ 0 < r) →
      let xSwap : Fin r → V := fun i => if i.val = 0 then y i else x i
      let ySwap : Fin r → V := fun i => if i.val = 0 then x i else y i
      (¬ ∃ g ∈ specialOrthogonalGroup Q, (∀ i, g (x i) = xSwap i) ∧ (∀ i, g (y i) = ySwap i)) ∧
      ((∃ g ∈ specialOrthogonalGroup Q, (∀ i, g (x i) = x' i) ∧ (∀ i, g (y i) = y' i)) ∨
        (∃ g ∈ specialOrthogonalGroup Q,
          (∀ i, g (xSwap i) = x' i) ∧ (∀ i, g (ySwap i) = y' i)))) ∧
    (∃ g ∈ specialOrthogonalGroup Q,
      ∀ s : V ≃ₗ[K] V, s ∈ frameTorus Q hF ↔ g * s * g⁻¹ ∈ frameTorus Q hF') :=
  sorry

end Layer3

/-! ## Layer 4: the Cayley transform -/

section Layer4

variable {K : Type u} [Field K] [Invertible (2 : K)]
  {V : Type v} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- **§4.1**: `TauCeti.cayleyCoord 1` is an involutive `O(V)`-equivariant bijection between
`{X ∈ so(V) | IsUnit (1 + X)}` and `{g ∈ O(V) | IsUnit (1 + g)}`, landing in `SO(V)`, preserving
commutants, (absolute) semisimplicity, and sending nilpotents to unipotents. -/
theorem cayley_bijection (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) :
    (∀ X : Module.End K V, X ∈ skewAdjointLieSubalgebra Q.polarBilin → IsUnit (1 + X) →
      IsUnit (1 + TauCeti.cayleyCoord (1 : Module.End K V) X) ∧
      TauCeti.cayleyCoord (1 : Module.End K V) (TauCeti.cayleyCoord (1 : Module.End K V) X) = X ∧
      (∃ g ∈ specialOrthogonalGroup Q,
        g.toLinearMap = TauCeti.cayleyCoord (1 : Module.End K V) X) ∧
      (∀ h ∈ orthogonalGroup Q,
        TauCeti.cayleyCoord (1 : Module.End K V)
          (h.toLinearMap.comp (X.comp h.symm.toLinearMap)) =
          h.toLinearMap.comp
            ((TauCeti.cayleyCoord (1 : Module.End K V) X).comp h.symm.toLinearMap)) ∧
      (∀ Y : Module.End K V,
        Commute Y (TauCeti.cayleyCoord (1 : Module.End K V) X) ↔ Commute Y X) ∧
      (Module.End.IsSemisimple (TauCeti.cayleyCoord (1 : Module.End K V) X) ↔
        Module.End.IsSemisimple X) ∧
      ((minpoly K (TauCeti.cayleyCoord (1 : Module.End K V) X)).Separable ↔
        (minpoly K X).Separable) ∧
      (IsNilpotent (TauCeti.cayleyCoord (1 : Module.End K V) X - 1) ↔ IsNilpotent X)) ∧
    (∀ g ∈ orthogonalGroup Q, IsUnit (1 + g.toLinearMap) →
      g ∈ specialOrthogonalGroup Q ∧
      TauCeti.cayleyCoord (1 : Module.End K V) g.toLinearMap ∈
        skewAdjointLieSubalgebra Q.polarBilin ∧
      IsUnit (1 + TauCeti.cayleyCoord (1 : Module.End K V) g.toLinearMap) ∧
      TauCeti.cayleyCoord (1 : Module.End K V)
        (TauCeti.cayleyCoord (1 : Module.End K V) g.toLinearMap) = g.toLinearMap) :=
  sorry

/-- **§4.2**: over an infinite field, for any `X ∈ so(V)` there exists `t ∈ Kˣ` with `1 + tX`
invertible and `g = c(tX) ∈ SO(V)` having the same commutant as `X`. -/
theorem exists_specialOrthogonal_centralizer_eq [Infinite K]
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {X : Module.End K V} (hX : X ∈ skewAdjointLieSubalgebra Q.polarBilin) :
    ∃ (t : Kˣ) (g : specialOrthogonalGroup Q),
      IsUnit (1 + (t : K) • X) ∧
      (g : V ≃ₗ[K] V).toLinearMap = TauCeti.cayleyCoord (1 : Module.End K V) ((t : K) • X) ∧
      ∀ Y : Module.End K V, Commute Y (g : V ≃ₗ[K] V).toLinearMap ↔ Commute Y X :=
  sorry

end Layer4

/-! ## Layer 5: nilpotent and unipotent classes -/

section Layer5

variable {K : Type u} [Field K] [Invertible (2 : K)]
  {V : Type v} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  {V' : Type w} [AddCommGroup V'] [Module K V'] [FiniteDimensional K V']

/-- **§5.1**: the radical subspace `(ker N^(i-1) + N(ker N^(i+1))) ∩ ker N^i` inside `ker N^i`. -/
def multiplicityRadical (N : Module.End K V) (i : ℕ) : Submodule K (LinearMap.ker (N ^ i)) :=
  (LinearMap.ker (N ^ (i - 1)) ⊔ (LinearMap.ker (N ^ (i + 1))).map N).comap
    (LinearMap.ker (N ^ i)).subtype

/-- **§5.1**: the multiplicity space `W_i = ker N^i / (ker N^(i-1) + N(ker N^(i+1)))`. -/
abbrev MultiplicitySpace (N : Module.End K V) (i : ℕ) : Type v :=
  LinearMap.ker (N ^ i) ⧸ multiplicityRadical N i

/-- **§5.1**: the multiplicity space `W_i` has dimension equal to the multiplicity of `i` in the
Jordan partition of `N`, and `(x, y) ↦ b(x, N^(i-1) y)` induces a nondegenerate bilinear form `b_i`
on `W_i`, symmetric for odd `i` and alternating for even `i` (so `dim W_i` is even for even `i`). -/
theorem multiplicitySpace_form (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {N : Module.End K V} (hN : N ∈ skewAdjointLieSubalgebra Q.polarBilin) (hnil : IsNilpotent N)
    {i : ℕ} (hi : 1 ≤ i) :
    Module.finrank K (MultiplicitySpace N i) = (N.jordanPartition hnil).parts.count i ∧
    ∃ b_i : LinearMap.BilinForm K (MultiplicitySpace N i),
      b_i.Nondegenerate ∧
      (∀ x y : LinearMap.ker (N ^ i),
        b_i (Submodule.Quotient.mk x) (Submodule.Quotient.mk y) =
          QuadraticMap.associated (R := K) Q x ((N ^ (i - 1)) y)) ∧
      (Odd i → b_i.IsSymm) ∧
      (Even i → b_i.IsAlt ∧ Even (Module.finrank K (MultiplicitySpace N i))) :=
  sorry

/-- **§5.2**: uniqueness for nilpotent elements of `so(V)`: `(V, Q, N) ≅ (V', Q', N')` if and only
if their Jordan multiplicities agree for even `i` and their odd-part quadratic forms `q_i` are
isometric for all odd `i`. -/
theorem nilpotent_operatorEquivalent_iff
    (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (Q' : QuadraticForm K V') (hQ' : Q'.Nondegenerate)
    {N : Module.End K V} (hN : N ∈ skewAdjointLieSubalgebra Q.polarBilin) (hnil : IsNilpotent N)
    {N' : Module.End K V'} (hN' : N' ∈ skewAdjointLieSubalgebra Q'.polarBilin)
    (hnil' : IsNilpotent N') :
    SingleOperatorEquivalent Q N Q' N' ↔
      (∀ i : ℕ, 1 ≤ i → Even i →
        (N.jordanPartition hnil).parts.count i = (N'.jordanPartition hnil').parts.count i) ∧
      (∀ i : ℕ, Odd i →
        ∃ e : MultiplicitySpace N i ≃ₗ[K] MultiplicitySpace N' i,
          ∀ x : LinearMap.ker (N ^ i), ∀ y : LinearMap.ker (N' ^ i),
            e (Submodule.Quotient.mk x) = Submodule.Quotient.mk y →
              QuadraticMap.associated (R := K) Q x ((N ^ (i - 1)) x) =
                QuadraticMap.associated (R := K) Q' y ((N' ^ (i - 1)) y)) :=
  sorry

/-- **§5.2**: existence for nilpotent elements of `so(V)`: nonnegative multiplicities `m_i`
(`m_0 = 0`, `∑ i m_i = dim V`, `m_i` even for even `i`) and nondegenerate quadratic forms `q_i`
of dimension `m_i` for odd `i` arise from a nilpotent `N ∈ so(V)` if and only if `Q` and
`⊥_(i odd) (-1)^((i-1)/2) q_i` have isometric anisotropic parts. -/
theorem exists_nilpotent_of_invariants_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    (m : ℕ →₀ ℕ) (hm0 : m 0 = 0)
    (hsum : m.sum (fun i c => i * c) = Module.finrank K V)
    (heven : ∀ i, Even i → Even (m i))
    (q : ∀ i, Odd i → QuadraticForm K (Fin (m i) → K))
    (hq : ∀ i (hi : Odd i), (q i hi).Nondegenerate) :
    (∃ (N : Module.End K V) (_ : N ∈ skewAdjointLieSubalgebra Q.polarBilin)
        (hnil : IsNilpotent N),
      (∀ i, 1 ≤ i → (N.jordanPartition hnil).parts.count i = m i) ∧
      (∀ i (hi : Odd i),
        ∃ e : MultiplicitySpace N i ≃ₗ[K] (Fin (m i) → K),
          ∀ x : LinearMap.ker (N ^ i),
            QuadraticMap.associated (R := K) Q x ((N ^ (i - 1)) x) =
              q i hi (e (Submodule.Quotient.mk x)))) ↔
      (TauCeti.formClass Q hQ).anisotropicPart =
        ((m.support.filter Odd).attach.sum (fun ⟨i, hi⟩ =>
          have hodd : Odd i := (Finset.mem_filter.mp hi).2
          TauCeti.formClass (((-1 : K) ^ ((i - 1) / 2)) • q i hodd)
            ((QuadraticMap.nondegenerate_smul_iff
              (IsUnit.mk0 _ (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)))
              (q i hodd)).mpr (hq i hodd)))).anisotropicPart :=
  sorry

/-- **§5.3**: for nilpotent `N ∈ so(V)` and `g ∈ O(V)_N`, `det g = ∏_(i odd) det g_i`, where
`g_i` is the induced endomorphism on `MultiplicitySpace N i`. -/
theorem det_eq_prod_det_multiplicitySpace (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {N : Module.End K V} (hN : N ∈ skewAdjointLieSubalgebra Q.polarBilin) (hnil : IsNilpotent N)
    (g : V ≃ₗ[K] V) (hg : g ∈ orthogonalCentralizer Q (fun _ : Unit => N))
    (gi : ∀ i : ℕ, Module.End K (MultiplicitySpace N i))
    (hgi : ∀ (i : ℕ) (x y : LinearMap.ker (N ^ i)), (y : V) = g x →
      gi i (Submodule.Quotient.mk x) = Submodule.Quotient.mk y) :
    LinearMap.det g.toLinearMap =
      ∏ i ∈ (Finset.range (Module.finrank K V + 1)).filter Odd, LinearMap.det (gi i) :=
  sorry

/-- **§5.3**: for nilpotent `N ∈ so(V)`, the `O(V)`-class of `N` splits into two `SO(V)`-classes
if and only if `V ≠ 0` and all parts of the Jordan partition of `N` are even (in which case `V` is
hyperbolic and `4 ∣ dim V`). -/
theorem nilpotent_splits_iff (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {N : Module.End K V} (hN : N ∈ skewAdjointLieSubalgebra Q.polarBilin) (hnil : IsNilpotent N) :
    ((Nontrivial V ∧ ∀ k ∈ orthogonalCentralizer Q (fun _ : Unit => N), LinearEquiv.det k = 1) ↔
      Nontrivial V ∧ ∀ i ∈ (N.jordanPartition hnil).parts, Even i) ∧
    ((∀ i ∈ (N.jordanPartition hnil).parts, Even i) →
      (TauCeti.formClass Q hQ).anisotropicPart = 0 ∧ 4 ∣ Module.finrank K V) :=
  sorry

/-- **§5.4**: exact dimension of `so(V)_N` for nilpotent `N ∈ so(V)`, the lower bound
`dim so(V)_N ≥ ⌊dim V / 2⌋`, and the characterization of equality. -/
theorem finrank_soCentralizer_nilpotent (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {N : Module.End K V} (hN : N ∈ skewAdjointLieSubalgebra Q.polarBilin) (hnil : IsNilpotent N) :
    let p := N.jordanPartition hnil
    let o := (p.parts.filter (fun i => i % 2 = 1)).card
    2 * Module.finrank K (soCentralizerSet Q {N}) =
      (p.conjugate.parts.map (· ^ 2)).sum - o ∧
    Module.finrank K V / 2 ≤ Module.finrank K (soCentralizerSet Q {N}) ∧
    (Module.finrank K (soCentralizerSet Q {N}) = Module.finrank K V / 2 ↔
      Module.finrank K V = 0 ∨
      (Odd (Module.finrank K V) ∧ p.parts = {Module.finrank K V}) ∨
      (Even (Module.finrank K V) ∧ 0 < Module.finrank K V ∧
        p.parts = {Module.finrank K V - 1, 1})) :=
  sorry

/-- **§5.5**: a nilpotent `N ∈ so(V)` is regular if `dim so(V)_N = ⌊dim V / 2⌋`. -/
def IsRegularNilpotent (Q : QuadraticForm K V) (N : Module.End K V) : Prop :=
  N ∈ skewAdjointLieSubalgebra Q.polarBilin ∧ IsNilpotent N ∧
    Module.finrank K (soCentralizerSet Q {N}) = Module.finrank K V / 2

/-- **§5.5**: power criterion, existence (`dim V_an ≤ 2`), and uniqueness in odd dimension or
`dim V ≤ 2` for regular nilpotent elements of `so(V)`. -/
theorem regularNilpotent_existence_and_criterion (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) :
    (∀ N : Module.End K V, N ∈ skewAdjointLieSubalgebra Q.polarBilin → IsNilpotent N →
      1 ≤ Module.finrank K V →
      (IsRegularNilpotent Q N ↔
        if Odd (Module.finrank K V) then N ^ (Module.finrank K V - 1) ≠ 0
        else N ^ (Module.finrank K V - 2) ≠ 0)) ∧
    ((∃ N, IsRegularNilpotent Q N) ↔
      (TauCeti.formClass Q hQ).anisotropicPart.rank ≤ 2) ∧
    (((Odd (Module.finrank K V) ∧ (TauCeti.formClass Q hQ).anisotropicPart.rank = 1) ∨
        Module.finrank K V ≤ 2) →
      ∀ N N', IsRegularNilpotent Q N → IsRegularNilpotent Q N' →
        ∃ g ∈ specialOrthogonalGroup Q, ∀ x, g (N x) = N' (g x)) :=
  sorry

/-- **§5.5**: classification of regular nilpotent `SO(V)`-classes in even dimension
`n = 2k + 2 ≥ 4` (`dim V_an ≤ 2`): the square class `ν(N)` of `Q(N^k v)` is independent of `v`
with `N^(2k) v ≠ 0`, is represented by the binary form `P` with `V ≅ kH ⊥ P`, separates the
`SO(V)`-classes, hits every square class represented by `P`, satisfies `ν(cN) = ν(N)`, and fits in
an orthogonal decomposition `V = D ⊥ U` with `D` a line killed by `N` and `U` stable under `N`
with `N` regular on `U` and `U ≅ kH ⊥ ⟨ν(N)⟩`. -/
theorem regularNilpotent_even_classification (Q : QuadraticForm K V) (hQ : Q.Nondegenerate)
    {k : ℕ} (hk : 1 ≤ k) (hn : Module.finrank K V = 2 * k + 2)
    {P : QuadraticForm K (Fin 2 → K)} (hP : P.Nondegenerate)
    (hVP : TauCeti.formClass Q hQ = k • TauCeti.hyperbolicClass K + TauCeti.formClass P hP) :
    (∀ N N', IsRegularNilpotent Q N → IsRegularNilpotent Q N' →
      ∀ v v' : V, (N ^ (2 * k)) v ≠ 0 → (N' ^ (2 * k)) v' ≠ 0 →
        Q ((N ^ k) v) ≠ 0 ∧
        ((∃ g ∈ specialOrthogonalGroup Q, ∀ x, g (N x) = N' (g x)) ↔
          IsSquare (Q ((N ^ k) v) * Q ((N' ^ k) v')))) ∧
    (∀ a : Kˣ, a ∈ QuadraticMap.unitValueSet P ↔
      ∃ N v, IsRegularNilpotent Q N ∧ (N ^ (2 * k)) v ≠ 0 ∧
        IsSquare ((a : K) * Q ((N ^ k) v))) ∧
    (∀ N v, IsRegularNilpotent Q N → (N ^ (2 * k)) v ≠ 0 →
      ∃ D U : Submodule K V,
        IsCompl D U ∧
        (∀ x ∈ D, ∀ y ∈ U, QuadraticMap.associated (R := K) Q x y = 0) ∧
        Module.finrank K D = 1 ∧
        (∀ x ∈ D, N x = 0) ∧
        (∀ x ∈ U, N x ∈ U) ∧
        (∃ u ∈ U, (N ^ (2 * k)) u ≠ 0) ∧
        (Q.restrict U).Equivalent
          ((QuadraticMap.weightedSumSquares K (fun _ : Fin k => (1 : K))).prod
            ((QuadraticMap.weightedSumSquares K (fun _ : Fin k => (-1 : K))).prod
              (Q ((N ^ k) v) • (QuadraticMap.sq : QuadraticForm K K))))) ∧
    (∀ (N : Module.End K V) (v : V) (c : Kˣ),
      IsRegularNilpotent Q N → (N ^ (2 * k)) v ≠ 0 →
        IsSquare (Q ((((c : K) • N) ^ k) v) * Q ((N ^ k) v))) :=
  sorry

/-- **§5.6**: `u ↦ c(u)` is an `O(V)`-equivariant bijection from unipotent elements of `O(V)` to
nilpotent elements of `so(V)`, every unipotent element of `O(V)` lies in `SO(V)`, and `u - 1` and
`c(u)` have the same Jordan partition. -/
theorem cayley_unipotent_bijection (Q : QuadraticForm K V) (hQ : Q.Nondegenerate) :
    (∀ u ∈ orthogonalGroup Q, ∀ hu : IsNilpotent (u.toLinearMap - 1),
      u ∈ specialOrthogonalGroup Q ∧
      IsUnit (1 + u.toLinearMap) ∧
      TauCeti.cayleyCoord (1 : Module.End K V) u.toLinearMap ∈
        skewAdjointLieSubalgebra Q.polarBilin ∧
      (∀ h ∈ orthogonalGroup Q,
        TauCeti.cayleyCoord (1 : Module.End K V)
          (h.toLinearMap.comp (u.toLinearMap.comp h.symm.toLinearMap)) =
          h.toLinearMap.comp
            ((TauCeti.cayleyCoord (1 : Module.End K V) u.toLinearMap).comp h.symm.toLinearMap)) ∧
      ∃ hnil : IsNilpotent (TauCeti.cayleyCoord (1 : Module.End K V) u.toLinearMap),
        Module.End.jordanPartition (TauCeti.cayleyCoord (1 : Module.End K V) u.toLinearMap) hnil =
          Module.End.jordanPartition (u.toLinearMap - 1) hu) ∧
    (∀ N ∈ skewAdjointLieSubalgebra Q.polarBilin, IsNilpotent N →
      IsUnit (1 + N) ∧
      ∃ u ∈ specialOrthogonalGroup Q,
        u.toLinearMap = TauCeti.cayleyCoord (1 : Module.End K V) N ∧
        IsNilpotent (u.toLinearMap - 1)) :=
  sorry

end Layer5

end TauCetiRoadmap.OrthogonalConjugacyClasses
