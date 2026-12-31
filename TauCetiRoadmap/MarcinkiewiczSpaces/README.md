# Roadmap: Marcinkiewicz spaces and the Grothendieck property

**Summary.** Build distribution functions and decreasing rearrangements on measure spaces, the
weak Lebesgue and Marcinkiewicz Banach lattices defined from them, and the Banach lattice
criteria that decide when these spaces are Grothendieck. A Banach space is Grothendieck if every
weak-star convergent sequence in its dual converges weakly to the same limit. For a positive,
concave gauge `ψ`, the Marcinkiewicz space on a finite Lebesgue interval `(0, γ)` is Grothendieck
exactly when, for some `s > 1`, the lower limit of `ψ(st)/ψ(t)` as `t → 0⁺` is strictly greater
than one. On the half-line the same lower limit must also be strictly greater than one as
`t → ∞`. The sufficient conditions transfer to every sigma-finite measure space and give Lotz's
theorem that weak `L^p` is Grothendieck for every sigma-finite measure and `1 < p < ∞`.

BanachSpaceTheory supplies the bidual and Goldstine's theorem, the Eberlein–Šmulian theorem,
weakly compact operators and Gantmacher's theorem, and the representation of the dual of `C(K)`
by regular measures. SchattenClassesAndSchurMultipliers supplies Sierpiński's theorem, and
VonNeumannAlgebras supplies the probability classification, and BochnerSpaces supplies the
quotient of finite-measure sets. Mathlib supplies measures, the layer-cake formula,
almost-everywhere quotients, and normed lattices with a solid norm. The rearrangement built here is the commutative case of the
generalized singular values of NoncommutativeIntegration.

Layer 1 builds distribution functions and decreasing rearrangements. Layer 2 builds Banach
function spaces, full symmetry, and the Marcinkiewicz and weak `L^p` spaces. Layer 3 builds
Grothendieck spaces, the order structure on the dual of a Banach lattice, and the criteria of
Kühn and Lotz. Layer 4 proves the endpoint criteria on Lebesgue intervals and transfers them to
sigma-finite measure spaces.

## Conventions

- Rearrangements act on functions `f : X → ℝ≥0∞`. For a real-valued `f` they act on `‖f‖ₑ`.
  The distribution function is `d_f(s) = μ {x | s < f x}` for `s : ℝ≥0∞`. The decreasing
  rearrangement is `f*(t) = inf {s | d_f(s) ≤ t}` for real `t`, where `t` is read in `ℝ≥0∞`
  through `ENNReal.ofReal`. Only `t > 0` is used. Integrals of `f*` are lower Lebesgue
  integrals over `Ioc 0 t` or `Ioi 0` in `ℝ` with `volume`.
- A measure is *atomless* if no measurable set is a `MeasureTheory.Measure.IsAtom`, as in
  SchattenClassesAndSchurMultipliers §7.1. For sigma-finite measures this implies
  `MeasureTheory.NullSingletonClass`. The countable–cocountable probability measure on an
  uncountable set has null singletons and has an atom, namely the whole space.
- All function spaces are subspaces of the almost-everywhere quotient `X →ₘ[μ] ℝ` and carry the
  pointwise almost-everywhere order.
- A gauge is a function `ψ : ℝ → ℝ` that is positive and concave on `(0, ∞)`. Only its values
  on `(0, ∞)` matter, and on a space of finite total mass `γ` only its values on `(0, γ)`
  matter. The value `ψ(0⁺)` may be positive. The Marcinkiewicz norm is
  `‖f‖_{M_ψ} = sup_{t > 0} (1 / ψ(t)) ∫₀ᵗ f*(u) du`. Write `M_ψ(s, t) = ψ(st)/ψ(t)`. The weak
  `L^p` gauge is `ψ(t) = t^(1 − 1/p)`.
- A *uniform lower gap* means that there are `s > 1` and `c > 1` with `ψ(st) ≥ c ψ(t)` for
  every `t > 0`. The *gap at zero* means `liminf_{t → 0⁺} M_ψ(s, t) > 1` for some `s > 1`. The
  *gap at infinity* means `liminf_{t → ∞} M_ψ(s, t) > 1` for some `s > 1`.
- Banach lattices are real. A real Banach lattice is a complete `NormedAddCommGroup` with a
  `Lattice` structure, `IsOrderedAddMonoid`, `NormedSpace ℝ`, an ordered scalar action and
  `HasSolidNorm`. Elements `u` and `v` are disjoint when `|u| ⊓ |v| = 0`. A sequence is
  disjoint when its terms are pairwise disjoint.
- A partially ordered set has countable interpolation if, for every increasing sequence
  `(u_n)` and decreasing sequence `(v_n)` with `u_n ≤ v_n` for all `n`, there is some `w`
  with `u_n ≤ w ≤ v_n` for all `n`.
- The continuous dual is Mathlib's `StrongDual`. Weak and weak-star convergence are
  convergence in `WeakSpace` and in `WeakDual`.

## Layer 1: Distribution functions and rearrangements

### 1.1 Distribution and inversion

Define `d_f` and `f*` as in the Conventions. Prove that `d_f` is antitone and right
continuous, that `f*` is antitone and right continuous on `(0, ∞)`, and the duality
`f*(t) ≤ s ↔ d_f(s) ≤ t` for every real `t` and every `s : ℝ≥0∞`. Prove monotonicity under
almost-everywhere inequality and invariance under almost-everywhere equality. Prove
`(f + g)*(s + t) ≤ f*(s) + g*(t)` for `s, t ≥ 0`, `(c f)* = c f*` for finite `c`, and
`(f_n)* ↑ f*` when `f_n ↑ f` pointwise. See thesis Definitions 3.7 and 3.10 and
Lemmas 3.8, 3.11, 3.13 and 3.18.

*In Tau Ceti:* the statements of this section except antitonicity of `d_f` on all of `ℝ≥0∞` as a
named theorem, in `TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean`,
`TauCeti/MeasureTheory/Measure/Continuity.lean` and `TauCeti/MeasureTheory/Integral/LayerCake.lean`
(Tau Ceti `main` commit `38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99`): The decreasing rearrangement is
`MeasureTheory.Measure.decreasingRearrangement`
(`MeasureTheory.Measure.decreasingRearrangement_def`). The distribution function restricted to
thresholds `ENNReal.ofReal t` is antitone by `MeasureTheory.Measure.antitone_measure_ofReal_lt`, and
the distribution function on all of `ℝ≥0∞` is right continuous by
`MeasureTheory.Measure.continuousWithinAt_Ici_measure_setOf_lt`. The rearrangement is antitone by
`MeasureTheory.Measure.antitone_decreasingRearrangement` and right continuous by
`MeasureTheory.Measure.continuousWithinAt_decreasingRearrangement`. The duality is
`MeasureTheory.Measure.decreasingRearrangement_le_iff`, with the strict inequality form
`MeasureTheory.Measure.lt_decreasingRearrangement_iff`. Monotonicity and invariance almost
everywhere are `MeasureTheory.Measure.decreasingRearrangement_mono_ae` and
`MeasureTheory.Measure.decreasingRearrangement_congr_ae`. The shifted sum bound and scalar
multiplication are `MeasureTheory.Measure.decreasingRearrangement_add_le` and
`MeasureTheory.Measure.decreasingRearrangement_const_mul`, the latter for every `c : ℝ≥0∞`. Monotone
limits are `MeasureTheory.Measure.tendsto_decreasingRearrangement_of_monotone` and
`MeasureTheory.Measure.decreasingRearrangement_iSup`.

*Needs:* Mathlib measure continuity and the order on `ℝ≥0∞`.

### 1.2 Equimeasurability and preservation of the integral

Prove equimeasurability: for every `s`, the Lebesgue measure of `{t > 0 | s < f*(t)}`
equals `d_f(s)`. Deduce `∫_{(0,∞)} f* = ∫ f dμ` for measurable `f` and any measure `μ`.
Apply Mathlib's layer-cake identity to finite truncations and pass to the limit by
monotone convergence for extended-valued functions. See thesis Lemma 3.12.

*In Tau Ceti:* all of this section, in `TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean`
and `TauCeti/Analysis/SpecialFunctions/Pow/Integral.lean` (Tau Ceti `main` commit
`38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99`): Equimeasurability is
`MeasureTheory.Measure.volume_restrict_setOf_lt_decreasingRearrangement`, and preservation of the
integral is `MeasureTheory.Measure.lintegral_decreasingRearrangement`, deduced from
`MeasureTheory.Measure.lintegral_rpow_decreasingRearrangement` by applying the layer-cake identity
`TauCeti.lintegral_rpow_eq_lintegral_meas_ofReal_lt_mul` to both functions.

*Needs:* §1.1 and Mathlib’s layer-cake API.

### 1.3 Truncation and subadditivity

For any measure `μ`, measurable `f` and `t ≥ 0`, prove
`∫_{(0,t]} f* = inf_{c : ℝ≥0∞} (∫ (f − c)₊ dμ + t c)`, with truncated subtraction.
For finite `c`, layer cake expresses the objective as `t c + ∫_{(c,∞)} d_f(a) da`,
and the left side as `∫_{(0,∞)} min(t, d_f(a)) da`. For `t > 0`, the threshold
`c = f*(t)` switches the minimum from `t` to `d_f`, giving equality. If this
threshold is infinite, both sides are infinite. For `t = 0`, choose `c = ∞`.
Deduce subadditivity of the integrated rearrangement for measurable `f` and `g` by using
the sum of their thresholds and `(f + g − (a + b))₊ ≤ (f − a)₊ + (g − b)₊`.
See thesis Lemmas 3.17 and 3.26.

*In Tau Ceti:* the statements of this section except the two layer-cake expressions in terms of
`d_f`, in `TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean` and
`TauCeti/MeasureTheory/Integral/LayerCake.lean` (Tau Ceti `main` commit
`38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99`): For
`MeasureTheory.Measure.integratedDecreasingRearrangement`
(`MeasureTheory.Measure.integratedDecreasingRearrangement_apply`), the infimum formula is
`MeasureTheory.Measure.integratedDecreasingRearrangement_eq_iInf_lintegral_sub`, combining the bound
`MeasureTheory.Measure.integratedDecreasingRearrangement_le_lintegral_sub` with attainment at `c =
f*(t)`, `MeasureTheory.Measure.integratedDecreasingRearrangement_eq_lintegral_sub`. The latter holds
without a finiteness assumption on `f*(t)`;
`MeasureTheory.Measure.mul_decreasingRearrangement_le_integratedDecreasingRearrangement` also gives
`t f*(t) ≤ ∫_{(0,t]} f*`, so both sides are infinite for `t > 0` and infinite `f*(t)`. At `t = 0`
the integral vanishes by `MeasureTheory.Measure.integratedDecreasingRearrangement_of_nonpos`.
Subadditivity is `MeasureTheory.Measure.integratedDecreasingRearrangement_add_le`, for arbitrary
functions. These proofs do not use the two intermediate layer-cake expressions `t c + ∫_{(c,∞)}
d_f(a) da` and `∫_{(0,∞)} min(t, d_f(a)) da`; a layer-cake formula for truncated differences under
an s-finite measure is `TauCeti.lintegral_sub_eq_lintegral_measure_sdiff`.

*Needs:* §§1.1–1.2 and Mathlib integration.

### 1.4 Supremum over sets of prescribed measure

On an atomless sigma-finite space, for measurable `f` and finite `0 ≤ t ≤ μ(X)`, prove
that `∫_{(0,t]} f*` is the supremum of `∫_A f dμ` over measurable sets `A` of measure `t`.
Use Sierpiński's theorem from SchattenClassesAndSchurMultipliers §7.1 to split level sets
in finite-measure pieces. See thesis Proposition 3.24.

*Needs:* §1.3 and SchattenClassesAndSchurMultipliers §7.1.

### 1.5 Checks

The indicator of a measurable set of measure `m` rearranges to the indicator of
`(0, m)` on `(0, ∞)`: equal to one for `0 < t < m` and to zero for `t ≥ m`. On a single atom
of mass one no measurable set has measure `1/2`, although the integrated rearrangement of the
constant one up to `1/2` is `1/2`, so the hypothesis that the space be atomless cannot be
dropped. On one point of infinite mass with `f = 1`, integrate up to `t = 1`. The
truncation objective is infinite for `c < 1` and equals `c` for finite `c ≥ 1`, so both
sides of §1.3 equal one.

*Needs:* §§1.1–1.4.

## Layer 2: Banach function spaces and Marcinkiewicz spaces

### 2.1 Function norms and the Fatou property

Define a function norm `ρ` on measurable `f : X → ℝ≥0∞`: `ρ(f) = 0` iff `f = 0` almost
everywhere, `ρ(f + g) ≤ ρ(f) + ρ(g)`, `ρ(c f) = c ρ(f)` for finite `c ≥ 0`, and `ρ(f) ≤ ρ(g)`
when `f ≤ g` almost everywhere. Say that `ρ` has the Fatou property when `f_n ↑ f` pointwise
implies `ρ(f_n) ↑ ρ(f)`. Define `E_ρ(μ)` as the subspace of `X →ₘ[μ] ℝ` of classes `f` with
`ρ(‖f‖ₑ) < ∞`, normed by `ρ(‖f‖ₑ)`. Prove that a measurable `f : X → ℝ≥0∞` with
`ρ(f) < ∞` is finite almost everywhere. Indeed, on `A = {f = ∞}` one has
`n ρ(1_A) ≤ ρ(f)` for every positive integer `n`, so `ρ(1_A) = 0` and `μ(A) = 0`.
Prove that `E_ρ(μ)` is a normed lattice with solid norm and is complete when `ρ` has
the Fatou property. For countable interpolation, take the pointwise supremum `w` of
the increasing sequence using representatives on a common conull set. Since
`u₁ ≤ w ≤ v₁`, solidity and `|w| ≤ |u₁| ⊔ |v₁|` show that `w ∈ E_ρ(μ)` for any
function norm. See thesis Definitions 3.1 and 3.3 and Lemmas 3.2 and 3.4.

*Needs:* Mathlib `MeasureTheory.AEEqFun` and the countable interpolation convention.

### 2.2 Full symmetry and transport of the norm

Say that `ρ` is fully symmetric when `∫_{(0,t]} g* ≤ ∫_{(0,t]} f*` for every `t > 0` implies
`ρ(g) ≤ ρ(f)`. A fully symmetric function norm on Lebesgue measure on `(0, γ)` defines a norm
on every sigma-finite space of total mass `γ` through `f ↦ ρ(f*)`. Write `E(0, γ)` and `E(μ)`
for the resulting spaces. See thesis Definition 3.21.

*Needs:* §§1.1–1.3 and §2.1.

### 2.3 The Marcinkiewicz norm

Prove that the Marcinkiewicz norm is a fully symmetric function norm with the Fatou property,
so that `M_ψ(μ)` is a Banach lattice. Prove that `‖f‖'_{M_ψ} = sup_{t > 0} t f*(t) / ψ(t)`
satisfies `‖f‖' ≤ ‖f‖_{M_ψ}`, using monotonicity of `f*`. See thesis Definition 3.28
and Lemma 3.31.

*Needs:* §§1.1–1.3 and §§2.1–2.2.

### 2.4 Dilation gaps, the gauge integral and norm comparison

Develop the gauge conditions. `M_ψ(s, t) ≥ 1` for all `s > 1` and `t > 0`. A uniform lower
gap holds iff some `s > 1` has `inf_{t > 0} M_ψ(s, t) > 1`. If it holds for one `s > 1`, it holds
for every `s > 1` with a possibly different gap constant. Each endpoint gap also holds
for every dilation once it holds for one. For `1 < s′ < s`, concavity gives
`ψ(s′t) − ψ(t) ≥ ((s′ − 1)/(s − 1)) (ψ(st) − ψ(t))` for every `t > 0`. Divide by
`ψ(t)` and take the lower limit at the endpoint in question. For `s′ ≥ s`, use
monotonicity. The uniform gap holds iff both endpoint gaps hold, and iff there are
`C > 0` and `0 < α < 1` with
`ψ(λt) ≤ C λ^α ψ(t)` for `0 < λ ≤ 1` and `t > 0`. Under a uniform lower gap,
`∫_{(0,t]} ψ(u)/u du ≤ ((s − 1) c / (c − 1)) ψ(t)` for every `t > 0`. Conversely, if this
integral is at most `C ψ(t)` for every `t > 0`, then a uniform lower gap holds. See thesis
Lemmas 3.29, 3.30 and 3.32.

With the integral estimate established, deduce
`‖f‖_{M_ψ} ≤ ((s − 1) c / (c − 1)) ‖f‖'_{M_ψ}` by integrating
`f*(u) ≤ ‖f‖'_{M_ψ} ψ(u)/u`. See thesis Lemma 3.31.

*Needs:* §2.3, the gauge conventions and Mathlib concavity and integration.

### 2.5 Weak Lebesgue spaces

Define the weak `L^p` quasi-norm `‖f‖_{p,∞} = sup_{t > 0} t^(1/p) f*(t)` for `1 < p < ∞`.
Prove that it equals `sup_{s > 0} s d_f(s)^(1/p)` and satisfies the quasi-triangle
inequality with constant `2^(1/p)`. Prove that for `ψ(t) = t^(1 − 1/p)`,
`‖f‖_{p,∞} ≤ ‖f‖_{M_ψ} ≤ (p / (p − 1)) ‖f‖_{p,∞}`, so that the weak `L^p` space is `M_ψ(μ)`
with an equivalent norm. See thesis Definition 3.6 and Lemmas 3.9, 3.14 and 3.20.

*Needs:* §§1.1–1.3 and §§2.3–2.4.

### 2.6 Checks

For an indicator of measure `m`, `‖f‖_{p,∞} = m^(1/p)`. The power gauge has a
uniform lower gap and the constant gauge has none. For `ψ(t) = min(t, 1)` the gap at zero
holds and the gap at infinity fails. For `ψ(t) = 1 + t` the gap at zero fails. On `(0, γ)`
with `γ ≤ 1`, `ψ(t) = min(t, 1)` gives `‖f‖_{M_ψ} = ‖f‖_∞`. On `(0, ∞)` it gives a norm
equivalent to `max(‖f‖₁, ‖f‖_∞)`. On a finite interval, `ψ(t) = 1 + t` gives a norm
equivalent to `‖f‖₁`.

*Needs:* §§1.1–1.2 and §§2.3–2.5.

## Layer 3: Grothendieck spaces and Banach lattices

### 3.1 The Grothendieck property and separable reduction

Define the Grothendieck property of a normed space over `RCLike 𝕜` by sequences in
`StrongDual 𝕜 E`: weak-star convergence to `x'` implies weak convergence to `x'`. Prove that
a Banach space `E` is Grothendieck iff every bounded operator `E → C₀(ℕ, 𝕜)` is weakly
compact in the sense of `ContinuousLinearMap.IsWeaklyCompact`. Prove that the Grothendieck
property passes from a Banach space to its image under a surjective bounded operator onto a
Banach space, and to closed complemented subspaces. Prove that a Banach space is Grothendieck
when every sequence of it lies in a closed Grothendieck subspace. See thesis Lemma 1.25,
Theorem 1.27, Lemma 1.28, Corollary 1.29 and Lemma 1.30.

*Needs:* BanachSpaceTheory B1–B2, `ContinuousLinearMap.IsWeaklyCompact` and `TauCeti.exists_isWeaklyCompact_apply_eq`.

### 3.2 Checks

A reflexive space is Grothendieck. `C₀(ℕ, 𝕜)` is not Grothendieck: the
coordinate functionals are weak-star null and not weakly null.

*Needs:* §3.1 and BanachSpaceTheory B1.

### 3.3 The Banach lattice dual

Order the dual of a real Banach lattice `E` by its cone of positive functionals, those
nonnegative on the positive cone of `E`. Prove that every bounded functional is the
difference of two positive ones. Prove the Riesz–Kantorovich formulas
`(x' ⊔ y')(u) = sup {x'(v) + y'(u − v) | 0 ≤ v ≤ u}` for `u ≥ 0`, and the corresponding
formula for `⊓`. Prove that they make the dual a Dedekind complete Banach lattice with solid
dual norm, and that `|x'(u)| ≤ |x'|(|u|)`. See thesis §2.1, Definition 2.2 and the
discussion following it.

*Needs:* Mathlib’s continuous dual and the real Banach lattice conventions.

### 3.4 Order continuity of a norm

A Banach lattice has order continuous norm if every decreasing net of positive elements
with infimum zero converges to zero in norm. See thesis §2.1, immediately after
Definition 2.3.

*Needs:* the Banach lattice conventions.

### 3.5 Principal ideals, AL and AM duality, Kakutani representation

Define AL-spaces (`‖u + v‖ = ‖u‖ + ‖v‖` for `u, v ≥ 0`) and AM-spaces
(`‖u ⊔ v‖ = max(‖u‖, ‖v‖)` for `u, v ≥ 0`). For `u ≥ 0` in a Banach lattice, normed by
`‖v‖_u = inf {α > 0 | |v| ≤ α u}`, the principal ideal `{v | ∃ α, |v| ≤ α u}` is an AM-space
with order unit `u`. The dual of an AL-space is an AM-space with order unit given by the
positive linear extension of the norm from the positive cone. Its dual norm is the
order-unit norm. The dual of an AM-space is an AL-space. In Kakutani's representation
theorem, assume the given norm of the AM-space is the order-unit norm `‖·‖_u`, equivalently
that its closed unit ball equals `[−u, u]`. Then the space is isometrically lattice
isomorphic to `C(K, ℝ)` for a compact Hausdorff `K`, with `u` sent to the constant one. See thesis Lemma 2.12 and Theorems 2.13 and 2.14.

*Needs:* §3.3 and Mathlib’s `ContinuousMap` and compactness API.

### 3.6 Disjoint sequences and dual order continuity

For a Banach lattice `E`, the dual has order continuous norm iff every norm-bounded disjoint
sequence in `E` is weakly null. A Grothendieck Banach lattice has a dual with order
continuous norm. In particular, in a Grothendieck Banach lattice every norm-bounded disjoint
sequence is weakly null. A norm-bounded disjoint sequence in a Banach lattice is weakly null
or has a subsequence `(v_n)` with `ε ∑ |a_n| ≤ ‖∑ a_n v_n‖` for some `ε > 0` and all finitely
supported real `(a_n)`. See thesis Theorem 2.7, Proposition 2.22 and Lemma 2.31.

A sufficient condition for weak nullity is a constant `1 ≤ β < 2` such that
`‖u + v‖ ≤ β max(‖u‖, ‖v‖)` for every disjoint pair in `E`. For a disjoint sequence of norm
at most `C`, recursively group consecutive terms into pairs to bound the norm of every
sum of `2^k` terms by `β^k C`. If the sequence is not weakly null, a functional, after
possibly changing sign, is at least some `ε > 0` on a subsequence. Applied to the sums
of its first `2^k` terms, the functional grows at least as fast as `2^k ε`, contradicting
the norm bound. See thesis Lemma 2.8.

*Needs:* §§3.1 and 3.3–3.4, and BanachSpaceTheory B2.

### 3.7 Weak compactness in AL-spaces and the dual of C(K)

Grothendieck's criterion: for compact Hausdorff `K`, a bounded set `A` of the dual of
`C(K, ℝ)` is relatively weakly compact iff, for every disjoint sequence `(f_n)` of norm-one
functions in `C(K, ℝ)`, `sup_{x' ∈ A} |x'(f_n)| → 0`. The Dunford–Pettis criterion in
AL-spaces: a nonempty bounded set `A` of an AL-space is relatively weakly compact iff for every
`ε > 0` there is `u ≥ 0` with `A ⊆ [−u, u] + ε · ball`. Deduce that, in an AL-space, a sequence
of norm-one elements is not relatively weakly compact when it contains `N` pairwise disjoint
terms for every `N`. For a norm-bounded family in finite-measure `L¹`, almost order
boundedness is equivalent to uniform integrability: truncate at a common height for the uniform-integrability-to-order
direction and use absolute continuity of the integral of the order bound for the reverse
direction. This recovers the finite-measure characterization in BanachSpaceTheory §5.7.
See thesis Theorems 2.24 and 2.26, Lemma 2.27 and Corollary 2.29.

*Needs:* §§3.3–3.6 and BanachSpaceTheory B2 and §§5.4 and 5.7.

### 3.8 Dual disjointification and finite norming tests

Dual disjointification: let `(x'_n)` be a sequence of positive functionals on a Banach lattice
`E` that contains `N` pairwise disjoint terms for every `N`. If some `u₀ ≥ 0` and `δ > 0`
satisfy `x'_n(u₀) ≥ δ` for every `n`, then there are a subsequence `(x'_{n_m})`, a disjoint
sequence `(v_m)` in `[0, u₀]` and `ε > 0` with `x'_{n_m}(v_m) ≥ ε` for every `m`. The proof
uses Kakutani's representation of the principal ideal of `u₀`, the AL-space criterion and
Grothendieck's criterion. If `(x'_n)` in the dual of a Banach space `E` satisfies
`c ∑ |a_n| ≤ ‖∑ a_n x'_n‖` for some `c > 0`, then there is `δ > 0` such that for every finite
`F ⊆ ℕ` some `x` of norm one has `x'_n(x) > δ` for all `n ∈ F`. See thesis Lemma 2.32 and
Proposition 2.33.

*Needs:* §§3.3 and 3.5–3.7 and Mathlib Hahn–Banach separation.

### 3.9 Kühn’s theorem

Kühn's theorem: a Banach lattice `E` with the countable interpolation property is
Grothendieck iff its dual has order continuous norm and every weak-star null disjoint sequence
of positive functionals is weakly null. See thesis Theorem 2.21 and de Pagter–Sukochev,
Theorem 4.2.

*Needs:* §§3.1 and 3.3–3.6 and countable interpolation.

### 3.10 Lotz’s theorem

Lotz's theorem: let `E` be a Banach lattice with the countable interpolation property whose
dual has order continuous norm. Let `G` be a set of positive operators `T : E → E` whose
adjoints are lattice homomorphisms of the dual, and let `u₀ ≥ 0` in `E`. Assume that every
`u ∈ E` satisfies `|u| ≤ ‖u‖ T u₀` for some `T ∈ G`. Assume that for every disjoint sequence
`(u_n)` in `[0, u₀]` and every sequence `(T_n)` in `G` there is `v ≥ 0` with `T_n u_n ≤ v` for
all `n`. Then `E` is Grothendieck. See thesis Theorem 2.34, Lotz, Theorem 1, and
de Pagter–Sukochev, Theorem 4.3.

*Needs:* §§3.6 and 3.8–3.9.

## Layer 4: The endpoint criteria and transfer

### 4.1 Rearrangement comparison by isomorphisms modulo null sets

On `(0, γ)` with Lebesgue measure, let `f` be measurable, positive and finite almost
everywhere. For `γ = ∞` also assume `f*(t) → 0` as `t → ∞`, so every positive superlevel
set has finite measure. In either case, the superlevel measures tend to zero as the
level increases, so `f*` is finite for `0 < t < γ`. For every `a > 1`, prove that a
measure-preserving isomorphism `φ` of `(0, γ)` modulo null sets satisfies
`a⁻¹ f ≤ f* ∘ φ ≤ a f` almost everywhere. Match the bands
`a^k < f ≤ a^(k+1)` to the bands of `f*` by equimeasurability and the standard Borel
finite-measure isomorphism on each band. On the half-line, if `f = 1` on `(0,1)` and
`f = 2` elsewhere, `f* = 2` everywhere and the upper inequality fails for `1 < a < 2`.
Composition with a measure-preserving isomorphism preserves rearrangements and gives an
isometric lattice automorphism of `M_ψ(0, γ)` whose adjoint is a lattice automorphism.
Thesis Lemma 4.2 gives the finite-interval comparison. On the half-line,
de Pagter–Sukochev, Lemma 5.5(i), gives `f ≤ 2 f* ∘ φ`, the one-sided estimate
used in §4.2. The band matching above proves the two-sided comparison for general `a > 1`.

*Needs:* §§1.1–1.2, §2.3, §3.3 and Tau Ceti’s standard Borel probability classification.

### 4.2 Uniform-gap sufficiency

Under a uniform lower gap, choose `c₂ > 1` with `ψ(2r) ≥ c₂ ψ(r)` for all `r > 0` by §2.4.
For disjoint `u, v ∈ M_ψ(0, γ)`, put `C = max(‖u‖_{M_ψ}, ‖v‖_{M_ψ})`. For every `t > 0`,
prove `∫₀ᵗ (u + v)* ≤ 2 C ψ(t/2)`. For `C > 0` choose a nonnegative supporting slope
`ℓ` of the concave function `C ψ` at `t/2`. For `w = |u|` and `w = |v|`, integration of the
positive part on the rearranged interval gives
`∫ (w − ℓ)₊ = sup_{r > 0} (∫₀ʳ w* − ℓr) ≤ C ψ(t/2) − ℓt/2`.
Use the truncation formula at threshold `ℓ`. Disjointness gives
`(|u + v| − ℓ)₊ = (|u| − ℓ)₊ + (|v| − ℓ)₊` almost everywhere. The case `C = 0` is immediate.
The estimate uses the global gauge and works on both finite intervals and the half-line.

Dividing by `ψ(t)` gives `‖u + v‖_{M_ψ} ≤ (2/c₂) C`, with `2/c₂ < 2`. Apply the dyadic
sum argument in §3.6 with `β = max(1, 2/c₂)` to obtain weak nullity of bounded disjoint
sequences. The dual norm is therefore order continuous. See thesis Lemmas 2.8 and 3.27
and Theorem 5.1.

Apply Lotz's theorem with `u₀ = 5Ψ`, where `Ψ(t) = ψ(t)/t`, and `G` the set of the
composition operators `T_φ` above. The integral bound for the gauge gives `Ψ ∈ M_ψ`, and
decreasingness gives `f*(t) ≤ ‖f‖_{M_ψ} Ψ(t)`.

For nonzero `f ≥ 0` on the finite interval, or on the half-line with `f*(∞) = 0`, add a
strictly positive function of Marcinkiewicz norm at most `‖f‖_{M_ψ}` before applying the
comparison with `a = 2`. Use a small multiple of `Ψ` on the finite interval or of
`min(Ψ(t), Ψ(1)/t)` on the half-line, which preserves the zero limit of the rearrangement.
The result is `f ≤ 4 ‖f‖_{M_ψ} T_φ Ψ` almost everywhere. On the half-line with
`b = f*(∞) > 0`, apply this bound to `(f − b)₊`, whose rearrangement tends to zero.
Bound `f ∧ b` by `b ≤ ‖f‖_{M_ψ} Ψ` pointwise, using `b ≤ f*`. Composing the
constant's bound with the same `φ` gives the fifth copy of `Ψ` in the domination.

For pairwise disjoint `0 ≤ f_n ≤ u₀`, the level sets of the `f_n` are disjoint up to
null sets. The distribution of `sup_n T_{φ_n} f_n` is bounded by the sum of the
distributions of the `f_n`, hence by the distribution of `u₀`. Thus this supremum is a
common bound in `M_ψ`. Deduce the Grothendieck property, and in particular the weak
`L^p(0, γ)` result for the power gauge. See thesis Theorems 4.3 and 5.5, Lotz, Theorem 2,
and de Pagter–Sukochev, Lemmas 5.4–5.5 and the proof of Theorem 5.6.

*Needs:* §§1.1–1.3, §§2.1 and 2.3–2.5, §§3.3–3.6 and 3.10, and §4.1.

### 4.3 From endpoint gaps to sufficiency

For `γ < ∞`, the gap at zero gives a gauge comparable to `ψ` on `(0, γ)` that has a uniform
lower gap, so `M_ψ(0, γ)` is Grothendieck. For `γ = ∞`, the gaps at zero and at infinity
give a uniform lower gap. See thesis Lemmas 3.32 and 5.4.

*Needs:* §§2.3–2.4 and §4.2.

### 4.4 Necessary limits of the gauge

Prove necessity. If the dual of `M_ψ(0, γ)` has order continuous norm, then `ψ(0⁺) = 0`,
and if moreover `γ = ∞` then `ψ(t) → ∞` as `t → ∞`. Otherwise `M_ψ(0, γ)` contains a
disjoint sequence equivalent to the unit vector basis of `ℓ¹`. See thesis Lemma 5.2.

*Needs:* §2.3 and §3.6.

### 4.5 Disjoint profiles when a required gap fails

For disjoint `h_1, …, h_N` and `τ > 0`, prove
`∑ ∫_{(0,τ]} h_n* ≤ ∫_{(0,Nτ]} (∑ h_n)*`, from the truncation formula. For `γ = ∞` with
`ψ(0⁺) = 0`, let `P` be the decreasing step function equal on each dyadic interval
`(2^k, 2^(k+1)]`, `k ∈ ℤ`, to the slope of `ψ` there. It satisfies `∫_{(0,t]} P ≤ 2ψ(t)` and
`∫_{(0,t]} P ≥ ψ(t)/2` for every `t > 0`. If the uniform lower gap fails, then disjoint
functions with the same rearrangement as `P` form a bounded disjoint sequence whose convex
combinations all have norm at least `1/4`. By Mazur's theorem it is not weakly
null, so by §3.6 the space is not Grothendieck. For `γ < ∞`, put truncated copies of the
profile on disjoint intervals of lengths tending to zero. When the gap at zero fails,
for any convex combination of `N` copies choose `τ` smaller than each selected interval
length with `ψ(Nτ) ≤ 2ψ(τ)`. The integrated-rearrangement bound gives norm at least `1/4`. See thesis
Proposition 5.3 and Lemma 5.4.

*Needs:* §§1.1 and 1.3, §2.3, §3.6 and §4.4, and Mathlib’s Mazur theorem.

### 4.6 Endpoint criteria

For `0 < γ < ∞`, `M_ψ(0, γ)` is Grothendieck iff the gap at zero
holds. `M_ψ(0, ∞)` is Grothendieck iff the gaps at zero and at infinity both hold. See thesis
Theorem 5.5 and de Pagter–Sukochev, Theorem 5.6.

*Needs:* §§4.2–4.5.

### 4.7 Checks

With `ψ(t) = min(t, 1)` the space on `(0, 1)` is `L^∞(0, 1)`, which is
Grothendieck. On `(0, ∞)` the space is `L¹ ∩ L^∞`, which is not Grothendieck. With
`ψ(t) = 1 + t` the space on `(0, 1)` is `L¹(0, 1)`, which is not Grothendieck.

*Needs:* §§2.3 and 2.6 and §4.6.

### 4.8 Sigma-finite measure algebras

Use BochnerSpaces §3.3 for the quotient of finite-measure measurable sets by null
symmetric difference, its metric `μ(A ∆ B)`, its set operations, its transport under
restriction and measure-preserving maps, and its separability criterion in terms of
`MeasureTheory.IsSeparable μ`. On a countably generated sigma-algebra, apply
Mathlib's `MeasureTheory.isSeparable_of_sigmaFinite`.

For an atomless sigma-finite measure with separable finite-measure quotient, classify
that quotient up to a measure-preserving isomorphism as the finite-measure classes of
Lebesgue measure on `(0, μ(X))`. Normalize each positive finite-measure member of a countable
partition and use VonNeumannAlgebras' probability classification. Rescale and patch onto
consecutive intervals of the corresponding lengths. A null space gives the one-element
quotient. See thesis Theorem 6.4 and de Pagter–Sukochev, Proposition 6.2, Step 1.

*Needs:* BochnerSpaces §3.3, VonNeumannAlgebras Layer 2, SchattenClassesAndSchurMultipliers
§7.1 and Mathlib measure separability.

### 4.9 Transport along measure-algebra isomorphisms

For two sigma-finite measure spaces, prove that a measure-preserving isomorphism of their
finite-measure classes induces a linear lattice isomorphism on finite almost everywhere
measurable functions modulo null sets. Extend the isomorphism to arbitrary measurable
classes by countable unions along a finite-measure exhaustion, then transport simple
functions and take limits. The isomorphism sends the class of `{f > a}` to that of
`{T f > a}`, so it preserves distribution functions and rearrangements. For the
classification above this restricts to an isometric lattice isomorphism
`E(μ) ≅ E(0, μ(X))` for every fully symmetric `E`. See thesis Lemma 6.5. As a check on
sigma-finiteness, a point of infinite mass and the empty space have the same algebra of
finite-measure classes, while their spaces of real measurable functions differ.

*Needs:* §§1.1–1.2, §2.2, §4.8 and BochnerSpaces §3.3.

### 4.10 Conditional expectation and the product embedding

For a sub-sigma-algebra `Λ` on which the restricted measure is sigma-finite, extend the
integrable conditional expectation to a positive linear projection on `L¹ + L^∞`.
Construct the bounded part by localizing to a `Λ`-measurable finite-measure exhaustion
and show agreement on `L¹ ∩ L^∞`. Prove that the integrated rearrangement of the
expectation of `f` is bounded by that of `f`. Use positivity and the truncation
formula applied to `|f|`, since the operator fixes constants and is contractive in
`L¹`. For a fully symmetric Fatou space `E(μ)`, prove the expectation is a contraction.
Apply the comparison to bounded truncations on exhaustion sets and take increasing limits
using the Fatou property for positive functions. Extend linearly to all of `E(μ)`. On
`X × (0, 1)` with product measure this projection is averaging in the second variable.
Prove that `f ↦ f ⊗ 1` is an isometric lattice embedding of `E(μ)` into `E(μ × λ)`
with range the range of that projection. See thesis Lemma 6.6.

*Needs:* §§1.2–1.3, §§2.1–2.2 and Mathlib’s integrable conditional expectation.

### 4.11 Transfer of the Grothendieck property

Let `E` be fully symmetric with the Fatou property. If `E(0, γ)` is
Grothendieck, then `E(μ)` is Grothendieck for every sigma-finite `μ` with `μ(X) = γ`. First
handle atomless spaces with separable measure algebra, by the classification. Then handle
spaces with separable measure algebra as complemented subspaces of `E(μ × λ)`. The product
has separable measure algebra by finite-measure approximation with rectangles, and it is
atomless by §7.1 of SchattenClassesAndSchurMultipliers applied with the Lebesgue factor first.
Finally,
for any sequence in `E(μ)`, take the sub-sigma-algebra generated by the rational
level sets of measurable representatives and a finite-measure exhaustion. The corresponding
Fatou space is complete and embeds isometrically into `E(μ)`, making its range closed.
Apply the separable reduction of Layer 3. See thesis Proposition 6.7 and de Pagter–Sukochev,
Proposition 6.2.

*Needs:* §§2.1–2.2, §3.1, §§4.8–4.10 and SchattenClassesAndSchurMultipliers §7.1 for atomlessness of the product with the Lebesgue interval.

### 4.12 Sigma-finite Marcinkiewicz and weak Lebesgue spaces

Let `μ` be sigma-finite with `γ = μ(X)`. If the gap at zero holds,
and either `γ < ∞` or the gap at infinity holds, then `M_ψ(μ)` is Grothendieck. For
`1 < p < ∞`, weak `L^p(μ)` is Grothendieck. See thesis Theorem 6.8 and Corollary 6.9,
de Pagter–Sukochev, Theorem 6.3 and Corollary 6.4.

*Needs:* §§2.2–2.5, §4.6 and §4.11.

## Scope and ownership

This roadmap owns distribution functions and decreasing rearrangements of functions on
measure spaces, commutative Banach function spaces with full symmetry, Marcinkiewicz and weak `L^p` spaces, Grothendieck spaces, and the real
Banach lattice theory of Layer 3. It works with scalar functions on commutative measure spaces.
BanachSpaceTheory owns weak topologies, weak compactness, weakly compact operators and the
measure representation of the dual of `C(K)`. NoncommutativeIntegration owns generalized
singular values and noncommutative Lorentz spaces. Its §1.1 identifies `μ_t` with the
decreasing rearrangement for a commutative algebra. Layer 1 constructs the scalar
rearrangement independently.

SchattenClassesAndSchurMultipliers §7.1 owns atomlessness and Sierpiński's theorem.
VonNeumannAlgebras Layer 2 owns finite measure algebras and the probability classification.
BochnerSpaces §3.3 owns the quotient of finite-measure measurable sets for arbitrary measures.
This roadmap owns the classification of the separable atomless sigma-finite quotients and the
resulting transfer for fully symmetric spaces.

## Exact supplier contracts

### From Mathlib

Use `MeasureTheory.Measure`, `MeasureTheory.SigmaFinite`, `MeasureTheory.IsSeparable`,
`MeasureTheory.isSeparable_of_sigmaFinite` from `Mathlib.MeasureTheory.Measure.SeparableMeasure`,
`MeasureTheory.AEEqFun` (`X →ₘ[μ] ℝ`), `MeasureTheory.lintegral`, the layer-cake API in
`Mathlib.MeasureTheory.Integral.Layercake`, `MeasureTheory.condExp` and Lebesgue measure
`volume` on `ℝ`. Use `StrongDual`, `StrongDual.toWeakDual`, `WeakDual`, `WeakSpace`,
`toWeakSpace`, `ContinuousLinearMap`, `Submodule.ClosedComplemented`,
`ZeroAtInftyContinuousMap` (`C₀(ℕ, 𝕜)`), `ContinuousMap`, `Lattice`, `IsOrderedAddMonoid` and
`HasSolidNorm`.

### From BanachSpaceTheory

Use B1 §1.2 for the bidual and Goldstine's theorem and §1.3 for the weak and weak-star
topologies. Use B2 §2.1 for the Eberlein–Šmulian theorem and §2.6 for weakly compact operators
and Gantmacher's theorem. Use B5 §5.4 for the regular measure representation of the dual of
`C(K)` and B5 §5.7 for the finite-measure `L¹` Dunford–Pettis criterion.

### From SchattenClassesAndSchurMultipliers

Use §7.1 for the atomless hypothesis, Sierpiński's theorem for finite-measure subsets
and preservation of atomlessness under sigma-finite products.

### From VonNeumannAlgebras

Use Layer 2 for finite measure algebras with the symmetric-difference metric and the
Lebesgue interval classification of separable atomless probability measure algebras.

### From BochnerSpaces

Use §3.3 for the quotient of finite-measure measurable sets modulo null symmetric difference,
its metric, union, intersection and relative complement, its compatibility with restriction
and measure-preserving maps, and its separability comparison with Mathlib's `IsSeparable`.

### From Tau Ceti

Use `ContinuousLinearMap.IsWeaklyCompact` and Gantmacher's theorem
`ContinuousLinearMap.isWeaklyCompact_precomp_iff` from
`TauCeti.Analysis.Normed.Operator.WeaklyCompact.Basic`. Use the Eberlein–Šmulian theorem in
`TauCeti.Analysis.Normed.Module.WeakSpace.EberleinSmulian`.
Use `TauCeti.exists_isWeaklyCompact_apply_eq` from
`TauCeti.Analysis.Normed.Operator.WeaklyCompact.ZeroAtInfty` for the implication from
weak nullity of the coordinate functionals to weak compactness of the operator into `c₀`.
Use `MeasureTheory.Measure.IsAtom` from `TauCeti.MeasureTheory.Measure.Atom`.
The standard Borel special cases are `MeasureTheory.Measure.exists_mpModNull_equiv_unitInterval`
from `TauCeti.MeasureTheory.Measure.AtomlessStandardBorel` and
`MeasureTheory.Measure.exists_subset_measure_eq_of_nullSingleton` from `TauCeti.MeasureTheory.Measure.Typeclasses.NoAtoms`.
The point-map classification gives the isomorphisms of the finite-measure Borel bands in §4.1.

## References

- B. de Pagter and F. A. Sukochev, *The Grothendieck property in Marcinkiewicz spaces*,
  [arXiv:1912.01162](https://arxiv.org/abs/1912.01162). Numbering of version 1: Theorem 4.2
  (Kühn), Theorem 4.3 (Lotz), Theorem 5.6 (endpoint criteria), Proposition 6.2 (transfer),
  Theorem 6.3 and Corollary 6.4 (sigma-finite spaces and weak `L^p`).
- H. P. Lotz, *Weak convergence in the dual of weak `L^p`*, Israel J. Math. 176 (2010),
  209–220.
- P. van den Bosch, *The Grothendieck property of Weak Lp spaces and Marcinkiewicz spaces*,
  master's thesis, TU Delft (2019),
  [TU Delft repository](https://repository.tudelft.nl/record/uuid:fbb37593-56dd-46ce-af07-92689af74d77).
  The thesis locators of the layers use its numbering.
- B. Kühn, *Schwache Konvergenz in Banachverbänden*, Arch. Math. 35 (1980), 554–558,
  Proposition 1.
- P. Meyer-Nieberg, *Banach Lattices*, Springer (1991), Theorems 2.4.14 and 5.3.13, for
  Theorem 2.7 and Kühn's theorem.
