# Roadmap: isotropic convex bodies: thin shell, slicing and the central limit theorem

**Summary.** This roadmap builds the asymptotic theory of isotropic convex bodies and isotropic
log-concave probability measures in a Euclidean space of dimension `n`, with the background on
log-concave measures and isotropic position of [BGVV, Chapters 2–3], and proves three headline
theorems with universal
constants, explicit for the thin-shell inequality, by routes that use neither stochastic
localization nor stochastic calculus.

A log-concave probability measure has a density `f` with `log f` concave. It is isotropic when its
barycenter is `0` and its covariance is the identity; every log-concave probability measure not
carried by a hyperplane has an affine image that is isotropic. Its isotropic constant is
`L_μ = (sup f)^{1/n}` in isotropic position, and `L_n` is the supremum of `L_μ` over isotropic
log-concave probability measures on `ℝⁿ`. The headline theorems are:

* **the sharp thin-shell inequality** (Chen–Klartag [CK]): every isotropic log-concave random
  vector `X` in `ℝⁿ` satisfies `𝔼(‖X‖² − n)² ≤ 8n`, with equality for independent centred
  exponential coordinates; for `X` uniform on a convex body the bound is
  `4n(n+1)²/((n+3)(n+4))`, attained by the regular simplex;
* **the slicing theorem**: `sup_n L_n < ∞`; equivalently, there is a universal `c > 0` such that
  every convex body of volume `1` in `ℝⁿ`, for every `n`, has a hyperplane section through its
  barycenter of `(n − 1)`-dimensional volume at least `c`. It follows from the thin-shell inequality
  and the bound `L_n ≤ C σ̲_n` of Eldan and Klartag [EK], in the form of the notes of Klartag and
  Lehec [KLn]. It gives the isomorphic Busemann–Petty problem in dimension `n ≥ 2`: if every
  hyperplane section of `K` through `0` is smaller than that of `T`, both with barycenter `0`, then
  `volume K ≤ C volume T`;
* **the central limit theorem for convex bodies** (Klartag [Kla07a], by Fresen's route [Fre, Theorem
  2] and the thin-shell inequality): for every isotropic log-concave `X` in `ℝⁿ`, outside a set of
  directions `θ` of normalized measure at most `C√n exp(−c n^{1/3})`, the Kolmogorov distance
  between `⟪X, θ⟫` and the standard Gaussian law is at most `C n^{−1/3}`; with the distribution
  inequality for polynomials of Nazarov, Sodin and Volberg the error is `C (log n)²/√n`.

The thin-shell inequality goes through moment measures: the convex function `ψ` such that `∇ψ`
pushes `e^{−ψ} dx` to the given measure, the Monge–Ampère equation it solves, and the weighted
manifold `(ℝⁿ, ∇²ψ, e^{−ψ} dx)` (Cordero-Erausquin–Klartag [CEK], Klartag [Kla14]). The roadmap
builds on Tau Ceti's log-concave functions, Prékopa–Leindler inequality and Poincaré inequality;
on OptimalTransport, which supplies Brenier's theorem and Caffarelli's regularity theory; on
MarkovDiffusionOperators, which supplies the `Γ₂` calculus and the Brascamp–Lieb inequality. John's
theorem and concentration on the sphere are in Tau Ceti.

Layer 1 develops log-concave probability measures. Layer 2 introduces isotropic position and the
isotropic constant. Layer 3 relates the isotropic constant to hyperplane sections and states the
slicing problem in its equivalent forms. Layer 4 defines the thin-shell, Poincaré and Cheeger
constants and the `H⁻¹` norm, and proves the inequality bounding the thin-shell variance by `H⁻¹`
norms. Layer 5 builds moment measures, their regularity and the weighted manifold. Layer 6 proves
the sharp thin-shell inequality. Layer 7 proves the slicing theorem and the isomorphic
Busemann–Petty problem. Layer 8 proves the central
limit theorem for convex bodies.

**Milestones.** The three headline theorems are reached in four milestones. Milestones 2–4 each
consume milestone 1; milestone 4 also consumes §8.3 of milestone 3.

1. *Sharp thin shell.* Layer 1, §2.1 and Layers 4–6: moment measures and their existence (§5.2), the
   regular class and the Monge–Ampère equation (§5.4), the bounded Hessian (§5.5), the weighted
   manifold and its sharp Poincaré inequality (§5.6), then the tensor identities and the bound on
   `∫ ‖H‖²` (§§6.1–6.3). The milestone is complete with §6.4, `Var ‖X‖² ≤ 8n` and
   `Σ_i ‖x_i‖²_{H⁻¹(μ)} ≤ 2n` (`thinShellVar_le`, `sum_hMinusOneNorm_sq_le`), and §6.5 for convex
   bodies (`thinShellVar_le_of_convexBody`). §6.4 is consumed by §7.4, §8.4 and §8.5.
2. *Slicing.* Layers 2, 3 and 7: the log-Laplace transform and its Hessian metric (§§7.1–7.2) and
   the Bourgain–Milman inequality (§7.3, `exists_bourgainMilman`). The milestone is complete with
   §7.4, `L_n ≤ C` in each form of §3.2 (`exists_isotropicConstant_le`, `exists_section_ge`). It is
   consumed by §7.5, the isomorphic Busemann–Petty problem (`exists_busemannPetty`).
3. *Central limit theorem with the rate `n^{−1/3}`.* §§8.1–8.3, then §8.4, which consumes §6.4.
   The milestone is complete with §8.4 (`exists_clt_rpow`).
4. *Central limit theorem with the rate `(log n)²/√n`.* §8.5: the needle decomposition, the
   one-dimensional lemma and the geometric Kannan–Lovász–Simonovits lemma, then the distribution
   inequality for polynomials. The milestone is complete with `exists_clt`, which consumes §6.4
   and §8.3.

## Conventions

- **Space.** `E` is a real inner product space of finite dimension `n ≥ 1`, with
  `[NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E]
  [BorelSpace E]`, and `volume` is Mathlib's Lebesgue measure of `E` (the Haar measure giving the
  parallelepiped of an orthonormal basis volume `1`). Statements "in `ℝⁿ`" are about
  `EuclideanSpace ℝ (Fin n)`. `B_E` is the closed unit ball, `ω_n` its volume, `S_E` the unit
  sphere and `σ_E` the rotation-invariant probability measure on it. The volume radius of a Borel
  set `A` is `v.rad(A) = (volume A / ω_n)^{1/n}`.
- **Convex bodies.** A convex body is a Mathlib `ConvexBody E` (nonempty, compact, convex) with
  nonempty interior. It is not assumed symmetric unless a statement says so.
- **Log-concave measures.** A log-concave probability measure is `volume.withDensity f` for some
  `f : E → ℝ≥0∞` with `TauCeti.LogConcave f` and `∫⁻ f = 1`; it is therefore absolutely continuous
  and not carried by a hyperplane. Log-concave measures carried by an affine subspace appear only
  as measures on that subspace, with its own Lebesgue measure. The uniform measure of a convex
  body `K` is `(volume K)⁻¹ • volume.restrict K`.
- **Moments.** The barycenter is `∫ x ∂μ`. The covariance is Mathlib's `covarianceBilin μ`, and
  `Cov(μ)` is the associated positive self-adjoint operator on `E`. A measure is **isotropic** when
  its barycenter is `0` and `Cov(μ) = id`, that is `∫ ⟪x, θ⟫ ⟪x, φ⟫ ∂μ = ⟪θ, φ⟫`. A convex body `K`
  is in **isotropic position** when `volume K = 1`, its barycenter is `0` and `Cov` of its uniform
  measure is `L_K² • id` (Bourgain's normalization). The two normalizations are never mixed in one
  statement.
- **Isotropic constant.** For a log-concave probability measure with density `f`,
  `L_μ = (ess sup f)^{1/n} (det Cov(μ))^{1/(2n)}`, as a real number; it is affine invariant.
  For a convex body, `L_K = L_μ` for its uniform measure. `L_n` is the supremum of `L_μ` over
  log-concave probability measures on `ℝⁿ`.
- **Thin-shell quantities.** For an isotropic log-concave `μ` on `E`, with `X ∼ μ`:
  `thinShellVar μ = 𝔼(‖X‖² − n)²` (this is `Var ‖X‖²`); `σ_μ² = 𝔼(‖X‖ − √n)²`; and
  `σ̲_μ = n^{−1/2} sup_{θ ∈ S_E} 𝔼 ⟪X, θ⟫ ‖X‖²`. `σ_n` and `σ̲_n` are the suprema of `σ_μ` and
  `σ̲_μ` over isotropic log-concave probability measures on `ℝⁿ`, in that dimension only.
- **`H⁻¹` norm.** For a probability measure `μ` and `f ∈ L²(μ)` with `∫ f dμ = 0`,
  `‖f‖_{H⁻¹(μ)} = sup {∫ f g dμ : g ∈ C_c^∞(E), ∫ ‖∇g‖² dμ ≤ 1}`, in `[0, ∞]`.
- **Distances between laws on `ℝ`.** The Kolmogorov distance is
  `d_K(P, Q) = sup_t |P((−∞, t]) − Q((−∞, t])|`, Tau Ceti's `ProbabilityTheory.kolmogorovDist P Q`
  for probability measures `P`, `Q`; `Φ` is the distribution function of the standard
  Gaussian law (`ProbabilityTheory.gaussianReal 0 1`).
- **Constants.** "Universal constant" means a positive real independent of `n`, `E` and the
  measure. Statements with universal constants are stated as `∃ C > 0, ∀ n, …`, with `C` before
  every other quantifier; no constant is left implicit in a `≲`.
- **Inequalities.** The Poincaré constant `C_P(μ)` is Tau Ceti's
  `MeasureTheory.Measure.poincareConstant μ`, valued in `ℝ≥0∞`. The boundary measure of a Borel set
  `A` is the outer Minkowski content `μ⁺(A) = liminf_{r↓0} (μ(A_r) − μ(A))/r`, with `A_r` the open
  `r`-thickening (`Metric.thickening r A`). The Cheeger constant is
  `h(μ) = inf μ⁺(A) / min(μ(A), 1 − μ(A))` over Borel `A` with `0 < μ(A) < 1`.

## Layer 1: log-concave probability measures

**Sources:** [BGVV, Chapter 2]; Borell [Bor74, Bor75]; Fradelizi [Fra].

### 1.1 Stability

Prove that log-concave probability measures are stable under affine bijections, under products,
under convolution, and under pushforward by
surjective linear maps `E → F` (marginals), the last from Tau Ceti's
`LogConcave.lintegral_prod_right`. Prove that the density of a log-concave probability measure is
integrable with exponential decay: there are `A, b > 0`, depending on the measure, with
`f(x) ≤ A e^{−b‖x‖}` almost everywhere. Prove that a log-concave probability measure has moments
of every order.

*Needs:* Tau Ceti `LogConcave`, `LogConcave.lintegral_prod_right`.

### 1.2 Borell's characterization

A probability measure `μ` on `E` is **log-concave in Borell's sense** when
`μ(λA + (1−λ)B) ≥ μ(A)^λ μ(B)^{1−λ}` for all nonempty compact `A, B` and `λ ∈ [0, 1]`. The sets are
nonempty because `0 · ∅ + B = ∅`, while the right side for `A = ∅` and `λ = 0` is `μ(B)`. Prove that
a log-concave probability measure in the sense of the Conventions is log-concave in Borell's sense
(Prékopa–Leindler, Tau Ceti `hasPrekopaLeindler_volume`), and that a probability measure log-concave
in Borell's sense and not carried by a hyperplane is absolutely continuous with a log-concave
density [Bor75]. Deduce that a weak limit of log-concave probability measures that is absolutely
continuous is log-concave.

*Needs:* §1.1; Tau Ceti `hasPrekopaLeindler_volume`.

**Checks.**
- The uniform measure of `[0, 1] ⊆ ℝ` is log-concave; the uniform measure of `[0, 1] ∪ [2, 3]` is
  not, and fails Borell's inequality for `A = [0, ε]`, `B = [3 − ε, 3]` and `λ = 1/2` when `ε` is
  small.

### 1.3 Borell's lemma and reverse Hölder inequalities

Prove Borell's lemma: if `A` is a symmetric convex Borel set with `μ(A) = θ > 1/2`, then
`1 − μ(tA) ≤ θ ((1 − θ)/θ)^{(t+1)/2}` for every `t > 1`. Deduce the reverse Hölder inequality for
seminorms: there is a universal `C` with `(∫ ‖x‖_K^q dμ)^{1/q} ≤ C (q/p) (∫ ‖x‖_K^p dμ)^{1/p}` for
every symmetric convex body `K`, `1 ≤ p < q`, and log-concave `μ`. In particular, there is a
universal `C` such that every linear functional `ℓ` satisfies `‖ℓ‖_{ψ₁(μ)} ≤ C ‖ℓ‖_{L²(μ)}`, hence
`μ{|ℓ| > t ‖ℓ‖_{L²(μ)}} ≤ 2 e^{−t/C}` for `t ≥ 0`. For isotropic `μ` and a unit `θ`, this reads
`μ{|⟪x, θ⟫| ≥ t} ≤ 2 e^{−t/C}`.

*Needs:* §1.2.

### 1.4 One-dimensional log-concave densities

For a log-concave probability density `g` on `ℝ` with variance `s²`, prove
`1/12 ≤ (ess sup g)² s² ≤ 1`, with equality on the left for uniform densities and on the right
for exponential densities, and, when its barycenter is `0`, `g(0) ≥ e^{−1} ess sup g` (the
one-dimensional case of §1.5).

*Needs:* §1.1.

**Checks.**
- The uniform density on `[−√3, √3]` has variance `1` and supremum `1/(2√3)`: equality on the
  left.
- The exponential density `e^{−x}` on `[0, ∞)` has variance `1` and supremum `1`: equality on the
  right. Centred at its barycenter, its value at `0` is `e^{−1}`: equality in `g(0) ≥ e^{−1} sup g`.

### 1.5 The density at the barycenter

Prove that a convex `ψ : E → ℝ ∪ {+∞}` such that `e^{−ψ}` is integrable with barycenter `0`
satisfies `ψ(0) ≤ inf ψ + n`, that is, `f(0) ≥ e^{−n} ess sup f` for the density `f = e^{−ψ}`
(the argument of Fradelizi [Fra]). Route: by Jensen's inequality for the convex `ψ` and the
probability measure proportional to `e^{−ψ}`, `ψ(0) ≤ ∫ ψ e^{−ψ} / ∫ e^{−ψ}`. With
`u = ψ − inf ψ` and `V(t) = volume {u ≤ t}`, convexity gives `V(st) ≥ sⁿ V(t)` for `0 ≤ s ≤ 1`,
so `V(t)/tⁿ` is nonincreasing; by the layer-cake formula
`∫ u e^{−u} − n ∫ e^{−u} = ∫₀^∞ (t − 1 − n) e^{−t} V(t) dt`, and the weight `(t − 1 − n) tⁿ e^{−t}`
has integral `Γ(n + 2) − (n + 1) Γ(n + 1) = 0` and changes sign once, from negative to positive,
at `t = n + 1`, so the integral is at most `0`.

*Needs:* §1.1.

**Checks.**
- `f(x) = e^{−(x+1)}` on `[−1, ∞)` has barycenter `0`, `f(0) = e^{−1}` and `sup f = 1`: equality
  for `n = 1`.

## Layer 2: isotropic position and the isotropic constant

**Sources:** [BGVV, Chapters 2–3]; Milman–Pajor [MP]; Ball [Bal88].

### 2.1 Isotropic position

Prove that the covariance of a log-concave probability measure is positive definite, and that
there is an affine bijection `T` with `T_* μ` isotropic, unique up to composition with a linear
isometry. Same statement for convex bodies in Bourgain's normalization. Prove that isotropic
position minimizes `∫_{TK} ‖x‖² dx` over volume-preserving affine images `TK` with barycenter `0`
[MP].

*Needs:* Layer 1; Mathlib `covarianceBilin`.

### 2.2 The isotropic constant

Prove that `L_μ` is affine invariant, that `L_K` agrees with the constant of the isotropic
position, and that `n L_K² = ∫_K ‖x‖² dx` in isotropic position. Prove the lower bound
`L_K ≥ L_{B_E} = (n + 2)^{−1/2} ω_n^{−1/n}` (the ball minimizes `∫_K ‖x‖²` among sets of volume
`1`), and that `L_μ ≥ c` for a universal `c > 0` and every log-concave probability measure: in
isotropic position, Markov's inequality gives `μ(B(0, √(2n))) ≥ 1/2`, so
`ess sup f · volume B(0, √(2n)) ≥ 1/2`.

*Needs:* §2.1.

**Checks.**
- The cube `[−1/2, 1/2]ⁿ` is in isotropic position with `L = 1/√12`.
- For the standard Gaussian on `ℝⁿ`, `L_μ = 1/√(2π)`.
- `L_{B_E} → 1/√(2πe)` as `n → ∞`.

### 2.3 Ball's bodies and the passage from measures to bodies

For an even integrable log-concave function `f : E → ℝ≥0∞` with `f(0) > 0`, define Ball's body
`K_f = {x : ‖x‖_f ≤ 1}`, where `‖x‖_f = (∫₀^∞ f(rx) r^{n+1} dr)^{−1/(n+2)}`. Prove Ball's theorem
that `‖·‖_f` is a norm, so that `K_f` is a centrally symmetric convex body [Bal88], [Kla05,
Theorem 2.1], and that `c₁ L_f ≤ L_{K_f} ≤ c₂ L_f` with universal `c₁, c₂ > 0`, where `L_f` is the
isotropic constant of the probability measure proportional to `f` [Kla05, Lemma 2.3].

Prove the symmetrization step: if `X` and `X'` are independent with the same isotropic log-concave
law `μ` of density `f`, then `Y = (X − X')/√2` is isotropic, log-concave and even, with density
`2^{n/2} (f ∗ f(−·))(√2 y)`, and `L_Y ≥ L_μ/√2`: the density of `Y` is maximal at `0`, where it
equals `2^{n/2} ∫ f²`, and for every `x₀`, `f((x₀ + x)/2)² ≥ f(x₀) f(x)` gives
`∫ f² ≥ 2^{−n} f(x₀)`, hence `∫ f² ≥ 2^{−n} ess sup f`.
Deduce that `L_n ≤ C sup L_K`, the supremum over centrally symmetric convex bodies `K` in `ℝⁿ`,
and that `L_n` and the supremum of `L_K` over all convex bodies in `ℝⁿ` agree up to universal
factors.

*Needs:* §2.2, §1.1.

**Checks.**
- `X` with independent centred exponential coordinates: `L_μ = 1`, and `Y` has independent
  coordinates of Laplace density `2^{−1/2} e^{−√2|t|}`, so `L_Y = 2^{−1/2}`: equality.

### 2.4 Existence of a maximizer

Prove that the supremum of `L_K` over convex bodies in `ℝⁿ` is attained: the isotropic constant
is continuous for the Hausdorff distance on convex bodies with nonempty interior, and modulo
affine maps every convex body has a representative between `B_E` and `n^{3/2} B_E`, a Hausdorff
compact family. Prove this compactness (Blaschke's selection theorem in the form needed): the
nonempty closed subsets of the closed ball `n^{3/2} B_E` form a compact space for the Hausdorff
distance (Mathlib, the instance `CompactSpace (TopologicalSpace.Closeds α)` for compact `α`), and
convexity and the inclusion `B_E ⊆ K` are closed conditions. Route for the representative, for
`n ≥ 2` (the case `n = 1` is immediate): translate `K` so that its barycenter is `0`; then
`−K ⊆ n K` (Minkowski–Radon, from the `1/(n−1)`-concavity of the parallel section function along
each direction, by the Brunn–Minkowski inequality), so `K ⊆ n (K ∩ −K)`; John's theorem for the
symmetric body `K ∩ −K` gives an ellipsoid `𝓔` with `𝓔 ⊆ K ∩ −K ⊆ √n 𝓔`, hence
`𝓔 ⊆ K ⊆ n^{3/2} 𝓔`. Tau Ceti states John's theorem for the unit ball of a norm: take the gauge of
`K ∩ −K` as the norm, a maximal-volume ellipsoid `T` for it, and `𝓔 = T(B_E)`. Then `‖T‖ ≤ 1` is
the first inclusion and `‖x‖ ≤ √n ‖T x‖` the second.

*Needs:* §2.2, §3.1; Tau Ceti `exists_isMaxVolumeEllipsoid`,
`ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply` and
`volume_rpow_add_volume_rpow_le`; Mathlib `TopologicalSpace.Closeds`.

**Checks.**
- The triangle with barycenter `0` and vertices `v₁, v₂, v₃` (`v₁ + v₂ + v₃ = 0`): `−K` is the
  triangle with vertices `−vᵢ = vⱼ + vₖ`, which lies in `2K`, so `−K ⊆ nK` with `n = 2`, and the
  constant is attained since `−v₁` lies on the boundary of `2K`.

## Layer 3: sections and the slicing problem

**Sources:** Hensley [Hen]; Ball [Bal88]; [BGVV, Chapter 3]; Klartag [Kla05].

### 3.1 Sections and marginals

For a convex body `K` of volume `1` with barycenter `0` and a unit vector `θ`, prove that
`vol_{n−1}(K ∩ θ^⊥)` is the value at `0` of the density of `⟪X, θ⟫`, `X` uniform on `K`, with
`vol_{n−1}` Mathlib's Euclidean Hausdorff measure `μHE[n − 1]`, which agrees with Lebesgue measure
on hyperplanes (the raw `μH[n − 1]` differs by the factor `ω_{n−1}/2^{n−1}`). Prove Hensley's
theorem: in isotropic position, `1/(e√12) ≤ L_K vol_{n−1}(K ∩ θ^⊥) ≤ 1` for every unit `θ`.

*Needs:* §1.4, §1.5, §2.2; Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`.

**Checks.**
- For the cube `[−1/2, 1/2]ⁿ` and `θ = e₁` the section has volume `1` and `L_K = 1/√12`; the
  product `1/√12` lies in `[1/(e√12), 1]`.

### 3.2 Equivalent forms of the slicing problem

Prove that the following statements, each beginning `∃ c > 0, ∀ n, …`, are equivalent:
(a) `L_n ≤ 1/c`; (b) every convex body of volume `1` in `ℝⁿ` has a hyperplane section through its
barycenter of volume at least `c`; (c) every convex body of volume `1` in `ℝⁿ` has a hyperplane
section of volume at least `c`; (d) every centrally symmetric convex body in isotropic position
in `ℝⁿ` has `L_K ≤ 1/c`. The constants change from one statement to the next by universal factors.
The equivalence of (a) and (d) is the reduction to symmetric bodies of §2.3, which is the form
[EK, (1)] uses.

*Needs:* §§2.3–2.4, §3.1.

## Layer 4: thin shell, Poincaré constants and `H⁻¹` norms

**Sources:** [BGVV]; Eldan–Klartag [EK, §1]; Barthe–Klartag [BK];
Klartag–Lehec [KL25, §6], [KLn]; Payne–Weinberger [PW].

### 4.1 The thin-shell quantities

Define `thinShellVar`, `σ_μ`, `σ̲_μ`, `σ_n` and `σ̲_n` as in the Conventions. Prove, for isotropic
log-concave `μ` on `E` of dimension `n`: `σ_μ² ≤ thinShellVar μ / n`, from
`(‖x‖ − √n)² ≤ (‖x‖² − n)²/n`; `Var ‖X‖ ≤ σ_μ²`; and
`σ̲_μ ≤ (thinShellVar μ / n)^{1/2}`, from `𝔼 ⟪X, θ⟫ ‖X‖² = 𝔼 ⟪X, θ⟫ (‖X‖² − n)` and the
Cauchy–Schwarz inequality. Prove `σ̲_n ≥ 1` [EK, Lemma 1.3]. Define, as a proposition, the
thin-shell conjecture `∃ C, ∀ n, σ_n ≤ C`; by the first inequality, §6.4 proves it with `C = √8`.

*Needs:* §2.1.

**Checks.**
- Standard Gaussian on `ℝⁿ`: `thinShellVar = 2n`.
- Independent coordinates `Y_j = E_j − 1`, `E_j` standard exponential: `𝔼 Y_j⁴ = 9`, so
  `thinShellVar = 8n`, and `𝔼 ⟪Y, n^{−1/2}(1, …, 1)⟫ ‖Y‖² = 2√n`, so `σ̲ ≥ 2` in every dimension.
- Uniform measure on the cube `[−√3, √3]ⁿ`: `𝔼 Z⁴ = 9/5` for one coordinate, so
  `thinShellVar = 4n/5`.

### 4.2 Elementary relations

Prove `thinShellVar μ ≤ 4n C_P(μ)` for isotropic `μ` (apply the Poincaré inequality to `‖x‖²`),
the Maz'ya–Cheeger inequality `C_P(μ) ≤ 4/h(μ)²` for every probability measure, and the
Payne–Weinberger bound `C_P ≤ diam(K)²/π²` for the uniform measure of a convex body `K`.

*Needs:* §4.1; Tau Ceti `MeasureTheory.Measure.PoincareInequality`.

**Checks.**
- Standard Gaussian on `ℝⁿ`: `thinShellVar = 2n` and `4n C_P = 4n`.
- The uniform measure on `[0, 1]` has `C_P = 1/π²`: equality in Payne–Weinberger.

### 4.3 The `H⁻¹` norm

Define `‖f‖_{H⁻¹(μ)}` as in the Conventions. Prove that, for a log-concave probability measure, the
supremum is unchanged when `g` ranges over the Sobolev space `H¹(μ)` (density of `C_c^∞(E)`, [BK,
Proposition 27]); that `f ↦ ‖f‖_{H⁻¹(μ)}` is a seminorm on mean-zero functions; and the variational
formula `‖f‖²_{H⁻¹(μ)} = sup_{g ∈ C_c^∞(E)} ∫ (2 f g − ‖∇g‖²) dμ`. For `f = x_i ↦ ⟪x, e_i⟫` write
`‖x_i‖_{H⁻¹(μ)}`.

*Needs:* §1.1.

**Checks.**
- For the standard Gaussian on `ℝ`, `‖x‖_{H⁻¹} = 1`: the supremum is attained at `g(x) = x`
  (approximated in `C_c^∞`), and `∫ x g ≤ (∫ g′²)^{1/2}` by the Gaussian integration by parts and
  the Cauchy–Schwarz inequality.

### 4.4 The thin-shell variance is bounded by `H⁻¹` norms

Prove, for a log-concave probability measure `μ` on `E` (with moments of all orders, §1.1),
barycenter `m` and `f = ‖x − m‖² − ∫ ‖x − m‖² dμ`, the inequality
`∫ f² dμ ≤ 4 Σ_i ‖x_i − m_i‖²_{H⁻¹(μ)}`; for isotropic `μ` it reads
`thinShellVar μ ≤ 4 Σ_i ‖x_i‖²_{H⁻¹(μ)}`. Route:

- for `μ = e^{−V} dx` with `V` smooth and convex on `E`, the inequality of Barthe and Klartag
  [BK, Proposition 10], which extends [Kla09, Lemma 1]: `∫ g² dμ ≤ Σ_i ‖∂_i g‖²_{H⁻¹(μ)}` for smooth
  `g ∈ L²(μ)` with `∫ g dμ = 0`, `∂_i g ∈ L²(μ)` and `∫ ∂_i g dμ = 0`. Approximate `g` in `L²(μ)`
  by `Lu_k`, with `L = Δ − ⟪∇V, ∇·⟫` and `u_k` smooth and compactly supported: this density, used
  in [BK] through [CEFM, Lemma 3], follows from MarkovDiffusionOperators Layer 9, since the closure
  of `L` on `C_c^∞(E)` is self-adjoint and ergodic, with kernel the constants. Then write
  `∫ g Lu_k dμ = −Σ_i ∫ ∂_i g ∂_i u_k dμ`, and bound `Σ_i ∫ ‖∇ ∂_i u_k‖² dμ` by `∫ (Lu_k)² dμ`
  through the integrated Bochner formula, the term `∫ ⟪∇²V ∇u_k, ∇u_k⟫ dμ` being nonnegative by
  convexity of `V`;
- the smoothing `μ_δ = μ ∗ γ_δ`, `γ_δ` the centred Gaussian of covariance `δ id`: it has a smooth
  positive log-concave density, the barycenter `m`, and
  `‖x_i − m_i‖_{H⁻¹(μ_δ)} ≤ ‖x_i − m_i‖_{H⁻¹(μ)} + δ`: for `X ~ μ` and `G ~ γ_1` independent and
  `g ∈ C_c^∞(E)`, `𝔼 (X_i + √δ G_i − m_i) g(X + √δ G)` splits into `𝔼 (X_i − m_i) ĝ(X)`, with
  `ĝ = 𝔼 g(· + √δ G)` smooth and bounded with bounded gradient, hence admissible in the
  variational formula of §4.3 after cutoff, and `∫ ‖∇ĝ‖² dμ ≤ ∫ ‖∇g‖² dμ_δ` by Jensen's inequality,
  and `√δ 𝔼 G_i g(X + √δ G) = δ 𝔼 ∂_i g(X + √δ G)` by Gaussian integration by parts;
- apply the first item to `μ_δ` and `g = ‖x − m‖² − ∫ ‖x − m‖² dμ_δ`, for which
  `∂_i g = 2(x_i − m_i)` has `μ_δ`-mean `0`, and let `δ → 0`: the variances converge, by the
  convergence of fourth moments.

*Needs:* §4.3, §1.1; MarkovDiffusionOperators §2.2, §4.2, Layer 9.

**Checks.**
- Standard Gaussian on `ℝⁿ`: `thinShellVar = 2n` while `4 Σ_i ‖x_i‖²_{H⁻¹} = 4n`.
- Centred exponential on `ℝ`, `Y = E − 1`: its Stein kernel is
  `τ(y) = y + 1`, so `‖x‖²_{H⁻¹} = 𝔼 τ(Y)² = 𝔼 E² = 2`, and `Var(Y²) = 9 − 1 = 8 = 4 · 2`: the
  constant `4` is attained.

### 4.5 Semicontinuity and compactly supported approximation

Let `𝓘_n` be the set of isotropic log-concave probability measures on `E`, with the topology of
weak convergence. Prove that `μ ↦ Σ_i ‖x_i‖²_{H⁻¹(μ)}` is lower semicontinuous on `𝓘_n`, from the
variational formula of §4.3 and the continuity of `μ ↦ ∫ (2 x_i g − ‖∇g‖²) dμ` for each
`g ∈ C_c^∞(E)` [KL25, proof of Theorem 1.4]. Prove that every `μ ∈ 𝓘_n` is the weak limit of
compactly supported measures in `𝓘_n`: condition `μ` on the ball of radius `k`, then apply the
affine map making the result isotropic. Prove that moments of order at most `4` converge along
this approximation, and along every weakly convergent sequence in `𝓘_n`.

*Needs:* §1.3, §2.1, §4.3.

## Layer 5: moment measures

**Sources:** Cordero-Erausquin–Klartag [CEK]; Klartag [Kla14]; Berman–Berndtsson [BB];
Chen–Klartag [CK, §2 and Appendix A].

### 5.1 Moment measures

For a convex `ψ : E → ℝ ∪ {+∞}` with `0 < ∫ e^{−ψ} < ∞`, the **moment measure** of `ψ` is the
pushforward of `e^{−ψ} dx` by `∇ψ` (defined almost everywhere). `ψ` is **essentially continuous**
when it is lower semicontinuous and the set of points where it is discontinuous has
`H^{n−1}`-measure zero. Prove that `0 < ∫ e^{−ψ} < ∞` holds if and only if `{ψ < ∞}` is not
contained in a hyperplane and `ψ(x) → ∞` as `‖x‖ → ∞`. Prove that the moment measure of an
essentially continuous `ψ` has barycenter `0` and is not carried by a hyperplane [CEK,
Proposition 1, Lemmas 4–6].

*Needs:* Layer 1; ConvexAnalysisAndDuality §§3.2–3.3.

**Checks.**
- `ψ(x) = ‖x‖²/2` on `ℝⁿ`: the moment measure is `(2π)^{n/2}` times the standard Gaussian.
- `ψ(x) = Σ_i 2 log cosh(x_i/2)` on `ℝⁿ`: `∇ψ(x) = (tanh(x_i/2))_i` and `e^{−ψ} dx` is pushed to
  `2ⁿ` times the Lebesgue measure of the cube `(−1, 1)ⁿ`.
- `ψ(x) = ‖x‖` on `ℝⁿ` (not differentiable at `0`) has moment measure supported by the unit
  sphere: a moment measure need not be absolutely continuous.

### 5.2 Existence and uniqueness

Prove the theorem of Cordero-Erausquin and Klartag [CEK, Theorem 2]: a finite Borel measure `μ`
on `E` with `μ(E) > 0`, barycenter `0` and not carried by a hyperplane is the moment measure of an
essentially continuous convex `ψ`, unique up to translation. Along the way prove the two
inequalities the proof consumes, which no other roadmap supplies:

- the functional Santaló inequality of Artstein-Avidan, Klartag and Milman: if `e^{−ψ}` is
  integrable with barycenter `0`, then `∫ e^{−ψ} ∫ e^{−ψ*} ≤ (2π)^n` [AKM], [CEK, (53)], by the
  route of [Leh, Theorems 2 and 4]: induction on the dimension, splitting by a hyperplane through
  a point chosen from the barycenters of the two halves, with the one-dimensional Prékopa–Leindler
  inequality (Tau Ceti) on each half-line [Leh, Lemma 5]; it uses neither evenness nor the
  Blaschke–Santaló inequality for convex bodies;
- the equality case of Prékopa's inequality in the form [CEK, (17)]: equality holds if and only if
  `u₁*(x) = u₀*(x − x₀) + c` almost everywhere for some `x₀ ∈ E` and `c ∈ ℝ` [Dub, Theorem 12].

Route [CEK, §§3–4]. Uniqueness: `ψ*` is `μ`-integrable [CEK, Proposition 7]; the subgradient form
of Prékopa's inequality, `log ∫ e^{−ψ₀} − log ∫ e^{−ψ₁} ≥ ∫ (ψ₀* − ψ₁*) dμ̄` with `μ̄` the
normalized moment measure of an essentially continuous `ψ₀` [CEK, Theorem 8], applied to two
potentials with the same moment measure and averaged, meets Prékopa's inequality, and the equality
case concludes. Existence: maximize `I_μ(f) = log ∫ e^{−f*} − ∫ f dμ` over `μ`-integrable
`f : E → ℝ ∪ {+∞}` [CEK, Proposition 12], with the compactness package [CEK, Lemmas 14–17]
(functional Santaló, §1.5, a pointwise bound at interior points of the convex hull of the
support, Rockafellar's selection theorem); the maximizer `φ` gives `ψ = φ*` minimizing the
Kantorovich dual problem between `e^{−ψ} dx` and `μ`, its first variation `−∫ b(∇ψ) e^{−ψ} + ∫ b dμ`
vanishes for every compactly supported continuous `b` [BB, Lemma 2.7], and `ψ` is essentially
continuous by [CEK, Proposition 10].

*Needs:* §5.1, §1.5; OptimalTransport §2.4, §5.5; ConvexAnalysisAndDuality §§3.2–3.3.

### 5.3 Stability

Prove [Kla14, Proposition 2.1]: let `(ψ_l)` and `ψ` be finite convex functions on `E`, centred
(`∫ e^{−ψ} = 1` and `∫ x e^{−ψ} dx = 0`, and likewise for each `ψ_l`), whose moment measures are
supported in a fixed compact set; then `ψ_l → ψ` pointwise if and only if their moment measures
converge weakly. Deduce, by convexity, that then at every point `x` where `ψ` is differentiable,
every choice of subgradients `y_l ∈ ∂ψ_l(x)` converges to `∇ψ(x)`, in particular `∇ψ_l(x) → ∇ψ(x)`
whenever these exist: for finite convex functions converging pointwise, `∂ψ_l(x)` eventually lies
in any neighbourhood of `∂ψ(x) = {∇ψ(x)}` [Roc, Theorem 24.5].

*Needs:* §5.2.

### 5.4 The regular class and the Monge–Ampère equation

A log-concave probability measure `μ` with barycenter `0` is **regular** when it has density
`e^{−ρ}` on a bounded open convex set `K` and `0` outside, with `ρ` smooth on `K` and `ρ` and all
its derivatives bounded on `K`; it is **strictly regular** when moreover `∂K` is smooth with
positive Gauss curvature and `∇²ρ ≥ ε₀ id` on `K` for some `ε₀ > 0`. For regular `μ`, normalize
`ψ` by `∫ e^{−ψ} = 1` and write `ν = e^{−ψ} dx`, `H = ∇²ψ` and `φ = ψ*`. Section 5.2 gives only an
essentially continuous potential with values in `ℝ ∪ {+∞}`; finiteness is proved here, for the
regular class. Prove that `ψ` is finite
and smooth on `E`, that `∇ψ : E → K` is a diffeomorphism with inverse `∇φ`, that `ψ − h_K` is
bounded, `h_K` the support function of `K`, and the Monge–Ampère equation
`e^{−ρ(∇ψ(x))} det ∇²ψ(x) = e^{−ψ(x)}` for every `x` [Kla14, (2)–(3)], [BB, Theorem 1.1,
Corollary 2.20]. Prove along the way Caffarelli's theorem in Dirichlet form [BB, Theorem 2.24]:
a convex Aleksandrov solution `u` of `MA(u) = g dx` on a bounded open convex set `Ω`, continuous on
the closure with `u = 0` on `∂Ω` and `1/C ≤ g ≤ C`, is strictly convex and `C^{1,α}_loc` in `Ω`.
Route:

- Caffarelli's localization theorem [Caf90], [DPF, Proposition 2.17], a target of this section:
  if `λ ≤ MA(u)/dx ≤ 1/λ` on a convex set `Ω` and an affine `ℓ` supports `u` at a point of `Ω`,
  then the contact set `W = {u = ℓ}`, if it has more than one point, has no extreme point in `Ω`;
- strict convexity: otherwise the extreme points of the compact convex set `W̄` lie on `∂Ω`, where
  `ℓ = u = 0`, so `ℓ = 0` on `W̄`; then `u`, convex and `≤ 0` on `Ω`, vanishes at a point of `Ω`,
  so `u ≡ 0`, against `MA(u) ≥ dx/C`;
- `C^{1,α}_loc`: the compactness of normalized solutions and the cone estimate
  [DPF, Theorem 2.16, Lemma 2.18], on sections normalized by the affine and John normalization of
  OptimalTransport §6.8, give a universal modulus of strict convexity and then the Hölder bound on
  `∇u` [DPF, Theorem 2.14].

Route [BB, proof of Theorem 1.1, Steps 3–4]: `ψ` is essentially continuous by §5.2, so, its
subgradients lying in the bounded set `K̄`, it is finite and Lipschitz on `E`; it is an Aleksandrov
solution of `MA(ψ) = e^{ρ(∇ψ) − ψ} dx`, by Tau Ceti
`mongeAmpereMeasure_eq_withDensity_inv_of_convex` applied with source `ν`, convex target `K` and
subgradient image in `K̄`; on each sublevel set `{ψ < R}`, a bounded convex set on whose boundary
`ψ − R` vanishes, this density lies between two positive constants, so `ψ` is strictly convex and
`C^{1,α}` there by Caffarelli's theorem; hence `ψ` is of Legendre type and `∇ψ` is a bijection of
`E` onto `int dom ψ*`, an open convex subset of `K̄` of full `μ`-measure, hence equal to `K`
(ConvexAnalysisAndDuality §4.3); the density is then Hölder continuous, so `ψ` is `C^{2,α}`, and the
bootstrap of OptimalTransport §6.9 gives smoothness. Finally `φ = ψ*` is smooth on `K` with
`∫_K ‖∇φ‖^p dy ≤ sup_K e^{ρ} ∫ ‖x‖^p e^{−ψ(x)} dx < ∞`, so Morrey's inequality on the bounded convex
set `K` (Tau Ceti `enorm_sub_setAverage_le_of_convex_of_finrank_lt`, `p > n`) bounds `φ` on `K`, and
`|ψ − h_K| ≤ sup_K |φ|` [BB, Proposition 2.22].

*Needs:* §5.2; OptimalTransport §6.8, §6.9; ConvexAnalysisAndDuality §4.3; Tau Ceti
`mongeAmpereMeasure_eq_withDensity_inv_of_convex`,
`enorm_sub_setAverage_le_of_convex_of_finrank_lt`.

### 5.5 Bounded Hessian for strictly regular measures

Prove [Kla14, Proposition 3.1, Remark 3.5]: for strictly regular `μ`, `‖∇²ψ(x)‖ ≤ 4/ε₀` for every
`x ∈ E`. Route: the maximum principle for second differences of `ψ` along the Monge–Ampère equation,
as in Caffarelli's contraction theorem, with [Kla14, Lemmas 3.2–3.3, Corollary 3.4] ensuring that
the supremum is attained.

*Needs:* §5.4.

### 5.6 The weighted manifold

For regular `μ`, define the weighted manifold `(E, H, ν)`, its Laplacian
`Lu = Σ ψ^{ij} u_{ij} − Σ (∂_i ρ ∘ ∇ψ) u_i` (with `(ψ^{ij}) = H⁻¹`) and `Γ(u, v) = ⟪H⁻¹ ∇u, ∇v⟫`,
and prove the integration by parts `∫ (Lu) v dν = −∫ Γ(u, v) dν` for smooth `u, v` one of which has
compact support [CK, (9)]. Prove the cutoff lemma [CK, Lemma A.1], which needs only `Lψ` bounded
above, that is `K` and `∇ρ` bounded, and [CK, Lemma A.2]: smooth `G, S` with `0 ≤ G ≤ B`, `S ≥ 0`,
`LG = 2(S − G)` and `Γ(G) ≤ 4BS` have `S ∈ L¹(ν)` and `∫ LG dν = 0`. Prove the identities
`∫ ψ_{ij} dν = ∫ ψ_i ψ_j dν` and, when the third derivatives are `ν`-integrable and `H` bounded,
`∫ ψ_{ijk} dν = ∫ ψ_{ij} ψ_k dν` and `∫ ψ_i ψ_j ψ_k dν = 2 ∫ ψ_{ijk} dν` [CK, Lemma A.3]; hence
`∫ H dν = Cov(μ)`, which is `id` when `μ` is isotropic.

Prove the sharp Poincaré inequality for `ν` on the weighted form domain [CK, (8) and Lemma A.1],
which is the Brascamp–Lieb inequality for the potential `ψ`: for every smooth bounded `u` on `E`,
`Var_ν(u) ≤ ∫⁻ Γ(u) dν = ∫⁻ ⟪H⁻¹ ∇u, ∇u⟫ dν`, the right side a lower integral in `[0, ∞]`.
When it is finite, prove also that `u` is in the domain of the closure of the form
`∫ Γ(u, v) dν` on `C_c^∞(E)`, with energy `∫ Γ(u) dν`. Route: `H` is positive definite at every
point, by convexity and the Monge–Ampère equation of §5.4, and `e^{−ψ}` is integrable, so `ν` is a
Gibbs measure with potential `ψ` in the sense of MarkovDiffusionOperators Layer 11, whose
Brascamp–Lieb inequality holds for smooth `f` with `f, ‖∇f‖ ∈ L²(ν)`, in particular for
`f ∈ C_c^∞(E)`. Apply it to `χ_R u ∈ C_c^∞(E)`, with the cutoffs `χ_R = η(ψ/R)` of [CK, Lemma A.1],
which satisfy `0 ≤ χ_R ≤ 1`, `χ_R → 1` everywhere and `∫ Γ(χ_R) dν ≤ C A/R` with
`A = max(0, n − inf_{y ∈ K} ⟪∇ρ(y), y⟫)`. By
`Γ(χ_R u) ≤ (1 + ε) Γ(u) + (1 + 1/ε) ‖u‖²_∞ Γ(χ_R)` for `ε > 0`, the energies of `χ_R u` have
`lim sup` at most `∫⁻ Γ(u) dν`, and `Var_ν(χ_R u) → Var_ν(u)` by dominated convergence; this
gives the variance inequality. For the form domain, assume `∫⁻ Γ(u) dν < ∞` and show that
`χ_R u → u` in the form norm. Indeed, `(1 − χ_R) u → 0` in `L²(ν)` by dominated convergence, and
`∫ Γ((1 − χ_R) u) dν ≤ 2 ∫ (1 − χ_R)² Γ(u) dν + 2 ‖u‖²_∞ ∫ Γ(χ_R) dν → 0`, the first term by
dominated convergence and the second by the bound `C A/R`. So `(χ_R u)` is Cauchy for the form
norm, its limit `u` is in the closed form domain, and the energies `∫ Γ(χ_R u) dν` converge to
`∫ Γ(u) dν`. Prove its
image under `∇ψ`, the sharp Poincaré inequality for `μ` [CK, (7)],
`Var_μ(f) ≤ ∫⁻_K ⟪(∇²φ)⁻¹ ∇f, ∇f⟫ dμ` for smooth bounded `f` on `K`, with equality for affine `f`.

*Needs:* §§5.4–5.5; MarkovDiffusionOperators Layer 11.

## Layer 6: the sharp thin-shell inequality

**Sources:** Chen–Klartag [CK, §§3–4].

### 6.1 Tensor identities

For regular `μ`, prove [CK, Lemma 3.1]: `LH + H = A + Q` with
`A = H (∇²ρ ∘ ∇ψ) H ⪰ 0` and `Q_{ij} = Tr(H⁻¹ ∂_i H H⁻¹ ∂_j H) ⪰ 0`, by differentiating the
logarithm of the Monge–Ampère equation twice. Prove [CK, Lemma 3.2]: in a basis diagonalizing
`H(x)` with eigenvalues `λ_a`, `L Tr(H²) = 2(−Tr(H²) + d₂ + a₂ + q₂)` with
`d₂ = Σ ψ_{aij}²/λ_a`, `a₂ = Tr(HA)` and `q₂ = Σ λ_a ψ_{aij}²/(λ_i λ_j)`. Prove the
symmetrization identity [CK, Lemma 3.5]:
`q₂ − d₂ = (1/6) Σ_{a,i,j} ψ_{aij}²/(λ_a λ_i λ_j) · ((λ_a − λ_i)² + (λ_i − λ_j)² + (λ_j − λ_a)²)`,
an identity for a symmetric 3-tensor and positive reals, so `q₂ ≥ d₂`.

*Needs:* §5.4, §5.6.

**Checks.**
- On `ℝ` with `ψ(t) = e^t − t`, `H = e^t` and the single third derivative is `e^t`: `d₂ = q₂ = e^t`,
  as the identity predicts when all eigenvalues are equal.

### 6.2 The bound on `∫ ‖H‖²`

For strictly regular isotropic `μ`, prove [CK, Lemmas 3.3–3.4, Theorem 1.5]: `d₂`, `a₂` and `q₂`
are `ν`-integrable, `N₂ = D₂ + A₂ + Q₂` with `N₂ = ∫ Tr(H²) dν` and `D₂, A₂, Q₂` the integrals of
`d₂, a₂, q₂`, `N₂ − n ≤ D₂`, and therefore `∫ ‖H‖²_{HS} dν ≤ 2n`. The boundedness of `H` comes
from §5.5 and is used only for integrability; the bound `2n` does not depend on it. The
integrability of `d₂, a₂, q₂` and `N₂ = D₂ + A₂ + Q₂` come from [CK, Lemma A.2] of §5.6, with
`G = Tr(H²)`, bounded by §5.5, and `S = d₂ + a₂ + q₂` [CK, Lemma 3.3]. For `N₂ − n ≤ D₂`
[CK, Lemma 3.4], the entries `H_ij` are smooth and bounded (§5.5), and their weighted energies
satisfy `Σ_{i,j} ∫ Γ(H_ij) dν = ∫ d₂ dν = D₂ < ∞`. So each `H_ij` is in the weighted form domain
of §5.6, and the sharp Poincaré inequality there gives `Var_ν(H_ij) ≤ ∫ Γ(H_ij) dν`. Summing over
`i, j`, with `∫ H dν = id`, gives `N₂ − n = ∫ ‖H − id‖²_{HS} dν ≤ D₂`. The ordinary gradient of
`H_ij` need not be shown to be in `L²(ν)`; it is in fact, since
`‖∇H_ij‖² ≤ ‖H‖_∞ Γ(H_ij)`, but the route does not use this.

*Needs:* §6.1, §§5.5–5.6.

**Checks.**
- On `ℝ` with `ψ(t) = e^t − t` (the moment map of the centred exponential law, outside the
  regular class), `∫ H² dν = 𝔼 E² = 2` for `E` standard exponential: the bound `2n` is attained.

### 6.3 The Stein kernel and the `H⁻¹` bound

For strictly regular isotropic `μ`, let `τ = H ∘ ∇φ` on `K`. Prove the Stein identity
`∫ y_i g dμ = Σ_j ∫ τ_{ij} ∂_j g dμ` for `g ∈ C_c^∞(E)` [CK, (23)], deduce
`Σ_i ‖x_i‖²_{H⁻¹(μ)} ≤ ∫ ‖τ‖²_{HS} dμ = ∫ ‖H‖²_{HS} dν ≤ 2n` [CK, §4], and, from
`T_{ijk} = 2 ∫ (H_{ij} − δ_{ij}) ψ_k dν` [CK, Lemma 3.7] and Bessel's inequality for the
orthonormal family `(ψ_k)` of `L²(ν)`, `Σ_{i,j,k} (𝔼 X_i X_j X_k)² ≤ 4 (N₂ − n) ≤ 4n`.

*Needs:* §6.2, §4.3.

### 6.4 The general case

Prove [CK, Theorems 1.1, 1.2 and 1.4] for every isotropic log-concave `μ` on `E`:
`Σ_i ‖x_i‖²_{H⁻¹(μ)} ≤ 2n`, `thinShellVar μ ≤ 8n` and `Σ_{i,j,k} (𝔼 X_i X_j X_k)² ≤ 4n`, with
equality in all three for independent centred exponential coordinates. Route: let `μ_{δ,ε,R}`
have density proportional to `1_{B(0,R)}(x) e^{−ε‖x‖²/2} (μ ∗ γ_δ)(x)`, `γ_δ` the centred Gaussian
of covariance `δ id`, and let `μ̃_{δ,ε,R}` be its image under the affine map making it isotropic.
Prove that `μ̃_{δ,ε,R}` is strictly regular: `μ ∗ γ_δ` has a smooth positive log-concave density, so
`ρ = −log(e^{−ε‖x‖²/2} (μ ∗ γ_δ)) + const` is smooth on a neighbourhood of the closed ball, with
bounded derivatives on the ball and `∇²ρ ≥ ε id`; and an affine bijection `T` maps the ball to an
ellipsoid, whose boundary is smooth with positive Gauss curvature, and `ρ ∘ T⁻¹` has Hessian at
least `ε ‖T‖^{−2} id`. Prove that the moments of order at most `4` of `μ_{δ,ε,R}` converge to those
of `μ` as `δ, ε → 0` and `R → ∞`, by the generalized dominated convergence theorem (its
unnormalized density is at most that of `μ ∗ γ_δ`, and the moments of `μ ∗ γ_δ` converge to those
of `μ`); hence the normalizing affine maps
converge to the identity, `μ̃_{δ,ε,R} → μ` weakly, and its moments of order at most `4` converge.
Then §4.4 applied to `μ̃_{δ,ε,R}` gives its thin-shell bound, which
passes to the limit with the fourth moments; §4.5 passes the `H⁻¹` bound to the limit, and the
convergence of third moments passes the tensor bound.

*Needs:* §6.3, §§4.4–4.5, §1.1.

**Checks.**
- In dimension `1`, the uniform law on `[−√3, √3]` has `thinShellVar = 4/5 ≤ 8`, and the centred
  exponential has `9 − 1 = 8`.

### 6.5 Convex bodies and the simplex

Prove the cone construction [CK, Lemma 4.2]: for `X` isotropic and uniform on a convex body in `ℝⁿ`,
`k = n + 1` and `G` independent of `X` with the Gamma law of parameter `k`, the vector
`Y = (G X/√(k(k+1)), (G − k)/√k)` in `ℝ^k` is isotropic and log-concave, with
`thinShellVar Y = (k+3)/(k(k+1)) · ((k+2) thinShellVar X + 4k²)` and
`‖T(Y)‖²_{HS} = (k+2)²/(k(k+1)) · ‖T(X)‖²_{HS} + 12 − 8/k`. Deduce [CK, Corollary 1.3]: for `X`
isotropic and uniform on a convex body in `ℝⁿ`, `thinShellVar X ≤ 4n(n+1)²/((n+3)(n+4))` and
`‖T(X)‖²_{HS} ≤ 4n(n−1)(n+2)/(n+3)²`, with equality for the uniform measure of a regular simplex,
made isotropic by an affine map.

*Needs:* §6.4.

**Checks.**
- `n = 1`: the bound is `4 · 4/(4 · 5) = 4/5`, the value for the uniform law on `[−√3, √3]`, and
  the tensor bound is `0`, the third moment of a symmetric law.

## Layer 7: the slicing theorem

**Sources:** Klartag–Lehec's lecture notes [KLn, Theorem 84 and Lemmas 86–88], after Eldan–Klartag
[EK, §§2–3]; Giannopoulos–Paouris–Vritsiou [GPV]; Klartag [Kla06].

### 7.1 The log-Laplace transform

For a compactly supported probability measure `μ` on `E` not carried by a hyperplane, define
`Λ_μ(ξ) = log ∫ e^{⟪ξ, x⟫} dμ` and the tilts `μ_ξ ∝ e^{⟪ξ, x⟫} μ`, and prove that `Λ_μ` is smooth
and strictly convex on `E`, with `∇Λ_μ(ξ)` the barycenter of `μ_ξ`, `∇²Λ_μ(ξ) = Cov(μ_ξ)` and
`∇³Λ_μ(ξ)` the third central moment tensor of `μ_ξ` [KLn, Lemma 86]. Deduce that `∇Λ_μ` is
injective with values in the convex hull of the support of `μ`, and the change of variables
`volume (∇Λ_μ(A)) = ∫_A det ∇²Λ_μ(ξ) dξ` for Borel `A ⊆ E`.

*Needs:* §1.1.

**Checks.**
- `μ` uniform on `[−1, 1]`: `Λ(ξ) = log(sinh ξ / ξ)` and `Λ′(ξ) = coth ξ − 1/ξ`, which increases
  from `−1` to `1`, inside the convex hull `[−1, 1]` of the support.

### 7.2 The Hessian metric and its balls

Equip `E` with the Riemannian metric `g_μ(ξ) = ∇²Λ_μ(ξ)` and the function
`F_μ(ξ) = log det ∇²Λ_μ(ξ) − log det Cov(μ)`, and prove that a translation of `μ` leaves
`(g_μ, F_μ)` unchanged, that a tilt `μ_η` corresponds to the translation of `(g_μ, F_μ)` by
`η`, and that a linear bijection of `μ` transports `(g_μ, F_μ)`, in both cases up to an additive
constant in `F`. Prove for compactly supported log-concave `μ` on `E` of dimension `n`, not
carried by a hyperplane, as in §7.1, so that `Λ_μ` is finite and smooth on all of `E`:

- the gradient bound `(∇²Λ_μ)^{−1} ∇F_μ · ∇F_μ ≤ n σ̲_n²` on `E` [KLn, Lemma 87]: at `ξ = 0` for
  isotropic `μ`, `∂_v F_μ(0) = 𝔼 ⟪X, v⟫ ‖X‖² ≤ √n σ̲_n` for unit `v`, and the invariances move
  the bound to every point, since every tilt of `μ` is log-concave (§1.1) and compactly supported;
- the ball inclusion [KLn, Lemma 88]: if `μ` has barycenter `0`, the segment `[0, y]` has
  `g_μ`-length at most `(log 2 · Λ_μ(2y))^{1/2}`, so `½ {Λ_μ ≤ r} ⊆ B_g(0, √r)` for `r > 0`.

The compact support is what §7.4 needs: there `μ` is the uniform measure of a convex body. For a
general log-concave `μ`, `Λ_μ` may be infinite: for the centred exponential law on `ℝ`,
`Λ(ξ) = −ξ − log(1 − ξ)` for `ξ < 1` and `Λ(ξ) = +∞` for `ξ ≥ 1`. [KLn, Lemmas 86–88] then work on
the open convex set `Ω = {Λ_μ < ∞}`; that version is not a target here.

*Needs:* §7.1, §4.1, §1.1.

**Checks.**
- Standard Gaussian (outside the compactly supported class, but `Λ(ξ) = ‖ξ‖²/2` is finite on
  `E`): `g = id`, `F = 0`,
  `σ̲ = 0` for it, and `{Λ ≤ r}/2` is the ball of radius `√(r/2) ≤ √r`.

### 7.3 The Bourgain–Milman inequality

Prove the Bourgain–Milman inequality by the convex-geometric route of Giannopoulos, Paouris and
Vritsiou [GPV, Theorem 3.3]: there is a universal `c > 0` such that every convex body `K` in `E` of
dimension `n` with `0` in its interior satisfies `(volume K · volume K°)^{1/n} ≥ c/n`, where
`K° = {y : ⟪x, y⟫ ≤ 1 for all x ∈ K}` is Tau Ceti's one-sided polar `TauCeti.convexPolar` for the
inner product. For convex bodies `A`, `B`, write `N(A, B)` for
the least number of translates of `B` covering `A`, and, for an integrable log-concave `f` with
`f(0) > 0` and `p > 0`, `K_p(f) = {x : p ∫₀^∞ f(rx) r^{p−1} dr ≥ f(0)}`, so that `K_f` of §2.3 is a
dilate of `K_{n+2}(f)`. Prove along the way:

- for an isotropic convex body, `K − K ⊆ c n L_K B_E`: for `n ≥ 2` and a unit `θ`, the density
  `g` of `⟪X, θ⟫`, `X` uniform on `K`, satisfies `g(0) ≥ e^{−1} sup g` and
  `sup g ≥ 1/(√12 L_K)` (§1.4), and `g(t) ≥ g(0)(1 − t/b)^{n−1}` on `[0, b]`, `b` the support
  function in direction `θ`, by the Brunn–Minkowski inequality; `∫ g ≤ 1` then gives
  `b ≤ n/g(0) ≤ e√12 n L_K`;
- the covering estimates [GPV, Lemma 2.1, Remark 2.2]: for isotropic `K`,
  `log N(K − K, t B_E) ≤ c n^{3/2} L_K / t` for `t > 0`, through the probability measure of density
  `e^{−p_K(x)}/(n! volume K)`, `p_K` the gauge of `K`, Markov's inequality and a maximal separated
  set; the duality of covering numbers [GPV, Lemma 2.3], from the inclusion
  `B_E ⊆ (t/2) K° + (2/t) K`; and the volume bound `volume conv(K ∪ L) ≤ 3e n b N(L, K) volume K`
  for symmetric `K`, `b ≥ 1` and `L ⊆ bK` [GPV, Lemma 2.4];
- [GPV, Proposition 3.1]: for every convex body `K` with `0` in its interior,
  `4 (volume K)^{1/n} (volume nK°)^{1/n} ≥ (volume (K − K))^{1/n} (volume n(K − K)°)^{1/n} ≥ c/L_K`,
  the first inequality from the Rogers–Shephard inequality and `(K − K)° ⊆ K°`; the middle term is
  invariant under translations of `K`, so the second inequality holds for every convex body;
- Klartag's convex perturbation [Kla06, Lemma 2.8]: for a log-concave `f` on a convex body `K` with
  `sup f ≤ mⁿ inf f`, a convex body `T` and a point `x₀` with
  `m^{−1}(T − x₀) ⊆ K − x₀ ⊆ m(T − x₀)` and `c₁ L_f ≤ L_T ≤ c₂ L_f`; route: after translating the
  barycenter of `f` to `0`, take `T = K_{n+1}(f)`, which is convex for every log-concave `f` with
  `f(0) > 0`, not only even ones [Kla06, Theorem 2.2], by Ball's one-dimensional inequality
  [Kla06, Lemma 2.1] (§2.3); use `K_{n+1}(1_K) = K` and the comparison of `K_p(f)` and `K_p(g)`
  through `sup f/g` [Kla06, Lemmas 2.3–2.4], §1.5, and the one-dimensional computation of
  [Kla06, Lemmas 2.6–2.7], which passes from first to second moments by §1.3;
- [GPV, Proposition 3.2]: for symmetric `K` and `ε ∈ (0, 1)`, a convex body `T` and a point with
  `(1 + ε)^{−1} T ⊆ K + x ⊆ (1 + ε) T` and `L_T ≤ c (ε n (volume K · volume K°)^{1/n})^{−1/2}`, by
  choosing a tilt `μ_ξ` of the uniform measure of `K` with small `det Cov(μ_ξ)`, through the
  transport of the measure of density `det ∇²Λ` onto `K` by `∇Λ` (§7.1, [Kla06, Lemmas 3.1–3.2]),
  and applying the previous item to its density.

Then conclude as in [GPV, proof of Theorem 3.3]: for symmetric `K`, the last item with `ε = 1/2`
gives `T` with `(2/3)(T − T) ⊆ 2K ⊆ (3/2)(T − T)`, and the second inequality of the third item,
applied to `T`, gives
`n (volume K · volume K°)^{1/n} ≥ c/L_T ≥ c′ (n (volume K · volume K°)^{1/n})^{1/2}`; the general
case follows from the first inequality of the third item.

*Needs:* §7.1, §1.3, §1.4, §1.5, §2.2, §2.3, §3.1; MeanWidthAndCauchyFormulas §2.2;
Tau Ceti `convexPolar` and `volume_rpow_add_volume_rpow_le`.

**Checks.**
- The cube `[−1, 1]ⁿ` has polar the cross-polytope, and `volume K · volume K° = 4ⁿ/n! ≥ (4/n)ⁿ`.

### 7.4 The isotropic constant is bounded

Prove `L_K ≤ C σ̲_n` for every convex body `K` in `ℝⁿ`, with a universal `C`, as in [KLn,
Theorem 84] (stated there with `sup_μ (thinShellVar μ / n)^{1/2}` in place of `σ̲_n`) and [EK,
Inequality 1.1 and the remark after Lemma 1.3].
Route [KLn, proof of Theorem 84]: apply an affine map making the uniform probability measure `μ`
of `K` isotropic, so that `volume K = L_K^{−n}`, and let `r = n/σ̲_n²`. By §7.2,
`F_μ(0) = 0` and `|F_μ| ≤ √n σ̲_n · √r = n` on `B_g(0, √r)`, so `det ∇²Λ_μ ≥ e^{−n}` there, and §7.1
gives `volume K ≥ e^{−n} volume B_g(0, √r) ≥ e^{−n} 2^{−n} volume {Λ_μ ≤ r}`. Since `Λ_μ ≤ r` on
`r K°`, §7.3 gives `(volume {Λ_μ ≤ r})^{1/n} ≥ r (volume K°)^{1/n} ≥ c r L_K / n`. Hence
`L_K^{−1} ≥ c L_K / σ̲_n²`. Deduce `L_n ≤ C σ̲_n` through §2.3, and, with §6.4 and §4.1,
`σ̲_n ≤ √8` and the slicing theorem: `L_n ≤ C` for a universal `C` and every `n`, in each of the
four forms of §3.2.

*Needs:* §§7.1–7.3, §2.3, §3.2, §6.4, §4.1.

### 7.5 The isomorphic Busemann–Petty problem

Prove the corrected form of the Busemann–Petty problem, which Milman and Pajor derive from a
bound on `L_n` in the centrally symmetric case [MP]: there is a universal
`C` such that, for `n ≥ 2` and convex bodies `K`, `T` in `E` with barycenter `0` satisfying
`vol_{n−1}(K ∩ θ^⊥) ≤ vol_{n−1}(T ∩ θ^⊥)` for every unit `θ`, `volume K ≤ C volume T`. Route:
write `K = A K₀` and `T = B T₀` with `A`, `B` linear and `K₀`, `T₀` of volume `1` in isotropic
position (§2.1); for a unit `θ`,
`vol_{n−1}(K ∩ θ^⊥) = |det A| vol_{n−1}(K₀ ∩ u^⊥) / ‖Aᵀθ‖` with `u = Aᵀθ/‖Aᵀθ‖`, so Hensley's
theorem (§3.1) gives `vol_{n−1}(K ∩ θ^⊥) ≥ |det A| / (e√12 L_K ‖Aᵀθ‖)`, and likewise
`vol_{n−1}(T ∩ θ^⊥) ≤ |det B| / (L_T ‖Bᵀθ‖)`. The hypothesis then bounds
`sup_θ ‖Bᵀθ‖/‖Aᵀθ‖ = ‖Bᵀ A^{−ᵀ}‖_op`, which is at least `(|det B|/|det A|)^{1/n}`, and gives
`(volume K / volume T)^{(n−1)/n} ≤ e√12 L_K / L_T`; conclude by §7.4 for `L_K` and §2.2 for `L_T`.

*Needs:* §2.1, §2.2, §3.1, §7.4.

**Checks.**
- For `n = 1` the hypothesis holds for every pair of centred intervals, with sections of
  `0`-dimensional measure `1`, and the conclusion fails: hence `n ≥ 2`.
- For `K = T` the route gives `1 ≤ e√12`, consistent; for `K = λT` with `λ > 0` the hypothesis
  reads `λ^{n−1} ≤ 1`, and indeed `volume K = λⁿ volume T ≤ volume T`.

## Layer 8: the central limit theorem for convex bodies

**Sources:** Fresen [Fre]; Klartag [Kla07a, §2]; Nazarov–Sodin–Volberg [NSV];
Klartag–Lehec [KL25, Corollary 1.3].

### 8.1 Lipschitz dependence of the marginals on the direction

For isotropic log-concave `μ` on `E` and `θ ∈ S_E`, let `M(θ, t) = μ{x : ⟪x, θ⟫ ≤ t}`. Prove that
there are universal `C, c > 0` with `|M(θ₁, t) − M(θ₂, t)| ≤ C e^{−c|t|} ‖θ₁ − θ₂‖` for all
`θ₁, θ₂ ∈ S_E` and `t ∈ ℝ` [Fre, §3, proof of Theorem 2], [Kla07a, Proposition 2.3], by
projecting onto `span{θ₁, θ₂}`; prove for this the decay `f(x) ≤ C e^{−c‖x‖}` of every isotropic
log-concave density `f` on a plane, with universal `C, c > 0`; and
`|M(θ, t) − M(θ, s)| ≤ |t − s|` [Kla07a, (5)].

*Needs:* §1.1, §1.4.

### 8.2 Marginals of the sphere

Prove that for `U` uniform on the sphere of radius `√n` in `ℝⁿ` and every unit `θ`,
`d_K(⟪U, θ⟫, Φ) ≤ C/√n`. For `n ≥ 2`, use the explicit density `c_n (1 − s²/n)^{(n−3)/2}` of
`⟪U, θ⟫` on `(−√n, √n)`. For `n = 1`, the sphere is `{−1, 1}`, the law of `⟪U, θ⟫` is atomic, and
the bound follows from `d_K ≤ 1` with `C ≥ 1`.

*Needs:* Mathlib `ProbabilityTheory.gaussianReal`.

**Checks.**
- `n = 3`: `⟪U, θ⟫` is uniform on `[−√3, √3]`, at Kolmogorov distance `≈ 0.0572` from `Φ`,
  consistent with `C/√3`.

### 8.3 Thin shell implies Gaussian marginals

Prove [Fre, Theorem 2]: there are universal `C, c > 0` such that, if `μ` is isotropic and
log-concave on `E` and `μ{x : |‖x‖/√n − 1| > ε} < ε`, then
`σ_E{θ : d_K(M(θ, ·), Φ) > Cε} ≤ C √n exp(−c n ε²)`. Route: concentration on the sphere for the
Lipschitz functions `θ ↦ M(θ, t)` of §8.1 at `⌈1/ε⌉` levels `t`, monotonicity in `t`, and the
comparison of the average `∫ M(θ, t) dσ_E(θ)`, the law of `‖X‖ ⟪U, θ⟫/√n`, with `Φ` by §8.2.

*Needs:* §§8.1–8.2; Tau Ceti
`LipschitzWith.measureReal_uniformSphereMeasure_setOf_le_abs_sub_integral_le`.

### 8.4 The central limit theorem with the rate `n^{−1/3}`

Prove: there are universal `C, c > 0` such that for every isotropic log-concave `μ` on `E`,
`σ_E{θ : d_K(M(θ, ·), Φ) > C n^{−1/3}} ≤ C √n exp(−c n^{1/3})`. Route: §6.4 and Chebyshev's
inequality give `μ{|‖x‖/√n − 1| > ε} ≤ μ{|‖x‖² − n| > εn} ≤ 8/(ε² n)`, below `ε` for
`ε = 3 n^{−1/3}`; then §8.3.

*Needs:* §8.3, §6.4.

### 8.5 The rate `(log n)²/√n`

Prove the dimension-free distribution inequality for polynomials of Nazarov, Sodin and Volberg
[NSV, §§1–2], for log-concave probability measures. No roadmap and no pinned library supplies the
localization step, so it is a target here, in the deterministic form of [NSV, §1]. The rate
`n^{−1/3}` of §8.4 does not use this section.

- the needle decomposition [NSV, §1]: a convex set is a `γ`-needle when it lies in the
  `γ`-neighbourhood of a line. Let `F ⊆ E` be compact convex with nonempty interior, `p` a
  log-concave density with `0 < ∫_F p`, `Ẽ ⊆ F` closed, `α = ∫_Ẽ p / ∫_F p` and `δ > 0`. There are
  finitely many compact convex `8δ`-needles `F_j`, with pairwise disjoint interiors, covering `F`
  and with `∫_{Ẽ ∩ F_j} p = α ∫_{F_j} p` for every `j`. Route: by compactness of the set of
  `2`-planes meeting `F`, there are `(n − 2)`-planes `M_1, …, M_N` whose transversal
  intersections with every `2`-plane `P` meeting `F` form a `2δ`-net of `P ∩ F`. At step `k`,
  bisect each piece by a hyperplane containing `M_k`. Its unit normal ranges over a circle, and
  the intermediate value theorem for `v ↦ ∫_{Ẽ ∩ F⁺(v)} p − α ∫_{F⁺(v)} p`, which changes sign
  under `v ↦ −v`, keeps the ratio `α`. Finally, no piece contains a disc of radius `2δ` in a
  `2`-plane, which forces the `8δ`-needle property, by the triangle argument of [NSV, §1];
- the one-dimensional lemma [NSV, §1 and Appendix]: for an interval `I`, a log-concave
  `f : I → [0, ∞)` not vanishing inside `I`, a measurable `E ⊆ I` and `λ > 1`, the core
  `E_{λ,I} = {x ∈ E : |E ∩ J| ≥ (1 − 1/λ)|J| for every interval x ∈ J ⊆ I}` satisfies
  `∫_{E_{λ,I}} f / ∫_I f ≤ (∫_E f / ∫_I f)^λ`;

- the one-dimensional Remez inequality: for a real polynomial `P` of degree `d`, an interval `J`
  and a measurable `E ⊆ J` of positive length, `max_J |P| ≤ (A|J|/|E|)^d sup_E |P|` with a
  universal `A` (`A = 2e` by Lagrange interpolation at `d + 1` points of `E`);
- the geometric Kannan–Lovász–Simonovits lemma: for a log-concave probability measure `μ`, a
  closed `𝓔 ⊆ E` and `λ > 1`, the set `𝓔_λ` of `x ∈ 𝓔` such that every segment `J ∋ x` has
  `|J ∩ 𝓔| ≥ (1 − 1/λ)|J|` satisfies `μ(𝓔_λ) ≤ μ(𝓔)^λ` [NSV, §1 and its Remark]. Route: first,
  for a compact convex `F` in place of `E`, with `μ(F) > 0`, prove
  `μ(𝓔_{λ,F}) ≤ (μ(𝓔)/μ(F))^λ μ(F)`. In dimension `1`, `F` is an interval and the log-concave
  density `p` of `μ` is positive exactly on an open interval `I′`, and `0` outside its closure.
  Since `𝓔_{λ,F} ∩ I′ ⊆ (𝓔 ∩ I′)_{λ,I′ ∩ F}`, the one-dimensional lemma on `I′ ∩ F`, where `p`
  does not vanish inside, gives the bound. In dimension `n ≥ 2`,
  apply the needle decomposition to the closed `16δ`-neighbourhood `Ẽ` of `𝓔` in `F`. Skip the
  needles `F_j` with `μ(F_j) = 0`, which contribute nothing. On a needle `F_j` with `μ(F_j) > 0`,
  with `L_j` its line and `P_j` the orthogonal projection onto `L_j`, replace `𝓔 ∩ F_j` by the
  larger cylinder `G_j = F_j ∩ P_j^{−1}(P_j(𝓔 ∩ F_j)) ⊆ Ẽ ∩ F_j`, where `P_j(𝓔 ∩ F_j)` is compact.
  Its core contains `F_j ∩ 𝓔_{λ,F}` and lies in the cylinder over the one-dimensional core of
  `P_j(𝓔 ∩ F_j)` in `I_j = P_j F_j` [NSV, §1, Claim]. The image of `p · 1_{F_j}` under `P_j` has a
  log-concave density `f_j` on `I_j`, by Prékopa's theorem (Tau Ceti
  `TauCeti.LogConcave.lintegral_prod_right`). Since `f_j` is log-concave and not `0`, it is positive
  exactly on an interval `I′_j ⊆ I_j` and vanishes outside, up to its endpoints. A point of
  `I′_j` in the core relative to `I_j` is in the core relative to `I′_j`, since every interval in
  `I′_j` lies in `I_j`. The one-dimensional lemma on `I′_j`, where `f_j` does not vanish inside,
  then gives `μ(F_j ∩ 𝓔_{λ,F}) ≤ (μ(G_j)/μ(F_j))^λ μ(F_j) ≤ α^λ μ(F_j)`. Sum over `j`, let `δ → 0`,
  and use that `𝓔` is closed. Then pass from `F` to `E`: take `F` a closed ball of radius `R`,
  note `𝓔_λ ∩ F ⊆ (𝓔 ∩ F)_{λ,F}`, and let `R → ∞`;
- the comparison lemma and the distribution inequality: for a polynomial `P` of degree `d` on `E`
  and `M(P)` with `μ{|P| ≥ M(P)} = 1/e`, `μ{|P| > (Aλ)^d M(P)} ≤ e^{−λ}` for every `λ > 1`.

Deduce, with `P = ‖x‖² − n`, `M(P) ≤ √e ‖P‖_{L²(μ)}` and §6.4,
`μ{|‖x‖² − n| ≥ s√n} ≤ C exp(−c √s)` for isotropic log-concave `μ` and `s > 0` [KL25,
Corollary 1.3], and the central limit theorem with the rate `C (log n)²/√n` outside a set of
directions of measure at most `C √n exp(−c (log n)⁴)`, by §8.3.

*Needs:* §8.3, §6.4, §1.1; Tau Ceti `TauCeti.LogConcave.lintegral_prod_right`.

## Downstream consumers

No other roadmap consumes the results of this one.

## Scope and ownership

**Owned here:** log-concave probability measures on finite-dimensional inner product spaces and
their stability, Borell's characterization, Borell's lemma, the density at the barycenter; isotropic
position and the isotropic constant; Ball's bodies; hyperplane sections and the equivalent forms of
the slicing problem; the thin-shell quantities, the `H⁻¹` norm of a log-concave measure and the
results of Layer 4; moment measures, their existence, stability and regularity, and the weighted
manifold of a regular log-concave measure, with Caffarelli's localization theorem and his theorem in
Dirichlet form; the Bourgain–Milman inequality, with Klartag's convex perturbation and the covering
estimates of [GPV]; the needle decomposition and the geometric Kannan–Lovász–Simonovits lemma of
[NSV]; the results of Layers 6–8.

**Owned elsewhere and consumed:** Prékopa–Leindler (Tau Ceti); the Poincaré constant (Tau Ceti);
Brenier's theorem, Caffarelli's section estimates and higher interior regularity (OptimalTransport);
Aleksandrov solutions, Morrey's inequality and the Brunn–Minkowski inequality (Tau Ceti); the `Γ₂`
calculus, essential self-adjointness and ergodicity of Gibbs triples and the Brascamp–Lieb
inequality (MarkovDiffusionOperators); John's theorem, concentration on the sphere, the one-sided
polar and the Kolmogorov distance (Tau Ceti); subgradients and functions of Legendre type
(ConvexAnalysisAndDuality); the Rogers–Shephard inequality (MeanWidthAndCauchyFormulas).

**Related Lean work.** The directory
[`PaperLib/Geometry/IsotropicConvex`](https://github.com/google-deepmind/formal-papers/tree/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/Geometry/IsotropicConvex)
of google-deepmind/formal-papers (Apache-2.0) contains proofs of several inputs of Layers 1, 2 and
4: the moments of log-concave measures, the isotropic position of convex bodies, a universal lower
bound on `L_K`, the convexity of Ball's bodies, and the value `8n` of `Var ‖X‖²` for centred
exponential coordinates. It also defines an `H⁻¹` seminorm. Its thin-shell bound assumes the `H⁻¹` inequality and a
Stein-kernel bound, and it states the slicing conjecture without proof; it proves none of the
headline theorems here.

**Boundaries.** No target uses stochastic localization, stochastic calculus or a stochastic
process; diffusion generators enter only analytically, through the integrated Bochner formula of
§4.4 and the sharp Poincaré inequality of §5.6. Transport and logarithmic
Sobolev inequalities of strongly log-concave measures belong to
LogConcaveFunctionalInequalities; the Gaussian isoperimetric inequality belongs to
GaussianIsoperimetryAndClusters; intrinsic volumes and mixed volumes are outside this roadmap.

### Beyond this roadmap (a roadmap for a roadmap; do not implement)

Three blocks are left to extensions or to other roadmaps.

- **Stochastic methods.** Eldan's stochastic localization and the bounds it gives on the
  Kannan–Lovász–Simonovits constant: Lee–Vempala, Chen, Klartag [Kla23], Jambulapati–Lee–Vempala,
  Letwin [Let], and the proofs of the Kannan–Lovász–Simonovits conjecture by Song–Zhang [SZ] and
  Bizeul–Klartag–Lehec [BKL], whose starting point is the anisotropic extension
  `Var⟪MX, X⟫ ≤ 8‖M‖²_HS` of the thin-shell inequality of Layer 6 [Let, Theorem 1.2]; Guan's bound;
  the proofs of the slicing theorem by Klartag–Lehec [KL24] and Bizeul [Biz]; the parallel coupling
  of [KL25]; Klartag's bound `Δψ ≤ 2R(K)²` on the moment-measure potential, proved through the
  diffusion on the weighted manifold [Kla14, §§4–5].
- **Semigroups and analytic methods.** The inequalities of Buser and Ledoux, E. Milman's
  equivalence of the Cheeger, Poincaré and concentration constants of log-concave measures, and
  the concavity of the isoperimetric profile on which it rests; semigroup proofs of isoperimetric
  and functional inequalities beyond the integrated Bochner formula of §4.4; the deterministic
  variational proof of the Kannan–Lovász–Simonovits conjecture by Balasubramanian–Kasiviswanathan
  [BKa], through weighted Helmholtz–Hodge decompositions of tensor fields; the
  Kannan–Lovász–Simonovits conjecture for unconditional log-concave measures by Mikulincer–Zadik
  [MZ], through the spectral analysis of a Dunkl–Langevin operator.
- **Further convex geometry.** Brazitikos' deterministic proof of the slicing theorem [Bra], through
  a quadratic perturbation of the measure, a covariance-survival principle and `L_p`-centroid
  bodies, an alternative to the route of Layer 7; Milman's M-ellipsoids, the reverse Brunn–Minkowski
  inequality and Bourgain's bound on `L_n`; Kuperberg's proof of the Bourgain–Milman inequality and
  Mahler's conjecture; the exact Busemann–Petty problem, intersection bodies and their
  Fourier-analytic theory; Paouris' deviation inequality; the central limit theorem in total
  variation and for multidimensional marginals [Kla07a, Kla07c]; the Dvoretzky theorem in isotropic
  forms.

## Exact supplier contracts

### From Mathlib

- `ConvexBody` (`Mathlib/Analysis/Convex/Body.lean`), `ProbabilityTheory.covarianceBilin`
  (`Mathlib/Probability/Moments/CovarianceBilin.lean`), `MeasureTheory.Measure.withDensity`,
  `Metric.thickening`, `MeasureTheory.Measure.euclideanHausdorffMeasure`, `EuclideanSpace`,
  `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`),
  `ProbabilityTheory.stdGaussian` (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`),
  `TopologicalSpace.Closeds` with its Hausdorff uniformity and the instance
  `CompactSpace (Closeds α)` for compact `α` (`Mathlib/Topology/UniformSpace/Closeds.lean`).

### From Tau Ceti

- `TauCeti.LogConcave` (`TauCeti/Analysis/Convex/LogConcave.lean`).
- `MeasureTheory.Measure.HasPrekopaLeindler`, `TauCeti.hasPrekopaLeindler_volume` and
  `TauCeti.LogConcave.lintegral_prod_right`
  (`TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.lean`).
- `MeasureTheory.Measure.PoincareInequality`
  (`TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`) and
  `MeasureTheory.Measure.poincareConstant`
  (`TauCeti/Probability/Concentration/Poincare/Constant.lean`).
- `TauCeti.Probability.uniformSphereMeasure`
  (`TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean`).
- `TauCeti.exists_isKantorovichOptimalTransportMap_gradient`
  (`TauCeti/MeasureTheory/OptimalTransport/Brenier.lean`), Brenier's theorem.
- `TauCeti.mongeAmpereMeasure_eq_withDensity_inv_of_convex`
  (`TauCeti/Analysis/Convex/MongeAmpere/Transport.lean`), Aleksandrov solutions from transport.
- `TauCeti.enorm_sub_setAverage_le_of_convex_of_finrank_lt`
  (`TauCeti/Analysis/Sobolev/Morrey/Basic.lean`), Morrey's inequality on bounded convex sets.
- `TauCeti.volume_rpow_add_volume_rpow_le`
  (`TauCeti/MeasureTheory/Measure/Lebesgue/BrunnMinkowski/Basic.lean`), Brunn–Minkowski.
- `TauCeti.convexPolar`, with `TauCeti.mem_convexPolar`
  (`TauCeti/Analysis/Convex/Polar/Basic.lean`), the one-sided polar, used with Mathlib's `innerₗ`.
- `ProbabilityTheory.kolmogorovDist` (`TauCeti/Probability/Cdf/KolmogorovDist.lean`).
- `TauCeti.exists_isMaxVolumeEllipsoid` and
  `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply`
  (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`), John's theorem for the unit ball of a
  norm.
- `LipschitzWith.measureReal_uniformSphereMeasure_setOf_le_abs_sub_integral_le`
  (`TauCeti/Probability/Distributions/Uniform/Sphere/Concentration.lean`), concentration on the
  sphere: `σ{|f − ∫ f dσ| ≥ t} ≤ 2 exp(−n t²/(16π²L²))` for `f` `L`-Lipschitz on `S_E`.

### From TauCetiRoadmap.OptimalTransport

§2.4 (strong Kantorovich duality), §5.5 (Brenier's theorem), §6.8 (Caffarelli's interior
regularity), §6.9 (higher interior regularity).

### From TauCetiRoadmap.MarkovDiffusionOperators

§2.2 (generator and semigroup), §4.2 (`Γ₂` and `CD(ρ, n)`), Layer 9 (Gibbs measures, essential
self-adjointness and ergodicity), Layer 11 (Brascamp–Lieb).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

§§3.2–3.3 (subgradients and differentiability), §4.3 (functions of Legendre type).

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

§2.2 (the Rogers–Shephard inequality).

## References

- [AKM] S. Artstein-Avidan, B. Klartag, V. Milman, The Santaló point of a function, and a
  functional form of the Santaló inequality, *Mathematika* 51 (2004), 33–48,
  doi:10.1112/S0025579300015497.
- [Bal88] K. Ball, Logarithmically concave functions and sections of convex sets in `ℝⁿ`,
  *Studia Math.* 88 (1988), 69–84, doi:10.4064/sm-88-1-69-84.
- [BB] R. J. Berman, B. Berndtsson, Real Monge–Ampère equations and Kähler–Ricci solitons on toric
  log Fano varieties, *Ann. Fac. Sci. Toulouse Math.* (6) 22 (2013), 649–711,
  doi:10.5802/afst.1386, arXiv:1207.6128.
- [BGVV] S. Brazitikos, A. Giannopoulos, P. Valettas, B.-H. Vritsiou, *Geometry of Isotropic
  Convex Bodies*, Mathematical Surveys and Monographs 196, American Mathematical Society, 2014,
  doi:10.1090/surv/196.
- [BKa] K. Balasubramanian, S. Kasiviswanathan, A dimension-free bound on the Poincaré constant of
  isotropic log-concave measures, arXiv:2610.07728.
- [Biz] P. Bizeul, The slicing conjecture via small ball estimates, arXiv:2501.06854.
- [BKL] P. Bizeul, B. Klartag, J. Lehec, Presenting a proof of the Kannan–Lovász–Simonovits
  conjecture, arXiv:2610.05474.
- [BK] F. Barthe, B. Klartag, Spectral gaps, symmetries and log-concave perturbations, *Bull.
  Hellenic Math. Soc.* 64 (2020), 1–31, arXiv:1907.01823.
- [Bor74] C. Borell, Convex measures on locally convex spaces, *Ark. Mat.* 12 (1974), 239–252,
  doi:10.1007/BF02384761.
- [Bor75] C. Borell, Convex set functions in d-space, *Period. Math. Hungar.* 6 (1975), 111–136,
  doi:10.1007/BF02018814.
- [Bra] S. Brazitikos, A deterministic proof of the slicing theorem, arXiv:2608.14342.
- [Caf90] L. A. Caffarelli, A localization property of viscosity solutions to the Monge–Ampère
  equation and their strict convexity, *Ann. of Math.* (2) 131 (1990), 129–134,
  doi:10.2307/1971509.
- [CEFM] D. Cordero-Erausquin, M. Fradelizi, B. Maurey, The (B) conjecture for the Gaussian
  measure of dilates of symmetric convex sets and related problems, *J. Funct. Anal.* 214 (2004),
  410–427, doi:10.1016/j.jfa.2003.12.001.
- [CEK] D. Cordero-Erausquin, B. Klartag, Moment measures, *J. Funct. Anal.* 268 (2015), 3834–3866,
  doi:10.1016/j.jfa.2015.04.001, arXiv:1304.0630.
- [CK] Y. Chen, B. Klartag, Digesting the proof of the sharp thin-shell inequality,
  arXiv:2607.23307.
- [DPF] G. De Philippis, A. Figalli, The Monge–Ampère equation and its link to optimal
  transportation, *Bull. Amer. Math. Soc.* 51 (2014), 527–580, doi:10.1090/S0273-0979-2014-01459-4,
  arXiv:1310.6167.
- [Dub] S. Dubuc, Critères de convexité et inégalités intégrales, *Ann. Inst. Fourier* 27 (1977),
  135–165, doi:10.5802/aif.645.
- [EK] R. Eldan, B. Klartag, Approximately Gaussian marginals and the hyperplane conjecture,
  *Contemp. Math.* 545 (2011), 55–68, doi:10.1090/conm/545/10764, arXiv:1001.0875.
- [Fra] M. Fradelizi, Sections of convex bodies through their centroid, *Arch. Math.* 69 (1997),
  515–522, doi:10.1007/s000130050154.
- [Fre] D. Fresen, A simplified proof of CLT for convex bodies, arXiv:1907.06785.
- [GPV] A. Giannopoulos, G. Paouris, B.-H. Vritsiou, The isotropic position and the reverse
  Santaló inequality, arXiv:1112.3073.
- [Hen] D. Hensley, Slicing convex bodies — bounds for slice area in terms of the body's
  covariance, *Proc. Amer. Math. Soc.* 79 (1980), 619–625, doi:10.1090/S0002-9939-1980-0572315-5.
- [Kla05] B. Klartag, An isomorphic version of the slicing problem, *J. Funct. Anal.* 218 (2005),
  372–394, doi:10.1016/j.jfa.2004.05.003.
- [Kla06] B. Klartag, On convex perturbations with a bounded isotropic constant, *Geom. Funct.
  Anal.* 16 (2006), 1274–1290, doi:10.1007/s00039-006-0588-1.
- [Kla07a] B. Klartag, A central limit theorem for convex sets, *Invent. Math.* 168 (2007), 91–131,
  doi:10.1007/s00222-006-0028-8, arXiv:math/0605014.
- [Kla07c] B. Klartag, Power-law estimates for the central limit theorem for convex sets, *J.
  Funct. Anal.* 245 (2007), 284–310, doi:10.1016/j.jfa.2006.12.005, arXiv:math/0611577.
- [Kla09] B. Klartag, A Berry–Esseen type inequality for convex bodies with an unconditional
  basis, *Probab. Theory Related Fields* 145 (2009), 1–33, doi:10.1007/s00440-008-0158-6.
- [Kla14] B. Klartag, Logarithmically-concave moment measures I, *GAFA Seminar*, Lecture Notes in
  Math. 2116 (2014), 231–260, doi:10.1007/978-3-319-09477-9_16, arXiv:1309.2767.
- [Kla23] B. Klartag, Logarithmic bounds for isoperimetry and slices of convex sets, *Ars
  Inveniendi Analytica* (2023), Paper No. 4, doi:10.15781/jsjy-0b06, arXiv:2303.14938.
- [KLn] B. Klartag, J. Lehec, Isoperimetric inequalities in high-dimensional convex sets,
  arXiv:2406.01324.
- [KL24] B. Klartag, J. Lehec, Affirmative resolution of Bourgain's slicing problem using Guan's
  bound, arXiv:2412.15044.
- [KL25] B. Klartag, J. Lehec, Thin-shell bounds via parallel coupling, arXiv:2507.15495.
- [Leh] J. Lehec, A direct proof of the functional Santaló inequality, *C. R. Math. Acad. Sci.
  Paris* 347 (2009), 55–58, doi:10.1016/j.crma.2008.11.015, arXiv:1011.2140.
- [Let] B. Letwin, The KLS constant is `O(log^{1/4} n)`, arXiv:2607.24164.
- [MP] V. D. Milman, A. Pajor, Isotropic position and inertia ellipsoids and zonoids of the unit
  ball of a normed n-dimensional space, *GAFA Seminar 1987–88*, Lecture Notes in Math. 1376
  (1989), 64–104, doi:10.1007/BFb0090049.
- [MZ] D. Mikulincer, I. Zadik, A dimension-free bound for isoperimetry of unconditional
  log-concave measures, arXiv:2609.38295.
- [NSV] F. Nazarov, M. Sodin, A. Volberg, The geometric Kannan–Lovász–Simonovits lemma,
  dimension-free estimates for the distribution of the values of polynomials, and the distribution
  of the zeros of random analytic functions, *St. Petersburg Math. J.* 14 (2003), 351–366,
  arXiv:math/0108212.
- [PW] L. E. Payne, H. F. Weinberger, An optimal Poincaré inequality for convex domains, *Arch.
  Rational Mech. Anal.* 5 (1960), 286–292, doi:10.1007/BF00252910.
- [Roc] R. T. Rockafellar, *Convex analysis*, Princeton University Press, 1970.
- [SZ] Z. Song, X. Zhang, An `O(1)` bound for the KLS constant, arXiv:2610.01447.
