# Roadmap: Gaussian Markov random fields and the SPDE link

**Summary.** This roadmap builds the theory of Gaussian vectors and fields whose conditional
independence structure is carried by a sparse precision matrix, and the link between such
fields and the Matérn fields of continuous space through Whittle's stochastic partial
differential equation. The roadmap proves:
- *precision and conditional independence*: for a nondegenerate Gaussian vector, two
  coordinates are conditionally independent given the rest exactly when the corresponding entry
  of the precision matrix vanishes; the precision gives the conditional means, variances and
  partial correlations in closed form; conditioning on a block, or on independent Gaussian noisy
  observations, keeps the canonical form with explicit parameters;
- *Markov properties*: for every finite law on a finite power of a standard Borel space, the
  global property implies the local one and the local property the pairwise one; the three agree
  with the finite theory on finite state spaces, and for a nondegenerate Gaussian law they are all
  equivalent to the vanishing of the precision off the edges of the graph;
- *Cholesky factors*: sampling through the factor of the precision, the conditional law of a
  coordinate given its successors, the characterization of the zeros of the factor by
  conditional independence, the zeros forced by graph separation, and the preservation of
  bandwidth;
- *improper and intrinsic fields*: improper densities with the generalized determinant, their
  Gaussian full conditionals and their invariance along the null space for a symmetric
  precision, and the first-order random walk with its explicit spectrum;
- *stationary autoregressions on the lattice*: existence of conditional and simultaneous
  autoregressions whose symbols have no zero, with their spectral densities and residual
  covariances, the conditional autoregression property, the inclusion of simultaneous in
  conditional autoregressions, their equality on the integers, and the failure of equality for
  the nearest-neighbour model in dimension two and higher;
- *Whittle's equation*: for positive smoothness and inverse scale, the spectral form of the
  equation has the Matérn spectral measure as its unique finite solution, with explicit marginal
  variance, so the mean-square continuous stationary solutions are exactly the Matérn fields;
  the integer-order operator has nonstationary null solutions;
- *the finite-element approximation of Lindgren, Rue and Lindström*: positive definite
  precisions built from mass and stiffness matrices, the Gaussian law of the Galerkin weights
  and its iteration, the Markov structure of the lumped approximation, convergence of Galerkin
  covariances, the Neumann problem on an interval as a folded Matérn field, and the marginal
  variance of the lattice approximation.

The material is the theory of Gaussian Markov random fields of Rue and Held's monograph and of
their chapter in the *Handbook of Spatial Statistics*, the stationary autoregressions of Cressie
and of Gaetan and Guyon, the lecture notes edited by Spodarev, Whittle's spectral construction as
presented by Chilès and Delfiner, and the paper of Lindgren, Rue and Lindström (see
[References](#references)); the roadmap is a synthesis of these sources and follows none of them
in its organization. Headlines that restate a source result cite a theorem, definition, section
or equation number with its printed page; corollaries and adaptations carry a proof route.

The nearest roadmaps:
- [MarkovRandomFieldsAndAutoModels](../MarkovRandomFieldsAndAutoModels/README.md) owns full
  conditionals, the Gaussian conditional specifications on a finite set of sites and the
  conditional form of a finite simultaneous autoregression; this roadmap takes its full
  conditionals for improper densities and treats the stationary autoregressions on the lattice.
- [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) owns stationary fields,
  spectral measures and the Matérn family; this roadmap takes its Gaussian fields with given
  covariance, its spectral measures and the Matérn spectral measure, and identifies the
  stationary solutions of Whittle's equation with Matérn fields.
- [GraphicalModelsAndConditionalIndependence][gm]
  owns conditional independence and the three Markov properties for finite state spaces;
  Layer 2 here defines them for laws on powers of standard Borel spaces and proves agreement.
- [PositiveDefiniteSequencesAndToeplitzForms][pd]
  supplies the Fejér–Riesz theorem, which gives the equality of the two classes of
  autoregressions on the integers.
- [WienerChaosAndMalliavinCalculus](../WienerChaosAndMalliavinCalculus/README.md) supplies the
  isonormal Gaussian process, the white noise that drives the finite-element approximation.

`Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headlines below that carry
a Lean name, each with every conclusion the README attaches to it, and the definitions those
statements need. It is not an exhaustive acceptance test: the bullets without a Lean name are
definitions, facts about a single definition, or results supplied by Mathlib, Tau Ceti or
another roadmap, and are targets of the same standing, stated in prose.

Suggested home: `TauCeti/Probability/GaussianMarkov/` for Layers 1–5 and
`TauCeti/Probability/SPDE/Matern.lean` for Layers 6–7.

## How to read the build

Layer 1 is finite-dimensional Gaussian algebra in the precision parametrization, built on Tau Ceti's
Gaussian conditioning. Layer 2 defines the Markov properties of laws on a product and uses Layer 1
for the Gaussian case. Layer 3 uses Layers 1–2, Tau Ceti's Cholesky factor and the fill theorems of
MatrixFactorizationsAndSparseElimination. Layer 4 uses the full conditionals of
MarkovRandomFieldsAndAutoModels and the path spectrum of GraphSpectra, and is independent of
Layers 2–3; the last bullet of 2.1 also uses the Markov property of
MarkovRandomFieldsAndAutoModels. Layer 5 treats stationary fields on `ℤ^d` through
their spectral densities and uses the Gaussian fields and lattice spectral measures of
SecondOrderRandomFields and the Fejér–Riesz theorem. Layer 6 is Whittle's equation on `ℝ^d` in
spectral form and uses the spectral and Matérn theory of SecondOrderRandomFields. Layer 7 uses Layer
1 (Gaussian laws), Layer 6 (the Matérn covariance) and Layer 5 (the frequency cube).

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with Mathlib's
  `ProbabilityTheory` and `MeasureTheory` opened. `Suggested.lean` states the prototypes in the
  namespace `TauCetiRoadmap.GaussianMarkovRandomFieldsAndTheSPDELink`.
- **Gaussian vectors.** The sites form a finite type `ι` with decidable equality, and a vector
  is `x : ι → ℝ`. `gaussianLaw μ S` is Mathlib's `multivariateGaussian` on `EuclideanSpace ℝ ι`
  read in coordinates; it is defined for every `S`, with Mathlib's fallback for a matrix that is
  not positive semidefinite, and every statement assumes the positive definiteness it needs. The
  precision is `Q = S⁻¹`, Mathlib's `Matrix.inv`, with the junk value `0` at a singular matrix
  that the hypotheses exclude. The canonical law `gaussianCanonical b Q` is `N(Q⁻¹ b, Q⁻¹)`,
  written `N_C(b, Q)` as in Rue–Held. The one-dimensional laws are Mathlib's `gaussianReal` and
  `gaussianPDF`, with variance in `ℝ≥0`. MarkovRandomFieldsAndAutoModels 4.1 identifies the same
  law, for a precision of the form `M⁻¹(I − C)`, with Lebesgue measure weighted by its Gaussian
  density.
- **Conditional independence.** Blocks of coordinates are `Finset.restrict`, and conditional
  independence is Mathlib's `CondIndepFun` with the notation `X ⟂ᵢ[Z, hZ; μ] Y`, as in
  GraphicalModelsAndConditionalIndependence 1.2. Conditional laws are Mathlib's `condDistrib`,
  stated almost everywhere with respect to the law of the conditioning variable. Conditional
  expectations given a block are taken with respect to the σ-algebra the block generates.
- **Graphs.** A graph is a Mathlib `SimpleGraph ι`; `Separates G S A B` (a local copy of
  GraphicalModelsAndConditionalIndependence 2.1) says that every walk from `A` to `B` meets
  `S`. The global Markov property quantifies over pairwise disjoint `A`, `B`, `S`, with no
  nonemptiness condition: for empty `A` or `B` the statement holds for every law.
- **Cholesky factors.** Layer 3 indexes the sites by `Fin n`, with the order of the labels.
  `precisionCholesky Q hQ` is Tau Ceti's lower-triangular `TauCeti.cholesky` with positive
  diagonal and `Q = L Lᵀ`, the factor of the precision, not of the covariance. The *future* of
  `i` is the set of `j > i`, and `F(i, j)` is the future of `i` with `j` removed.
- **Lattices and frequencies.** The lattice is `Fin d → ℤ`, frequencies are `u : Fin d → ℝ`,
  `⟨s, u⟩ = ∑_k s_k u_k`, and the frequency cube is the closed cube `[−π, π]^d` with Lebesgue
  measure; SecondOrderRandomFields 2.1 uses the half-open cube, which differs by a null set. A
  lattice spectral density `f` gives the covariance `r(h) = ∫_{[−π,π]^d} cos⟨h, u⟩ f(u) du`;
  this is Gaetan–Guyon's and Cressie's convention, so white noise of variance `σ²` has density
  `σ² (2π)^{-d}`. Coefficients of autoregressions are finitely supported, `(Fin d → ℤ) →₀ ℝ`.
  Conditional autoregressions are written `x_t = ∑_s c_s x_{t+s} + e_t`, and simultaneous ones
  `x_t = ∑_s b_s x_{t+s} + ε_t`; Gaetan–Guyon use `t − s`, which reflects the coefficients and
  changes nothing for the symmetric `c`.
- **Euclidean space.** `ℝ^d` is `EuclideanSpace ℝ (Fin d)`. The characteristic function of a
  finite measure is Mathlib's `charFun`, `∫ exp(i⟪ω, h⟫) dF(ω)` (angular frequency), and the
  spectral measure of a stationary covariance is the finite measure whose characteristic
  function is the covariance, as in SecondOrderRandomFields 2.1. The Laplacian is Mathlib's
  `Laplacian.laplacian`, written `Δ`.
- **Matérn.** `maternCorrelation ν θ t` is the correlation of SecondOrderRandomFields 4.1 in
  the scale parametrization `θ = 1/κ`, with `|t|` in the formula; Lindgren–Rue–Lindström use
  the inverse scale `κ`. `whittleVariance d ν κ` is the marginal variance
  `σ² = Γ(ν)/(Γ(ν + d/2)(4π)^{d/2}κ^{2ν})`.
- **Finite elements.** `C` is a positive definite mass matrix, `G` a positive semidefinite
  stiffness matrix, `K = κ²C + G`, and `femPrecision K C α` is `Q_α` with `Q_0 = C`, `Q_1 = K`
  and `Q_{α+2} = K C⁻¹ Q_α C⁻¹ K`. The exact mass matrix is dense in general; the lumped one is
  diagonal, and only 7.2 assumes it. White noise is an isonormal process on a real inner product
  space `H` (`IsIsonormal`, a local copy of WienerChaosAndMalliavinCalculus 1.1).
- **Locators** are `(Author, Theorem or equation, printed page)` in the editions listed under
  [References](#references). LRL is Lindgren–Rue–Lindström, GG is Gaetan–Guyon, RH is
  Rue–Held, and HB is the Handbook chapter.

## Layer 1: Gaussian vectors through their precision matrix

Throughout, `Q` is positive definite and `P = gaussianLaw μ Q⁻¹`.

### 1.1 The canonical parametrization

- `gaussianLaw μ S` and `gaussianCanonical b Q` as in the Conventions; both are probability
  measures for every `S` and `Q`.
- **The canonical density** (`gaussianCanonical_eq_withDensity`): `N_C(b, Q)` is Lebesgue
  measure with density `(2π)^{-n/2} (det Q)^{1/2} exp(−bᵀQ⁻¹b/2) exp(−xᵀQx/2 + bᵀx)`, where
  `n = card ι`. RH, Definition 2.2, p. 27, up to the normalizing constant. Route: the
  exponent of the density of `N(Q⁻¹b, Q⁻¹)` from Tau Ceti's
  `TauCeti.Probability.multivariateGaussian_eq_withDensity` expands to
  `−xᵀQx/2 + bᵀx − bᵀQ⁻¹b/2`, `det(Q⁻¹)^{-1/2} = (det Q)^{1/2}`, and `WithLp.ofLp` carries
  Lebesgue measure on `EuclideanSpace ℝ ι` to Lebesgue measure on `ι → ℝ`.

**Checks.**

- `ι = Fin 1`: `gaussianLaw μ S` is `gaussianReal (μ 0) (S 0 0)`, the one-dimensional law with
  mean `μ 0` and variance `S 0 0`, for `S 0 0 ≥ 0`.
- `ι = Fin 2`, `S = diag(1, 4)`: `gaussianLaw μ S` is the product of `gaussianReal (μ 0) 1` and
  `gaussianReal (μ 1) 4`.
- `n = 2`, `Q = [[2, 0.5], [0.5, 1]]`, `b = (1, −1)`: the density integrates to `1.0000000`.
- Same `Q` and `b`: the mean of `N_C(b, Q)` is `Q⁻¹b = (6/7, −10/7) = (0.857143, −1.428571)`,
  computed both from the density and from the matrix.
- Negative control (canonical against moment parameters): for `n = 1`, `Q = 2`, `b = 1`, the mean
  of `N_C(b, Q)` is `b/Q = 0.5`, not `b = 1`.
- Negative control (the normalizing constant): with `Q = [[2, 0.5], [0.5, 1]]` and `b = (1, −1)`
  as in the third Check and the factor `exp(−bᵀQ⁻¹b/2)` left out, the density integrates to
  `e^{8/7} = 3.135715`.
- Negative control (positive definiteness): `gaussianLaw μ 0` is the point mass at `μ`
  (`TauCeti.Probability.multivariateGaussian_zero_right`), so `gaussianCanonical b 0` is the point
  mass at `0`, which has no density; the density formula at `Q = 0` vanishes identically.

### 1.2 Conditioning in canonical form

- **Conditioning on a block** (`condDistrib_gaussianCanonical`): for `x ~ N_C(b, Q)` on a split
  index set `ι ⊕ ι'`, the conditional law of the `ι`-block given the `ι'`-block `y` is
  `N_C(b_ι − Q_{ιι'} y, Q_{ιι})`, where `Q_{ιι} = Q.toBlocks₁₁`. RH, Theorem 2.5, (2.15),
  p. 26, and Lemma 2.1, p. 27; HB, Theorem 12.2, p. 174. Either block may be empty. Route: Tau
  Ceti's `TauCeti.Probability.condDistrib_multivariateGaussian` gives the kernel
  `EuclideanSpace.gaussianCondKernel` with mean `EuclideanSpace.gaussianCondMean` and covariance
  the Schur complement `Matrix.gaussianCondCov`; the block-inverse formula identifies the Schur
  complement of `Q⁻¹` with `Q_{ιι}⁻¹` and the regression coefficient with `−Q_{ιι}⁻¹ Q_{ιι'}`.
- **Conditioning on noisy observations** (`condDistrib_add_gaussianCanonical`): if
  `X ~ N_C(b, Q)` and `E ~ N(0, R⁻¹)` are independent with `R` positive definite, the
  conditional law of `X` given `X + E = y` is `N_C(b + R y, Q + R)`. RH, Lemma 2.2, (2.16),
  p. 28. Route: the pair `(X, X + E)` is an affine image of the independent pair `(X, E)`
  (`TauCeti.Probability.map_affine_multivariateGaussian`), Gaussian with joint precision
  `[[Q + R, −R], [−R, R]]` and canonical linear term `(b, 0)`, and the first bullet applies.
  The same law is the measurement update at time `0` of KalmanFiltering 3.1 with observation
  matrix `1`, in the information form of its 1.5; that roadmap is not needed here.

**Checks.**

- `Q = [[4, 1, 0.5], [1, 3, −1], [0.5, −1, 2]]`, `b = (1, −1, 0.5)`, `ι = {0}`, `ι' = {1, 2}`,
  `y = (0.3, −0.7)`: the conditional mean is `(1 − 0.3 + 0.35)/4 = 0.2625` both from the canonical
  form and from the Schur complement of `Q⁻¹`.
- Same data: the conditional variance is `1/Q_{00} = 0.25` both ways.
- `ι'` empty: the conditioning variable is constant, and the statement says that the law of the
  `ι`-block is `N_C(b, Q)` itself.
- `Q = [[2, 0.5], [0.5, 1]]`, `R = diag(1, 2)`, `b = (1, 0)`, `y = (0.5, −1)`: the conditional
  precision of `X` given `X + E = y`, computed from the joint covariance, is
  `[[3, 0.5], [0.5, 3]] = Q + R`.
- Same data: the conditional mean is `(Q + R)⁻¹(b + R y) = (22/35, −27/35)`, both from the joint
  covariance and from the canonical form.

### 1.3 Conditional moments and conditional independence

- **Conditional mean and variance** (`condExp_gaussianLaw_coord`): almost surely,
  `E(x_i ∣ x_{-i}) = μ_i − Q_{ii}⁻¹ ∑_{j ≠ i} Q_{ij}(x_j − μ_j)`, and the conditional variance,
  the conditional expectation of the squared deviation from this mean, is `Q_{ii}⁻¹`. RH,
  Theorem 2.3, (2.5)–(2.6), p. 22. Route: the single-coordinate Gaussian regression of
  MathematicalStatisticsHighDimensional 7.3 (residual of law `N(0, 1/Q_{ii})` independent of the
  other coordinates), translated by `μ` and transported from `EuclideanSpace ℝ (Fin p)` to `ι → ℝ`;
  independence of the residual gives both conditional moments.
- **Zero precision entries are conditional independence**
  (`condIndepFun_iff_precision_eq_zero`): for `i ≠ j`, `x_i` and `x_j` are conditionally
  independent given the other coordinates if and only if `Q_{ij} = 0`. RH, Theorem 2.2, p. 21;
  HB, Theorem 12.1, p. 173; Spodarev, Theorem 9.4, p. 302. Route: by 1.2 the conditional law
  of `(x_i, x_j)` given the rest is Gaussian with precision `[[Q_{ii}, Q_{ij}], [Q_{ji}, Q_{jj}]]`;
  a Gaussian pair is independent exactly when its covariance, here `−Q_{ij}/det` off the diagonal,
  vanishes (Tau Ceti's `TauCeti.Probability.indepFun_sumEquivProd_multivariateGaussian_iff`); and
  Mathlib's `condIndepFun_iff_condDistrib_prod_ae_eq_prodMkRight` turns this into `CondIndepFun`.
- **Partial correlations** (`condCorr_gaussianLaw_coord`): for `i ≠ j`, the conditional
  correlation of `x_i` and `x_j` given the other coordinates, formed from the conditional moments
  of the residuals `x_k − E(x_k ∣ x_{-ij})`, is almost surely `−Q_{ij}/(Q_{ii} Q_{jj})^{1/2}`. RH,
  Theorem 2.3, (2.7), p. 22, with proof on p. 24. Route: the conditional covariance of
  `(x_i, x_j)` is the inverse of the `2 × 2` block of `Q` (1.2).

**Checks.**

- `Q = [[3, −1, 0.5, 0], [−1, 4, −1, 0.5], [0.5, −1, 3, −1], [0, 0.5, −1, 2]]` (eigenvalues
  `1.34, 2.33, 2.93, 5.40`), `μ = 0`, `(x_1, x_2, x_3) = (1, −1, 0.5)`: the conditional mean of
  `x_{0}` is `0.5` both by the Schur complement of `Q⁻¹` and by the formula.
- Same `Q`: the conditional variance of `x_{0}` is `1/3 = 1/Q_{00}` both ways.
- Same `Q`: the partial correlation of `x_{0}` and `x_{1}` is `1/√12 = 0.288675` both from the
  Schur complement and from `−Q_{01}/(Q_{00} Q_{11})^{1/2}`.
- The path `0 – 1 – 2 – 3` with tridiagonal `Q` (diagonal `2, 2.5, 2.5, 2`, off-diagonal `−1`):
  `Cov(x_0, x_3 ∣ x_1) = 0` while the marginal covariance is `1/12`, so conditional
  independence does not mean uncorrelatedness.
- Negative control (precision, not covariance): for the chain covariance
  `[[1, 1/2, 1/4], [1/2, 1, 1/2], [1/4, 1/2, 1]]` every covariance is nonzero, while
  `Q_{02} = 0`, so `x_{0}` and `x_{2}` are conditionally independent given `x_{1}`.

*Needs:* Mathlib `multivariateGaussian`, `condDistrib`, `CondIndepFun`, `Matrix.toBlocks₁₁`;
Tau Ceti `TauCeti.Probability.multivariateGaussianPDFReal`,
`TauCeti.Probability.multivariateGaussian_eq_withDensity`,
`TauCeti.Probability.map_affine_multivariateGaussian`,
`TauCeti.Probability.condDistrib_multivariateGaussian`, `EuclideanSpace.gaussianCondKernel`,
`ProbabilityTheory.HasLaw.indepFun_gaussianResidual`,
`TauCeti.Probability.indepFun_sumEquivProd_multivariateGaussian_iff`;
MathematicalStatisticsHighDimensional 7.3.

## Layer 2: Markov properties

Here `α` is a standard Borel space, `P` a finite measure on `ι → α`, and `G` a graph on `ι`.

### 2.1 Markov properties of laws on a product

- `IsPairwiseMarkovLaw G P`: for distinct non-adjacent `i`, `j`, the coordinates `x_i` and
  `x_j` are conditionally independent given the coordinates off `{i, j}`.
- `IsLocalMarkovLaw G P`: every `x_i` is conditionally independent of the coordinates off `i`
  and its neighbours, given its neighbours (`SimpleGraph.neighborFinset`).
- `IsGlobalMarkovLaw G P`: for pairwise disjoint `A`, `B`, `S` with `S` separating `A` from `B`,
  `x_A` and `x_B` are conditionally independent given `x_S`.
- **Global implies local** (`IsGlobalMarkovLaw.isLocalMarkovLaw`), for every finite law. Route:
  the neighbours of `i` separate `i` from the vertices off `i` and its neighbours, since a walk
  leaving `i` enters a neighbour first.
- **Local implies pairwise** (`IsLocalMarkovLaw.isPairwiseMarkovLaw`), for every finite law.
  Route: for `j` non-adjacent to `i`, decomposition (compose with a coordinate projection)
  reduces the local statement to `x_j` together with the coordinates off `i`, `j` and the
  neighbours; `X ⟂ Y ∣ Z` gives `X ⟂ (Y, Z) ∣ Z`, so the second block contains the conditioning
  block; and weak union, Tau Ceti's `TauCeti.Probability.condIndepFun_domRestrict_of_subset`
  (stated for `Set.domRestrict`, reached from `Finset.restrict` by a measurable equivalence),
  moves these coordinates into the conditioning; the conditioning set is then the complement of
  `{i, j}`.
- **Agreement with the finite theory** (`isMarkovLaw_iff_isMarkov`): if `α` is finite with the
  discrete σ-algebra and `P` is a probability measure, each of the three properties holds for
  `P` if and only if the corresponding property of GraphicalModelsAndConditionalIndependence
  2.2 holds for the mass function `x ↦ P{x}`. Route: GraphicalModelsAndConditionalIndependence
  1.2, which identifies its conditional independence of the mass function with `CondIndepFun`
  of the restrictions, applied to each instance. For finite state spaces the first two bullets
  are thereby the implications of GraphicalModelsAndConditionalIndependence 2.4.
- For a law `P = (Measure.pi ρ).withDensity π` with `π` measurable, `ρ i` σ-finite and each
  factor standard Borel and nonempty, the Markov property of MarkovRandomFieldsAndAutoModels 1.2
  gives `IsLocalMarkovLaw` through that roadmap's 1.3. That theorem conditions `x_i` on the
  coordinates on the subtype of neighbours of `i`, against those on the subtype of the sites
  `j ≠ i` not adjacent to `i`; transporting them through measurable equivalences to the
  restrictions to `G.neighborFinset i` and to `univ \ insert i (G.neighborFinset i)`, and `x i`
  to `({i} : Finset ι).restrict`, gives the form used here.

### 2.2 Gaussian Markov random fields

- **The Markov properties of a Gaussian law** (`gaussianLaw_markov_tfae`): for `Q` positive
  definite and any graph, the following are equivalent: `Q_{ij} = 0` for every non-adjacent pair
  `i ≠ j`; `N(μ, Q⁻¹)` is pairwise Markov; local Markov; global Markov. RH, Theorem 2.4, p. 24,
  where the proof is omitted and `A`, `B` are nonempty; HB, Theorem 12.3, p. 175, for the global
  property; Spodarev, Theorem 9.5, p. 303, for nonempty `A` and `B`. Route: zeros and the
  pairwise property agree by `condIndepFun_iff_precision_eq_zero`; for the global property, by
  1.2 the conditional law of the coordinates off `S` given `x_S` is Gaussian with precision the
  restriction of `Q`, which is block diagonal across the connected components of `G` minus `S`,
  so `x_A` and `x_B` lie in independent blocks; then 2.1 closes the cycle.
- `IsGMRFPrecision G Q`: `Q` is positive definite and `Q_{ij} ≠ 0` exactly on the edges of `G`.
  RH, Definition 2.1, pp. 21–22; HB, Definition 12.1, p. 173.
- **A GMRF is globally Markov for its graph, and its graph is the least pairwise Markov graph**
  (`IsGMRFPrecision.isGlobalMarkovLaw_and_le`). Route: the first bullet; a graph for which
  `N(μ, Q⁻¹)` is pairwise Markov has every edge of `G` by `condIndepFun_iff_precision_eq_zero`.

**Checks.**

- Path `0 – 1 – 2 – 3` as in 1.3: `{1}` separates `0` from `{2, 3}`, and
  `Cov(x_0, x_3 ∣ x_1) = 0`, as the global property says.
- The tridiagonal `Q` of that path satisfies `IsGMRFPrecision` for the path.
- The precision `(4/3)[[1, −1/2, 0], [−1/2, 5/4, −1/2], [0, −1/2, 1]]` of the chain covariance of
  1.3 satisfies `IsGMRFPrecision` for the path `0 – 1 – 2` and not for the triangle, since its
  `(0, 2)` entry is `0`.
- Negative control (the precision, not the covariance, carries the graph): for the chain
  covariance of 1.3 the pairwise Markov property holds for the path `0 – 1 – 2`, although the
  covariance matrix has no zero entry.
- Negative control (`IsGMRFPrecision` asks for nonzero entries on the edges): `Q = I` satisfies
  `IsGMRFPrecision` only for the graph without edges, although `N(μ, I)` is globally Markov for
  every graph; the least pairwise Markov graph is the one without edges.
- `A = ∅`: the conditional independence of the global property is that of a constant, which
  holds for every law, so no nonemptiness condition is needed.
- An isolated vertex `i` has no neighbours, and `IsLocalMarkovLaw` says that `x_i` is independent
  of the other coordinates.
- Negative control (2.1 does not reverse for general laws): for three copies of one fair bit on
  `Fin 3 → Bool` and the graph without edges, `IsPairwiseMarkovLaw` holds (given the third
  coordinate, the other two are constant) and `IsLocalMarkovLaw` fails (`x_{0}` is not independent
  of `(x_1, x_2)`); for Gaussian laws 2.2 gives the converse.

*Needs:* Layer 1; Mathlib `CondIndepFun`, `Finset.restrict`, `Finset.measurable_restrict`,
`SimpleGraph.neighborFinset`; Tau Ceti
`TauCeti.Probability.condIndep_of_condIndep_of_le_of_le`,
`TauCeti.Probability.condIndepFun_domRestrict_of_subset`;
GraphicalModelsAndConditionalIndependence 1.2, 2.1–2.2; MarkovRandomFieldsAndAutoModels 1.2–1.3
(for the last bullet of 2.1 only).

## Layer 3: the Cholesky factor of a precision matrix

Here the sites are `Fin n`, `Q` is positive definite, `L = precisionCholesky Q hQ` and
`P = gaussianLaw μ Q⁻¹`.

### 3.1 Sampling and conditioning on the future

- `precisionCholesky Q hQ`: Tau Ceti's `TauCeti.cholesky`, with `Q = L Lᵀ` by
  `TauCeti.cholesky_mul_transpose`.
- **Sampling through the factor** (`hasLaw_cholesky_sample`): if `Z ~ N(0, I)`, then
  `μ + L⁻ᵀ Z ~ N(μ, Q⁻¹)`. RH, Algorithm 2.4 and the covariance identity
  `Cov(L⁻ᵀz) = Q⁻¹`, p. 34. Route: `TauCeti.Probability.map_affine_multivariateGaussian` with
  `L⁻ᵀ L⁻¹ = (L Lᵀ)⁻¹ = Q⁻¹`.
- **Conditioning on the future** (`condDistrib_cholesky_future`): the conditional law of `x_i`
  given its future is `N(μ_i − L_{ii}⁻¹ ∑_{j > i} L_{ji}(x_j − μ_j), L_{ii}⁻²)`. RH, Theorem 2.7,
  p. 35; HB, Theorem 12.4, p. 186. Route: `x − μ = L⁻ᵀ z` with `z ~ N(0, I)`, so
  `Lᵀ(x − μ) = z`; row `i` reads `L_{ii}(x_i − μ_i) + ∑_{j > i} L_{ji}(x_j − μ_j) = z_i`, and
  `z_{i}` is independent of `x_{i+1}, …, x_{n−1}`, which are functions of `z_{i+1}, …, z_{n−1}`
  because `Lᵀ` is upper triangular.

### 3.2 Zeros of the factor

- **Zeros are conditional independences** (`cholesky_eq_zero_iff_condIndepFun`): for `i < j`,
  `L_{ji} = 0` if and only if `x_i` and `x_j` are conditionally independent given `x_{F(i, j)}`.
  RH, Theorem 2.8, (2.35), p. 42; HB, Theorem 12.5, p. 186. Route: the marginal law of `x_i` and
  its future has as precision the Schur complement of the leading block of `Q`, which is
  `L' L'ᵀ` for the trailing block `L'` of `L` from row `i` on; its `(i, j)` entry is
  `L_{ii} L_{ji}`, and `condIndepFun_iff_precision_eq_zero` applies to that marginal law, whose
  coordinates other than `i` and `j` are those of `F(i, j)`.
- **Separation forces a zero** (corollary, stated in prose): if `Q` vanishes off the edges of
  `G`, `i < j`, and `F(i, j)` separates `i` from `j` in `G`, then `L_{ji} = 0`. RH,
  Corollary 2.2, p. 42; HB, Corollary 12.1, p. 187. Route: this is the Cholesky fill theorem of
  [MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
  7.2 with its fill-path theorem 7.1. A nonzero `L_{ji}` is an edge of the filled graph of the
  graph of `Q`, hence a walk from `i` to `j` in the graph of `Q`, and so in `G`, whose other
  vertices are smaller than `i`; that walk avoids `F(i, j)`. Read probabilistically, it is the
  global Markov property of `N(μ, Q⁻¹)` for `G` (2.2) with `A = {i}`, `B = {j}`, `S = F(i, j)`,
  combined with the first bullet.
- The converse of the second bullet fails (Check below; RH, Example 2.5, p. 43).

### 3.3 Band matrices

- **Bandwidth is preserved** (`cholesky_eq_zero_of_bandwidth`): if `Q_{lk} = 0` whenever
  `l > k + p`, then `L_{ji} = 0` whenever `j > i + p`. RH, Theorem 2.9, p. 45; HB, Theorem 12.6,
  p. 187. Route: the graph of `Q` joins only labels at most `p` apart. By the fill theorems of
  MatrixFactorizationsAndSparseElimination 7.1–7.2, a nonzero `L_{ji}` with `j > i + p` would
  give a walk from `j` to `i` whose other vertices are smaller than `i`; its first step goes
  from `j` to a label at least `j − p > i`, which is neither `i` nor smaller than `i`. Band
  factorizations are outside that roadmap, so the band statement is owned here.

**Checks.**

- `Q = [[4, 2], [2, 5]]`: `precisionCholesky` is `[[2, 0], [1, 2]]`.
- Same `Q`: `Var(x_0 ∣ x_1) = 1/Q_{00} = 1/4 = L_{00}⁻²`, as 3.1 says.
- Same `Q`: `Var(x_1) = (Q⁻¹)_{11} = 1/4 = L_{11}⁻²`, the case of an empty future.
- Negative control (lower factor of the precision): the upper-triangular `U` with `Q = U Uᵀ` has
  `U_{00}⁻² = 5/16`, the unconditional variance `(Q⁻¹)_{00}` of `x_{0}`, not its conditional
  variance `1/4` given the future.
- `n = 4`, the 4-cycle `0 – 1 – 2 – 3 – 0` with `Q = 3I − A`: `L_{20} = 0`, since
  `F(0, 2) = {1, 3}` separates `0` from `2`.
- Same `Q`: `L_{31} = −0.204124`, and `F(1, 3) = {2}` does not separate `1` from `3`, because of
  the path through `0`.
- Same `Q`: `Var(x_i ∣ future) = L_{ii}⁻² = 0.333333, 0.375000, 0.380952, 0.466667` for
  `i = 0, 1, 2, 3`, both from Schur complements and from the factor.
- Same `Q`: `L⁻ᵀ L⁻¹ = Q⁻¹` to `2 · 10⁻¹⁶`.
- Negative control (the converse of separation): `L` lower triangular with unit diagonal and
  `L_{10} = 0.5`, `L_{20} = 0.7`, `L_{21} = 0`, `L_{30} = 0.2`, `L_{31} = 0.3`, `L_{32} = 0.4`;
  then `Q = L Lᵀ` has `Q_{21} = 0.35 ≠ 0`, so `F(1, 2) = {3}` does not separate `1` from `2` in
  the graph of `Q`, yet `L_{21} = 0`.
- The pentadiagonal `6 × 6` matrix with diagonal `4`, first off-diagonals `−1` and second
  off-diagonals `0.5` (`p = 2`): every entry of `L` more than two below the diagonal is `0`.

*Needs:* Layers 1–2; MatrixFactorizationsAndSparseElimination 7.1–7.2; Tau Ceti
`TauCeti.cholesky`, `TauCeti.cholesky_mul_transpose`,
`TauCeti.Probability.map_affine_multivariateGaussian`.

## Layer 4: improper and intrinsic Gaussian Markov random fields

Here `Q` is positive semidefinite, possibly singular.

### 4.1 Improper densities

- `pseudoDet Q`, the generalized determinant `|Q|*`: up to the sign `(−1)^{n − m}`, the trailing
  coefficient of `Matrix.charpoly`, where `m` is its trailing degree
  (`Polynomial.trailingCoeff`, `Polynomial.natTrailingDegree`). For symmetric `Q` it is the
  product of the nonzero eigenvalues, and it is `1` for the zero matrix.
- `improperDensity μ Q`, the improper density
  `(2π)^{-r/2} (|Q|*)^{1/2} exp(−(x − μ)ᵀQ(x − μ)/2)` of rank `r = Matrix.rank Q`. RH,
  Definition 3.2, (3.18), p. 93.
- **Full conditionals** (`fullConditional_improperDensity`): if `Q_{ii} > 0`, the full
  conditional at `i` (MarkovRandomFieldsAndAutoModels 1.1, with Lebesgue reference measures) is
  the density of `N(μ_i − Q_{ii}⁻¹ ∑_{j ≠ i} Q_{ij}(x_j − μ_j), Q_{ii}⁻¹)` at every `x`. RH, p. 94,
  which applies the conditional mean (2.5) to improper fields through the limit of (3.19).
  Route: completing the square in `x_i`, as in MarkovRandomFieldsAndAutoModels 4.1; the
  normalizing constant and the terms without `x_i` cancel in the ratio, and the normalizer is a
  Gaussian integral, finite and positive because `Q_{ii} > 0`.
- **Invariance along the null space** (`improperDensity_add_of_mulVec_eq_zero`): for symmetric
  `Q` and `Q v = 0`, the density is unchanged when `v` is added to `x`. Route: the cross terms
  `vᵀQ(x − μ)` and `(x − μ)ᵀQv` vanish, the first by symmetry.
- *Intrinsic fields of first order* are improper fields with `Q 1 = 0` and rank `n − 1` (RH,
  Definition 3.3, p. 94): the density is invariant under adding a constant, and the conditional
  mean of `x_i` is the affine combination of its neighbours with weights `−Q_{ij}/Q_{ii}`, which
  sum to `1`. RH, p. 94, calls it a weighted mean; the weights can be negative (Check below).

### 4.2 The first-order random walk

- `rw1Difference n`, the first-difference matrix `D` with `(Dx)_r = x_{r+1} − x_r`, and
  `rw1Precision n κ = κ DᵀD` on `n + 1` sites. RH, (3.20)–(3.22), p. 95.
- **The spectrum of the first-order random walk** (`rw1Precision_spectrum`): for `κ > 0`, `κ DᵀD`
  is positive semidefinite, annihilates the constants and has rank `n`; for
  `k = 0, …, n` the vector `cos(πk(j + 1/2)/(n + 1))` is an eigenvector with eigenvalue
  `κ(2 − 2cos(πk/(n + 1)))`; and `|κ DᵀD|* = κⁿ (n + 1)`. RH, p. 96 and (3.23), for the
  eigenvalues and the rank; the eigenvectors and the generalized determinant are an adaptation.
  Route: `DᵀD` is the Laplacian `(SimpleGraph.pathGraph (n + 1)).lapMatrix ℝ` of the path on
  `n + 1` vertices. The path theorem of [GraphSpectra](../GraphSpectra/README.md) 2.2 gives its
  eigenvalues with multiplicity, `2 − 2cos(πk/(n + 1))`, `k = 0, …, n`; the rank follows since
  only `k = 0` gives `0`, and the generalized determinant of `κ DᵀD` is `κⁿ` times the product of
  the others; with `2 − 2cos 2θ = 4 sin²θ` that product, `∏_{k=1}^{n}(2 − 2cos(πk/(n + 1)))`, is
  `(∏_{k=1}^{m−1} 2 sin(πk/(2m)))² = m` for `m = n + 1`. The eigenvector identity is proved here
  directly (the vectors are those of the proof sketch of that section): it is the sum-to-product
  formula `cos(a − h) + cos(a + h) = 2 cos h cos a` at interior rows, and at the two end rows the
  reflections `v_{−1} = v_0` and `v_{n+1} = v_n` of the cosine vector `v`.

**Checks.**

- `pseudoDet 0 = 1` for the zero matrix of every size, including the empty one.
- `pseudoDet (diag(2, 0, 3)) = 6`, the product of the nonzero eigenvalues.
- Negative control (the sign): the characteristic polynomial of `diag(2, 0)` is `X² − 2X`, whose
  trailing coefficient is `−2`, while `pseudoDet (diag(2, 0)) = 2`.
- For positive definite `Q`, `Matrix.rank Q = n` and `pseudoDet Q = det Q`, so `improperDensity μ Q`
  is the density of `N(μ, Q⁻¹)`; at `x = μ` it is `(2π)^{-n/2} (det Q)^{1/2}`.
- `n = 1`: `rw1Difference 1 = [−1, 1]` and `rw1Precision 1 κ = κ [[1, −1], [−1, 1]]`, with
  eigenvalues `0` and `2κ`.
- `rw1Difference 2` applied to `x = (0, 1, 3)` is `(1, 2)`, and `rw1Difference n` sends the
  constants to `0`.
- Negative control (direction of the difference): the backward convention `x_r − x_{r+1}` would
  give `(−1, −2)` at `x = (0, 1, 3)`; `rw1Precision` is the same for both conventions.
- `n = 0`: `rw1Precision 0 κ` is the `1 × 1` zero matrix, of rank `0`, with `pseudoDet = 1`.
- `5` sites, `κ = 1`: the eigenvalues are `0, 0.381966, 1.381966, 2.618034, 3.618034`, as the
  formula gives.
- Same matrix: the rank is `4` and `Q 1 = 0`.
- Same matrix: the cosine vectors are eigenvectors to `9 · 10⁻¹⁶`.
- Same matrix: `|Q|* = 5`; with `κ = 2`, `|Q|* = 80 = 2⁴ · 5`.
- Negative control (weights can be negative): the triangle with edge weights `w_{01} = w_{02} = 1`,
  `w_{12} = −0.3` and `Q = diag(∑_j w_{ij}) − W` is positive semidefinite (eigenvalues `0, 0.4, 3`)
  with `Q 1 = 0`, and the conditional mean of `x_{1}` has weights `1.428571` and `−0.428571`.
- Same triangle, `μ = (0.5, −1, 2)`, `x = (0.3, 0.7, −0.2)`: the full conditional at site `1`,
  computed by numerical integration, agrees with the Gaussian density of the headline to eight
  digits at `y = −1, 0.4, 2`.
- Same triangle: `|Q|* = 1.2` both from the characteristic polynomial and from the eigenvalues,
  and the density at `x + 1` equals the density at `x`.
- Negative control (symmetry in the invariance): `Q = [[0, 1], [0, 0]]` and `v = (1, 0)` have
  `Q v = 0`, but at `μ = 0`, `x = (0, 1)` the quadratic form is `0` at `x` and `1` at `x + v`.

*Needs:* MarkovRandomFieldsAndAutoModels 1.1; GraphSpectra 2.2; Mathlib `Matrix.rank`,
`Matrix.charpoly`, `Polynomial.trailingCoeff`, `Polynomial.natTrailingDegree`,
`SimpleGraph.lapMatrix`, `SimpleGraph.pathGraph`, `gaussianPDF`.

## Layer 5: stationary autoregressions on the lattice

Here `c` and `b` are finitely supported coefficients on `ℤ^d`; `c_0 = 0` and `c` is symmetric,
`c_{−s} = c_s`.

### 5.1 Conditional autoregressions

- `latticePairing s u = ⟨s, u⟩` and `torusCube d = [−π, π]^d`, as in the Conventions.
- `carSymbol c u`, the symbol `P*(u) = 1 − ∑_s c_s cos⟨s, u⟩`; `carResidual c t x`, the
  conditional residual `e_t = x_t − ∑_s c_s x_{t+s}`.
- **Existence of the stationary conditional autoregression** (`exists_car`): if `P*` has no zero
  and `σ_e² ≥ 0`, there is a centred Gaussian field on `ℤ^d` with spectral density
  `σ_e² (2π)^{-d}/P*`, and for it `Cov(e_s, x_t) = σ_e²` if `s = t` and `0` otherwise, and
  `Cov(e_t, e_{t+s}) = σ_e² (1_{s=0} − c_s)`. GG, Definition 1.9 and Proposition 1.7, p. 31.
  Route: the mean of `P*` over the cube is `1`, and `P*` is continuous and periodic without
  zeros, so `P* > 0` and the density is bounded; by the lattice form of SecondOrderRandomFields
  2.1 its Fourier coefficients form a positive definite function on `ℤ^d`, and
  SecondOrderRandomFields 1.4 gives the field; `Cov(e_s, x_t)` is the Fourier coefficient at
  `t − s` of `σ_e² (2π)^{-d} P*/P* = σ_e² (2π)^{-d}`, and the residual covariance follows by
  linearity and the symmetry of `c`.
- **The conditional autoregression property** (`condExp_car`): for a centred Gaussian field with
  this covariance, `E(x_t ∣ x_s, s ≠ t) = ∑_s c_s x_{t+s}` almost surely, and the conditional
  variance is `σ_e²`. GG, §1.7.3, p. 30; Cressie, (6.3.12) and (6.3.15), pp. 407–408, on a
  finite lattice. Route: `e_t` is jointly Gaussian with the field and uncorrelated with every
  `x_{s}`, `s ≠ t`, so it is independent of the σ-algebra they generate (Mathlib's
  `ProbabilityTheory.IsGaussianProcess.indepFun_of_covariance_eq_zero`); `c_0 = 0`, so
  `∑_s c_s x_{t+s}` is measurable for that σ-algebra. No sign condition on `σ_e²` is needed: a
  negative `σ_e²` makes the variance of `x_t` negative, so the hypotheses cannot hold.

### 5.2 Simultaneous autoregressions

- `sarSymbol b u`, the symbol `P(u) = 1 − ∑_s b_s e^{i⟨s, u⟩}`; `sarResidual b t x`, the
  innovation `ε_t = x_t − ∑_s b_s x_{t+s}`.
- **Existence of the stationary simultaneous autoregression** (`exists_sar`): if `P` has no zero
  and `σ² ≥ 0`, there is a centred Gaussian field with spectral density `σ² (2π)^{-d}/|P|²`
  whose innovations are white noise of variance `σ²`. Cressie, (6.3.5)–(6.3.6), p. 405; GG,
  Example 1.8, p. 29, for the four-neighbour case. Route: as in 5.1; the innovation at `t` is a
  finite linear filter of the field with transfer function `P`, so it has spectral density
  `|P|² σ² (2π)^{-d}/|P|²`. The model has `b_{0} = 0`, but the statement holds for every `b`.
- `sarToCar b`, the coefficients `c_h = (b_h + b_{−h} − ∑_s b_{s+h} b_s)/(1 + ∑_s b_s²)` for
  `h ≠ 0`, built from `Finsupp.mapDomain` and the autocorrelation of `b`.
- **The symbol identity** (`sarSymbol_normSq_eq`): for every `b`, `sarToCar b` is symmetric
  with `c_{0} = 0`; and if `b_{0} = 0`, `|P(u)|² = (1 + ∑_s b_s²) P*(u)` for every `u`, where
  `P*` is the symbol of `sarToCar b`. GG, Proposition 1.8(1), p. 32, and Example 1.9, p. 33;
  Cressie, (6.3.16)–(6.3.17), p. 409, on a torus. Route: expand `|P|² = P(u) P(−u)`; the product
  of `b_s e^{i⟨s,u⟩}` and `b_{s'} e^{−i⟨s',u⟩}` contributes to lag `s − s'`, and the
  autocorrelation `∑_s b_{s+h} b_s` is symmetric in `h`.
- *Every simultaneous autoregression is a conditional one*: for `b_{0} = 0` with `P` without
  zeros, the simultaneous autoregression of `exists_sar` with innovation variance `σ²` is the
  conditional autoregression of 5.1 with coefficients `sarToCar b` and
  `σ_e² = σ²/(1 + ∑_s b_s²)`. Route: by the symbol identity the two spectral densities agree, and
  `P* = |P|²/(1 + ∑_s b_s²)` has no zero; a centred Gaussian field is determined by its
  covariance. MarkovRandomFieldsAndAutoModels 4.3 is the finite-site analogue.

### 5.3 Dimension one and higher

- **On `ℤ` every conditional autoregression is a simultaneous one**
  (`exists_sar_eq_car_of_dim_one`): for `d = 1` and `σ_e² > 0` there are `b`, supported on
  positive lags, and `τ² > 0` with `P_b(u) ≠ 0` for every `u` and `σ_e²/P* = τ²/|P_b|²`. GG,
  Proposition 1.8(1), p. 32, whose proof cites the Fejér–Riesz theorem. Route: `P* > 0` (5.1)
  is the Laurent polynomial with coefficients `1` at `0` and `−c_k` at `k ≠ 0` on the unit circle,
  so the Fejér–Riesz theorem of PositiveDefiniteSequencesAndToeplitzForms 4.1 gives a unique
  polynomial `q` of degree at most `max {k : c_k ≠ 0}` with no zero in the open disc, `q(0) > 0`
  and `P* = |q|²` on the circle. The polynomial with the conjugated coefficients has the same
  three properties, because `P*` has real coefficients, so `q` is real by uniqueness; `q` has no
  zero on the circle because `P* > 0`. Then `b_{k} = −q_{k}/q_{0}` for `k ≥ 1` and
  `τ² = σ_e²/q_{0}²`.
- `nearestNeighbourCar d c`, the coefficients `c_{±e_k} = c`.
- **In dimension `d ≥ 2` the inclusion is strict** (`not_exists_sar_nearestNeighbourCar`): for
  `c ≠ 0` and `σ_e² > 0`, no simultaneous autoregression has a spectral density proportional to
  `σ_e²/P*` for the nearest-neighbour coefficients. The conditional autoregression exists when
  `2d|c| < 1` (5.1); for `d ≤ 2` only then (`P*` takes negative values for `2d|c| > 1`, and
  `1/P*` is not integrable at `2d|c| = 1`), while for `d ≥ 3` it also exists at `2d|c| = 1`
  (boundary list); for the other `c` the statement is about symbols. GG, Proposition 1.8(2),
  pp. 32–33, whose proof assumes that the support of `b` lies in that of `c`. Route (directional
  degrees): where `P* ≠ 0` the identity forces `τ² ≠ 0` and `P_b(u) ≠ 0`, so `σ_e² |P_b|² = τ² P*`
  there; the zeros of the nonzero trigonometric polynomial `P*` have empty interior, so the identity
  holds everywhere by continuity, and integrating against `e^{−i⟨h, u⟩}` over the cube makes it an
  identity of Laurent polynomials, `σ_e² P_b(z) P_b(z⁻¹) = τ² P*(z)` in the group algebra of `ℤ^d`.
  For a direction `w` among `e_{1}`, `e_{2}`, `e_{1} + e_{2}` and `e_{1} − e_{2}`, choose an
  injective additive degree `D : ℤ^d → ℝ` that refines `⟨w, ·⟩` on the supports involved (add a
  small generic linear form); Mathlib's `AddMonoidAlgebra.supDegree_mul` gives that the top
  `D`-degree of the product is the sum of the top degrees of the factors, so the `w`-width of the
  support of `P_b(z)` (nonempty, since `P_b(z)` is not identically `0`; the width is unchanged by
  translation, so `b_{0}` may be any value) equals the largest value of `⟨w, ·⟩` on `{0, ±e_k}`,
  namely `1`. The projection of that support to the first two coordinates is then a set of lattice
  points of width `1` in the directions `x`, `y`, `x + y` and `x − y`, and no such set exists: it
  lies in a unit square, needs both columns and both rows, and may contain neither diagonal pair.

**Checks.**

- `latticePairing (Pi.single 0 1) u = u 0`.
- `latticePairing s 0 = 0` for every `s`, so every symbol `P*` and `P` takes the value
  `1 − ∑_s c_s` or `1 − ∑_s b_s` at `u = 0`.
- Negative control (angular frequencies): `cos(latticePairing (Pi.single 0 1) (Pi.single 0 π))`
  is `cos π = −1`; the pairing `2π ∑_k s_k u_k` of the unit-cube convention would give
  `cos 2π² = 0.629682`.
- `torusCube d` has Lebesgue measure `(2π)^d`.
- Negative control (closed cube): the corner `(π, …, π)` lies in `torusCube d`, but not in the
  half-open cube of SecondOrderRandomFields 2.1; the two differ by a null set, so integrals over
  them agree.
- `d = 0`: `torusCube 0` is the single point of `Fin 0 → ℝ`, of measure `1`; `c = 0`,
  `P* = 1`, and the field of `exists_car` is one Gaussian variable of variance `σ_e²`.
- Negative control (the factor `(2π)^{-d}`): for `c = 0` the density `σ_e² (2π)^{-d}` gives
  `r(0) = σ_e²`; the density `σ_e²` without the factor would give `r(0) = (2π)^d σ_e²`.
- `d = 1`, `c_{±1} = 0.3`: `P*(0) = 0.4` and `P*(π) = 1.6`, and the mean of `P*` over `[−π, π]` is
  `1`.
- `d = 1`, `c_{±1} = 0.3`, `σ_e² = 1.7`: `Cov(e_0, x_h) = 1.7, 0, 0, 0` for `h = 0, …, 3`.
- Same field: `Cov(e_0, e_s) = 1.7, −0.51, 0` for `s = 0, 1, 2`, with `−σ_e² c_1 = −0.51`.
- Negative control (residual against field): `Cov(e_0, x_0) = σ_e² = 1.7`, not the variance
  `r(0) = 2.125` of `x_{0}`.
- Same field: the Fejér–Riesz factor is `q = q_0(1 − z/3)`, so `b_{1} = 1/3` (from
  `2b/(1 + b²) = 0.6`), and the AR(1) covariance `σ² b^h/(1 − b²)` with
  `σ² = σ_e²(1 + b²) = 1.888889` reproduces the covariances `2.125000, 0.708333, 0.236111` of the
  conditional autoregression at `h = 0, 1, 2`.
- Negative control (innovation against conditional residual): for the same field and `b_{1} = 1/3`,
  the innovations `ε_t = x_t − x_{t+1}/3` have `Cov(ε_0, ε_1) = 0` and variance `1.888889 = σ²`,
  while the conditional residuals have `Cov(e_0, e_1) = −0.51`.
- `d = 2`, `c = 0.2` on the four neighbours: `r(0) = 1.270249`, `r(e_1) = 0.337812`, and
  `r(0) − 4c r(e_1) = 1.000000 = σ_e²`, the residual identity at `s = t`.
- `b` on `ℤ²` with `b_{(1,0)} = 0.2`, `b_{(0,1)} = −0.1`, `b_{(−1,1)} = 0.15`, `b_{(2,0)} = 0.05`:
  `sarToCar b` is symmetric, has `12` lags, and `c_{(1,0)} = 0.190698`.
- Same `b`: `|P|² = (1 + ∑ b²) P* = 0.621024` at `u = (0.3, −1.1)`, and the two sides agree to
  `10⁻¹²` at `u = (2.0, 0.7)` and `(−2.5, 3.0)`.
- Negative control (the autocorrelation term of `sarToCar`): without `∑_s b_{s+h} b_s` the right
  side at `u = (0.3, −1.1)` is `0.650061`, not `0.621024`.
- The four-neighbour simultaneous autoregression with coefficients `a` on `±e_1` and `b` on
  `±e_2` (`a = 0.1`, `b = 0.15`) has a conditional form supported on `12` lags, with
  `κ² = (1 + 2a² + 2b²)⁻¹`, `c_{e_1} = 2aκ²`, `c_{2e_1} = −a²κ²` and `c_{e_1+e_2} = −2abκ²`
  (and symmetric values); these reproduce `κ²|P|² = P*` to `2 · 10⁻¹⁶`. GG, Example 1.9(2),
  p. 33, prints `c_{2e_1}` and `c_{2e_2}` as `2a²κ²` and `2b²κ²`, and Cressie, p. 409, prints the
  corresponding torus coefficients with the wrong signs.
- For `c ≠ 0`, `nearestNeighbourCar d c` has `2d` lags; for `c = 0` it is `0`.
- The symbol of `nearestNeighbourCar d c` is `1 − 2c ∑_k cos u_k`.
- Negative control (existence range in `d = 2`): `1 − 2c(cos u_1 + cos u_2)` has no zero exactly
  when `|c| < 1/4`; at `c = 1/4` it vanishes at `u = 0`.
- `d = 3`, `c = 1/6`: `P*` vanishes only at `u = 0`, quadratically, and
  `(2π)^{-3} ∫ 1/P* du = 3W = 1.516386` with Watson's integral `W = 0.505462`, so the conditional
  autoregression exists although `P*` has a zero; 5.1 does not cover this case.

*Needs:* SecondOrderRandomFields 1.4, 2.1; PositiveDefiniteSequencesAndToeplitzForms 4.1;
Mathlib `IsGaussianProcess`, `ProbabilityTheory.IsGaussianProcess.indepFun_of_covariance_eq_zero`,
`Finsupp.mapDomain`, `AddMonoidAlgebra.supDegree_mul`.

## Layer 6: Whittle's equation and the Matérn field

Here `κ > 0` and `α = ν + d/2`; `ν > 0` wherever a finite measure or a covariance is asserted.
The dimension `d` may be `0`, where `ℝ^0` is a point and every statement reduces to the point
mass `κ^{-2ν}`.

### 6.1 The spectral equation

- `whittleDensity d ν κ k = (2π)^{-d} (κ² + ‖k‖²)^{-α}` and `whittleVariance d ν κ`.
- `IsWhittleSpectral d ν κ F`: the measure `F` satisfies `(κ² + ‖k‖²)^α F = (2π)^{-d} dk`, the
  spectral form of `(κ² − Δ)^{α/2} x = W` for white noise `W`, whose spectral measure is
  `(2π)^{-d}` times Lebesgue measure.
- **The spectral equation has a unique finite solution** (`isWhittleSpectral_iff`): a finite
  measure satisfies `IsWhittleSpectral d ν κ` if and only if it has the density
  `whittleDensity d ν κ`. LRL, (2), p. 426, for the equation, and (3)–(4), p. 427, for the
  spectrum of its stationary solutions; Chilès–Delfiner, p. 91 and p. 213. Route: the weight
  `(κ² + ‖k‖²)^α` is measurable, positive and finite, so multiplying by it is inverted by
  multiplying by its reciprocal (`withDensity` of a product). For `ν ≤ 0` and `d ≥ 1` the
  density measure is infinite and both sides are false.
- **The Whittle measure is Matérn** (`charFun_whittleMeasure`): for `ν > 0` the measure with
  density `whittleDensity d ν κ` is finite, and its characteristic function is
  `σ² φ_{ν,1/κ}(‖h‖)` with `σ² = whittleVariance d ν κ`. LRL, p. 427, for `σ²`; Chilès–Delfiner,
  p. 213, for the spectrum. Route: `whittleDensity d ν κ = σ²` times the Matérn spectral density
  of SecondOrderRandomFields 4.1 with `θ = 1/κ`, by the algebra
  `(κ² + ‖k‖²)^{-α} = κ^{-2α}(1 + κ^{-2}‖k‖²)^{-α}`; then that section's characteristic function,
  which it states for every `d`.
- Scaling the solution by `τ ≠ 0` divides the variance by `τ²`, an adaptation of LRL, (12),
  p. 436, to constant `τ`. Route: the spectral measure of `τ x` is `τ² F`, so the equation for
  `τ x` makes `F` the Whittle measure divided by `τ²`.

### 6.2 Stationary and nonstationary solutions

- **Stationary solutions are Matérn fields** (`IsSecondOrderStationary.whittle_iff`): for a
  mean-square continuous second-order stationary field on `ℝ^d`, every finite measure whose
  characteristic function is the covariance solves the spectral equation if and only if the
  covariance is `σ² φ_{ν,1/κ}(‖h‖)`. LRL, p. 427, which states the equation in a loose form and
  restricts to stationary solutions. Route: SecondOrderRandomFields 2.1 gives a finite measure
  `F` with `charFun F` the covariance; if it solves the equation, 6.1 identifies it with the
  Whittle measure, whose characteristic function is Matérn. Conversely, a finite measure with the
  Matérn characteristic function equals the Whittle measure by Mathlib's
  `MeasureTheory.Measure.ext_of_charFun`, and 6.1 applies.
- **Nonstationary null solutions** (`helmholtz_exp_inner`): for a unit vector `e`,
  `x ↦ exp(κ⟪e, x⟫)` solves `(κ² − Δ)u = 0`. LRL, p. 427, for `α ≥ 2`. Route: the Hessian of
  `exp(κ⟪e, ·⟫)` is `κ² exp(κ⟪e, x⟫) e eᵀ`, whose trace is `κ² exp(κ⟪e, x⟫)` because `‖e‖ = 1`
  (Mathlib's `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`). Adding such a
  function to a stationary solution gives an unbounded solution of the integer-order equation,
  which is why 6.2 restricts to stationary fields.

**Checks.**

- `d = 1`: `whittleVariance` agrees to seven digits with `(2π)^{-d} ∫ (κ² + ‖k‖²)^{-α} dk` by
  quadrature, `0.3846154` at `(ν, κ) = (0.5, 1.3)` and `0.7288630` at `(1.5, 0.7)`.
- `d = 2`: the same agreement, `0.0198944` at `(1, 2)`, `0.2652582` at `(0.3, 1)` and
  `0.1546695` at `(1.5, 0.7)`, by radial quadrature.
- `d = 3`: the same agreement, `0.0192323` at `(0.8, 1.1)`, by radial quadrature.
- `d = 0`, `ν = 0.7`, `κ = 1.3`: `whittleVariance 0 ν κ = κ^{-2ν} = 0.692595`, the mass of the
  Whittle measure on the point `ℝ^0`.
- `d = 1`, `ν = 1.5`, `κ = 0.7`, `h = 0.9`: the Fourier integral of the density is `0.632744`,
  and `σ² φ_{ν,1/κ}(h)` is `0.632744`.
- Negative control (scale parametrization): with `θ = κ` in place of `1/κ` the correlation at
  `h = 0.9` above is `φ_{1.5,0.7}(0.9) = 0.6319`, against the correct `0.8681`.
- Negative control (`IsWhittleSpectral`): for `d ≥ 1`, Lebesgue measure times `(2π)^{-d}`, the
  spectral measure of white noise, does not satisfy it, since `(κ² + ‖k‖²)^α` is not `1`.
- `d = 0`, `ν = 0.7`, `κ = 1.3`: the point mass of mass `κ^{-2ν} = 0.692595` satisfies
  `IsWhittleSpectral`, and the point mass of mass `1` does not.
- `d = 2`, `κ = 1.3`, `e = (0.6, 0.8)`: the central second difference with step `10⁻⁴` gives
  `κ²u − Δu = −7.5 · 10⁻⁹` at `(0.2, −0.5)`.
- Negative control (unit vector): for `e = (0.3, 0.4)`, `‖e‖ = 0.5`, `Δ exp(κ⟪e, ·⟫)` is
  `κ²‖e‖² exp(κ⟪e, ·⟫)`, so `κ²u − Δu = 0.75κ²u = 1.056590` at `(0.2, −0.5)`, not `0`.

*Needs:* SecondOrderRandomFields 1.1, 1.3, 1.5, 2.1, 4.1; Mathlib `charFun`,
`MeasureTheory.Measure.ext_of_charFun`, `Laplacian.laplacian`,
`InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`.

## Layer 7: the finite-element approximation

Here `C` is positive definite, `G` positive semidefinite, `κ > 0` and `K = κ²C + G`; on a mesh,
`C_{ij} = ⟨ψ_i, ψ_j⟩` and `G_{ij} = ⟨∇ψ_i, ∇ψ_j⟩` for the hat functions `ψ_i`, but the headlines
use only these matrix properties.

### 7.1 Precisions and Galerkin weights

- `femPrecision K C α`, the precisions `Q_α`. LRL, Result 2, (10), p. 431, and (9), p. 430, for
  `C`, `G` and `K`.
- **The precisions are positive definite** (`femPrecision_posDef`). Route: `K` is positive
  definite; `Q_{α+2} = (C⁻¹K)ᵀ Q_α (C⁻¹K)` with `C⁻¹K` invertible, by two-step induction.
- **Galerkin weights are Gaussian** (`hasLaw_galerkinWeights`): for an isonormal process `W` on
  `H`, vectors `ψ_i ∈ H` with Gram matrix `M` and positive definite `K`, the weights
  `K⁻¹(W ψ_i)_i` have law `N(0, K⁻¹ M K⁻¹)`; when `M = K` this is `N(0, Q_1⁻¹)` (the least-squares
  solution of LRL, with test functions `(κ² − Δ)^{1/2} ψ_i`), and when `M = C` with `C` positive
  definite it is `N(0, Q_2⁻¹)` (the Galerkin solution). LRL, Theorem 2, p. 451. Route: the vector
  `(W ψ_i)_i` is Gaussian with covariance `M` (WienerChaosAndMalliavinCalculus 1.1); apply
  `TauCeti.Probability.map_affine_multivariateGaussian` with `K⁻¹`.
- **The iterated equation** (`hasLaw_femPrecision_add_two`): if `w ~ N(0, Q_α⁻¹)`, then
  `K⁻¹ C w ~ N(0, Q_{α+2}⁻¹)`. LRL, Theorem 2, p. 451, the recursive case. Route:
  `K⁻¹ C Q_α⁻¹ C K⁻¹ = (K C⁻¹ Q_α C⁻¹ K)⁻¹`.

### 7.2 The lumped approximation

- **Markov structure** (`femPrecision_eq_zero_of_lt_edist`): if `C` is diagonal and `K` vanishes
  off the edges of a graph, then `(Q_α)_{ij} = 0` whenever the graph distance `SimpleGraph.edist`
  from `i` to `j` exceeds `α`. LRL, Appendix C.5, p. 453, with remark (b) after Result 2, p. 431,
  for the lumped mass matrix `C̃_{ii} = ⟨ψ_i, 1⟩`, which is positive. Route: a product of
  matrices supported within distances `a` and `b` is supported within `a + b`; `C⁻¹` is diagonal
  (the zero matrix, by Mathlib's junk inverse, when `C` is singular); induct.

### 7.3 Convergence

- **Convergence of Galerkin covariances** (`tendsto_inner_galerkinCovariance`): for a bounded
  operator `J : V → H` between real Hilbert spaces and subspaces `U n` of `V` such that every
  vector is a limit of vectors `w n ∈ U n`, `⟪f, (J P_n J†)^α g⟫ → ⟪f, (J J†)^α g⟫` for all
  `f, g ∈ H` and `α ∈ ℕ`, where `P_{n}` is `Submodule.starProjection` and `J†` is
  `ContinuousLinearMap.adjoint`. An adaptation of LRL, Theorem 3, p. 451, with Definitions 7–9,
  p. 450. Route: `P_{n} v → v` for every `v` by the best-approximation property of the projection,
  `P_{n}` has norm at most `1`, and induction on `α`.
- In LRL's setting `V` is the energy space of the Neumann problem, `H = L²`, `J` the inclusion,
  `J J†` the resolvent, and `⟪f, (J P_n J†)^α g⟫` the covariance of the Galerkin solution tested
  against `f` and `g`; that identification needs Sobolev spaces and meshes and lies beyond this
  roadmap (boundary list).

### 7.4 The Neumann problem on an interval

- **The Neumann covariance is a folded Matérn covariance** (`neumannCovariance_eq_folded`): for
  `α > 1/2`, `κ > 0`, `L > 0` and `r = σ² φ_{α−1/2,1/κ}` with `σ² = whittleVariance 1 (α − 1/2) κ`,
  the cosine series `∑_{k ≥ 0} λ_k cos(πku/L) cos(πkv/L)` with `λ_0 = (κ^{2α} L)⁻¹` and
  `λ_k = 2 L⁻¹ (κ² + (πk/L)²)^{-α}` converges and equals
  `∑_{k ∈ ℤ} (r(v − u − 2kL) + r(v + u − 2kL))`. An adaptation of LRL, Theorem 1, p. 446,
  stated there for integer `α` and for the covariance of the Neumann solution: here `α > 1/2` is
  real and the series with the eigenvalues (35) of Appendix D.1, p. 453, takes the place of that
  covariance. Route: Poisson summation (Mathlib's
  `Real.tsum_eq_tsum_fourier_of_rpow_decay`) for `r`, whose
  Fourier transform is the Whittle density of 6.1 at `d = 1`, applied at `v − u` and `v + u`
  with period `2L`; the product formula `2 cos a cos b = cos(a − b) + cos(a + b)` matches the
  two sums. The identification of the left side with the covariance of the solution of the
  Neumann problem is a boundary item.

### 7.5 The lattice approximation

- **Marginal variance of the lattice approximation** (`tendsto_latticeMaternVariance`): for
  `ν > 0`, `(a − 4)^ν (2π)^{-2} ∫_{[−π,π]²} (a − 2cos ω_1 − 2cos ω_2)^{-(ν+1)} dω → 1/(4πν)` as
  `a ↓ 4`. LRL, p. 428, which states the approximation `1/(4πν(a − 4)^ν)`. Route: the symbol is
  `(a − 4) + ‖ω‖² + O(‖ω‖⁴)` at `0` and bounded below by `a − 4 + c‖ω‖²` on the cube; after the
  substitution `ω = (a − 4)^{1/2} η`, dominated convergence gives
  `(2π)^{-2} ∫_{ℝ²} (1 + ‖η‖²)^{-(ν+1)} dη = 1/(4πν)`.
- The lattice field with precision symbol `a − 2cos ω_1 − 2cos ω_2` is the four-neighbour
  conditional autoregression of 5.1 with `c = 1/a` and `σ_e² = 1/a`; with `α = ν + 1` the
  symbol is raised to the power `α`.

**Checks.**

- `C = [[2, 0.5, 0], [0.5, 2, 0.5], [0, 0.5, 2]]`, `G = [[1, −1, 0], [−1, 2, −1], [0, −1, 1]]`,
  `κ = 1`: the smallest eigenvalues of `Q_{1}`, `Q_{2}`, `Q_{3}` are `2.634`, `2.662`, `2.665`.
- Same matrices: `K⁻¹CK⁻¹ = Q_2⁻¹` to `2 · 10⁻¹⁶`.
- Same matrices: `(K⁻¹C) Q_1⁻¹ (K⁻¹C)ᵀ = Q_3⁻¹` to `10⁻¹⁶`.
- Negative control (`κ > 0`): with `κ = 0`, `K = G` has eigenvalue `0`, so `Q_1` is not positive
  definite.
- `[0, 1]` with `n` equally spaced nodes, Neumann boundary, `κ = 3`, `α = 2`, exact mass matrix:
  the variance of the midpoint weight converges to `0.013293`, the value of the series of 7.4
  (`0.013296`, `0.013293`, `0.013293` for `n = 21, 81, 321`).
- Same mesh, lumped mass matrix: the same limit (`0.013317`, `0.013294`, `0.013293`).
- Same mesh, `n = 21`: the lumped `Q_2` has bandwidth `2`, as 7.2 predicts on the path graph.
- Negative control (lumping): on the same mesh `Q_2` with the exact mass matrix has all `441`
  entries nonzero.
- Path on `5` nodes, `C = diag(1, 2, 1, 2, 1)`, `K = C +` the path Laplacian: `Q_2` has bandwidth
  `2` and `Q_{4}` bandwidth `4`.
- 7.4, `α = 1`, `κ = 2`, `L = 1`: series and folded sum agree, `0.193739` at `(0.3, 0.7)` and
  `0.141330` at `(0.1, 0.95)`.
- 7.4, `α = 2`, `κ = 3`, `L = 1`: `0.01034745` at `(0.3, 0.7)`; `α = 1.5`, `κ = 1.7`, `L = 2`:
  `0.07893077` at `(0.3, 1.1)`.
- 7.5, `ν = 1`: the ratio of the lattice variance to `1/(4πν(a − 4)^ν)` is `1.04563`, `1.00756`,
  `1.00105` at `a = 4.1, 4.01, 4.001`.
- 7.5, `ν = 2`: the same ratio is `1.01356`, `1.00127`, `1.00013`.

*Needs:* Layers 1, 5 and 6; WienerChaosAndMalliavinCalculus 1.1; Mathlib `SimpleGraph.edist`,
`Submodule.starProjection`, `ContinuousLinearMap.adjoint`,
`Real.tsum_eq_tsum_fourier_of_rpow_decay`; Tau Ceti
`TauCeti.Probability.map_affine_multivariateGaussian`.

## Downstream consumers

No other roadmap consumes this one.
[MathematicalStatisticsHighDimensional](../MathematicalStatisticsHighDimensional/README.md)
§§7.3–7.4 estimate the graph `{(j, k) : Θ_{jk} ≠ 0}` of a Gaussian vector by neighbourhood
selection and the graphical lasso; `gaussianLaw_markov_tfae` identifies that graph with the
conditional independence graph.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Gaussian vectors through their precision.** The canonical density; conditional means,
   variances and partial correlations; conditional independence and zero precision entries;
   conditioning on a block and on noisy observations in canonical form.
2. **Markov properties.** The three Markov properties of laws on a power of a standard Borel
   space, global implies local implies pairwise, agreement with the finite theory, their
   equivalence for Gaussian laws with the vanishing of the precision, and the minimality of the
   graph of a GMRF.
3. **Cholesky factors.** Sampling, the conditional law given the future, zeros and conditional
   independence, zeros forced by separation, bandwidth.
4. **Improper fields.** The generalized determinant and improper density, full conditionals,
   invariance along the null space, the spectrum of the first-order random walk.
5. **Lattice autoregressions.** Existence and residual covariances of conditional and
   simultaneous autoregressions, the conditional autoregression property, the conditional form
   of a simultaneous autoregression, equality of the classes on `ℤ`, and strictness for the
   nearest-neighbour model in dimension two and higher.
6. **Whittle's equation.** Uniqueness of the spectral solution, its Matérn characteristic
   function and variance, the stationary solutions, and the nonstationary null solutions.
7. **Finite elements.** Positive definiteness of the precisions, the laws of the Galerkin
   weights and of the iteration, the Markov structure of the lumped approximation, Galerkin
   covariance convergence, the folded Matérn covariance of the Neumann problem on an interval,
   and the marginal variance of the lattice approximation.

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- full conditionals and the Markov property of a density:
  [MarkovRandomFieldsAndAutoModels](../MarkovRandomFieldsAndAutoModels/README.md) 1.1
  (local copies `siteNormalizer`, `fullConditional`) and 1.2–1.3;
- finite conditional independence and its Markov properties:
  [GraphicalModelsAndConditionalIndependence][gm]
  1.1–1.2 and 2.1–2.2 (local copies `margin`, `CondIndep`, `Separates`, `IsPairwiseMarkov`,
  `IsLocalMarkov`, `IsGlobalMarkov`);
- second-order fields, stationarity, stationary Gaussian fields with given covariance,
  mean-square continuity, spectral measures and the Matérn family:
  [SecondOrderRandomFields](../SecondOrderRandomFields/README.md) 1.1, 1.3–1.5, 2.1 and 4.1
  (local copies `IsSecondOrderField`, `IsSecondOrderStationary`, `stationaryCov`,
  `IsMeanSquareContinuous`, `maternCorrelation`, `positiveAxisBesselK`);
- the Fejér–Riesz theorem:
  [PositiveDefiniteSequencesAndToeplitzForms][pd]
  4.1;
- the fill-path theorem and the Cholesky fill theorem:
  [MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
  7.1–7.2;
- the Laplacian spectrum of the path: [GraphSpectra](../GraphSpectra/README.md) 2.2;
- isonormal processes:
  [WienerChaosAndMalliavinCalculus](../WienerChaosAndMalliavinCalculus/README.md) 1.1 (local
  copy `IsIsonormal`);
- the single-coordinate Gaussian regression:
  [MathematicalStatisticsHighDimensional](../MathematicalStatisticsHighDimensional/README.md) 7.3;
- Gaussian densities, affine images, conditioning, weak union and Cholesky factors: Mathlib and
  Tau Ceti, as listed under [Exact supplier contracts](#exact-supplier-contracts).

Overlaps: the conditional mean of 1.3 is the mean of the regression of
MathematicalStatisticsHighDimensional 7.3, derived from it here with a mean `μ` and on `ι → ℝ`;
the observation update of 1.2 is the case of
[KalmanFiltering](../KalmanFiltering/README.md) 3.1 at time `0` with observation matrix `1`,
here in canonical form and proved from the block conditioning of 1.2; the implications of 2.1
for finite state spaces are those of GraphicalModelsAndConditionalIndependence 2.4, here for
every standard Borel state space; the full conditionals of 4.1 extend the Gaussian conditional
specifications of MarkovRandomFieldsAndAutoModels 4.1 to singular precisions; the zeros forced by
separation in 3.2 are the Cholesky fill of MatrixFactorizationsAndSparseElimination 7.1–7.2 in
the language of conditional independence, and the bandwidth of 3.3 a corollary of the same two
sections; and the eigenvalues of the first-order random walk in 4.2 are the Laplacian spectrum
of the path, GraphSpectra 2.2.

Neighbours that are separate subjects: kriging and likelihood inference for spatial data, which
belong to another roadmap of the spatial-statistics family; estimation of Gaussian graphical
models (MathematicalStatisticsHighDimensional §§7.3–7.4); infinite-volume Gibbs measures
([GibbsMeasuresAndTheIsingModel](../GibbsMeasuresAndTheIsingModel/README.md)); Sobolev spaces and
the weak Neumann problem ([PDE](../PDE/README.md) §§1.1, 4.5–4.6).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Exact supplier contracts

### From Mathlib

- **Laws:** `multivariateGaussian`, `gaussianReal`, `gaussianPDF`, `IsGaussianProcess` with
  `ProbabilityTheory.IsGaussianProcess.indepFun_of_covariance_eq_zero`, `HasLaw`,
  `IndepFun`, `charFun`, `MeasureTheory.Measure.ext_of_charFun`.
- **Conditional laws and independence:** `condDistrib`,
  `condDistrib_ae_eq_of_measure_eq_compProd` (`Mathlib/Probability/Kernel/CondDistrib.lean`);
  `CondIndepFun` with the notation `X ⟂ᵢ[Z, hZ; μ] Y` and
  `condIndepFun_iff_condDistrib_prod_ae_eq_prodMkRight`
  (`Mathlib/Probability/Independence/Conditional.lean`); `Finset.restrict`,
  `Finset.measurable_restrict`.
- **Linear algebra:** `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.toBlocks₁₁`, `Matrix.rank`,
  `Matrix.charpoly`, `Polynomial.trailingCoeff`, `Polynomial.natTrailingDegree`.
- **Graphs, coefficients and degrees:** `SimpleGraph.neighborFinset`, `SimpleGraph.edist`
  (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`), `Finsupp.mapDomain`,
  `AddMonoidAlgebra.supDegree_mul` (`Mathlib/Algebra/MonoidAlgebra/Degree.lean`).
- **Analysis:** `Submodule.starProjection`, `ContinuousLinearMap.adjoint`, `Laplacian.laplacian`
  with `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis`
  (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`), and Poisson summation
  `Real.tsum_eq_tsum_fourier_of_rpow_decay` (`Mathlib/Analysis/Fourier/PoissonSummation.lean`).

### From Tau Ceti

- `TauCeti.Probability.multivariateGaussianPDFReal` and
  `TauCeti.Probability.multivariateGaussian_eq_withDensity`
  (`TauCeti/Probability/Distributions/Gaussian/Density.lean`).
- `TauCeti.Probability.map_affine_multivariateGaussian`: the image of `N(m, S)` under
  `x ↦ Lx + c` is `N(Lm + c, L S Lᵀ)` (`TauCeti/Probability/Distributions/Gaussian/Affine.lean`).
- `TauCeti.Probability.multivariateGaussian_zero_right`, the law `N(m, 0)` is the point mass at
  `m`, and `TauCeti.Probability.indepFun_sumEquivProd_multivariateGaussian_iff`, two
  complementary blocks of a Gaussian vector are independent exactly when their cross-covariance
  vanishes (`TauCeti/Probability/Distributions/Gaussian/Multivariate.lean`).
- `TauCeti.Probability.condDistrib_multivariateGaussian`, with `EuclideanSpace.gaussianCondKernel`,
  `EuclideanSpace.gaussianCondMean`, `Matrix.gaussianCondCov` and
  `ProbabilityTheory.HasLaw.indepFun_gaussianResidual`: the conditional law of a block of a
  Gaussian vector indexed by `ι ⊕ κ` for positive semidefinite covariance
  (`TauCeti/Probability/Distributions/Gaussian/Conditional/Basic.lean`).
- `TauCeti.Probability.condIndep_of_condIndep_of_le_of_le` and
  `TauCeti.Probability.condIndepFun_domRestrict_of_subset`: weak union, for a standard Borel
  space and for coordinate restrictions on `ι → α`
  (`TauCeti/Probability/Independence/Conditional.lean`).
- `TauCeti.cholesky` and `TauCeti.cholesky_mul_transpose`: the lower Cholesky factor with
  positive diagonal of a positive definite matrix indexed by `Fin p`
  (`TauCeti/LinearAlgebra/Matrix/Cholesky/Basic.lean`).

### From MarkovRandomFieldsAndAutoModels

[MarkovRandomFieldsAndAutoModels](../MarkovRandomFieldsAndAutoModels/README.md) supplies:
- 1.1, the normalizer `siteNormalizer` and the full conditional `fullConditional` of a density
  with respect to a product reference measure (local copies), used in 4.1;
- 1.2–1.3, the Markov property of a density with respect to a graph and its local Markov
  property in Mathlib's sense, for a probability law `(Measure.pi ρ).withDensity π` with `π`
  measurable, `ρ i` σ-finite and each factor a nonempty standard Borel space, used in the last
  bullet of 2.1.

Its 4.1 (Gaussian conditional specifications) and 4.3 (the finite simultaneous autoregression)
are overlaps, not suppliers: 4.1 here repeats the completing-the-square route of the former for
singular `Q`, and 5.2 is the stationary analogue of the latter.

### From SecondOrderRandomFields

[SecondOrderRandomFields](../SecondOrderRandomFields/README.md) supplies:
- 1.1, 1.3 and 1.5, second-order fields, second-order stationarity, the stationary covariance
  and mean-square continuity (local copies), used in 6.2;
- 1.4, a centred stationary Gaussian field with a given real positive definite covariance on an
  additive group, used for `ℤ^d` in 5.1–5.2;
- 2.1, existence and uniqueness of the spectral measure of a mean-square continuous stationary
  field, used in 6.2, and the lattice form of positive definite functions on `ℤ^d`, used in
  5.1;
- 4.1, the Matérn correlation `maternCorrelation` (local copy, with the K-Bessel kernel
  `positiveAxisBesselK` of AnalyticNumberTheoryPartI §2.1a) and the Matérn spectral measure, a
  probability measure with characteristic function `φ_{ν,θ}(‖h‖)` for `ν, θ > 0` and every `d`,
  used in 6.1.

### From GraphicalModelsAndConditionalIndependence

[GraphicalModelsAndConditionalIndependence](../GraphicalModelsAndConditionalIndependence/README.md)
supplies, for finite state spaces:
- 1.1, the margins `margin` and conditional independence `CondIndep` of a mass function (local
  copies);
- 1.2, the agreement of `CondIndep` for the point masses of a probability measure on discrete
  spaces with Mathlib's `CondIndepFun` of the restrictions, used in 2.1;
- 2.1, separation `Separates` (local copy), used in 2.1 and 3.2;
- 2.2, the pairwise, local and global Markov properties `IsPairwiseMarkov`, `IsLocalMarkov` and
  `IsGlobalMarkov` (local copies), used in 2.1.

### From PositiveDefiniteSequencesAndToeplitzForms

[PositiveDefiniteSequencesAndToeplitzForms](../PositiveDefiniteSequencesAndToeplitzForms/README.md)
supplies 4.1, the Fejér–Riesz theorem: a trigonometric polynomial of degree at most `n` that is
nonnegative on the unit circle and not identically zero is `|q|²` there for exactly one
polynomial `q` of degree at most `n` with no zero in the open unit disc and `q(0) > 0`. It is
used in 5.3.

### From WienerChaosAndMalliavinCalculus

[WienerChaosAndMalliavinCalculus](../WienerChaosAndMalliavinCalculus/README.md) supplies 1.1,
the isonormal process `IsIsonormal` (local copy), jointly Gaussian with covariance the inner
product, used in 7.1.

### From MatrixFactorizationsAndSparseElimination

[MatrixFactorizationsAndSparseElimination](../MatrixFactorizationsAndSparseElimination/README.md)
supplies 7.1, the fill-path theorem (`i` and `j` are adjacent in the filled graph of a graph
exactly when they are distinct and joined by a walk whose other vertices are smaller than both),
and 7.2, the Cholesky fill theorem (a nonzero entry below the diagonal of the Tau Ceti Cholesky
factor of a real positive definite matrix is an edge of the filled graph of the graph of the
matrix). They give the zeros of 3.2 forced by separation and the bandwidth of 3.3.

### From GraphSpectra

[GraphSpectra](../GraphSpectra/README.md) supplies 2.2, the Laplacian spectrum
`2 − 2cos(πj/m)`, `j = 0, …, m − 1`, of the path on `m` vertices, as a multiset, used for the
eigenvalues with multiplicity, the rank and the generalized determinant of 4.2. The eigenvector
identity of 4.2 is proved there, not taken from GraphSpectra.

### From MathematicalStatisticsHighDimensional

[MathematicalStatisticsHighDimensional](../MathematicalStatisticsHighDimensional/README.md)
supplies 7.3, the Gaussian regression of one coordinate of `N(0, Σ)` on the others: the residual
has law `N(0, 1/Θ_{jj})` and is independent of the other coordinates. It is used in 1.3.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Generalized-function formulation.** White noise as a random tempered distribution, the
  fractional operator `(κ² − Δ)^{α/2}` as a Fourier multiplier on tempered distributions, and
  solutions of Whittle's equation as random distributions; the spectral form of 6.1 is its
  stationary shadow.
- **Meshes and Sobolev spaces.** Triangulations, piecewise-linear hat functions, the mass and
  stiffness matrices as integrals, the energy space `H¹(Ω, κ)` with Neumann conditions (whose
  Sobolev spaces and weak Neumann problem are those of the PDE roadmap), the identification of
  the operator `J J†` of 7.3 with the resolvent of the Neumann problem and of the covariance of
  the Neumann solution on an interval or a manifold with the series of 7.4, and convergence rates
  of the finite-element approximation.
- **Intrinsic fields of higher order.** Random walks of second order, intrinsic fields on
  lattices and their limits (the de Wij process), and the intrinsic case `κ = 0` of the
  finite-element approximation (LRL, Appendix C.3, p. 452).
- **Nonstationary and oscillating models.** Spatially varying `κ` and `τ`, anisotropic
  operators, the oscillating coupled system of LRL, Appendix C.4, p. 452, and models on the
  sphere.
- **Computation.** Sparse Cholesky algorithms, reorderings that reduce fill-in, sampling under
  linear constraints, and the integrated nested Laplace approximation.
- **Markov property of continuous fields.** Rozanov's theorem that a stationary Gaussian field on
  `ℝ^d` is Markov exactly when its spectral density is the reciprocal of a polynomial
  (Chilès–Delfiner, p. 213), and the Markov property of Matérn fields with `ν + d/2` an integer.
- **Conditional autoregressions with zeros.** Existence when `P*` has zeros on the torus in
  dimension `d ≥ 3` (GG, p. 32).

## Prior formalization

[lean-MSSS](https://github.com/bjbraams/lean-MSSS) (Apache-2.0, commit 6826ba2), by the author
of this roadmap, proves the following without `sorry`; the modules
`MSSS/Lattice/GaussianMarkov.lean` and `MSSS/Lattice/SPDE.lean` contain no `sorry`, and their
Gaussian law (MSSS.gaussianLaw, in `MSSS/Geostatistics/Likelihood.lean`) is the one of 1.1:
- 1.3: the conditional mean, variance and partial correlation (MSSS.condExp_gaussianLaw_coord,
  MSSS.condVar_gaussianLaw_coord, MSSS.condCorr_gaussianLaw_coord) and the precision-zero
  characterization of conditional independence (MSSS.condIndepFun_iff_precision_eq_zero), in
  `MSSS/Lattice/GaussianMarkov.lean`;
- 2.2: the pairwise property and the precision (MSSS.pairwiseMarkov_gaussianLaw_inv_iff), the
  equivalence of the three properties (MSSS.gaussianLaw_markov_tfae) and the global property of a
  GMRF (MSSS.globalMarkov_gaussianLaw), in the same module;
- 6.1–6.2: uniqueness of the spectral solution (MSSS.whittle_spectral_iff), its Matérn
  covariance with the scaling by `τ` (MSSS.spectralCov_whittleDensity, for `d ≥ 1`), and the null
  solution for `e` the first basis vector (MSSS.exp_mem_null_helmholtz), in
  `MSSS/Lattice/SPDE.lean`;
- 7.1–7.3: positive definiteness of the precisions (MSSS.femPrecision_posDef), the lumped
  sparsity under the additional hypothesis of a positive diagonal
  (MSSS.femPrecision_eq_zero_of_lt_edist) and Galerkin covariance convergence
  (MSSS.tendsto_inner_galerkinCovariance), in the same module.

The design differs in three places. lean-MSSS states conditional independence with `CondIndep`
of the σ-algebras of coordinate sets, and its global Markov property asks `A` and `B` to be
nonempty; here it is `CondIndepFun` of `Finset.restrict`, matching
GraphicalModelsAndConditionalIndependence, and the Markov properties are defined for laws on
`ι → α` with `α` standard Borel rather than for laws on `ι → ℝ` only. lean-MSSS's spectral
statements use its own spectral covariance in place of the characteristic function. For 7.5 it
proves only the expansion of the lattice symbol at `0` (MSSS.latticeSymbol_isBigO), a step of
the route, and a limit at fixed `a > 4`; the variance limit as `a ↓ 4` is not there. Layers 3–5,
the block and observation conditioning of 1.2, the Galerkin laws of 7.1, 7.4 and the variance
limit of 7.5 are not in lean-MSSS. The map is not prescriptive.

## References

The locators refer to these editions; page numbers are printed page numbers.

- J.-P. Chilès and P. Delfiner, *Geostatistics: Modeling Spatial Uncertainty*, 2nd ed., Wiley,
  2012.
- N. Cressie, *Statistics for Spatial Data*, revised edition, Wiley, 1993.
- C. Gaetan and X. Guyon, *Spatial Statistics and Modeling*, Springer, 2010.
- A. E. Gelfand, P. J. Diggle, M. Fuentes and P. Guttorp (eds.), *Handbook of Spatial
  Statistics*, CRC Press, 2010; chapter 12, H. Rue and L. Held, Discrete spatial variation
  (cited as HB).
- F. Lindgren, H. Rue and J. Lindström, An explicit link between Gaussian fields and Gaussian
  Markov random fields: the stochastic partial differential equation approach, *Journal of the
  Royal Statistical Society, Series B* 73 (2011), 423–498 (cited as LRL).
- H. Rue and L. Held, *Gaussian Markov Random Fields: Theory and Applications*, Chapman &
  Hall/CRC, 2005 (cited as RH).
- E. Spodarev (ed.), *Stochastic Geometry, Spatial Statistics and Random Fields: Asymptotic
  Methods*, Lecture Notes in Mathematics 2068, Springer, 2013; chapter 9, A. Bulinski and
  E. Spodarev, Introduction to random fields (cited as Spodarev).

[gm]: ../GraphicalModelsAndConditionalIndependence/README.md
[pd]: ../PositiveDefiniteSequencesAndToeplitzForms/README.md
