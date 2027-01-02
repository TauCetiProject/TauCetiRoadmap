# Roadmap: periodic orbits and the Poincaré map

**Summary.** A periodic orbit of a vector field is a closed curve traced by a solution. Its
stability is read off from the Poincaré map: start on a small hypersurface through a point of the
orbit, transverse to the field, and follow the flow until it returns to the hypersurface. The
point of the orbit is a fixed point of that map, and the orbit attracts its neighbours exactly
when this fixed point attracts its neighbours on the hypersurface. The derivative of the flow
over one period, the monodromy, carries the same information: it fixes the field at the point,
so `1` is a root of its characteristic polynomial, and the remaining roots, counted with
multiplicity once one copy of `1` is removed, are the nontrivial Floquet multipliers: they are the
eigenvalues of the derivative of the Poincaré map on the tangent space of the hypersurface. Tau
Ceti has the Poincaré map, its derivative and this identity between multipliers; this roadmap
builds the stability and persistence theory on them, for a vector field on a finite-dimensional
manifold without boundary, which covers fields on open subsets of a finite-dimensional real
normed space.

The headline theorems are these.

- **Orbital stability through the Poincaré map.** A periodic orbit is orbitally stable, or
  asymptotically orbitally stable, exactly when its point is a stable, or asymptotically stable,
  fixed point of the Poincaré map on a transverse section.
- **Andronov–Witt.** If every nontrivial Floquet multiplier lies in the open unit disc, the orbit
  is asymptotically orbitally stable.
- **The planar criterion.** In the plane, a periodic orbit is asymptotically orbitally stable if
  the divergence of the field integrates to a negative number over one period, and is not
  orbitally stable if the integral is positive.
- **Persistence.** If `1` is a simple root of the characteristic polynomial of the monodromy, the
  orbit persists under a smooth change of the field, with a point and a period that depend
  smoothly on the parameter.

Supporting these are the attracting fixed point theorem for a map whose derivative has spectrum
in the open unit disc, a determinant formula of Liouville for the derivative of the flow on an
open set, and the statement that a smooth map `f` on an open set `U` is a smooth vector field on
it as a manifold, whose integral curves and flow are the solutions of `x′ = f(x)` in `U`.

The roadmap builds on Tau Ceti's maximal flow of a vector field on a manifold and its smooth
dependence on time and initial point; on its Poincaré map, built from the smooth hitting time of
a transverse hypersurface, the derivative of that map and the identity between its multipliers
and those of the monodromy; on its continuation of a nondegenerate periodic orbit under a smooth
change of the field; on Tau Ceti's flow of a globally Lipschitz field, Liouville's formula for
such flows and its smooth cut-off of a field near a compact set; on Tau Ceti's convergence of
matrix powers under a spectral radius below one; and on Mathlib's characteristic polynomials and
charts.

## Conventions

- **Manifolds and fields.** `M` is a Hausdorff manifold without boundary modelled on a
  finite-dimensional real normed space `E` through `I : ModelWithCorners ℝ E H`, of class `C¹` at
  least. A vector field is a section `v : (x : M) → TangentSpace I x`; it is `C^n` when the map
  `y ↦ ⟨y, v y⟩` into the tangent bundle is (`CMDiff n`). Every tangent space is `E` as a type, so
  derivatives at a point are elements of `E →L[ℝ] E`.
- **Flows.** `TauCeti.flowOf v t x` is the maximal flow, defined on the open set
  `TauCeti.flowDomain v ⊆ ℝ × M` of pairs `(t, x)` with `t` in the maximal interval of the
  integral curve through `x`; off that set its value is a junk value. A point `p` is *periodic*
  with period `T` when `(T, p) ∈ flowDomain v` and `flowOf v T p = p`, and its *orbit* is
  `range fun t ↦ flowOf v t p`. If moreover `v` is `C¹` and `T ≠ 0`, the maximal interval through
  `p` is all of `ℝ` and the orbit is compact (3.2, step (a)); for `T = 0` every point is periodic,
  and neither need hold. `T` need not be the least period, and may be `0` or negative where the
  statement allows it.
- **Open sets.** For `U : TopologicalSpace.Opens E` and `f : E → E`, the subtype `U` is a manifold
  modelled on `E` with the identity model, and `fieldOn U f` is the vector field `x ↦ f x` on it
  (2.1). For `f` of class `C¹` on `U`, its flow takes values in `U` and, coerced to `E`, solves
  `x′ = f(x)` on the maximal interval; conversely a solution of `x′ = f(x)` with values in `U` on
  an open interval through `0` lies in the flow domain and is the flow through its value at `0`
  there (2.1).
- **Sections and the Poincaré map.** A section through `p` is the level set `{z | S z = S p}` of a
  function `S : M → ℝ` that is `C¹` at `p` with `mvfderiv I S p (v p) ≠ 0` (transversality).
  `TauCeti.flowHittingTime v S T p z` is the hitting time near `T` of the level of `S` through
  `flowOf v T p`, defined for `z` near `p` and equal to `T` at `p`; away from `p` it is a junk
  value. The Poincaré map is Tau Ceti's `TauCeti.flowTransition v S T p`, which sends `z` to
  `flowOf v (flowHittingTime v S T p z) z`. At a periodic point this is the return map to the
  section near `p`, for the return near time `T`; if `T` is `k` times the least period it is the
  `k`-th iterate of the first-return map.
- **Monodromy and multipliers.** `monodromy v T p` is the derivative at `p` of the time-`T` map.
  The derivative at `p` of the Poincaré map is Tau Ceti's `TauCeti.returnDerivative v S T p`, an
  endomorphism of the tangent space at `p`, which is `E` as a type; `ℓ = mvfderiv I S p` is the
  derivative of `S` at `p`, a linear form on `E` whose kernel is the tangent space of the section.
  At a periodic point with a transverse section the return derivative maps `E` into `ker ℓ`, and
  its restriction to `ker ℓ` is `TauCeti.normalReturnDerivative`. The *Floquet multipliers* are the
  complex roots of the characteristic polynomial of the
  monodromy (`LinearMap.charpoly`, roots taken with `Polynomial.aroots _ ℂ`).
- **Stability of fixed points.** For `P : X → X` and `A ⊆ X`, `IsStableFixedPointOn P A p` says:
  for every neighbourhood `W` of `p` there is a neighbourhood `V` of `p` such that `P^[m] x ∈ W`
  for every `x ∈ V ∩ A` and every `m`. `IsAsymptoticallyStableFixedPointOn P A p` adds a
  neighbourhood `V` of `p` with `P^[m] x → p` for `x ∈ V ∩ A`. The definitions do not require
  `P p = p`; every theorem here supplies it.
- **Orbital stability.** For `K ⊆ M`, `IsOrbitallyStable v K` says: for every neighbourhood `U`
  of `K` (a member of `𝓝ˢ K`) there is a neighbourhood `V` of `K` such that for every `x ∈ V` and
  `t ≥ 0`, `(t, x) ∈ flowDomain v` and `flowOf v t x ∈ U`. `IsAsymptoticallyOrbitallyStable v K`
  adds a neighbourhood `V` of `K` from every point of which the flow is defined for all `t ≥ 0`
  and tends to `K` in the filter `𝓝ˢ K`. Requiring the flow to be defined is what makes the
  junk value of `flowOf` harmless.
- **Integrals.** The integrals `∫ t in 0..T, trace (fderiv ℝ f (flowOf (fieldOn U f) t p))` in 2.4
  and 3.5 are of a continuous function on the interval between `0` and `T`, which lies in the
  maximal interval through `p`, so they are genuine integrals and not junk values.
- **Teschl** is Teschl's textbook (References), cited by the numbering and page numbers of the
  author's preliminary version.

## Layer 1: stable fixed points of maps

### 1.1 Stability of a fixed point of a map

Define `IsStableFixedPointOn` and `IsAsymptoticallyStableFixedPointOn` as in the Conventions
(Teschl, §10.2, p. 284, for maps; the restriction to a set `A` is the form 3.2 and 3.3 need).
(Definitions.)

### 1.2 An attracting fixed point

Prove `isAsymptoticallyStableFixedPointOn_of_roots`: let `g : E → E` with `g p = p`,
differentiable at `p`, such that every complex root of the characteristic polynomial of
`L = fderiv ℝ g p` has modulus less than `1`. Then `p` is an asymptotically stable fixed point of
`g` on all of `E` (Teschl, Theorem 10.1, p. 283, which assumes `g` of class `C¹`).

*Needs:* Mathlib `LinearMap.toMatrix`, `LinearMap.charpoly_toMatrix`, `Matrix.charpoly_map`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `hasFDerivAt_iff_isLittleO_nhds_zero`; Tau Ceti
`Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one`.

**Checks.**
- `g(x) = x/2 + x²` on `ℝ`: `L = 1/2`, root `1/2`; from `0.1` the iterates reach about `1.3·10⁻¹⁹`
  after `60` steps.
- Non-hyperbolic control: `g(x) = x + x³` has `L = 1`, and the hypothesis fails; `0` is not stable
  (from `0.01` the iterates exceed `1` after `5007` steps). The rotation by `π/2` has roots `±i` of
  modulus `1`; the hypothesis fails, and `0` is stable but not asymptotically stable.
- `E = 0`: the characteristic polynomial is `1`, it has no roots, and the conclusion holds since
  every neighbourhood of `p` is the whole space. `L = 0` (for example `g` constant): the only root
  is `0`, and every
  orbit is at `p` after one step.

Route (proved here; Teschl refers to an adapted norm, Problem 3.48).
- *Powers.* Let `G` be the matrix of `L` in a basis (`LinearMap.toMatrix`). Its characteristic
  polynomial is that of `L` (`LinearMap.charpoly_toMatrix`), and that of its complexification is
  the image under `ℝ → ℂ` (`Matrix.charpoly_map`); the spectrum of the complexified matrix is the
  set of its roots (`Matrix.mem_spectrum_iff_isRoot_charpoly`), finite, so the spectral radius is
  the largest modulus of a root, which is less than `1`. Tau Ceti's
  `Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one` gives `G^k → 0`, hence
  `L^k → 0` in operator norm. Fix `N ≥ 1` with `‖L^N‖ ≤ 1/2`, and put
  `θ = 2^(−1/N) < 1`, so that `θ^N = 1/2`.
- *Adapted norm.* Put `|x|_* = Σ_{j<N} θ^(−j) ‖L^j x‖`. It is a norm with
  `‖x‖ ≤ |x|_* ≤ C ‖x‖`, `C = Σ_{j<N} θ^(−j) ‖L^j‖`. Shifting the sum,
  `|L x|_* = θ (|x|_* − ‖x‖ + θ^(−N) ‖L^N x‖) ≤ θ (|x|_* − ‖x‖ + 2 · (1/2) ‖x‖) = θ |x|_*`.
- *Contraction near `p`.* Put `ρ = (1 + θ)/2 < 1` and `ε = (1 − θ)/(2C)`. Differentiability at
  `p` gives `δ > 0` with `‖g x − p − L (x − p)‖ ≤ ε ‖x − p‖` for `‖x − p‖ < δ`. For such `x`,
  `|g x − p|_* ≤ |L (x − p)|_* + C ε ‖x − p‖ ≤ (θ + (1 − θ)/2) |x − p|_* = ρ |x − p|_*`. Let
  `B_r = {x | |x − p|_* < r}`; for `r ≤ δ` the set `B_r` lies in the `δ`-ball and `g` maps it into
  `B_{ρ r}`. By induction `|g^[m] x − p|_* ≤ ρ^m |x − p|_*` for `x ∈ B_δ`. Every neighbourhood of
  `p` contains some `B_r` with `r ≤ δ`, which is then a `V` for stability, and `B_δ` gives the
  convergence.

### Examples

The maps `x/2 + x²` and `x + x³` on `ℝ` and the rotation by `π/2` of 1.2.

### Dependencies

Mathlib characteristic polynomials of matrices and linear maps, spectra of complex matrices;
Tau Ceti's convergence of powers of a real matrix with spectral radius below one.

## Layer 2: fields on open sets and the monodromy

### 2.1 Fields on an open set

Define `fieldOn U f` as in the Conventions, and prove `contMDiff_fieldOn_iff`: for `n : ℕ∞`,
`fieldOn U f` is a `C^n` vector field on the manifold `U` exactly when `ContDiffOn ℝ n f U`.

*Needs:* Mathlib `Bundle.contMDiffAt_section_iff`, `contMDiffAt_iff`, `ContDiffOn.contDiffAt`.

**Checks.**
- `U = E` and `f` linear: both sides hold for every `n`. `U = ∅`: both sides hold vacuously.
- `f(x) = |x|` on `U = (0, ∞) ⊆ ℝ` is smooth on `U` though not at `0`; both sides hold, since `0`
  is not a point of the manifold.

Route (proved here). Both sides are local, and `U` is open, so it suffices to compare them at a
point `x₀ ∈ U`. By Mathlib's `Bundle.contMDiffAt_section_iff`, the section is `C^n` at `x₀` exactly
when its coordinate in the trivialization at `x₀` of the tangent bundle is. The chart of `U` at
`x₀` is the restriction of the identity of `E` to `U` (`TopologicalSpace.Opens.chartAt_eq` and
the model `𝓘(ℝ, E)`), the coordinate changes of the tangent bundle are derivatives of coordinate
changes, which are identities, so that coordinate is `x ↦ f x` on `U`. A map from `U` into `E`
of that form is `C^n` at `x₀` as a map of manifolds exactly when `f` is `C^n` at `x₀` (the chart
is the identity, `contMDiffAt_iff` with the model space), and on the open set `U`, `ContDiffOn`
is `ContDiffAt` at every point.

**Integral curves and solutions.** Prove the dictionary between integral curves of `fieldOn U f`
and solutions of `x′ = f(x)` in `U`, in the form in which periodic solutions are usually given
(a curve `η : ℝ → E` with Mathlib's `IsIntegralCurveOn η (fun _ ↦ f) J` or
`IsIntegralCurve η (fun _ ↦ f)`):
- `isMIntegralCurveOn_fieldOn_iff`: for any `f : E → E`, any `γ : ℝ → U` and any set `J ⊆ ℝ`,
  `γ` is an integral curve of `fieldOn U f` on `J` exactly when `t ↦ (γ t : E)` is an integral
  curve of `x′ = f(x)` on `J`;
- `isIntegralCurveOn_flowOf_fieldOn`: for `f` of class `C¹` on `U` and `p ∈ U`, the flow
  `t ↦ (flowOf (fieldOn U f) t p : E)` solves `x′ = f(x)` on the maximal interval
  `{t | (t, p) ∈ flowDomain (fieldOn U f)}`;
- `flowOf_fieldOn_eq_of_isIntegralCurveOn`: for `f` of class `C¹` on `U`, an open interval `J`
  (`IsOpen J`, `J.OrdConnected`) with `0 ∈ J`, and `η` with values in `U` on `J` solving
  `x′ = f(x)` on `J`, every `t ∈ J` satisfies `(t, η 0) ∈ flowDomain (fieldOn U f)` and
  `flowOf (fieldOn U f) t (η 0) = η t` in `E`;
- `flowOf_fieldOn_eq_self_of_periodic`: for `f` of class `C¹` on `U` and `η : ℝ → E` with values
  in `U`, solving `x′ = f(x)` on `ℝ` and `T`-periodic (`Function.Periodic η T`), the point `η 0`
  of `U` is periodic for `fieldOn U f` with period `T`: `(T, η 0) ∈ flowDomain (fieldOn U f)` and
  `flowOf (fieldOn U f) T (η 0) = η 0`.

*Needs:* Mathlib `IsIntegralCurveOn`, `IsIntegralCurve`, `isIntegralCurveOn_univ`,
`TopologicalSpace.Opens.chartAt_eq`, `hasDerivWithinAt_iff_hasFDerivWithinAt`,
`Topology.IsInducing.continuousWithinAt_iff`, `HasDerivWithinAt.mono`,
`HasDerivWithinAt.congr_of_mem`; Tau Ceti `TauCeti.isMIntegralCurveOn_flowOf`,
`TauCeti.mem_flowDomain`, `TauCeti.flowOf_apply`, `TauCeti.mem_flowDomain_zero`,
`TauCeti.flowOf_zero`, `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval`,
`IsMIntegralCurveOn.eqOn_maximalIntegralCurve`.

**Checks.**
- `U = ∅`: there is no curve `ℝ → U` and no `η` with values in `U` on a set containing `0`, so all
  four statements hold vacuously.
- Constant solutions: `f c = 0`, `η ≡ c`: the flow through `c` is constant, defined for all
  times, and `c` is periodic with every period, as the last statement says.
- `T = 0`: every `η` is `0`-periodic, and the last statement reduces to `(0, η 0) ∈ flowDomain`
  and `flowOf (fieldOn U f) 0 (η 0) = η 0` (`TauCeti.mem_flowDomain_zero`, `TauCeti.flowOf_zero`).
- `J = {t₀}`: both sides of the equivalence hold for every curve, since continuity and a
  derivative within a one-point set impose nothing.
- The interval hypothesis is needed: for `U = E = ℝ`, `f = 0`, `J = (−1, 1) ∪ (2, 3)`, and `η = 0`
  on `(−1, 1)`, `η = 1` on `(2, 3)`, `η` solves the equation on `J`, but the flow through `0` is
  `0` at `t = 5/2`, not `η (5/2) = 1`.
- The planar example used in the later Checks: `r′ = r(1 − r²)`, `θ′ = 1`, that is
  `f(x, y) = (−y + x(1 − r²), x + y(1 − r²))` with `r² = x² + y²` (Teschl's example after
  Theorem 12.4, p. 318, and after Lemma 12.6, p. 319), on `U = ℝ² ∖ {0}`. The curve
  `η t = (cos t, sin t)` takes values in `U`, solves `x′ = f(x)` (there `r = 1`, so
  `f (η t) = (−sin t, cos t) = η′ t`), and is `2π`-periodic, so `(1, 0)` is periodic with period
  `2π`.

Route (proved here).
- *The equivalence.* The chart of `U` at every point is the restriction of the identity of `E`
  (`TopologicalSpace.Opens.chartAt_eq`) and the chart of `ℝ` is the identity, so `γ` written in
  charts is `t ↦ (γ t : E)`, the set in the derivative within `J` is `J` itself, and the
  identifications of tangent spaces with model spaces are identities. Hence, at `t ∈ J`, the
  manifold derivative condition of `IsMIntegralCurveOn` says: `γ` is continuous within `J` at `t`
  and `t ↦ (γ t : E)` has derivative `f (γ t)` within `J` at `t`
  (`hasDerivWithinAt_iff_hasFDerivWithinAt`). The inclusion of `U` is an embedding, so continuity
  of `γ` within `J` is that of `t ↦ (γ t : E)` (`Topology.IsInducing.continuousWithinAt_iff`),
  which the derivative implies. No openness of `J` is used.
- *The flow solves the equation.* By `contMDiff_fieldOn_iff`, `fieldOn U f` is `C¹`; Tau Ceti's
  `TauCeti.isMIntegralCurveOn_flowOf` makes the flow an integral curve on its maximal interval;
  apply the equivalence.
- *A solution is the flow.* Fix `t ∈ J`. As `J` is open, `min 0 t − ε₁` and `max 0 t + ε₂` lie in
  `J` for small `ε₁, ε₂ > 0`, and as `J` is an interval the open interval `(a, b)` between them
  lies in `J` and contains `0` and `t`. Let `γ : ℝ → U` be `η` on `J` and `η 0` elsewhere. On
  `(a, b)`, `(γ · : E) = η` solves the equation within `(a, b)` (`HasDerivWithinAt.mono`,
  `HasDerivWithinAt.congr_of_mem`), so `γ` is an integral curve of `fieldOn U f` there by the
  equivalence, with `γ 0 = η 0`. `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval` and
  `TauCeti.mem_flowDomain` give `(t, η 0) ∈ flowDomain`, and
  `IsMIntegralCurveOn.eqOn_maximalIntegralCurve` with `TauCeti.flowOf_apply` gives
  `flowOf (fieldOn U f) t (η 0) = γ t = η t`.
- *Periodic solutions.* Apply the previous statement with `J = ℝ` (`isIntegralCurveOn_univ`) at
  `t = T`, and use `η T = η 0`.

### 2.2 The monodromy

Define `monodromy` as in the Conventions: the derivative at `p` of the time-`T` map of the maximal
flow, as an element of `E →L[ℝ] E`. Tau Ceti's statements about return maps write this derivative
inline; it is named here because 2.4, 3.4 and 4.1 are stated through it. The Poincaré map, its
derivative and the identity between their multipliers and those of the monodromy (Teschl, Lemma
12.1, p. 316, and Theorem 12.4, p. 317) are not targets (Scope and ownership). (Definition.)

*Needs:* Tau Ceti `TauCeti.flowOf`.

**Checks.**
- The example of 2.1, `p = (1, 0)`, `T = 2π`. In polar coordinates the time-`T` map is
  `(r, θ) ↦ (R_T(r), θ + T)`, where `R_T` is the time-`T` map of `r′ = r(1 − r²)`; its
  linearization at `r = 1` is `δr′ = −2 δr`, so `R_T′(1) = e^(−2T)`. At `p` and at its image `p`
  the polar frame is the standard one, so the monodromy is `diag(e^(−4π), 1)`, with
  characteristic polynomial `(X − 1)(X − e^(−4π))` and determinant `e^(−4π)`.
- `T = 0`: the monodromy is the identity. `T = 4π` in the example (twice the least period): it is
  `diag(e^(−8π), 1)`, the square of the one for `2π`.
- Harmonic oscillator `f(x, y) = (−y, x)`, `p = (1, 0)`, `T = 2π`: the time-`2π` map is the
  identity, so the monodromy is the identity, with characteristic polynomial `(X − 1)²`.

### 2.4 Liouville's formula on an open set

Prove `det_monodromy_eq_exp_integral`: for `U` open in `E`, `f` of class `C¹` on `U`, and
`(T, p) ∈ flowDomain (fieldOn U f)`, the determinant of `monodromy (fieldOn U f) T p` is
`exp (∫ t in 0..T, trace (fderiv ℝ f (flowOf (fieldOn U f) t p)))` (Teschl, (12.11), p. 318,
there for a global field). No periodicity is assumed.

*Needs:* Tau Ceti `ContDiffOn.exists_contDiff_eventuallyEq_on_isCompact`,
`TauCeti.flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz`,
`TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`, `TauCeti.IsFlowOn`,
`TauCeti.IsFlowOn.det_fderiv`, `TauCeti.isOpen_flowDomain`, `TauCeti.contMDiffOn_flowOf`; Mathlib
`ContDiff.lipschitzWith_of_hasCompactSupport`, `generalized_tube_lemma`,
`TopologicalSpace.Opens.chartAt_eq`, `Filter.EventuallyEq.fderiv_eq`; 2.1
(`contMDiff_fieldOn_iff`, `isIntegralCurveOn_flowOf_fieldOn`), 2.2.

**Checks.**
- The example of 2.1: on the unit circle `div f = 2 − 4r² = −2`, so the formula gives
  `e^(−4π) ≈ 3.4873423562·10⁻⁶`, the determinant of the monodromy found in 2.2.
- `T = 0`: both sides are `1`. Linear `f(x) = A x` on `U = E`: the formula is
  `det (exp (T A)) = e^(T trace A)`.
- `T < 0`: for the example, `T = −2π` gives `L = diag(e^(4π), 1)` and integral `+4π`.

Route (proved here; the cut-off step is what lets the result for globally Lipschitz fields apply).
- *The segment.* The maximal interval through `p` is an interval containing `0` and `T`, so the
  segment `K = {flowOf (fieldOn U f) t p | t ∈ uIcc 0 T}`, coerced to `E`, is compact (continuous
  image, `contMDiffOn_flowOf`) and contained in `U`; and `(t, p) ∈ flowDomain` for `t ∈ uIcc 0 T`.
- *Cut-off.* Tau Ceti's `ContDiffOn.exists_contDiff_eventuallyEq_on_isCompact` gives `g : E → E`
  of class `C¹` with compact support, `tsupport g ⊆ U`, and `g = f` near every point of `K`;
  Mathlib's `ContDiff.lipschitzWith_of_hasCompactSupport` makes `g` globally Lipschitz. Let
  `ψ = TauCeti.flowOfLipschitz g`.
- *Same flow near the segment.* `t ↦ (flowOf (fieldOn U f) t p : E)` solves `x′ = f(x) = g(x)` on
  `uIcc 0 T` (2.1, `isIntegralCurveOn_flowOf_fieldOn`, on the open maximal interval, so with
  two-sided derivatives; `g = f` on `K`), so it is `t ↦ ψ t p` there
  (`TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`). For `z ∈ U` near `p`, the same holds on
  `uIcc 0 T`: `(T, z) ∈ flowDomain` for `z` near `p` (`isOpen_flowDomain` and the compactness of
  `uIcc 0 T`, tube lemma), and the orbit of `z` stays in the open set where `g = f` by continuity of
  the flow (`contMDiffOn_flowOf`) and the tube lemma again. So the time-`T` map of the maximal
  flow, read in `E`, agrees near `p` with `ψ T`, and `monodromy (fieldOn U f) T p` is
  `fderiv ℝ (ψ T) p` (unfold `mfderiv`: by `TopologicalSpace.Opens.chartAt_eq` the charts of `U`
  are restrictions of the identity of `E`, and the range of the model is all of `E`).
- *Liouville.* For `T ≥ 0`, apply Tau Ceti's `TauCeti.IsFlowOn.det_fderiv` to the autonomous
  field `s ↦ g` and the flow `ψ` on `[0, T]` (`TauCeti.IsFlowOn`: `ψ 0 = id`, and the
  trajectories are integral curves on `[0, T]` by `hasDerivAt_flowOfLipschitz`; `g` is
  continuous, Lipschitz and differentiable with continuous derivative, and `E` is complete):
  `det (fderiv ℝ (ψ T) p)` is `exp ∫_0^T trace (fderiv ℝ g (ψ t p))`. For `T < 0`, apply it to the
  field `−g` on `[0, −T]`,
  whose flow is `s ↦ ψ (−s)`, and substitute `t = −s`. Finally `fderiv ℝ g = fderiv ℝ f` at the
  points of `K` (`Filter.EventuallyEq.fderiv_eq`).

### Examples

The planar field `r′ = r(1 − r²)`, `θ′ = 1` of 2.1, 2.2 and 2.4 with its multiplier `e^(−4π)`;
the harmonic oscillator as the control with both multipliers `1`.

### Dependencies

§2.1 uses Mathlib charts and integral curves and Tau Ceti maximal flows; §2.4 uses §§2.1–2.2,
Tau Ceti flows of Lipschitz fields, Liouville's formula for flows on an interval and the smooth
cut-off.

## Layer 3: orbital stability

### 3.1 Orbital stability

Define `IsOrbitallyStable` and `IsAsymptoticallyOrbitallyStable` as in the Conventions (Teschl,
§12.1, p. 315, where the orbit is required to stay near the periodic orbit; the neighbourhood
filter `𝓝ˢ K` of the set is the formal version of "near"). (Definitions.)

### 3.2 Orbital stability through the Poincaré map

Prove `isOrbitallyStable_iff_isStableFixedPointOn`: for a `C¹` field `v`, `0 < T`, `p` periodic
with period `T`, and `S` that is `C¹` at `p` with `mvfderiv I S p (v p) ≠ 0`, the orbit `K` of `p`
is orbitally stable exactly when `p` is a stable fixed point of the Poincaré map
`TauCeti.flowTransition v S T p` on the section `Σ = {z | S z = S p}` (Teschl, Lemma 12.2,
p. 317).

*Needs:* Tau Ceti `TauCeti.flowOf_add`, `TauCeti.isOpen_flowDomain`,
`TauCeti.eventually_flowHittingTime`, `TauCeti.eventually_eq_flowHittingTime_iff`,
`TauCeti.contMDiffAt_flowHittingTime`, `TauCeti.mem_flowDomain`,
`TauCeti.mem_flowDomain_of_flowOf_eq_of_ne_zero`, `TauCeti.continuousAt_flowHittingTime`,
`TauCeti.continuousAt_flowTransition`; Mathlib `generalized_tube_lemma`, `IsCompact.isClosed`.

**Checks.**
- The example of 2.1: `K` is the unit circle, `Σ = {y = 0}`, and `P(x, 0) = (R(x), 0)` with
  `R(x) = (1 + (x⁻² − 1) e^(−4π))^(−1/2)` (symbolically verified to solve the radial equation);
  `p = (1, 0)` is asymptotically stable for `R`, and the circle attracts.
- Harmonic oscillator: `P` is the identity on `{y = 0}` near `p`, stable; the circle is
  orbitally stable (orbits are concentric circles). Neither is asymptotic.
- `T = 0`: the statement is false, so it assumes `0 < T` (for `T = 0`, `P` is the projection
  along the flow and `p` is always a stable fixed point, while the orbit may be unstable). `T < 0`
  is excluded for the same reason; it would test the reversed field.
- `T = 2T₀`: `P` is the square of the first-return map, which is stable exactly when the
  first-return map is (finitely many continuous iterates).

Route (proved here; Teschl's proof leaves the tube around the orbit and the converse implicit).
Write `P = TauCeti.flowTransition v S T p`, `τ` its hitting time and `τ₀ = flowHittingTime v S 0 p`
the
hitting time near `0` of the same level, with `τ₀ p = 0`. Facts used in both directions:
- *(a) The orbit.* The maximal interval through `p` is `ℝ`, since `flowOf v T p = p` and `T ≠ 0`
  (`TauCeti.mem_flowDomain_of_flowOf_eq_of_ne_zero`); by the flow law and periodicity `K` is the
  image of `[0, T]`, compact.
  The periods of `p` form a closed subgroup of `ℝ`, not all of `ℝ` since `v p ≠ 0` (from
  `ℓ (v p) ≠ 0`), so they are `T₀ ℤ` with `T₀ > 0`, and `s ↦ flowOf v s p` induces a homeomorphism
  from `ℝ / T₀ ℤ` onto `K` (compact onto Hausdorff). Hence the points of `K` near `p` are
  `flowOf v σ p` with `σ` small.
- *(b) The local section.* `S` is `C¹`, so continuous, near `p` (`contMDiffAt_iff_contMDiffOn_nhds`,
  finite order). Since `M` is locally compact, there is an open `W₀ ∋ p` with compact closure, on
  whose closure `S` is continuous, and on which `τ` lies in `(T/2, 3T/2)`, `P` is continuous and
  `S ∘ P = S p` (`eventually_flowHittingTime`, `contMDiffAt_flowHittingTime`). So `closure W₀ ∩ Σ`
  is compact. By `eventually_eq_flowHittingTime_iff` at `(0, p)`, for small `σ`,
  `S (flowOf v σ p) = S p` only for `σ = τ₀ p = 0`; with (a), shrinking `W₀`,
  `K ∩ Σ ∩ closure W₀ = {p}`.
- *(c) Return to the section.* Fix `0 < η < T/4`, a neighbourhood `W′ ⊆ W₀` of `p`, and a
  neighbourhood `U′` of `K`. By the continuity of `τ₀` and of `z ↦ flowOf v (τ₀ z) z` at `p`
  (`TauCeti.continuousAt_flowHittingTime`, `TauCeti.continuousAt_flowTransition`, with `T := 0`),
  there is an open `Ũ ∋ p` such that
  for `y ∈ Ũ`, `|τ₀ y| < η` and `flowOf v (τ₀ y) y ∈ Σ ∩ W′`. Let `N` be the set of `x` for which
  some `s ∈ [2η, T + 2η]` has `(s, x) ∈ flowDomain v` and `flowOf v s x ∈ Ũ`, and for which the
  flow is defined on `[0, T + 3η]` with values in `U′`. Each `k = flowOf v t p ∈ K` has such an
  `s` (the one with `s + t ∈ T ℤ`), with `flowOf v s k = p`, and the whole forward orbit of `k` is
  in `K ⊆ U′`; by `isOpen_flowDomain`, the continuity of the flow (`contMDiffOn_flowOf`) and the
  tube lemma on `[0, T + 3η]`, `N` is a neighbourhood of `K`. Every `x ∈ N` reaches `Σ ∩ W′` at
  the time `s + τ₀ (flowOf v s x) ∈ (η, T + 3η)`, staying in `U′` until then.
- *(d) Compact sets.* For a compact `C` with `C ∩ K = ∅`, `Cᶜ` is an open neighbourhood of `K`
  (`IsCompact.isClosed`).

*Orbitally stable ⇒ stable fixed point.* Let `W` be a neighbourhood of `p`. Choose an open
`W₁ ∋ p` with `W₁ ⊆ W ∩ W₀` and `P (W₁) ⊆ W₀`. The set `C = (closure W₀ ∩ Σ) ∩ W₁ᶜ` is compact by
(b) and disjoint from `K` (its only candidate is `p ∈ W₁`). Let `V` be the neighbourhood of `K`
that orbital stability gives for `Cᶜ` (d); `V ∩ W₁` is a neighbourhood of `p`. For
`x ∈ V ∩ W₁ ∩ Σ`, by induction on `m`, `P^[m] x ∈ W₁`: if `P^[m] x ∈ W₁`, then
`P^[m+1] x ∈ Σ ∩ W₀` is a point of the forward orbit of `x` (the hitting times are positive),
hence in `Cᶜ`, hence in `W₁`.

*Stable fixed point ⇒ orbitally stable.* Let `U` be a neighbourhood of `K`. By the tube lemma on
`[0, 2T] × {p}` there is an open `W ∋ p`, `W ⊆ W₀`, with `(t, z) ∈ flowDomain v` and
`flowOf v t z ∈ U` for `z ∈ W` and `t ∈ [0, 2T]`. Stability gives a neighbourhood `W′ ⊆ W` of `p`
whose points in `Σ` have all their iterates in `W`. Take `N` from (c) with this `W′` and
`U′ = U`. For `x ∈ N` the orbit stays in `U` until it reaches some `z ∈ Σ ∩ W′`; from there it
passes through `z, P z, P² z, …`, all in `W`, at successive hitting times in `(T/2, 3T/2)`, and
between two of them stays in `U` by the choice of `W`. These times tend to infinity, so the flow
of `x` is defined for all `t ≥ 0` (`flowOf_add`) and stays in `U`. So `V = N` works.

### 3.3 Asymptotic orbital stability through the Poincaré map

Prove `isAsymptoticallyOrbitallyStable_iff`: under the hypotheses of 3.2, the orbit is
asymptotically orbitally stable exactly when `p` is an asymptotically stable fixed point of the
Poincaré map on `Σ` (Teschl, Lemma 12.2, p. 317).

*Needs:* 3.2 and its route.

**Checks.** The example of 2.1 (asymptotic on both sides); the harmonic oscillator (stable, not
asymptotic, on both sides); `T = 0` excluded as in 3.2.

Route (proved here). Stability is 3.2. *Fixed point ⇒ orbit:* with `N` from 3.2 built from
`V′ ∩ W′`, where `V′` is the neighbourhood of the convergence and `W′` the one that stability of
`P` gives for `W₀` (so that every iterate stays where `P` is the return map), each `x ∈ N` reaches
`z ∈ Σ ∩ V′`; `P^[m] z → p`, the
`m`-th return time is a sum of hitting times tending to infinity, and between returns the orbit
stays within any prescribed neighbourhood `U` of `K` once `P^[m] z` lies in the `W` of 3.2's
second part for `U`; so `flowOf v t x` is eventually in `U`. *Orbit ⇒ fixed point:* for `x ∈ Σ`
near `p`, the iterates stay in `W₁` (3.2, first part); given a neighbourhood `W ⊆ W₁` of `p`,
the forward orbit is eventually in the neighbourhood `(closure W₁ ∩ Σ ∩ Wᶜ)ᶜ` of `K`, and the
iterates `P^[m] x` are points of that orbit at times tending to infinity, so eventually in `W`.

### 3.4 Andronov–Witt

Prove `isAsymptoticallyOrbitallyStable_of_multipliers`: for a `C¹` field `v`, `0 < T`, `p`
periodic with period `T` and `v p ≠ 0`, if the characteristic polynomial of `monodromy v T p` is
`(X − 1) * q` and every complex root of `q` has modulus less than `1`, the orbit of `p` is
asymptotically orbitally stable (Teschl, Corollary 12.3, p. 317, with Theorem 12.4).

*Needs:* Mathlib `isInvertible_mfderiv_extChartAt`, `SeparatingDual.exists_ne_zero`; Tau Ceti
`TauCeti.range_returnDerivative_le_ker`, `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`,
`TauCeti.charpoly_returnDerivative_eq_X_mul`, `TauCeti.mdifferentiableAt_flowTransition`; 1.2, 2.2,
3.3.

**Checks.**
- The example of 2.1: `charpoly L = (X − 1)(X − e^(−4π))` (2.2), `q = X − e^(−4π)`, root
  `e^(−4π) < 1`;
  the circle is asymptotically orbitally stable.
- The reversed field `r′ = −r(1 − r²)`, `θ′ = −1`: `q = X − e^(4π)` (the symbolic multiplier of the
  backward map is `e^(4π)`), and the hypothesis fails.
- Harmonic oscillator: `q = X − 1`, root of modulus `1`; the hypothesis fails, and indeed the orbit
  is not asymptotically stable.
- Dimension one, `M` a circle, `v` nowhere zero: `charpoly L = X − 1`, `q = 1` has no roots, and
  the conclusion holds because the orbit is all of `M`. The hypothesis `v p ≠ 0` excludes
  equilibria, for which `charpoly L` need not have the factor `X − 1`.
- `T = 2T₀`: `L` is the square of the least-period monodromy, `q` has the squared roots, and the
  hypothesis holds for `T` exactly when it holds for `T₀`.

Route (proved here).
- *A section.* The derivative of `extChartAt I p` at `p` is invertible
  (`isInvertible_mfderiv_extChartAt`), so it maps `v p ≠ 0` to `u ≠ 0`, and
  `SeparatingDual.exists_ne_zero` gives a linear form `λ₀` with `λ₀ u ≠ 0`. Put
  `S = λ₀ ∘ extChartAt I p`; it is smooth near `p` and `ℓ (v p) = λ₀ u ≠ 0` for
  `ℓ = mvfderiv I S p`. Let `P = TauCeti.flowTransition v S T p` and
  `D = TauCeti.returnDerivative v S T p`, its derivative at `p`.
- *The multipliers of `P`.* `D` maps `E` into `ker ℓ` (`TauCeti.range_returnDerivative_le_ker`),
  and Tau Ceti's `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul` gives
  `charpoly L = (X − 1) · χ`, with `χ` the characteristic polynomial of the restriction of `D` to
  `ker ℓ`; cancelling `X − 1` in `ℝ[X]`, `χ = q`. By `TauCeti.charpoly_returnDerivative_eq_X_mul`
  the characteristic polynomial of `D` on `E` is `X · q`, whose complex roots are `0` and those of
  `q`.
- *Chart transfer.* Let `φ = extChartAt I p` and `g = φ ∘ P ∘ φ.symm`, a map `E → E` (a junk value
  outside the chart's target is harmless). `g (φ p) = φ p`, `g` is differentiable at `φ p` with
  derivative conjugate to `D` (`TauCeti.mdifferentiableAt_flowTransition`, chain rule,
  `isInvertible_mfderiv_extChartAt`), so with the same
  characteristic polynomial. 1.2 makes `φ p` asymptotically stable for `g` on `E`. Since `φ` is a
  homeomorphism between neighbourhoods of `p` and `φ p`, and iterates that stay in the chart's
  source satisfy `g^[m] ∘ φ = φ ∘ P^[m]` (induction), stability and convergence transfer, and `p`
  is asymptotically stable for `P` on all of `M`, so on `Σ`.
- *Conclusion.* 3.3.

### 3.5 The planar criterion

Prove `planar_orbitalStability_of_integral_divergence`: let `finrank ℝ E = 2`, `U` open, `f` of
class `C¹` on `U`, `0 < T`, `p ∈ U` periodic for `fieldOn U f` with period `T`, `f p ≠ 0`, and
`I = ∫ t in 0..T, trace (fderiv ℝ f (flowOf (fieldOn U f) t p))`. If `I < 0` the orbit is
asymptotically orbitally stable; if `I > 0` it is not orbitally stable (Teschl, Lemma 12.6,
p. 319, which states both parts).

A periodic solution given as a curve applies directly: for `η : ℝ → E` with values in `U`,
`IsIntegralCurve η (fun _ ↦ f)` and `Function.Periodic η T`, put `p = η 0`;
`flowOf_fieldOn_eq_self_of_periodic` (2.1) gives the hypotheses `hT` and `hper`, and
`flowOf_fieldOn_eq_of_isIntegralCurveOn` with `J = ℝ` gives `flowOf (fieldOn U f) t p = η t` in
`E` for every `t`, so `I` is the integral of the trace of `fderiv ℝ f (η t)` over `[0, T]`.

*Needs:* Mathlib `SeparatingDual.exists_ne_zero`, `hasFDerivAt_iff_isLittleO_nhds_zero`; Tau Ceti
`TauCeti.range_returnDerivative_le_ker`, `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`; 2.1,
2.2, 2.4, 3.2, 3.4.

**Checks.**
- The example of 2.1: `div f = −2` on the circle, `I = −4π < 0`, asymptotically orbitally stable.
- Reversed field: `div = +2`, `I = 4π > 0`, the circle repels (the symbolic multiplier is
  `e^(4π)`), not orbitally stable.
- Harmonic oscillator: `I = 0`; the theorem says nothing, and the orbit is stable but not
  asymptotically stable, so neither conclusion could hold in general.
- `f p = 0` is excluded: at an equilibrium the orbit is a point and the sign of `I` alone does not
  decide stability.

Route (proved here).
- *The multiplier.* By 2.1 the field is `C¹`. The characteristic polynomial of `L` has degree `2`
  and the root `1` (Tau Ceti's `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul` with the section
  `S z = λ₀ z`, `λ₀ (f p) ≠ 0`, `SeparatingDual.exists_ne_zero`), so it is `(X − 1)(X − μ)` with
  `μ = det L = e^I` by 2.4.
- *`I < 0`.* `μ ∈ (0, 1)`; 3.4 with `q = X − μ`.
- *`I > 0`.* `μ > 1`. With `S z = λ₀ z`, `ker λ₀ = ℝ w`, and the return derivative
  `D = TauCeti.returnDerivative` of this section maps `ker λ₀` into itself
  (`TauCeti.range_returnDerivative_le_ker`) with restriction of characteristic polynomial `X − μ`
  by the same identity, so `D w = μ w`. Let `P` be the Poincaré map `TauCeti.flowTransition` of
  this section. Suppose the orbit were orbitally stable; by 3.2, `p` is a stable fixed point of `P`
  on `Σ = {λ₀ z = λ₀ p}`, which
  near `p` is the segment `p + a w`. Choose `δ > 0` with
  `‖P y − p − D (y − p)‖ ≤ ((μ − 1)/2) ‖y − p‖` for `y ∈ Σ`, `‖y − p‖ < δ`. For such `y`,
  `y − p ∈ ker λ₀`, so `D (y − p) = μ (y − p)` and `‖P y − p‖ ≥ ρ ‖y − p‖` with
  `ρ = (μ + 1)/2 > 1`; and `P y ∈ Σ`. Stability with `W` the `δ`-ball gives `V`; take
  `y = p + a w ∈ V ∩ Σ` with `a ≠ 0`.
  All iterates stay in the `δ`-ball, so `‖P^[m] y − p‖ ≥ ρ^m ‖y − p‖ → ∞`, a contradiction.

### Examples

The circle `r = 1` of `r′ = r(1 − r²)` (attracting, `I = −4π`), its time reversal (repelling,
`I = 4π`), the harmonic oscillator (stable, not asymptotically), and the circle as a manifold
(the whole space is the orbit).

### Dependencies

§§3.2–3.3 use Tau Ceti maximal flows, hitting times and Poincaré maps; §3.4 uses 1.2, 2.2, 3.3
and Tau Ceti's return derivative and identity between multipliers; §3.5 uses 2.1, 2.2, 2.4, 3.2,
3.4 and the same identity; Mathlib charts and dual vectors.

## Layer 4: persistence

### 4.1 Persistence of a periodic orbit

Prove `exists_contDiff_periodicOrbit`: let `Λ` be a finite-dimensional real normed space (the
parameters), `Λ₀ ⊆ Λ` open with `0 ∈ Λ₀`, `n : ℕ∞` with `1 ≤ n`, and `f : Λ → E → E` with
`(x, a) ↦ f a x` of class `C^n` on `U ×ˢ Λ₀`. Let `p ∈ U` be periodic with period `T > 0` for
`fieldOn U (f 0)`, `f 0 p ≠ 0`, and suppose `(X − 1)²` does not divide the characteristic
polynomial of the monodromy. Then there are an open `Λ₁` with `0 ∈ Λ₁ ⊆ Λ₀` and maps `x`, `T′`,
of class `C^n` on `Λ₁`, with `x 0 = p`, `T′ 0 = T`, and, for each `a ∈ Λ₁`, `T′ a > 0`,
`f a (x a) ≠ 0`, and a solution `γ : ℝ → U` of `x′ = f a (x)` with `γ 0 = x a` and period `T′ a`
(Teschl, Lemma 12.7, p. 319, which assumes the orbit hyperbolic).

Tau Ceti's `TauCeti.exists_contMDiffAt_closedOrbit_continuation` continues a nondegenerate
closed orbit of a jointly `C^n` family of fields on a manifold, indexed by a manifold modelled on
a Banach space, with a point and a return time that are `C^n` at the base parameter; 4.1 is its
form for fields on an open set, with the multiplier hypothesis on the monodromy, periodic
solutions of `x′ = f a (x)` in the conclusion, and smoothness on a neighbourhood of the base
parameter.

*Needs:* Mathlib `SeparatingDual.exists_ne_zero`, `Module.End.hasEigenvalue_iff_isRoot_charpoly`,
`contMDiffAt_iff`; Tau Ceti `TauCeti.exists_contMDiffAt_closedOrbit_continuation`,
`Manifold.contMDiffAt_tangentBundle_opens_iff`, `TauCeti.range_returnDerivative_le_ker`,
`TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`,
`TauCeti.hasEigenvalue_normalReturnDerivative_iff`,
`TauCeti.mem_flowDomain_of_flowOf_eq_of_ne_zero`, `TauCeti.flowOf_add`; 2.1
(`isIntegralCurveOn_flowOf_fieldOn`), 2.2.

**Checks.**
- `r′ = r(1 + a − r²)`, `θ′ = 1` (the example of 2.1 with `f a (x, y) = (−y + x(1 + a − r²),
  x + y(1 + a − r²))`), `a ∈ (−1, ∞)`: the circle of radius `√(1 + a)` with period `2π`; the
  numerical return after `2π` from `(√(1 + a), 0)` agrees to `10⁻¹²` for `a = −0.3` and `a = 0.2`,
  so `x a = (√(1 + a), 0)` (with the section `{y = 0}`) and `T′ a = 2π`, smooth in `a`.
- Harmonic oscillator with `f a = (1 + a) · (−y, x)`: `charpoly L = (X − 1)²` and the hypothesis
  fails; the conclusion still holds there (period `2π/(1 + a)`), but for `f a (x) = J x + a x`,
  `J` the rotation generator, every orbit other than the origin spirals for `a ≠ 0` and no periodic
  orbit through points near `p` exists, so the hypothesis cannot be dropped.
- `f 0 p = 0` excluded: an equilibrium has no transverse section.

Route (proved here).
- *The family.* The parameters form the open subset `Λ₀` of `Λ`, a manifold modelled on `Λ`; the
  fields are `fieldOn U (f a)` for `a ∈ Λ₀`. The map `(a, x) ↦ ⟨x, f a x⟩` from `Λ₀ × U` into the
  tangent bundle of `U` is `C^n`: Tau Ceti's `Manifold.contMDiffAt_tangentBundle_opens_iff`
  replaces the tangent bundle of `U` by that of `E`, whose trivialization is the identity, and as
  in 2.1 the charts of `Λ₀ × U` are restrictions of the identity of `Λ × E`, so the condition is
  that `(a, x) ↦ f a x` is `C^n` near each point of `Λ₀ × U`, which is the hypothesis on
  `U ×ˢ Λ₀` read through `(x, a) ↦ (a, x)`.
- *The section and nondegeneracy.* Take `λ₀` with `λ₀ (f 0 p) ≠ 0`
  (`SeparatingDual.exists_ne_zero`) and `S x = λ₀ x` on `U`, smooth and transverse at `p`. By
  `TauCeti.range_returnDerivative_le_ker` and `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`,
  the characteristic polynomial of the monodromy is `X − 1` times that of the normal return
  derivative `N` of this section. As `(X − 1)²` does not divide it, `1` is not a root of the
  characteristic polynomial of `N`, so not an eigenvalue of `N`
  (`Module.End.hasEigenvalue_iff_isRoot_charpoly`), hence not an eigenvalue of the return
  derivative (`TauCeti.hasEigenvalue_normalReturnDerivative_iff`, with `1 ≠ 0`).
- *Continuation.* The continuation theorem at the parameter `0` gives `τ : Λ₀ → ℝ` and
  `c : Λ₀ → U`, `C^n` at `0`, with `τ 0 = T`, `c 0 = p`, and, for `a` near `0`: `c a` returns to
  itself at time `τ a` under the flow of `fieldOn U (f a)`, `S (c a) = S p`,
  `λ₀ (f a (c a)) ≠ 0`, and `1` is not an eigenvalue of the return derivative there. Moreover,
  on a neighbourhood `W` of `(0, T, p)`, which we take open, the solutions `(a, t, x)` of
  `flowOf (fieldOn U (f a)) t x = x` with `S x = S p` are exactly the points `(a, τ a, c a)`.
- *`C^n` on a neighbourhood.* For finite `n`, `C^n` at `0` already gives `C^n` near `0`; the
  following works for every `n`, including `∞`. Let `a₁` be close enough to `0` that the
  properties above hold at `a₁` and `(a₁, τ a₁, c a₁) ∈ W` (continuity of `τ` and `c` at `0`).
  The continuation theorem at the parameter `a₁`, with the period `τ a₁`, the point `c a₁` and the
  same `S` (the level `{S = S (c a₁)}` is `{S = S p}`), gives `τ₁` and `c₁`, `C^n` at `a₁`, with
  `τ₁ a₁ = τ a₁` and `c₁ a₁ = c a₁`, such that for `a` near `a₁` the point `(a, τ₁ a, c₁ a)`
  solves the closed-orbit equation on the section; by continuity at `a₁` it lies in `W`, so
  `τ₁ a = τ a` and `c₁ a = c a`. Hence `τ` and `c` are `C^n` at every point of an open
  neighbourhood `Λ₁ ⊆ Λ₀` of `0`.
- *The conclusion.* Put `x a = c a`, read in `E`, and `T′ a = τ a` for `a ∈ Λ₀` (and `x a = p`,
  `T′ a = T` elsewhere); as the charts of `Λ₀` are restrictions of the identity of `Λ`, they are
  `C^n` on `Λ₁` in the sense of `ContDiffOn`. Shrinking `Λ₁`, `T′ a > 0` by continuity, and
  `f a (x a) ≠ 0` because `λ₀ (f a (x a)) ≠ 0`. As `T′ a ≠ 0`, the flow of `fieldOn U (f a)`
  through `c a` is defined for all times (`TauCeti.mem_flowDomain_of_flowOf_eq_of_ne_zero`), and
  `γ t = flowOf (fieldOn U (f a)) t (c a)`, read in `E`, takes values in `U`, solves
  `x′ = f a (x)` with two-sided derivatives (2.1, `isIntegralCurveOn_flowOf_fieldOn`, on the open
  interval `ℝ`), and is `T′ a`-periodic by the flow law (`TauCeti.flowOf_add`) and
  `flowOf (fieldOn U (f a)) (T′ a) (c a) = c a`.

### Examples

The family `r′ = r(1 + a − r²)`, `θ′ = 1`, whose limit cycle has radius `√(1 + a)`; the rotation
family as the control where the hypothesis fails.

### Dependencies

2.1, 2.2; Tau Ceti's continuation of nondegenerate closed orbits, its return derivative and the
identity between multipliers, and its maximal flows; Mathlib charts and dual vectors.

## Scope and ownership

This roadmap owns: stability and asymptotic stability of a fixed point of a map on a subset, and
the attracting fixed point theorem under a spectral condition on the derivative (1.1, 1.2); fields
on open sets as vector fields on manifolds, and the dictionary between their integral curves and
flows and the solutions of `x′ = f(x)` in the open set (2.1); the monodromy as a named
derivative (2.2); Liouville's formula for the maximal flow on an open set (2.4); orbital stability
of a periodic orbit and its characterization through the Poincaré map (3.1–3.3); the
Andronov–Witt theorem (3.4); the planar divergence criterion (3.5); and persistence of a periodic
orbit whose multiplier `1` is simple, for a field on an open set (4.1).

Already in the libraries and therefore not targets:

- Tau Ceti: the maximal flow on a manifold with its open domain and `C^n` dependence on time and
  initial point (`TauCeti/Geometry/Manifold/Flow/Basic.lean`), and the smooth hitting time of a
  transverse level set with the uniqueness of its germ
  (`TauCeti/Geometry/Manifold/Flow/HittingTime.lean`); this is Teschl's Lemma 6.9, which is
  therefore not restated. Tau Ceti's flow of a globally Lipschitz field, its smoothness and its
  variational equation (`TauCeti/Dynamics/Flow/OfLipschitz.lean`,
  `TauCeti/Dynamics/Flow/Variational.lean`, `TauCeti.hasDerivAt_fderiv_flowOfLipschitz`) cover
  Teschl's Lemma 12.1 for such fields. The compactly supported cut-off of a field near a compact
  set (`TauCeti/Analysis/Calculus/BumpFunction/FiniteDimension.lean`) is what 2.4 uses to pass
  from open sets to globally Lipschitz fields.
- Tau Ceti: the Poincaré map. `TauCeti.flowTransition v S T p`
  (`TauCeti/Geometry/Manifold/Flow/HittingTime.lean`) is the map `z ↦ flowOf v (τ z) z` with `τ`
  the hitting time; `TauCeti.returnDerivative` and `TauCeti.normalReturnDerivative`
  (`TauCeti/Geometry/Manifold/Flow/ReturnDerivative.lean`) are its derivative at `p` and the
  restriction of that derivative to the tangent space of the section. At a periodic point with a
  transverse section, `TauCeti.range_returnDerivative_le_ker` and
  `TauCeti.mfderiv_flowTransition_apply_eq_zero` say that the derivative maps into the tangent
  space of the section and kills the field, and
  `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`
  (`TauCeti/Geometry/Manifold/Flow/Monodromy.lean`) says that the characteristic polynomial of the
  monodromy is `X − 1` times that of the restriction; evaluating at `0` gives equality of their
  determinants. This is Teschl's Lemma 12.1 and Theorem 12.4 with the determinant part of
  Corollary 12.5, which are therefore not restated.
- Tau Ceti: the continuation of a nondegenerate closed orbit of a jointly `C^n` family of fields
  on a manifold, `TauCeti.exists_contMDiffAt_closedOrbit_continuation`
  (`TauCeti/Geometry/Manifold/Flow/Parametric.lean`), with a point and a return time that are
  `C^n` at the base parameter; 4.1 is its form for fields on an open set, with the hypothesis on
  the monodromy and smoothness on a neighbourhood of the base parameter.
- Tau Ceti: Liouville's formula for a flow of a Lipschitz field on an interval,
  `TauCeti.IsFlowOn.det_fderiv` (`TauCeti/Dynamics/Flow/Volume.lean`), which is the formula of
  FlowMatching 1.2; 2.4 is its extension to maximal flows on open sets.
- Tau Ceti: the convergence to `0` of the powers of a real square matrix whose complexification
  has spectral radius below one, which is the criterion of IterativeMethodsForLinearSystems 1.2
  and which 1.2 consumes: `Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one`
  (`TauCeti/Analysis/Matrix/SpectralPower.lean`).
- Mathlib: characteristic polynomials of linear maps, the spectral radius of complex matrices,
  charts and derivatives of maps between manifolds.

Neighbouring roadmaps, cited and not restated. LyapunovStabilityOfODEs owns stability of
equilibria and lists stability of periodic orbits and discrete-time systems as not treated there.
PoincareBendixson owns the existence of periodic orbits in the plane and lists Poincaré return maps
as differentiable maps, Floquet multipliers and the stability of limit cycles as not treated there;
3.5 decides the stability of such a cycle when the flow is that of a `C¹` field on an open
subset of the plane. HyperbolicDynamicsAndThermodynamicFormalism
7.2 lists, as an API item for hyperbolic sets of flows, that a periodic orbit is a hyperbolic set
exactly when the derivative of its return map on the quotient of the tangent space by the field
line has no eigenvalue of modulus `1`; Tau Ceti's identity between multipliers above is the one
on which such a statement rests. SpecialFunctionsMathieu owns Floquet theory for Hill's equation, a
linear
periodic system in time, which is not the monodromy of an autonomous periodic orbit.
PeriodicAveragingForODEs treats fields periodic in time. The roadmaps HartmanGrobmanTheorem (linear
dichotomies and conjugacy near equilibria) and LienardSystemsAndTheVanDerPolOscillator (existence
and uniqueness of the van der Pol limit cycle), both in open pull requests, list periodic orbits
and the Poincaré map, respectively Floquet multipliers, as not treated; 3.5 applies to the van
der Pol cycle once the sign of the integrated divergence along it is known, which that roadmap
does not state.

Not treated here: Floquet's theorem for linear periodic systems (SpecialFunctionsMathieu treats it
for Hill's
equation), the
stable and unstable manifolds of a hyperbolic periodic orbit and the Hartman–Grobman theorem near
it (Teschl's Theorems 12.8–12.10, whose proofs refer back to the corresponding results for
equilibria without being written out), bifurcation of periodic orbits (Hopf, period doubling),
the first-return map as the least-time return (Tau Ceti's hitting time is the return near a given
time, which is enough here), and instability from a multiplier outside the unit disc in dimension
above two. Generality: everything is on a finite-dimensional manifold without boundary, which
includes open subsets of `E` (2.1); 2.4, 3.5 and 4.1 use the coordinates of `E` and are stated on
open sets: on a manifold, the divergence of 2.4 and 3.5 depends on a choice of volume form, and
the manifold form of 4.1 at the base parameter is Tau Ceti's continuation theorem, while 4.1 states
the conclusion for solutions of `x′ = f a (x)` with parameters in a normed space. A Banach-space
version would need maximal flows with `C^n` dependence and hitting
times in infinite dimensions, which are not at the pins; manifolds with boundary would need
flows that may leave through the boundary, and fields that are only Lipschitz would lose the
differentiability of the Poincaré map.

Prior formalization. Immler and Traut formalized the variational equation and the
differentiability of the Poincaré map in Isabelle/HOL (References). In Lean, the public
repository lonaparte/powerlib-personal, read at commit `6d95383`, proves without `sorry`, for a
`C¹` field on `Fin n → ℝ` with the sup norm (globally Lipschitz, or cut off near the orbit in its
`_local` versions) and the section through `x_*(0)` orthogonal to the velocity: the return time
and the Poincaré map with derivative the monodromy deflated along the velocity, and Brauer's
identity `χ_{DΠ}(X) (X − 1) = X χ_M(X)` (`theorem/Periodic/PoincareSection.lean`,
`powerlib.Periodic.PoincareSection.exists_poincareMap`); the Andronov–Witt theorem
(`theorem/Periodic/AndronovWitt.lean`,
`powerlib.Periodic.AndronovWitt.andronov_witt_of_multipliers`): for `f` of class `C¹` and
globally Lipschitz and a `T`-periodic solution `x_*` with `f (x_*(0)) ≠ 0`, if `1` is a simple
root of the characteristic polynomial of the monodromy and every other complex eigenvalue has
modulus less than `1`, then solutions starting near the orbit approach it at an exponential rate,
with an asymptotic phase; `andronov_witt_local` drops the Lipschitz condition and adds that these
solutions exist for all positive times. Its multiplier hypothesis is that of 3.4 and its
conclusion is a quantitative form of asymptotic orbital stability, for a field on all of
`Fin n → ℝ`; 3.4 states the qualitative conclusion for a `C¹` field on a manifold. The same file
proves orbital instability from a multiplier of modulus greater than `1` (`orbit_unstable`); that
stability, respectively local asymptotic stability, of the Poincaré map
gives orbital stability, respectively attraction of nearby solutions
(`theorem/Periodic/AndronovWittCritical.lean`,
`powerlib.Periodic.AndronovWittCritical.orbit_stable_of_poincareMap`,
`orbit_attracts_of_poincareMap`); and Liouville's formula for linear systems
(`theorem/Periodic/Liouville.lean`, `powerlib.Periodic.det_transition`). Those statements are
about solutions on `ℝⁿ` with one choice of section; the statements here are on a manifold, for
every transverse section given as a level set, with orbital stability in the neighbourhood filter
of the orbit, both directions of the equivalence with the Poincaré map, and no asymptotic phase.
The Apache-2.0 repository FormalCommons/symplectic-geometry, read at commit `ef40bb2`, proves
without `sorry`, in `SymplecticGeometry/Geometry/Manifold/VectorField/Pullback.lean`, for an open
subset `U` of a manifold `M` and a vector field `V` on `M`: a curve in `U` is an integral curve of
the restriction of `V` to `U` exactly when, read in `M`, it is an integral curve of `V`
(`VectorField.isMIntegralCurveOn_mpullback_subtypeVal_iff`, with the version for a field on `U`
extended by zero, `VectorField.isMIntegralCurveOn_subtypeVal_comp_extendSectionByZero_iff`); and
the restriction of a field that is `C^m` on `U` is a `C^m` field on `U`
(`VectorField.contMDiff_mpullback_subtypeVal`). With `M = E` the first reduces
`isMIntegralCurveOn_fieldOn_iff` (2.1) to the comparison, in the model space, of integral curves
with solutions of `x′ = f(x)`, which it does not state; the second is one direction of
`contMDiff_fieldOn_iff` in manifold form, and 2.1 adds the converse and the translation to
`ContDiffOn ℝ n f U`. That repository is not a dependency of Tau Ceti, so 2.1 is stated here.
The Apache-2.0 collection google-deepmind/formal-papers, read at commit `73c76b4`, proves without
`sorry` Liouville's formula for a global flow of class `C²` of a `C¹` field on a
finite-dimensional space and for Tau Ceti's flow of a globally Lipschitz `C¹` field
(`PaperLib/Analysis/ODE/LiouvilleFlow.lean`, `ODE.det_fderiv_flow_eq_exp_integral_trace`,
`ODE.det_fderiv_flowOfLipschitz_eq_exp_integral_trace`); 2.4 is the formula for the maximal flow
on an open set. The same collection proves that the monodromy matrix of a nonconstant periodic
solution of a `C¹` field on an open subset of `EuclideanSpace ℝ (Fin n)` fixes the velocity, so
that `1` is a root of its characteristic polynomial
(`PaperLib/Dynamics/Flow/FirstOrderAveraging/PoincareNonintegrability/Criterion.lean`,
`PaperLib.Dynamics.IsNonconstantPeriodicOrbit.isRoot_charpoly_one`), a step of Tau Ceti's
identity between multipliers. No Lean formalization of the planar divergence criterion (3.5) as a
stability statement was found in Mathlib, Tau Ceti, the roadmaps on main or in open pull requests,
or in the public collections atlas-lean, LeanPool, cslib-frontier, physlib, formal-conjectures,
qatlib, powerlib-personal and the lean-CKMA and lean-NASC repositories; the persistence theorem
(4.1) is in Tau Ceti in the manifold form cited above. Nearby results, credited here and not used:
the Apache-2.0 collection
LeanPool/lean-pool, read at commit `c948577d`, proves without `sorry` in
`LeanPool/Hilbert16/Proof/Geometry/ReturnMultiplierIdentity.lean`,
`Hilbert16.returnMultiplierIdentity`, for a planar polynomial field and a smooth transverse
return family along an arc, that the
derivative of the return map is the exponential of the integrated divergence, and in
`FloquetOrbitBridge.lean`, `Hilbert16.floquetOrbitBridge`, a bridge from it to its own notion of a
hyperbolic limit cycle; it is not a dependency of this repository, works with polynomial fields on
`ℝ²`, and does not treat orbital stability. Bastiaan Braams' lean-CKMA, read at commit `a3d5c53`,
proves Liouville's formula for complex linear systems,
`CKMA/Analysis/ODE/PeriodicAndSturm/Floquet.lean`,
`CKMA.IsFundamentalOperator.det_eq_exp_integral_trace`.
The atlas-lean repository of facebookresearch, read at commit `f99a5a5dc`, proves Liouville's
formula for linear fundamental matrices,
`MathlibExt/Analysis/ODE/LinearSystemFundamentalMatrix.lean`, `fundamental_matrix_liouville_det`.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Charpoly/ToMatrix.lean`: `LinearMap.charpoly_toMatrix` (the
  characteristic polynomial of a linear map is that of its matrix in any basis).
- `Matrix.charpoly_map` (characteristic polynomial of the image under a ring map);
  `Matrix.mem_spectrum_iff_isRoot_charpoly`; `LinearMap.toMatrix`;
  `Module.End.hasEigenvalue_iff_isRoot_charpoly` (eigenvalues of an endomorphism of a
  finite-dimensional space are the roots of its characteristic polynomial).
- `ContDiff.lipschitzWith_of_hasCompactSupport` (a `C¹` map with compact support is globally
  Lipschitz); `generalized_tube_lemma`; `IsCompact.isClosed`; `Filter.EventuallyEq.fderiv_eq`;
  `hasFDerivAt_iff_isLittleO_nhds_zero`.
- Manifolds: `Bundle.contMDiffAt_section_iff` (a section is `C^n` at `x₀` iff its coordinate in the
  trivialization at `x₀` is), `contMDiffAt_iff`, `contMDiffAt_iff_contMDiffOn_nhds`,
  `TopologicalSpace.Opens.chartAt_eq`, `isInvertible_mfderiv_extChartAt`;
  `SeparatingDual.exists_ne_zero` (a nonzero vector has a continuous linear form not vanishing on
  it).
- Curves: `IsIntegralCurveOn γ v J` (`γ` has derivative `v t (γ t)` within `J` at each `t ∈ J`),
  `IsIntegralCurve`, `isIntegralCurveOn_univ`; `hasDerivWithinAt_iff_hasFDerivWithinAt`,
  `HasDerivWithinAt.mono`, `HasDerivWithinAt.congr_of_mem`,
  `Topology.IsInducing.continuousWithinAt_iff`; `ContDiffOn.contDiffAt`.

### From Tau Ceti

- `TauCeti/Geometry/Manifold/Flow/Basic.lean`, for `v` with
  `hv : CMDiff n (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))`: `TauCeti.flowOf`,
  `TauCeti.flowDomain`, `TauCeti.isOpen_flowDomain`, `TauCeti.contMDiffOn_flowOf`,
  `TauCeti.isMIntegralCurveOn_flowOf` (the flow is an integral curve on its maximal interval),
  `TauCeti.flowOf_add` (the flow law where defined), `TauCeti.mem_flowDomain`,
  `TauCeti.flowOf_apply`, `TauCeti.mem_flowDomain_zero`, `TauCeti.flowOf_zero`, and, for `v` of
  class `C¹`, `TauCeti.mem_flowDomain_of_flowOf_eq_of_ne_zero` (a point returning to itself at a
  time `s ≠ 0` of its flow domain has its trajectory defined for all times).
- `TauCeti/Geometry/Manifold/IntegralCurve/Maximal.lean`:
  `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval` (an integral curve on an open interval
  through `x` lies in the maximal interval) and `IsMIntegralCurveOn.eqOn_maximalIntegralCurve`
  (and agrees with the maximal curve there).
- `TauCeti/Geometry/Manifold/Flow/HittingTime.lean`, for `hv` of class `C¹`,
  `(T, p) ∈ flowDomain v`, `g` of class `C¹` at `flowOf v T p` and
  `mvfderiv I g (flowOf v T p) (v (flowOf v T p)) ≠ 0`: `TauCeti.flowHittingTime v g T p`,
  `TauCeti.eventually_flowHittingTime` (near `p`, the hitting time lands in the domain and on the
  level), `TauCeti.eventually_eq_flowHittingTime_iff` (near `(T, p)`, landing on the level is
  equivalent to being the hitting time), `TauCeti.contMDiffAt_flowHittingTime` (`C^n` at `p` for
  `1 ≤ n` when `v`, `g` are `C^n`) and `TauCeti.continuousAt_flowHittingTime`; the Poincaré map
  `TauCeti.flowTransition v g T p`, equal to `z ↦ flowOf v (flowHittingTime v g T p z) z` by
  definition, `TauCeti.continuousAt_flowTransition` and `TauCeti.mdifferentiableAt_flowTransition`
  (it is continuous and differentiable at `p`).
- `TauCeti/Geometry/Manifold/Flow/ReturnDerivative.lean`, for `hv` of class `C¹`,
  `(T, p) ∈ flowDomain v`, `flowOf v T p = p`, `g` of class `C¹` at `p` and
  `mvfderiv I g p (v p) ≠ 0`: `TauCeti.returnDerivative v g T p` (the derivative at `p` of
  `TauCeti.flowTransition v g T p`, an endomorphism of the tangent space at `p`),
  `TauCeti.range_returnDerivative_le_ker` (its range lies in the kernel of `mvfderiv I g p`),
  `TauCeti.normalReturnDerivative` (its restriction to that kernel) and
  `TauCeti.hasEigenvalue_normalReturnDerivative_iff` (the two have the same eigenvalues `μ ≠ 0`;
  this one needs only the range condition).
- `TauCeti/Geometry/Manifold/Flow/Monodromy.lean`, under the same hypotheses:
  `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul` (the characteristic polynomial of
  `mfderiv I I (flowOf v T) p` is `X − 1` times that of the normal return derivative) and
  `TauCeti.charpoly_returnDerivative_eq_X_mul` (that of the return derivative is `X` times it;
  this one needs only the range condition and transversality).
- `TauCeti/Geometry/Manifold/Flow/Parametric.lean`:
  `TauCeti.exists_contMDiffAt_closedOrbit_continuation`: for `M` Hausdorff and boundaryless
  modelled on a finite-dimensional space, a Hausdorff boundaryless parameter manifold `N` modelled
  on a complete space, `1 ≤ n`, a family `v` with `(a, x) ↦ ⟨x, v a x⟩` of class `C^n` on
  `N × M`, `(T₀, p) ∈ flowDomain (v a₀)`, `flowOf (v a₀) T₀ p = p`, `g` of class `C^n` at `p`
  with `mvfderiv I g p (v a₀ p) ≠ 0`, and `1` not an eigenvalue of
  `TauCeti.returnDerivative (v a₀) g T₀ p`: there are `τ` and `c`, `C^n` at `a₀`, with
  `τ a₀ = T₀`, `c a₀ = p`; for `a` near `a₀`, `(τ a, c a)` is in the flow domain of `v a`,
  `flowOf (v a) (τ a) (c a) = c a`, `g (c a) = g p`, `mvfderiv I g (c a) (v a (c a)) ≠ 0` and `1`
  is not an eigenvalue of the return derivative of `v a` there; and near `(a₀, T₀, p)` the triples
  `(a, t, x)` with `flowOf (v a) t x = x` and `g x = g p` are exactly those with `t = τ a` and
  `x = c a`.
- `TauCeti/Geometry/Manifold/VectorBundle/Tangent/Restriction.lean`:
  `Manifold.contMDiffAt_tangentBundle_opens_iff` (a map into the tangent bundle of an open subset
  `U` is `C^n` at a point exactly when the same map into the tangent bundle of the ambient
  manifold is).
- `TauCeti/Analysis/Calculus/BumpFunction/FiniteDimension.lean`:
  `ContDiffOn.exists_contDiff_eventuallyEq_on_isCompact` (`f` of class `C^n` on an open `U`
  and compact `K ⊆ U` give a `C^n` map `g` with compact support in `U`, equal to `f` near each
  point of `K`).
- `TauCeti/Dynamics/Flow/OfLipschitz.lean`, for `hv : LipschitzWith K v`:
  `TauCeti.flowOfLipschitz v hv`, `TauCeti.hasDerivAt_flowOfLipschitz`,
  `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn` (a solution on the interval between `0` and
  `t` is the orbit of its initial value).
- `TauCeti/Dynamics/Flow/Interval.lean` and `TauCeti/Dynamics/Flow/Volume.lean`:
  `TauCeti.IsFlowOn v φ a b` (`φ a = id`, and each `t ↦ φ t x` is an integral curve of `v` on
  `[a, b]`) and `TauCeti.IsFlowOn.det_fderiv`: for `v` continuous in time on `[a, b]`,
  `K`-Lipschitz and differentiable in space for times in `[a, b]`, with
  `(s, x) ↦ fderiv ℝ (v s) x` continuous on `[a, b] × E`, `E` complete and `t ∈ [a, b]`,
  `det (fderiv ℝ (φ t) x) = exp (∫ s in a..t, trace (fderiv ℝ (v s) (φ s x)))`.
- `TauCeti/Analysis/Matrix/SpectralPower.lean`:
  `Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one` (for a real square matrix `G`,
  `G ^ k → 0` exactly when the spectral radius of `G.map (↑) : Matrix ι ι ℂ` is less than `1`).

## References

- Gerald Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in
  Mathematics 140, American Mathematical Society, 2012. Author's preliminary version:
  https://www.mat.univie.ac.at/~gerald/ftp/book-ode/ode.pdf (§6.4, Lemma 6.9, pp. 196–197;
  Theorem 10.1, p. 283, and §10.2, p. 284; §12.1–12.2, Lemmas 12.1, 12.2, 12.6, 12.7, Corollaries
  12.3, 12.5, Theorem 12.4 and (12.11), pp. 315–319).
- Fabian Immler and Christoph Traut, *The flow of ODEs: formalization of variational equation and
  Poincaré map*, Journal of Automated Reasoning 62 (2019), 215–236,
  https://doi.org/10.1007/s10817-018-9449-5.
