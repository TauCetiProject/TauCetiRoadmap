module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.RingTheory.PowerSeries.Derivative
public import TauCeti.AlgebraicGeometry.AbelianScheme.Basic
public import TauCeti.AlgebraicGeometry.Morphisms.Projective
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic

/-!
# Function-field leading terms, part IV: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

The headline theorems of the roadmap are:

* the incomplete Euler product (README 2.3 (c), (d)): for an abelian scheme `A` over a window `U` of
  a smooth projective geometrically connected curve over a finite field and an L-fraction `L` of
  `A`, the product over the closed points `v` of `U` of `P_v(z^(deg v))⁻¹`, `P_v` the reverse
  Frobenius polynomial of the fibre, converges unconditionally to `L(z)` near `z = 0`; stated below
  in the unconditional form 2.3 (d) as `incomplete_euler_product`;
* the rational continuation in `q^(1−s)` and the leading term of every continuation (README 2.5 (b),
  (c), in the general form 2.5 (d)), stated below as `continuation_of_germ` and `leading_of_germ`;
* positivity of a lead with bounded ghost components after a positive factor is removed (README
  2.4 (e)), stated below as `lead_pos_of_bounded_ghost_add`;
* the two main terms of the point counts of a smooth projective geometrically connected variety over
  a finite field (README 3.8 (c)), stated below as `two_main_terms`;
* the sign over the torus (README 3.9 (b), (c)): every lead `(r, a)` of an L-fraction of an abelian
  scheme over `𝕋_p = Spec 𝔽_p[T, T⁻¹]` has `a > 0`; stated below, given the resolution statement
  (R₀) over `𝔽_p`, as `sign_on_torus`;
* the formula from one finite primary part of `Ш` (README 4.10, 4.11, 5.15) and the comparison with
  the statement of DivisorClassesOnSurfacesOverFiniteFields (README 5.12).

The Frobenius polynomial of a fibre of an abelian scheme at a point with values in a finite field is
the polynomial fitted to the point counts of the fibre (NeronModelsAndHeightsPartII §1.1 (a)),
unique by NeronModelsAndHeightsPartII §1.6, and its trace is minus its subleading coefficient. A
roadmap's Lean file imports no other roadmap's, so `pointOver` and `IsFittedToCounts` restate the
definitions of NeronModelsAndHeightsPartII with its bodies (over a commutative ring `k`, which for
the fields where they are used is the same predicate and lets a residue field of a scheme keep its
own ring structure), and `IsHProjective` and `ResolutionByProjectiveModifications` restate those of
ResolutionInPositiveCharacteristic (H-projective morphisms, and the statement (R₀)_k of its §8.1).
Abelian schemes are Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` with an H-projective
structure morphism. The two statements that use these definitions are made in universe `0`, where
the fields `GaloisField p n` of the trace sums lie.

Not statable at the pins, and not stated here:

* README 4.10, 4.11 and 5.15 conclude `Claim(A)` (README 1.1 (j)) for abelian varieties over the
  function field of a curve over a finite field, and three of its fields are about the local
  polynomials of `A` at every place: the characteristic polynomials of geometric Frobenius on the
  inertia invariants of `H¹(A_K̄, ℚ_ℓ)` at the completions. The pins have abelian schemes and Néron
  models (`TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.AlgebraicGeometry.Neron.NeronModel`)
  and étale cohomology with finite coefficients, but Mathlib's
  `AlgebraicGeometry.Scheme.EllAdicCohomology` is an additive group with no pullback and no
  `ℚ_ℓ`-structure, so there is no `ℓ`-adic cohomology with a Galois action and no local polynomial
  (NeronModelsAndHeightsPartII leaves its local factors theorem unstated for the same reason).
* README 5.12 needs, besides `Claim(A)`, the statement file's packages, restriction data and volume
  data, and Godement cohomology on the small étale site; the pins have Godement resolutions on
  topological spaces only.
-/

@[expose] public section

namespace TauCetiRoadmap.FunctionFieldLeadingTermsPartIV

open Polynomial Filter Topology AlgebraicGeometry CategoryTheory Limits

universe u

/-! ## Conventions: fractions, ghost components and leads -/

/-- The ghost components of the pair `(num, den)` over a field `K` (README Conventions, the ghost
components of FunctionFieldLeadingTerms §1.1 (a)): `ghost num den n` is the coefficient of `X^n` in
`X·S′·S⁻¹` for the power series `S = num·den⁻¹`. For `(1, 1 − aX)` it is `a^n` for `n ≥ 1` and `0`
for `n = 0`. -/
noncomputable def ghost {K : Type*} [Field K] (num den : K[X]) (n : ℕ) : K :=
  let S : PowerSeries K := (num : PowerSeries K) * (den : PowerSeries K)⁻¹
  PowerSeries.coeff n (PowerSeries.X * PowerSeries.derivative (R := K) S * S⁻¹)

/-- `(r, a)` is a lead of the pair `(num, den)` over a field `K` (README Conventions, the lead of
FunctionFieldLeadingTerms §1.3 (a)): `num = (1 − X)^m·P` and `den = (1 − X)^n·Q` with
`P(1) ≠ 0 ≠ Q(1)`, `r = m − n` and `a = P(1)/Q(1)`; the order at `X = 1` and the leading coefficient
in powers of `1 − X`. -/
def IsLead {K : Type*} [Field K] (num den : K[X]) (r : ℤ) (a : K) : Prop :=
  ∃ (m n : ℕ) (P Q : K[X]), num = (1 - X) ^ m * P ∧ den = (1 - X) ^ n * Q ∧
    P.eval 1 ≠ 0 ∧ Q.eval 1 ≠ 0 ∧ r = (m : ℤ) - n ∧ a = P.eval 1 / Q.eval 1

/-! ## Conventions: fitted polynomials, H-projective morphisms, (R₀) and the torus -/

/-- For a ring map `i : k → R`, the scheme `Spec R` as a `k`-scheme through `Spec i`
(NeronModelsAndHeightsPartII §1.1 (a)): the points of a `k`-scheme `G` over `i` are the morphisms
`pointOver i ⟶ G`. -/
noncomputable abbrev pointOver {k R : Type u} [CommRing k] [CommRing R] (i : k →+* R) :
    Over (Spec (.of k)) :=
  Over.mk (Spec.map (CommRingCat.ofHom i))

/-- `P ∈ ℚ[X]` is *fitted to the counts* of a scheme `G` over a finite field `k` all of whose
relative dimensions are `d` (NeronModelsAndHeightsPartII §1.1 (a)): `P` is monic, `P(0) ≠ 0`, every
complex root `α` has `|α|² ≤ 1/#k`, and for every finite field `k′` with a ring map `i : k → k′` and
every `n` with `#k′ = (#k)ⁿ`, the product of `1 − αⁿ` over the complex roots with multiplicity is
`#G(k′)/(#k′)^d`. For a good commutative group the fitted polynomial exists and is unique
(NeronModelsAndHeightsPartII §1.6): it is the Frobenius polynomial, and its trace is `-P.nextCoeff`.
For an elliptic curve with `#E(k) = q + 1 − a` it is `X² − (a/q)X + 1/q`. -/
def IsFittedToCounts (k : Type u) [CommRing k] (G : Over (Spec (.of k))) (d : ℕ) (P : ℚ[X]) :
    Prop :=
  P.Monic ∧ P.coeff 0 ≠ 0 ∧ (∀ α ∈ P.aroots ℂ, ‖α‖ ^ 2 ≤ (Nat.card k : ℝ)⁻¹) ∧
    ∀ (k' : Type u) [Field k'] [Finite k'] (i : k →+* k') (n : ℕ), Nat.card k' = Nat.card k ^ n →
      ((P.aroots ℂ).map fun α ↦ 1 - α ^ n).prod =
        (Nat.card (pointOver i ⟶ G) : ℂ) / (Nat.card k' : ℂ) ^ d

section Projectivity

attribute [local instance] MvPolynomial.gradedAlgebra

/-- `f : X ⟶ S` is *H-projective* when, for some `n`, it factors as a closed immersion into
`ℙⁿ_S = S × Proj ℤ[x₀, …, xₙ]` followed by the projection (README Conventions, Groups; the body of
ResolutionInPositiveCharacteristic, Layer 8). -/
def IsHProjective {X Y : Scheme.{u}} (f : X ⟶ Y) : Prop :=
  ∃ (n : ℕ) (i : X ⟶ Y ⨯ Proj (MvPolynomial.homogeneousSubmodule (Fin (n + 1)) (ULift.{u} ℤ))),
    IsClosedImmersion i ∧ i ≫ prod.fst = f

end Projectivity

/-- The statement `(R₀)_k`, resolution by projective modifications (README 3.9, the statement of
ResolutionInPositiveCharacteristic §8.1 with its body): every integral scheme `X` projective over
`k` with a nonempty open `U` smooth over `k` has an integral scheme `Y` smooth over `k` and an
H-projective dominant `f : Y ⟶ X` that is an isomorphism over `U`. -/
def ResolutionByProjectiveModifications (k : Type u) [Field k] : Prop :=
  ∀ (X : Scheme.{u}) [IsIntegral X] [X.Over (Spec (.of k))] [X.IsProjectiveOver k]
    (U : X.Opens), (U : Set X).Nonempty → Smooth (U.ι ≫ X ↘ Spec (.of k)) →
    ∃ (Y : Scheme.{u}) (_ : IsIntegral Y) (f : Y ⟶ X),
      Smooth (f ≫ X ↘ Spec (.of k)) ∧ IsHProjective f ∧ IsDominant f ∧ IsIso (f ∣_ U)

/-- The torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]` (README Conventions, NeronModelsAndHeights §1.1). -/
noncomputable abbrev torus (p : ℕ) : Scheme.{0} :=
  Spec (.of (LaurentPolynomial (ZMod p)))

/-! ## Layer 1: The internal statement -/

/-- The value of `P ∈ ℚ[X]` at the shift `s` for `q` (README 1.1 (a)): `P(q^(1−s))`, with
`q^(1−s) = exp((1 − s)·log q)` and the real logarithm. -/
noncomputable def shiftValue (q : ℝ) (P : ℚ[X]) (s : ℂ) : ℂ :=
  aeval (Complex.exp ((1 - s) * Real.log q)) P

/-- The quotient `L(s) = num(q^(1−s))/den(q^(1−s))` of README 1.1 (a), read as `0` where the
denominator vanishes. -/
noncomputable def lValue (q : ℝ) (num den : ℚ[X]) (s : ℂ) : ℂ :=
  shiftValue q num s / shiftValue q den s

/-- `Continuation(P, num, den)` (README 1.1 (b), the predicate of
DivisorClassesOnSurfacesOverFiniteFields §10.4 with `q` and the `q_v` as parameters): `den ≠ 0`, and
on a right half-plane no factor `P_v(q_v^(1−s))` and no `den(q^(1−s))` vanishes, `L(s) ≠ 0`, and the
product of the `P_v(q_v^(1−s))⁻¹` over `V` converges unconditionally to `L(s)`. -/
def Continuation {V : Type*} (q : ℝ) (qv : V → ℝ) (P : V → ℚ[X]) (num den : ℚ[X]) : Prop :=
  den ≠ 0 ∧ ∃ c : ℝ, ∀ s : ℂ, c < s.re →
    (∀ v, shiftValue (qv v) (P v) s ≠ 0) ∧ shiftValue q den s ≠ 0 ∧ lValue q num den s ≠ 0 ∧
      HasProd (fun v => (shiftValue (qv v) (P v) s)⁻¹) (lValue q num den s)

/-- `Leading(L, r, a)` (README 1.1 (c)): `a ≠ 0` and `L(s)/(s − 1)^r → a` as `s → 1`, `s ≠ 1`. -/
def Leading (L : ℂ → ℂ) (r : ℕ) (a : ℂ) : Prop :=
  a ≠ 0 ∧ Tendsto (fun s => L s / (s - 1) ^ r) (𝓝[≠] 1) (𝓝 a)

/-! ## Layer 2: Euler products and rational continuation -/

/-- `Germ(P, F)` (README 2.5): for `z ∈ ℂ` near `0`, the product over `V` of `P_v(z^(deg v))⁻¹`
converges unconditionally to `F(z) = num(z)/den(z)`. -/
def Germ {V : Type*} (deg : V → ℕ) (P : V → ℚ[X]) (num den : ℚ[X]) : Prop :=
  ∀ᶠ z in 𝓝 (0 : ℂ), HasProd (fun v => (aeval (z ^ deg v) (P v))⁻¹) (aeval z num / aeval z den)

/-- The incomplete Euler product (README 2.3 (d)): let `X` be a smooth projective geometrically
connected curve over a finite field `k` of characteristic `p`, `j : U ⟶ X` a window (an open
immersion of a nonempty scheme), and `A` an abelian scheme over `U` (Tau Ceti's, with an
H-projective structure morphism) of relative dimension `d`. Let `P_v` be the Frobenius polynomial of
the fibre of `A` at the point `x_v : Spec κ(v) ⟶ U` of each closed point `v` of `U`, and `Q n x`
that of the fibre at each `x : Spec 𝔽_(p^n) ⟶ U` (each the polynomial fitted to the counts of the
fibre), and let `L = (num, den)` be an L-fraction of `A`: for `n > 0`, `gh_n(L)` is the sum over all
such `x` of the traces `-(Q n x).nextCoeff`. Then for `z ∈ ℂ` near `0` the product over the closed
points of `reverse(P_v)(z^(deg v))⁻¹`, `deg v = log_p #κ(v)`, converges unconditionally to
`num(z)/den(z)`. -/
theorem incomplete_euler_product {k : Type} [Field k] [Finite k] (p : ℕ) [Fact p.Prime]
    [CharP k p] {X : Scheme.{0}} (π : X ⟶ Spec (.of k)) [SmoothOfRelativeDimension 1 π]
    [TauCeti.AlgebraicGeometry.IsProjective π] [GeometricallyConnected π]
    {U : Scheme.{0}} (j : U ⟶ X) [IsOpenImmersion j] [Nonempty U]
    (A : TauCeti.AlgebraicGeometry.AbelianScheme U) (hA : IsHProjective A.toOver.hom) (d : ℕ)
    [SmoothOfRelativeDimension d A.toOver.hom]
    (P : closedPoints U → ℚ[X])
    (hP : ∀ v : closedPoints U, IsFittedToCounts (U.residueField v.1)
      ((Over.pullback (U.fromSpecResidueField v.1)).obj A.toOver) d (P v))
    (Q : ∀ n : ℕ, (Spec (.of (GaloisField p n)) ⟶ U) → ℚ[X])
    (hQ : ∀ (n : ℕ) (x : Spec (.of (GaloisField p n)) ⟶ U), 0 < n →
      IsFittedToCounts (GaloisField p n) ((Over.pullback x).obj A.toOver) d (Q n x))
    (num den : ℚ[X]) (hnum : num.coeff 0 = 1) (hden : den.coeff 0 = 1)
    (hL : ∀ n : ℕ, 0 < n → ghost num den n = ∑ᶠ x, -(Q n x).nextCoeff) :
    ∀ᶠ z in 𝓝 (0 : ℂ), HasProd
      (fun v : closedPoints U ↦
        (aeval (z ^ Nat.log p (Nat.card (U.residueField v.1))) (P v).reverse)⁻¹)
      (aeval z num / aeval z den) := by
  sorry

/-- Removal of a positive factor (README 2.4 (e)): if `(r, a)` is a lead of the fraction
`F = (num, den)` over `ℚ`, `G = (numG, denG)` is a fraction with `G(1) > 0`, and the sums
`gh_n(F) + gh_n(G)`, `n > 0`, are bounded by `C`, then `a > 0`. With `G = 1` this is README 2.4 (d)
over `ℚ`. -/
theorem lead_pos_of_bounded_ghost_add (num den numG denG : ℚ[X])
    (hnum : num.coeff 0 = 1) (hden : den.coeff 0 = 1)
    (hnumG : numG.coeff 0 = 1) (hdenG : denG.coeff 0 = 1)
    {r : ℤ} {a : ℚ} (hlead : IsLead num den r a)
    (hG : 0 < numG.eval 1 / denG.eval 1) (C : ℚ) (hC : 0 ≤ C)
    (hbound : ∀ n : ℕ, 0 < n → |ghost num den n + ghost numG denG n| ≤ C) :
    0 < a := by
  sorry

/-- The continuation of a germ (README 2.5 (d), clause (b)): for an integer `p > 1`, a set `V` with
degrees all positive and divisible by `e > 0`, and `q = p^e`, `q_v = p^(deg v)`: if the
product of the `P_v(z^(deg v))⁻¹` is the fraction `F = (num, den)` near `0`, then the contractions
`contract_e num` and `contract_e den` are a continuation. For the places of a base, with `p` its
characteristic and `e = deg B`, this is README 2.5 (b). -/
theorem continuation_of_germ {V : Type*} (p e : ℕ) (hp : 1 < p) (he : 0 < e)
    (deg : V → ℕ) (hdeg : ∀ v, 0 < deg v ∧ e ∣ deg v) (P : V → ℚ[X]) (num den : ℚ[X])
    (hnum : num.coeff 0 = 1) (hden : den.coeff 0 = 1) (hgerm : Germ deg P num den) :
    Continuation ((p : ℝ) ^ e) (fun v => (p : ℝ) ^ deg v) P (contract e num) (contract e den) := by
  sorry

/-- The leading term of every continuation (README 2.5 (d), clause (c)): in the setting of
`continuation_of_germ`, if `(r, a)` is a lead of the germ's fraction with `r ≥ 0`, then every
continuation `(N′, D′)` has `L′(s)/(s − 1)^r → a·(log p)^r` as `s → 1`, with `a·(log p)^r ≠ 0`. For
the places of a base this is README 2.5 (c). -/
theorem leading_of_germ {V : Type*} (p e : ℕ) (hp : 1 < p) (he : 0 < e)
    (deg : V → ℕ) (hdeg : ∀ v, 0 < deg v ∧ e ∣ deg v) (P : V → ℚ[X]) (num den : ℚ[X])
    (hnum : num.coeff 0 = 1) (hden : den.coeff 0 = 1) (hgerm : Germ deg P num den)
    (N' D' : ℚ[X]) (hcont : Continuation ((p : ℝ) ^ e) (fun v => (p : ℝ) ^ deg v) P N' D')
    (r : ℕ) (a : ℚ) (hlead : IsLead num den r a) :
    Leading (lValue ((p : ℝ) ^ e) N' D') r ((a : ℂ) * (Real.log p : ℂ) ^ r) := by
  sorry

/-! ## Layer 3: The sign over the torus -/

/-- The number of `k`-morphisms `Spec K → X` for a scheme `X` with a morphism `π : X → Spec k` and a
field extension `K` of `k` (README 3.8 (c), `#X(k_n)`); `0` if the set is infinite. -/
noncomputable def pointCount {k : Type u} [Field k] {X : Scheme.{u}}
    (π : X ⟶ Spec (CommRingCat.of k)) (K : Type u) [Field K] [Algebra k K] : ℕ :=
  Nat.card {x : Spec (CommRingCat.of K) ⟶ X //
    x ≫ π = Spec.map (CommRingCat.ofHom (algebraMap k K))}

/-- Two main terms (README 3.8 (c)): for a finite field `k` with `q` elements and `X` projective,
smooth of relative dimension `d + 1` and geometrically connected over `k` with a `k`-point, there
are a fraction `L = (num, den)` over `ℚ` with `L(1) > 0` and `C ≥ 0` such that for every finite
extension `K` of `k`, of degree `n`, `|#X(K)/q^(nd) − (q^n + gh_n(L))| ≤ C`. Its route is Weil's
theorems in the arithmetic normalisation (DeligneWeightsAndPurity §4.8) with the degree-one term of
the Picard variety (README 3.7). -/
theorem two_main_terms {k : Type u} [Field k] [Finite k] {X : Scheme.{u}}
    (π : X ⟶ Spec (CommRingCat.of k)) (d : ℕ) [TauCeti.AlgebraicGeometry.IsProjective π]
    [SmoothOfRelativeDimension (d + 1) π] [GeometricallyConnected π]
    (x : Spec (CommRingCat.of k) ⟶ X) (hx : x ≫ π = 𝟙 _) :
    ∃ num den : ℚ[X], num.coeff 0 = 1 ∧ den.coeff 0 = 1 ∧ 0 < num.eval 1 / den.eval 1 ∧
      ∃ C : ℝ, 0 ≤ C ∧ ∀ (K : Type u) [Field K] [Finite K] [Algebra k K],
        |(pointCount π K : ℝ) / (Nat.card k : ℝ) ^ (Module.finrank k K * d) -
          ((Nat.card k : ℝ) ^ Module.finrank k K +
            ((ghost num den (Module.finrank k K) : ℚ) : ℝ))| ≤ C := by
  sorry

/-- The sign over the torus (README 3.9 (b), in the form 3.9 (c)): for a prime `p` for which the
resolution statement (R₀) holds over `𝔽_p`, an abelian scheme `A` over `𝕋_p` (Tau Ceti's, with an
H-projective structure morphism) of relative dimension `d`, the Frobenius polynomials `Q n x` of its
fibres at the points `x : Spec 𝔽_(p^n) ⟶ 𝕋_p` (each the polynomial fitted to the counts of the
fibre), and an L-fraction `L = (num, den)` of `A` (for `n > 0`, `gh_n(L)` is the sum over these `x`
of the traces `-(Q n x).nextCoeff`), every lead `(r, a)` of `L` has `a > 0`. For `A = E × 𝕋_p` with
`E` an elliptic curve over `𝔽_p` with `p + 1 − t` points, `L = (1 − (t/p)X + X²/p, 1 − tX + pX²)`
has the lead `(0, 1/p)`. -/
theorem sign_on_torus (p : ℕ) [Fact p.Prime] (hR : ResolutionByProjectiveModifications (ZMod p))
    (A : TauCeti.AlgebraicGeometry.AbelianScheme (torus p)) (hA : IsHProjective A.toOver.hom)
    (d : ℕ) [SmoothOfRelativeDimension d A.toOver.hom]
    (Q : ∀ n : ℕ, (Spec (.of (GaloisField p n)) ⟶ torus p) → ℚ[X])
    (hQ : ∀ (n : ℕ) (x : Spec (.of (GaloisField p n)) ⟶ torus p), 0 < n →
      IsFittedToCounts (GaloisField p n) ((Over.pullback x).obj A.toOver) d (Q n x))
    (num den : ℚ[X]) (hnum : num.coeff 0 = 1) (hden : den.coeff 0 = 1)
    (hL : ∀ n : ℕ, 0 < n → ghost num den n = ∑ᶠ x, -(Q n x).nextCoeff)
    {r : ℤ} {a : ℚ} (hlead : IsLead num den r a) : 0 < a := by
  sorry

end TauCetiRoadmap.FunctionFieldLeadingTermsPartIV
