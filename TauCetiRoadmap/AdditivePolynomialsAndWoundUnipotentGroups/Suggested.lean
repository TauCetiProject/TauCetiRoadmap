module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.AdditiveGroup.Scheme
public import TauCeti.Algebra.AlgebraicGroup.Unipotent.Basic
public import TauCeti.Algebra.AlgebraicGroup.Smooth.CommHopfAlgCat
public import TauCeti.Algebra.AlgebraicGroup.Solvable.Basic
public import TauCeti.Algebra.AlgebraicGroup.Connected.CommHopfAlgCat
public import TauCeti.Algebra.AlgebraicGroup.Torus.Basic
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Quotient.Basic
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Coinvariants.Quotient
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.BaseChange
public import TauCeti.Algebra.AlgebraicGroup.FiniteType.BaseChange
public import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.Basic
public import TauCeti.CategoryTheory.Monoidal.SemidirectProduct.Basic
public import TauCeti.Topology.Algebra.PointTopology.Basic

/-!
# Additive polynomials and wound unipotent groups: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need: additivity of polynomials, p-polynomials, the evaluation of twisted
polynomials, the Hopf map of a matrix over `R{F}`, and the properties (S), (W), (S′) and (W′).

The headline theorems stated here are:

* README §1.1: over a commutative ring in which `p = 0`, a polynomial is additive exactly when it
  is a p-polynomial;
* README §1.3: the homomorphisms `𝔾_aⁿ → 𝔾_aᵐ` are the `m × n` matrices over `R{F}`, with
  composition the matrix product;
* README §5.5: Russell's theorem, the forms of `𝔾_a` are the closed subgroups
  `y^(pⁿ) = ev(τ)(x)` of `𝔾_a²` with `τ` of nonzero constant coefficient;
* README §6.2: a smooth unipotent group is wound exactly when it has no closed subgroup
  isomorphic to `𝔾_a`;
* README §6.4: Tits' split part, its normality, the wound quotient, the decomposition of the
  underlying scheme, and its compatibility with separable field extensions;
* README §6.5: a smooth connected unipotent group is wound exactly when its points over
  `k[x][1/h]` are its points over `k`, for separable `h`;
* README §7.3: tori act trivially on wound smooth connected unipotent groups;
* README §8.3: Conrad's structure theorem, a smooth connected solvable group has a largest
  closed subgroup with (S′), which is normal with quotient having (W′);
* README §9.1: Oesterlé's criterion, compactness of the points over a local field of
  characteristic `p` exactly for wound groups.

Every headline theorem of the README is statable at the pins and stated here.

Where a quotient or a torus enters, the coordinate Hopf algebra is taken in the universe of the
base field (Tau Ceti's `TauCeti.torusCommHopfAlgProperty` and `CommHopfAlgCat.grpObj` require it,
and the bundled Hopf structure of the quotient `TauCeti.CommHopfAlgCat.coinvariants` is compared
with `𝔾_a` by an isomorphism in that category); a finitely generated algebra over a field is a
quotient of a polynomial ring over it, so nothing is lost. For the same reason the separable
extension `K` of `isSplitPart_baseChange` lies in the universe of `k`, so that the base change of
`G` is again a Hopf algebra in the universe of its base field. Nothing is lost here either: a
closed subgroup of `G_K` with (S), with a chain witnessing (S), is defined over a finitely
generated subextension of `K`, which is separable over `k` and has a copy in that universe. The
splitting field `K` of `exists_baseChange_iso_additiveGroup_iff` lies in that universe as well,
which loses nothing: every form of `𝔾_a` splits over a finite purely inseparable extension of `k`
(Rus70, Lemmas 1.1 and 1.2).
-/

@[expose] public section

universe u v

namespace TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups

open CategoryTheory TauCeti
open scoped TensorProduct

noncomputable section

/-! ## Layer 1: Additive polynomials and twisted polynomial rings -/

section Additive

variable {σ R : Type*} [CommRing R]

/-- A polynomial `f` in the variables `(x_i)_(i ∈ σ)` is **additive** when `f(x + y) = f(x) + f(y)`
in the polynomial ring on two copies of the variables: substituting `x_i + y_i` for `x_i` gives
the sum of the two copies of `f` (README §1.1; Con15, Prop. 1.6). -/
def IsAdditivePolynomial (f : MvPolynomial σ R) : Prop :=
  MvPolynomial.aeval
      (fun i : σ ↦ (MvPolynomial.X (Sum.inl i) + MvPolynomial.X (Sum.inr i) :
        MvPolynomial (σ ⊕ σ) R)) f =
    MvPolynomial.rename Sum.inl f + MvPolynomial.rename Sum.inr f

/-- A **p-polynomial** is a linear combination of the monomials `x_i^(pᵉ)`, `e ≥ 0`: every monomial
of its support is a single variable raised to a power of `p` (README, Conventions; Con15,
Def. 1.5). -/
def IsPPolynomial (p : ℕ) (f : MvPolynomial σ R) : Prop :=
  ∀ m ∈ f.support, ∃ (i : σ) (e : ℕ), m = Finsupp.single i (p ^ e)

/-- **The additive polynomials are the p-polynomials.** Over a commutative ring in which the prime
`p` vanishes, a polynomial in any family of variables is additive exactly when it is a
p-polynomial (README §1.1; Con15, Prop. 1.6, over a field; Exercise U.2(iii), in one variable). -/
theorem isAdditivePolynomial_iff_isPPolynomial {p : ℕ} [Fact p.Prime] (hp : (p : R) = 0)
    (f : MvPolynomial σ R) : IsAdditivePolynomial f ↔ IsPPolynomial p f := by
  sorry

end Additive

section VectorGroup

/-- The value `Σ aᵢ x^(pⁱ)` of the twisted polynomial `f = Σ aᵢ Fⁱ` at an element `x` of a
commutative `R`-algebra (README, Conventions and §1.2). -/
def twistedEval (p : ℕ) {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    (f : SkewPolynomial R) (x : A) : A :=
  f.sum fun n a ↦ algebraMap R A a * x ^ (p ^ n)

/-- The Hopf map `O(𝔾_aᵐ) → O(𝔾_aⁿ)` of an `m × n` matrix `A` over `R{F}`: the `R`-algebra map
from `SymmetricAlgebra R (Fin m → R)` to `SymmetricAlgebra R (Fin n → R)` sending the coordinate
`y_i` to `Σ_j twistedEval p (A i j) x_j` (README §1.3). -/
def vectorGroupHom (p : ℕ) {R : Type*} [CommRing R] {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) (SkewPolynomial R)) :
    SymmetricAlgebra R (Fin m → R) →ₐ[R] SymmetricAlgebra R (Fin n → R) :=
  SymmetricAlgebra.lift ((Pi.basisFun R (Fin m)).constr R fun i ↦
    ∑ j, twistedEval p (A i j) (SymmetricAlgebra.ι R (Fin n → R) (Pi.single j 1)))

/-- **Homomorphisms of vector groups are matrices over `R{F}`.** Over a commutative ring of
characteristic `p`, the Hopf map of every `m × n` matrix over `R{F}` is a bialgebra map, and every
bialgebra map `O(𝔾_aᵐ) → O(𝔾_aⁿ)` is the Hopf map of exactly one such matrix (README §1.3;
Con15, Prop. 1.6, over a field). -/
theorem vectorGroupHom_bijective {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R] [CharP R p]
    {m n : ℕ} :
    (∀ A : Matrix (Fin m) (Fin n) (SkewPolynomial R),
        ∃ φ : SymmetricAlgebra R (Fin m → R) →ₐc[R] SymmetricAlgebra R (Fin n → R),
          (φ : SymmetricAlgebra R (Fin m → R) →ₐ[R] SymmetricAlgebra R (Fin n → R)) =
            vectorGroupHom p A) ∧
      ∀ φ : SymmetricAlgebra R (Fin m → R) →ₐc[R] SymmetricAlgebra R (Fin n → R),
        ∃! A : Matrix (Fin m) (Fin n) (SkewPolynomial R),
          (φ : SymmetricAlgebra R (Fin m → R) →ₐ[R] SymmetricAlgebra R (Fin n → R)) =
            vectorGroupHom p A := by
  sorry

/-- **Composition is the matrix product.** For the twist `F·a = aᵖ·F` of `R{F}` (an action of
`Multiplicative ℕ` whose generator acts by `a ↦ aᵖ`, which is
`RingHom.powersMulSemiringAction (frobenius R p)`), the Hopf map of `A·B` is that of `A` followed
by that of `B`, as `(f ∘ g)^* = g^* ∘ f^*` (README §1.3 and Conventions). -/
theorem vectorGroupHom_mul {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R] [CharP R p]
    [MulSemiringAction (Multiplicative ℕ) R]
    (hF : ∀ a : R, (Multiplicative.ofAdd 1 : Multiplicative ℕ) • a = a ^ p) {l m n : ℕ}
    (A : Matrix (Fin m) (Fin n) (SkewPolynomial R))
    (B : Matrix (Fin n) (Fin l) (SkewPolynomial R)) :
    vectorGroupHom p (A * B) = (vectorGroupHom p B).comp (vectorGroupHom p A) := by
  sorry

end VectorGroup

/-! ## Layer 4: Split unipotent groups -/

section Split

variable {k : Type u} [Field k]

/-- Property **(S)**: a `k`-group `U` is **split** when `O(U) = k`, or when `U` has a normal closed
subgroup `U_1` with (S) such that `U/U_1 ≅ 𝔾_a`. Unwinding the induction, `U` has a chain of
closed subgroups `U = U_0 ⊇ U_1 ⊇ … ⊇ U_n = 1`, each normal in the preceding one, with every
quotient isomorphic to `𝔾_a` (README, Conventions; Con15, Def. 1.3; Oes84, V 2.1). The quotient
`U/U_1` is represented by the functions invariant under right translation by `U_1`. -/
inductive IsSplit : FiniteTypeCommHopfAlgCat.{u, u} k → Prop
  | trivial (H : FiniteTypeCommHopfAlgCat.{u, u} k) (h : Function.Bijective (algebraMap k H)) :
      IsSplit H
  | extension (H : FiniteTypeCommHopfAlgCat.{u, u} k) (I : HopfIdeal k H) (hI : I.IsNormal)
      (e : Nonempty (CommHopfAlgCat.coinvariants (H := H.obj) hI ≅
        AdditiveGroup.coordinateHopfAlgebra k))
      (h : IsSplit (FiniteTypeCommHopfAlgCat.quotient H I)) : IsSplit H

end Split

/-! ## Layer 5: Wound commutative groups and forms of `𝔾_a` -/

section Wound

variable {k : Type u} [Field k]

/-- Property **(W)**: the `k`-scheme `Spec H` is **wound** when the map `U(k) → U(k[x])` induced by
`k ⊆ k[x]` is bijective, that is, every morphism of `k`-schemes from the affine line to it is
constant (README, Conventions; Con15, Def. 2.1; Oes84, V 3.1). -/
def IsWound (H : Type v) [CommRing H] [Algebra k H] : Prop :=
  Function.Bijective fun x : H →ₐ[k] k ↦ (Algebra.ofId k (Polynomial k)).comp x

/-- **Russell's forms of `𝔾_a`.** Over a field `k` of characteristic `p`, a `k`-group `G` is a form
of `𝔾_a`, that is, `G_K ≅ 𝔾_a` for some field extension `K/k`, exactly when `G` is isomorphic to
a closed subgroup `(Fⁿ, τ)` of `𝔾_a²`: the quotient of `O(𝔾_a²) = k[x, y]` by a Hopf ideal whose
underlying ideal is generated by `y^(pⁿ) − Σ aᵢ x^(pⁱ)`, for some `n ≥ 0` and some
`τ = Σ aᵢ Fⁱ ∈ k{F}` with `a_0 ≠ 0` (README §5.5; Rus70, Theorem 2.1). -/
theorem exists_baseChange_iso_additiveGroup_iff {p : ℕ} [Fact p.Prime] [CharP k p]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k) :
    (∃ (K : Type u) (_ : Field K) (_ : Algebra k K),
        Nonempty ((FiniteTypeCommHopfAlgCat.baseChange (K := K) G).obj ≅
          AdditiveGroup.coordinateHopfAlgebra K)) ↔
      ∃ (n : ℕ) (τ : SkewPolynomial k) (_ : τ.coeff 0 ≠ 0)
        (I : HopfIdeal k (SymmetricAlgebra k (Fin 2 → k))),
        I.toIdeal = Ideal.span {(SymmetricAlgebra.ι k (Fin 2 → k) (Pi.single 1 1) ^ p ^ n -
          twistedEval p τ (SymmetricAlgebra.ι k (Fin 2 → k) (Pi.single 0 1)))} ∧
        Nonempty (G.obj ≅
          CommHopfAlgCat.quotient (CommHopfAlgCat.of k (SymmetricAlgebra k (Fin 2 → k))) I) := by
  sorry

end Wound

/-! ## Layer 6: Structure of smooth unipotent groups -/

section Structure

variable {k : Type u} [Field k]

/-- The Hopf ideal `I` of `O(G)` cuts out the **largest closed subgroup with (S)**: `V(I)` has (S),
and `V(J) ⊆ V(I)` for every Hopf ideal `J` whose closed subgroup `V(J)` has (S) (README §6.4). -/
def IsSplitPart (G : FiniteTypeCommHopfAlgCat.{u, u} k) (I : HopfIdeal k G) : Prop :=
  IsSplit (FiniteTypeCommHopfAlgCat.quotient G I) ∧
    ∀ J : HopfIdeal k G, IsSplit (FiniteTypeCommHopfAlgCat.quotient G J) → I ≤ J

/-- **Tits' wound criterion.** A smooth unipotent group over a field of characteristic `p` is
wound exactly when it has no closed subgroup isomorphic to `𝔾_a`, that is, when no bialgebra map
`O(G) → k[t]` is surjective (README §6.2; Oes84, V 3.2; Con15, Prop. 3.2). -/
theorem isWound_iff_forall_not_surjective {p : ℕ} [Fact p.Prime] [CharP k p]
    (G : FiniteTypeCommHopfAlgCat.{u, v} k) (hG : smoothUnipotentCommHopfAlgProperty k G) :
    IsWound (k := k) G ↔ ∀ f : G →ₐc[k] SymmetricAlgebra k k, ¬ Function.Surjective f := by
  sorry

/-- **Tits' split part.** A smooth unipotent group `G` over a field of characteristic `p` has a
largest closed subgroup `G_split = V(I)` with (S); it is normal, the quotient `G/G_split` has (W),
and `O(G) ≅ O(G_split) ⊗_k O(G/G_split)` as `k`-algebras, that is, `G ≅ G_split × G/G_split` as
`k`-schemes (README §6.4; Oes84, V 5; Con15, Theorem 3.7). -/
theorem exists_isSplitPart {p : ℕ} [Fact p.Prime] [CharP k p]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k) (hG : smoothUnipotentCommHopfAlgProperty k G) :
    ∃ I : HopfIdeal k G, IsSplitPart G I ∧ ∃ hI : I.IsNormal,
      IsWound (k := k) (CommHopfAlgCat.coinvariants (H := G.obj) hI) ∧
      Nonempty (G ≃ₐ[k]
        FiniteTypeCommHopfAlgCat.quotient G I ⊗[k] CommHopfAlgCat.coinvariants (H := G.obj) hI) := by
  sorry

/-- **The split part commutes with separable extensions.** For every separable extension `K/k`,
algebraic or not, the base change of the Hopf ideal of the split part of `G` is the Hopf ideal of
the split part of `G_K` (README §6.4; Oes84, V 7 b); Con15, Theorem 3.7). -/
theorem isSplitPart_baseChange {p : ℕ} [Fact p.Prime] [CharP k p]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k) (hG : smoothUnipotentCommHopfAlgProperty k G)
    (K : Type u) [Field K] [Algebra k K] [Algebra.IsTranscendentalSeparable k K]
    (I : HopfIdeal k G) (hI : IsSplitPart G I) :
    IsSplitPart (FiniteTypeCommHopfAlgCat.baseChange (K := K) G)
      (CommHopfAlgCat.baseChangeHopfIdeal (K := K) (H := G.obj) I) := by
  sorry

/-- **Wound groups by points over `k[x][1/h]`.** A smooth connected unipotent group `U` over a field
of characteristic `p` is wound exactly when `U(k) → U(k[x][1/h])` is bijective, for any separable
(hence nonzero) `h ∈ k[x]`; for `h = x` this is `U(k[x, 1/x]) = U(k)` (README §6.5; Con15,
Cor. 3.4). -/
theorem isWound_iff_bijective_localizationAway {p : ℕ} [Fact p.Prime] [CharP k p]
    (U : FiniteTypeCommHopfAlgCat.{u, v} k) (hU : smoothUnipotentCommHopfAlgProperty k U)
    (hc : geometricallyConnectedCommHopfAlgProperty k U.obj) {h : Polynomial k}
    (hh : h.Separable) :
    IsWound (k := k) U ↔
      Function.Bijective fun x : U →ₐ[k] k ↦ (Algebra.ofId k (Localization.Away h)).comp x := by
  sorry

end Structure

/-! ## Layer 7: Torus actions -/

section Torus

variable {k : Type u} [Field k]

/-- **Tori act trivially on wound groups.** Every action by group automorphisms of a `k`-torus on
a wound smooth connected unipotent group over a field of characteristic `p` is trivial: its action
morphism `T × U → U` is the second projection (README §7.3; Con15, Cor. 4.4). -/
theorem action_hom_eq_snd_of_isWound {p : ℕ} [Fact p.Prime] [CharP k p]
    (T U : FiniteTypeCommHopfAlgCat.{u, u} k) (hT : torusCommHopfAlgProperty k T)
    (hU : smoothUnipotentCommHopfAlgProperty k U)
    (hc : geometricallyConnectedCommHopfAlgProperty k U.obj) (hW : IsWound (k := k) U)
    (A : GrpObj.Action (CommHopfAlgCat.grpObj T.obj) (CommHopfAlgCat.grpObj U.obj)) :
    A.hom = SemiCartesianMonoidalCategory.snd _ _ := by
  sorry

end Torus

/-! ## Layer 8: Solvable groups over arbitrary fields -/

section Solvable

variable {k : Type u} [Field k]

open scoped LaurentPolynomial

/-- Property **(S′)**: a `k`-group `G` is **split solvable** when `O(G) = k`, or when `G` has a
normal closed subgroup `G_1` with (S′) such that `G/G_1` is isomorphic to `𝔾_a` or to `𝔾_m`, with
coordinate Hopf algebra Mathlib's `k[T;T⁻¹]`. Unwinding the induction, `G` has a chain of closed
subgroups `G = G_0 ⊇ G_1 ⊇ … ⊇ G_n = 1`, each normal in the preceding one, with every quotient
isomorphic to `𝔾_a` or `𝔾_m`; every `G_i` is then smooth and connected (README §8.1; Con15,
Def. 1.3). -/
inductive IsSplitSolvable : FiniteTypeCommHopfAlgCat.{u, u} k → Prop
  | trivial (H : FiniteTypeCommHopfAlgCat.{u, u} k) (h : Function.Bijective (algebraMap k H)) :
      IsSplitSolvable H
  | extension (H : FiniteTypeCommHopfAlgCat.{u, u} k) (I : HopfIdeal k H) (hI : I.IsNormal)
      (e : Nonempty (CommHopfAlgCat.coinvariants (H := H.obj) hI ≅
          AdditiveGroup.coordinateHopfAlgebra k) ∨
        Nonempty (CommHopfAlgCat.coinvariants (H := H.obj) hI ≅ CommHopfAlgCat.of k k[T;T⁻¹]))
      (h : IsSplitSolvable (FiniteTypeCommHopfAlgCat.quotient H I)) : IsSplitSolvable H

/-- Property **(W′)**: the `k`-scheme `G = Spec H` is **wound** in Conrad's sense for solvable
groups when the map `G(k) → G(k[x, 1/x])` induced by `k ⊆ k[x, 1/x]` is bijective, that is, every
morphism of `k`-schemes from `𝔾_m` to `G` is constant (README §8.1; Con15, Def. 5.1). -/
def IsWoundSolvable (H : Type v) [CommRing H] [Algebra k H] : Prop :=
  Function.Bijective fun x : H →ₐ[k] k ↦ (Algebra.ofId k k[T;T⁻¹]).comp x

/-- **Conrad's structure theorem for solvable groups.** A smooth connected solvable group `G` over
a field `k` of any characteristic has a closed subgroup `G_split = V(I)` with (S′) that contains every closed subgroup
with (S′); it is normal, and the quotient `G/G_split` has (W′) (README §8.3; in characteristic
`p > 0` Con15, Theorem 5.4 and the paragraph before it; in characteristic `0` Con15, Example 5.5). -/
theorem exists_isSplitSolvable_isWoundSolvable (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : smoothCommHopfAlgProperty k G.obj)
    (hc : geometricallyConnectedCommHopfAlgProperty k G.obj)
    (hs : geometricallySolvablePointsCommHopfAlgProperty k G.obj) :
    ∃ (I : HopfIdeal k G) (hI : I.IsNormal),
      IsSplitSolvable (FiniteTypeCommHopfAlgCat.quotient G I) ∧
      (∀ J : HopfIdeal k G,
        IsSplitSolvable (FiniteTypeCommHopfAlgCat.quotient G J) → I ≤ J) ∧
      IsWoundSolvable (k := k) (CommHopfAlgCat.coinvariants (H := G.obj) hI) := by
  sorry

end Solvable

/-! ## Layer 9: Rational points over local and global function fields -/

section Local

open scoped TauCeti.PointTopology

/-- **Oesterlé's compactness criterion.** For a nonarchimedean local field `K` of characteristic
`p` and a smooth unipotent `K`-group `G`, the group `G(K)`, with the topology induced from the
product topology on the maps `O(G) → K`, is compact exactly when `G` is wound (README §9.1;
Oes84, VI 1, Théorème). -/
theorem compactSpace_points_iff_isWound {p : ℕ} [Fact p.Prime] (K : Type u) [Field K]
    [ValuativeRel K] [TopologicalSpace K] [IsNonarchimedeanLocalField K] [CharP K p]
    (G : FiniteTypeCommHopfAlgCat.{u, v} K) (hG : smoothUnipotentCommHopfAlgProperty K G) :
    CompactSpace (G →ₐ[K] K) ↔ IsWound (k := K) G := by
  sorry

end Local

end

end TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups
