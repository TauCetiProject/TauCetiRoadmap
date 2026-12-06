# Roadmap: periodic orbits and the Poincaré map

**Summary.** A periodic orbit of a vector field is a closed curve traced by a solution. Its
stability is read off from the Poincaré map: start on a small hypersurface through a point of the
orbit, transverse to the field, and follow the flow until it returns to the hypersurface. The
point of the orbit is a fixed point of that map, and the orbit attracts its neighbours exactly
when this fixed point attracts its neighbours on the hypersurface. The derivative of the flow
over one period, the monodromy, carries the same information: it fixes the field at the point,
so `1` is a root of its characteristic polynomial, and the remaining roots, counted with
multiplicity once one copy of `1` is removed, are the nontrivial Floquet multipliers: they are the
eigenvalues of the derivative of the Poincaré map on the tangent space of the hypersurface. This roadmap develops
that theory for a vector field on a finite-dimensional manifold without boundary, which covers
fields on open subsets of a finite-dimensional real normed space.

The headline theorems are these.

- **Multipliers and the Poincaré map.** At a periodic point, the characteristic polynomial of the
  monodromy is `X − 1` times the characteristic polynomial of the derivative of the Poincaré map
  on the tangent space of the section, and the two determinants agree.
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

The roadmap builds on Tau Ceti's maximal flow of a vector field on a manifold, its smooth
dependence on time and initial point, and its hitting time of a transverse hypersurface, which is
the smooth return time used to define the Poincaré map; on Tau Ceti's flow of a globally Lipschitz
field and its smooth cut-off of a field near a compact set; on Mathlib's
characteristic polynomials and implicit function theorem; on Liouville's formula for flows of
Lipschitz fields from FlowMatching; and on the convergence of matrix powers from
IterativeMethodsForLinearSystems.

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
  value. `poincareMap v S T p z = flowOf v (flowHittingTime v S T p z) z`. At a periodic point
  this is the return map to the section near `p`, for the return near time `T`; if `T` is `k`
  times the least period it is the `k`-th iterate of the first-return map.
- **Monodromy and multipliers.** `monodromy v T p` is the derivative at `p` of the time-`T` map,
  `poincareDeriv v S T p` the derivative at `p` of the Poincaré map, and `sectionForm S p` the
  derivative of `S` at `p`, a linear form on `E`; its kernel is the tangent space of the section.
  The *Floquet multipliers* are the complex roots of the characteristic polynomial of the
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

Route (proved here; Teschl refers to an adapted norm, Problem 3.48).
- *Powers.* Let `G` be the matrix of `L` in a basis (`LinearMap.toMatrix`). Its characteristic
  polynomial is that of `L` (`LinearMap.charpoly_toMatrix`), and that of its complexification is
  the image under `ℝ → ℂ` (`Matrix.charpoly_map`); the spectrum of the complexified matrix is the
  set of its roots (`Matrix.mem_spectrum_iff_isRoot_charpoly`), finite, so the spectral radius is
  the largest modulus of a root, which is less than `1`. IterativeMethodsForLinearSystems 1.2
  gives `G^k → 0`, hence `L^k → 0` in operator norm. Fix `N ≥ 1` with `‖L^N‖ ≤ 1/2`, and put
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

**Checks.**
- `g(x) = x/2 + x²` on `ℝ`: `L = 1/2`, root `1/2`; from `0.1` the iterates reach about `1.3·10⁻¹⁹`
  after `60` steps.
- Non-hyperbolic control: `g(x) = x + x³` has `L = 1`, and the hypothesis fails; `0` is not stable
  (from `0.01` the iterates exceed `1` after `5007` steps). The rotation by `π/2` has roots `±i` of
  modulus `1`; the hypothesis fails, and `0` is stable but not asymptotically stable.
- `E = 0`: the characteristic polynomial is `1`, it has no roots, and the conclusion holds since
  every neighbourhood of `p` is the whole space. `L = 0` (for example `g` constant): the only root is `0`, and every
  orbit is at `p` after one step.

*Needs:* Mathlib `LinearMap.toMatrix`, `LinearMap.charpoly_toMatrix`, `Matrix.charpoly_map`,
`Matrix.mem_spectrum_iff_isRoot_charpoly`, `hasFDerivAt_iff_isLittleO_nhds_zero`;
IterativeMethodsForLinearSystems 1.2.

### Examples

The maps `x/2 + x²` and `x + x³` on `ℝ` and the rotation by `π/2` of 1.2.

### Dependencies

Mathlib characteristic polynomials of matrices and linear maps, spectra of complex matrices;
IterativeMethodsForLinearSystems 1.2.

## Layer 2: the Poincaré map and the monodromy

### 2.1 Fields on an open set

Define `fieldOn U f` as in the Conventions, and prove `contMDiff_fieldOn_iff`: for `n : ℕ∞`,
`fieldOn U f` is a `C^n` vector field on the manifold `U` exactly when `ContDiffOn ℝ n f U`.

Route (proved here). Both sides are local, and `U` is open, so it suffices to compare them at a
point `x₀ ∈ U`. By Mathlib's `Bundle.contMDiffAt_section`, the section is `C^n` at `x₀` exactly
when its coordinate in the trivialization at `x₀` of the tangent bundle is. The chart of `U` at
`x₀` is the restriction of the identity of `E` to `U` (`TopologicalSpace.Opens.chartAt_eq` and
the model `𝓘(ℝ, E)`), the coordinate changes of the tangent bundle are derivatives of coordinate
changes, which are identities, so that coordinate is `x ↦ f x` on `U`. A map from `U` into `E`
of that form is `C^n` at `x₀` as a map of manifolds exactly when `f` is `C^n` at `x₀` (the chart
is the identity, `contMDiffAt_iff` with the model space), and on the open set `U`, `ContDiffOn`
is `ContDiffAt` at every point.

**Checks.**
- `U = E` and `f` linear: both sides hold for every `n`. `U = ∅`: both sides hold vacuously.
- `f(x) = |x|` on `U = (0, ∞) ⊆ ℝ` is smooth on `U` though not at `0`; both sides hold, since `0`
  is not a point of the manifold.

*Needs:* Mathlib `Bundle.contMDiffAt_section`, `contMDiffAt_iff`, `ContDiffOn.contDiffAt`.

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
- The example of 2.3: `η t = (cos t, sin t)` takes values in `U = ℝ² ∖ {0}`, solves
  `x′ = f(x)` (there `r = 1`, so `f (η t) = (−sin t, cos t) = η′ t`), and is `2π`-periodic, so
  `(1, 0)` is periodic with period `2π`.

*Needs:* Mathlib `IsIntegralCurveOn`, `IsIntegralCurve`, `isIntegralCurveOn_univ`,
`TopologicalSpace.Opens.chartAt_eq`, `hasDerivWithinAt_iff_hasFDerivWithinAt`,
`Topology.IsInducing.continuousWithinAt_iff`, `HasDerivWithinAt.mono`,
`HasDerivWithinAt.congr_of_mem`; Tau Ceti `TauCeti.isMIntegralCurveOn_flowOf`,
`TauCeti.mem_flowDomain`, `TauCeti.flowOf_apply`, `TauCeti.mem_flowDomain_zero`,
`TauCeti.flowOf_zero`, `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval`,
`IsMIntegralCurveOn.eqOn_maximalIntegralCurve`.

### 2.2 The monodromy and the Poincaré map

Define `monodromy`, `poincareMap`, `sectionForm` and `poincareDeriv` as in the Conventions.
(Definitions.)

### 2.3 The multipliers are those of the Poincaré map, and `1`

Prove `charpoly_monodromy_eq`: let `v` be a `C¹` vector field, `(T, p) ∈ flowDomain v` with
`flowOf v T p = p`, and `S` be `C¹` at `p` with `ℓ = sectionForm S p` satisfying `ℓ (v p) ≠ 0`.
Write `L = monodromy v T p` and `D = poincareDeriv v S T p`. Then `ℓ ∘ D = 0`, `D (v p) = 0`, `D`
maps `ker ℓ` into itself, and the characteristic polynomial of `L` is `X − 1` times that of the
restriction of `D` to `ker ℓ`, whose determinant equals that of `L` (Teschl, Lemma 12.1, p. 316,
Theorem 12.4, p. 317, and the determinant part of Corollary 12.5, p. 318).

Route (proved here).
- *Regularity and the hitting time.* Tau Ceti's `contMDiffAt_flowHittingTime` and
  `contMDiffAt_flowOf_flowHittingTime` make the hitting time `τ` and the Poincaré map
  differentiable at `p`, and `flowHittingTime_self` gives `τ p = T`, so `poincareMap v S T p p =
  flowOf v T p = p`. The field is fixed by the period: `t ↦ flowOf v t p` has derivative
  `v (flowOf v t p)` (`isMIntegralCurveOn_flowOf`), and for `t` near `0`, by `flowOf_add` applied
  twice and `flowOf v T p = p`, `flowOf v T (flowOf v t p) = flowOf v (t + T) p =
  flowOf v t (flowOf v T p) = flowOf v t p`; differentiating the two ends at `t = 0` by the chain
  rule gives `L (v p) = v p` (Teschl's (12.8); here it is this short computation).
- *The derivative of the return map.* By the chain rule for `z ↦ Φ (τ z, z)`, `Φ (t, z) = flowOf v t z`, which is
  differentiable at `(T, p)` (`contMDiffOn_flowOf`, `isOpen_flowDomain`), with `mfderiv_comp` and
  `mfderiv_prod_eq_add` (the derivative of `Φ` in time being the field), `D w = L w + (dτ w) v p`. Since `S` is constant along the
  Poincaré map near `p` (`eventually_flowHittingTime`, and `S (flowOf v T p) = S p`),
  `ℓ ∘ D = 0`; the formula gives `dτ w = −ℓ (L w) / ℓ (v p)`. Hence
  `D (v p) = v p − (ℓ (v p) / ℓ (v p)) v p = 0`, and `D` maps `E` into `ker ℓ`.
- *Block form.* `E = ℝ v p ⊕ ker ℓ` since `ℓ (v p) ≠ 0`. In a basis `v p, e₁, …, e_k` with the
  `eᵢ` a basis of `ker ℓ` (Mathlib `Module.Basis.mkFinCons`), `L (v p) = v p` and, for `w ∈ ker ℓ`,
  `L w = D w + c(w) v p` with `c(w) = ℓ (L w) / ℓ (v p)`. So the matrix of `L` is block upper
  triangular with blocks `1` and the matrix of `D` on `ker ℓ`, and
  `Matrix.charpoly_fromBlocks_zero₂₁`, `LinearMap.charpoly_toMatrix` and
  `Matrix.det_fromBlocks_zero₂₁` give both identities.

**Checks** (recomputed numerically and symbolically).
- `r′ = r(1 − r²)`, `θ′ = 1`, that is `f(x, y) = (−y + x(1 − r²), x + y(1 − r²))` on `ℝ²`
  (Teschl's example after Theorem 12.4, p. 318, and after Lemma 12.6, p. 319), with
  `p = (1, 0)` and `T = 2π`: integrating the variational equation numerically gives
  `L = diag(e^(−4π), 1)` to `10⁻¹²`. With `S(x, y) = y`, `ℓ = (0, 1)`, `v p = (0, 1)`, and the
  Poincaré map is `(x, y) ↦ (R(x, y), 0)`, `R` the radius after the angle `2π − atan2(y, x)`; its
  derivative, computed symbolically, is `D = [[e^(−4π), 0], [0, 0]]`, so `ℓ ∘ D = 0`,
  `D (v p) = 0`, `ker ℓ = ℝ (1, 0)` with `D = e^(−4π)` there, and
  `(X − 1)(X − e^(−4π))` is the characteristic polynomial of `L`, as computed.
- `T = 0`: `L` is the identity, `τ` the time to reach the level of `S` through `p`, `D` the
  projection onto `ker ℓ` along `v p`, and the identity reads `(X − 1)^(k+1) = (X − 1)(X − 1)^k`.
- `T = 4π` in the example (twice the least period): `L = diag(e^(−8π), 1)` and `D` on `ker ℓ` is
  `e^(−8π)`, the second iterate.
- Harmonic oscillator `f(x, y) = (−y, x)`, `p = (1, 0)`, `T = 2π`: `L` is the identity
  (numerically to `10⁻¹³`), the Poincaré map on `{y = 0}` is the identity near `p`, and both sides
  are `(X − 1)²`.
- An equilibrium (`v p = 0`) violates `ℓ (v p) ≠ 0`; so does `E = 0`.

*Needs:* Tau Ceti `TauCeti.flowHittingTime`, `TauCeti.flowHittingTime_self`,
`TauCeti.eventually_flowHittingTime`, `TauCeti.contMDiffAt_flowHittingTime`,
`TauCeti.contMDiffAt_flowOf_flowHittingTime`, `TauCeti.contMDiffAt_flowOf_comp`,
`TauCeti.isMIntegralCurveOn_flowOf`, `TauCeti.flowOf_add`, `TauCeti.contMDiffOn_flowOf`,
`TauCeti.isOpen_flowDomain`; Mathlib `mfderiv_comp`, `mfderiv_prod_eq_add`, `Module.Basis.mkFinCons`,
`LinearMap.charpoly_toMatrix`, `Matrix.charpoly_fromBlocks_zero₂₁`, `Matrix.det_fromBlocks_zero₂₁`.

### 2.4 Liouville's formula on an open set

Prove `det_monodromy_eq_exp_integral`: for `U` open in `E`, `f` of class `C¹` on `U`, and
`(T, p) ∈ flowDomain (fieldOn U f)`, the determinant of `monodromy (fieldOn U f) T p` is
`exp (∫ t in 0..T, trace (fderiv ℝ f (flowOf (fieldOn U f) t p)))` (Teschl, (12.11), p. 318,
there for a global field). No periodicity is assumed.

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
- *Liouville.* For `T ≥ 0`, apply FlowMatching 1.2 to the autonomous field `s ↦ g` with flow
  `ψ` on `[0, T]` (`ψ 0 = id`, integral curves by `hasDerivAt_flowOfLipschitz`; `g` is
  Lipschitz, differentiable, with continuous derivative): `det (fderiv ℝ (ψ T) p)` is
  `exp ∫_0^T trace (fderiv ℝ g (ψ t p))`. For `T < 0`, apply it to the field `−g` on `[0, −T]`,
  whose flow is `s ↦ ψ (−s)`, and substitute `t = −s`. Finally `fderiv ℝ g = fderiv ℝ f` at the
  points of `K` (`Filter.EventuallyEq.fderiv_eq`).

**Checks.**
- The example of 2.3: on the unit circle `div f = 2 − 4r² = −2`, so the formula gives
  `e^(−4π) = det L`, matching the computed `det L = 3.4873423562·10⁻⁶` to ten digits.
- `T = 0`: both sides are `1`. Linear `f(x) = A x` on `U = E`: the formula is
  `det (exp (T A)) = e^(T trace A)`.
- `T < 0`: for the example, `T = −2π` gives `L = diag(e^(4π), 1)` and integral `+4π`.

*Needs:* Tau Ceti `ContDiffOn.exists_contDiff_eventuallyEq_on_isCompact`,
`TauCeti.flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz`,
`TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn`, `TauCeti.isOpen_flowDomain`,
`TauCeti.contMDiffOn_flowOf`; Mathlib
`ContDiff.lipschitzWith_of_hasCompactSupport`, `generalized_tube_lemma`,
`TopologicalSpace.Opens.chartAt_eq`,
`Filter.EventuallyEq.fderiv_eq`; FlowMatching 1.2; 2.1 (`contMDiff_fieldOn_iff`,
`isIntegralCurveOn_flowOf_fieldOn`).

### Examples

The planar field `r′ = r(1 − r²)`, `θ′ = 1` of 2.3 and 2.4 with its multiplier `e^(−4π)`; the
harmonic oscillator as the control with both multipliers `1`.

### Dependencies

Tau Ceti maximal flows, hitting times, flows of Lipschitz fields and the smooth cut-off; Mathlib
characteristic polynomials and block matrices; FlowMatching 1.2.

## Layer 3: orbital stability

### 3.1 Orbital stability

Define `IsOrbitallyStable` and `IsAsymptoticallyOrbitallyStable` as in the Conventions (Teschl,
§12.1, p. 315, where the orbit is required to stay near the periodic orbit; the neighbourhood
filter `𝓝ˢ K` of the set is the formal version of "near"). (Definitions.)

### 3.2 Orbital stability through the Poincaré map

Prove `isOrbitallyStable_iff_isStableFixedPointOn`: for a `C¹` field `v`, `0 < T`, `p` periodic
with period `T`, and `S` as in 2.3, the orbit `K` of `p` is orbitally stable exactly when `p` is a
stable fixed point of `poincareMap v S T p` on the section `Σ = {z | S z = S p}` (Teschl, Lemma
12.2, p. 317).

Route (proved here; Teschl's proof leaves the tube around the orbit and the converse implicit).
Write `P = poincareMap v S T p`, `τ` its hitting time and `τ₀ = flowHittingTime v S 0 p` the
hitting time near `0` of the same level, with `τ₀ p = 0`. Facts used in both directions:
- *(a) The orbit.* The maximal interval through `p` is `ℝ`: since `flowOf v T p = p`,
  `TauCeti.mem_maximalIntegralCurveInterval_maximalIntegralCurve_iff` (with `mem_flowDomain`) says
  that `t` lies in it exactly when `T + t` does, and an interval invariant under translation by
  `T ≠ 0` is `ℝ`; and `K` is the image of `[0, T]`, compact.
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
  (`contMDiffAt_flowOf_flowHittingTime` with `T := 0`), there is an open `Ũ ∋ p` such that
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

**Checks.**
- The example of 2.3: `K` is the unit circle, `Σ = {y = 0}`, and `P(x, 0) = (R(x), 0)` with
  `R(x) = (1 + (x⁻² − 1) e^(−4π))^(−1/2)` (symbolically verified to solve the radial equation);
  `p = (1, 0)` is asymptotically stable for `R`, and the circle attracts.
- Harmonic oscillator: `P` is the identity on `{y = 0}` near `p`, stable; the circle is
  orbitally stable (orbits are concentric circles). Neither is asymptotic.
- `T = 0`: the statement is false, so it assumes `0 < T` (for `T = 0`, `P` is the projection
  along the flow and `p` is always a stable fixed point, while the orbit may be unstable). `T < 0`
  is excluded for the same reason; it would test the reversed field.
- `T = 2T₀`: `P` is the square of the first-return map, which is stable exactly when the
  first-return map is (finitely many continuous iterates).

*Needs:* Tau Ceti `TauCeti.flowOf_add`, `TauCeti.isOpen_flowDomain`,
`TauCeti.eventually_flowHittingTime`, `TauCeti.eventually_eq_flowHittingTime_iff`,
`TauCeti.contMDiffAt_flowHittingTime`, `TauCeti.mem_flowDomain`,
`TauCeti.mem_maximalIntegralCurveInterval_maximalIntegralCurve_iff`; Mathlib
`generalized_tube_lemma`, `IsCompact.isClosed`; 2.3 for `v p ≠ 0`.

### 3.3 Asymptotic orbital stability through the Poincaré map

Prove `isAsymptoticallyOrbitallyStable_iff`: under the hypotheses of 3.2, the orbit is
asymptotically orbitally stable exactly when `p` is an asymptotically stable fixed point of the
Poincaré map on `Σ` (Teschl, Lemma 12.2, p. 317).

Route (proved here). Stability is 3.2. *Fixed point ⇒ orbit:* with `N` from 3.2 built from
`V′ ∩ W′`, where `V′` is the neighbourhood of the convergence and `W′` the one that stability of
`P` gives for `W₀` (so that every iterate stays where `P` is the return map), each `x ∈ N` reaches `z ∈ Σ ∩ V′`; `P^[m] z → p`, the
`m`-th return time is a sum of hitting times tending to infinity, and between returns the orbit
stays within any prescribed neighbourhood `U` of `K` once `P^[m] z` lies in the `W` of 3.2's
second part for `U`; so `flowOf v t x` is eventually in `U`. *Orbit ⇒ fixed point:* for `x ∈ Σ`
near `p`, the iterates stay in `W₁` (3.2, first part); given a neighbourhood `W ⊆ W₁` of `p`,
the forward orbit is eventually in the neighbourhood `(closure W₁ ∩ Σ ∩ Wᶜ)ᶜ` of `K`, and the
iterates `P^[m] x` are points of that orbit at times tending to infinity, so eventually in `W`.

**Checks.** The example of 2.3 (asymptotic on both sides); the harmonic oscillator (stable, not
asymptotic, on both sides); `T = 0` excluded as in 3.2.

*Needs:* 3.2 and its route.

### 3.4 Andronov–Witt

Prove `isAsymptoticallyOrbitallyStable_of_multipliers`: for a `C¹` field `v`, `0 < T`, `p`
periodic with period `T` and `v p ≠ 0`, if the characteristic polynomial of `monodromy v T p` is
`(X − 1) * q` and every complex root of `q` has modulus less than `1`, the orbit of `p` is
asymptotically orbitally stable (Teschl, Corollary 12.3, p. 317, with Theorem 12.4).

Route (proved here).
- *A section.* The derivative of `extChartAt I p` at `p` is invertible
  (`isInvertible_mfderiv_extChartAt`), so it maps `v p ≠ 0` to `u ≠ 0`, and
  `SeparatingDual.exists_ne_zero` gives a linear form `λ₀` with `λ₀ u ≠ 0`. Put
  `S = λ₀ ∘ extChartAt I p`; it is smooth near `p` and `sectionForm S p (v p) = λ₀ u ≠ 0`.
- *The multipliers of `P`.* 2.3 gives `charpoly L = (X − 1) · χ` with `χ` the characteristic
  polynomial of `D` on `ker ℓ`; cancelling `X − 1` in `ℝ[X]`, `χ = q`. Since `D` maps `E` into
  `ker ℓ` and kills `v p`, in the basis of 2.3's block form the matrix of `D` is block triangular
  with blocks `0` and the matrix of `D` on `ker ℓ`, so the characteristic polynomial of `D` on
  `E` is `X · q`, whose complex roots are `0` and those of `q`.
- *Chart transfer.* Let `φ = extChartAt I p` and `g = φ ∘ P ∘ φ.symm`, a map `E → E` (a junk value
  outside the chart's target is harmless). `g (φ p) = φ p`, `g` is differentiable at `φ p` with
  derivative conjugate to `D` (chain rule, `isInvertible_mfderiv_extChartAt`), so with the same
  characteristic polynomial. 1.2 makes `φ p` asymptotically stable for `g` on `E`. Since `φ` is a
  homeomorphism between neighbourhoods of `p` and `φ p`, and iterates that stay in the chart's
  source satisfy `g^[m] ∘ φ = φ ∘ P^[m]` (induction), stability and convergence transfer, and `p`
  is asymptotically stable for `P` on all of `M`, so on `Σ`.
- *Conclusion.* 3.3.

**Checks.**
- The example of 2.3: `charpoly L = (X − 1)(X − e^(−4π))`, `q = X − e^(−4π)`, root `e^(−4π) < 1`;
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

*Needs:* Mathlib `isInvertible_mfderiv_extChartAt`, `SeparatingDual.exists_ne_zero`,
`LinearMap.charpoly_toMatrix`, `Matrix.charpoly_fromBlocks_zero₂₁`; 1.2, 2.3, 3.3.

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

Route (proved here).
- *The multiplier.* By 2.1 the field is `C¹`. The characteristic polynomial of `L` has degree `2`
  and the root `1` (from 2.3 with the section `S z = λ₀ z`, `λ₀ (f p) ≠ 0`), so it is
  `(X − 1)(X − μ)` with `μ = det L = e^I` by 2.4.
- *`I < 0`.* `μ ∈ (0, 1)`; 3.4 with `q = X − μ`.
- *`I > 0`.* `μ > 1`. With `S z = λ₀ z`, `ker λ₀ = ℝ w` and, by 2.3, `D w = μ w`. Suppose the orbit
  were orbitally stable; by 3.2, `p` is a stable fixed point of `P` on `Σ = {λ₀ z = λ₀ p}`, which
  near `p` is the segment `p + a w`. Choose `δ > 0` with
  `‖P y − p − D (y − p)‖ ≤ ((μ − 1)/2) ‖y − p‖` for `y ∈ Σ`, `‖y − p‖ < δ`. For such `y`,
  `y − p ∈ ker λ₀`, so `D (y − p) = μ (y − p)` and `‖P y − p‖ ≥ ρ ‖y − p‖` with
  `ρ = (μ + 1)/2 > 1`; and `P y ∈ Σ`. Stability with `W` the `δ`-ball gives `V`; take
  `y = p + a w ∈ V ∩ Σ` with `a ≠ 0`.
  All iterates stay in the `δ`-ball, so `‖P^[m] y − p‖ ≥ ρ^m ‖y − p‖ → ∞`, a contradiction.

**Checks.**
- The example of 2.3: `div f = −2` on the circle, `I = −4π < 0`, asymptotically orbitally stable.
- Reversed field: `div = +2`, `I = 4π > 0`, the circle repels (the symbolic multiplier is
  `e^(4π)`), not orbitally stable.
- Harmonic oscillator: `I = 0`; the theorem says nothing, and the orbit is stable but not
  asymptotically stable, so neither conclusion could hold in general.
- `f p = 0` is excluded: at an equilibrium the orbit is a point and the sign of `I` alone does not
  decide stability.

*Needs:* Mathlib `SeparatingDual.exists_ne_zero`, `hasFDerivAt_iff_isLittleO_nhds_zero`; 2.1,
2.3, 2.4, 3.2, 3.4.

### Examples

The circle `r = 1` of `r′ = r(1 − r²)` (attracting, `I = −4π`), its time reversal (repelling,
`I = 4π`), the harmonic oscillator (stable, not asymptotically), and the circle as a manifold
(the whole space is the orbit).

### Dependencies

1.2, 2.1, 2.3, 2.4; Tau Ceti maximal flows and hitting times; Mathlib charts and dual vectors.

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

Route (proved here).
- *Suspension.* On the open set `Ũ = U ×ˢ Λ₀` of `E × Λ`, let `F (x, a) = (f a x, 0)`; it is
  `C^n` on `Ũ` and, by 2.1, a `C^n` field `fieldOn Ũ F`; for `a ∈ Λ₀`, `f a` is `C^n` on `U`.
  Its flow is `(t, (x, a)) ↦ (flowOf (fieldOn U (f a)) t x, a)`, with the same flow domain, by the
  dictionary of 2.1 in both directions. Maximal intervals are open intervals containing `0`
  (`isOpen_maximalIntegralCurveInterval`, `ordConnected_maximalIntegralCurveInterval`,
  `TauCeti.mem_flowDomain`). On the maximal interval `J` through `x` for `f a`, the curve
  `t ↦ (flowOf (fieldOn U (f a)) t x, a)`, read in `E × Λ`, solves `y′ = F(y)` with values in `Ũ`
  (`isIntegralCurveOn_flowOf_fieldOn`), so `flowOf_fieldOn_eq_of_isIntegralCurveOn` for `Ũ` and
  `F` puts `J` inside the maximal interval through `(x, a)` and identifies the two flows on `J`.
  Conversely, on the maximal interval `J̃` through `(x, a)` the flow of `fieldOn Ũ F`, read in
  `E × Λ`, solves `y′ = F(y)`; its second component has derivative `0` on the interval `J̃`, so
  it is constantly `a` (`Convex.is_const_of_fderivWithin_eq_zero`), and its first component solves
  `x′ = f a (x)` with values in `U`, so the same theorem for `U` and `f a` puts `J̃` inside `J`.
  Hence `(p, 0)` is periodic with period `T`.
- *Return map with parameters.* Take `λ₀` with `λ₀ (f 0 p) ≠ 0` (`SeparatingDual.exists_ne_zero`)
  and `S (x, a) = λ₀ x`; it is transverse at `(p, 0)`. Tau Ceti's hitting time for this field and
  `S` is `C^n` at `(p, 0)` (`contMDiffAt_flowHittingTime`, `contMDiffAt_flowOf_flowHittingTime`),
  so `𝒫 (y, a) = P_a (y)`, the first component of the Poincaré map of the suspension, is `C^n`
  near `(p, 0)`, with `𝒫 (p, 0) = p`.
- *Implicit function.* Let `H = ker λ₀`, and `G (h, a) = 𝒫 (p + h, a) − p − h` restricted to
  `h ∈ H`, followed by the projection `π` onto `H` along `f 0 p`. Since `λ₀ ∘ 𝒫 = λ₀ p`, the
  component along `f 0 p` of `𝒫 (p + h, a) − p − h` is `0`, so `G = 0` exactly when
  `𝒫 (p + h, a) = p + h`. The partial derivative of `G` in `h` at `(0, 0)` is `D|_H − id`, with
  `D = poincareDeriv` at `a = 0`. By 2.3, `charpoly L = (X − 1) · charpoly (D|_H)`, so `1` is not
  a root of `charpoly (D|_H)` because `(X − 1)²` does not divide `charpoly L`; hence `D|_H − id`
  is invertible. Mathlib's `ContDiffAt.implicitFunction` (with
  `ContDiffAt.contDiffAt_implicitFunction`, `ContDiffAt.eventually_apply_implicitFunction`,
  `ContDiffAt.implicitFunction_apply_self`) gives a `C^n` map `a ↦ h a`
  near `0` with `G (h a, a) = 0` and `h 0 = 0`.
- *The family.* Put `x a = p + h a` and `T′ a = τ (x a, a)`, the hitting time; both are `C^n`
  near `0`, `x 0 = p`, `T′ 0 = T` (`flowHittingTime_self`), and on a small open `Λ₁` also
  `T′ a > 0` and `f a (x a) ≠ 0` by continuity. The flow of `x a` under `f a` returns to `x a` at
  time `T′ a`, so the maximal integral curve through `x a` is defined on `ℝ` (as in 3.2 (a)),
  `γ t = flowOf (fieldOn U (f a)) t (x a)`, coerced to `E`, is `T′ a`-periodic, stays in `U` and
  solves the equation (2.1, `isIntegralCurveOn_flowOf_fieldOn` on the open interval `ℝ`, so with
  two-sided derivatives).
- *`C^n` on a neighbourhood.* The lemmas above give `C^n` at `0`, which for `n = ∞` does not by
  itself give `C^n` on a neighbourhood; the same construction is therefore made at every `a₁`
  near `0`. The hitting time `τ` is `C¹`, so continuous, near `(p, 0)`; at `(x a₁, a₁)` the section
  is still transverse, and `τ` agrees near that point with the hitting time based there for the
  time `T′ a₁` (`eventuallyEq_flowHittingTime`), which is `C^n` at that point. So `G` is `C^n` at
  `(h a₁, a₁)`, where its partial derivative in `h` is still invertible (an open condition), and
  the implicit function based at `(h a₁, a₁)` is `C^n` at `a₁`. By the local uniqueness of the
  implicit function at `(0, 0)` (`ContDiffAt.eventually_apply_eq_iff_implicitFunction`) both
  agree with `h` near `a₁`, so `h`, `x` and `T′` are `C^n` at `a₁`. `Λ₁` is taken inside the
  neighbourhood of `0` where all of this holds.

**Checks.**
- `r′ = r(1 + a − r²)`, `θ′ = 1` (the example of 2.3 with `f a (x, y) = (−y + x(1 + a − r²),
  x + y(1 + a − r²))`), `a ∈ (−1, ∞)`: the circle of radius `√(1 + a)` with period `2π`; the
  numerical return after `2π` from `(√(1 + a), 0)` agrees to `10⁻¹²` for `a = −0.3` and `a = 0.2`,
  so `x a = (√(1 + a), 0)` (with the section `{y = 0}`) and `T′ a = 2π`, smooth in `a`.
- Harmonic oscillator with `f a = (1 + a) · (−y, x)`: `charpoly L = (X − 1)²` and the hypothesis
  fails; the conclusion still holds there (period `2π/(1 + a)`), but for `f a (x) = J x + a x`,
  `J` the rotation generator, every orbit other than the origin spirals for `a ≠ 0` and no periodic
  orbit through points near `p` exists, so the hypothesis cannot be dropped.
- `f 0 p = 0` excluded: an equilibrium has no transverse section.

*Needs:* Mathlib `ContDiffAt.implicitFunction`, `ContDiffAt.contDiffAt_implicitFunction`,
`ContDiffAt.eventually_apply_implicitFunction`, `ContDiffAt.implicitFunction_apply_self`,
`ContDiffAt.eventually_apply_eq_iff_implicitFunction`, `SeparatingDual.exists_ne_zero`; Tau Ceti
`TauCeti.contMDiffAt_flowHittingTime`, `TauCeti.eventuallyEq_flowHittingTime`,
`TauCeti.contMDiffAt_flowOf_flowHittingTime`, `TauCeti.flowHittingTime_self`,
`TauCeti.mem_maximalIntegralCurveInterval_maximalIntegralCurve_iff`, `TauCeti.mem_flowDomain`,
`isOpen_maximalIntegralCurveInterval`, `ordConnected_maximalIntegralCurveInterval`; Mathlib
`Convex.is_const_of_fderivWithin_eq_zero`; 2.1 (`contMDiff_fieldOn_iff`,
`isIntegralCurveOn_flowOf_fieldOn`, `flowOf_fieldOn_eq_of_isIntegralCurveOn`), 2.3.

### Examples

The family `r′ = r(1 + a − r²)`, `θ′ = 1`, whose limit cycle has radius `√(1 + a)`; the rotation
family as the control where the hypothesis fails.

### Dependencies

2.1, 2.3; Tau Ceti hitting times and maximal flows; Mathlib's implicit function theorem.

## Scope and ownership

This roadmap owns: stability and asymptotic stability of a fixed point of a map on a subset, and
the attracting fixed point theorem under a spectral condition on the derivative (1.1, 1.2); fields
on open sets as vector fields on manifolds, and the dictionary between their integral curves and
flows and the solutions of `x′ = f(x)` in the open set (2.1); the monodromy and the Poincaré map
at a periodic point and the identity between their characteristic polynomials (2.2, 2.3); Liouville's formula
for the maximal flow on an open set (2.4); orbital stability of a periodic orbit and its
characterization through the Poincaré map (3.1–3.3); the Andronov–Witt theorem (3.4); the planar
divergence criterion (3.5); and persistence of a periodic orbit whose multiplier `1` is simple
(4.1).

Already in the libraries and therefore not targets:

- Tau Ceti: the maximal flow on a manifold with its open domain and `C^n` dependence on time and
  initial point (`TauCeti/Geometry/Manifold/Flow/Basic.lean`), and the smooth hitting time of a
  transverse level set with the uniqueness of its germ
  (`TauCeti/Geometry/Manifold/Flow/HittingTime.lean`); this is Teschl's Lemma 6.9, which is
  therefore not restated. Tau Ceti's flow of a globally Lipschitz field, its smoothness and its
  variational equation (`TauCeti/Dynamics/Flow/OfLipschitz.lean`,
  `TauCeti/Dynamics/Flow/Variational.lean`, `TauCeti.hasDerivAt_fderiv_flowOfLipschitz`) cover
  Teschl's Lemma 12.1 for such fields; the one consequence used here, that the monodromy fixes
  the field, is a step of 2.3. The compactly supported cut-off of a field near a compact set
  (`TauCeti/Analysis/Calculus/BumpFunction/FiniteDimension.lean`) is what 2.4 uses to pass from
  open sets to globally Lipschitz fields.
- Mathlib: characteristic polynomials of linear maps and block matrices, the spectral radius of
  complex matrices, the implicit function theorem with `C^n` dependence, charts and derivatives of
  maps between manifolds.
- FlowMatching 1.2 owns Liouville's formula for flows of globally Lipschitz fields; 2.4 is its
  extension to maximal flows on open sets. IterativeMethodsForLinearSystems 1.2 owns convergence
  of matrix powers under spectral radius below one, which 1.2 consumes.

Neighbouring roadmaps, cited and not restated. LyapunovStabilityOfODEs owns stability of
equilibria and lists stability of periodic orbits and discrete-time systems as not treated there.
PoincareBendixson owns the existence of periodic orbits in the plane and lists Poincaré return maps
as differentiable maps, Floquet multipliers and the stability of limit cycles as not treated there;
3.5 decides the stability of such a cycle when the flow is that of a `C¹` field on an open
subset of the plane. HyperbolicDynamicsAndThermodynamicFormalism
7.2 lists, as an API item for hyperbolic sets of flows, that a periodic orbit is a hyperbolic set
exactly when the derivative of its return map on the quotient of the tangent space by the field
line has no eigenvalue of modulus `1`; 2.3 is the identity between multipliers on which such a
statement rests. SpecialFunctionsMathieu owns Floquet theory for Hill's equation, a linear
periodic system in time, which is not the monodromy of an autonomous periodic orbit.
PeriodicAveragingForODEs treats fields periodic in time. The roadmaps HartmanGrobmanTheorem (linear
dichotomies and conjugacy near equilibria) and LienardSystemsAndTheVanDerPolOscillator (existence
and uniqueness of the van der Pol limit cycle), both in open pull requests, list periodic orbits
and the Poincaré map, respectively Floquet multipliers, as not treated; 3.5 applies to the van
der Pol cycle once the sign of the integrated divergence along it is known, which that roadmap
does not state.

Not treated here: Floquet's theorem for linear periodic systems (SpecialFunctionsMathieu treats it for Hill's
equation), the
stable and unstable manifolds of a hyperbolic periodic orbit and the Hartman–Grobman theorem near
it (Teschl's Theorems 12.8–12.10, whose proofs refer back to the corresponding results for
equilibria without being written out), bifurcation of periodic orbits (Hopf, period doubling),
the first-return map as the least-time return (Tau Ceti's hitting time is the return near a given
time, which is enough here), and instability from a multiplier outside the unit disc in dimension
above two. Generality: everything is on a finite-dimensional manifold without boundary, which
includes open subsets of `E` (2.1); 2.4, 3.5 and 4.1 use the coordinates of `E` and are stated on
open sets: on a manifold, the divergence of 2.4 and 3.5 depends on a choice of volume form, and
4.1 would need families of fields on `M` depending on a parameter, which 2.1 provides only for open
sets. A Banach-space version would need maximal flows with `C^n` dependence and hitting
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
proves orbital instability from a multiplier of modulus greater than `1` (`orbit_unstable`); that stability, respectively local asymptotic stability, of the Poincaré map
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
`PaperLib.Dynamics.IsNonconstantPeriodicOrbit.isRoot_charpoly_one`), a step of 2.3.
No Lean formalization of the planar divergence criterion (3.5) as a stability statement or of
the persistence theorem (4.1) was found in Mathlib, Tau Ceti, the roadmaps on main or in open
pull requests, or in the public collections atlas-lean, LeanPool, cslib-frontier, physlib,
formal-conjectures, qatlib, powerlib-personal and the lean-CKMA and lean-NASC repositories. Nearby results, credited here and not used: the Apache-2.0 collection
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
- `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`: `Matrix.charpoly_map` (characteristic
  polynomial of the image under a ring map), `Matrix.charpoly_fromBlocks_zero₂₁` (block upper
  triangular matrices); `Matrix.det_fromBlocks_zero₂₁`.
- `Matrix.mem_spectrum_iff_isRoot_charpoly`; `Polynomial.aroots`; `Module.Basis.mkFinCons`.
- `Mathlib/Analysis/Calculus/ImplicitContDiff.lean`: for `cdf : ContDiffAt 𝕜 n f u`, `n ≠ 0`,
  and the partial derivative in the second variable invertible,
  `ContDiffAt.implicitFunction cdf pn if₂ : E₁ → E₂` with
  `ContDiffAt.implicitFunction_apply_self`, `ContDiffAt.eventually_apply_implicitFunction` and
  `ContDiffAt.contDiffAt_implicitFunction` (the implicit function is `C^n`), and
  `ContDiffAt.eventually_apply_eq_iff_implicitFunction` (near `u`, the zeros are its graph).
- `ContDiff.lipschitzWith_of_hasCompactSupport` (a `C¹` map with compact support is globally
  Lipschitz); `generalized_tube_lemma`; `IsCompact.isClosed`; `Filter.EventuallyEq.fderiv_eq`;
  `hasFDerivAt_iff_isLittleO_nhds_zero`.
- Manifolds: `Bundle.contMDiffAt_section` (a section is `C^n` at `x₀` iff its coordinate in the
  trivialization at `x₀` is), `contMDiffAt_iff`, `mfderiv_comp`, `mfderiv_prod_eq_add`,
  `TopologicalSpace.Opens.chartAt_eq`,
  `isInvertible_mfderiv_extChartAt`; `SeparatingDual.exists_ne_zero` (a nonzero vector has a
  continuous linear form not vanishing on it).
- Curves: `IsIntegralCurveOn γ v J` (`γ` has derivative `v t (γ t)` within `J` at each `t ∈ J`),
  `IsIntegralCurve`, `isIntegralCurveOn_univ`; `hasDerivWithinAt_iff_hasFDerivWithinAt`,
  `HasDerivWithinAt.mono`, `HasDerivWithinAt.congr_of_mem`,
  `Topology.IsInducing.continuousWithinAt_iff`; `Convex.is_const_of_fderivWithin_eq_zero` (zero
  derivative on a convex set gives a constant).

### From Tau Ceti

- `TauCeti/Geometry/Manifold/Flow/Basic.lean`, for `v` with
  `hv : CMDiff n (fun y ↦ (⟨y, v y⟩ : TangentBundle I M))`: `TauCeti.flowOf`,
  `TauCeti.flowDomain`, `TauCeti.isOpen_flowDomain`, `TauCeti.contMDiffOn_flowOf`,
  `TauCeti.contMDiffAt_flowOf_comp`, `TauCeti.isMIntegralCurveOn_flowOf` (the flow is an integral
  curve on its maximal interval), `TauCeti.flowOf_add` (the flow law where defined),
  `TauCeti.mem_flowDomain`, `TauCeti.flowOf_apply`, `TauCeti.mem_flowDomain_zero`,
  `TauCeti.flowOf_zero`.
- `TauCeti/Geometry/Manifold/IntegralCurve/Maximal.lean`:
  `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval` (an integral curve on an open interval
  through `x` lies in the maximal interval) and `IsMIntegralCurveOn.eqOn_maximalIntegralCurve`
  (and agrees with the maximal curve there); `isOpen_maximalIntegralCurveInterval`,
  `ordConnected_maximalIntegralCurveInterval` (the maximal interval is an open interval).
- `TauCeti/Geometry/Manifold/IntegralCurve/Flow.lean`:
  `TauCeti.mem_maximalIntegralCurveInterval_maximalIntegralCurve_iff` (`s` is in the maximal
  interval through the point at time `t` exactly when `t + s` is in the one through `x`).
- `TauCeti/Geometry/Manifold/Flow/HittingTime.lean`, for `hv` of class `C¹`,
  `(T, p) ∈ flowDomain v`, `g` of class `C¹` at `flowOf v T p` and
  `mvfderiv I g (flowOf v T p) (v (flowOf v T p)) ≠ 0`: `TauCeti.flowHittingTime v g T p`,
  `TauCeti.flowHittingTime_self` (value `T` at `p`, unconditionally),
  `TauCeti.eventually_flowHittingTime` (near `p`, the hitting time lands in the domain and on the
  level), `TauCeti.eventually_eq_flowHittingTime_iff` (near `(T, p)`, landing on the level is
  equivalent to being the hitting time), `TauCeti.eventuallyEq_flowHittingTime` (a hitting time
  continuous at `p` with value `T` agrees with it near `p`), `TauCeti.contMDiffAt_flowHittingTime` and
  `TauCeti.contMDiffAt_flowOf_flowHittingTime` (`C^n` at `p` for `1 ≤ n` when `v`, `g` are `C^n`).
- `TauCeti/Analysis/Calculus/BumpFunction/FiniteDimension.lean`:
  `ContDiffOn.exists_contDiff_eventuallyEq_on_isCompact` (`f` of class `C^n` on an open `U`
  and compact `K ⊆ U` give a `C^n` map `g` with compact support in `U`, equal to `f` near each
  point of `K`).
- `TauCeti/Dynamics/Flow/OfLipschitz.lean`, for `hv : LipschitzWith K v`:
  `TauCeti.flowOfLipschitz v hv`, `TauCeti.hasDerivAt_flowOfLipschitz`,
  `TauCeti.eq_flowOfLipschitz_of_isIntegralCurveOn` (a solution on the interval between `0` and
  `t` is the orbit of its initial value).

### From TauCetiRoadmap.FlowMatching

- 1.2 `IsFlowOn.det_fderiv`: for a time-dependent field `v` continuous in time, `K`-Lipschitz,
  differentiable in space with jointly continuous derivative on `[a, b]`, and a flow `φ` of it
  on `[a, b]` with `φ a = id`, for `t ∈ [a, b]` the map `φ t` is `C¹` and
  `det (fderiv ℝ (φ t) x) = exp (∫ s in a..t, trace (fderiv ℝ (v s) (φ s x)))`.

### From TauCetiRoadmap.IterativeMethodsForLinearSystems

- 1.2 `tendsto_pow_atTop_nhds_zero_iff_spectralRadius_map_lt_one`: for a real square matrix `G`,
  `G ^ k → 0` exactly when the spectral radius of its complexification is less than `1`.

## References

- Gerald Teschl, *Ordinary Differential Equations and Dynamical Systems*, Graduate Studies in
  Mathematics 140, American Mathematical Society, 2012. Author's preliminary version:
  https://www.mat.univie.ac.at/~gerald/ftp/book-ode/ode.pdf (§6.4, Lemma 6.9, pp. 196–197;
  Theorem 10.1, p. 283, and §10.2, p. 284; §12.1–12.2, Lemmas 12.1, 12.2, 12.6, 12.7, Corollaries
  12.3, 12.5, Theorem 12.4 and (12.11), pp. 315–319).
- Fabian Immler and Christoph Traut, *The flow of ODEs: formalization of variational equation and
  Poincaré map*, Journal of Automated Reasoning 62 (2019), 215–236,
  https://doi.org/10.1007/s10817-018-9449-5.
