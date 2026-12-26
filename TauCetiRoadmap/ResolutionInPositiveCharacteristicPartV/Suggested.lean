module

public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.FieldTheory.Perfect
public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.RingTheory.EssentialFiniteness
public import Mathlib.RingTheory.Smooth.Basic
public import TauCeti.FieldTheory.Frobenius.PBasis

/-!
# Resolution in positive characteristic, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions needed to
state them. Every headline theorem of the roadmap is statable at the pins and is stated below:

* domination of a local subalgebra by a valuation with infinitesimal hyperreal values, under
  finite transcendence degree, `exists_dominating_valuation` (README 1.3(c));
* common-maximum formulas give ideal values,
  `ValuationFamily.hasIdealValues_of_hasCommonMaxFormulas` (README 2.4(b));
* monomial expansions of bounded value along a Cartier frame, uniform in the value group,
  `CartierFrame.exists_monomial_expansion` (README 3.3);
* the ample refinement of an anchored frame with bounds, `Frame.exists_ample_refinement`
  (README 4.7);
* the anchored presentation of a finitely covered valuation family,
  `ValuationFamily.exists_presentation_admitsAnchoredFrame` (README 5.4);
* the ample presentation with vector bounds, `Presentation.exists_ample_of_admitsAnchoredFrame`
  (README 5.5);
* the resolving centre of an ample presentation with vector bounds,
  `Presentation.resolves_centre` (README 7.3);
* resolving centres from a finitely covered valuation family,
  `hasResolvingCenter_of_hasFiniteCover` (README 7.4), the second named input of
  ResolutionInPositiveCharacteristicPartII.

The value field is Mathlib's `Hyperreal`. A log valuation with values in a linearly ordered
abelian group `Γ` (README, Conventions) is read multiplicatively, as a Mathlib `Valuation` with
values in `WithZero (Multiplicative Γ)`: the log value of a nonzero element `f` is
`WithZero.log (x f)`, sums of log values are products, and `x(f) ≤ 0` reads `x f ≤ 1`. A hyperreal
is infinitesimal when its Archimedean class is positive, `0 < ArchimedeanClass.mk a`. Cartier frames
are built on Tau Ceti's p-bases of fields, `TauCeti.IsPBasis`, and "of characteristic `p`" is stated
on `K` as `CharP K p`, which is the same as for its subfield `k`.

A roadmap file cannot import another, so the supplier notions the statements use are restated
here under their names in this roadmap: `IsUnitFor`, `IsPrincipalOver` and `cutIdeal`
(ResolutionInPositiveCharacteristic §3.1), `IsLocalizationOf` and `IsDominatedBy`
(ResolutionInPositiveCharacteristic §3.2), `IsSmoothOff` and `Resolves`
(ResolutionInPositiveCharacteristic §3.3), the blow-up points `IsBlowupPoint` of LocalUniformization
§2.6 and the monomial ideals `IsMonomialIdeal` of SchemeAndStackFoundations §4.26, *ideal
sheaves monomial along a strict normal crossings support*.

The other targets of the README (among them subdivision along rays 4.3, the conflict count 4.4,
ampleness 4.5, the index of the active lattices 4.6, saturation 6.2 and the Frobenius generators
7.2) are not restated here.
-/

@[expose] public section

noncomputable section

open scoped WithZero

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV

universe u w

/-! ## Notions restated from the suppliers -/

section Suppliers

/-- An ideal `𝔞` of a local ring is *monomial* when `𝔞 = (x₁^e₁ ⋯ xₙ^eₙ)` for some `n ≥ 0`, some
elements `x₁, …, xₙ` of the maximal ideal whose classes in `m/m²` are linearly independent over
the residue field (part of a regular system of parameters) and exponents `eᵢ ≥ 1`; for `n = 0`
this is the unit ideal (SchemeAndStackFoundations §4.26, *ideal sheaves monomial along a strict
normal crossings support*). -/
def IsMonomialIdeal {R : Type*} [CommRing R] [IsLocalRing R] (𝔞 : Ideal R) : Prop :=
  ∃ (n : ℕ) (x : Fin n → R) (hx : ∀ i, x i ∈ IsLocalRing.maximalIdeal R) (e : Fin n → ℕ),
    LinearIndependent (IsLocalRing.ResidueField R)
        (fun i ↦ (IsLocalRing.maximalIdeal R).toCotangent ⟨x i, hx i⟩) ∧
      (∀ i, 1 ≤ e i) ∧ 𝔞 = Ideal.span {∏ i, x i ^ e i}

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- `R` is a *localisation* of `A` when `A ⊆ R` and every `x ∈ R` has some `d ∈ A`, a unit of
`R`, with `d * x ∈ A` (ResolutionInPositiveCharacteristic §3.2). -/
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
`M` is principal and which `R` dominates (LocalUniformization §2.6). -/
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

end Suppliers

/-! ## Layer 1: Weights, marked algebras and centred valuations -/

section MarkedAlgebras

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *weight* of a `k`-subalgebra `A ⊆ K` (README 1.1): a log valuation `W` of `K` with
hyperreal values, trivial on `k` and real at nonzero elements; a multiplicative map `lead` fixing
`k`; and `k`-linear components `f ↦ f_d`, `d ∈ ℝ*`, with `f_(W f) = lead f`, `f_d = 0` above
`W f`, `(lead f)_d = lead f` exactly at `d = W f` and `0` otherwise, and
`(lead f · g)_d = lead f · g_(d − W f)`, for `f ≠ 0`; on `A` the components lie in `A`, are
idempotent and orthogonal, and finitely many of them sum to the element. -/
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

/-- `f` is *homogeneous* for a weight when it is its own leading part (README 1.1). -/
def Weight.IsHomogeneous {A : Subalgebra k K} (W : Weight A) (f : K) : Prop :=
  W.lead f = f

variable (k K) in
/-- A *marked algebra* (README 1.2): a finitely generated `k`-subalgebra `A ⊆ K` with fraction
field `K`, a weight of `A`, a finite set `G` of nonzero homogeneous generators containing `1`, and
a nonempty set `M ⊆ G` of marks, such that `A` is smooth off the boundary `A·span(M)`. -/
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

/-- A marked algebra *has a resolving centre* (README 1.2) when, for some finite set `S` of
homogeneous elements of `A`, the span `A·span(S)` is nonzero and resolves the boundary over
`A`. -/
def HasResolvingCenter : Prop :=
  ∃ S : Finset K, (∀ s ∈ S, s ∈ A.A ∧ A.weight.IsHomogeneous s) ∧
    Submodule.span A.A (S : Set K) ≠ ⊥ ∧ Resolves A.A (S : Set K) (A.M : Set K)

/-- A *centred valuation* (README 1.3): a log valuation of `K` with hyperreal values, infinitesimal
at nonzero elements (of positive Archimedean class, Mathlib's measure of infinitesimals), and `≤ 0`
on `A`. -/
def IsCentred (x : Valuation K ℝ*ᵐ⁰) : Prop :=
  (∀ f : K, f ≠ 0 → 0 < ArchimedeanClass.mk (WithZero.log (x f))) ∧ ∀ f ∈ A.A, x f ≤ 1

/-- The centred valuations of a marked algebra (README 1.3). -/
abbrev Centred : Type u :=
  {x : Valuation K ℝ*ᵐ⁰ // A.IsCentred x}

/-- The *depth* `depth(x) = −max_(f ∈ M) x(f)` (README 1.3). -/
def depth (x : Valuation K ℝ*ᵐ⁰) : Hyperreal :=
  -(A.M.sup' A.M_nonempty fun f ↦ WithZero.log (x f))

/-- The *parameters* (README 1.3): the depth and the constant functions `W(f)`, `f ≠ 0`. -/
def parameters : Set (A.Centred → Hyperreal) :=
  insert (fun x ↦ A.depth x.1)
    {q | ∃ f : K, f ≠ 0 ∧ q = fun _ ↦ WithZero.log (A.weight.val f)}

/-- The *tilt* `tilt_x(f) = W(f) + x(lead f)` (README 1.4), read multiplicatively. -/
def tilt (x : Valuation K ℝ*ᵐ⁰) (f : K) : ℝ*ᵐ⁰ :=
  A.weight.val f * x (A.weight.lead f)

/-- A *list* (README 2.4): a finite nonempty set of nonzero homogeneous elements of `A`. -/
def IsList (b : Finset K) : Prop :=
  b.Nonempty ∧ ∀ f ∈ b, f ∈ A.A ∧ f ≠ 0 ∧ A.weight.IsHomogeneous f

end MarkedAlgebra

/-- **Domination** (README 1.3(c)). Let `k ⊆ K` be fields with `trdeg(K/k)` finite, and `R` a
local `k`-subalgebra of `K`. Some log valuation `x` of `K` with infinitesimal hyperreal values is
`≤ 0` on `R`, and every `f ∈ R` of value `0` is a unit of `R`. Infinitesimal means of positive
Archimedean class, as `Hyperreal.archimedeanClassMk_epsilon_pos` says of `Hyperreal.epsilon`. Route: a dominating valuation
subring, the Abhyankar inequality (LocalFieldsRamificationPartII §5.3) for finite rank, and
Mathlib's Hahn embedding followed by the powers of `Hyperreal.epsilon`. -/
theorem exists_dominating_valuation (k K : Type u) [Field k] [Field K] [Algebra k K]
    (hK : Algebra.trdeg k K < Cardinal.aleph0) (R : Subalgebra k K) [IsLocalRing R] :
    ∃ x : Valuation K ℝ*ᵐ⁰, (∀ f : K, f ≠ 0 → 0 < ArchimedeanClass.mk (WithZero.log (x f))) ∧
      (∀ f ∈ R, x f ≤ 1) ∧ ∀ f ∈ R, x f = 1 → f⁻¹ ∈ R := by
  sorry

end MarkedAlgebras

/-! ## Layer 2: Cartier frames, valuation families and ideal values -/

section CartierFrames

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- The map `(c_e) ↦ Σ_e c_e^p · x^e` over the exponents `e` with `0 ≤ e_i < p` (README 2.1); for a
p-basis `x` of `K` it is a bijection. -/
def pSum (p : ℕ) {r : ℕ} (x : Fin r → K) (c : (Fin r → Fin p) → K) : K :=
  ∑ e, c e ^ p * ∏ i, x i ^ (e i : ℕ)

/-- The *Cartier coefficients* `C_e(f)` of a p-basis `x` of `K` (README 2.1): the `p`-th root of the
coordinate of `f` at the `p`-monomial `x^e` in the basis of `K` over `K^p` that the `p`-monomials form,
so that `f = Σ_e C_e(f)^p · x^e`. -/
def cartierCoeff (p : ℕ) [Fact p.Prime] [ExpChar K p] {r : ℕ} {x : Fin r → K}
    (hx : TauCeti.IsPBasis p x) (f : K) (e : Fin r → Fin p) : K :=
  (frobenius K p).rangeRestrictFieldEquiv.symm (hx.fintypeBasis.repr f e)

variable (k) in
/-- A *Cartier frame* of `A` (README 2.1): `x_1, …, x_n ∈ A` forming a p-basis of `K`, with
`n = trdeg(K/k)`, and a nonzero denominator `d ∈ A` with `d·C_e(f) ∈ A` for every `f ∈ A` and
every `e`. -/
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

/-- The frame is *orthogonal* for a log valuation `g` (README 2.1):
`g(c_e^p·x^e) ≤ g(Σ_e′ c_e′^p·x^e′)` for every family `(c_e)` and every `e`. -/
def IsOrthogonal (F : CartierFrame k A p) {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (g : Valuation K Γ₀) : Prop :=
  ∀ (c : (Fin F.r → Fin p) → K) (e : Fin F.r → Fin p),
    g (c e ^ p * ∏ i, F.x i ^ (e i : ℕ)) ≤ g (pSum p F.x c)

/-- A pair `(m, g)` is *adapted* to the frame (README 2.1): the frame is orthogonal for `g`, and
`m(d) = g(d)` at the denominator. -/
def IsAdapted (F : CartierFrame k A p) (m : K → ℝ*ᵐ⁰) (g : Valuation K ℝ*ᵐ⁰) : Prop :=
  F.IsOrthogonal g ∧ m F.d = g F.d

end CartierFrame

end CartierFrames

/-- The *tropical bound pairs* on `Y ⊆ X` (README 2.2), for parameters `P` and entries `E`: the
least relation on pairs of functions `X → Γ` containing `(0, 0)`, `(q, q)` for `q ∈ P` and the
entries, closed under sums, maxima, multiplication by nonnegative rationals, negation of
coincident pairs, and weakening on `Y`. A function `f` has a *common-maximum formula* when
`(f, f)` is a tropical bound pair. -/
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

section ValuationFamilies

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *valuation family* over a marked algebra (README 2.3): to each centred `x` a log valuation
`g(x)` of `K` with hyperreal values, trivial on `k`, with `tilt_x ≤ g(x) ≤ W` on `A`, `g(x) = W` on
`A` at depth `0`, and `g(x)(f) − W(f) ≤ −depth(x)` for every mark `f`. -/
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

/-- The *entries* (README 2.3): the pairs `(x ↦ tilt_x(h), x ↦ g(x)(h))` for nonzero `h ∈ A`. -/
def entries : Set ((A.Centred → Hyperreal) × (A.Centred → Hyperreal)) :=
  {e | ∃ h ∈ A.A, h ≠ 0 ∧
    e = (fun x ↦ WithZero.log (A.tilt x.1 h), fun x ↦ WithZero.log (g.g x h))}

/-- Clause (i) of a finite cover (README 2.3): for every nonzero `f ∈ A`, the function
`x ↦ g(x)(f)` on the centred valuations has a common-maximum formula with the parameters of
README 1.3 and the entries above. -/
def HasCommonMaxFormulas : Prop :=
  ∀ f ∈ A.A, f ≠ 0 → TropicalBound Set.univ A.parameters g.entries
    (fun x ↦ WithZero.log (g.g x f)) (fun x ↦ WithZero.log (g.g x f))

/-- A *finite cover* (README 2.3): common-maximum formulas, and finitely many Cartier frames of
`A` among which, for every centred `x`, one is adapted to `(tilt_x, g(x))`. -/
def HasFiniteCover (p : ℕ) [Fact p.Prime] [ExpChar K p] : Prop :=
  g.HasCommonMaxFormulas ∧ ∃ (ι : Type) (_ : Finite ι) (F : ι → CartierFrame k A.A p),
    ∀ x : A.Centred, ∃ i, (F i).IsAdapted (A.tilt x.1) (g.g x)

/-- A list `b` *has a shared maximum* (README 2.4): `max_(f ∈ b) r_x(f) = b(x)` for every centred
`x`, with `r_x(f) = g(x)(f) − W(f)`, read multiplicatively. -/
def HasSharedMaximum (b : Finset K) : Prop :=
  ∀ x : A.Centred, b.sup (fun f ↦ g.g x f / A.weight.val f) = b.sup (fun f ↦ x.1 f)

/-- The family *has ideal values* (README 2.4): for every nonzero `f ∈ A` there are `N ≥ 1` and
lists `b`, `b′` with shared maxima such that `N·r_x(f) = b(x) − b′(x)` for every centred `x`, read
multiplicatively. -/
def HasIdealValues : Prop :=
  ∀ f ∈ A.A, f ≠ 0 → ∃ N : ℕ, 1 ≤ N ∧ ∃ b b' : Finset K, A.IsList b ∧ A.IsList b' ∧
    g.HasSharedMaximum b ∧ g.HasSharedMaximum b' ∧ ∀ x : A.Centred,
      (g.g x f / A.weight.val f) ^ N * b'.sup (fun h ↦ x.1 h) = b.sup (fun h ↦ x.1 h)

/-- **Common-maximum formulas give ideal values** (README 2.4(b)). If every function
`x ↦ g(x)(f)`, `f ∈ A` nonzero, has a common-maximum formula with the parameters and entries of
README 2.3(i), the family has ideal values. -/
theorem hasIdealValues_of_hasCommonMaxFormulas (h : g.HasCommonMaxFormulas) :
    g.HasIdealValues := by
  sorry

end ValuationFamily

end ValuationFamilies

/-! ## Layer 3: Cartier expansions of bounded value -/

section Expansions

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *generating space* of `A` (README 3.1): a finite-dimensional `k`-subspace `V ⊆ A` containing
`1` that generates `A`. -/
def IsGeneratingSpace (A : Subalgebra k K) (V : Submodule k K) : Prop :=
  FiniteDimensional k V ∧ V ≤ Subalgebra.toSubmodule A ∧ (1 : K) ∈ V ∧
    Algebra.adjoin k (V : Set K) = A

/-- **Monomial expansions of bounded value** (README 3.3). Let `k` be perfect of characteristic
`p`, `A ⊆ K` with fraction field `K`, `(x, d)` a Cartier frame of `A` and `V` a generating space.
There is a finite set `Y` of nonzero elements of `A` such that for every `N` some finite set of
monomials `(y/d³)^q·∏ x_i^(e_i)`, `y ∈ Y`, `p ∣ q ≤ p(N + 1)`, `e_i < q`, spans every `f ∈ Vᴺ` by
monomials `m` with `h(m) ≤ h(f)`, for every linearly ordered abelian group of values and every log
valuation `h` trivial on `k` for which the frame is orthogonal. `Y` and the monomials are chosen
before the value group; the form with the value group fixed first (README 3.3) follows by
specialisation. -/
theorem CartierFrame.exists_monomial_expansion (p : ℕ) [Fact p.Prime] [CharP K p]
    [PerfectField k] {A : Subalgebra k K} [IsFractionRing A K] (F : CartierFrame k A p)
    {V : Submodule k K} (hV : IsGeneratingSpace A V) :
    ∃ Y : Finset K, (∀ y ∈ Y, y ∈ A ∧ y ≠ 0) ∧ ∀ N : ℕ, ∃ mon : Finset K,
      (∀ m ∈ mon, ∃ y ∈ Y, ∃ q : ℕ, p ∣ q ∧ q ≤ p * (N + 1) ∧ ∃ e : Fin F.r → ℕ,
        (∀ i, e i < q) ∧ m = (y / F.d ^ 3) ^ q * ∏ i, F.x i ^ e i) ∧
      ∀ (Γ₀ : Type w) [LinearOrderedCommGroupWithZero Γ₀] (h : Valuation K Γ₀),
        (∀ c : k, c ≠ 0 → h (algebraMap k K c) = 1) → F.IsOrthogonal h →
        ∀ f ∈ V ^ N, f ∈ Submodule.span k {m | m ∈ mon ∧ h m ≤ h f} := by
  sorry

end Expansions

/-! ## Layer 4: Frames of characters -/

/-- A *frame* (README 4.1) over points `X`, indices `J`, axes `T` and values in `Γ`: an integer
character `deg_j ∈ ℤ^T` for each index and radii `ρ(x) ∈ Γ^T` for each point. -/
structure Frame (X J T Γ : Type*) where
  /-- The characters. -/
  deg : J → T → ℤ
  /-- The radii. -/
  radius : X → T → Γ

namespace Frame

variable {X J T T' Γ : Type*}

/-- The weight `w(x, j) = ⟨deg_j, ρ(x)⟩` (README 4.1). -/
def weight [Fintype T] [AddCommGroup Γ] (F : Frame X J T Γ) (x : X) (j : J) : Γ :=
  ∑ t, F.deg j t • F.radius x t

/-- The character of an index of `J ⊔ T` (README 4.1): `deg_j` for `j ∈ J`, and `e_t` for an
axis `t`. -/
def char [DecidableEq T] (F : Frame X J T Γ) : J ⊕ T → T → ℤ
  | .inl j => F.deg j
  | .inr t => Pi.single t 1

/-- An index of `J ⊔ T` is *active* at `x` (README 4.1) when its value equals its weight; an axis
has value `0` and weight `ρ(x)_t`. -/
def IsActive [Fintype T] [AddCommGroup Γ] (F : Frame X J T Γ) (v : X → J → Γ) (x : X) :
    J ⊕ T → Prop
  | .inl j => v x j = F.weight x j
  | .inr t => F.radius x t = 0

/-- The frame *has bounds* (README 4.1): `ρ ≥ 0` and every value is at most its weight. -/
def HasBounds [Fintype T] [AddCommGroup Γ] [LE Γ] (F : Frame X J T Γ) (v : X → J → Γ) : Prop :=
  (∀ x t, 0 ≤ F.radius x t) ∧ ∀ x j, v x j ≤ F.weight x j

/-- The frame is *anchored* (README 4.1): for some integer `m > 0`, every point and axis have an
active index of character `−m·e_t`. -/
def IsAnchored [Fintype T] [DecidableEq T] [AddCommGroup Γ] (F : Frame X J T Γ)
    (v : X → J → Γ) : Prop :=
  ∃ m : ℕ, 0 < m ∧ ∀ x t, ∃ j, F.IsActive v x (.inl j) ∧ F.deg j = -((m : ℤ) • Pi.single t 1)

/-- `F′` *refines* `F` (README 4.2): weights of `J` do not grow, zero radii stay zero, and equal,
zero and nonpositive characters stay so. -/
def Refines [Fintype T] [Fintype T'] [AddCommGroup Γ] [LE Γ] (F' : Frame X J T' Γ)
    (F : Frame X J T Γ) : Prop :=
  (∀ x j, F'.weight x j ≤ F.weight x j) ∧ (∀ x, F.radius x = 0 → F'.radius x = 0) ∧
    (∀ i j, F.deg i = F.deg j → F'.deg i = F'.deg j) ∧ (∀ j, F.deg j = 0 → F'.deg j = 0) ∧
    ∀ j, F.deg j ≤ 0 → F'.deg j ≤ 0

/-- A comparison `d ∈ ℤ^J` is *admissible* at `x` (README 4.2) when, for some `j`,
`d_i ≤ (e_j)_i` at every index of `J` inactive at `x`. -/
def IsAdmissible [Fintype T] [DecidableEq J] [AddCommGroup Γ] (F : Frame X J T Γ)
    (v : X → J → Γ) (x : X) (d : J → ℤ) : Prop :=
  ∃ j : J, ∀ i, ¬ F.IsActive v x (.inl i) → d i ≤ (Pi.single j 1 : J → ℤ) i

/-- `F′` *refines the comparisons* of `D` over `F` (README 4.2): for every `x` and every `d ∈ D`
admissible at `x` for `F` with `⟨d, w(x)⟩ ≥ 0`, `(Σ_i d_i·deg′_i)_t ≥ 0` wherever
`ρ′(x)_t ≠ 0`. -/
def RefinesComparisons [Fintype J] [Fintype T] [Fintype T'] [DecidableEq J] [AddCommGroup Γ]
    [LinearOrder Γ] (F' : Frame X J T' Γ) (F : Frame X J T Γ) (v : X → J → Γ)
    (D : Set (J → ℤ)) : Prop :=
  ∀ x, ∀ d ∈ D, F.IsAdmissible v x d → 0 ≤ ∑ j, d j • F.weight x j →
    ∀ t, F'.radius x t ≠ 0 → 0 ≤ ∑ j, d j * F'.deg j t

/-- An *ample monomial of degree `θ`* at `x` (README 4.5): a pivot `π ≥ 0` supported on the
active set, of character `θ`, and lifts `λ_t` supported on the active set, of character `e_t`, with
`π + e_i − Σ_t (char_i)_t·λ_t ≥ 0` for every index `i`. -/
def IsAmpleMonomial [Fintype J] [Fintype T] [DecidableEq J] [DecidableEq T] [AddCommGroup Γ]
    (F : Frame X J T Γ) (v : X → J → Γ) (x : X) (θ : T → ℤ) (π : J ⊕ T → ℤ)
    (lift : T → J ⊕ T → ℤ) : Prop :=
  0 ≤ π ∧ (∀ i, ¬ F.IsActive v x i → π i = 0) ∧ ∑ i, π i • F.char i = θ ∧
    (∀ t, (∀ i, ¬ F.IsActive v x i → lift t i = 0) ∧
      ∑ i, lift t i • F.char i = Pi.single t 1) ∧
    ∀ i, 0 ≤ π + Pi.single i 1 - ∑ t, F.char i t • lift t

/-- `θ` is an *ample degree* (README 4.5): all its entries are negative and every point has an
ample monomial of degree `θ`. -/
def IsAmpleDegree [Fintype J] [Fintype T] [DecidableEq J] [DecidableEq T] [AddCommGroup Γ]
    (F : Frame X J T Γ) (v : X → J → Γ) (θ : T → ℤ) : Prop :=
  (∀ t, θ t < 0) ∧ ∀ x, ∃ π lift, F.IsAmpleMonomial v x θ π lift

/-- The frame *has an ample degree* (README 4.5). -/
def HasAmpleDegree [Fintype J] [Fintype T] [DecidableEq J] [DecidableEq T] [AddCommGroup Γ]
    (F : Frame X J T Γ) (v : X → J → Γ) : Prop :=
  ∃ θ : T → ℤ, F.IsAmpleDegree v θ

/-- **The ample refinement** (README 4.7). Over any set of points `X`, with values in a linearly
ordered `ℚ`-vector space `Γ`, let `F₀` be a frame with finitely many axes that has bounds and is
anchored, and `D ⊆ ℤ^J` finite. Some frame `F` has bounds, refines `F₀`, refines the comparisons
of `D` over `F₀`, and has an ample degree. -/
theorem exists_ample_refinement {T : Type w} [Fintype J] [DecidableEq J] [Fintype T]
    [DecidableEq T] [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Module ℚ Γ]
    (F₀ : Frame X J T Γ) (v : X → J → Γ) (hb : F₀.HasBounds v) (ha : F₀.IsAnchored v)
    (D : Finset (J → ℤ)) :
    ∃ (T' : Type w) (_ : Fintype T') (_ : DecidableEq T') (F : Frame X J T' Γ),
      F.HasBounds v ∧ F.Refines F₀ ∧ F.RefinesComparisons F₀ v D ∧ F.HasAmpleDegree v := by
  sorry

end Frame

/-! ## Layer 5: Presentations of a marked algebra -/

section Presentations

variable {k K : Type u} [Field k] [Field K] [Algebra k K]

/-- A *presentation* of a marked algebra (README 5.1): a finite family `(z_j)` of nonzero
homogeneous elements of `A`, with subsets `base` and `mark` of the indices whose images are the
generators and the marks. -/
structure Presentation (A : MarkedAlgebra k K) where
  /-- The indices. -/
  J : Type u
  /-- The indices are finite. -/
  [fintype : Fintype J]
  /-- Equality of indices is decidable. -/
  [decEq : DecidableEq J]
  /-- The coordinates. -/
  z : J → K
  /-- The coordinates lie in `A`. -/
  z_mem : ∀ j, z j ∈ A.A
  /-- The coordinates are nonzero. -/
  z_ne_zero : ∀ j, z j ≠ 0
  /-- The coordinates are homogeneous. -/
  z_homogeneous : ∀ j, A.weight.IsHomogeneous (z j)
  /-- The indices of the generators. -/
  base : Set J
  /-- The indices of the marks. -/
  mark : Set J
  /-- The base coordinates are the generators. -/
  image_base : z '' base = A.G
  /-- The mark coordinates are the marks. -/
  image_mark : z '' mark = A.M

attribute [instance] Presentation.fintype Presentation.decEq

namespace Presentation

variable {A : MarkedAlgebra k K} (P : Presentation A)

/-- The values `v(x, j) = x(z_j)` of a presentation (README 5.1). -/
def value (x : A.Centred) (j : P.J) : Hyperreal :=
  WithZero.log (x.1 (P.z j))

/-- The Laurent monomial `z^a = ∏ z_j^(a_j)`, `a ∈ ℤ^J` (README 5.1). -/
def monomial (a : P.J → ℤ) : K :=
  ∏ j, P.z j ^ a j

/-- A frame of the presentation is *compatible* (README 5.1): it has bounds, base characters
vanish, all marks share one character `β ≤ 0`, some mark is active at every `x`, and the radii
vanish at depth `0`. -/
def IsCompatible {T : Type*} [Fintype T] (F : Frame A.Centred P.J T Hyperreal) : Prop :=
  F.HasBounds P.value ∧ (∀ j ∈ P.base, F.deg j = 0) ∧
    (∃ β : T → ℤ, β ≤ 0 ∧ ∀ j ∈ P.mark, F.deg j = β) ∧
    (∀ x, ∃ j ∈ P.mark, F.IsActive P.value x (.inl j)) ∧
    ∀ x : A.Centred, A.depth x.1 = 0 → F.radius x = 0

/-- A *Cartier expansion* at `x` under a condition `C` on `(j, a)` (README 5.2): a set `Y` of at
most `trdeg(K/k)` indices such that every `z_j` is a `k`-combination of Laurent monomials `z^a` with
`a_i ≥ 0` at the indices inactive at `x`, `p ∣ a_i` for `i ∉ Y`, and `C j a`. -/
def HasCartierExpansion (p : ℕ) {T : Type*} [Fintype T] (F : Frame A.Centred P.J T Hyperreal)
    (x : A.Centred) (C : P.J → (P.J → ℤ) → Prop) : Prop :=
  ∃ Y : Finset P.J, (Y.card : Cardinal) ≤ Algebra.trdeg k K ∧ ∀ j, P.z j ∈ Submodule.span k
    {m | ∃ a : P.J → ℤ, (∀ i, ¬ F.IsActive P.value x (.inl i) → 0 ≤ a i) ∧
      (∀ i ∉ Y, (p : ℤ) ∣ a i) ∧ C j a ∧ m = P.monomial a}

/-- *Scalar bounds* (README 5.2): for some finite `D ⊆ ℤ^J`, every `x` has a Cartier expansion
under `a ∈ D` and `⟨a, w(x)⟩ ≤ w(x, j)`. -/
def HasScalarBounds (p : ℕ) {T : Type*} [Fintype T] (F : Frame A.Centred P.J T Hyperreal) :
    Prop :=
  ∃ D : Finset (P.J → ℤ), ∀ x, P.HasCartierExpansion p F x
    (fun j a ↦ a ∈ D ∧ ∑ i, a i • F.weight x i ≤ F.weight x j)

/-- *Vector bounds* (README 5.2): every `x` has a Cartier expansion under
`(Σ_i a_i·deg_i)_t ≤ (deg_j)_t` for every axis `t` with `ρ(x)_t ≠ 0`. -/
def HasVectorBounds (p : ℕ) {T : Type*} [Fintype T] (F : Frame A.Centred P.J T Hyperreal) :
    Prop :=
  ∀ x, P.HasCartierExpansion p F x
    (fun j a ↦ ∀ t, F.radius x t ≠ 0 → ∑ i, a i * F.deg i t ≤ F.deg j t)

/-- The presentation *admits an anchored frame* (README 5.2): some compatible anchored frame has
scalar bounds. -/
def AdmitsAnchoredFrame (p : ℕ) : Prop :=
  ∃ (T : Type u) (_ : Fintype T) (_ : DecidableEq T) (F : Frame A.Centred P.J T Hyperreal),
    P.IsCompatible F ∧ F.IsAnchored P.value ∧ P.HasScalarBounds p F

end Presentation

/-- **The anchored presentation** (README 5.4). Let `k` be perfect of characteristic `p`. If a
valuation family over a marked algebra has a finite cover, some presentation admits an anchored
frame. -/
theorem ValuationFamily.exists_presentation_admitsAnchoredFrame (p : ℕ) [Fact p.Prime]
    [CharP K p] [PerfectField k] {A : MarkedAlgebra k K} (g : ValuationFamily A)
    (hg : g.HasFiniteCover p) : ∃ P : Presentation A, P.AdmitsAnchoredFrame p := by
  sorry

namespace Presentation

variable {A : MarkedAlgebra k K} (P : Presentation A)

/-- **The ample presentation** (README 5.5). If a presentation admits an anchored frame, the same
presentation has a compatible frame with an ample degree and vector bounds. -/
theorem exists_ample_of_admitsAnchoredFrame (p : ℕ) (h : P.AdmitsAnchoredFrame p) :
    ∃ (T : Type u) (_ : Fintype T) (_ : DecidableEq T) (F : Frame A.Centred P.J T Hyperreal)
      (θ : T → ℤ), P.IsCompatible F ∧ F.IsAmpleDegree P.value θ ∧ P.HasVectorBounds p F := by
  sorry

/-! ## Layer 6: The centre -/

/-- The generating monomials of the *centre* of an ample presentation (README, Layer 6): the
monomials `z^a`, `a ∈ ℕ^(J ⊔ T)` of character `θ`, the axes having coordinate `1`. The centre is
their `A`-span. -/
def centre {T : Type*} [Fintype T] [DecidableEq T] (F : Frame A.Centred P.J T Hyperreal)
    (θ : T → ℤ) : Set K :=
  {y | ∃ a : P.J ⊕ T → ℕ, ∑ i, (a i : ℤ) • F.char i = θ ∧ y = ∏ j, P.z j ^ a (.inl j)}

/-! ## Layer 7: Regularity and the resolving centre -/

/-- **The resolving centre of an ample presentation** (README 7.3). Let `k` be perfect of
characteristic `p`. For a presentation with a compatible frame of ample degree `θ` and vector
bounds, some finite set `S` of homogeneous elements of `A` spans the centre over `A`; the centre is
nonzero and resolves the boundary over `A`. -/
theorem resolves_centre (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField k] {T : Type u}
    [Fintype T] [DecidableEq T] (F : Frame A.Centred P.J T Hyperreal) (θ : T → ℤ)
    (hF : P.IsCompatible F) (hθ : F.IsAmpleDegree P.value θ) (hv : P.HasVectorBounds p F) :
    ∃ S : Finset K, (∀ s ∈ S, s ∈ A.A ∧ A.weight.IsHomogeneous s) ∧
      Submodule.span A.A (S : Set K) = Submodule.span A.A (P.centre F θ) ∧
      Submodule.span A.A (S : Set K) ≠ ⊥ ∧ Resolves A.A (S : Set K) (A.M : Set K) := by
  sorry

end Presentation

/-- **Resolving centres from a finite cover** (README 7.4), the second named input of
ResolutionInPositiveCharacteristicPartII. Let `k` be a perfect field of prime characteristic `p`
and `K` essentially of finite type over `k`. If some valuation family over a marked algebra has a
finite cover, the marked algebra has a resolving centre: for some finite set `S` of homogeneous
elements of `A`, `A·span(S) ≠ 0` resolves the boundary `A·span(M)` over `A`. -/
theorem hasResolvingCenter_of_hasFiniteCover (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField k]
    [Algebra.EssFiniteType k K] (A : MarkedAlgebra k K) (g : ValuationFamily A)
    (hg : g.HasFiniteCover p) : A.HasResolvingCenter := by
  sorry

end Presentations

end TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV
