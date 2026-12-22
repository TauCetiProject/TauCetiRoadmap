# Roadmap: weighted resolution of singularities in characteristic zero

**Summary.** Over a field `k` of characteristic zero, Abramovich, Temkin and Włodarczyk, and
independently McQuillan, resolve singularities by repeatedly blowing up the worst singular locus, with
no memory of earlier steps, at the price of using weighted blow-ups and so of working with smooth
Deligne–Mumford stacks. This roadmap builds that theory. To a coherent ideal `I` on a smooth
`k`-scheme `Y` and a point `p` it attaches an invariant `inv_I(p)`, a finite sequence of rational
numbers `a₁ ≤ ⋯ ≤ a_k` computed from iterated maximal contact hypersurfaces and saturated coefficient
ideals, and a *centre* `J = (x₁^{a₁}, …, x_k^{a_k})` in regular parameters, a valuative `ℚ`-ideal in the
sense of the weighted blow-up theory. Sequences are ordered lexicographically, a proper initial segment
counting as larger. The standing hypotheses are: `k` of characteristic zero, the ambient space smooth
over `k` (a scheme, quasi-compact where the invariant is maximised over it, or a Deligne–Mumford stack
of finite type for the global results), and ideals coherent.

The headline theorems are these.

- *Unique admissibility.* If `I_p` is neither `0` nor `𝒪_{Y,p}`, then `inv_I(p)` is the largest
  invariant of a centre `J` near `p` with `p` in its support and `J ≤ v(I)`; near `p` there is exactly
  one such centre with that invariant; and near `p` its support is the locus where `inv_I = inv_I(p)`.
  The invariant is upper semicontinuous, takes finitely many values when `Y` is quasi-compact, and is
  unchanged by smooth pullback.
- *The invariant drops.* If `𝒴` is a Deligne–Mumford stack smooth and of finite type over `k` and `I`
  is a nowhere zero proper coherent ideal, the centres of maximal invariant glue to one centre `J(I)`;
  after the weighted blow-up `𝒴′ → 𝒴` of its reduction, with exceptional divisor `E`, the ideal
  `I·𝒪_{𝒴′}` is `E^ℓ·I′` for an integer `ℓ ≥ 1`, and `max inv(I′) < max inv(I)`. Iterating, `I`
  becomes invertible after finitely many weighted blow-ups, compatibly with every smooth morphism.
- *Weighted resolution.* If `X ⊂ 𝒴` is a nonempty nowhere dense closed substack, generically reduced
  and of constant codimension, blow up the reduced maximal admissible centre of the ideal of `X` and pass
  to the strict transform, as long as the centre is nowhere dense in the strict transform; this ends
  after finitely many steps with a strict transform `X_n` smooth over `k`; `X_n → X` is proper,
  birational and an isomorphism over the smooth locus of `X`, and the construction commutes with smooth
  morphisms. Every reduced pure-dimensional Deligne–Mumford stack of finite type over `k` thereby has
  a proper birational resolution by a smooth stack, functorial for smooth morphisms between such
  stacks; when the ambient space is a scheme the stabilisers are abelian and the coarse spaces, which
  are algebraic spaces, have abelian quotient singularities.

WeightedBlowUps supplies the weighted blow-ups of Rees algebras over schemes and stacks, valuative
`ℚ`-ideals, centres, their reductions and the root stacks along exceptional divisors.
ResolutionOfSingularitiesCharacteristicZero supplies the order of an ideal at a point and the
derivative ideals, and owns the classical resolution by ordinary blow-ups with exceptional history,
which this roadmap does not use. SchemeAndStackFoundations and StackPointsAndResidualGerbes supply
Deligne–Mumford stacks, their points, closed substacks with their ideals and coarse moduli spaces, and
VirtualFundamentalClass the dimension of a stack. The guide to the layers is below.

## How to read the build

Layer 0 builds the ordered set of values of the invariant and proves that, in bounded dimension, it is
well-ordered. Layer 1 develops, on a smooth `k`-scheme, regular parameters at an arbitrary point,
derivative ideals, maximal contact, the coefficient algebras `G(I, a)` with the coefficient ideals
`C(I, a)`, their invariance under change of maximal contact and their formal decomposition. Layer 2
treats centres: the monomial test for admissibility, the calculus of admissible centres, admissibility
read on the weighted blow-up with the weak transform, and the behaviour of derivatives under that
blow-up. Layer 3 defines the invariant and the centre of an ideal at a point and proves their
independence of choices, upper semicontinuity and unique admissibility. Layer 4 glues the centres of
maximal invariant on a scheme and on a Deligne–Mumford stack. Layer 5 proves that the invariant drops
and deduces principalization. Layer 6 deduces embedded resolution of Deligne–Mumford pairs, the
re-embedding principle, non-embedded resolution, and the stabilisers and coarse spaces of the output.

Within a layer the sections are in build order, and each `*Needs:*` line lists what the statement and
its suggested route use, so that a target proved by another route is not held behind an unrelated
section. Mathlib and Tau Ceti have neither algebraic stacks nor the Zariski–Riemann spaces on which
centres live as global objects. The acceptance test `Suggested.lean` states the well-ordering of the
values of the invariant (0.2) and, read in the local rings of a smooth `k`-scheme, unique admissibility
with the support of the centre near the point (3.4), smooth invariance (3.2), and the semicontinuity and
finiteness of the invariant (3.3); the
maximal admissible centre, the drop of the invariant, principalization and resolution are specified in
this README only.

## Conventions

- **Base field and spaces.** `k` is a field of characteristic zero. A *smooth `k`-scheme* is a scheme
  `Y` with a smooth morphism `Y → Spec k` (Mathlib `AlgebraicGeometry.Smooth`, locally of finite
  presentation), not necessarily separated, connected or quasi-compact; its connected components are
  integral and its local rings are regular (Tau Ceti
  `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`). The local statements (Layers 1–3)
  hold on every smooth `k`-scheme; those that maximise over `Y` (the finiteness of the values of the
  invariant in 3.3, the maximal admissible centre from 4.1 on) assume `Y` quasi-compact, or that the
  invariant takes finitely many values, and say so. `n` is `dim Y`, finite when `Y` is quasi-compact; in
  Layers 5 and 6, where `n` counts the steps of a sequence of blow-ups (`𝒴_n`, `X_n`), the value sets are
  written `Γ_{dim 𝒴}` and `Γ̄_{dim 𝒴}`.
  The printed case of a smooth variety (Quek, §2: integral, separated, of finite type) is a special
  case. A Deligne–Mumford stack *smooth and of finite type over `k`* is one of
  SchemeAndStackFoundations §1.19 (`IsDeligneMumford`) whose structure morphism is smooth and of finite
  type in the sense of §1.20 (`SmoothLocal`); its dimension is VirtualFundamentalClass §0.2's.
- **Points.** `p` ranges over all points of `Y`, closed or not; for a stack, over `Stacks.points`
  (SchemeAndStackFoundations §1.20). ResolutionOfSingularitiesCharacteristicZero evaluates its own
  invariant at closed points only; the invariant here is defined at every point.
- **Ideals and orders.** Ideals are coherent ideal sheaves, Mathlib's
  `AlgebraicGeometry.Scheme.IdealSheafData` on a locally Noetherian scheme, on which every
  quasi-coherent ideal is of finite type and so coherent; on a stack they are the
  quasi-coherent ideals of StackPointsAndResidualGerbes §0.4, of finite type. `I` is *nowhere zero* when
  `I_p ≠ 0` at every point, equivalently at the generic point of every component. `ord_p(I) ∈ ℕ ∪ {∞}`
  is the stalk order of ResolutionOfSingularitiesCharacteristicZero §1.2, the largest `r` with
  `I_p ⊆ 𝔪_p^r`: `ord_p(0) = ∞` and `ord_p(𝒪_Y) = 0`.
- **Derivatives.** `D(I)` is the ideal generated by `I` and the derivatives `δ(f)` of its local
  sections by local `k`-derivations `δ`, and `D^i` is the `i`-th iterate (1.2). In characteristic zero
  `D^i(I)` is also the ideal generated by the images of `I` under differential operators of order at
  most `i`, which Abramovich–Temkin–Włodarczyk write `D^{≤i}I`. Witness: over `ℚ`, `D((x³)) = (x²)` and
  `D²((x³)) = (x)`, while over `𝔽₃` the derivative ideal of `(x³)` is `(x³)` itself.
- **Order on invariants.** Finite sequences of rationals are compared lexicographically, and a proper
  initial segment is *larger* than the sequence it begins (0.1). Witness:
  `(2, 2) < (2, 3) < (2) < (3, 3)`. The empty sequence `()` is the invariant of
  the zero ideal and the largest element; `(0)` is that of the unit ideal.
- **Normalisation of the invariant.** `a_i = b_i / ∏_{j<i} (b_j − 1)!`, where `b_j` are the orders of
  the iterated coefficient ideals (3.1). Abramovich–Temkin–Włodarczyk, Definition 5.1.1 (2), prints
  `b_j!` in the denominator, and their Theorem 1.2.5 (3) prints the same factorials in
  `b_l = a_l·∏_{i<l} b_i!`; the recursion printed after that definition, their §7.1, Quek, Definition
  6.2, and Temkin, §6.4.18, use `(b_j − 1)!`. Witness: for `x⁵ + x³y³ + y⁸` at the origin, `b₁ = 5`,
  `b₂ = 180` and `a₂ = 180/4! = 15/2 ≥ a₁ = 5`, whereas `180/5! = 3/2 < a₁` would violate `a₁ ≤ a₂`.
- **Centres and weights.** Centres, reduced centres, the unit centre `0` and preimages are
  WeightedBlowUps §6.5's, defined there on a regular Noetherian scheme. A smooth `k`-scheme `Y` is
  regular and locally Noetherian, and Noetherian only when quasi-compact; on a `Y` that is not
  quasi-compact a centre is one of `Y` regarded as a Deligne–Mumford stack (WeightedBlowUps §6.5,
  centres on stacks): a compatible family of centres on the Noetherian schemes étale over `Y`,
  equivalently on the quasi-compact open subschemes of `Y`, since every Noetherian scheme étale over `Y`
  maps into one of them; its blow-up is the one §6.5 gives on a stack. Witness: the affine line with
  infinitely many origins is smooth over `k` and integral but not quasi-compact, and each of its
  quasi-compact opens lies in a line with finitely many origins, a regular Noetherian scheme on which
  the centres of §6.5 are defined. A centre is written `J = (x₁^{a₁}, …, x_k^{a_k})` with `a₁ ≤ ⋯ ≤ a_k`; its
  reduced centre is `J̄ = (x₁^{1/w₁}, …, x_k^{1/w_k})` with `J = J̄^ℓ`, so `w_i = ℓ/a_i` and
  `w₁ ≥ ⋯ ≥ w_k`. For the centres attached to ideals `a₁` is an integer and `ℓ = a₁w₁` is an integer.
  Witness: for the cusp `y² − x³` the centre is `(y², x³)`, with `x₁ = y`, `a = (2, 3)`, `w = (3, 2)`,
  `ℓ = 6` and `J̄ = (y^{1/3}, x^{1/2})`.
- **Admissibility.** A centre `J` is *`I`-admissible* when `I ⊆ I_J`, the ideal of local sections `f`
  with `v(f) ≥ J_v` for every valuation `v` centred on their domain (WeightedBlowUps §5.1); for `I`
  nowhere zero this is WeightedBlowUps §6.5's `J ≤ v(I)`, and for the zero ideal it always holds.
- **Weighted blow-ups and transforms.** `Bl_{J̄^{1/c}}Y`, for an integer `c ≥ 1`, is the blow-up of
  WeightedBlowUps §6.5: the `c`-th root stack of `Bl_{J̄}Y` along its exceptional divisor `E`, whose
  ideal on the charts of WeightedBlowUps §6.1 is generated by `u = t⁻¹`, with the action `ζ·u = ζ⁻¹u`
  of that section. The pullback `I·𝒪` of an ideal is StackPointsAndResidualGerbes §0.4's `ℐ·𝒪_𝒴`.
  Witness: on the `y`-chart of the blow-up of `(y^{1/3}, x^{1/2})`, `y = u³`, `x = u²x′` and
  `y² − x³ = u⁶(1 − x′³)`, so the cusp has `I·𝒪 = E⁶·(1 − x′³)` there.
- **Names.** A name in code is a declaration of Mathlib, of Tau Ceti or of a supplier roadmap (named
  with it), or one of the declarations of this roadmap's `Suggested.lean` (the invariant order
  `Invariant`, the value sets `valueSet`, presentations of centres at a point `CentrePresentation`, the
  stalk of an ideal sheaf `stalkIdeal`, and the headline theorems); the other constructions this
  roadmap proposes are named in words.

## Layer 0: values of the invariant

### 0.1 The order on invariants

Define the *invariant order* on finite sequences of rational numbers: `s = (s₁, …, s_k)` is smaller
than `t = (t₁, …, t_m)` when either `s_i < t_i` at the first index `i ≤ min(k, m)` where they differ,
or `s` and `t` agree up to `min(k, m)` and `k > m`. Equivalently, append `+∞` to both and compare
lexicographically (Abramovich–Temkin–Włodarczyk, §1.2 after Remark 1.2.4, before Theorem 1.2.5, and
§5.1 after Remark 5.1.2). In `Suggested.lean` the type `Invariant` is the type of finite sequences of
rationals with this order, the order induced by Mathlib's lexicographic order on `List (WithTop ℚ)`
along `s ↦ s ++ [⊤]` (Mathlib `LinearOrder.lift'`). Prove:

- it is a strict linear order; `()` is its largest element;
- for a positive rational `λ`, `s < t` exactly when `λs < λt`;
- for a rational `a` and sequences `s`, `t`: `(a, s) < (a, t)` exactly when `s < t`, and `(a, s) < (a)`
  for every `s ≠ ()`;
- `(0) < s` for every nonempty `s` with `s₁ > 0`.

*Needs:* Mathlib `List`, `Rat`.

**Checks.**
- `(1, 1, 1) < (1, 1, 2) < (1, 2, 1) < (1, 2) < (2, 2, 1)` (Abramovich–Temkin–Włodarczyk, §5.1).
- Mathlib's lexicographic order on lists makes a proper prefix smaller, so it puts `(1, 2)` below
  `(1, 2, 1)` and `()` at the bottom; the invariant order reverses both comparisons, which is what makes
  the zero ideal, with invariant `()`, the worst.

### 0.2 The value sets

For `n ≥ 1` let `Γ_n` be the set of sequences `(a₁, …, a_k)` of positive rationals with `1 ≤ k ≤ n`
for which the numbers `b₁ = a₁` and `b_i = a_i·∏_{j<i}(b_j − 1)!` are positive integers, `Γ₀ = ∅`, and
let `Γ̄_n = Γ_n ∪ {(0), ()}`. In `Suggested.lean`, `valueSet n` is `Γ_n`, defined by the recursion of the
first item below. Prove (Abramovich–Temkin–Włodarczyk, §5.1 after Remark 5.1.2, Theorem 1.2.2
and Theorem 1.2.5 (3), with the factorials `(b_i − 1)!` of the Conventions):

- the recursive description `Γ₁ = {(a) : a ∈ ℤ_{≥1}}` and `Γ_n = Γ₁ ∪ ⋃_{a≥1} {(a, t/(a − 1)!) : t ∈ Γ_{n−1}}`,
  so that `Γ_n ⊆ Γ_{n+1}`, and the denominator of each entry is bounded in terms of the preceding
  entries;
- the map `(a₁, …, a_k) ↦ (b₁, …, b_k)` is an isomorphism, for the invariant order, of `Γ_n` onto the
  set of sequences of positive integers of length between `1` and `n`: on two sequences with the same
  first `i − 1` entries the factor `∏_{j<i}(b_j − 1)!` is the same positive number;
- `Γ̄_n` is well-ordered for the invariant order (Mathlib `Set.IsWF`), with least element `(0)` and
  largest element `()` (`isWF_valueSet`). Route: the order type of `Γ_n` is the sum over `a ∈ ℤ_{≥1}` of
  the order type of `Γ_{n−1}` followed by one point, by induction on `n`.

*Needs:* 0.1; Mathlib `Set.IsWF`, `Nat.factorial`.

**Checks.**
- `(5, 15/2) ∈ Γ₂`, since `(15/2)·4! = 180`; `(2, 3) ∈ Γ₂`; `(4, 4, 4) ∈ Γ₃` with `b = (4, 24, 24·23!)`.
- The bound on the length is needed: `(1) > (1, 1) > (1, 1, 1) > ⋯` is an infinite descending chain in
  the union of all `Γ_n`.
- The integrality condition is needed: `(1, 1) > (1, 1/2) > (1, 1/3) > ⋯` is an infinite descending
  chain of sequences of length two; none of `(1, 1/m)`, `m ≥ 2`, lies in `Γ₂`, since after `a₁ = 1` the
  factor is `0! = 1` and the next entry must be a positive integer.
- `Γ_n` is not restricted to nondecreasing sequences: `(2, 1) ∈ Γ₂`. The invariants of ideals are
  nondecreasing (3.1); this is a property of the invariant, not of `Γ_n`.

### Examples

- The invariants of the examples below: the cusp `(2, 3)`, `x⁵ + x³y³ + y^k` with `(5, 15/2)` for
  `k ≥ 8` and `(5, 7)` for `k = 7`, `x² − y₁y₂y₃` with `(2, 3, 3, 3)` (5.1, Checks).

### Dependencies

Mathlib only. Within the layer 0.1 → 0.2.

## Layer 1: derivative ideals, maximal contact and coefficient ideals

Throughout the layer `Y` is a smooth `k`-scheme and `I` a coherent ideal on `Y`.

### 1.1 Regular parameters, derivations and completions at a point

Let `p ∈ Y`, `n_p` the dimension of the component of `Y` through `p`, `r = dim 𝒪_{Y,p}` and `x₁, …, x_r` a
regular system of parameters of the regular local ring `𝒪_{Y,p}` (Mathlib `IsRegularLocalRing`). Prove:

- there are `y_{r+1}, …, y_{n_p} ∈ 𝒪_{Y,p}` whose residues form a separating transcendence basis of `κ(p)`
  over `k` such that `dx₁, …, dx_r, dy_{r+1}, …, dy_{n_p}` is a basis of `Ω_{Y/k}` near `p`; the dual local
  `k`-derivations `∂₁, …, ∂_{n_p}` satisfy `∂_i x_j = δ_{ij}` and `∂_i y_j = δ_{ij}`. Route: `Ω_{Y/k}` is locally
  free of rank `n_p` near `p`; the conormal sequence `𝔪_p/𝔪_p² → Ω_{Y/k} ⊗ κ(p) → Ω_{κ(p)/k} → 0` is exact and
  injective on the left because `κ(p)` is formally smooth over `k` (Tau Ceti
  `TauCeti.formallySmooth_of_perfectField`; Stacks, Tag 06A6, for `k → 𝒪_{Y,p} → κ(p)`);
- for `i ≤ r`, after shrinking to a neighbourhood of `p`, `V(x₁, …, x_i)` is a smooth `k`-scheme
  (Jacobian criterion, the `dx_j` being part of a basis); its local ring at `p` is
  `𝒪_{Y,p}/(x₁, …, x_i)`, regular of dimension `r − i` with regular system of parameters the residues of
  `x_{i+1}, …, x_r`, by Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton` applied `i` times;
- the completion `𝒪̂_{Y,p}` is isomorphic to `κ(p)[[X₁, …, X_r]]` by `X_i ↦ x_i`, for a coefficient field
  killed by `∂₁, …, ∂_r`; under it `∂_i`, `i ≤ r`, is Mathlib's `MvPowerSeries.pderiv`, and `∂_j`, `j > r`,
  acts on coefficients and so does not enlarge the set of monomials of a power series. Route: the
  nonzero polynomials in the `y_j` are units of `𝒪_{Y,p}`, so `K₀ = k(y_{r+1}, …, y_{n_p})` is a subfield over
  which `κ(p)` is finite separable; Tau Ceti `TauCeti.residueFieldSection` gives a `K₀`-coefficient
  field `s`, the only one by `TauCeti.eq_residueFieldSection` (`κ(p)` is formally étale over `K₀`),
  which the `∂_i`, `i ≤ r`, kill because they kill `K₀`; Tau Ceti
  `MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`, applied to `s` and the `x_i`, gives a
  surjection `κ(p)[[X]] → 𝒪̂_{Y,p}` that is `s` on constants and sends `X_i` to `x_i`, injective because both
  rings are regular local of dimension `r`.

An element of `𝔪_p` is part of a regular system of parameters exactly when its order at `p` is one,
that is, when its class in the cotangent space `𝔪_p/𝔪_p²` is nonzero; a nonzero `x ∈ 𝔪_p` has a regular
quotient `𝒪_{Y,p}/(x)` exactly then (Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton_iff`).
At closed points the three items above are ResolutionOfSingularitiesCharacteristicZero §1.1; Tau Ceti
`TauCeti.exists_coordinates` covers the local rings whose residue field is formally étale over `k`, as
the declaration asks, which on a smooth `k`-scheme are those whose residue field is finite over `k`,
the local rings at the closed points. *Needs:* Mathlib `IsRegularLocalRing`, `KaehlerDifferential`, `Derivation`,
`Algebra.FormallySmooth`, `MvPowerSeries.pderiv`; Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `TauCeti.formallySmooth_of_perfectField`,
`TauCeti.residueFieldSection`, `TauCeti.eq_residueFieldSection`,
`MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`,
`TauCeti.IsRegularLocalRing.quotient_span_singleton`, `AlgebraicGeometry.Smooth.exists_etale_affineSpace`;
ResolutionOfSingularitiesCharacteristicZero §1.1.

**Checks.**
- At the generic point `p` of `V(x)` in `𝔸²_k = Spec k[x, y]`: `r = 1 < n = 2`, `𝒪̂_{Y,p} = k(y)[[x]]`,
  `∂_y` acts on coefficients (`∂_y(y·x²) = x²`), and `Ω_{Y/k}` has rank two, so no coordinate system in the
  sense of Tau Ceti's `TauCeti.exists_coordinates` exists at `p`.
- `y² − x³ ∈ 𝔪²` at the origin of `𝔸²`, so it is no regular parameter, and `V(y² − x³)` is not smooth there.

### 1.2 Derivative ideals

The derivative ideal is ResolutionOfSingularitiesCharacteristicZero's: §2.15 defines it on polynomial
rings and §4.1 uses its iterates glued on smooth schemes. On `Y` it is the ideal `D(I)` generated by `I`
and `δ(f)` for local `k`-derivations `δ` and local sections `f` of `I`, with `D^{i+1} = D(D^i)`; that
`I ⊆ D(I)`, `D(0) = 0` and `D(𝒪_Y) = 𝒪_Y` is §2.15's. Prove the further facts used below (Kollár, Seattle
lecture, Lemma 74; Abramovich–Temkin–Włodarczyk, §4.1; Quek, Lemma 5.2, Remark 5.3 and the text after
Definition 5.6):

- in local coordinates (1.1, or Tau Ceti `AlgebraicGeometry.Smooth.exists_etale_affineSpace`) `D(I)` is
  generated by local generators `f_s` of `I` and their partial derivatives `∂_j f_s`, so on `𝔸ⁿ_k` it is
  the derivative ideal of ResolutionOfSingularitiesCharacteristicZero §2.15;
- `D^i(D^j(I)) = D^{i+j}(I)`, `D(I + K) = D(I) + D(K)`, and the product rule
  `D^r(IK) ⊆ Σ_{i≤r} D^i(I)·D^{r−i}(K)`;
- *order:* if `1 ≤ ord_p(I) < ∞` then `ord_p(D(I)) = ord_p(I) − 1`. On `𝔸ⁿ_k`, the existence of an element
  of order one in `D^{d−1}(I)` at a point where `I` has order `d ≥ 1` is
  ResolutionOfSingularitiesCharacteristicZero §2.15's; the statement here is the drop by exactly one at each
  step, at every point of `Y`. Hence, for `a ≥ 1`, `ord_p(I) ≥ a`
  exactly when `p ∈ V(D^{a−1}(I))`; the function `p ↦ ord_p(I)` is upper semicontinuous; write
  `max-ord(I)` for its supremum over `Y`, which for `I` nowhere zero and `Y` quasi-compact is finite and
  attained; and `D^a(I) = 𝒪_Y` exactly when `max-ord(I) ≤ a`. Route: in `κ(p)[[x]]` (1.1) derivatives
  lower the order by at most one, and a nonzero form of degree `b ≥ 1` has a nonzero partial derivative in
  characteristic zero;
- *smooth pullback:* for a smooth `g : Y′ → Y`, `D_{Y′}(I·𝒪_{Y′}) = D_Y(I)·𝒪_{Y′}`: étale locally
  `Y′ → Y` is a projection `Y × 𝔸^m → Y`, whose vertical derivations kill pulled-back functions;
- *completion:* `D(I)𝒪̂_{Y,p}` is generated by `I𝒪̂_{Y,p}` and its images under `∂₁, …, ∂_{n_p}` acting as in
  1.1;
- *restriction:* if `H = V(x)` near `p` with `x` a regular parameter, then `D_H(I|_H) ⊆ D_Y(I)|_H`;
- *stacks:* on a Deligne–Mumford stack `𝒴` smooth and of finite type over `k`, a coherent ideal `I` has a
  derivative ideal `D(I)`, the coherent ideal whose pullback to every étale `U → 𝒴` from a scheme is
  `D(I·𝒪_U)`; the ideals `D(I·𝒪_U)` are compatible by smooth pullback and descend
  (StackPointsAndResidualGerbes §0.4; SchemeAndStackFoundations §1.22, `Stacks.QCoh`), and the facts
  above hold étale locally.

*Needs:* 1.1; ResolutionOfSingularitiesCharacteristicZero §§1.2, 1.10, 2.15, 4.1;
StackPointsAndResidualGerbes §0.4; SchemeAndStackFoundations §1.22; Mathlib `Derivation`,
`MvPowerSeries.pderiv`, `UpperSemicontinuous`; Tau Ceti `AlgebraicGeometry.Smooth.exists_etale_affineSpace`.

**Checks.**
- Over `ℚ`, `D((x³)) = (x²)` (as in ResolutionOfSingularitiesCharacteristicZero §2.15, Checks, which also has the
  `𝔽₃` case), `D²((x³)) = (x)`, `D³((x³)) = (1)`; over `𝔽₃` the derivative ideal of `(x³)` is `(x³)` and the order
  does not drop.
- At a point that is not closed: on `𝔸²_k`, at the generic point `p` of `V(x)`, `I = (x²y)` has
  `ord_p(I) = 2` (`y` is a unit at `p`) and `D(I) = (x²y, xy, x²)` has `ord_p = 1`.
- Restriction is only an inclusion: `I = (xy + y³)` on `𝔸²` with `H = V(x)` has `D_H(I|_H) = (y²)` while
  `D(I)|_H = (y, x)|_H = (y)`.
- Product rule with equality: `D((xy)) = (x, y) = D((x))·(y) + (x)·D((y))`.

### 1.3 Maximal contact

Let `a ≥ 1` with `max-ord(I) ≤ a` on `Y`. A *maximal contact element* of `(I, a)` at `p` is a section
`x` of `D^{a−1}(I)` near `p` with `ord_p(x) = 1`, that is, a regular parameter at `p` (1.1); `V(x)` is a
*hypersurface of maximal contact*. When `a = max-ord(I)`, `D^{a−1}(I)` is the tangent ideal `T(I)` of
ResolutionOfSingularitiesCharacteristicZero §4.1. For `I_p = 𝒪_{Y,p}` every regular parameter at `p` is a
maximal contact element. Write `MC(I, a) = D^{a−1}(I)` and call `I` *MC-invariant* for `a` when
`MC(I, a)·D(I) ⊆ I` (Abramovich–Temkin–Włodarczyk, §4.2; Quek, §5.1; Kollár, Seattle lecture, (51.2) and
(53)). Prove:

- if `ord_p(I) = a`, a maximal contact element at `p` exists, since `ord_p(D^{a−1}(I)) = 1` (1.2; on `𝔸ⁿ_k`
  ResolutionOfSingularitiesCharacteristicZero §2.15);
- near `p`, every hypersurface of maximal contact is a smooth `k`-scheme (1.1) containing the locus
  `{ord ≥ a} = V(D^{a−1}(I))`;
- maximal contact elements pull back to maximal contact elements along smooth morphisms (1.2);
- *invariance under automorphisms:* for an ideal `B ⊆ 𝔪` of `R = κ(p)[[x₁, …, x_r]]` and an ideal `I ⊆ R`,
  with `D(I)` taken in this item to be the ideal generated by `I` and the `∂f/∂x_i`, `f ∈ I`, `i ≤ r` (no
  derivation of the coefficients), `I` is preserved by every automorphism `x_i ↦ x_i + b_i`, `b_i ∈ B`,
  exactly when `B·D(I) ⊆ I`, exactly when `B^j·D^j(I) ⊆ I` for all `j ≥ 1` (Kollár, Seattle lecture,
  Proposition 94, there for a residue field finite over `k`). Route: Taylor expansion and Krull's
  intersection theorem (Mathlib `Ideal.iInf_pow_eq_bot_of_isLocalRing`), and for the converse the
  automorphisms `x_i ↦ x_i + λb`, `b ∈ B`, for all but finitely many `λ ∈ k`, with a Vandermonde determinant;
  this holds over any coefficient field of characteristic zero. The product rule gives the last equivalence.

*Needs:* 1.1, 1.2; ResolutionOfSingularitiesCharacteristicZero §4.1 (the tangent ideal); Mathlib
`Ideal.iInf_pow_eq_bot_of_isLocalRing`.

**Checks.**
- The cusp `I = (y² − x³)` on `𝔸²` has `max-ord(I) = 2`, attained only at the origin; `D(I) = (y, x²)`, so `y`
  is a maximal contact element at the origin and `x` is not (`x ∉ (y, x²)`).
- For `I = (x)` and `a = 1`, `MC(I, 1) = I`: `x` is a maximal contact element at the origin of `𝔸²` and `y` is
  not, although both have order one (ResolutionOfSingularitiesCharacteristicZero §2.1, Checks).
- An ideal need not be MC-invariant: for the cusp, `MC(I, 2)·D(I) = (y², x²y, x⁴)` is not contained in
  `(y² − x³)`.

### 1.4 Coefficient algebras and coefficient ideals

For an integer `a ≥ 1` let `G(I, a) ⊆ 𝒪_Y[T]` be the graded subalgebra generated by `𝒪_Y` in degree `0`
and `D^i(I)·T^{a−i}` for `0 ≤ i ≤ a − 1`, with graded pieces `G_j = G_j(I, a)`, so that `G₀ = 𝒪_Y` and, for
`j ≥ 1`, `G_j` is the sum of the products `∏_{i<a} D^i(I)^{c_i}` with `Σ_i (a − i)c_i ≥ j`. The *coefficient
ideal* is `C(I, a) = G_{a!}` (Abramovich–Temkin–Włodarczyk, Definition 4.1.1; Quek, §5.2 and Definition 5.6;
Kollár, Seattle lecture, Definition 98). Prove, for every `a ≥ 1`:

- `G(I, a)` is a Rees algebra on `Y` in the sense of WeightedBlowUps §3.1: `G_{j+1} ⊆ G_j`,
  `G_iG_j ⊆ G_{i+j}`, and it is generated in degrees at most `a`; and `D(G_{j+1}) ⊆ G_j` for `j ≥ 0`
  (product rule, `D(D^{a−1}(I)) ⊆ 𝒪_Y`);
- `G(·, a)` and `C(·, a)` commute with smooth pullback: `G_j(I, a)·𝒪_{Y′} = G_j(I·𝒪_{Y′}, a)` for smooth
  `Y′ → Y` (1.2; Abramovich–Temkin–Włodarczyk, §4.1 after Definition 4.1.1);
- if `ord_p(I) ≥ a` then `ord_p(G_j) ≥ j` for all `j` (Quek, Lemma 5.2);
- `G_j(I, 1) = I^j` and `C(I, 1) = I`;
- for a hypersurface `H = V(x)` as in 1.2, `G_j(I|_H, a) ⊆ G_j(I, a)|_H`;
- the coefficient ideal of the worked examples of ResolutionOfSingularitiesCharacteristicZero,
  `Σ_{j<a} D^j(I)^{a!/(a−j)}`, is contained in `C(I, a)`: each summand is a product of `a!/(a − j)` factors of
  weight `a − j`.

Prove, when `a = max-ord(I)` on `Y` (Quek, Lemma 5.4 (iii)–(v), (vii), (viii), and Corollary 5.5;
Kollár, Seattle lecture, Proposition 99 and Aside 99.10):

- `D(G_{s+1}) = G_s` for all `s ≥ 0`, and `D^{s−1}(G_s) = G₁ = D^{a−1}(I)` for `s ≥ 1`; so
  `max-ord(G_s) = s` and `MC(G_s, s) = MC(I, a)`;
- every `G_s` is MC-invariant for `s`;
- for `N = a!`, and for `N = r·lcm(1, …, a)` with `r ≥ a − 1`: `(G_N)^j = G_{jN}` for all `j ≥ 1`, and
  `(D^i(G_N))^N ⊆ (G_N)^{N−i}` for `0 ≤ i < N` (`G_N` is *D-balanced*);
- at a point `p` with `ord_p(I) = a`: `ord_p(G_s) = s` for `s ≥ 1`, and every maximal contact element of
  `(I, a)` at `p` is one of `(G_s, s)`.

Route for the second list: `x^{s+1} ∈ G_{s+1}` for a maximal contact element `x`, so
`x^{s−t}·G_t ⊆ D(G_{s+1})` by induction on `t` (Kollár's proof of Proposition 99 (3)); the Veronese
identity is the combinatorial Claim 99.9 for `r ≥ a − 1`, and for `N = a!` the cases `a ≤ 5` are checked
directly while `(a − 1)·lcm(1, …, a) ≤ a!` for `a ≥ 6` (Aside 99.10). *Needs:* 1.2, 1.3; WeightedBlowUps
§3.1; ResolutionOfSingularitiesCharacteristicZero, worked examples (for the comparison only).

**Checks.**
- The cusp, `a = 2`: `G₁ = (y, x²)` and `C(I, 2) = G₂ = (y² − x³) + (y, x²)² = (y², x²y, x³)`, with
  `C(I, 2)|_{V(y)} = (x³)`.
- `I = (x⁴, y³)` on `𝔸²`, `a = 3`: `D(I) = (x³, y²)`, `D²(I) = (x², y)`, and `x⁷y = x⁴·x³·y ∈ I·D(I)·D²(I)`
  has weight `3 + 2 + 1 = 6`, so `x⁷y ∈ C(I, 3)`; but `x⁷y ∉ I² + D(I)³ + D²(I)⁶`, whose generators of
  `y`-degree at most one are `x⁸`, `x⁹`, `x¹²` and `x¹⁰y`. The two coefficient ideals differ.
- `x⁵ + x³y³ + y^k`, `a = 5`, `H = V(x)`: `D⁴(I) = (x, y²)`, `D³(I)|_H = (y³)` for `k ≥ 6`, and
  `C(I, 5)|_H = (y^{180})` for `k ≥ 8` (from `(D³(I)|_H)^{60}`) and `(y^{168})` for `k = 7` (from
  `(I|_H)^{24}`) (Abramovich–Temkin–Włodarczyk, §7).
- The hypothesis `a = max-ord(I)` is needed for `D(G_{s+1}) = G_s`: for `I = (x²)` on `𝔸¹` and `a = 1`,
  `G_s = (x^{2s})` and `D(G₂) = (x³) ≠ (x²) = G₁`.
- `C((x₁x₂), 2) = (x₁², x₁x₂, x₂²)`.

### 1.5 Homogeneity

Let `a ≥ 1` with `max-ord(I) ≤ a`, let `x₁` and `x′₁` be maximal contact elements of `(I, a)` at `p`, and
let `x₂, …, x_r ∈ 𝒪_{Y,p}` complete both to regular systems of parameters. Prove that there are a scheme
`Ỹ`, a point `p̃ ∈ Ỹ` and morphisms `φ, φ′ : Ỹ → Y`, étale on a neighbourhood of `p̃`, with
`φ(p̃) = φ′(p̃) = p`, `φ*x₁ = φ′*x′₁`, `φ*x_i = φ′*x_i` for `2 ≤ i ≤ r`, `φ*G_j(I, a) = φ′*G_j(I, a)` for all
`j ≥ 0`, and `φ*h − φ′*h ∈ MC(I, a)·𝒪_Ỹ` for every local section `h` of `𝒪_Y` near `p`
(Abramovich–Temkin–Włodarczyk, Theorem 4.3.1, quoting Kollár's book; Kollár, Seattle lecture, Theorem 92;
Quek, Theorem 5.1; Włodarczyk 2005, Lemma 2.9.5 of the arXiv version). Route: if `ord_p(I) < a` every `G_j`
is the unit ideal near `p`; otherwise `a = max-ord(I)` near `p`, the `G_j` are MC-invariant with
`MC(G_j, j) = MC(I, a) ∋ x₁ − x′₁` (1.4), so the automorphism of `𝒪̂_{Y,p}` sending `x′₁ ↦ x₁` and fixing
`x₂, …, x_r` and the coefficient field of 1.1 preserves every `Ĝ_j` (1.3, invariance under automorphisms,
whose hypothesis follows from MC-invariance by 1.2, completion). In both cases that automorphism is
realised étale locally. With `y_{r+1}, …, y_{n_p}` as in 1.1, shrink `Y` to a neighbourhood `U` of `p` on
which `(x₁, x₂, …, x_r, y_{r+1}, …, y_{n_p})` and `(x′₁, x₂, …, x_r, y_{r+1}, …, y_{n_p})` are étale morphisms
`U → 𝔸^{n_p}_k` (their differentials are bases of `Ω_{Y/k}` at `p`, by the exact conormal sequence of 1.1),
and let `Ỹ ⊆ U × U` be the locus where `x₁ ⊗ 1 = 1 ⊗ x′₁`, `x_i ⊗ 1 = 1 ⊗ x_i` for `2 ≤ i ≤ r` and
`y_j ⊗ 1 = 1 ⊗ y_j` for `r < j ≤ n_p`: the fibre product of the two étale morphisms, with projections `φ`,
`φ′`. Both send `p` to the generic point of the coordinate subspace `{0} × 𝔸^{n_p−r}_k`, of residue field
`K₀ = k(y_{r+1}, …, y_{n_p})`, over which `κ(p)` is finite separable (1.1), so the points of `Ỹ` over `p` in
both factors form `Spec(κ(p) ⊗_{K₀} κ(p))`, finite étale over `κ(p)`; take for `p̃` its diagonal point.
Then `κ(p̃) = κ(p)`, `φ` and `φ′` induce isomorphisms of completions, and the automorphism of `𝒪̂_{Y,p}`
they define sends `x′₁ ↦ x₁`, fixes the `x_i` and the `y_j`, hence preserves the unique `K₀`-coefficient
field of 1.1 (`TauCeti.eq_residueFieldSection`), on which it is the identity because it induces the identity of `κ(p)`: it is the
automorphism above. The conclusions hold at `p̃` by faithful flatness of completion, hence near `p̃` (for
all `j` at once because `G(I, a)` is generated in degrees at most `a` (1.4), so that finitely many `G_j`
suffice; for `h`, it suffices to take finitely many generators of the `k`-algebra `𝒪(U)`, `U` affine). At a closed point
`r = n_p` and there are no `y_j`: that is the setting of Kollár's proof (95), which takes a full coordinate
system and a residue field finite over `k`, and of Abramovich–Temkin–Włodarczyk, Theorem 4.3.1. The étale
gluing of ResolutionOfSingularitiesCharacteristicZero §4.1 for its homogenized ideal is the same
construction for a different ideal. *Needs:* 1.1–1.4; Mathlib `AlgebraicGeometry.Etale`; Tau Ceti
`AdicCompletion.faithfullyFlat_of_isLocalRing`, `TauCeti.eq_residueFieldSection`.

**Checks.**
- The cusp at the origin with `x₁ = y`, `x′₁ = y + x²` and `x₂ = x`: the automorphism `y ↦ y + x²` preserves
  `G₂ = (y², x²y, x³)` (since `x²·D(G₂) = x²·(y, x²) ⊆ G₂`) but not `I`: it sends `y² − x³` to
  `y² + 2x²y + x⁴ − x³ ∉ (y² − x³)`.
- The hypothesis that both are maximal contact elements is needed: `y + x ∉ D(I)`, and `y ↦ y + x` sends
  `y² ∈ G₂` to `y² + 2xy + x²`, which is not in `G₂` (no element of `G₂` has a nonzero `x²` term).
- A point that is not closed: on `𝔸² = Spec k[x, y]` let `p` be the generic point of `V(x)`, `I = (x²)`, `a = 2`,
  `x₁ = x` and `x′₁ = x(1 + y)`, both in `D(I) = (x)` and of order one at `p`; here `r = 1`, `n_p = 2`, `y₂ = y`.
  The locus `{x = x̃(1 + ỹ)} ⊂ 𝔸² × 𝔸²` alone is a threefold, whose projections to `𝔸²` have one-dimensional
  fibres; with `y = ỹ` added it is the surface `{x = x̃(1 + ỹ), y = ỹ}`, on whose open subset `1 + y ≠ 0`
  both projections are open immersions, and `p̃` is the generic point of its line `x = x̃ = 0`, with
  `κ(p̃) = k(y)`.

### 1.6 Formal decomposition

Let `p` have `ord_p(I) = a ≥ 1` with `a = max-ord(I)` near `p`, `x₁` a maximal contact element, extended to a
regular system of parameters `x₁, …, x_r`, and `𝒪̂_{Y,p} = κ(p)[[x₁, …, x_r]]` as in 1.1. Let `C_j` be the
ideal of `κ(p)[[x₂, …, x_r]]` generated by the image of `Ĝ_j = G_j𝒪̂_{Y,p}` under `x₁ ↦ 0`, and `C̃_j` its
extension to `𝒪̂_{Y,p}`. Prove (Abramovich–Temkin–Włodarczyk, Proposition 4.4.1 and Corollary 4.4.2; Quek,
Proposition 5.7):

- `Ĝ_j = (x₁^j) + x₁^{j−1}C̃₁ + ⋯ + x₁C̃_{j−1} + C̃_j` for `j ≥ 1`; in particular
  `Ĉ(I, a) = Σ_{i=0}^{a!} x₁^{a!−i}C̃_i` with `C̃₀ = 𝒪̂_{Y,p}`;
- `C_{a!}` is the completion at `p` of `C(I, a)|_{V(x₁)}`, the ideal `I[2]` of 3.1;
- `(C̃_{a!−j})^{a!} ⊆ (C̃_{a!})^{a!−j}` for `0 ≤ j < a!`.

Route: for `M > j`, `Ĝ_j ⊇ (x₁^M)` is stable under `x₁∂₁` (since `x₁ ∈ G₁` and `D(G_j) ⊆ G_{j−1}`), so
`Ĝ_j/(x₁^{M})` splits into eigenspaces `x₁^m·Ĝ_j^{(m)}`, with `Ĝ_j^{(0)} = C_j` and
`Ĝ_j^{(m)} = ∂₁^m(x₁^m Ĝ_j^{(m)})/m! ⊆ Ĝ_{j−m} ∩ κ(p)[[x₂, …, x_r]] ⊆ C_{j−m}` (1.4, `D(G_{s+1}) = G_s`);
induction on `j`. The last item is the D-balanced property of 1.4 for `N = a!`, read through `x₁ ↦ 0`.
*Needs:* 1.1, 1.4; Mathlib `MvPowerSeries`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`.

**Checks.**
- The cusp with `x₁ = y`: `C₁ = (x²)`, `C₂ = (x³)` and `Ĝ₂ = (y²) + y·(x²) + (x³) = (y², x²y, x³)`.
- The cusp, `j = 1`: `C̃₁² = (x⁴) ⊆ C̃₂ = (x³)`.

### Examples

- The cusp `y² − x³`, the curves `x⁵ + x³y³ + y^k`, and `x² − y₁y₂y₃`, whose coefficient ideals are computed
  in the Checks above and in 3.1 and 5.1.

### Dependencies

ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.15, 4.1 and its worked examples;
WeightedBlowUps §3.1; StackPointsAndResidualGerbes §0.4; SchemeAndStackFoundations §1.22; Mathlib and Tau
Ceti local algebra. Within the layer 1.1 → 1.2 → 1.3 → 1.4 → 1.5, 1.6.

## Layer 2: admissible centres

Throughout the layer `Y` is a smooth `k`-scheme, hence regular and locally Noetherian, and centres are those
of WeightedBlowUps §6.5, read on a `Y` that is not quasi-compact as in the Conventions.

### 2.1 Centres at a point and the monomial test

A *centre at `p`* is a centre `J` on an open neighbourhood of `p` whose support `V(x₁, …, x_k)` contains `p`.
In a presentation `J = (x₁^{a₁}, …, x_k^{a_k})` near `p` by weighted regular parameters, ordered so that
`a₁ ≤ ⋯ ≤ a_k`, the multiset of the `a_i` depends only on `J` (WeightedBlowUps §6.5; Quek, Lemma 3.2), and the
*invariant* of `J` at `p` is `inv_J(p) = (a₁, …, a_k)`; it is the same at every point of the support near
`p`. Let `J̄ = (x₁^{1/w₁}, …, x_k^{1/w_k})` with `J = J̄^ℓ`. Prove:

- `I_J = I_{x,w,⌈ℓ⌉}`, the ideal generated by the monomials `x^b` with `Σ_i b_i/a_i ≥ 1` (equivalently
  `w·b ≥ ℓ`), in the notation of WeightedBlowUps §6.2. For an integer `ℓ` this is the degree-`ℓ` part of
  WeightedBlowUps §6.2's `I_{x,w} = R_{J̄}` on an integral Noetherian neighbourhood of `p`; the statement here
  is for every rational `ℓ > 0`. Route: a monomial with `w·b ≥ ℓ` has
  `v(x^b) ≥ Σ b_i w_i J̄_v ≥ ℓJ̄_v` for every `v`; conversely, the monomial valuation `val_{x,w}` of
  WeightedBlowUps §6.2 at the generic point of `V(x)` has `J̄ = 1` and integer values, and `I_{x,w,m}` is
  the ideal of `f` with `val_{x,w}(f) ≥ m` there (WeightedBlowUps §6.2, regular case);
- *monomial test:* `J` is `I`-admissible near `p` exactly when, with `x₁, …, x_k` extended to a regular
  system of parameters `x₁, …, x_r` at `p` and `𝒪̂_{Y,p} = κ(p)[[x₁, …, x_r]]` (1.1), every monomial `x^b` with
  nonzero coefficient in an element of `I` satisfies `Σ_{i≤k} b_i/a_i ≥ 1` (Abramovich–Temkin–Włodarczyk,
  Remark 5.2.3, stated there without proof; Quek, Lemmas 3.9 and 4.12). Route: `I_{x,w,m}𝒪̂_{Y,p}` is the
  closed monomial ideal of these power series, and `𝒪_{Y,p} → 𝒪̂_{Y,p}` is faithfully flat (Tau Ceti
  `AdicCompletion.faithfullyFlat_of_isLocalRing`);
- *smooth pullback:* if `J` is `I`-admissible and `g : Y′ → Y` is smooth, `g⁻¹J` is `I·𝒪_{Y′}`-admissible, and
  the converse holds when `g` is surjective (Abramovich–Temkin–Włodarczyk, §5.2 after Remark 5.2.3); the
  preimage is WeightedBlowUps §§5.2, 6.5's;
- *local reading:* for a rational `q > 0` the first item, applied to the centre `J^q = J̄^{qℓ}`, written `qJ` in
  the additive notation of WeightedBlowUps §§5.1, 6.5, makes the stalk at `p` of `I_{qJ}` the ideal of
  `𝒪_{Y,p}` generated by the monomials `x^b` with `Σ_i b_i/a_i ≥ q`;
  and two centres `J`, `J′` at `p` with the same invariant agree near `p` exactly when these stalks agree
  for every rational `q > 0`. Route: the ideals `I_{qJ}` give the Rees algebra `R_{J̄}`, finitely generated
  (by the `x_i t^j`, `j ≤ w_i`), so equality of finitely many stalks at `p` spreads to a neighbourhood;
  and `R_{J̄}` determines the reduced centre `J̄`, which is the idealistic exponent of the integrally closed
  Rees algebra `R_{J̄}` (WeightedBlowUps §§5.3, 6.2).

So a centre at `p` is read in `𝒪_{Y,p}` through a presentation: elements `x₁, …, x_k` of `𝔪_p` whose classes
in `𝔪_p/𝔪_p²` are linearly independent, with exponents `0 < a₁ ≤ ⋯ ≤ a_k`. This is `CentrePresentation`
in `Suggested.lean`, for any local ring; `CentrePresentation.ideal c q` is the monomial ideal of the last
item, for every rational `q` (the unit ideal for `q ≤ 0`), `CentrePresentation.invariant c` is
`(a₁, …, a_k)`, and `J` is `I`-admissible near `p` exactly when `I_p ≤ CentrePresentation.ideal c 1`.
The empty family is allowed
there and presents no centre: its monomial ideal for `q = 1` is zero, so it is admissible only for the zero
ideal, whose invariant `()` it carries.

*Needs:* WeightedBlowUps §§5.1, 5.2, 5.3, 6.2, 6.5; 1.1; Tau Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`;
Mathlib `IsLocalRing.CotangentSpace`.

**Checks.**
- `(x₁⁶, x₂⁶)` and `(x₁⁵, x₂^{15/2})` are both admissible for `(x₁³x₂³)`: the monomial has `3/6 + 3/6 = 1` and
  `3/5 + 3/(15/2) = 1` (Abramovich–Temkin–Włodarczyk, Remark 5.3.2 (2)).
- `(x⁵, y^{15/2})` is not admissible for `x⁵ + x³y³ + y⁷`: the monomial `y⁷` has `7/(15/2) = 14/15 < 1`.
- The cusp's centre `(y², x³)` is admissible for `y² − x³` (`2/2 = 3/3 = 1`).
- Rounding matters: for `J = (x^{1/2}) = J̄^{1/2}` on `𝔸¹`, `I_J = (x) = I_{x,1,⌈1/2⌉}`; rounding `ℓ = 1/2` down would
  give the unit ideal.

### 2.2 The admissibility calculus

Let `J = (x₁^{a₁}, …, x_k^{a_k})` be a centre at `p` with `a₁ ≤ ⋯ ≤ a_k`. Prove (Abramovich–Temkin–Włodarczyk,
Lemmas 5.2.6–5.2.10; Quek, Remark 3.5, Lemmas 3.10, 3.11, 4.13, 6.7, Proposition 4.8 and Corollary 4.11),
each from the monomial test of 2.1, the derivatives being computed as in 1.1–1.2:

- *sums, products, powers:* `J` is `(I₁ + I₂)`-admissible exactly when it is `I₁`- and `I₂`-admissible; if
  `J^{c_j}` is `I_j`-admissible for rationals `c_j > 0`, then `J^{Σc_j}` is `∏I_j`-admissible; for an integer
  `m ≥ 1`, `J` is `I`-admissible exactly when `J^m` is `I^m`-admissible;
- *derivatives:* if `J^c` is `I`-admissible with `c ≥ 1/a₁`, then `J^{c − 1/a₁}` is
  `D(I)`-admissible; in particular, for an integer `a₁` and `J` `I`-admissible, `J^{(a₁−j)/a₁}` is
  `D^j(I)`-admissible for `0 ≤ j ≤ a₁` (`J⁰ = 0`). Route: a derivative `∂_i` lowers `Σ_{i≤k} b_i/a_i` by
  `1/a_i ≤ 1/a₁`, and the derivations acting on coefficients do not lower it;
- *multiplication by `x₁`:* if `J^c` is `I`-admissible then `J^{c + 1/a₁}` is `x₁I`-admissible;
- *order bound:* if `J` is `I`-admissible at `p` then `a₁ ≤ ord_p(I)`;
- *coefficient ideals:* if `a₁` is an integer and `J` is `I`-admissible, then `J^{s/m}` is
  `G_s(I, m)`-admissible for `1 ≤ m ≤ a₁` and `s ≥ 0`; conversely, if `J^{(m−1)!}` is `C(I, m)`-admissible for
  some `m ≥ 1`, then `J` is `I`-admissible. So for `1 ≤ m ≤ a₁`, `J` is `I`-admissible exactly when
  `J^{(m−1)!}` is `C(I, m)`-admissible;
- *restriction and extension along a hypersurface:* for `k ≥ 2`, with `H = V(x₁)` and
  `J_H = (x₂^{a₂}, …, x_k^{a_k})|_H`, if `J` is `I`-admissible then `J_H` is `I|_H`-admissible; and, formally, if
  `J_H` is admissible for an ideal `I₀` of `κ(p)[[x₂, …, x_r]]` then `J` is admissible for `I₀𝒪̂_{Y,p}` (for
  `k = 1` the family `x₂, …, x_k` is empty and defines no centre on `H`: WeightedBlowUps §6.5);
- *exchange:* if `(x₁, …, x_r)` and `(x′₁, x₂, …, x_r)` are both regular systems of parameters at `p` and
  `J ≤ a₁·v(x′₁)`, that is, `J^{1/a₁}` is `(x′₁)`-admissible (for an integer `a₁`: `J` is
  `(x′₁^{a₁})`-admissible), then `J = (x′₁^{a₁}, x₂^{a₂}, …, x_k^{a_k})` near `p`; and replacing one `x_i` by
  `x_i + Σ_{j ≠ i, a_j ≤ a_i} λ_{ij}x_j` does not change `J`. Route: both centres have the same monomial ideals
  `I_{x,w,m}` after completion, since one contains the other and both quotients are free over
  `κ(p)[[x_{k+1}, …, x_r]]` of the same finite rank (2.1).

*Needs:* 2.1; 1.1, 1.2, 1.4.

**Checks.**
- The derivative step uses the smallest exponent: `J = (x², y³)` is `(x²)`-admissible and `J^{1/2} = (x, y^{3/2})`
  is `D((x²)) = (x)`-admissible, while `J^{2/3} = (x^{4/3}, y²)`, the variant built from `a_k = 3`, is not
  (`x` has `3/4 < 1`).
- The coefficient-ideal criterion needs `m ≤ a₁`: `J = (x₁)` is `(x₁x₂)`-admissible, but `J^{(2−1)!} = (x₁)` is not
  `C((x₁x₂), 2) = (x₁², x₁x₂, x₂²)`-admissible (`x₂²` has `0 < 1`) (Abramovich–Temkin–Włodarczyk, after Lemma
  5.2.9).
- Order bound: `(x³)` is not `(x²)`-admissible (`2/3 < 1`), as `3 > ord(x²) = 2` requires.
- Exchange for the cusp: `((y + x²)², x³) = (y², x³)`, since `(y + x²)² = y² + 2x²y + x⁴` has monomials of
  weighted degree `6`, `7`, `8 ≥ ℓ = 6` for the weights `(3, 2)`.

### 2.3 Admissibility through the weighted blow-up and the weak transform

Let `J̄ = (x₁^{1/w₁}, …, x_k^{1/w_k})` be a reduced centre on `Y` with nonempty support, `c ≥ 1` an integer,
`π_c : Y′_c = Bl_{J̄^{1/c}}Y → Y` its blow-up with exceptional divisor `E_c` (WeightedBlowUps §§4.1, 6.5), and
`ℓ ≥ 1` an integer. Prove that `J̄^ℓ` is `I`-admissible exactly when `I·𝒪_{Y′_c} = E_c^{ℓc}·I′` for an ideal
`I′` on `Y′_c`, which is then unique; `I′` is the *weak transform* of `I` with exponent `ℓ` (Quek, Proposition
4.4 and Definition 4.5, which takes the largest such `ℓ`; Abramovich–Temkin–Włodarczyk, §5.2.1 and
Definition 5.2.2, which take `ℓ = a₁w₁` for the centre `J̄^{a₁w₁}`). Prove also that weak transforms
commute with flat base change `Y₁ → Y` (WeightedBlowUps §4.4), that `I′` is nowhere zero when `I` is, and
that `Y′_c → Y` is an isomorphism, and `I′ = I`, away from `V(x₁, …, x_k)`.

Route: work on the regular smooth atlas `W` of WeightedBlowUps §6.2 (regular case), with the weights `cw`,
where `E_c` is cut out by the nonzerodivisor `u = t⁻¹`. If `J̄^ℓ` is `I`-admissible then `I ⊆ I_{x,cw,ℓc}`
(2.1), and each `f ∈ I_{x,cw,ℓc}` is `u^{ℓc}·(f t^{ℓc})` with `f t^{ℓc}` in the extended Rees algebra, a ring
of functions on `W`. Conversely, if `f = u^{ℓc}g` on the chart where `x′_i` is invertible, then
`x_i^N f ∈ I_{x,cw,ℓc+Ncw_i}` for some `N`, and the monomial test (2.1) at the points of `V(x)` gives
`f ∈ I_{x,cw,ℓc}`. The ideal descends from `W` to `Y′_c` by StackPointsAndResidualGerbes §0.4.
*Needs:* 2.1; WeightedBlowUps §§4.1, 4.4, 6.1, 6.2, 6.5; StackPointsAndResidualGerbes §0.4.

**Checks.**
- The cusp with `J̄ = (y^{1/3}, x^{1/2})` and `ℓ = 6`: on the `x`-chart `x = u²`, `y = u³y′` and
  `y² − x³ = u⁶(y′² − 1)`; on the `y`-chart `u⁶(1 − x′³)`. So `I·𝒪 = E⁶·I′` with `I′ = (y′² − 1)`, respectively
  `(1 − x′³)`.
- `ℓ = 7` fails on both sides: the monomial `y²` has weighted degree `6 < 7`, and `y′² − 1` is not divisible
  by `u`.
- `I = (x^a)` on `𝔸¹`: `J̄ = (x)` is a Cartier centre of weight one, whose blow-up is the identity with
  `E = (x)`, and `I = E^a·(1)`; with exponent `ℓ < a` the weak transform is `(x^{a−ℓ})` instead.

### 2.4 Derivatives, coefficient ideals and the hypersurface under the blow-up

Let `J = (x₁^{a₁}, …, x_k^{a_k})` be an `I`-admissible centre near `p` with `a₁` an integer, `a₁ ≤ ⋯ ≤ a_k`,
`J = J̄^ℓ` with weights `w₁ ≥ ⋯ ≥ w_k` and `ℓ = a₁w₁`, `c ≥ 1`, and `I·𝒪_{Y′_c} = E_c^{ℓc}·I′_c` as in 2.3. Prove
(Quek, Lemmas 4.7, 4.9, 4.10 and 7.4; Abramovich–Temkin–Włodarczyk, proof of Theorem 6.2.1, after Kollár's
book, Theorem 3.67, whose ordinary-blow-up form is Kollár, Seattle lecture, Theorem 76):

- *derivatives:* `D^j(I)·𝒪_{Y′_c} ⊆ E_c^{(a₁−j)w₁c}·D^j(I′_c)` for `0 ≤ j ≤ a₁`, the derivative ideal on the right
  being that of 1.2 on the smooth Deligne–Mumford stack `Y′_c` (smooth over `k` by WeightedBlowUps §6.2).
  Route: on the chart of `W` where `x′_i` is invertible, `x_m = u^{cw_m}x′_m` for `m ≤ k`, and
  `∂(f(u^{cw}x′))/∂x′_m = u^{cw_m}·(∂f/∂x_m)(u^{cw}x′)`, so `∂f/∂x_m ∈ u^{−cw_m}·∂_{x′_m}(I·𝒪_W)` with
  `u^{−cw_m} ∈ u^{−cw₁}𝒪_W` as `w₁ ≥ w_m`; the derivations in the other coordinates and on coefficients pass
  through unchanged. Since `∂_{x′_m}` kills `u`, `∂_{x′_m}(u^{ℓc}g) = u^{ℓc}∂_{x′_m}g`, whence
  `D(I)·𝒪 ⊆ E^{ℓc−cw₁}·D(I′)`; no derivative in `u` is used, which would lose a power of `u`. Induction on
  `j`, applying the case `j = 1` to `D^j(I)`, which is `J^{(a₁−j)/a₁}`-admissible (2.2). Quek's lemmas are
  stated with logarithmic derivations on `Y′_c`, which are among the derivations used here;
- *coefficient ideals:* with `C = C(I, a₁)`, `C·𝒪_{Y′_c} = E_c^{a₁!w₁c}·C′_c`, and
  `(I′_c)^{(a₁−1)!} ⊆ C′_c ⊆ C(I′_c, a₁)`;
- *the hypersurface of `x₁`:* let `H = V(x₁)` and `H′_c` its strict transform. For `k = 1`, `J̄ = (x₁)` is a
  Cartier centre, `Y′_c` is the `c`-th root stack of `Y` along `H`, and `H′_c` is empty. For `k ≥ 2`, by
  WeightedBlowUps §6.3 `H′_c` is the weighted blow-up of `H` along `x₂, …, x_k` with weights
  `c(w₂, …, w_k)`, that is, the blow-up of `J̄_H^{1/(cc′)}` for the reduced centre `J̄_H` of
  `J_H = (x₂^{a₂}, …, x_k^{a_k})|_H` and `c′ = gcd(w₂, …, w_k)` (Abramovich–Temkin–Włodarczyk, Lemma 3.4.1;
  Quek, Lemma 4.6 (ii)); its exceptional divisor is `E_c|_{H′_c}`, and for an ideal `K` on `Y` with
  `K·𝒪_{Y′_c} = E_c^m·K′`, the restriction satisfies `K|_H·𝒪_{H′_c} = (E_c|_{H′_c})^m·K′|_{H′_c}`, so that, when
  `m` is a positive multiple of `cc′`, `K′|_{H′_c}` is the weak transform of `K|_H` with exponent `m/(cc′)` in the
  sense of 2.3 (for `J̄_H` and the integer `cc′`);
- *charts:* on the chart where `x′₁` is invertible `x₁ = u^{cw₁}·x′₁` with `x′₁` a unit, and on the other charts
  `x₁ = u^{cw₁}x′₁` with `x′₁` an equation of `H′_c` (WeightedBlowUps §6.1).

*Needs:* 2.2, 2.3; 1.2, 1.4; WeightedBlowUps §§6.1, 6.2, 6.3.

**Checks.**
- The cusp, `j = 1`: on the `x`-chart `D(I)·𝒪 = (u³y′, u⁴) = u³·(y′, u) ⊆ E^{(2−1)·3}·D(y′² − 1) = E³·(1)`.
- The cusp: `C·𝒪 = (u⁶y′², u⁷y′, u⁶)` on the `x`-chart, so `C′ = (1)`, consistent with
  `(I′)^{1!} ⊆ C′ ⊆ C(I′, 2)`.
- The exponent on the hypersurface is divided by `cc′`: for the cusp with `c = 1`, `x₁ = y`, `H = 𝔸¹_x`,
  `J̄_H = (x)` and `c′ = 2`, `H′ = [Spec k[v]/μ₂]` with `x = v²`; `K = C(I, 2) = (y², x²y, x³)` has `m = 6` and
  `K|_H·𝒪_{H′} = (v⁶) = E⁶·(1)`, the weak transform of `(x³)` with exponent `3 = 6/2`. Exponent `6` would
  need `J̄_H^6 = (x⁶)` to be `(x³)`-admissible, which it is not.

### Examples

- The centres of the cusp, of `x⁵ + x³y³ + y^k` and of `(x₁³x₂³)` in the Checks above.

### Dependencies

WeightedBlowUps §§4.1, 4.4, 5.1, 5.2, 5.3, 6.1, 6.2, 6.3, 6.5; StackPointsAndResidualGerbes §0.4; Layer 1; Tau
Ceti `AdicCompletion.faithfullyFlat_of_isLocalRing`. Within the layer 2.1 → 2.2, 2.3 → 2.4, with 2.4 also after 2.2.

## Layer 3: the invariant and the centre of an ideal at a point

Throughout the layer `Y` is a smooth `k`-scheme, `I` a coherent ideal and `p ∈ Y`.

### 3.1 Maximal contact sequences and the invariant

If `I_p = 0` put `inv_I(p) = ()`; if `I_p = 𝒪_{Y,p}` put `inv_I(p) = (0)`. Otherwise define, after shrinking `Y`
around `p` at each step, ideals `I[i]` on the smooth subschemes `V(x₁, …, x_{i−1})` (1.1), integers `b_i` and
regular parameters `x_i` at `p`: `I[1] = I`; `b_i = ord_p(I[i])`, with `max-ord(I[i]) = b_i` near `p`; `x_i` a lift
to `Y` of a maximal contact element of `(I[i], b_i)` at `p` (1.3); `I[i + 1] = C(I[i], b_i)|_{V(x₁, …, x_i)}`; stop at
the first `k` with `I[k + 1]_p = 0`. Such `x₁, …, x_k` form a *maximal contact sequence* of `I` at `p`. Define

    inv_I(p) = (a₁, …, a_k),   a_i = b_i / ∏_{j<i} (b_j − 1)!,   J_p(I) = (x₁^{a₁}, …, x_k^{a_k}),

the *invariant* and the *centre* of `I` at `p` (Abramovich–Temkin–Włodarczyk, Definition 5.1.1, with the
normalisation of the Conventions; Quek, §6.1, Definitions 6.2 and 6.4, for the trivial logarithmic structure;
Temkin, §6.4.18). Prove:

- the recursion is well defined and stops: `I[i + 1]_p` is not the unit ideal and `b_{i+1} ≥ b_i!`, because
  `ord_p(C(I[i], b_i)) = b_i!` (1.4) and restriction to a subscheme does not lower the order; the `x₁, …, x_k`
  are part of a regular system of parameters at `p`, so `1 ≤ k ≤ dim 𝒪_{Y,p}`, and on a neighbourhood of `p`
  they are weighted regular parameters (WeightedBlowUps §6.2; 1.1), so that `J_p(I)` is a centre at `p` with
  `inv_{J_p(I)}(p) = inv_I(p)`;
- `a₁ ≤ a₂ ≤ ⋯ ≤ a_k`, and `inv_I(p) ∈ Γ_{dim 𝒪_{Y,p}}` with `b`-sequence `(b₁, …, b_k)` (0.2);
- *concatenation:* `inv_I(p) = (a₁, inv_{I[2]}(p)/(a₁ − 1)!)`, the invariant of `I[2]` being taken on the smooth
  `k`-scheme `V(x₁)` (Abramovich–Temkin–Włodarczyk, after Definition 5.1.1; Quek, Lemma 6.3 (i));
- `inv_I(p) = (a)` with `a ≥ 1` exactly when `I_p = (x^a)` for a regular parameter `x` at `p` (Quek, after
  Definition 6.2). Route: if `I[2]_p = 0`, then `C_{a!} = 0` and so every `C_j = 0` (1.6, third item, in the
  domain `κ(p)[[x₂, …, x_r]]`), whence `Î ⊆ Ĝ_a = (x₁^a)`, and `ord_p(I) = a` gives equality.

*Needs:* 1.1, 1.3, 1.4, 1.6; 0.2; 2.1; WeightedBlowUps §§6.2, 6.5.

**Checks.**
- The cusp `(y² − x³)` at the origin: `b₁ = 2`, `x₁ = y`, `I[2] = (x³)`, `b₂ = 3`, `a₂ = 3/1! = 3`; `inv = (2, 3)`
  and `J = (y², x³)`. At the other points of the curve `inv = (1)`, and off the curve `(0)`.
- `x⁵ + x³y³ + y^k` at the origin: `inv = (5, 180/4!) = (5, 15/2)` for `k ≥ 8` and `(5, 168/4!) = (5, 7)` for
  `k = 7` (Abramovich–Temkin–Włodarczyk, §7; 1.4, Checks). With the printed denominator `b₁! = 120` the first
  would be `(5, 3/2)`, violating `a₁ ≤ a₂`.
- `(x², y²)` at the origin of `𝔸²`: `x₁ = x`, `C = (x, y)²`, `I[2] = (y²)`, `inv = (2, 2)`, `J = (x², y²)`.
- The Whitney umbrella `x² − y²z` in `𝔸³`: `inv = (2, 3, 3)` at the origin with `J = (x², y³, z³)` (Temkin,
  Example 6.4.17, for the value in characteristic zero), and `(2, 2)` at the other points of the `z`-axis.
- The zero ideal has `inv = ()`, the unit ideal `(0)`, and `(x^a)` on `𝔸¹` has `(a)` at the origin; on `𝔸²` the
  ideal `(x²)` has `inv = (2)` at every point of `V(x)`, the generic point included.

### 3.2 Independence of choices and smooth functoriality

Prove that `inv_I(p)` does not depend on the maximal contact sequence, and that for a smooth morphism
`g : Y′ → Y` of smooth `k`-schemes and `p′ ∈ Y′`, `inv_{I·𝒪_{Y′}}(p′) = inv_I(g(p′))`
(Abramovich–Temkin–Włodarczyk, Theorem 5.1.3 (1), (3), attributed there to Abramovich–Temkin–Włodarczyk
2020, whose invariant is its §2.9.4 and gluing lemma its §5.3, and proved there from Theorem 4.3.1; Quek,
Lemmas 6.1 and 6.3 (iii)). Route, by induction on
`dim 𝒪_{Y,p}`: `b₁ = ord_p(I)` involves no choice; for two maximal contact elements `x₁`, `x′₁`, replace
`x₂, …, x_r` by `x_i + t_ix₁` with `t_i ∈ k` so that both complete them to regular systems of parameters, apply
homogeneity (1.5) to `(I, b₁)`, which identifies `C(I, b₁)` and `V(x₁)`, `V(x′₁)` étale locally and hence
`I[2]` with the ideal built from `x′₁`, and conclude with the induction hypothesis for étale morphisms; for
smooth `g`, maximal contact sequences, orders and coefficient ideals pull back (1.2, 1.3, 1.4).
In the local rings, with 3.4, the second statement is `exists_admissible_le_stalkMap_iff` (3.4, *In the
local ring*); 3.4 enters only that reading, not the statement or the route above. *Needs:* 3.1; 1.2–1.5.

**Checks.**
- The cusp with the maximal contact element `y + x²` instead of `y`: substituting `y = −x²` in
  `C = (y², x²y, x³)` gives `(x⁴, x⁴, x³) = (x³)`, the same `b₂ = 3`. With the parameter `y + x`, which is not
  a maximal contact element, it gives `(x², x³) = (x²)` and the wrong value `(2, 2)`.

### 3.3 Constructibility and upper semicontinuity

Prove that `inv_I` is upper semicontinuous for the invariant order: for every `α` the set
`{p : inv_I(p) ≥ α}` is closed, which, the order being linear, is Mathlib's `UpperSemicontinuous` by
`upperSemicontinuous_iff_isClosed_preimage`; and that, when `Y` is quasi-compact, `inv_I : Y → Γ̄_n` takes
finitely many values and each level set is constructible (Abramovich–Temkin–Włodarczyk, Theorem 5.1.3 (2);
Quek, Lemma 6.3 (ii)). In the local rings, with 3.4, these are `isClosed_setOf_exists_admissible_le` and
`finite_setOf_maximal_admissible_inv` (3.4, *In the local ring*); 3.4 enters only that reading, not the
statement or the route here. Route, by induction on the length of
`α`: `{inv ≥ ()}` is the union of the components where `I = 0`; for `α₁ ≤ 0`, `{inv ≥ α} = Y`, since every
value other than `()` is `(0)` or begins with an integer `≥ 1`, and `(0)` is at least every sequence whose first
entry is `0`, being a prefix of it; for `α₁ > 0` not an integer, `{inv ≥ α} = V(D^{⌈α₁⌉−1}(I))`; for
`α₁ = a ∈ ℤ_{≥1}`, `{inv ≥ α}` is the union of the closed set `{ord > a} = V(D^a(I))` and a set whose
intersection with the open `{ord ≤ a}` is, near each point of order `a`, the closed subset of
`V(D^{a−1}(I)) ⊆ V(x₁)`, for a hypersurface of maximal contact `V(x₁)`, where `inv_{I[2]} ≥ (a − 1)!·(α₂, …)`
(3.1, concatenation, and the induction hypothesis on `V(x₁)`). The points of `V(x₁)` of order below `a` are
left out: there `I[2]` is the unit ideal, of invariant `(0)`, which is at least every sequence with a
nonpositive first entry. Finiteness of the values follows in the same way from quasi-compactness.
*Needs:* 3.1, 3.2; 1.2; 0.2; Mathlib `UpperSemicontinuous`, `upperSemicontinuous_iff_isClosed_preimage`.

**Checks.**
- The cusp: `{inv ≥ (2, 3)} = {0}`, `{inv ≥ (1)}` is the curve, `{inv ≥ (0)} = 𝔸²`; the function is upper and not
  lower semicontinuous.
- The Whitney umbrella: `{inv ≥ (2, 2)}` is the `z`-axis and `{inv ≥ (2, 3, 3)}` the origin.
- Nonpositive entries: for the cusp, `{inv ≥ (−1/2)} = 𝔸²` and `{inv ≥ (2, −1)}` is the origin. The points of
  `V(y)` with `x ≠ 0` lie off the curve, with `inv = (0)`, while `I[2] = (x³)` is the unit ideal there, with
  `inv_{I[2]} = (0) ≥ (−1)`; the hypersurface `V(y)` must be cut down to `V(D(I)) = V(y, x²)`, the origin, or
  the route would give all of `V(y)` near the origin.

### 3.4 Unique admissibility

Let `I_p ≠ 0, 𝒪_{Y,p}` and `J = J_p(I)`. Prove (Abramovich–Temkin–Włodarczyk, Theorem 5.3.1 and Theorem 1.2.5
(1), (2); Quek, Theorem 6.5 and Corollary 6.6, for the trivial logarithmic structure):

- `J` is `I`-admissible near `p`;
- `inv_I(p)` is the largest invariant `inv_{J′}(p)` of a centre `J′` at `p` that is `I`-admissible near `p`;
- near `p`, `J` is the only `I`-admissible centre at `p` with invariant `inv_I(p)`; in particular `J_p(I)` does not
  depend on the maximal contact sequence;
- there is a neighbourhood `U` of `p` on which `inv_I ≤ inv_I(p)`, and `V(J) ∩ U = {q ∈ U : inv_I(q) = inv_I(p)}`;
  at every `q ∈ V(J) ∩ U`, `J` is a centre at `q` with `inv_J(q) = inv_I(p)` and `J_q(I) = J` near `q`.

Route: for the first item, induction on `k`: replace `I` by `C(I, a₁)` and `J` by `J^{(a₁−1)!}` (2.2, coefficient
ideals), pass to the completion (2.1), decompose `Ĉ = Σ_i x₁^{a₁!−i}C̃_i` (1.6), and show each term admissible
from the induction hypothesis on `V(x₁)`, the D-balanced property (1.4), extension along the hypersurface and
multiplication by `x₁` (2.2). For the second and third, induction again: an admissible `J′` has first exponent at
most `a₁` (2.2, order bound); if it is `a₁`, then `J′^{1/a₁}` is `D^{a₁−1}(I)`-admissible (2.2, derivatives), hence
`(x₁)`-admissible, so by the monomial test (2.1) the class of `x₁` in `𝔪_p/𝔪_p²` is a nonzero combination of the classes
of the parameters of `J′` with exponent `a₁`; after reordering these so that the first has a nonzero coefficient, the
exchange lemma (2.2) puts `x₁` into its presentation (for `I = (x², y²)`, `x₁ = y` and `J′` presented by `(x, y)`, the
reordered presentation is `(y, x)`). If then
`J′ = (x₁^{a₁})` has length one, the monomial test (2.1) gives `I_p ⊆ (x₁^{a₁})`, so `I_p = (x₁^{a₁})` as
`ord_p(I) = a₁`, and `J′ = J` with `inv_I(p) = (a₁)` (3.1); otherwise the restriction to `V(x₁)` of `J′^{(a₁−1)!}`
is admissible for `I[2]` (2.2, for length at least two), so the induction hypothesis applies; equality of the
restricted centres lifts by the exchange lemma. For the fourth item, on an affine neighbourhood of `p`, of dimension `m`, the set
`{inv_I > inv_I(p)}` is `{inv_I ≥ α⁺}` for the successor `α⁺` of `inv_I(p)` in the well-ordered `Γ̄_m` (0.2),
closed by 3.3, which gives `U` with `inv_I ≤ inv_I(p)` on `U`; shrinking `U`, `J` is `I`-admissible on `U` with
invariant `inv_I(p)` at every point of `V(J) ∩ U` (first item; 2.1), so the second item at these points gives
`V(J) ∩ U ⊆ {inv_I = inv_I(p)}`, and the third gives the last clause. The reverse inclusion is proved by
induction on `k`, shrinking `U`: a point `q ∈ U` with `inv_I(q) = inv_I(p)` has `ord_q(I) = a₁`, so it lies on
`V(D^{a₁−1}(I)) ⊆ V(x₁)` (1.3, second item), where `x₁` is again a maximal contact element of `(I, a₁)`;
computing `inv_I(q)` with it (3.2) through the concatenation of 3.1 gives `inv_{I[2]}(q) = inv_{I[2]}(p)` for the
same ideal `I[2]` on `V(x₁)`, and the induction hypothesis for `I[2]` puts `q` on `V(x₂, …, x_k)`. For `k = 1`,
`I = (x₁^{a₁})` near `p` (3.1), and `ord_q(I) = a₁ ≥ 1` forces `x₁(q) = 0`. *Needs:* 3.1–3.3; 2.1, 2.2; 1.3, 1.4,
1.6; 0.2.

*In the local ring.* Read in `𝒪_{Y,p}` through presentations (2.1, local reading), the first three items
say: for a nonzero proper ideal `I` of `𝒪_{Y,p}` there is a `CentrePresentation` `c` with
`I ≤ CentrePresentation.ideal c 1` whose invariant `CentrePresentation.invariant c` is at least that of every
presentation admissible for `I`; its invariant lies in `Γ_m`, `m` its length, by 3.1; and every admissible
presentation with the same invariant has the same monomial ideals for all rational `q`
(`exists_maximal_admissible_centre`). Every ideal of `𝒪_{Y,p}` is the stalk of a coherent ideal on a
neighbourhood of `p`, so this is the statement for coherent ideals, at every point, closed or not. The fourth
item, without its last clause on the points of `V(J) ∩ U`, is read on a neighbourhood: for an ideal sheaf `I`
on `Y` whose stalk at `p` is neither zero nor the unit ideal, there are an open `U ∋ p` and an admissible
presentation at `p` by germs of sections `x₁, …, x_k` over `U` such that at every `q ∈ U` every presentation
admissible for `I_q` has invariant at most that of the presentation at `p`, and one with equal invariant
exists exactly when all `x_i` vanish at `q` (`exists_maximal_admissible_centre_nhds`); at `q = p` this
identifies the presentation with `J_p(I)`.
With 3.2 and 3.3 the first three items give three further statements of `Suggested.lean`:

- for a smooth `g : Y′ → Y` of smooth `k`-schemes, `p′ ∈ Y′`, an ideal `I` of `𝒪_{Y,g(p′)}` and an invariant
  `α`, some centre at `p′` admissible for `I·𝒪_{Y′,p′}` has invariant at least `α` exactly when some centre
  at `g(p′)` admissible for `I` has (`exists_admissible_le_stalkMap_iff`): this is
  `inv_{I·𝒪_{Y′}}(p′) = inv_I(g(p′))` (3.2);
- for an ideal sheaf `I` on `Y` (Mathlib `AlgebraicGeometry.Scheme.IdealSheafData`, coherent as `Y` is
  locally Noetherian), with stalks `stalkIdeal I p`, and an invariant `α`, the set of points `p` at which
  some centre admissible for `I_p` has invariant at least `α` is closed
  (`isClosed_setOf_exists_admissible_le`). For `α > (0)` it is `{inv_I ≥ α}` (3.3); for `α ≤ (0)` it is the
  support of `𝒪_Y/I`, since a unit stalk admits no presentation (the monomial ideal for `q = 1` of a
  nonempty presentation lies in `𝔪_p`, and that of the empty family is zero) and a zero stalk admits the
  empty family, of invariant `()`;
- for `Y` quasi-compact, the largest invariants of admissible centres, over all points, form a finite set
  (`finite_setOf_maximal_admissible_inv`): the values of `inv_I` on the support of `𝒪_Y/I` (3.3).

**Checks.**
- `(x₁³x₂³)`: `inv = (6, 6)` with centre `(x₁⁶, x₂⁶)`; the admissible centre `(x₁⁵, x₂^{15/2})` has the smaller
  invariant `(5, 15/2)` (Abramovich–Temkin–Włodarczyk, Remark 5.3.2 (2)).
- The cusp: `(y², x²)` is admissible with invariant `(2, 2) < (2, 3)`; `((y + x²)², x³)` is admissible with
  invariant `(2, 3)` and equals `(y², x³)` (2.2, Checks), as uniqueness requires.

### 3.5 Powers, coefficient ideals, monotonicity and smooth points

Prove (Abramovich–Temkin–Włodarczyk, Corollary 5.3.3 and the last paragraph of §6.3, stated there without
proof; Quek, Corollary 6.8):

- `inv_{I^m}(p) = m·inv_I(p)` for `m ≥ 1`;
- if `1 ≤ m ≤ ord_p(I) < ∞` then `inv_{C(I,m)}(p) = (m − 1)!·inv_I(p)`;
- *monotonicity:* if `I ⊆ K` then `inv_K(p) ≤ inv_I(p)`;
- *smooth points:* let `X ⊆ Y` be a closed subscheme with ideal `I_X` and `p ∈ X` with
  `c = dim 𝒪_{Y,p} − dim 𝒪_{X,p} ≥ 1`. Then `inv_{I_X}(p) ≥ (1, …, 1)` (`c` entries), with equality exactly when
  `𝒪_{X,p}` is regular, equivalently when `X` is smooth over `k` near `p`.

Route: the first three from the characterisation of 3.4 with 2.2 (powers; coefficient ideals; a centre
admissible for `K` is admissible for `I`). For smooth points: if the first `c` entries are `1`, then
`b₁ = ⋯ = b_c = 1`, each `x_i` lies in `I[i]`, so `(x₁, …, x_c) ⊆ I_X`, and as `V(x₁, …, x_c)` is regular of
codimension `c` with a domain as local ring, `I_{X,p} = (x₁, …, x_c)` and `inv = (1, …, 1)`; otherwise the
first entry different from `1` is larger, or the sequence is a proper prefix of `(1, …, 1)`, which would make
`X` of codimension less than `c` near `p`. A regular `𝒪_{X,p}` is the quotient of `𝒪_{Y,p}` by part of a
regular system of parameters (Tau Ceti `Ideal.exists_regularSystem_of_quotient`), so `X` is smooth near `p`
(1.1); conversely smooth implies regular (Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`). *Needs:* 3.4; 2.2; 1.1; Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `Ideal.exists_regularSystem_of_quotient`.

**Checks.**
- `(x²) ⊆ (x)` on `𝔸¹`: `inv_{(x)} = (1) ≤ (2) = inv_{(x²)}` at the origin.
- `I = (x³)` on `𝔸¹`: `C(I, 3) = (x⁶)` (it contains `D²(I)⁶ = (x)⁶` and lies in `(x)⁶`), of invariant
  `(6) = 2!·(3)`; `C(I, 2) = (x³) + (x²)² = (x³)`, of invariant `1!·(3)`. The cusp: `C(I, 2) = (y², x²y, x³)` has
  maximal contact element `y`, `C(C(I, 2), 2)|_{V(y)} = (x³)` and invariant `(2, 3) = 1!·(2, 3)`.
- The bound `m ≤ ord_p(I)` is needed: for `I = (x)` and `m = 2`, `C(I, 2) = (x) + D((x))² = 𝒪`, of invariant
  `(0)`, not `1!·(1)`.
- Powers: `inv_{(x⁴)} = (4) = 2·inv_{(x²)}`; `inv_{((x², y²)²)} = (4, 4) = 2·(2, 2)` at the origin.
- Smooth points: `X = V(x, y) ⊂ 𝔸³` has `inv = (1, 1)`; the node `V(xy) ⊂ 𝔸²` has `inv = (2, 2) > (1)` at the
  origin; the cusp has `(2, 3) > (1)`.
- The codimension must be the local one: for `X = V(x) ∪ {(1, 0)} ⊂ 𝔸²`, at the isolated point `c = 2` and
  `inv = (1, 1)`, which is smaller than the value `(1)` on the line (a proper prefix is larger): with the global
  codimension `c = 1` the bound `inv ≥ (1)` would fail at this regular point.

### Examples

- The worked invariants of 3.1, Checks; for `x² − y₁y₂y₃` see 5.1, Checks.

### Dependencies

Layers 0–2; WeightedBlowUps §§6.2, 6.5; Mathlib semicontinuity; Tau Ceti regularity of smooth schemes.
Within the layer 3.1 → 3.2 → 3.3 → 3.4 → 3.5.

## Layer 4: the maximal admissible centre

### 4.1 On a smooth scheme

Let `Y` be a smooth `k`-scheme and `I` a nowhere zero coherent ideal such that `inv_I` takes finitely many
values, as it does when `Y` is quasi-compact (3.3), and when `Y` is smooth over a quasi-compact smooth
`k`-scheme and `I` is pulled back from it (3.2); `max inv(I)` is the largest value of `inv_I`. If `I = 𝒪_Y`
put `J(I) = 0`, the unit centre. Otherwise prove that there is a unique
`I`-admissible centre `J(I)` on `Y` whose support is `{p : inv_I(p) = max inv(I)}` and whose invariant at every
point of its support is `max inv(I)`; near each such point `p`, `J(I) = J_p(I)`. Prove that for a smooth morphism
`g : Y′ → Y` of smooth `k`-schemes, either `g⁻¹J(I) = 0`, which happens exactly when `g(Y′)` misses the support of
`J(I)`, or `g⁻¹J(I) = J(I·𝒪_{Y′})` (Abramovich–Temkin–Włodarczyk, Theorem 6.1.1 (1), (2) and Definition 6.1.2;
Quek, Theorem 6.9, Definition 6.10 and Lemma 6.12). `J(I)` is the *maximal admissible centre* of `I`.

Route: on a neighbourhood of a point of the support take `J_p(I)` (3.4, fourth item); away from the support take
`0`, presented by the family `(1, …, 1)` with the same exponents (WeightedBlowUps §6.5: a family of units is a
family of weighted regular parameters, and `(1^a) = 0`); these agree on overlaps by the uniqueness of 3.4, which
also gives uniqueness. For `g`, invariants pull back (3.2), so `g⁻¹J(I)` satisfies the defining property of
`J(I·𝒪_{Y′})` when `g(Y′)` meets the support (WeightedBlowUps §6.5 for preimages of centres).
*Needs:* 3.2–3.4; WeightedBlowUps §6.5.

**Checks.**
- The cusp: `max inv = (2, 3)`, `J(I) = (y², x³)`, supported at the origin.
- `I = (x²)` on `𝔸²`: `max inv = (2)` on all of `V(x)`, `J(I) = (x²)`, `J̄ = (x)`.
- For the open immersion `g` of `𝔸² ∖ {0}` and the cusp, `g⁻¹J(I) = 0` while `J(I·𝒪)` is the centre
  `(y² − x³)` of the punctured curve, whose maximal invariant is `(1)`: the dichotomy is needed.
- The characteristic hypothesis: over a perfect field of characteristic `2`, for `x² + y²z` the local centres
  along the pinch locus `V(x, y)` exist and do not glue (Temkin, Example 6.4.17).

### 4.2 On a Deligne–Mumford stack

Let `𝒴` be a Deligne–Mumford stack smooth and of finite type over `k`, of dimension `n` (VirtualFundamentalClass
§0.2), and `I` a coherent ideal on `𝒴` (StackPointsAndResidualGerbes §0.4). Prove (Abramovich–Temkin–Włodarczyk,
Remark 5.1.4, Definition 2.4.3 and Theorem 6.1.1 (3); Quek, Corollary 6.13):

- for a smooth `u : U → 𝒴` from a smooth `k`-scheme and `q ∈ U` over `y ∈ |𝒴|`, the value `inv_{I·𝒪_U}(q)` depends
  only on `y` (3.2, applied over `U ×_𝒴 U′`); this defines `inv_I : |𝒴| → Γ̄_n` on `Stacks.points`
  (SchemeAndStackFoundations §1.20), which takes finitely many values, is upper semicontinuous for the quotient
  topology of a smooth atlas (`Stacks.points.atlasOpenSurjective`) and is unchanged by smooth morphisms of such
  stacks;
- for `I` nowhere zero, put `J(I)_U = J(I·𝒪_U)` when `max inv(I·𝒪_U) = max inv(I)` and `J(I)_U = 0` otherwise,
  for every étale `U → 𝒴` from a scheme; this is a compatible family, hence a centre `J(I)` on `𝒴` in the sense of
  WeightedBlowUps §6.5, the *maximal admissible centre*, whose support is the locus of `|𝒴|` where `inv_I` is
  maximal; for a smooth `f : 𝒴′ → 𝒴` either `f⁻¹J(I) = 0` or `f⁻¹J(I) = J(I·𝒪_{𝒴′})`.

The compatibility uses 4.1 for the étale morphisms `U′ → U` over `𝒴`: if `max inv(I·𝒪_{U′})` equals `max inv(I)`
so does `max inv(I·𝒪_U)` and `g⁻¹J(I·𝒪_U) = J(I·𝒪_{U′})`, and otherwise both sides are `0`. The converse of
Abramovich–Temkin–Włodarczyk, Lemma 2.4.4 (their Remark 2.4.5, stated without proof) is not asserted.
*Needs:* 4.1, 3.2, 3.3; SchemeAndStackFoundations §§1.19, 1.20; StackPointsAndResidualGerbes §0.4;
VirtualFundamentalClass §0.2; WeightedBlowUps §6.5.

**Checks.**
- `𝒴 = [𝔸¹/μ₂]` with `μ₂` acting by `x ↦ −x`, and `I = (x²)`: on the atlas `𝔸¹`, `inv = (2)` at the origin, and
  `J(I)` is the centre `(x²)`, invariant under `μ₂`.
- Taking `J(I·𝒪_U)` for every étale `U` without the comparison of maxima is not compatible: for the cusp, the
  étale `U′ = 𝔸² ∖ {0}` would carry the centre `(y² − x³)` of the punctured curve, of maximal invariant `(1)`,
  while the preimage of `J(I·𝒪_{𝔸²}) = (y², x³)` under the open immersion `U′ → 𝔸²` is the unit centre.

### Examples

- The cusp, `(x²)`, and the quotient `[𝔸¹/μ₂]` in the Checks above.

### Dependencies

Layer 3; WeightedBlowUps §6.5; SchemeAndStackFoundations §§1.19, 1.20; StackPointsAndResidualGerbes §0.4;
VirtualFundamentalClass §0.2. Within the layer 4.1 → 4.2.

## Layer 5: the invariant drops and principalization

### 5.1 The invariant drops

*Local form.* Let `Y` be a smooth `k`-scheme, `p ∈ Y` with `I_p ≠ 0, 𝒪_{Y,p}`, `J = J_p(I)` on a neighbourhood `U`,
`J = J̄^ℓ` with `ℓ = a₁w₁` (Conventions), `c ≥ 1`, `π_c : U′_c = Bl_{J̄^{1/c}}U → U` and `I′_c` the weak transform,
`I·𝒪_{U′_c} = E_c^{ℓc}·I′_c` (2.3). Prove that `inv_{I′_c}(p′) < inv_I(p)` for every point `p′` of `|U′_c|` over `p`,
the invariant being that of 4.2 on the smooth Deligne–Mumford stack `U′_c` (Quek, Theorem 7.2, Lemma 7.4 and
Corollary 7.5, for the trivial logarithmic structure).

*Global form.* Let `𝒴` be a Deligne–Mumford stack smooth and of finite type over `k`, `I ≠ 𝒪_𝒴` nowhere zero,
`max inv(I) = (a₁, …, a_k)`, `J̄` the reduced centre of `J(I)` (4.2) with weights `w₁ ≥ ⋯ ≥ w_k`, so
`J(I) = J̄^{a₁w₁}`, and `c ≥ 1`. Let `f_c : 𝒴′_c = Bl_{J̄^{1/c}}𝒴 → 𝒴` (WeightedBlowUps §6.5; for `c = 1` the blow-up
of `J̄`, in general the `c`-th root stack of it along `E`) and `I′ = E_c^{−a₁w₁c}·I·𝒪_{𝒴′_c}`. Prove that `𝒴′_c` is a
Deligne–Mumford stack smooth and of finite type over `k` and that `max inv(I′) < max inv(I)`
(Abramovich–Temkin–Włodarczyk, Theorem 6.2.1).

Route for the local form, by induction on the length of `inv_I(p)`. If `k = 1`, `I_p = (x₁^{a₁})` (3.1), `J̄ = (x₁)`,
and `I′_c = 𝒪` over `p`. If `k ≥ 2`, with `C = C(I, a₁)`: points `p′` with `ord_{p′}(I′_c) < a₁` are settled by
the first entry; otherwise `ord_{p′}(I′_c) = a₁` (2.4, derivatives with `j = a₁`:
`𝒪 = D^{a₁}(I)·𝒪_{U′_c} ⊆ D^{a₁}(I′_c)`, as `max-ord(I) = a₁` near `p`, so `ord_{p′}(I′_c) ≤ a₁` by 1.2),
and the inclusions `(I′_c)^{(a₁−1)!} ⊆ C′_c ⊆ C(I′_c, a₁)` with 3.5 give `inv(C′_c) = (a₁ − 1)!·inv(I′_c)`
at `p′`, so it suffices to show `inv_{p′}(C′_c) < inv_p(C) = (a₁!, inv_p(I[2]))`. On the chart where `x′₁` is
invertible, `x₁^{a₁!} ∈ C` becomes `u^{a₁!w₁c}` times a unit, so `C′_c = 𝒪` there (2.4, charts). Elsewhere `p′` lies on the
strict transform `H′_c` of `H = V(x₁)`, where `x′₁^{a₁!} ∈ C′_c`, so `ord_{p′}(C′_c) ≤ a₁!`; if it equals `a₁!`, then
`x′₁` is a maximal contact element of `(C′_c, a₁!)` and

    inv_{p′}(C′_c) = (a₁!, inv_{p′}(C(C′_c, a₁!)|_{H′_c})/(a₁! − 1)!)
                   ≤ (a₁!, inv_{p′}(C(C′_c|_{H′_c}, a₁!))/(a₁! − 1)!)    (1.4 restriction; 3.5 monotonicity)
                   = (a₁!, inv_{p′}(C′_c|_{H′_c}))                        (3.5 coefficient ideals)
                   < (a₁!, inv_p(C|_H)) = inv_p(C),

the strict inequality being the induction hypothesis for `I[2] = C|_H` on `H`, whose centre at `p` is
`J_H^{(a₁−1)!}`, blown up through `H′_c → H` with weak transform `C′_c|_{H′_c}` (2.4, the hypersurface of `x₁`):
the local form on `H` with `cc′` in place of `c`, the exponent `a₁!w₁c/(cc′) = b₂w₂/c′` (as `a₁w₁ = a₂w₂` and
`b₂ = a₂(a₁ − 1)!`) being the integer with `J_H^{(a₁−1)!} = J̄_H^{b₂w₂/c′}`, `J̄_H` having the weights `w_i/c′`
(on the cusp `3·2/2 = 3`).
For the global form, pass to an étale atlas (4.2; WeightedBlowUps §6.5 for base change of the blow-up): over
points outside the support of `J(I)`, `I′ = I` and the invariant is below the maximum; over a point `p` of the
support `J(I) = J_p(I)` near `p` (4.1) and the local form applies. Smoothness and finite type of `𝒴′_c`:
WeightedBlowUps §6.2 (regular case, smooth over the perfect field `k`, Deligne–Mumford as every weight is
invertible in characteristic zero) and §4.7 (properness over `𝒴`). *Needs:* 2.3, 2.4; 3.1, 3.4, 3.5; 4.1, 4.2;
1.4; WeightedBlowUps §§4.7, 6.2, 6.5.

**Checks.**
- The cusp: one weighted blow-up of `(y^{1/3}, x^{1/2})` gives the weak transforms `y′² − 1` and `1 − x′³` on the two
  charts, of maximal invariant `(1) < (2, 3)`.
- `x⁵ + x³y³ + y^k`, `k ≥ 8`: on the `y`-chart of the blow-up of `(x^{1/3}, y^{1/2})` the weak transform is
  `x′⁵ + x′³ + v^{2k−15}`, of invariant `(3, 2k − 15) < (5, 15/2)` at the origin for `k ≥ 9`, and smooth for
  `k = 8`; for `k = 7` the blow-up of `(x^{1/7}, y^{1/5})` gives smooth weak transforms on both charts
  (Abramovich–Temkin–Włodarczyk, §§7.1–7.2).
- `x² − y₁y₂y₃` in `𝔸⁴`: `inv = (2, 3, 3, 3)` at the origin with `J = (x², y₁³, y₂³, y₃³)` and
  `J̄ = (x^{1/3}, y₁^{1/2}, y₂^{1/2}, y₃^{1/2})`; on the `y₃`-chart the weak transform is `x′² − y′₁y′₂`, of
  invariant `(2, 2, 2)`. The
  ordinary blow-up of the origin instead reproduces `x′² = y′₁y′₂y′₃` on the `y₃`-chart, with the same invariant
  `(2, 3, 3, 3)` (Abramovich–Temkin–Włodarczyk, §1.8).
- The drop is for the weak transform, not the total transform: for the cusp the total transform `u⁶(y′² − 1)` has
  order `7` at the point `u = 0`, `y′ = 1` of the `x`-chart, and invariant larger than `(2, 3)`.

### 5.2 The principalization step

For `𝒴` and `I` as in 5.1 (global form), put `P₁(𝒴, I) = (𝒴₁, I₁)` with `𝒴₁ = Bl_{J̄}𝒴` (`c = 1`) and `I₁` the weak
transform with exponent `a₁w₁` of 5.1; for `I = 𝒪_𝒴` put `P₁(𝒴, I) = (𝒴, I)`. Prove that
`max inv(I₁) < max inv(I)` when `I ≠ 𝒪_𝒴`, and that for a smooth `f : 𝒴″ → 𝒴` either `f⁻¹J(I) = 0`, and
then the base change of `𝒴₁ → 𝒴` along `f` is an isomorphism (an *empty* blow-up), or `P₁(𝒴″, I·𝒪_{𝒴″}) = P₁(𝒴, I) ×_𝒴 𝒴″`, the weak transforms corresponding
(Abramovich–Temkin–Włodarczyk, §6.3 and Theorem 6.3.1 (1)). Route: 4.2 for the centres, WeightedBlowUps §§4.4,
5.4, 6.5 for blow-ups under smooth base change (`R_{g⁻¹J} = R_J·𝒪` for smooth `g`), 2.3 for weak transforms.
*Needs:* 5.1; 4.2; 2.3; WeightedBlowUps §§4.4, 4.7, 5.4, 6.5.

**Checks.**
- For the smooth projection `𝔸³ → 𝔸²` and the cusp, `P₁` of the cylinder `(y² − x³)·𝒪_{𝔸³}` is the product of `P₁`
  of the cusp with `𝔸¹`.

### 5.3 Principalization

Let `𝒴` be a Deligne–Mumford stack smooth and of finite type over `k` and `I` a nowhere zero coherent ideal.
Define `(𝒴₀, I₀) = (𝒴, I)` and `(𝒴_{i+1}, I_{i+1}) = P₁(𝒴_i, I_i)`. Prove (Abramovich–Temkin–Włodarczyk, Theorem
6.3.1 (2)):

- the sequence stabilises, at the least `n` with `I_n = 𝒪_{𝒴_n}`; write `P(𝒴, I) : 𝒴_n → ⋯ → 𝒴` for the sequence of
  the first `n` steps;
- `𝒴_n → 𝒴` is proper and an isomorphism over `𝒴 ∖ V(I)`, and the total transform `I·𝒪_{𝒴_n}` is invertible: the
  product of the pullbacks of the ideals `E_i^{a₁^{(i)}w₁^{(i)}}` of the successive steps;
- for every smooth `f : 𝒴′ → 𝒴`, `P(𝒴′, I·𝒪_{𝒴′})` is obtained from `P(𝒴, I) ×_𝒴 𝒴′` by removing the empty blow-ups.

Route: `max inv(I_i)` strictly decreases in the well-ordered set `Γ̄_{dim 𝒴}` (0.2), `𝒴_i` keeping the dimension of `𝒴`, and
reaches `(0)` exactly when `I_i` is the unit ideal; nowhere-zeroness passes to weak transforms (2.3); each centre
lies in `V(I_i)`, being `I_i`-admissible; functoriality is that of `P₁` (5.2).
*Needs:* 5.1, 5.2; 0.2; 2.3; WeightedBlowUps §4.7.

**Checks.**
- The cusp: `P(𝔸², (y² − x³))` has two steps: the weighted blow-up of 5.1, then the blow-up of the reduced centre
  `(y′² − 1)`, a Cartier divisor of weight one, which is an isomorphism with weak transform `𝒪`.
- `(x^a)` on `𝔸¹`: one step, the identity, with `I₁ = 𝒪`; `I = 𝒪_𝒴`: no step.
- Principalization here is not principalization with normal crossings in the sense of
  ResolutionOfSingularitiesCharacteristicZero §5.1: for `x²yz + yz⁴` in `𝔸³`, `max inv = (4, 4, 4)` with reduced
  centre `(x, y, z)`, the ordinary blow-up of the origin. On its `z`-chart (`x = x₃z`, `y = y₃z`) the weak transform
  is `y₃(x₃² + z)`, of maximal invariant `(2, 2)` there, along the curve `y₃ = x₃² + z = 0`; the first centre of the
  sequence that meets this chart is therefore `(y₃, x₃² + z)` reduced (functoriality, last item, for the open
  chart), and it is tangent to the exceptional divisor `z = 0` (Abramovich–Temkin–Włodarczyk, §8.3). It is not the
  second centre of the sequence: on the `y`-chart (`x = x₂y`, `z = z₂y`) the weak transform `z₂(x₂² + yz₂³)` has
  order `3` along `x₂ = z₂ = 0`, the strict transform of the `y`-axis, which misses the `z`-chart, and the weak
  transform has order at most `2` elsewhere.

### Examples

- The cusp, `x⁵ + x³y³ + y^k`, `x² − y₁y₂y₃` and `x²yz + yz⁴` in the Checks above.

### Dependencies

Layers 0–4; WeightedBlowUps §§4.4, 4.7, 5.4, 6.2, 6.5. Within the layer 5.1 → 5.2 → 5.3.

## Layer 6: resolution

### 6.1 Deligne–Mumford pairs and one step of embedded resolution

A *DM pair* `(X, 𝒴)` is a quasi-compact Deligne–Mumford stack `𝒴` smooth over `k` with a closed substack `X`
(Abramovich–Temkin–Włodarczyk, Definition 1.2.1; StackPointsAndResidualGerbes §0.4). Let `X` be nonempty and
nowhere dense in `𝒴` (`|X|` nowhere dense in `Stacks.points`), so that its ideal `I_X` is nowhere zero. Define
`inv_{(X,𝒴)} = inv_{I_X}` on `|X|`, `J(X, 𝒴) = J(I_X)` (4.2) with reduction `J̄(X, 𝒴)`, and the step
`F₁(X, 𝒴) = (X₁, 𝒴₁)`: `𝒴₁ = Bl_{J̄(X,𝒴)}𝒴` is the first step of principalization (5.2) and `X₁` is the strict
transform of `X` (WeightedBlowUps §4.4 over a scheme; over a stack, gap wbu-stack-strict-transform). Prove
(Abramovich–Temkin–Włodarczyk, Theorem 1.2.2, Theorem 1.2.5 and their proof in §6.3):

- the support of `J̄(X, 𝒴)` is the locus of `|X|` where `inv_{(X,𝒴)}` attains its maximum `max inv(X, 𝒴)`; the
  values lie in `Γ_{dim 𝒴}`, with integral `b`-sequences (0.2, 3.1);
- `(X₁, 𝒴₁)` is a DM pair with `X₁` nowhere dense or empty, and if `X₁ ≠ ∅` then
  `max inv(X₁, 𝒴₁) < max inv(X, 𝒴)`. Route: the weak transform `I₁` of `I_X` (5.2) is contained in `I_{X₁}`, because
  `I_X·𝒪_{𝒴₁} = E^ℓ·I₁ ⊆ I_{X₁}` and `E` is a nonzerodivisor on the strict transform; then 3.5 (monotonicity) and
  5.1;
- for a smooth `f : 𝒴′ → 𝒴` with `X′ = X ×_𝒴 𝒴′`: `inv_{(X′,𝒴′)} = inv_{(X,𝒴)} ∘ f`, and either `f⁻¹J(X, 𝒴) = 0` or
  `J(X′, 𝒴′) = f⁻¹J(X, 𝒴)` and `F₁(X′, 𝒴′) = F₁(X, 𝒴) ×_𝒴 𝒴′` (strict transforms commute with flat base change,
  WeightedBlowUps §4.4). `X′` is nowhere dense in `𝒴′`, `f` being open, and it is empty exactly when `f(𝒴′)` misses
  `|X|`; then the first case holds, as the support of `J(X, 𝒴)` lies in `|X|`, and `F₁(X′, 𝒴′)` is not needed.
  Abramovich–Temkin–Włodarczyk, Theorem 1.2.2 (3), prints the last base change over `Y₁`; it is the base change
  along `𝒴′ → 𝒴`.

*Needs:* 4.2, 5.1, 5.2, 3.1, 3.5; 0.2; WeightedBlowUps §§4.4, 4.7; gap wbu-stack-strict-transform;
StackPointsAndResidualGerbes §0.4; SchemeAndStackFoundations §1.20.

**Checks.**
- The cusp `X = V(y² − x³) ⊂ 𝔸²`: `F₁` blows up `(y^{1/3}, x^{1/2})`, `X₁` is `V(y′² − 1)` and `V(1 − x′³)` on the two
  charts, smooth, with `max inv(X₁, 𝒴₁) = (1)`.
- A pair with a component of `𝒴` inside `X` (Abramovich–Temkin–Włodarczyk, Theorem 1.2.2, allows it): there
  `I_X = 0` and the invariant is `()`, the largest value, attained exactly on those components, which are open
  and closed in `𝒴`. The definition of `F₁` above, made for `X` nowhere dense, extends to such pairs by taking as
  centre the zero Rees algebra over those components and the unit centre elsewhere, as 4.2 does where the maximum
  is not attained. The step then deletes them and changes nothing else: over them it blows up the zero Rees
  algebra, that of the empty family of invariant `()` (2.1), whose blow-up is empty (WeightedBlowUps §4.1), and
  elsewhere the centre is the unit centre, with blow-up the identity. So `(X₁, 𝒴₁)` is `(X, 𝒴)` with those components
  removed; `X₁` contains no component of `𝒴₁`, so it is nowhere dense when nonempty, and the following steps
  are those of the statement above.
- For `X = V(x²) ⊂ 𝔸²`, `F₁` blows up the Cartier centre `(x)` (the identity) and `X₁ = ∅`: the strict transform is
  the closure of the part of `X` off the centre, which is empty.

### 6.2 Weighted embedded resolution

For a DM pair `(X, 𝒴)` with `X` nonempty and nowhere dense, start from `(X₀, 𝒴₀) = (X, 𝒴)` and put
`(X_{i+1}, 𝒴_{i+1}) = F₁(X_i, 𝒴_i)` for as long as the support of `J̄(X_i, 𝒴_i)` is nowhere dense in `X_i`; the
resulting tower `(X_n, 𝒴_n) → ⋯ → (X₀, 𝒴₀)`, of length `n`, is `F(X, 𝒴)`. Call `X`
*generically reduced* when `X_U = X ×_𝒴 U` is generically reduced for one étale surjective `U → 𝒴` from a scheme
(an étale atlas), equivalently for every étale `U → 𝒴` from a scheme (a smooth-local property:
StackPointsAndResidualGerbes §0.1's framework), and *of constant codimension `c`* in `𝒴` when
`dim 𝒪_{U,q} − dim 𝒪_{X_U,q} = c` at every point `q` of `X_U`, for one étale atlas `U`, equivalently for every étale
`U → 𝒴` from a scheme (étale morphisms preserve these local dimensions). Surjectivity matters: for `U = ∅`, or
`U = 𝒴 ∖ X`, `X_U` is empty and satisfies both conditions for every `X` and `c`. Prove
(Abramovich–Temkin–Włodarczyk, Corollary 1.2.3 and Remark 1.2.4, and the paragraph after the proof of Theorem 1.2.2
in §6.3):

- `F(X, 𝒴)` is finite, and `X_n → X` is proper and birational: an isomorphism over a dense open substack of `X`
  whose preimage is dense (gap ssf-birational-stack-morphisms for the notion on stacks);
- if `X` is generically reduced and of constant codimension `c`, then `X_n` is smooth over `k` and
  `inv_{(X_n,𝒴_n)} = (1, …, 1)` (`c` entries) everywhere;
- under the same hypotheses, for a smooth `f : 𝒴′ → 𝒴` with `X′ = X ×_𝒴 𝒴′`, `F(X′, 𝒴′)` is obtained from
  `F(X, 𝒴) ×_𝒴 𝒴′` by removing the empty blow-ups, so `(X′_{n′}, 𝒴′_{n′}) = (X_n, 𝒴_n) ×_𝒴 𝒴′`; here `F(∅, 𝒴′)` is
  the empty sequence, which is the case when `f(𝒴′)` misses `|X|`: every step then pulls back to an empty blow-up
  and `(X_n, 𝒴_n) ×_𝒴 𝒴′ = (∅, 𝒴′)`;
- under the same hypotheses, `X_n → X` is an isomorphism over the smooth locus of `X`.

Route: finiteness from 6.1 and the well-ordering of `Γ̄_{dim 𝒴}` (0.2). Smoothness: each `X_i` is again generically
reduced and of constant codimension `c` in `𝒴_i`, its irreducible components on an atlas being the closures
of those of `X_{i−1}` off the centre, which is nowhere dense in `X_{i−1}`, and `𝒴_i → 𝒴_{i−1}` being an
isomorphism off the centre. The sequence stops at a centre containing a component `Z` of `|X_n|`; at its
generic point `X_n` is generically reduced of codimension `c`, so its local ring is a field and
`inv = (1, …, 1)` there (3.5, smooth points); as the codimension is `c` at every point of `X_n`, this is the
least value on `X_n` (3.5) and also the maximum (the centre is the maximal locus), so the invariant is
constant and `X_n` is smooth (3.5). Functoriality from 6.1; under the hypotheses the last centre is all of `X_n`, which is what makes removing
empty steps enough. Smooth locus: on the open `𝒴° ⊆ 𝒴` complementary to the singular locus of `X`,
`X ∩ 𝒴°` is smooth of codimension `c`, its invariant is constantly `(1, …, 1)`, so `F(X ∩ 𝒴°, 𝒴°)` has no step,
and functoriality for `𝒴° → 𝒴` shows that every step of `F(X, 𝒴)` has empty centre over `𝒴°`.
*Needs:* 6.1; 3.5; 0.2; StackPointsAndResidualGerbes §0.1; VirtualFundamentalClass §0.2; gap
ssf-birational-stack-morphisms.

**Checks.**
- The cusp: `F(X, 𝔸²)` has one step (6.1, Checks); the next centre would be all of `X₁`. `P(𝔸², I_X)` has two.
- The node `V(xy) ⊂ 𝔸²`: `inv = (2, 2)` at the origin, `J = (x², y²)`, `J̄ = (x, y)`, and `X₁` is two disjoint lines.
- Constant codimension is needed: `X = V(x) ∪ V(x − 1, y² − z³) ⊂ 𝔸³`, a plane and a cuspidal curve, has `inv = (1)` on
  the plane and `(1, 2, 3)` at the cusp, and `(1) > (1, 2, 3)` (a proper prefix is larger); so the first centre is the
  whole plane, a component, and `F(X, 𝔸³)` is empty while `X` is singular.
- Generic reducedness is needed: `X = V(x²) ⊂ 𝔸²` has `inv = (2)` everywhere on `X`; the first centre is `X` itself,
  and `F` is empty with `X` not smooth.
- `X₁ → X` for the cusp is an isomorphism away from the origin, the singular locus.

### 6.3 Re-embedding

Let `𝒴` be a Deligne–Mumford stack smooth and of finite type over `k`, `H ⊂ 𝒴` a closed substack that is, étale
locally, `V(x₀)` for a regular parameter `x₀` (a smooth hypersurface), and `X ⊆ H` closed and nowhere dense in `H`.
Prove (Abramovich–Temkin–Włodarczyk, §8.1; Quek, Lemma 1.3 and §7.5, there for `𝒴 = H × 𝔸¹`):

- `inv_{(X,𝒴)}(p) = (1, inv_{(X,H)}(p))` for `p ∈ |X|`: `x₀ ∈ I_{X⊂𝒴}` has order one, so `ord_p(I_{X⊂𝒴}) = 1`, `x₀` is a
  maximal contact element, `C(I_{X⊂𝒴}, 1) = I_{X⊂𝒴}` and `I[2] = I_{X⊂H}`;
- étale locally `J(X, 𝒴) = (x₀, x₁^{a₁}, …, x_k^{a_k})` where `J(X, H) = (x̄₁^{a₁}, …, x̄_k^{a_k})` and the `x_i` lift the
  `x̄_i`; the weights of `J̄(X, 𝒴)` are `(ℓ_H, w₁, …, w_k)` with `ℓ_H = a₁w₁` and `w₁, …, w_k` the weights of `J̄(X, H)`,
  which have greatest common divisor `1`;
- hence the strict transform `H₁` of `H` under `F₁(X, 𝒴)` is `Bl_{J̄(X,H)}H` (2.4, the hypersurface of `x₁`, with
  `c′ = 1`), `X₁ ⊆ H₁` is the strict transform of `X` under `F₁(X, H)`, `X₁` misses the chart where the coordinate of
  `x₀` is invertible, and `H₁ ⊂ 𝒴₁` is again a smooth hypersurface near `X₁`;
- so `F(X, 𝒴)` and `F(X, H)` have the same length and the same strict transforms `X_i` with the same centres on them;
  in particular for `𝒴 = H × 𝔸¹` and `H = H × {0}`.

*Needs:* 6.1, 6.2; 3.1; 2.4; WeightedBlowUps §6.3.

**Checks.**
- The cusp in the plane `x₀ = 0` of `𝔸³`: `inv = (1, 2, 3)` at the origin with centre `(x₀, y², x³)`, weights `(6, 3, 2)`;
  the strict transform of the plane is the blow-up of `(y^{1/3}, x^{1/2})`, as `gcd(3, 2) = 1`.

### 6.4 Non-embedded resolution

For a DM pair `(X, 𝒴)` as in 6.2, the strict transform `X₁` is the weighted blow-up of `X` along the Rees algebra
`R(X ⊂ 𝒴) = R_{J̄(X,𝒴)}·𝒪_X`, the image on `X` of the Rees algebra of the reduced centre (WeightedBlowUps §§3.1, 3.5,
4.4; Abramovich–Temkin–Włodarczyk, Remark 1.3.1). Let `X` be a reduced pure-dimensional Deligne–Mumford stack of
finite type over `k` (dimension: VirtualFundamentalClass §0.2). Prove (Abramovich–Temkin–Włodarczyk, Theorem 8.1.1
and §8.1; Kollár, Seattle lecture, Proposition 37, Lemmas 39 and 41):

- *independence of the embedding:* for a nonempty reduced pure-dimensional affine scheme `X` of finite type over
  `k` and two closed embeddings `X ⊆ 𝔸^m_k`, `X ⊆ 𝔸^{m′}_k` in which `X` is nowhere dense, as 6.1–6.2 require
  (composing an embedding with `𝔸^m ⊂ 𝔸^{m+1}` gives one), so that `X` is generically reduced and of constant
  codimension in each, the sequences of Rees algebras `R(X_i ⊂ 𝒴_i)` on the strict transforms `X_i`, and the `X_i`,
  agree. Route: the two embeddings into `𝔸^{m+m′}` through the coordinate subspaces are equivalent under an
  automorphism of `𝔸^{m+m′}` (Kollár, Lemma 39); the inclusion `𝔸^m ⊂ 𝔸^{m+m′}` is a chain of smooth
  hypersurfaces (6.3); and `F` commutes with isomorphisms (6.2);
- *smooth morphisms:* for a smooth `X′ → X` of nonempty reduced pure-dimensional affine schemes of finite type over
  `k` the sequences correspond after removing empty steps. Route: near each point of `X′`, an embedding `X ⊆ 𝔸^m`
  lifts to a smooth morphism `A′ → 𝔸^m` from a smooth hypersurface `A′` of an open subset of `𝔸^{m+d+1}`, `d` the
  relative dimension, whose pullback of `X` is an open neighbourhood of the point in `X′` (Kollár, Lemma 41); 6.2
  for `A′ → 𝔸^m` compares the two sequences, and 6.3 with 6.2 for open immersions passes from `A′` to an embedding
  of a smaller neighbourhood in an affine space (a principal open `D(g)` of `𝔸^N` is the smooth hypersurface
  `{gt = 1}` of `𝔸^{N+1}`);
- *gluing:* for nonempty `X` as above (`F_ner(∅) = ∅`), take one affine scheme `U` with an étale surjection
  `U → X` (a finite disjoint union of affine schemes, `X` being quasi-compact), embedded in one affine space as a
  nowhere dense closed subscheme: `U` is reduced and pure of the dimension of `X`, so it has constant codimension
  and 6.2 applies to it, and the sequence of each affine piece of `U` is that of `U` with the empty steps removed
  (the smooth-morphisms item). Pieces embedded in affine spaces of different dimensions would not form one pair of
  constant codimension (Checks). The fibre square `U ×_X U` is an algebraic space, not in general an affine
  scheme; it is compared through the affine schemes `V` étale over it whose two composites `V → U` are surjective,
  which cover it (adjoin to any affine scheme étale over `U ×_X U` finitely many whose images cover `U` under both
  projections, `U` being quasi-compact): the smooth-morphisms item for these étale surjections gives both
  pullbacks of the sequence of `U`, which has no empty step, as the sequence of `V` (Kollár, Proposition 37). So
  the Rees algebras of the sequence of `U` descend step by step to Rees algebras `R_i` on `X_i` (WeightedBlowUps
  §3.5), `X` carries a finite sequence of weighted blow-ups `X_{i+1} = Bl_{R_i}X_i` (WeightedBlowUps §4.7), and
  `F_ner(X) = X_n`;
- `F_ner(X)` is smooth over `k`, and `F_ner(X) → X` is proper, birational, generically representable (it is an
  isomorphism over the smooth locus of `X`, which is dense, `X` being reduced) (gap ssf-birational-stack-morphisms),
  and `F_ner(X′) = F_ner(X) ×_X X′` for every smooth `X′ → X` from a pure-dimensional Deligne–Mumford stack `X′` of
  finite type over `k` (reduced, as `X` is), for instance one of constant relative dimension over `X`.

*Needs:* 6.2, 6.3; WeightedBlowUps §§3.1, 3.5, 4.4, 4.7; VirtualFundamentalClass §0.2; SchemeAndStackFoundations
§§1.19, 1.20; gap ssf-birational-stack-morphisms.

**Checks.**
- The cusp embedded in `𝔸²` and in `𝔸³` gives the same `X₁` (6.3, Checks).
- Pure dimension is needed for the embedded hypotheses: the plane and cuspidal curve of 6.2, Checks, are reduced but
  not pure-dimensional, and the embedded process stops before resolving the curve; applying `F_ner` to the disjoint
  union of the irreducible components resolves each (Abramovich–Temkin–Włodarczyk, Remark 8.1.2).
- A smooth morphism to a pure-dimensional stack need not have a pure-dimensional source: `Spec k ⊔ 𝔸¹ → Spec k` is
  smooth, of relative dimensions `0` and `1`, and its source is not in the domain of `F_ner`.
- One affine space for the whole atlas: for cusps `C₁ ⊂ 𝔸²` and `C₂` in the plane `x₀ = 0` of `𝔸³`, the pair
  `(C₁ ⊔ C₂, 𝔸² ⊔ 𝔸³)` is not of constant codimension; its maximal invariant `(2, 3)` is at the origin of `C₁`,
  above `(1, 2, 3)` at that of `C₂`; after that step the maximum `(1) > (1, 2, 3)` is attained on all of the strict
  transform of `C₁`, a component, and the sequence stops with `C₂` singular. With both in `𝔸³`, in the planes
  `x₀ = 0` and `x₀ = 1`, both singular points have `(1, 2, 3)` and one step resolves both.

### 6.5 Stabilisers and coarse spaces

Call an algebraic space `M` of finite type over `k` (SchemeAndStackFoundations §§1.3–1.8) an *abelian quotient
singularity* at a point `m ∈ |M|` (§1.7) when there are a scheme `M′`, a point `m′` of `M′` over `m` and étale
morphisms `M′ → M` and `M′ → V/G` (§1.8), where `V/G` is the coarse space of `[V/G]` (§1.23,
`finite_quotient_coarse`) for a smooth affine `k`-scheme `V` with an action of a finite abelian group `G`; `M` *has
abelian quotient singularities* when this holds at every point. For a scheme `M` the étale morphism `M′ → M` is an
étale neighbourhood of schemes. Prove
(Abramovich–Temkin–Włodarczyk, §8.2, given there with a sketch, and Remark 1.2.4):

- for a reduced centre `J̄` on a Deligne–Mumford stack `𝒴` smooth and of finite type over `k`, `c ≥ 1`, and a point `y′`
  of `Bl_{J̄^{1/c}}𝒴` over `y ∈ |𝒴|`, the automorphism group `G_{y′}` (StackPointsAndResidualGerbes §1.3) embeds in
  `G_y × 𝔾_m`. Route: by WeightedBlowUps §1.5 an object of the blow-up is a triple `(x, L, φ)`, and an automorphism of it
  is an automorphism of `x` with a compatible automorphism of the invertible sheaf `L`; the map to `G_y × 𝔾_m` is a
  homomorphism, injective because the forgetful map is faithful;
- if `𝒴 = Y` is a scheme, the stacks `𝒴_i` of `P(Y, I)` (5.3) and of `F(X, Y)` (6.2) have finite stabilisers embedded in
  `𝔾_m^i`, hence diagonalizable and abelian, and so do their closed substacks `X_i` (a closed immersion induces
  isomorphisms of automorphism groups, StackPointsAndResidualGerbes §§0.2, 1.3);
- if `𝒴 = Y` is a scheme, `𝒴_n` has finite inertia: as `Y` has trivial inertia, the inertia of `𝒴_n` is the
  relative inertia of the proper morphism `𝒴_n → Y` (WeightedBlowUps §4.7), a base change of its proper diagonal,
  hence proper and, `𝒴_n` being Deligne–Mumford, quasi-finite, so finite (SchemeAndStackFoundations §1.20). So `𝒴_n`
  has a coarse moduli space `𝒴_n → M`, an algebraic space over `Y` (§1.23, `keel_mori`), and `M` has abelian
  quotient singularities; so has the coarse space of `X_n` when `X` is generically reduced of constant codimension
  (gap ssf-dm-local-structure). Route: formation of the coarse space commutes with flat base change (`keel_mori`),
  so over an affine open `Y° ⊆ Y` the coarse space of `𝒴_n ×_Y Y°` is `M ×_Y Y°`; there `𝒴_n ×_Y Y°` is separated,
  being proper over `Y°`, and the local structure of the gap writes it étale locally on `M ×_Y Y°` as `[V/G_x]`
  with `V` smooth affine and `G_x` a finite subgroup of a torus (second item), and the coarse space `V/G_x` of the
  chart is the required scheme `M′`, étale over `M`; the same holds for `X_n`, smooth (6.2) and closed in `𝒴_n`. For one step
  the coarse space is the classical weighted blow-up, a scheme (WeightedBlowUps §6.3).

*Needs:* 5.3, 6.2; WeightedBlowUps §§1.5, 4.7, 6.1, 6.3; StackPointsAndResidualGerbes §§0.2, 1.3;
SchemeAndStackFoundations §§1.3–1.8, 1.20, 1.23; gap ssf-dm-local-structure.

**Checks.**
- The weighted blow-up of `𝔸²` with weights `(1, 2)` has one point with stabiliser `μ₂`, and its coarse space one `A₁`
  point, `k[u, v]^{μ₂} = k[u², uv, v²]` (WeightedBlowUps §6.3, Checks); with weights `(3, 2)` the two chart origins have
  stabilisers `μ₃`, acting with weights `(−1, 2)`, and `μ₂`, acting by `−1`, and the coarse space has a point of type `1/3(1, 1)`
  and an `A₁` point.
- The cusp `y² = x³` is not an abelian quotient singularity: quotients of normal schemes are normal, and the cusp
  is not.
- The scheme hypothesis is needed: for `𝒴 = [𝔸²/S₃]`, with `S₃` acting through its two-dimensional reflection
  representation, and `I` the ideal of the orbit of a point other than the origin, every centre avoids the origin,
  whose stabiliser `S₃` survives in `𝒴_n` and is not abelian.
- A non-separated ambient scheme: for `Y` the plane with a doubled origin and `I = (y² − x³)`, which has a cusp at
  both origins, `𝒴₁` is proper over `Y` and not separated, so the local structure applies only over each of the two
  affine planes, where `𝒴₁` is the weighted blow-up with weights `(3, 2)` above; the coarse space of `𝒴₁` is two copies
  of its coarse space glued along `𝔸² ∖ {0}`, not separated, with two points of type `1/3(1, 1)` and two `A₁` points.

### Examples

- The cusp, the node, `V(x²)` and the plane with a cuspidal curve in the Checks above; the curves
  `x⁵ + x³y³ + y^k` of Abramovich–Temkin–Włodarczyk, §7, are resolved by one weighted blow-up for `k = 7, 8` and by two
  for `k ≥ 9`.

### Dependencies

Layers 0 and 2–5; WeightedBlowUps §§1.5, 3.1, 3.5, 4.1, 4.4, 4.7, 6.1, 6.3; SchemeAndStackFoundations §§1.3–1.8, 1.19, 1.20,
1.23; StackPointsAndResidualGerbes §§0.1, 0.2, 0.4, 1.3; VirtualFundamentalClass §0.2; gaps wbu-stack-strict-transform,
ssf-birational-stack-morphisms, ssf-dm-local-structure. Within the layer 6.1 → 6.2 → 6.3 → 6.4, with 6.5 after 6.2.

## Downstream consumers

- A logarithmic roadmap on weighted toroidal resolution (Quek; Abramovich–Quek), after toroidal embeddings and the
  logarithmic part of WeightedBlowUps: it reuses the coefficient algebras (1.4), the admissibility calculus (2.2) and
  the drop argument (5.1), and compares its invariant, for the trivial logarithmic structure, with that of 3.1.
- A roadmap on McQuillan's resolution of excellent Deligne–Mumford champs and on weighted resolution of quasi-excellent
  schemes (Temkin, §7.2.2), comparing its centres and invariants with Layers 3–4.
- A proposed WeightedBlowUpsPartII, the Part II on destackification that WeightedBlowUps places outside its own scope:
  coarse resolution (Abramovich–Temkin–Włodarczyk, Theorem 8.1.3) destackifies the output of 6.2, whose
  stabilisers 6.5 describes.
- Roadmaps that need resolution or principalization compatible with all smooth morphisms, hence with étale-local
  constructions and Deligne–Mumford stacks, and computations of invariants of singularities through the canonical
  centre and its monomial valuation. Principalization with normal crossings, which weak factorization asks for, is
  ResolutionOfSingularitiesCharacteristicZero §5.1, not this roadmap (5.3, Checks).

## Scope and ownership

This roadmap owns, over a field of characteristic zero: the invariant order and the value sets `Γ_n`; regular
parameters, derivations and completions at arbitrary points of a smooth `k`-scheme, as used here; the coefficient
algebras `G(I, a)` and coefficient ideals `C(I, a)`, their homogeneity and formal decomposition; the monomial test,
the admissibility calculus, admissibility through the weighted blow-up, weak transforms and the transform of
derivatives; the invariant and centre of an ideal at a point, their independence, semicontinuity and unique
admissibility; the maximal admissible centre on smooth schemes and Deligne–Mumford stacks; the drop of the invariant
and principalization by weighted blow-ups; embedded resolution of DM pairs, the re-embedding principle, non-embedded
resolution of reduced pure-dimensional Deligne–Mumford stacks of finite type; the stabilisers of the output and the
notion of an abelian quotient singularity.

Stated elsewhere and used above:

- The order of an ideal at a point, the derivative ideal and its iterates on polynomial rings and smooth schemes, the
  tangent ideal and the homogenization of marked ideals: ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2,
  1.10, 2.15, 4.1, including `I ⊆ D(I)`, `D(0) = 0`, `D(𝒪) = 𝒪` and, on `𝔸ⁿ_k`, an element of order one in
  `D^{d−1}(I)` at a point where `I` has order `d`. 1.2 keeps the sharper form, the drop of the order by exactly one
  under each `D` at every point of a smooth `k`-scheme. Its coefficient ideal of the worked examples is smaller
  than `C(I, a)` and is used here only for comparison (1.4).
- Rees algebras of filtrations on schemes and stacks, weighted blow-ups along them with their exceptional divisors,
  base change and strict transforms, valuative `ℚ`-ideals, `I_γ`, preimages, idealistic exponents, weighted regular
  parameters and their monomial ideals with the Rees algebra `I_{x,w} = R_{J̄}` of a reduced centre (whose
  pieces 2.1 reads at every rational exponent), the model and charts of weighted blow-ups, root stacks along the exceptional
  divisor, coarse spaces of one weighted blow-up, centres, reduced centres, the unit centre, admissibility as a
  definition, preimages of centres, centres on Deligne–Mumford stacks and their blow-ups: WeightedBlowUps §§1.5, 3.1,
  3.5, 4.1, 4.4, 4.7, 5.1–5.4, 6.1–6.3, 6.5.
- Algebraic spaces, their points and étale morphisms, algebraic and Deligne–Mumford stacks, `Stacks.points`, inertia,
  smooth and finite-type morphisms, presentations, root stacks, quasi-coherent modules on stacks, coarse moduli spaces
  and the Keel–Mori theorem: SchemeAndStackFoundations §§1.3–1.8, 1.19–1.23. Reduced and regular stacks,
  monomorphisms, closed substacks and their ideals, reduced induced substacks and automorphism groups of points:
  StackPointsAndResidualGerbes §§0.1–0.5, 1.3. Dimension and pure dimension of stacks: VirtualFundamentalClass §0.2.
- Regular local rings, Kähler differentials, derivations, power series and their partial derivatives,
  semicontinuity and well-founded sets are Mathlib's; smooth schemes have regular local rings, étale coordinates,
  coefficient fields and the Cohen surjection, completions of Noetherian local rings are faithfully flat, the
  quotient of a regular local ring by an element outside the square of the maximal ideal is regular, and a regular
  quotient is cut out by part of a regular system of parameters, in Tau Ceti (Exact supplier contracts, below).

Not in this roadmap, named by locator only:

- Coarse resolution through relative destackification (Abramovich–Temkin–Włodarczyk, Theorem 8.1.3, whose proof
  applies Bergh–Rydh, Theorem (7.1), a preprint) and the destackification of the output for a pair of schemes
  (Abramovich–Temkin–Włodarczyk, §1.6; Bergh 2017, Theorem 1.2, needs a standard pair, and `X_n ⊂ Y_n` is not a smooth
  morphism): a proposed WeightedBlowUpsPartII.
- The logarithmic theory (Quek, §§3–7, Theorems 1.1, 1.2, 1.4, 1.5, 7.1, 7.2; Abramovich–Quek, Theorems A–D), after
  toroidal embeddings; McQuillan's excellent champs; Włodarczyk's cobordant resolution and the preprints of
  Abramovich–Belotto da Silva–(Quek–)Temkin–Włodarczyk; Włodarczyk's Rees-algebra chapter.
- The classical algorithm, normal crossings principalization and quasi-excellent schemes
  (ResolutionOfSingularitiesCharacteristicZero); weak factorization; foliations; positive and mixed characteristic
  (4.1, Checks); computational implementations.
- Smooth Artin stacks: every statement is for Deligne–Mumford stacks, whose proofs pass to étale covers by schemes;
  the converse of Abramovich–Temkin–Włodarczyk, Lemma 2.4.4 (Remark 2.4.5) is not asserted.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Etale`, `AlgebraicGeometry.Scheme.IdealSheafData`: smooth and étale
  morphisms and ideal sheaves of schemes.
- `IsRegularLocalRing`, `KaehlerDifferential`, `Derivation`, `Algebra.FormallySmooth`, `MvPowerSeries`,
  `MvPowerSeries.pderiv`, `Ideal.iInf_pow_eq_bot_of_isLocalRing` (Krull's intersection theorem for a proper ideal of a
  Noetherian local ring).
- `UpperSemicontinuous` and `upperSemicontinuous_iff_isClosed_preimage` (for a function to a linear order, upper
  semicontinuity is closedness of every `f⁻¹(Ici y)`); `Set.IsWF`; `Nat.factorial`.
- For `Suggested.lean`: the lexicographic linear order on `List (WithTop ℚ)` and `LinearOrder.lift'`, which give the
  invariant order (0.1); `IsLocalRing.CotangentSpace`, `IsLocalRing.toCotangentSpace` and `IsLocalRing.ResidueField`,
  for presentations of centres (2.1); `AlgebraicGeometry.Scheme.IdealSheafData.ideal` (the ideals of an ideal sheaf
  on the affine opens), the germ maps of the structure presheaf and `AlgebraicGeometry.Scheme.Hom.stalkMap`, for
  stalks of ideals (3.4).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`: the stalks of a scheme smooth over a regular base,
  a field for instance, are regular local rings.
- `AlgebraicGeometry.Smooth.exists_etale_affineSpace`: étale coordinates near every point of a smooth morphism.
- `TauCeti.formallySmooth_of_perfectField`: field extensions of a perfect field are formally smooth.
- `TauCeti.residueFieldSection`, `TauCeti.eq_residueFieldSection` and
  `MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete`: the coefficient field of a complete local ring whose
  residue field is formally smooth over the base, the only one when the residue field is moreover formally
  unramified over the base, and, for a prescribed ring map
  `s` onto the residue classes of an `I`-adically complete ring and a finite family generating `I`, a surjection from
  the power series ring that is `s` on constants and sends the variables to that family.
- `AdicCompletion.faithfullyFlat_of_isLocalRing`: the completion of a Noetherian local ring is faithfully flat.
- `TauCeti.IsRegularLocalRing.quotient_span_singleton` and `TauCeti.IsRegularLocalRing.quotient_span_singleton_iff`:
  for `x` in the maximal ideal `𝔪` of a regular local ring, `R/(x)` is regular when `x ∉ 𝔪²`, and for `x ≠ 0` only
  then; `Ideal.exists_regularSystem_of_quotient`: an ideal of a regular local ring with regular quotient is
  generated by an initial segment of a regular system of parameters. For 1.1 and 3.5.
- `TauCeti.exists_coordinates`: coordinate systems at local rings with formally étale residue field, which the
  general points of 1.1 do not have (1.1, Checks).

### From TauCetiRoadmap.WeightedBlowUps

§1.5 (the stack-theoretic `Proj` over a stack by its functor of points `(x, L, φ)`), for 6.5; §3.1 (Rees algebras of
filtrations, images under morphisms), for 1.4 and 6.4; §3.5 (Rees algebras on algebraic stacks), for 6.4; §4.1 (weighted
blow-ups, exceptional divisor, the zero Rees algebra), for 2.3, 6.1; §4.4 (properness, base change, strict transforms
over a scheme), for 2.3, 5.2, 6.1, 6.4; §4.7 (over an algebraic stack), for 5.1–5.3, 6.4; §5.1 (valuative `ℚ`-ideals and
`I_γ`), §5.2 (preimages), §5.3 (Rees algebras and idealistic exponents: an integrally closed Rees
algebra determines its idealistic exponent), for 2.1; §5.4 (smooth pullback of Rees algebras of exponents),
for 5.2; §6.1 (the model, charts, stabilisers, root stacks `B_{cw}`), for 2.3, 2.4, 6.5; §6.2 (weighted
regular parameters, `I_{x,w,m}`, the regular smooth atlas `W`, the monomial valuation), for 2.1, 2.3, 2.4, 3.1, 5.1; §6.3 (strict transform of `V(x₁)`, coarse spaces), for
2.4, 6.3, 6.5; §6.5 (centres, reduced centres, the unit centre, admissibility, preimages, centres on Deligne–Mumford
stacks and their blow-ups, the last also for the centres on a smooth `k`-scheme that is not quasi-compact),
throughout. Through WeightedBlowUps this roadmap rests on its own gap on graded algebras over
stacks (SchemeAndStackFoundations §1.22).

- What WeightedBlowUps must provide (gap:wbu-stack-strict-transform): for a Rees algebra `I_•` on an algebraic stack `𝒳`
  and a closed substack `𝒵 ⊆ 𝒳`, the strict transform `Bl_{I_•𝒪_𝒵}𝒵` as a closed substack of `Bl_{I_•}𝒳`, whose pullback
  along every smooth `U → 𝒳` from a scheme is the strict transform of §4.4, and its compatibility with flat base
  change. Needed by 6.1 and, through it, 6.2–6.4. It is the stack form of §4.4's third item, obtained from §4.7 and the
  base change of §1.5. Section: §4.7 (weighted blow-ups over an algebraic stack).

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

§1.1 (regular coordinates at closed points), §1.2 (stalk order), §1.10 (order at a prime and its multiplicativity at
regular primes), §2.15 (derivative ideals), §4.1 (iterated derivative ideals on smooth schemes, the tangent ideal, the
étale gluing of the homogenization), the worked examples (the coefficient ideal compared in 1.4), §5.1 (principalization
with normal crossings, for the comparison of 5.3, Checks).

### From TauCetiRoadmap.SchemeAndStackFoundations

§§1.3–1.8 (the algebraic-space predicate, points of algebraic spaces, étale morphisms and étale-local properties),
for 6.5; §1.19 (`IsDeligneMumford`, and the diagonal representable by algebraic spaces, so that `U ×_X U` is an
algebraic space for an étale `U → X` from a scheme, for 6.4), §1.20 (`SmoothLocal`, finite type, `Stacks.points` with
`Stacks.points.atlasOpenSurjective`, `IsProperStack`, `stack_presentation`, `inertia`, `relativeInertia`,
`IsSeparatedStack`), §1.21 (`rootStack`), §1.22 (`Stacks.QCoh`), §1.23 (`IsCoarseModuliSpace`, `keel_mori` with the
compatibility of coarse spaces with flat base change, `finite_quotient_coarse`).

- What SchemeAndStackFoundations must provide (gap:ssf-birational-stack-morphisms): dense open substacks of an
  algebraic stack, and the notions of a birational morphism (an isomorphism over dense open substacks of source and
  target) and of a generically representable morphism (representable by algebraic spaces over a dense open substack
  of the target), with stability under smooth base change. Needed by 6.2 and 6.4. Section: §1.20 (properties of
  morphisms of stacks).
- What SchemeAndStackFoundations must provide (gap:ssf-dm-local-structure): a separated Deligne–Mumford stack of finite
  type over a field of characteristic zero, with finite inertia and coarse space `M` (an algebraic space), is étale
  locally on `M` of the form `[V/G_x]`, with `V` affine and `G_x` the (finite constant) stabiliser of a geometric
  point `x`, the coarse space of the chart being the scheme `V/G_x`, étale over `M`; for a smooth stack `V` is smooth.
  Needed by 6.5, over the affine opens of the ambient scheme, where the stacks of 6.5 are separated. Section: §1.23
  (beside `tame_local_structure`, whose group is linearly reductive but not identified with the stabiliser).

### From TauCetiRoadmap.StackPointsAndResidualGerbes

§0.1 (smooth-local properties of stacks: reduced, regular), §0.2 (monomorphisms and automorphism groups), §0.3 (open
and closed substacks), §0.4 (closed substacks and quasi-coherent ideals, the pullback ideal `ℐ·𝒪_𝒴`), §0.5 (reduced
induced substacks), §1.3 (the automorphism group algebraic space of a point).

### From TauCetiRoadmap.VirtualFundamentalClass

§0.2 (dimension and pure dimension of algebraic stacks locally of finite type over a field, by a smooth atlas), for 4.2,
6.2 and 6.4.

## References

- D. Abramovich, M. Temkin, J. Włodarczyk, « Functorial embedded resolution via weighted blowings up », *Algebra Number
  Theory* 18 (2024), no. 8, 1557–1587, doi:10.2140/ant.2024.18.1557 (journal numbering; the arXiv numbering differs).
- M. H. Quek, « Logarithmic resolution via weighted toroidal blow-ups », *Algebraic Geometry* 9 (2022), no. 3, 311–363,
  doi:10.14231/AG-2022-010 (published numbering; arXiv:2005.05939 writes the same numbers in parentheses).
- J. Kollár, « Resolution of singularities – Seattle lecture », arXiv:math/0508332v3 (cited in its own numbering;
  Abramovich–Temkin–Włodarczyk cite the book *Lectures on resolution of singularities*, Ann. of Math. Stud. 166,
  Theorem 3.67, Theorem 3.92 and Proposition 3.99, for the statements that are Theorem 76, Theorem 92 and
  Proposition 99 of the lecture).
- J. Włodarczyk, « Simple Hironaka resolution in characteristic zero », *J. Amer. Math. Soc.* 18 (2005), 779–822,
  doi:10.1090/S0894-0347-05-00493-5 (cited in the numbering of arXiv:math/0401401v1).
- D. Abramovich, M. Temkin, J. Włodarczyk, « Principalization of ideals on toroidal orbifolds », *J. Eur. Math. Soc.*
  22 (2020), 3805–3866 (cited in the numbering of arXiv:1709.03185v1).
- M. Temkin, « Relative and logarithmic resolution of singularities », in *New techniques in resolution of
  singularities*, Oberwolfach Seminars 50, Birkhäuser (2023), 139–218 (cited in the numbering of arXiv:2303.00407v1).
- D. Bergh, « Functorial destackification of tame stacks with abelian stabilisers », *Compos. Math.* 153 (2017),
  1257–1315; arXiv:1409.5713.
- D. Bergh, D. Rydh, « Functorial destackification and weak factorization of orbifolds », arXiv:1905.00872.
- D. Abramovich, M. H. Quek, « Logarithmic resolution via multi-weighted blow-ups », *Épijournal Géom. Algébrique* 8
  (2024), Article 15; arXiv:2112.06361.
- M. McQuillan, « Very functorial, very fast, and very easy resolution of singularities », *Geom. Funct. Anal.* 30
  (2020), 858–909, doi:10.1007/s00039-020-00523-x.
- J. Włodarczyk, « Functorial resolution by torus actions », arXiv:2203.03090; « Weighted resolution of singularities. A
  Rees algebra approach », in *New techniques in resolution of singularities*, Oberwolfach Seminars 50 (2023), 219–317.
- D. Abramovich, A. Belotto da Silva, M. H. Quek, M. Temkin, J. Włodarczyk, « Logarithmic resolution of singularities in
  characteristic 0 using weighted blow-ups », arXiv:2503.13341; D. Abramovich, A. Belotto da Silva, M. Temkin,
  J. Włodarczyk, « Principalization on logarithmically foliated orbifolds », arXiv:2503.00926.
- The Stacks project authors, *The Stacks project*, https://stacks.math.columbia.edu, Tag 06A6 (Commutative Algebra:
  the conormal sequence of a surjection onto a formally smooth algebra is split exact).
