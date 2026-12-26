module

public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.RingTheory.Smooth.Basic
public import TauCeti.FieldTheory.Frobenius.PBasis

/-!
# Resolution in positive characteristic, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions needed to
state them. Every headline theorem of the roadmap is statable at the pins and is stated below:

* weights of multigradings: every `ℕ^J`-grading of a subalgebra `A ⊆ K` with fraction field `K`,
  `J` finite, has a weight whose homogeneous elements of `A` are the elements of the graded pieces,
  `Weight.exists_of_grading` (README 2.2(b));
* the finite frame cover: given the statement `SR_k` (`SimultaneousRefinement`), every marked
  algebra over a perfect field of prime characteristic has a valuation family with a finite cover,
  `exists_valuationFamily_hasFiniteCover` (README 8.3);
* the graded affine theorem: over a perfect field of prime characteristic, `SR_k` and the
  statement `RC_k` (`ResolvingCentres`) imply the graded affine statement `GAR_k` (`GAR`),
  `gar_of_simultaneousRefinement_of_resolvingCentres` (README 9.2).

`SR_k` and `RC_k` are named statements, defined here and never asserted: both headlines involving
them are implications.

The value field is Mathlib's `Hyperreal`. A log valuation with values in a linearly ordered abelian
group `Γ` (README, Conventions) is read multiplicatively, as a Mathlib `Valuation` with values in
`Γᵐ⁰ = WithZero (Multiplicative Γ)`: the log value of a nonzero element `f` is
`WithZero.log (x f)`, sums of log values are products, and `x(f) ≤ 0` reads `x f ≤ 1`. A hyperreal
is infinitesimal when its Archimedean class is positive, `0 < ArchimedeanClass.mk a`. Cartier
frames are built on Tau Ceti's p-bases of fields, `TauCeti.IsPBasis`.

A roadmap file cannot import another, so the supplier notions the statements use are restated
here under their names in this roadmap: `IsUnitFor`, `IsPrincipalOver`, `cutIdeal`,
`IsLocalizationOf`, `IsDominatedBy`, `IsSmoothOff`, `IsBlowupPoint`, `IsMonomialIdeal` and
`Resolves` (ResolutionInPositiveCharacteristic §§3.1–3.3, whose blow-up points and monomial ideals
are those of LocalUniformization §2.6 and SchemeAndStackFoundations §4.26), `IsGrading`,
`IsFiniteHomogeneousSpan` and `GAR` (ResolutionInPositiveCharacteristic §§4.1 and 4.2), the
weights, marked algebras, centred valuations, tilts, Cartier frames, tropical bound pairs, valuation
families and finite covers of ResolutionInPositiveCharacteristicPartV §§1.1–1.4 and 2.1–2.3, and the
formal motions and extension data of ResolutionInPositiveCharacteristicPartIII §§3.1 and 5.3.

The other targets of the README (among them the hyperreal value field 1.2, shifts of frame
coordinates 4.2, graded shifts 4.5, word bounds 4.7 and homogeneous frames off the boundary 8.2) are
not restated here.
-/

@[expose] public section

noncomputable section

open scoped WithZero

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartII

universe u

/-! ## Notions restated from ResolutionInPositiveCharacteristic -/

section Suppliers

/-- An ideal `𝔞` of a local ring is *monomial* when `𝔞 = (x₁^e₁ ⋯ xₙ^eₙ)` for some `n ≥ 0`, some
elements `x₁, …, xₙ` of the maximal ideal whose classes in `m/m²` are linearly independent over
the residue field (part of a regular system of parameters) and exponents `eᵢ ≥ 1`; for `n = 0`
this is the unit ideal (SchemeAndStackFoundations §4.26, as ResolutionInPositiveCharacteristic §3.3
uses it). -/
def IsMonomialIdeal {R : Type*} [CommRing R] [IsLocalRing R] (𝔞 : Ideal R) : Prop :=
  ∃ (n : ℕ) (x : Fin n → R) (hx : ∀ i, x i ∈ IsLocalRing.maximalIdeal R) (e : Fin n → ℕ),
    LinearIndependent (IsLocalRing.ResidueField R)
        (fun i ↦ (IsLocalRing.maximalIdeal R).toCotangent ⟨x i, hx i⟩) ∧
      (∀ i, 1 ≤ e i) ∧ 𝔞 = Ideal.span {∏ i, x i ^ e i}

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- `R` is a *localisation* of `A` when `A ⊆ R` and every `x ∈ R` has some nonzero `d ∈ A`, a unit
of `R`, with `d * x ∈ A` (ResolutionInPositiveCharacteristic §3.2). -/
def IsLocalizationOf (A R : Subalgebra k K) : Prop :=
  A ≤ R ∧ ∀ x ∈ R, ∃ d ∈ A, d ≠ 0 ∧ d⁻¹ ∈ R ∧ d * x ∈ A

/-- `S` is *dominated by* `R` when `S ⊆ R` and every element of `S` that is a unit of `R` is a
unit of `S` (ResolutionInPositiveCharacteristic §3.2). -/
def IsDominatedBy (S R : Subalgebra k K) : Prop :=
  S ≤ R ∧ ∀ x ∈ S, x ≠ 0 → x⁻¹ ∈ R → x⁻¹ ∈ S

/-- `M` is *principal over* `R` when `R·M = R·x` for some `x ∈ K`, `x = 0` allowed
(ResolutionInPositiveCharacteristic §3.1). -/
def IsPrincipalOver (R : Subalgebra k K) (M : Set K) : Prop :=
  ∃ x : K, Submodule.span R M = Submodule.span R {x}

/-- `M` is *a unit for* `R` when `R·M = R` (ResolutionInPositiveCharacteristic §3.1). -/
def IsUnitFor (R : Subalgebra k K) (M : Set K) : Prop :=
  Submodule.span R M = 1

/-- `A` is *smooth off* `a` when every local algebra that is a localisation of `A`, and for which
`a` is a unit, is formally smooth over `k` (ResolutionInPositiveCharacteristic §3.3). -/
def IsSmoothOff (A : Subalgebra k K) (a : Set K) : Prop :=
  ∀ R : Subalgebra k K, IsLocalRing R → IsLocalizationOf A R → IsUnitFor R a →
    Algebra.FormallySmooth k R

/-- A *blow-up point* of `M` over `A`, for `M` spanning a nonzero `A`-module, is a local algebra
`R ⊇ A` over which `M` is principal such that `R ⊆ S` for every local algebra `S ⊇ A` over which
`M` is principal and which `R` dominates (LocalUniformization §2.6, as
ResolutionInPositiveCharacteristic §3.3 uses it). -/
def IsBlowupPoint (A : Subalgebra k K) (M : Set K) (R : Subalgebra k K) : Prop :=
  Submodule.span A M ≠ ⊥ ∧ IsLocalRing R ∧ A ≤ R ∧ IsPrincipalOver R M ∧
    ∀ S : Subalgebra k K, IsLocalRing S → A ≤ S → IsPrincipalOver S M → IsDominatedBy S R →
      R ≤ S

/-- The *ideal of `R` cut by `M`*, `R ∩ R·M` (ResolutionInPositiveCharacteristic §3.1). -/
def cutIdeal (R : Subalgebra k K) (M : Set K) : Ideal R :=
  (Submodule.span R M).comap (Algebra.linearMap R K)

/-- `I` *resolves* `a` over `A` (ResolutionInPositiveCharacteristic §3.3): for every local
algebra `R ⊇ A`, `a` is a unit for `R` exactly when `I` is; and every blow-up point `R` of `I`
over `A` is formally smooth over `k`, with monomial ideal cut by `a`. -/
def Resolves (A : Subalgebra k K) (I a : Set K) : Prop :=
  (∀ R : Subalgebra k K, IsLocalRing R → A ≤ R → (IsUnitFor R a ↔ IsUnitFor R I)) ∧
    ∀ (R : Subalgebra k K) [IsLocalRing R], IsBlowupPoint A I R →
      Algebra.FormallySmooth k R ∧ IsMonomialIdeal (cutIdeal R a)

/-- An `ℕ^J`-grading of `A`: subspaces `P d` with `1 ∈ P 0` and `P d * P e ⊆ P (d + e)`, whose
sum is direct and equal to `A` (ResolutionInPositiveCharacteristic §4.1). -/
def IsGrading {J : Type*} (A : Subalgebra k K) (P : (J → ℕ) → Submodule k K) : Prop :=
  1 ∈ P 0 ∧ (∀ d e, P d * P e ≤ P (d + e)) ∧ iSupIndep P ∧
    ⨆ d, P d = Subalgebra.toSubmodule A

/-- `a` is a *finite homogeneous span* for the grading `P` when `a = A·span(s)` for a finite set
`s` each of whose elements lies in some `P d` (ResolutionInPositiveCharacteristic §4.1). -/
def IsFiniteHomogeneousSpan {J : Type*} (A : Subalgebra k K) (P : (J → ℕ) → Submodule k K)
    (a : Submodule A K) : Prop :=
  ∃ s : Finset K, (∀ x ∈ s, ∃ d, x ∈ P d) ∧ a = Submodule.span A (s : Set K)

end Suppliers

/-- The graded affine statement `GAR_k` (ResolutionInPositiveCharacteristic §4.2; README 9.2). Let
`K` be a field over `k`, `J` a finite set, `A ⊆ K` a finitely generated `k`-algebra with fraction
field `K`, `P` an `ℕ^J`-grading of `A` and `a` a nonzero finite homogeneous span such that `A` is
smooth off `a`. Then some nonzero finite homogeneous span `I` resolves `a` over `A`. -/
def GAR (k : Type u) [Field k] : Prop :=
  ∀ (K : Type u) [Field K] [Algebra k K] (J : Type u) [Fintype J] (A : Subalgebra k K),
    A.FG → IsFractionRing A K → ∀ P : (J → ℕ) → Submodule k K, IsGrading A P →
    ∀ a : Submodule A K, a ≠ ⊥ → IsFiniteHomogeneousSpan A P a → IsSmoothOff A (a : Set K) →
    ∃ I : Submodule A K, I ≠ ⊥ ∧ IsFiniteHomogeneousSpan A P I ∧
      Resolves A (I : Set K) (a : Set K)

/-! ## Layer 1: Log valuations with hyperreal values -/

/-- The *tropical bound pairs* on `Y ⊆ X` (README 1.5; ResolutionInPositiveCharacteristicPartV
§2.2), for parameters `P` and entries `E`: the least relation on pairs of functions `X → Γ`
containing `(0, 0)`, `(q, q)` for `q ∈ P` and the entries, closed under sums, maxima,
multiplication by nonnegative rationals, negation of coincident pairs, and weakening on `Y`. A
function `f` has a *common-maximum formula* when `(f, f)` is a tropical bound pair. -/
inductive TropicalBound {X Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ] [Module ℚ Γ]
    (Y : Set X) (P : Set (X → Γ)) (E : Set ((X → Γ) × (X → Γ))) :
    (X → Γ) → (X → Γ) → Prop
  | zero : TropicalBound Y P E 0 0
  | param {q : X → Γ} : q ∈ P → TropicalBound Y P E q q
  | entry {m g : X → Γ} : (m, g) ∈ E → TropicalBound Y P E m g
  | add {f f' h h' : X → Γ} : TropicalBound Y P E f f' → TropicalBound Y P E h h' →
      TropicalBound Y P E (f + h) (f' + h')
  | max {f f' h h' : X → Γ} : TropicalBound Y P E f f' → TropicalBound Y P E h h' →
      TropicalBound Y P E (f ⊔ h) (f' ⊔ h')
  | smul {f f' : X → Γ} (a : ℚ) : 0 ≤ a → TropicalBound Y P E f f' →
      TropicalBound Y P E (a • f) (a • f')
  | neg {f : X → Γ} : TropicalBound Y P E f f → TropicalBound Y P E (-f) (-f)
  | weaken {f f' h h' : X → Γ} : TropicalBound Y P E f f' → (∀ y ∈ Y, h y ≤ f y) →
      (∀ y ∈ Y, f' y ≤ h' y) → TropicalBound Y P E h h'

/-! ## Layer 2: Weights of multigradings -/

section Weights

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *weight* of a `k`-subalgebra `A ⊆ K` (README 2.1; ResolutionInPositiveCharacteristicPartV
§1.1): a log valuation `W` of `K` with hyperreal values, trivial on `k` and real at nonzero
elements; a multiplicative map `lead` fixing `k`; and `k`-linear components `f ↦ f_d`, `d ∈ ℝ*`,
with `f_(W f) = lead f`, `f_d = 0` above `W f`, `(lead f)_d = lead f` exactly at `d = W f` and `0`
otherwise, and `(lead f · g)_d = lead f · g_(d − W f)`, for `f ≠ 0`; on `A` the components lie in
`A`, are idempotent and orthogonal, and finitely many of them sum to the element. -/
structure Weight (A : Subalgebra k K) where
  /-- The weight valuation `W`, read multiplicatively. -/
  val : Valuation K ℝ*ᵐ⁰
  /-- `W` is trivial on `k`. -/
  val_algebraMap : ∀ c : k, c ≠ 0 → val (algebraMap k K c) = 1
  /-- `W` is real at nonzero elements. -/
  val_real : ∀ f : K, f ≠ 0 → ∃ r : ℝ, val f = WithZero.exp (r : Hyperreal)
  /-- The leading part. -/
  lead : K →*₀ K
  /-- The leading part fixes `k`. -/
  lead_algebraMap : ∀ c : k, lead (algebraMap k K c) = algebraMap k K c
  /-- The components `f ↦ f_d`. -/
  comp : Hyperreal → K →ₗ[k] K
  /-- `f_(W f) = lead f`. -/
  comp_log_val : ∀ f : K, f ≠ 0 → comp (WithZero.log (val f)) f = lead f
  /-- `f_d = 0` above `W f`. -/
  comp_eq_zero : ∀ f : K, f ≠ 0 → ∀ d, WithZero.log (val f) < d → comp d f = 0
  /-- The components of a leading part. -/
  comp_lead : ∀ f : K, f ≠ 0 → ∀ d,
    comp d (lead f) = if d = WithZero.log (val f) then lead f else 0
  /-- Multiplication by a leading part shifts the components. -/
  comp_lead_mul : ∀ f : K, f ≠ 0 → ∀ g d,
    comp d (lead f * g) = lead f * comp (d - WithZero.log (val f)) g
  /-- The components of elements of `A` lie in `A`. -/
  comp_mem : ∀ f ∈ A, ∀ d, comp d f ∈ A
  /-- On `A` the components are idempotent and orthogonal. -/
  comp_comp : ∀ f ∈ A, ∀ d e, comp d (comp e f) = if d = e then comp e f else 0
  /-- An element of `A` is the sum of its finitely many nonzero components. -/
  sum_comp : ∀ f ∈ A, ∃ s : Finset Hyperreal, (∀ d ∉ s, comp d f = 0) ∧ f = ∑ d ∈ s, comp d f

/-- `f` is *homogeneous* for a weight when it is its own leading part (README 2.1). -/
def Weight.IsHomogeneous {A : Subalgebra k K} (W : Weight A) (f : K) : Prop :=
  W.lead f = f

/-- **Weights of multigradings** (README 2.2(b)). For `J` finite and a `k`-subalgebra `A ⊆ K`
with fraction field `K`, every `ℕ^J`-grading `(P_d)` of `A` has a weight `W` of `A` such that `f`
lies in some `P_d` exactly when `f ∈ A` and `f` is homogeneous for `W`. Route: an injective
additive `χ : ℕ^J → ℝ` and the Hahn series `Σ_d f_d·t^(χ(d))` with the largest exponent leading. -/
theorem Weight.exists_of_grading {J : Type*} [Finite J] (A : Subalgebra k K)
    (hA : IsFractionRing A K) (P : (J → ℕ) → Submodule k K) (hP : IsGrading A P) :
    ∃ W : Weight A, ∀ f : K, (∃ d, f ∈ P d) ↔ f ∈ A ∧ W.IsHomogeneous f := by
  sorry

end Weights

/-! ## Layer 3: Cartier frames, orthogonality and log volume -/

section CartierFrames

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- The map `(c_e) ↦ Σ_e c_e^p · x^e` over the exponents `e` with `0 ≤ e_i < p` (README 3.1;
ResolutionInPositiveCharacteristicPartV §2.1); for a p-basis `x` of `K` it is a bijection. -/
def pSum (p : ℕ) {r : ℕ} (x : Fin r → K) (c : (Fin r → Fin p) → K) : K :=
  ∑ e, c e ^ p * ∏ i, x i ^ (e i : ℕ)

/-- The *Cartier coefficients* `C_e(f)` of a p-basis `x` of `K` (README 3.1;
ResolutionInPositiveCharacteristicPartV §2.1): the `p`-th root of the coordinate of `f` at the
p-monomial `x^e` in the basis of `K` over `K^p` that the p-monomials form, so that
`f = Σ_e C_e(f)^p · x^e`. -/
def cartierCoeff (p : ℕ) [Fact p.Prime] [ExpChar K p] {r : ℕ} {x : Fin r → K}
    (hx : TauCeti.IsPBasis p x) (f : K) (e : Fin r → Fin p) : K :=
  (frobenius K p).rangeRestrictFieldEquiv.symm (hx.fintypeBasis.repr f e)

variable (k) in
/-- A *Cartier frame* of `A` (README 3.1; ResolutionInPositiveCharacteristicPartV §2.1):
`x_1, …, x_n ∈ A` forming a p-basis of `K`, with `n = trdeg(K/k)`, and a nonzero denominator
`d ∈ A` with `d·C_e(f) ∈ A` for every `f ∈ A` and every `e`. -/
structure CartierFrame (A : Subalgebra k K) (p : ℕ) [Fact p.Prime] [ExpChar K p] where
  /-- The number of coordinates. -/
  r : ℕ
  /-- It is the transcendence degree. -/
  card_eq : (r : Cardinal) = Algebra.trdeg k K
  /-- The coordinates. -/
  x : Fin r → K
  /-- The coordinates lie in `A`. -/
  x_mem : ∀ i, x i ∈ A
  /-- They form a p-basis of `K`. -/
  isPBasis : TauCeti.IsPBasis p x
  /-- The denominator. -/
  d : K
  /-- The denominator lies in `A`. -/
  d_mem : d ∈ A
  /-- The denominator is nonzero. -/
  d_ne_zero : d ≠ 0
  /-- The denominator clears the Cartier coefficients of elements of `A`. -/
  d_mul_mem : ∀ f ∈ A, ∀ e, d * cartierCoeff p isPBasis f e ∈ A

namespace CartierFrame

variable {A : Subalgebra k K} {p : ℕ} [Fact p.Prime] [ExpChar K p]

/-- The frame is *orthogonal* for a log valuation `g` (README 3.2;
ResolutionInPositiveCharacteristicPartV §2.1): `g(c_e^p·x^e) ≤ g(Σ_e′ c_e′^p·x^e′)` for every family
`(c_e)` and every `e`. -/
def IsOrthogonal (F : CartierFrame k A p) {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (g : Valuation K Γ₀) : Prop :=
  ∀ (c : (Fin F.r → Fin p) → K) (e : Fin F.r → Fin p),
    g (c e ^ p * ∏ i, F.x i ^ (e i : ℕ)) ≤ g (pSum p F.x c)

/-- A pair `(m, g)`, `m` a function and `g` a log valuation of `K` with values in the same group,
is *adapted* to the frame (README 3.2): the frame is orthogonal for `g`, and `m(d) = g(d)` at the
denominator. -/
def IsAdapted (F : CartierFrame k A p) {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (m : K → Γ₀) (g : Valuation K Γ₀) : Prop :=
  F.IsOrthogonal g ∧ m F.d = g F.d

end CartierFrame

end CartierFrames

/-! ## Layer 4: Formal motions -/

section FormalMotions

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *formal motion* of a `k`-subalgebra `A ⊆ K` (README 4.1;
ResolutionInPositiveCharacteristicPartIII §3.1): a `k`-algebra map `σ : K → K⟦T⟧`,
`σ(f) = Σ_j σ_j(f)·T^j`, with constant term the identity, whose Taylor coefficients `σ_j` map `A`
into `A`; an infinite-order Hasse–Schmidt derivation of `K` over `k` whose components preserve
`A`. -/
structure FormalMotion (A : Subalgebra k K) where
  /-- The motion, as an algebra map into power series. -/
  toAlgHom : K →ₐ[k] PowerSeries K
  /-- Its constant term is the identity. -/
  constantCoeff_apply : ∀ f : K, PowerSeries.constantCoeff (toAlgHom f) = f
  /-- Its Taylor coefficients preserve `A`. -/
  coeff_mem : ∀ (j : ℕ), ∀ f ∈ A, PowerSeries.coeff j (toAlgHom f) ∈ A

namespace FormalMotion

variable {A : Subalgebra k K}

/-- `σ` *contracts* a log valuation `m` with values in `Γ` at cost `c ∈ Γ` (README 4.1;
ResolutionInPositiveCharacteristicPartIII §3.1): `m(σ_j f) + j·c ≤ m(f)` for every `j` and every
`f ∈ K`, read multiplicatively. -/
def Contracts (σ : FormalMotion A) {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ]
    [IsOrderedAddMonoid Γ] (m : Valuation K Γᵐ⁰) (c : Γ) : Prop :=
  ∀ (j : ℕ) (f : K), m (PowerSeries.coeff j (σ.toAlgHom f)) * WithZero.exp (j • c) ≤ m f

/-- `σ` is *algebraic* (README 4.1; ResolutionInPositiveCharacteristicPartIII §3.1): `K` is
algebraic over the `k`-subalgebra generated by the `f ∈ K` with `σ_j(f) = 0` for all large `j`. -/
def IsAlgebraic (σ : FormalMotion A) : Prop :=
  Algebra.IsAlgebraic
    (Algebra.adjoin k {f : K | ∃ N : ℕ, ∀ j, N < j → PowerSeries.coeff j (σ.toAlgHom f) = 0}) K

/-- `σ` has a *cutoff* on `s ⊆ X` for log valuations `m x`, costs `c x` and a set `L ⊆ K`
(README 4.1; ResolutionInPositiveCharacteristicPartIII §3.1): for every finite tuple `(f_t)` of
elements of `A` there is `N` such that for every `x ∈ s`, every log valuation `v` with `m x ≤ v` on
`A` and `v = m x` on `L`, and every `j > N`, there are `b_0, …, b_N ∈ K` with
`v(b_r) + j·c(x) ≤ r·c(x)` and `σ_j(f_t) = Σ_r b_r·σ_r(f_t)` for every `t`, read
multiplicatively. -/
def HasCutoff (σ : FormalMotion A) {Γ X : Type*} [AddCommGroup Γ] [LinearOrder Γ]
    [IsOrderedAddMonoid Γ] (s : Set X) (m : X → Valuation K Γᵐ⁰) (c : X → Γ) (L : Set K) :
    Prop :=
  ∀ (n : ℕ) (f : Fin n → K), (∀ t, f t ∈ A) → ∃ N : ℕ, ∀ x ∈ s, ∀ v : Valuation K Γᵐ⁰,
    (∀ a ∈ A, m x a ≤ v a) → (∀ a ∈ L, v a = m x a) → ∀ j : ℕ, N < j →
      ∃ b : Fin (N + 1) → K,
        (∀ r : Fin (N + 1), v (b r) * WithZero.exp (j • c x) ≤ WithZero.exp ((r : ℕ) • c x)) ∧
        ∀ t, PowerSeries.coeff j (σ.toAlgHom (f t)) =
          ∑ r : Fin (N + 1), b r * PowerSeries.coeff (r : ℕ) (σ.toAlgHom (f t))

end FormalMotion

end FormalMotions

/-! ## Layer 6: Simultaneous refinement -/

section Refinement

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- *Extension data* on `A` over a set `X` (README 6.1; ResolutionInPositiveCharacteristicPartIII
§5.3, whose marks are written `M`): log valuations `m x` of `K` with hyperreal values, trivial on
`k`; a finite set `L ⊆ A` of marks; formal motions `σ_i` of `A`, `i ∈ ι`; and hyperreal costs
`c x i`; such that every `σ_i` contracts every `m x` at `c x i`, is algebraic, and has a cutoff on
`X` for `(m, c(·, i), L)`. -/
structure ExtensionData (A : Subalgebra k K) (X ι : Type*) where
  /-- The valuations. -/
  m : X → Valuation K ℝ*ᵐ⁰
  /-- Each is trivial on `k`. -/
  m_algebraMap : ∀ x (c : k), c ≠ 0 → m x (algebraMap k K c) = 1
  /-- The marks. -/
  L : Finset K
  /-- The marks lie in `A`. -/
  L_mem : ∀ f ∈ L, f ∈ A
  /-- The motions. -/
  σ : ι → FormalMotion A
  /-- The costs. -/
  c : X → ι → Hyperreal
  /-- Every motion contracts every valuation at its cost. -/
  contracts : ∀ x i, (σ i).Contracts (m x) (c x i)
  /-- Every motion is algebraic. -/
  isAlgebraic : ∀ i, (σ i).IsAlgebraic
  /-- Every motion has a cutoff on `X`. -/
  hasCutoff : ∀ i, (σ i).HasCutoff Set.univ m (fun x ↦ c x i) (L : Set K)

/-- A family `g` *refines* extension data (README 6.1; ResolutionInPositiveCharacteristicPartIII
§5.3): `m x ≤ g x` on `A`, `g x = m x` on the marks, every `σ_i` contracts `g x` at `c x i`, and
for every `f ∈ A` the function `x ↦ g(x)(f)` has a common-maximum formula on `X` whose parameters
are the costs `x ↦ c x i` and whose entries are the pairs `(x ↦ m(x)(h), x ↦ g(x)(h))`, `h ∈ A`,
the value at `0` read as `0`. -/
def ExtensionData.Refines {A : Subalgebra k K} {X ι : Type*} (D : ExtensionData A X ι)
    (g : X → Valuation K ℝ*ᵐ⁰) : Prop :=
  (∀ x, ∀ f ∈ A, D.m x f ≤ g x f) ∧ (∀ x, ∀ f ∈ D.L, g x f = D.m x f) ∧
    (∀ x i, (D.σ i).Contracts (g x) (D.c x i)) ∧
    ∀ f ∈ A, TropicalBound (Set.univ : Set X) (Set.range fun i x ↦ D.c x i)
      {e | ∃ h ∈ A, e = (fun x ↦ WithZero.log (D.m x h), fun x ↦ WithZero.log (g x h))}
      (fun x ↦ WithZero.log (g x f)) (fun x ↦ WithZero.log (g x f))

end Refinement

/-- The statement `SR_k`, *simultaneous refinement* (README 6.2), the statement of
ResolutionInPositiveCharacteristicPartIII §5.4 for a perfect field `k` and a prime `p`: for every
field `K ⊇ k` of characteristic `p` essentially of finite type over `k`, every finitely generated
`k`-subalgebra `A ⊆ K` with fraction field `K`, every finite `ι`, every set `X` and all extension
data on `A` over `X`, some family `g` refines the data and some finite set of Cartier frames of `A`
contains, for every `x`, a frame adapted to `(m(x), g(x))`. It is a named statement and is never
asserted here. -/
def SimultaneousRefinement (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime] : Prop :=
  ∀ (K : Type u) [Field K] [Algebra k K] [CharP K p] [Algebra.EssFiniteType k K]
    (A : Subalgebra k K), A.FG → IsFractionRing A K →
    ∀ (ι : Type u) [Finite ι] (X : Type u) (D : ExtensionData A X ι),
      ∃ g : X → Valuation K ℝ*ᵐ⁰, D.Refines g ∧ ∃ Z : Set (CartierFrame k A p), Z.Finite ∧
        ∀ x, ∃ F ∈ Z, F.IsAdapted (D.m x) (g x)

/-! ## Layer 7: Marked algebras, centred valuations and tilts -/

section MarkedAlgebras

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

variable (k K) in
/-- A *marked algebra* (README 7.1; ResolutionInPositiveCharacteristicPartV §1.2): a finitely
generated `k`-subalgebra `A ⊆ K` with fraction field `K`, a weight of `A`, a finite set `G` of
nonzero homogeneous generators containing `1`, and a nonempty set `M ⊆ G` of marks, such that `A`
is smooth off the boundary `A·span(M)`. -/
structure MarkedAlgebra where
  /-- The algebra. -/
  A : Subalgebra k K
  /-- `A` is finitely generated. -/
  fg : A.FG
  /-- `K` is the fraction field of `A`. -/
  isFractionRing : IsFractionRing A K
  /-- The weight. -/
  weight : Weight A
  /-- The homogeneous generators. -/
  G : Finset K
  /-- The generators are nonzero. -/
  G_ne_zero : ∀ g ∈ G, g ≠ 0
  /-- The generators are homogeneous. -/
  G_homogeneous : ∀ g ∈ G, weight.IsHomogeneous g
  /-- `1` is a generator. -/
  one_mem_G : (1 : K) ∈ G
  /-- The generators generate `A`. -/
  adjoin_G : Algebra.adjoin k (G : Set K) = A
  /-- The marks. -/
  M : Finset K
  /-- The marks are generators. -/
  M_subset_G : M ⊆ G
  /-- There is a mark. -/
  M_nonempty : M.Nonempty
  /-- `A` is smooth off the boundary. -/
  isSmoothOff : IsSmoothOff A (M : Set K)

namespace MarkedAlgebra

variable (A : MarkedAlgebra k K)

/-- A marked algebra *has a resolving centre* (README 7.1): for some finite set `S` of homogeneous
elements of `A`, the span `A·span(S)` is nonzero and resolves the boundary over `A`. -/
def HasResolvingCenter : Prop :=
  ∃ S : Finset K, (∀ s ∈ S, s ∈ A.A ∧ A.weight.IsHomogeneous s) ∧
    Submodule.span A.A (S : Set K) ≠ ⊥ ∧ Resolves A.A (S : Set K) (A.M : Set K)

/-- A *centred valuation* (README 7.2): a log valuation of `K` with hyperreal values,
infinitesimal at nonzero elements (of positive Archimedean class), and `≤ 0` on `A`. -/
def IsCentred (x : Valuation K ℝ*ᵐ⁰) : Prop :=
  (∀ f : K, f ≠ 0 → 0 < ArchimedeanClass.mk (WithZero.log (x f))) ∧ ∀ f ∈ A.A, x f ≤ 1

/-- The centred valuations of a marked algebra (README 7.2). -/
abbrev Centred : Type u :=
  {x : Valuation K ℝ*ᵐ⁰ // A.IsCentred x}

/-- The *depth* `depth(x) = −max_(f ∈ M) x(f)` (README 7.2). -/
def depth (x : Valuation K ℝ*ᵐ⁰) : Hyperreal :=
  -(A.M.sup' A.M_nonempty fun f ↦ WithZero.log (x f))

/-- The *parameters* (README 7.2): the depth and the constant functions `W(f)`, `f ≠ 0`. -/
def parameters : Set (A.Centred → Hyperreal) :=
  insert (fun x ↦ A.depth x.1)
    {q | ∃ f : K, f ≠ 0 ∧ q = fun _ ↦ WithZero.log (A.weight.val f)}

/-- The *tilt* `tilt_x(f) = W(f) + x(lead f)` (README 7.3), read multiplicatively. -/
def tilt (x : Valuation K ℝ*ᵐ⁰) (f : K) : ℝ*ᵐ⁰ :=
  A.weight.val f * x (A.weight.lead f)

end MarkedAlgebra

end MarkedAlgebras

/-! ## Layer 8: Valuation families and their finite cover -/

section ValuationFamilies

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *valuation family* over a marked algebra (README 8.1; ResolutionInPositiveCharacteristicPartV
§2.3): to each centred `x` a log valuation `g(x)` of `K` with hyperreal values, trivial on `k`, with
`tilt_x ≤ g(x) ≤ W` on `A`, `g(x) = W` on `A` at depth `0`, and the mark gap
`g(x)(f) − W(f) ≤ −depth(x)` for every mark `f`. -/
structure ValuationFamily (A : MarkedAlgebra k K) where
  /-- The family. -/
  g : A.Centred → Valuation K ℝ*ᵐ⁰
  /-- Each `g(x)` is trivial on `k`. -/
  g_algebraMap : ∀ x (c : k), c ≠ 0 → g x (algebraMap k K c) = 1
  /-- `tilt_x ≤ g(x)` on `A`. -/
  tilt_le : ∀ x, ∀ f ∈ A.A, A.tilt x.1 f ≤ g x f
  /-- `g(x) ≤ W` on `A`. -/
  le_weight : ∀ x, ∀ f ∈ A.A, g x f ≤ A.weight.val f
  /-- `g(x) = W` on `A` at depth `0`. -/
  eq_weight : ∀ x, A.depth x.1 = 0 → ∀ f ∈ A.A, g x f = A.weight.val f
  /-- The mark gap. -/
  mark_le : ∀ x, ∀ f ∈ A.M,
    WithZero.log (g x f) - WithZero.log (A.weight.val f) ≤ -A.depth x.1

namespace ValuationFamily

variable {A : MarkedAlgebra k K} (g : ValuationFamily A)

/-- The *entries* (README 8.1): the pairs `(x ↦ tilt_x(h), x ↦ g(x)(h))` for nonzero `h ∈ A`. -/
def entries : Set ((A.Centred → Hyperreal) × (A.Centred → Hyperreal)) :=
  {e | ∃ h ∈ A.A, h ≠ 0 ∧
    e = (fun x ↦ WithZero.log (A.tilt x.1 h), fun x ↦ WithZero.log (g.g x h))}

/-- Clause (i) of a finite cover (README 8.1): for every nonzero `f ∈ A`, the function
`x ↦ g(x)(f)` on the centred valuations has a common-maximum formula with the parameters of
README 7.2 and the entries above. -/
def HasCommonMaxFormulas : Prop :=
  ∀ f ∈ A.A, f ≠ 0 → TropicalBound Set.univ A.parameters g.entries
    (fun x ↦ WithZero.log (g.g x f)) (fun x ↦ WithZero.log (g.g x f))

/-- A *finite cover* (README 8.1): common-maximum formulas, and finitely many Cartier frames of
`A` among which, for every centred `x`, one is adapted to `(tilt_x, g(x))`. -/
def HasFiniteCover (p : ℕ) [Fact p.Prime] [ExpChar K p] : Prop :=
  g.HasCommonMaxFormulas ∧ ∃ (ι : Type) (_ : Finite ι) (F : ι → CartierFrame k A.A p),
    ∀ x : A.Centred, ∃ i, (F i).IsAdapted (A.tilt x.1) (g.g x)

end ValuationFamily

/-- **The finite frame cover, given `SR_k`** (README 8.3). Let `k` be a perfect field and `K` a
field over `k` of prime characteristic `p`, essentially of finite type over `k`. If `SR_k` holds,
every marked algebra has a valuation family with a finite cover. Route: an alphabet of shifts of the
coordinates of the homogeneous frames off the boundary (README 8.2), the orbit family of the tilts,
rigidity at depth `0`, and `SR_k` applied to the orbits, whose frames are carried back along the
orbits (README 5.3). -/
theorem exists_valuationFamily_hasFiniteCover (k : Type u) {K : Type u} [Field k] [Field K]
    [Algebra k K] [PerfectField k] (p : ℕ) [Fact p.Prime] [CharP K p] [Algebra.EssFiniteType k K]
    (hSR : SimultaneousRefinement k p) (A : MarkedAlgebra k K) :
    ∃ g : ValuationFamily A, g.HasFiniteCover p := by
  sorry

end ValuationFamilies

/-! ## Layer 9: Resolving centres and the graded affine theorem -/

/-- The statement `RC_k`, *resolving centres from a finite cover* (README 9.1;
ResolutionInPositiveCharacteristicPartV §7.4), for a perfect field `k` and a prime `p`: for every
field `K ⊇ k` of characteristic `p` essentially of finite type over `k`, a marked algebra over which
some valuation family has a finite cover has a resolving centre. It is a named statement, used here
only as a hypothesis. -/
def ResolvingCentres (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime] : Prop :=
  ∀ (K : Type u) [Field K] [Algebra k K] [CharP K p] [Algebra.EssFiniteType k K]
    (A : MarkedAlgebra k K) (g : ValuationFamily A), g.HasFiniteCover p → A.HasResolvingCenter

/-- **The graded affine theorem** (README 9.2). For a perfect field `k` of prime characteristic
`p`, the statements `SR_k` and `RC_k` imply `GAR_k`: for every field `K` over `k`, finite `J`,
finitely generated `k`-subalgebra `A ⊆ K` with fraction field `K`, `ℕ^J`-grading of `A` and
nonzero finite homogeneous span `a` such that `A` is smooth off `a`, some nonzero finite homogeneous
span resolves `a` over `A`. Route: a weight of the grading (README 2.2), homogeneous generators
containing those of `a` (README 2.3), the finite frame cover (README 8.3), and `RC_k`. -/
theorem gar_of_simultaneousRefinement_of_resolvingCentres (k : Type u) [Field k] [PerfectField k]
    (p : ℕ) [Fact p.Prime] [CharP k p] (hSR : SimultaneousRefinement k p)
    (hRC : ResolvingCentres k p) : GAR k := by
  sorry

end TauCetiRoadmap.ResolutionInPositiveCharacteristicPartII
