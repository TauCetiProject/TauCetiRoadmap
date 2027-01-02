module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import TauCeti.Algebra.Module.Torsion.TateModule
public import TauCeti.AlgebraicGeometry.AbelianVariety.Basic
public import TauCeti.AlgebraicGeometry.LineBundle.Degree
public import TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic

/-!
# Néron models and heights, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions their statements need, all with real bodies on native carriers:
schemes over a base are objects of Mathlib's `Over` with its cartesian monoidal structure (the fibre
product), commutative groups are `GrpObj` with `IsCommMonObj`, line-bundle classes are Tau Ceti's
`LineBundleClass` with its pullback and degree `LineBundleClass.eulerDegree`, abelian varieties are
Tau Ceti's `AbelianVariety`, Tate modules are Tau Ceti's `TauCeti.TateModule`.

A *base* is a finite field `k` and a scheme `X` with `π : X ⟶ Spec k` smooth of relative dimension
one, projective (Tau Ceti's `IsProjective`) and geometrically connected; `X` is then integral, and
the binder `[IsIntegral X]` that Mathlib's function field `X.functionField` needs adds no
hypothesis.

Headline theorems stated here (README section, Lean name):

* 1.6 with 1.1 (b), the Frobenius polynomial of a good commutative group over a finite field:
  existence and uniqueness of the polynomial fitted to the point counts,
  `existsUnique_isFittedToCounts`; finiteness of the `ℓ`-torsion, finite dimension of the rational
  Tate module and the characteristic polynomial of geometric Frobenius on it,
  `charpoly_rationalTateModule`; degree and constant term for an abelian variety,
  `isFittedToCounts_abelianVariety`.
* 2.1, the residue tests in equal positive characteristic, `residueTests`.
* 3.4 (b), the Mordell–Weil package: existence and uniqueness of the height of a dual triple, a
  height witness and a positive regulator, `mordellWeilPackage`. Its clause on finite generation
  of `A(K)` is HeightsRationalPointsAndObstructions §5.13b (stated there for every field finitely
  generated over its prime field) and is not restated.
* 3.5, heights on proper models, `properHeights`.

Not statable at the pins:

* 2.2 (c), the local factors theorem, and with it 2.2 (d) and 2.8: their local polynomial is
  defined by geometric Frobenius on the inertia invariants of `H¹(A_K̄, ℚ_ℓ)`, the `ℚ_ℓ`-vector
  space `ℚ_ℓ ⊗ lim_n H¹(A_K̄, ℤ/ℓⁿ)` with the linear action of automorphisms of `K̄`. At each finite
  level the pins give the action: Tau Ceti's `CategoryTheory.Sheaf.H.pullback`, with
  `AlgebraicGeometry.Scheme.Hom.smallEtalePullback` and
  `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso`, pulls `H¹(A_K̄, ℤ/ℓⁿ)` back
  along `id × Spec σ`. What the pins lack is the `ℓ`-adic carrier: `Sheaf.H` is an additive group
  only, with no limit over `n` carrying a `ℚ_ℓ`-structure; Mathlib's
  `AlgebraicGeometry.Scheme.EllAdicCohomology` is a bare additive group with no pullback and no
  `ℚ_ℓ`-structure; and the rational limit with its linear action is a construction, not a simple
  definition. 2.8 also needs the local Euler factor of ArithmeticGaloisRepresentations §6.3, which
  the pins lack.

A roadmap file cannot import another, so the duality predicate of
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b) is restated here with that roadmap's
bodies: `Represents`, with `IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased` and `IsPrimitive`.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory AlgebraicGeometry Polynomial
open scoped MonObj Obj

universe u

namespace TauCetiRoadmap.NeronModelsAndHeightsPartII

open TauCeti.AlgebraicGeometry

/-! ## Conventions -/

/-- The generic point `η : Spec K ⟶ X` of an integral scheme `X`, with `K = X.functionField`:
Mathlib's `AlgebraicGeometry.Scheme.fromSpecStalk` at the generic point, with its source written as
the spectrum of the field `K`. -/
def genericSpec (X : Scheme.{u}) [IsIntegral X] : Spec (.of X.functionField) ⟶ X :=
  X.fromSpecStalk (genericPoint X)

/-- For a ring map `i : k → R`, the scheme `Spec R` as a `k`-scheme through `Spec i`: the points of
a `k`-scheme `G` over `i` are the morphisms `pointOver i ⟶ G`. -/
abbrev pointOver {k R : Type u} [Field k] [CommRing R] (i : k →+* R) : Over (Spec (.of k)) :=
  Over.mk (Spec.map (CommRingCat.ofHom i))

/-- A group `G` over a scheme `S` is *good*: its structure morphism is smooth with geometrically
connected fibres; it is also separated and quasi-compact, so that `G` is a commutative group over
`S` in the sense of the README when it carries a commutative group law. -/
def IsGoodGroup {S : Scheme.{u}} (G : Over S) : Prop :=
  Smooth G.hom ∧ GeometricallyConnected G.hom ∧ IsSeparated G.hom ∧ QuasiCompact G.hom

/-! ## Layer 1: Frobenius polynomials of commutative groups over finite fields -/

/-- **1.1 (a).** `P ∈ ℚ[X]` is *fitted to the counts* of a group `G` over a finite field `k` all of
whose relative dimensions are `d`: `P` is monic, `P(0) ≠ 0`, every complex root `α` has
`|α|² ≤ 1/#k`, and for every finite field `k′` with a ring map `i : k → k′` and every `n` with
`#k′ = (#k)ⁿ`, the product of `1 − αⁿ` over the complex roots with multiplicity is
`#G(k′)/(#k′)^d`. -/
def IsFittedToCounts (k : Type u) [Field k] (G : Over (Spec (.of k))) (d : ℕ) (P : ℚ[X]) : Prop :=
  P.Monic ∧ P.coeff 0 ≠ 0 ∧ (∀ α ∈ P.aroots ℂ, ‖α‖ ^ 2 ≤ (Nat.card k : ℝ)⁻¹) ∧
    ∀ (k' : Type u) [Field k'] [Finite k'] (i : k →+* k') (n : ℕ), Nat.card k' = Nat.card k ^ n →
      ((P.aroots ℂ).map fun α ↦ 1 - α ^ n).prod =
        (Nat.card (pointOver i ⟶ G) : ℂ) / (Nat.card k' : ℂ) ^ d

/-- **1.1 (b).** The transport `σ_* : G(i) → G(i)`, `a ↦ a ∘ Spec σ`, along a ring endomorphism
`σ` of `K` with `σ ∘ i = i`, as a homomorphism of the groups of points. -/
def transportHom {k K : Type u} [Field k] [Field K] {i : k →+* K} (σ : K →+* K)
    (hσ : σ.comp i = i) (G : Over (Spec (.of k))) [GrpObj G] :
    (pointOver i ⟶ G) →* (pointOver i ⟶ G) where
  toFun a := Over.homMk (U := pointOver i) (V := pointOver i) (Spec.map (CommRingCat.ofHom σ))
      (by
        change Spec.map _ ≫ Spec.map _ = Spec.map _
        rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, hσ]) ≫ a
  map_one' := MonObj.comp_one _
  map_mul' a b := MonObj.comp_mul _ a b

/-- **1.1 (b).** The rational Tate module `V_ℓ M = ℚ_ℓ ⊗ T_ℓ M` of an abelian group `M`, with
`T_ℓ M` Tau Ceti's plain inverse limit of the `M[ℓⁿ]`. -/
abbrev RationalTateModule (ℓ : ℕ) [Fact ℓ.Prime] (M : Type u) [AddCommGroup M] : Type u :=
  TensorProduct ℤ_[ℓ] ℚ_[ℓ] (TauCeti.TateModule ℓ M)

/-- **1.1 (b).** The `ℚ_ℓ`-linear map induced on rational Tate modules by a homomorphism. -/
def rationalTateMap (ℓ : ℕ) [Fact ℓ.Prime] {M N : Type u} [AddCommGroup M] [AddCommGroup N]
    (f : M →+ N) : RationalTateModule ℓ M →ₗ[ℚ_[ℓ]] RationalTateModule ℓ N :=
  LinearMap.baseChange ℚ_[ℓ] (TauCeti.TateModule.mapLinearMap f)

/-- **1.6 with 1.1 (b) (i), (ii).** For a good commutative group `G` of relative dimension `d` over
a finite field `k`, exactly one polynomial is fitted to the counts of `G`: the geometric Frobenius
polynomial `P_G`. -/
theorem existsUnique_isFittedToCounts (k : Type u) [Field k] [Finite k] (G : Over (Spec (.of k)))
    [GrpObj G] [IsCommMonObj G] (d : ℕ) [SmoothOfRelativeDimension d G.hom]
    [GeometricallyConnected G.hom] [IsSeparated G.hom] [QuasiCompact G.hom] :
    ∃! P : ℚ[X], IsFittedToCounts k G d P := by
  sorry

/-- **1.6 with 1.1 (b) (iii), (iv).** For a good commutative group `G` of relative dimension `d`
over a finite field `k`, its fitted polynomial `P`, an algebraically closed field `Ω` with a ring
map `i : k → Ω` and a prime `ℓ` nonzero in `k`: `G(Ω)[ℓ]` is finite, `V_ℓ G(Ω)` is
finite-dimensional, and for every ring endomorphism `σ` of `Ω` with `σ(x)^#k = x` for all `x`
(a geometric Frobenius) and `σ ∘ i = i`, the characteristic polynomial of `σ_*` on `V_ℓ G(Ω)` is
the image of `P` in `ℚ_ℓ[X]`. -/
theorem charpoly_rationalTateModule (k : Type u) [Field k] [Finite k] (G : Over (Spec (.of k)))
    [GrpObj G] [IsCommMonObj G] (d : ℕ) [SmoothOfRelativeDimension d G.hom]
    [GeometricallyConnected G.hom] [IsSeparated G.hom] [QuasiCompact G.hom]
    (P : ℚ[X]) (hP : IsFittedToCounts k G d P)
    (Ω : Type u) [Field Ω] [IsAlgClosed Ω] (i : k →+* Ω) (ℓ : ℕ) [Fact ℓ.Prime]
    (hℓ : (ℓ : k) ≠ 0) :
    Finite {a : pointOver i ⟶ G // a ^ ℓ = 1} ∧
      Module.Finite ℚ_[ℓ] (RationalTateModule ℓ (Additive (pointOver i ⟶ G))) ∧
      ∀ (σ : Ω →+* Ω) (hσ : σ.comp i = i), (∀ x, σ x ^ Nat.card k = x) →
        ∀ [Module.Finite ℚ_[ℓ] (RationalTateModule ℓ (Additive (pointOver i ⟶ G)))],
          (rationalTateMap ℓ (MonoidHom.toAdditive (transportHom σ hσ G))).charpoly =
            P.map (algebraMap ℚ ℚ_[ℓ]) := by
  sorry

/-- **1.6 with 1.1 (b) (v), (vi).** For an abelian variety `A` of dimension `d` over a finite field
`k`, the polynomial fitted to its counts has degree `2d` and constant term `(#k)^(−d)`. -/
theorem isFittedToCounts_abelianVariety (k : Type u) [Field k] [Finite k] (A : AbelianVariety k)
    (d : ℕ) (hd : A.dim = ((d : ℕ∞) : WithBot ℕ∞)) (P : ℚ[X])
    (hP : IsFittedToCounts k A.toOver d P) :
    P.natDegree = 2 * d ∧ P.coeff 0 = ((Nat.card k : ℚ) ^ d)⁻¹ := by
  sorry

/-! ## Layer 2: Local factors at every place -/

/-- **2.1.** For a local domain `O` with fraction field `F`, an algebraic closure `F^alg` of `F`
and the integral closure `O^alg` of `O` in it, `σ ∈ Gal(F^alg/F)` *inverts the `m`-th power on
residues*: for every `x ∈ O^alg`, `σ(x)` lies in `O^alg` and `σ(x)^m − x` is not a unit of
`O^alg`. -/
def InvertsPowOnResidues (O : Type u) [CommRing O] (F : Type u) [Field F] [Algebra O F]
    (Fa : Type u) [Field Fa] [Algebra F Fa] [Algebra O Fa] [IsScalarTower O F Fa]
    (σ : Fa ≃ₐ[F] Fa) (m : ℕ) : Prop :=
  ∀ x : integralClosure O Fa, ∃ y : integralClosure O Fa,
    (y : Fa) = σ (x : Fa) ∧ ¬ IsUnit (y ^ m - x)

/-- **2.1. The residue tests in equal positive characteristic.** Let `O` be a henselian local
domain of prime characteristic `p`, integrally closed in its fraction field `F`, with finite residue
field, and `F^alg` an algebraic closure of `F`. Then (a) the integral closure `O^alg` of `O` in
`F^alg` is a local ring; (b) for `m ≥ 1`, `σ ∈ Gal(F^alg/F)` inverts the `m`-th power on residues
if and only if `σ(ζ)^m = ζ` for every root of unity `ζ`; (c) some `σ` has `σ(ζ)^q = ζ` for every
root of unity `ζ`, `q` the cardinality of the residue field of `O`. -/
theorem residueTests (p : ℕ) [Fact p.Prime] (O : Type u) [CommRing O] [IsDomain O]
    [HenselianLocalRing O] [CharP O p] [IsIntegrallyClosed O]
    [Finite (IsLocalRing.ResidueField O)]
    (F : Type u) [Field F] [Algebra O F] [IsFractionRing O F]
    (Fa : Type u) [Field Fa] [Algebra F Fa] [IsAlgClosure F Fa] [Algebra O Fa]
    [IsScalarTower O F Fa] :
    IsLocalRing (integralClosure O Fa) ∧
      (∀ (σ : Fa ≃ₐ[F] Fa) (m : ℕ), 0 < m →
        (InvertsPowOnResidues O F Fa σ m ↔ ∀ ζ : Fa, IsOfFinOrder ζ → σ ζ ^ m = ζ)) ∧
      ∃ σ : Fa ≃ₐ[F] Fa, ∀ ζ : Fa, IsOfFinOrder ζ →
        σ ζ ^ Nat.card (IsLocalRing.ResidueField O) = ζ := by
  sorry

/-! ## Layer 3: Heights, regulators and finite generation -/

/-- **3.3 (a).** The absolute degree of a line-bundle class `L` on a base `π : X ⟶ Spec k`:
`deg B = log_p #k` times its degree over `k`, Tau Ceti's `LineBundleClass.eulerDegree`
(`χ(L) − χ(O_X)`), with `p` the characteristic of `k`. -/
def absDeg {k : Type u} [Field k] {X : Scheme.{u}} (π : X ⟶ Spec (.of k))
    (L : LineBundleClass X) : ℤ :=
  letI : X.Over (Spec (.of k)) := ⟨π⟩
  (Nat.log (ringChar k) (Nat.card k) : ℤ) * LineBundleClass.eulerDegree k L

/-- **3.3 (b).** For groups `A`, `D` over the function field of `X` and groups `G`, `H` over `X`
with morphisms `a : A ⟶ η^*G` and `b : D ⟶ η^*H`, the morphism from `A ×_K D`, regarded over `X`
through `η`, to `G ×_X H`. -/
def genericFibreMap {X : Scheme.{u}} [IsIntegral X] {A D : Over (Spec (.of X.functionField))}
    {G H : Over X} (a : A ⟶ (Over.pullback (genericSpec X)).obj G)
    (b : D ⟶ (Over.pullback (genericSpec X)).obj H) :
    (Over.map (genericSpec X)).obj (A ⊗ D) ⟶ G ⊗ H :=
  lift ((Over.map (genericSpec X)).map (fst A D) ≫
      ((Over.mapPullbackAdj (genericSpec X)).homEquiv _ _).symm a)
    ((Over.map (genericSpec X)).map (snd A D) ≫
      ((Over.mapPullbackAdj (genericSpec X)).homEquiv _ _).symm b)

/-- **3.3 (b).** A biadditive `h : A(K) × D(K) → ℚ` is a *height* for `(A, D, P)` on a base `X`
if, for all good commutative groups `G`, `H` over `X`, all isomorphisms of groups `A ≅ η^*G` and
`D ≅ η^*H`, every class `L` on `G ×_X H` restricting to `P` on `A ×_K D` and trivial along the zero
section, all `x ∈ A(K)`, `y ∈ D(K)` and every section `z` of `G ×_X H` whose restriction to `η` is
`(x, y)`, `h(x, y)` is the absolute degree of `z^*L`. -/
def IsHeight {k : Type u} [Field k] {X : Scheme.{u}} (π : X ⟶ Spec (.of k)) [IsIntegral X]
    (A D : Over (Spec (.of X.functionField))) [GrpObj A] [IsCommMonObj A] [GrpObj D]
    [IsCommMonObj D] (P : LineBundleClass (A ⊗ D).left)
    (h : Additive (Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ A) →+
      Additive (Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ D) →+ ℚ) : Prop :=
  ∀ (G H : Over X) [GrpObj G] [IsCommMonObj G] [GrpObj H] [IsCommMonObj H],
    IsGoodGroup G → IsGoodGroup H →
    ∀ (a : A ≅ (Over.pullback (genericSpec X)).obj G)
      (b : D ≅ (Over.pullback (genericSpec X)).obj H), IsMonHom a.hom → IsMonHom b.hom →
    ∀ L : LineBundleClass (G ⊗ H).left,
      LineBundleClass.pullback (genericFibreMap a.hom b.hom).left L = P →
      LineBundleClass.pullback (lift (1 : Over.mk (𝟙 X) ⟶ G) (1 : Over.mk (𝟙 X) ⟶ H)).left L = 1 →
    ∀ (x : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ A)
      (y : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ D) (z : Over.mk (𝟙 X) ⟶ G ⊗ H),
      genericSpec X ≫ z.left = (lift x y).left ≫ (genericFibreMap a.hom b.hom).left →
      h (Additive.ofMul x) (Additive.ofMul y) = absDeg π (LineBundleClass.pullback z.left L)

/-- **3.3 (c).** A *height witness* for `(A, D, P)` on a base `X`: good commutative groups `G`, `H`
over `X` with isomorphisms of groups `A ≅ η^*G`, `D ≅ η^*H` and a class `L` on `G ×_X H` as in
`IsHeight`, such that for all `x ∈ A(K)` and `y ∈ D(K)` there are `m, n > 0` and a section of
`G ×_X H` whose restriction to `η` is `(m·x, n·y)`. -/
def IsHeightWitness (X : Scheme.{u}) [IsIntegral X] (A D : Over (Spec (.of X.functionField)))
    [GrpObj A] [IsCommMonObj A] [GrpObj D] [IsCommMonObj D] (P : LineBundleClass (A ⊗ D).left) :
    Prop :=
  ∃ (G H : Over X) (_ : GrpObj G) (_ : IsCommMonObj G) (_ : GrpObj H) (_ : IsCommMonObj H),
    IsGoodGroup G ∧ IsGoodGroup H ∧
    ∃ (a : A ≅ (Over.pullback (genericSpec X)).obj G)
      (b : D ≅ (Over.pullback (genericSpec X)).obj H), IsMonHom a.hom ∧ IsMonHom b.hom ∧
    ∃ L : LineBundleClass (G ⊗ H).left,
      LineBundleClass.pullback (genericFibreMap a.hom b.hom).left L = P ∧
      LineBundleClass.pullback (lift (1 : Over.mk (𝟙 X) ⟶ G) (1 : Over.mk (𝟙 X) ⟶ H)).left L = 1 ∧
      ∀ (x : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ A)
        (y : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ D),
        ∃ m n : ℕ, 0 < m ∧ 0 < n ∧ ∃ z : Over.mk (𝟙 X) ⟶ G ⊗ H,
          genericSpec X ≫ z.left = (lift (x ^ m) (y ^ n)).left ≫ (genericFibreMap a.hom b.hom).left

/-- **3.3 (d).** `r ∈ ℚ` is a *regulator* of a biadditive `h : M × M′ → ℚ`: for some `n` there are
tuples `x_1, …, x_n` in `M` and `y_1, …, y_n` in `M′` whose images form `ℤ`-bases of `M/tors` and
`M′/tors`, with `r = |det(h(x_i, y_j))|` (the empty determinant being `1`). -/
def IsRegulator {M M' : Type*} [AddCommGroup M] [AddCommGroup M'] (h : M →+ M' →+ ℚ) (r : ℚ) :
    Prop :=
  ∃ (n : ℕ) (x : Fin n → M) (y : Fin n → M'),
    (∃ b : Module.Basis (Fin n) ℤ (M ⧸ AddCommGroup.torsion M),
      ∀ i, b i = QuotientAddGroup.mk (x i)) ∧
    (∃ b : Module.Basis (Fin n) ℤ (M' ⧸ AddCommGroup.torsion M'),
      ∀ i, b i = QuotientAddGroup.mk (y i)) ∧
    r = |(Matrix.of fun i j ↦ h (x i) (y j)).det|

/-- Restated from DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (a): a class `L` on a scheme
`Y` over `S` is algebraically trivial if some class `F` on `Y ×_S T`, for a connected `T` separated
and of finite type over `S`, restricts to `L` at one `S`-point of `T` and to the trivial class at
another. -/
def IsAlgebraicallyTrivial {S : Scheme.{u}} {Y : Over S} (L : LineBundleClass Y.left) : Prop :=
  ∃ (T : Over S) (_ : IsSeparated T.hom) (_ : LocallyOfFiniteType T.hom) (_ : QuasiCompact T.hom)
    (_ : ConnectedSpace T.left) (F : LineBundleClass (Y ⊗ T).left) (s t : 𝟙_ (Over S) ⟶ T),
    LineBundleClass.pullback (lift (𝟙 Y) (toUnit Y ≫ s)).left F = L ∧
      LineBundleClass.pullback (lift (𝟙 Y) (toUnit Y ≫ t)).left F = 1

/-- Restated from DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (a): a class on `X ×_k T` is
neutral if its pullback to `X_K` along every geometric point `Spec K ⟶ T`, `K` algebraically
closed, is algebraically trivial over `K`. -/
def IsNeutral {k : Type u} [Field k] {X T : Over (Spec (.of k))}
    (L : LineBundleClass (X ⊗ T).left) : Prop :=
  ∀ (K : Type u) [Field K] [IsAlgClosed K] (t : Spec (.of K) ⟶ T.left),
    IsAlgebraicallyTrivial (Y := (Over.pullback (t ≫ T.hom)).obj X)
      (LineBundleClass.pullback
        (pullback.lift (pullback.fst X.hom (t ≫ T.hom)) (pullback.snd X.hom (t ≫ T.hom) ≫ t)
          (by rw [pullback.condition, Category.assoc]) :
            pullback X.hom (t ≫ T.hom) ⟶ (X ⊗ T).left) L)

/-- Restated from DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (a): a class on `X ×_k T` is
based at the rational point `x` if its pullback along `T → X ×_k T`, `τ ↦ (x, τ)`, is trivial. -/
def IsBased {k : Type u} [Field k] {X T : Over (Spec (.of k))} (x : 𝟙_ (Over (Spec (.of k))) ⟶ X)
    (L : LineBundleClass (X ⊗ T).left) : Prop :=
  LineBundleClass.pullback (lift (toUnit T ≫ x) (𝟙 T)).left L = 1

/-- Restated from DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (a): for a group scheme `B`,
a class `Q` on `X ×_k B` is primitive if `(1 × m)^*Q = (1 × pr₁)^*Q + (1 × pr₂)^*Q` on
`X ×_k B ×_k B`, `m` the group law. -/
def IsPrimitive {k : Type u} [Field k] {X B : Over (Spec (.of k))} [GrpObj B]
    (Q : LineBundleClass (X ⊗ B).left) : Prop :=
  LineBundleClass.pullback (X ◁ μ[B]).left Q =
    LineBundleClass.pullback (X ◁ fst B B).left Q * LineBundleClass.pullback (X ◁ snd B B).left Q

/-- Restated from DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b): `D` represents the
pointed variety `(X, x)` with family `P`: `P` is neutral, based and primitive, and every neutral
based class on `X ×_k T`, for every `k`-scheme `T`, is the pullback of `P` along exactly one
morphism `T → D`. For abelian varieties `A`, `D`, "`D` represents `(A, 0)` with family `P`" is
"`(A, D, P)` is a dual triple". -/
def Represents {k : Type u} [Field k] (X : Over (Spec (.of k))) (x : 𝟙_ (Over (Spec (.of k))) ⟶ X)
    (D : Over (Spec (.of k))) [GrpObj D] (P : LineBundleClass (X ⊗ D).left) : Prop :=
  IsNeutral P ∧ IsBased x P ∧ IsPrimitive P ∧
    ∀ (T : Over (Spec (.of k))) (L : LineBundleClass (X ⊗ T).left), IsNeutral L → IsBased x L →
      ∃! f : T ⟶ D, LineBundleClass.pullback (X ◁ f).left P = L

/-- **3.4 (b). The Mordell–Weil package**, its height and regulator clauses. For every base
`π : X ⟶ Spec k` and every dual triple `(A, D, P)` over its function field `K` (`D` represents
`(A, 0)` with family `P`), there is exactly one height for `(A, D, P)`, a height witness exists,
and every height has a positive regulator. -/
theorem mordellWeilPackage (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X]
    (A D : AbelianVariety X.functionField) (P : LineBundleClass (A.toOver ⊗ D.toOver).left)
    (hP : Represents A.toOver 1 D.toOver P) :
    (∃! h, IsHeight π A.toOver D.toOver P h) ∧ IsHeightWitness X A.toOver D.toOver P ∧
      ∀ h, IsHeight π A.toOver D.toOver P h → ∃ r : ℚ, IsRegulator h r ∧ 0 < r := by
  sorry

/-- **3.5. Heights on proper models.** For every base `π : X ⟶ Spec k`, with `η` its generic point:
(model) every dual triple `(A, D, P)` has a proper `M → X` with an isomorphism of `A ×_K D` with the
generic fibre `η^*M` and a class `L` on `M` restricting to `P`; (extend) for every proper `M → X`,
every `K`-point of `M` over `η` extends to exactly one section of `M → X`; (bound) for every dual
triple, every height `h`, every proper `M → X` with an isomorphism `A ×_K D ≅ η^*M` and every class
`L` on `M` restricting to `P`, there is `C ∈ ℚ` with `|absdeg(s^*L) − h(x, y)| ≤ C` for all `x`, `y`
and every section `s` of `M` extending `(x, y)`. Flatness of `M` is not asked. -/
theorem properHeights (k : Type u) [Field k] [Finite k] (X : Scheme.{u})
    (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π] [IsIntegral X] :
    (∀ (A D : AbelianVariety X.functionField) (P : LineBundleClass (A.toOver ⊗ D.toOver).left),
      Represents A.toOver 1 D.toOver P →
      ∃ (M : Over X) (_ : IsProper M.hom)
        (e : A.toOver ⊗ D.toOver ≅ (Over.pullback (genericSpec X)).obj M)
        (L : LineBundleClass M.left),
        LineBundleClass.pullback (e.hom.left ≫ pullback.fst M.hom (genericSpec X)) L = P) ∧
    (∀ M : Over X, IsProper M.hom → ∀ t : Spec (.of X.functionField) ⟶ M.left,
      t ≫ M.hom = genericSpec X → ∃! s : X ⟶ M.left, s ≫ M.hom = 𝟙 X ∧ genericSpec X ≫ s = t) ∧
    (∀ (A D : AbelianVariety X.functionField) (P : LineBundleClass (A.toOver ⊗ D.toOver).left),
      Represents A.toOver 1 D.toOver P →
      ∀ h, IsHeight π A.toOver D.toOver P h →
      ∀ M : Over X, IsProper M.hom →
      ∀ (e : A.toOver ⊗ D.toOver ≅ (Over.pullback (genericSpec X)).obj M)
        (L : LineBundleClass M.left),
        LineBundleClass.pullback (e.hom.left ≫ pullback.fst M.hom (genericSpec X)) L = P →
        ∃ C : ℚ, ∀ (x : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ A.toOver)
          (y : Over.mk (𝟙 (Spec (.of X.functionField))) ⟶ D.toOver) (s : X ⟶ M.left),
          s ≫ M.hom = 𝟙 X →
          genericSpec X ≫ s = (lift x y).left ≫ e.hom.left ≫ pullback.fst M.hom (genericSpec X) →
          |(absDeg π (LineBundleClass.pullback s L) : ℚ) - h (Additive.ofMul x) (Additive.ofMul y)|
            ≤ C) := by
  sorry

end TauCetiRoadmap.NeronModelsAndHeightsPartII
