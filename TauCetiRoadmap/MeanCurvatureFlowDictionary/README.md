# Roadmap: mean curvature flow, a dictionary

**Summary.** This roadmap defines the vocabulary in which research on mean curvature flow states its
theorems, with the elementary facts and computed examples that pin every convention. A flow moves a
submanifold of ℝ^N, or of a Riemannian manifold, with normal velocity its mean curvature vector, the
unaveraged trace of the second fundamental form; measures on ℝ^N are read in the dimension of the
moving submanifold. The deep theorems of the field (monotonicity, compactness and regularity of
Brakke flows, existence of weak flows and of flows with surgery, classification of ancient
solutions) are outside it: it is the language in which these theorems, and the results on generic
flows, flows from conical singularities and Lagrangian translators, are stated.

Four statements show what the definitions say.

1. **Entropy and area ratios.** For a Borel measure μ on ℝ^N read in dimension n, the entropy
   λ(μ) is finite if and only if the area ratios R⁻ⁿ μ(B_R(y)) are bounded over all centres y
   and radii R > 0. A bound Λ on the area ratios gives λ(μ) ≤ Λ/ω_n, with equality for an n-plane
   of multiplicity one; conversely R⁻ⁿ μ(B_R(y)) ≤ (4π)^(n/2) exp(1/4) λ(μ).
2. **Generalized cylinders.** For 1 ≤ j ≤ n and r > 0, S^j(r) × ℝⁿ⁻ʲ ⊂ ℝⁿ⁺¹ is a self-shrinker
   exactly when r² = 2j: an immersion of a nonempty n-manifold, with the induced metric, whose
   image lies in it is a self-shrinker exactly then. Its entropy equals that of the round j-sphere.
3. **Singular points of the shrinking sphere.** The round n-sphere in ℝⁿ⁺¹ that shrinks to the
   point a at time T, continued by the zero measure after T, is an integral Brakke flow. Its only
   singular point is (a, T), which is a spherical singular point, and the flow is unit-regular and
   cyclic.
4. **Noncollapsing constants.** For n ≥ 2, the closed unit ball of ℝⁿ⁺¹ is α-Andrews exactly
   when α ≤ n and β-uniformly two-convex exactly when β ≤ 2/n. The solid round cylinder B̄ⁿ × ℝ
   satisfies these exactly when α ≤ n − 1 and β ≤ 1/(n − 1).

Immersion geometry (second fundamental form, principal curvatures, induced metric) comes from Tau
Ceti and RiemannianGeometry, whose mean curvature vector is averaged: the flow uses n times it.
Varifolds supplies varifolds, their weights, convergence, dilations and first variation, with the
Euclidean case in Tau Ceti; an integral Brakke flow is a family of weights of integral varifolds.
Varifolds also supplies the area measure of an immersion, which counts sheets with multiplicity,
and the Gaussian area of a measure, which this roadmap extends to measures read in dimension 0.
RiemannianManifoldsWithConvexBoundary and Tau Ceti supply regular domains and the curvatures of
their boundaries, which the convexity conditions constrain, and GeometricMeasureTheory the sets of
finite perimeter behind cyclic flows.

- Layer 1: smooth mean curvature flow of immersions, with Lagrangian flows in ℂⁿ; parabolic
  similarities and rescaled flows; ancient, eternal and immortal flows; the Gaussian area of a
  measure and the entropy; maximal flows.
- Layer 2: the self-similar solutions (shrinkers, the shrinking sphere, generalized cylinders,
  expanders and translators), with the round models computed, and the stability operator of a
  shrinker.
- Layer 3: integral Brakke flows, their spacetime support, regular, singular and cylindrical
  points, convergence (also locally smooth convergence), tangent flows, limit flows and blowdown
  limits, and smoothly immersed Brakke flows.
- Layer 4: bounded area ratios, the Gaussian density, and the unit-regular and cyclic classes.
- Layer 5: the set-theoretic weak flows, built from classical flows and their heat boundary: weak
  set flows, the level set flow, outer and inner flows, fattening, and the arrival time.
- Layer 6: mean-convex, β-uniformly two-convex and α-Andrews domains, standard caps, strong
  δ-necks, and the flows with surgery of Haslhofer–Kleiner and of Daniels-Holgate.

## Conventions

- **Spaces and dimensions.** ℝ^N is Mathlib's `EuclideanSpace` over the reals on the index type
  Fin N. The moving submanifold has dimension n ≥ 1, the ambient space dimension N ≥ n;
  hypersurfaces have N = n + 1. A Riemannian
  ambient (Y, g) is a smooth boundaryless manifold with a smooth Riemannian metric, presented as
  in Varifolds' conventions. ℂⁿ is `EuclideanSpace` over ℂ on Fin n, read as a real inner product
  space of dimension 2n.
- **Mean curvature vector.** For an immersion F : M → (Y, g), B is its second fundamental form and
  H⃗ = tr B is the unaveraged mean curvature vector. It is n times the averaged vector of
  RiemannianGeometry R5a.2 and of `TauCeti.immersionMeanCurvatureVector` (for the metric induced
  on M and the Levi-Civita connection of Y), and it is the trace mean curvature H_V of Varifolds'
  conventions for the varifold of an embedded submanifold. Witness: on the unit sphere Sⁿ ⊂ ℝⁿ⁺¹,
  H⃗(x) = −n x; with the averaged vector the sphere of radius R would shrink as √(R² − 2t)
  instead of √(R² − 2nt).
- **Scalar mean curvature and principal curvatures.** For a hypersurface bounding a domain K
  with inward unit normal ν_in, H = ⟨H⃗, ν_in⟩ and the principal curvatures λ₁ ≤ … ≤ λₙ are the
  eigenvalues of the Weingarten map for ν_in, listed in increasing order. Equivalently
  H = −⟨H⃗, ν_out⟩, the convention of Colding–Minicozzi and of Angenent–Daskalopoulos–Sesum.
  Witness: the sphere of radius R bounding a ball has λ_i = 1/R and H = n/R. RiemannianManifoldsWithConvexBoundary
  §1.5 averages, so its mean curvature is H/n; `TauCeti.immersionPrincipalCurvatures` lists the
  same eigenvalues for the normal ν_in in decreasing order, so λ_i is its entry of index n − i
  (counting from 0). For the boundary of a Riemannian manifold with boundary, Tau Ceti's
  `TauCeti.boundaryPrincipalCurvatures` lists the principal curvatures for the inward normal
  `TauCeti.inwardUnitNormal` in decreasing order, and `TauCeti.boundaryMeanCurvature` is their
  average H/n: the unit sphere bounding the closed unit ball has all principal curvatures 1 and
  averaged mean curvature 1, so H = n (`TauCeti.boundaryPrincipalCurvatures_closedBall` and
  `TauCeti.boundaryMeanCurvature_closedBall`, for `Metric.closedBall 0 1` with the Euclidean metric).
- **Parabolic dilations.** For X₀ = (x₀, t₀) ∈ ℝ^N × ℝ and λ > 0, D_(X₀,λ)(x, t) =
  (λ(x − x₀), λ²(t − t₀)), and D_λ = D_((0,0),λ). A family (μ_t)_(t∈I) of measures read in
  dimension n is carried to (D_(X₀,λ)μ)_s = λⁿ · (x ↦ λ(x − x₀))_* μ_(t₀+s/λ²) for
  s ∈ λ²(I − t₀). Varifolds' dilation η_(x,r)(y) = r⁻¹(y − x) runs the other way: the spatial
  part of D_(X₀,λ) is η_(x₀,1/λ). Witness: D_2 carries the measure H¹⌞S¹ of the unit circle to
  H¹ of the circle of radius 2, of mass 4π; η_(0,2) halves distances.
- **Measures.** A Radon measure is a locally finite Borel measure
  (`MeasureTheory.IsFiniteMeasureOnCompacts`), as in Varifolds. Hⁿ is
  `MeasureTheory.Measure.euclideanHausdorffMeasure` in dimension n, and ω_n is the volume of the
  unit ball of ℝⁿ (ω₁ = 2, ω₂ = π).
- **Gaussian area.** F_(x₀,t₀)(μ) = (4πt₀)^(−n/2) ∫ exp(−|x−x₀|²/(4t₀)) dμ(x) for t₀ > 0, with
  n ≥ 0 the dimension in which μ is read, not the ambient dimension: Varifolds §6.3b for
  1 ≤ n ≤ N, extended in 1.5 to every n ≥ 0. Witness: an n-plane of
  multiplicity one through x₀ has F_(x₀,t₀) = 1 for every t₀. Tau Ceti's `TauCeti.heatKernel`
  normalises by the ambient dimension and is not used.
- **Spacetime.** For a set 𝒦 of spacetime and a time t, 𝒦(t) = {x : (x, t) ∈ 𝒦} is its slice.
  P_r(x, t) = B_r(x) × (t − r², t + r²) is the forwards–backwards parabolic ball and
  P⁻_r(x, t) = B_r(x) × (t − r², t] the backward one.
- **Domains.** A closed domain with smooth boundary in a Riemannian manifold is a regular domain
  {ρ ≥ 0} of RiemannianManifoldsWithConvexBoundary §3.1: ρ is smooth and 0 is a regular value of
  it (`TauCeti.IsRegularValue`); ν_in = ∇ρ/|∇ρ| on {ρ = 0}. With the metric pulled back from the
  ambient one, a regular domain is a Riemannian manifold with boundary (Tau Ceti
  `TauCeti.scalarRegularSublevelMetric`, applied to the sublevel {−ρ ≤ 0}), and its inclusion is a
  local Riemannian isometry and a topological embedding. Layer 6 reads a domain K of an open set
  U ⊆ ℝ^N in this form: a Riemannian manifold with boundary M of dimension N, with a map
  j : M → ℝ^N that is a local Riemannian isometry (`TauCeti.IsLocalRiemannianIsometry`) and a
  topological embedding, and K = j(M) closed in U; then j carries the boundary of M onto ∂K ∩ U
  and the inward normal of M to ν_in. A smooth family of domains
  K_t = {ρ(·, t) ≥ 0} moves by mean curvature flow when ∂_t ρ = |∇ρ| div(∇ρ/|∇ρ|) on
  {ρ(·, t) = 0}; there H = −div(∇ρ/|∇ρ|). Witness: ρ = R² − 2nt − |x|² gives ∂_t ρ = −2n and
  |∇ρ| div(∇ρ/|∇ρ|) = 2|x| · (−n/|x|) = −2n.
- **Closeness of domains.** A family (A_t) of closed subsets of ℝ^N is δ-close in C^k to a family
  (Z_t) on an open set D ⊆ ℝ^N over a time interval J if there are diffeomorphisms Ψ_t of ℝ^N,
  t ∈ J, with Ψ_t(Z_t) ∩ D = A_t ∩ D, such that (x, t) ↦ Ψ_t(x) − x is C^k on the closure of
  D × J in the parabolic sense (i spatial and j time derivatives with i + 2j ≤ k) and all these
  derivatives are bounded by δ there. The sources use the phrase without spelling it out; this is
  the roadmap's choice, and every statement below that uses it says so.

## Layer 1: smooth flows, rescaling and entropy

### 1.1 Mean curvature flow of immersions

Let M be a smooth n-manifold, possibly with boundary and not necessarily compact, (Y, g) a
Riemannian manifold of dimension at least n, and I ⊆ ℝ an interval with nonempty interior. A mean
curvature flow is a continuous map F : M × I → Y, smooth on M° × I°, such that for every t ∈ I° the
slice F_t = F(·, t) is an immersion of M°, and at every (p, t) ∈ M° × I° the normal part of the
velocity equals the mean curvature vector: (∂_t F)^⊥ = H⃗_(F_t). Here ⊥ is the g-orthogonal
projection onto the normal space of dF_t at p, ∂_t F(p, t) is the velocity of the curve
s ↦ F(p, s) (`TauCeti.Manifold.curveVelocity`), and H⃗_(F_t) = tr B for the metric F_t^* g
(`TauCeti.inducedRiemannianMetric`), that is, n times `TauCeti.immersionMeanCurvatureVector`. The
track of F is {(F(p, t), t) : p ∈ M, t ∈ I} ⊆ Y × ℝ. Y = ℝ^N with its flat metric is the main case.
A Lagrangian mean curvature flow is a mean curvature flow in Y = ℂⁿ with dim M = n all of whose
slices F_t, t ∈ I°, are Lagrangian immersions for `TauCeti.imInnerSymplecticForm`, in the sense of
`TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap` (Lotay–Schulze–Székelyhidi §2.2); that the
condition propagates from one slice is a theorem not stated here.

*Needs:* RiemannianGeometry R5a and R5a.2; Tau Ceti immersion geometry and Lagrangian immersions;
Mathlib manifolds.

- Composing F with a smooth family of diffeomorphisms φ_t of M adds a tangent vector to ∂_t F,
  so the result is again a mean curvature flow with the same track.
- For a hypersurface bounding a domain with inward normal ν_in the equation reads
  ⟨∂_t F, ν_in⟩ = H (Colding–Minicozzi (0.1)–(0.2), Angenent–Daskalopoulos–Sesum (1.1), with
  the outward normal and the opposite sign; CCMS2020 §2.8 with the inward normal).
- A mean curvature flow restricts to every subinterval of I with nonempty interior and to every
  open subset of M.

**Checks.**

- The map F(p, t) = √(R² − 2nt) p on Sⁿ × (−∞, R²/(2n)) is a mean curvature flow in ℝⁿ⁺¹:
  with r(t) = √(R² − 2nt), ∂_t F = −(n/r) p and H⃗ = −(n/r) p. For n = 2, R = 1 it becomes extinct
  at t = 1/4; the averaged vector would give 1/2.
- A minimal immersion (H⃗ = 0), such as an affine n-plane or the catenoid, is a static flow; the
  static unit sphere is not one (H⃗ = −n x ≠ 0 while ∂_t F = 0).
- The grim reaper, the graph y = t − log cos x over |x| < π/2, is a mean curvature flow with
  n = 1: its upward unit normal is (−sin x, cos x), so its normal speed is cos x, and its
  curvature is sec² x / sec³ x = cos x.
- On the unit n-sphere tr B = −n x, so H = n for ν_in = −x; for n = 2 this is the tr B = −2ν
  of RiemannianGeometry R5a.2.
- A smooth family of regular curves c (nonvanishing velocity) on a Riemannian surface satisfying
  Tau Ceti's curve-shortening hypothesis (`TauCeti.Manifold.curveVelocity` of t ↦ c t x equal to
  `TauCeti.Manifold.curveCurvatureVector`) is a mean curvature flow with n = 1 and zero tangential
  velocity; for n = 1 the averaged and unaveraged vectors agree. Regularity is needed: Tau Ceti's
  curvature vector is 0 where the velocity vanishes, so the constant family c t x = p satisfies
  the hypothesis although no slice is an immersion.
- ℝⁿ ⊂ ℂⁿ is special Lagrangian with constant phase, so H⃗ = 0 (CalibratedGeometry §5.3) and the
  static family is a Lagrangian mean curvature flow.

### 1.2 Parabolic similarities and rescaled flows

A parabolic similarity of ℝ^N × ℝ is P(x, t) = (a + λRx, b + λ²t) with λ > 0, R ∈ O(N) and
(a, b) ∈ ℝ^N × ℝ. It acts on a mean curvature flow F on I by
(P·F)(p, s) = a + λR F(p, (s − b)/λ²) for s ∈ b + λ²I, and on a family (μ_t)_(t∈I) of Radon
measures read in dimension n by (P·μ)_s = λⁿ · (x ↦ a + λRx)_* μ_((s−b)/λ²). The parabolic
dilation D_(X₀,λ) of the conventions is the case R = 1, a = −λx₀, b = −λ²t₀ (Lotay–Schulze–Székelyhidi
Definition 2.5; CHHW equation (7) with its footnote 3). Two rescaled flows are named. For a
flow (M_t) defined for t ∈ (−T, 0), the rescaled flow is τ ↦ exp(τ/2) M_(−exp(−τ)) for τ > −log T
(Lotay–Schulze–Székelyhidi Definition 2.6). For a flow on (0, T), the forward rescaled flow is
τ ↦ exp(−τ/2) M_(e^τ) for τ < log T (Chodosh–Daniels-Holgate–Schulze §2.7).

*Needs:* 1.1; Varifolds §3.1 and §3.2; Mathlib push-forward of measures; Tau Ceti parabolic
rescaling of metric families.

- P·F is a mean curvature flow, since H⃗_(λΣ)(λx) = λ⁻¹ H⃗_Σ(x); parabolic similarities form a
  group under composition, D_λ ∘ D_μ = D_(λμ) and D_λ ∘ D_(X₀,μ) = D_(X₀,λμ).
- The rescaled flow moves with normal velocity H⃗ + x^⊥/2, and the forward rescaled flow with
  H⃗ − x^⊥/2.
- On measures, P carries Hⁿ⌞F_t(M) (for an embedded slice) to Hⁿ⌞(P·F)_s(M).

**Checks.**

- D_2 multiplies the n-area of every slice by 2ⁿ and the length of every time interval by 4.
- The static multiplicity-one n-plane through 0 is fixed by every D_λ.
- The metric induced by s ↦ λ(F(·, t₀ + s/λ²) − x₀) is `TauCeti.Manifold.parabolicRescale` of the
  family of induced metrics, with Q = λ²: both equal λ² F_(t₀+s/λ²)^* g.
- The spatial part of D_(X₀,λ) is Varifolds' η_(x₀,1/λ), and λⁿ times the push-forward is the
  normalisation ‖V_(x,r)‖(A) = r⁻ⁿ‖V‖(x + rA) of Varifolds §3.2 with r = 1/λ.
- The shrinking sphere √(−2nt) Sⁿ, t < 0, is a fixed point of the rescaled flow: it becomes the
  static sphere of radius √(2n).

### 1.3 Ancient, eternal and immortal flows

A mean curvature flow indexed by an interval I is ancient if I is unbounded below, so that
I ⊇ (−∞, T) for some T; eternal if I = ℝ; and immortal if I is unbounded above (CHHW Definition
1.1; Angenent–Daskalopoulos–Sesum index an ancient flow by (−∞, T), in the notation
{M_t : −∞ < t < T} of their Definitions 1.2 and 1.3; the expanding flows of
Chodosh–Daniels-Holgate–Schulze §2.5). A family (μ_t)_(t∈I) of Radon measures can vanish while I
goes on, so it is classified with its extinction time T_e = sup{t ∈ I : μ_t ≠ 0} ∈ [−∞, ∞]
(sup ∅ = −∞): it is ancient if I is unbounded below, eternal if I = ℝ and T_e = ∞, and immortal
if I is unbounded above and T_e = ∞. These are CHHW's notions for Brakke flows, which they write
on (−∞, T_e] and call eternal, or immortal, when T_e = ∞ (CHHW §1.1, Corollary 4.5 and Theorem
6.5). No curvature, maximality or noncollapsing condition is part of these definitions.

*Needs:* 1.1, 1.2.

- Each class is preserved by parabolic similarities, and by restriction to an interval of the same
  kind; on families of measures, a similarity P(x, t) = (a + λRx, b + λ²t) carries T_e to
  b + λ²T_e.
- For a mean curvature flow F of a nonempty manifold M whose measures Hⁿ⌞F_t(M) are Radon (for
  instance when every slice is a proper embedding), these measures are nonzero at every t ∈ I°, so
  their T_e is sup I and they lie in the same classes as the flow.

**Checks.**

- The static plane is eternal; the shrinking sphere on (−∞, T) is ancient and not immortal;
  restricting an eternal flow to (−∞, 0) gives an ancient flow.
- The shrinking sphere restricted to (−1, T) is not ancient.
- The expanding flow √t Σ of a self-expander (2.4, below) on (0, ∞) is immortal and not ancient.
- On I = ℝ, the measures of the shrinking sphere (2.2, below) about (a, T) for t < T, continued by
  0 for t ≥ T, have T_e = T: the family is ancient and neither eternal nor immortal. The zero family
  on ℝ has T_e = −∞ and is not eternal either, while the static multiplicity-one plane on ℝ has
  T_e = ∞ and is eternal and immortal. Reading "eternal" as I = ℝ alone would make all three eternal.

### 1.4 The Colding–Minicozzi entropy

For a Borel measure μ on ℝ^N read in dimension n, the entropy `entropy` is
λ(μ) = sup over x₀ ∈ ℝ^N and t₀ > 0 of F_(x₀,t₀)(μ), a value in [0, ∞], where F is the Gaussian
area of 1.5 (Colding–Minicozzi (0.5)–(0.6); CMS2023 Definition 1.6; CCMS2020
(2.5)). For an embedded n-submanifold Σ, λ(Σ) is the entropy of its weight Hⁿ⌞Σ (Varifolds §2.3).
For an immersion f of an n-manifold without boundary into ℝ^N, λ(f) is the entropy of its area
measure A_f (Varifolds §3.2a), the area counted with multiplicity; when f is an embedding with
locally finite area, A_f = Hⁿ⌞f(M) (Varifolds §3.2a) and the two readings agree. For a family
(μ_t)_(t∈I) the entropy is the supremum over t of λ(μ_t) (CCMS2020 (2.6)), and a smooth family of
such immersions F_t is read through its family (A_(F_t)). λ(Sᵏ) denotes the entropy of a round
k-sphere in ℝᵏ⁺¹ for k ≥ 0, and λ(S⁻¹) = 2 by convention (CMS2023, before Corollary 1.23).

*Needs:* 1.5; Varifolds §2.3 and §3.2a; Mathlib suprema in ℝ≥0∞.

- λ is invariant under rigid motions and under x ↦ cx (c > 0) with the n-dimensional
  normalisation, because F_(cx₀,c²t₀)(c·μ) = F_(x₀,t₀)(μ); in particular λ(Sᵏ) does not depend on
  the radius or centre.
- λ is monotone in μ, subadditive, λ(μ + ν) ≤ λ(μ) + λ(ν), and homogeneous, λ(cμ) = cλ(μ) for
  c ≥ 0.

**Checks.**

- A multiplicity-one n-plane has F_(x₀,t₀) = exp(−d²/(4t₀)) with d the distance from x₀ to the plane,
  so λ = 1; a plane of multiplicity k has λ = k. The zero measure has λ = 0, and Lebesgue measure
  of ℝ^N read in dimension n < N has λ = ∞.
- For the two points ±1 of ℝ (n = 0), F_(x₀,t₀) = exp(−(x₀−1)²/(4t₀)) + exp(−(x₀+1)²/(4t₀)) < 2,
  and it tends to 2 as t₀ → ∞, so λ(S⁰) = 2, agreeing with the convention for S⁻¹.
- F_(0,1) of Sⁿ(√(2n)) is (4π)^(−n/2) |Sⁿ| (2n)^(n/2) exp(−n/2): for n = 1 this is
  √(2π/e) ≈ 1.520 and for n = 2 it is 4/e ≈ 1.472, so λ(S¹) ≥ √(2π/e) and λ(S²) ≥ 4/e. That
  these are the values is Stone's computation (CMS2023 Remark 1.9), not used.
- The doubly covered circle f(z) = z² on S¹ ⊂ ℂ = ℝ² has A_f = 2H¹⌞S¹ (Varifolds §3.2a, first
  Check), so λ(f) = 2λ(S¹) ≥ 2√(2π/e) ≈ 3.04, while the weight H¹⌞f(S¹) of its image, counted
  once, has entropy λ(S¹).

### 1.5 The Gaussian area of a measure

Let μ be a Borel measure on ℝ^N read in dimension k ≥ 0. For x₀ ∈ ℝ^N and t₀ > 0 its Gaussian
area `gaussianArea` is F_(x₀,t₀)(μ) = (4πt₀)^(−k/2) ∫ exp(−|x−x₀|²/(4t₀)) dμ(x), a value in
[0, ∞]; the factor uses k, not N (Colding–Minicozzi (0.5); the integrand is the backward heat
kernel of CCMS2020 (2.1)). For 1 ≤ k ≤ N this is the Gaussian area of Varifolds §6.3b, which also
reads it for varifolds, C¹ embedded submanifolds and immersions and proves its scaling law, radial
form, monotonicity and area-ratio bound, with the plane and circle Checks; all of this is cited
from there. This section extends the definition and those statements to the other dimensions:
k = 0, with factor 1, which 1.4 uses for λ(S⁰), and k > N, so that the statements of 4.1 carry no
bound on n.

*Needs:* Varifolds §6.3b; Mathlib `MeasureTheory.lintegral_eq_lintegral_meas_lt`.

- For k = 0 and for k > N: F_(x₀,t₀) is additive and monotone in μ; the scaling law
  F_(x₀,t₀)(μ) = F_(0,1)(μ_(x₀,√t₀)) holds with μ_(x,r)(A) = r⁻ᵏ μ(x + rA), the action on one
  measure of D_(X₀,1/r) of the conventions; the radial form
  F_(x₀,t₀)(μ) = (4πt₀)^(−k/2) ∫₀^∞ μ(B_ρ(x₀)) (ρ/(2t₀)) exp(−ρ²/(4t₀)) dρ holds with no finiteness
  of μ; and μ(B_ρ(x₀)) ≤ Λρᵏ for every ρ > 0 gives F_(x₀,t₀)(μ) ≤ Λ/ω_k for every t₀ > 0, with
  ω₀ = 1. The proofs are those of Varifolds §6.3b, which use k only through
  ∫₀^∞ ρᵏ (ρ/(2t₀)) exp(−ρ²/(4t₀)) dρ = (4t₀)^(k/2) Γ(k/2 + 1) and ω_k = π^(k/2)/Γ(k/2 + 1).

**Checks.**

- For k = 0 and the counting measure of m points, F_(x₀,t₀) is a sum of m Gaussian factors, each
  at most 1, so it is at most m: the area-ratio bound with Λ = m and ω₀ = 1. For one point it is
  exp(−d²/(4t₀)), d the distance to x₀, the case k = 0 of the plane Check of Varifolds §6.3b.

### 1.6 Maximal flows

Let M be an n-manifold without boundary and 0 < T ≤ ∞. A mean curvature flow
F : M × [0, T) → ℝ^N that is smooth on M × [0, T) (one-sided time derivatives at 0) and whose
slices are proper immersions is maximal if T = ∞, or if there is no mean curvature flow
F′ : M′ × [0, T′) → ℝ^N of the same kind, M′ an n-manifold without boundary, with T′ > T and
A_(F′_t) = A_(F_t) for every t ∈ [0, T); here A is the area measure of Varifolds §3.2a. T is then
the maximal time of F. Comparing area measures rather than maps makes the notion independent of
parametrisations, since A_(f∘φ) = A_f for every diffeomorphism φ (Varifolds §3.2a).
Lotay–Schulze–Székelyhidi Corollary 1.3 is stated for a smooth, properly immersed, maximal
Lagrangian mean curvature flow on [0, T) with T < ∞, and the proof of Haslhofer–Kleiner (surgery)
Proposition 3.8 starts from the smooth solution on its maximal time interval. That a closed
initial submanifold has a maximal flow, unique up to parametrisation, and that its curvature is
unbounded near a finite maximal time are theorems not stated here.

*Needs:* 1.1, 1.2; Varifolds §3.2a.

- Maximality is preserved by rigid motions, and by parabolic dilations (x, t) ↦ (λx, λ²t), which
  multiply the maximal time by λ²; the restriction of a flow on [0, T) to [0, T″), T″ < T, is not
  maximal.

**Checks.**

- The shrinking sphere F(p, t) = √(R² − 2nt) p on Sⁿ × [0, R²/(2n)) is maximal. For a flow F′ as
  above on [0, T′) with T′ > T = R²/(2n), and a compact C ⊆ M′ with nonempty interior, the area of
  F′_s on C is continuous in s and positive at s = T, where F′_T is an immersion; it is at most the
  total mass |Sⁿ|(R² − 2ns)^(n/2) of A_(F′_s) = A_(F_s), which tends to 0 as s ↑ T.
- The static plane on [0, ∞) is maximal, and its restriction to [0, 1) is not.

### Examples

- The shrinking sphere √(R² − 2nt) Sⁿ, its rescaled flow (the static sphere of radius √(2n)), and
  its entropy bound λ ≥ 4/e for n = 2; it is a maximal flow.
- The grim reaper as a smooth flow, and ℝⁿ ⊂ ℂⁿ as a static Lagrangian flow.
- The entropy of S⁰ computed from two Gaussians, and that of the doubly covered circle.

### Dependencies

- RiemannianGeometry R5a, R5a.2: second fundamental form and the averaged mean curvature.
- Tau Ceti: `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.immersionMeanCurvatureVector`,
  `TauCeti.inducedRiemannianMetric`, `TauCeti.Manifold.curveVelocity`,
  `TauCeti.Manifold.curveCurvatureVector`, `TauCeti.Manifold.parabolicRescale`,
  `TauCeti.imInnerSymplecticForm`, `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`.
- Varifolds §2.3, §3.1, §3.2, §3.2a (area measure of an immersion) and §6.3b (Gaussian area).
- CalibratedGeometry §5.3 (special Lagrangians are minimal), for a Check.
- Mathlib: `MeasureTheory.Measure.map`, `MeasureTheory.Measure.euclideanHausdorffMeasure`,
  `CovariantDerivative.leviCivitaConnection`, `MeasureTheory.lintegral_eq_lintegral_meas_lt`.

## Layer 2: self-similar solutions

### 2.1 Self-shrinkers and their entropy classes

An immersed n-submanifold Σ of ℝ^N, given by an immersion f : M → ℝ^N of an n-manifold with the
induced metric, is a self-shrinker (`IsSelfShrinker`) if H⃗ + x^⊥/2 = 0 at every point, where x^⊥
is the orthogonal projection of the position f(p) onto the normal space of f at p (CCMS2020 (2.4);
CMS2023 Definition 1.8; Colding–Minicozzi (2.1), with Lemma 2.2 for the form (0.3)). The predicate reads H⃗ with whatever metric M
carries, as Tau Ceti's mean curvature vector does; the classical notion is the case of the induced
metric, which every statement below assumes. The codimension is arbitrary, so Lagrangian
shrinkers in ℂⁿ are included. The shrinking flow of Σ centred at (a, T) ∈ ℝ^N × ℝ is
t ↦ a + √(T − t) Σ for t < T. For hypersurfaces three
classes are named (CMS2023 Definition 1.8, which asks completeness; CCMS2021 §1.3, page 4, which
asks proper embedding): 𝒮_n, the nonempty properly embedded complete smooth
shrinkers Σ ⊂ ℝⁿ⁺¹ with λ(Σ) < ∞; 𝒮*_n, the elements of 𝒮_n that are not hyperplanes; and, for Λ > 0,
𝒮_n(Λ) and 𝒮*_n(Λ), the elements with λ(Σ) < Λ. The characterisations of shrinkers as minimal
submanifolds of a conformally changed metric and as critical points of the Gaussian area
(CCMS2020 §2.7) are theorems not stated here.

*Needs:* 1.1, 1.2, 1.4.

- Σ is a self-shrinker exactly when its shrinking flow centred at (0, 0) is a mean curvature flow
  on (−∞, 0) (Colding–Minicozzi Lemma 2.2, for hypersurfaces), and exactly when it is a stationary
  point of the rescaled flow of 1.2 (Lotay–Schulze–Székelyhidi (2.1)).
- Rigid motions fixing the origin carry shrinkers to shrinkers. A translate Σ + v of a
  self-shrinker Σ is a self-shrinker exactly when v is tangent to Σ at every point, since H⃗ is
  unchanged and (x + v)^⊥ = x^⊥ + v^⊥, so that H⃗ + (x + v)^⊥/2 = v^⊥/2 along Σ + v: a hyperplane
  through 0 translated within itself, or S^j(√(2j)) × ℝⁿ⁻ʲ (a shrinker by 2.3, below) translated
  along ℝⁿ⁻ʲ, stays one, and the sphere of radius √(2n) about c ≠ 0 is not one (second Check).

**Checks.**

- A hyperplane is a self-shrinker exactly when it passes through 0: x^⊥ is the constant normal
  vector from 0 to the plane.
- The sphere of radius r about c ∈ ℝⁿ⁺¹ has H⃗ = −(n/r)ν_out and x^⊥ = (r + ⟨c, ν_out⟩)ν_out,
  so it is a self-shrinker exactly when c = 0 and r² = 2n.
- The torus S¹(√2) × S¹(√2) ⊂ ℂ² is a Lagrangian self-shrinker in codimension two: on each circle
  factor the curvature vector is −x_i/2 and x_i is normal.
- The shrinking flow of the hyperplane through 0 is static. A nonempty smooth hypersurface has
  λ ≥ 1, since F_(x₀,t₀)(Σ) → 1 as t₀ ↓ 0 at x₀ ∈ Σ; so 𝒮_n(1) is empty and the hyperplanes
  through 0 lie in 𝒮_n(Λ) exactly when Λ > 1.

### 2.2 The shrinking sphere

For a ∈ ℝⁿ⁺¹ and T ∈ ℝ, the shrinking sphere is the flow M_t = {x : |x − a| = √(2n(T − t))},
t < T, the shrinking flow of the self-shrinker Sⁿ(√(2n)) centred at (a, T) (Colding–Minicozzi §0,
the spheres of radius √(−2nt) about the origin, before (0.3)).

*Needs:* 1.1, 1.3, 2.1.

- It is an ancient mean curvature flow becoming extinct at the single point (a, T), and every
  parabolic dilation D_((a,T),λ) carries it to the shrinking sphere centred at (0, 0).

**Checks.**

- The radius r(t) = √(2n(T − t)) solves r′ = −n/r.
- For n = 1 it is the circle of radius √(2(T − t)); for n = 2 at T − t = 2 the radius is
  √8 = 2√2.

### 2.3 Generalized cylinders

For 1 ≤ j ≤ n and r > 0, write `generalizedCylinder` for S^j(r) × ℝⁿ⁻ʲ ⊂ ℝⁿ⁺¹, the points whose
first j + 1 coordinates lie on the sphere of radius r about 0. The generalized cylinder is
C_j = S^j(√(2j)) × ℝⁿ⁻ʲ, together with its images under O(n + 1); its shrinking flow is
t ↦ S^j(√(−2jt)) × ℝⁿ⁻ʲ, t < 0. The set 𝒮^gen_n of generic shrinkers is the set of all of them
(CMS2023 Definition 1.8(3)). The case j = n is the sphere of 2.2; for n ≥ 2 the case j = n − 1 is
the round neck Sⁿ⁻¹(√(2(n − 1))) × ℝ; the cases j ≤ n − 2 are higher cylinders, cylindrical
but not necks. Lee–Zhu index the same cylinders by the number k = n − j of Euclidean factors
and print the range k = 0, …, n (Lee–Zhu, before Definition 2.3); their last case is S⁰ of
radius 0, degenerate, so the matching range is 0 ≤ k ≤ n − 1. Their footnote 3, on their
notation for these cylinders after Definition 2.3, gives the reason for counting the Euclidean
factors: for the structure of the singular set, the Euclidean factors count for more. The hyperplane
is not a generalized cylinder. CCMS2021 prints the index range as j = 1, …, k on page 5; the range
is j = 1, …, n.

*Needs:* 1.4, 1.5, 2.1, 2.2; Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`.

- An immersion of a nonempty n-manifold, with the induced metric, whose image lies in
  S^j(r) × ℝⁿ⁻ʲ (r > 0) is a self-shrinker exactly when r² = 2j
  (`isSelfShrinker_iff_of_range_subset_generalizedCylinder`): on the cylinder H⃗ = −(j/r²)y and
  x^⊥ = y (first Check). In particular C_j is a self-shrinker, and only the radius √(2j) gives one.
- C_j ∈ 𝒮_n and λ(C_j) = λ(S^j): for every r > 0 the weight Hⁿ⌞(S^j(r) × ℝⁿ⁻ʲ), read in
  dimension n, has the entropy of Hʲ⌞S^j(r), S^j(r) ⊂ ℝʲ⁺¹ read in dimension j
  (`entropy_generalizedCylinder`). The Gaussian area of a product with a Euclidean factor factors,
  and the Euclidean factor contributes 1 at every centre (CMS2023 Remark 1.7).
- λ(S¹) ≥ √(2π/e) and λ(S²) ≥ 4/e: the third Check of 1.4 evaluates the Gaussian area of
  S^k(√(2k)) at x₀ = 0, t₀ = 1, and λ does not depend on the radius (1.4).

**Checks.**

- S^j(r) × ℝⁿ⁻ʲ has H⃗ = −(j/r²)y on the sphere factor (y its position) and x^⊥ = y, so it is a
  self-shrinker exactly when r² = 2j.
- For n = 2 the neck is S¹(√2) × ℝ ⊂ ℝ³, with λ(C₁) = λ(S¹) ≥ √(2π/e) ≈ 1.520, and the sphere
  has λ(C₂) = λ(S²) ≥ 4/e ≈ 1.472.
- The pairs (j, k) = (2, 0), (1, 1) for n = 2 are the sphere and the neck; (0, 2) is excluded.

### 2.4 Self-expanders and asymptotically conical hypersurfaces

An immersed n-submanifold Σ of ℝ^N is a self-expander if H⃗ = x^⊥/2 along Σ; equivalently
t ↦ √t Σ, t > 0, is a mean curvature flow (Chodosh–Daniels-Holgate–Schulze (2.2)–(2.3)). A smooth
cone in ℝⁿ⁺¹ is C = {sy : s ≥ 0, y ∈ L} for a nonempty smooth closed embedded hypersurface L of
the unit sphere Sⁿ. A properly embedded hypersurface Σ ⊂ ℝⁿ⁺¹ is smoothly asymptotic to C if
ρΣ converges to C in C^∞_loc(ℝⁿ⁺¹ ∖ {0}) as ρ ↓ 0: for every compact set K ⊂ ℝⁿ⁺¹ ∖ {0} and
every k, for all small ρ the set ρΣ ∩ K is the normal graph over C, near K, of a function whose
C^k norm tends to 0 (Chodosh–Daniels-Holgate–Schulze §2.5).

*Needs:* 1.1, 1.2, 2.1.

- Self-expanders are exactly the stationary points of the forward rescaled flow of 1.2.
- If Σ is smoothly asymptotic to C, so is cΣ for every c > 0.

**Checks.**

- A hyperplane through 0 is both a self-shrinker and a self-expander; the hyperplane {xₙ₊₁ = 1}
  is neither, and it is smoothly asymptotic to {xₙ₊₁ = 0}.
- No round sphere is a self-expander: for the sphere of radius r about c the equation reads
  −n/r = (r + ⟨c, ν_out⟩)/2 for every ν_out, which forces c = 0 and then −n/r = r/2, impossible.
- A compact hypersurface is not asymptotic to any smooth cone, since the link L is nonempty.

### 2.5 Translating solitons

For v ∈ ℝ^N ∖ {0}, an immersed n-submanifold Σ of ℝ^N is a translator with velocity v if
H⃗ = v^⊥ along Σ; equivalently t ↦ Σ + tv, t ∈ ℝ, is a mean curvature flow, which is eternal.
A Lagrangian translator is a Lagrangian immersed n-submanifold of ℂⁿ that is a translator
(Lotay–Schulze–Székelyhidi Definition 2.8).

*Needs:* 1.1, 1.3.

- cΣ is a translator with velocity c⁻¹v for c > 0, and RΣ with velocity Rv for R ∈ O(N).

**Checks.**

- The grim reaper graph y = −log cos x, |x| < π/2, is a translator with v = e₂: its curvature
  cos x equals ⟨e₂, ν⟩ for the upward normal ν = (−sin x, cos x).
- An n-plane containing the direction v is a translator; an n-plane not containing it is not,
  since H⃗ = 0 and v^⊥ ≠ 0 (Lotay–Schulze–Székelyhidi Remark 2.9).
- For n = 1 in ℝ², the translators are the planar translating curves that RiemannianGeometry
  R4.9.6 and R4.9.6b use for curve-shortening flow.

### 2.6 The stability operator of a shrinker

Let f : M → ℝⁿ⁺¹ be an immersion of an n-manifold that is a self-shrinker (2.1), M carrying the
induced metric. Its drift Laplacian ℒ and its stability operator L act on C² functions u on M by

ℒu = Δu − ½⟨f, df(∇u)⟩ and Lu = ℒu + |A|²u + ½u,

where Δ = div ∘ ∇ is the Laplace–Beltrami operator (`TauCeti.Manifold.laplaceBeltrami`), ∇u the
gradient (`TauCeti.Manifold.mgradient`), both for the induced metric, and |A|² the squared norm of
the second fundamental form (`TauCeti.immersionSecondFundamentalFormNormSq`), the sum of the
squares of the principal curvatures (Colding–Minicozzi (3.7), (4.13) and (5.1), where ⟨x, ∇u⟩
is ⟨f, df(∇u)⟩). L acts on the speeds u of normal variations uν, ν a unit normal field; its formula
does not involve ν. For a unit normal field ν write H_ν = −⟨H⃗, ν⟩, which equals ⟨f, ν⟩/2 by the
shrinker equation. That L gives the second variation of the Gaussian area F_(0,1) at a shrinker
(Colding–Minicozzi Theorem 4.14) is a theorem not stated here.

*Needs:* 2.1; 2.3 for a Check; Tau Ceti `TauCeti.Manifold.laplaceBeltrami`,
`TauCeti.Manifold.mgradient` and `TauCeti.immersionSecondFundamentalFormNormSq`.

- On an open set of M with a smooth unit normal field ν, LH_ν = H_ν and L⟨v, ν⟩ = ½⟨v, ν⟩ for every
  v ∈ ℝⁿ⁺¹ (Colding–Minicozzi Theorem 5.2).
- L is unchanged when f is replaced by R ∘ f for R ∈ O(n + 1), again a shrinker (2.1), and
  L_(f∘φ)(u ∘ φ) = (L_f u) ∘ φ for a diffeomorphism φ onto M.

**Checks.**

- On Sⁿ(√(2n)) the position is normal and |A|² = n/(2n) = 1/2, so L = Δ + 1 (the proof of
  Colding–Minicozzi Lemma 4.23). The constant H_ν = √(2n)/2, for the outward ν, satisfies
  LH_ν = H_ν; ⟨v, ν⟩ = ⟨v, x⟩/√(2n) is a first spherical harmonic, with Δ⟨v, ν⟩ = −(n/(2n))⟨v, ν⟩,
  so L⟨v, ν⟩ = ½⟨v, ν⟩.
- On a hyperplane through 0, |A| = 0 and L = Δ − ½⟨x, ∇·⟩ + ½; H_ν = 0, and the constant ⟨v, ν⟩
  satisfies L⟨v, ν⟩ = ½⟨v, ν⟩.
- On the cylinder C_j of 2.3, |A|² = j/(2j) = 1/2, so L = ℒ + 1, and the constant
  H_ν = j/√(2j) = √(j/2), for the outward ν, satisfies LH_ν = H_ν.

### Examples

- Shrinkers: hyperplanes through 0, Sⁿ(√(2n)), the generalized cylinders, and the Lagrangian torus
  S¹(√2) × S¹(√2) ⊂ ℂ².
- Expanders and translators: hyperplanes through 0, and the grim reaper.
- The stability operator on the round sphere, the hyperplane and the cylinders.

### Dependencies

- Layer 1 (1.1, 1.2, 1.4, 1.5).
- Tau Ceti `TauCeti.immersionMeanCurvatureVector` and `TauCeti.orthogonalNormalSpace` (the normal
  part x^⊥), and `TauCeti.Manifold.laplaceBeltrami`, `TauCeti.Manifold.mgradient` and
  `TauCeti.immersionSecondFundamentalFormNormSq` (2.6); Mathlib
  `CovariantDerivative.leviCivitaConnection` (the flat connection of ℝ^N) and
  `MeasureTheory.Measure.euclideanHausdorffMeasure`.
- RiemannianGeometry R4.9.6 and R4.9.6b (planar curve-shortening), for a Check.

## Layer 3: Brakke flows

### 3.1 Integral Brakke flows

Let U ⊆ ℝ^N be open, 1 ≤ n ≤ N, and I an interval with nonempty interior. An n-dimensional
integral Brakke flow in U is a family (μ_t)_(t∈I) of Radon measures on U with three properties
(CCMS2020 §2.4).

1. For almost every t ∈ I, μ_t is the weight (Varifolds §1.3; for a varifold on an open set of a
   Euclidean space, Tau Ceti `Euclidean.weight`) of an integral n-varifold V_t on U (Varifolds
   §2.2) with locally bounded first variation (Varifolds §4.3;
   `Euclidean.HasLocallyBoundedFirstVariation`) that has no singular part: the generalized
   boundary measure of V_t vanishes, σ_(V_t) = 0 (Varifolds §4.4;
   `Euclidean.generalizedBoundaryMeasure`), so that δV_t(X) = −∫ ⟨H_t, X⟩ dμ_t for every C¹ vector
   field X with compact support in U, where H_t is the generalized mean curvature of V_t (Varifolds
   §4.4; `Euclidean.generalizedMeanCurvature`); and H_t is orthogonal to the approximate tangent
   plane at μ_t-almost every point.
2. For every compact interval [t₁, t₂] ⊆ I and compact K ⊆ U, the function t ↦ ∫_K (1 + |H_t|²) dμ_t
   is measurable with finite integral over [t₁, t₂].
3. (Brakke's inequality.) For every [t₁, t₂] ⊆ I and every f ≥ 0 in C¹_c(U × [t₁, t₂]), the
   function t ↦ ∫ (−|H_t|² f + H_t · ∇f + ∂_t f)(·, t) dμ_t is integrable on [t₁, t₂], and
   ∫ f(·, t₂) dμ_(t₂) − ∫ f(·, t₁) dμ_(t₁) is at most its integral.

The measurability and integrability clauses are stated because the time integral must make sense;
the sources leave them implicit (Lahiri states them in (B4)). An integral varifold is determined
by its weight (Varifolds §2.1–§2.2), so V_t and H_t are functions of μ_t. The condition
σ_(V_t) = 0 is part of the sources' notion although CCMS2020 §2.4 does not write it out: Lahiri's
mean curvature vector (his Notation, used in his Definition 2.5) represents the whole first
variation, White (flat chains) recalls it in the proof of Lemma 4.3, and the proof of CCMS2020
Theorem G.2 verifies it. Without it a static disc with boundary would qualify (last Check). Two
other forms are recorded and not used: Ilmanen's upper-derivative form with time-independent test
functions and the right side read as −∞ where it is undefined (CHHW §2, equation (33), after
Ilmanen's memoir §6); and Lahiri's five formulations (B1)–(B5), whose equivalence is his Main
Result. Flows in ℂⁿ, read as ℝ²ⁿ, are included.

*Needs:* Varifolds §1.3, §2.1, §2.2, §4.3 and §4.4; Tau Ceti `Euclidean.weight`,
`Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`,
`Euclidean.generalizedBoundaryMeasure` and `Euclidean.generalizedMeanCurvature`; 1.1, 1.2, and
2.2 for a Check; Mathlib Radon measures and C¹ functions with compact support.

- Restriction to a subinterval and to an open subset of U, and the action of parabolic
  similarities (1.2), preserve integral Brakke flows.
- Let F : M × I → U be a mean curvature flow of an n-manifold M without boundary that is smooth on
  all of M × I (with one-sided time derivatives at an endpoint that I contains), whose slices are
  embeddings, and for which the map (p, t) ↦ (F(p, t), t) is proper from M × I to U × I. Then
  μ_t = Hⁿ⌞F_t(M) is an integral Brakke flow: each slice is closed in U and has no boundary, so its
  first variation is −∫ ⟨H⃗, X⟩ dμ_t with no singular part, and Brakke's inequality holds with
  equality (first Check), since the properness makes the pull-back to M × [t₁, t₂] of a test
  function compactly supported, and t ↦ ∫ f dμ_t is continuous up to the endpoints. Properness
  holds when M is compact and every slice lies in U; it makes every slice a proper embedding and
  the track closed in U × I. This covers open intervals and the pieces on closed intervals
  [tᵢ₋₁, tᵢ] of Layer 6.

**Checks.**

- For a smooth flow of closed embedded n-submanifolds in any codimension, Brakke's inequality
  holds with equality: d/dt ∫ f dHⁿ⌞M_t = ∫ (∂_t f + ∇f · H⃗ − |H⃗|² f) dHⁿ⌞M_t, because the normal
  velocity is H⃗ and div_M X = −⟨X, H⃗⟩ for normal X.
- The static unit circle in ℝ² is not a Brakke flow: with f = 1 near the circle the inequality
  reads 0 ≤ −2π(t₂ − t₁).
- The flow equal to Hⁿ⌞P (P an n-plane) for t < 0 and to 0 for t ≥ 0 is a Brakke flow: for
  t₁ < 0 ≤ t₂ the inequality reduces to 0 ≤ ∫_P f(·, 0) dHⁿ.
- A static plane of multiplicity two is an integral Brakke flow; multiplicity 1/2 is not integral.
- The shrinking sphere of 2.2 continued by 0 for t ≥ T is a Brakke flow: for t₁ < T ≤ t₂ both
  sides equal −∫ f(·, t₁) dμ_(t₁), since the area tends to 0; and ∫∫|H⃗|² dμ dt is finite near T
  because |H⃗|² μ_t(ℝⁿ⁺¹) = n² |Sⁿ| r(t)ⁿ⁻² with r(t)² = 2n(T − t), integrable for n ≥ 1.
- The static closed unit disc D ⊂ ℝ² × {0} ⊂ ℝ³ (n = 2), μ_t = H²⌞D for all t, is not an
  integral Brakke flow. By the divergence theorem on D, δV(X) = ∫ over ∂D of ⟨X, x⟩ dH¹, so H = 0
  and σ_V = H¹⌞∂D ≠ 0 with outward co-normal x, and property 1 fails; properties 2 and 3 hold, the
  inequality with equality since H = 0. Without the condition σ_(V_t) = 0 it would qualify, and
  D × [0, ∞) is not a weak set flow generated by D × {0} (5.2): the centred sphere of radius
  √(R² − 4t), R > 1, misses D at time 0 and meets ∂D at t = (R² − 1)/4. The static half-line in ℝ²
  (σ_V the unit mass at its endpoint) fails the same way.

### 3.2 Spacetime support

The support of a Brakke flow 𝓜 = (μ_t)_(t∈I) in U is the closure in U × I of the union over t of
supp μ_t × {t} (CMS2023 Definition 1.11 uses it), with supp μ_t the support of a measure
(`MeasureTheory.Measure.support`).

*Needs:* 3.1.

- The support of the spacetime measure μ_t ⊗ dt is contained in it, and may be smaller.

**Checks.**

- For a smooth flow of closed embedded submanifolds the support is the track.
- For the shrinking sphere continued by 0 it contains the extinction point (a, T), although
  μ_T = 0.
- The flow on [0, ∞) with μ_0 = Hⁿ⌞(P ∪ Q), for disjoint parallel planes P and Q, and μ_t = Hⁿ⌞P
  for t > 0 is a Brakke flow (the inequality from t₁ = 0 reads −∫_Q f(·, 0) ≤ 0); its support
  contains Q × {0}, which the support of μ_t ⊗ dt does not meet.

### 3.3 Regular and singular points

Let 𝓜 be an n-dimensional integral Brakke flow in U on I. A point X = (x, t) of its support with t
in the interior of I is regular if for some r > 0 with B_r(x) ⊆ U and (t − r², t + r²) ⊆ I there
are an n-manifold Σ without boundary and a smooth mean curvature flow F : Σ × (t − r², t + r²) →
B_r(x) whose slices are proper embeddings into B_r(x), with μ_s restricted to B_r(x) equal to
Hⁿ⌞F_s(Σ) for every s ∈ (t − r², t + r²). The point is singular if it lies in the support, its time
is in the interior of I, and it is not regular (CMS2023 Definitions 1.10–1.11). Points off the
support are neither. CMS2023 also calls singular the support points at the final time of a closed
interval; this roadmap does not, since no two-sided neighbourhood exists there.

*Needs:* 1.1, 3.1, 3.2.

- The set of regular points is relatively open in the support, and on it the flow is locally the
  flow of a smooth embedded submanifold of multiplicity one.

**Checks.**

- A flow as in the second API bullet of 3.1, on an open interval, has every point of its support
  regular: its support is its track, which the properness makes closed in U × I.
- The extinction point (a, T) of the shrinking sphere continued by 0 is singular: a fixed Σ would
  give nonempty slices for s > T or empty slices for s < T.
- A static plane of multiplicity two has no regular point (its density is 2 along the plane,
  that of an embedded slice is 1), so every point of its support at an interior time is singular.

### 3.4 Convergence of Brakke flows

Integral Brakke flows 𝓜_i = (μ^i_t) on U × I converge to 𝓜 = (μ_t) if μ^i_t → μ_t as Radon
measures on U (against compactly supported continuous functions) for every t ∈ I, and for almost
every t ∈ I some subsequence, depending on t, of the varifolds V^i_t converges as varifolds
(Varifolds §1.4; Tau Ceti `TauCeti.VarifoldTendsto`, convergence against compactly supported
continuous functions) to V_t (CCMS2020 §2.6). Flows 𝓜_i on U_i × I_i converge on U × I, where every
compact subset of U is eventually in U_i and every compact subinterval of I eventually in I_i, if
the same holds with test functions eventually supported in U_i and times eventually in I_i; this
is the form used for blow-ups and blowdowns. White's variant asks for the measure convergence at
almost every time only (White (flat chains) §4.2, (30)–(31)).

Locally smooth convergence. Families (A^i_t) of closed subsets of ℝ^N, each defined for t in an
interval containing every compact subinterval of J once i is large, converge locally smoothly to a
family (Z_t)_(t∈J) on an open set D ⊆ ℝ^N, J an open interval, if for every bounded open D′ with
closure in D, every compact interval J′ ⊆ J, every k and every δ > 0, (A^i_t) is δ-close in C^k
to (Z_t) on D′ over J′ (conventions) for all large i. Integral Brakke flows 𝓜_i converge locally
smoothly with multiplicity one to a family (M_t)_(t∈J) of smooth n-submanifolds properly embedded
in D if the families (spt μ^i_t) converge locally smoothly to (M_t) on D over J and, for D′ and J′
as above and all large i, μ^i_t⌞D′ = Hⁿ⌞(spt μ^i_t ∩ D′) for t ∈ J′. 3.6 reads CHHW Definition 1.16
with the first notion, for the slices of rescaled level set flows.

*Needs:* 3.1; Varifolds §1.4; Tau Ceti `TauCeti.VarifoldTendsto`.

- Limits are unique when they exist; parabolic similarities commute with limits.
- Locally smooth convergence is preserved by parabolic similarities, and passes to smaller D and J.

**Checks.**

- The static planes {x_N = 1/i} converge to the static plane {x_N = 0}, also locally smoothly with
  multiplicity one: Ψ_t is the translation by e_N/i, and Ψ_t − id is the constant e_N/i.
- The flows equal to a plane P for t < 1/i and to 0 afterwards converge to the flow equal to P for
  t ≤ 0 and to 0 for t > 0. Under White's variant the flow vanishing from t = 0 on is also a limit,
  so limits are not unique there: the two notions differ.
- The static pairs of planes {x_N = ±1/i}, each of multiplicity one, converge as Brakke flows to the
  static plane {x_N = 0} of multiplicity two, and their supports do not converge locally smoothly to
  that plane: a diffeomorphism C¹-close to the identity on a ball carries the plane, inside a
  slightly smaller ball, onto a graph over it, which meets each normal line once, while the pair
  meets it twice. The static plane of multiplicity two converges to itself, and not with
  multiplicity one, since its measure is twice Hⁿ of its support.

### 3.5 Tangent flows and blowdown limits

Let 𝓜 be an integral Brakke flow in ℝ^N on I and X₀ = (x₀, t₀) a point of its support with
t₀ > inf I. A tangent flow at X₀ is an integral Brakke flow that is the limit (3.4, on growing
domains) of D_(X₀,λ_j)𝓜 for some sequence λ_j → ∞ (Colding–Minicozzi §0, page 3; CHHW §2,
page 22; Daniels-Holgate Definition 2.7; Lee–Zhu Definition 2.3(3)), taken on ℝ when t₀ is
interior to I and on (−∞, 0] when t₀ = max I: these are the intervals that the rescaled intervals
λ_j²(I − t₀) exhaust, and fixing them makes the limit unique (3.4). A blowdown limit of an
ancient integral Brakke flow is a limit of D_(λ_j)𝓜 for some λ_j → 0, on (−∞, 0) if sup I is
finite, whether or not I contains it, and on ℝ if I = ℝ (CHHW Definition 1.3, there also
called the tangent flow at infinity). For X₀ with t₀ in the interior of I, a limit flow at X₀ is
an integral Brakke flow on ℝ^N × ℝ that is the limit (3.4, on growing domains) of D_(X_j,λ_j)𝓜
for some sequences λ_j → ∞ and X_j = (x_j, t_j) → X₀, the moving centres X_j being arbitrary
points of spacetime; the rescaled intervals λ_j²(I − t_j) exhaust ℝ. It is a special limit flow
if t_j < t₀ for every j. These are Lee–Zhu Definition 2.3(1)–(2), whose case X_j = X₀, their
2.3(3), is the tangent flow above. White's blow-up flows (White (flat chains) §4) are a recorded
variant. Existence of tangent flows and their backward self-similarity follow from Huisken's
monotonicity and Brakke compactness and are not stated here.

*Needs:* 1.2, 1.3, 3.1, 3.3, 3.4; 2.1 and 2.2 for Checks.

- For a parabolic similarity P(x, t) = (a + λRx, b + λ²t), D_(P(X₀),μ) ∘ P = R ∘ D_(X₀,λμ), so the
  tangent flows of P·𝓜 at P(X₀) are the images under R of the tangent flows of 𝓜 at X₀, and the
  same holds for limit flows and special limit flows.
- At X₀ with t₀ in the interior of I, every tangent flow is a limit flow, with X_j = X₀.

**Checks.**

- At a regular point the tangent flow is the static multiplicity-one tangent plane through 0.
  The limit flows there are the static multiplicity-one translates of that plane at distance
  d = lim λ_j dist(x_j, spt μ_(t_j)) from 0 when this limit is finite, and the zero flow when it is
  infinite.
- Every D_((a,T),λ) of the shrinking sphere continued by 0 is the shrinking sphere about (0, 0)
  continued by 0, so that flow is its tangent flow at (a, T). Along centres X_j = (a, t_j), its
  limit flows at (a, T) are the shrinking spheres about (0, τ) continued by 0, where
  τ = lim λ_j²(T − t_j) ∈ ℝ, and the zero flow when |λ_j²(T − t_j)| → ∞; for the special ones,
  τ ≥ 0.
- The shrinking flow √(−t)Σ, t < 0, of a shrinker Σ ∈ 𝒮_n (2.1), continued by 0, is fixed by
  every D_λ, so it is its own tangent flow at (0, 0) and its own blowdown limit.

### 3.6 Cylindrical singular points

Let 𝓜 be an n-dimensional integral Brakke flow in ℝⁿ⁺¹. A singular point X of 𝓜 is cylindrical
of type j, for 1 ≤ j ≤ n, if some tangent flow at X has, at every time s < 0, the measure
Hⁿ⌞(√(−s) R C_j) of the multiplicity-one shrinking flow of a rotation R C_j of the generalized
cylinder of 2.3; times s ≥ 0 are not compared, as in the blowdown comparison of CHHW Definition
1.4, which also compares only times t < 0. It is a neck for j = n − 1, the neck singularities of
Lee–Zhu Definition 2.5, and this roadmap calls it spherical for j = n.
The generic singular points of CMS2023 Definition 1.11(3) and CCMS2021 Definition 1.6 are the
cylindrical ones. A statement about a cylindrical singular point of a level set flow names the
Brakke flow it uses, whose support is the level set flow; a level set flow carries no canonical
one. CHHW Definition 1.16 is the level-set counterpart of a neck, stated without a tangent flow: the
evolution of a closed embedded hypersurface bounding a compact region has an inward (outward) neck
singularity at X if, with 𝓕 and 𝓕′ the level set flows of the region and of the closure of its
complement (5.4, below), the parabolic rescalings of 𝓕 (of 𝓕′) about X by factors tending to ∞
converge locally smoothly (3.4, for their families of slices) to the
shrinking solid cylinder B̄ⁿ(√(−2(n − 1)s)) × ℝ, s < 0, up to rotation. It carries an inside and
an outside and no Brakke flow, so its comparison with the necks defined here goes through such a
Brakke flow. That the tangent flow at a cylindrical point is unique is a theorem not used here.

*Needs:* 2.3, 3.3, 3.4, 3.5; 5.4 (below), for the comparison with CHHW Definition 1.16 only.

- The type is invariant under parabolic similarities.

**Checks.**

- The extinction point of the shrinking sphere continued by 0 is spherical.
- A regular point is not cylindrical. The extinction point of the shrinking sphere of
  multiplicity two is singular and not cylindrical: all its tangent flows have multiplicity two.
- (0, 0) is a neck point of the shrinking neck Sⁿ⁻¹(√(−2(n − 1)t)) × ℝ continued by 0, by the
  last Check of 3.5.

### 3.7 Smoothly immersed Brakke flows

Let U ⊆ ℝ^N be open and 1 ≤ n ≤ N. An n-dimensional integral Brakke flow 𝓜 = (μ_t)_(t∈I) in U is
smoothly immersed if every point X = (x, t) of its support has r > 0 with B_r(x) ⊆ U, an
n-manifold Σ without boundary and a mean curvature flow F : Σ × J → B_r(x) on
J = (t − r², t + r²) ∩ I, smooth on Σ × J (with one-sided time derivatives at an endpoint of I
that J contains), whose slices are proper immersions into B_r(x), with μ_s⌞B_r(x) = A_(F_s) for
every s ∈ J, where A_(F_s) is the area measure of Varifolds §3.2a (Lotay–Schulze–Székelyhidi
Definition A.1). The measure then counts the sheets through a point, as the source asks of the
multiplicity. For N = 2n and U ⊆ ℂⁿ, the flow is Lagrangian if the F can be chosen with
Lagrangian slices (1.1). No global parametrisation is asked for. Lotay–Schulze–Székelyhidi
Theorem 1.1 is stated for smoothly immersed ancient Lagrangian Brakke flows.

*Needs:* 1.1, 1.2, 3.1, 3.2, 3.3; 1.4 for a Check; Varifolds §3.1 and §3.2a.

- Let F : M × I → U be a mean curvature flow of an n-manifold M without boundary that is smooth on
  M × I (with one-sided time derivatives at an endpoint that I contains), whose slices are
  immersions, and for which (p, t) ↦ (F(p, t), t) is proper from M × I to U × I. Then
  μ_t = A_(F_t) is a smoothly immersed integral Brakke flow, with Brakke's inequality an equality
  (Lotay–Schulze–Székelyhidi Remark 1.2). A_(F_t) is the weight of the varifold
  V_(F_t) = (F_t)_#[M] of Varifolds §3.2a, which is integral (Varifolds §3.1); its first variation
  is X ↦ −∫_M ⟨H⃗, X ∘ F_t⟩ dvol_(F_t), with no singular part; and its generalized mean curvature at
  F_t(p) is H⃗(p) for A_(F_t)-almost every point, since two sheets that meet in a set of positive
  measure have the same tangent plane and the same second fundamental form at almost every point
  of it. When the slices are embeddings, A_(F_t) = Hⁿ⌞F_t(M) and this is the flow of the second
  API bullet of 3.1.
- Restriction to a subinterval and to an open subset of U, and parabolic similarities (1.2),
  preserve smoothly immersed Brakke flows; at every regular point (3.3) the condition holds with
  an embedded F.

**Checks.**

- Two distinct n-planes P₁, P₂ through 0 in ℝ^N, static and parametrised by P₁ ⊔ P₂, give a
  smoothly immersed Brakke flow by the first API bullet, with
  μ_t = Hⁿ⌞P₁ + Hⁿ⌞P₂ = Hⁿ⌞(P₁ ∪ P₂), as P₁ ∩ P₂ is Hⁿ-null. The points of P₁ ∩ P₂ are singular
  (3.3), since near them P₁ ∪ P₂ is not an embedded submanifold, and the entropy is 2 (1.4: at most
  1 + 1, and F_(0,t₀) = 2). The Lagrangian planes ℝ² and {(e^(iθ)x, y) : x, y ∈ ℝ} of ℂ², 0 < θ < π,
  meet along the line {0} × ℝ; such a pair is the blow-down in Lotay–Schulze–Székelyhidi Theorem
  1.1.
- The doubly covered shrinking circle F(z, t) = √(−2t) z² on S¹ × (−∞, 0), S¹ ⊂ ℂ = ℝ², is a mean
  curvature flow of immersions: the image circle of radius r = √(−2t) has H⃗ = −F/r², and
  ∂_t F = r′z² = −F/r². It gives the smoothly immersed Brakke flow μ_t = 2H¹⌞∂B_(√(−2t)), of
  entropy 2λ(S¹) (1.4), with no regular point, since μ_t is twice H¹ of its support. The
  measures H¹⌞F_t(S¹) of the images, counted once, form the shrinking circle of multiplicity one,
  a different Brakke flow.

### Examples

- The shrinking sphere continued by 0: a Brakke flow whose only singular point is spherical.
- The plane vanishing at time 0, and a static plane of multiplicity two.
- The shrinking neck in ℝ³ with its neck point at the origin.
- Two static planes meeting in a line, and the doubly covered shrinking circle, as smoothly
  immersed Brakke flows.

### Dependencies

- Layers 1 and 2.
- 5.4 (below), for the comparison with CHHW Definition 1.16 in 3.6 only.
- Varifolds §1.3, §1.4, §2.1, §2.2, §4.3 and §4.4: weights, varifold convergence, integral
  varifolds, locally bounded first variation, generalized boundary measure and generalized mean
  curvature; §3.1 and §3.2a (push-forward, and the area measure and varifold of an immersion) for
  3.7.
- Tau Ceti, for varifolds on open sets of a Euclidean space: `Euclidean.weight`,
  `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`,
  `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature`,
  `TauCeti.VarifoldTendsto`.
- Mathlib: `MeasureTheory.Measure.support`, `MeasureTheory.IsFiniteMeasureOnCompacts`.

## Layer 4: Gaussian density and regularity classes

### 4.1 Bounded area ratios

A family (μ_t)_(t∈I) of Radon measures on ℝ^N, read in dimension n, has bounded area ratios if the
supremum of R⁻ⁿ μ_t(B_R(y)) over t ∈ I, y ∈ ℝ^N and R > 0 is finite (Lotay–Schulze–Székelyhidi
§2.2; CMS2023 after Definition 1.6; CHHW footnote 13). A single measure is the case of a
constant family. A smooth family of immersions F_t of an n-manifold without boundary has bounded
area ratios if its family of area measures (A_(F_t)) of Varifolds §3.2a has, the area being
counted with multiplicity; for the smoothly immersed Brakke flows of 3.7 these are their measures.

*Needs:* 1.4, 1.5; Varifolds §3.2a and §6.3b.

- A Borel measure μ on ℝ^N, read in dimension n, has finite entropy exactly when it has bounded
  area ratios (`entropy_lt_top_iff`). If R⁻ⁿ μ(B_R(y)) ≤ Λ for all y and all R > 0, the
  area-ratio bound of Varifolds §6.3b, with 1.5 for n = 0 and n > N, gives λ(μ) ≤ Λ/ω_n
  (`entropy_le_div_of_measure_ball_le`). Conversely
  F_(y,R²)(μ) ≥ (4πR²)^(−n/2) exp(−1/4) μ(B_R(y)), so R⁻ⁿ μ(B_R(y)) ≤ (4π)^(n/2) exp(1/4) λ(μ)
  (`measure_ball_le_mul_entropy`). The same holds for families with λ of a family.
- A nonempty n-plane of ℝ^N with multiplicity one has entropy 1 (`entropy_affineSubspace`): its
  Gaussian area at (x₀, t₀) is exp(−d²/(4t₀)) (Varifolds §6.3b, first Check; for n = 0 the Check
  of 1.5), and it is the equality case
  Λ = ω_n of the first bound.

**Checks.**

- A plane of multiplicity k has area ratios at most kω_n, attained at centres on the plane, and
  the bound kω_n/ω_n = k is its entropy.
- The boundary of a convex body has area at most |Sⁿ|Rⁿ inside B_R(y), so the shrinking sphere has
  bounded area ratios with bound |Sⁿ|; the bound Λ/ω_n then gives λ(Sⁿ) ≤ |Sⁿ|/ω_n, which for
  n = 1 is 2π/2 = π ≥ √(2π/e).
- Lebesgue measure on ℝ^N read in dimension n < N has unbounded area ratios and infinite entropy.

### 4.2 Gaussian density ratios and the Gaussian density

Let 𝓜 = (μ_t)_(t∈I) be an integral Brakke flow in ℝ^N. For X = (x, t) ∈ ℝ^N × ℝ and r > 0 with
t − r² ∈ I, the Gaussian density ratio is Θ(𝓜, X, r) = F_(x,r²)(μ_(t−r²)) ∈ [0, ∞] (CCMS2020
(2.1)–(2.2); Chodosh–Daniels-Holgate–Schulze §2.4; CHHW (34)–(36)). The Gaussian density
Θ(𝓜, X) is the limit superior of Θ(𝓜, X, r) as r ↓ 0, for X with t − r² ∈ I for all small r > 0.
For an ancient flow, the density at −∞ is the limit superior of Θ(𝓜, X, r) as r → ∞. Bounded
area ratios are not part of the definition: they make the values finite, and with them Huisken's
monotonicity formula, a theorem not stated here, makes both limits superior into limits.

*Needs:* 1.2, 1.4, 1.5, 3.1, 3.2, 4.1; Varifolds §6.3b.

- Θ(P·𝓜, P(X), λr) = Θ(𝓜, X, r) for a parabolic similarity P of factor λ, and Θ(𝓜, X, r) ≤ λ(𝓜).
- For a flow with area ratios bounded by Λ, Θ(𝓜, X) = 0 at every X = (x, t) off the support with
  t ∈ I and t > inf I, the times at which the density is defined. The support is closed in
  ℝ^N × I, so some ball B_ε(x) carries no mass of μ_s for s ∈ (t − ε², t] ∩ I, and for r < ε the
  radial form of Varifolds §6.3b gives
  Θ(𝓜, X, r) ≤ Λ π^(−n/2) ∫ over (ε²/(4r²), ∞) of u^(n/2) e^(−u) du, which tends to 0 as r ↓ 0.
  The condition t ∈ I cannot be dropped (second Check).

**Checks.**

- On the static plane of multiplicity k, Θ(X, r) = k exp(−d²/(4r²)) with d the distance from x to
  the plane, so Θ = k on the plane and 0 off it.
- For the shrinking circle ∂B_(√(−2t)) ⊂ ℝ² at X = (0, 0): at time −r² the radius is √2 r, and
  Θ(X, r) = (4πr²)^(−1/2) · 2π√2 r · exp(−1/2) = √(2π/e) for every r. On I = (−∞, 0) the point
  (0, 0) is off the support, since 0 ∉ I, and its density is √(2π/e) ≠ 0.
- For the plane P vanishing at time 0 (3.1), Θ((x, 0)) = 1 for x ∈ P, and Θ((x, t)) = 0 for t > 0.

### 4.3 Unit-regular Brakke flows

An integral Brakke flow is unit-regular if every point of its support whose time is in the
interior of I and whose Gaussian density is 1 is a regular point (3.3) (CCMS2020 §2.6;
Chodosh–Daniels-Holgate–Schulze §2.4; CHHW §2, page 22). The form "every backwardly regular
point is regular" (CHHW §1.1, after White's local regularity theorem and Schulze–White) is
recorded; its equivalence with this one is a theorem.

*Needs:* 3.3, 4.2.

- Unit-regularity is preserved by parabolic similarities and by restriction to open subintervals:
  Θ(𝓜, (x, t)) only uses μ_(t−r²) for small r. (The density of 4.2 is defined for flows in ℝ^N,
  so restriction to an open subset is not a statement here.)

**Checks.**

- A smooth multiplicity-one flow on an open interval is unit-regular: every point of its support
  is regular.
- The plane vanishing at time 0 is not unit-regular: (x, 0), x ∈ P, has density 1 and no
  two-sided neighbourhood on which the flow is smooth.
- A static plane of multiplicity two is unit-regular vacuously: its density is 2 on the support.
- The shrinking sphere continued by 0 is unit-regular. Its points before T are regular, and at
  (a, T) every density ratio equals v_n = F_(0,1)(Sⁿ(√(2n))) = 2√π (n/(2e))^(n/2) / Γ((n+1)/2).
  Wendel's inequality Γ(x + 1/2) ≤ √x Γ(x) and Stirling's bound
  Γ(x + 1) ≤ √(2πx) (x/e)^x exp(1/(12x)), at x = n/2, give v_n ≥ √2 exp(−1/(6n)) > 1.

### 4.4 Cyclic (mod 2) Brakke flows

Let 𝓜 be an n-dimensional integral Brakke flow in an open set U ⊆ ℝⁿ⁺¹, with
V_t = v(Γ_t, θ_t) as in Varifolds §2.2. 𝓜 is cyclic if for almost every t, every x ∈ U has an
open ball B ⊆ U about x and a set E of locally finite perimeter in B (`TauCeti.perimeter`) whose
reduced boundary (`TauCeti.reducedBoundary`) agrees with {θ_t odd} ∩ B up to an Hⁿ-null set. The
condition does not depend on the choice of (Γ_t, θ_t). White's form, that the mod-2 flat chain
[V_t] has no boundary (White (flat chains) §4.1, used in CCMS2020 §2.6), is recorded. In the terms
of GeometricCurrents G4e and G4f, [V_t] is the class modulo 2 of an integer-rectifiable current R_t
in U with carrier {θ_t odd} and multiplicity one, which depends only on that set up to Hⁿ-null
sets and not on the orientation (G4f), and White's form asks F_K^(2,loc)(∂R_t) = 0 for every
compact K ⊆ U (G4e). In codimension one the two forms are equivalent by a theorem not stated here.

*Needs:* 3.1; Varifolds §2.2; GeometricMeasureTheory conventions on perimeter and reduced boundary,
and §5.3.

- Cyclicity is local in space and is preserved by parabolic similarities.

**Checks.**

- A smooth flow of closed embedded hypersurfaces is cyclic: each slice is the reduced boundary of
  the region it bounds.
- A static plane of multiplicity two is cyclic: its odd set is empty, the reduced boundary of ∅.
- The static triple junction in ℝ² (three half-lines at angles 2π/3) is a Brakke flow, since its
  first variation vanishes, and is not cyclic: near the junction a set E with reduced boundary the
  three half-lines would be, up to null sets, a union of the three sectors that changes membership
  across each half-line, and three changes around a point are impossible (White (flat chains) §4.5 treats an
  odd number of half-planes along an edge).
- The shrinking sphere continued by 0 is cyclic: each slice bounds a ball, and ∅ = ∂*∅ after T.

### Examples

- The shrinking sphere continued by 0: bounded area ratios, density v_n > 1 at the extinction
  point, unit-regular and cyclic.
- The plane vanishing at time 0 (not unit-regular) and the static triple junction (not cyclic).

### Dependencies

- Layers 1 and 3.
- Varifolds §2.2, and §3.2a and §6.3b for 4.1.
- GeometricMeasureTheory: conventions (`TauCeti.perimeter`, `TauCeti.reducedBoundary`) and §5.3.
- GeometricCurrents G4e and G4f, for the statement of White's form in 4.4.

## Layer 5: set-theoretic weak flows

Throughout this layer (Y, g) is a Riemannian manifold of dimension n + 1 without boundary;
ℝⁿ⁺¹ is the case treated by the sources cited in this layer, and every Check is in ℝⁿ⁺¹.

### 5.1 Classical flows and their heat boundary

Let M be a compact n-manifold, possibly with boundary, and a < b. A classical flow is a continuous
map f : M × [a, b] → Y that is smooth on M° × (a, b], injective on each slice M × {t}, and whose
restriction to M° × [a, b] is a mean curvature flow (1.1) (CCMS2020 §2.2;
Chodosh–Daniels-Holgate–Schulze §2.1). Its track is the compact set
{(f(p, t), t) : p ∈ M, t ∈ [a, b]} ⊆ Y × ℝ, and its heat boundary is the union of the initial slice
f(M, a) × {a} with the track of the boundary, {(f(p, t), t) : p ∈ ∂M, t ∈ [a, b]}. The heat
boundary is not the parabolic boundary of a spacetime cylinder, though the two agree for a static
flat disc. That two classical flows that meet first meet at a point of a heat boundary (White's
comparison principle, cited in CCMS2020 §2.2) is a theorem not stated here.

*Needs:* 1.1; 2.2 for a Check.

- The restriction of a classical flow to [a, b′], a < b′ ≤ b, is a classical flow whose heat
  boundary is contained in that of the original.
- Rigid motions and parabolic similarities of ℝⁿ⁺¹ carry classical flows to classical flows and
  heat boundaries to heat boundaries.

**Checks.**

- For closed M (∂M = ∅) the heat boundary is the initial slice.
- A static flat closed n-disc D in a hyperplane is a classical flow with heat boundary
  D × {a} ∪ ∂D × [a, b].
- The shrinking sphere of 2.2 on [a, b] with b < T is a classical flow; on [a, T] it is not,
  since the slice at T is a point.

### 5.2 Weak set flows

Let Γ ⊆ Y × [0, ∞) be closed. A closed set 𝒦 ⊆ Y × [0, ∞) is a weak set flow generated by Γ if
𝒦(0) = Γ(0), and every classical flow whose track is disjoint from Γ and whose heat boundary is
disjoint from 𝒦 has its track disjoint from 𝒦 (CCMS2020 §2.3; Chodosh–Daniels-Holgate–Schulze
§2.1). For closed sets Γ, 𝒦 ⊆ Y × ℝ the same condition without the first clause defines a weak set
flow generated by Γ on the time domain ℝ (CCMS2020 §2.3, after the definition); with Γ = ∅ it asks
only that every classical flow whose heat boundary misses 𝒦 has its track disjoint from 𝒦, and 𝒦 is
then a weak set flow on ℝ with no generating set. A closed set Γ₀ ⊆ Y generates through
Γ = Γ₀ × {0}. Two other forms are recorded: Hershkovits–White's barrier form (Hershkovits–White (avoidance)
Definitions 1–2, with a starting time) and Ilmanen's set-theoretic subsolutions (Ilmanen's lectures,
Lecture 2, printed page 17); Hershkovits–White (avoidance) Theorem 17 relates them, and their
agreement with the heat-boundary form is a theorem not stated here. Daniels-Holgate Definition 2.14
is Ilmanen's form.

*Needs:* 1.2, 5.1.

- Γ(0) × {0} is a weak set flow generated by Γ, so weak set flows exist.
- If 𝒦 is a weak set flow generated by Γ and a ≥ 0, then 𝒦 ∩ (Y × [0, a]) is one: a classical flow
  that meets it can be restricted to times at most a, where its heat boundary only shrinks
  (Hershkovits–White (avoidance) §2, page 3, for the barrier form).
- In ℝⁿ⁺¹, a rigid motion or a parabolic dilation (x, t) ↦ (λx, λ²t) carries weak set flows
  generated by Γ to weak set flows generated by the image of Γ.

**Checks.**

- The static unit sphere Sⁿ × [0, ∞) is not a weak set flow generated by Sⁿ: the centred sphere
  of radius √(1.21 − 2nt) has heat boundary the sphere of radius 1.1 at time 0, misses Sⁿ × {0},
  and meets Sⁿ at t = 0.21/(2n).
- That the track of a smooth flow of closed hypersurfaces is a weak set flow is the comparison
  principle, and is not a Check.

### 5.3 The level set flow

The level set flow generated by a closed Γ ⊆ Y × [0, ∞) is the closure of the union of all weak
set flows generated by Γ (Ilmanen's lectures, Lecture 2, printed page 17; the proof of
Hershkovits–White (avoidance) Theorem 19). For a closed Γ₀ ⊆ Y, F_t(Γ₀) is the slice at time t of the
level set flow generated by Γ₀ × {0} (Hershkovits–White (avoidance) Definition 20). CCMS2020 §2.3
constructs it instead by removing, step by step, the regions swept out by classical flows; that
the two constructions agree, that the result is a weak set flow containing every other, the
semigroup law (Hershkovits–White (avoidance) Proposition 21), and agreement with the zero set of the
viscosity solution of u_t = |∇u| div(∇u/|∇u|) for compact Γ₀ (Hershkovits–White (avoidance) Theorem 22)
are theorems not stated here.

*Needs:* 5.2.

- The level set flow contains every weak set flow generated by Γ, and F_0(Γ₀) ⊇ Γ₀.
- If every point of a neighbourhood of (q, t), t > 0, lies on the track of a classical flow of a
  closed manifold whose initial slice is at time 0 and misses Γ₀, then q ∉ F_t(Γ₀).
- In ℝⁿ⁺¹, F_(λ²t)(λΓ₀) = λF_t(Γ₀) for λ > 0, and the same holds for rigid motions.

**Checks.**

- For a point p, F_0 = {p} and F_t = ∅ for t > 0: through (q, t), t > 0, passes the sphere
  centred at c with radius √(s² + 2nt − 2nτ) at time τ, where |q − c| = s > 0 is chosen with
  |p − c| ≠ √(s² + 2nt), and the same choice of c serves every point near (q, t).
- For the round sphere Sⁿ(R) and T = R²/(2n): F_t ⊆ Sⁿ(√(R² − 2nt)) for t < T, F_T ⊆ {0}, and
  F_t = ∅ for t > T. A point q at time t is reached by the centred sphere of initial radius
  √(|q|² + 2nt), which differs from R unless |q|² = R² − 2nt; the centre itself is reached, for
  t ≠ T, by spheres about a centre c with |c| small. The reverse inclusions need the comparison
  principle.
- For a hyperplane P, F_t(P) ⊆ P for all t. A point q at distance d > 0 from P at time t is
  reached by the sphere about q + sν, ν the unit normal pointing from P towards q, of initial
  radius √(s² + 2nt); it misses P when s² + 2nt < (s + d)², that is for s large.

### 5.4 Outer and inner flows

Let F ⊆ ℝⁿ⁺¹ be closed and equal to the closure of its interior, let F′ be the closure of its
complement, and M = ∂F. Let 𝓕 and 𝓕′ be the level set flows generated by F × {0} and F′ × {0}.
The outer flow is M(t) = {x : (x, t) ∈ ∂𝓕} and the inner flow is M′(t) = {x : (x, t) ∈ ∂𝓕′},
where the boundaries are taken in spacetime, relative to ℝⁿ⁺¹ × [0, ∞)
(Hershkovits–White (non-fattening) §2, display (2); Chodosh–Daniels-Holgate–Schulze §2.3). Hershkovits–White
write the complement where its closure is meant, since level set flows start from closed sets.
Ilmanen's outermost flows, the boundaries of {u > 0} and {u < 0} for the level set function u
(Ilmanen's lectures, printed page 18), are recorded. M(t), M′(t) ⊆ F_t(M) and the relations between
M(t) and the boundary of the slice (Hershkovits–White (non-fattening) Proposition A3, Theorems B5 and C10) are
theorems not stated here.

*Needs:* 5.3.

- The boundary of the slice 𝓕(t) in ℝⁿ⁺¹ is contained in M(t), because 𝓕 is closed in
  spacetime (Hershkovits–White (non-fattening) §2, after display (2)).

**Checks.**

- Since F is the closure of its interior, F″ = F, so exchanging F and F′ exchanges the outer and
  inner flows.
- For the closed unit ball and r(t) = √(1 − 2nt): M(t) ⊆ B̄ᵣ₍ₜ₎ and M′(t) ∩ Bᵣ₍ₜ₎ = ∅ for
  t < 1/(2n), and M(t) = ∅ for t > 1/(2n), by the explicit spheres of 5.3. Equality with the
  shrinking sphere needs the comparison principle.
- For the half-space {xₙ₊₁ ≤ 0}: M(t) ⊆ {xₙ₊₁ ≤ 0} and M′(t) ⊆ {xₙ₊₁ ≥ 0} for all t.

### 5.5 Fattening

The level set flow of a closed Γ₀ ⊆ ℝⁿ⁺¹ fattens at time t > 0 if F_t(Γ₀) has nonempty
interior, and is non-fattening if F_t(Γ₀) has empty interior for every t ≥ 0, the time 0 included
(Chodosh–Daniels-Holgate–Schulze §2.1). It fattens instantly if it fattens at every time in some
interval (0, ε). The fattening time of a closed Γ₀ is the infimum of the times t > 0 at which
F_t(Γ₀) has nonempty interior (Hershkovits–White (non-fattening) Definition 1, stated there for a
compact smoothly embedded hypersurface). For a compact smoothly embedded hypersurface M the
discrepancy time is the infimum of the times t > 0 at which M(t), M′(t) and F_t(M) are not all
equal, with M bounding the compact region F of 5.4 (Hershkovits–White (non-fattening) Definition 2).

*Needs:* 5.3, 5.4.

- Fattening is invariant under rigid motions and dilations, with times scaled by λ².

**Checks.**

- The round sphere and a point are non-fattening: by 5.3 every F_t is contained in a sphere, a
  point or ∅. Their fattening time is +∞, the infimum of the empty set.
- A hyperplane is non-fattening, since F_t(P) ⊆ P.
- For a closed cone C with λC = C for all λ > 0, F_t(C) = √t F_1(C), so C fattens instantly
  exactly when it fattens at t = 1, and then at every t > 0.

### 5.6 The arrival time

Let K ⊆ ℝⁿ⁺¹ be closed. Its arrival time is the function u : K → [0, ∞],
u(x) = sup{t ≥ 0 : x ∈ F_t(K)}, the last time at which the level set flow of K (5.3) contains x;
the set is nonempty, since F_0(K) ⊇ K. Lee–Zhu take K a compact domain with smooth, weakly
mean-convex boundary (6.1), start the flow at time −T instead of 0, and write M_t = {u = t}
(Lee–Zhu §1 and §2.1). For such K, that F_t(K) = {u ≥ t} and F_t(∂K) = {u = t}, and that u is the
unique C^(1,1) viscosity solution of the arrival time equation −1 = |∇u| div(∇u/|∇u|) with u = 0
on ∂K (Lee–Zhu §2.1 and Theorem 2.2, after Evans–Spruck and Colding–Minicozzi), are theorems not
stated here. With ρ(x, t) = u(x) − t, the arrival time equation is the level-set equation of the
conventions: where u is C² with ∇u ≠ 0 and solves it, the level sets of u have
H = −div(∇u/|∇u|) = 1/|∇u|.

*Needs:* 5.3; 2.2 for a Check.

- If K ⊆ B̄_R(0), then u(x) ≤ (R² − |x|²)/(2n) for every x ∈ K; in particular u is finite. For
  x ≠ 0 and t > (R² − |x|²)/(2n), the centred sphere of initial radius √(|x|² + 2nt) > R misses K
  and passes through (x, t), and so do the centred spheres through the points near (x, t); for
  x = 0 the spheres about centres c with |c| small serve, as in the first Check of 5.3. The second
  API bullet of 5.3 then gives x ∉ F_t(K).
- The arrival time is invariant under rigid motions, and that of λK, λ > 0, is x ↦ λ²u(x/λ), by
  the scaling of 5.3.

**Checks.**

- For the closed ball B̄_R(0) the bound reads u(x) ≤ (R² − |x|²)/(2n), with equality by the
  comparison principle. The function (R² − |x|²)/(2n) vanishes on the sphere, is largest at the
  centre, where it is R²/(2n), the extinction time of the shrinking sphere (2.2), and solves the
  arrival time equation off 0: ∇u = −x/n, so |∇u| div(∇u/|∇u|) = (|x|/n) · (−n/|x|) = −1.
- For a point p, u(p) = 0, since F_t({p}) = ∅ for t > 0 (5.3).

### Examples

- The level set flow of a point, and the inclusion of the level set flow of a round sphere in the
  shrinking sphere.
- The static unit sphere as a closed set that is not a weak set flow.
- The outer and inner flows of a ball, bounded by explicit spheres.
- The arrival time of a ball, bounded by (R² − |x|²)/(2n).

### Dependencies

- Layer 1 (1.1, 1.2) and 2.2.

## Layer 6: noncollapsed flows and surgery

Throughout this layer N ≥ 3 is the ambient dimension, n = N − 1, and domains are closed subsets
of an open set U ⊆ ℝ^N with smooth boundary in U, read as regular domains of U, or equivalently
as a Riemannian manifold with boundary M of dimension N placed in U by a local Riemannian isometry
j that is a topological embedding (conventions). Principal curvatures λ₁ ≤ … ≤ λₙ and
H = λ₁ + … + λₙ are taken for the inward normal.

### 6.1 Mean-convex and β-uniformly two-convex domains and flows

A domain K is mean convex (`IsMeanConvex`) if H > 0 on ∂K, and weakly mean convex if H ≥ 0. It
is two-convex if λ₁ + λ₂ > 0 on ∂K, and, for β > 0, β-uniformly two-convex
(`IsUniformlyTwoConvex`) if it is mean convex and λ₁ + λ₂ ≥ βH on ∂K (Haslhofer–Kleiner (surgery),
the paragraph before Definition 1.17; Daniels-Holgate Definition 2.16, with the strict inequality).
These conditions involve only the boundary of M and its metric, so they are stated for every
Riemannian manifold with boundary M of dimension N: H is n times `TauCeti.boundaryMeanCurvature`,
and λ₁ + λ₂ is the sum of the last two entries of the decreasing list
`TauCeti.boundaryPrincipalCurvatures`. The predicates read every real β; the sources take β > 0.
A smooth mean curvature flow of domains (conventions) has one of these properties if every slice
has it, with one β for all times. Angenent–Daskalopoulos–Sesum Definition 1.3 asks the
inequality of an ancient flow only up to some time t₀, which is recorded.

*Needs:* 1.1; RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1 and §3.1; Tau Ceti
`TauCeti.boundaryMeanCurvature` and `TauCeti.boundaryPrincipalCurvatures`; RiemannianGeometry
R5a.

- A two-convex domain is mean convex: λ₂ > 0 forces λ_i > 0 for i ≥ 2, so H > λ₁ + λ₂ > 0 when
  n ≥ 3, and H = λ₁ + λ₂ when n = 2.
- The properties are invariant under rigid motions and dilations; β-uniform two-convexity is
  monotone in β.
- The closed unit ball is β-uniformly two-convex exactly when β ≤ 2/n, and the solid cylinder
  B̄ⁿ × ℝ exactly when β ≤ 1/(n − 1); with the α-Andrews constants these are the two theorems of
  6.2 (first two Checks below).

**Checks.**

- The unit ball: λ_i = 1 and H = n, so it is β-uniformly two-convex exactly when β ≤ 2/n.
- The solid cylinder B̄ⁿ × ℝ: λ₁ = 0, the other λ_i = 1 and H = n − 1, so it is β-uniformly
  two-convex exactly when β ≤ 1/(n − 1). For n ≥ 3, B̄ⁿ⁻¹ × ℝ² has λ₁ = λ₂ = 0 and H = n − 2 > 0:
  mean convex and not two-convex.
- With RiemannianManifoldsWithConvexBoundary's averaged mean curvature H/n mean convexity is
  unchanged and β becomes nβ.
- A compact domain whose boundary is strictly convex in the sense of
  RiemannianManifoldsWithConvexBoundary §2.1 has all λ_i > 0, so it is mean convex and two-convex.

### 6.2 α-Andrews domains and flows

For α > 0, a mean-convex domain K ⊆ U is α-Andrews in U (`IsAndrewsIn`) if for every p ∈ ∂K the
closed balls
B̄_int = B̄(p + (α/H(p))ν_in(p), α/H(p)) and B̄_ext = B̄(p − (α/H(p))ν_in(p), α/H(p)), tangent to ∂K at p
from inside and from outside, satisfy B̄_int ∩ U ⊆ K and B̄_ext ∩ U ⊆ U ∖ int K. In the form
(M, j) of the conventions, K = j(M), p = j(q) for a boundary point q of M, H(p) is n times
`TauCeti.boundaryMeanCurvature` at q and ν_in(p) is the image under dj of
`TauCeti.inwardUnitNormal` at q. The predicate reads every real α: for α ≤ 0 the two balls are the
point p or empty, and the condition holds for every mean-convex domain. A smooth α-Andrews
flow is a smooth mean curvature flow of mean-convex domains in U all of whose slices are
α-Andrews in U (Haslhofer–Kleiner (surgery) Definition 1.1). With U = ℝ^N this is the α-Andrews
flow of Haslhofer–Kleiner (mean convex) Definition 1.1, which has no open set U, and the
α-noncollapsing of Angenent–Daskalopoulos–Sesum Definition 1.1 and Daniels-Holgate Definition
2.15, all of which ask for balls of radius at least α/H; the two forms agree, since a larger
tangent ball contains the smaller one at the same point. Angenent–Daskalopoulos–Sesum and
Haslhofer–Kleiner (mean convex) also admit H ≡ 0, the half-space, which the mean-convexity
requirement here excludes. A hypersurface M bounding a region, mean convex in B(y, 2r), is locally
α-noncollapsed in B(y, r) if H > 1/r on M ∩ B(y, r) and for x ∈ M ∩ B(y, r) the two tangent balls of
radius α/H(x) lie in B(y, 2r) and do not meet M ∩ B(y, 2r) except at x (Daniels-Holgate Definition
3.3). Andrews' noncollapsing with interior balls only (Andrews Definition 1) is recorded.

*Needs:* 6.1; Tau Ceti `TauCeti.inwardUnitNormal` and `TauCeti.IsLocalRiemannianIsometry`;
Mathlib `Topology.IsEmbedding`.

- The condition is invariant under rigid motions and dilations, and passes to smaller α and to
  smaller open sets U.
- Noncollapsing constants of the round models. Let n ≥ 2 and let j : M → ℝⁿ⁺¹ be a local
  Riemannian isometry and a topological embedding of a Riemannian manifold with boundary M of
  dimension n + 1. If j(M) is the closed unit ball, M is α-Andrews in ℝⁿ⁺¹ exactly when α ≤ n and
  β-uniformly two-convex exactly when β ≤ 2/n
  (`isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_closedBall`). If j(M) is the
  solid cylinder B̄ⁿ × ℝ, the set of points whose first n coordinates lie in the closed unit ball,
  this holds exactly when α ≤ n − 1 and β ≤ 1/(n − 1)
  (`isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_solidCylinder`). The first two
  Checks of 6.1 and of 6.2 compute these constants; the negative values of α are covered by the
  remark above.

**Checks.**

- The ball of radius R in ℝⁿ⁺¹ is α-Andrews exactly when α ≤ n: the inner ball has radius
  αR/n, which fits in the ball exactly when αR/n ≤ R, and the outer ball touches the ball only at p.
- The solid cylinder B̄ⁿ(R) × ℝ is α-Andrews exactly when α ≤ n − 1: H = (n − 1)/R and the inner
  ball of radius αR/(n − 1) fits exactly when its radius is at most R; the outer ball keeps
  distance at least R from the axis.
- In terms of RiemannianManifoldsWithConvexBoundary's averaged mean curvature H_avg = H/n, the
  radius is α/(n H_avg).

### 6.3 Standard caps, strong δ-necks and neck replacement

Fix, for a class of flows, a factor μ ≥ 1, constants C_ℓ for ℓ ≥ 0, a function δ′ with δ′(δ)
decreasing to 0 as δ ↓ 0, and a constant Γ ≥ 10 (Haslhofer–Kleiner (surgery) Conventions 1.2 and
2.1). A standard cap is a smooth convex domain in ℝ^N that agrees outside B(0, 10) with a solid
round half-cylinder of radius 1 (Definition 2.2 there). A family {K_t ⊆ U}_(t∈I) has a strong
δ-neck with centre p and radius s at time t₀ if (t₀ − s², t₀] ⊆ I and the rescaled family
{s⁻¹(K_(t₀+s²τ) − p)}_(τ∈(−1,0]) is δ-close in C^(⌊1/δ⌋) (conventions) on B^U × (−1, 0] to the
shrinking solid cylinder D̄ᴺ⁻¹(√(1 − 2(N − 2)τ)) × ℝ, up to a rotation about 0,
where B^U = s⁻¹((B(p, s/δ) ∩ U) − p) (Definition 2.3 there). A strong δ-neck has curvature H_neck if
s = (N − 2)/H_neck, the radius at which the model cylinder has mean curvature H_neck. This is the
roadmap's reading: Haslhofer–Kleiner use the phrase in Definition 1.17 without defining it, and the
proof of their Theorem 1.21 finds the necks through boundary points where H = H_neck, which gives
s = (N − 2)/H_neck up to a factor 1 + O(δ).

For δ ≤ 1/(10Γ), the final slice K⁻ ⊆ U of a strong δ-neck with centre p and radius s is replaced
by a pair of standard caps when it is replaced by a domain K♯ ⊆ K⁻ such that (Definition 2.4
there):

1. K♯ and K⁻ agree outside B = B(p, 5Γs);
2. on ∂K♯ ∩ B the second fundamental form satisfies |∇^ℓ A| ≤ C_ℓ s^(−1−ℓ) for every ℓ;
3. if B ⊆ U, every p♯ ∈ ∂K♯ ∩ B with λ₁(p♯) < 0 has a point p⁻ ∈ ∂K⁻ ∩ B with
   (λ₁/H)(p⁻) ≤ (λ₁/H)(p♯);
4. if B(p, 10Γs) ⊆ U, then s⁻¹(K♯ − p) is δ′(δ)-close in C^(⌊1/δ′(δ)⌋) on B(0, 10Γ) to the union of
   two disjoint standard caps placed along the axis of the neck, facing each other at distance Γ
   from 0.

The C^k norm in item 4 and the placement of the caps are the roadmap's reading of "δ′(δ)-close to
a pair of disjoint standard caps at distance Γ from the origin". For a hypersurface that is mean
convex in an open set W, its local interior is the side into which H⃗ points; Daniels-Holgate
Definitions 2.17–2.19 and 3.1 perform the same replacement on local interiors, and his Remark
3.2 notes that K♯ ⊆ K⁻ then holds for local interiors only. Daniels-Holgate takes s = 1/H_neck
(§6, page 33), which agrees with s = (N − 2)/H_neck for N = 3 only; neck radii enter only through
the comparability of 6.4, so the choice changes no statement there.

*Needs:* 1.2, 6.1, 6.2.

- Strong δ-necks are invariant under parabolic similarities, with s multiplied by the factor, and a
  strong δ-neck is a strong δ̂-neck for every δ̂ ≥ δ.

**Checks.**

- The shrinking solid cylinder D̄ᴺ⁻¹(√(1 − 2(N − 2)t)) × ℝ has a strong δ-neck of radius 1 at
  every point of its axis at time 0, for every δ (take Ψ_t the identity).
- The capped cylinder D̄ᴺ⁻¹ × [0, ∞) ∪ B̄(0, 1) is convex and agrees with the half-cylinder
  outside B(0, 10), but its boundary is only C^(1,1): the curvature in the axis direction jumps from
  1 to 0 along the junction. So it is not a standard cap; standard caps are smoothings of it.
- On the solid cylinder K⁻ = D̄ᴺ⁻¹ × ℝ, with U = ℝ^N, s = 1 and p on the axis, the choice
  K♯ = K⁻ satisfies items 1 and 3 (λ₁ = 0, so item 3 is vacuous) and fails item 4 when δ′(δ) < 1:
  K⁻ ∩ B(p, 10Γ) is convex, hence connected, while a set δ′(δ)-close on B(0, 10Γ) to two disjoint
  standard caps meets that ball in two disjoint nonempty relatively closed pieces, the images of
  the two caps. So every replacement K♯ meets B(p, 10Γ) in a disconnected set.

### 6.4 (α, δ)-flows and (α, δ, H)-flows

For **α** = (α, β, γ) ∈ (0, N − 2) × (0, 1/(N − 2)) × (0, ∞), an **α**-controlled initial condition
is a smooth compact domain in ℝ^N that is α-Andrews, has λ₁ + λ₂ ≥ βH, and has H ≤ γ
(Haslhofer–Kleiner (surgery) Definition 1.15). An (α, δ)-flow in U is a finite sequence of smooth
α-Andrews flows Kⁱ = (Kⁱ_t ⊆ U), t ∈ [tᵢ₋₁, tᵢ], i = 1, …, k, with t₀ < t₁ < … < tₖ, such that for each
i = 1, …, k − 1 (Definition 1.3 there):

1. the final slices of some collection of strong δ-necks, whose final slices are disjoint in U,
   are replaced by pairs of standard caps (6.3), turning K⁻(tᵢ) = Kⁱ_(tᵢ) into K♯(tᵢ);
2. K⁺(tᵢ) = Kⁱ⁺¹_(tᵢ) is obtained from K♯(tᵢ) by discarding some connected components, possibly
   all;
3. all these necks have radius in [μ^(−1/2)s♯, μ^(1/2)s♯] for one s♯ > 0.

The strong necks of item 1 are necks of the family t ↦ K_t that takes the value K⁻(tᵢ) at each
tᵢ. For H = (H_th, H_neck, H_trig) with 1 < H_th < H_neck < H_trig, an (α, δ, H)-flow is an
(α, δ)-flow {K_t ⊂ ℝ^N} starting at time 0 from an **α**-controlled initial condition, with
λ₁ + λ₂ ≥ βH throughout, such that (Definition 1.17 there):

1. H ≤ H_trig everywhere, and surgery or discarding happens exactly at the times when H = H_trig
   somewhere;
2. the necks are a minimal collection of strong δ-necks of curvature H_neck separating
   {H = H_trig} from {H ≤ H_th} in K⁻_t;
3. K⁺_t is obtained from K♯_t by discarding exactly the connected components on which H > H_th
   everywhere;
4. if a neck of item 2 is also a strong δ̂-neck for some δ̂ < δ, item 4 of the replacement holds
   with δ̂ in place of δ.

That the discarded components are diffeomorphic to D̄^N or to D̄ᴺ⁻¹ × S¹ is a theorem
(Haslhofer–Kleiner (surgery) Corollary 1.25) and is no part of the definition.

*Needs:* 6.1, 6.2, 6.3.

- K⁺(tᵢ) ⊆ K♯(tᵢ) ⊆ K⁻(tᵢ) at every surgery time (Haslhofer–Kleiner (surgery) Remark 1.4); the
  restriction of an (α, δ)-flow to an open subset of U is an (α, δ)-flow.

**Checks.**

- A smooth α-Andrews flow is an (α, δ)-flow with k = 1.
- The ranges of **α** are the solid cylinder's constants: by 6.1 and 6.2, D̄ᴺ⁻¹ × ℝ ⊂ ℝ^N is
  α-Andrews exactly when α ≤ N − 2 and β-uniformly two-convex exactly when β ≤ 1/(N − 2). The
  ball of radius R is an **α**-controlled initial condition exactly when (N − 1)/R ≤ γ, since
  N − 2 < N − 1 and 1/(N − 2) ≤ 2/(N − 1) for N ≥ 3.
- The ball of radius R with (N − 1)/R ≤ γ and (N − 1)/R < H_trig, an **α**-controlled initial
  condition by the preceding Check that satisfies item 1 at time 0, shrinks until its mean
  curvature equals H_trig and is then discarded: item 2 holds with the empty collection and item 3
  discards it because H = H_trig > H_th (Haslhofer–Kleiner (surgery) Remark 1.18).

### 6.5 Weak (α, δ, H)-flows

The data, all free parameters here, are those of Daniels-Holgate Definitions 3.6 and 3.10:

- a compact smoothly embedded hypersurface M ⊂ ℝⁿ⁺¹ with |A| < γ;
- a unit-regular cyclic integral Brakke flow 𝓜 with μ_0 = Hⁿ⌞M whose singular points are all
  spherical or necks (3.6);
- numbers α, β, H_bdd, ξ > 0;
- an (α, β)-neighbourhood Ω of the singular set: an open set of spacetime with finitely many
  components Ω_j, containing every singular point, such that at regular points X of 𝓜, oriented
  by H⃗/|H⃗|: |H(X)| > H_bdd in Ω; |H(X)| = H_bdd on ∂Ω_j; at X ∈ ∂Ω_j the flow is β-uniformly
  two-convex in P⁻(X, 2ξ/|H(X)|) and locally α-noncollapsed in P⁻(X, ξ/|H(X)|); and in Ω the flow
  is locally α-noncollapsed and β-uniformly two-convex;
- the boundary neighbourhoods N_j, the union of the backward parabolic balls P⁻(X, 2ξ/H_bdd) over
  X ∈ ∂Ω_j.

Daniels-Holgate chooses α and β below the optimal constants of the shrinking sphere, cylinder,
bowl soliton and ancient oval, and ξ from Haslhofer–Kleiner's curvature estimate; those constants
exist by theorems, and this roadmap takes the parameters as data. Locally α-noncollapsed at a
regular point (x, t) means that M_t is locally α-noncollapsed in some B(x, r) with
B(x, 2r) × {t} ⊆ Ω. An (α, δ)-Brakke flow is a finite sequence 𝓜^1, …, 𝓜ᵏ⁺¹ of unit-regular
cyclic integral Brakke flows on consecutive intervals [tᵢ₋₁, tᵢ], 0 = t₀ < … < tₖ₊₁, such that
(Daniels-Holgate Definition 3.11):

1. 𝓜ⁱ is a smooth flow for i ≤ k;
2. in the final slice M⁻(tᵢ) of 𝓜ⁱ, i ≤ k, a collection of disjoint strong δ-necks contained in
   Ω is replaced by pairs of standard caps on local interiors (6.3), giving M♯(tᵢ);
3. necks in Ω_j are replaced only if 𝓜ⁱ is δ-close in C^(⌊1/δ⌋) to 𝓜 on N_j at time tᵢ, or if
   the support of 𝓜ⁱ (3.2), a subset of spacetime, misses ∂Ω_j and meets Ω_j;
4. the initial slice M⁺(tᵢ) of 𝓜ⁱ⁺¹ is obtained from M♯(tᵢ) by dropping some connected
   components contained in Ω;
5. all neck radii lie in [μ^(−1/2)s♯, μ^(1/2)s♯] for one s♯ > 0;
6. the support of 𝓜ᵏ⁺¹ is the outer flow (5.4) of M⁺(tₖ), read from the compact region it
   bounds.

For H = (H_th, H_neck, H_trig) with H_th < H_neck < H_trig, a weak (α, δ, H)-flow is an
(α, δ)-Brakke flow such that (Daniels-Holgate Definition 3.17):

1. all surgeries take place in Ω;
2. surgery or dropping happens only at times when |H| = H_trig somewhere in Ω;
3. the necks form a minimal collection of strong δ-necks of curvature H_neck separating
   {|H| = H_trig} from {|H| ≤ H_th};
4. the components dropped are contained in Ω and have |H| > H_th everywhere;
5. if a neck is also a strong δ̂-neck for some δ̂ < δ, item 4 of the replacement (6.3) holds with δ̂.

In item 5 Daniels-Holgate refers to item (iv) of his Definition 3.11, which is about dropping
components; the replacement property meant is item (4) of his Definition 2.19. In item 3 of the
(α, δ)-Brakke flow, Daniels-Holgate's condition that 𝓜ⁱ can be written as a δ-graph over 𝓜 on N_j
means δ-closeness in C^(⌊1/δ⌋) (his Remark 3.13), read with the closeness of the conventions. The
second alternative is the case his item (iii) allows as "vacuously true": δ-closeness alone does
not cover it, because N_j reaches into Ω_j, where a component of 𝓜ⁱ that never meets ∂Ω_j can
differ from 𝓜 after earlier surgeries.

*Needs:* 3.6, 4.3, 4.4, 5.4, 6.2, 6.3, 6.4.

- The pieces 𝓜^1, …, 𝓜^k of a weak (α, δ, H)-flow are smooth flows of closed hypersurfaces, and
  K⁺ ⊆ K♯ ⊆ K⁻ holds for local interiors at every surgery time (Daniels-Holgate Remark 3.2).

**Checks.**

- The shrinking sphere M = Sⁿ(R), with 𝓜 the shrinking sphere continued by 0 and Ω containing
  the slice at the time t₁ when |H| = H_trig > H_bdd, gives a weak (α, δ, H)-flow with k = 1: the
  smooth flow on [0, t₁], no necks, the whole slice dropped at t₁ (|H| = H_trig > H_th), and the
  zero flow afterwards, whose support is the outer flow of ∅. This is Daniels-Holgate Example
  3.21 with the dropping at H_trig; dropping when |H| first equals H_th, as that example is worded,
  violates items 2 and 4.
- Daniels-Holgate Example 3.20, the shrinking sphere with nothing dropped, needs the outer flow of
  the sphere to be the shrinking sphere, which is the comparison principle; it is not a Check.
- For two concentric spheres S(1) ∪ S(2), the local interior of the inner sphere is the inner ball;
  dropping that component shrinks its local interior to ∅ while the region enclosed by the whole
  hypersurface grows from the annulus to the ball B̄₂, which is the failure Daniels-Holgate Remark
  3.2 describes.

### Examples

- The unit ball and the solid cylinder, with their optimal α and β.
- The shrinking solid cylinder as a strong δ-neck at every axis point.
- The round ball as an (α, δ, H)-flow discarded at H_trig, and the shrinking sphere as a weak
  (α, δ, H)-flow dropped at H_trig.

### Dependencies

- Layers 1, 3, 4 and 5.
- RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1 and §3.1: regular domains, second
  fundamental form and Weingarten map with the inward normal, convexity predicates.
- RiemannianGeometry R5a.
- Tau Ceti `TauCeti.immersionPrincipalCurvatures`, `TauCeti.IsRegularValue`,
  `TauCeti.scalarRegularSublevelMetric`, `TauCeti.boundaryMeanCurvature`,
  `TauCeti.boundaryPrincipalCurvatures`, `TauCeti.inwardUnitNormal` and
  `TauCeti.IsLocalRiemannianIsometry`; for the ball, `TauCeti.boundaryPrincipalCurvatures_closedBall`
  and `TauCeti.boundaryMeanCurvature_closedBall`.
- Mathlib `Topology.IsEmbedding`.

## Downstream consumers

Varifolds names Brakke flows among the consumers of its layers. The results of the papers named
below are stated in this vocabulary, and a roadmap on them uses the sections listed:

- generic mean curvature flow and its low-entropy forms use Layers 1–4, with 2.3 and 2.6
  (Colding–Minicozzi, CCMS2020, CCMS2021, CMS2023);
- the Arnold–Thom conjecture for arrival times uses 3.4, 3.5, 3.6, 5.3 and 5.6 (Lee–Zhu);
- flows from conical singularities use 2.4, 4.3 and Layer 5 (Chodosh–Daniels-Holgate–Schulze);
- Lagrangian translators use 1.1, 1.2, 1.4, 1.6, 2.5, 3.5, 3.7 and 4.1 (Lotay–Schulze–Székelyhidi);
- ancient two-convex and asymptotically cylindrical flows use 1.3, 3.5, 6.1 and 6.2
  (Angenent–Daskalopoulos–Sesum, CHHW);
- flows with surgery use Layer 6 (Haslhofer–Kleiner, Daniels-Holgate).

## Scope and ownership

**Owned here.** The thirty-four sections above: smooth mean curvature flow of immersions in a
Riemannian manifold and Lagrangian mean curvature flow (1.1); parabolic similarities and rescaled
flows (1.2); ancient, eternal and immortal flows (1.3); the entropy, of measures, submanifolds and
immersions (1.4); the extension of the Gaussian area of Varifolds §6.3b to measures read in
dimension 0 and in dimensions above N (1.5), which 1.4 uses for λ(S⁰); maximal flows (1.6);
shrinkers, the shrinking sphere, generalized cylinders, expanders, translators and the stability
operator of a shrinker (Layer 2); integral Brakke flows, their support, regular, singular and
cylindrical points, convergence and locally smooth convergence, tangent flows, limit flows and
blowdowns, and smoothly immersed Brakke flows (Layer 3); bounded area ratios, Gaussian density,
unit-regular and cyclic flows (Layer 4); classical flows and their heat boundary, weak set flows,
the level set flow, outer and inner flows, fattening and the arrival time (Layer 5); mean-convex,
two-convex and α-Andrews domains, standard caps, strong necks, neck replacement and the flows with
surgery of Haslhofer–Kleiner and Daniels-Holgate (Layer 6). Mathlib and Tau Ceti at the pins have
none of them; RiemannianManifoldsWithConvexBoundary and Tau Ceti have convexity predicates for
boundaries but no mean-convex, two-convex or noncollapsed predicate.

**Cited, not redefined.**

- Second fundamental form, mean curvature vector, principal curvatures and induced metric of an
  immersion: RiemannianGeometry R5a and Tau Ceti. The flow uses the unaveraged vector, n times the
  averaged one stored there.
- Varifolds, weight, convergence, integral varifolds, push-forward, dilations, first variation and
  generalized mean curvature: Varifolds Layers 1–4. For varifolds on open sets of a Euclidean
  space, Tau Ceti has the weight, the first variation, locally bounded first variation, the
  generalized boundary measure, the generalized mean curvature and varifold convergence
  (`Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`,
  `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature`,
  `TauCeti.VarifoldTendsto`); integral varifolds are Varifolds §2.2.
- The area measure and the varifold of an immersion, which count sheets with multiplicity:
  Varifolds §3.2a (1.4, 1.6, 3.7, 4.1).
- The Gaussian area of a measure read in dimension 1 ≤ k ≤ N, with its scaling law, radial form,
  area-ratio bound and the plane and circle Checks: Varifolds §6.3b (1.5).
- Sets of finite perimeter and reduced boundaries: GeometricMeasureTheory.
- Flat chains modulo 2, the class modulo 2 of an integer-rectifiable current and its boundary:
  GeometricCurrents G4e and G4f, for White's form of cyclicity (4.4).
- Regular domains, their second fundamental form and Weingarten map, and convexity predicates:
  RiemannianManifoldsWithConvexBoundary. Tau Ceti has the boundary geometry of a Riemannian
  manifold with boundary (`TauCeti.inwardUnitNormal`, `TauCeti.boundaryPrincipalCurvatures`,
  `TauCeti.boundaryMeanCurvature`), the metric of a regular sublevel
  (`TauCeti.scalarRegularSublevelMetric`) and local Riemannian isometries
  (`TauCeti.IsLocalRiemannianIsometry`), on which 6.1 and 6.2 are stated.
- Lagrangian immersions: Tau Ceti; special Lagrangians and the phase: CalibratedGeometry §5.3.
- Curve-shortening flow of embedded curves on surfaces, with its planar shrinkers and translators:
  RiemannianGeometry R4.9.6 and R4.9.6b and Tau Ceti's curve-shortening hypothesis. These are the
  case n = 1 of 1.1 and 2.5.
- Parabolic rescaling of families of metrics: Tau Ceti `TauCeti.Manifold.parabolicRescale`, the
  intrinsic counterpart of 1.2.
- The Laplace–Beltrami operator, the gradient and the squared norm of the second fundamental form:
  Tau Ceti `TauCeti.Manifold.laplaceBeltrami`, `TauCeti.Manifold.mgradient` and
  `TauCeti.immersionSecondFundamentalFormNormSq`, from which 2.6 builds the stability operator.

**Outside this roadmap.** The theorems of the field: Huisken's monotonicity formula and the
existence of the limits defining the Gaussian density; Brakke's and Ilmanen's compactness theorems
and the local regularity theorems of Brakke and White; that the support of a Brakke flow is a weak
set flow; White's comparison principle for classical flows; existence and maximality of the level
set flow, its semigroup law, its viscosity characterisation, and non-fattening of all but countably
many level sets; the relations between outer flows, inner flows and the level set flow;
preservation of the Lagrangian condition, of noncollapsing and of two-convexity; existence of
flows with surgery; uniqueness of cylindrical tangent flows; existence and uniqueness of maximal
smooth flows and the blow-up of curvature at a finite maximal time; the second variation of the
Gaussian area at a shrinker; the arrival time equation and the regularity of the arrival time of a
mean-convex domain; the equivalence of the two forms of cyclicity in codimension one; and the
classification results (bowl soliton, ancient ovals, ancient asymptotically cylindrical flows).
Also outside: the cutoff-localized Gaussian density ratios of Ecker and White, whose n = 1
relative is the ratio Θ_χ of RiemannianGeometry R4.9.6b; Brakke flows in a Riemannian ambient; the
Lagrangian classes zero-Maslov, almost calibrated and exact; and ancient ovals and the bowl
soliton as named classes. The surgery formalisms of Huisken–Sinestrari and Brendle–Huisken are
attribution only.

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace`, inner product spaces and orthogonal projections (`Submodule.starProjection`):
  ℝ^N, ℂⁿ and normal parts (2.1).
- `MeasureTheory.IsFiniteMeasureOnCompacts`, `MeasureTheory.Measure.map`,
  `MeasureTheory.Measure.support`: Radon measures, push-forward under dilations (1.2) and
  supports (3.2).
- `MeasureTheory.Measure.euclideanHausdorffMeasure`: Hⁿ, for weights of submanifolds and area
  ratios (1.4, 3.1, 4.1).
- `MeasureTheory.lintegral_eq_lintegral_meas_lt`: the layer-cake formula behind the radial form of
  the Gaussian area in the dimensions 1.5 adds (used in 4.1 and 4.2); it assumes no finiteness of
  the measure.
- `Real.Gamma`: the value v_n at the extinction point of the shrinking sphere (4.3).
- `Manifold.IsSmoothEmbedding`, `CovariantDerivative.leviCivitaConnection`, `gradient`: embedded
  slices, the Levi-Civita connection of the ambient manifold (for ℝ^N the flat one, in 2.1), and
  the level-set form of domain flows.
- `Topology.IsEmbedding`: domains presented as embedded Riemannian manifolds with boundary (6.2).
- `MeasureTheory.lintegral`, `Real.exp`, `Real.rpow`, `MeasureTheory.MeasureSpace.volume`: the
  Gaussian area (1.5) and ω_n, the volume of the unit ball of ℝⁿ (4.1).

### From Tau Ceti

- `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.immersionMeanCurvatureVector`,
  `TauCeti.immersionPrincipalCurvatures`, `TauCeti.inducedRiemannianMetric`: immersion geometry
  (1.1, 6.1). The mean curvature vector is averaged and takes the metric on the source as an
  instance; principal curvatures are listed in decreasing order.
- `TauCeti.Manifold.curveVelocity`, `TauCeti.Manifold.curveCurvatureVector`: time derivatives
  along a flow and the agreement with curve-shortening flow (1.1).
- `TauCeti.Manifold.parabolicRescale`: agreement Check of 1.2.
- `TauCeti.Manifold.laplaceBeltrami`, `TauCeti.Manifold.mgradient`,
  `TauCeti.immersionSecondFundamentalFormNormSq`: the stability operator of a shrinker (2.6). The
  Laplace–Beltrami operator is div ∘ grad, the sign for which Δ⟨v, x⟩ = −n⟨v, x⟩ on the unit
  sphere Sⁿ; the squared norm is the Hilbert–Schmidt one, for a hypersurface the sum of the squared
  principal curvatures.
- `TauCeti.imInnerSymplecticForm`, `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`:
  Lagrangian mean curvature flow (1.1) and Lagrangian translators (2.5).
- `TauCeti.perimeter`, `TauCeti.reducedBoundary`: cyclic Brakke flows (4.4).
- `TauCeti.orthogonalNormalSpace`: the normal space of an immersion, onto which x^⊥ projects
  (2.1).
- `Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`,
  `Euclidean.generalizedBoundaryMeasure`, `Euclidean.generalizedMeanCurvature`,
  `TauCeti.VarifoldTendsto`: varifolds on open sets of a Euclidean space, for integral Brakke
  flows (3.1) and their convergence (3.4). A varifold is a measure on the product of the open set
  with `Euclidean.grassmannian`, finite on compact sets; the generalized mean curvature is the
  trace one, k times the averaged vector, as the flow uses; the generalized boundary measure is the
  singular part of the first variation, which 3.1 asks to vanish.
- `TauCeti.IsRegularValue`, `TauCeti.scalarRegularSublevelMetric`: regular domains and their
  induced metric (conventions, Layer 6).
- `TauCeti.inwardUnitNormal`, `TauCeti.boundaryPrincipalCurvatures`,
  `TauCeti.boundaryMeanCurvature`, `TauCeti.IsLocalRiemannianIsometry`: the boundary geometry of a
  domain (6.1, 6.2). The principal curvatures are listed in decreasing order and the mean curvature
  is their average; both are positive for the ball.
- `TauCeti.boundaryPrincipalCurvatures_closedBall`, `TauCeti.boundaryMeanCurvature_closedBall`: on
  the boundary of the closed unit ball of a Euclidean space of dimension n + 1 every principal
  curvature is 1 and, for n ≥ 1, the averaged mean curvature is 1 (conventions); transported to M
  along j, they are the curvature input of the ball theorem of 6.2.

### From TauCetiRoadmap.RiemannianGeometry

- R5a and R5a.2: second fundamental form, the averaged mean curvature and its sign on spheres
  (1.1 and the conventions).
- R4.9.6 and R4.9.6b: curve-shortening flow on surfaces and its planar translators, for Checks of
  1.1 and 2.5.

### From TauCetiRoadmap.Varifolds

- §1.3 (weight), §1.4 (varifold convergence), §2.1–§2.2 (approximate tangent planes, rectifiable
  and integral varifolds), §2.3 (the varifold of a submanifold, with weight Hⁿ⌞Σ), §3.1
  (push-forward), §3.2 (dilations), §4.1–§4.4 (first variation, locally bounded first variation,
  Riesz decomposition, generalized boundary measure and generalized mean curvature).
- §3.2a (the area measure A_f and the varifold V_f of an immersion, with A_f = Hⁿ⌞f(M) for an
  embedding and the doubly covered circle as a Check): entropy and area ratios of immersions (1.4,
  4.1), maximal flows (1.6) and smoothly immersed Brakke flows (3.7).
- §6.3b (the Gaussian area of a measure read in dimension 1 ≤ k ≤ N, its scaling law, radial form
  and area-ratio bound, and the plane and circle Checks): cited by 1.5, which extends it to the
  other dimensions.

### From TauCetiRoadmap.GeometricMeasureTheory

- Conventions 7 and 8 (perimeter in an open set, reduced boundary) and §5.3 (De Giorgi's structure
  theorem): cyclic Brakke flows (4.4).

### From TauCetiRoadmap.GeometricCurrents

- G4e (flat chains modulo p, the local flat seminorms F_K^(p,loc)) and G4f (the class modulo 2 of
  an integer-rectifiable current, determined by its set of odd multiplicity): the statement of
  White's form of cyclicity in 4.4.

### From TauCetiRoadmap.RiemannianManifoldsWithConvexBoundary

- §1.4 (second fundamental form of a level set), §1.5 (Weingarten map, principal curvatures and
  averaged mean curvature), §2.1 (convexity predicates), §3.1 (regular domains) and §3.6
  (comparison with immersion geometry): domains and their curvatures in Layer 6.

### From TauCetiRoadmap.CalibratedGeometry

- §5.3 (special Lagrangian submanifolds, phase and mean curvature): the Check of 1.1 that a
  special Lagrangian plane is a static Lagrangian mean curvature flow.

## References

- O. Chodosh, K. Choi, C. Mantoulidis, F. Schulze, *Mean curvature flow with generic initial data*,
  Invent. Math. 237 (2024); arXiv:2003.14344v2 (CCMS2020).
- O. Chodosh, K. Choi, C. Mantoulidis, F. Schulze, *Mean curvature flow with generic low-entropy
  initial data*, Duke Math. J. 173 (2024); arXiv:2102.11978v3 (CCMS2021).
- O. Chodosh, C. Mantoulidis, F. Schulze, *Mean curvature flow with generic low-entropy initial
  data II*, Duke Math. J. 174 (2025); arXiv:2309.03856v2 (CMS2023).
- T.-K. Lee, J. Zhu, *Arnold–Thom conjecture for the arrival time of surfaces*, Duke Math. J. 175
  (2026); arXiv:2405.19064v2 (Lee–Zhu).
- O. Chodosh, J. M. Daniels-Holgate, F. Schulze, *Mean curvature flow from conical
  singularities*, Invent. Math. 238 (2024); arXiv:2312.00759v2 (Chodosh–Daniels-Holgate–Schulze).
- J. D. Lotay, F. Schulze, G. Székelyhidi, *Ancient solutions and translators of Lagrangian mean
  curvature flow*, Publ. Math. IHÉS 140 (2024); arXiv:2204.13836v2 (Lotay–Schulze–Székelyhidi).
- S. Angenent, P. Daskalopoulos, N. Sesum, *Uniqueness of two-convex closed ancient solutions to
  the mean curvature flow*, Ann. of Math. 192 (2020); arXiv:1804.07230v1.
- O. Hershkovits, B. White, *Non-fattening of mean curvature flow at singularities of mean convex
  type*, Comm. Pure Appl. Math. 73 (2020); arXiv:1704.00431v3 (cited as Hershkovits–White (non-fattening)).
- O. Hershkovits, B. White, *Avoidance for set-theoretic solutions of mean-curvature-type flows*,
  Comm. Anal. Geom. 31 (2023); arXiv:1809.03026v3 (cited as Hershkovits–White (avoidance)).
- T. H. Colding, W. P. Minicozzi II, *Generic mean curvature flow I; generic singularities*, Ann.
  of Math. 175 (2012); arXiv:0908.3788v1.
- R. Haslhofer, B. Kleiner, *Mean curvature flow with surgery*, Duke Math. J. 166 (2017);
  arXiv:1404.2332v1 (cited as Haslhofer–Kleiner (surgery)).
- R. Haslhofer, B. Kleiner, *Mean curvature flow of mean convex hypersurfaces*, Comm. Pure Appl.
  Math. 70 (2017); arXiv:1304.0926v2 (cited as Haslhofer–Kleiner (mean convex)).
- J. M. Daniels-Holgate, *Approximation of mean curvature flow with generic singularities by
  smooth flows with surgery*, Adv. Math. 410 (2022); arXiv:2104.11647v3 (Daniels-Holgate).
- A. Lahiri, *Equality of the usual definitions of Brakke flow*, arXiv:1705.08789v1.
- B. White, *Currents and flat chains associated to varifolds, with an application to mean
  curvature flow*, Duke Math. J. 148 (2009); arXiv:0805.2003v2 (cited as White (flat chains)).
- K. Choi, R. Haslhofer, O. Hershkovits, B. White, *Ancient asymptotically cylindrical flows and
  applications*, Invent. Math. 229 (2022); arXiv:1910.00639v4 (cited as CHHW).
- B. Andrews, *Non-collapsing in mean-convex mean curvature flow*, Geom. Topol. 16 (2012);
  arXiv:1108.0247v1 (cited as Andrews).
- T. Ilmanen, *Lectures on mean curvature flow and related equations*, arXiv:2601.21952v1
  (cited as Ilmanen's lectures).
- T. Ilmanen, *Elliptic regularization and partial regularity for motion by mean curvature*, Mem.
  Amer. Math. Soc. 108 (1994), no. 520 (cited as Ilmanen's memoir), for the attribution of theorems outside
  this roadmap.
