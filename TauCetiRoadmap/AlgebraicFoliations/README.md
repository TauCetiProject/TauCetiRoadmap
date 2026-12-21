# Roadmap: algebraic foliations

**Summary.** A foliation on an integral scheme `X` locally of finite type over a field `k` is a
coherent subsheaf `F` of the tangent sheaf `T_X`, the dual of the sheaf of differentials `Ω_{X/k}`,
that is saturated (the quotient `T_X/F` is torsion free) and closed under the bracket of vector
fields. Foliations by curves on smooth surfaces are the algebraic form of the differential equations
`A dy = B dx`, and foliations in general are the objects of the minimal model programme for foliated
varieties. This roadmap builds their algebraic and formal theory over an arbitrary ground field,
together with the commutative algebra of derivations and of higher (Hasse–Schmidt) derivations on
which it rests. Characteristic zero is a hypothesis exactly of the statements that use it.

Four results carry the roadmap. First, if `A` is a Noetherian ring and `I` an ideal stable under
every component of a higher derivation of `A`, then every associated prime of `I`, embedded ones
included, is stable, and `I` is the intersection of a minimal primary decomposition by stable
primary ideals; this holds in every characteristic. Second, if `A` is a domain containing `ℚ` with
fraction field `K` and `D` a derivation of `K` with `D(A) ⊆ A`, then `D` maps the elements of `K`
almost integral over `A` to elements almost integral over `A`; for Noetherian `A` it preserves the
integral closure, and for higher derivations the same holds in every characteristic. Third, if `k`
is a perfect field and `D` a `k`-derivation of a complete Noetherian local `k`-algebra with residue
field `k` that preserves the maximal ideal `m`, then `D` is uniquely the sum of two commuting
derivations preserving `m`, one semisimple and one nilpotent on every `O/mʲ`; on a formal power
series ring, when the eigenvalues of the linear part of `D` lie in `k`, formal coordinates make the
semisimple part diagonal and the nilpotent part a convergent sum of resonant monomial vector fields
(the Poincaré–Dulac form). Fourth, `F ↦ F_η` is a bijection from the foliations on `X` to the
`K`-subspaces of `Der_k(K)` closed under the bracket, where `K` is the function field of `X`; in
characteristic zero the foliations of codimension `q` correspond to the `q`-dimensional subspaces of
`Ω_{K/k}` with a basis `ω_1, …, ω_q` such that `dω_i ∧ ω_1 ∧ ⋯ ∧ ω_q = 0` for every `i`.

The roadmap stands on Mathlib's derivations and Lie–Rinehart subalgebras and on Tau Ceti's sheaf of
relative differentials of a scheme. JetSchemesAndArcSpaces supplies the higher derivations;
NashBlowups the Lie derivative on differentials and the smoothness criterion in characteristic zero;
DiophantineApproximationAndTranscendence the differentials of a function field and their de Rham
calculus; MultiplierIdealsOfPairsAndPointSeparation the pullback of `ℚ`-Cartier divisors and the
discrepancies of pairs, on which those of foliated pairs are built.

The layers below run from algebra to geometry: derivations, ideals stable under higher derivations,
integral closure and Zariski's lemma (Layers 0–3); the formal Jordan decomposition and formal normal
forms (Layers 4–5); saturation of subsheaves (Layer 6); foliations, their birational form, canonical
class, conormal description and pullback (Layers 7–8); invariant subschemes and singular loci
(Layer 9); logarithmic vector fields and forms along a divisor, with Saito's criterion (Layer 10); and
discrepancies and singularity classes of foliated pairs (Layer 11).

## Conventions

- Rings are commutative with `1`. For a ring `R`, an `R`-algebra `A` and an `A`-module `M`,
  `Der_R(A, M)` is Mathlib's `Derivation R A M` and `Der_R(A) = Der_R(A, A)`. A derivation without a
  base ring is a `ℤ`-derivation, as in Brown–Kuan and Seidenberg.
- **Bracket.** `[D, E] = D ∘ E − E ∘ D`, Mathlib's `Derivation.commutator_apply`. Witness: on `k[x]`,
  `[∂_x, x∂_x](x) = ∂_x(x) − x∂_x(1) = 1`, so `[∂_x, x∂_x] = ∂_x`; the opposite convention gives
  `−∂_x`.
- **Higher derivations** are the infinite-order Hasse–Schmidt derivations `A → A` of
  JetSchemesAndArcSpaces §0.2 over a base ring `R` (over `ℤ` unless stated): sequences `δ = (δ_i)_{i≥0}`
  of `R`-linear maps with `δ_0 = id` and `δ_i(ab) = Σ_{j+l=i} δ_j(a) δ_l(b)` (Brown–Kuan,
  Preliminaries, p. 401), equivalently `R`-algebra maps `τ_δ : A → A⟦t⟧`, `a ↦ Σ δ_i(a) tⁱ`, with
  constant coefficient the identity (Brown–Kuan, §I, pp. 401–402). An ideal `I` is **δ-stable** when
  `δ_i(I) ⊆ I` for every `i`. Witness: on `ℚ[x]` the exponential of `d/dx` has
  `τ(x²) = (x + t)² = x² + 2xt + t²`, so its second component sends `x²` to `1`, not to
  `(d/dx)²(x²) = 2`.
- `I⟦t⟧ ⊆ A⟦t⟧` is the ideal of power series with all coefficients in `I`.
- A **complete local ring** is a Noetherian local ring complete for its maximal ideal. For a local
  ring `(O, m)` and a derivation `D` with `D(m) ⊆ m`, the **linear part** of `D` is the endomorphism of
  `m/m²` it induces. Witness: on `k⟦x, y⟧`, `D = y∂_x` has linear part `x̄ ↦ ȳ`, `ȳ ↦ 0`, whose matrix in
  the basis `(x̄, ȳ)` is the transpose of the Jacobian matrix `(∂a_i/∂x_j)(0)` of the coefficients
  `(a_1, a_2) = (y, 0)`; the two have the same eigenvalues and the same nilpotency.
- **Schemes.** `k` is a field and `X` a scheme over `Spec k`. "Integral", "normal" (Tau Ceti's
  `TauCeti.AlgebraicGeometry.IsNormalScheme`) and "locally of finite type over `k`" are stated on each
  target. `η` is the generic point of an integral `X` and `K = k(X)` its function field. A point is a
  scheme point unless called closed. `Ω_X = Ω_{X/k}` is Tau Ceti's
  `AlgebraicGeometry.Scheme.relativeDifferentials`, and `T_X` its dual `SheafOfModules.dual`.
- **Foliations** are those of Druel (Definition 3.1) and McQuillan (§I.1): `0` and `T_X` are
  foliations. Araujo–Druel (Definition 2.1) exclude them; statements quoted from that paper are for
  rank strictly between `0` and `dim X`.
- **Codimension** of a foliation is measured against the rank of `T_X`:
  `codim F = dim_K Der_k(K) − rank F`. Where `K/k` is separable (always in characteristic zero),
  `dim_K Der_k(K) = dim X`. Witness: for `k = 𝔽_p(s)` and `X = Spec k[x]/(x^p − s)`, `dim X = 0`
  while `Der_k(K)` is a line spanned by `d/dx`, so `T_X` is a foliation of codimension `0` and rank
  `1`.
- **Canonical divisor.** For a foliation `F` of rank `r` on a normal integral `X` of finite type over
  `k`, `K_F = −div(θ)` for a nonzero `θ` in the line `∧^r F_η` (§7.5), so that
  `O_X(−K_F) ≅ det F = (∧^r F)^{∨∨}`. Witness: on `ℙ¹_k` with `F = T`, `θ = ∂_x` equals `−u²∂_u` in
  the coordinate `u = 1/x`, so `div(θ) = 2[∞]` and `K_F = −2[∞]`, of degree `−2 = deg K_{ℙ¹}`; the
  opposite sign gives `+2`.
- **Lean form.** In `Suggested.lean` a higher derivation over `ℤ` is given by its ring homomorphism
  `τ : A → A⟦t⟧` together with the hypothesis that the constant coefficient of `τ(a)` is `a`, and
  `IsHigherDerivationStable τ I` says that `I` is `δ`-stable. A target that `Suggested.lean` does not
  state is named in words.

## Layer 0: Derivations of commutative rings

### 0.1 Stabilisers of ideals

For a ring `R`, an `R`-algebra `A` and an ideal `I` of `A`, define the **stabiliser** of `I` as the
set of `D ∈ Der_R(A)` with `D(I) ⊆ I`. Prove that it is a Lie–Rinehart subalgebra of
`Der_R(A)` over `A` (Mathlib `LieRinehartSubalgebra A (Derivation R A A)`): it is an `A`-submodule,
since `(aD)(I) = a·D(I)`, and closed under the bracket. Prove that Tau Ceti's
`TauCeti.derivationEquivDerivationLieAlgebra` carries it onto `TauCeti.stableDerivations R` of `I`
viewed as an `R`-submodule, so membership is `TauCeti.mem_stableDerivations`.

- *Operations.* If `I` and `J` are `D`-stable, so are `I + J`, `I ∩ J`, `IJ`, `Iⁿ` (Tau Ceti
  `TauCeti.mem_stableDerivations_mul`, `TauCeti.mem_stableDerivations_pow`) and the colon `(J : I)`:
  for `y ∈ (J : I)` and `a ∈ I`, `a·D(y) = D(ya) − y·D(a) ∈ J`.
- *Saturation.* For a multiplicative set `S`, the saturation `J^S = {a : sa ∈ J for some s ∈ S}` of a
  `D`-stable `J` is `D`-stable: from `sa ∈ J` follows `s²D(a) = s·D(sa) − (sa)·D(s) ∈ J`.
- *Quotients.* A `D`-stable `I` gives a derivation of `A/I` (Tau Ceti `Derivation.liftQuotient`
  applied to the composite with `A → A/I`).

*Needs:* Mathlib `LieRinehartSubalgebra`, `Derivation.commutator_apply`; Tau Ceti
`TauCeti.stableDerivations`, `TauCeti.mem_stableDerivations`, `TauCeti.derivationEquivDerivationLieAlgebra`,
`TauCeti.mem_stableDerivations_mul`, `TauCeti.mem_stableDerivations_pow`, `Derivation.liftQuotient`.

**Checks.**

- In `k[x, y]` with `D = x∂_x + (x + y)∂_y`: `D(x²) = 2x²` and `D(xy) = 2xy + x²`, so `I = (x², xy)` is
  stable; `D(y) = x + y ∉ (x², y)`, so `(x², y)` is not. The stabiliser of `(x², xy)` contains `D` but
  not `∂_y`, since `∂_y(xy) = x ∉ I`.

### 0.2 Extending derivations

Prove, for a ring `R`:

- *Localisation.* For a multiplicative set `S ⊆ A`, every `D ∈ Der_R(A, M)` with `M` an `S⁻¹A`-module
  extends uniquely to `S⁻¹A`: this is Tau Ceti's `Derivation.extendOfIsLocalization`, unique by
  `IsLocalization.eq_of_leibniz`. Prove that the extension of a bracket is the bracket of the
  extensions, by that uniqueness.
- *Formally étale maps.* If `A → B` is a formally étale map of `R`-algebras, every `D ∈ Der_R(A, M)`
  with `M` a `B`-module extends uniquely to `Der_R(B, M)`, because `B ⊗_A Ω_{A/R} → Ω_{B/R}` is an
  isomorphism (Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`). This covers étale
  algebras, localisations and separable algebraic field extensions.
- *Adic completion.* If `A` is Noetherian and `I` an ideal, every `D ∈ Der_R(A)` extends uniquely to a
  derivation `D̂` of the `I`-adic completion `Â`. Route: `D(I^{n+1}) ⊆ Iⁿ` (Tau Ceti
  `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`) gives compatible maps `A/I^{n+1} → A/Iⁿ`, whose
  limit is `D̂`; every derivation of `Â` is continuous for the `IÂ`-adic topology (Tau Ceti
  `Derivation.continuous_adic`), which on Noetherian `Â` is the limit topology, and `A` is dense.

*Needs:* Mathlib `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `Algebra.FormallyEtale`,
`AdicCompletion`; Tau Ceti `Derivation.extendOfIsLocalization`, `IsLocalization.eq_of_leibniz`,
`Derivation.continuous_adic`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`.

**Checks.**

- `k[x] → k[y]`, `x ↦ y²`, char `k ≠ 2`: an extension of `d/dx` would satisfy `1 = D(y²) = 2y·D(y)`,
  so `D(y) = 1/(2y) ∉ k[y]`. The map is not étale at `y = 0`; over `k[y, y⁻¹]`, which is étale over
  `k[x, x⁻¹]`, the extension exists.
- For `k[x]` and `I = (x)`, `D̂` of `d/dx` is the formal derivative of `k⟦x⟧`.

### 0.3 Derivations of function fields in characteristic zero

Let `k` be a field of characteristic zero and `K/k` finitely generated with transcendence basis
`x_1, …, x_n`. The differentials `dx_i` form a `K`-basis of `Ω_{K/k}`
(DiophantineApproximationAndTranscendence §5.4). Prove: `Der_k(K)` has the dual basis
`∂/∂x_1, …, ∂/∂x_n` with `∂/∂x_i(x_j) = δ_{ij}`, so `dim_K Der_k(K) = trdeg_k K`; a `k`-derivation of
`K` vanishing on every `x_i` is zero (Tau Ceti `Derivation.apply_eq_zero_of_isAlgebraic`); hence the
`∂/∂x_i` pairwise commute, their brackets vanishing on every `x_j`. Elements `y_1, …, y_m` of `K` with
`K`-linearly independent differentials are algebraically independent over `k`: a relation
`P(y) = 0` of least degree gives `Σ ∂P/∂y_i(y)·dy_i = 0` with a coefficient nonzero by minimality.
The dimension count is the one Cano–Roche–Spivakovsky 2014, §0, recall.

*Needs:* DiophantineApproximationAndTranscendence §5.4; Tau Ceti `Derivation.apply_eq_zero_of_isAlgebraic`;
Mathlib `KaehlerDifferential`, `IsTranscendenceBasis`.

**Checks.**

- `K = k(t)` with `x = t²`, `y = t³` and transcendence basis `{x}`: `∂/∂x(y) = 3x²/(2y) = 3t/2`, which
  is `dy/dx = 3t²/(2t)`.
- In characteristic `p`, `{t^p}` is a transcendence basis of `𝔽_p(t)` but `d(t^p) = 0`, so no
  derivation dual to it exists: the characteristic hypothesis is used.

### Examples

The derivation `x∂_x + (x + y)∂_y` of `k[x, y]` stabilises `(x², xy)`, `(x)` and `(x, y)²` but not
`(x², y)`; the formal derivative extends `d/dx` to `k⟦x⟧`; in characteristic zero, on `k(t)` the
derivation `d/dt` is `3t²·∂/∂y` for the transcendence basis `{y = t³}`, since `d/dt(y) = 3t²` (in
characteristic `3`, `d(t³) = 0` and there is no `∂/∂y`, as in the second Check of 0.3).

### Dependencies

Mathlib derivations, Kähler differentials, formally étale algebras, adic completions; Tau Ceti
`Algebra/Lie/Derivation/Basic.lean`, `Algebra/Lie/Derivation/Ideal.lean`, `RingTheory/Derivation/`;
DiophantineApproximationAndTranscendence §5.4.

## Layer 1: Ideals stable under higher derivations

### 1.1 Higher derivations and their twisted automorphism

Use the higher derivations of JetSchemesAndArcSpaces §0.2 (Conventions). An ideal `I` is `δ`-stable,
`IsHigherDerivationStable τ_δ I` in `Suggested.lean`, when every coefficient of `τ_δ(a)` lies in `I`
for every `a ∈ I`. For a higher derivation `δ` of `A`, define its **twist**, the coefficientwise
extension `τ̃_δ : A⟦t⟧ → A⟦t⟧`, `Σ a_j t^j ↦ Σ_j τ_δ(a_j) t^j`. Prove:

- `τ̃_δ` is a ring automorphism fixing `t` and congruent to the identity modulo `t`; the composite
  `τ̃_δ ∘ τ̃_{δ'}` is `τ̃` of the higher derivation with components `Σ_{i+j=n} δ_i ∘ δ'_j`, and the inverse
  is `τ̃` of the higher derivation `δ⁻¹` with `δ⁻¹_n = −Σ_{i=1}^n δ_i ∘ δ⁻¹_{n−i}`; so the higher
  derivations of `A` form a group (Brown–Kuan, §I, pp. 401–402).
- `I` is `δ`-stable iff `τ̃_δ(I⟦t⟧) ⊆ I⟦t⟧` (Brown–Kuan, Lemma 1, there with the extended ideal
  `I·A⟦t⟧`, which is `I⟦t⟧` for finitely generated `I`; here without Noetherian hypothesis, because
  `I⟦t⟧` is defined coefficientwise and the coefficient of `tⁿ` in `τ̃_δ(Σ a_j tʲ)` is the finite sum
  `Σ_{j≤n} δ_{n−j}(a_j)`); then `I` is `δ⁻¹`-stable, by induction on the formula for `δ⁻¹_n`, and
  `τ̃_δ(I⟦t⟧) = I⟦t⟧`.
- Over a `ℚ`-algebra, an ideal is `D`-stable for a derivation `D` iff it is stable under the
  exponential higher derivation `(Dⁱ/i!)` of JetSchemesAndArcSpaces §0.2 (its Checks): the first
  component is `D`, and `Dⁱ/i!` maps `I` into `I` when `D` does.

*Needs:* JetSchemesAndArcSpaces §0.2; Mathlib `PowerSeries`, `PowerSeries.constantCoeff`.

**Checks.**

- The exponential of `d/dx` on `ℚ[x]` has `δ_2(x²) = 1` (Conventions); a definition with components
  `Dⁱ` would give `2` and fail Leibniz at `i = 2`.
- Over `𝔽_p[x]`, the Taylor higher derivation `P ↦ P(x + t)` has `δ_p(x^p) = 1` while `δ_1(x^p) = 0`:
  `(x^p)` is `d/dx`-stable but not stable under this higher derivation.

### 1.2 Operations, radicals and minimal primes

Let `δ` be a higher derivation of a ring `A`. Prove, in every characteristic:

- sums, intersections, products, powers and colons `(J : I)` of `δ`-stable ideals are `δ`-stable, and so
  is the saturation `J^S` of a `δ`-stable `J` for every multiplicative set `S` (Brown–Kuan, Proposition 1,
  for the kernel of `A → A_p`; the induction on the component index is the same);
- if `q` is `δ`-stable and `√q = P` is prime, `P` is `δ`-stable: for `a ∈ P` with `aⁿ ∈ q`,
  `τ_δ(a)ⁿ ∈ P⟦t⟧`, and `(A/P)⟦t⟧` is a domain, so `τ_δ(a) ∈ P⟦t⟧`;
- the radical of a `δ`-stable ideal is `δ`-stable (the same argument with every prime `P ⊇ J`, and
  `⋂ P⟦t⟧ = (⋂ P)⟦t⟧`), and every minimal prime `P` over a `δ`-stable `J` is `δ`-stable, being the
  radical of the stable saturation `J^{A∖P}`.

For a derivation `D` of a Noetherian ring containing `ℚ`, the exponential higher derivation recovers
NashBlowups §4.3 (radical and minimal primes of a `D`-stable ideal); the statements here differ in
allowing higher derivations, any ring and any characteristic.

*Needs:* 1.1; NashBlowups §4.3 for the comparison; Mathlib `Ideal.radical`, `Ideal.minimalPrimes`,
`PowerSeries` over a domain is a domain.

**Checks.**

- Over `𝔽_p[x]`, `(x^p)` is `d/dx`-stable and its minimal prime `(x)` is not (NashBlowups §4.3); the
  ideal `(x^p)` is not stable under the Taylor higher derivation (1.1), so there is no conflict.
- In `ℚ[x]`, `D = x²·d/dx`: `D(x) = x²`, so `(x)` is stable, and `(x)` is the radical of the stable
  `(x³)` (`D(x³) = 3x⁴`).

### 1.3 Primary ideals of power series rings

Prove, for a ring `A`:

- for a prime `P`, `P⟦t⟧` is prime; `J ⊆ J'` iff `J⟦t⟧ ⊆ J'⟦t⟧`; `(⋂ q_i)⟦t⟧ = ⋂ q_i⟦t⟧`;
- if `A` is Noetherian and `q` is `P`-primary, then `q⟦t⟧` is `P⟦t⟧`-primary. Route: in `R = A/q` the
  ideal `N = P/q` is nilpotent and contains every zero divisor; an `f ∈ R⟦t⟧ ∖ N⟦t⟧` is `f' + t^r u` with
  `f' ∈ N[t]` nilpotent and `u` of constant coefficient a non-zero-divisor, hence `u` and `t^r u` are
  non-zero-divisors (compare lowest coefficients), and a non-zero-divisor plus a commuting nilpotent is
  a non-zero-divisor; and `N⟦t⟧` is nilpotent, since `Nᵏ = 0` gives `N⟦t⟧ᵏ ⊆ Nᵏ⟦t⟧ = 0`;
- if `A` is Noetherian and `J = q_1 ∩ ⋯ ∩ q_s` is a minimal primary decomposition, then
  `J⟦t⟧ = ⋂ q_i⟦t⟧` is a minimal primary decomposition, so the associated primes of `A⟦t⟧/J⟦t⟧` are the
  `P⟦t⟧` with `P` associated to `A/J` (Mathlib
  `Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes` in the Noetherian ring
  `A⟦t⟧`).

*Needs:* Mathlib `Ideal.IsPrimary`, `Submodule.IsMinimalPrimaryDecomposition`,
`Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes`, `associatedPrimes`, the
instance `IsNoetherianRing R⟦X⟧`.

**Checks.**

- `A = ℤ`, `q = (4)`: `2 + t` is a non-zero-divisor of `(ℤ/4)⟦t⟧` (it is the nilpotent `2` plus the unit
  multiple `t·1` of `t`), as the route predicts; `(4)⟦t⟧` has radical `(2)⟦t⟧`.

### 1.4 Associated primes and stable primary decompositions

Prove `stable_associatedPrimes_and_primaryDecomposition` (Brown–Kuan, Theorem 1, pp. 402–403): let
`A` be a Noetherian ring, `δ` a higher derivation of `A` and `I` a `δ`-stable ideal. Then every
associated prime of `A/I`, embedded ones included, is `δ`-stable, and `I` is the intersection of a
minimal primary decomposition whose components are all `δ`-stable.

Route. By 1.1, `τ̃_δ` is an automorphism of `A⟦t⟧` with `τ̃_δ(I⟦t⟧) = I⟦t⟧`, so it permutes the
associated primes `P_i⟦t⟧` of `I⟦t⟧` (1.3). If `τ̃_δ(P_i⟦t⟧) = P_j⟦t⟧`, then `τ_δ(P_i) ⊆ P_j⟦t⟧`, so
`P_i ⊆ P_j` by constant coefficients, and the inverse gives `P_j ⊆ P_i`; hence `τ_δ(P_i) ⊆ P_i⟦t⟧`.
For the decomposition, take a minimal primary decomposition `I = ⋂ q_i` and `n` with `P_iⁿ ⊆ q_i`
for all `i`; the ideals `Q_i = (I + P_iⁿ)^{A∖P_i}` are `δ`-stable (1.2), `P_i`-primary (their
localisation at `P_i` contains a power of the maximal ideal) and contained in `q_i`, so
`I = ⋂ Q_i`, minimal because there is one component for each associated prime. For a derivation of a
Noetherian ring containing `ℚ` this is Seidenberg 1967, Theorem 1, recovered through the exponential.

*Needs:* 1.1, 1.2, 1.3; JetSchemesAndArcSpaces §0.2; Mathlib `associatedPrimes`,
`Submodule.associatedPrimes`, `IsLasker`, `Submodule.IsMinimalPrimaryDecomposition`.

**Checks.**

- In `k[x, y]` with `D = x∂_x + (x + y)∂_y` (char `k = 0`, exponential higher derivation), `I = (x², xy)`
  is stable (0.1) with associated primes `(x)` and `(x, y)`, both stable. Both `(x) ∩ (x², y)` and
  `(x) ∩ (x, y)²` are minimal primary decompositions of `I`; the component `(x², y)` of the first is not
  stable (0.1), while `(x)` and `(x, y)²` are: the theorem asserts existence, not stability of every
  decomposition.
- `A = 𝔽_p[x]`, `I = (x^p)`, `δ` the Taylor higher derivation: `I` is not `δ`-stable (1.1), so the
  theorem does not apply; with `δ` replaced by `d/dx` alone the conclusion fails (`(x)` is not stable),
  which is why higher derivations, not single derivations, are the hypothesis in characteristic `p`.

### Examples

In `k[x, y]`, the ideal of the line `x = 0` with an embedded point at the origin, `(x², xy)`, is stable
under `x∂_x + (x + y)∂_y`; both its associated primes are stable and `(x) ∩ (x, y)²` is a stable
decomposition.

### Dependencies

JetSchemesAndArcSpaces §0.2; NashBlowups §4.3; Mathlib primary decomposition and associated primes.

## Layer 2: Derivations and integral closure

### 2.1 Seidenberg's theorem

Prove `derivation_mem_completeIntegralClosure` (Seidenberg 1966, §3, the Theorem): let `A` be a domain
containing `ℚ` with fraction field `K`, `A'` the ring of elements of `K` almost integral over `A`
(Mathlib `completeIntegralClosure A K`, built on `IsAlmostIntegral`), and `D` a derivation of `K` with
`D(A) ⊆ A`. Then `D(A') ⊆ A'`.

Route (Seidenberg's). Let `E = τ` of the exponential higher derivation of `D` (1.1), a ring map
`K → K⟦t⟧` with `E(A) ⊆ A⟦t⟧`. For `α ∈ A'` with `dαⁿ ∈ A` for all `n ≥ 0` (`d ≠ 0`),
`d·E(d)·(E(α) − α)ⁿ ∈ A⟦t⟧` for every `n`, by the binomial expansion (each term is an integer times
`E(dαⁱ)·dα^{n−i}`); its coefficient of `tⁿ` is `d²(Dα)ⁿ`. Hence `d²(Dα)ⁿ ∈ A` for all `n` and
`Dα ∈ A'`.

*Needs:* 1.1; Mathlib `completeIntegralClosure`, `IsAlmostIntegral`, `IsFractionRing`.

### 2.2 Noetherian domains: integral closure and the conductor

Let `A` be a Noetherian domain containing `ℚ`, `K` its fraction field and `Ā` its integral closure, so
`A' = Ā` (Mathlib `completeIntegralClosure_eq_integralClosure`). Prove (Seidenberg 1966, §3, the
corollaries):

- every derivation `D` of `A` extends uniquely to a derivation of `Ā`: extend to `K` (0.2), restrict
  by 2.1; uniqueness because a derivation of `Ā` extends uniquely to `K`;
- the conductor `𝔠 = {c ∈ A : c·Ā ⊆ A}` (Tau Ceti `TauCeti.Algebra.conductor A Ā`) is stable under
  every such `D`: `(Dc)·a = D(ca) − c·D(a)` for `a ∈ Ā`;
- if `Ā` is contained in a finite `A`-module (equivalently `𝔠 ≠ 0`) and `A` has no ideal other than `0`
  and `A` stable under some family of derivations of `A`, then `A = Ā`: the conductor is a nonzero
  stable ideal, so it is `A` and `1·Ā ⊆ A`.

*Needs:* 0.2, 2.1; Mathlib `completeIntegralClosure_eq_integralClosure`, `integralClosure`; Tau Ceti
`TauCeti.Algebra.conductor`, `TauCeti.Algebra.mem_conductor_iff`.

**Checks.**

- Cusp, char `k = 0`: `A = k[t², t³]`, `D = t·d/dt` (`D(t²) = 2t²`, `D(t³) = 3t³`), `Ā = k[t]`,
  `D(t) = t ∈ Ā`; the conductor is `t²k[t] = (t², t³)A` and `D(t²) = 2t²` stays in it.
- Characteristic `p` (Seidenberg 1966, §5): on `A = F[x, y]`, `y^p = x^p + x^{p+1}`, the derivation with
  `D(x) = 0`, `D(y) = 1` preserves `A`; `y/x` is integral (`(y/x)^p = 1 + x`) but `D(y/x) = 1/x` is not,
  since it would be integral over the normal `F[x]`. The hypothesis `ℚ ⊆ A` is used.
- Non-Noetherian `A` (Seidenberg 1966, §4): for a valuation ring `V` of rank two containing `ℚ` and
  `A = V⟦t⟧`, `D = d/dt` maps `A` into itself, and an element integral over `A` has a derivative that
  is not; 2.1 still holds for `A'`, which differs from `Ā` there.

### 2.3 Higher derivations

Prove `higherDerivation_mem_completeIntegralClosure` (Seidenberg 1966, §5): for every domain `A` with
fraction field `K`, of any characteristic, and every higher derivation `δ` of `K` with `δ_i(A) ⊆ A`
for all `i`, `δ_i(A') ⊆ A'` for all `i`. Route: `τ_δ` replaces `E` in 2.1, and the components are treated by
induction on `i`: once `δ_1(α), …, δ_{i−1}(α) ∈ A'`, choose nonzero `d_0, d_1, …, d_{i−1} ∈ A` with
`d_0αⁿ ∈ A` and `d_j(δ_j α)ⁿ ∈ A` (`1 ≤ j < i`) for all `n ≥ 0`, and put `d' = d_0 d_1 ⋯ d_{i−1}`, so that
`d'·m ∈ A` for every monomial `m` in `α, δ_1(α), …, δ_{i−1}(α)`. Expanding the `n`-th power, each term of
`d'·τ_δ(d')·(τ_δ(α) − α − δ_1(α)t − ⋯ − δ_{i−1}(α)t^{i−1})ⁿ` is an integer times `τ_δ(d'αᵃ)` times
`d'·m` for such a monomial `m`, times a power of `t`, so the product is a power series over `A` for every
`n`; its lowest coefficient is `d'²(δ_i α)ⁿ`, coefficient of `t^{in}`.

*Needs:* 2.1, 1.1; JetSchemesAndArcSpaces §0.2.

**Checks.**

- In the characteristic-`p` example of 2.2, `D` is not the first component of any higher derivation of
  `K` preserving `A`, since 2.3 would then give `D(y/x) ∈ A'`.

### Examples

In characteristic zero, for the cusp `k[t², t³]`, every derivation extends to `k[t]` and preserves the
maximal ideal, which is the conductor; so the cusp is not differentiably simple, as the last corollary
of 2.2 requires. In characteristic `2` the derivation of `k(t)` with `D(t) = t⁻²` preserves `k[t², t³]`
(`D(t²) = 0`, `D(t³) = 1`) but neither `k[t]` nor the maximal ideal.

### Dependencies

Layers 0 and 1; Mathlib almost integral and integral closures; Tau Ceti conductor.

## Layer 3: Splitting a complete local ring along a parameter

### 3.1 The splitting theorem

Prove `exists_powerSeries_equiv_of_higherDerivation` (Brown–Kuan, §II, Theorem 6, pp. 412–413): let
`(O, m)` be a local ring, separated and complete for the `m`-adic topology (the route does not use that
`O` is Noetherian), `x ∈ m` and `δ` a higher derivation of `O` with `δ_1(x)` a unit and `δ_i(x) = 0`
for `i ≥ 2`. Then there is a subring `O_1 ⊆ O` such that

- `O_1 ∩ xO = 0` and `O_1 → O/xO` is an isomorphism, so `O_1` is local, separated and complete for its
  maximal ideal `m ∩ O_1`, and a complete local ring when `O` is Noetherian;
- `x` is a non-zero-divisor and analytically independent over `O_1`;
- every `y ∈ O` has a unique expansion `y = Σ a_i xⁱ` with `a_i ∈ O_1` (convergent `m`-adically), that is
  `O_1⟦X⟧ → O`, `X ↦ x`, is an isomorphism.

The Lean statement asks for a subring `O_1` and a ring isomorphism `O_1⟦X⟧ → O` that restricts to the
inclusion on `O_1` and sends `X` to `x`; the three items follow, because such an isomorphism maps
`XⁿO_1⟦X⟧` onto `xⁿO`, and `⋂ xⁿO = 0` makes it the evaluation `Σ a_i Xⁱ ↦ Σ a_i xⁱ`.

Route. Rescaling by `e = δ_1(x)⁻¹` (`δ'_i = eⁱδ_i` is a higher derivation) gives `δ_1(x) = 1`. The map
`τ_x(a) = Σ (−x)ⁱ δ_i(a)` is `τ_δ` followed by the substitution `t ↦ −x`, a ring endomorphism with
`τ_x(x) = 0`, `a − τ_x(a) ∈ xO`, and kernel `xO`; put `O_1 = τ_x(O)`, so `O_1 ∩ xO = 0` (Brown–Kuan's
argument). Analytic independence: `τ_δ(x) = x + t` gives `δ_l(xⁱ) = binom(i, l)x^{i−l}`; applying
`δ_{n+1}` to a relation `Σ_{i>n} a_i xⁱ = 0` with `a_i ∈ O_1` gives `a_{n+1} ∈ xO ∩ O_1 = 0`.
Expansion: write `y − τ_x(y) = x·y_1` with `y_1 ∈ O` and repeat with `y_1`, so that
`y = τ_x(y) + τ_x(y_1)x + ⋯ + τ_x(y_{n−1})x^{n−1} + xⁿy_n` for every `n`; the coefficients are not the
`τ_x(δ_i y)` unless `δ` is iterative (on `k⟦x, y⟧`, char `k ≠ 2`, with `τ_δ(x) = x + t`,
`τ_δ(y) = y + t²`, one finds `O_1 = k⟦y + x²⟧` and `y = (y + x²) − x²`, while `τ_x(δ_2 y) = 1`). `x` is a
non-zero-divisor: if `xⁿz = 0`, applying `δ_n` gives `z ∈ xO` (every term but `δ_n(xⁿ)z = z` has a factor
`x`), say `z = xz'` with `x^{n+1}z' = 0`; by induction `z ∈ ⋂_j xʲO ⊆ ⋂_j mʲ = 0`, by separatedness.

*Needs:* 1.1; JetSchemesAndArcSpaces §0.2; Mathlib `IsAdicComplete`, `IsHausdorff`.

**Checks.**

- `O = k⟦x, y⟧`, char `k = 0`, `δ` the exponential of `∂_y`, parameter `y`:
  `τ_y(a) = Σ (−y)ⁱ∂_yⁱa/i! = a(x, 0)`, so `O_1 = k⟦x⟧` and `O = k⟦x⟧⟦y⟧`.
- Brown–Kuan, §II, Example 2: over a field of characteristic `q`, the completion of the local ring of
  `y^q = x^q + x^{q+1}` at the origin carries a derivation `δ` with `δ(x) = 0`, `δ(y) = 1`, and has no
  subring over which `y` is analytically independent, killed by `δ`, with `O_1⟦y⟧ = O`: writing
  `x = Σ a_i yⁱ` and applying `δ` forces `a_i = 0` unless `q | i`, and then `y^q = x^q + x^{q+1}` makes
  `a_0` a unit lying in the maximal ideal. The single-derivation form of 3.2 fails in characteristic `q`.
- The hypothesis is on the first component: for `O = k⟦y⟧` with char `k = p > 0`, `x = y^p` and the
  Taylor higher derivation `τ(f) = f(y + t)`, `τ(x) = y^p + t^p` gives `δ_p(x) = 1` and `δ_i(x) = 0` for
  `1 ≤ i ≠ p`, yet no subring `O_1` has `O_1⟦X⟧ ≅ O` with `X ↦ x`: such an `O_1` would be isomorphic to
  `O/xO = k[y]/(y^p)`, which is not reduced, while every subring of `k⟦y⟧` is a domain. Brown–Kuan, §II,
  before Example 3, ask this question; the ring of their Example 3, `𝔽_2⟦X, Y⟧/((X + Y)²)`, is no
  witness, since it is `O_1⟦x⟧` for the subring `O_1 = 𝔽_2[u]/(u²)`, `u = x + y`.

### 3.2 Zariski's lemma

Prove `exists_powerSeries_equiv_ker_derivation` (Zariski 1965, Lemma 4; Brown–Kuan, §II,
Corollary 1 of Theorem 6): let `(O, m)` be a local ring containing `ℚ`, separated and complete for the
`m`-adic topology (Noetherian or not, as in 3.1), `D` a derivation of `O` and `x ∈ m` with `D(x)` a
unit. Then `O_1 = ker D` is a subring with `O_1 → O/xO` an isomorphism, `x` analytically independent
over `O_1`, and `O = O_1⟦x⟧`, that is the ring map `O_1⟦X⟧ → O` restricting to the inclusion on `O_1`
and sending `X` to `x` is an isomorphism. Route: `D' = D(x)⁻¹D` has `D'(x) = 1`, the exponential
`(D'ⁱ/i!)` satisfies 3.1, and the `O_1 = τ_x(O)` of 3.1 is `ker D'`: `D'(τ_x(a)) = 0` by
differentiating the series term by term (`D'(mʲ⁺¹) ⊆ mʲ` by Leibniz, so `D'` is continuous; the terms
cancel in pairs), and `D'(a) = 0` gives `τ_x(a) = a`. Since `D(x)` is a unit, `ker D = ker D'`.

*Needs:* 3.1, 1.1.

**Checks.**

- With `O = k⟦x, y⟧`, char `k = 0`, `D = (1 + x)∂_y` and parameter `y`: `ker D = k⟦x⟧` (in
  characteristic `p`, `y^p` also lies in the kernel).

### Examples

On the quadric cone `xz = y²` over a field of characteristic zero, no derivation `D` of the completion
`Ô` at the vertex has `D(x)` a unit for an `x` in its maximal ideal, so 3.2 never applies there: a
splitting `Ô = O_1⟦x⟧` would make the singular locus of `Ô` at least one-dimensional, while the vertex
is an isolated singularity. For the `k`-derivations of the coordinate ring this is also the invariance
of the non-smooth locus (9.3). At a point of the cone off the vertex, `∂_y + (2y/x)∂_z`
(defined where `x ≠ 0`, preserving `xz − y²`) moves the parameter `y − y_0`, and the completion splits.

### Dependencies

Layer 1; JetSchemesAndArcSpaces §0.2.

## Layer 4: Derivations of complete local algebras and the formal Jordan decomposition

### 4.1 Derivations of formal power series rings

Let `k` be a ring and `R = k⟦x_1, …, x_n⟧` (Mathlib `MvPowerSeries (Fin n) k`). Prove that every
`D ∈ Der_k(R)` equals `Σ D(x_i)·∂/∂x_i` with `∂/∂x_i` Mathlib's `MvPowerSeries.pderiv`: the difference
kills `k[x]`, is continuous (Tau Ceti `Derivation.continuous_adic`) and `k[x]` is dense. Hence
`Der_k(R)` is free on the `∂/∂x_i`. For `n = 1` and `k` a field this is FormalLaurentPuiseux §1.6.

Formal coordinates: `y_1, …, y_n ∈ R` with zero constant coefficients are **formal coordinates** when
the substitution `x_i ↦ y_i` is an automorphism, which holds iff the Jacobian matrix at `0` is
invertible (FormalLagrangeInversion §3.2, the formal inverse function theorem; §3.1 for the Jacobian
at `0`). Their dual derivations `∂/∂y_i`, transported from the `∂/∂x_i` along the automorphism, satisfy
`∂/∂y_i(y_j) = δ_{ij}` and form a basis of `Der_k(R)`; the chain rule is Tau Ceti
`MvPowerSeries.pderiv_subst`.

*Needs:* Mathlib `MvPowerSeries.pderiv`, `MvPowerSeries.subst`; Tau Ceti `Derivation.continuous_adic`,
`MvPowerSeries.pderiv_subst`; FormalLagrangeInversion §§3.1–3.2; FormalLaurentPuiseux §1.6.

**Checks.**

- `y_1 = x_1 + x_2`, `y_2 = x_1 + x_2 + x_1²` have singular Jacobian `[[1, 1], [1, 1]]` at `0` and are not
  formal coordinates: `y_2 − y_1 = x_1²` lies in `m²`.

### 4.2 The linear part

For a local ring `(O, m)` and `D ∈ Der(O)` with `D(m) ⊆ m`, prove `D(mʲ) ⊆ mʲ` for all `j` (Leibniz;
Cascini–Spicer 2025, §2.7), so `D` induces endomorphisms `D_j` of `O/mʲ` and its linear part `D̄` on
`m/m²` (Cascini–Spicer 2025, §2.8). For a field `k`, `R = k⟦x⟧` and
`D = Σ a_i ∂/∂x_i` with `a_i ∈ m`, `D̄` sends `x̄_j` to `Σ_i (∂a_j/∂x_i)(0) x̄_i`. Define the
**coefficient Jacobian** `coefficientJacobian D`, the matrix whose `(i, j)` entry is the coefficient of
`x_j` in `D(x_i)`, that is `(∂a_i/∂x_j)(0)`; its transpose is the matrix of `D̄` in the basis
`(x̄_1, …, x̄_n)`, so the two have the same characteristic polynomial and the same nilpotency. An
isomorphism `φ` of local rings conjugates linear parts.

*Needs:* Tau Ceti `TauCeti.mem_stableDerivations_pow`; 4.1.

**Checks.**

- `D = y∂_x` on `k⟦x, y⟧`: `D̄` is `x̄ ↦ ȳ`, `ȳ ↦ 0` (Conventions); `coefficientJacobian D` has the
  single nonzero entry `1` in row `x`, column `y`, since `D(x) = y`, while the matrix of `D̄` has it in
  row `y`, column `x`.
- `D = x∂_x + (2y + x²)∂_y`: `D̄ = diag(1, 2)`; the term `x²` of `D(y)` does not enter the coefficient
  Jacobian.

### 4.3 Jordan–Chevalley parts of derivations

Prove that the Jordan–Chevalley parts of a derivation are derivations: let `k` be a perfect field, `B` a
finite-dimensional commutative `k`-algebra and `D ∈ Der_k(B)`. The semisimple and nilpotent parts `S`,
`N` of `D` as an endomorphism (Mathlib `Module.End.exists_isNilpotent_isSemisimple`, unique by
`Module.End.isNilpotent_isSemisimple_unique`, both polynomials in `D`) are `k`-derivations of `B` (Martinet
1981, §1.1, for the algebras of jets of `ℂ⟦x_1, …, x_n⟧`). Route:
over `k̄`, the generalized eigenspaces satisfy `B_λ·B_μ ⊆ B_{λ+μ}` by the twisted Leibniz rule
`(D − λ − μ)ⁿ(ab) = Σ binom(n, i)(D − λ)ⁱa·(D − μ)^{n−i}b`, and `S` acts by `λ` on `B_λ`, so `S` is a
derivation over `k̄`; the parts commute with base change to `k̄` by uniqueness, and a `k`-linear map
whose base change is a derivation is one. This is the associative counterpart of Tau Ceti's
`LieDerivation.exists_isNilpotent_isSemisimple`, which treats derivations of Lie algebras over an
algebraically closed field.

*Needs:* Mathlib `Module.End.exists_isNilpotent_isSemisimple`, `Module.End.isNilpotent_isSemisimple_unique`,
`Module.End.maxGenEigenspace`, `PerfectField`; Tau Ceti `LieDerivation.exists_isNilpotent_isSemisimple`
for comparison.

**Checks.**

- `B = k[x]/(x³)`, char `k = 0`, `D = x·d/dx`: `D` is semisimple (eigenvalues `0, 1, 2` on `1, x, x²`),
  yet `D²` is not a derivation: `D²(x·x) = 4x²` while `2·D²(x)·x = 2x²`. A polynomial in `D` need not be
  a derivation; the Jordan–Chevalley parts are.
- `B = k[x]/(x³)`, char `k ≠ 2`, `D = (x + x²)·d/dx`: `D(x) = x + x²`, `D(x²) = 2x²`, eigenvalues `0, 1, 2`
  distinct, so `D` is semisimple although it is not of the form `c·x·d/dx`.

### 4.4 The formal Jordan decomposition

Let `k` be a perfect field, `(O, m)` a complete local `k`-algebra with `k → O/m` an isomorphism, and
`D ∈ Der_k(O)` with `D(m) ⊆ m`. Prove `existsUnique_formalJordanDecomposition` (Martinet 1981, §1.1,
for `O = ℂ⟦x⟧`; McQuillan 2008, Reminder I.2.3, for a complete regular local ring with algebraically
closed coefficient field; Cascini–Spicer 2025, §2.7, over `ℂ`): there is exactly one pair
`D_S, D_N ∈ Der_k(O)` with `D_S(m) ⊆ m`, `D_N(m) ⊆ m` (hence both preserve every `mʲ`, 4.2),
`D = D_S + D_N`, `[D_S, D_N] = 0`, and for every `j` the endomorphisms of the finite-dimensional
`k`-vector space `O/mʲ` induced by `D_S` and `D_N` are semisimple and nilpotent. Moreover:

- the induced endomorphisms of `O/mʲ` are the Jordan–Chevalley parts of `D_j` (4.3 on `O/mʲ`, finite
  dimensional over `k`; the parts are compatible with `O/m^{j+1} → O/mʲ` by uniqueness, and their
  limit defines `D_S`, `D_N`);
- *naturality*: for an isomorphism `φ : O → O'` of complete local `k`-algebras,
  `(φDφ⁻¹)_S = φD_Sφ⁻¹`, so the decomposition commutes with automorphisms (Martinet 1981, §1.1);
- every `D`-stable ideal `I` is `D_S`- and `D_N`-stable (Martinet 1981, Remarque 2; Cascini–Spicer 2025,
  §2.7 (3)): the image of `I` in `O/mʲ` is stable under polynomials in `D_j`, and `I = ⋂_j (I + mʲ)`;
- *quotients*: for a proper `D`-stable ideal `I` (so that `O/I` is again a complete local
  `k`-algebra with residue field `k`), the derivation `D̄` of `O/I` satisfies `(D̄)_S = (D_S)‾` and
  `(D̄)_N = (D_N)‾`; in particular the decomposition induced on `O/I` does not depend on the lift `D`
  (Cascini–Spicer 2025, §2.7, over `ℂ`);
- `D_S = 0` iff the linear part `D̄` is nilpotent (Martinet 1981, the remark after the definition of
  normal forms): `D` acts on `mⁱ/m^{i+1}` through the image of `Symⁱ(m/m²)`, where a derivation
  extension of a nilpotent map is nilpotent.

*Needs:* 4.2, 4.3; Mathlib `IsAdicComplete`, `Module.End.IsSemisimple`, `IsNilpotent`, `Submodule.mapQ`,
`Ideal.iInf_pow_eq_bot_of_isLocalRing`.

**Checks.**

- `D = (x + y)∂_x + y∂_y` on `k⟦x, y⟧` is linear with `D_S = x∂_x + y∂_y` and `D_N = y∂_x`; the Euler
  field commutes with every linear field.
- `D = x∂_x + (2y + x²)∂_y`: `D_S = x∂_x + 2y∂_y`, `D_N = x²∂_y` (`[D_S, x²∂_y] = 0` since `2·1 = 2`). The
  linear part `diag(1, 2)` is semisimple but `D` is not: semisimplicity is not read off the linear
  part, nilpotency is.
- `D = x²∂_x` on `k⟦x⟧`: the linear part is `0` and `D` raises degree on every `k[x]/(xʲ)`, so `D = D_N`.

### Examples

For `D = x∂_x + (3y + x²)∂_y` the linear part `diag(1, 3)` has no resonance in degree two in
characteristic zero (in characteristic `3`, `xy∂_x` and `y²∂_y` are resonant, in characteristic `5`,
`y²∂_x`); in every characteristic `D` is semisimple, and `v = y + x²` satisfies `D(v) = 3v`.

### Dependencies

Mathlib Jordan–Chevalley and power series; Tau Ceti `Derivation.continuous_adic`,
`MvPowerSeries.pderiv_subst` and `TauCeti.mem_stableDerivations_pow`; FormalLagrangeInversion
§§3.1–3.2; FormalLaurentPuiseux §1.6.

## Layer 5: Formal normal forms

### 5.1 Diagonalising a semisimple derivation

Prove that a semisimple derivation is diagonal in suitable formal coordinates (Martinet 1981, §1.2,
Proposition 1, over `ℂ`): let `k`
be a perfect field, `R = k⟦x_1, …, x_n⟧` and `D ∈ Der_k(R)` semisimple (`D_N = 0`) with `D(m) ⊆ m` and
the eigenvalues `λ_1, …, λ_n` of its linear part in `k`. Then there are formal coordinates `y` with
`D(y_i) = λ_i y_i`, that is `D = Σ λ_i y_i ∂/∂y_i`. Route: the eigenvalues of `D_j` on `R/mʲ` are sums of
the `λ_i`, so `D_j` is diagonalisable over `k`; the `λ`-eigenspace of `m/m^{j+1}` maps onto that of
`m/mʲ`, so an eigenbasis of `m/m²` lifts compatibly to eigenfunctions `y_i ∈ m`, which are formal
coordinates by 4.1.

*Needs:* 4.1, 4.4; Mathlib `Module.End.IsSemisimple`, `Module.End.eigenspace`.

**Checks.**

- `D = x∂_x + (3y + x²)∂_y`: `y_1 = x`, `y_2 = y + x²`, `D = y_1∂_{y_1} + 3y_2∂_{y_2}`.
- `k = ℝ`, `D = −y∂_x + x∂_y`: semisimple with eigenvalues `±i ∉ ℝ`; no real diagonalising coordinates
  exist, so the eigenvalue hypothesis is used.

### 5.2 Resonant monomial fields and the Poincaré–Dulac form

Let `k` be a perfect field, `λ ∈ kⁿ` and `S = Σ λ_i x_i ∂/∂x_i` on `R = k⟦x_1, …, x_n⟧`. A pair `(P, i)` with
`P ∈ ℕⁿ`, `|P| ≥ 1`, is **resonant** when `⟨P, λ⟩ = λ_i` in `k`; in Martinet's notation `Q = P − e_i`
has `q_i ≥ −1`, `q_j ≥ 0` for `j ≠ i`, `|Q| ≥ 0` and `⟨Q, λ⟩ = 0`. Every derivation `E` with `E(m) ⊆ m`
is uniquely a convergent sum `Σ c_{P,i} x^P ∂/∂x_i` over `|P| ≥ 1` (4.1). Prove (Martinet 1981, §2.1):

- `[S, x^P ∂/∂x_i] = (⟨P, λ⟩ − λ_i)·x^P ∂/∂x_i`;
- a derivation `E = Σ c_{P,i} x^P ∂/∂x_i` with `E(m) ⊆ m` commutes with `S` iff `c_{P,i} = 0` for every
  non-resonant `(P, i)`: the commutant of `S` among such derivations is the closure of the span of the
  resonant monomial fields;
- *Poincaré–Dulac form* (`exists_formalCoordinates_poincareDulac`; Martinet 1981, §1.2, the
  definition of normal form and the remark after it; McQuillan 2008, Reminder I.2.3): let `D ∈ Der_k(R)`
  with `D(m) ⊆ m` whose linear part has its eigenvalues in `k` (the characteristic polynomial of
  `coefficientJacobian D` splits over `k`, 4.2). Then there are formal coordinates `y`, scalars
  `μ_1, …, μ_n ∈ k` and a derivation `N` with nilpotent linear part that, written in `y`, is a
  convergent sum of monomial fields `y^P ∂/∂y_i` resonant for `μ` (`⟨P, μ⟩ = μ_i`), such that
  `D = Σ μ_i y_i ∂/∂y_i + N`. In `Suggested.lean` the coordinates are a `k`-algebra automorphism `φ`
  of `R` with `φ(x_i) = y_i`, and `D` written in them is `φ⁻¹ ∘ D ∘ φ`. Then `Σ μ_i y_i ∂/∂y_i = D_S`
  and `N = D_N` (4.4): the first is semisimple on every `R/mʲ`, the monomials `y^P` being
  eigenvectors, `N` is nilpotent there because its linear part is (4.4, last item), and the two
  commute by the first item, `N` being a convergent sum of fields resonant for `μ`; so the `μ_i` are
  the eigenvalues of the linear part of `D`. Route: 5.1 applied to `D_S`, whose linear part is the
  semisimple part of `D̄`, and the second item applied to `D_N`. `D_S` and `D_N` are intrinsic (4.4),
  and two coordinate systems diagonalising `D_S` with the same eigenvalue order differ by an
  automorphism of `R` commuting with `D_S`, which carries one coordinate expression of `D_N` to the
  other.

*Needs:* 4.1, 4.2, 4.4, 5.1; Mathlib `Matrix.charpoly`, `Polynomial.Splits`, `MvPowerSeries.pderiv`.

**Checks.**

- `λ = (1, 2)`, char `k = 0`: the resonant pairs are `x∂_x`, `y∂_y` and `x²∂_y`, so the commutant of
  `x∂_x + 2y∂_y` is spanned by these three, matching 4.4's example.
- `λ = (1, −1)`, char `k = 0`: the resonant fields are `(xy)^m x∂_x` and `(xy)^m y∂_y`, `m ≥ 0`; the
  commutant is the `k⟦xy⟧`-span of `x∂_x, y∂_y` (Siegel resonances from the first integral `xy`). In
  characteristic `p`, `x^{p+1}∂_x` is also resonant (`p + 1 = 1` in `k`).
- `λ = (1, 1)`: in characteristic zero only the linear fields are resonant; in characteristic `p`, also
  `x^{p+1}∂_x`, because `p + 1 = 1` in `k`.

### Examples

In characteristic zero, the saddle `x∂_x − y∂_y` has the infinite resonant family `(xy)^m x∂_x`; the node
`x∂_x + 2y∂_y` has the single non-linear resonance `x²∂_y`, the Poincaré–Dulac normal forms being
`x∂_x + (2y + c x²)∂_y`.

### Dependencies

Layer 4.

## Layer 6: Saturated subsheaves on integral schemes

### 6.1 Saturation

Let `X` be an integral scheme with generic point `η`, and `E` a quasi-coherent `O_X`-module that is
torsion free (Stacks, Divisors, Definition 31.11.2: every local section with zero image in `E_η` is
zero; equivalently `E(U)` is a torsion-free `O(U)`-module for every affine `U`, Lemma 31.11.3). For a
quasi-coherent submodule `F ⊆ E` define the **saturation** `F^sat ⊆ E` by
`F^sat(U) = {s ∈ E(U) : s_η ∈ F_η}`. Prove:

- `F^sat` is a quasi-coherent submodule containing `F`: on affine `U = Spec A` with `M = E(U)` it is
  `M ∩ F_η` inside `M ⊗ K`, and `(M ∩ W)_f = M_f ∩ W` for a `K`-subspace `W`;
- `E/F^sat` is torsion free (`M/(M ∩ W)` embeds in the `K`-vector space `(M ⊗ K)/W`), and `F^sat` is the
  smallest submodule `G ⊇ F` with `E/G` torsion free;
- `F` is **saturated** (`E/F` torsion free) iff `F = F^sat`; saturation commutes with restriction to
  opens;
- if `X` is locally Noetherian and `E` coherent, `F^sat` is coherent.

*Needs:* Stacks, Divisors, Section 31.11; Mathlib `Scheme.Modules`, `SheafOfModules.Submodule` (the
carrier of a submodule `F ⊆ E`), `SheafOfModules.IsQuasicoherent`, `IsLocalization`; Tau Ceti
`TauCeti.SheafOfModules.Submodule.homOfLE` (the inclusion `F ⊆ F^sat`).

**Checks.**

- On `𝔸¹ = Spec k[x]`, `F = O·(x, 0) ⊆ O²` has `O²/F ≅ k[x]/(x) ⊕ k[x]` with torsion, and
  `F^sat = O·(1, 0)`.
- On `𝔸² = Spec k[x, y]`, `F = O·(x, y) ⊆ O²` is saturated (`F^sat = {(fx, fy) : fx, fy ∈ O} = F` since
  `x, y` are coprime), yet `O²/F ≅ (x, y)` is not locally free: saturated does not mean subbundle.
- The ideal sheaf of the origin in `O_{𝔸²}` is not saturated in `O`; its saturation is `O`.
- `F^sat` is the inverse image in `E` of the torsion subsheaf of `E/F`: a section maps to a torsion class
  iff its germ at `η` lies in `F_η`. On `𝔸¹` the torsion of `O²/O·(x, 0)` is `k[x]/(x)` in the first
  factor, with inverse image `O·(1, 0)`, as computed above; this is the description of the saturation
  that VectorBundlesAndIsocrystals uses on its curve. The reflexive hull is a different operation:
  `O·(x, 0)` is free, so it is its own double dual, while its saturation is `O·(1, 0)`.

### 6.2 Saturated subsheaves and subspaces of the generic fibre

Prove: for `X` integral and `E` quasi-coherent torsion free,
`G ↦ G_η` is an inclusion-preserving bijection from the saturated quasi-coherent submodules of `E` to
the `K`-subspaces of `E_η`, with inverse `W ↦ E_W`, `E_W(U) = {s ∈ E(U) : s_η ∈ W}`. Consequences: a
saturated submodule of `E|_U` on a dense open `U` extends uniquely to a saturated submodule of `E`
(Cascini–Spicer 2021, §2.3, for foliations); `rank G = dim_K G_η` (Stacks, Divisors, Definition
31.12.1). If `X` is normal and locally Noetherian and `E` is reflexive (SchemeAndStackFoundations §0.6,
`Scheme.Modules.IsReflexive`), every saturated `G` is reflexive: the composite
`G^{∨∨} → E^{∨∨} = E → E/G` of the double dual of `G ⊆ E` with the quotient map is zero generically,
hence zero as `E/G` is torsion free, so the torsion-free `G^{∨∨}`, which maps injectively to `E`, lies
in `G`, and `G = G^{∨∨}` (Araujo–Druel 2013, Remark 2.3).

*Needs:* 6.1; SchemeAndStackFoundations §0.6 (`Scheme.Modules.IsReflexive`, `reflexiveHull`,
`reflexiveHull.unit`, `IsReflexive.dual`); Stacks, Divisors, Sections 31.11–31.12.

**Checks.**

- On `𝔸²`, the subspace `K·(x, y)` of `K²` gives back `O·(x, y)`; the subspace `K·(1, 0)` gives
  `O·(1, 0)`.

### Examples

On `𝔸²`, the saturated rank-one subsheaves of `O²` correspond to the points of `ℙ¹(k(x, y))`: the
line through `(a, b)` with coprime `a, b ∈ k[x, y]` gives `O·(a, b)`.

### Dependencies

SchemeAndStackFoundations §0.6; Stacks, Divisors, Sections 31.11–31.12; Mathlib submodules of sheaves of
modules.

## Layer 7: Foliations and their birational form

### 7.1 The tangent sheaf of an integral scheme

Let `X` be a scheme locally of finite type over a field `k` and `T_X = SheafOfModules.dual Ω_{X/k}` (Tau
Ceti). Prove:

- for every open `U`, `T_X(U)` is the `O(U)`-module of `k`-derivations of `O_U` (Tau Ceti
  `AlgebraicGeometry.Scheme.relativeDifferentialsHomEquiv` on `U`), and for affine `U = Spec A` it is
  `Der_k(A)` (Tau Ceti `TauCeti.AlgebraicGeometry.relativeDifferentialsSectionsEquiv`); the stalk at `x`
  is `Der_k(O_{X,x})` (Tau Ceti `AlgebraicGeometry.Scheme.relativeDifferentialsStalkEquiv`, `Ω_{X/k}`
  being of finite presentation);
- `T_X` is coherent, and torsion free when `X` is integral (Stacks, Divisors, Lemma 31.11.12);
- for `X` integral, `(T_X)_η = Der_k(K)`: the generic stalk of `Ω_{X/k}` is `Ω_{K/k}` (Tau Ceti
  `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`), and the dual of the finitely
  presented `Ω_{X/k}` commutes with stalks; every `T_X(U) → Der_k(K)` (`U ≠ ∅`) is injective, and its
  image is closed under Mathlib's bracket of
  `Derivation k K K`; on affine `U` this bracket is that of `Der_k(O(U))`, by uniqueness of extensions
  to the localisation `K` (0.2). This is the bracket of local vector fields used throughout; in
  characteristic `p` it agrees with the openwise commutator of K3Surfaces §0.2.

*Needs:* Tau Ceti `AlgebraicGeometry.Scheme.relativeDifferentials`,
`AlgebraicGeometry.Scheme.relativeDifferentialsHomEquiv`,
`TauCeti.AlgebraicGeometry.relativeDifferentialsSectionsEquiv`,
`AlgebraicGeometry.Scheme.relativeDifferentialsStalkEquiv`,
`TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`, `SheafOfModules.dual`; 0.2;
Stacks, Divisors, Lemma 31.11.12.

**Checks.**

- For the cusp `X = Spec A`, `A = k[t², t³]` (char `k = 0`), `T_X(X) ⊆ k(t)·d/dt` consists of the
  `f·d/dt` with `f·2t ∈ A` and `f·3t² ∈ A`, that is `f ∈ t⁻¹A ∩ t⁻²A = t·k[t]`: `t·d/dt` is a vector
  field and `d/dt` is not (`d/dt(t²) = 2t ∉ A`).

### 7.2 Foliations

Let `X` be an integral scheme locally of finite type over `k`. A **foliation**
on `X` is a quasi-coherent submodule `F ⊆ T_X` that is saturated (6.1) and closed under the bracket:
`F(U)` is a Lie–Rinehart subalgebra of `Der_k(O(U))` for every affine `U` (Druel 2021, Definition 3.1;
McQuillan 2008, §I.1; Cascini–Spicer 2021, §2.1). Its **rank** is `dim_K F_η` and its **codimension** is
`dim_K Der_k(K) − rank F` (Conventions). A foliation of rank one is a **foliation by curves**. Prove that
a saturated subsheaf of rank one is a foliation, in every characteristic: `[aD, bD] = (aD(b) − bD(a))D`
(Cascini–Spicer 2025, §2.1).

*Needs:* 6.1, 7.1; Mathlib `LieRinehartSubalgebra`.

**Checks.**

- On `𝔸³`, `F = O∂_x ⊕ O(∂_y + x∂_z)` is saturated (its generic span meets `O³` in `F`) but
  `[∂_x, ∂_y + x∂_z] = ∂_z ∉ F_η`: not a foliation.
- On `𝔸²`, `m_0·T_X` (vector fields vanishing at the origin) is closed under the bracket but not
  saturated; its saturation `T_X` is a foliation.
- `0` and `T_X` are foliations (Druel's convention); Araujo–Druel's Definition 2.1 excludes both.

### 7.3 The birational form

Prove the **birational description** of foliations: for `X` integral and locally of
finite type over `k` with function field `K`, `F ↦ F_η` is an inclusion-preserving bijection from the
foliations on `X` to `LieRinehartSubalgebra K (Derivation k K K)`, with inverse `V ↦ T_X ∩ V` (6.2 with
`E = T_X`), and `F_x = V ∩ Der_k(O_{X,x})` at every point `x`. Route: 6.2; a saturated `F` is closed
under the bracket iff `F_η` is, because `[aD, bE] = ab[D, E] + aD(b)E − bE(a)D` and `F(U) = T_X(U) ∩ F_η`.
This contains the forms used by the sources: Cano–Roche–Spivakovsky 2014, §0 (a foliation by lines is a
line `L ⊆ Der_k(K)`, and `L ∩ Der_k(O_{M,P})` is free of rank one at a regular point `P`), and
McQuillan 2008, §I.1 (7.5 below).

*Needs:* 6.2, 7.1, 7.2.

**Checks.**

- On `𝔸²`, the line `K·(x∂_x + y∂_y)` gives the foliation `O·(x∂_x + y∂_y)` (the coefficients `x, y` are
  coprime), whose stalk at the origin is not generated by a vector field nonzero there.

### 7.4 Restriction, extension and reflexivity

Prove: a foliation restricts to a foliation with the same generic fibre on every nonempty open `U`, and
every foliation on a dense open extends uniquely to `X` (6.2; Cascini–Spicer 2021, §2.3). If `X` is
normal, every foliation is reflexive (6.2, since `T_X` is a dual and hence reflexive,
SchemeAndStackFoundations §0.6 `IsReflexive.dual`; Araujo–Druel 2013, Remark 2.3), and is determined by
its restriction to any dense open, in particular to the regular locus. In characteristic zero
`codim F = dim X − rank F` (0.3).

*Needs:* 6.2, 7.3; SchemeAndStackFoundations §0.6, §0.30; 0.3.

**Checks.**

- On `𝔸² ∖ {0}`, the foliation `O·∂_x` extends to `O·∂_x` on `𝔸²`, the only saturated extension.

### 7.5 Discrete valuation rings and the canonical class

Let `X` be normal, integral and locally of finite type over `k`, and `F` a foliation of rank `r` with
generic fibre `V`. Prove (McQuillan 2008, §I.1): for every discrete valuation ring `R` with
`k ⊆ R ⊆ K`, fraction field `K` and essentially of finite type over `k`, `F_R = V ∩ Der_k(R)` is the
largest submodule of `Der_k(R)` with `K·F_R ⊆ V`, it is free of rank `r`, and `K·F_R = V`.

Let `X` moreover be of finite type over `k` (equivalently quasi-compact), so that `X` is Noetherian.
Define the **canonical divisor**: for a nonzero
`θ ∈ ∧^r_K V`, `div(θ) = Σ_D ord_D(θ)·D` over the prime divisors `D` of `X`, where `ord_D(θ)` is the
valuation of `θ` against a generator of the free rank-one `∧^r F_D` over the local ring `O_{X,D}`, and
`K_F = −div(θ)` (Tau Ceti `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`, finitely supported). Prove:
the sum is finite, because on a nonempty open `U` the coherent sheaf `∧^r F` (6.1) modulo torsion is
free on `θ`, so `ord_D(θ) = 0` for every `D` meeting `U`, and the closed complement of `U` in the
Noetherian `X` contains only finitely many prime divisors, its irreducible components of codimension
one; replacing `θ` by `fθ` changes `K_F` by `−div(f)`; `O_X(−K_F) ≅ det F = (∧^r F)^{∨∨}` (McQuillan
2008, §I.1; Druel 2021, §2.5 and Definition 3.1); in characteristic zero, for `F = T_X` (so
`r = dim X`) and `θ` dual to a rational top form `ω`, `K_{T_X}` is the divisor `K_X` of `ω`
(MultiplierIdealsOfPairsAndPointSeparation §9.10a).
`F` is **Gorenstein** at `x` when `det F` is invertible near `x`, equivalently `K_F` is Cartier near `x`,
and **`ℚ`-Gorenstein** when `K_F` is `ℚ`-Cartier (AlgebraicModuliForArithmeticGeometryPartII §0.7;
McQuillan 2008, Definition I.1.1; Araujo–Druel 2013, Definition 2.2). A foliation by curves is
invertible exactly on the open where it is Gorenstein, and there it is generated by one vector field.

*Needs:* 6.1, 7.3, 7.4; Tau Ceti `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`; AlgebraicModuliForArithmeticGeometryPartII
§0.7; SchemeAndStackFoundations §0.6, §3.4; MultiplierIdealsOfPairsAndPointSeparation §9.10a for `K_X`.

**Checks.**

- `ℙ¹`, `F = T`: `K_F = −2[∞]` (Conventions).
- `𝔸²`, `F = O·(x∂_x + y∂_y)`: `θ = x∂_x + y∂_y` generates `F` everywhere, so `K_F = 0`; `F` is
  Gorenstein.
- `F = T_{𝔸²}`, `θ = ∂_x ∧ ∂_y`, `ω = dx ∧ dy`: `K_F = 0 = K_{𝔸²}`.
- Finite type is used: the toric surface `X` of the fan in `ℝ²` with rays `(1, n)`, `n ∈ ℤ`, and cones
  spanned by consecutive rays is smooth, separated and locally of finite type, but not quasi-compact.
  On the chart `Spec k[u, v]` of the cone spanned by `(1, n)` and `(1, n + 1)`, `u = x^{n+1}y⁻¹` and
  `v = x⁻ⁿy`, so `x = uv`, `y = uⁿv^{n+1}` and `dx ∧ dy = uⁿv^{n+1} du ∧ dv`; for `F = T_X`,
  `θ = ∂_x ∧ ∂_y = u⁻ⁿv^{−(n+1)} ∂_u ∧ ∂_v` has order `−n` along the divisor `V(u)` of the ray `(1, n)`,
  for every `n`, so `div(θ)` has infinitely many nonzero coefficients and is no Weil divisor in the
  finitely supported sense.

### Examples

On `𝔸²` the foliations of rank one are the `O·(a∂_x + b∂_y)` with `a, b` coprime polynomials (or
`a = 0`, `b = 1`, and symmetrically), each Gorenstein with `K_F = 0`; the foliations `0` and `T_{𝔸²}`
complete the list.

### Dependencies

Layers 0 and 6; Tau Ceti sheaf of differentials; SchemeAndStackFoundations §§0.6, 0.30, 3.4;
AlgebraicModuliForArithmeticGeometryPartII §0.7; MultiplierIdealsOfPairsAndPointSeparation §9.10a.

## Layer 8: Foliations through differential forms

Throughout this layer `k` has characteristic zero and `K/k` is finitely generated, of transcendence
degree `n`.

### 8.1 Integrable subspaces of the differentials of a function field

Let `d` be the de Rham differential on `Ωᵖ_{K/k} = ∧ᵖ Ω_{K/k}` (DiophantineApproximationAndTranscendence
§5.6). For a `K`-subspace `W ⊆ Ω_{K/k}` of dimension `q`, its annihilator `W^⊥ ⊆ Der_k(K)` has dimension
`n − q` and `W ↦ W^⊥` is an inclusion-reversing bijection (0.3). Call `W` **integrable** when `W^⊥`
is closed under the bracket. Prove the **integrability criterion**: `W` is integrable iff
`dω_i ∧ ω_1 ∧ ⋯ ∧ ω_q = 0` for one, equivalently every, basis `ω_1, …, ω_q` of `W`, iff
`dW ⊆ W ∧ Ω_{K/k}`. Route: for `D, E ∈ W^⊥` and `ω ∈ W`,
`dω(D, E) = D(ω(E)) − E(ω(D)) − ω([D, E]) = −ω([D, E])` (from `lieDerivativeOneForm_evaluate` and
`lieDerivativeOneForm_eq_cartan`, DiophantineApproximationAndTranscendence §5.6), and a `2`-form
vanishes on `W^⊥ × W^⊥` iff it lies in `W ∧ Ω_{K/k}` iff its product with `ω_1 ∧ ⋯ ∧ ω_q` vanishes. In
codimension one: `K·ω` is integrable iff `ω ∧ dω = 0` (Druel 2021, §3.1).

*Needs:* 0.3; DiophantineApproximationAndTranscendence §§5.4, 5.6.

**Checks.**

- Convention witness: on `k(x, y)`, `ω = x dy`, `dω = dx ∧ dy` and `dω(∂_x, ∂_y) = 1 = ∂_x(ω(∂_y))`.
- `ω = dz − y dx` on `k(x, y, z)`: `ω ∧ dω = dz ∧ dx ∧ dy ≠ 0`, and `W^⊥ = ⟨∂_y, ∂_x + y∂_z⟩` has
  `[∂_y, ∂_x + y∂_z] = ∂_z ∉ W^⊥`.
- `ω = x dy`: `ω ∧ dω = 0`, `W^⊥ = ⟨∂_x, ∂_z⟩` is closed under the bracket.

### 8.2 Codimension and the conormal description

Let `X` be integral and locally of finite type over `k`, with function field `K`. Prove that
`F ↦ (F_η)^⊥` is a bijection from the foliations of codimension `q` on `X` to the integrable
`q`-dimensional subspaces of `Ω_{K/k}` (7.3 composed with 8.1; neither uses normality: on the cusp
`Spec k[t², t³]` the foliations `T_X` and `0` correspond to the subspaces `0` and `Ω_{K/k}`). Let `X`
moreover be normal. Define the **conormal sheaf** `N*_F` as the saturated subsheaf of
`Ω_X^{[1]} = (Ω_X)^{∨∨}` with generic fibre `(F_η)^⊥` (6.2), and the **normal sheaf**
`N_F = (T_X/F)^{∨∨}`; prove `N*_F = (T_X/F)^∨` and `N_F = (N*_F)^∨` (Cascini–Spicer 2021, §2.1).

*Needs:* 6.2, 7.3, 8.1; SchemeAndStackFoundations §0.6.

**Checks.**

- On `𝔸²`, `F = O·∂_x` has `(F_η)^⊥ = K·dy` and `N*_F = O·dy`.

### 8.3 Foliations defined by twisted forms

Let `X` be normal, integral and of finite type over `k`, and `q ≥ 1`. For a reflexive sheaf `L` of rank
one write `Ω^q_X ⊠ L = (Ω^q_X ⊗ L)^{∨∨}`. Prove (Druel 2021, §3.1): the assignment of
`(det N_F, ω_F)`, where `ω_F` is the `q`-th exterior power of `N*_F → Ω_X^{[1]}`, is a bijection from
the foliations of codimension `q` to the isomorphism classes of pairs `(L, ω)` (an isomorphism being an
isomorphism `L ≅ L′` carrying `ω` to `ω′`, so that `(L, ω) ≅ (L, uω)` for a global unit `u`) with `L`
reflexive of rank one and `ω ∈ H⁰(X, Ω^q_X ⊠ L)` whose zero locus has codimension at least two and
whose generic value is decomposable, `ω_1 ∧ ⋯ ∧ ω_q`, and integrable (`dω_i ∧ ω = 0`); the inverse sends
`(L, ω)` to the kernel of contraction with `ω`. Route: the generic value of `ω` determines the subspace
`W = ⟨ω_1, …, ω_q⟩` (8.1, 8.2); `ω` is an injection `L^∨ → Ω_X^{[q]}` whose image is saturated in
codimension one (zeros of codimension at least two), hence equals the saturation of the line
`∧^q W`, which is `det N*_F`; reflexive sheaves agreeing in codimension one agree
(SchemeAndStackFoundations §0.6).

*Needs:* 6.2, 8.1, 8.2; SchemeAndStackFoundations §0.6 (`reflexive_extension_normal`, `reflexiveHull`).

**Checks.**

- On `𝔸²`, `F = O·(x∂_x + y∂_y)` has `ω_F = y dx − x dy` with `L = O`; its zero locus is the origin, of
  codimension two. The pair `(O, x(y dx − x dy))` has the same kernel but zero locus the line `x = 0`, of
  codimension one, and is excluded.

### 8.4 Pullback along dominant rational maps

Let `φ : Y ⇢ X` be a dominant rational map of integral schemes separated and of finite type over `k`
(varieties), with pullback `φ^* : K(X) → K(Y)` (DynamicalDegreesOfRationalMaps §1.1). For a foliation
`F` on `X` with conormal space `W = (F_η)^⊥ ⊆ Ω_{K(X)/k}`, define the **pullback** `φ⁻¹F` as the foliation
on `Y` whose conormal space is `K(Y)·dφ^*(W)`. Prove:

- its generic fibre is the set of `D ∈ Der_k(K(Y))` with `D ∘ φ^* ∈ K(Y) ⊗_{K(X)} F_η`;
- it is a foliation (integrability is preserved since `d` commutes with `φ^*`) of the same codimension:
  `K(Y) ⊗ Ω_{K(X)/k} → Ω_{K(Y)/k}` is injective in characteristic zero (0.3, extending a transcendence
  basis);
- `(ψ ∘ φ)⁻¹ = φ⁻¹ ∘ ψ⁻¹`, and for birational `φ` the pullback is the **transform**, the foliation with
  the generic fibre carried by `φ^*`;
- on smooth opens where `φ` is a morphism and `F` is defined by a twisted form (8.3), `φ⁻¹F` is
  defined by the pulled-back form (Druel 2021, §3.2; Cascini–Spicer 2021, §2.3).

*Needs:* 8.1, 8.2, 8.3; DynamicalDegreesOfRationalMaps §1.1; DiophantineApproximationAndTranscendence §5.6.

**Checks.**

- `φ : 𝔸² → 𝔸¹`, `(x, y) ↦ x`, `F = 0` on `𝔸¹` (codimension one): `φ⁻¹F = O·∂_y`, the foliation by the
  fibres, of codimension one; `φ⁻¹T_{𝔸¹} = T_{𝔸²}`.
- Characteristic `p` (outside this layer's hypothesis): for `t ↦ t^p` on `𝔸¹`, `d(t^p) = 0`, and the
  pulled-back conormal space is `0`: separability is used.

### Examples

The pencil of lines through the origin of `𝔸²` is the pullback of `0` on `ℙ¹` along `(x, y) ⇢ [x : y]`:
its conormal space is `K·d(y/x) = K·(x dy − y dx)`, and the foliation is `O·(x∂_x + y∂_y)`.

### Dependencies

Layers 0, 6 and 7; DiophantineApproximationAndTranscendence §§5.4, 5.6; DynamicalDegreesOfRationalMaps
§1.1; SchemeAndStackFoundations §0.6.

## Layer 9: Invariant subschemes and singular loci

### 9.1 Invariant closed subschemes

Let `X` be integral and locally of finite type over `k`, and `Y ⊆ X` a closed subscheme with ideal sheaf
`I_Y`. `Y` is **invariant** under a local vector field `∂ ∈ T_X(U)` when `∂(I_Y(U')) ⊆ I_Y(U')` for every
affine `U' ⊆ U`, and **`F`-invariant** when it is invariant under every local section of `F` (Druel 2021,
§3.4; Cascini–Spicer 2021, §2.2; Cascini–Spicer 2025, §2.3). Prove:

- for `Y` integral, `F`-invariance of `Y ∩ U` for one open `U` meeting `Y` implies `F`-invariance of `Y`
  (Druel 2021, §3.4): with `P` the prime of `Y` on an affine, `∂(P) ⊆ P·A_P ∩ A = P`;
- for a prime divisor `D` of a normal `X`, `D` is `F`-invariant iff `F_D(m_D) ⊆ m_D` in the discrete
  valuation ring `O_{X,D}` (7.5; McQuillan 2008, §I.1); put `ε(D) = 0` if so and `ε(D) = 1` otherwise,
  and more generally `ε(R) = 0` iff `F_R(m_R) ⊆ m_R` for every discrete valuation ring `R` of 7.5;
- in characteristic zero, no prime divisor `D` at which `X` is normal (`O_{X,D}` a discrete valuation
  ring) is `T_X`-invariant. Route: for a uniformiser `π` of `O_{X,D}` and `y_2, …, y_n ∈ O_{X,D}` lifting a
  transcendence basis of `κ(D)` over `k`, `π, y_2, …, y_n` is a transcendence basis of `K`; the
  differentials `dπ, dy_2, …, dy_n` span the fibre of `Ω_{O_{X,D}/k}` at the closed point (`κ(D)` is
  separable algebraic over `k(ȳ_2, …, ȳ_n)`), hence generate it by Nakayama, and are independent in
  `Ω_{K/k}` (0.3), so they are a basis, and the dual derivation `∂/∂π` of `O_{X,D}`, a local vector field
  (7.1), has `∂/∂π(π) = 1 ∉ m_D`.

*Needs:* 7.1, 7.3, 7.5; 0.3.

**Checks.**

- `𝔸²`, `F = O∂_x`: `{y = 0}` is invariant (`∂_x(y) = 0`), `ε = 0`; `{x = 0}` is not (`∂_x(x) = 1`).
- `k = 𝔽_p(s)`, `X = 𝔸¹_k`, `D = V(x^p − s)`: `d/dx(x^p − s) = 0`, so `D` is a `T_X`-invariant prime
  divisor; the third item needs characteristic zero.
- The cusp `X = Spec k[t², t³]`, char `k = 0`: the origin is a prime divisor at which `X` is not normal,
  and it is `T_X`-invariant, since every vector field `t·g(t)·d/dt` (7.1) maps its ideal `t²k[t]` into
  itself (`t·g·(t²f)′ = t²(2gf + tgf′)`); the third item needs normality at `D`.

### 9.2 Associated components, normalisation and the conductor

Let `k` have characteristic zero and `X` be integral and of finite type over `k`. Prove:

- if `Y` is `F`-invariant, so are `Y_red` and the integral closed subschemes through the associated
  points of `Y`, embedded ones included (1.2, 1.4 with the exponential higher derivation,
  affine-locally); a given primary component need not be;
- every local vector field lifts uniquely to the normalisation `ν : X^ν → X` (2.2 affine-locally, glued
  by uniqueness), and the conductor ideal sheaf of `ν` (Tau Ceti `AlgebraicGeometry.Scheme.Hom.conductor`)
  is invariant under every local vector field (2.2; Seidenberg 1966, §3, the corollaries).

*Needs:* 1.2, 1.4, 2.2, 9.1; Tau Ceti `AlgebraicGeometry.Scheme.Hom.conductor`,
`AlgebraicGeometry.Scheme.Hom.conductor_ideal`.

**Checks.**

- `Y = V(x², xy) ⊆ 𝔸²` and `F = O·(x∂_x + (x + y)∂_y)`: `Y` is invariant, so are `V(x)` and the origin;
  the scheme `V(x², y)` is not (Layer 1).

### 9.3 The non-smooth locus

Prove `fittingIdeal_kaehlerDifferential_stable`: let `k` be a field, `A` a finitely generated
`k`-algebra and `D` a `k`-derivation of `A`; then for every `j` the Fitting ideal `Fitt_j(Ω_{A/k})`
(Tau Ceti `TauCeti.fittingIdeal`) is `D`-stable, in every characteristic. Hence, for `X` locally of
finite type over `k`, every Fitting ideal sheaf `Fitt_j(Ω_{X/k})` is stable under every local vector
field (on affine opens, 7.1). Route: write `A = P/I` with `P = k[x_1, …, x_n]` and
`I = (f_1, …, f_m)`, so that `Ω_{A/k}` is presented by the Jacobian matrix `J = (∂f_l/∂x_i)` over `A`
and `Fitt_j` is generated by its `(n − j)`-minors (Tau Ceti `TauCeti.fittingIdeal_eq_minorsIdeal_ker`).
Lift `D` to a `k`-derivation `D̃` of `P`; then `D̃(I) ⊆ I`, say `D̃(f_l) = Σ_s g_{ls} f_s`, and modulo `I`
the entrywise derivative of `J` is `GJ − JB` with `G = (g_{ls})` and `B = (∂D̃(x_r)/∂x_i)`, from
`D̃ ∘ ∂/∂x_i − ∂/∂x_i ∘ D̃ = −Σ_r ∂D̃(x_r)/∂x_i · ∂/∂x_r` (this is the Lie derivative `L_D` of
NashBlowups §4.2 written in the presentation). By Jacobi's formula (Tau Ceti `Derivation.leibniz_det`)
the derivative of an `(n − j)`-minor `det M` of `J` is `tr(adj(M)·M′)`, with `M′` the corresponding
submatrix of `GJ − JB`; expanding, each term is an element of `A` times the determinant of `M` with
one row replaced by another row of `J` (from `G`) or one column replaced by another column of `J`
(from `B`), which is an `(n − j)`-minor of `J` up to sign, or zero. No characteristic enters.

If moreover `k` has characteristic zero and `X` is reduced and pure of dimension `d`, the non-smooth
locus of `X` is `V(Fitt_d(Ω_{X/k}))`: over the local ring `O_{X,x}`, `Fitt_d` is the unit ideal iff
`Ω_{X,x}` is generated by `d` elements, and such a module, of rank `d` at every minimal prime of the
reduced `O_{X,x}`, is free of rank `d`, which is smoothness at `x` (NashBlowups §4.4). So the
non-smooth locus with its reduced structure is invariant under every local vector field (1.2). For the
components of the singular locus of an irreducible affine variety in characteristic zero this is
Seidenberg 1967, Theorem 5, for derivations, and Brown–Kuan, Corollary of Theorem 5, for higher
derivations (quoted in Druel 2021, §3.4); the route above is the Fitting-ideal one.

*Needs:* Tau Ceti `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_eq_minorsIdeal_ker`,
`Derivation.leibniz_det`; NashBlowups §4.4 for the non-smooth locus, §4.2 for the comparison; 1.2.

**Checks.**

- Cusp `y² = x³` over `ℚ`: `Ω = (A dx ⊕ A dy)/(2y dy − 3x² dx)`, `Fitt_1 = (x², y)` with radical the
  singular point; `∂ = 2x∂_x + 3y∂_y` preserves `y² − x³` and has `∂(x²) = 4x²`, `∂(y) = 3y`.
- The same cusp in characteristic `3`: the relation is `2y dy`, `Fitt_1 = (y)`, and a derivation has
  `2y·D(y) = 0`, so `D(y) = 0 ∈ (y)`; in characteristic `2` the relation is `x² dx`, `Fitt_1 = (x²)`, a
  derivation has `x²·D(x) = 0`, so `D(x) = 0` and `D(x²) = 0`. Stability holds in both, as the theorem
  asserts without a hypothesis on the characteristic, whereas the radical of a stable ideal need not be
  stable there (1.2).

### 9.4 Lifting vector fields to blow-ups

Prove that vector fields lift to blow-ups: let `X` be integral and locally of finite type over `k`, `I` a
nonzero ideal sheaf and `∂ ∈ T_X(U)` with `∂(I) ⊆ I`. Then `∂` lifts uniquely to a vector field on the
preimage of `U` in the blow-up `Bl_I X` (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`).
Route: the blow-up is covered by the spectra of the affine blowup algebras `A[I/a]` (Stacks, Divisors,
Lemma 31.33.2), and on such a chart `∂(f/a) = ∂f/a − (f/a)(∂a/a)` with `∂f, ∂a ∈ I`; uniqueness because
the blow-up is integral with the same function field.

*Needs:* 0.1, 7.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`.

**Checks.**

- `𝔸²`, `I = m_0`, `∂ = x∂_x + y∂_y`: in the chart `y = xt`, `∂(t) = 0` and the lift is `x∂_x`.
- `∂ = ∂_x` does not stabilise `m_0`, and `∂_x(y/x) = −t/x` is not regular on the chart: no lift.

### 9.5 Singular loci of a foliation

Let `X` be normal, integral and of finite type over `k`, and `F` a foliation of rank `r ≥ 1`. Define, kept
apart:

- (i) the **singular scheme** `Sing F`, whose ideal is the image of the twisted Pfaff field
  `(Ω_X^{[r]} ⊗ O_X(−K_F))^{∨∨} → O_X`, with `Ω_X^{[r]} = (Ω^r_X)^{∨∨}`, induced by `∧^r` of `F ⊆ T_X`;
  `F` is **weakly regular** off it
  (Druel 2021, Definition 5.4; Cascini–Spicer 2021, §2.1, its support). `T_X` is weakly regular (Druel
  2021, Example 5.5).
- (ii) for Gorenstein `F` with `0 < r < dim X`, the scheme with ideal the image of
  `Ω^r_X ⊗ O_X(−K_F) → O_X`; `F` is **regular** off it (Araujo–Druel 2013, Definitions 2.4 and 2.5). On
  smooth `X`, (i) and (ii) coincide.
- (iii) for `F` Gorenstein of rank one generated by `∂` near `Z`, `Z ∈ Sing⁺ F` iff `∂(O_{X,Z}) ⊆ m_Z`;
  this is McQuillan's non-smooth point (McQuillan 2008, Definition I.1.4: `∂` vanishes in `T_M ⊗ κ(Z)`
  for an ambient smooth `M`, equivalently, since derivations lift to `M`, `∂ ⊗ κ(Z) = 0`;
  Cascini–Spicer 2025, §2.2).

Prove: (a) on smooth `X`, with `S_1` the non-locally-free locus of `F` and `S_2` the set where `F` is
locally free and `F ⊗ κ(x) → T_X ⊗ κ(x)` is not injective, the locus (ii) lies in `S_1 ∪ S_2` and equals
`S_2` off `S_1` (Araujo–Druel 2013, Lemma 2.7); (b) for Gorenstein `F` of rank one, `Sing F ⊆ Sing⁺ F`
(Cascini–Spicer 2025, Lemma 2.1): if `∂(f) ∉ m_Z` then `df ⊗ ∂ ↦ ∂(f)` makes the twisted Pfaff field
surjective at `Z`; (c) for Gorenstein `F` of rank one, a closed point `x` with `κ(x)/k` separable is in
`Sing⁺ F` iff it is `F`-invariant (`∂` induces a derivation of `κ(x)` over `k`, which is zero);
(d) `Sing⁺ F` is closed and, with its reduced structure, `F`-invariant: `∂f` vanishes at every closed
point of a component.

*Needs:* 7.5, 9.1; SchemeAndStackFoundations §0.6.

**Checks.**

- `𝔸²`, `F = O·(x∂_x + y∂_y)`: `Sing F` is the reduced origin (ideal `(x, y)`), which equals `Sing⁺ F`.
- `𝔸²`, `F = O·(x²∂_x + y∂_y)`: `Sing F = V(x², y)` is non-reduced and `Sing⁺ F` is the origin.
- `F = T_X`: `Sing F = ∅`.

### 9.6 Foliations by curves at a closed point

Let `X` be normal, integral and of finite type over a field `k` of characteristic zero, `F` a Gorenstein
foliation by curves generated by `∂` near a closed point `x` with `κ(x) = k`, and `Ô` the completion of
`O_{X,x}`, with `∂` extended (0.2). Prove:

- if `x ∉ Sing⁺ F`, there are `t ∈ m_x` and a complete local subring `O_1 ⊆ Ô` with `Ô = O_1⟦t⟧` and
  `∂ = u·∂/∂t` for a unit `u`, where `∂/∂t` kills `O_1` and sends `t` to `1` (3.2 applied to `Ô`);
- if `x ∈ Sing⁺ F`, `∂` has a linear part on `m_x/m_x²`, determined by `F` up to a nonzero scalar
  (Cascini–Spicer 2025, §2.8), and a formal Jordan decomposition `∂ = ∂_S + ∂_N` on `Ô` (4.4), whose
  stable ideals include every `∂`-invariant ideal.

Define: `x ∈ Sing⁺ F` is **elementary** when the linear part is not nilpotent (Cano–Roche–Spivakovsky
2014, §0; Cano 2004, Introduction, **presimple** on surfaces), **nilpotent** when it is nilpotent and
nonzero, **degenerate** when it is zero (Rebelo–Reis, §1). On a smooth surface, with eigenvalues
`μ_1, μ_2 ∈ k̄` of the linear part: `x` is **reduced** in Seidenberg's sense when some `μ_i ≠ 0` and
`μ_j/μ_i ∉ ℚ_{>0}` for the other index `j` (Cano 2004, Introduction, p. 910, calling such points simple
or elementary, so that Cano's "elementary" means this narrower class, not the one defined above: the
dual form is `y dx − λx dy` plus higher terms, `λ ∉ ℚ_{>0}`), and **reduced in the sense of
Mattei–Moussu** when `μ_1μ_2 ≠ 0` and neither `μ_1/μ_2` nor `μ_2/μ_1` is a positive integer, or exactly one
`μ_i` is zero (Mattei–Moussu 1980, Chapter IV, §3, p. 498). Prove that both notions depend only on `F`,
and that Seidenberg-reduced implies Mattei–Moussu-reduced.

*Needs:* 0.2, 3.2, 4.4, 9.5.

**Checks.**

- `x∂_x + y∂_y` (ratio `1`) is elementary and not reduced; `x∂_x − y∂_y` (ratio `−1`) is reduced;
  `x²∂_x + y∂_y` (eigenvalues `0, 1`, a saddle-node) is reduced.
- `2x∂_x + 3y∂_y`: ratios `2/3` and `3/2` are not integers, so it is reduced in the sense of
  Mattei–Moussu, but not in Seidenberg's sense (`2/3 ∈ ℚ_{>0}`): the two notions differ.
- `y∂_x` is nilpotent; `x²∂_x + y²∂_y` is degenerate.

### Examples

At a non-invariant point the foliation is formally a product: for `∂ = (1 + x)∂_y` on `𝔸²` at the origin,
`Ô = k⟦x⟧⟦y⟧` and `∂ = (1 + x)·∂/∂y`. At the origin, `x∂_x − y∂_y` has Jordan decomposition with
`∂_N = 0`; the height-one primes `(x)` and `(y)` of `Ô` are invariant, and, when char `k ≠ 2`, `(x − y)`
is not (`∂(x − y) = x + y`; in characteristic `2`, `x + y = x − y`).

### Dependencies

Layers 0–4 and 7; NashBlowups §§4.2, 4.4; SchemeAndStackFoundations §0.6; Tau Ceti Fitting ideals,
conductor and blow-ups.

## Layer 10: Vector fields and differential forms along a divisor

### 10.1 Logarithmic vector fields and forms

Let `X` be integral and locally of finite type over `k`. For an ideal sheaf `I`, the **stabiliser** of `I`
is the subsheaf of `T_X` of local vector fields `∂` with `∂(I) ⊆ I`; prove it is
coherent and closed under the bracket, affine-locally the Lie–Rinehart subalgebra of 0.1, in every
characteristic. No logarithmic notation is used for it in general.

Now let `X` be smooth of finite type over `k` and `D` a reduced effective divisor with local equation `h`;
since the local rings of `X` are factorial (PurityForFlatCohomology §7.4), `h = h_1 ⋯ h_s` with the
`h_i` local equations of the components `D_i`. Define (Saito 1980, (1.2) and (1.4), for complex
manifolds): `T_X(−log D)` is the stabiliser of `I_D`, and `Ω^q_X(log D)` is the sheaf of rational
`q`-forms `ω` with `hω` and `h·dω` regular. Locally, for a `k`-algebra `O` and `h ∈ O`, define
`logDerivations h`, the `O`-submodule of `Der_k(O)` of the **logarithmic derivations** `∂`, those with
`∂(h) ∈ (h)`; for `O = O_{X,x}` and `h` a local equation of `D` at `x` it is the stalk
`T_X(−log D)_x` (7.1). Prove:

- `hω` and `h·dω` are regular iff `hω` and `dh ∧ ω` are (Saito 1980, (1.1), i ⟺ ii);
- `∂(h) ∈ (h)` iff `∂(h_i) ∈ (h_i)` for every `i`, so `T_X(−log D)` is the sheaf of vector fields under which
  every component of `D` is invariant (Saito 1980, (1.4)), in every characteristic;
- in every characteristic, the `Ω^q_X(log D)` are coherent, `Ω^•_X(log D)` is closed under `d`, and
  `Ωⁿ_X(log D) = h⁻¹Ωⁿ_X` for `n = dim X` (Saito 1980, (1.3)); `T_X(−log D)` is coherent and closed under
  the bracket (Saito 1980, (1.5));
- if every component `D_i` is generically smooth over `k` (always when `k` is perfect), `Ω^•_X(log D)` is
  closed under `∧` and `Ω⁰_X(log D) = O_X` (Saito 1980, (1.3)): at the generic point of `D_i`, `dh_i` is
  then part of a basis of `Ω¹_{X,D_i}`, the logarithmic forms there are the `(dh_i/h_i) ∧ α + β` with `α`,
  `β` regular, and a form in `h⁻ᵐΩ^q_X` that is regular in codimension one is regular;
- if every component `D_i` is generically smooth over `k` (always when `k` is perfect), the
  coefficient determinant of `n` logarithmic vector fields, in a basis of `T_X` near the point, lies in
  `(h)` (Saito 1980, (1.5) iii): at the generic point of each `D_i`, `h_i` is part of a system of
  coordinates, so a logarithmic field, which has `∂(h_i) ∈ (h_i)`, has its `∂/∂h_i`-coefficient in
  `(h_i)` in the basis `∂/∂h_i, ∂/∂z_2, …` of `Der_k(O_{X,D_i})`; the determinant lies in every `(h_i)`,
  hence in `(h)`, the `h_i` being distinct primes of the factorial local rings.

Druel 2021, §2.6, states the algebraic form of the definition of `Ω^q_X(log D)` on smooth `X`.

*Needs:* 0.1, 7.1, 9.1; PurityForFlatCohomology §7.4; DiophantineApproximationAndTranscendence §5.6 for
`d`; 0.3.

**Checks.**

- `D = V(xy) ⊆ 𝔸²`: `x∂_x` and `y∂_y` are logarithmic, `∂_x` is not (`∂_x(xy) = y ∉ (xy)`); `dx/x` is a
  logarithmic form, `dx/y` is not: `xy·(dx/y) = x dx` is regular, but `xy·d(dx/y) = (x/y) dx ∧ dy` is
  not.
- `k = 𝔽_p(s)`, `X = 𝔸¹_k`, `D = V(h)` with `h = x^p − s`, a reduced divisor that is not generically smooth
  over `k`: `dh = 0` in `Ω_{X/k}`, so `ω = 1/h` has `hω = 1` and `h·dω = −dh/h = 0`, and `1/h`, which is
  not regular, lies in `Ω⁰_X(log D)`; `ω·ω = 1/h²` has `h·ω² = 1/h`, so the product of two logarithmic
  forms is not logarithmic. The generic smoothness hypothesis of the fourth item is used.
- In the same example, `d/dx` is a logarithmic derivation, since `d/dx(h) = 0`, and its coefficient
  determinant in the basis `d/dx` is `1 ∉ (h)`: the generic smoothness hypothesis of the fifth item is
  used.
- For `h = xy` in `O = k[x, y]_{(x, y)}`, `logDerivations h` contains `x∂_x` and `y∂_y` and not `∂_x`; the
  plausible variant "`∂(h) = 0`" (vector fields killing `h`) would exclude `x∂_x`, since `x∂_x(xy) = xy`,
  and would define a module of generic rank `n − 1`, not `n`.

### 10.2 Duality, reflexivity and Saito's criterion

Let `k` have characteristic zero, `X` be smooth of finite type over `k` of dimension `n` and `D` reduced
effective. Prove (Saito 1980, (1.6)–(1.8), for complex manifolds):

- contraction and Lie derivative by logarithmic vector fields preserve logarithmic forms, and under
  contraction `Ω¹_X(log D)` and `T_X(−log D)` are each the `O_X`-dual of the other; hence both are
  reflexive, and locally free when `n = 2` (Tau Ceti `TauCeti.IsRegularLocalRing.free_of_isReflexive`);
- *Saito's criterion* (`free_logDerivations_iff`; Saito 1980, (1.8) ii, p. 270), for which `k` need only
  be perfect: let `O` be a local `k`-algebra essentially of finite type and formally smooth over `k`, for
  instance `O_{X,x}`, let `∂_1, …, ∂_n` be a basis of `Der_k(O)` and let `h ≠ 0` generate a radical ideal,
  for instance a local equation of `D` at `x`. Then `logDerivations h` is a free `O`-module iff there are
  `n` logarithmic derivations whose coefficient matrix in the basis `∂_1, …, ∂_n` has determinant a unit
  times `h`; and any `n` logarithmic derivations with such a determinant span `logDerivations h`, so they
  form a basis of it (they are linearly independent, their determinant being nonzero in the domain `O`).
  Route: `O` is regular, hence factorial (PurityForFlatCohomology §7.4); the components of `V(h)` are
  generically smooth over the perfect `k`, so by the last item of 10.1 the determinant of `n` logarithmic
  derivations lies in `(h)`. Given `∂'_1, …, ∂'_n` with determinant `uh`, Cramer's rule writes a
  logarithmic `∂` as `Σ (Δ_i/uh)∂'_i`, where `Δ_i` is the determinant with `∂` in place of `∂'_i`, which
  lies in `(h)`; so the `∂'_i` generate. Conversely the determinant of a
  basis divides that of `h∂_1, …, h∂_n`, which is `hⁿ`, and has order one along each `D_i`, where the
  logarithmic derivations are free on `h_i∂/∂h_i, ∂/∂z_2, …`; so it is a unit times `h`.
- `Ω¹_X(log D)_x` is free iff there are logarithmic `ω_1, …, ω_n` with `ω_1 ∧ ⋯ ∧ ω_n` a unit times
  `dx_1 ∧ ⋯ ∧ dx_n/h`, and then `Ω^q_X(log D)_x = ∧^q Ω¹_X(log D)_x` for all `q` (Saito 1980, (1.8) i).
  `D` is **free** at `x` when these hold.

*Needs:* 10.1; SchemeAndStackFoundations §0.6; Tau Ceti `TauCeti.IsRegularLocalRing.free_of_isReflexive`;
Mathlib `Algebra.EssFiniteType`, `Algebra.FormallySmooth`, `Module.Free`, `Matrix.det`, `PerfectField`;
PurityForFlatCohomology §7.4.

**Checks.**

- Cusp `D = V(y² − x³) ⊆ 𝔸²`: `E = 2x∂_x + 3y∂_y` (`E(h) = 6h`) and `H = 2y∂_x + 3x²∂_y` (`H(h) = 0`) have
  determinant `6x³ − 6y² = −6h`, so they are a basis of `T(−log D)`, as `n = 2` forces.
- `D = V(xy)`: `x∂_x, y∂_y` have determinant `xy = h`; `∂_x, ∂_y` have determinant `1`, not a unit times
  `h`, and are not logarithmic.
- Perfect `k` of characteristic `2`, `h = y² − x³`: `∂_y(h) = 0` and `∂_x(h) = x²`, so `a∂_x + b∂_y` is
  logarithmic iff `h | a`, and `h∂_x, ∂_y` form a basis with determinant `h`, as the criterion says. Over
  the imperfect `k = 𝔽_p(s)` with `h = x^p − s` in `k[x]_{(h)}`, every derivation is logarithmic
  (`d/dx(h) = 0`, third Check of 10.1), so the logarithmic derivations are free on `d/dx`, of
  determinant `1`; `h·d/dx` is logarithmic of determinant `h`, so the equivalence holds there, but it
  spans only `h·logDerivations h` and is not a basis: the second statement of the criterion needs `k`
  perfect.

### 10.3 Strict normal crossings divisors

Let `k` have characteristic zero, `X` smooth of finite type over `k` and `D` a reduced divisor that is SNC
relative to `k` (AlgebraicModuliForArithmeticGeometry §9.10; over the perfect `k` this is
SchemeAndStackFoundations §4.17). Prove: on a chart with étale coordinates `x_1, …, x_n` in which `D` is
`x_1 ⋯ x_e = 0`, `T_X(−log D)` is free on `x_i∂/∂x_i` (`i ≤ e`) and `∂/∂x_j` (`j > e`), the basis dual under
contraction to the basis `dx_i/x_i`, `dx_j` of `Ω¹_X(log D)` (Cano 2004, §1.1, p. 918, analytic, for the
forms), and `D` is free (10.2). The forms are imported: along a normal crossing divisor the
sheaf `Ω^q_X(log D)` of 10.1 is the sheaf of logarithmic forms of LogCalabiYauPairs §1.2, defined there
by the same pole condition (on smooth varieties; the condition is local, and a connected affine open `U`
of `X` is a smooth variety over the algebraic closure `L` of `k` in `k(U)`, which is finite separable over
`k`, so that `Ω_{U/L} = Ω_{U/k}`), and for `D` SNC relative to `k` that section identifies `Ω^•_X(log D)`, as a
subcomplex of the rational forms, with `logDeRhamComplex X D` (AlgebraicModuliForArithmeticGeometry
§9.10, the log de Rham complex of the divisorial log structure of CrystallineCohomology §CR.5.1), whose
degree-`q` term is free on the exterior products of the `dx_i/x_i` and `dx_j`. With the first item of
10.2, this identification shows that along a normal crossing divisor the dual of `Ω¹_X(log D)`, which
LogCalabiYauPairs §7.8 takes as the definition of `T_Y(−log D)` for cycle pairs, is the stabiliser
`T_X(−log D)` of 10.1; this comparison is a remark, and no target of this roadmap uses it.

*Needs:* 10.1, 10.2; LogCalabiYauPairs §1.2; AlgebraicModuliForArithmeticGeometry §9.10; CrystallineCohomology
§CR.5.1; SchemeAndStackFoundations §4.17.

**Checks.**

- `D = V(xy) ⊆ 𝔸³`: `T(−log D)` is free on `x∂_x, y∂_y, ∂_z`, with determinant `xy`.

### 10.4 Foliations along a divisor

Let `X` be smooth of finite type over `k` and `D` reduced effective. For a foliation `F`, define
`F(log D) = F ∩ T_X(−log D)`. Prove: `F(log D)` is saturated in `T_X(−log D)` and closed under the bracket,
and `F ↦ F(log D)` is a bijection from the foliations on `X` to the saturated subsheaves of
`T_X(−log D)` closed under the bracket, both being determined by the same generic fibre (6.2, 7.3; Cano
2004, §1.1, states the analogous saturation bijection for codimension-one foliations adapted to a normal
crossings divisor). For a
foliation by curves, `F(log D) = F(−Σ ε(D_i)D_i)`, the sum over the components of `D`: with `F = O∂`
locally, `f∂(h) ∈ (h)` iff `h_i | f` for every non-invariant `D_i`.

*Needs:* 6.2, 7.3, 9.1, 10.1.

**Checks.**

- `𝔸²`, `F = O∂_x`, `D = V(xy)`: `ε(V(x)) = 1`, `ε(V(y)) = 0`, and `F(log D) = O·x∂_x = F(−V(x))`.

### Examples

In characteristic zero, along the cusp, `T(−log D)` is free on the Euler field and the Hamiltonian field
of `h = y² − x³` (their determinant `−6h` vanishes in characteristics `2` and `3`; in characteristic `2`,
`T(−log D)` is free on `h∂_x` and `∂_y`); along a divisor SNC relative to `k`, `Ω•(log D)` is the log
de Rham complex of AlgebraicModuliForArithmeticGeometry §9.10 (LogCalabiYauPairs §1.2).

### Dependencies

Layers 0, 6, 7 and 9; PurityForFlatCohomology §7.4; LogCalabiYauPairs §1.2;
AlgebraicModuliForArithmeticGeometry §9.10; CrystallineCohomology §CR.5.1; SchemeAndStackFoundations
§§0.6, 4.17; DiophantineApproximationAndTranscendence §5.6.

## Layer 11: Discrepancies of foliated pairs

Throughout this layer `k` has characteristic zero and `X` is normal, integral, separated and of finite
type over `k`.

### 11.1 Discrepancies

A **foliated pair** `(F, Δ)` is a foliation `F` on `X` and a `ℚ`-Weil divisor `Δ` with `K_F + Δ`
`ℚ`-Cartier (Cascini–Spicer 2021, Definition 2.1, which allows real coefficients). For a proper birational
morphism `p : X̃ → X` from a normal integral scheme, let `F̃` be the transform (8.4; the same generic
fibre), and compute `K_F̃` with the same `θ` as `K_F` (7.5), so that `p_*K_F̃ = K_F`. Define the
**discrepancy** `a(E, F, Δ)` of a prime divisor `E` of `X̃` as the coefficient of
`E` in `K_F̃ − p^*(K_F + Δ)`, with `p^*` the pullback of `ℚ`-Cartier Weil divisors
(MultiplierIdealsOfPairsAndPointSeparation §9.10a), the shape of `a(E; X, Δ)` there. For exceptional `E`
it is the coefficient of `E` in `K_F̃ + p_*⁻¹Δ − p^*(K_F + Δ)`, since the strict transform `p_*⁻¹Δ` has no
exceptional component: this is the identity by which Cascini–Spicer 2021, §2.4, define the discrepancy
on exceptional divisors. Prove (Cascini–Spicer 2021, §2.4; McQuillan 2008, §I.1; Druel 2021,
Definition 4.1):

- `a(E, F, Δ)` does not depend on `θ` (both terms shift by `div(f)`), and depends only on the discrete
  valuation ring `O_{X̃,E} ⊆ K`, not on `p`: its `K_F̃`-coefficient is `−ord_E(θ)` computed in `F_E` (7.5),
  and the pullback coefficient depends only on the valuation (§9.10a (a));
- on (the strict transform of) a prime divisor `D` of `X`, `a(D, F, Δ) = −coeff_D(Δ)`: `p` is an
  isomorphism over the generic point of `D`, so `K_F̃` and `p^*K_F` have the same coefficient there; for
  `Δ = 0` this is McQuillan's extension of the discrepancy by zero to the divisors of `X` (McQuillan 2008,
  §I.1);
- for `F = T_X`, `K_F = K_X` (7.5) and `a(E, T_X, Δ) = a(E; X, Δ)` of §9.10a;
- if `dim X ≤ 1` there are no exceptional divisors.

*Needs:* 7.5, 8.4, 9.1; MultiplierIdealsOfPairsAndPointSeparation §9.10a;
AlgebraicModuliForArithmeticGeometryPartII §0.7.

**Checks.**

- `X = 𝔸²`, blow-up of the origin, chart `y = xt`: for `F = T_X`, `∂_x ∧ ∂_y = x⁻¹ ∂_x ∧ ∂_t`, so
  `ord_E(θ) = −1` and `a(E) = 1`, the familiar `K_{X̃} = p^*K_X + E`.
- `F = O·(x∂_x + y∂_y)`: the lift is `x∂_x`, `F̃ = O∂_x` near `E`, `ord_E(θ) = 1`, `a(E, F) = −1`, and
  `ε(E) = 1` (`∂_x(x) = 1`).
- `F = O·(x∂_x − y∂_y)`: the lift is `x∂_x − 2t∂_t`, which generates `F̃`, so `a(E, F) = 0`, and `ε(E) = 0`.
- A boundary on a non-exceptional divisor: `X = 𝔸²`, `F = T_X`, `Δ = ½·V(x)`, `p = id`. Then
  `K_F̃ − p^*(K_F + Δ) = −Δ`, so `a(V(x), T_X, Δ) = −½ = −coeff_{V(x)}Δ`, which is `a(V(x); 𝔸², Δ)` of
  §9.10a. The coefficient in `K_F̃ + p_*⁻¹Δ − p^*(K_F + Δ)` is `0` on every non-exceptional divisor and
  would contradict the second and third items; the Checks above, all with `Δ = 0`, cannot tell the
  two apart.

### 11.2 Singularity classes

Define (Cascini–Spicer 2021, Definition 2.2, building on McQuillan 2008, Definitions I.1.2 and I.1.5):
`(F, Δ)` is **terminal**, **canonical**, **log terminal**, **log canonical** when `a(E, F, Δ) > 0`, `≥ 0`,
`> −ε(E)`, `≥ −ε(E)` for every exceptional prime divisor `E` over `X` (with `ε(E)` of 9.1, which does not
depend on the model); and terminal, canonical or log canonical **at a point** `P` when the inequality
holds for the exceptional `E` with centre the closure of `P`. McQuillan weights a boundary by `ε`, a
different convention not used here. Prove: for `F = T_X`, `ε(E) = 1` for every `E` (9.1), so the log
terminal and log canonical conditions are the klt and lc inequalities `a > −1`, `a ≥ −1` of §9.10a, which
that section imposes on every prime divisor of every normal birational model and this one on the
exceptional divisors only; the terminal and canonical conditions have no counterpart in §9.10a. At a
point of codimension at most one, and on `X` of dimension at most one, the conditions are empty.

*Needs:* 9.1, 11.1; MultiplierIdealsOfPairsAndPointSeparation §9.10a.

**Checks.**

- The radial foliation `O·(x∂_x + y∂_y)` on `𝔸²` has `a(E) = −1 = −ε(E)` for the first blow-up: log
  canonical there, not log terminal, not canonical.
- The saddle `O·(x∂_x − y∂_y)` has `a(E) = 0`, `ε(E) = 0` there: canonical along this `E`, not terminal.
- `F = T_{𝔸²}`: `a(E) = 1 > 0`, terminal along `E`.
- `F = T_{𝔸²}`, `Δ = V(x)`: the blow-up of a point of `V(x)` gives `a(E) = 1 − 1 = 0`, and no exceptional
  divisor has `a(E) < 0`, so `(T_X, Δ)` is canonical, hence log terminal, while `a(V(x); 𝔸², Δ) = −1`
  makes `(𝔸², Δ)` lc and not klt in §9.10a: the two differ by the condition on non-exceptional divisors.

### 11.3 Birational behaviour

Prove:

- *crepant pullback* (Cascini–Spicer 2021, Lemma 2.6): for `p : Y → X` proper birational, `G` the
  transform and `Γ = p^*(K_F + Δ) − K_G`, `a(E, F, Δ) = a(E, G, Γ)` for every prime divisor `E` over `Y`;
- (Druel 2021, Lemma 4.2) for `F` `ℚ`-Gorenstein and `p : Z → X` projective birational: if
  `K_{p⁻¹F} ∼_ℚ p^*K_F + E` with `E` effective and `p`-exceptional and `p⁻¹F` is canonical, then `F` is
  canonical; if `K_{p⁻¹F} ∼_ℚ p^*K_F`, then `F` is canonical iff `p⁻¹F` is. Route: for `p_1 : Z_1 → Z`,
  the difference of the discrepancy divisors is `p_1`-exceptional, as in Druel's proof.

*Needs:* 11.1, 11.2; MultiplierIdealsOfPairsAndPointSeparation §9.10a.

**Checks.**

- For the blow-up `p` of the origin of `𝔸²` and the saddle foliation, `K_{p⁻¹F} = p^*K_F` near `E`
  (`a(E) = 0`), so the second clause applies.
- For the same blow-up and the radial foliation `F = O·(x∂_x + y∂_y)`, `Δ = 0`: `K_G = p^*K_F − E`
  (11.1), so `Γ = E`, and for `E` itself, a prime divisor of `Y`, `a(E, G, Γ) = −coeff_E Γ = −1 = a(E, F, 0)`,
  as crepant pullback asserts; adding the strict transform of the boundary to the definition of 11.1
  would give `a(E, G, Γ) = 0` here.

### Examples

At the origin of `𝔸²`, the saddle `x∂_x − y∂_y` gives discrepancy `0` on the first blow-up, the radial field
`−1` with a non-invariant exceptional curve, and `T_{𝔸²}` gives `1`.

### Dependencies

Layers 7–9; MultiplierIdealsOfPairsAndPointSeparation §9.10a; AlgebraicModuliForArithmeticGeometryPartII
§0.7.

## Downstream consumers

- A second part, *AlgebraicFoliations, Part II* (below, Scope and ownership), would build on Layers 4, 9
  and 11: the criteria for foliations by curves and Seidenberg's reduction theorem on surfaces.
- Roadmaps on the reduction of singularities of foliations in codimension one and in dimension three, and
  on the minimal model programme of foliated varieties, would start from Layers 7–11.
- Resolution roadmaps can use 2.2 and 9.2–9.4 (vector fields on normalisations and blow-ups); roadmaps on
  free divisors and hyperplane arrangements, Layer 10; roadmaps on singular differential equations,
  Layers 4 and 5.

## Scope and ownership

This roadmap owns: stabilisers and extensions of derivations as stated in Layer 0; ideals stable under
higher derivations and their associated primes and primary decompositions (Layer 1); derivations and
almost integral closure (Layer 2); the splitting of complete local rings along a parameter (Layer 3); the
formal Jordan decomposition and formal normal forms of derivations (Layers 4–5); the saturation of
quasi-coherent subsheaves of torsion-free sheaves on integral schemes (Layer 6) in this generality:
VectorBundlesAndIsocrystals defines the saturation of a coherent subsheaf of a bundle on its curve
(Degree, saturation and Harder–Narasimhan theory, "Saturation and torsion degree on the geometric
curve"), the case of 6.1 with `X` that regular curve and `E` locally free, and agrees with 6.1 there
(6.1, last Check); SchemeAndStackFoundations §0.6 has duals and reflexive hulls, not saturation;
foliations on integral schemes, their birational form, canonical class, conormal description and pullback
(Layers 7–8); invariant subschemes and the singular loci of foliations (Layer 9); logarithmic vector fields
and forms along a reduced divisor (Layer 10); discrepancies and singularity classes of foliated pairs
(Layer 11).

It leaves to named roadmaps:

- Hasse–Schmidt derivations as a theory: JetSchemesAndArcSpaces §0.2. Radical and minimal primes of a
  derivation-stable ideal in a Noetherian `ℚ`-algebra, and the Lie derivative on Kähler differentials:
  NashBlowups §§4.2–4.3 (1.2 states the higher-derivation form). The formal inverse function theorem:
  FormalLagrangeInversion §§3.1–3.2. Formal coordinates and derivations in one variable:
  FormalLaurentPuiseux §§1.4, 1.6. The differentials and Cartan calculus of a function field:
  DiophantineApproximationAndTranscendence §§5.4, 5.6. Reflexive sheaves: SchemeAndStackFoundations
  §0.6. Factoriality of regular local rings: PurityForFlatCohomology §7.4. Pullback of function fields
  along rational maps: DynamicalDegreesOfRationalMaps §1.1. The log de Rham complex:
  AlgebraicModuliForArithmeticGeometry §9.10 with CrystallineCohomology §CR.5.1. Logarithmic forms
  along a normal crossing divisor, there the sheaf of 10.1, and their comparison with
  `logDeRhamComplex` in the strict case: LogCalabiYauPairs §1.2. Discrepancies of pairs and pullback of
  `ℚ`-Cartier divisors: MultiplierIdealsOfPairsAndPointSeparation §9.10a and
  AlgebraicModuliForArithmeticGeometryPartII §0.7.
- The openwise bracket of vector fields on an arbitrary scheme and the restricted `p`-th power:
  K3Surfaces §0.2 and PCurvature §§0.2–0.3. On an integral scheme this roadmap uses the commutator of
  `Der_k(K)` (7.1), which agrees with it.
- Foliations of smooth manifolds: Tau Ceti `TauCeti.Foliation`, DifferentialGeometry Layer 4
  (distributions, Frobenius and leaves) and GeometricTopology Layer 10 (foliations of 3-manifolds).
  Integral closure of ideals: IntegralClosureOfIdealsAndReductions Layer 1; this roadmap treats the
  integral closure of rings under derivations only (Layer 2). Resolution of singularities of schemes:
  ResolutionOfSingularitiesCharacteristicZero Layers 5 and 7. Differential modules over differential
  rings: PadicDifferentialEquationsAndRigidCohomology Layer RD.1.
- Out of scope: `p`-closed foliations and purely inseparable quotients; the analytic theory
  (convergence of normalising coordinates, holonomy, indices); the formal Frobenius theorem (Matsumura
  1986, Theorem 30.1).

**A second part.** The singularity theory that rests on Layers 4, 9 and 11 is outside this roadmap;
a second part, *AlgebraicFoliations, Part II*, starting where this roadmap stops, would contain:
Seidenberg's reduction theorem for foliations by curves on smooth surfaces in characteristic zero,
after finitely many blow-ups at non-reduced singular points (Seidenberg 1968; Mattei–Moussu 1980,
Appendice I, Théorèmes 2 and 3, whose route needs the formal intersection multiplicity of plane curve
germs and Noether's blow-up formula); the criteria for foliations by curves (terminal at a closed point
iff outside `Sing⁺`, Cascini–Spicer 2025, Lemma 2.9, whose proof refers to Bogomolov–McQuillan 2016,
Lemmas I.1.3 and I.2.1; log canonical at a singular point iff the linear part is not nilpotent,
McQuillan 2008, Fact I.1.8, with McQuillan–Panazzolo 2013, Fact I.ii.4 and Cascini–Spicer 2025,
Proposition 2.16); McQuillan 2008, Facts I.1.6, I.1.9 (with McQuillan–Panazzolo 2013, Fact III.i.3),
I.1.12, Triviality I.1.11 and §I.2 (Facts I.2.1, I.2.4, I.2.8, I.2.9, Corollary I.2.2, Observation
I.2.6, with Counterexamples I.2.10–I.2.11 in positive characteristic); the foliated Riemann–Hurwitz
formula and finite covers (Cascini–Spicer 2025, Proposition 2.2 and Lemma 2.8; Druel 2021, Lemma 3.4);
regular and weakly regular Gorenstein foliations being canonical (Araujo–Druel 2013, Lemma 3.10; Druel
2021, Lemma 5.9 and Example 5.11); the invariance of the components of `Sing F` (Druel 2021, Lemma
3.5); non-dicriticity of canonical foliations by curves (Cascini–Spicer 2025, Lemma 2.6, with
McQuillan–Panazzolo 2013, Corollary III.i.4); and the formal normal forms of reduced points (Cano 2004,
Introduction, p. 911).

## Exact supplier contracts

### From Mathlib

- `Derivation`, `Derivation.commutator_apply` and the `LieRing` structure on `Derivation R A A`;
  `LieRinehartSubalgebra`, `LieRinehartAlgebra`.
- `KaehlerDifferential`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`, `Algebra.FormallyEtale`.
- `MvPowerSeries.pderiv`, `MvPowerSeries.subst`, `PowerSeries`, the instance `IsNoetherianRing R⟦X⟧`,
  `AdicCompletion`, `IsAdicComplete`.
- `Module.End.exists_isNilpotent_isSemisimple` and `Module.End.isNilpotent_isSemisimple_unique` (perfect
  field), `Module.End.maxGenEigenspace`.
- `IsAlmostIntegral`, `completeIntegralClosure`, `completeIntegralClosure_eq_integralClosure`,
  `integralClosure`.
- `associatedPrimes`, `IsLasker`, `Submodule.IsMinimalPrimaryDecomposition`,
  `Submodule.IsMinimalPrimaryDecomposition.image_radical_eq_associated_primes`, `Ideal.IsPrimary`,
  `Ideal.radical`, `Ideal.minimalPrimes`; `Submodule.associatedPrimes`, the primes of the form
  `√(I : x)`, which for Noetherian `A` are the associated primes of `A/I`.
- `Scheme.RationalMap`, `IsTranscendenceBasis`.
- `Scheme.Modules`, `SheafOfModules.Submodule` (a submodule of the underlying presheaf of modules whose
  membership is local, with its complete lattice structure and `SheafOfModules.Submodule.toSheafOfModules`),
  `SheafOfModules.IsQuasicoherent`: the carriers of the submodules of Layer 6.
- For the statements of `Suggested.lean`: `PowerSeries.coeff`, `PowerSeries.constantCoeff`,
  `PowerSeries.C`, `PowerSeries.X`; `MvPowerSeries.coeff`, `MvPowerSeries.constantCoeff`,
  `MvPowerSeries.C`, `MvPowerSeries.X`; `IsLocalRing.maximalIdeal`, `IsLocalRing.ResidueField`,
  `IsFractionRing`, `PerfectField`; `Submodule.mapQ` and `Submodule.restrictScalars` for the endomorphism
  of `O/mʲ` induced by a `k`-linear map preserving `mʲ`, `Module.End.IsSemisimple`, `IsNilpotent`;
  `Matrix.charpoly`, `Polynomial.Splits` (a product of linear factors over the base field),
  `Matrix.det`; `Algebra.FiniteType`, `Algebra.EssFiniteType`, `Algebra.FormallySmooth` (lifting along
  square-zero ideals), `Module.Free`, `Module.Basis`, `Associated`, `Ideal.IsRadical`.

### From Tau Ceti

- `TauCeti.stableDerivations`, `TauCeti.mem_stableDerivations`, `TauCeti.mem_stableDerivations_mul`,
  `TauCeti.mem_stableDerivations_pow`, `TauCeti.derivationEquivDerivationLieAlgebra`
  (`TauCeti/Algebra/Lie/Derivation/`).
- `Derivation.extendOfIsLocalization` with its uniqueness `IsLocalization.eq_of_leibniz`,
  `Derivation.continuous_adic`, `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`,
  `Derivation.apply_eq_zero_of_isAlgebraic` (for a domain of characteristic zero),
  `Derivation.liftQuotient` (for a derivation vanishing on the ideal), `Derivation.leibniz_det`
  (Jacobi's formula `D(det M) = tr(adj M · D(M))`) (`TauCeti/RingTheory/Derivation/`);
  `MvPowerSeries.pderiv_subst`.
- `LieDerivation.exists_isNilpotent_isSemisimple` (the Lie analogue of 4.3).
- `TauCeti.Algebra.conductor`, `TauCeti.Algebra.mem_conductor_iff`;
  `AlgebraicGeometry.Scheme.Hom.conductor`, `AlgebraicGeometry.Scheme.Hom.conductor_ideal`.
- `AlgebraicGeometry.Scheme.relativeDifferentials`, `AlgebraicGeometry.Scheme.relativeDifferentialsHomEquiv`,
  `TauCeti.AlgebraicGeometry.relativeDifferentialsSectionsEquiv`,
  `AlgebraicGeometry.Scheme.relativeDifferentialsStalkEquiv`,
  `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`, `SheafOfModules.dual`;
  `TauCeti.SheafOfModules.Submodule.homOfLE`, the inclusion of one submodule of a sheaf of modules in a
  larger one.
- `TauCeti.AlgebraicGeometry.IsNormalScheme`, `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`,
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`,
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup`.
- `TauCeti.fittingIdeal`, the `j`-th Fitting ideal of a finite module, computed from any presentation
  by a free module of finite rank as the ideal of minors of size `n − j` of the relations
  (`TauCeti.fittingIdeal_eq_minorsIdeal_ker`); `Suggested.lean` imports it from
  `TauCeti.RingTheory.FittingIdeal.Basic`. `TauCeti.IsRegularLocalRing.free_of_isReflexive`.

### From TauCetiRoadmap.JetSchemesAndArcSpaces

§0.2: infinite-order Hasse–Schmidt derivations `A → A` over a base ring, their description as algebra maps
`A → A⟦u⟧`, and the exponential `(δᵏ/k!)` of a derivation over a `ℚ`-algebra.

### From TauCetiRoadmap.NashBlowups

§4.2: the Lie derivative `L_∂` on `Ω_{A/k}` for a `k`-derivation of a `k`-algebra, with
`L_∂(a·db) = ∂(a)db + a·d(∂b)`. §4.3: radical and minimal primes of a derivation-stable ideal in a Noetherian
`ℚ`-algebra. §4.4: in characteristic zero, a reduced scheme pure of dimension `d` locally of finite type is
smooth iff `Ω_{X/k}` has a locally free quotient of rank `d`.

### From TauCetiRoadmap.DiophantineApproximationAndTranscendence

§5.4: for a finitely generated extension `E/C` in characteristic zero, the differentials of a transcendence
basis form an `E`-basis of `Ω_{E/C}`. §5.6: the de Rham differential on `∧ⁿ Ω_{B/A}`, the contraction, the Lie
derivative `lieDerivativeOneForm`, `lieDerivativeOneForm_eq_cartan` and `lieDerivativeOneForm_evaluate`.

### From TauCetiRoadmap.FormalLagrangeInversion

§3.1: the Jacobian matrix at `0` and the chain rule. §3.2: the formal inverse function theorem over a
commutative ring (series with zero constant coefficients have a two-sided compositional inverse iff
their Jacobian matrix at `0` is invertible).

### From TauCetiRoadmap.FormalLaurentPuiseux

§1.4: formal coordinates and automorphisms of `K⟦t⟧`. §1.6: derivations of `K⟦t⟧` and their continuity.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.6: `Scheme.Modules.IsReflexive`, `IsReflexive.dual`, `reflexiveHull`, `reflexiveHull.unit`,
`reflexive_extension_normal`. §0.30: normal schemes. §3.4: Weil divisors of rational sections. §4.17: strict
normal crossings divisors.

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4: a regular local ring is a unique factorization domain.

### From TauCetiRoadmap.DynamicalDegreesOfRationalMaps

§1.1: the pullback `f^* : K(Y) → K(X)` of a dominant rational map of varieties (integral, separated and
of finite type) and its functoriality.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§9.10: SNC relative to `k` and `logDeRhamComplex X D`, with its degree-one module free on `dx_i/x_i` and `dx_j`
on a relative chart.

### From TauCetiRoadmap.LogCalabiYauPairs

§1.2: for a normal crossing divisor `D` relative to `k` on a smooth variety, the sheaf `Ω^p_X(log D)`
of rational forms `η` with `fη` and `f·dη` regular for a local equation `f` of `D`, and, for `D`
strict, its identification as a subcomplex of the rational forms with `logDeRhamComplex X D`, in every
characteristic. §7.8 is cited only in a remark at the end of 10.3 (its definition of `T_Y(−log D)` as
the dual of `Ω¹_Y(log D)`), which no target uses; nothing is consumed from it.

### From TauCetiRoadmap.CrystallineCohomology

§CR.5.1: log differentials and the log de Rham complex of the divisorial log structure (through
AlgebraicModuliForArithmeticGeometry §9.10).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§0.7: `ℚ`-Cartier Weil divisors on normal Noetherian integral schemes and injectivity of the Cartier-to-Weil
map.

### From TauCetiRoadmap.MultiplierIdealsOfPairsAndPointSeparation

§9.10a: the pullback `f^*` of `ℚ`-Cartier Weil divisors along proper birational morphisms of normal
varieties over a field of characteristic zero, its independence of choices, the canonical divisor of a
rational top form, and discrepancies `a(E; X, Δ)` depending only on the valuation of `E`.

### From TauCetiRoadmap.K3Surfaces

§0.2: the openwise commutator of vector fields in characteristic `p`, compared in 7.1.

## References

- [seidenberg1966] A. Seidenberg, Derivations and integral closure, Pacific J. Math. 16 (1966), 167–173.
- [seidenberg1967] A. Seidenberg, Differential ideals in rings of finitely generated type, Amer. J. Math. 89
  (1967), 22–42.
- [seidenberg1968] A. Seidenberg, Reduction of singularities of the differential equation `A dy = B dx`, Amer.
  J. Math. 90 (1968), 248–269.
- [zariski1965] O. Zariski, Studies in equisingularity I, Amer. J. Math. 87 (1965), 507–536.
- [brownKuan1972] W. C. Brown, W.-E. Kuan, Ideals and higher derivations in commutative rings, Canad. J. Math.
  24 (1972), 400–415.
- [matsumura1986] H. Matsumura, Commutative ring theory, Cambridge University Press, 1986.
- [martinet1981] J. Martinet, Normalisation des champs de vecteurs holomorphes (d'après A.-D. Brjuno),
  Séminaire Bourbaki 1980/81, exposé 564.
- [mcquillan2008] M. McQuillan, Canonical models of foliations, Pure Appl. Math. Q. 4 (2008), 877–1012.
- [mcquillanPanazzolo2013] M. McQuillan, D. Panazzolo, Almost étale resolution of foliations, J. Differential
  Geom. 95 (2013), 279–319.
- [araujoDruel2013] C. Araujo, S. Druel, On Fano foliations, Adv. Math. 238 (2013), 70–118; arXiv:1112.4512
  (numbering of the arXiv version).
- [druel2021] S. Druel, Codimension one foliations with numerically trivial canonical class on singular
  spaces, Duke Math. J. 170 (2021), 95–203; arXiv:1809.06905 (numbering of the arXiv version).
- [cascSpicer2021] P. Cascini, C. Spicer, MMP for co-rank one foliations on threefolds, Invent. Math. 225
  (2021), 603–690; arXiv:1808.02711 (numbering of the arXiv version).
- [cascSpicer2025] P. Cascini, C. Spicer, On the MMP for rank one foliations on threefolds, Forum Math. Pi 13
  (2025), e20; arXiv:2012.11433 (numbering of the arXiv version).
- [bogomolovMcQuillan2016] F. Bogomolov, M. McQuillan, Rational curves on foliated varieties, Simons
  Symposia, Springer (2016), 21–51.
- [saito1980] K. Saito, Theory of logarithmic differential forms and logarithmic vector fields, J. Fac. Sci.
  Univ. Tokyo 27 (1980), 265–291.
- [cano2004] F. Cano, Reduction of the singularities of codimension one singular foliations in dimension
  three, Ann. of Math. 160 (2004), 907–1011.
- [canoRocheSpivakovsky2014] F. Cano, C. Roche, M. Spivakovsky, Reduction of singularities of
  three-dimensional line foliations, RACSAM 108 (2014), 221–258; arXiv:1009.1348 (numbering of the
  arXiv version).
- [rebeloReis] J. C. Rebelo, H. Reis, On resolution of 1-dimensional foliations on 3-manifolds,
  arXiv:1712.10286v3 (2020).
- [matteiMoussu1980] J.-F. Mattei, R. Moussu, Holonomie et intégrales premières, Ann. Sci. ÉNS (4) 13
  (1980), 469–523.
- [stacksDivisors] The Stacks Project, Chapter 31 (Divisors), Sections 31.11–31.12 and 31.33.
