# Roadmap: integral closure of ideals and reductions, part II: valuations, Rees valuations and multiplicity

**Summary.** An element `x` of a commutative ring is integral over an ideal `I` when
`xⁿ + a₁xⁿ⁻¹ + ⋯ + aₙ = 0` for some `n ≥ 1` and `aᵢ ∈ Iⁱ`; these elements form the integral closure
`Ī`. IntegralClosureOfIdealsAndReductions builds `Ī`, reductions and the analytic spread `ℓ(I)` (the
dimension of the fibre cone `⊕ Iⁿ/mIⁿ` of an ideal of a local ring `(R, m)`), and stops at Rees's
characterization of analytically unramified local rings and the invariance of multiplicity. This
second part builds the rest of the classical theory: the description of `Ī` by valuations, the
Rees valuations of an ideal and its asymptotic Samuel function `v̄_I(x) = lim ord_I(xⁿ)/n`, the
dimension theory tying `ℓ(I)` to heights and associated primes, and the multiplicity theorems of
Rees and Böger. Rings are commutative; other hypotheses are stated where used. A Noetherian local
ring is *formally equidimensional* when every minimal prime of its completion has the dimension of
the ring.

The headline theorems are these.

- *Valuative criterion.* For every ring `R`, ideal `I` and `r ∈ R`, `r ∈ Ī` exactly when
  `φ(r) ∈ φ(I)V` for every ring map `φ` from `R` to a valuation ring `V`; if `R` is Noetherian, the
  fields and the discrete valuation rings suffice, and `r` lies in the closure of `I^c` exactly when
  `v̄_I(r) ≥ c`.
- *Rees valuations.* If `R` is Noetherian and `I` lies in no minimal prime, there are finitely many
  discrete valuations `v₁, …, v_r`, each nonnegative on `R` and infinite exactly on one minimal
  prime, such that for every `n` the closure of `Iⁿ` is the set of `x` with `vᵢ(x) ≥ n·vᵢ(I)` for
  all `i`, none of which can be omitted; they are unique up to equivalence. Then
  `v̄_I(x) = minᵢ vᵢ(x)/vᵢ(I)` is rational or `∞`, and the primes associated to the closures of the
  powers of `I` are the finitely many centres of the `vᵢ`.
- *Ratliff, Burch and McAdam.* In a Noetherian ring whose localizations at primes are formally
  equidimensional, if `x₁, …, xₙ` generate an ideal of height at least `n`, every associated prime of
  the closure of `(x₁, …, xₙ)ᵐ` has height `n`; a Noetherian domain is universally catenary exactly
  when its localizations at primes are formally equidimensional, exactly when it satisfies the
  dimension formula. For a proper ideal `I` of a Noetherian local ring `(R, m)`,
  `ht I ≤ ℓ(I) ≤ dim R`; if `ℓ(I) = dim R`, `m` is associated to the closure of `Iⁿ` for all large
  `n`, and if `R` is formally equidimensional and `m` is associated to the closure of some `Iⁿ`, then
  `ℓ(I) = dim R`.
- *Rees and Böger.* If `(R, m)` is a formally equidimensional Noetherian local ring and `I ⊆ J` are
  `m`-primary, then `J ⊆ Ī` exactly when `I` and `J` have the same Hilbert–Samuel multiplicity. For
  ideals `I ⊆ J ⊆ √I` of such a ring with `ℓ(I) = ht I`, `J ⊆ Ī` exactly when the multiplicities of
  `I_P` and `J_P` agree at every prime `P` minimal over `I`.

Along the way it proves the Mori–Nagata theorem (the integral closure of a Noetherian domain in its
fraction field is a Krull domain) and Rees's theorem that a Noetherian local domain has reduced
completion exactly when every finitely generated algebra between it and its fraction field has
module-finite integral closure in that field.

It uses IntegralClosureOfIdealsAndReductions for the closure, reductions, fibre cone and multiplicity
invariance; DeformationAndDerivedPatchingAlgebra and its Part II for Hilbert–Samuel multiplicities,
superficial elements, the generic residue extension `R(X)` and the dimension inequality;
SchemeAndStackFoundations for catenary, Nagata and excellent rings; and Mathlib for valuation
subrings, Rees algebras and Krull's height theorem.

## How to read the build

Layers 5 and 6 below prove the remaining laws of integral closure and its graded and relative forms:
the closure of a submodule of an algebra, of extended and multi-Rees algebras and of monomial ideals.
Layer 7 proves the valuative criterion and introduces the asymptotic Samuel function. Layers 8 and 9
give the dimension theory of Rees algebras, the dimension formula, reductions, superficial elements
and the bounds for the analytic spread. Layer 10 builds Krull domains with the Mori–Nagata theorem,
and formally equidimensional local rings. Layer 11 treats analytically unramified rings and
finiteness, Layer 12 Rees valuations, asymptotic primes and Ratliff's theorems, and Layer 13 the
multiplicity theorems. Layers are numbered after the four layers of IntegralClosureOfIdealsAndReductions.
The *Needs:* lines give the build order item by item; a different proof may omit route-only inputs.
The README is the roadmap; [Suggested.lean](Suggested.lean) states its headline theorems with the
definitions they need, and every headline is statable at the pins.

## Conventions

- **Rings and closures.** Rings are commutative with identity. For an ideal `I` of `R`, `Ī` is
  `idealIntegralClosure I`, the ideal spanned by the `x` with `IsIntegralOverIdeal I x` (a monic
  polynomial whose coefficient of `Xⁱ` lies in `I^{deg − i}` vanishes at `x`); these are the base's
  definitions (IntegralClosureOfIdealsAndReductions, Conventions and §1.1, where the integral
  elements are shown to form an ideal), and `Suggested.lean` repeats them with the same bodies.
  `(Iⁿ)‾` is the closure of the `n`-th power, with `I⁰ = R`. For an `R`-algebra `S` and an
  `R`-submodule `J ⊆ S`, `J̄` is the integral closure of `J` in `S` of §6.2; when `J` is an ideal of
  `S` it is the closure of that ideal in `S`. Ideal products and powers inside `S` are Mathlib's
  `Submodule` products, so that `J⁰` is the image of `R`.
- **Extension of ideals.** For a ring map `φ : R → S` and an ideal `I` of `R`, `IS` is the ideal of
  `S` generated by `φ(I)` (Mathlib's `Ideal.map`).
- **Rees algebras.** `R[It]` is Mathlib's `reesAlgebra I ⊆ R[t]`; the extended Rees algebra
  `R[It, t⁻¹] ⊆ R[t, t⁻¹]` (Mathlib's `LaurentPolynomial`, with `Iⁿ = R` for `n ≤ 0`) and the associated
  graded ring `gr_I(R) = ⊕ Iⁿ/Iⁿ⁺¹` are GroebnerGeometry §4.2's. For an `R`-submodule `J` of an
  `R`-algebra `S`, `R[Jt] = ⊕ₙ Jⁿtⁿ ⊆ S[t]` is Tau Ceti's `TauCeti.coeffSubalgebra` of the powers of
  `J` (for `J` spanned by a set `F`, `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing`). For
  ideals `I₁, …, I_r` the multi-Rees algebra `R[I₁t₁, …, I_rt_r] ⊆ R[t₁, …, t_r]` consists of the
  polynomials whose coefficient of `t₁^{n₁}⋯t_r^{n_r}` lies in `I₁^{n₁}⋯I_r^{n_r}`.
- **Valuations.** A valuation ring of a field `K` is a Mathlib `ValuationSubring K`, as in
  LocalFieldsRamificationPartII, Conventions; two valuations are the same when their valuation
  rings are. In prose valuations are written additively: `v : K → Γ ∪ {∞}` with `V = {v ≥ 0}` and
  `v(0) = ∞`; Mathlib's valuations are multiplicative and order-reversed (`v(x) ≥ 0` here is
  `v x ≤ 1` there). A discrete valuation ring is Mathlib's `IsDiscreteValuationRing`, a Noetherian
  valuation ring that is not a field, and its valuation `ord_V` is normalised to be onto `ℤ`. A
  *Noetherian valuation ring* of `K` is `K` itself or a discrete valuation ring. "`V` between `A`
  and `K`" means a valuation ring of `K` containing the image of `A`; for a prime `P` of `R`,
  `κ(P)` is the fraction field of `R/P`. A valuation of `κ(P)` whose ring contains `R/P` is the same
  as a valuation of `R` (Mathlib's `Valuation R Γ₀`) that is nonnegative on `R` and has support
  `P`; when its value group is `ℤ` its codomain is Mathlib's `ℤᵐ⁰ = WithZero (Multiplicative ℤ)`.
  For a valuation `v` nonnegative on `R` and a subset `S ⊆ R`, `v(S)` is the minimum of `v` on `S`
  when it is attained; it is attained when `S` is a finitely generated ideal or `v` is discrete.
- **Orders.** `ord_I(x) = sup {n : x ∈ Iⁿ} ∈ ℕ ∪ {∞}` (HS Definition 6.7.7) is `idealOrder I x`, and the asymptotic Samuel
  function `v̄_I(x) ∈ [0, ∞]` is `asymptoticSamuelFunction I x`, the supremum of `ord_I(xⁿ)/n` over
  `n ≥ 1`, which is also the limit (§7.6). For `I = R` both are `∞`.
- **Reductions and spread.** Reductions, minimal reductions, the fibre cone `F_I` and the analytic
  spread `ℓ(I)` are the base's (its `IsReductionOf` and `IsMinimalReductionOf`, and `fibreCone`,
  `analyticSpread`, which `Suggested.lean` repeats); `ℓ(I)` is the Krull dimension of `F_I` in
  `WithBot ℕ∞`, so `ℓ(R) = 1`. Every statement involving `ℓ` is for proper ideals. `μ(I)` is
  Mathlib's `Submodule.spanFinrank`. Heights are Mathlib's `Ideal.height`, with `ht R = ∞`.
- **Multiplicity.** For a Noetherian local ring `(R, m)` of dimension `d`, a finite module `M` and an
  `m`-primary ideal `I`, the Hilbert–Samuel polynomial of `I` on `M` is the polynomial `P` over `ℚ`
  that agrees for all large `n` with the cumulative function `hilbertSamuelFunction R M I n`, the
  length of `M/Iⁿ⁺¹M`; `IsHilbertSamuelPolynomial R M I P` says this. Its existence and uniqueness are
  DeformationAndDerivedPatchingAlgebra §3.11 and PadicLocalLanglandsForGL2Qp §0.5. The multiplicity
  is `e(I; M) = multiplicityCoefficient d P`, `d!` times the coefficient of `Xᵈ` in `P` (§0.5's
  normalised coefficient at the bound `d`), and `e(I) = e(I; R)`. `hilbertSamuelFunction` and
  `multiplicityCoefficient` are the base's, repeated in `Suggested.lean`.
- **Formal equidimensionality.** A Noetherian local ring is *formally equidimensional*,
  `IsFormallyEquidimensional R`, when its completion `R̂` (Mathlib's `AdicCompletion (maximalIdeal R) R`)
  is equidimensional: `dim R̂/q = dim R̂` for every minimal prime `q` of `R̂`. As the irreducible
  components of `Spec R̂` are the closed sets `V(q)`, `q` minimal, of dimension `dim R̂/q`, and
  `dim R̂ = dim R`, this says that `Spec R̂` is pure-dimensional of dimension `dim R` in the sense of
  Tau Ceti's `TauCeti.IsPureDimensional`. A Noetherian ring is *locally formally equidimensional*,
  `IsLocallyFormallyEquidimensional R`, when all its localizations at primes are (§10.3).
- **Numbering.** Sections are numbered after the base's four layers; a citation "base §1.4" refers to
  IntegralClosureOfIdealsAndReductions.

**Witnesses for the normalisations.**

- In `k[x]` with `I = (x²)`: `ord_I(x³) = 1`, `ord_I(x⁴) = 2`, `v̄_I(x) = 1/2`; the Rees valuation of
  `I` is `ord_x`, with `ord_x(I) = 2` and `ord_x(x)/ord_x(I) = 1/2`. So `v̄_I` is normalised by `I`
  (`v̄_I` of a generator of `I` is `1`), while a Rees valuation is normalised to be onto `ℤ`.
- In `k[x, y]` with `I = (x², y²)`: `x ∈ (I^c)‾` exactly for `c = 0`, since `v̄_I(x) = 1/2`, and
  `xy ∈ Ī` since `v̄_I(xy) = 1`; the rational power `I_{1/2}` (§12.10) is `m = (x, y)`.
- The closure of the unit ideal is `R`, and `R[Rt] = R[t]`, whose integral closure in `R[t]` is
  `R[t]`.

## Layer 5: laws of integral closure

The base proves that `Ī` is an ideal, `I ⊆ Ī ⊆ √I`, idempotence, the product law, the Rees algebra
description, the test modulo minimal primes and faithfully flat contraction. This layer proves the
remaining laws on an arbitrary commutative ring, the module criteria, principal and invertible
ideals of normal rings, and contraction from integral extensions.

### 5.1 Integral dependence of ideals and the elementary laws

For ideals `I ⊆ J`, say that `J` is *integral over* `I` when `J ⊆ Ī`; call `I` *normal* when `Iⁿ` is
integrally closed for every `n ≥ 1` (Huneke–Swanson, Definition 1.1.1). Prove, for all ideals
`I`, `J`, `K` of `R` and every ring map `φ : R → S` (HS Remark 1.1.3 (2), (4)–(9), Remark 1.3.2
(2)–(4)):

- if `I ⊆ J` then `Ī ⊆ J̄`;
- the nilradical of `R` lies in `Ī`; every radical ideal, in particular every prime, is integrally
  closed;
- every intersection of integrally closed ideals is integrally closed;
- persistence: `φ(Ī) ⊆ (IS)‾`; contraction: `φ⁻¹(L)` is integrally closed for every integrally closed
  ideal `L` of `S`;
- `Ī : J` is integrally closed, hence `(I : J)‾ ⊆ Ī : J`;
- `Ī + J̄ ⊆ (I + J)‾`; if `J` is integral over `I` and `K` over `J`, then `K` is integral over `I`.

Route. Monotonicity: an equation over `I` is one over `J`. A nilpotent `x` satisfies `xⁿ = 0`. A
radical ideal contains `Ī ⊆ √I` (base §1.2). Persistence and contraction apply `φ` to an equation.
For the colon, let `r` satisfy an equation of degree `n` over `Ī : J` and let `a ∈ J`; multiplying by
`aⁿ` gives an equation of `ra` over `Ī`, so `ra ∈ (Ī)‾ = Ī` (base §1.2). Sums: `Ī` and `J̄` lie in the
ideal `(I + J)‾` (base §1.1). Transitivity: `K ⊆ J̄ ⊆ (Ī)‾ = Ī`. *Needs:* base §§1.1, 1.2.

**Checks.**

- In `k[x, y]` with `I = (x², y²)` and `J = (x, y)`: `I : J = (x², xy, y²) = (x, y)²`, which is
  integrally closed (base, Layer 1, Examples), while `Ī : J = (x, y)² : (x, y) = (x, y)`. So
  `(I : J)‾ ⊊ Ī : J` can happen.
- In `k[ε]/(ε²)`, `0̄ = (ε)`: the zero ideal is not integrally closed, as the nilradical lies in every
  closure; `(ε)` is prime, hence integrally closed.

### 5.2 Localization and the reduced ring

For every multiplicative set `W ⊆ R` and every localization `R → W⁻¹R` (Mathlib's
`IsLocalization`), `W⁻¹(Ī) = (W⁻¹I)‾`; and the following are equivalent: `I` is integrally closed;
`I_P` is integrally closed for every prime `P`; `I_M` is integrally closed for every maximal ideal `M`
(HS Proposition 1.1.4, with Remark 1.3.2 (1) for single elements). The image of `Ī` in
`R_red = R/√0` is `(I R_red)‾`, and `Ī` is the preimage of `(I R_red)‾` (HS Proposition 1.1.5 (1)).

Route. Persistence gives `W⁻¹(Ī) ⊆ (W⁻¹I)‾`. Conversely, clear the denominators of an equation of
`r/1` over `W⁻¹I` by `wⁿ` and then by a further `w′ⁿ` to get an equation of `ww′r` over `I` in `R`. The
local criteria follow by checking membership locally. For `R_red`: if `f = rⁿ + a₁rⁿ⁻¹ + ⋯ + aₙ` is
nilpotent, `f^k = 0` is an equation of `r` over `I` of degree `kn`. *Needs:* §5.1; base §1.1.

**Checks.**

- In `k[ε]/(ε²)` with `I = 0`: `R_red = k`, the closure of `0` there is `0`, and its preimage is
  `(ε) = 0̄`.
- In `R = k[x, ε]/(ε², εx)` with `I = (x²)`: `R_red = k[x]`, where `(x²)` is integrally closed, so
  `Ī = (x², ε)`; the nilpotent `ε` is added and nothing else.

### 5.3 Module criteria

Prove the module criterion (HS Corollary 1.1.8): for an ideal `I` and `r ∈ R`, `r ∈ Ī` exactly when
there is a finitely generated `R`-module `M` with `rM ⊆ IM` such that every `a ∈ R` with `aM = 0`
satisfies `r ∈ √(0 : a)`. If moreover `I` is finitely generated and contains a nonzerodivisor, then
`r ∈ Ī` exactly when there is a finitely generated faithful `M` with `IM = (I + (r))M`. The direction
from `M` to integrality is the determinantal trick of the base's §1.1 route (the determinant of
`r·1 − A`, for a matrix `A` over `I` expressing `r` on generators, kills `M`); for the other direction
take `M = (J + (r))ⁿ⁻¹` for a finitely generated `J ⊆ I` carrying an equation of `r` of degree `n`,
using the criterion `(J + (r))ⁿ = J(J + (r))ⁿ⁻¹` of HS Proposition 1.1.7 (also a step of the base's
§1.1 route). *Needs:* base §1.1; Mathlib `Matrix.det`, `Matrix.adjugate_mul`.

**Checks.**

- In `k[x, y]`, for `r = xy` and `I = (x², y²)`: `M = (x, y)²` is faithful, and
  `IM = (x, y)⁴ = (I + (xy))M`, matching `xy ∈ Ī`.
- For `M = 0` every `a` kills `M`, and the condition with `a = 1` says that `r` is nilpotent: the
  criterion recovers `√0 ⊆ Ī`.

### 5.4 Principal and invertible ideals

(a) If `R` is integrally closed in its total ring of fractions (Noetherian or not), `f ∈ R` is a
nonzerodivisor and `I` is any ideal, then `(fI)‾ = f·Ī`; in particular `fR` is integrally closed (HS
Proposition 1.5.2). Route: divide an equation of `r` over `fI` by `fⁿ` to see that `r/f` is integral
over `R`, hence in `R`, and integral over `I`; conversely multiply an equation of `s` over `I` by `fⁿ`.

(b) Let `R` be a *normal ring*: every localization `R_P` at a prime is an integrally closed domain
(HS Definition 2.1.14). If `I` is an invertible ideal of `R` (locally principal, generated locally by
a nonzerodivisor), then `I` is integrally closed, and every ideal `J` with `J̄ = I` equals `I`
(Lipman, §5, Remark (e); Temkin 2023, Lemma A.1.1). Route: by §5.2 both claims are local, so let
`R` be an integrally closed local domain and `I = tR`. By (a) `tR` is integrally closed. If `J̄ = tR`
then `J ⊆ tR`, so `J = tJ′` with `J′ = J : t`; by (a), `tR = (tJ′)‾ = t·(J′)‾`, and cancelling the
nonzerodivisor `t` gives `(J′)‾ = R`; then `1 ∈ √J′` (base §1.2), so `J′ = R` and `J = I`. *Needs:*
§5.2; base §1.2; Mathlib `IsIntegrallyClosed`, `IsLocalization.AtPrime`.

**Checks.**

- In `k[x, y]` with `f = x` and `I = (x², y²)`: `(xI)‾ = x·(x, y)² = (x³, x²y, xy²)`; directly, `x²y` is
  a root of `T² − x³·xy²` with `x³·xy² ∈ (xI)²`.
- Normality is needed in (a): in the cusp `k[t², t³]`, `t³` is a root of `X² − t⁶` with
  `t⁶ = (t²)³ ∈ (t²)²`, so `t³ ∈ (t²)‾` but `t³ ∉ t²·k[t², t³]`.
- `(x²)` and `(y²)` are integrally closed in `k[x, y]` by (a), but their sum `(x², y²)` is not (`xy` is
  a root of `T² − x²y²`): the inclusion `Ī + J̄ ⊆ (I + J)‾` of §5.1 can be strict.

### 5.5 Integral extensions

If `R ⊆ S` is an integral extension (an injective integral ring map) and `I` is an ideal of `R`, then
`(IS)‾ ∩ R = Ī` (HS Proposition 1.6.1). Route: persistence gives `⊇`. For `⊆`, an equation of `r` over
`IS` involves finitely many elements, so one may replace `I` by a finitely generated `J ⊆ I` and `S`
by a finitely generated, hence module-finite, `R`-subalgebra `T`; then `M = (J + (r))ⁿT` is a finitely
generated `R`-module with `rM ⊆ JM`, and `aM = 0` forces `a·rⁿ = 0` (as `rⁿ ∈ M`), so §5.3 gives
`r ∈ J̄`. *Needs:* §5.3; Mathlib `Algebra.IsIntegral`, `Algebra.finite_adjoin_of_finite_of_isIntegral`.

**Checks.**

- Injectivity is needed: `k[x] → k = k[x]/(x)` is integral and onto, and for `I = 0` the preimage of
  `(0·k)‾ = 0` is `(x)`, while `0̄ = 0` in the domain `k[x]`.
- For `ℤ ⊆ ℤ[i]` and `I = (2)`: `1 + i` lies in `√(2ℤ[i])` but not in `(2ℤ[i])‾ = 2ℤ[i]` (§5.4 (a)), and
  `2ℤ[i] ∩ ℤ = 2ℤ = (2)‾`.

### Examples

- In `k[x, y]`, every power `(x, y)ⁿ` is integrally closed (the lowest-degree argument of the base's
  Layer 1 Example), so `(x, y)` is a normal ideal; `(x², y²)` is not integrally closed, hence not
  normal.
- For a normal domain `R` and a nonzero `f`, every `fⁿR` is integrally closed (§5.4), so `fR` is a
  normal ideal.

### Dependencies

Base §§1.1, 1.2, 1.5; Mathlib `Ideal`, `IsLocalization`, `IsIntegrallyClosed`, `Matrix.adjugate_mul`,
`Algebra.finite_adjoin_of_finite_of_isIntegral`.

## Layer 6: graded and relative closure, Rees algebras and monomial ideals

### 6.1 Graded integral closure

Let `G = ℕ^d × ℤ^e`, let `S` be a `G`-graded ring (Mathlib's `GradedRing`) and `A ⊆ S` a graded subring,
one containing the homogeneous components of its elements. Prove that the integral closure of `A` in
`S` is graded: every homogeneous component of an element of `S` integral over `A` is integral over
`A` (HS Theorem 2.3.2). Route (HS): for `d + e = 1`, the maps `s ↦ Σ rʲsⱼ`, for units `r` of `A₀`, are
graded automorphisms of `S` preserving `A`; if `A₀` has `n` units with unit differences, a Vandermonde
system recovers each component `sⱼ` as an `A`-combination of integral elements. In general adjoin
indeterminate units `tⱼ` and `(tⱼ − tᵢ)⁻¹` in degree zero, apply that case and clear denominators: the
result is an equation over `A[tⱼ]` whose leading coefficient, a product of the `tⱼ` and the `tⱼ − tᵢ`,
has a monomial with coefficient `±1`, a unit of `A`; taking the coefficient of that monomial throughout
gives an equation of the component over `A` with leading coefficient `±1`. Induct on `d + e`. *Needs:*
Mathlib `GradedRing`, `integralClosure`, `Matrix.det_vandermonde`.

**Checks.**

- The hypothesis on `G` cannot be dropped: over a field `k` of characteristic `2`, `A = k[X]` and
  `S = k[X, Y, Z]/(X³ + Y² + Z²)`, graded by `ℤ/2` through the parity of the degree in `Y`, have
  `(Y + Z)² = X³`, so `Y + Z` is integral over `A`, while neither `Y` nor `Z` is: `Z` is transcendental
  over `k(X)`, and so is `Y`, since `Z² = Y² + X³` (HS Example 2.3.3).
- For `G = ℕ`, `A = k[X²] ⊆ S = k[X]`: the closure is `k[X]`, graded.

### 6.2 Integral closure of a submodule of an algebra

Let `S` be an `R`-algebra and `J ⊆ S` an `R`-submodule, with powers `Jⁿ` (`J⁰` the image of `R`). The
*integral closure* `J̄` of `J` in `S` is the set of `s ∈ S` with `sⁿ + a₁sⁿ⁻¹ + ⋯ + aₙ = 0` for some
`n ≥ 1` and `aᵢ ∈ Jⁱ`. Prove that `f ∈ S[t]` is integral over `R[Jt] = ⊕ Jⁿtⁿ` exactly when its
coefficient of `tⁿ` lies in `(Jⁿ)‾` for every `n`. Consequently: each `(Jⁿ)‾` is an `R`-submodule of
`S`; `(J⁰)‾` is the integral closure `C` of `R` in `S`; `(Jᵐ)‾·(Jⁿ)‾ ⊆ (Jᵐ⁺ⁿ)‾`, so each `(Jⁿ)‾` is a
`C`-submodule; `J ⊆ J̄` and `(J̄)‾ = J̄`. Special cases: for `S = R` and `J = I` this is the base's §1.4;
when `J` is an ideal of `S`, `Jⁱ` is the ideal power for `i ≥ 1` and `J̄` is the closure of the ideal
`J` in `S`; for `J` the image of an ideal `I` of `R` (so that `Jⁱ` is the image of `Iⁱ`), `J̄` is the
closure that TorsionCohomologyInfrastructure §0.7 uses, with coefficients in the `Iⁱ`, and when `S` is
integral over `R` it is the closure `(IS)‾` of the ideal `IS`: then `S[ISt]`, generated over `R[Jt]` by
`S`, is integral over `R[Jt]`, so the two have the same closure in `S[t]`, and the criterion above,
over `R` and over `S`, gives `(Jⁿ)‾ = ((IS)ⁿ)‾` for every `n`; for a domain `R`
and an `R`-submodule `J` of `K = Frac R`, with no bound on denominators, `J̄` is the affine case of
Lipman's completion (Lipman, §5, Definition (5.1)). Route: the base's §1.4 argument with `S[t]` for
`R[t]`: the `R`-algebra map `t ↦ tY` and Mathlib's `Polynomial.isIntegral_iff_isIntegral_coeff` make
each `fₙtⁿ` integral over `R[Jt]`, and the coefficient of `t^{nk}` in an equation of degree `k` is an
equation of `fₙ` over `Jⁿ`. *Needs:* base §1.4; Tau Ceti `TauCeti.coeffSubalgebra`; Mathlib
`Polynomial.isIntegral_iff_isIntegral_coeff`.

**Checks.**

- For `J = 0`: `J̄` is the nilradical of `S`, and `(J⁰)‾ = C`.
- For `R = ℤ ⊆ S = ℚ` and `J = ℤ·(1/2)`: an equation over `J` multiplied by `2ⁿ` is a monic equation of
  `2s` over `ℤ`, so `J̄ = ℤ·(1/2) = J`, although `J ⊄ R`.
- For `J` an ideal of `S`, `J̄` contains elements outside `J`: `S = k[x, y]`, `R = k`, `J = (x², y²)`,
  `xy ∈ J̄`.
- The closure of the image of `I` and that of `IS` differ when `S` is not integral over `R`: for
  `R = k`, `S = k[x]` and `I = R`, the image `J = k` has `J̄ = k`, the integral closure of `k` in
  `k[x]`, while `(IS)‾ = k[x]`.

### 6.3 Extended and multi-Rees algebras

Let `S = R[It, t⁻¹]`. Prove:

- (a) the integral closure of `S` in `R[t, t⁻¹]` is `⊕_{n∈ℤ} (Iⁿ)‾tⁿ`, with `(Iⁿ)‾ = R` for `n ≤ 0` (HS
  Proposition 5.2.1);
- (b) for ideals `I₁, …, I_r`, the integral closure of `R[I₁t₁, …, I_rt_r]` in `R[t₁, …, t_r]` is
  `⊕_{n∈ℕ^r} (I₁^{n₁}⋯I_r^{n_r})‾ tⁿ` (stated as well known, with this argument, in Das–Roy, Lemma 3.1);
- (c) for a `G`-graded ring `R`, `G = ℕ^d × ℤ^e`, the closure of a homogeneous ideal is homogeneous (HS
  Corollary 5.2.3, with the errata's correction of the exponent);
- (d) for ideals `I ⊆ J`, `J ⊆ Ī` exactly when `J = I + (F)` for a set `F` of elements integral over `I`
  (HS Corollary 5.2.2);
- (e) for every `n ≥ 0`, `t⁻ⁿS ∩ R = Iⁿ` and `(t⁻ⁿS)‾ ∩ R = (Iⁿ)‾`, where `(t⁻ⁿS)‾` is the closure of the
  principal ideal `t⁻ⁿS` of `S`; the ideal `(t⁻ⁿS)‾` is `ℤ`-graded with degree-`m` component
  `((Iᵐ⁺ⁿ)‾ ∩ Iᵐ)tᵐ` (HS Propositions 5.3.1 (1), 5.3.2);
- (f) if `P` is associated to `(Iⁿ)‾`, some prime `Q` of `S` with `Q ∩ R = P` is associated to
  `(t⁻ⁿS)‾`; conversely, for every prime `Q` associated to `(t⁻ⁿS)‾` there is `m ≥ 1` with `Q ∩ R`
  associated to `(Iᵐ)‾` (HS Proposition 5.3.3 (1), (2); here `R` is Noetherian, so that associated
  primes exist).

Route. (a), (b): §6.1 for the `ℤ`-, respectively `ℕ^r`-grading makes the closure graded; a
homogeneous `ctⁿ` integral over the algebra has an equation whose part of degree `kn` is an equation of
`c` over the product ideal. (c): `R[It]` is `G × ℕ`-graded, so §6.1 and the base's §1.4 in degree one.
(d): `Ī` is an ideal (base §1.1). (e): read the degree-`m` part of an equation over `t⁻ⁿS`. (f): a
primary decomposition of `(t⁻ⁿS)‾` contracts to one of `(Iⁿ)‾` by (e); conversely a homogeneous colon
`(t⁻ⁿS)‾ : xtʳ` contracts to `(Iʳ⁺ⁿ)‾ : x` by (e), after localizing at `Q ∩ R`. *Needs:* §6.1; base
§§1.1, 1.4; GroebnerGeometry §4.2; Mathlib `associatedPrimes`, `LaurentPolynomial`,
`MvPolynomial.isIntegral_iff_isIntegral_coeff`.

**Checks.**

- For `I = 0` in a reduced ring, the closure in (a) is `R[t⁻¹]`; in `k[ε]/(ε²)` it contains `εtⁿ` for
  every `n ≥ 1`, since `(0ⁿ)‾ = (ε)`.
- For `R = k[x]`, `I = (x)` and `S = k[xt, t⁻¹]`: `t⁻ⁿS ∩ R = (xⁿ)`.
- In (b), for `r = 2` and `I₁ = I₂ = (x², y²)` in `k[x, y]`: the closure contains `xy·t₁` and
  `x³y·t₁t₂`, since `xy` is a root of `T² − x²y²` and `x³y` a root of `T² − x⁴·x²y²` with
  `x⁴·x²y² ∈ ((x², y²)²)²`; neither element lies in the multi-Rees algebra.

### 6.4 Monomial ideals

Let `k` be a field and `R = k[X₁, …, X_d]` (Mathlib's `MvPolynomial (Fin d) k`). A monomial ideal is
one spanned by monomials; its *exponent set* is the set of exponents of the monomials it contains
(Mathlib's `MvPolynomial.mem_ideal_span_monomial_image` describes membership), and its *Newton
polyhedron* is the convex hull in `ℝ^d` of the exponent set (HS Definitions 1.4.1, 1.4.3, 1.4.7, with
the errata's allowance of `ℚ^d` or `ℝ^d`). Prove:

- (a) a monomial `r` is integral over a monomial ideal `I` exactly when `rⁱ ∈ Iⁱ` for some `i ≥ 1` (the
  discussion before HS Proposition 1.4.2);
- (b) the closure of a monomial ideal is a monomial ideal, whose exponent set is the set of lattice
  points of the Newton polyhedron of `I` (HS Propositions 1.4.2, 1.4.6);
- (c) (Reid–Roberts–Vitulli) if `I, I², …, I^{d−1}` are integrally closed, then `I` is normal (HS
  Theorem 1.4.10, with the errata's proof).

Route. (a) The `ℕ^d`-homogeneous part of degree `n·deg r` of an equation of `r` over `I` is an equation
`rⁿ + Σ bᵢrⁿ⁻ⁱ = 0` with each `bᵢ` a scalar multiple of a product of `i` monomials of `I`; the piece
of that degree is spanned by `rⁿ`, so every nonzero `bᵢrⁿ⁻ⁱ` is a nonzero scalar multiple of `rⁿ`,
and since `rⁿ ≠ 0` at least one `bᵢrⁿ⁻ⁱ` is nonzero; for such an `i`, dividing by `rⁿ⁻ⁱ` gives
`rⁱ ∈ Iⁱ`. (b) Homogeneity of the
closure is §6.3 (c) for the `ℕ^d`-grading; by (a) the exponent condition is a rational convex
combination of exponents of generators. (c) A step to prove is the conic form of Carathéodory's
theorem (HS Theorem A.2.1 in the errata's new version): a combination `Σ aᵢvᵢ`, `aᵢ ≥ 0`, of nonzero
vectors `vᵢ` with non-negative entries equals a combination `Σ bⱼvᵢⱼ`, `bⱼ ≥ 0`, of a linearly
independent subfamily with `Σ bⱼ ≥ Σ aᵢ`. For `I` proper it writes an exponent of a monomial of
`(Iⁿ)‾`, `n ≥ d`, above a combination of at most `d` exponents of generators with coefficients summing
to at least `n`, so one coefficient is at least one; subtracting that generator lands in
`(Iⁿ⁻¹)‾ = Iⁿ⁻¹`. *Needs:* §6.3; Mathlib `MvPolynomial`, `convexHull`.

**Checks.**

- `(X⁴, XY², Y³)‾ = (X⁴, X³Y, XY², Y³)` in `k[X, Y]`: `(3, 1)` lies above the point `(3, 2/3)` of the
  segment from `(4, 0)` to `(1, 2)`, while `(2, 1)` lies below the point `(2, 4/3)` of that segment and
  outside the polyhedron (HS, after Proposition 1.4.6).
- For `d = 1` the hypothesis of (c) is empty: every monomial ideal `(Xⁿ)` of `k[X]` is normal, in
  agreement with §5.4.
- For `d = 2`, (c) says that integrally closed monomial ideals are normal: `(X, Y)²` is; `(X², Y²)` is
  not integrally closed, so (c) says nothing about it.
- The zero ideal has empty exponent set and empty Newton polyhedron, and `0̄ = 0` in the domain `R`.

### 6.5 The integral closure of the Rees algebra in its ring of fractions

Let `R` be a domain with fraction field `K` and integral closure `R̄` in `K`, and `I` an ideal. Prove
that the integral closure of `R[It]` in its fraction field is `⊕ₙ (IⁿR̄)‾tⁿ`, the closures taken in
`R̄`, and that of `R[It, t⁻¹]` is `⊕_{n∈ℤ} (IⁿR̄)‾tⁿ` with `(IⁿR̄)‾ = R̄` for `n ≤ 0` (HS Proposition
5.2.4, corrected here to domains: the printed statement, for any ring, fails for `R = k[ε]/(ε²)` and
`I = 0`, whose total ring of fractions is `R` itself). Consequently, for every `n ≥ 0`,
`(Iⁿ)‾ = t⁻ⁿS′ ∩ R` where `S′` is the integral closure of `S = R[It, t⁻¹]` in its fraction field (HS,
proof of Theorem B.5.1, with Proposition 5.3.2); and for a normal domain `R`, `R[It]` (equivalently
`R[It, t⁻¹]`) is normal exactly when `I` is a normal ideal. For a reduced ring `R` with finitely many
minimal primes `P₁, …, P_s`, the total ring of fractions of `R[It]` is the product of the fraction
fields of the domains `(R/Pᵢ)[I(R/Pᵢ)t]`, and the integral closure of `R[It]` in it is the product of
their closures (HS Corollary 2.1.13, with the discussion opening HS §5.1).

Route. `R̄[IR̄t]` is integral over `R[It]` (an element `r·it`, `r ∈ R̄`, `i ∈ I`, satisfies the equation
of `r` multiplied by powers of `it`), so the two have the same closure in any ring containing both;
by §6.2 the closure of `R̄[IR̄t]` in `R̄[t]` is `⊕ (IⁿR̄)‾tⁿ`. An element of the fraction field integral
over `R[It]` is integral over the principal ideal domain `K[t]`, hence lies in `K[t]`, and its
coefficients `cₙ` satisfy equations over `Iⁿ` with coefficients in `R` (the degree argument of §6.2),
so lie in `R̄`. For the formula `(Iⁿ)‾ = t⁻ⁿS′ ∩ R`, an element of `t⁻ⁿS′ ∩ R` lies in `(IⁿR̄)‾ ∩ R`,
which is `(Iⁿ)‾` by §5.5, and conversely `(Iⁿ)‾ ⊆ (IⁿR̄)‾`. The normality criterion is the case
`R̄ = R`. The reduced case is the product decomposition of total rings of fractions and integral
closures of reduced rings with finitely many minimal primes. *Needs:* §§5.5, 6.2, 6.3; Mathlib
`IsFractionRing`, `integralClosure`, the integral closedness of `K[t]` (a unique factorization
domain).

**Checks.**

- For `R = k[ε]/(ε²)` and `I = 0`: `R[0·t] = R`, whose total ring of fractions is `R`, so its closure
  there is `R`, while the printed formula would add every `εtⁿ`.
- For `R = k[s², s³]` (`s` a variable, `t` the Rees variable) and `I = s²R`: `R̄ = k[s]`, so the
  closure of `R[It]` in its fraction field contains `s` in degree zero, although `s ∉ R`; it is larger
  than the closure `⊕ (Iⁿ)‾tⁿ` in `R[t]` of the base's §1.4. In degree one it is `s²k[s] ∋ s³`, while
  `s³ ∉ I`, so `R[It]` is not normal.
- For `I = 0` in a domain, `R[0·t] = R` and the formula gives `R̄`.

### 6.6 Finiteness of the closure of the Rees algebra and stability

For a Noetherian ring `R` and an ideal `I`, the integral closure filtration `n ↦ (Iⁿ)‾` is an
`I`-filtration of `R` in Mathlib's sense (`Ideal.Filtration`: decreasing, with `I·(Iⁿ)‾ ⊆ (Iⁿ⁺¹)‾`,
base §1.2). Prove that the integral closure of `R[It]` in `R[t]` is a finite `R[It]`-module exactly
when this filtration is stable (Mathlib's `Ideal.Filtration.Stable`), exactly when there is `k` with
`(Iⁿ)‾ = Iⁿ⁻ᵏ(Iᵏ)‾` for all `n ≥ k` (HS Proposition 5.2.5). Route: by the base's §1.4 the closure is
the `R[It]`-module that Mathlib attaches to the filtration (`Ideal.Filtration.submodule`), and
Mathlib's `Ideal.Filtration.submodule_fg_iff_stable` applies, each `(Iⁿ)‾` being finitely generated.
*Needs:* base §§1.2, 1.4; Mathlib `Ideal.Filtration.Stable`, `Ideal.Filtration.submodule_fg_iff_stable`.

**Checks.**

- For `R = k[ε]/(ε²)` and `I = 0` the filtration is `R, (ε), (ε), …`, and `0·(ε) = 0 ≠ (ε)`: not stable,
  matching the base's §3.3 Check that the closure is not finite.
- In `k[[x, y]]` with `I = (x², y²)`: `(Iⁿ)‾ = (x, y)²ⁿ` and `I·(x, y)²ⁿ = (x, y)²ⁿ⁺²` for `n ≥ 1`, so
  stability holds from `n = 1` and fails at `n = 0` (`I·R = I ≠ Ī`).

### 6.7 Smooth base change

For every smooth `R`-algebra `S` (Mathlib's `Algebra.Smooth`) and every ideal `I` of `R`,
`(IS)‾ = Ī·S`, and more generally `((IS)ⁿ)‾ = (Iⁿ)‾·S` for every `n`; in particular
`(I·R[X])‾ = Ī·R[X]`, and for a Noetherian local ring `R`, `(I·R(X))‾ = Ī·R(X)` for the generic residue
extension `R(X)` of DeformationAndDerivedPatchingAlgebra §3.13 (HS Lemma 8.4.2 (9); the argument of HS
Corollary 19.5.2). Route: smooth maps are flat (Mathlib's `Algebra.Smooth.flat`), so
`S ⊗_R (Iⁿ)‾ ≅ (Iⁿ)‾S` and `S ⊗_R R[It] ≅ S[ISt]`. Apply Mathlib's `TensorProduct.toIntegralClosure_bijective_of_smooth`
to the smooth base change `R[It] → S ⊗_R R[It]` and the `R[It]`-algebra `R[t]`: the closure of `S[ISt]`
in `S[t]` is `S ⊗_R ⊕(Iⁿ)‾tⁿ = ⊕ (Iⁿ)‾S tⁿ`, and the base's §1.4 over `S` reads off degree `n`. `R(X)` is
a localization of the smooth `R[X]`, so §5.2 applies. *Needs:* §5.2; base §1.4; Mathlib
`Algebra.Smooth`, `Algebra.Smooth.flat`, `TensorProduct.toIntegralClosure_bijective_of_smooth`;
DeformationAndDerivedPatchingAlgebra §3.13.

**Checks.**

- Flatness is not enough: `k[X², Y²] ⊆ k[X, Y]` is free, and `(X², Y²)` is integrally closed in
  `k[X², Y²]` (a maximal ideal), but its extension `(X², Y²)k[X, Y]` is not (`XY`; HS, introduction to
  Chapter 19).
- For `S = R[X]` and `I = (x², y²) ⊆ k[x, y]`: `(I·S)‾ = (x, y)²S`, the extension of `Ī`.

### 6.8 Multi-Rees algebras of fractional modules

Let `A` be a domain with fraction field `K`, `J` a finite set and `M_j` (`j ∈ J`) nonzero `A`-submodules of
`K`, with `M_j⁰ = A`. Let `A[M_j t_j : j ∈ J]` be the subring of the polynomial ring `K[t_j : j ∈ J]`
generated by `A` and the `M_j t_j`; for ideals it is the multi-Rees algebra of §6.3 (b). Prove:

- (a) it is `ℕ^J`-graded by degree in the `t_j`, with degree-`d` part `(∏_j M_j^{d_j})·t^d`;
- (b) if `R ⊇ A` is a local subring of `K` with `R·M_j = R·g_j` and `g_j ≠ 0` for every `j`, then
  `R[M_j t_j : j ∈ J] = R[g_j t_j : j ∈ J]`, a polynomial ring over `R` in the algebraically independent
  `g_j t_j`.

Route. (a): the generators are homogeneous of degree `0` or a unit vector, products of homogeneous
elements are homogeneous, the degree-`d` products span `(∏_j M_j^{d_j})·t^d`, and the monomials `t^d` are
linearly independent over `K`, so the sum is direct (Mathlib's `MvPolynomial`, `DirectSum.Decomposition`).
(b): `M_j t_j ⊆ R·g_j t_j`; conversely `g_j ∈ R·M_j`, so `g_j t_j` is an `R`-linear combination of
elements of `M_j t_j`. The `g_j t_j` are algebraically independent over `K` because the `t_j` are.
*Needs:* §6.3; Mathlib `MvPolynomial`, `DirectSum.Decomposition`, `Algebra.adjoin`.

**Checks.**

- For `A = k[x, y]` and `M = (x, y)`, the degree-`2` part is `(x, y)²t²`. Over
  `R = k[x, y/x]_{(x, y/x)}`, `R[Mt] = R[xt]`; over `R = k[x, y]_{(x, y)}`, `R[(x, y)t]` has degree-one
  part `(x, y)R·t`, which is not `R·gt` for any `g`, as `(x, y)R` is not principal.
- For `A = M = k[x]`, `R = k[x]_{(x)}` and `g = (1 + x)⁻¹`, `R·M = R·g = R` while `g ∉ M`, and
  `R[Mt] = R[t] = R[gt]`.

### 6.9 Stable large powers and normal charts

Prove:

- (a) let `A` be a Noetherian ring and `𝔦` an ideal containing a nonzerodivisor; there is `N` with
  `(𝔦^{d+m} : 𝔦^m) = 𝔦^d` for every `d ≥ N` and every `m ≥ 0`;
- (a′) with `A`, `𝔦` and `N` as in (a), let `d ≥ N` and `x ∈ A`; if every member `g` of some generating set
  of `𝔦` has `g^m·x ∈ 𝔦^{d+m}` for some `m ≥ 0`, then `x ∈ 𝔦^d`; in particular this holds for every nonzero
  ideal `𝔦` of a Noetherian domain;
- (b) let `A` be a Noetherian domain with fraction field `K` and `𝔦 ≠ 0` an ideal, and for nonzero
  `g ∈ 𝔦` let `A[𝔦/g]` be the subring of `K` generated by `A` and the `x/g`, `x ∈ 𝔦`; if every `A[𝔦/g]`
  is integrally closed, then `𝔦^d` is integrally closed (IntegralClosureOfIdealsAndReductions §1.1) for
  every `d ≥ N`, with `N` as in (a).

Route. (a): the associated graded ring `G = ⊕ 𝔦ⁿ/𝔦ⁿ⁺¹` is a quotient of the Noetherian Rees algebra
(Mathlib's `reesAlgebra`); its ideal `H` of elements killed by a power of `G₊` is killed by `G₊^c` and
generated in degrees at most `D`, and `G` is generated by `G₁` over `G₀`, so `H_n = 0` for
`n ≥ n₁ = D + c`. For a nonzerodivisor `a ∈ 𝔦`, Artin–Rees (Mathlib's `Ideal.exists_pow_inf_eq_pow_smul`)
gives `c′` with `𝔦ⁿ ∩ a·A ⊆ a·𝔦^{n−c′}` for `n ≥ c′`, so `x·a ∈ 𝔦ⁿ⁺¹` implies `x ∈ 𝔦^{n+1−c′}`. For
`n ≥ N = n₁ + c′` and `x·𝔦 ⊆ 𝔦ⁿ⁺¹` this gives `x ∈ 𝔦^{n₁}`; if `x ∈ 𝔦^m ∖ 𝔦^{m+1}` with `n₁ ≤ m < n`,
the initial form of `x` is killed by `G₁`, hence by `G₊`, and lies in `H_m = 0`, a contradiction; so
`(𝔦ⁿ⁺¹ : 𝔦) = 𝔦ⁿ`, and induction on `m` gives (a). (a′): `A` being Noetherian, finitely many members
`g₁, …, g_s` of the generating set generate `𝔦`, and since `g^m·x ∈ 𝔦^{d+m}` gives `g^{m+1}·x ∈ 𝔦^{d+m+1}`,
one `m ≥ 1` serves them all. Every product of `s(m − 1) + 1` of the `g_i` has some `g_i^m` as a factor, so
`𝔦^{s(m−1)+1}·x ⊆ 𝔦^{d+s(m−1)+1}`, and `x ∈ 𝔦^d` by (a). (b): let `x` be integral over `𝔦^d` and `g ∈ 𝔦`
nonzero. The chart `C = A[𝔦/g]` has `𝔦·C = g·C`, and dividing an equation of `x` over `𝔦^d` of degree `n`
by `g^{dn}` shows `x/g^d` integral over `C`, so `x/g^d ∈ C = ⋃_m 𝔦^m/g^m` and `g^m·x ∈ 𝔦^{d+m}` for some
`m`. The nonzero elements of `𝔦` generate it, so `x ∈ 𝔦^d` by (a′). *Needs:*
IntegralClosureOfIdealsAndReductions §1.1; Mathlib `reesAlgebra`, `Ideal.exists_pow_inf_eq_pow_smul`,
`IsIntegrallyClosed`.

**Checks.**

- In `A = k[ε]/(ε²)` with `𝔦 = (ε)`, `(𝔦^{d+1} : 𝔦) = (ε)` while `𝔦^d = 0` for `d ≥ 2`, so (a) needs the
  nonzerodivisor. So does (a′): for `d ≥ 2`, `g = ε` and `x = ε` have `g·x = 0 ∈ 𝔦^{d+1}`, while `x ∉ 𝔦^d`.
- In `A = k[x, y]` with `𝔦 = (x², y²)`, the chart `k[x, y, y²/x²]` contains `(y/x)²` but not `y/x`, and
  for every `d ≥ 1` the element `x^{2d−1}y` is integral over `𝔦^d`, since its square is
  `(x²)^{2d−1}·y² ∈ 𝔦^{2d}`. But `x^{2d−1}y ∉ 𝔦^d`: `𝔦^d` is generated by the monomials
  `x^{2(d−j)}y^{2j}`, `0 ≤ j ≤ d`, and `x^{2d−1}y` is divisible by none of them, since `j = 0` needs
  `x`-exponent at least `2d` and `j ≥ 1` needs `y`-exponent at least `2`. So no power of `𝔦` is integrally
  closed, and (b) needs normal charts.
- For `A = k[x, y]` and `𝔦 = (x, y)`, the charts at `x` and `y` are the polynomial rings `k[x, y/x]` and
  `k[x/y, y]`. The chart at any other nonzero `g ∈ 𝔦` is the ring of the open set of the blow-up of the
  origin where `g` generates the pulled-back ideal, so it is the intersection inside `k(x, y)` of these two
  charts with `g/x` and `g/y` inverted. It is integrally closed but need not be a polynomial ring: the chart
  at `x²` is `k[x, x⁻¹, y]`, in which `x` is a unit that is not a constant. So (b) applies, and indeed every
  power of `𝔦` is integrally closed.

### Examples

- For `I = (x², y²)` in `k[x, y]`, the closure of `R[It, t⁻¹]` in `R[t, t⁻¹]` is
  `⊕_{n≤0} Rtⁿ ⊕ ⊕_{n≥1} (x, y)²ⁿtⁿ`.
- For the monomial ideal `(X³, XY, Y²)` of `k[X, Y]`, the Newton polyhedron has the two non-coordinate
  edges on `a + b = 2` and `a + 2b = 3`, and the ideal is integrally closed; §12.9 reads its Rees
  valuations off these edges.

### Dependencies

Layer 5; base §§1.1, 1.2, 1.4; GroebnerGeometry §4.2; DeformationAndDerivedPatchingAlgebra §3.13; Tau
Ceti `TauCeti.coeffSubalgebra`; Mathlib `GradedRing`, `LaurentPolynomial`, `MvPolynomial`,
`Ideal.Filtration`, `Algebra.Smooth`, `TensorProduct.toIntegralClosure_bijective_of_smooth`.

## Layer 7: valuations and the valuative criterion

### 7.1 Valuation rings and discrete valuation rings over a ring

Collect the existence statements the criterion needs.

- (a) For a domain `R` with fraction field `K` and a prime `P`, there is a valuation ring `V` between `R`
  and `K` whose maximal ideal contracts to `P` (HS Theorem 6.4.2): apply Mathlib's
  `LocalSubring.exists_le_valuationSubring` to the local subring `R_P` of `K`.
- (b) A valuation ring is Noetherian exactly when it is a field or a discrete valuation ring, exactly
  when its value group is trivial or isomorphic to `ℤ` (HS Proposition 6.3.4, Corollary 6.3.5): Mathlib's
  `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` and `IsDiscreteValuationRing.TFAE`.
- (c) For a Noetherian local domain `R` that is not a field and a finitely generated field extension
  `L` of its fraction field, there is a discrete valuation ring with fraction field `L` dominating `R`
  (Stacks, Lemma 10.119.13, tag 00PH); hence for a Noetherian domain `R` and a nonzero prime `P` there
  is a discrete valuation ring between `R` and `K` with centre `P` (HS Theorem 6.4.3). Route (Stacks):
  adjoin a transcendence basis and localize to reduce to `L/K` finite; dominate `R` by a
  one-dimensional Noetherian local domain essentially of finite type over it (Stacks, Lemma 10.119.1,
  tag 00P8); its integral closure in `L` is Noetherian by Krull–Akizuki, and its localization at a
  prime over the maximal ideal is a discrete valuation ring.

*Needs:* Mathlib `LocalSubring.exists_le_valuationSubring`, `IsDiscreteValuationRing.TFAE`,
`tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain`, `Ideal.exists_ideal_over_prime_of_isIntegral`;
Tau Ceti `TauCeti.IsIntegralClosure.isNoetherianRing` (Krull–Akizuki).

**Checks.**

- A field has no discrete valuation ring between it and itself: (c) needs `R` not a field, and the
  Noetherian valuation rings over a field `κ` are `κ` alone.
- For `R = k[x, y]` and `P = (x, y)`, the `(x, y)`-adic order valuation and the monomial valuation with
  `v(x) = 1`, `v(y) = 2` both give discrete valuation rings with centre `P`; (c) asserts existence, not
  uniqueness.

### 7.2 Ideals of valuation rings

Let `R` be a domain with fraction field `K`, `V` a valuation ring between `R` and `K`, and `I` an ideal
of `R`. Then `IV = ĪV = (IV)‾`; every ideal of a valuation ring is integrally closed (HS Proposition
6.8.1). Consequently, for every ring map `φ : R → V` to a valuation ring and every ideal `𝔞` of `V`, the
ideal `φ⁻¹(𝔞)` is integrally closed; in particular the ideals `{r : v(φ(r)) ≥ γ}` (preimages of
Mathlib's `Valuation.leIdeal`, written there as `v(φ(r)) ≤ γ` in multiplicative notation) and every
intersection of such ideals are integrally closed (HS Proposition 6.8.1 with Remark 1.1.3 (8)).
Route: a finitely generated ideal `J` of `V` is principal, generated by an element of `J` of least
value (HS Lemma 6.3.2), and `V` is integrally closed, so §5.4 (a) applies to an equation over a
finitely generated `J ⊆ IV`. *Needs:* §§5.1, 5.4; Mathlib `ValuationRing`, `ValuationSubring`,
`Valuation.leIdeal`.

**Checks.**

- In `ℤ_(p)` every ideal `pⁿℤ_(p)` is integrally closed; in `ℤ`, `{r : v_p(r) ≥ 2} = (p²)`.
- The ideal `{r ∈ k[x, y] : ord(r) ≥ 2} = (x, y)²` for the `(x, y)`-adic order valuation is integrally
  closed, while `(x², y²)` is not of this form for any valuation.

### 7.3 The valuative criterion

- (a) For a domain `R` with fraction field `K` and an ideal `I`, `Ī` is the intersection of the
  `IV ∩ R` over all valuation rings `V` between `R` and `K` (HS Proposition 6.8.2).
- (b) For every ring `R`, ideal `I` and `r ∈ R`, the following are equivalent: `r ∈ Ī`; `φ(r) ∈ φ(I)V`
  for every ring map `φ` from `R` to a valuation ring `V`; for every minimal prime `P` and every
  valuation ring `V` between `R/P` and `κ(P)`, the image of `r` lies in `IV` (the first and third
  conditions are HS Theorem 6.8.3 (1) and (2); the second, with all ring maps, is proved here). The equivalence of the first two conditions, with `V`
  ranging over the valuation rings in the universe of `R` (which contains every `κ(P)`), is
  `mem_idealIntegralClosure_iff_forall_valuationRing`.
- (c) If `R` is Noetherian, it suffices in (b) to take, for each minimal prime `P`, the Noetherian
  valuation rings between `R/P` and `κ(P)`, namely `κ(P)` and the discrete valuation rings (HS Theorem
  6.8.3 (3), corrected here: the printed version takes the discrete valuation rings only and fails
  for `R` a field, `I = 0`, `r = 1`, where there are none). Equivalently, for ideals `J` and `I` of a
  Noetherian ring, `J ⊆ Ī` exactly when `JV ⊆ IV` for every ring map from `R` to a field or a discrete
  valuation ring (HS, Table of basic properties, (11)). For `J = (r)` this is
  `mem_idealIntegralClosure_iff_forall_isNoetherianRing_valuationRing`.
- (d) If `R` is a Noetherian domain that is not a field, `Ī` is the intersection of the `IV ∩ R` over the
  discrete valuation rings `V` between `R` and `K` whose maximal ideal contracts to a maximal ideal of
  `R` (HS Proposition 6.8.4, with the hypothesis "not a field" added for the same reason).

Route. (a): `⊆` by §7.2. For `0 ≠ r` in the intersection, put `S = R[I/r] ⊆ K`; every valuation ring
containing `S` has `IV ⊆ rV` and `r ∈ IV`, so `(I/r)S` lies in no maximal ideal of a valuation ring
containing `S`, hence (§7.1 (a)) in no prime of `S`: `(I/r)S = S`, and `1 = Σ aᵢ/rⁱ`, `aᵢ ∈ Iⁱ`,
multiplied by `rⁿ` is an equation of `r` over `I`. (b): ring map ⇒ minimal primes is a special case;
the closure maps into `IV` by persistence and §7.2; minimal primes ⇒ closure by (a) and the base's
§1.5. (c), (d): the same argument with §7.1 (c) applied to the Noetherian domain `S` (localized at a
maximal ideal containing `m S + (I/r)S` for (d), after localizing `R` at its maximal ideals by §5.2);
when `I ⊆ P` the field `κ(P)` gives `IV = 0` and forces `r ∈ P`. *Needs:* §§5.1, 5.2, 7.1, 7.2; base
§1.5; Mathlib `ValuationSubring`, `minimalPrimes`.

**Checks.**

- The corrections are needed: for `R = k` a field, `I = 0`, `r = 1`, no discrete valuation ring lies
  between `k` and `k`, so the printed (3) and the printed 6.8.4 would give `1 ∈ 0̄`; with `κ(P) = k`
  included, `0·k = 0 ∌ 1`.
- `xy ∈ (x², y²)‾` in `k[x, y]`: for every valuation, `v(xy) = (v(x²) + v(y²))/2 ≥ min(v(x²), v(y²))`.
- `x ∉ (x², y²)‾`: the `(x, y)`-adic order valuation has `v(x) = 1 < 2 = v((x², y²))`.

### 7.4 Values of valuations on ideals

Let `R` be a domain, `v` a valuation of its fraction field nonnegative on `R`, and `I` an ideal on which
`v` attains its minimum `v(I)` (always when `I` is finitely generated or `v` is discrete). Then
`v(Iⁿ) = n·v(I)` for every `n ≥ 1`, and `v` attains its minimum on `Ī`, with `v(Ī) = v(I)` (HS Definition
6.8.9, Proposition 6.8.10). Route: from `rⁿ = −Σ aᵢrⁿ⁻ⁱ`, `n·v(r) ≥ min(i·v(I) + (n − i)v(r))`, so
`v(r) ≥ v(I)` for some `i > 0`. *Needs:* base §1.1; Mathlib `Valuation`.

**Checks.**

- `I = 0`: `v(0) = ∞` and `0̄ = 0` in a domain; at `n = 0`, `v(I⁰) = v(R) = 0` while `0·∞` has no value,
  so the power formula is stated for `n ≥ 1`.
- `I = (x², y²)`, `v` the `(x, y)`-adic order: `v(I) = 2 = v(Ī)`, attained at `xy ∈ Ī ∖ I`.

### 7.5 Consequences of the valuative criterion

Prove (HS Corollaries 6.8.5, 6.8.7, Proposition 6.8.8, Corollaries 6.8.11, 6.8.12, Proposition
6.8.14):

- (a) for a Noetherian local ring `(R, m)`, `Ī = ⋂ₙ (I + mⁿ)‾`;
- (b) for a domain `R`, a nonzero finitely generated ideal `I = (a₁, …, a_d)`, any ideal `J` and `n ≥ 0`:
  `(JIⁿ)‾ : Iⁿ = ⋂ᵢ ((JIⁿ)‾ : aᵢⁿ) = J̄` (with the errata: no Noetherian hypothesis, `I ≠ 0`);
- (c) for a Noetherian ring `R`, `Ass(R/(Iⁿ)‾) ⊆ Ass(R/(Iⁿ⁺¹)‾)` for every `n ≥ 0`;
- (d) for a Noetherian ring `R`, `r ∈ Ī` exactly when there is `n` with `rᵐ ∈ Iᵐ⁻ⁿ` for all `m > n`;
- (e) for a Noetherian ring `R`, `r ∈ Ī` exactly when some `c` in no minimal prime has `crᵐ ∈ Iᵐ` for
  infinitely many `m`; then some such `c′` has `c′rᵐ ∈ Iᵐ` for all large `m`;
- (f) for a Noetherian domain `R`, the integral closure of `R` in its fraction field is the
  intersection of the Noetherian valuation rings containing `R` (the intersection over all valuation
  rings containing `R` is Mathlib's `iInf_valuationSubring_superset`).

Route. (a): for `r ∉ Ī` the base's §1.5 gives a minimal prime `P` with the image of `r` outside the
closure of `I(R/P)`. If `R/P` is not a field, (d) of §7.3 for the local domain `R/P` gives a discrete
valuation ring `V` centred on `m` with `r ∉ IV`, and then `r ∉ (I + mⁿ)V` once `n·v(m) > v(r)`; if `R/P`
is a field, `m = P` is minimal, `R` is Artinian and `mⁿ = 0` for large `n`. (b): a valuation ring `V` has
`IV = aᵢV` for some `i`; then (a) of §7.3. (c): for `n = 0` the left side is empty. For `n ≥ 1` and
`P = (Iⁿ)‾ : x`, localize at `P`. If `P` is a minimal prime, it contains `I`, so it is minimal over
`(Iⁿ⁺¹)‾` and associated to it. If `P` has positive height, either `Ix ⊄ (Iⁿ⁺¹)‾` and `P` is associated to
`(Iⁿ⁺¹)‾`, or else `x ∈ (Iⁿ)‾` by the base's §1.5: modulo each minimal prime `p` not containing `I` by
(b), and modulo each minimal prime `p ⊇ I` because `Px ⊆ (Iⁿ)‾ ⊆ p` with `P ⊄ p` gives `x ∈ p`; and
`P ≠ R` excludes `x ∈ (Iⁿ)‾`. (d): if `r ∈ Ī`, `I` is a reduction of `I + (r)` (HS Proposition 1.1.7);
conversely compare values on discrete valuation rings. (e): choose `c = d + e` with `d ∈ Iⁿ` outside the
minimal primes not containing `I` and `e` killing a power of the intersection of the others; conversely
`v(c) ≥ m(v(I) − v(r))` for infinitely many `m`. (f): `a/b` in every Noetherian valuation ring
containing `R` means `a ∈ (b)‾` by §7.3 (c), and an equation of `a` over `(b)` divided by `bⁿ` is an
equation of `a/b` over `R`. *Needs:* §§5.2, 7.1–7.4; base §§1.1, 1.3, 1.5; Mathlib
`associatedPrimes`, `iInf_valuationSubring_superset`.

**Checks.**

- (b) needs `I ≠ 0`: for `I = 0`, `(J·0)‾ : 0 = R`.
- (e) needs `c` outside the minimal primes: `c = 0` satisfies `crᵐ ∈ Iᵐ` for every `r`.
- (d) in `k[x, y]` with `I = (x², y²)`, `r = xy`: `(xy)ᵐ ∈ Iᵐ⁻¹` for all `m ≥ 1`, since `xᵐyᵐ` is
  divisible by `x^{2a}y^{2b}` with `a + b = m − 1`.
- (a) in `k[[x]]` with `I = 0`: `(0 + (xⁿ))‾ = (xⁿ)` and the intersection is `0 = 0̄`.

### 7.6 The asymptotic Samuel function

For a ring `R`, an ideal `I` and `x ∈ R`, the sequence `ord_I(xⁿ)/n`, `n ≥ 1`, converges in `[0, ∞]` to
its supremum `v̄_I(x)` (Lejeune-Jalabert–Teissier, Lemme 0.2.1, Remarque 0.2.2, Définition 0.2.3; for
Noetherian `R`, HS Lemma 6.9.2 and Definition 6.9.3). The supremum is the definition,
`asymptoticSamuelFunction I x`, with `ord_I = idealOrder I`; the convergence is the theorem. Prove the laws `v̄_I(xᵏ) = k·v̄_I(x)` for `k ≥ 1`,
`v̄_I(xy) ≥ v̄_I(x) + v̄_I(y)`, `v̄_I ≥ ord_I`, and `v̄_I = ∞` when `I = R`. For a Noetherian ring `R`,
`r ∈ R` and `c ∈ ℕ`: `r ∈ (I^c)‾` exactly when `v̄_I(r) ≥ c` (HS Corollary 6.9.1 with Lemma 6.9.2; for
`r = 0` both sides hold): `natCast_le_asymptoticSamuelFunction_iff`. Route: `ord_I` is superadditive, `ord_I(x^{i+j}) ≥ ord_I(xⁱ) + ord_I(xʲ)`, so
the limit exists and is the supremum (Fekete). For the criterion: if `r ∈ (I^c)‾`, `rᵐ ∈ (I^c)ᵐ⁻ⁿ⁺¹` for
large `m` (base §1.3); conversely compare with discrete valuations and apply §7.3 (c). *Needs:* §7.3; base
§1.3; Mathlib `ENNReal`, `Filter.Tendsto`.

**Checks.**

- In `k[x]` with `I = (x²)`: `ord_I(xⁿ) = ⌊n/2⌋` and `v̄_I(x) = 1/2`, while `ord_I(x) = 0`: `v̄_I` can
  exceed `ord_I`, and `x ∈ (I^c)‾` only for `c = 0`.
- Without the Noetherian hypothesis `v̄_I` can be irrational: in the monoid algebra `ℤ[X^{ℝ≥0}]` with
  `I = (X)`, `ord_I(X^λ) = ⌊λ⌋` and `v̄_I(X^λ) = λ` (Lejeune-Jalabert–Teissier, Exemple 0.2.4).
  For Noetherian rings the values are rational or `∞` (§12.3).
- A nilpotent `x` has `v̄_I(x) = ∞` and lies in every `(I^c)‾`; for proper `I`, `v̄_I(x⁰) = v̄_I(1) = 0`,
  since `ord_I(1) = 0`, so the power law is stated for `k ≥ 1`.

### Examples

- In `k[x, y]` with `I = (x², y²)`: `v̄_I(x^a y^b) = (a + b)/2`, the value of the unique Rees valuation
  `ord_{(x, y)}` divided by `ord_{(x, y)}(I) = 2` (§12.3).

### Dependencies

Layers 5–6; base §§1.1–1.5; Mathlib `ValuationSubring`, `LocalSubring.exists_le_valuationSubring`,
`iInf_valuationSubring_superset`, `IsDiscreteValuationRing`, `Valuation.leIdeal`; Tau Ceti
`TauCeti.IsIntegralClosure.isNoetherianRing`.

## Layer 8: heights, the dimension formula and dimensions of Rees algebras

### 8.1 The dimension inequality and the dimension formula

- (a) Let `R ⊆ S` be domains with `R` Noetherian and `S` a finitely generated `R`-algebra, `Q` a prime of
  `S` and `P = Q ∩ R`. The inequality `ht Q + trdeg_{κ(P)} κ(Q) ≤ ht P + trdeg_R S` is
  DeformationAndDerivedPatchingAlgebraPartII §K3.6's finite-type height inequality (Stacks, Lemma
  10.113.1, tag 02IJ; HS Theorem B.2.5). Prove that equality holds when `R` is universally catenary
  (HS Theorem B.3.2).
- (b) (Cohen) The inequality holds for every domain `S` containing the Noetherian domain `R`, finitely
  generated or not, with heights and transcendence degrees in `ℕ ∪ {∞}` (HS Theorem B.2.5).
- (c) A Noetherian domain `R` *satisfies the dimension formula* when equality holds in (a) for every
  finitely generated extension domain `S` and every prime `Q` of `S` (HS Definition B.3.3):
  `SatisfiesDimensionFormula R`, which takes `S` in the universe of `R` (every finitely generated
  `R`-algebra is isomorphic to one there), relates `κ(P)` and `κ(Q)` by Mathlib's
  `Ideal.ResidueField.map` and compares the two sides as cardinals. Prove: a
  universally catenary Noetherian domain satisfies it (this is (a)); every localization of a finitely
  generated extension domain of `R` satisfies it when `R` does (HS Lemma B.3.4, for the algebras
  containing `R`; the quotients of `R` and all finitely generated `R`-algebras that are domains follow
  from Ratliff's theorem, §12.5 (c)); a complete local domain satisfies it (HS Corollary B.3.7),
  complete Noetherian local rings being universally catenary (SchemeAndStackFoundations §0.21,
  *excellent_examples*).

Route. (a): for the equality, run the induction on the number of generators that proves the
inequality (HS, proof of Theorem B.2.5, with Theorem B.3.2), every finitely generated `R`-algebra being
catenary and transcendence degree being additive in towers. For `S = R[x]` a polynomial ring the flat
dimension formula (Mathlib's `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`) gives equality;
for `S = R[x]/𝔫` with `𝔫 ≠ 0`, `𝔫` has height one, and as `R[x]` is catenary every prime `Q′ ⊇ 𝔫` of
`R[x]` has `ht Q′ = ht(Q′/𝔫) + 1`, so equality passes from `R[x]` to `S`. (b): a chain of length `h`
below `Q` and `t` elements of `S` independent modulo `Q` lie in a finitely generated subalgebra, to which
the inequality of (a) applies. (c): a finitely generated extension domain of `S_W` is `T_W` for a
finitely generated extension domain `T ⊇ S`; for a prime `Q` of `T_W`, subtract the formula for `R` at
`Q ∩ S` from the formula for `R` at `Q ∩ T`, transcendence degree being additive in towers. *Needs:*
DeformationAndDerivedPatchingAlgebraPartII §K3.6 (the finite-type height inequality); Mathlib
`Ideal.height`, `Algebra.trdeg`,
`Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`; Tau Ceti
`TauCeti.Excellence.IsUniversallyCatenary`,
`TauCeti.Excellence.IsUniversallyCatenary.isCatenary_of_finiteType`; SchemeAndStackFoundations §§0.16,
0.21.

**Checks.**

- For `R = k` a field and `S = k[x, y]`, `Q = (x)`: `ht Q + trdeg κ(Q) = 1 + 1 = 0 + 2`.
- For `R = k[x]`, `S = k[x, y]/(xy − 1) = k[x, x⁻¹]` and `Q = (x − 1)`: `P = (x − 1)` in `R`, and
  `1 + 0 = 1 + 0`, while `trdeg_R S = 0`.
- In (b) the extension need not be finitely generated: for `R = k[x]` and `S = k[x]_{(x)}`, `Q = xS`
  gives `1 + 0 ≤ 1 + 0`.

### 8.2 Dimensions of Rees algebras and associated graded rings

- (a) For a Noetherian ring `R` and an ideal `I`, `dim R` is finite exactly when `dim R[It]` is, exactly
  when `dim R[It, t⁻¹]` is; then `dim R[It, t⁻¹] = dim R + 1`, and `dim R[It] = dim R + 1` if `I` lies
  outside some prime `P` with `dim R/P = dim R`, and `dim R[It] = dim R` otherwise. For a Noetherian
  local ring `(R, m)` and `I ⊆ m`, the ideal of `R[It, t⁻¹]` generated by `m`, `It` and `t⁻¹` is maximal of
  height `dim R + 1` (HS Theorem 5.1.4).
- (b) For a Noetherian local ring `(R, m)` and a proper ideal `I`: `ℓ(I) ≤ dim gr_I(R) = dim R`, and
  `dim gr_I(R)` is the height of the maximal ideal of `gr_I(R)` generated by `m/I` and the elements of
  positive degree (HS Proposition 5.1.6, with the errata's correction of that ideal).
- (c) For a Noetherian local ring `(R, m)` and an ideal `I`, `ℓ(I)` is the maximum of `ℓ(I(R/P))` over the
  minimal primes `P` (HS Proposition 5.1.7).

Route. The minimal primes of both Rees algebras are the contractions of the `P·R[t, t⁻¹]`, `P` minimal
in `R`, and the quotients are the Rees algebras of `I(R/P)` (HS, opening of §5.1); so one may assume
`R` a domain. The upper bound `dim R[It] ≤ dim R + 1` is DeformationAndDerivedPatchingAlgebraPartII
§K3.6's bound for the dimension of a Rees algebra, and the finite-type height inequality of the same
section (§8.1 (a)) bounds heights in the finitely generated `R`-algebra `R[It, t⁻¹]` by `ht(Q ∩ R) + 1`;
`ItR[It]` (for `I ≠ 0`) and the localization at `t⁻¹` give the lower bounds; a saturated chain up to `m`
lifts and is extended by `t⁻¹`. (b): `gr_I(R)` is `R[It, t⁻¹]/t⁻¹` with `t⁻¹` a nonzerodivisor, and `F_I`
is a quotient of `gr_I(R)`. (c): the minimal primes of `F_I` come from those of `R[It]`. *Needs:* §8.1;
DeformationAndDerivedPatchingAlgebraPartII §K3.6; GroebnerGeometry §4.2; base, Conventions
(`fibreCone`, `analyticSpread`); Mathlib `ringKrullDim`, `Ideal.height`.

**Checks.**

- `I = R`: `gr_R(R) = R/R = 0 ⊕ 0 ⊕ ⋯` is the zero ring, so (b) needs `I` proper; and `ℓ(R) = 1`.
- `R = k[x, y]/(xy)` (localized at the origin), `I = (x)`: `I` lies outside the minimal prime `(y)`, with
  `dim R/(y) = 1 = dim R`, so `dim R[It] = 2`; for `I = 0`, `dim R[0t] = dim R = 1`.
- `ℓ(m) = 2` for `k[[x, y]]` and `ℓ(m) = 1` for `k[[x, y]]/(xy)`, the maximum over its minimal primes
  `(x)` and `(y)` of `ℓ = 1`.

### 8.3 Graded Noether normalization

Let `k` be a field and `A` a finitely generated `ℕ`-graded `k`-algebra with `A₀ = k`. There are
algebraically independent homogeneous elements `x₁, …, x_m` of one common degree such that `A` is integral
over `k[x₁, …, x_m]`, and `m = dim A`; if `k` is infinite and `A` is generated in degree one, the `xᵢ` may
be taken in degree one (HS Theorem 4.2.3). Route: choose homogeneous `xᵢ` of positive degree successively
avoiding the minimal primes over `(x₁, …, x_{i−1})`, as long as possible (homogeneous prime avoidance, HS
Theorem A.1.3, the associated primes of a graded module being graded, HS Corollary A.3.2), and raise them
to a common degree; the irrelevant ideal is then the radical of `(x₁, …, x_m)` (a minimal prime over it
other than the irrelevant ideal would let the sequence continue), so `A/(x₁, …, x_m)` is
finite-dimensional over `k`, and lifts of a homogeneous `k`-basis of it generate `A` as a `k[x]`-module,
by induction on the degree (the graded Nakayama lemma). So `A` is integral over `k[x]`, and the dimension
count over a field (Tau Ceti `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, Mathlib
`MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`) forces independence. For infinite `k`, the
linear Noether normalization of SchemeAndStackFoundations §0.7a. *Needs:* Mathlib `GradedAlgebra`,
`HomogeneousIdeal`, `associatedPrimes`; Tau Ceti `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`;
SchemeAndStackFoundations §0.7a.

**Checks.**

- Over `𝔽₂`, `A = 𝔽₂[X, Y]/(XY(X + Y))` has no degree-one `x₁` with `A` finite over `𝔽₂[x₁]` (each of the
  three linear forms divides `XY(X + Y)`, so `A/(x₁)` is infinite), but `x₁ = X² + XY + Y²` works: it is
  irreducible over `𝔽₂` and coprime to `XY(X + Y)`.
- `A = k`: `m = 0` and the empty family.
- `A = k[X, Y]` with `deg X = 1`, `deg Y = 2`: the elements `X`, `Y` raised to the common degree two give
  `X²`, `Y`, and `A = k[X², Y] ⊕ X·k[X², Y]` is finite over `k[X², Y]` with `A/(X², Y) = k ⊕ kX`; but the
  irrelevant ideal `(X, Y)` is not integral over `(X², Y)`, since the image of `X` in `k[X] = A/(Y)` is not
  in `(X²)`, which is integrally closed by §5.4 (a). Only the radicals agree.

### Examples

- For `R = k[[x, y]]` and `I = (x², y²)`: `R[It]` has dimension `3`, `gr_I(R) ≅ k[[x, y]]/(x², y²)[X, Y]`
  has dimension `2 = dim R`, and `F_I ≅ k[X, Y]` has dimension `ℓ(I) = 2`.

### Dependencies

Layers 5–6; base, Conventions; DeformationAndDerivedPatchingAlgebraPartII §K3.6; GroebnerGeometry §4.2;
SchemeAndStackFoundations §§0.7a, 0.16, 0.21; Mathlib `Ideal.height`, `Algebra.trdeg`, `ringKrullDim`;
Tau Ceti `TauCeti.Excellence.IsUniversallyCatenary`,
`TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`.

## Layer 9: reductions, superficial elements and the analytic spread

### 9.1 Reductions

For ideals `J ⊆ I` of a ring `R`, prove (HS Proposition 1.2.4 (2), Proposition 8.1.1, Lemma 8.1.3,
Lemma 8.1.4, Proposition 8.1.5, Proposition 8.1.7, Lemma 8.1.8, Lemma 8.1.10):

- (a) if `J ⊆ K ⊆ I` and `J` is a reduction of `I`, so is `K` (the composition of reductions is a step of
  the base's §1.1 route);
- (b) reductions localize; if `R` is Noetherian, `J` is a reduction of `I` exactly when `J_M` is a
  reduction of `I_M` for every maximal ideal `M`;
- (c) for every ring map `R → S`, `JS` is a reduction of `IS`; if `S` is faithfully flat and `JS` is a
  reduction of `IS`, then `J` is a reduction of `I`;
- (d) if `R` is Noetherian, `J` is a reduction of `I` exactly when `J(R/P)` is a reduction of `I(R/P)`
  for every minimal prime `P`;
- (e) for `J = (a₁, …, a_k)` and `m ≥ 1`: if `J` is a reduction of `I`, so are `Jᵐ` and `(a₁ᵐ, …, a_kᵐ)`
  of `Iᵐ`; conversely if either is a reduction of `Iᵐ`, then `J` is a reduction of `I`;
- (f) if `J₁` is a reduction of `I₁` and `J₂` of `I₂`, then `J₁ + J₂` is a reduction of `I₁ + I₂` and
  `J₁J₂` of `I₁I₂`;
- (g) if `R` is Noetherian with Jacobson radical `𝔧`, `J, J′ ⊆ I` and `L ⊆ 𝔧I` with `J + L = J′ + L`, then
  `J` is a reduction of `I` exactly when `J′` is;
- (h) a reduction `J` of `I` has `√J = √I`, the same minimal primes over it, and `ht J = ht I`.

Route. HS's: (b) the chain `J : I ⊆ JI : I² ⊆ ⋯` stabilizes in a Noetherian ring and its stable value is
`R` locally; (d) by the base's §§1.3, 1.5 for the finitely generated `I`; (e) from
`(a₁ᵐ, …, a_kᵐ)J^{(k−1)(m−1)} = J^{(m−1)k+1}` and (a); (g) Nakayama's lemma. *Needs:* base §§1.1, 1.3,
1.5; Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson` (Nakayama), `Module.FaithfullyFlat`.

**Checks.**

- (d) needs the Noetherian hypothesis: in `R = k[X₁, X₂, …]/(X₁, X₂², X₃³, …)` the ideal `0` is not a
  reduction of `I = (X₁, X₂, …)` (`X_{n+2}^{n+1} ≠ 0` lies in `I^{n+1}`), although it is one modulo the
  only minimal prime `I` (HS, after Lemma 8.1.4).
- (e): `(x², y²)` is a reduction of `(x, y)²` in `k[x, y]`, and so is `(x⁴, y⁴)` of `(x, y)⁴`: every monomial
  of degree `8` is `x⁴` or `y⁴` times one of degree `4`.
- (h) does not extend to associated primes: for `J = (X³, Y³, XY²Z) ⊆ I = (X³, Y³, XY², X²Y(Z − 1))` in
  `k[X, Y, Z]`, `JI² = I³`, while `(X, Y, Z)` is associated to `J` and not to `I` (HS Example 8.1.11).

### 9.2 Reduction numbers and the Rees algebra

For a Noetherian ring `R` and ideals `J ⊆ I`: `J` is a reduction of `I` exactly when `R[It]` is a finite
`R[Jt]`-module (HS Theorem 8.2.1). For a reduction `J` of `I`, the *reduction number* `r_J(I)` is the least
`n` with `JIⁿ = Iⁿ⁺¹` (HS Definition 8.2.3); prove that it is the least `d` such that `R[It]` is generated
as an `R[Jt]`-module by homogeneous elements of degree at most `d` (HS Corollary 8.2.2, with the errata).
An ideal is *basic* when it is its only reduction; for a Noetherian local ring the *reduction number*
`r(I)` is the least `r_J(I)` over the minimal reductions `J` of `I` (HS Definitions 8.2.3, 8.3.1). Route:
`JIⁿ = Iⁿ⁺¹` gives `Iⁿ⁺ᵏ = JᵏIⁿ`, so the `Iⁱtⁱ`, `i ≤ n`, generate; conversely homogeneous generators of
degree at most `d` give `I^{d+1} = JI^d`. *Needs:* §9.1; base, Conventions; Mathlib `reesAlgebra`,
`reesAlgebra.fg`.

**Checks.**

- `r_I(I) = 0`; for `J = (x², y²) ⊆ I = (x, y)²` in `k[x, y]`, `J ≠ I` and `JI = I²`, so `r_J(I) = 1`.
- The maximal ideal of `𝔽₂[[x, y]]/(xy(x + y))` is basic (base §2.2, Checks), so its reduction number is
  `0`, although its fibre cone is not a polynomial ring.

### 9.3 Superficial elements

Let `R` be a ring, `I` an ideal and `M` an `R`-module. An element `x ∈ I` is *superficial* for `I` with
respect to `M` when there is `c` with `(Iⁿ⁺¹M :_M x) ∩ I^cM = IⁿM` for all `n ≥ c` (HS Definition 8.5.1).
For `R` Noetherian and `M` finitely generated, prove (HS Lemmas 8.5.3, 8.5.4, Proposition 8.5.7 (1),
(2), with the errata's bound `n ≥ m + c`):

- (a) an `x ∈ I` that is a nonzerodivisor on `M` is superficial exactly when `IⁿM :_M x = Iⁿ⁻¹M` for all
  large `n`;
- (b) if `⋂ₙ IⁿM = 0` and `I` contains a nonzerodivisor on `M`, every superficial element is a
  nonzerodivisor on `M`;
- (c) there are `m ≥ 1`, `x ∈ Iᵐ` and `c` with `(IⁿM :_M x) ∩ I^cM = Iⁿ⁻ᵐM` for all `n ≥ m + c`; in
  particular `x` is superficial for `Iᵐ`; if all residue fields of `R` are infinite, `m = 1` works.

For an `m`-primary ideal of a Noetherian local ring with infinite residue field, the existence of
superficial elements is DeformationAndDerivedPatchingAlgebra §3.13's; (c) is the general case, over any
residue field, which §11.3 needs. Route: (a) Artin–Rees; (b) `(0 :_M x)I^c ⊆ ⋂ IⁿM = 0`; (c) a primary
decomposition of `0` in the finitely generated `gr_I(R)`-module `gr_I(M)` and homogeneous prime
avoidance (HS Theorem A.1.3, and Theorem A.1.2 for degree one over infinite residue fields) give a homogeneous `x + Iᵐ⁺¹` outside the associated primes not
containing the irrelevant ideal. *Needs:* GroebnerGeometry §4.2; Mathlib `Ideal.exists_pow_inf_eq_pow_smul`
(Artin–Rees), `associatedPrimes`, `Ideal.Filtration`.

**Checks.**

- `x` is superficial for `(x)` in `k[x]`: `(xⁿ⁺¹) : x = (xⁿ)`.
- The maximal ideal of `𝔽₂[[X, Y]]/(XY(X + Y))` has no superficial element (HS Example 8.5.6), so (c)
  needs the power `Iᵐ` over a finite residue field.

### 9.4 Minimal reductions

Let `(R, m, k)` be a Noetherian local ring and `I` an ideal. Prove:

- (a) every reduction of `I` contains a minimal reduction of `I` (HS Theorem 8.3.5; Theorem 8.3.6 in the
  print);
- (b) a minimal reduction `J` satisfies `J ∩ mI = mJ`, and every minimal generating set of `J` extends to
  one of each `K` with `J ⊆ K ⊆ I` (HS Proposition 8.3.3);
- (c) a reduction `J` with `μ(J) = ℓ(I)` is minimal, the subalgebra of `F_I` generated by the classes of
  `J` (the base's `fibreConeSubalgebra I J`) is a polynomial ring over `k` in `ℓ(I)` variables and is
  isomorphic to `F_J`, and `Jⁿ ∩ mIⁿ = mJⁿ` for all `n` (HS Corollary 8.3.6; 8.3.5 in the print);
- (d) over any residue field, some power `Iⁿ`, `n ≥ 1`, has a minimal reduction generated by `ℓ(I)`
  elements, and `ℓ(Iⁿ) = ℓ(I)` (HS Proposition 8.3.8).

Route. (a): among the reductions inside the given one choose `K` with `(K + mI)/mI` of least dimension,
cut it down to lifts of a basis by §9.1 (g), and use Nakayama's lemma. (b): §9.1 (g). (c): the base's
§§2.1, 2.3 and (b). (d): §8.3 gives homogeneous `a₁, …, a_ℓ` of a common degree `n` in `F_I` with `F_I`
finite over `k[a]`; the fibre cone of `Iⁿ` is the `n`-th Veronese subring of `F_I`, finite over `k[a]`, and
`F_I` is integral over it, so `ℓ(Iⁿ) = ℓ(I)`, lifts of the `aᵢ` generate a reduction of `Iⁿ` by the base's
§2.1, minimal by (c). *Needs:* §§8.3, 9.1; base §§2.1–2.3; Tau Ceti
`TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`.

**Checks.**

- (b) needs minimality: in `R = k[X², X³]/(X⁵, X⁶)` with `I = m = (X², X³)` and `J = (X³, X⁴)`,
  `JI² = I³ = 0`, so `J` is a reduction, but `J ∩ mI = (X⁴) ≠ 0 = mJ` (HS Example 8.3.4).
- (d) over `𝔽₂`: for `R = 𝔽₂[[x, y]]/(xy(x + y))`, `m` is basic with `ℓ(m) = 1`, and
  `(x² + xy + y²)` is a minimal reduction of `m²` (§8.3, Checks; HS, after Proposition 8.3.8).
- (c): `(x², y²)` is a minimal reduction of `(x, y)²` in `k[[x, y]]`, with `μ = 2 = ℓ`, and its classes
  generate `k[X², Y²]`.

### 9.5 The generic residue extension

For a Noetherian local ring `(R, m)`, let `R(X) = R[X]_{mR[X]}` be DeformationAndDerivedPatchingAlgebra
§3.13's generic residue extension, with maximal ideal `mR(X)` and residue field `k(X)`. For ideals `J`,
`I` of `R` prove (HS Lemma 8.4.2 (1)–(4), (6)): `J ⊆ Ī` exactly when `JR(X) ⊆ (IR(X))‾`;
`ht I = ht IR(X)`, so `dim R = dim R(X)` and `m`-primary ideals extend to `mR(X)`-primary ones; `J` is a
reduction of `I` exactly when `JR(X)` is one of `IR(X)`; `μ(I) = μ(IR(X))` and `ℓ(I) = ℓ(IR(X))`; lengths
of `R/I` and `R(X)/IR(X)` agree for `m`-primary `I`. Route: `R → R(X)` is faithfully flat and local with
`mR(X)` maximal; the base's §1.6, §9.1 (c), the flat height formula; the fibre cone of `IR(X)` is
`F_I ⊗_k k(X)`, whose dimension is `dim F_I` by Tau Ceti's
`TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`; with §6.7 for the closures. *Needs:* §§6.7,
9.1; base §1.6; DeformationAndDerivedPatchingAlgebra §§3.12–3.13; Mathlib
`Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`.

**Checks.**

- For `R = 𝔽₂[[x, y]]/(xy(x + y))`, `m` is basic, but `mR(X)` has the principal reduction `(x + Xy)`:
  `X ∉ {0, 1}` in the residue field `𝔽₂(X)`, so `x + Xy` shares no factor with `xy(x + y)` in the fibre
  cone, as in the base's §2.2 Check over `𝔽₄`; `ℓ = 1` on both sides.
- For `R = k[[x, y]]`, `ℓ((x, y)) = 2 = ℓ((x, y)R(X))`.

### 9.6 Bounds for the analytic spread

For a Noetherian local ring `(R, m)` and a proper ideal `I`: `ht I ≤ ℓ(I) ≤ dim R`
(`height_le_analyticSpread_and_analyticSpread_le_ringKrullDim`; HS Corollaries 8.3.9, 8.4.3, stated
here for proper ideals: the base's convention gives `ℓ(R) = 1`, so the upper bound fails for `I = R`
when `dim R = 0`, and Mathlib's `ht R = ∞`). The further bound `ℓ(I) ≤ μ(I)` of HS Corollary 8.4.3 is
the base's §2.3 for the reduction `J = I`. Route: the upper bound is §8.2 (b); for the lower bound
pass to `R(X)` (§9.5), whose residue field is infinite, take a reduction `J ⊆ I` with `μ(J) = ℓ(I)` by
the base's §2.2, and use Krull's height theorem (Mathlib's `Ideal.height_le_spanFinrank`) with §9.1
(h). *Needs:* §§8.2, 9.1, 9.5; base §2.2; Mathlib `Ideal.height_le_spanFinrank`.

**Checks.**

- `I = 0`: `ht 0 = 0 = ℓ(0)`; `I = m`: `ℓ(m) = dim gr_m(R) = dim R`.
- In `k[[x, y]]`: for `I = (x)`, `ht I = ℓ(I) = 1 < 2 = dim R`; for `I = x·(x, y) = (x², xy)`, `x` is a
  nonzerodivisor, so `F_I ≅ F_{(x, y)} = k[X, Y]` and `ht I = 1 < ℓ(I) = 2 = dim R`.
- For `R = k` a field and `I = R`: `ℓ(R) = 1 > 0 = dim R`, which is why `I` must be proper.

### 9.7 Generic reductions and bounded reduction numbers

Let `(R, m, k)` be a Noetherian local ring. If `k` is infinite and `ℓ(I) ≤ l`, there is a nonzero
polynomial function `F` on the `k`-vector space `(I/mI)^l` such that `x₁, …, x_l ∈ I` generate a reduction
of `I` whenever `F` does not vanish at their classes; if some reduction of `I` generated by `l` elements
has reduction number at most `n`, `F` can be chosen so that these reductions have reduction number at
most `n` (HS Theorem 8.6.6; its proof uses a reduction generated by `l` elements, which the printed
second paragraph omits). For every ideal `I` of `R`, the reduction numbers of the reductions of `I` are
bounded (HS Corollary 8.6.7). Route (HS): with `A = k[X₁, …, X_m] → F_I`, a tuple gives a reduction
exactly when `(X) = √(ker + J_X)`, a condition on the rank of a matrix of linear forms in the
coefficients, hence a nonvanishing of minors; `JIⁿ = Iⁿ⁺¹` depends only on the classes modulo `mI`
(Nakayama's lemma) and is the nonvanishing of some maximal minor of the coefficient matrix in degree
`n + 1`, one of which is nonzero at the given reduction generated by `l` elements; for the bound pass to
`R(X)` (§9.5), reduce to minimal reductions (§9.4), which are generated by `ℓ(I)` elements (base
§2.2), and use that a nested union of open subsets of an affine space over `k` stabilizes. *Needs:*
§§9.4, 9.5; base §§2.1, 2.2; Mathlib `MvPolynomial`, `Matrix.det`.

**Checks.**

- For `I = (x, y)` in `k[[x, y]]` and `l = 2`: the classes of `(x, y)` lie in the open set, those of `(x, x)`
  do not (`(x)` is not a reduction), so the open set is proper.
- For `I` principal generated by a nonzerodivisor, every reduction is `I` with reduction number `0`.
- The second clause needs a reduction generated by `l` elements: for `I = (x, y)²` in `k[[x, y]]` and
  `l = 2`, `I` is a reduction of itself with reduction number `0`, but `μ(I) = 3`, so no two elements
  generate `I`. Two elements of `I` generate a reduction exactly when their classes are coprime
  quadratic forms `q₁, q₂`, and then the reduction number is `1`: the six products of `q₁, q₂` with
  `x², xy, y²` span the five-dimensional space of quartic forms, their only relation being
  `q₂·q₁ = q₁·q₂`. So `n = 1`, through `(x², y²)`, is the least `n` for which the clause applies.

### Examples

- In `k[[x, y, z]]` with `I = (x², y², z²)`: `ht I = ℓ(I) = μ(I) = 3 = dim R`, `I` is a minimal reduction
  of `(x, y, z)²` (§9.4 (c)), and `r_I((x, y, z)²) = 1`.

### Dependencies

Layers 5, 6, 8; base §§1.1–2.3; DeformationAndDerivedPatchingAlgebra §§3.12–3.13; GroebnerGeometry
§4.2; Mathlib `reesAlgebra`, `Ideal.height_le_spanFinrank`, Artin–Rees; Tau Ceti
`TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`.

## Layer 10: Krull domains and formally equidimensional local rings

This layer builds two general notions that the later theorems need and that no other roadmap owns:
Krull domains with the Mori–Nagata theorem, used to construct Rees valuations over rings whose integral
closure is not Noetherian, and formally equidimensional local rings, the hypothesis of the theorems of
Ratliff, McAdam, Rees and Böger.

### 10.1 Integral closures of Noetherian domains

Let `R` be a Noetherian domain with fraction field `K` and integral closure `R̄` in `K`. Prove:

- (a) for a Noetherian local domain `(R, m)` with completion `R̂` and `T` the integral closure of
  `R̂_red` in its total ring of fractions `L`: `K ⊆ L` and `T ∩ K = R̄` (HS Proposition 4.7.3, local
  domain case);
- (b) over each prime `P` of `R` lie only finitely many primes of `R̄`, indeed of any ring between `R` and
  the integral closure of `R` in a finite extension of `K`; for `R̄` itself their number is at most the
  number of minimal primes of the completion of `R_P` (HS Proposition 4.8.2);
- (c) for every prime `Q` of `R̄` there are a finitely generated `R`-subalgebra `C ⊆ R̄` and a prime `P` of
  `C` such that `Q` is the only prime of `R̄` over `P`; then `ht P = ht Q` and `R̄_Q` is the integral
  closure of `C_P` (HS Lemma 4.8.4);
- (d) for every height-one prime `Q` of `R̄`, `R̄_Q` is a discrete valuation ring, the integral closure
  of `C_P` for a height-one prime `P` of a finitely generated `C` as in (c) (HS Lemma 4.9.4, with the
  errata);
- (e) for every height-one prime `Q` of `R̄`, `depth R_{Q∩R} = 1` (HS Lemma 4.9.5, with the errata);
- (f) if `R` satisfies the dimension formula (§8.1) and `S` is an integral extension of `R` inside a
  finite extension of `K`, then `ht Q = ht(Q ∩ R)` for every prime `Q` of `S` (HS Proposition 4.8.6).

Route. (a): `R̂` is faithfully flat over `R` (Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`), so
nonzerodivisors stay nonzerodivisors and `K ⊆ L`; an element `x/y ∈ T ∩ K` has `x ∈ (yR̂)‾ ∩ R` (§5.2 for
`R̂ → R̂_red`), which is `(yR)‾` by the base's §1.6, and dividing an equation of `x` over `yR` by `yⁿ` shows
that `x/y` is integral over `R`. (b):
by (a) and HS Lemma 4.8.3 (whose proof passes through a module-finite subalgebra `B ⊆ R̄` separating the
primes over `m`, and its completion), primes of `R̄` over `m` are contractions of maximal ideals of `T`,
which is finite over `R̂_red`
because complete local domains are Japanese (SchemeAndStackFoundations §0.20,
`Ring.IsJapanese.of_complete_local`). (c): choose `x ∈ Q` outside the other primes over `Q ∩ R` (finitely
many by (b)) and `C = R[x]`. (d): (c) and Krull–Akizuki. (e): HS's argument with the conductor of the
module-finite `C` of (c). (f): HS's argument with incomparability and (b). *Needs:* §§5.2, 5.4, 5.5, 8.1;
base §1.6; SchemeAndStackFoundations §0.20; Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`,
`TauCeti.IsIntegralClosure.isNoetherianRing`; Mathlib `Ideal.IsPrime.comap`,
`Ideal.exists_ideal_over_prime_of_isIntegral`, `IsLocalRing.depth`.

**Checks.**

- For the cusp `R = k[t², t³]`, `R̄ = k[t]`, and over `P = (t², t³)` lies exactly one prime `(t)`; the
  completion `k[[t², t³]]` is a domain, with one minimal prime.
- For the node `R = k[x, y]/(y² − x²(x + 1))` localized at the origin (`char k ≠ 2`), two primes of `R̄`
  lie over the maximal ideal, and the completion `k[[x, y]]/((y − x√(1 + x))(y + x√(1 + x)))` has two
  minimal primes: the bound in (b) is attained.
- The bound in (b) is for `R̄` alone: `R = ℤ_(5)` is its own integral closure and its completion `ℤ₅` is a
  domain, while in the integral closure `ℤ_(5)[i]` of `R` in `ℚ(i)` the two primes `(2 + i)` and `(2 − i)`
  lie over `(5)`.

### 10.2 Krull domains and the Mori–Nagata theorem

A domain `R` is a *Krull domain*, `IsKrullDomain R`, when `R_P` is a Noetherian integrally closed
domain for every height-one prime `P`, `R` is the intersection of these `R_P` inside its fraction field
(an element `x` with `xs ∈ R` for some `s ∉ P`, for every height-one prime `P`, lies in `R`), and every
nonzero element lies in only finitely many height-one primes (HS Definition 4.10.1). A field is a Krull
domain: it has no height-one prime, and the empty intersection is the field. Prove:

- (a) a Krull domain is integrally closed; if `αJ ⊆ R` for `α` in the fraction field and an ideal `J` of
  height at least two, then `α ∈ R` (HS Proposition 4.10.2);
- (b) in a Krull domain every nonzero principal ideal is `xR = ⋂ᵢ (xR_{Pᵢ} ∩ R)` over the finitely many
  height-one primes `Pᵢ ∋ x`, a minimal primary decomposition, so principal ideals have no embedded
  primes (HS Proposition 4.10.3);
- (c) an integrally closed Noetherian domain is a Krull domain (HS Proposition 4.10.4; the intersection
  property is LogicAndDefinabilityInNumberTheoryPartII §6.3);
- (d) for a Krull domain `R` with fraction field `K` whose height-one localizations form a family `S` as in
  the definition, and a multiplicative set `W` not containing `0`, `W⁻¹R ⊆ K` is the intersection of the
  members of `S` in which `W` consists of units, the empty intersection being `K` (HS Exercise 4.30, added
  in the errata; for `0 ∈ W`, `W⁻¹R` is the zero ring);
- (e) (Mori–Nagata) the integral closure of a Noetherian domain in its fraction field is a Krull
  domain (`isKrullDomain_integralClosure`); consequently, by the product decomposition of §6.5, the
  integral closure of a reduced Noetherian ring in its total ring of fractions is a finite product of
  Krull domains, one for each minimal prime (HS Theorem 4.10.5, with the errata's corrected proof).

Route for (e) (errata): the reduced case is the domain case with the product decomposition of §6.5.
For a Noetherian domain `R`, the first Krull property is §10.1 (d), the third follows from §10.1 (e) and (b), since the contractions of
height-one primes of `R̄` minimal over `xyR̄` are associated primes of `xyR`; for the intersection property
reduce to `R` local, embed `R̄` in the normalization `T` of `R̂_red` by §10.1 (a), whose factors are
Noetherian normal domains (SchemeAndStackFoundations §0.20), hence Krull by (c); then show every
primary component of a nonzero principal ideal of `R̄` has height one, with §10.1 (c), §5.4 (a), §5.5, the
dimension inequality §8.1 (b), and (d) above applied to the Krull factors of `T`: for a prime `p` of
`R̄` and `W` the image of `R̄ ∖ p`, an element of `K` lying in `W⁻¹T` lies in `R̄_p`, as `T ∩ K = R̄`
(§10.1 (a)), so `R̄_p = ⋂ (T_Q ∩ K)` over the height-one primes `Q` of `T` with `Q ∩ R̄ ⊆ p`.
*Needs:* §§5.4, 5.5, 6.5, 8.1, 10.1; SchemeAndStackFoundations
§0.20; LogicAndDefinabilityInNumberTheoryPartII §6.3; Mathlib `IsDiscreteValuationRing`,
`IsIntegrallyClosed`.

**Checks.**

- `ℤ` and `k[x, y]` are Krull (by (c)); so is the non-Noetherian unique factorization domain
  `k[x₁, x₂, …]`: its height-one primes are the `(f)`, `f` irreducible, each localization is a discrete
  valuation ring, and an element has finitely many irreducible factors.
- A non-example: a valuation ring of rank two is integrally closed but not Krull: it has a single
  height-one prime `P`, and `R_P` is a proper overring of `R`, so `R ≠ ⋂ R_P`.
- (e) for a non-normal Noetherian domain: `k[t², t³]` has integral closure `k[t]`, a Krull domain.

### 10.3 Formally equidimensional local rings

A Noetherian local ring is *formally equidimensional*, `IsFormallyEquidimensional R`, when its
completion is equidimensional (HS Definition B.4.1; also called quasi-unmixed), and a Noetherian ring
is *locally formally equidimensional*, `IsLocallyFormallyEquidimensional R`, when its localizations at
all primes are formally equidimensional. Prove (HS Lemma B.4.2, Corollary B.4.3, Proposition
B.4.4, Lemmas B.4.5, B.4.6):

- (a) if `R` is formally equidimensional, so is every `R/P`, `ht P + dim R/P = dim R` for every prime `P`,
  and `R` is catenary;
- (b) `R` is formally equidimensional exactly when `R/P` is formally equidimensional with
  `dim R/P = dim R` for every minimal prime `P`;
- (c) if `R` is formally equidimensional and `x ∈ m` is part of a system of parameters, `R/xR` is
  formally equidimensional;
- (d) a faithfully flat local map `R → S` of Noetherian local rings with `S` equidimensional has `R`
  equidimensional (HS Lemma B.4.5 also assumes `S` catenary; the argument below does not use it);
- (e) if a universally catenary Noetherian local ring `(R, m)` is equidimensional, so is `gr_m(R)` (HS
  Lemma B.4.6 states an equivalence; the converse fails, see the Checks).

Polynomial rings over locally formally equidimensional rings and the universal catenarity of such rings
(HS Lemma B.4.7, Theorem B.4.8) need Ratliff's theorems and are stated in §12.5 (g), (h).

DeformationAndDerivedPatchingAlgebra §3.13's *formally unmixed* rings (every associated prime of the
completion, embedded ones included, has full dimension) are formally equidimensional: that section's API
includes the implication to equidimensionality after completion. Prove here that the converse fails. No
second unmixedness predicate is defined here.

Route. (a): `R̂/PR̂` is the completion of `R/P`; primes of `R̂` minimal over `PR̂` have height `ht P` (flat
going down, Mathlib's `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`), and `R̂` is catenary
(complete local rings are universally catenary, SchemeAndStackFoundations §0.21); chains in `R` lift to
`R̂`. (b), (c): HS's arguments with the flat height formula. (d): a minimal prime `p` of `R` lies under a
prime `q` minimal over `pS`, which is a minimal prime of `S` (flat going down), so
`dim S/pS = dim S/q = dim S`; the flat height formula for `R/p → S/pS` and for `R → S` gives
`dim R/p = dim S − dim S/mS = dim R`. (e): a minimal prime of `gr_m(R) = R[mt, t⁻¹]/(t⁻¹)` comes from a
prime `Q` of `R[mt, t⁻¹]` minimal over `t⁻¹`; for a minimal prime `q ⊆ Q`, `p = q ∩ R` is a minimal prime
of `R`, and since the finitely generated `R`-algebra `R[mt, t⁻¹]` is catenary, §8.2 (a), (b) give
`dim R[mt, t⁻¹]/Q = dim R/p`. This proves only the implication stated, since a minimal prime of `R` need
not lie under any such `Q`. *Needs:* §8.2; SchemeAndStackFoundations §§0.16, 0.21;
DeformationAndDerivedPatchingAlgebra §3.13; Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`,
`Ideal.isNoetherianRing_adicCompletion`, `TauCeti.Excellence.IsUniversallyCatenary`; Mathlib
`AdicCompletion`, `minimalPrimes`, `ringKrullDim`,
`Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`.

**Checks.**

- `k[[x, y, z]]/(xy, xz)`, the union of a plane and a line, is complete and not equidimensional, hence
  not formally equidimensional; each of its quotients by a minimal prime is (a regular local ring), so (b)
  needs `dim R/P = dim R`.
- `k[ε]/(ε²)` is formally equidimensional (one minimal prime) and formally unmixed;
  `k[[x, y]]/(x², xy)` is formally equidimensional (one minimal prime `(x)`) but not formally unmixed
  (the embedded prime `m` has `dim R/m = 0 < 1`): the comparison is strict.
- Every complete local domain, every regular local ring and every Cohen–Macaulay local ring is
  formally equidimensional.
- The converse of (e) fails. Let `R = k[x, y, z]_{(x, y, z)}/(yz, z² − x²z)`, the plane `z = 0` with the
  parabola `y = 0, z = x²` tangent to it. `R` is universally catenary, and its minimal primes `(z)` and
  `(y, z − x²)` have quotients of dimensions `2` and `1`. The initial forms of `z·g` with `g ∈ (y, z − x²)`
  generate `z·(y, z) = (yz, z²)`, so `gr_m(R) = k[x, y, z]/(yz, z²)`. Its only minimal prime is `(z)`,
  so `gr_m(R)` is equidimensional of dimension `2` while `R` is not: the curve has become an embedded
  component of the tangent cone. A count confirms this: `m²/m³` has basis `x², xy, y², xz` (as
  `yz = 0` and `z² = x²z ∈ m³`), four elements, as in degree two of `k[x, y, z]/(yz, z²)`.

### 10.4 Colons by finitely generated fractional modules

Let `A` be a domain with fraction field `K`, and for an `A`-submodule `M` of `K` put
`(A : M) = {x ∈ K : x·M ⊆ A}`. This is `1 / M` for Mathlib's division of submodules in `Submodule A K`
(`Submodule.mem_div_iff_forall_mul_mem`), `1` being the image of `A`. Prove:

- (a) for a multiplicative set `S ⊆ A` with `0 ∉ S` and `M` finitely generated,
  `S⁻¹(A : M) = (S⁻¹A : S⁻¹M)`;
- (b) if `A` is factorial and `M ≠ 0` is finitely generated, then `(A : M) = d·A` for some `d ≠ 0` and
  `(A : (A : M)) = d⁻¹·A`, so `(A : M)·(A : (A : M)) = A`.

Route. (a): `⊆` is clear; if `M = A·m₁ + ⋯ + A·m_r` and `x·mᵢ ∈ S⁻¹A` for every `i`, a common `s ∈ S` has
`s·x·mᵢ ∈ A` for every `i`, so `s·x ∈ (A : M)`. (b): write `mᵢ = aᵢ/b` with a common denominator `b ≠ 0` and
let `g` be a greatest common divisor of the nonzero `aᵢ` (Mathlib's `UniqueFactorizationMonoid`). An element
`y = p/q` of `K` in lowest terms has `y·aᵢ ∈ A` for every `i` exactly when `q` divides `g`, so the elements
`y` with `y·aᵢ ∈ A` for every `i` form `g⁻¹·A`, and `(A : M) = b·g⁻¹·A`; then `(A : d·A) = d⁻¹·A` for
`d = b/g`. *Needs:* Mathlib `Submodule.mem_div_iff_forall_mul_mem`, `IsLocalization`, `IsFractionRing`,
`UniqueFactorizationMonoid`.

**Checks.**

- In `A = k[x, y]` with `M = A + A·(x/y) = y⁻¹·(y, x)`, `(A : M) = y·A` and `(A : y·A) = y⁻¹·A`, with
  product `A`.
- Factoriality is needed in (b): in `A = k[x, y, z]/(xz − y²)` with `M = A + A·(x/y)` and `𝔭 = (y, z)`,
  `x/y = y/z` gives `(A : M) ⊇ 𝔭`. At the height-one prime `𝔭` the valuation has `v(y) = 1`, `v(z) = 2`
  and `v(x) = 0`, so `v(x/y) = −1`, and no `u ∉ 𝔭` multiplies `x/y` into `A`. So `(A : M) = 𝔭`, which is
  not principal.

### Examples

- For a field `k`, `k[x₁, …, xₙ]_{(x)}` is formally equidimensional, its completion being the domain
  `k[[x₁, …, xₙ]]`; the integral closure of `k[x, y]/(y² − x³)` is `k[t]` with `x = t²`, `y = t³`, a
  Krull domain with the single height-one prime `(t)` over the origin.

### Dependencies

Layers 5, 6, 8; base §1.6; SchemeAndStackFoundations §§0.16, 0.20, 0.21;
LogicAndDefinabilityInNumberTheoryPartII §6.3; DeformationAndDerivedPatchingAlgebra §3.13; Tau Ceti
completion flatness and Noetherianity, Krull–Akizuki, universally catenary rings.

## Layer 11: analytically unramified rings and finiteness

### 11.1 Completion of `m`-primary closures and the fourth condition of Rees

For a Noetherian local ring `(R, m)` with completion `R̂`:

- (a) for every `m`-primary ideal `I`, `(IR̂)‾ = Ī·R̂` (HS Lemma 9.1.1; a step of the base's §3.2 route,
  stated here as a theorem);
- (b) `R̂` is reduced exactly when there are an `m`-primary ideal `J` and a function `f : ℕ → ℕ` tending to
  infinity with `(Jⁿ)‾ ⊆ J^{f(n)}` for all `n` (HS Theorem 9.1.2 (4), completing the base's §3.2).

Route. (a): approximate an equation over `IR̂` modulo `m^{nl}R̂` by one over `I` in `R`, where `m^l ⊆ I`,
and absorb the error into the last coefficient. (b): the nilradical of `R̂` lies in every
`(JⁿR̂)‾ = (Jⁿ)‾R̂ ⊆ J^{f(n)}R̂`, whose intersection is `0` (Mathlib's `Ideal.iInf_pow_eq_bot_of_isLocalRing`);
conversely the base's §3.2 gives `f(n) = n − k`. *Needs:* base §§1.6, 3.2; Tau Ceti
`Ideal.isNoetherianRing_adicCompletion`; Mathlib `AdicCompletion`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`.

**Checks.**

- (a) is false for non-`m`-primary ideals over rings with non-reduced completion: for a reduced local
  ring whose completion is not reduced (Nagata's examples, HS Exercises 4.9, 4.11) and `I = 0`,
  `0̄R̂ = 0` while `(0·R̂)‾` is the nilradical of `R̂`.
- For `R = k[x, y]_{(x, y)}` and `I = (x², y²)`: `(IR̂)‾ = (x, y)²k[[x, y]] = ĪR̂`.

### 11.2 Permanence and finite normalization

For a Noetherian local ring `(R, m)` (HS Propositions 9.1.3, 9.1.4, Corollary 4.6.2 (1); Stacks, Lemma
10.162.10, tag 032Y, Lemma 10.162.13, tag 0331):

- (a) if `R` is analytically unramified, `R` is reduced and every `R/P`, `P` minimal, is analytically
  unramified; if `R` is reduced and every `R/P` is analytically unramified, so is `R`;
- (b) if `R` is analytically unramified, so is every localization `R_Q` at a prime;
- (c) if `R` is analytically unramified, the integral closure of `R` in its total ring of fractions is a
  finite `R`-module (Stacks, Lemma 10.162.10 (4); HS Corollary 4.6.2 (1) states it for a domain, and the
  reduced case follows from the domain case by the product decomposition of §6.5 with `I = 0` and by
  (a)); in particular an analytically unramified local domain is N-1 (Tau Ceti's
  `TauCeti.Ring.IsN1`);
- (d) a Noetherian local domain that is Nagata (`TauCeti.Ring.IsNagata`) is analytically unramified; so
  is a reduced Noetherian local Nagata ring.

Route. (a): with `P = 0 : c`, the base's §3.2 (2) and Artin–Rees give the criterion for `R/P` (HS); the
converse is exactness of completion (Stacks). (b): every ideal of `R_Q` is extended from `R`, and the
base's §3.2 (2) passes to `R_Q`. (c): the normalization of `R̂` is a finite product of normalizations of
complete local domains (§6.5 with `I = 0`), finite by SchemeAndStackFoundations §0.20, and finiteness
descends along the faithfully flat `R → R̂` (HS). (d): Stacks 0331 by induction on dimension, and (a) with the quotients of a
Nagata ring being Nagata (`TauCeti.Ring.IsNagata.quotient`). *Needs:* §6.5; base §3.2;
SchemeAndStackFoundations §0.20; Tau Ceti `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsNagata`,
`TauCeti.Ring.IsNagata.quotient`, `AdicCompletion.faithfullyFlat_of_isLocalRing`; Mathlib
`Ideal.exists_pow_inf_eq_pow_smul`.

**Checks.**

- `k[ε]/(ε²)` is not reduced, so not analytically unramified.
- `R = k[x, y]_{(x, y)}/(xy)` is analytically unramified (`k[[x, y]]/(xy)` is reduced), and its
  normalization, the semilocal ring of `k[x] × k[y]` at the two origins, is finite over `R`, as (c) says.

### 11.3 Rees's theorem on finitely generated birational algebras

A Noetherian local domain `R` with fraction field `K` is analytically unramified exactly when, for every
finitely generated `R`-algebra `S` with `R ⊆ S ⊆ K`, the integral closure of `S` in `K` is a finite
`S`-module: `isReduced_adicCompletion_iff_forall_fg_finite_integralClosure`, with analytic
unramifiedness as reducedness of the completion (base, Conventions) and `S` ranging over the finitely
generated `R`-subalgebras of `K` (HS Theorem 9.2.2). Route (HS): if `R` is analytically unramified, `R̄` is finite (§11.2 (c));
write `S = R[x₁/x, …, x_m/x]` and `I = (x, x₁, …, x_m)`; with `k` from the base's §3.2 (2), every `z`
integral over `S` has `r x^k z ∈ S` for a fixed `r ≠ 0` with `rR̄ ⊆ R`. Conversely, if `R` is not a field,
take by §9.3 (c) a superficial element `x` of a power `J = m^l`, a nonzerodivisor by §9.3 (b), with
`Jⁿ : x = Jⁿ⁻¹` for large `n` (§9.3 (a)); the finiteness of the closure of `R[J/x]` bounds the
denominators and gives `(Jⁿ)‾ ⊆ Jⁿ⁻ᵏ`, so the base's §3.2 (3) applies. *Needs:* §§9.3, 11.2; base
§3.2.

**Checks.**

- For `R = k[[x]]` and `S = R[1/x] = k((x))`, the closure of `S` is `S`.
- A Noetherian local domain with non-finite normalization (Nagata's example, HS Exercise 4.8) fails the
  condition already for `S = R`, and by the theorem it is not analytically unramified.

### 11.4 Finiteness over Nagata rings

Let `R` be a reduced Nagata ring (`TauCeti.Ring.IsNagata`). For every finitely generated `R`-subalgebra
`A ⊆ R[t₁, …, t_k]`, the integral closure of `A` in `R[t₁, …, t_k]` is a finite `A`-module: `A` is Nagata
(Stacks, Proposition 10.162.15, tag 0334; SchemeAndStackFoundations §0.20, *IsNagata.of_finiteType*) and
`R[t₁, …, t_k]` is a reduced `A`-algebra of finite type (Stacks, Lemma 10.162.2, tag 03GH;
SchemeAndStackFoundations §0.20, *IsNagata.integralClosure_finite*). In particular, for every ideal `I`
the integral closure of `R[It]` in `R[t]` is finite over `R[It]`, so there is `k` with
`(Iⁿ)‾ = Iⁿ⁻ᵏ(Iᵏ)‾` for all `n ≥ k` (§6.6), hence `(Iⁿ⁺ᵏ)‾ ⊆ Iⁿ` for all `n`; and the integral closure of a
multi-Rees algebra in `R[t₁, …, t_r]` (§6.3 (b)) and of a finitely generated graded subalgebra
`⊕ₙ Iₙtⁿ ⊆ R[t]` are finite over them. *Needs:* §§6.3, 6.6; SchemeAndStackFoundations §0.20.

**Checks.**

- Reducedness is needed: `k[ε]/(ε²)` is Nagata (Artinian), and for `I = 0` the closure of `R[0t] = R` in
  `R[t]` contains every `εtⁿ`, so it is not finite (the base's §3.3, Checks).
- `ℤ[x]` is a reduced Nagata ring (of finite type over `ℤ`); for the principal ideal `I = (2x)` of this
  normal domain every power is integrally closed (§5.4), so `k = 0` works.

### Examples

- Every reduced complete Noetherian local ring, and every reduced algebra essentially of finite type
  over a field, `ℤ` or a complete Noetherian local ring, is a reduced Nagata ring
  (SchemeAndStackFoundations §§0.20, 0.21), so §11.4 applies to its Rees algebras: to those of
  `k[[x, y]]/(xy)`, for instance, but not to those of `k[ε]/(ε²)`, which is complete and Nagata but not
  reduced (§11.4, Checks).

### Dependencies

Layers 6, 9; base §§1.6, 3.2, 3.3; SchemeAndStackFoundations §§0.20, 0.21; Tau Ceti `TauCeti.Ring.IsN1`,
`TauCeti.Ring.IsNagata`, completion flatness.

## Layer 12: Rees valuations, asymptotic primes and Ratliff's theorems

### 12.1 Rees valuations: definition and uniqueness

Let `R` be a ring and `I` an ideal. A *set of Rees valuation rings* of `I` is a finite set of pairs
`(P₁, V₁), …, (P_r, V_r)`, each `Pᵢ` a minimal prime and `Vᵢ` a discrete valuation ring between `R/Pᵢ` and
`κ(Pᵢ)` (two pairs are equal when both entries are), with the maps `φᵢ : R → R/Pᵢ → Vᵢ`, such that
`(Iⁿ)‾ = ⋂ᵢ φᵢ⁻¹(IⁿVᵢ)` for every `n ≥ 0` and no proper subset has this property (HS Definition 10.1.1).
The *Rees valuations* are `vᵢ = ord_{Vᵢ} ∘ φᵢ`, with value `∞` on `Pᵢ`; each `vᵢ(I)` is a positive integer
when `I ⊄ Pᵢ` (a member with `IVᵢ = Vᵢ` could be omitted), and `∞` when `I ⊆ Pᵢ`.

The predicate `IsReesValuationSet I S` records such a set through valuations (Conventions): `S` is a
finite set of valuations `v : R → ℤᵐ⁰`, each nonnegative on `R`, with support a minimal prime and not
trivial on `R` modulo it (some `x` has `0 < v(x) < ∞`), so that its valuation ring in `κ(supp v)` is
a discrete valuation ring, its value group being a nonzero subgroup of `ℤ`; for every `n`, `(Iⁿ)‾` is
the set of `x` such that each `v ∈ S` has `v(x) ≥ v(a)` for some `a ∈ Iⁿ`; and no member can be
omitted. Since `φᵢ(x) ∈ IⁿVᵢ` exactly when `vᵢ(x) ≥ vᵢ(a)` for some `a ∈ Iⁿ` (write `φᵢ(x)` as a
combination of images of elements of `Iⁿ` for one direction, divide by `φᵢ(a)` for the other), the
valuation rings of the members of such an `S` form a set of Rees valuation rings, and every set of
Rees valuation rings arises so; a member of `S` may be any valuation equivalent to `ord_{Vᵢ} ∘ φᵢ`.

Prove (HS Remark 10.1.4, Lemma 10.1.5, Theorem 10.1.6 with the errata, Example 10.1.2):

- (a) the defining condition says that, for every `n ≥ 1`, `x ∈ (Iⁿ)‾` exactly when `vᵢ(x) ≥ n·vᵢ(I)` for
  all `i` (for `n = 0` the defining condition reads `R = R`);
- (b) if `I` lies in no minimal prime and `w : R → ℚ≥0 ∪ {∞}` satisfies `(Iⁿ)‾ = {w ≥ n}` and
  `w(xⁿ) = n·w(x)` for all `n ≥ 1`, then `w = minᵢ vᵢ/vᵢ(I)`;
- (c) (uniqueness, no Noetherian hypothesis) if `I` lies in no minimal prime and `v₁, …, v_r` are
  discrete rank-one valuations, nonnegative on `R`, each infinite on exactly one minimal prime, with
  `vᵢ(I) > 0`, and none can be omitted from `w = minᵢ vᵢ/vᵢ(I)`, then the `vᵢ` are determined by `w` up to
  equivalence; hence the set of Rees valuation rings of `I`, when it exists, is unique: for `I` in no
  minimal prime, every member of one set `T` with `IsReesValuationSet I T` is equivalent to a member
  of any other such set `S` (`IsReesValuationSet.exists_isEquiv`);
- (d) for a Noetherian normal domain `R` and `x ≠ 0`, the Rees valuation rings of `(x)` are the `R_P` with
  `P` minimal over `x`.

Route. (a): unwind the definition. (b): compare `w` with `minᵢ vᵢ/vᵢ(I)` on high powers. (c): the
maximal `w`-consistent subsets of `R` (on which `w` is additive) determine the `vᵢ` (HS). (d): `(xⁿ)` is
integrally closed (§5.4) with no embedded primes (§10.2 (b)), so its primary decomposition is the
intersection of the `xⁿR_P ∩ R`, irredundant. *Needs:* §§5.4, 7.4, 10.2; Mathlib
`IsDiscreteValuationRing`, `ValuationSubring`.

**Checks.**

- `I = R`: the empty set is the set of Rees valuation rings, since `(Rⁿ)‾ = R` is the empty
  intersection.
- `I = 0` in a domain that is not a field: every single discrete valuation ring between `R` and `K` is
  a set of Rees valuation rings (`ϕ⁻¹(0) = 0`), with `v(I) = ∞`, so uniqueness needs `I` outside the
  minimal primes. In a field `0` has no set of Rees valuation rings at all (§12.2's Check).
- `(x², y²)` and `(x, y)` in `k[x, y]` have the same Rees valuation, `ord_{(x, y)}`, with values `2` and `1`
  on the ideal.

### 12.2 Existence and construction

- (a) Every ideal `I` of a Noetherian ring that lies in no minimal prime `P` with `R/P` a field (no prime
  both minimal and maximal) has a set of Rees valuation rings, and one can be chosen inside a union of
  sets of Rees valuation rings of the `I(R/P)`, `P` minimal (HS Theorem 10.2.2 (1), (2), corrected here:
  the printed version claims every ideal, which fails for the zero ideal of a field). The existence
  statement is `exists_isReesValuationSet`.
- (b) Let `R` be a Noetherian domain and `I = (a₁, …, a_d)` a nonzero ideal with every `aᵢ ≠ 0`. With
  `Sᵢ = R[I/aᵢ]` and `S̄ᵢ` its integral closure, a Krull domain by §10.2 (e), the Rees valuation rings of
  `I` are exactly the localizations of the `S̄ᵢ` at the primes minimal over `aᵢS̄ᵢ`, and
  `(Iⁿ)‾ = ⋂ᵢ (aᵢⁿS̄ᵢ ∩ R)` for every `n` (HS Theorem 10.2.2 (3), Lemma 10.2.1, Proposition 10.2.3, with
  the errata).
- (c) If moreover for every `r` and every `r` primes of `R` there are `r − 1` units of `R` pairwise distinct
  modulo each of them (for instance if `R` contains an infinite field), and `I` is nonzero and proper,
  then for some `a ∈ I` the Rees valuation rings of `I` are the localizations of the integral closure of
  `R[I/a]` at the primes minimal over `a` (HS Proposition 10.2.5, with the errata: units of `R`).
- (d) For a one-dimensional Noetherian semilocal domain `R` and a nonzero proper ideal `I`, the Rees
  valuation rings of `I` are the localizations of `R̄` (Noetherian by Krull–Akizuki) at its maximal
  ideals containing `I` (HS Example 10.3.2).

Route. (a): by the base's §1.5, `(Iⁿ)‾` is the intersection of the preimages of the `(Iⁿ(R/P))‾`, `P`
minimal, so the union of sets for the `I(R/P)` satisfies the defining equality and a minimal subfamily is
a set for `I`. In the domain `R/P`: the unit ideal takes the empty set; when `R/P` is not a field, the zero
ideal takes any one discrete valuation ring between `R/P` and `κ(P)` (§7.1 (c)) and a nonzero proper
ideal takes (b); the hypothesis excludes the zero ideal of a field. (b): `IⁿS̄ᵢ = aᵢⁿS̄ᵢ`;
`(Iⁿ)‾ = ⋂ᵢ aᵢⁿS̄ᵢ ∩ R` by §7.5 (b) and §5.5; the primary decomposition of `aᵢⁿS̄ᵢ` in the Krull domain
`S̄ᵢ` (§10.2 (b)) gives the valuations; irredundancy over `R̄` uses that a discrete valuation ring `V`
that is a localization of `S̄ⱼ` at a prime containing `aⱼ` and has `aᵢV = IV` is a localization of `S̄ᵢ`
at a height-one prime containing `aᵢ` (HS Lemma 10.2.1, as `R[I/aⱼ][aⱼ/aᵢ] = R[I/aᵢ][aᵢ/aⱼ]` with
`aᵢ/aⱼ` a unit of `V`), and it descends to `R` because a family of valuation rings that is irredundant
for the powers of `IR̄` is irredundant for those of `I` (HS Proposition 10.2.3: if `r ∈ R̄` lies in
`IⁿV` for every member but `V₀` and not in `IⁿV₀`, then `crᵐ ∈ R` does the same at the power `mn`, for a
nonzero `c ∈ R` with `cR[r] ⊆ R`, which exists as `R[r]` is module-finite, and `m` large). (c): choose `a` with `aVᵢ = IVᵢ` for all Rees valuation rings (HS Lemma 6.3.3). (d): (b)
with `R̄` a Dedekind semilocal ring. *Needs:* §§5.5, 7.1, 7.5, 10.2, 12.1; base §1.5; Tau Ceti
`TauCeti.IsIntegralClosure.isNoetherianRing`.

**Checks.**

- `I = (x, y)` in `k[x, y]`: in the chart `S₁ = k[x, y/x]`, normal, `xS₁` is prime and gives
  `ord_{(x, y)}`; the chart `S₂ = k[x/y, y]` gives the same valuation, so there is one Rees valuation.
- `I = (x², xy)` in `k[x, y]`: in the normal chart `R[I/x²] = k[x, y/x]` the only prime minimal over `x²`
  is `(x)`, giving `ord_{(x, y)}`; in the normal chart `R[I/(xy)] = k[x/y, y]`, `xy = (x/y)·y²` has the
  minimal primes `(x/y)` and `(y)`, giving `ord_x` and `ord_{(x, y)}`. So the Rees valuations are `ord_x`
  and `ord_{(x, y)}`.
- The hypothesis of (a) is needed. For `R = k` a field and `I = 0` no discrete valuation ring lies between
  `k` and `k` (§7.1), and the empty family gives `R ≠ 0 = (I¹)‾`; likewise `I = (ε)` in `k[ε]/(ε²)`, where
  `(Iⁿ)‾ = (ε)` for `n ≥ 1`. In general, if `I ⊆ P` with `P` minimal and maximal, an `x` in all other
  minimal primes but not in `P` lies in `φᵢ⁻¹(IVᵢ)` for every candidate `Vᵢ` (each lies over another
  minimal prime) but not in `Ī ⊆ P`.

### 12.3 The asymptotic Samuel function through Rees valuations

Let `R` be Noetherian and `v₁, …, v_r` a set of Rees valuations of an ideal `I`. For naturals `p`
and `q ≥ 1` and `x ∈ R`, `v̄_I(x) ≥ p/q` exactly when, for every `i`, `vᵢ(x^q) ≥ vᵢ(a)` for some
`a ∈ I^p` (`IsReesValuationSet.div_le_asymptoticSamuelFunction_iff`). When `I` lies in no minimal
prime, each `vᵢ(I)` is a positive integer and `vᵢ(I^p) = p·vᵢ(I)` is attained on `I^p` (§7.4), so this
says that `v̄_I(x) = minᵢ vᵢ(x)/vᵢ(I)` for every `x ∈ R` (HS Lemma 10.1.5 and the display after it,
with §7.6); consequently `v̄_I(x + y) ≥ min(v̄_I(x), v̄_I(y))` and `v̄_I(xy) ≥ v̄_I(x) + v̄_I(y)`.
For `I = R` the family is empty and `v̄_R = ∞`. The formula needs `I` in no minimal prime, the
rationality does not: for every ideal `I` of a Noetherian ring, `v̄_I` takes values in `ℚ≥0 ∪ {∞}`
(`asymptoticSamuelFunction_eq_top_or_exists_div`; HS, after Definition 6.9.3). Route: `v̄_I(x) ≥ p/q`
exactly when `v̄_I(x^q) ≥ p` (the power law of §7.6), exactly when `x^q ∈ (I^p)‾` (the criterion of
§7.6), which is the defining condition of the set at `n = p`; a minimum of finitely many elements of
`ℚ≥0 ∪ {∞}` is one of them. For the rationality, the same two steps and the base's §1.5 show that
`v̄_I(x) ≥ p/q` exactly when `v̄_{I(R/P)}(x̄) ≥ p/q` for every minimal prime `P`, so `v̄_I(x)`, the
supremum of the rationals below it, is the minimum of the finitely many `v̄_{I(R/P)}(x̄)` (`∞` if there
are none). When `I ⊄ P`, the image of `I` is a nonzero ideal of the domain `R/P`, so it has Rees
valuations (§12.2 (a)) and its value is rational or `∞` by the formula; when `I ⊆ P`, the image is `0`,
and `v̄_0(x̄)` is `∞` for `x ∈ P` and `0` otherwise. *Needs:* §§7.4, 7.6, 12.1, 12.2; base §1.5.

**Checks.**

- `I = (x², xy)` in `k[x, y]`, Rees valuations `ord_x` (value `1` on `I`) and `ord_{(x, y)}` (value `2`):
  `v̄_I(x) = min(1, 1/2) = 1/2`, matching `ord_I(xⁿ) = ⌊n/2⌋`; `v̄_I(y) = min(0, 1/2) = 0`.
- The irrational value of §7.6 occurs in a non-Noetherian ring, where this section does not apply.
- Rationality without the hypothesis on minimal primes: in `R = k[x, y]/(xy)` with `I = (x)`, which
  lies in the minimal prime `(x)`, the values modulo `(x)` and modulo `(y)` give `v̄_I(x) = min(∞, 1) = 1`,
  `v̄_I(y) = min(0, ∞) = 0` and `v̄_I(x + y) = min(0, 1) = 0`; directly, `xⁿ ∈ Iⁿ ∖ Iⁿ⁺¹` gives
  `v̄_I(x) = 1`.
- The threshold form needs no hypothesis on minimal primes. For `I = 0` in a domain that is not a
  field and the one-element set `{v}` of §12.1's second Check, `v̄_0(x) = 0` for `x ≠ 0` (no power of
  `x` lies in `0¹`), and for `p ≥ 1` the condition `v(x^q) ≥ v(0) = ∞` fails for `x ≠ 0`; for `x = 0`
  both sides hold.
- The exponents are not interchangeable. For `I = (x²)` in `k[x]`, with Rees valuation `ord_x`, and
  `p = 1`, `q = 2`, the stated condition `ord_x(x²) = 2 ≥ ord_x(x²) = 2` holds, matching
  `v̄_I(x) = 1/2`; the condition with `p` and `q` swapped, `ord_x(x) ≥ ord_x(a)` for some `a ∈ I²`,
  asks `1 ≥ 4` and fails.

### 12.4 Asymptotic primes

For a Noetherian ring `R` and an ideal `I` in no minimal prime, the sets `Ass(R/(Iⁿ)‾)` increase with
`n` (§7.5 (c)), and their union is the set of centres `φᵢ⁻¹(m_{Vᵢ}) = {x : vᵢ(x) > 0}` of the Rees
valuation rings of `I`, a finite set (Ratliff; HS Discussion 10.1.3, Corollary 10.2.4, stated there for
every ideal and corrected here: for `I` in a minimal prime the union need not consist of centres, as the
third Check shows):
`IsReesValuationSet.setOf_mem_associatedPrimes_eq`. Route: by §12.1 (a), each
`φᵢ⁻¹(IⁿVᵢ)` is primary to the centre of `Vᵢ`, so `(Iⁿ)‾ = ⋂ᵢ φᵢ⁻¹(IⁿVᵢ)` is a primary decomposition, and
irredundancy for some `n` makes each centre associated (HS's argument). *Needs:* §§7.5, 12.1, 12.2;
Mathlib `associatedPrimes`.

**Checks.**

- For an `m`-primary ideal of a local ring every centre is `m`, and the union is `{m}`.
- For `I = (x², xy)` in `k[x, y]`: `(Iⁿ)‾ = xⁿ(x, y)ⁿ`, with associated primes `(x)` and `(x, y)`, the
  centres of `ord_x` and `ord_{(x, y)}`.
- `I` in a minimal prime is excluded: for `I = 0` in a domain that is not a field, `Ass(R/0̄) = {0}`,
  while a discrete valuation ring serving as Rees valuation ring has a nonzero centre.

### 12.5 Ratliff's theorems and the dimension formula

An ideal generated by `n` elements is a *parameter ideal* when its height is at least `n` (then, in a
Noetherian ring, exactly `n` when the ideal is proper, by Krull's height theorem, Mathlib's
`Ideal.height_le_spanFinrank`; the unit ideal has height `∞`). Prove:

- (a) (Ratliff) if `R` is a locally formally equidimensional Noetherian ring and `(x₁, …, xₙ)` is a
  parameter ideal, then `((x₁, …, x_{n−1})ᵐ)‾ : xₙ = ((x₁, …, x_{n−1})ᵐ)‾` for every `m` (for `m = 0`
  both sides are `R`), and every associated prime of `((x₁, …, xₙ)ᵐ)‾` has height `n` (HS Theorem
  5.4.1, Corollary 5.4.2): `mem_idealIntegralClosure_of_mul_mem_of_le_height` for the colon, with
  `n ≥ 1`, and `height_eq_of_mem_associatedPrimes_idealIntegralClosure` for the heights;
- (b) (Ratliff) a Noetherian ring in which `(Iᵐ)‾` has no embedded primes for every parameter ideal `I`
  and every `m ≥ 1` is locally formally equidimensional (HS Theorem 5.4.5, with (i) and (j));
- (c) (Ratliff's dimension formula theorem) for a Noetherian domain the following are equivalent: it is
  universally catenary; it satisfies the dimension formula; it is locally formally equidimensional
  (HS Theorem B.5.1; `tfae_isUniversallyCatenary_satisfiesDimensionFormula`, with Tau Ceti's
  `TauCeti.Excellence.IsUniversallyCatenary`); when they hold, every localization of a finitely generated algebra over it that is
  a domain satisfies them (HS Lemma B.3.4 in full);
- (d) a formally equidimensional Noetherian local ring is locally formally equidimensional, hence
  universally catenary, and every localization of a finitely generated algebra over it that is a domain
  satisfies the dimension formula (HS Theorem B.5.2);
- (e) if `(R, m)` is formally equidimensional, so is the generic residue extension `R(X)` of §9.5;
- (f) if `(R, m)` is formally equidimensional and `I` is any ideal, every minimal prime `P` of `gr_I(R)`
  has `dim gr_I(R)/P = dim R` (HS Proposition 5.4.8);
- (g) if `R` is a locally formally equidimensional Noetherian ring, so is `R[X]` (HS Lemma B.4.7);
- (h) a locally formally equidimensional Noetherian ring is universally catenary, and a locally formally
  equidimensional Noetherian domain satisfies the dimension formula (HS Theorem B.4.8);
- (i) (Katz) for a Noetherian ring `R` and an ideal `I`: if `P` is associated to `Ī`, there is a minimal
  prime `p ⊆ P` such that `P/p` is associated to the closure of `I(R/p)`; and if `p` is a minimal prime
  and `P` a prime minimal over `I + p`, then for all large `n`, `P` is associated to every ideal `J` with
  `Iⁿ ⊆ J ⊆ (Iⁿ)‾` (HS Lemma 5.4.4);
- (j) for a Noetherian ring `R` and an ideal `I`, `⋂ₙ (Iⁿ)‾` is the intersection of the minimal primes `P`
  with `I + P ≠ R` (the empty intersection being `R`); in particular, for a proper ideal `I` of a
  Noetherian local ring, `⋂ₙ (Iⁿ)‾` is the nilradical (HS Exercise 5.15).

Route. (a) (HS): localize at a prime minimal over `Jᵐ : r`, complete (base §1.6), pass to the quotients
by minimal primes (§10.3 (a), base §1.5) and to the normalization of a complete local domain (finite,
SchemeAndStackFoundations §0.20; §5.5; parameters remain parameters by §8.1 (c)); in the normalization
`S̄` of `R[Jt]`, finite over `R[Jt]`, `mS̄` has height at least two (§§8.1, 8.2), `S̄` satisfies Serre's
condition `(S₂)` (normal Noetherian domains, SchemeAndStackFoundations §§0.17, 4.13; Tau Ceti's
`TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`), so `α·m^lS̄ ⊆ S̄`
forces `α ∈ S̄` (HS Exercise 4.17; §10.2 (a)), and §6.5 reads `r ∈ (Jᵐ)‾`. The height statement follows by
localizing at an associated prime. (b): if `R` is local and not formally equidimensional, choose a
minimal prime `q` of `R̂` with `dim R̂/q < dim R` and elements `x₁, …, x_j` forming parameters both in `R` and
modulo `q`, where `j = dim R̂/q`, and put `I = (x₁, …, x_j)`; the second claim of (i) in `R̂`, for `q` and
the prime `mR̂` minimal over `IR̂ + q`, makes `mR̂` associated to `(Iⁿ)‾R̂` for large `n` (an ideal
between `IⁿR̂` and `(IⁿR̂)‾`), so `m` is associated to `(Iⁿ)‾` (faithful flatness), hence minimal over
`I` by the hypothesis, and `dim R = ht m ≤ j` by Krull's height theorem, a contradiction. (c): (1) ⇒ (2)
is §8.1 (a); (2) ⇒ (3) by (b): a
prime `q` associated to `(Iⁿ)‾`, `I` a parameter ideal, is the contraction of a height-one prime `Q` of the
Krull domain `S′` of §6.5 (§10.2 (e), (b)), with `ht(Q ∩ S) = ht Q` by §10.1 (f), and the dimension formula
bounds `ht q ≤ ht I`; (3) ⇒ (1) is (h), whose proof uses only the first two implications; for the last
clause, a localization of a finitely generated algebra over a universally catenary ring is universally
catenary. (d): for a prime `P` of `R` and a prime `Q` of `R̂` over it, (c) applied to the localizations
of the complete domains `R̂/q`, with `R̂` equidimensional and catenary, makes `(R̂_Q)^` equidimensional;
then descent of equidimensionality (§10.3 (d)) along `(R_P)^ → (R̂_Q)^`. This local map is faithfully
flat: modulo the `n`-th power of the maximal ideal of `(R_P)^` it is `R_P/PⁿR_P → (R̂_Q)^/Pⁿ(R̂_Q)^`,
flat because `(R̂_Q)^` is flat over `R_P`, and the Noetherian local criterion of flatness
(AdicSpacesPartIII §R2.10, *adic-local-flatness-criterion*) applies. (HS's proof of this flatness writes
every finite module over `(R_P)^` as the completion of a finite `R_P`-module, which fails for
`k[[x, y]]/(y − f(x))` over `k[x, y]_{(x, y)}`, `f ∈ xk[[x]]` transcendental over `k(x)`.) Then (h) and
§8.1 (a). (e): (d) and (g),
`R(X)` being a localization of `R[X]`. (f): reduce to a domain; by (d) `R[It, t⁻¹]` is catenary of
dimension `dim R + 1` (§8.2), and minimal primes over `t⁻¹` have height one. (g): for a prime `Q` of
`R[X]`, localize at `Q ∩ R`, complete (the completion of `R[X]_Q` is that of a localization of `R̂[X]`) and
pass to the quotients by the minimal primes of the equidimensional `R̂` (§10.3 (b)), so that `R` is a
complete local domain. Then `R` is universally catenary (SchemeAndStackFoundations §0.21), hence so is the
Noetherian domain `R[X]`, and (1) ⇒ (2) ⇒ (3) of (c) makes it locally formally equidimensional. (HS argue
the case `Q = (Q ∩ R)R[X]` through the converse of §10.3 (e), which fails.) (h): (g) and §10.3 (a) give
catenarity of every finite-type algebra, then §8.1 (a). (i): localize at `P` (§5.2), so that `P` is the
maximal ideal. For the first claim write `P = Ī : r`; as `r ∉ Ī`, the base's §1.5 gives a minimal prime
`p` with the image of `r` outside the closure of `I(R/p)`, and `P/p` is the colon of that closure by the
image of `r`. For the second, as `p` is minimal, the primary components of `0` other than the
`p`-primary one are not contained in `p`, so their intersection has an element `x ∉ p`; as a power of `p`
lies in the `p`-primary component, `x` kills it. This `x` is not nilpotent and `I` lies in the maximal
ideal `P`, so by (j) there is `k` with both `x ∉ (I^k)‾` and `xp^k = 0` (both persist as `k` grows). As
`P` is the radical of `I + p`, some `P^c` lies in `I + p`, so `P^{2cn} ⊆ Iⁿ + pⁿ`; for `n ≥ k` the product
`xP^{2cn}` then lies in `Iⁿ ⊆ J`, while `x ∉ J` because `J ⊆ (Iⁿ)‾ ⊆ (I^k)‾`. So `J : x` is a proper ideal
containing a power of the maximal ideal `P`, and `P` is associated to `J`. (j): `⊇` by the base's §1.5,
modulo each minimal prime `P`: an element of the right side maps to `0` when `I + P ≠ R`, and the image
of `Iⁿ` is the unit ideal when `I + P = R`. `⊆`: let `x` lie in every `(Iⁿ)‾` but outside a minimal prime
`P` with `I + P ≠ R`, and put `D = R/P`; the image `x̄ ≠ 0` lies in every `((ID)ⁿ)‾` (base §1.5). If
`I ⊆ P`, these closures are `0` for `n ≥ 1`, the zero ideal of the domain `D` being prime (§5.1). Otherwise `ID` is a nonzero proper ideal, inside a nonzero maximal ideal `M` of `D`; a discrete
valuation ring `V` between `D` and its fraction field with centre `M` (§7.1 (c)) has
`((ID)ⁿ)‾ ⊆ (ID)ⁿV` (§7.2), whose elements have value at least `n`, and `x̄` cannot have value at least
`n` for every `n`. *Needs:* §§5.1, 5.2, 5.5, 6.3, 6.5, 7.1, 7.2, 8.1, 8.2, 9.5, 10.1–10.3; base §§1.5,
1.6; SchemeAndStackFoundations §§0.16, 0.17, 0.20, 0.21, 4.13; AdicSpacesPartIII §R2.10; Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`, `TauCeti.Excellence.IsUniversallyCatenary`,
`TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`.

**Checks.**

- (c): `k[x, y]` satisfies all three; the non-catenary Noetherian local domain recorded in
  SchemeAndStackFoundations §0.16 (*IsCatenary.test_nagata*) satisfies none, in particular it is not
  formally equidimensional.
- (f): `R = k[[x, y]]/(xy)` is formally equidimensional, and for `I = (x)`,
  `gr_I(R) ≅ k[[y]][X]/(yX)`, whose minimal primes `(X)` and `(y)` both have one-dimensional quotients.
- (a) for `n = 1` reads `(0ᵐ)‾ : x₁ = (0ᵐ)‾`, that is, a parameter `x₁` is a nonzerodivisor modulo the
  nilradical.
- (j) in `k × k` with `I = k × 0`: `I` is idempotent and prime, so `(Iⁿ)‾ = I` for `n ≥ 1` and the
  intersection is `k × 0`; the minimal prime `0 × k` has `I + P = R` and is left out. Intersecting over
  all minimal primes would give the nilradical `0`; the two agree when every minimal prime `P` has
  `I + P ≠ R`, as for a proper ideal of a local ring.

### 12.6 Localization, centres and the analytic spread

Let `R` be a Noetherian ring.

- (a) For an ideal `I` in no minimal prime and a multiplicative set `W`, the Rees valuation rings of
  `W⁻¹I` are those of `I` whose centre does not meet `W` (HS Proposition 10.4.1).
- (b) For such an `I` and a prime `P ⊇ I`: if `ℓ(I_P) = dim R_P`, then `P` is the centre of a Rees
  valuation ring of `I`; conversely, if `R` is locally formally equidimensional and `P` is such a centre,
  `ℓ(I_P) = dim R_P` (HS Theorem 10.4.2, corrected here to `P ⊇ I`: for `P ⊉ I` the localization `I_P`
  is the unit ideal, of analytic spread `1`, see the first Check).
- (c) (McAdam) For a formally equidimensional Noetherian local ring `(R, m)` and a proper ideal `I`, `m` is
  associated to `(Iⁿ)‾` for some `n` exactly when `ℓ(I) = dim R` (HS Theorem 5.4.6, stated there for every
  ideal; properness is needed, see the first Check):
  `exists_maximalIdeal_mem_associatedPrimes_iff_analyticSpread_eq`.
- (d) (Burch) For every Noetherian local ring `(R, m)` and proper ideal `I` with `ℓ(I) = dim R`, `m` is
  associated to `(Iⁿ)‾` for all large `n` (HS Proposition 5.4.7, likewise stated for every ideal):
  `exists_forall_maximalIdeal_mem_associatedPrimes_of_analyticSpread_eq`.

Route. (a): localize the defining intersection (§5.2) and check irredundancy. (b): by (a) reduce to `P`
maximal; then (d) and §12.4 give the first claim, (c) and §12.4 the converse. (c): if `m` is associated to
some `(Iⁿ)‾`, the first claim of §12.5 (i), for `Iⁿ`, gives a minimal prime `p` with `m/p` associated to the
closure of `Iⁿ(R/p)`, and `R/p` is formally equidimensional (§10.3 (a)); §6.3 (f) gives
a prime `Q` of the extended Rees algebra over `m` associated to `(t⁻ⁿS)‾`, of height one by §12.5 (a), (d),
and the dimension formula (§12.5 (c)) forces `trdeg κ(Q) = dim R ≤ ℓ(I)`. (d): a prime `Q` of
`R[It, t⁻¹]` over `m` whose image in `F_I` is minimal of dimension `ℓ(I)` has height one (§8.2 (a)), is
minimal over `t⁻¹`, hence associated to every `(t⁻ⁿS)‾`, and §6.3 (f) with §7.5 (c) concludes. *Needs:*
§§5.2, 6.3, 7.5, 8.2, 10.3, 12.4, 12.5.

**Checks.**

- Properness is needed in (c), (d): `ℓ(R) = 1`, so for `dim R = 1` and `I = R`, `ℓ(I) = dim R` while
  `R/(Rⁿ)‾ = 0` has no associated primes; and `P ⊇ I` is needed in (b) for the same reason: in `k[x, y]`
  with `I = (x)` and `P = (y)`, `I_P = R_P` has `ℓ(I_P) = 1 = dim R_P`, while the only Rees valuation of
  `(x)` is `ord_x` (§12.1 (d)), with centre `(x) ≠ (y)`.
- In `k[[x, y]]`: `I = (x)` has `ℓ = 1 < 2` and `(xⁿ)` has the single associated prime `(x)`; `I = (x², xy)`
  has `ℓ = 2` and `m` is associated to `(Iⁿ)‾ = xⁿmⁿ`.
- Formal equidimensionality is needed in (c): in `R = k[[x, y, z]]/(xy, xz)` with `I = (x + y)`, the image
  of `I` in the line `R/(y, z) = k[[x]]` is `(x)`, whose Rees valuation `ord_x` has centre `m`, so `m` is
  associated to `(Iⁿ)‾` (§12.4), while `ℓ(I) = max(ℓ((y)k[[y, z]]), ℓ((x)k[[x]])) = 1 < 2 = dim R` (§8.2 (c)).

### 12.7 Divisorial valuations

For a Noetherian domain `R` with fraction field `K`, a valuation ring `V` of `K` containing `R`, with
centre `P = m_V ∩ R`, is *divisorial* with respect to `R` when `trdeg_{κ(P)} κ(V) = ht P − 1` (HS
Definition 9.3.1). Prove:

- (a) a divisorial valuation ring with respect to a Noetherian domain is a discrete valuation ring; if `R`
  is locally analytically unramified, it is essentially of finite type over `R` (HS Theorem 9.3.2);
- (b) for `R` locally analytically unramified, a discrete valuation ring `V` between `R` and `K`, and a
  finitely generated `R`-algebra `S` between `R` and `V`: if `V` is divisorial with respect to `R`, it is
  divisorial with respect to `S`, and conversely when the dimension formula holds between `R` and `S`
  (HS Lemma 9.3.3);
- (c) for a Noetherian ring `R`, an ideal `I` in no minimal prime and a Rees valuation ring `V` of `I` with
  centre `P`, there are a minimal prime `q` of the completion of `R_P` and a Rees valuation ring `W` of `I`
  there, on the domain `(R_P)^/q`, contracting to `V`; for every such `q`,
  `trdeg_{κ(P)} κ(V) = dim (R_P)^/q − 1`; so if `R_P` is formally equidimensional,
  `trdeg_{κ(P)} κ(V) = ht P − 1`, and for a domain `R`, `V` is divisorial (HS Proposition 10.4.3, stated
  there for every ideal and corrected here: the uniqueness of §12.1 (c) that the argument uses needs `I`
  outside the minimal primes);
- (d) every divisorial valuation ring with respect to a Noetherian local domain is a Rees valuation ring
  of some ideal primary to its centre (HS Proposition 10.4.4).

Route. (a): choose `x, x₂, …, x_d` in `P` with the `xᵢ/x` units of `V` independent in `κ(V)`; `V` is the
localization of the Krull domain `S̄`, `S = R[I/x]`, at a height-one prime by Cohen's dimension inequality
(§8.1 (b), §10.2); with §11.3, `S̄` is finitely generated. (b): §8.1. (c): the minimal primes of the
completion contract to minimal primes of `R_P` (flat going down), so `I` extends into none of them; then
base §1.6, uniqueness §12.1 (c), §11.3 and §12.5 (c) on `(R_P)^/q`. (d): the construction of (a) with `I`
between `(x, x₂, …, x_d)` and `(x, x₂, …, x_d) + Pⁿ`, and §12.2 (b). *Needs:* §§8.1, 10.2, 11.3, 12.1,
12.2, 12.5; base §1.6.

**Checks.**

- `ord_{(x, y)}` on `k[x, y]` has residue field `k(y/x)`, of transcendence degree `1 = ht(x, y) − 1`: it
  is divisorial, the Rees valuation of `(x, y)`.
- The valuation of `k(x, y)` induced by `k[x, y] → k[[t]]`, `x ↦ t`, `y ↦` a power series in `t·k[[t]]`
  transcendental over `k(t)`, is discrete with centre `(x, y)` and residue field `k`, of transcendence
  degree `0 ≠ 1`: not divisorial (HS Example 6.7.3), hence by (c) not a Rees valuation of any nonzero ideal of the regular
  local ring `k[x, y]_{(x, y)}`, whose completion `k[[x, y]]` is a domain. It is a Rees valuation ring of
  the zero ideal (§12.1's second Check), where (c) would give `trdeg_k κ(V) = 2 − 1 = 1`: this is why (c)
  assumes `I` in no minimal prime.

### 12.8 Products and polynomial extensions

Let `R` be a Noetherian domain and `I`, `J` nonzero ideals, and write `RV(I)` for the set of Rees valuation
rings. Prove (HS Propositions 10.4.5, 10.4.7, 10.4.8, 10.4.9):

- (a) `RV(I) ∪ RV(J) ⊆ RV(IJ)`;
- (b) equality holds if `I` is locally principal;
- (c) equality holds if `R` is locally formally equidimensional of dimension at most two;
- (d) for a variable `X`, `RV(I·R[X])` consists of the Gauss extensions to `K(X)` of the members of
  `RV(I)`: the valuation rings `V(X) = V[X]_{m_V V[X]}` of ClassicalAdicEtaleCohomology §5.3 (HS Remark
  6.1.3).

Route. (a): for `V ∈ RV(I)` a localization of the closure of `R[I/a]` and `b ∈ J` with `JV = bV`, `V` is a
localization of the closure of `R[IJ/(ab)]` (§12.2 (b)). (b): locally `I = (x)`, and a Rees valuation of
`xJ` either contains `R[J/b]` or is a localization of `R̄` at a prime minimal over `x`. (c): the centre
`p` of a Rees valuation of `IJ` has height one or two; §12.7 (c) gives `trdeg κ(V) = ht p − 1`; height one
uses §12.2 (d), height two the dimension inequality §8.1 (b) on one of the charts. (d): §6.7 gives
`(IⁿR[X])‾ = (Iⁿ)‾R[X]`, and a Gauss valuation takes on `IⁿR[X]` the minimum over coefficients. *Needs:*
§§6.7, 8.1, 12.2, 12.7; ClassicalAdicEtaleCohomology §5.3.

**Checks.**

- (c) fails in dimension three: in `k[X, Y, Z]` with `I = (X, Y)`, `J = (X, Z)`, `RV(I) ∪ RV(J)` consists
  of `v₁ = ord_{(X, Y)}` and `v₂ = ord_{(X, Z)}`, and `RV(IJ)` is larger, since
  `v₁(X) = v₂(X) = 1 = v₁(IJ) = v₂(IJ)` would otherwise put `X` in `(IJ)‾`, although `IJ ⊆ (X, Y, Z)²`.
  The extra member is `ord_{(X, Y, Z)}`, with value `2`: `IJ = (X², XY, XZ, YZ)` is monomial, and by
  §12.9 its Rees valuations come from the facets `a + b = 1`, `a + c = 1` and `a + b + c = 2` of its
  Newton polyhedron, the last spanned by all four exponents (HS Example 10.4.6).
- (b): `I = (x)`, `J = (x, y)` in `k[x, y]`: `RV(IJ) = {ord_x, ord_{(x, y)}}`, as in §12.2's Check.

### 12.9 Rees valuations of monomial ideals

Let `k` be a field and `I` a nonzero monomial ideal of `k[X₁, …, X_d]`. For a nonzero `w ∈ ℕ^d`, the
*monomial valuation* `v_w` sends a polynomial to the least `w·b` over the exponents `b` of its monomials
(HS Definition 6.1.4). Then the Rees valuations of `I` are monomial valuations (HS Proposition 10.3.4),
namely the `v_w` for the facets of the Newton polyhedron of `I` not contained in a coordinate hyperplane:
such a facet has a supporting equation `w·b = c` with `w` the primitive nonnegative integral normal and
`c > 0`, and then `v_w(I) = c` (HS Theorem 10.3.5, as corrected by the remark after it: the facets in
coordinate hyperplanes give no Rees valuation). Route: the charts `R[I/aⱼ]`, `aⱼ` monomial generators, are
`ℤ^d`-graded monomial subalgebras of the Laurent polynomial ring `k[X₁^{±1}, …, X_d^{±1}]`, an integrally
closed domain with the same fraction field, so their normalizations are their integral closures there,
monomial by the graded integral closure of §6.1 (for the `ℤ^d`-grading); so §12.2 (b) gives monomial
valuations, and §12.1 (c) identifies them with the facets of the Newton polyhedron of §6.4. *Needs:*
§§6.1, 6.4, 12.1, 12.2.

**Checks.**

- `I = (X, Y)`: the Newton polyhedron `{a + b ≥ 1, a, b ≥ 0}` has the facets `a + b = 1`, `a = 0` and `b = 0`;
  only the first gives a Rees valuation, `ord_{(X, Y)}`.
- `I = (X³, XY, Y²)`: the facets `a + b = 2` and `a + 2b = 3` give `v₁ = a + b` with `v₁(I) = 2` and
  `v₂ = a + 2b` with `v₂(I) = 3`; the lines `a + 3b = 3` and `2a + b = 2` bounding `(X³, Y)` and `(X, Y²)`,
  with `I = (X³, Y) ∩ (X, Y²)`, do not give Rees valuations: `X³Y²` satisfies `9 ≥ 3·3` and `8 ≥ 3·2` but is
  not in `(I³)‾` (HS, after Theorem 10.3.5).
- `I = (X²)` in `k[X, Y]`: the polyhedron `{a ≥ 2}` gives `v_{(1, 0)} = ord_X` with value `2`, as §12.1 (d)
  predicts.

### 12.10 Rational powers

For a Noetherian ring `R`, an ideal `I` and a nonnegative rational `α = p/q` (`p, q ∈ ℕ`, `q ≥ 1`), put
`I_α = {x : x^q ∈ (I^p)‾}` (HS Definition 10.5.1). Prove (HS Proposition 10.5.2, Definition 10.5.3,
Example 10.5.4, Proposition 10.5.5, Theorem 10.5.6):

- (a) `I_α` is well defined and an integrally closed ideal; `I_n = (Iⁿ)‾` for `n ∈ ℕ`; `α < β` implies
  `I_β ⊆ I_α`; `I_αI_β ⊆ I_{α+β}`; `I_{>α} = ⋃_{β>α} I_β` equals `I_{α+ε}` for small `ε > 0`, and
  `I_{>0} = √I`;
- (b) if `I` has positive height, with Rees valuations `v₁, …, v_r` and `e` the least common multiple of the
  `vᵢ(I)`: `x ∈ I_α` exactly when `vᵢ(x) ≥ α·vᵢ(I)` for all `i`, and `I_α = I_{⌈eα⌉/e}` for every `α`;
- (c) for such `I`, with `u` a variable and `t = uᵉ`, the integral closure `T` of `R[It, t⁻¹]` in
  `R[u, u⁻¹]` is `⊕_{i∈ℤ} Jᵢuⁱ` with `Jᵢ = R` for `i ≤ 0` and `Jᵢ = I_{i/e}` for `i > 0`;
  `T/u⁻¹T ≅ ⊕_{α∈ℚ≥0} I_α/I_{>α}`, an `ℕ`-graded ring with degree-zero part `R/√I`; and `u⁻¹T` is a radical
  ideal.

Route: HS's, with §6.1 for the grading of `T`, §12.1 (a) for (b) and the Noetherian property for the
stabilization in (a). *Needs:* §§6.1, 6.3, 12.1, 12.2.

**Checks.**

- `I = (x², y²)` in `k[x, y]`: `e = 2`, `I_{1/2} = (x, y)`, `I_{3/2} = (x, y)³`, and `T = R[(x, y)u, u⁻¹]`, so
  `T/u⁻¹T = gr_{(x, y)}(R) = k[X, Y]`, reduced.
- `I = R`: there are no Rees valuations, `e = 1` (the least common multiple of the empty family), and
  `I_α = R` for every `α`.
- `α = 0`: `I_0 = R`.

### Examples

- For `I = (x², xy)` in `k[x, y]`: `RV(I) = {ord_x, ord_{(x, y)}}`, `v̄_I = min(ord_x, ord_{(x, y)}/2)`,
  `⋃ Ass(R/(Iⁿ)‾) = {(x), (x, y)}`, `ℓ(I_{(x, y)}) = 2 = dim`, and `I_{1/2} = (x)`.

### Dependencies

Layers 5–11; base §§1.5, 1.6; ClassicalAdicEtaleCohomology §5.3; SchemeAndStackFoundations §§0.16, 0.17,
0.20, 0.21, 4.13; AdicSpacesPartIII §R2.10; Tau Ceti completion, Krull–Akizuki, universally catenary
rings; Mathlib `IsDiscreteValuationRing`, `associatedPrimes`.

## Layer 13: the multiplicity theorems of Rees and Böger

Throughout, `(R, m)` is a Noetherian local ring of dimension `d` and multiplicities are those of the
Conventions.

### 13.1 Cohen–Macaulay colength and multiplicity modulo an element

- (a) If `R` is Cohen–Macaulay with infinite residue field, `I` is `m`-primary and `J` is a minimal
  reduction of `I`, then `e(I) = λ(R/J)` (HS Proposition 11.2.2).
- (b) Let `I` be `m`-primary, `x ∈ I`, `M` a finite module of dimension `d`, `M′ = M/xM` and `I′` the image
  of `I` in `R′ = R/xR`. If `dim R′ = d − 1`, then `e(I′; M′) ≥ e(I; M)`, the left side normalised at
  `d − 1`, with equality exactly when the lengths `λ((IⁿM :_M x)/Iⁿ⁻¹M)` agree for large `n` with a
  polynomial of degree at most `d − 2` (HS Lemma 11.1.7).

Route. (a): `J` is generated by `ℓ(I) = d` elements (the base's §2.2; `ℓ(I) = d` by §§8.2, 9.6, as
`ht I = d`), a system of parameters, hence a regular sequence; `e(J) = λ(R/J)` is
DeformationAndDerivedPatchingAlgebra §3.13's equality for Cohen–Macaulay modules; and `e(J) = e(I)`
by the base's §4.1, as `J̄ = Ī` (base §1.3) and `√J = m`. (b): the
exact sequence `0 → (IⁿM :_M x)/Iⁿ⁻¹M → M/Iⁿ⁻¹M → M/IⁿM → M/(xM + IⁿM) → 0` compares the Hilbert–Samuel
polynomials, whose degree-`d` parts cancel. *Needs:* §§8.2, 9.6; base §§1.3, 2.2, 4.1;
DeformationAndDerivedPatchingAlgebra §§3.11–3.13; PadicLocalLanglandsForGL2Qp §0.5.

**Checks.**

- (a): for `R = k[[x, y]]` and `I = (x, y)²` with minimal reduction `J = (x², y²)`, `e(I) = 4 = λ(R/J)`.
- (a) needs Cohen–Macaulayness: for `R = k[[x, y]]/(x², xy)`, `d = 1`, `I = m` and `J = (y)` (a reduction:
  `ym = m²`), `e(m) = 1` while `λ(R/yR) = λ(k[[x]]/(x²)) = 2`.
- (b) with `x` a regular parameter of `k[[x, y]]` and `I = m`: `e(m′) = 1 = e(m)`, and the lengths
  `λ((mⁿ : x)/mⁿ⁻¹) = 0`.

### 13.2 Rees's multiplicity theorem

If `R` is formally equidimensional and `I ⊆ J` are `m`-primary ideals, then `J ⊆ Ī` exactly when
`e(I) = e(J)` (Rees; HS Theorem 11.3.1): `le_idealIntegralClosure_iff_multiplicityCoefficient_eq`,
with `e(I)` and `e(J)` read off their Hilbert–Samuel polynomials as in the Conventions.

Route (HS, Schaub's proof, with the normalization made explicit). If `J ⊆ Ī` then `Ī = J̄` and the base's
§4.1 applies. Conversely induct on `d`; for `d = 0` every proper ideal is nilpotent. Pass to `R(X)`
(§9.5; formal equidimensionality is kept, §12.5 (e); multiplicities are kept,
DeformationAndDerivedPatchingAlgebra §§3.12–3.13) to make the residue field infinite, then to `R̂`
(DeformationAndDerivedPatchingAlgebra §3.12; the base's §1.6 descends the conclusion). By the
associativity formula of PadicLocalLanglandsForGL2Qp §0.5, all minimal primes of `R̂` having dimension `d`,
`e(I) = Σ λ(R_P)e(I(R/P))` and likewise for `J`, while `e(J(R/P)) ≤ e(I(R/P))`; so equality holds for each
`R/P`, and the base's §1.5 reduces to a complete local domain. Pass to its normalization `R̄`, a complete
local normal domain finite over `R` (SchemeAndStackFoundations §0.20): multiplicities scale by the degree
of the residue field extension (DeformationAndDerivedPatchingAlgebra §3.12, finite local maps), and §5.5
descends. Replace `I` and `J` by the normal ideals `(I^{kl})‾` and `(J^{kl})‾` of the base's §3.3, which
multiplies both multiplicities by `(kl)^d` (DeformationAndDerivedPatchingAlgebra §3.12) and loses
nothing, since `J^{kl} ⊆ (I^{kl})‾` implies `J ⊆ I_1 = Ī` (§12.10 (a)). Take a superficial element `x` of `I`
(DeformationAndDerivedPatchingAlgebra §3.13), a nonzerodivisor with `Iⁿ : x = Iⁿ⁻¹` (§9.3), raising to a
power so that this holds for all `n`. By §13.1 (b) and `I′ ⊆ J′`, `e(I′) = e(J′) = e(J)` in `R/xR`, and `x ∉ J²`.
The initial form `x*` of `x` in `gr_J(R)` has degree one; its annihilator has dimension at most `d − 1` by
§13.1 (b), every minimal prime of `gr_J(R)` has dimension `d` (§12.5 (f)), and `gr_J(R) = R[Jt, t⁻¹]/(t⁻¹)` has
no embedded primes, since `R[Jt, t⁻¹]` is a Noetherian normal domain (§6.5) in which the principal ideal
`t⁻¹` has none (§10.2 (b), (c)); so `x*` is a nonzerodivisor. By induction (`R/xR` is formally
equidimensional, §10.3 (c)) `J′ ⊆ (I′)‾`, so `J′ⁿ = I′J′ⁿ⁻¹`, and `Rx ∩ Jⁿ = xJⁿ⁻¹` lifts this to `Jⁿ = IJⁿ⁻¹`.
*Needs:* §§5.5, 6.5, 9.3, 9.5, 10.2, 10.3, 12.5, 12.10, 13.1; base §§1.5, 1.6, 3.3, 4.1;
DeformationAndDerivedPatchingAlgebra §§3.11–3.13; PadicLocalLanglandsForGL2Qp §0.5;
SchemeAndStackFoundations §0.20.

**Checks.**

- Formal equidimensionality cannot be dropped: in `R = k[[x, y, z]]/(xy, xz)` (`d = 2`),
  `I = (y, z, x²) ⊆ J = m` are `m`-primary, and only the plane `R/(x) = k[[y, z]]` counts in the associativity formula, where
  both images are `(y, z)`: `e(I) = e(J) = 1`. But `x ∉ Ī`, since in the line `R/(y, z) = k[[x]]` the image of
  `I` is `(x²)` (base §1.5).
- In `k[[x, y]]`: `I = (x², y²) ⊆ J = (x, y)²` have `e = 4` and `J ⊆ Ī`; `I = (x², y²) ⊆ J = (x, y²)` have
  `e(I) = 4 ≠ 2 = e(J)`, and `x ∉ Ī`.

### 13.3 Böger's theorem

If `R` is formally equidimensional and `I ⊆ J` are ideals with `ℓ(I) = ht I` and `J ⊆ √I`, then `J ⊆ Ī`
exactly when `e(I_P) = e(J_P)` in `R_P` for every prime `P` minimal over `I` (Böger; HS Corollary 11.3.2;
`J ⊆ √I` makes each `J_P` primary to the maximal ideal of `R_P`, and `J ⊆ Ī` implies `J ⊆ √I`):
`le_idealIntegralClosure_iff_forall_mem_minimalPrimes_multiplicityCoefficient_eq`. Route: by
§§9.5, 12.5 (e) one may assume the residue field infinite; a minimal reduction `K` of `I` is then a
parameter ideal with `ht I` generators (the base's §2.2), and `K̄ = Ī`, so by §12.5 (a) every associated
prime of `Ī` is minimal over `I`. Thus `J ⊆ Ī` can be tested at these primes (§5.2), where `R_P` is formally
equidimensional (§12.5 (d)) and §13.2 applies. *Needs:* §§5.2, 9.5, 12.5, 13.2; base §2.2.

**Checks.**

- In `k[[x, y, z]]` with `I = (x², y²)`, `ht I = ℓ(I) = 2`, `P = (x, y)`: `J = (x², xy, y²)` has
  `e(J_P) = 4 = e(I_P)` and `J ⊆ Ī`; `J = (x, y²)` has `e(J_P) = 2 ≠ 4`, and `x ∉ Ī`.
- `ℓ(I) = ht I` cannot be dropped: in `k[[x, y]]`, `I = (x², xy)` has `ht I = 1 < 2 = ℓ(I)`; with `J = (x)`,
  the only prime minimal over `I` is `(x)`, where `I_P = J_P = xR_P` (`y` is a unit), so the multiplicities
  agree, but `Ī = x(x, y)` (§5.4) does not contain `x`: the embedded prime `(x, y)` of `Ī` escapes the test.

### Examples

- For a regular local ring `R` with infinite residue field and an `m`-primary `I`, `e(I) = λ(R/J)` for
  every minimal reduction `J` (§13.1), and `I` is integrally closed exactly when every `m`-primary `J ⊋ I`
  has `e(J) < e(I)` (§13.2).

### Dependencies

Layers 5–12; base §§1.3, 1.5, 1.6, 2.2, 3.3, 4.1; DeformationAndDerivedPatchingAlgebra §§3.11–3.13;
PadicLocalLanglandsForGL2Qp §0.5; SchemeAndStackFoundations §0.20.

## Downstream consumers

- Roadmaps on weighted blow-ups and Rees algebras of filtrations use the values of valuations on ideals
  (§7.4), the Nagata finiteness of integral closures of graded subalgebras (§11.4), the Rees valuations
  of monomial ideals (§12.9) and rational powers (§12.10).
- Roadmaps on spaces of valuations and model functions use the elementary laws (§5.1), the valuative
  criterion (§7.3), values on ideals (§7.4), the asymptotic Samuel function (§§7.6, 12.3) and Rees
  valuations (§§12.1–12.4).
- Roadmaps on cone complexes and toroidal geometry use Newton polyhedra (§§6.4, 12.9).
- The continuation of this theory to normal homomorphisms, sheaves of ideals and normalized blow-ups
  (see Scope and ownership below) uses §§5.4 (b), 6.2, 6.5, 7.3, 11.4 and 12.2.

## Scope and ownership

**Owned here.** Layers 5–13 above: the laws of integral closure beyond the base's, the module criteria,
principal and invertible ideals of normal rings and integral extensions (Layer 5); graded integral
closure, the integral closure of a submodule of an algebra, extended and multi-Rees algebras,
homogeneous and monomial ideals, the closure of Rees algebras in their rings of fractions, stability
and smooth base change (Layer 6); the valuative criterion in its domain, ring-map and Noetherian forms,
values of valuations on ideals and the asymptotic Samuel function (Layer 7); Cohen's dimension
inequality, its equality over universally catenary rings and the dimension formula, the exact dimensions
of Rees algebras and associated graded rings, and graded Noether normalization (Layer 8); reductions,
reduction numbers, superficial elements over any residue field, minimal reductions, the generic residue
extension and the bounds `ht I ≤ ℓ(I) ≤ dim R` (Layer 9); integral closures of Noetherian domains, Krull
domains with the Mori–Nagata theorem and formally equidimensional local rings (Layer 10); analytically
unramified rings and the finiteness theorems of Rees and over Nagata rings (Layer 11); Rees valuations,
asymptotic primes, Ratliff's theorems with the dimension formula theorem, divisorial valuations, and
rational powers (Layer 12); the multiplicity theorems of Rees and Böger (Layer 13). Krull domains,
Cohen's dimension inequality for extension domains that need not be finitely generated, the dimension
formula, graded Noether normalization and formal equidimensionality are general commutative algebra that
no other roadmap owns; they are built here at the generality of their sources.

**Stated by other roadmaps and imported.** The integral closure of an ideal, its first laws, reductions,
the fibre cone and analytic spread, the Northcott–Rees theorem, Rees's characterization of
analytically unramified local rings, the finiteness of the integral closure of `R[It]` over them and the
invariance of multiplicity: IntegralClosureOfIdealsAndReductions, Conventions and §§1.1–1.6, 2.1–2.3,
3.1–3.3, 4.1. In particular an `m`-primary ideal and each of its reductions have the same
multiplicity on every finite module (HS Proposition 11.2.1): this is the base's §4.1 with its §1.3,
and §§13.1, 13.2 cite it there. Hilbert–Samuel polynomials and multiplicities, their associativity
and their behaviour
under completion, flat and finite local maps, `e(Iʳ) = rᵈe(I)`, the Cohen–Macaulay length equality,
superficial elements of `m`-primary ideals over an infinite residue field, the generic residue extension
`R(X)` and formally unmixed rings: PadicLocalLanglandsForGL2Qp §0.5 and
DeformationAndDerivedPatchingAlgebra §§3.11–3.13. The dimension inequality for finitely generated
extension domains of a Noetherian domain and the bound `dim A[Jt] ≤ dim A + 1` for the Rees algebra of a
Noetherian ring: DeformationAndDerivedPatchingAlgebraPartII §K3.6. The Noetherian local criterion of
flatness: AdicSpacesPartIII §R2.10, *adic-local-flatness-criterion*. The extended Rees algebra and the
associated graded ring: GroebnerGeometry §4.2. Catenary and universally catenary rings, Serre's
conditions, Japanese and Nagata rings, excellence of complete local rings and linear Noether
normalization: SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13. The height-one
intersection theorem: LogicAndDefinabilityInNumberTheoryPartII §6.3. Gauss valuations:
ClassicalAdicEtaleCohomology §5.3. The bound `ℓ(I) ≤ μ(I)` of HS Corollary 8.4.3 is the base's §2.3
for the reduction `J = I`, which §9.6 cites. TorsionCohomologyInfrastructure §0.7 uses
the closure of the image of `I` in a finite algebra `S`, the case of §6.2 that for `S` integral over `R`
is the closure of the ideal `IS`, for its trace theorems, which are its own.

**Already in the library.** The integral closure of a domain (indeed of any subring of a field) is the
intersection of the valuation rings containing it: Mathlib's `iInf_valuationSubring_superset`, so §7.5
(f) states only the Noetherian refinement. Smooth base change of integral closures:
`TensorProduct.toIntegralClosure_bijective_of_smooth`, which §6.7 applies to Rees algebras. Stability
of a filtration and finiteness of its Rees module: `Ideal.Filtration.submodule_fg_iff_stable` (§6.6).
Krull's height theorem: `Ideal.height_le_spanFinrank`. The characterizations of discrete valuation
rings among Noetherian local domains: `IsDiscreteValuationRing.TFAE` (§7.1 (b)). Noether normalization
over a field, without grading: `exists_finite_inj_algHom_of_fg` (`Mathlib/RingTheory/NoetherNormalization.lean`);
§8.3 is its graded form. Tau Ceti has Krull–Akizuki (`TauCeti.IsIntegralClosure.isNoetherianRing`),
universally catenary rings and the catenarity of their finite-type algebras, Japanese, N-1 and Nagata
rings, the faithful flatness and Noetherianity of completions, and Serre's criterion for normality
(`TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`),
all used above as stated there.

**Outside this roadmap.**

- Normal ring homomorphisms and base change of integral closure along them (HS Chapter 19; EGA IV
  (6.8.1), (6.14.1), (6.14.4), (6.14.5)), integral closure under completion for non-`m`-primary ideals (HS
  Corollary 19.2.5, Example 19.2.6), the integral closures of ideal sheaves and of graded
  `𝒪_X`-algebras, Lipman's completion of quasi-coherent submodules of the function field, the valuative
  criterion on schemes, Nagata finiteness on schemes, and normalized blow-ups with their universal
  property, Rees algebra description, contracted ideals, towers and base change (Lipman §§5–6;
  Illusie–Temkin, Exposé VIII, §2.2; Ma–Schwede, Appendix A; EGA III (2.3.5)–(2.3.7); Temkin 2023,
  Corollary A.1.2). They carry the ring theory here to schemes and base change, and need normal
  homomorphisms, which nothing above uses.
- The `j`-multiplicity and the Flenner–Manaresi criterion (HS Theorem 11.3.5): no proof is available in the
  sources (HS states it without proof), and the theory of `j`-multiplicities belongs with multiplicities of
  non-`m`-primary ideals.
- The characterization of analytically unramified local rings by the finiteness of the integral
  closure of the Rees algebra of a submodule `M` of a finitely generated free module `F` in the symmetric
  algebra of `F`, of which multi-Rees algebras are the case `M = I₁ ⊕ ⋯ ⊕ I_r ⊆ R^r` (Kodiyalam–Verma,
  Theorem 1, a preprint), and the generic-rank description of the multiplicity of a system of
  parameters.
- The Briançon–Skoda theorem, tight closure, the Lipman–Sathaye theorem and adjoint ideals; Zariski's
  theory of complete ideals in two-dimensional regular local rings; joint reductions and mixed
  multiplicities; integral closure of modules and the Buchsbaum–Rim multiplicity; algorithms; Rees
  algebras of filtrations as objects, weighted blow-ups and valuative `ℚ`-ideals; monomial and
  quasi-monomial valuations of regular local rings beyond §12.9; derivations and integral closure;
  monoidal ideals and saturated log blow-ups (AdicCoefficientsAndComparisonsPartII §4.2).

## Exact supplier contracts

### From Mathlib (pinned at `1b1ccf4`)

- `reesAlgebra`, `reesAlgebra.fg` (`Mathlib/RingTheory/ReesAlgebra.lean`); `LaurentPolynomial`
  (`Mathlib/Algebra/Polynomial/Laurent.lean`).
- `Ideal.Filtration`, `Ideal.Filtration.Stable`, `Ideal.Filtration.submodule`,
  `Ideal.Filtration.submodule_fg_iff_stable` (for a filtration with finitely generated pieces, the
  associated Rees module is finitely generated iff the filtration is stable),
  `Ideal.exists_pow_inf_eq_pow_smul` (Artin–Rees), `Ideal.iInf_pow_eq_bot_of_isLocalRing` (Krull's
  intersection theorem) (`Mathlib/RingTheory/Filtration.lean`).
- `Polynomial.isIntegral_iff_isIntegral_coeff`, `MvPolynomial.isIntegral_iff_isIntegral_coeff`
  (`Mathlib/RingTheory/Polynomial/IsIntegral.lean`); `integralClosure`, `IsIntegrallyClosed`,
  `Algebra.finite_adjoin_of_finite_of_isIntegral`.
- `TensorProduct.toIntegralClosure_bijective_of_smooth` (`Mathlib/RingTheory/Smooth/IntegralClosure.lean`:
  for `S` smooth over `R` and any `R`-algebra `B`, `S ⊗_R (integral closure of R in B)` is the integral
  closure of `S` in `S ⊗_R B`); `Algebra.Smooth`, and the instance `Algebra.Smooth.flat` (every smooth
  algebra is flat, `Mathlib/RingTheory/Smooth/Flat.lean`).
- `ValuationSubring`, `ValuationRing`, `LocalSubring.exists_le_valuationSubring` (every local subring of
  a field is dominated by a valuation subring), `iInf_valuationSubring_superset` (the integral closure of
  a subset of a field is the intersection of the valuation subrings containing it)
  (`Mathlib/RingTheory/Valuation/LocalSubring.lean`); `Valuation`, `Valuation.supp`, `Valuation.IsEquiv`
  (`Mathlib/RingTheory/Valuation/Basic.lean`), with the codomain `ℤᵐ⁰`; `Valuation.leIdeal`
  (`Mathlib/RingTheory/Valuation/Integers.lean`); `IsDiscreteValuationRing.TFAE`,
  `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` (`Mathlib/RingTheory/DiscreteValuationRing/TFAE.lean`).
- `MvPolynomial.mem_ideal_span_monomial_image` (`Mathlib/RingTheory/MvPolynomial/Ideal.lean`);
  `convexHull` (`Mathlib/Analysis/Convex/Hull.lean`).
- `Ideal.height` (`Mathlib/RingTheory/Ideal/Height.lean`), `Ideal.height_le_spanFinrank` (Krull's
  height theorem), `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown`
  (`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`); `ringKrullDim`
  (`Mathlib/RingTheory/KrullDimension/Basic.lean`); `Algebra.trdeg`
  (`Mathlib/RingTheory/AlgebraicIndependent/Basic.lean`); `Ideal.ResidueField`, `Ideal.ResidueField.map`
  (`Mathlib/RingTheory/LocalRing/ResidueField/Ideal.lean`); `associatedPrimes`
  (`Mathlib/RingTheory/Ideal/AssociatedPrime/Basic.lean`); `minimalPrimes`; `Submodule.spanFinrank`;
  `Module.length` (`Mathlib/RingTheory/Length.lean`); `AdicCompletion`; `Module.FaithfullyFlat`;
  `Matrix.det`, `Matrix.adjugate_mul`, `Matrix.det_vandermonde`;
  `Submodule.eq_bot_of_le_smul_of_le_jacobson` (Nakayama); `exists_finite_inj_algHom_of_fg` (Noether
  normalization, `Mathlib/RingTheory/NoetherNormalization.lean`).
- `Ideal`, `Ideal.map`, and the products and powers of `Submodule`; `IsLocalization`,
  `IsLocalization.AtPrime`, `IsFractionRing`; `Algebra.IsIntegral`; `Ideal.IsPrime.comap`
  (`Mathlib/RingTheory/Ideal/Maps.lean`); `Ideal.exists_ideal_over_prime_of_isIntegral` (lying over,
  `Mathlib/RingTheory/Ideal/GoingUp.lean`); `IsLocalRing.depth` (`Mathlib/RingTheory/Depth/Basic.lean`);
  `IsDiscreteValuationRing`.
- `GradedRing`, `GradedAlgebra`, `HomogeneousIdeal`; `MvPolynomial`,
  `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite` (a polynomial ring in finitely many
  variables over a Noetherian ring `A` has dimension `dim A` plus their number,
  `Mathlib/RingTheory/KrullDimension/Polynomial.lean`); `ENNReal`, `Filter.Tendsto`.

### From Tau Ceti (pinned at `2fd255d`)

- `TauCeti.coeffSubalgebra` (`TauCeti/RingTheory/GradedAlgebra/CoeffSubalgebra/Basic.lean`: the
  subalgebra of `B[X]` of polynomials whose `n`-th coefficient lies in `Mₙ`) and
  `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing` (`TauCeti/RingTheory/GradedAlgebra/SubmoduleBlowup.lean`).
- `TauCeti.IsIntegralClosure.isNoetherianRing` (Krull–Akizuki,
  `TauCeti/RingTheory/IntegralClosure/NormalizationFinite.lean`).
- `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` (`TauCeti/RingTheory/KrullDimension/Integral.lean`),
  `TauCeti.ringKrullDim_tensorProduct_field_of_finiteType` (`TauCeti/RingTheory/KrullDimension/FiniteType.lean`:
  the dimension of a finitely generated algebra over a field is unchanged by a field extension).
- `AdicCompletion.faithfullyFlat_of_isLocalRing` (`TauCeti/RingTheory/AdicCompletion/Flat.lean`),
  `Ideal.isNoetherianRing_adicCompletion` (`TauCeti/RingTheory/AdicCompletion/Noetherian.lean`): the
  completion of a Noetherian local ring is faithfully flat over it and Noetherian.
- `TauCeti.Excellence.IsUniversallyCatenary`,
  `TauCeti.Excellence.IsUniversallyCatenary.isCatenary_of_finiteType`
  (`TauCeti/RingTheory/UniversallyCatenary.lean`, the one Tau Ceti module `Suggested.lean` imports): a
  universally catenary ring is Noetherian, and its finite-type algebras in every universe are catenary.
- `TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`
  (`TauCeti/RingTheory/SerreCondition/Normal.lean`: a Noetherian ring has integrally closed domains
  as localizations exactly when it satisfies `(R₁)` and `(S₂)`), used in §12.5 (a) for the `(S₂)`
  property of a normal Noetherian domain.
- `TauCeti.IsPureDimensional` (`TauCeti/Topology/PureDimension.lean`: every irreducible component
  of a space has the given Krull dimension), which formal equidimensionality is for `Spec R̂`
  (Conventions).
- `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsJapanese` (`TauCeti/RingTheory/Japanese.lean`),
  `TauCeti.Ring.IsNagata`, `TauCeti.Ring.IsNagata.quotient` (`TauCeti/RingTheory/Nagata.lean`).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductions

- Conventions: `IsIntegralOverIdeal`, `idealIntegralClosure`, `fibreCone`, `analyticSpread`,
  `hilbertSamuelFunction` and `multiplicityCoefficient`, which `Suggested.lean` repeats with the same
  bodies; `IsReductionOf`, `IsMinimalReductionOf` and `fibreConeSubalgebra`, used in prose; analytic
  unramifiedness as reducedness of the completion.
- §1.1 (the closure is an ideal; with the criterion of HS Proposition 1.1.7 and the determinantal trick
  as route steps), §1.2 (`I ⊆ Ī ⊆ √I`, idempotence, products), §1.3 (reductions of finitely generated
  ideals), §1.4 (the closure of `R[It]` in `R[t]`), §1.5 (minimal primes), §1.6 (faithfully flat
  contraction), §2.1 (reductions through the fibre cone), §2.2 (Northcott–Rees), §2.3 (`ℓ(I) ≤ μ(J)`
  for every reduction `J` of `I`), §3.1 (complete local domains), §3.2 (Rees's characterization), §3.3
  (finiteness of the closure of `R[It]`), §4.1 (invariance of multiplicity under integral closure).

### From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra

- §3.11: the eventual Hilbert–Samuel polynomial, of degree `dim Supp M`.
- §3.12: `multiplicityCoefficient`; `e(Iʳ) = rᵈe(I)`; invariance of multiplicity under completion and
  flat local maps with `m_B = m_A·B`; the factor `[k_B : k_A]` for finite local maps.
- §3.13: the generic residue extension `A(t) = A[t]_{mA[t]}` with residue field `k(t)` and preserved
  multiplicities; superficial elements of `m`-primary ideals over an infinite residue field; the equality
  `e_(x)(M) = λ(M/(x)M)` for Cohen–Macaulay `M` and a system of parameters `x`; formally unmixed rings.

### From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebraPartII

- §K3.6, the finite-type height inequality: for an injective finite-type extension of Noetherian domains
  `A ⊂ B` and a prime `q` of `B` over `p`, `ht q + trdeg_{κ(p)} κ(q) ≤ ht p + trdeg_A B`, with no
  catenarity hypothesis.
- §K3.6, the dimension of a Rees algebra: `dim A[Jt] ≤ dim A + 1` for a Noetherian ring `A` and every
  ideal `J`.

### From TauCetiRoadmap.AdicSpacesPartIII

- §R2.10 *adic-local-flatness-criterion*, in its Noetherian form: for a Noetherian ring `A`, an ideal
  `I ⊆ Jac(A)` and a finite module `M` over a Noetherian `A`-algebra `B` with `IB ⊆ Jac(B)`, if `M/IⁿM` is
  flat over `A/Iⁿ` for every `n ≥ 1`, then `M` is flat over `A` (that target's two topological conditions
  are then Artin–Rees and Krull's intersection theorem).

### From TauCetiRoadmap.PadicLocalLanglandsForGL2Qp

- §0.5: the Hilbert–Samuel polynomial of a finite module with respect to an ideal of definition, its
  normalised coefficient at a dimension bound, additivity, and the associativity formula over the
  top-dimensional minimal primes.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.7a `exists_linear_normalization` (linear Noether normalization over an infinite field).
- §0.16 (catenary and universally catenary rings, Tau Ceti's); §0.17 (Serre's conditions, Tau Ceti's);
  §4.13 (Serre's criterion, Tau Ceti's: a Noetherian normal domain satisfies `(S₂)`).
- §0.20: `Ring.IsJapanese.of_complete_local` (a complete Noetherian local domain is Japanese, so its
  normalization in a finite extension is finite), `Ring.IsNagata.of_complete_local` (a complete
  Noetherian local ring is Nagata), *IsNagata.of_finiteType* (finite-type algebras over a Nagata ring
  are Nagata, Stacks 0334), *IsNagata.integralClosure_finite* (for `R` Nagata and `S` reduced
  essentially of finite type, the integral closure of `R` in `S` is finite, Stacks 03GH).
- §0.21 *excellent_examples* (complete Noetherian local rings are excellent, in particular universally
  catenary).

### From TauCetiRoadmap.GroebnerGeometry

- §4.2: the extended Rees algebra `R[It, t⁻¹]` inside `LaurentPolynomial R`, with nonnegative part
  `reesAlgebra I` and quotient by `t⁻¹` the associated graded ring `gr_I(R)`.

### From TauCetiRoadmap.LogicAndDefinabilityInNumberTheoryPartII

- §6.3: a Noetherian normal domain is the intersection of its localizations at height-one primes, which
  are discrete valuation rings.

### From TauCetiRoadmap.ClassicalAdicEtaleCohomology

- §5.3: the Gauss valuation ring `V(T) = V[T]_{m_V V[T]}` of a valuation ring `V`, with value group that of
  `V` and residue field `κ(T)`.

## References

- [HS] I. Swanson, C. Huneke, *Integral Closure of Ideals, Rings, and Modules*, London Math. Soc. Lecture
  Note Ser. 336, Cambridge Univ. Press, 2006 (numbering of the version on the authors' book page, which
  exchanges Theorem 8.3.5 and Corollary 8.3.6 against the print), with the authors' *Errata and Minor
  Additions*.
- [LJT] M. Lejeune-Jalabert, B. Teissier, *Clôture intégrale des idéaux et équisingularité*,
  arXiv:0803.2369, §0.2.
- [L] J. Lipman, *Rational singularities, with applications to algebraic surfaces and unique
  factorization*, Publ. Math. IHÉS 36 (1969), 195–279, §§5–6.
- [T] M. Temkin, *Relative and logarithmic resolution of singularities*, arXiv:2303.00407, Lemma A.1.1,
  Corollary A.1.2.
- [DR] S. Das, S. Roy, *Finitely generated saturated multi-Rees algebras*, arXiv:2112.14587, Lemma 3.1.
- [IT] L. Illusie, M. Temkin, *Exposé VIII. Gabber's modification theorem (absolute case)*, in
  *Travaux de Gabber sur l'uniformisation locale et la cohomologie étale des schémas
  quasi-excellents*, Astérisque 363–364 (2014), §2.2.
- [MS] L. Ma, K. Schwede, *Perfectoid multiplier/test ideals in regular rings and bounds on symbolic
  powers*, Invent. Math. (2018), arXiv:1705.02300, Appendix A.
- [KV] V. Kodiyalam, J. K. Verma, *On characterising analytically unramified local rings*,
  arXiv:2507.12781, Theorem 1.
- [FM] H. Flenner, M. Manaresi, *A numerical characterization of reduction ideals*, Math. Z. 238 (2001).
- [EGA III] A. Grothendieck, J. Dieudonné, *Éléments de géométrie algébrique III. Étude cohomologique
  des faisceaux cohérents (première partie)*, Publ. Math. IHÉS 11 (1961), (2.3.5)–(2.3.7).
- [EGA IV] A. Grothendieck, J. Dieudonné, *Éléments de géométrie algébrique IV. Étude locale des
  schémas et des morphismes de schémas (seconde partie)*, Publ. Math. IHÉS 24 (1965), (6.8.1),
  (6.14.1), (6.14.4), (6.14.5).
- [Stacks] The Stacks project, Commutative Algebra: tags 00P8, 00PH, 02IJ, 032Y, 0331, 0334, 03GH.
