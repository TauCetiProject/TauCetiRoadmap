module

public import Mathlib.AlgebraicGeometry.Geometrically.Connected
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Order.CompletePartialOrder
public import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
public import TauCeti.AlgebraicGeometry.NormalCrossings.Support
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic

/-!
# Resolution in positive characteristic: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions needed
to state them. Every headline theorem of the roadmap is statable at the pins and is stated below:

* the reduction: over a perfect field `k`, the graded affine statement `GAR k` implies log
  resolution by one blow-up, `LogResolutionByOneBlowup k` (README 7.2);
* resolution by projective modifications: over a perfect field, `LogResolutionByOneBlowup k`
  implies `ResolutionByProjectiveModifications k` (README 8.1);
* the consequences of `ResolutionByProjectiveModifications k`: resolution over the regular locus
  and through flat monomorphisms (README 9.1), smooth models over a projective base (README
  9.2(a)), flat smooth models over a curve (README 9.2(c)), smooth projective models of fields
  essentially of finite type (README 9.3(a)), lifting of points with values in valuation rings
  (README 9.3(b)) and smooth projective compactifications (README 9.4(c));
* the consequences of `LogResolutionByOneBlowup k`: smooth projective compactifications with
  strict normal crossings boundary (README 9.4(a)) and Jannsen's hypothesis
  `ResolutionHypothesis k` (README 9.4(b)).

It also states the comparison of the source's blow-ups with Tau Ceti's, `isReesChartBlowup_iff`
(README 2.2(a)).

Schemes, ideal sheaves, supports and inverse images are Mathlib's; blow-ups
(`AlgebraicGeometry.Scheme.IdealSheafData.blowup`), strict normal crossings data and supports
(`AlgebraicGeometry.Scheme.SNCData`, `AlgebraicGeometry.Scheme.IsSNCSupport`), regular schemes and
projectivity over a ring (`AlgebraicGeometry.Scheme.IsProjectiveOver`) are Tau Ceti's. In Layers 3
to 5 of the README the algebras are `Subalgebra k K` and the subspaces are sets of `K`, through
their spans; the finite homogeneous spans are `Submodule A K`.

A roadmap file cannot import another, so the definitions of the suppliers that the statements use
are restated here: `IsIntegralOverIdeal` with the body of IntegralClosureOfIdealsAndReductions
§1.1; the monomial ideals `IsMonomialIdeal` and the condition `HasSNCMarks` of
SchemeAndStackFoundations §4.26, the latter in the form of its clause (d) on transverse strict
normal crossings data, which is equivalent to that section's condition on regular Noetherian
schemes; the blow-up points `IsBlowupPoint` of LocalUniformization §2.6; and the H-projective
and H-quasi-projective morphisms `IsHProjective` and `IsHQuasiProjective` of StableReduction
§2.9, with `ℙⁿ_S` the product of `S` with `Proj ℤ[x₀, …, xₙ]`, `ℤ` lifted to the universe of
`S`.

The other targets of the README (among them principalisation 7.1, resolving markings 5.6, the
lifting criterion 2.2(b), and the special case 9.2(b)) are not restated here.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits AlgebraicGeometry IsLocalRing

attribute [local instance] MvPolynomial.gradedAlgebra

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristic

universe u

/-! ## Layer 1: Monomial ideals under retractions -/

section Ideals

variable {R : Type*} [CommRing R]

/-- An ideal `𝔞` of a local ring is *monomial* when `𝔞 = (x₁^e₁ ⋯ xₙ^eₙ)` for some `n ≥ 0`, some
elements `x₁, …, xₙ` of the maximal ideal whose classes in `m/m²` are linearly independent over
the residue field (part of a regular system of parameters) and exponents `eᵢ ≥ 1`; for `n = 0`
this is the unit ideal (SchemeAndStackFoundations §4.26). -/
def IsMonomialIdeal [IsLocalRing R] (𝔞 : Ideal R) : Prop :=
  ∃ (n : ℕ) (x : Fin n → R) (hx : ∀ i, x i ∈ maximalIdeal R) (e : Fin n → ℕ),
    LinearIndependent (ResidueField R) (fun i ↦ (maximalIdeal R).toCotangent ⟨x i, hx i⟩) ∧
    (∀ i, 1 ≤ e i) ∧ 𝔞 = Ideal.span {∏ i, x i ^ e i}

/-! ## Layer 2: Log resolution by one blow-up -/

/-- An element `x` is integral over the ideal `I` when it is a root of a monic polynomial whose
coefficient of `X ^ i` lies in `I ^ (deg - i)` (the body of IntegralClosureOfIdealsAndReductions
§1.1). -/
def IsIntegralOverIdeal (I : Ideal R) (x : R) : Prop :=
  ∃ p : Polynomial R, p.Monic ∧
    (∀ i, p.coeff i ∈ I ^ (p.natDegree - i)) ∧ p.eval x = 0

/-- An ideal is integrally closed when it contains every element integral over it
(IntegralClosureOfIdealsAndReductions §1.1). -/
def IsIntegrallyClosedIdeal (I : Ideal R) : Prop :=
  ∀ x, IsIntegralOverIdeal I x → x ∈ I

end Ideals

section Schemes

variable {X Y : Scheme.{u}}

/-- An ideal sheaf `I` is *integrally closed* when, for every affine open `U` and every `x ∈ U`,
the ideal `I(U)` of `Γ(X, U)` and its image in the local ring `𝒪_{X,x}` are integrally closed
(README 2.1). -/
def IsIntegrallyClosedIdealSheaf (I : X.IdealSheafData) : Prop :=
  ∀ (U : X.affineOpens) (x : X) (hx : x ∈ U.1),
    IsIntegrallyClosedIdeal (I.ideal U) ∧
      IsIntegrallyClosedIdeal ((I.ideal U).map (X.presheaf.germ U.1 x hx).hom)

/-- `f : Y ⟶ X` is a *blow-up of `I` in Rees-chart form* (README 2.2): over every nonempty affine
open `U`, with `R = Γ(X, U)`, some `g : Proj R[I(U)t] ⟶ Y` makes the square formed by `g`, `f`, the
projection `Proj R[I(U)t] ⟶ Spec R ≅ U` and the inclusion `U ⊆ X` cartesian. -/
def IsReesChartBlowup (I : X.IdealSheafData) (f : Y ⟶ X) : Prop :=
  ∀ (U : X.Opens) (hU : IsAffineOpen U), (U : Set X).Nonempty →
    ∃ g : Proj (reesAlgebra.grade (I.ideal ⟨U, hU⟩)) ⟶ Y,
      IsPullback (Proj.toSpecCoeff (reesAlgebra.grade (I.ideal ⟨U, hU⟩)) ≫ hU.isoSpec.inv) g
        U.ι f

/-- **Blow-ups in Rees-chart form** (README 2.2(a)): a morphism `f : Y ⟶ X` is a blow-up of `I`
in Rees-chart form exactly when it is isomorphic over `X` to Tau Ceti's blow-up of `I`. -/
theorem isReesChartBlowup_iff (I : X.IdealSheafData) (f : Y ⟶ X) :
    IsReesChartBlowup I f ↔ ∃ e : Y ≅ I.blowup, e.hom ≫ I.blowupToBase = f := by
  sorry

/-- The condition `SNC(D, M)` of SchemeAndStackFoundations §4.26, in the form of its clause (d):
`Y` is regular, and there is a transverse strict normal crossings datum `C` on `Y` whose divisor
has support `D` such that every member of `M` is a product `∏ Cᵢ ^ eᵢ` of powers of the
components of `C`. -/
def HasSNCMarks (D : Set Y) (M : Set Y.IdealSheafData) : Prop :=
  TauCeti.AlgebraicGeometry.IsRegular Y ∧
    ∃ C : Y.SNCData, C.IsTransverse ∧ (C.divisor.support : Set Y) = D ∧
      ∀ J ∈ M, ∃ e : C.ι → ℕ, J = ∏ i, C.comp i ^ e i

/-- The condition `LR(π, U, M, f)` of README 2.3 for a scheme `X` over `Spec k`, an open `U ⊆ X`,
a set `M` of ideal sheaves and `f : Y ⟶ X`: `U` is dense and smooth over `k`, `f` is proper, `Y`
is integral, `f⁻¹(U)` is dense in `Y` and `f` is an isomorphism over `U`, `Y` is separated,
quasi-compact and smooth over `k`, and `SNC(Y ∖ f⁻¹(U), {f⁻¹J : J ∈ M})` holds. -/
def IsLogResolution {k : Type u} [Field k] (π : X ⟶ Spec (.of k)) (U : X.Opens)
    (M : Set X.IdealSheafData) (f : Y ⟶ X) : Prop :=
  Dense (U : Set X) ∧ Smooth (U.ι ≫ π) ∧ IsProper f ∧ IsIntegral Y ∧
    Dense (f ⁻¹' (U : Set X)) ∧ IsIso (f ∣_ U) ∧
    IsSeparated (f ≫ π) ∧ QuasiCompact (f ≫ π) ∧ Smooth (f ≫ π) ∧
    HasSNCMarks (f ⁻¹' (U : Set X))ᶜ ((fun J ↦ J.comap f) '' M)

/-- The statement `(R)_k`, log resolution by one blow-up (README 2.3). For every integral scheme
`X` separated and of finite type over `k`, every nonzero ideal sheaf `a` such that `𝒪_{X,x}` is
regular for every `x ∉ V(a)`, and every finite set `B` of ideal sheaves with `V(b) ⊆ V(a)`, there
is an ideal sheaf `I` with `V(I) = V(a)` whose blow-up `f` satisfies
`LR(π, X ∖ V(a), {a} ∪ B, f)`, and every positive power of `I` is integrally closed. -/
def LogResolutionByOneBlowup (k : Type u) [Field k] : Prop :=
  ∀ (X : Scheme.{u}) [IsIntegral X] (π : X ⟶ Spec (.of k)) [IsSeparated π]
    [LocallyOfFiniteType π] [QuasiCompact π] (a : X.IdealSheafData), a ≠ ⊥ →
    (∀ x : X, x ∉ a.support → IsRegularLocalRing (X.presheaf.stalk x)) →
    ∀ B : Finset X.IdealSheafData, (∀ b ∈ B, (b.support : Set X) ⊆ a.support) →
    ∃ I : X.IdealSheafData, I.support = a.support ∧
      IsLogResolution π a.support.compl (insert a (B : Set X.IdealSheafData)) I.blowupToBase ∧
      ∀ n : ℕ, 1 ≤ n → IsIntegrallyClosedIdealSheaf (I ^ n)

end Schemes

/-! ## Layers 3 and 4: Subspaces of a function field and the graded affine statement -/

section FunctionFields

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- `R` is a *localisation* of `A` when `A ⊆ R` and every `x ∈ R` has some `d ∈ A`, a unit of
`R`, with `d * x ∈ A` (README 3.2). -/
def IsLocalizationOf (A R : Subalgebra k K) : Prop :=
  A ≤ R ∧ ∀ x ∈ R, ∃ d ∈ A, d ≠ 0 ∧ d⁻¹ ∈ R ∧ d * x ∈ A

/-- `S` is *dominated by* `R` when `S ⊆ R` and every element of `S` that is a unit of `R` is a
unit of `S` (README 3.2). -/
def IsDominatedBy (S R : Subalgebra k K) : Prop :=
  S ≤ R ∧ ∀ x ∈ S, x ≠ 0 → x⁻¹ ∈ R → x⁻¹ ∈ S

/-- `M` is *principal over* `R` when `R·M = R·x` for some `x ∈ K`, `x = 0` allowed (README
3.1). -/
def IsPrincipalOver (R : Subalgebra k K) (M : Set K) : Prop :=
  ∃ x : K, Submodule.span R M = Submodule.span R {x}

/-- `M` is *a unit for* `R` when `R·M = R` (README 3.1). -/
def IsUnitFor (R : Subalgebra k K) (M : Set K) : Prop :=
  Submodule.span R M = 1

/-- `A` is *smooth off* `a` when every local algebra that is a localisation of `A`, and for which
`a` is a unit, is formally smooth over `k` (README 3.3). -/
def IsSmoothOff (A : Subalgebra k K) (a : Set K) : Prop :=
  ∀ R : Subalgebra k K, IsLocalRing R → IsLocalizationOf A R → IsUnitFor R a →
    Algebra.FormallySmooth k R

/-- A *blow-up point* of `M` over `A`, for `M` spanning a nonzero `A`-module, is a local algebra
`R ⊇ A` over which `M` is principal such that `R ⊆ S` for every local algebra `S ⊇ A` over which
`M` is principal and which `R` dominates (LocalUniformization §2.6). The zero module has no
blow-up points: the blow-up of the zero ideal is empty. -/
def IsBlowupPoint (A : Subalgebra k K) (M : Set K) (R : Subalgebra k K) : Prop :=
  Submodule.span A M ≠ ⊥ ∧ IsLocalRing R ∧ A ≤ R ∧ IsPrincipalOver R M ∧
    ∀ S : Subalgebra k K, IsLocalRing S → A ≤ S → IsPrincipalOver S M → IsDominatedBy S R →
      R ≤ S

/-- The *ideal of `R` cut by `M`*, `R ∩ R·M` (README 3.1). -/
def cutIdeal (R : Subalgebra k K) (M : Set K) : Ideal R :=
  (Submodule.span R M).comap (Algebra.linearMap R K)

/-- `I` *resolves* `a` over `A` (README 3.3): for every local algebra `R ⊇ A`, `a` is a unit for
`R` exactly when `I` is; and every blow-up point `R` of `I` over `A` is formally smooth over `k`,
with monomial ideal cut by `a`. -/
def Resolves (A : Subalgebra k K) (I a : Set K) : Prop :=
  (∀ R : Subalgebra k K, IsLocalRing R → A ≤ R → (IsUnitFor R a ↔ IsUnitFor R I)) ∧
    ∀ (R : Subalgebra k K) [IsLocalRing R], IsBlowupPoint A I R →
      Algebra.FormallySmooth k R ∧ IsMonomialIdeal (cutIdeal R a)

/-- An `ℕ^J`-grading of `A`: subspaces `P d` with `1 ∈ P 0` and `P d * P e ⊆ P (d + e)`, whose
sum is direct and equal to `A` (README 4.1). -/
def IsGrading {J : Type*} (A : Subalgebra k K) (P : (J → ℕ) → Submodule k K) : Prop :=
  1 ∈ P 0 ∧ (∀ d e, P d * P e ≤ P (d + e)) ∧ iSupIndep P ∧
    ⨆ d, P d = Subalgebra.toSubmodule A

/-- `a` is a *finite homogeneous span* for the grading `P` when `a = A·span(s)` for a finite set
`s` each of whose elements lies in some `P d` (README 4.1). -/
def IsFiniteHomogeneousSpan {J : Type*} (A : Subalgebra k K) (P : (J → ℕ) → Submodule k K)
    (a : Submodule A K) : Prop :=
  ∃ s : Finset K, (∀ x ∈ s, ∃ d, x ∈ P d) ∧ a = Submodule.span A (s : Set K)

end FunctionFields

/-- The graded affine statement `GAR_k` (README 4.2). Let `K` be a field over `k`, `J` a finite
set, `A ⊆ K` a finitely generated `k`-algebra with fraction field `K`, `P` an `ℕ^J`-grading of
`A` and `a` a nonzero finite homogeneous span such that `A` is smooth off `a`. Then some nonzero
finite homogeneous span `I` resolves `a` over `A`. -/
def GAR (k : Type u) [Field k] : Prop :=
  ∀ (K : Type u) [Field K] [Algebra k K] (J : Type u) [Fintype J] (A : Subalgebra k K),
    A.FG → IsFractionRing A K → ∀ P : (J → ℕ) → Submodule k K, IsGrading A P →
    ∀ a : Submodule A K, a ≠ ⊥ → IsFiniteHomogeneousSpan A P a → IsSmoothOff A (a : Set K) →
    ∃ I : Submodule A K, I ≠ ⊥ ∧ IsFiniteHomogeneousSpan A P I ∧
      Resolves A (I : Set K) (a : Set K)

/-! ## Layer 7: The reduction -/

/-- **The reduction** (README 7.2): over every perfect field `k`, the graded affine statement
`GAR_k` implies log resolution by one blow-up `(R)_k`. -/
theorem logResolutionByOneBlowup_of_gar (k : Type u) [Field k] [PerfectField k] (h : GAR k) :
    LogResolutionByOneBlowup k := by
  sorry

/-! ## Layer 8: Projectivity and the function-field form -/

section Projectivity

variable {X Y : Scheme.{u}}

/-- `f : X ⟶ S` is *H-projective* when, for some `n`, it factors as a closed immersion into
`ℙⁿ_S = S × Proj ℤ[x₀, …, xₙ]` followed by the projection (StableReduction §2.9; Stacks Project,
Definition 01W8(2)). -/
def IsHProjective (f : X ⟶ Y) : Prop :=
  ∃ (n : ℕ) (i : X ⟶ Y ⨯ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) (ULift.{u} ℤ))),
    IsClosedImmersion i ∧ i ≫ prod.fst = f

/-- `f : X ⟶ S` is *H-quasi-projective* when, for some `n`, it factors as a quasi-compact
immersion into `ℙⁿ_S` followed by the projection (StableReduction §2.9; Stacks Project,
Definition 01VW(2)). -/
def IsHQuasiProjective (f : X ⟶ Y) : Prop :=
  ∃ (n : ℕ) (i : X ⟶ Y ⨯ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) (ULift.{u} ℤ))),
    IsImmersion i ∧ QuasiCompact i ∧ i ≫ prod.fst = f

/-- The statement `(R₀)_k`, resolution by projective modifications (README 8.1): every integral
scheme `X` projective over `k` with a nonempty open `U` smooth over `k` has an integral scheme
`Y` smooth over `k` and an H-projective dominant `f : Y ⟶ X` that is an isomorphism over `U`. -/
def ResolutionByProjectiveModifications (k : Type u) [Field k] : Prop :=
  ∀ (X : Scheme.{u}) [IsIntegral X] [X.Over (Spec (.of k))] [X.IsProjectiveOver k]
    (U : X.Opens), (U : Set X).Nonempty → Smooth (U.ι ≫ X ↘ Spec (.of k)) →
    ∃ (Y : Scheme.{u}) (_ : IsIntegral Y) (f : Y ⟶ X),
      Smooth (f ≫ X ↘ Spec (.of k)) ∧ IsHProjective f ∧ IsDominant f ∧ IsIso (f ∣_ U)

end Projectivity

/-- **Resolution by projective modifications** (README 8.1): over every perfect field `k`,
`(R)_k` implies `(R₀)_k`. -/
theorem resolutionByProjectiveModifications_of_logResolutionByOneBlowup (k : Type u) [Field k]
    [PerfectField k] (h : LogResolutionByOneBlowup k) : ResolutionByProjectiveModifications k := by
  sorry

/-! ## Layer 9: Consequences -/

/-- **Resolution over the regular locus** (README 9.1(a)), given `(R₀)_k` over a perfect field:
every integral `X` projective over `k` has an integral `Y` smooth over `k` and an H-projective
dominant `f : Y ⟶ X` that is an isomorphism over an open `U` containing every point of `X` with a
regular local ring. -/
theorem exists_resolution_isIso_over_regular_points (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) (X : Scheme.{u}) [IsIntegral X]
    [X.Over (Spec (.of k))] [X.IsProjectiveOver k] :
    ∃ (Y : Scheme.{u}) (_ : IsIntegral Y) (f : Y ⟶ X) (U : X.Opens),
      Smooth (f ≫ X ↘ Spec (.of k)) ∧ IsHProjective f ∧ IsDominant f ∧ IsIso (f ∣_ U) ∧
      ∀ x : X, IsRegularLocalRing (X.presheaf.stalk x) → x ∈ U := by
  sorry

/-- **Resolution through flat monomorphisms** (README 9.1(b)), given `(R₀)_k` over a perfect
field: for `Z` integral and projective over `k` and a flat monomorphism `j : X ⟶ Z` with every
local ring of `X` regular, there are an integral `Y` smooth over `k`, an H-projective
`f : Y ⟶ Z` and `i : X ⟶ Y` making `X` the fibre product `Y ×_Z X`. -/
theorem exists_resolution_of_flat_mono (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) (Z : Scheme.{u}) [IsIntegral Z]
    [Z.Over (Spec (.of k))] [Z.IsProjectiveOver k] {X : Scheme.{u}} (j : X ⟶ Z) [Flat j] [Mono j]
    (hX : ∀ x : X, IsRegularLocalRing (X.presheaf.stalk x)) :
    ∃ (Y : Scheme.{u}) (_ : IsIntegral Y) (f : Y ⟶ Z) (i : X ⟶ Y),
      Smooth (f ≫ Z ↘ Spec (.of k)) ∧ IsHProjective f ∧ IsPullback i (𝟙 X) f j := by
  sorry

/-- **Relative models** (README 9.2(a)), given `(R₀)_k` over a perfect field: let `B` be
projective over `k`, `g : S ⟶ B` a flat quasi-compact monomorphism, `X` integral with every local
ring regular and `f : X ⟶ S` H-projective. Then there are an integral `Y` smooth over `k`, an
H-projective `p : Y ⟶ B` and `i : X ⟶ Y` making `X` the fibre product `Y ×_B S`. -/
theorem exists_relative_model (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) (B : Scheme.{u}) [B.Over (Spec (.of k))]
    [B.IsProjectiveOver k] {S X : Scheme.{u}} (g : S ⟶ B) [Flat g] [QuasiCompact g] [Mono g]
    [IsIntegral X] (hX : ∀ x : X, IsRegularLocalRing (X.presheaf.stalk x)) (f : X ⟶ S)
    (hf : IsHProjective f) :
    ∃ (Y : Scheme.{u}) (_ : IsIntegral Y) (p : Y ⟶ B) (i : X ⟶ Y),
      Smooth (p ≫ B ↘ Spec (.of k)) ∧ IsHProjective p ∧ IsPullback i f p g := by
  sorry

/-- **Models over a curve** (README 9.2(c)), given `(R₀)_k` over a perfect field: let `B` be
smooth, H-projective and geometrically connected over `k`, of dimension one, `η : Spec K ⟶ B` a
flat monomorphism from the spectrum of a field, and `X` smooth, H-projective and geometrically
connected over `K`. Then there are an integral `Y`, an H-projective, flat and surjective
`p : Y ⟶ B` with `Y` smooth and geometrically connected over `k`, and `i : X ⟶ Y` making `X` the
fibre product `Y ×_B Spec K`, with `dim Y = 1 + dim X` (OAI26lib, FFR/Curve.lean: curve_model). -/
theorem exists_curve_model (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) {B X : Scheme.{u}} (s : B ⟶ Spec (.of k))
    [Smooth s] (hs : IsHProjective s) [GeometricallyConnected s] (hB : topologicalKrullDim B = 1)
    (K : Type u) [Field K] (η : Spec (.of K) ⟶ B) [Flat η] [Mono η] (f : X ⟶ Spec (.of K))
    [Smooth f] (hf : IsHProjective f) [GeometricallyConnected f] :
    ∃ (Y : Scheme.{u}) (p : Y ⟶ B) (i : X ⟶ Y),
      IsPullback i f p η ∧ IsHProjective p ∧ Flat p ∧ Surjective p ∧ IsIntegral Y ∧
      Smooth (p ≫ s) ∧ GeometricallyConnected (p ≫ s) ∧
      topologicalKrullDim Y = 1 + topologicalKrullDim X := by
  sorry

/-- **Models of fields** (README 9.3(a)), given `(R₀)_k` over a perfect field: every field `K`
essentially of finite type over `k` has a flat monomorphism `Spec K ⟶ X` over `k` into an
integral scheme `X` projective and smooth over `k`. -/
theorem exists_projective_smooth_model (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) (K : Type u) [Field K] [Algebra k K]
    [Algebra.EssFiniteType k K] :
    ∃ (X : Scheme.{u}) (_ : X.Over (Spec (.of k))) (_ : IsIntegral X) (_ : X.IsProjectiveOver k)
      (j : Spec (.of K) ⟶ X), Smooth (X ↘ Spec (.of k)) ∧ Flat j ∧ Mono j ∧
      j ≫ X ↘ Spec (.of k) = Spec.map (CommRingCat.ofHom (algebraMap k K)) := by
  sorry

/-- **Lifting points with values in valuation rings** (README 9.3(b)), given `(R₀)_k` over a
perfect field: for `X` H-quasi-projective over `k`, a valuation ring `R` and `v : Spec R ⟶ X`,
there are `Y` smooth over `k`, an H-projective `f : Y ⟶ X` and `w : Spec R ⟶ Y` with
`w ≫ f = v`. -/
theorem exists_lift_of_valuationRing (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) {X : Scheme.{u}} (π : X ⟶ Spec (.of k))
    (hπ : IsHQuasiProjective π) (R : Type u) [CommRing R] [IsDomain R] [ValuationRing R]
    (v : Spec (.of R) ⟶ X) :
    ∃ (Y : Scheme.{u}) (f : Y ⟶ X) (w : Spec (.of R) ⟶ Y),
      Smooth (f ≫ π) ∧ IsHProjective f ∧ w ≫ f = v := by
  sorry

/-- **Compactification** (README 9.4(a)), given `(R)_k` over a perfect field: every integral `X`
smooth and H-quasi-projective over `k` has a dense open immersion over `k` into an integral `Y`
smooth and projective over `k` whose complement is a strict normal crossings support. -/
theorem exists_snc_compactification (k : Type u) [Field k] [PerfectField k]
    (h : LogResolutionByOneBlowup k) {X : Scheme.{u}} [IsIntegral X] (π : X ⟶ Spec (.of k))
    [Smooth π] (hπ : IsHQuasiProjective π) :
    ∃ (Y : Scheme.{u}) (_ : Y.Over (Spec (.of k))) (_ : IsIntegral Y) (_ : Y.IsProjectiveOver k)
      (j : X ⟶ Y), IsOpenImmersion j ∧ Dense (Set.range j) ∧ j ≫ Y ↘ Spec (.of k) = π ∧
      Smooth (Y ↘ Spec (.of k)) ∧ Y.IsSNCSupport (Set.range j)ᶜ := by
  sorry

/-- Jannsen's hypothesis `(RS)_k` (README 9.4; Jannsen, Definition 4.18): `(RS1)_k`, every
integral scheme proper over `k` has a proper birational morphism from a scheme smooth over `k`,
birational meaning an isomorphism over a dense open whose preimage is dense; and `(RS2)_k`, every
affine scheme smooth over `k` has an open immersion over `k` into a scheme smooth and projective
over `k` whose complement is a strict normal crossings support. -/
def ResolutionHypothesis (k : Type u) [Field k] : Prop :=
  (∀ (X : Scheme.{u}) [IsIntegral X] (π : X ⟶ Spec (.of k)) [IsProper π],
    ∃ (X' : Scheme.{u}) (f : X' ⟶ X) (U : X.Opens), IsProper f ∧ Dense (U : Set X) ∧
      Dense (f ⁻¹' (U : Set X)) ∧ IsIso (f ∣_ U) ∧ Smooth (f ≫ π)) ∧
  (∀ (U : Scheme.{u}) [IsAffine U] (π : U ⟶ Spec (.of k)) [Smooth π],
    ∃ (X : Scheme.{u}) (_ : X.Over (Spec (.of k))) (_ : X.IsProjectiveOver k) (j : U ⟶ X),
      IsOpenImmersion j ∧ j ≫ X ↘ Spec (.of k) = π ∧ Smooth (X ↘ Spec (.of k)) ∧
      X.IsSNCSupport (Set.range j)ᶜ)

/-- **Jannsen's hypothesis** (README 9.4(b)): over a perfect field, `(R)_k` implies `(RS1)_k`
and `(RS2)_k`. -/
theorem resolutionHypothesis_of_logResolutionByOneBlowup (k : Type u) [Field k] [PerfectField k]
    (h : LogResolutionByOneBlowup k) : ResolutionHypothesis k := by
  sorry

/-- **Compactification without a boundary condition** (README 9.4(c)), given `(R₀)_k` over a
perfect field: every integral `X` smooth and H-quasi-projective over `k` has a dense open
immersion over `k` into an integral `Y` smooth and projective over `k` (OAI26lib,
FFR/Compactify.lean: smooth_compactify). -/
theorem exists_smooth_compactification (k : Type u) [Field k] [PerfectField k]
    (h : ResolutionByProjectiveModifications k) {X : Scheme.{u}} [IsIntegral X]
    (π : X ⟶ Spec (.of k)) [Smooth π] (hπ : IsHQuasiProjective π) :
    ∃ (Y : Scheme.{u}) (_ : Y.Over (Spec (.of k))) (_ : IsIntegral Y) (_ : Y.IsProjectiveOver k)
      (j : X ⟶ Y), IsOpenImmersion j ∧ Dense (Set.range j) ∧ j ≫ Y ↘ Spec (.of k) = π ∧
      Smooth (Y ↘ Spec (.of k)) := by
  sorry

end TauCetiRoadmap.ResolutionInPositiveCharacteristic
