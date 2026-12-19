# Roadmap: minimal cones and the Bernstein problem

**Summary.** A measurable subset of a Euclidean space is *locally perimeter minimizing* in an open
set when no modification of it inside a compact part of the open set has smaller perimeter. This
roadmap develops the theory of such sets in the language of sets of finite perimeter: density
estimates, compactness, the monotonicity of the perimeter ratio, tangent cones and blow-down cones,
the regular and singular parts of the boundary, and the classification of minimizing cones in low
dimensions. It then treats the equation of minimal graphs over a whole Euclidean space,
`(1 + |∇u|²) Δu − D²u(∇u, ∇u) = 0`, in every dimension.

The headline theorems are these.

- *Entire minimizers in low dimensions.* A locally perimeter-minimizing subset of `ℝⁿ`, `n ≤ 7`,
  is, up to a null set, empty, everything, or a half-space.
- *The singular set.* The boundary of a locally perimeter-minimizing set in an open subset of `ℝⁿ`
  is a smooth hypersurface of zero mean curvature away from a closed singular set, which is empty
  for `n ≤ 7`, has no accumulation point for `n = 8`, and has Hausdorff dimension at most `n − 8`
  for `n ≥ 9` (Federer).
- *Monotone minimizers.* A set is monotone in a direction `e` when its translates by positive
  multiples of `e` are contained in it. A locally perimeter-minimizing subset of `ℝⁿ`, `n ≤ 8`, that
  is monotone in some direction is empty, everything, or a half-space (De Giorgi). For `n = 8` the
  hypothesis of monotonicity cannot be dropped, since the Simons cone is minimizing.
- *Bernstein's theorem.* A `C²` solution of the minimal surface equation on all of `ℝⁿ`, `n ≤ 7`,
  is affine (Bernstein for `n = 2`, Fleming, De Giorgi, Almgren, Simons).
- *The gradient estimate.* A solution `u` of the minimal surface equation on a ball `B_R(x₀)`
  satisfies `|∇u(x₀)| ≤ C₁ exp(C₂ (sup u − u(x₀))/R)` with constants depending on the dimension
  only (Bombieri–De Giorgi–Miranda). An entire solution in any dimension that is bounded above by
  `C(1 + |x|)` is affine (Moser, Bombieri–De Giorgi–Miranda).
- *The Bombieri–De Giorgi–Giusti graph.* There is a smooth solution of the minimal surface
  equation on `ℝ⁴ × ℝ⁴` that depends on `(|x|, |y|)` only, changes sign under the exchange of `x`
  and `y`, is positive on `{|x| < |y|}` and grows cubically; the blow-down of its subgraph is the
  cylinder over the complement of the Simons region. So for every `n ≥ 8` there are entire
  solutions over `ℝⁿ` that are not affine.

The roadmap builds on [GeometricMeasureTheory](../GeometricMeasureTheory/README.md), which
supplies sets of finite perimeter, the reduced boundary, De Giorgi's and Federer's theorems and
the Gauss–Green formula. From [GeometricCurrents](../GeometricCurrents/README.md) it takes the
regularity theory, which it does not prove again: the stationarity of minimizers, excess decay and
smoothness at points with a flat tangent cone, Simons' theorem that minimizing hypercones through
ambient dimension seven are hyperplanes, and the minimality of the Simons cone. It states these
for sets, through the correspondence between a set and its boundary current.
[RiemannianGeometry/MinimalSurfaces](../RiemannianGeometry/MinimalSurfaces/README.md) supplies the
minimal surface equation with its interior estimates under a gradient bound, the Jacobi equation
satisfied by the components of the unit normal, and Bernstein's theorem over `ℝ²`.
[PDE](../PDE/README.md) supplies maximum principles, the Harnack inequality and Schauder theory.
The roadmap feeds AllenCahnPhaseTransitions, whose limits of phase transitions are locally
perimeter-minimizing sets, and FlatLevelSetsInPhaseTransitions, which uses the theorems on entire
minimizers and on monotone minimizers.

Layer 1 treats local perimeter minimizers: definition, density estimates, compactness,
monotonicity, tangent and blow-down cones, and the rigidity of minimizers of density one at
infinity. Layer 2 treats cones, cylinders, regular points, flatness through dimension seven, the
dimension of the singular set and entire minimizers in dimension at most seven. Layer 3 treats
the minimal surface equation: subgraphs, the interior gradient estimate, entire solutions of
linear growth and the Dirichlet problem on balls. Layer 4 treats monotone minimizers and proves
Bernstein's theorem. Layer 5 constructs the Bombieri–De Giorgi–Giusti graph.

## Conventions

- **Spaces.** `E` is a finite-dimensional real inner product space with its Borel structure and
  Lebesgue measure `volume`, and `n = finrank ℝ E`; `EuclideanSpace ℝ (Fin n)` is one instance.
  These are the conventions of GeometricMeasureTheory. `ω_k` is the volume of the unit ball of
  `ℝᵏ`, and `Hᵏ` is Mathlib's `MeasureTheory.Measure.euclideanHausdorffMeasure`. Balls `B_r(x)` are
  open (`Metric.ball x r`).
- **Perimeter.** `P(F; U)` is `TauCeti.perimeter volume U F` for an open `U : Opens E`, an extended
  nonnegative real defined for every set `F`. The perimeter measure `|Dχ_F|`, the reduced boundary
  `∂*F` and the outer normal `ν_F` are `TauCeti.variationMeasure`, `TauCeti.reducedBoundary` and
  `TauCeti.outerNormal`, with `Dχ_F = −ν_F |Dχ_F|`.
- **The boundary of a measurable set.** For a Lebesgue measurable `F`, `∂F` denotes the set of
  points every neighbourhood of which meets both `F` and its complement in positive measure:
  `(volume.restrict F).support ∩ (volume.restrict Fᶜ).support` (`measureBoundary F`), with
  Mathlib's `MeasureTheory.Measure.support`. It is closed, depends only on the class of `F` modulo
  null sets, and is contained in the topological frontier of every representative. `F` is
  *trivial* in an open set when `∂F` does not meet it. The topological frontier is written
  `frontier F`.
- **Convergence of sets.** `F_k → F` in `L¹_loc(Ω)` means `volume ((F_k ∆ F) ∩ K) → 0` for every
  compact `K ⊆ Ω`.
- **Half-spaces.** A half-space is a set `{x | ⟪x, ν⟫ < c}` with `‖ν‖ = 1`; "`F` is a half-space"
  means equality almost everywhere with one (`IsHalfSpace F`). Its outer normal is `ν`
  (`TauCeti.perimeter_setOf_inner_lt` computes its perimeter).
- **Cones.** A measurable `C ⊆ E` is a *cone* (with vertex `0`) when `t • C` equals `C` almost
  everywhere for every `t > 0`, and a cone with vertex `x` when `C − x` is a cone.
- **Products.** For a linear subspace `V` of `E` and `F' ⊆ Vᗮ`, the *cylinder* over `F'` along `V`
  is `{y + v | y ∈ F', v ∈ V}`, written `F' × V`.
- **Graphs.** The minimal surface equation is posed for functions on a finite-dimensional real
  inner product space `G` with `m = finrank ℝ G`; graphs and subgraphs live in `WithLp 2 (G × ℝ)`,
  the orthogonal sum, of dimension `m + 1`, with `e = (0, 1)` the vertical unit vector. The
  subgraph of `u` is `{(x, t) | t < u x}` (`subgraph u`). The equation is the second form of
  RiemannianGeometry/MinimalSurfaces §2.1, `(1 + ‖∇u‖²) Δu − D²u(∇u, ∇u) = 0`
  (`MinimalSurfaceEquationAt u x` at a point `x`), with Mathlib's
  `gradient`, Laplacian `Laplacian.laplacian` (notation `Δ`) and second derivative, for `u` of class `C²`; it is
  equivalent to `div(∇u/√(1 + ‖∇u‖²)) = 0`, and `Q u` denotes the left side of the latter.
- **Dimension.** Statements name the dimensions for which they hold. In dimension one a set of
  locally finite perimeter is locally a finite union of intervals (GeometricMeasureTheory §5.2),
  and the statements below reduce to counting endpoints.

## Layer 1: local perimeter minimizers

### 1.1 Definition and first properties

Let `Ω ⊆ E` be open. A set `F ⊆ E` is **locally perimeter minimizing in `Ω`**
(`IsLocalPerimeterMinimizer Ω F`) when `F` is Lebesgue measurable, has locally finite perimeter in
`Ω` (every compact `K ⊆ Ω` has an open neighbourhood `U ⊆ Ω` with `P(F; U) < ∞`), and

`P(F; U) ≤ P(F'; U)`

for every open `U ⊆ Ω`, every compact `K ⊆ U` and every Lebesgue measurable `F'` with
`F' ∆ F ⊆ K`. This is the notion of Giusti (Chapter 1 and the beginning of Chapter 5, "minimal
sets") and of Maggi (Part III, with `Λ = 0`). Prove:

- *Invariance.* The property depends only on the class of `F` modulo null sets; it passes to
  smaller open sets and to the complement; and it is carried by isometries and by dilations: for
  an affine isometry or a dilation `φ` of `E`, `φ(F)` is locally perimeter minimizing in `φ(Ω)`.
- *Reduction of the competitors.* It suffices to test the inequality for `U` relatively
  compact in `Ω` and `F'` of finite perimeter in `U`.
- *Calibration by a divergence-free field.* Let `F`
  be Lebesgue measurable with locally finite perimeter in `Ω`, and let `X : Ω → E` be of class `C¹`
  with `‖X‖ ≤ 1`, `div X = 0` on `Ω`, and `X = ν_F` at `Hⁿ⁻¹`-almost every point of `∂*F ∩ Ω`. Then
  `F` is locally perimeter minimizing in `Ω`. Route: for a competitor `F'` of finite perimeter in
  `U` and a cutoff `η` with compact support in `U` equal to `1` near `K`, the Gauss–Green formula
  for `F` and for `F'` with the field `ηX` gives `∫ η ⟪X, ν_F⟫ d|Dχ_F| = ∫ η ⟪X, ν_F'⟫ d|Dχ_F'|`,
  because `div(ηX) = 0` on a neighbourhood of `K ⊇ F ∆ F'`; the left side is `∫ η d|Dχ_F|`, the
  right side is at most `∫ η d|Dχ_F'|`, and the two perimeter measures agree on `U ∖ K`.
- *Half-spaces* (`isLocalPerimeterMinimizer_halfSpace`). Every half-space is locally perimeter
  minimizing in `E`, by the constant field.
- *Agreement with GeometricCurrents G7.* For `m ≥ 4`, G7's `simonsRegion m` is locally perimeter
  minimizing in `EuclideanSpace ℝ (Fin (m + m))`: G7's `perimeter_simonsRegion_le` is the
  inequality, and its perimeter is locally finite by the frontier bound of
  GeometricMeasureTheory §5.4, the frontier being the cone `{|x| = |y|}`, of locally finite `Hⁿ⁻¹`
  measure.

*Needs:* GeometricMeasureTheory §5.3, §5.4, §6.1; GeometricCurrents G7; Tau Ceti
`TauCeti.perimeter`, `TauCeti.perimeter_congr_ae`, `TauCeti.perimeter_compl`,
`TauCeti.perimeter_preimage`, `TauCeti.perimeter_preimage_smul`,
`TauCeti.perimeter_setOf_inner_lt`.

**Checks.**
- The quadrant `Q = {x₁ > 0, x₂ > 0}` of `ℝ²` is not locally perimeter minimizing: removing the
  triangle `{x₁ + x₂ < t}` replaces two segments of total length `2t` by one of length `√2 t`.
- In `ℝ`, `F = (1, 2)` is not locally perimeter minimizing in `(0, 3)`, the empty set being a
  competitor with perimeter `0 < 2`; `F = (1, 3)` is, since a competitor still has a boundary point
  in `(0, 3)`.
- The unit disc of `ℝ²` is not locally perimeter minimizing in any disc `B_r(x)` with `‖x‖ = 1`:
  a chord subtending the angle `θ` has length `2 sin(θ/2) < θ`. So the property does not follow
  from smoothness of the boundary.
- If the inequality were tested for `U = Ω` only, the quadrant would qualify in `Ω = ℝ²`, both
  sides being infinite for every competitor; the inequality on open sets `U` of finite perimeter
  is what has content.

### 1.2 Density estimates and the open representative

Let `n ≥ 2`, let `F` be locally perimeter minimizing in `Ω`, `x ∈ ∂F ∩ Ω` and
`Metric.closedBall x r ⊆ Ω`. Prove (Cozzi–Figalli, Lemma 6.1; Savin survey, Theorem 4.1;
Maggi, Chapter 21):

- *Volume.* `2⁻ⁿ ω_n rⁿ ≤ volume (F ∩ B_r(x)) ≤ (1 − 2⁻ⁿ) ω_n rⁿ`
  (`IsLocalPerimeterMinimizer.le_volume_inter_ball`). Route: with `m(ρ) = volume (F ∩ B_ρ(x))`,
  comparison with `F ∖ B_ρ(x)` and the truncation inequality of GeometricMeasureTheory §5.1 give
  `P(F ∩ B_ρ(x)) ≤ 2 m'(ρ)` for almost every `ρ < r`, and the sharp isoperimetric inequality
  `TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow` gives
  `(m^{1/n})' ≥ ω_n^{1/n}/2`.
- *Perimeter.* `c(n) r^{n−1} ≤ P(F; B_r(x)) ≤ n ω_n r^{n−1}/2`, with `c(n) > 0`; the upper bound
  holds for every `x ∈ Ω`, by comparison with `F ∖ B_ρ(x)` and `F ∪ B_ρ(x)`, and the lower bound
  follows from the volume estimate and the relative isoperimetric inequality on balls.
- *Boundary.* `∂F ∩ Ω` is the support of the perimeter measure of `F` in `Ω` and the closure in `Ω`
  of `∂*F ∩ Ω`; it is contained in the essential boundary, so `Hⁿ⁻¹((∂F ∖ ∂*F) ∩ Ω) = 0` by
  Federer's theorem, and `P(F; U) = Hⁿ⁻¹(∂F ∩ U)` for open `U ⊆ Ω`; in particular
  `volume (∂F ∩ Ω) = 0`.
- *Open representative.* The sets `F₁` and `F₀` of points of `Ω` having a neighbourhood in which
  the complement of `F`, respectively `F`, is null are open, `Ω` is the disjoint union of `F₁`,
  `F₀` and `∂F ∩ Ω`, `F` equals `F₁` almost everywhere in `Ω`, and the frontier of `F₁` in `Ω` is
  `∂F ∩ Ω`.

In dimension one, `∂F` meets each connected component of `Ω` in at most one point.

*Needs:* §1.1; GeometricMeasureTheory §5.1, §5.2, §5.4; Tau Ceti
`TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow`,
`TauCeti.min_measure_inter_measure_sdiff_rpow_le_perimeter`,
`TauCeti.ae_perimeter_inter_ball_le`, `TauCeti.essentialBoundary`.

**Checks.**
- A half-space and a point of its bounding hyperplane: the volume is `ω_n rⁿ/2`, between the two
  bounds, and the perimeter is `ω_{n−1} r^{n−1} ≤ n ω_n r^{n−1}/2`, the right side being half the
  area of the sphere.
- The cusp `{x₂ > √|x₁|}` of `ℝ²` has volume `o(r²)` in `B_r(0)`, and `0` belongs to its boundary: the lower
  volume bound fails, so it is not locally perimeter minimizing near `0`.
- The punctured half-plane `{x₂ < 0} ∖ {p}` has the same `∂` as the half-plane, while its frontier
  contains `p`: statements are about `∂F`, not about the frontier of a representative.

### 1.3 Compactness

Let `Ω_k` and `Ω` be open with every compact subset of `Ω` contained in `Ω_k` for all large `k`,
and let `F_k` be locally perimeter minimizing in `Ω_k`. Prove (Savin survey, Theorem 4.2;
Cozzi–Figalli, Proposition 2.4 and Corollary 6.2; Maggi, Chapter 21):

- a subsequence converges in `L¹_loc(Ω)` to a Lebesgue measurable `F`;
- every `L¹_loc(Ω)` limit `F` of the whole sequence is locally perimeter minimizing in `Ω`
  (`IsLocalPerimeterMinimizer.of_tendsto`);
- in that case the perimeter measures converge weakly on `Ω`: `P(F_k; U) → P(F; U)` for every open
  `U` relatively compact in `Ω` with `Hⁿ⁻¹(∂F ∩ frontier U) = 0`;
- and, for `n ≥ 2`, the boundaries converge in the sense of Kuratowski: if `x_k ∈ ∂F_k` and
  `x_k → x ∈ Ω` then `x ∈ ∂F`, and every `x ∈ ∂F ∩ Ω` is the limit of a sequence `x_k ∈ ∂F_k`.

Route: the upper perimeter bound of §1.2 and compactness in `BV_loc` give the subsequence;
minimality of the limit is proved by splicing a competitor for `F` into `F_k` along a sphere of
radius chosen so that the spliced boundary term tends to `0`
(`TauCeti.exists_perimeter_splice_le`), which also gives the convergence of perimeters; the
convergence of boundaries follows from the volume density estimates, which are uniform in `k`.

*Needs:* §1.1, §1.2; GeometricMeasureTheory §4.2; Tau Ceti `TauCeti.exists_perimeter_splice_le`,
`TauCeti.perimeter_le_liminf`,
`TauCeti.exists_subseq_tendsto_measure_symmDiff_inter_of_perimeter_le`.

**Checks.**
- The half-spaces `{x₁ < 1/k}` converge to `{x₁ < 0}`, with boundaries converging.
- Without minimality the limit of perimeters can drop: the sets `{x₂ < sin(k x₁)/k}` of `ℝ²`
  converge in `L¹_loc` to the half-plane while their perimeter in the unit disc tends to a number
  greater than `2`; they are not minimizers, and the theorem does not apply.
- The half-lines `(k, ∞)` of `ℝ` converge in `L¹_loc` to the empty set, which is trivial: a limit
  of nontrivial minimizers can be trivial when the boundaries leave every compact set.

### 1.4 Stationarity, monotonicity and densities

Let `n ≥ 2` and let `F` be locally perimeter minimizing in `Ω`. Prove:

- *Stationarity.* The multiplicity-one rectifiable varifold of `∂*F ∩ Ω` (Varifolds §2.2) is
  stationary in `Ω`: `∫_{∂*F ∩ Ω} (div X − ⟪DX(ν_F), ν_F⟫) dHⁿ⁻¹ = 0` for every `C¹` field `X` with
  compact support in `Ω`. It is the varifold of the boundary current `∂[[F]]`
  (GeometricCurrents G6.2 and Varifolds §9.3), which is locally mass minimizing and hence
  stationary (GeometricCurrents G6.1).
- *Monotonicity.* For `x ∈ Ω` and
  `0 < s < r` with `B_r(x) ⊆ Ω`,
  `r^{1−n} P(F; B_r(x)) − s^{1−n} P(F; B_s(x)) = ∫_{∂*F ∩ (B_r(x) ∖ B_s(x))} ⟪ν_F(y), y − x⟫² ‖y − x‖^{−n−1} dHⁿ⁻¹(y)`,
  the monotonicity identity of Varifolds §6.1 for this varifold (Maggi, Chapter 28). In particular
  `r^{1−n} P(F; B_r(x))` is non-decreasing in `r` (Cozzi–Figalli, Theorem 6.6).
- *Density.* `Θ(F, x) = lim_{r → 0} P(F; B_r(x))/(ω_{n−1} r^{n−1})` exists for every `x ∈ Ω`; it is
  `0` off `∂F`, equals `1` on `∂*F` (GeometricMeasureTheory §5.2), and satisfies
  `1 ≤ Θ(F, x) ≤ n ω_n/(2 ω_{n−1})` on `∂F ∩ Ω`. It is upper semicontinuous under the convergence of
  §1.3: if `F_k → F` as there and `x_k → x ∈ Ω`, then `limsup Θ(F_k, x_k) ≤ Θ(F, x)`.
- *Conical sets.* For `B_R(x) ⊆ Ω`, the ratio `r^{1−n} P(F; B_r(x))` is constant on `(0, R)` if and
  only if `⟪ν_F(y), y − x⟫ = 0` for `Hⁿ⁻¹`-almost every `y ∈ ∂*F ∩ B_R(x)`, if and only if
  `x + t(F − x)` equals `F` almost everywhere in `B_{tR}(x)` for every `t ∈ (0, 1)` (Maggi,
  Chapter 28; Giusti, Chapter 9).
- *Density at infinity.* If `Ω = E` and `F` is not trivial, then
  `Θ_∞(F) = lim_{r → ∞} P(F; B_r(x))/(ω_{n−1} r^{n−1})` exists, does not depend on `x`, lies in
  `[1, n ω_n/(2 ω_{n−1})]`, and `Θ(F, x) ≤ Θ_∞(F)` for every `x`, with equality at some `x` if and
  only if `F` is a cone with vertex `x`.

*Needs:* §1.2, §1.3; GeometricMeasureTheory §5.2, §5.3; GeometricCurrents G6.1, G6.2;
Varifolds §2.2, §6.1, §9.3.

**Checks.**
- A half-space: `Θ = 1` on the bounding hyperplane and `Θ_∞ = 1`.
- The Simons region of `ℝ⁸`: it is a cone, so `Θ(·, 0) = Θ_∞`, and
  `Θ_∞ = H⁶(S³(1/√2) × S³(1/√2))/(7 ω₇) = (π⁴/2)/(16 π³/15) = 15π/32 > 1`, while
  `Θ = 1` at every other boundary point.
- For the unit disc `B` of `ℝ²` and `x = 0`, `P(B; B_r(0))/(2r)` is `0` for `r ≤ 1` and `π/r`
  for `r > 1`, which decreases: the disc is not locally perimeter minimizing in `ℝ²`, and
  monotonicity is a property of minimizers.

### 1.5 Tangent cones, blow-down cones and rigidity

Let `n ≥ 2`. Prove:

- *Tangent cones.* Let `F` be locally perimeter minimizing in `Ω`, `x ∈ ∂F ∩ Ω` and `r_k ↓ 0`.
  A subsequence of `(F − x)/r_k` converges in `L¹_loc(E)`, and every such limit `C` is locally
  perimeter minimizing in `E`, is a cone, has `0 ∈ ∂C`, and satisfies
  `Θ(C, 0) = Θ_∞(C) = Θ(F, x)` (Cozzi–Figalli, Proposition 6.7; Giusti, Chapter 9). These limits are the
  *tangent cones* of `F` at `x`.
- *Blow-down cones.* Let `F` be locally perimeter minimizing in `E` and not trivial, and
  `R_k → ∞`. A subsequence of `F/R_k` converges in `L¹_loc(E)`, and every such limit `C` is a
  locally perimeter-minimizing cone with `0 ∈ ∂C` and `Θ(C, 0) = Θ_∞(F)`. These limits are the
  *blow-down cones* of `F`; replacing `F` by a translate does not change them.
- *Comparison with currents.* For a tangent or blow-down cone `C` of `F`, the current `∂[[C]]` is
  a tangent cone of `∂[[F]]` in the sense of GeometricCurrents G4i, respectively a tangent cone
  at infinity in the sense of G4j.
- *Rigidity.* For `F` locally
  perimeter minimizing in `E` and not trivial, the following are equivalent: `F` is a half-space;
  `Θ_∞(F) = 1`; some blow-down cone of `F` is a half-space. Route for the second implying the
  first: `1 ≤ Θ(F, x) ≤ Θ_∞(F) = 1` makes `F` a cone with vertex `x` for every `x ∈ ∂F`; a set
  that is a cone with vertices `x` and `y` is invariant under translation by
  `(1 − t)(x − y)` for every `t > 0`, because the composition of the dilation of ratio `1/t` about
  `y` with the dilation of ratio `t` about `x` is that translation; so `F` is invariant under the
  span `V` of the differences of points of `∂F`, `F = F' × V` with `∂F'` a single point of `Vᗮ`,
  and a measurable subset of a space of dimension at least two whose boundary is one point is
  trivial; hence `Vᗮ` is a line and `F'` a half-line.

*Needs:* §1.3, §1.4; GeometricCurrents G4i, G4j, G6.2.

**Checks.**
- The tangent cone of the half-space `{x₁ < 0}` at a boundary point is itself.
- The blow-down cone of `{x₁ < 5}` is `{x₁ < 0}`: blow-down cones pass through `0`.
- For the Simons region `S` of `ℝ⁸`, a cone, the blow-down cone is `S` and `Θ_∞(S) = 15π/32`: the
  rigidity statement does not apply, and `S` is not a half-space.

## Layer 2: minimizing cones and the singular set

### 2.1 Cones and cylinders

Prove, for `n ≥ 2`:

- *Cones.* For a locally perimeter-minimizing cone `C` in `E` that is not trivial: `0 ∈ ∂C`; `∂C`
  and `∂*C` are invariant under `x ↦ t x`, `t > 0`; `⟪ν_C(y), y⟫ = 0` for `Hⁿ⁻¹`-almost every
  `y ∈ ∂*C`; and `P(C; B_r(0)) = Θ(C, 0) ω_{n−1} r^{n−1}`.
- *Cylinders.* Let `V` be a linear subspace of `E` with
  `Vᗮ ≠ 0` and `F' ⊆ Vᗮ` Lebesgue measurable. Then `F' × V` is locally perimeter minimizing in `E`
  if and only if `F'` is locally perimeter minimizing in `Vᗮ`; `∂(F' × V) = ∂F' × V`; and
  `Θ(F' × V, y + v) = Θ(F', y)` when `dim Vᗮ ≥ 2` (Maggi, Chapter 28; Giusti,
  Chapter 9). Route: for the cylinder from its base, slice a
  competitor by the translates of `Vᗮ`
  and integrate the inequality of the base; for the base from the cylinder, extend a competitor
  `F''` of `F'` with gain `δ` as `F'' × (V ∩ B_T)` and note that the two ends cost at most a
  multiple of `T^{dim V − 1}` while the gain is a multiple of `δ T^{dim V}`.
- *The spine.* For a locally perimeter-minimizing cone `C` that is not trivial, the set
  `S(C) = {x | Θ(C, x) = Θ(C, 0)}` is a linear subspace, `C` is invariant under translations by
  `S(C)`, `C = C' × S(C)` for a locally perimeter-minimizing cone `C'` in `S(C)ᗮ`, and
  `dim S(C) = n − 1` if and only if `C` is a half-space. Route: `Θ(C, x) ≤ Θ_∞(C) = Θ(C, 0)`, and
  equality makes `x` a vertex (§1.4); two vertices give a translation invariance as in §1.5.
- *Tangent cones of a cone split a line.* For such a `C` and `x ∈ ∂C ∖ {0}`, every tangent cone
  `C_x` of `C` at `x` is invariant under translations by `ℝx`, so `C_x = C'' × ℝx` with `C''` a
  locally perimeter-minimizing cone in `xᗮ`, not trivial, and `Θ(C'', 0) = Θ(C, x)` when `n ≥ 3`.
  Route: `(C − x)/r + s x = (1 − s r) • ((C − x)/r)` for `s r < 1`, because `C` is a cone.

*Needs:* §1.4, §1.5; GeometricMeasureTheory §5.3; Tau Ceti `TauCeti.perimeter_preimage_smul`.

**Checks.**
- A half-space `{⟪x, ν⟫ < 0}` has spine `νᗮ`, of dimension `n − 1`.
- The Simons region of `ℝ⁸` has spine `{0}`; its cylinder `S × ℝ` in `ℝ⁹` has spine `{0} × ℝ` and
  is locally perimeter minimizing, by the cylinder statement.
- In `ℝ²` the cylinder over the half-line `(0, ∞) ⊆ ℝ` is a half-plane; the cylinder over
  `(0, 1)` is a strip, which is not locally perimeter minimizing, as `(0, 1)` is not in `ℝ`.

### 2.2 Regular points

Let `n ≥ 2` and let `F` be locally perimeter minimizing in `Ω`. A point `x ∈ ∂F ∩ Ω` is *regular*
(`IsRegularBoundaryPoint F x`) when, for some `r > 0`, some unit vector `ν` and some `C¹` function
`φ : E → ℝ`, `∂F ∩ B_r(x)` is the graph `{y ∈ B_r(x) | ⟪y, ν⟫ = φ(y − ⟪y, ν⟫ ν)}` over the
hyperplane `νᗮ`; equivalently, `∂F ∩ B_r(x)` is, for some `r > 0`, a `C¹` embedded hypersurface of
`B_r(x)`. `reg ∂F` is the set of regular points and `sing ∂F = (∂F ∩ Ω) ∖ reg ∂F`. For the
boundary current these are the `C¹`-regular and `C¹`-singular points of GeometricCurrents G4k.
Prove:

- *Characterization.* For `x ∈ ∂F ∩ Ω` the following are
  equivalent: `x` is regular; `x ∈ ∂*F`; `Θ(F, x) = 1`; some tangent cone of `F` at `x` is a
  half-space; every tangent cone of `F` at `x` is the half-space `{⟪y, ν_F(x)⟫ < 0}`. Route: a
  regular point is in the reduced boundary; there the density is `1`
  (GeometricMeasureTheory §5.2); a tangent cone at a point of density `1` has `Θ_∞ = 1` and is a
  half-space by §1.5; and when a tangent cone is a half-space, the convergence of §1.3 gives, at a
  small scale, the smallness of tilt excess and mass-ratio excess that the acceptance theorem of
  GeometricCurrents G6.3 requires of the boundary current of `F`, which is then a `C^{1,α}` graph
  (in the language of sets: Cozzi–Figalli, Theorem 6.3; Savin survey, Theorem 5.1).
- *Smoothness.* `reg ∂F` is relatively open in `∂F ∩ Ω` and is a `C^∞` embedded hypersurface with
  zero mean curvature, whose unit normal is `ν_F`; near each of its points `F` is, almost
  everywhere, the region on one side of it (GeometricCurrents G6.4).
- *The density gap.* There is `ε(n) > 0` such that every `x ∈ ∂F ∩ Ω` with `Θ(F, x) < 1 + ε(n)` is
  regular. Route: otherwise there are minimizing cones `C_k`, not half-spaces, with
  `Θ(C_k, 0) → 1`; a limit cone has density `1`, since for cones the density is
  `P(C; B₁(0))/ω_{n−1}` and perimeters converge (§1.3), so it is a half-space; then `C_k` satisfies
  the hypotheses of G6.3 in the unit ball for large `k`, so `∂C_k` is a `C¹` hypersurface at its
  vertex and `C_k` is a half-space.
- *Closedness.* `sing ∂F` is relatively closed in `Ω`, and under the convergence of §1.3 a limit
  in `Ω` of points `x_k ∈ sing ∂F_k` belongs to `sing ∂F`.
- `Hⁿ⁻¹(sing ∂F) = 0`.

*Needs:* §1.2–§1.5, §2.1; GeometricMeasureTheory §5.2; GeometricCurrents G4k, G6.2, G6.3, G6.4.

**Checks.**
- A half-space: every boundary point is regular.
- The Simons region of `ℝ⁸`: `0` is singular, with `Θ = 15π/32 ≥ 1 + ε(8)`, and every other
  boundary point is regular.
- The quadrant of `ℝ²` has a boundary that is not `C¹` at the corner, where the perimeter ratio is
  `1`; it is not a minimizer, and the characterization by density is a theorem about minimizers.

### 2.3 Flatness of minimizing cones through dimension seven

Prove, by applying GeometricCurrents G6.5 and G6.6 to the boundary current through the
correspondence of GeometricCurrents G6.2:

- For `1 ≤ n ≤ 7`, every locally
  perimeter-minimizing cone in `E` that is not trivial is a half-space (Simons 1968; Cozzi–Figalli,
  Theorem 6.8; Giusti, Chapter 10, for cones regular away from the vertex, the general case
  following by the descent of §2.1).
- For `2 ≤ n ≤ 7` and `F` locally perimeter minimizing in an open `Ω ⊆ E`, `sing ∂F = ∅`.

Route for the first: the boundary current of the cone is a nonzero boundaryless locally
mass-minimizing integral hypercone, hence by G6.5 a hyperplane with constant multiplicity; a set
whose perimeter measure is carried by a hyperplane is, almost everywhere, one of its two sides,
empty or everything. Route for the second: every tangent cone is a half-space, and §2.2 applies;
it is also G6.6 for the boundary current.

*Needs:* §2.1, §2.2; GeometricCurrents G6.2, G6.5, G6.6.

**Checks.**
- `n = 2`: the only minimizing cones in the plane are half-planes; a sector of angle `θ ≠ π` is
  not minimizing, by cutting the corner of the sector or of its complement as in the first Check
  of §1.1.
- `n = 8`: the statement fails, by `simonsRegion 4` (GeometricCurrents G7).
- `n = 3`: the cone over a great circle is a half-space; the cone `{x₃² < x₁² + x₂²}` over two
  circles is not minimizing, its link not being a geodesic of the sphere.

### 2.4 Dimension reduction and the singular set

Prove Federer's theorem (Cozzi–Figalli, Corollary 6.9; Giusti, Chapter 11): for `F` locally
perimeter minimizing in an open `Ω ⊆ E`,

- `sing ∂F = ∅` if `n ≤ 7`;
- `sing ∂F` has no accumulation point in `Ω` if `n = 8`, that is, it meets every compact subset
  of `Ω` in a finite set (`IsLocalPerimeterMinimizer.finite_sing_inter_of_finrank_eq_eight`);
- `Hˢ(sing ∂F) = 0` for every real `s > n − 8`, with Mathlib's `μH[s]`
  (`IsLocalPerimeterMinimizer.hausdorffMeasure_sing_eq_zero`). This holds in every dimension: for
  `n ≤ 7` the exponent `s = 0` is allowed and `μH[0]` is the counting measure, so it gives the
  first statement, and for `n = 8` it follows from the second.

The steps are targets:

- For a minimizing cone `C`, `sing ∂C` is invariant under dilations, and
  `sing ∂(C' × V) = sing ∂C' × V`.
- *Cones in dimension eight.* For `n = 8`, a locally perimeter-minimizing cone has
  `sing ∂C ⊆ {0}`: at `x ∈ ∂C ∖ {0}` a tangent cone is `C'' × ℝx` with `C''` a minimizing cone in
  the seven-dimensional `xᗮ` (§2.1), a half-space by §2.3, so `x` is regular by §2.2.
- *Upper semicontinuity.* Under the convergence of §1.3, for compact `K ⊆ Ω` and `s ≥ 0`,
  `limsup Hˢ_∞(sing ∂F_k ∩ K) ≤ Hˢ_∞(sing ∂F ∩ K)`, with `Hˢ_∞` the Hausdorff content; it follows
  from the closedness statement of §2.2.
- *Reduction.* If `Hˢ(sing ∂F) > 0` for some minimizer in dimension `n` and some `s > 0`, then at
  `Hˢ`-almost every singular point a tangent cone `C` has `Hˢ_∞(sing ∂C ∩ B₁) > 0`, hence a
  singular point `x ≠ 0`, at which a tangent cone is `C'' × ℝx` with
  `Hˢ⁻¹(sing ∂C'') > 0` in dimension `n − 1`. Iterating from `s > n − 8` reaches dimension seven,
  where §2.3 gives a contradiction.
- *Dimension eight.* If singular points `x_k → x` with `x_k ≠ x`, the rescalings
  `(F − x)/‖x_k − x‖` have singular points on the unit sphere, and a limit cone has a singular
  point other than its vertex, against the statement on cones in dimension eight.

*Needs:* §1.3, §1.5, §2.1–§2.3; Mathlib `MeasureTheory.Measure.hausdorffMeasure`.

**Checks.**
- The Simons region in `ℝ⁸` has `sing = {0}`: the bound for `n = 8` is attained.
- `simonsRegion 4 × ℝᵏ` in `ℝ^{8+k}` is minimizing (§2.1) with singular set `{0} × ℝᵏ`, of dimension
  `k = n − 8`: the exponent `n − 8` cannot be lowered.

### 2.5 Entire minimizers in dimension at most seven

Prove `IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_finrank_le_seven`: for `1 ≤ n ≤ 7`, a set that
is locally perimeter minimizing in `E` and not trivial is a half-space (Simons 1968; Savin survey,
§1). For `n ≥ 2` a blow-down
cone (§1.5) is a minimizing cone that is not trivial, a half-space by §2.3, and the rigidity
statement of §1.5 applies; `n = 1` is §1.2.

*Needs:* §1.2, §1.5, §2.3.

**Checks.**
- In `ℝ⁸` the Simons region is an entire minimizer that is not a half-space.
- In `ℝ` the entire minimizers are `∅`, `ℝ` and the half-lines.

## Layer 3: the minimal surface equation on a Euclidean space

### 3.1 Subgraphs

Let `A ⊆ G` be open and `u : G → ℝ`, with subgraph `U_u = {(x, t) | t < u x}` in
`WithLp 2 (G × ℝ)`. Prove:

- *Area.* If `u` is `C¹` on `A`, then `U_u` has locally finite perimeter in `A × ℝ`, its reduced
  boundary there is the graph of `u`, its outer normal at `(x, u x)` is
  `(−∇u x, 1)/√(1 + ‖∇u x‖²)`, and `P(U_u; A' × ℝ) = ∫_{A'} √(1 + ‖∇u‖²)` in `[0, ∞]` for every open
  `A' ⊆ A`.
- *Graphs minimize in the cylinder* (`isLocalPerimeterMinimizer_subgraph`). If `u` is `C²` on `A`
  and solves the minimal surface equation there, `U_u` is locally perimeter minimizing in `A × ℝ`.
  Route: §1.1's calibration with `X(x, t) = (−∇u x, 1)/√(1 + ‖∇u x‖²)`, whose divergence is
  `−Q u = 0` (Giusti, Chapters 12 and 14; Mooney, §5.2).
- *Converse.* If `u` is `C²` on `A` and `U_u` is locally perimeter minimizing in `A × ℝ`, then `u`
  solves the minimal surface equation on `A`.
- *Area bound.* For a `C²` solution on `A` and a ball `B` of `WithLp 2 (G × ℝ)` of radius `r` with
  closure in `A × ℝ`, the area of the graph in `B` is at most `(m + 1) ω_{m+1} r^m/2`.

*Needs:* §1.1, §1.2; GeometricMeasureTheory §2.2, §5.3, §6.2;
RiemannianGeometry/MinimalSurfaces §2.1.

**Checks.**
- `u` affine: the subgraph is a half-space.
- `u(x) = arccosh ‖x‖` on `A = {‖x‖ > 1} ⊆ ℝ²`, the half-catenoid: its subgraph is locally
  perimeter minimizing in `A × ℝ`, while the region bounded by the whole catenoid is not locally
  perimeter minimizing in `ℝ³`, two discs having less area than a long neck. The cylinder `A × ℝ`
  in the statement cannot be replaced by a neighbourhood of the closure of the graph.
- `u(x) = ‖x‖²` on `ℝ²` has `Q u = 4(1 + 2‖x‖²)/(1 + 4‖x‖²)^{3/2} ≠ 0`; the field `X` has
  divergence `−Q u`, and its subgraph is not a minimizer.

### 3.2 The interior gradient estimate

Prove the estimate of Bombieri, De Giorgi and Miranda
(`norm_gradient_le_of_minimalSurfaceEquation`; Gilbarg–Trudinger, Theorem 16.5): for every `m ≥ 1`
there are constants `C₁, C₂` depending on `m` only such that every `C²` solution `u` of the
minimal surface equation on a ball `B_R(x₀) ⊆ G` satisfies

`‖∇u x₀‖ ≤ C₁ exp(C₂ (sup_{B_R(x₀)} u − u x₀)/R)`.

Route (Gilbarg–Trudinger, Chapter 16, after Trudinger): with `v = √(1 + ‖∇u‖²)` and `Σ` the graph,
`1/v = ⟪ν, e⟫` satisfies the Jacobi equation `Δ_Σ(1/v) + |A|²/v = 0`
(RiemannianGeometry/MinimalSurfaces §7.3), so `w = log v` satisfies
`Δ_Σ w = |A|² + |∇_Σ w|² ≥ 0`; the mean value inequality for nonnegative subharmonic functions on
a minimal graph (RiemannianGeometry/MinimalSurfaces §3.5) bounds `w(x₀, u x₀)` by the mean of `w`
over a ball of `Σ` of radius comparable to `R`; and that mean is bounded by integrating the
equation against a cutoff times `(u − u x₀ + R)⁺`, with the area bound of §3.1. Prove the
consequences:

- For a solution on `B_R(x₀)` with `|u| ≤ M`: `sup_{B_{R/2}(x₀)} ‖Dᵏu‖ ≤ C(m, k, M/R) R^{1−k}` for
  every `k ≥ 1`, by RiemannianGeometry/MinimalSurfaces §2.2; in particular solutions are smooth.
- *Compactness.* A sequence of `C²` solutions on an open `A`, bounded uniformly on compact
  subsets, has a subsequence converging with all derivatives, uniformly on compact subsets, to a
  solution.

*Needs:* §3.1; RiemannianGeometry/MinimalSurfaces §2.2, §3.5, §7.3.

**Checks.**
- `u = ⟪a, x⟫`: `sup_{B_R} u − u(x₀) = ‖a‖ R`, and the estimate reads `‖a‖ ≤ C₁ exp(C₂ ‖a‖)`.
- Scaling: `u_λ(x) = λ u(x/λ)` solves the equation on `B_{λR}(λx₀)` with the same gradient at
  corresponding points and the same value of `(sup u − u(x₀))/R`, so the two sides of the estimate
  are invariant.
- A one-sided bound is what enters: the estimate involves `sup u − u(x₀)` and not `sup |u|`.

### 3.3 Entire solutions of linear growth

Prove, for every `m ≥ 1` and every `C²` solution `u` of the minimal surface equation on `G`:

- *Bounded gradient* (Moser). If `‖∇u‖` is bounded, `u` is affine. Route: `u` is smooth (§3.2); each
  derivative `w = ∂_k u` is a bounded weak solution of `∂_i(a_ij(∇u) ∂_j w) = 0` with
  `a_ij(p) = (δ_ij − p_i p_j/(1 + |p|²))/√(1 + |p|²)`, uniformly elliptic for bounded `p`; the
  Harnack inequality for nonnegative weak solutions (PDE §5.4) applied to `w − inf w` on balls of
  radius tending to infinity gives `w` constant.
- *One-sided linear growth* (`exists_affine_of_minimalSurfaceEquation_of_le`; Bombieri–De
  Giorgi–Miranda). If `u x ≤ C(1 + ‖x‖)` for all `x`, then `u` is affine: §3.2 on `B_R(x₀)` with
  `R → ∞` bounds `‖∇u x₀‖` by `C₁ exp(C₂ C)`.
- If `u` is bounded above, or below, it is constant.

*Needs:* §3.2; PDE §5.4.

**Checks.**
- Affine functions satisfy the hypothesis with `C = ‖a‖ + |b|`.
- The solution of Layer 5 grows cubically and is not affine: the linear bound cannot be replaced
  by a cubic one in dimension eight.
- In dimension one the equation is `u'' = 0` and every solution is affine.

### 3.4 The Dirichlet problem on balls

Prove, for `m ≥ 1`, a ball `B = B_R(x₀) ⊆ G` and `φ` continuous on its sphere:

- *Comparison.* Let `A ⊆ G` be bounded and open and `u₁, u₂` continuous on the closure of `A` and
  `C¹` in `A`, with `∫ ⟪∇u₁/√(1 + ‖∇u₁‖²), ∇η⟫ ≤ ∫ ⟪∇u₂/√(1 + ‖∇u₂‖²), ∇η⟫` for every nonnegative
  smooth `η` with compact support in `A` (for `C²` functions: `Q u₁ ≥ Q u₂`), and `u₁ ≤ u₂` on the
  frontier of `A`. Then `u₁ ≤ u₂` in `A`. Route: `p ↦ p/√(1 + |p|²)` is strictly monotone; test
  with `(u₁ − u₂ − ε)⁺`.
- *Existence and uniqueness* (Gilbarg–Trudinger,
  Theorem 16.8 for `C^{2,γ}` data, and Chapter 16 for continuous data). There is a unique `u`,
  continuous on the closed ball and `C²` inside, solving the minimal surface equation in `B` with
  `u = φ` on the sphere.
- *Bounds and symmetry.* `min φ ≤ u ≤ max φ`; the solution for `−φ` is `−u`; if `g` is a linear
  isometry of `G` and `φ(x₀ + g(x − x₀)) = φ(x)` on the sphere, then `u(x₀ + g(x − x₀)) = u(x)`.

Route for existence. For `φ` the restriction of a `C^{2,γ}` function: the bound
`sup |u| ≤ sup |φ|`; a boundary gradient bound from affine barriers, the ball being uniformly
convex; the global gradient bound `sup_B ‖∇u‖ = sup_{∂B} ‖∇u‖`, each derivative of a solution
satisfying a linear equation with a maximum principle; a Hölder bound for `∇u` on the closed ball,
the equation being uniformly elliptic on bounded gradients, proved here (Gilbarg–Trudinger, §13.4,
for the estimate at the boundary): inside, PDE §5.4 for the derivatives of `u`; near the sphere,
the derivatives `Xu` of `u` along the rotations about `x₀`, which are tangential to the sphere,
solve the divergence-form equation obtained by differentiating the minimal surface equation, with
the matching derivatives of `φ` as boundary values, so the global estimate of PDE §9.1 on `B`
bounds them in `C^β`; with `ν` the unit radial vector, the equation bounds the gradient of
`ψ = ⟪∇u, ν⟫/√(1 + ‖∇u‖²)` by a constant times `1 + Σ_X ‖∇(Xu)‖`, `X` running over a basis of
the infinitesimal rotations, so `ψ` is `C^β` up to the sphere by the boundary Caccioppoli
inequality for the `Xu` and Campanato's characterization (PDE §1.7), and
`⟪∇u, ν⟫ = ψ √(1 + ‖∇_T u‖²)/√(1 − ψ²)`, `∇_T u` the tangential part of `∇u`; and the Schauder
estimate of PDE §5.6; then the
Leray–Schauder principle: a compact map `T` of a Banach space into itself for which the solutions
of `u = τ T u`, `0 ≤ τ ≤ 1`, are bounded has a fixed point, by Schauder's theorem (BanachAlgebras
§8.2) applied to the radial truncation of `T` at a radius larger than the norm of every such
solution. It is applied on `C^{1,β}` of the closed ball to a map built here: `T v` is the solution
`w` of the linear problem `((1 + ‖∇v‖²) δ_ij − ∂_i v ∂_j v) ∂_ij w = 0` in `B`, `w = φ` on the
sphere (PDE §5.6), and `T` is compact by the Schauder estimate; `u = τ T u` holds exactly when `u`
solves the minimal surface equation in `B` with `u = τφ` on the sphere, so the bounds above,
uniform in `τ`, bound these solutions in `C^{1,β}`. For continuous
`φ`: approximate uniformly by such data, use comparison for uniform convergence on the closed
ball, and §3.2 for convergence of derivatives inside.

*Needs:* §3.2; PDE §1.7, §3.2, §5.4, §5.6, §9.1; BanachAlgebras §8.2;
RiemannianGeometry/MinimalSurfaces §2.1, §2.2.

**Checks.**
- `φ` the restriction of an affine function: the solution is that function.
- On the annulus `{1 < ‖x‖ < 2}` of `ℝ²` with data `0` on the outer circle and a large constant
  `M` on the inner one there is no solution: a domain whose boundary is not mean convex is
  excluded, and the ball is the case used here.
- The comparison statement with `Q u₁ ≤ Q u₂` in place of `≥` is false: `u₁ = 1 − ‖x‖²` and
  `u₂ = 0` on the unit ball have `Q u₁ < 0 = Q u₂` and `u₁ = u₂` on the sphere, while `u₁ > u₂`
  inside.

## Layer 4: monotone minimizers and Bernstein's theorem

### 4.1 Monotone sets

Let `e ∈ E` be a unit vector. A Lebesgue measurable `F ⊆ E` is **monotone in the direction `e`**
(`IsMonotoneIn e F`) when `volume ((F + t e) ∖ F) = 0` for every `t > 0`. Prove:

- *Equivalent forms.* `F` is monotone in the direction `e` if and only if
  `∫_F ∂_e η ≤ 0` for every nonnegative smooth compactly supported `η`; for `F` of locally finite
  perimeter in `E`, if and only if `⟪ν_F, e⟫ ≤ 0` at `Hⁿ⁻¹`-almost every point of `∂*F`.
- *Examples.* The supergraph `{(x, t) | t > u x}` of any function is monotone in the direction
  `e = (0, 1)`, and the subgraph in the direction `−e`. The complement of a set monotone in the
  direction `e` is monotone in the direction `−e`.
- *Stability.* Monotonicity in the direction `e` is preserved by translations, by dilations, by
  `L¹_loc` limits, and so by tangent cones and blow-down cones.
- *Limits of translates.* Let `F` be locally perimeter minimizing in `E` and monotone in the
  direction `e`. Then `F + t e` decreases as `t` increases; `F⁺ = ⋂_{t > 0} (F + t e)` and
  `F⁻ = ⋃_{t > 0} (F − t e)` are the `L¹_loc` limits of `F + t e` as `t → +∞` and `t → −∞`; both
  are invariant under translations by `ℝe` and locally perimeter minimizing in `E` (§1.3);
  `F⁺ ⊆ F ⊆ F⁻` almost everywhere; and `F^± = F'_± × ℝe` with `F'_±` locally perimeter minimizing
  in `eᗮ` (§2.1), cones when `F` is a cone (Miranda 1977, as used in Alberti–Ambrosio–Cabré 2001,
  proof of Theorem 7.1, Step 3; Giusti, Chapter 16).
- *Extended subgraphs.* A Lebesgue measurable subset of `WithLp 2 (G × ℝ)` is monotone in the
  direction `−e` if and only if it equals almost everywhere the subgraph `{(x, t) | t < v x}` of a
  measurable `v : G → EReal`. For it, `F'_+` is `{v = ⊤}` and the complement of `F'_-` is
  `{v = ⊥}`, up to null sets; both are null when `v` is real valued.

*Needs:* §1.3, §2.1; GeometricMeasureTheory §5.3.

**Checks.**
- The half-space `{⟪x, ν⟫ < 0}` is monotone in the direction `e` exactly when `⟪ν, e⟫ ≤ 0`; for
  `⟪ν, e⟫ < 0`, `F⁺ = ∅` and `F⁻ = E`, and for `⟪ν, e⟫ = 0`, `F⁺ = F⁻ = F`.
- The Simons region of `ℝ⁸` is monotone in no direction: its outer normal at `(x, y)` is
  proportional to `(−x, y)`, which takes both signs against every `e ≠ 0`.
- The cylinder `S × ℝ` over the Simons region in `ℝ⁹` is monotone in the directions `±e₉`, with
  `F⁺ = F⁻ = F`: in dimension nine a monotone minimizer need not be a half-space.

### 4.2 Monotone minimizing cones in dimension at most eight

Prove that, for `1 ≤ n ≤ 8`, a locally
perimeter-minimizing cone `C` in `E` that is not trivial and is monotone in some direction `e` is
a half-space. For `n ≤ 7` it is §2.3. For `n = 8` the cone is smooth away from its vertex, and the
route below works on the smooth part alone, with the Jacobi field of the translations in the
direction `e`:

1. `sing ∂C` is invariant under dilations and has no accumulation point (§2.4), so
   `sing ∂C ⊆ {0}`. Hence
   `M = ∂C ∖ {0}` is a smooth embedded minimal hypersurface, closed in `E ∖ {0}` and invariant
   under dilations, with smooth unit normal `ν = ν_C`, and `M ∩ S` is compact for the unit sphere
   `S`. Each connected component `Γ` of `M` is closed in `E ∖ {0}` and invariant under dilations.
   The function `h` of step 2 is defined on all of `M`, and every integral below is taken against
   a cutoff `η(‖x‖)` with `η` supported in a compact subset of `(0, ∞)`, so it is an integral of a
   smooth function over a compact part of `M` and the vertex does not enter.
2. `h = −⟪ν, e⟫ ≥ 0` on `M` (§4.1) and `Δ_M h + |A|² h = 0`
   (RiemannianGeometry/MinimalSurfaces §7.3). By the strong maximum principle (PDE §3.2, in
   graph coordinates), on each connected component of `M` either `h ≡ 0` or `h > 0`.
3. If `h > 0` on a component `Γ`: `h` is homogeneous of degree `0`, so `⟪∇_Γ h, x⟫ = 0`, and for a
   nonnegative smooth `η` with compact support in `(0, ∞)`, integrating the equation against
   `η(‖x‖)` gives `∫_Γ |A|² h η(‖x‖) = ∫_Γ ⟪∇_Γ h, x⟫ η'(‖x‖)/‖x‖ = 0`. So `A = 0` on `Γ`, and `Γ`,
   a connected totally geodesic hypersurface closed in `E ∖ {0}` and invariant under dilations, is
   `Π ∖ {0}` for a hyperplane `Π` through `0`. Any other component `Γ'` is disjoint from `Π`, so a
   linear function `ℓ` vanishing on `Π` has a strict sign on `Γ'`; `ℓ` is harmonic on the minimal
   hypersurface `Γ'`, and `⟪∇_{Γ'} ℓ, x⟫ = ℓ(x)` because `x` is tangent to the cone; integrating
   `Δ_{Γ'} ℓ = 0` against `η(‖x‖)` gives `∫_{Γ'} ℓ η'(‖x‖)/‖x‖ = 0`. By the homogeneity of `ℓ` and
   of the area element, the left side is `(∫_{Γ' ∩ S} ℓ) ∫_0^∞ η'(r) r^{n−2} dr` with `S` the unit
   sphere, and `∫_0^∞ η'(r) r^{n−2} dr = −(n − 2) ∫_0^∞ η(r) r^{n−3} dr ≠ 0` for `η ≠ 0`. So
   `∫_{Γ' ∩ S} ℓ = 0`, against the strict sign of `ℓ`. Hence `M = Π ∖ {0}` and `C` is a
   half-space.
4. If `h ≡ 0` on every component, then `⟪ν_C, e⟫ = 0` at `Hⁿ⁻¹`-almost every point of `∂*C`, so
   the distributional derivative of the indicator of `C` in the direction `e` vanishes and `C` is
   invariant under translations by `ℝe`: `C = C' × ℝe` with `C'` a cone in the seven-dimensional
   `eᗮ`, not trivial and locally perimeter minimizing (§2.1), hence a half-space by §2.3.

*Needs:* §2.1–§2.4, §4.1; GeometricMeasureTheory §5.3; RiemannianGeometry/MinimalSurfaces §7.3;
PDE §3.2.

The published proofs of the statement of §4.3 (Alberti–Ambrosio–Cabré 2001, proof of Theorem 7.1,
Step 3; Savin 2009, proof of Theorem 2.4, citing Giusti, Chapters 16 and 17) go through Miranda's
generalized solutions of the minimal surface equation instead: the monotone minimizer is the
subgraph of a function `v` with values in `EReal`, the sets `{v = ⊤}` and `{v = ⊥}` of §4.1 are
locally perimeter minimizing in `eᗮ`, hence trivial or half-spaces in dimension `n − 1 ≤ 7`; if
one of them is a half-space the minimizer contains a half-space and is one (Giusti, Theorem 17.4,
as cited by Alberti–Ambrosio–Cabré), and otherwise `v` is a classical entire solution of the
minimal surface equation on `eᗮ` (Miranda) and is affine by Bernstein's theorem in dimension
`n − 1`. Here Bernstein's theorem in dimension seven is itself derived from §4.3 (§4.4), so this
roadmap uses the route above.

**Checks.**
- A half-space monotone in the direction `e` with `⟪ν, e⟫ < 0` falls under step 3, with `h`
  constant and positive; one with `⟪ν, e⟫ = 0` under step 4.
- In `ℝ⁹` the cylinder over the Simons region is a monotone minimizing cone, not a half-space;
  step 1 fails for it, its singular set being a line. The bound `n ≤ 8` is sharp.
- In `ℝ⁸` the Simons region is a minimizing cone that is not a half-space; it is monotone in no
  direction (§4.1). The hypothesis of monotonicity is used.

### 4.3 Monotone entire minimizers in dimension at most eight

Prove `IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_monotone`: for `1 ≤ n ≤ 8`, a set that is
locally perimeter minimizing in `E`, not trivial, and monotone in some direction is a half-space.
For `n ≥ 2` a blow-down cone is a minimizing cone, not trivial (§1.5) and monotone in the same
direction (§4.1), hence a half-space by §4.2, and the rigidity statement of §1.5 applies.

*Needs:* §1.5, §4.1, §4.2.

**Checks.**
- `n = 9`: the cylinder over the Simons region, and the subgraph of the solution of Layer 5 over
  `ℝ⁸`, are monotone entire minimizers that are not half-spaces.
- `n = 8` without monotonicity: the Simons region.

### 4.4 Bernstein's theorem

Prove `exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven`: for `1 ≤ m ≤ 7`, every `C²`
solution `u` of the minimal surface equation on `G` is affine: there are `a ∈ G` and `b ∈ ℝ` with
`u x = ⟪a, x⟫ + b` for all `x` (Bernstein for `m = 2`; De Giorgi for `m = 3`; Almgren for `m = 4`;
Simons for `m ≤ 7`; Giusti, Chapter 17). Route: the subgraph is locally perimeter minimizing in
`WithLp 2 (G × ℝ)` (§3.1), of dimension `m + 1 ≤ 8`, not trivial, and monotone in the direction
`−e`; by §4.3 it is a half-space `{⟪(x, t), ν⟫ < c}`, whose bounding hyperplane is a graph over
`G`, so `ν` is not horizontal and `u` is affine.

State also the form on coordinates: for `1 ≤ m ≤ 7` and `u : EuclideanSpace ℝ (Fin m) → ℝ` of class
`C²` with `(1 + ‖∇u x‖²) Δu x − D²u x (∇u x, ∇u x) = 0` for all `x`, there are `a` and `b` with
`u x = ⟪a, x⟫ + b`.

For `m = 2` this is `exists_affine_of_minimalSurfaceEquation` of
RiemannianGeometry/MinimalSurfaces §7.6, proved there by the curvature estimate for stable
surfaces; the two proofs are independent. For `m ≥ 8` the statement is false (§5.4).

*Needs:* §3.1, §4.1, §4.3.

**Checks.**
- `m = 1`: `u'' = 0`.
- Scherk's graph and the half-catenoid solve the equation on proper subsets of `ℝ²` and are not
  affine: the theorem is about entire solutions.
- `u = x₁ x₂` is entire and harmonic, with `(1 + ‖∇u‖²) Δu − D²u(∇u, ∇u) = −2 x₁ x₂`: a statement
  for harmonic functions would be false.

## Layer 5: the Bombieri–De Giorgi–Giusti graph

In this layer `G = EuclideanSpace ℝ (Fin (4 + 4))`, a point is `z = (x, y)` with `x` the first
four coordinates and `y` the last four, as in `simonsRegion 4` of GeometricCurrents G7, which is
`{|y| < |x|}`. Put `a = ‖x‖`, `b = ‖y‖`, `r = ‖z‖` and `θ ∈ [0, π/2]` with `a = r cos θ`,
`b = r sin θ`; `T = {‖x‖ < ‖y‖}` is the region `π/4 < θ ≤ π/2`.

### 5.1 Symmetric functions

Prove:

- For `Φ` of class `C²` on the open quadrant `{a > 0, b > 0}` and `F(z) = Φ(‖x‖, ‖y‖)`,
  `Q F = (ab)⁻³ div((ab)³ ∇Φ/√(1 + |∇Φ|²))` at the points with `x ≠ 0 ≠ y`, the divergence and the
  gradient being those of the `(a, b)` plane (del Pino–Kowalczyk–Wei, (3.2) and (3.3)).
- A function `F` on an open set invariant under `O(4) × O(4)` that is `C¹`, invariant under
  `O(4) × O(4)`, and `C²` with `Q F ≥ 0` at the points with `x ≠ 0 ≠ y`, is a weak subsolution in
  the sense of §3.4 on that open set; likewise for supersolutions. The sets `{x = 0}` and
  `{y = 0}` have codimension four and carry no boundary term.
- If `F` solves the minimal surface equation on `G` or on a ball about `0`, so do
  `z ↦ F(gx, hy)` for `g, h ∈ O(4)` and `z ↦ −F(y, x)`.

*Needs:* §3.4.

**Checks.**
- `Φ = a² − b²` gives `F = ‖x‖² − ‖y‖²`, harmonic in `ℝ⁸` since `ΔF = 8 − 8`; the reduced operator
  gives `(ab)⁻³(∂_a(2a⁴b³) − ∂_b(2a³b⁴)) = 8 − 8 = 0` for the Laplacian, the case without the
  square root.
- The exponent `3` is `4 − 1`: for `ℝᵖ × ℝ^q` the weight is `a^{p−1} b^{q−1}`.

### 5.2 The homogeneous subsolution

Prove (del Pino–Kowalczyk–Wei, Lemma 3.1, (3.8)–(3.13), and Lemma 3.5):

- The equation `9ψ' + (9 + ψ²)(21 + 6 cot(2θ) ψ) = 0` has a solution on `(π/4, π/2]` with
  `ψ(π/2) = 0`, and `−2 tan 2θ ≤ ψ(θ) < −11 tan 2θ` on `(π/4, π/2)`.
- `g(θ) = exp(−∫_θ^{π/2} ψ)` extends continuously to `[π/4, π/2]` with `g(π/4) = 0`,
  `g(π/2) = 1`, `g'(π/2) = 0`, `g' > 0` on `[π/4, π/2)`, `g'' ≤ 0`, and
  `c(−cos 2θ) ≤ g(θ) ≤ −cos 2θ` for a constant `c > 0`.
- `F₀ = r³ g(θ)` on the closure of `T`, extended to `G` by `F₀(x, y) = −F₀(y, x)`, is continuous
  on `G`, vanishes exactly on the cone `{‖x‖ = ‖y‖}`, is `C¹` on `T` and `C²` on `T ∖ {x = 0}`,
  satisfies `0 ≤ F₀ ≤ (‖y‖² − ‖x‖²) ‖z‖` on `T`, and `Q F₀ ≥ 0` on `T ∖ {x = 0}`; so `F₀` is a weak
  subsolution on `T` (§5.1).

*Needs:* §5.1; Mathlib's Picard–Lindelöf theorem.

**Checks.**
- `ψ₋ = −2 tan 2θ` is the logarithmic derivative of `−cos 2θ`, for which
  `r³(−cos 2θ) = (‖y‖² − ‖x‖²) ‖z‖`; it satisfies the differential inequality
  `9ψ₋' + (9 + ψ₋²)(21 + 6 cot(2θ) ψ₋) = −36 sec² 2θ + 9(9 + 4 tan² 2θ) = 45 > 0`, so it is a
  barrier and not a solution.
- At `θ = π/2`, `cot(2θ) ψ → ψ'(π/2)/2`, and the equation gives `ψ'(π/2) = −21/4`, between the
  derivatives `−22` of `−11 tan 2θ` and `−4` of `−2 tan 2θ`, consistent with the two bounds near
  `π/2`, where all three functions vanish.

### 5.3 Existence

Prove the theorem of Bombieri, De Giorgi and Giusti (`exists_minimalSurfaceEquation_simons`;
Bombieri–De Giorgi–Giusti 1969; del Pino–Kowalczyk–Wei, §3.3, (3.44)–(3.46)): there is
a smooth `F : G → ℝ` solving the minimal surface equation on `G` such that

- `F(gx, hy) = F(x, y)` for `g, h ∈ O(4)`, and `F(y, x) = −F(x, y)`;
- `F₀ ≤ F ≤ C(‖z‖² + ‖z‖³)` on the closure of `T`, for a constant `C`.

Consequently `F` vanishes on the Simons cone `{‖x‖ = ‖y‖}`, is positive on `T` and negative on
`simonsRegion 4`, satisfies `|F(z)| ≥ c ‖z‖ |‖y‖² − ‖x‖²|`, and is not affine. Route (for steps 2
to 4, Mooney, §6.2, there with other barriers):

1. *The supersolution.* For `λ > 1` and `A, B > 0` put
   `H(s) = ∫_0^s exp(B ∫_{|w|}^∞ τ^{λ−2} (1 + τ^{3λ−3})⁻¹ dτ) dw` and
   `F̄ = H((‖y‖² − ‖x‖²)(1 + ‖z‖ (1 + A |cos 2θ|^{λ−1})))` on the closure of `T`; the exponent
   `3λ − 3` is `2αλ − 2α` with `α = 3/2`. The inner integral converges at `0` and at `∞`
   because `λ > 1`; with `I` its value at `w = 0`, `H` is increasing, `H(0) = 0` and
   `s ≤ H(s) ≤ e^{B I} s` for `s ≥ 0`. `F̄` is continuous on the closure of `T`, vanishes on the
   cone, and is `C²` on `T`. For suitable `λ`, `A`, `B`, `Q F̄ ≤ 0` on `T ∖ {x = 0}`
   (Bombieri–De Giorgi–Giusti 1969, as recalled in del Pino–Kowalczyk–Wei, (3.45) and (3.46)), so
   `F̄` is a weak supersolution on `T` (§5.1).
2. *Solutions on balls.* For `R > 0` let `F_R` be the solution of §3.4 on `B_R(0)` with boundary
   values `F₀`. By uniqueness and §5.1 it has the two symmetries, so it vanishes on the cone.
3. *Trapping.* On `T ∩ B_R(0)`, whose frontier consists of part of the cone and part of the
   sphere, `F₀ ≤ F_R ≤ F̄` on the frontier, since `F₀ ≤ (‖y‖² − ‖x‖²)‖z‖ ≤ F̄`; by comparison
   (§3.4) `F₀ ≤ F_R ≤ F̄` in `T ∩ B_R(0)`.
4. *Limit.* The `F_R` are bounded on compact sets uniformly in `R`; by §3.2 a sequence `R_j → ∞`
   gives a limit `F` with the stated properties.

*Needs:* §3.2, §3.4, §5.1, §5.2.

**Checks.**
- The bounds are consistent on the `y`-axis, `θ = π/2`: `F₀ = ‖y‖³` and
  `F̄ = H(‖y‖² + (1 + A)‖y‖³)`.
- `F` is not affine: it vanishes on the cone `{‖x‖ = ‖y‖}`, which spans `G`, and `F ≠ 0`.
- With `ℝ³ × ℝ³` in place of `ℝ⁴ × ℝ⁴` no such solution exists, by §4.4 with `m = 6`; the
  construction of `g` uses the weight `(ab)³`.

### 5.4 Asymptotics, blow-down and non-affine entire solutions

Prove:

- *Refined asymptotics* (del Pino–Kowalczyk–Wei, Theorems 3.1 and 3.2). The solution `F` of §5.3
  can be taken with, in addition, constants `σ ∈ (0, 1)`, `C ≥ 1` and `R₀ > 0` such that
  `F₀ ≤ F ≤ F₀ + C r^{−σ} min(F₀, 1)` on `T ∩ {r > R₀}`; and for every sufficiently small `σ > 0`
  there are `C` and `R₀` with `F ≤ F₀ + C r^{−σ} tanh(F₀/r)` on `T ∩ {r > R₀}`.
- *Curvature decay.* The second fundamental form `A` of the graph of `F` satisfies
  `|A|(z, F z) ≤ C/(1 + ‖z‖)` (L. Simon 1989, Theorem 4 and Remark 2, pp. 673–674, in the form
  used by del Pino–Kowalczyk–Wei, §4 and (5.32)).
- *Blow-down.* The subgraph `U_F` is locally perimeter minimizing in `WithLp 2 (G × ℝ)` and
  monotone in the direction `−e`; `U_F/R` converges in `L¹_loc` as `R → ∞` to the cylinder
  `T × ℝ` over the complement of the closure of `simonsRegion 4`; so this cylinder is the unique
  blow-down cone of `U_F`, `Θ_∞(U_F) = 15π/32`, and `U_F` is not a half-space. Route:
  `F(Rz)/R ≥ R² F₀(z) → +∞` on `T` and `F(Rz)/R → −∞` on `simonsRegion 4`.
- *Entire solutions that are not affine* (`exists_minimalSurfaceEquation_not_affine`). For every
  `m ≥ 8` there is a smooth solution of the minimal surface equation on
  `EuclideanSpace ℝ (Fin m)` that is not affine: `F` composed with the projection onto the first
  eight coordinates.

*Needs:* §1.5, §2.1, §3.1, §4.1, §5.3; GeometricCurrents G7.

**Checks.**
- A function of the first eight coordinates has the same value of
  `(1 + ‖∇u‖²) Δu − D²u(∇u, ∇u)` as its restriction, so the extension by dummy variables solves the
  equation.
- The blow-down cylinder is consistent with §4.1: it is the subgraph of the function equal to `⊤`
  on `T` and `⊥` on `simonsRegion 4`, so for it `F'_+ = T` and the complement of `F'_-` is
  `simonsRegion 4`, both minimizing cones in `ℝ⁸` that are not half-spaces.
- The density `15π/32` agrees with §1.4 and with the cylinder statement of §2.1.

## Scope and ownership

This roadmap owns: locally perimeter-minimizing sets in open subsets of a finite-dimensional real
inner product space, as sets of finite perimeter, with their calibration criterion, density
estimates, open representative, compactness, monotonicity identity, densities, tangent cones and
blow-down cones, and the rigidity of entire minimizers of density one at infinity; cones,
cylinders and spines of minimizing cones; the statements for sets of the regularity theory:
the characterization of regular points, the density gap, flatness of minimizing cones through
dimension seven and interior regularity there; Federer's dimension reduction and the bound
`n − 8` for the singular set; entire minimizers in dimension at most seven; subgraphs of solutions
of the minimal surface equation as minimizers; the interior gradient estimate of Bombieri, De
Giorgi and Miranda; entire solutions of bounded gradient or one-sided linear growth; the Dirichlet
problem for the minimal surface equation on balls with continuous data, with the comparison
principle for weak sub- and supersolutions; monotone sets, the limits of their translates, and
the flatness of monotone minimizing cones and monotone entire minimizers through dimension eight;
Bernstein's theorem for entire graphs over `ℝᵐ`, `m ≤ 7`; and the Bombieri–De Giorgi–Giusti entire
graph over `ℝ⁸` with its asymptotics and blow-down.

Owned elsewhere:

- GeometricMeasureTheory owns `BV`, perimeter, the reduced boundary, De Giorgi's structure
  theorem, Federer's theorem and the Gauss–Green formula.
- GeometricCurrents owns currents and the regularity theory itself: the correspondence between a
  set and its boundary current and the stationarity of minimizers (G6.1, G6.2), excess decay and
  graphical regularity (G6.3), smoothness of minimizing graphs (G6.4), Simons' identity and the
  flatness of minimizing hypercones through ambient dimension seven (G6.5), interior regularity
  there (G6.6), strictly minimizing cones (G6.5a), and the minimality of the Simons cones (G7).
  Layer 2 here states their consequences for sets and proves nothing of them again.
- Varifolds owns the monotonicity identity for stationary varifolds and varifold tangent cones.
- RiemannianGeometry/MinimalSurfaces owns the minimal surface equation and its interior estimates
  under a gradient bound (MS2), the Jacobi functions `⟪ν, e⟫` (7.3), Bernstein's theorem over `ℝ²`
  by the curvature estimate for stable surfaces (7.6), and the theory of smooth minimal surfaces
  in three-manifolds. This roadmap owns entire graphs over `ℝᵐ` for `m ≥ 3` and the measure-theoretic
  proof that covers `m ≤ 7`.
- PDE owns maximum principles, Harnack inequalities and Schauder estimates, and BanachAlgebras
  owns Schauder's fixed-point theorem.
- AllenCahnPhaseTransitions and FlatLevelSetsInPhaseTransitions own the semilinear equation
  `Δu = W'(u)` and the regularity of flat level sets; the second gives, by a Harnack inequality, a
  proof of the `C^{1,α}` regularity of flat minimal boundaries independent of G6.3.

Outside this roadmap: minimizers with a volume constraint or a prescribed mean curvature
(`Λ`-minimizers), boundary regularity, generalized solutions of the minimal surface equation on
domains with infinite values (quasi-solutions) beyond the sets `F'_±` of §4.1, the theorem that an
entire graph whose blow-down cone is regular away from a line is asymptotic to it at a definite
rate, and the uniqueness of the Bombieri–De Giorgi–Giusti solution.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Measure.support`, `MeasureTheory.Measure.restrict`,
  `MeasureTheory.Measure.euclideanHausdorffMeasure`, `MeasureTheory.Measure.hausdorffMeasure`,
  `NullMeasurableSet`.
- `gradient`, `Laplacian.laplacian` with the instance `InnerProductSpace.instLaplacian`
  (`Mathlib.Analysis.InnerProductSpace.Laplacian`),
  `fderiv`, `ContDiff`, `ContDiffOn`.
- `WithLp 2 (G × ℝ)` with its inner product structure; `EuclideanSpace`.
- The Picard–Lindelöf existence and uniqueness theorems for ordinary differential equations.

### From Tau Ceti

- `TauCeti.perimeter`, `TauCeti.perimeter_congr_ae`, `TauCeti.perimeter_compl`,
  `TauCeti.perimeter_mono`, `TauCeti.perimeter_le_liminf`
  (`TauCeti/Analysis/BoundedVariation/Perimeter.lean`).
- `TauCeti.perimeter_preimage` for affine and linear isometries
  (`TauCeti/Analysis/BoundedVariation/Isometry.lean`), `TauCeti.perimeter_preimage_smul`
  (`TauCeti/Analysis/BoundedVariation/Dilation.lean`), `TauCeti.perimeter_setOf_inner_lt`
  (`TauCeti/Analysis/BoundedVariation/Hyperplane.lean`).
- `TauCeti.exists_perimeter_splice_le` (`TauCeti/Analysis/BoundedVariation/Perimeter/Splice.lean`).
- `TauCeti.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow`
  (`TauCeti/Analysis/BoundedVariation/Isoperimetric/Basic.lean`), the sharp isoperimetric
  inequality.
- `TauCeti.reducedBoundary`, `TauCeti.outerNormal`, `TauCeti.variationMeasure`,
  `TauCeti.essentialBoundary`, `TauCeti.HasDensityAt`, and the declarations named in the
  `*Needs:*` paragraphs of Layer 1.

### From TauCetiRoadmap.GeometricMeasureTheory

- §2.2: graphs and their area. §4.2: compactness in `BV`. §5.1: truncation by balls. §5.2: density
  `1/2` and blow-up at reduced-boundary points. §5.3: De Giorgi's structure theorem,
  `|Dχ_F| = Hⁿ⁻¹⌊∂*F`. §5.4: Federer's theorem and the frontier bound. §6.1: the Gauss–Green formula
  on the reduced boundary. §6.2: `C¹` domains, for subgraphs.

### From TauCetiRoadmap.GeometricCurrents

- G4i, G4j, G4k: tangent cones, tangent cones at infinity and regular points of currents, with
  which §1.5 and §2.2 are compared.
- G6.1: locally mass-minimizing currents are stationary.
- G6.2: for a Lebesgue measurable set of locally finite perimeter in an open subset of a
  Euclidean space, the boundary current `∂[[F]]` is locally integral with mass measure the
  perimeter measure, and `F` is locally perimeter minimizing if and only if `∂[[F]]` is locally
  mass minimizing.
- G6.3: the acceptance theorem, graphical `C^{1,α}` regularity under small tilt excess and
  mass-ratio excess, for the boundary current of a locally perimeter-minimizing set.
- G6.4: a `C^{1,α}` minimizing graph is smooth.
- G6.5: a nonzero boundaryless locally mass-minimizing integral hypercone through ambient
  dimension seven is a hyperplane with constant multiplicity.
- G6.6: interior regularity for `2 ≤ n ≤ 7`.
- G7: `simonsRegion`, `perimeter_simonsRegion_le`.

### From TauCetiRoadmap.Varifolds

- §2.2: the varifold of a rectifiable set. §6.1: the monotonicity identity for stationary
  varifolds. §9.3: the varifold of a locally integral current and the agreement of stationarity.

### From TauCetiRoadmap.RiemannianGeometry/MinimalSurfaces

- §2.1: the minimal surface equation in its two forms. §2.2: interior estimates under a gradient
  bound. §3.5: the mean value inequality on minimal immersions. §7.3: `J⟪ν, e⟫ = 0` on a minimal
  hypersurface of a Euclidean space. §7.6: Bernstein's theorem over `ℝ²`, with which §4.4 agrees.

### From TauCetiRoadmap.PDE

- §1.7: Campanato's characterization of Hölder spaces on bounded Lipschitz domains.
- §3.2: the strong maximum principle and the comparison principle. §5.4: interior Hölder
  continuity, and the Harnack inequality for nonnegative weak solutions, of divergence-form
  equations. §5.6: Schauder estimates and the classical Dirichlet problem.
- §9.1: the global Hölder estimate on a bounded `C^{1,1}` domain for the weak Dirichlet solution
  of a uniformly elliptic divergence-form equation with bounded measurable coefficients.

### From TauCetiRoadmap.BanachAlgebras

- §8.2: `schauder_fixedPoint`, Schauder's theorem: a continuous map of a nonempty closed bounded
  convex subset of a real Banach space into itself with relatively compact range has a fixed
  point.

## References

- E. Giusti, *Minimal Surfaces and Functions of Bounded Variation*, Monographs in Mathematics 80,
  Birkhäuser, 1984. Chapters 1 and 5 (minimal sets, density estimates), Chapter 9 (minimal cones),
  Chapter 10 (first and second variation), Chapter 11 (the dimension of the singular set),
  Chapters 12 to 14 (the minimal surface equation, the gradient estimate), Chapters 16 and 17
  (generalized solutions and the Bernstein problem).
- F. Maggi, *Sets of Finite Perimeter and Geometric Variational Problems*, Cambridge Studies in
  Advanced Mathematics 135, Cambridge University Press, 2012. Part III, Chapters 21 and 28.
- M. Cozzi, A. Figalli, *Regularity theory for local and nonlocal minimal surfaces: an overview*,
  in Nonlocal and Nonlinear Diffusions and Interactions: New Methods and Directions, Lecture
  Notes in Math. 2186, Springer, 2017, 117–158. Proposition 2.4, Lemma 6.1, Corollary 6.2,
  Theorem 6.3, Theorem 6.6, Proposition 6.7, Theorem 6.8, Corollary 6.9.
- O. Savin, *Phase transitions, minimal surfaces and a conjecture of De Giorgi* (cited as
  "Savin survey"), in Current Developments in Mathematics 2009, International Press, 2010,
  59–113. §1, and Theorems 4.1, 4.2 and 5.1.
- O. Savin, *Regularity of flat level sets in phase transitions*, Ann. of Math. 169 (2009),
  41–78. Proof of Theorem 2.4.
- G. Alberti, L. Ambrosio, X. Cabré, *On a long-standing conjecture of E. De Giorgi: symmetry in
  3D for general nonlinearities and a local minimality property*, Acta Appl. Math. 65 (2001),
  9–33. Proof of Theorem 7.1, Step 3.
- M. Miranda, *Superfici minime illimitate*, Ann. Scuola Norm. Sup. Pisa Cl. Sci. (4) 4 (1977),
  313–322.
- E. De Giorgi, *Una estensione del teorema di Bernstein*, Ann. Scuola Norm. Sup. Pisa 19 (1965),
  79–85.
- J. Simons, *Minimal varieties in Riemannian manifolds*, Ann. of Math. 88 (1968), 62–105.
- E. Bombieri, E. De Giorgi, E. Giusti, *Minimal cones and the Bernstein problem*, Invent. Math. 7
  (1969), 243–268.
- E. Bombieri, E. De Giorgi, M. Miranda, *Una maggiorazione a priori relativa alle ipersuperfici
  minimali non parametriche*, Arch. Rational Mech. Anal. 32 (1969), 255–267.
- J. Moser, *On Harnack's theorem for elliptic differential equations*, Comm. Pure Appl. Math. 14
  (1961), 577–591.
- D. Gilbarg, N. S. Trudinger, *Elliptic Partial Differential Equations of Second Order*, second
  edition, Springer, 1983. §13.4 (the boundary Hölder estimate for the gradient) and Chapter 16
  (Theorems 16.5 and 16.8).
- H. Federer, *The singular sets of area minimizing rectifiable currents with codimension one and
  of area minimizing flat chains modulo two with arbitrary codimension*, Bull. Amer. Math. Soc. 76
  (1970), 767–771.
- L. Simon, *Entire solutions of the minimal surface equation*, J. Differential Geom. 30 (1989),
  643–688. Theorem 4 and Remark 2.
- M. del Pino, M. Kowalczyk, J. Wei, *On De Giorgi's conjecture in dimension N ≥ 9*, Ann. of
  Math. 174 (2011), 1485–1569; arXiv:0806.3141, to whose numbering the citations refer. §3
  (Lemmas 3.1 and 3.5, Theorems 3.1 and 3.2, (3.2), (3.3), (3.8)–(3.13), (3.39), (3.44)–(3.46)),
  §4.
- C. Mooney, *Bernstein theorems for nonlinear geometric PDEs*, arXiv:2407.11903. §5.2 (the
  reduction to cones) and §6 (the Bombieri–De Giorgi–Giusti graph by solutions on balls).
