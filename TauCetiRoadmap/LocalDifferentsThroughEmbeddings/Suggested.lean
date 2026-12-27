module

public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.Padics.Complex

/-!
# Local differents through embeddings: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need. The README's other targets, their API and their Checks are stated there in
prose.

Stated here:

* the product formula over the places of a number field, every embedding counted once
  (README 3.6(b)): `psum_log_abs_eq_zero`;
* approximation at the cost `log[K : ℚ] + R_K + log 2` (README 3.8(f)):
  `exists_ne_zero_abs_sub_le`;
* the class of place data holds (README 3.8(b) and 3.8(g)): `PlaceAPI` and `placeAPI`;
* numerator and denominator with archimedean bounds (README 3.8(h)): `exists_num_den`;
* the adelic sum (README 4.12): `exists_isAdelicSum`, and, for every functional with the
  defining property, `IsAdelicSum.mono`, `IsAdelicSum.map_comp_act` and
  `IsAdelicSum.map_log_abs_eq_zero`.

Not restated: the first product formula of README 3.6(a), that the product of `τ(x)` over the
ring maps `τ` from a number field to an algebraically closed field of characteristic `0` is the
norm of `x`, is Mathlib's `Algebra.norm_eq_prod_embeddings` at the base `ℚ`, read through
`RingHom.equivRatAlgHom`.

Not statable at the pins: none of the headline theorems; each is stated.

Points of form, with the README's meaning:

* A place (`Place`, README 3.5(a)) and its absolute value (`Place.abs`) use nothing of a number
  field, and are defined for every field; the normalised sum `psum` and every theorem ask for a
  number field. A number field inside `ℂ` (README Conventions, `Amb`) is an
  `F : IntermediateField ℚ ℂ` with `[NumberField F]`.
* `Unram`, `diffLog`, `IsFrobeniusAt` and `frobeniusAt` are the definitions of the Conventions of
  PressureLawsAndTaggedPacketsPartIII, `IsInertialAt` that of RestrictionSpacesOfStationsPartIII
  §0.14, and `World` with `World.abs` the places of `ℂ` of EllipticCurveEnvironments §4.11(a).
  They are restated here with the same bodies because a roadmap's Lean file imports no other
  roadmap.
* The class of place data quantifies over number fields in the lowest universe, as the README
  says; the other theorems hold for number fields of every universe.
-/

@[expose] public noncomputable section

namespace TauCetiRoadmap.LocalDifferentsThroughEmbeddings

open NumberField Module

universe u

/-! ## Layer 3: places, heights, products and divisors -/

/-- README 3.5(a): a *place* of a field `K`, either an embedding `σ : K → ℂ` (an archimedean
place) or a pair of a prime `p` and an embedding `w : K → ℂ_p` (a finite place). Every embedding
is one place: distinct places may have the same absolute value. -/
inductive Place (K : Type u) [Field K] : Type u
  /-- The archimedean place of an embedding `σ : K → ℂ`. -/
  | arch (σ : K →+* ℂ) : Place K
  /-- The finite place of an embedding `w : K → ℂ_p`, for a prime `p`. -/
  | fin (p : ℕ) [Fact p.Prime] (w : K →+* ℂ_[p]) : Place K

/-- README 3.5(a): the absolute value `|x|_v` at a place: `|σ(x)|` at `arch σ` and `‖w(x)‖` at
`fin p w`, the norm of `ℂ_p` extending that of `ℚ_p`, so that `‖p‖ = 1/p`. -/
def Place.abs {K : Type u} [Field K] : Place K → K → ℝ
  | .arch σ, x => ‖σ x‖
  | @Place.fin _ _ _ _ w, x => ‖w x‖

/-- README 3.5(b): the *normalised sum* `psum f = (Σᶠ_v f(v))/[K : ℚ]` over the places of a
number field, with Mathlib's `finsum`, which is `0` when the support of `f` is infinite. -/
def psum (K : Type u) [Field K] [NumberField K] (f : Place K → ℝ) : ℝ :=
  (∑ᶠ v, f v) / finrank ℚ K

/-- README Conventions: `R_K = log|disc K|/[K : ℚ]`, the logarithm of the root discriminant. -/
def rootDiscrLog (K : Type u) [Field K] [NumberField K] : ℝ :=
  Real.log |(discr K : ℝ)| / finrank ℚ K

/-- README 3.7(a): a *divisor* of a number field `K` is a real function on its places that vanishes
at all but finitely many places, takes equal values at places with equal absolute values, and is
realised: at every finite place `(p, w)` the value `exp (a (fin p w))` is `‖w(x)‖` for some
`x ∈ K`. Its degree is `psum a` (README 3.7(b)). -/
structure IsDivisor {K : Type u} [Field K] [NumberField K] (a : Place K → ℝ) : Prop where
  finite_support : (Function.support a).Finite
  eq_of_abs_eq : ∀ v w : Place K, v.abs = w.abs → a v = a w
  realised : ∀ (p : ℕ) [Fact p.Prime] (w : K →+* ℂ_[p]),
    ∃ x : K, ‖w x‖ = Real.exp (a (.fin p w))

/-- **The product formula** (README 3.6(b)): for every `x` in a number field `K`, the logarithms
`log|x|_v` over all places of `K`, every embedding into `ℂ` and into every `ℂ_p` counted once, have
normalised sum `0`. This holds for `x = 0` too, since `log 0 = 0`. (Milne, *Algebraic Number
Theory*, Theorem 8.8, states it for the normalised absolute values of the places of `K`; README
3.6(c) compares the two normalisations.) -/
theorem psum_log_abs_eq_zero (K : Type u) [Field K] [NumberField K] (x : K) :
    psum K (fun v => Real.log (v.abs x)) = 0 := by
  sorry

/-- **Approximation at the cost `log[K : ℚ] + R_K + log 2`** (README 3.8(f)): if `a` is a
divisor of a number field `K` of degree at least `log[K : ℚ] + R_K + log 2`, and the centres
`b(v) ∈ K` vanish at all but finitely many places and agree at places with equal absolute values,
some `x ≠ 0` in `K` has `|x − b(v)|_v ≤ exp (a v)` at every place `v`. -/
theorem exists_ne_zero_abs_sub_le (K : Type u) [Field K] [NumberField K] (a : Place K → ℝ)
    (ha : IsDivisor a)
    (hdeg : Real.log (finrank ℚ K) + rootDiscrLog K + Real.log 2 ≤ psum K a)
    (b : Place K → K) (hb : (Function.support b).Finite)
    (hb' : ∀ v w : Place K, v.abs = w.abs → b v = b w) :
    ∃ x : K, x ≠ 0 ∧ ∀ v : Place K, v.abs (x - b v) ≤ Real.exp (a v) := by
  sorry

/-- README 3.8(a): the *adelic cost* `100·(1 + log[K : ℚ])² + R_K` of a number field. -/
def adelicCost (K : Type u) [Field K] [NumberField K] : ℝ :=
  100 * (1 + Real.log (finrank ℚ K)) ^ 2 + rootDiscrLog K

/-- README Conventions (PressureLawsAndTaggedPacketsPartIII, Conventions): `Unram(K, p)`, the
prime `p` does not divide the discriminant of `K`. -/
def Unram (p : ℕ) (K : Type u) [Field K] [NumberField K] : Prop :=
  ¬ (p : ℤ) ∣ discr K

/-- README Conventions (PressureLawsAndTaggedPacketsPartIII, Conventions):
`diffLog(K, p) = −log‖disc K‖_p/[K : ℚ]`, the norm taken in `ℂ_p`. -/
def diffLog (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [NumberField K] : ℝ :=
  -Real.log ‖((discr K : ℤ) : ℂ_[p])‖ / finrank ℚ K

/-- README Conventions (RestrictionSpacesOfStationsPartIII §0.14): an automorphism `σ` of `K` is
*inertial at* `v : K → ℂ_p` if `|v(σx) − v(x)| < 1` for every `x ∈ K` with `|v(x)| ≤ 1`. -/
def IsInertialAt (p : ℕ) [Fact p.Prime] {K : Type u} [Field K] (v : K →+* ℂ_[p])
    (σ : K ≃ₐ[ℚ] K) : Prop :=
  ∀ x : K, ‖v x‖ ≤ 1 → ‖v (σ x) - v x‖ < 1

/-- README Conventions (PressureLawsAndTaggedPacketsPartIII, Conventions): an automorphism `σ` of
`K` is a *Frobenius at* `v : K → ℂ_p` if `|v(σx) − v(x)^p| < 1` for every `x ∈ K` with
`|v(x)| ≤ 1`. -/
def IsFrobeniusAt (p : ℕ) [Fact p.Prime] {K : Type u} [Field K] (v : K →+* ℂ_[p])
    (σ : K ≃ₐ[ℚ] K) : Prop :=
  ∀ x : K, ‖v x‖ ≤ 1 → ‖v (σ x) - v x ^ p‖ < 1

/-- README Conventions (PressureLawsAndTaggedPacketsPartIII, Conventions): `Frob_v`, a chosen
Frobenius at `v`, any automorphism when none exists. -/
def frobeniusAt (p : ℕ) [Fact p.Prime] {K : Type u} [Field K] (v : K →+* ℂ_[p]) :
    K ≃ₐ[ℚ] K :=
  Classical.epsilon (IsFrobeniusAt p v)

/-- README 3.8(b): the *class of place data*, the conjunction of nine statements, each quantified
over the number fields `K` in the lowest universe: (1) approximation at the adelic cost;
(2) for `K` Galois, `Unram(K, p)` holds exactly when the identity is the only automorphism inertial
at `v : K → ℂ_p`; (3) for `K` Galois with `Unram(K, p)`, `|v(x)| < 1` gives `|v(x)| ≤ 1/p`;
(4) for `K` Galois, `Frob_v` is a Frobenius at `v`; (5) for `K` Galois with `Unram(K, p)`, every
Frobenius at `v` is `Frob_v`; (6) for `K` Galois, `|v(Frob_v x)| = |v(x)|`; (7) for `K` Galois,
`diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p`; (8) for `K` Galois and a finite set `s` of primes outside
which `K` is unramified, `R_K ≤ log[K : ℚ] + Σ_(p∈s) log p`; (9) for every `K` and `n` there are a
prime `p > n`, an embedding `v : K → ℂ_p` and a ring map `ρ : O_K → ℤ/p` with `|v(x) − ρ(x)| < 1`
on `O_K`, `ρ(x)` read as an integer in `[0, p)`. -/
structure PlaceAPI : Prop where
  approx : ∀ (K : Type) [Field K] [NumberField K] (a : Place K → ℝ), IsDivisor a →
    adelicCost K ≤ psum K a → ∀ b : Place K → K, (Function.support b).Finite →
    (∀ v w : Place K, v.abs = w.abs → b v = b w) →
    ∃ x : K, x ≠ 0 ∧ ∀ v : Place K, v.abs (x - b v) ≤ Real.exp (a v)
  unram_iff : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ) [Fact p.Prime]
    (v : K →+* ℂ_[p]), Unram p K ↔ ∀ σ : K ≃ₐ[ℚ] K, IsInertialAt p v σ → σ = 1
  unram_norm : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ) [Fact p.Prime]
    (v : K →+* ℂ_[p]) (x : K), Unram p K → ‖v x‖ < 1 → ‖v x‖ ≤ (p : ℝ)⁻¹
  frobeniusAt_spec : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ)
    [Fact p.Prime] (v : K →+* ℂ_[p]), IsFrobeniusAt p v (frobeniusAt p v)
  eq_frobeniusAt : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ) [Fact p.Prime]
    (v : K →+* ℂ_[p]) (σ : K ≃ₐ[ℚ] K), Unram p K → IsFrobeniusAt p v σ → σ = frobeniusAt p v
  frobeniusAt_norm : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ)
    [Fact p.Prime] (v : K →+* ℂ_[p]) (x : K), ‖v (frobeniusAt p v x)‖ = ‖v x‖
  diffLog_le : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (p : ℕ) [Fact p.Prime],
    diffLog p K ≤ Real.log p - Real.log ‖((finrank ℚ K : ℕ) : ℂ_[p])‖
  rootDiscrLog_le : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (s : Finset ℕ),
    (∀ p ∈ s, p.Prime) → (∀ p : ℕ, p.Prime → p ∉ s → Unram p K) →
    rootDiscrLog K ≤ Real.log (finrank ℚ K) + ∑ p ∈ s, Real.log p
  exists_split : ∀ (K : Type) [Field K] [NumberField K] (n : ℕ),
    ∃ (p : ℕ) (_ : Fact p.Prime), n < p ∧ ∃ (v : K →+* ℂ_[p]) (ρ : 𝓞 K →+* ZMod p),
      ∀ x : 𝓞 K, ‖v x - ((ρ x).val : ℂ_[p])‖ < 1

/-- **The class of place data holds** (README 3.8(g)): each of its nine statements is proved,
approximation through the cost `log[K : ℚ] + R_K + log 2` of README 3.8(f). -/
theorem placeAPI : PlaceAPI := by
  sorry

/-- **Numerator and denominator** (README 3.8(h)): every `x` in a number field `K` is `a/b` with
`a, b ∈ O_K`, `b ≠ 0`, and `|σ(a)|, |σ(b)| ≤ exp r` at every embedding `σ : K → ℂ`, where
`r = ht x + adelicCost K` and `ht` is the absolute logarithmic height. -/
theorem exists_num_den (K : Type u) [Field K] [NumberField K] (x : K) :
    ∃ a b : 𝓞 K, b ≠ 0 ∧ (a : K) = b * x ∧ ∀ σ : K →+* ℂ,
      ‖σ a‖ ≤ Real.exp (absLogHeight₁ x + adelicCost K) ∧
      ‖σ b‖ ≤ Real.exp (absLogHeight₁ x + adelicCost K) := by
  sorry

/-! ## Layer 4: worlds and adelic sums -/

/-- README 4.10 (EllipticCurveEnvironments §4.11(a)): a *world*, a place of `ℂ`: an automorphism
`g` of `ℂ` (an archimedean world), or, for a prime `p`, a field isomorphism `g : ℂ → ℂ_p` (a world
over `p`). -/
inductive World : Type
  /-- The archimedean world of an automorphism of `ℂ`. -/
  | arch (g : ℂ ≃+* ℂ) : World
  /-- The world over the prime `p` of a field isomorphism `ℂ ≅ ℂ_p`. -/
  | over (p : ℕ) [Fact p.Prime] (g : ℂ ≃+* ℂ_[p]) : World

/-- README 4.10: the absolute value `|z|_w` at a world: `|g(z)|` or `‖g(z)‖`. -/
def World.abs : World → ℂ → ℝ
  | .arch g, z => ‖g z‖
  | @World.over _ _ g, z => ‖g z‖

/-- README 4.11(a): the right action of an automorphism `g` of `ℂ` on worlds, `w·g = w ∘ g`, so
that `|z|_(w·g) = |g(z)|_w`. -/
def World.act : World → (ℂ ≃+* ℂ) → World
  | .arch h, g => .arch (g.trans h)
  | @World.over p _ h, g => .over p (g.trans h)

/-- README 4.11(a): the place `place_F(w)` that a world induces on a subfield `F` of `ℂ`, the
restriction of its automorphism or isomorphism to `F`. -/
def World.place (F : IntermediateField ℚ ℂ) : World → Place F
  | .arch g => .arch ((g : ℂ →+* ℂ).comp (algebraMap F ℂ))
  | @World.over p _ g => .fin p ((g : ℂ →+* ℂ_[p]).comp (algebraMap F ℂ))

/-- README 4.11(b): a function of worlds is *field-finite* if it factors through the places of
some number field `F ⊆ ℂ` (it takes equal values at worlds inducing the same place of `F`) and,
for all but finitely many primes `p`, vanishes at every world over `p`. -/
def World.IsFieldFinite (f : World → ℝ) : Prop :=
  ∃ (F : IntermediateField ℚ ℂ) (_ : NumberField F),
    (∀ w w' : World, w.place F = w'.place F → f w = f w') ∧
    ∀ᶠ p in Filter.cofinite, ∀ (_ : Fact p.Prime) (g : ℂ ≃+* ℂ_[p]), f (.over p g) = 0

/-- README 4.12(a): a linear functional on all real functions of worlds is an *adelic sum* if
`L (f ∘ place_F) = psum f` for every number field `F ⊆ ℂ` and every function `f` of finite support
on the places of `F`. -/
def IsAdelicSum (L : (World → ℝ) →ₗ[ℝ] ℝ) : Prop :=
  ∀ (F : IntermediateField ℚ ℂ) [NumberField F] (f : Place F → ℝ),
    (Function.support f).Finite → L (f ∘ World.place F) = psum F f

/-- **The adelic sum exists** (README 4.12(b)): some linear functional on all real functions of
worlds is an adelic sum. -/
theorem exists_isAdelicSum : ∃ L : (World → ℝ) →ₗ[ℝ] ℝ, IsAdelicSum L := by
  sorry

/-- README 4.12(b): an adelic sum is monotone on field-finite functions. -/
theorem IsAdelicSum.mono {L : (World → ℝ) →ₗ[ℝ] ℝ} (hL : IsAdelicSum L) {f g : World → ℝ}
    (hf : World.IsFieldFinite f) (hg : World.IsFieldFinite g) (hfg : f ≤ g) : L f ≤ L g := by
  sorry

/-- README 4.12(b): an adelic sum is invariant under the action of the automorphisms of `ℂ` on
field-finite functions. -/
theorem IsAdelicSum.map_comp_act {L : (World → ℝ) →ₗ[ℝ] ℝ} (hL : IsAdelicSum L)
    {f : World → ℝ} (hf : World.IsFieldFinite f) (g : ℂ ≃+* ℂ) :
    L (fun w => f (w.act g)) = L f := by
  sorry

/-- **The product formula at the worlds** (README 4.12(c)): an adelic sum kills `w ↦ log|x|_w`
for every algebraic number `x`. -/
theorem IsAdelicSum.map_log_abs_eq_zero {L : (World → ℝ) →ₗ[ℝ] ℝ} (hL : IsAdelicSum L)
    {x : ℂ} (hx : IsAlgebraic ℚ x) : L (fun w => Real.log (w.abs x)) = 0 := by
  sorry

end TauCetiRoadmap.LocalDifferentsThroughEmbeddings
