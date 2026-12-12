# Roadmap: Singular Ricci flows in dimension three

**Summary.** A Ricci flow on a closed three-manifold can become singular in finite time: a neck
pinches, a component shrinks to a point, or a cap forms and the curvature blows up. Perelman's
Ricci flow with surgery continues the flow past such times by cutting along small necks and
gluing in standard caps, but the result depends on the surgery scale and on auxiliary choices. A
*singular Ricci flow* replaces surgery at a positive scale by a flow through the singularities. It
is a smooth four-dimensional spacetime `𝓜` with a time function `t : 𝓜 → [0, ∞)`, a vector field
`∂_t` with `∂_t t = 1`, and a metric `g` on the spatial distribution `ker dt` with
`L_{∂_t} g = −2 Ric(g)`. The singular points are not part of `𝓜`; instead the spacetime is
required to be complete away from regions of unbounded curvature, and every point of small
curvature scale is required to look, after rescaling, like a point of a three-dimensional
`κ`-solution (the canonical neighbourhood assumption). The time slices of `𝓜` are Riemannian
three-manifolds, possibly incomplete, that become complete after adding finitely many points per
component.

The roadmap builds the analytic theory of these flows, after Kleiner and Lott and after Bamler and
Kleiner. Its headline theorems are:

- **Existence** (Kleiner–Lott): every closed orientable Riemannian three-manifold is isometric to
  the initial time slice of a singular Ricci flow, obtained as a limit of Ricci flows with surgery
  as the surgery scale goes to zero.
- **Uniqueness** (Bamler–Kleiner): there is a universal `ε_can > 0` such that two Ricci flow
  spacetimes that are complete up to time `T` and satisfy the `ε_can`-canonical neighbourhood
  assumption below some positive scale, and whose initial slices are isometric, are isometric as
  spacetimes, by an isometry extending the given one. Initial slices need not be compact. So the
  singular Ricci flow of a closed orientable three-manifold is canonical, and every isometry of
  the initial metric extends uniquely to the flow.
- **Stability** (Bamler–Kleiner): the flow depends continuously on its initial metric, in a
  quantitative sense that also compares a singular Ricci flow with a Ricci flow with surgery of
  small surgery scale; in particular Ricci flows with surgery from a fixed metric converge to its
  singular Ricci flow as the surgery scale goes to zero, without passing to a subsequence.
- **Families** (Bamler–Kleiner): for every continuous family of closed orientable Riemannian
  three-manifolds over a topological space `X`, for instance a fibre bundle with structure group
  `Diff(M)` and a continuous family of fibre metrics, the singular Ricci flows of the fibres form
  a continuous family of Ricci flow spacetimes over `X`, unique up to isometry of families.
- **Long-time behaviour**: positive scalar curvature is preserved and forces extinction in finite
  time, uniformly over compact sets of initial metrics on a connected sum of spherical space forms
  and copies of `S² × S¹`; each time slice, after its punctures are filled and its 3-sphere
  components discarded, is a compact three-manifold whose prime decomposition only loses summands
  as time increases and which is irreducible and aspherical after a finite time; on a spherical space form other than `S³` and `RP³` the flow becomes round
  before it goes extinct; on a closed hyperbolic manifold it converges, after rescaling, to the
  hyperbolic metric; on a non-Haken Nil manifold it becomes non-singular and almost flat.

The roadmap also owns what these proofs consume and no other roadmap builds: the classification
of three-dimensional `κ`-solutions (Brendle; Bamler–Kleiner), the Bryant soliton, Kleiner and
Lott's compactness theorem for locally controlled incomplete spacetimes, the harmonic map heat
flow between spacetimes, the long-time behaviour of Ricci flow with surgery (Perelman, Bamler),
and the stability of the Ricci flow near hyperbolic and almost flat metrics on closed manifolds.

It builds on [Poincare3D](../Poincare3D/README.md), which supplies Ricci flow with surgery on
closed orientable three-manifolds, its spacetime carrier, noncollapsing, ancient `κ`-solutions,
canonical neighbourhoods, standard solutions and the reconstruction of a manifold from a finite
surgery history; on [RicciFlow](../RicciFlow/README.md), which supplies the Ricci flow on closed
manifolds, its uniqueness, Shi's estimates and maximum principles; and on
[RiemannianGeometry](../RiemannianGeometry/README.md) and
[GeometricTopology](../GeometricTopology/README.md) for comparison geometry, prime decomposition
and the eight geometries. The DiffeomorphismGroupsOfThreeManifolds roadmap consumes Layers 1–7
for Bamler and Kleiner's proof of the generalized Smale conjecture.

Layer 1 defines Ricci flow spacetimes, completeness, the canonical neighbourhood assumption and
singular Ricci flows, and turns a Ricci flow with surgery into a spacetime. Layer 2 classifies
three-dimensional `κ`-solutions. Layer 3 proves Kleiner and Lott's compactness theorem and the
existence of singular Ricci flows. Layer 4 develops the basic theory of flows in Kleiner and
Lott's form: scalar curvature, volume, local structure, worldlines and singular times. Layer 5
proves Bamler and Kleiner's uniqueness and stability theorems, and with uniqueness extends Layer 4
to every singular Ricci flow. Layer 6 builds continuous families of singular Ricci flows. Layer 7 treats the
long-time behaviour, first of Ricci flow on closed manifolds near hyperbolic and almost flat
metrics, then of Ricci flow with surgery, then of singular Ricci flows.

## Conventions

1. **Manifolds.** Manifolds are smooth, Hausdorff and second countable. A closed manifold is
   compact without boundary. Every three-manifold in Layers 1–6 and in §§7.2–7.3 is orientable,
   as in all the sources (Kleiner–Lott, introduction, "Notation and terminology"; Bamler–Kleiner 2022, §4.1;
   Bamler–Kleiner 2019, §2); results that hold without orientability are stated so explicitly. The
   time slices of a spacetime, the models `κ`-solutions and the initial manifolds are
   orientable; equivariance under orientation-reversing isometries is part of §5.3.
2. **Curvature.** The curvature, Ricci and scalar curvature conventions are RicciFlow's
   (Conventions): `R(X,Y)Z = ∇_X∇_Y Z − ∇_Y∇_X Z − ∇_[X,Y] Z`, the unit sphere has sectional
   curvature `1`, and the Ricci flow is `∂_t g = −2 Ric(g)`. `|Rm|` is the `g`-norm of the
   `(1,3)`-curvature tensor. A smooth metric on a closed manifold is RicciFlow's `SmoothMetric`, its
   Ricci tensor `metricRicci` and its sectional curvature `metricSectional` (RicciFlow's scalar
   curvature `metricScalar` is not restated, since neither headline uses it); a Ricci flow on a time
   set `s` is RicciFlow's `IsRicciFlowOn`, built on `IsSmoothMetricFamilyOn`. `Suggested.lean`
   restates these definitions verbatim in this roadmap's namespace, since it imports only Mathlib
   and Tau Ceti modules.
3. **Curvature scale.** Fix once and for all the universal constant `c₀ > 0` of Bamler–Kleiner
   2019, §3.4: whenever an algebraic curvature tensor in dimension three has `R > 0` and all
   sectional curvatures at least `−R/10`, then `c₀ |Rm| ≤ R`. The curvature scale of a point of a
   Riemannian three-manifold is `ρ = min(R₊^{−1/2}, (c₀ |Rm|)^{−1/2})`, with `R₊ = max(R, 0)` and
   `ρ = ∞` at flat points (Bamler–Kleiner 2019, Definition 3.18). There is a universal `C` with
   `C⁻¹ ρ^{−2} ≤ |Rm| ≤ C ρ^{−2}` (Lemma 3.20). The definitions of Layer 1 and the theorems of
   §5.3 are invariant under replacing `ρ` by another function with this two-sided bound, after
   changing constants (Bamler–Kleiner 2022, §5, after (5.3), for its main results). Two statements
   use this particular `ρ`: the identity `ρ = R^{−1/2}` of §1.2 at points satisfying the canonical
   neighbourhood assumption (with `ρ′ = |Rm|^{−1/2}` the ratio `R/|Rm|` is `1` on the round
   cylinder and `√3` on the round sphere, so no change of constants restores an identity), which
   §7.3's route for item 7 uses; and the hypothesis that the scale has not decreased in §4.3's
   Bryant-like geometry (Bamler–Kleiner 2019, remark after Lemma 3.32).
4. **Closeness.** A pointed Riemannian manifold `(M, g, x)` is `ε`-close to `(M̄, ḡ, x̄)` at scale
   `λ > 0` when there is a diffeomorphism onto its image `ψ : B^{M̄}(x̄, ε⁻¹) → M` with
   `ψ(x̄) = x` and `‖λ⁻² ψ* g − ḡ‖_{C^{[ε⁻¹]}} < ε` on that ball, where the norm is the sum of the
   `C⁰`-norms of `h, ∇̄h, …, ∇̄^{[ε⁻¹]} h` with respect to `ḡ` (Bamler–Kleiner 2017, Definition
   2.5; the `δ` in the displayed inequality of Bamler–Kleiner 2022, Definition 5.6, is this `ε`).
   The norm is defined through `ḡ`, never through charts on `M̄`.
5. **Time.** Ricci flow spacetimes start at time `0` and have no final slice. Parabolic rescaling
   by `λ > 0` multiplies `g` by `λ²`, the time function by `λ²` and `∂_t` by `λ⁻²`; it multiplies
   `ρ` by `λ`. Time shifts are applied only to the slabs `𝓜_{[a, ∞)}`, which become spacetimes
   after subtracting `a`.
6. **Ricci flow with surgery.** "Ricci flow with surgery" means a surgery flow of Poincare3D
   Layer 7 from a metric normalized in the sense of Poincare3D §1.3, with the cutoff convention
   of §1.5 below. Its surgery scale is Poincare3D's `h(t)`, controlled by the accuracy `δ(t)`;
   "surgery scale tending to zero" means `δ_j(0) → 0` along a sequence of such flows. Every
   general metric is reduced to a normalized one by a constant rescaling, and every statement
   about singular Ricci flows is invariant under parabolic rescaling.
7. **Spaces of metrics.** `Met(M)` is the space of smooth metrics on a closed manifold `M`, with
   Tau Ceti's `C^∞` topology `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology` (scope
   `TauCeti.MetricCInfty`); continuity in the initial metric means continuity for this topology,
   except where `C²` or `C³` is said, which means `chartC2Topology` or `chartCkTopology 3`.

## Layer 1: Ricci flow spacetimes

### 1.1 Spacetimes, slices and worldlines

Specialize the spacetime carrier of Poincare3D §3.2 (a smooth time function without critical
points, a time vector field `∂_t` with `dt(∂_t) = 1`, a metric on `ker dt`, its horizontal
connection and the intrinsic Ricci equation) to the following.

- **Ricci flow spacetime** (Bamler–Kleiner 2022, Definition 5.1; Kleiner–Lott, Definition 1.2):
  a tuple `(𝓜, t, ∂_t, g)` with `𝓜` a smooth four-manifold with boundary, `t : 𝓜 → [0, ∞)` smooth
  without critical points, `𝓜₀ = t⁻¹(0) = ∂𝓜`, `∂_t t = 1`, `g` a smooth inner product on
  `ker dt`, and `L_{∂_t} g = −2 Ric(g)`, where `Ric(g)` restricts on each slice to the Ricci
  tensor of the slice. Tensors on `ker dt` are extended to `T𝓜` through the splitting
  `T𝓜 = ker dt ⊕ ⟨∂_t⟩`.
- **Slices and slabs.** Prove that each `𝓜_s = t⁻¹(s)` is an embedded three-dimensional
  submanifold of `𝓜`, closed as a subset of `𝓜` (for `s = 0` the boundary), carrying the Riemannian metric `g_s`, and that
  `𝓜_I = t⁻¹(I)` is a spacetime after a time shift when `I = [a, ∞)`. Prove that the intrinsic
  Ricci equation agrees with Poincare3D §3.2's on the worldline charts. The slices may be empty,
  noncompact and incomplete.
- **Worldlines and survival** (Bamler–Kleiner 2017, Definitions 2.7–2.8; Kleiner–Lott,
  Definitions 1.11–1.12): the worldline of `x ∈ 𝓜_s` is the maximal integral curve
  `γ_x : I_x → 𝓜` of `∂_t` with `t(γ_x(s′)) = s′`; `x` survives until `s′` when `s′ ∈ I_x`, and
  `x(s′) = γ_x(s′)`. A worldline is *bad* when `inf I_x > 0` (Kleiner–Lott, Definition 1.12). A
  product domain is a set `X` such that for an interval `I` every point of `X` survives to every
  time of `I` and stays in `X`.
- **Parabolic neighbourhoods** (Bamler–Kleiner 2019, Definition 3.24; Bamler–Kleiner 2022,
  Definition 6.9): for `x ∈ 𝓜_s`, `a ≥ 0` and `b ∈ ℝ`, `P(x, a, b)` is the union over all
  `y ∈ B(x, a)` of the points `y(s′)` with `s′ ∈ [s, s + b] ∩ I_y` (with `[s + b, s]` when
  `b < 0`). It is *unscathed* when `B(x, a)` is relatively compact in `𝓜_s` and every
  `y ∈ B(x, a)` survives over all of `[s, s + b]` (respectively `[s + b, s] ∩ [0, ∞)`); an
  unscathed parabolic neighbourhood is a product domain. The backward parabolic ball is
  `P(x, r) = P(x, r, −r²)`.
- **Classical flows.** A Ricci flow `(g_s)_{s ∈ [0, T)}` on a three-manifold `M` gives the product
  spacetime `M × [0, T)`. Conversely, if `t(𝓜) = [0, T)` and every worldline is defined on all of
  `[0, T)`, then `𝓜` is the product spacetime of a Ricci flow on `𝓜₀` (Bamler–Kleiner 2022,
  discussion after Definition 5.1). For a `0`-complete spacetime and a compact union of
  components `C ⊆ 𝓜_{s₀}`, the maximal product domain with initial slice `C` is isometric to the
  product spacetime of the maximal Ricci flow on `C` from `g_{s₀}|_C` (RicciFlow §3.1)
  (Bamler–Kleiner 2017, Lemma 2.10).
- **Maps.** Time-preserving and time-equivariant maps (Bamler–Kleiner 2022, Definition 6.16) and
  `∂_t`-preserving maps (Definition 6.18) between spacetimes; an isometry of Ricci flow spacetimes is a
  diffeomorphism `φ` with `t′ ∘ φ = t`, `φ_* ∂_t = ∂′_t` and `φ* g′ = g`. Isometries form a group
  acting on `𝓜`; parabolic rescaling and restriction to open subsets are part of the API.
- **Spacetime metrics** (Kleiner–Lott, Definition 1.9): the spacetime metric `ĝ + dt²` and the
  quasiparabolic metric `(1 + R²)^{1/2} ĝ + (1 + R²) dt²`, where `ĝ` extends `g` by `ĝ(∂_t, ·) = 0`.

**Checks.**
- *Shrinking sphere.* The round flow `(1 − 4s) g_{S³}`, `s ∈ [0, 1/4)`, is a Ricci flow
  spacetime with `t(𝓜) = [0, 1/4)` and every worldline defined on `[0, 1/4)`; it is the product
  spacetime of its classical flow.
- *Initial slice.* `S³ × [0, 1)` with the static round metric is not a Ricci flow spacetime,
  since the round metric does not satisfy `L_{∂_t} g = −2 Ric(g)`; `S³ × (0, 1/4)` with the
  shrinking round metric is one, with empty initial slice `𝓜₀ = ∂𝓜 = ∅`. Spacetimes with empty initial slice are allowed;
  singular Ricci flows exclude them by prescribing the initial slice.

*Needs:* Poincare3D §3.2 (spacetime carrier, worldline charts, intrinsic Ricci equation);
RicciFlow §3.1 (maximal flows on closed manifolds); DifferentialGeometry Layer 3 (flows of vector
fields).

### 1.2 Curvature scale, completeness and closeness

- **Curvature scale.** `ρ` of Conventions 3 on Riemannian three-manifolds and on spacetimes,
  with its scaling law, its two-sided comparison with `|Rm|` (Bamler–Kleiner 2019, Lemma 3.20,
  whose second part gives `ρ = R^{−1/2}` at points satisfying the `ε`-canonical neighbourhood
  assumption for `ε ≤ ε₀`) and its continuity. A set is `r`-thick when `ρ > r` on it
  (Bamler–Kleiner 2022, §6.1).
- **Completeness** (Bamler–Kleiner 2022, Definition 5.4): `𝓜` is `(r₀, t₀)`-complete when every
  path `γ : [0, s₀) → 𝓜_{[0, t₀]}` with `inf ρ ∘ γ > r₀` that either lies in one slice with finite
  length there, or is an integral curve of `∂_t` or of `−∂_t`, has a limit as `s → s₀`. It is
  `r₀`-complete when `(r₀, t₀)`-complete for all `t₀`, and complete when `0`-complete. Prove that
  `0`-completeness is equivalent to Bamler–Kleiner 2017, Definition 2.9 (the same with
  `sup |Rm| ∘ γ < ∞`), by the comparison of `ρ` and `|Rm|`.
- **Closeness** of pointed Riemannian manifolds as in Conventions 4, with its behaviour under
  rescaling, restriction of balls and composition (closeness to `ḡ` and of `ḡ` to `ḡ′` gives
  closeness to `ḡ′` with a worse constant).

**Checks.**
- *Extinction versus neckpinch.* The product spacetime of the round shrinking `S³` on
  `[0, 1/4)` is `0`-complete, since `ρ → 0` along every worldline as `t → 1/4`. The product
  spacetime of a maximal flow on a closed manifold that develops a neckpinch at time `T` is not:
  a worldline far from the neck has bounded curvature up to `T` and no limit. This is the
  incompleteness a singular Ricci flow removes by continuing past `T`.
- *Removing a point.* Removing one worldline segment of positive time length from a product
  spacetime destroys `0`-completeness, since a slice path into the removed point has bounded
  curvature and no limit.

*Needs:* §1.1; Poincare3D §2.2 (localized Shi estimates).

### 1.3 `κ`-solutions and the canonical neighbourhood assumption

- **`κ`-solutions** (Bamler–Kleiner 2022, Definition 5.5): an ancient Ricci flow
  `(M, (g_s)_{s ≤ 0})` on a three-manifold with complete slices, `|Rm|` bounded on each
  `M × [a, 0]`, nonnegative sectional curvature, `R > 0`, and `κ`-noncollapsed at all scales
  (if `|Rm| ≤ r^{−2}` on `B(x, s, r)` then `|B(x, s, r)| ≥ κ r³`). Prove that on a connected `M`
  this is Poincare3D §4.1's ancient `κ`-solution (nonnegative curvature operator and nonnegative
  sectional curvature agree in dimension three; nonflatness follows from `R > 0`), and use
  Poincare3D §4.1's API. Kleiner–Lott's form (their Appendix A.5) is equivalent.
- **Canonical neighbourhood assumption** (Bamler–Kleiner 2022, Definition 5.7): a possibly
  incomplete Riemannian three-manifold `(M, g)` satisfies the `ε`-canonical neighbourhood
  assumption at `x` when for some `κ > 0`, some `κ`-solution `(M̄, (ḡ_s)_{s ≤ 0})` and some
  `x̄ ∈ M̄` with `ρ(x̄, 0) = 1`, the manifold `(M, g, x)` is `ε`-close to `(M̄, ḡ₀, x̄)` at some scale.
  It holds at scales `(r₁, r₂)` when it holds at every point with `r₁ < ρ < r₂`; on a spacetime or
  a subset of one, it is required slice by slice; "below scale `r` on `[0, T]`" means at scales
  `(0, r)` on `𝓜_{[0, T]}`. No lower bound on `κ` is imposed.
- Prove that the canonical neighbourhood assumption is invariant under rescaling (with `r₁, r₂`
  scaled) and under isometries.

**Checks.**
- *Round cylinder.* Every point of the round cylinder `S² × ℝ` with `R = 1` satisfies the
  `ε`-canonical neighbourhood assumption for every `ε`, modelled on the shrinking cylinder.
- *Flat points.* A point of a flat manifold has `ρ = ∞` and so lies outside every range of scales
  `(r₁, r₂)`; the assumption says nothing about it.

*Needs:* §1.2; Poincare3D §§3.3, 4.1.

### 1.4 Singular Ricci flows

- **Singular Ricci flow** (Bamler–Kleiner 2019, Definition 3.15): a Ricci flow spacetime with
  compact initial slice `𝓜₀`, which is `0`-complete, and such that for every `ε > 0` and
  `T < ∞` there is `r_{ε,T} > 0` with the `ε`-canonical neighbourhood assumption below scale
  `r_{ε,T}` on `[0, T]`. It is extinct at time `s` when `𝓜_s = ∅`.
- **Kleiner and Lott's form** (Kleiner–Lott, Definition 1.6): additionally the initial slice is
  normalized, the scalar curvature is bounded below and proper on each `𝓜_{[0, T]}`, the
  Hamilton–Ivey pinching condition holds (Kleiner–Lott, (A.16) in the arXiv v3 numbering, which
  is Poincare3D §2.3's estimate), and for a global `ε` and decreasing `κ, r : [0, ∞) → (0, ∞)`
  the flow is `κ`-noncollapsed below scale `ε` and satisfies the `r`-canonical neighbourhood
  assumption of Kleiner–Lott, Appendix A.8. §4.3 proves that every singular Ricci flow in Kleiner
  and Lott's sense is one in the sense above, and §5.3 the converse up to rescaling. Record Bamler–Kleiner 2017, Definition 2.13 (`(ε, r)`-singular Ricci flow,
  with `r` a nonincreasing function) as the parametrized form.
- **Continuity of the injectivity radius** (Ehrlich 1974, §8, Theorem, and §7, Theorem 2): for
  a closed manifold `M` of any dimension, `g ↦ inj(M, g)` is continuous on `Met(M)` in the `C²`
  topology, and `(g, p) ↦ inj_g(p)` is continuous on `Met(M) × M` with the `C²` topology on the
  first factor. RiemannianGeometry R4, item 6, supplies `inj(p)`, `inj(M)` and their properties
  for a fixed metric; the dependence on the metric is owned here.
- **Initial condition scale** (Bamler–Kleiner 2019, Definition 3.26): for a closed `(M, g)`,
  `r_initial = min(inf |Rm|^{−1/2}, inf |∇Rm|^{−1/3}, inj(M, g))`; it is continuous on `Met(M)`
  in the `C³` topology, hence in the `C^∞` topology of Conventions 7, since `sup |Rm|` is
  continuous in the `C²` topology, `sup |∇Rm|` in the `C³` topology, and the injectivity radius
  by the previous item.

**Checks.**
- *Round space forms.* For a quotient `S³/Γ` with the round metric of curvature `1`, the flow
  `(1 − 4s) g`, `s < 1/4`, is a singular Ricci flow, extinct from time `1/4` on: every point of
  small scale is modelled on the shrinking quotient itself.
- *Hyperbolic manifolds.* For a closed hyperbolic `(M, g)`, the flow `(1 + 4s) g`, `s ≥ 0`, is a
  singular Ricci flow with `ρ` bounded below, so the canonical neighbourhood assumption holds
  vacuously below a small scale.
- *`C²` is not enough.* On a flat three-torus `(T³, g)` let `g_j = e^{2f_j} g` with
  `f_j = j^{−5/2} sin(j x₁)`. Then `‖g_j − g‖_{C²}` is of order `j^{−1/2}`, so `g_j → g` in
  `C²`, while `|∇Rm(g_j)|` is at least of order `|f_j'''| ≈ j^{1/2}`; so
  `r_initial(g_j) → 0 < r_initial(g) = inj(T³, g)`, and `r_initial` is not `C²`-continuous.

*Needs:* §§1.1–1.3; Poincare3D §§1.3, 2.3, 3.3, 5.1; RiemannianGeometry R4 (injectivity radius).

### 1.5 The spacetime of a Ricci flow with surgery

Turn a Ricci flow with surgery into a Ricci flow spacetime (Bamler–Kleiner 2022, §1.2, the
construction (1.1)): glue the products `M_i × [T_{i−1}, T_i]` of its smooth epochs along the
isometric identifications of the unchanged regions at the surgery times, and remove the surgery
points (the points removed or added at a surgery). The time function, time vector field and
metric descend. Prove:

- the result is a Ricci flow spacetime whose slices at non-surgery times are the slices of the
  surgery flow and whose slices at surgery times are the common regions of the left and right
  limits;
- **cutoff convention.** Poincare3D §7.1's schedules admit cutoffs in which no macroscopic
  component is discarded and the cutoff spheres lie at the prescribed scale inside the horns
  (Bamler–Kleiner 2022, footnote to the discussion after Definition 5.4; Kleiner–Lott, Appendix
  A.9); for such flows the spacetime is `c δ r`-complete for a universal `c > 0`, with `δ, r` the
  accuracy and canonical-neighbourhood scale functions. Use only flows with this cutoff below;
- the spacetime satisfies the `ε`-canonical neighbourhood assumption at points whose scale lies
  in `(10 h(t), r(t))`, with `h ≤ δ² r` (Bamler–Kleiner 2022, discussion after Definition 5.7),
  and Kleiner and Lott's `r`-canonical neighbourhood assumption with the parameters of the flow.

**Checks.**
- *No surgery.* A surgery flow with no surgery times gives the product spacetime of its single
  epoch.
- *Extinction.* A flow that becomes extinct at a surgery time gives a spacetime with empty slices
  from that time on.

*Needs:* §§1.1–1.4; Poincare3D Layers 5–7 (canonical neighbourhoods, metric surgery, surgery
flows and their control schedules).

### Dependencies

Poincare3D §§1.3, 2.2–2.3, 3.2–3.3, 4.1, Layers 5–7; RicciFlow §3.1; RiemannianGeometry R4;
DifferentialGeometry Layer 3.

## Layer 2: three-dimensional `κ`-solutions

### 2.1 Structure of `κ`-solutions

Prove, building on Poincare3D Layer 4 (asymptotic solitons, the classification of
three-dimensional shrinking models, zero asymptotic volume ratio, the universal noncollapsing
alternative and pointed compactness) and Poincare3D §5.1 (necks and caps):

- the properties collected in Bamler–Kleiner 2022, Lemma C.1: a universal `κ₀ > 0` such that
  every three-dimensional `κ`-solution is a `κ₀`-solution or homothetic to a quotient of the
  round shrinking sphere (so the absence of a lower bound on `κ` in §1.3 changes nothing outside
  the round quotients); scale-invariant derivative bounds `|∇^m Rm| ≤ C_m R^{1+m/2}` and
  `|∂_t^m R| ≤ C_m R^{1+m}`; bounded curvature at bounded normalized distance; and the
  neck-or-cap alternative of Lemma C.2;
- Hamilton's estimate `∂_t R ≥ −R/(T + t)` on complete flows on `(−T, 0]` with bounded
  nonnegative sectional curvature (Bamler–Kleiner 2022, Theorem C.4), from
  Poincare3D §2.3's trace Harnack inequality with vanishing vector field;
- Kleiner and Lott's stability of necks going backward in time (Kleiner–Lott, Theorem 6.1,
  Corollary 6.2, Lemma 6.3, Proposition 6.5, Lemmas 6.7, 6.10, 6.11, Proposition 6.12, Lemma 6.13,
  and their Appendix B for general `κ`-solutions);
- for compact `κ`-solutions, Kleiner and Lott's closeness to necks and to shrinking solitons
  (Kleiner–Lott II, Lemmas 3.1–3.2, Corollary 3.3);
- the diameter bound for compact simply connected `κ`-solutions with `∫ R ≤ A V^{1/3}`
  (Bamler–Kleiner 2019, Lemma 3.4).

*Needs:* Poincare3D Layer 4, §§2.3, 5.1; RiemannianGeometry R4 (volume comparison).

### 2.2 The Bryant soliton

- **Existence and uniqueness** of the Bryant soliton: a complete rotationally symmetric steady
  gradient Ricci soliton `(M_Bry, g_Bry)` on `ℝ³` with positive curvature, unique up to homothety
  among non-flat rotationally symmetric complete steady gradient solitons on `ℝ³`; as an eternal
  flow it is a `κ`-solution. Construct it by the phase-plane analysis of the rotationally
  symmetric soliton ODE (Bryant's notes). Prove that every rotationally symmetric `κ`-solution
  on `ℝ³` is homothetic to it (Bamler–Kleiner's rotational symmetry paper, Theorem 1.1, after
  Brendle 2020).
- **Properties** (Bamler–Kleiner 2022, Lemma B.1; Bamler–Kleiner 2019, Lemma 3.8): a rotationally
  symmetric potential `f` with `Ric + ∇²f = 0` and `R + |∇f|² = R(x_Bry)`, the asymptotics of
  `R` and of the metric at infinity (`R ~ 1/d` and the cross-sectional sphere of radius `~ √d` at
  distance `d`), the unique maximum of `R` at the tip `x_Bry` with negative definite Hessian.
- **Brendle's theorem** (Brendle 2013, Theorem 1.1): a three-dimensional complete steady gradient
  Ricci soliton that is non-flat and `κ`-noncollapsed is rotationally symmetric, hence isometric to
  the Bryant soliton up to scaling.
- **Eternal `κ`-solutions** (Bamler–Kleiner 2022, Proposition C.3): if `∂_t R(p, 0) = 0` at some
  point of a three-dimensional `κ`-solution, the flow is, up to parabolic rescaling, the Bryant
  soliton, by Hamilton's equality case of his Harnack inequality (in the alternative proof given
  with Proposition C.3, through the matrix Harnack quantity of Brendle's formalism, which is built
  here) and Brendle's theorem.

**Checks.**
- *Not the cylinder.* The shrinking cylinder is not a steady soliton: on it `∂_t R > 0`
  everywhere, consistent with Proposition C.3.

*Needs:* §2.1; RiemannianGeometry R1 (curvature of warped products), R4; RicciFlow §1.4
(solitons).

### 2.3 Classification

Prove the classification of three-dimensional `κ`-solutions (Bamler–Kleiner 2019, Theorem 3.2):
there is `κ₀ > 0` such that every three-dimensional `κ`-solution is, up to homothety and
isometry,

1. the round shrinking cylinder `S² × ℝ` or its quotient by `(x, z) ↦ (−x, −z)`;
2. an isometric quotient of the round shrinking sphere;
3. the Bryant soliton; or
4. a flow on `S³` or `RP³` invariant under the standard `O(3)`-action whose principal orbits are
   two-spheres, whose blow-downs `(M, R(x, s) g_s, x)` as `s → −∞` converge to a pointed round
   cylinder or Bryant soliton;

and in cases 1, 3 and 4 it is a `κ₀`-solution (Bamler–Kleiner 2022, Lemma C.1(a); the last
sentence of Bamler–Kleiner 2019, Theorem 3.2, says cases (a)–(c), which include the round
quotients of case 2, and is corrected here). Routes: for noncompact solutions, Brendle 2020, Theorems
1.1–1.3 (the rotationally symmetric case, then rotational symmetry of noncompact `κ`-solutions
with positive sectional curvature, with the splitting off of a line otherwise); for compact solutions, Bamler–Kleiner's rotational symmetry paper, Theorem 1.3
(every three-dimensional `κ`-solution is rotationally symmetric or a round quotient), and
Brendle 2019, Theorem 1.2, for the compact simply connected case by a second route. Prove the
compactness theorem (Bamler–Kleiner 2019, Theorem 3.3): pointed `κ_i`-solutions with
`R(x^i)` converging to a positive limit subconverge to a pointed `κ_∞`-solution unless they are
all quotients of round spheres; it is Poincare3D §4.2's pointed compactness, with the
universal `κ₀` of §2.1.

**Checks.**
- *Orientability.* The quotient `RP² × ℝ` of the cylinder is a `κ`-solution only on a
  nonorientable manifold, and is excluded by Conventions 1, consistently with case 1.
- *Uniform `κ₀`.* Round quotients `S³/Γ` with `|Γ|` growing have no common noncollapsing
  constant (Poincare3D §4.2, Checks), which is why the universal `κ₀` is asserted only outside
  case 2 and case 2 is listed separately in the compactness theorem. For the round `S³/Γ` of
  curvature `1`, `|Rm| = 2√3`, so the noncollapsing condition applies at `r = 12^{−1/4}` and gives
  `κ ≤ vol(S³/Γ)/r³ = 2π²/(|Γ| r³)`, which tends to `0` as `|Γ|` grows.

*Needs:* §§2.1–2.2; Poincare3D §§4.1–4.2.

### Dependencies

Poincare3D Layer 4, §§2.3, 5.1; RicciFlow §1.4; RiemannianGeometry R1, R4.

## Layer 3: compactness and existence

### 3.1 Locally controlled manifolds and spacetimes

Prove Kleiner and Lott's compactness theorems for possibly incomplete manifolds (Kleiner–Lott,
§2). A Riemannian manifold `(M, g)` with a function `ψ : M → [0, ∞)` is `(ψ, A)`-controlled when
every tensor field of the structure satisfies `|∇^k ξ| ≤ C_k(ψ)` on `ψ⁻¹([0, A))` and the balls
there have injectivity radius bounded below in terms of `ψ` (Definition 2.1, with fixed functions
`C_k` and `r`). Prove the compactness theorem for pointed controlled manifolds (Theorem 2.5): a
sequence of pointed `(ψ_j, A_j)`-controlled tuples with `A_j → ∞` and `ψ_j(⋆_j)` bounded
subconverges to a pointed `(ψ_∞, ∞)`-controlled tuple, with comparison maps defined, for large
`j`, on balls of every radius about the basepoints inside every sublevel set of `ψ` (Theorem
2.5(1)), the limit being connected (Theorem 2.5(3)); with the auxiliary metrics and estimates of Lemmas 2.11, 2.12, 2.14, 2.16
and Corollary 2.15 (completeness when `A = ∞`). Prove the spacetime version (Definition 2.19,
Theorem 2.20, Lemma 2.26): the comparison maps preserve the time function, and the time vector
fields converge.

**Checks.**
- *Complete case.* With `ψ` a smoothing of the distance from a fixed point with controlled
  derivatives (the distance itself is not smooth, as Definition 2.1 requires), Theorem 2.5 recovers Hamilton's
  compactness theorem of Poincare3D §2.4 for pointed complete manifolds with bounded geometry on
  balls.

*Needs:* Poincare3D §2.4; RiemannianGeometry R4 (injectivity radius, volume comparison).

### 3.2 Estimates for Ricci flows with surgery

For Ricci flows with surgery from normalized initial data, prove Kleiner and Lott's uniform
estimates (Kleiner–Lott, §3): bounded geometry at the scale of `|R|` away from small times
(Lemma 3.1), the control of `κ`-solutions on backward parabolic neighbourhoods of size
`A R^{−1/2}` (Lemma 3.3: a point of at most a third of the central scalar curvature, a bound
`C R` on the scalar curvature, and time-preserving curves to the centre of bounded spacetime
length and bounded scalar curvature), the existence of time-preserving curves
of bounded length and curvature reaching back to time zero from points of bounded curvature
(Proposition 3.5), and the volume estimates in terms of the surgery accuracy (Proposition 3.11).
All constants depend only on the stated parameters, never on the flow.

*Needs:* §§1.5, 2.1; Poincare3D Layers 3, 5–7 (noncollapsing, canonical neighbourhoods,
surgery flows).

### 3.3 Convergence and existence

Prove Kleiner and Lott's convergence theorem (Kleiner–Lott, Theorem 1.3 and Theorem 4.1): let
`𝓜^j` be the spacetimes (§1.5) of Ricci flows with surgery whose initial slices are normalized
and lie in a compact family in the smooth topology, with `δ_j(0) → 0`. After passing to a
subsequence there are a Ricci flow spacetime `𝓜^∞` and time-preserving diffeomorphisms
`Φ^j : U_j → V_j` between open subsets of `𝓜^j` and `𝓜^∞` such that for every `t̄, R̄` and large
`j`, `U_j ⊇ {t_j ≤ t̄, R_j ≤ R̄}` and `V_j ⊇ {t_∞ ≤ t̄, R_∞ ≤ R̄}`; the push-forwards of `∂_{t_j}` and
`g_j` converge smoothly on compact subsets to `∂_{t_∞}` and `g_∞`; the volume functions converge
uniformly on compact sets to the continuous volume function of `𝓜^∞`; and `𝓜^∞` has scalar
curvature bounded below and proper on each `𝓜^∞_{[0, T]}`, satisfies Hamilton–Ivey pinching, is
`κ`-noncollapsed below scale `ε` and satisfies the `r`-canonical neighbourhood assumption with the
surgery parameters.

Deduce:

- **Existence** (Kleiner–Lott, Theorem 1.1 and Corollary 1.7; Bamler–Kleiner 2019, Theorem 3.16):
  every closed orientable Riemannian three-manifold `(M, g)` is isometric to the initial slice of
  a singular Ricci flow, by rescaling to normalized data, applying the convergence theorem to a
  constant sequence of initial data with surgery flows of Poincare3D §7.2 with `δ_j(0) → 0`, and
  rescaling back. The flow is a singular Ricci flow in Kleiner and Lott's form; that it is one in
  the sense of §1.4 (Bamler–Kleiner 2019, Theorem 3.16) is completed in §4.3.
- **Uniform parameters** (Bamler–Kleiner 2017, Theorem 2.14, existence part): for every `ε > 0`
  there is `r : [0, ∞) → (0, ∞)` depending only on `ε`, an upper bound for `|Rm|` and a lower
  bound for the injectivity radius of `(M, g)` such that the flow is an `(ε, r)`-singular Ricci
  flow.
- **Compactness of singular Ricci flows** (Kleiner–Lott, Proposition 5.39): singular Ricci flows
  with fixed parameters whose initial slices lie in a compact family subconverge in the same sense
  to a singular Ricci flow.

**Checks.**
- *Constant sequences.* For the round `S³` of curvature `1`, every surgery flow is extinct by time
  `1/4` and the limit is the round shrinking flow of §1.4, Checks.

*Needs:* §§1.4–1.5, 3.1–3.2; Poincare3D §§1.3, 7.2.

### Dependencies

Layers 1–2; Poincare3D §§1.3, 2.4, Layers 3, 5–7; RiemannianGeometry R4.

## Layer 4: basic theory of singular Ricci flows

Throughout this layer, *singular Ricci flow* means one in Kleiner and Lott's form (§1.4), which
includes every flow constructed in §3.3; Bamler–Kleiner 2019, Lemmas 3.27 and 3.32, are stated for
the flows constructed in §3.3, as limits of Ricci flows with surgery from their initial data.
These are the hypotheses under which the cited proofs run: Kleiner and Lott's §5.3 assumes their
Definition 1.6, and Bamler and Kleiner's proof of Lemma 3.27 begins by identifying the flow with
such a limit. Layer 4 does not use Layer 5; §5.3 extends every result of this layer to all
singular Ricci flows of §1.4 once the uniqueness theorem identifies them with the flows of §3.3.

### 4.1 Maximum principle, scalar curvature and extinction

- The maximum principle on Ricci flow spacetimes for proper functions bounded above
  (Kleiner–Lott, Lemma 5.1), and the scalar lower bound `R ≥ −C/(1 + (2/3) C t)` when
  `R ≥ −C` initially and `R` is proper and bounded below on each `𝓜_{≤ T}` (Lemma 5.5).
- **Positive scalar curvature is preserved** (Bamler–Kleiner 2019, Theorem 3.28): if `R > 0`
  (respectively `R ≥ 0`) on `𝓜₀`, the same holds on all of `𝓜`. Bamler and Kleiner's proof passes
  to a limit of Ricci flows with surgery; for flows in Kleiner and Lott's form the route here is
  the roadmap's own: `R ≥ 0` follows from Lemma 5.5 applied with every `C > 0`, and `R > 0` on the
  compact `𝓜₀` gives `R ≥ a > 0` there and then the bound of the finite extinction item below.
- **Finite extinction under positive scalar curvature**: if `R ≥ a > 0` on `𝓜₀`, then
  `R ≥ a/(1 − 2as/3)` on `𝓜_s`, so `𝓜` is extinct from time `3/(2a)` on; by the maximum principle
  above with the reaction term `(2/3) R²`.

*Needs:* §1.4; Poincare3D §2.3 (scalar lower bound on smooth flows).

### 4.2 Volume and integrability

- The coarea identity for slabs (Kleiner–Lott, Lemma 5.7), the volume evolution
  `V(t₁) − V(t₀) = −∫_{𝓜_{[t₀, t₁]}} R` for spacetimes whose quasiparabolic metric is complete
  along worldlines, whose bad worldlines form null sets in each slice, whose initial slice has
  finite volume, and whose scalar curvature is proper and bounded below on each `𝓜_{≤ T}` with
  `R ≥ −C` on `𝓜₀` (Proposition 5.11, hypotheses (a)–(d)), with `V` absolutely continuous with
  locally bounded upper right derivative.
- `R ∈ L^p(𝓜_t)` for every `p ∈ (0, 1)` with `∫ |R|^p ≤ C(p, T) V(0)` (Kleiner–Lott II,
  Theorem 1.1, Proposition 4.2), and local `α`-Hölder continuity of `V` (Theorem 1.2,
  Proposition 4.36).

*Needs:* §4.1; DifferentialGeometry Layer 5 (integration).

### 4.3 Local structure and compactness

- The quasiparabolic metric of a singular Ricci flow is complete away from the time-zero slice
  and has bounded geometry (Kleiner–Lott, Lemma 5.23); bounded geometry at the scale of `R`
  (Lemma 5.29).
- **Kleiner and Lott's form implies Bamler and Kleiner's.** Every singular Ricci flow in Kleiner
  and Lott's form is a singular Ricci flow in the sense of §1.4 (Bamler–Kleiner 2022, remarks
  after Definitions 5.4 and 5.7, through Kleiner–Lott, Lemma 5.23 and Proposition 5.30;
  Bamler–Kleiner 2017, remark after Definition 2.13).
- Canonical neighbourhoods at every scale below a scale function, with closeness to `κ`-solution
  flows on parabolic neighbourhoods (Kleiner–Lott, Proposition 5.30; Bamler–Kleiner 2019, Lemma
  3.27, which constructs `r_{can,ε}(r_initial, T)`, smooth, decreasing in `T`, with the scaling law
  `r_{can,ε}(a r₀, a² T) = a r_{can,ε}(r₀, T)`, unscathed parabolic neighbourhoods
  `P(x, ε⁻¹ ρ(x))` and `ρ ≥ ε⁻¹ r_{can,ε}` on `𝓜₀`).
- Each component of `𝓜_t` has finitely many ends, each an `ε̂`-horn, and its metric completion
  adds at most one point per end; the high-curvature part lies in finitely many necks, caps and
  compact canonical components (Kleiner–Lott, Proposition 5.31).
- Worldlines through one slice component stay in one component going backward (Proposition
  5.32); time-preserving curves of bounded length and curvature back to time zero (Proposition
  5.38).
- **Extinction is permanent** (Bamler–Kleiner 2019, Theorem 3.29): if `𝓜_s = ∅` then
  `𝓜_{s′} = ∅` for all `s′ ≥ s`, since a point of `𝓜_{s′}` is joined to time zero by a
  time-preserving curve (Proposition 5.38), which meets `𝓜_s`.
- **Properness** (Bamler–Kleiner 2019, Theorem 3.31): `{ρ ≥ r, t ≤ T}` is compact for all
  `r, T > 0`. For flows in Kleiner and Lott's form this is their properness of `R` on
  `𝓜_{[0, T]}` (Bamler–Kleiner 2019, proof of Theorem 3.31), since `ρ ≥ r` implies `R ≤ r^{−2}`.
- **Bryant-like geometry** (Bamler–Kleiner 2019, Lemma 3.32): at a point of small scale where the
  scale has not decreased over a backward time `ρ²`, the flow is close to the Bryant soliton at
  its tip.
- **Asymptotic conditions** (Kleiner–Lott II, Theorem 1.3, Proposition 5.19): the conditions of
  Kleiner and Lott's definition need only hold outside compact subsets of each `𝓜_{≤ T}`.

*Needs:* §§2.1–2.3, 3.3, 4.1; Poincare3D §5.1 (necks, caps and horns).

### 4.4 Worldlines and singular times

- **Finitely many bad worldlines** (Kleiner–Lott, Theorem 1.13 and Theorem 7.1): every component
  of `𝓜_T` meets at most `N(T, vol 𝓜₀)` bad worldlines, so there are countably many; a bad
  worldline starts in a cap region. Hence the volume formula of §4.2 holds for every singular
  Ricci flow (Kleiner–Lott, Corollary 7.11).
- **Singular times** (Kleiner–Lott II, Theorem 1.4 and Theorem 6.3, with Lemma 6.1): for every
  `T`, the set of `t ∈ [0, T]` at which `𝓜_t` is noncompact has Minkowski dimension at most `1/2`;
  so the non-singular times are dense, and at a non-singular time every component of `𝓜_t` is a
  closed manifold.

*Needs:* §§4.1–4.3; §2.1 (stability of necks).

### Dependencies

Layers 1–3; Poincare3D §§2.3, 5.1; DifferentialGeometry Layer 5.

## Layer 5: uniqueness and stability

### 5.1 Harmonic map heat flow between spacetimes

Develop the analytic tools of Bamler–Kleiner 2022, §§6.5–6.6 and Appendix A, on possibly noncompact
and incomplete flows:

- the harmonic map heat flow `∂_t χ = Δ_{g′, g} χ` of maps `χ_t : M′ → M` between two families
  of metrics `g′` on `M′` and `g` on `M`, its Ricci–DeTurck perturbation `h = (χ⁻¹)* g′ − g`, a
  tensor on `M` when the `χ_t` are diffeomorphisms, and the equation it satisfies (Definitions
  6.11, A.1; §6.5, (6.13)–(6.15)); on spacetimes (§6.6), time-equivariant maps evolving by harmonic map heat flow (Definition 6.19),
  `∂_t`-preserving maps (Definition 6.18), Ricci–DeTurck perturbations on domains of `𝓜`
  (Definition 6.21) and Lemma 6.23;
- local derivative estimates for the Ricci–DeTurck flow and for harmonic map heat flow (Lemmas
  A.14, A.15), drift bounds (Lemma A.18, Proposition A.26), short-time existence in the compact
  case, the noncompact case with positive injectivity radius and the general form (Lemmas
  A.19–A.23, Proposition A.24), and the propagation of smallness of `h` (Lemma A.27, Propositions
  A.32–A.33).

The closed-manifold DeTurck gauge is RicciFlow §2.4's; this section owns the local and noncompact
versions and the spacetime formulation.

*Needs:* §1.1; RicciFlow Layer 2 (parabolic Hölder theory, DeTurck gauge), Poincare3D §2.2
(localized Shi estimates).

### 5.2 Comparison domains and the inductive construction

Carry out Bamler and Kleiner's construction (Bamler–Kleiner 2022, §§7–13):

- comparison domains and comparisons between two spacetimes (Definitions 7.1–7.2), with the
  associated Ricci–DeTurck perturbation, and the a priori assumptions on the geometry of the
  comparison domain and on the comparison (Definitions 7.4–7.5), with their parameter order (§7.5);
- consequences of the canonical neighbourhood assumption, promotion of time-slice models to
  spacetime models and identification of approximate Bryant structure (§8, including Lemmas 8.1
  and 8.4);
- the semilocal maximum principle (Proposition 9.1), interior decay (Proposition 9.3) and the
  vanishing theorem for solutions of the linearized Ricci–DeTurck equation on `κ`-solutions
  (Theorem 9.8);
- the extension of maps between Bryant solitons (Propositions 10.1 and 10.3);
- the inductive extension of the comparison domain (Proposition 11.1) and of the comparison map
  (Propositions 12.1, 12.3 and 12.22);
- the existence of a comparison domain and comparison over any finite time interval (Theorem
  13.1), with the connectedness lemma (Lemma 13.2).

*Needs:* §§1.2–1.4, 2.1–2.3, 5.1.

### 5.3 Uniqueness, stability and convergence of surgery

Prove (Bamler–Kleiner 2022, §1.3 and §13):

- **Uniqueness** (Theorem 1.3): there is a universal `ε_can > 0` such that if `𝓜` and `𝓜′` are
  `(0, T)`-complete for some `T ∈ (0, ∞]`, satisfy the `ε_can`-canonical neighbourhood assumption
  at scales `(0, r)` for some `r > 0`, and `φ : (𝓜₀, g₀) → (𝓜′₀, g′₀)` is an isometry, then there
  is a unique diffeomorphism `φ̂ : 𝓜_{[0, T]} → 𝓜′_{[0, T]}` with `φ̂* g′ = g`, `φ̂|_{𝓜₀} = φ`,
  `φ̂_* ∂_t = ∂′_t` and `t′ ∘ φ̂ = t`. Initial slices need not be compact, complete or of bounded
  curvature.
- **Canonical flow** (Corollary 1.4; Bamler–Kleiner 2019, Theorem 3.17; Bamler–Kleiner 2017,
  Theorem 2.14, uniqueness part): every closed orientable `(M, g)` has a unique singular Ricci flow
  up to isometry, and every isometry of initial slices of two singular Ricci flows extends to a
  unique isometry of the flows.
- **Every singular Ricci flow is a Kleiner–Lott flow** (Bamler–Kleiner 2019, remark after
  Definition 3.15 and proof of Theorem 3.31): every singular Ricci flow of §1.4 is isometric,
  after parabolic rescaling to normalized initial data, to a flow constructed in §3.3 from its
  initial slice; in particular it is one in Kleiner and Lott's form. Route: Corollary 1.4 applied
  to it and to §3.3's flow from the same initial slice. Hence every result of Layer 4 holds for
  every singular Ricci flow of §1.4, in particular Bamler–Kleiner 2019, Lemma 3.27, Theorems
  3.28, 3.29 and 3.31 and Lemma 3.32, in their stated generality.
- **Equivariance.** Deduce: the isometry group of `(M, g)` acts on the singular Ricci flow of
  `(M, g)` by isometries of Ricci flow spacetimes, by an action extending the given one; in
  particular every finite group of isometries of the initial metric acts on the flow. (Bamler
  and Kleiner use this for the deck involution of an orientation double cover, Bamler–Kleiner 2017,
  §6.)
- **Weak stability** (Theorem 1.5, with its Addendum for higher derivatives): for `δ > 0`,
  `T < ∞` there is `ε(δ, T) > 0` such that for `(ε, T)`-complete spacetimes `𝓜, 𝓜′` with the
  `ε`-canonical neighbourhood assumption at scales `(ε, 1)` and a diffeomorphism `φ : U → U′`
  between open subsets of the initial slices with `|Rm| ≥ ε^{−2}` on `𝓜₀ ∖ U`,
  `|φ* g′₀ − g₀| ≤ ε` on `U`, and the `ε`-canonical neighbourhood assumption on `U′` at scales
  `(0, 1)`, there is a time-preserving diffeomorphism `φ̂ : Û → Û′` between open subsets of
  `𝓜_{[0, T]}` and `𝓜′_{[0, T]}`, evolving by harmonic map heat flow, with `φ̂ = φ` on `U ∩ Û`,
  `|φ̂* g′ − g| ≤ δ`, and `|Rm| ≥ δ^{−2}` on `𝓜_{[0, T]} ∖ Û`.
- **Strong stability** (Theorem 1.7): the version with bounds weighted by `r^{2E}(|Rm| + 1)^E`,
  `ε_can` depending only on `E`, and almost surjectivity under the symmetric hypothesis.
- **Convergence of surgery** (Corollary 1.6): the spacetimes of Ricci flows with surgery from a
  fixed closed orientable `(M, g)` with surgery scales `δ_i → 0` converge to its singular Ricci
  flow in the sense of §3.3, without passing to a subsequence.
- **Stability of singular Ricci flows** (Bamler–Kleiner 2019, Definition 3.34 and Lemma 3.35, with
  the corollary after it): `ε`-isometries between spacetimes; for every singular Ricci flow `𝓜`
  and `ε > 0` there is `δ(𝓜, ε) > 0` such that every `δ`-isometry of initial slices extends to an
  `ε`-isometry of the flows; and convergence of initial data in this sense gives convergence of
  the flows.
- **Convergence for smoothly converging metrics** (Bamler–Kleiner 2017, Theorem 2.15): if
  `h_j → h_∞` smoothly on a closed orientable `M`, the singular Ricci flows converge on every
  region `{t ≤ T, |Rm| ≤ C}` through time-preserving diffeomorphisms whose push-forwards of `∂_t`
  and `g` converge smoothly on compact subsets.

**Checks.**
- *Round metrics.* For `λ > 0`, the singular Ricci flow of `λ² g_{S³}` is the round flow
  `(λ² − 4s) g_{S³}`, `s < λ²/4`, by uniqueness, and its isometry group is `O(4)` acting slice by
  slice.
- *Scales matter.* The uniqueness theorem needs the canonical neighbourhood assumption at all
  small scales: a spacetime obtained from a Ricci flow with surgery at a positive scale satisfies
  it only at scales above `10 h`, and is not isometric to the singular Ricci flow when a surgery
  occurs.

*Needs:* §§3.3, 5.1–5.2; Layer 4 (for its extension to every singular Ricci flow).

### Dependencies

Layers 1–4; RicciFlow Layer 2; Poincare3D §2.2.

## Layer 6: continuous families

### 6.1 Continuous families of smooth objects

Build Bamler and Kleiner's framework of continuous families (Bamler–Kleiner 2019, §§4.1–4.2), for
a topological space `X`:

- **continuous families of `n`-manifolds with boundary** `π : Y → X` (Definition 4.4): a maximal
  atlas of family charts `φ : U → V × π(U)`, `V` a smooth `n`-manifold with boundary, commuting with
  the projections, whose transition maps are fibrewise smooth with all fibre derivatives
  continuous on the overlap; the maximal extension of an atlas (Lemma 4.6);
- continuous families of smooth maps and isomorphisms of families (Definition 4.10 and the
  lemma after it: an isomorphism is a homeomorphism on the base that is a diffeomorphism on each
  fibre); transversely continuous families of tensor fields (Definition 4.13) and their
  pullbacks (Lemma 4.15);
- **continuous families of Riemannian manifolds** (Definition 4.16) and of Ricci flow spacetimes
  (Definition 4.19), with time slices forming continuous families of Riemannian manifolds (Lemma
  4.20);
- family charts around compact subsets of a fibre (Lemma 4.22) and the identification of a
  continuous family of compact manifolds over a connected base with a fibre bundle with structure
  group `Diff(M)` (Corollary 4.24); conversely a fibre bundle with fibre `M` and structure group
  `Diff(M)` with a continuous family of fibre metrics is a continuous family of Riemannian
  manifolds (Remarks 4.8 and 4.17).

*Needs:* §1.1; Mathlib's `Diffeomorph`; Tau Ceti's `TauCeti.Diff` with its weak Whitney topology.

### 6.2 Families of singular Ricci flows

Prove (Bamler–Kleiner 2019, §4 and §§4.3–4.5):

- **Existence** (Theorem 4.1): for every continuous family `(M^s, g^s)_{s ∈ X}` of closed orientable
  Riemannian three-manifolds there is a continuous family of singular Ricci flows `(𝓜^s)_{s ∈ X}`
  whose family of time-zero slices is isometric to `(M^s, g^s)_{s ∈ X}`. Route: the families of
  almost-isometries of Definition 4.26 (existence, Lemma 4.27, from §5.3's stability), the
  topology on the union of the flows (Definition 4.28 and the lemma after it), time-preserving
  family charts (Definition 4.30, the lemma after it, Lemmas 4.33–4.35, Corollary 4.37).
- **Uniqueness** (Theorem 4.2): two such families with isometries of their time-zero families to
  `(M^s, g^s)` are isomorphic by a fibrewise isometry of Ricci flow spacetimes extending the
  given identifications; route through Lemma 4.38.
- **Properness** (Theorem 4.3): for `s₀ ∈ X`, `r > 0` and `T ≥ 0` there is a family chart near
  `s₀` in which `{ρ ≥ r, t ≤ T}` over a neighbourhood of `s₀` lies in a compact subset of the
  chart's model; route through Lemma 4.41.

**Checks.**
- *Round metrics.* For a continuous family `λ(s)² g_{S³}`, `λ : X → (0, ∞)`, the flows are
  `(λ(s)² − 4t) g_{S³}`, extinct at `λ(s)²/4`, which is continuous in `s`; the family is the
  product family over `X` of these flows on the complement of the extinction times.

*Needs:* §§5.3, 6.1.

### Dependencies

Layers 1 and 5; Tau Ceti `TauCeti.Diff`.

## Layer 7: long-time behaviour

### 7.1 Ricci flow near hyperbolic and almost flat metrics

On closed manifolds (classical flows, RicciFlow's `IsRicciFlowOn`):

- **Hyperbolic metrics are stable** (Bamler 2010, Theorem 1.1, for complete hyperbolic manifolds
  of finite volume in every dimension `n ≥ 3`; on closed manifolds after Ye):
  `ricciFlow_tendsto_hyperbolic`. For a closed hyperbolic `(M, ḡ)` of dimension `n ≥ 3` there is
  `ε > 0` such that for every `g₀` with `(1 − ε) ḡ ≤ g₀ ≤ (1 + ε) ḡ` the Ricci flow from `g₀`
  exists for all time and `(2(n − 1)t)⁻¹ g_t` converges in `C^∞`, after pulling back by
  diffeomorphisms, to `ḡ` (the normalized form `∂_t g = −2 Ric − 2(n − 1) g` of Bamler 2010
  converges to `ḡ`). State the finite-volume version with cusps as in Bamler 2010.
- **Continuity of the limit** (Bamler–Kleiner 2017, §6, properties (i)–(iii)): for every
  `g_X ∈ Met_{−1}(X)` on a closed hyperbolic three-manifold there is `ε_{g_X} > 0` such that for
  `g` that is `ε_{g_X}`-close to `g_X` the maximal flow is immortal, converges modulo rescaling in
  `C^∞` to a hyperbolic metric `ḡ(g)`, and `g ↦ ḡ(g)` is continuous on that neighbourhood. Route:
  the uniform exponential decay of time derivatives in Bamler 2010's argument.
- **Almost flat metrics** (Bamler–Kleiner 2023, Theorem 2.8, Guzhvina's theorem, and Lemma 2.9):
  `ricciFlow_almostFlat_stable`. A closed `(M, g)` is `ε`-almost flat when
  `sup |Rm| · diam(M, g)² ≤ ε`. For every `n` and `ε > 0` there is `δ(ε, n) > 0` such that the
  Ricci flow from a `δ`-almost flat closed `n`-manifold is immortal and `ε`-almost flat for all
  `t ≥ 0`; and the quantitative step of Lemma 2.9 (with `K_t = sup |Rm_{g_t}|`, for
  `ε ≤ ε₀(n)` and `K₀ > 0` the flow exists past `A K₀⁻¹`, stays `C ε`-almost flat on
  `[0, A K₀⁻¹]`, and at `A K₀⁻¹` is `ε/2`-almost flat with `K ≤ K₀/2`). `Suggested.lean`
  measures `|Rm|` through the sectional curvatures (`IsAlmostFlat`, with `metricDiam` the
  Riemannian diameter); the two forms differ by a factor depending only on `n`, so the theorem in
  either form implies it in the other.

**Checks.**
- *Flat tori.* A flat metric is `0`-almost flat and static under the flow, consistent with the
  theorem for every `ε`.
- *Dimension two.* The hypothesis `n ≥ 3` is needed: on a closed surface of genus at least two,
  a hyperbolic metric arbitrarily close to `ḡ` but not isometric to it is static under the
  normalized flow, so its flow does not converge to `ḡ` modulo diffeomorphisms.

*Needs:* RicciFlow Layers 1–4 (closed flows, Shi estimates, maximum principles);
RiemannianGeometry R4.

### 7.2 Extinction and long-time behaviour of Ricci flow with surgery

For Ricci flows with surgery from a normalized metric on a closed orientable three-manifold `M`,
with sufficiently precise cutoff:

1. **Positive scalar curvature** (Perelman 2003a, §6.1): if `R ≥ a > 0` initially, the flow is
   extinct by time `3/(2a)`, and `M` is diffeomorphic to a connected sum of spherical space forms
   and copies of `S² × S¹`. Route: on each epoch the maximum principle gives
   `R_min(t) ≥ a/(1 − 2at/3)` (Poincare3D §2.3); surgery does not decrease `R_min`, since it
   changes only regions of large scalar curvature (Poincare3D §6.2); Poincare3D §12.1's
   reconstruction applied to the finite history ending in the empty slice gives the connected
   sum, with Poincare3D §6.2's identification of discarded components.
2. **Finite extinction without aspherical factors** (Perelman 2003b, Theorem 1.1, §§1.1–1.5;
   Colding–Minicozzi 2005, Theorem 1.1 and Corollary 1.2; Morgan–Tian, Theorem 18.1): if the
   prime decomposition of `M` has no aspherical factor, the flow is extinct in finite time. Then
   `π₁(M)` is a free product of finite and infinite cyclic groups, which is Morgan and Tian's
   hypothesis: a prime factor other than `S² × S¹` is irreducible, so has `π₂ = 0` by the sphere
   theorem, and is aspherical unless its fundamental group is finite (Morgan–Tian, after
   Proposition 18.9). Route: Morgan and Tian's proof of Theorem 18.1 (Chapter 18, §§2–3).
   - Poincare3D §9.5 supplies the least area of a homotopically nontrivial sphere and its
     variation `A′ ≤ −4π − (R_min/2) A` (Lemmas 18.10 and 18.11); Poincare3D §§11.1–11.2 supply
     the width `W_ξ` of a class `ξ ∈ π₃` transported along a path of components, its forward
     estimate `D⁺W_ξ ≤ −2π − (R_min/2) W_ξ` and its lower semicontinuity at surgery times
     (Proposition 18.18), through Poincare3D §6.2's comparison maps (Proposition 15.12).
     Poincare3D concludes extinction only for simply connected data.
   - Owned here is the extension beyond simply connected data: only finitely many surgeries are
     along homotopically essential spheres (Proposition 18.7, through the maximal size of a
     homotopically essential family of spheres, Claim 18.8); after the last of them the least
     sphere area of a path of components with `π₂ ≠ 0` would become negative in finite time, so
     from some time `T₁` on every component has `π₂ = 0` (Proposition 18.9); a component at a time
     `T ≥ T₁` then has finite fundamental group, since a nontrivial free product or `ℤ` forces
     `π₂ ≠ 0` (Claim 18.20), so its `π₃` is `ℤ` (Claim 18.19); and Poincare3D §11.2's width
     comparison, run from `T₁` along each path of components with this class, bounds the
     extinction time in terms of `T₁` and the slice `M_{T₁}` (Morgan–Tian, §3.2).

   **Parameter-uniform form for irreducible `M`** (used by §7.3 items 3 and 7 to pass to
   singular Ricci flows): for a fixed normalized `g₀` on an irreducible `M` there is `t̄(g₀)` such
   that every Ricci flow with surgery from `g₀` with sufficiently precise cutoff is, for `t ≥ t̄`,
   empty when `M` is not aspherical, and otherwise has only components that are copies of `M` or
   of `S³` (the form used in Bamler–Kleiner 2017, proof of Theorem 2.16(3)). The route is
   Perelman's: every surgery is topologically trivial, with a `(1 + ξ)`-Lipschitz diffeomorphism
   from the pre-surgery component onto one post-surgery component and spheres as the others
   (Perelman 2003b, §1.3), so every component is a copy of `M` or of `S³`; and when `M` is not
   aspherical the extinction time is bounded in terms of `A(α, g₀)` and a lower bound for
   `R_min(g₀)` alone (Lemma 1.2 and §1.3; §1.4 records the bound in terms of the initial metric),
   neither of which depends on the surgery parameters. For reducible `M` this roadmap does not
   claim the parameter-uniform form: the route of the previous paragraph does not give it, because
   the time of the last homotopically essential surgery, the time `T₁` and the slice `M_{T₁}`
   depend on the flow (Morgan–Tian, §2.4 and §3.2). §7.3 needs only the following.

   **Uniform time of the first essential surgery** (the roadmap's own statement, from the proofs
   of Morgan–Tian, Lemma 18.11 and Proposition 18.9): let `M` be connected with `π₂(M) ≠ 0`, let
   `g₀` be normalized, let `W₂(g₀) > 0` be the least area of a homotopically nontrivial sphere in
   `(M, g₀)` (Lemma 18.10), and put `t* = ((1 + W₂(g₀)/4π)⁴ − 1)/4`. Then in every Ricci flow with
   surgery from `g₀` with sufficiently precise cutoff, every component of the slice at every time
   `t > t*` is `S³` or has fewer prime summands than `M`, and its prime summands other than `S³`
   are among those of `M`. The time `t*` depends only on `W₂(g₀)`, not on the surgery parameters.
   Route:
   - Let `X(t)` be the path of components with `X(0) = M`, continued through surgery times as in
     Morgan–Tian, §2.4, until the first surgery time `T` at which `X` is removed or one of its
     surgery spheres is homotopically essential (Definition 18.6). On `[0, T)` every surgery on
     `X` is along homotopically trivial spheres, so `X(t)` is homotopy equivalent to `M` and has
     `π₂ ≠ 0`. The proof of Lemma 18.11 uses only this: the forward estimate
     `D⁺W₂ ≤ −4π − (R_min/2) W₂` at every time (Claim 18.12), and `W₂(t) ≤ liminf_{t′→t−} W₂(t′)`
     at a surgery time through the `(1 + η)`-Lipschitz homotopy equivalences of Proposition 15.12,
     which exist because the surgery spheres in `X` are homotopically trivial, so separating.
     So it holds on `[0, T)`, not only after the last essential surgery.
   - With `R_min(t) ≥ −6/(1 + 4t)` (normalized initial data; Morgan–Tian, proof of
     Proposition 18.9) and Lemma 2.22, `W₂(t) ≤ w₂(t)` on `[0, T)`, where
     `w₂(t) = (1 + 4t)^{3/4} (W₂(g₀) + 4π − 4π (1 + 4t)^{1/4})` solves
     `w₂′ = −4π + 3 w₂/(1 + 4t)` with `w₂(0) = W₂(g₀)` (Proposition 18.9 with `T₀ = 0`). Since
     `w₂ < 0` on `(t*, ∞)` and `W₂ > 0`, `T ≤ t*`.
   - Topology. A homotopically trivial embedded sphere bounds a homotopy ball (Morgan–Tian, proof of
     Claim 18.8), hence a ball by the Poincaré conjecture (GeometricTopology §8.6). So before `T`
     the components other than `X` are copies of `S³`, and the descendants of a copy of `S³` are
     copies of `S³`; if `X` is removed at `T`, only copies of `S³` remain. An essential surgery
     sphere either separates `X` as `A # B` with `A` and `B` not `S³`, or is non-separating with
     `X = X′ # (S² × S¹)`; by uniqueness of the prime decomposition (GeometricTopology §8.2), every
     component obtained has fewer prime summands than `X`, all among those of `X`, and no later
     surgery along a sphere increases the number of prime summands of a component or introduces new
     ones.

   This does not bound the times of later essential surgeries; §7.3 uses it only through an
   induction on singular Ricci flows.
3. **Late components** (Bamler 2018, Theorem 1.1): the flow has only finitely many surgeries,
   and `|Rm| < C t⁻¹` for `t ≥ T`; with item 2, every component after the last surgery is
   aspherical (Bamler 2018, Theorem 1.4).
4. **Hyperbolic pieces and thick–thin decomposition** (Perelman 2003a, §§7.1–7.4; Kleiner–Lott
   2008, §§87–91, in particular Proposition 90.1 and the incompressibility of cuspidal tori of
   §91): for large `t`, `(4t)⁻¹ g_t` is close on the thick part to finite-volume hyperbolic
   manifolds whose cusp tori are incompressible.
5. **Geometric behaviour** (Bamler 2018, Theorem 1.4): after the last surgery, on a component
   `M₀`: (a) if `M₀` is hyperbolic, `(4t)⁻¹ g_t` converges to its hyperbolic metric; (b) if `M₀`
   is diffeomorphic to `T³` or its quotient, the flow converges to a flat metric or collapses
   along torus fibres over a circle; (c) if `M₀` is a Nil manifold, after passing to a finite
   cover either `diam_t M₀ < ε(t) √t` and `g_t` is `(1 + ε(t))`-bilipschitz to quotients of
   left-invariant metrics on Nil, or `t^{−1/2} diam_t M₀` is unbounded and the cover fibres over the
   circle with torus fibres of `g_t`-diameter `< ε(t) √t`; (d) the analogous Sol statement; and
   (e) in all other cases the thick–thin and Seifert decomposition of items (e1)–(e9) there. Route:
   the proof outlined in Bamler 2018, §1, carried out in Bamler's papers A–D listed there, with
   the collapsing input below.
6. **Locally collapsed three-manifolds** (Kleiner–Lott, *Locally collapsed 3-manifolds*, Theorem
   1.3): there is `w₀` depending on `A` and `K ≥ 10` such that a closed orientable Riemannian
   three-manifold that is locally `w₀`-collapsed at scales `R_p` with the derivative bounds of
   the theorem is a graph manifold; with the local structure of collapsed regions in the form
   Bamler's papers use.

**Checks.**
- *`S² × S¹`.* The product of a round `S²` of curvature `1` with a circle has `R = 2 > 0`; item 1
  gives extinction by time `3/4`, while the `S²` factor alone shrinks to a point at time `1/2`.

*Needs:* §1.5; Poincare3D §§2.3, 6.2, 7.2, Layers 8–12; GeometricTopology §§8.2, 8.3, 8.6;
RiemannianGeometry R4.

### 7.3 Long-time structure of singular Ricci flows

Prove (Bamler–Kleiner 2017, Theorem 2.16; Bamler–Kleiner 2023, Theorem 2.6): for a singular Ricci
flow `𝓜` with closed orientable initial slice `𝓜₀`:

1. every component of `𝓜_t` is a punctured copy of a compact three-manifold (a manifold minus a
   finite set);
2. filling the punctures and discarding the copies of `S³` gives a compact manifold `𝓜_t^fill`;
   for `t₁ < t₂` the prime decomposition of `𝓜_{t₂}^fill` is part of that of `𝓜_{t₁}^fill`, so it
   changes at only finitely many times;
3. `𝓜_t^fill` is irreducible and aspherical (or empty) for `t` larger than a time depending on
   `𝓜₀` (Bamler–Kleiner 2017 state the time as depending only on upper bounds for the curvature
   and volume and a lower bound for the injectivity radius of `𝓜₀`);
4. if `𝓜₀` is a spherical space form, there is `ω` such that for `t < ω` exactly one component of
   `𝓜_t` is a punctured copy of `𝓜₀` and the others are punctured `S³`s, for `t ≥ ω` all components
   are punctured `S³`s, and if `𝓜₀` is not `S³` or `RP³` that component is unpunctured near `ω`,
   is the maximal product domain of a classical flow there, and converges modulo rescaling to
   constant curvature `1` as `t → ω`;
5. if `𝓜₀` is diffeomorphic to a closed hyperbolic manifold, then from some time on `𝓜_t` is a
   single compact component, the maximal product domain of a classical immortal flow, and
   modulo rescaling converges smoothly to a hyperbolic metric on `𝓜₀`;
6. if `𝓜₀` is a non-Haken manifold modelled on Nil, then for every `ε > 0` there is `T(g₀, ε)`,
   continuous in `g₀` in the `C²` topology, such that `𝓜_{[T, ∞)}` is non-singular and `ε`-almost
   flat;
7. **extinction over compact sets of metrics** (Bamler–Kleiner 2019, Theorem 3.30): if `M` is a
   connected sum of spherical space forms and copies of `S² × S¹` and `K ⊆ Met(M)` is compact,
   there is `T_ext` such that every singular Ricci flow with initial slice isometric to some
   `(M, h)`, `h ∈ K`, is extinct from `T_ext` on.

Routes (Bamler–Kleiner 2017, proof of Theorem 2.16; Bamler–Kleiner 2023, proof of Theorem 2.6): item
1 from Kleiner–Lott, Proposition 5.31 (§4.3); item 2 from §4.4's finiteness of bad worldlines; item
3 by the induction below; item 4 with Hamilton's convergence theorem (RicciFlow §7.1) and the
derivative bound of Bamler–Kleiner 2022, Lemma 8.1; item 5 by passing Perelman's monotone quantity
`R_min V^{2/3}` and the thick–thin decomposition (§7.2 item 4) to the limit through Kleiner–Lott's
convergence (§3.3), then §7.1's stability of hyperbolic metrics; item 6 from §7.2 items 3 and 5(c)
passed to the singular flow (at the dense non-singular times of §4.4), the exclusion of the
torus-fibred alternative for non-Haken Nil manifolds (Bamler–Kleiner 2023, Lemma 2.7), §5.3's weak
stability for the continuity of `T`, and §7.1's almost-flat stability. Item 7, by a route that is
the roadmap's own. For `h ∈ Met(M)` let `𝓜^h` be the singular Ricci flow of `(M, h)`, unique by
§5.3, and `T_ext(h)` its extinction time. First, `T_ext(h) < ∞`, by the induction below. Second, `T_ext` is upper semicontinuous on `Met(M)`. Let `𝓜^h_T = ∅` and fix `r ≤ T⁻¹`
smaller than the scale `r_{can,ε₀}(r_initial(M, h′), T)` of Bamler–Kleiner 2019, Lemma 3.27(a), for
all `h′` near `h` (continuity of `r_initial`, §1.4). For `h′` close enough to `h` the identity of
`M` is a `δ(𝓜^h, r)`-isometry (Definition 3.33), so it extends to an `r`-isometry `φ̂ : U → U′` from
`𝓜^h` to `𝓜^{h′}` (§5.3, stability of singular Ricci flows). Since `φ̂` preserves time and
`𝓜^h_T = ∅`, `U′` misses `𝓜^{h′}_T`, so `ρ ≤ r` on `𝓜^{h′}_T` (Definition 3.34(1)); there the canonical
neighbourhood assumption holds, so `R = ρ^{−2} ≥ r^{−2}` (§1.2); and §4.1's bound with the reaction
term `(2/3) R²`, applied to the slab `𝓜^{h′}_{[T, ∞)}`, on which `R` is proper on bounded time
intervals by §4.3's properness, makes `𝓜^{h′}` extinct by `T + (3/2) r²`. Third, a compact `K` is
covered by finitely many such neighbourhoods, which gives `T_ext`.

Item 3 and the first step of item 7, by induction on the number `n(M)` of prime summands of
`M = 𝓜₀` other than `S³`; this route is the roadmap's own and is in none of the cited sources
(Bamler–Kleiner 2017, proof of Theorem 2.16(3), asserts a time uniform over surgery flows by
citation). The statement proved for connected `M` is item 3 for every singular Ricci flow with
initial slice diffeomorphic to `M`, and, when `M` is a connected sum of spherical space forms and
copies of `S² × S¹`, finite extinction of every such flow. For disconnected `𝓜₀`, item 3 follows by
applying it to each of the finitely many components: as in the induction step, `𝓜` is by §5.3's
uniqueness the disjoint union of their singular Ricci flows. Rescale so that the initial metric
`g₀` is normalized.

- *`π₂(M) = 0`.* Then `M` is irreducible: a sphere not bounding a ball is homotopically essential
  (§7.2 item 2, topology). The parameter-uniform form of §7.2 item 2 for `g₀` passes to `𝓜`
  through §5.3's convergence of surgery (a compact domain with spherical boundary whose interior is
  a component of `𝓜_t` embeds in the time-`t` slice of a Ricci flow with surgery from `g₀`,
  Bamler–Kleiner 2017, proof of Theorem 2.16(3)). This includes `n(M) ≤ 1` except `S² × S¹`.
- *`π₂(M) ≠ 0`.* Take `t*` from §7.2 item 2 (uniform time of the first essential surgery) and a
  non-singular time `t₁ > t*` (§4.4), so every component `C` of `𝓜_{t₁}` is closed. By §5.3's
  convergence of surgery (in the sense of §3.3, whose comparison maps cover every region
  `{t ≤ t̄, R ≤ R̄}` for large `j`), for small surgery scale a time-preserving comparison map
  embeds `C` into the time-`t₁` slice of the spacetime of a Ricci flow with surgery from `g₀`
  (§1.5; at a surgery time that slice is open in the post-surgery manifold). A closed
  three-manifold embedded in a three-manifold is open and compact, so it is a whole component; by
  §7.2 item 2, `C` is `S³` or has fewer prime summands than `M`, all among those of `M`.
- *Induction.* The conditions of §1.4 restrict to `𝓜_{[t₁, ∞)}`, so after shifting time it is a
  singular Ricci flow with initial slice `𝓜_{t₁}`, hence by §5.3's uniqueness the disjoint union
  of the singular Ricci flows of the finitely many components `C`. The induction hypothesis for
  each `C` gives item 3 for `𝓜` from `t₁` plus the largest of their times, and finite extinction
  when `M` is a connected sum of spherical space forms and copies of `S² × S¹`, since then so is
  each `C`.

**Checks.**
- *`S³`.* For `𝓜₀ = S³` item 4 holds with `ω = 0`: filling discards every punctured `S³`, so
  `𝓜_t^fill` is empty for every `t`.
- *Haken Nil manifolds.* The torus-fibred alternative of §7.2 item 5(c) exhibits an
  incompressible torus, so it can occur only on Haken manifolds; the Heisenberg nilmanifold
  `H(ℝ)/H(ℤ)` is a torus bundle over the circle and is Haken, which is why item 6 assumes
  non-Haken.

*Needs:* §§1.2, 1.4–1.5, 3.3, 4.1, 4.3–4.4, 5.3, 7.1–7.2; RicciFlow §7.1;
GeometricTopology §§8.2–8.3, 8.6.

### Dependencies

Layers 1–5; RicciFlow Layers 1–4, §7.1; Poincare3D §§2.3, 6.2, 7.2, Layers 8–12;
GeometricTopology §§8.2, 8.3, 8.6; RiemannianGeometry R4.

## Downstream consumers

- **DiffeomorphismGroupsOfThreeManifolds**, Layers 6–8: Bamler and Kleiner's rounding process,
  partial homotopies and deformation theorem run on continuous families of singular Ricci flows
  (Layer 6 here, with §4.3 in the general form of §5.3 and §2.2 for the Bryant-like regions, and
  §7.3 item 7's extinction theorem); the contractibility of the spaces of positive scalar
  curvature metrics uses §4.1 in the general form of §5.3; the hyperbolic
  case uses §5.3's equivariance, §7.1's continuity of the limit and §7.3 item 5; the Nil case uses
  §7.1's almost-flat theorems and §7.3 item 6.

## Scope and ownership

This roadmap owns, for three-dimensional orientable flows unless said otherwise:

- Ricci flow spacetimes in the sense of Kleiner–Lott and Bamler–Kleiner, as a specialization of
  Poincare3D's spacetime carrier; slices, worldlines, product domains, completeness, the
  curvature scale, closeness, the canonical neighbourhood assumption, singular Ricci flows in both
  forms, the continuity of the injectivity radius in the metric, the initial condition scale, and
  the spacetime of a Ricci flow with surgery (Layer 1);
- the structure and classification of three-dimensional `κ`-solutions, Hamilton's time-derivative
  estimate, the Bryant soliton, Brendle's steady soliton theorem and the stability of necks
  (Layer 2);
- Kleiner and Lott's compactness for locally controlled manifolds and spacetimes, their estimates
  for Ricci flows with surgery, the convergence theorem and the existence of singular Ricci flows
  (Layer 3);
- the scalar curvature, volume, local structure, properness, bad worldlines and singular times
  of singular Ricci flows (Layer 4);
- harmonic map heat flow between spacetimes, Bamler and Kleiner's comparison construction,
  uniqueness, equivariance, stability, convergence of surgery (Layer 5);
- continuous families of manifolds, tensor fields and Ricci flow spacetimes, and the existence,
  uniqueness and properness of continuous families of singular Ricci flows (Layer 6);
- stability of the Ricci flow near hyperbolic metrics in every dimension at least three and near
  almost flat metrics in every dimension, extinction and long-time behaviour of Ricci flow with
  surgery (Perelman's extinction theorems, with Morgan and Tian's extinction argument beyond
  simply connected data, its parameter-uniform form for irreducible manifolds and the uniform time
  of the first homotopically essential surgery, Bamler's finiteness of surgeries and
  geometric behaviour, Kleiner and Lott's locally collapsed three-manifolds), and the long-time
  structure of singular Ricci flows, including the upper semicontinuity of the extinction time in
  the initial metric (Layer 7).

It does not own:

- Ricci flow on closed manifolds, its short-time existence, uniqueness, DeTurck gauge, Shi
  estimates, maximum principles and Hamilton's convergence theorem (RicciFlow);
- Ricci flow with surgery, Perelman's reduced geometry and noncollapsing, the definition, basic
  structure and pointed compactness of ancient `κ`-solutions, canonical neighbourhoods, the
  standard solution, the width argument for simply connected extinction and the reconstruction of
  a manifold from a finite surgery history (Poincare3D);
- prime decomposition, Haken manifolds, the eight geometries and the statement of geometrization
  (GeometricTopology); the deduction of geometrization from Ricci flow, of which §7.2 owns only the
  statements listed there;
- the rounding process, partial homotopies, spaces of metrics with positive scalar curvature or
  constant curvature, and the homotopy type of diffeomorphism groups
  (DiffeomorphismGroupsOfThreeManifolds);
- singular flows in other dimensions or curvature conditions (Kleiner and Lott's Appendix C for
  four-dimensional flows with nonnegative isotropic curvature, Brendle's flows with surgery with
  positive isotropic curvature), mean curvature flow, and Kähler–Ricci flow through singularities.

## Exact supplier contracts

### From Mathlib

`Bundle.ContMDiffRiemannianMetric`, `Bundle.RiemannianBundle`, `IsContMDiffRiemannianBundle`,
`Manifold.riemannianEDist`, `Diffeomorph`, `modelWithCornersEuclideanHalfSpace`, `EuclideanSpace`,
`Module.finrank`, `Filter.Tendsto`, `Filter.atTop`, `LinearIndependent`.

### From Tau Ceti

`Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor`,
`Bundle.ContMDiffRiemannianMetric.chartCkTopology`, `chartC2Topology` and `chartCInftyTopology`
(scopes `TauCeti.MetricC2`, `TauCeti.MetricCInfty`), `Bundle.ContMDiffRiemannianMetric.rescaleHomeomorph`,
`Diffeomorph.pullbackMetricHomeomorph`, `CovariantDerivative.leviCivitaConnection`,
`CovariantDerivative.ricciTensor`, `CovariantDerivative.scalarCurvature`,
`CovariantDerivative.sectionalCurvature`, `TauCeti.Diff`, `TauCeti.Orientable`,
`TauCeti.HasGeometricStructure`.

### From TauCetiRoadmap.RicciFlow

Conventions (curvature signs, `L_g`, unnormalized flow); Layer 1 (`SmoothMetric`, `metricRicci`,
`metricScalar`, `metricSectional`, `IsRicciFlowOn`, scaling and solitons of §§1.3–1.4); Layer 2
(parabolic Hölder spaces, the DeTurck gauge, short-time existence and uniqueness); Layer 3
(maximal flows §3.1, Shi's estimates §3.2, continuation §3.3); Layer 4 (curvature evolution and
maximum principles); §7.1 (Böhm–Wilking and Hamilton: in dimension three a metric of positive
Ricci curvature flows modulo rescaling to constant curvature).

### From TauCetiRoadmap.Poincare3D

§1.3 (normalized metrics); Layer 2 (§2.1 flow adapters, §2.2 localized Shi estimates, §2.3
Hamilton–Ivey pinching, the scalar lower bound and the trace Harnack inequality, §2.4 complete
pointed limits); Layer 3 (§3.2 the spacetime carrier, worldline gauges and the intrinsic Ricci
equation, §3.3 noncollapse); Layer 4 (§4.1 ancient `κ`-solutions, §4.2 asymptotic models,
classification of shrinking models and pointed compactness); Layer 5 (§5.1 necks, caps, horns and
canonical neighbourhoods of ancient solutions, §5.2 high-curvature canonical neighbourhoods and
singular-time limits); Layer 6 (§6.1 standard solution, §6.2 metric surgery and its comparison
maps); Layer 7 (§7.1 control schedules, §7.2 global surgery flows and local finiteness); Layer 8
(component ancestry); Layers 9–11 (§9.5 least sphere area and its variation, §9.6 width,
§§11.1–11.2 width comparison and finite extinction for simply connected data); §12.1
(reconstruction from a finite surgery history).

### From TauCetiRoadmap.RiemannianGeometry

R1 (curvature identities, warped products), R4 (Rauch comparison, relative volume comparison, the
injectivity radius of item 6, the Killing–Hopf classification of item 7).

### From TauCetiRoadmap.GeometricTopology

§1.4 (connected sum), §8.2 (prime decomposition, Kneser and Milnor), §8.3 (incompressible surfaces
and Haken manifolds), §8.6 (the eight geometries and the statement of geometrization).

### From TauCetiRoadmap.DifferentialGeometry

Layer 3 (flows of vector fields, time-dependent flows), Layer 5 (integration of densities).

## References

- B. Kleiner and J. Lott, *Singular Ricci flows I*, Acta Math. 219 (2017), 65–134;
  [arXiv:1408.2271](https://arxiv.org/abs/1408.2271) (cited as Kleiner–Lott, arXiv v3 numbering:
  Theorems 1.1, 1.3, 1.13, 2.5, 2.20, 4.1, 6.1, 7.1; Definitions 1.2, 1.6, 1.9, 1.11, 1.12, 2.1, 2.19;
  Corollaries 1.7, 2.15, 6.2, 7.11; Lemmas 2.11, 2.12, 2.14, 2.16, 2.26, 3.1, 3.3, 5.1, 5.5, 5.7,
  5.23, 5.29, 6.3, 6.7, 6.10, 6.11, 6.13; Propositions 3.5, 3.11, 5.11, 5.30–5.32, 5.38, 5.39,
  6.5, 6.12; Appendix A.5, A.8, A.9 and (A.16); Appendices B and C).
- B. Kleiner and J. Lott, *Singular Ricci flows II*, in *Geometric Analysis*, Progr. Math. 333
  (2020), 137–155; [arXiv:1804.03265](https://arxiv.org/abs/1804.03265) (cited as Kleiner–Lott
  II, arXiv v2: Theorems 1.1–1.4, 6.3; Lemmas 3.1, 3.2, 6.1; Corollary 3.3; Propositions 4.2,
  4.36, 5.19).
- R. H. Bamler and B. Kleiner, *Uniqueness and stability of Ricci flow through singularities*,
  Acta Math. 228 (2022), 1–215; [arXiv:1709.04122](https://arxiv.org/abs/1709.04122) (cited as
  Bamler–Kleiner 2022, arXiv v2 numbering: §§1.2–1.3, 4.1, Theorems 1.3, 1.5 with its Addendum,
  1.7, 9.8, 13.1, C.4; Corollaries 1.4, 1.6; Definitions 5.1, 5.4–5.7, 6.9, 6.11, 6.16, 6.18, 6.19, 6.21,
  7.1, 7.2, 7.4, 7.5, A.1; Lemmas 6.23, 8.1, 8.4, 13.2, A.14, A.15, A.18–A.23, A.27, B.1, C.1,
  C.2; Propositions 9.1, 9.3, 10.1, 10.3, 11.1, 12.1, 12.3, 12.22, A.24, A.26, A.32, A.33, C.3).
- R. H. Bamler and B. Kleiner, *Ricci flow and diffeomorphism groups of 3-manifolds*, J. Amer. Math.
  Soc. 36 (2023), 563–589; [arXiv:1712.06197](https://arxiv.org/abs/1712.06197) (cited as
  Bamler–Kleiner 2017, arXiv v1 numbering: Definitions 2.5, 2.7–2.9, 2.13; Lemma 2.10; Theorems
  2.14–2.16; §6 properties (i)–(iii)).
- R. H. Bamler and B. Kleiner, *Ricci flow and contractibility of spaces of metrics*,
  [arXiv:1909.08710](https://arxiv.org/abs/1909.08710) (2019) (cited as Bamler–Kleiner 2019, arXiv
  v1 numbering: §§2, 3.4, 3.5, 4.1–4.5; Definitions 3.15, 3.18, 3.24, 3.26, 3.33, 3.34, 4.4, 4.10, 4.13, 4.16,
  4.19, 4.26, 4.28, 4.30; Theorems 3.2, 3.3, 3.16, 3.17, 3.28–3.31, 4.1–4.3; Lemmas 3.4, 3.8, 3.20,
  3.27, 3.32, 3.35, 4.6, 4.15, 4.20, 4.22, 4.27, 4.33–4.35, 4.38, 4.41; Corollaries 4.24, 4.37;
  Remarks 4.8, 4.17).
- R. H. Bamler and B. Kleiner, *Diffeomorphism groups of prime 3-manifolds*, J. reine angew. Math.
  (2024); [arXiv:2108.03302](https://arxiv.org/abs/2108.03302) (cited as Bamler–Kleiner 2023,
  arXiv v2 numbering: Theorems 2.6, 2.8; Lemmas 2.7, 2.9).
- R. H. Bamler and B. Kleiner, *On the rotational symmetry of 3-dimensional κ-solutions*, J. reine
  angew. Math. 779 (2021), 37–55; [arXiv:1904.05388](https://arxiv.org/abs/1904.05388) (cited as
  Bamler–Kleiner's rotational symmetry paper: Theorems 1.1 and 1.3).
- S. Brendle, *Rotational symmetry of self-similar solutions to the Ricci flow*, Invent. Math. 194
  (2013), 731–764; [arXiv:1202.1264](https://arxiv.org/abs/1202.1264) (cited as Brendle 2013:
  Theorem 1.1).
- S. Brendle, *Ancient solutions to the Ricci flow in dimension 3*, Acta Math. 225 (2020), 1–102;
  [arXiv:1811.02559](https://arxiv.org/abs/1811.02559) (cited as Brendle 2020, arXiv v3: Theorems
  1.1–1.3, Theorem 2.1 and §2).
- S. Brendle, *Rotational symmetry of ancient solutions to the Ricci flow in dimension 3: the
  compact case*, [arXiv:1904.07835](https://arxiv.org/abs/1904.07835) (2019) (cited as Brendle
  2019: Theorem 1.2).
- R. H. Bamler, *Stability of hyperbolic manifolds with cusps under Ricci flow*, Adv. Math. 263
  (2014), 412–467; [arXiv:1004.2058](https://arxiv.org/abs/1004.2058) (cited as Bamler 2010:
  Theorem 1.1).
- R. H. Bamler, *Long-time behavior of 3-dimensional Ricci flow: Introduction*, Geom. Topol. 22
  (2018), 757–774; [arXiv:1411.6658](https://arxiv.org/abs/1411.6658) (cited as Bamler 2018:
  §1, Theorems 1.1 and 1.4), and the papers A–D cited there.
- P. E. Ehrlich, *Continuity properties of the injectivity radius function*, Compositio Math. 29
  (1974), 151–178 (§7, Theorem 2; §8, Theorem).
- R. Ye, *Ricci flow, Einstein metrics and space forms*, Trans. Amer. Math. Soc. 338 (1993),
  871–896 (the closed case of the hyperbolic stability theorem).
- G. Perelman, *Ricci flow with surgery on three-manifolds*,
  [arXiv:math/0303109](https://arxiv.org/abs/math/0303109) (2003) (cited as Perelman 2003a:
  §6.1, §§7.1–7.4).
- G. Perelman, *Finite extinction time for the solutions to the Ricci flow on certain
  three-manifolds*, [arXiv:math/0307245](https://arxiv.org/abs/math/0307245) (2003) (cited as
  Perelman 2003b: Theorem 1.1, Lemma 1.2, §§1.1–1.5).
- T. H. Colding and W. P. Minicozzi II, *Estimates for the extinction time for the Ricci flow on
  certain 3-manifolds and a question of Perelman*, J. Amer. Math. Soc. 18 (2005), 561–569;
  [arXiv:math/0308090](https://arxiv.org/abs/math/0308090) (cited as Colding–Minicozzi 2005:
  Theorem 1.1, Corollary 1.2).
- B. Kleiner and J. Lott, *Notes on Perelman's papers*, Geom. Topol. 12 (2008), 2587–2855;
  [arXiv:math/0605667](https://arxiv.org/abs/math/0605667) (cited as Kleiner–Lott 2008: §§87–91,
  Proposition 90.1).
- B. Kleiner and J. Lott, *Locally collapsed 3-manifolds*, Astérisque 365 (2014), 7–99;
  [arXiv:1005.5106](https://arxiv.org/abs/1005.5106) (Theorem 1.3).
- R. L. Bryant, *Ricci flow solitons in dimension three with SO(3)-symmetries*, notes (2005),
  author's web page (existence and asymptotics of the Bryant soliton).
- J. W. Morgan and G. Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Math. Monogr. 3,
  Amer. Math. Soc. (2007); [arXiv:math/0607607](https://arxiv.org/abs/math/0607607) (cited as
  Morgan–Tian: Chapter 18, §§2.4, 3.2; Theorem 18.1; Propositions 15.12, 18.7, 18.9, 18.18;
  Lemmas 18.10, 18.11; Claims 18.8, 18.19, 18.20).
