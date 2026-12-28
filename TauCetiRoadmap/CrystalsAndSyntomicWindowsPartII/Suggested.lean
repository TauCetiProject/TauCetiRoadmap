module

public import TauCeti.RingTheory.Henselian.Strict
public import Mathlib.AlgebraicGeometry.Pullbacks

/-!
# Crystals and syntomic windows, part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's headline theorems
that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, with only the simple
definitions they need.

A ring `R` with a unit `p`-basis `t` (README 1.2(a), the hypothesis (PB)) is `HasUnitPBasis p t`:
`p = 0` in `R`, `t` is a unit, and `(c_0, …, c_(p−1)) ↦ Σ c_i^p t^i` is a bijection `R^p → R`: the
one-element family `{t}` of units is a `p`-basis of the ring `R` in the sense of
DerivedDeRhamCohomology §0.27. Its inverse is the coefficient map `HasUnitPBasis.coeff`, the Cartier
coefficients of `{t}`; `HasUnitPBasis.pi` is `π x = c_0` and
`HasUnitPBasis.euler` is the Euler derivation `δ(Σ c_i^p t^i) = Σ i·c_i^p t^i` of 1.2(b), written
as a function by its formula.

Stated here, from the class (Cart) of README 2.4: clause (1), the injectivity of
`A(Frob) : A(s) → A(s′)` on the points of a commutative group object `A` of the schemes over
`Spec k` (`cartier_frob_injective`), which needs no tangent module; and the clauses that concern the
ring alone: clause (5) in coordinates (`cartier_surjective`), and the sequence of units
`1 → R^× → R^× → R → R → 0`, clauses (6)–(8) for every ring with (PB) (`cartier_units_complex`)
and (9), (10) over strictly henselian rings (`cartier_units_exact`). The ring clauses also follow
from two sections of its suppliers: (5) from the case `𝔾_aⁿ` of Lang's theorem over strictly
henselian rings (ReductiveGroupsPartII §RG2.3.11) with `π(x^p) = x`, and (6)–(10) from clauses (1),
(3), (4) and (5) of the logarithmic sequence of units (GaussManinAndKatzPCurvature §2.5).

Not statable at the pins:

* Clauses (2)–(4) of (Cart), the exactness of the Cartier sequence
  `0 → A(s) → A(s′) → R^I → R^I → 0` of a commutative group `A` (2.4) at `A(s′)` and at the first
  `R^I`, and its form on the small étale site (2.7). They need the tangent modules of a
  commutative group over a scheme at its points over ring points (AbelianDualityAndLifting
  §1.1(g)), tangent bases (CrystalsAndSyntomicWindows §2.3(g)), and the logarithmic derivative and
  the restricted `p`-power of tangent vectors built on them (README 1.1(e), 2.3(c)); 2.7 needs in
  addition the sheaves on the small étale site formed from these. Tau Ceti's tangent spaces of
  functors of points (`TauCeti.FunctorOfPoints.tangentSpace`, with its module structure for
  infinitesimally linear functors) carry none of this structure.
* The identity `v^[p] = Frob_*(dV v)` for smooth commutative group schemes (2.8) and the class
  (RV) (3.5(e)). They need the restricted `p`-power of tangent vectors (2.3(c)) and the
  Verschiebung of a smooth commutative group scheme over a base (ShimuraCompactifications §6.18);
  the pinned library does not provide Verschiebung for an arbitrary smooth commutative group
  scheme over a base.
* The existence of a pulse, the class (Pulse) (3.5(d)). It needs biextensions by `𝔾_m` in frame
  coordinates, universal vector extensions in cocycle form, dual pairs of abelian schemes and the
  classes (Dual), (Rig), (FV) and (AS); none of them is at the pins.
-/

@[expose] public section

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII

universe u

/-- The hypothesis (PB) of README 1.2(a) for `(R, t)`: `p = 0` in `R`, `t` is a unit, and every
element of `R` is `Σ_(i<p) c_i^p t^i` for exactly one `p`-tuple `(c_0, …, c_(p−1))` of elements of
`R`; that is, `{t}` is a `p`-basis of the ring `R` (DerivedDeRhamCohomology §0.27) consisting of a
unit. -/
structure HasUnitPBasis (p : ℕ) {R : Type*} [CommRing R] (t : R) : Prop where
  /-- `p = 0` in `R`. -/
  natCast_eq_zero : (p : R) = 0
  /-- `t` is a unit. -/
  isUnit : IsUnit t
  /-- Every element is `Σ_(i<p) c_i^p t^i` for exactly one `(c_0, …, c_(p−1))`. -/
  bijective : Function.Bijective fun c : Fin p → R => ∑ i : Fin p, c i ^ p * t ^ (i : ℕ)

namespace HasUnitPBasis

/-- The coefficient map `x ↦ (c_0, …, c_(p−1))` of README 1.2(a), the inverse of
`(c_i) ↦ Σ c_i^p t^i`: the Cartier coefficients of the `p`-basis `{t}` (DerivedDeRhamCohomology
§0.27). -/
noncomputable def coeff {p : ℕ} {R : Type*} [CommRing R] {t : R} (h : HasUnitPBasis p t) :
    R ≃ (Fin p → R) :=
  (Equiv.ofBijective _ h.bijective).symm

/-- The operator `π` of README 1.2(a): `π x = c_0` for `x = Σ c_i^p t^i`. -/
noncomputable def pi {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R] {t : R}
    (h : HasUnitPBasis p t) (x : R) : R :=
  h.coeff x ⟨0, (Fact.out : p.Prime).pos⟩

/-- The Euler derivation `δ` of README 1.2(b), by its formula
`δ(Σ c_i^p t^i) = Σ i·c_i^p t^i`; it is the unique derivation of `R` with `δ t = t`. -/
noncomputable def euler {p : ℕ} {R : Type*} [CommRing R] {t : R} (h : HasUnitPBasis p t)
    (x : R) : R :=
  ∑ i : Fin p, ((i : ℕ) : R) * h.coeff x i ^ p * t ^ (i : ℕ)

end HasUnitPBasis

open CategoryTheory AlgebraicGeometry in
/-- Clause (1) of the class (Cart), README 2.4: let `R` have (PB) for `t`, `A` a commutative group
object of the schemes over `Spec k`, `s : k → R` and `s′ = Frob ∘ s`. A point of `A` over `s` is a
morphism to `A` from `Spec R`, a scheme over `Spec k` by `Spec s`; composing with `Spec(Frob)` makes
it a point over `s′`, and this map `A(Frob) : A(s) → A(s′)` is injective. The structure morphism of
`A` is not asked to be separated or of finite type: the route, 1.2(f), makes `X(Frob)` injective on
`X(R)` for every scheme `X`. `p` is the characteristic of `R` (`CharP R p`, which for `p` prime
gives the `ExpChar R p` that Mathlib's `frobenius` takes); this leaves out the zero ring, over which
`A(s)` has one element. -/
theorem cartier_frob_injective {p : ℕ} [Fact p.Prime] {k R : Type u} [CommRing k] [CommRing R]
    [CharP R p] {t : R} (h : HasUnitPBasis p t) (A : Over (Spec (CommRingCat.of k)))
    [GrpObj A] [IsCommMonObj A] (s : k →+* R) :
    Function.Injective fun x : Over.mk (Spec.map (CommRingCat.ofHom s)) ⟶ A =>
      (Over.homMk (U := Over.mk (Spec.map (CommRingCat.ofHom ((frobenius R p).comp s))))
        (V := Over.mk (Spec.map (CommRingCat.ofHom s)))
        (Spec.map (CommRingCat.ofHom (frobenius R p)))
        (by simp [← Spec.map_comp, ← CommRingCat.ofHom_comp]) : _ ⟶ _) ≫ x := sorry

/-- Clause (5) of the class (Cart), README 2.4, in coordinates: over a strictly henselian ring `R`
with (PB), for every finite `I` and every `R`-linear `L : R^I → R^I`, the map
`y ↦ π(y) − L(y)` (`π` coordinatewise) is onto `R^I`. Its route is the case `𝔾_aⁿ` of the
relative form of Lang's theorem over strictly henselian rings (ReductiveGroupsPartII §RG2.3.11). -/
theorem cartier_surjective {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R]
    [TauCeti.IsStrictlyHenselianLocalRing R] {t : R} (h : HasUnitPBasis p t)
    {I : Type*} [Fintype I] (L : (I → R) →ₗ[R] (I → R)) :
    Function.Surjective fun y : I → R => (fun i => h.pi (y i)) - L y := sorry

/-- Clauses (6)–(8) of the class (Cart), README 2.4: for a ring `R` with (PB), `a ↦ a^p` is
injective on `R^×`, its image is the kernel of `dlog_1 : a ↦ a⁻¹·δa`, and `C_1 = π − 1` vanishes
on the image of `dlog_1`. -/
theorem cartier_units_complex {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R] {t : R}
    (h : HasUnitPBasis p t) :
    Function.Injective (fun a : Rˣ => a ^ p) ∧
      (∀ a : Rˣ, (↑a⁻¹ : R) * h.euler a = 0 ↔ ∃ b : Rˣ, b ^ p = a) ∧
      ∀ a : Rˣ, h.pi ((↑a⁻¹ : R) * h.euler a) = (↑a⁻¹ : R) * h.euler a := sorry

/-- Clauses (9) and (10) of the class (Cart), README 2.4: for a strictly henselian ring `R` with
(PB), every `b` with `π b = b` is `a⁻¹·δa` for a unit `a`, and `π − 1` is onto `R`. With
`cartier_units_complex`, `1 → R^× → R^× → R → R → 0` (maps `a ↦ a^p`, `a ↦ a⁻¹·δa`, `π − 1`) is
exact. -/
theorem cartier_units_exact {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R]
    [TauCeti.IsStrictlyHenselianLocalRing R] {t : R} (h : HasUnitPBasis p t) :
    (∀ b : R, h.pi b = b → ∃ a : Rˣ, (↑a⁻¹ : R) * h.euler a = b) ∧
      Function.Surjective fun b : R => h.pi b - b := sorry

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII
