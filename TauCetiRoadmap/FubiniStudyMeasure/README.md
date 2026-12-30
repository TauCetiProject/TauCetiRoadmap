# Roadmap: the Fubini–Study measure and random pure states

**Summary.** This roadmap builds the Fubini–Study probability measure `μ_FS` on complex projective space ℂPⁿ: the probability measure that is invariant under the unitary group `U(n+1)`. It proves that `μ_FS` is the only such measure, and that three natural constructions give it: the image of the uniform measure on the unit sphere `S²ⁿ⁺¹ ⊆ ℂⁿ⁺¹`, the image of Haar measure on `U(n+1)` under any orbit map, and the image of the standard complex Gaussian on `ℂⁿ⁺¹` under `v ↦ [v]`. The headline theorems describe a random point `[x]` with law `μ_FS`, `x` a unit vector:

- **Uniqueness.** Every `U(n+1)`-invariant s-finite measure on ℂPⁿ is its total mass times `μ_FS`; in particular `μ_FS` is the only invariant probability measure.
- **The squared moduli are uniform on the simplex.** The vector `Φ[x] = (|x₀|², …, |xₙ|²)` has the Dirichlet(1, …, 1) law, the uniform law on the standard simplex. For `n = 1` this is Archimedes' hat-box theorem.
- **Squared moduli are volumes.** For a unit vector `ψ` with `b = Φ[ψ]`, coning the simplex from `b` splits it into `n + 1` cells, the cell opposite vertex `i` replacing the vertex `eᵢ` by `b`. The set of `[x]` with `Φ[x]` in that cell has `μ_FS`-measure `|ψᵢ|²`. In quantum information `|ψᵢ|²` is the Born weight of outcome `i` for the pure state `ψ`; nothing here is a statement about physics.
- **The fidelity law and moments.** For `n ≥ 1` and a fixed unit `ψ`, the fidelity `|⟨ψ, x⟩|²` has the Beta(1, n) law. For every `n`, the mean of `x x*` is `I/(n+1)`, and the second moments are those of a complex projective 2-design.

The roadmap works on Tau Ceti's sphere-quotient model of ℂPⁿ, whose continuous transitive unitary action it uses as it stands, and on Tau Ceti's uniqueness theorem for invariant measures on transitive spaces. Its suppliers are RepresentationTheory/CompactGroups, for the Haar probability measure, and StandardDistributions, for the uniform law on the sphere, the proper complex Gaussian and the Dirichlet, Gamma and Beta laws. The map `Φ` is the standard squared-moduli form of the moment map of the torus action on ℂPⁿ; its symplectic meaning, with the sign and scale of the Hamiltonian, including the Duistermaat–Heckman measure, belongs to SymplecticGeometry/ConvexityToric and TensorProductCombinatorics, and this roadmap uses only `Φ` as a function and its law. QuantumFoundations owns the outcome laws of quantum measurements; this roadmap supplies the measure theory of random pure states and makes no use of them.

Layer 0 puts the Borel structure on ℂPⁿ. Layer 1 defines `μ_FS` and proves its uniqueness and its sphere, Haar and Gaussian descriptions. Layer 2 builds `Φ`, computes its law, and proves the cell theorem. Layer 3 derives the fidelity law and the first and second moments of a random pure state.

## Conventions

- **Namespace.** `Suggested.lean` states this roadmap's own declarations in the namespace `TauCetiRoadmap.FubiniStudyMeasure`, with `MeasureTheory`, `TauCeti`, `TauCeti.Probability` and `TauCeti.ComplexProjectiveSpace` opened. The text names them without the namespace.
- **ℂPⁿ** is `TauCeti.ComplexProjectiveSpace n`, the quotient of the unit sphere of `E_n := EuclideanSpace ℂ (Fin (n + 1))` by unit complex scalars, with projection `TauCeti.ComplexProjectiveSpace.mk n` (`TauCeti.Topology.ComplexProjectiveSpace.Basic`). It is the only carrier in this roadmap.
- **The unitary action** is `TauCeti.ComplexProjectiveSpace.instMulActionUnitaryGroup`, `A • [x] = [A x]` for `A : Matrix.unitaryGroup (Fin (n + 1)) ℂ`, with `instContinuousSMulUnitaryGroup`, `instIsPretransitiveUnitaryGroup` and the base point `basePoint n = [e₀]` (`TauCeti.Topology.ComplexProjectiveSpace.Homogeneous`). The unitary group carries Mathlib's Borel structure on matrices (`Mathlib.Analysis.Matrix.MeasurableSpace`) restricted to the subtype. Invariance of a measure `ν` is Mathlib's `SMulInvariantMeasure (Matrix.unitaryGroup (Fin (n + 1)) ℂ) (ComplexProjectiveSpace n) ν`.
- **The sphere `S²ⁿ⁺¹`** is `Metric.sphere (0 : E_n) 1`. `E_n` is a real inner product space of dimension `2n + 2 ≥ 2` by restriction of scalars, and its uniform law is `TauCeti.Probability.uniformSphereMeasure E_n` (StandardDistributions §12.1).
- **Inner products** are conjugate-linear in the first argument. The fidelity of unit vectors `ψ, x` is `‖⟪ψ, x⟫‖²`; squared moduli are `‖xᵢ‖²`.
- **The simplex** is the closed simplex of StandardDistributions §5.6 in `EuclideanSpace ℝ (Fin (n + 1))`: the preimage under `EuclideanSpace.equiv` of the range of the weights of `Convexity.StdSimplex ℝ (Fin (n + 1))`, that is `tᵢ ≥ 0` and `∑ tᵢ = 1`. Its vertices are `EuclideanSpace.single i 1`, and its uniform law is `TauCeti.Probability.dirichletMeasure (fun _ ↦ 1)`.
- **Permutation matrices** follow Mathlib: `Matrix.permMatrix_mulVec` gives `P_σ v = v ∘ σ`.
- **Every statement is for all `n : ℕ`,** including `n = 0`, where ℂP⁰ is a point (`instSubsingletonZero`), unless it says `n ≥ 1`. A statement naming a second coordinate `e₁` or a law with parameter `n`, such as Beta(1, n), carries `n ≥ 1`.

## Layer 0: the Borel structure on ℂPⁿ

### 0.1 Borel σ-algebra and measurability of the basic maps

Equip ℂPⁿ with its Borel σ-algebra: an instance `MeasurableSpace (ComplexProjectiveSpace n)` equal to `borel` (`instMeasurableSpace`), and `BorelSpace` (`instBorelSpace`). Prove:

- `mk n` is measurable;
- a function `f` from ℂPⁿ to any measurable space is measurable exactly when `f ∘ mk n` is (`measurable_iff_measurable_comp_mk`). Obtain it from Mathlib's `Measurable.measurable_comp_iff_of_surjective`, whose source must be standard Borel and whose target countably separated: the sphere is compact and metrizable, hence standard Borel, and ℂPⁿ is Hausdorff and second countable (`instT2Space`, `instSecondCountableTopology`), hence countably separated; `mk n` is continuous and surjective (`continuous_mk`, `mk_surjective`);
- the action map `(A, p) ↦ A • p` is jointly measurable, `MeasurableSMul₂`, by Mathlib's `ContinuousSMul.measurableSMul₂` from `instContinuousSMulUnitaryGroup` and second countability.

Define the **ray map** `ofVector n : E_n → ComplexProjectiveSpace n`, sending `v ≠ 0` to `[v / ‖v‖]` and `0` to `basePoint n`: the composite of `mk n` with `TauCeti.sphereDirection` at the assigned point `e₀`. Prove that it is measurable, continuous on `{v ≠ 0}`, invariant under nonzero complex scalars (`ofVector n (c • v) = ofVector n v` for `c ≠ 0`), equivariant on `{v ≠ 0}` (`ofVector n (A v) = A • ofVector n v`), and equal to `mk n` on unit vectors.

*Needs:* Tau Ceti `TauCeti.Topology.ComplexProjectiveSpace.Basic`, `TauCeti.Topology.ComplexProjectiveSpace.Homogeneous`, `TauCeti.sphereDirection`; Mathlib `borel`, `BorelSpace`, `Measurable.measurable_comp_iff_of_surjective`, `ContinuousSMul.measurableSMul₂`.

**Checks.**

- For `n = 0` the σ-algebra is `{∅, univ}`, and every function out of ℂP⁰ is measurable.
- The hyperplane `{[x] : x₀ = 0}` is closed, hence measurable: its preimage under `mk n` is the closed set `{x₀ = 0}` of the sphere, and `mk n` is a quotient map.
- `ofVector n (2 • e₁) = ofVector n e₁ = [e₁]` for `n ≥ 1`, and `ofVector n 0 = basePoint n = [e₀]`.

### Dependencies

Tau Ceti's sphere-quotient ℂPⁿ and its unitary action.

## Layer 1: the Fubini–Study measure

### 1.1 Definition and unitary invariance

Define `fubiniStudyMeasure n := (uniformSphereMeasure E_n).map (mk n)`. Prove:

- it is a probability measure;
- it is invariant under `Matrix.unitaryGroup (Fin (n + 1)) ℂ` (`SMulInvariantMeasure`; `smulInvariantMeasure_fubiniStudyMeasure`). A unitary matrix acts on `E_n` as a real linear isometry, `uniformSphereMeasure` is carried to itself by real linear isometries (`LinearIsometryEquiv.map_uniformSphereMeasure`), and `mk n` intertwines the two actions (`smul_mk`);
- it is invariant under the projective unitary group `TauCeti.ProjectiveUnitaryGroup (Fin (n + 1)) ℂ`, under the permutation matrices, and under the diagonal unitaries.

That the map `S²ⁿ⁺¹ → ℂPⁿ` taking a unit vector to its line preserves volume is [Kuperberg 2006, §2], where it is the generalized Hopf fibration.

*Needs:* §0.1; StandardDistributions §12.1; Tau Ceti `TauCeti.Topology.ComplexProjectiveSpace.ProjectiveUnitary`.

**Checks.**

- For `n = 0` the measure is the Dirac mass at the unique point.
- For `n ≥ 1` the Dirac mass at `basePoint n` is a probability measure but not invariant: the permutation matrix exchanging `e₀` and `e₁` moves it to the Dirac mass at `[e₁] ≠ [e₀]`.
- For `n ≥ 1`, the image of the uniform measure on the real unit sphere of `ℝⁿ⁺¹ ⊆ ℂⁿ⁺¹` is a probability measure whose support is the whole real locus `{[x] : x ∈ ℝⁿ⁺¹}`, by `TauCeti.Probability.support_uniformSphereMeasure`. The diagonal unitary `diag(1, i, 1, …, 1)` carries the real point `[(e₀ + e₁)/√2]` outside the real locus, so this measure is not invariant and is not `μ_FS`. This is a plausible wrong construction.

### 1.2 Uniqueness and the Haar description

Prove that every s-finite measure `ν` on ℂPⁿ that is invariant under `Matrix.unitaryGroup (Fin (n + 1)) ℂ` equals `ν univ • fubiniStudyMeasure n` (`eq_measure_univ_smul_fubiniStudyMeasure`), and in particular that `fubiniStudyMeasure n` is the only invariant probability measure. Apply Tau Ceti's `MeasureTheory.eq_measure_univ_smul_map_smul_const` with the right-invariant probability measure `TauCeti.haarProb (Matrix.unitaryGroup (Fin (n + 1)) ℂ)`, the transitive action and the joint measurability of §0.1, first to `fubiniStudyMeasure n` and then to `ν`, as `TauCeti.Probability.Distributions.Uniform.Sphere.Rotation` does for the sphere. Deduce that for every `p : ComplexProjectiveSpace n`, `(haarProb (Matrix.unitaryGroup (Fin (n + 1)) ℂ)).map (· • p) = fubiniStudyMeasure n`, independently of `p` (`map_haarProb_smul_eq_fubiniStudyMeasure`), by Tau Ceti's orbit theorem (`MeasureTheory.map_smul_const_eq_of_isPretransitive`).

Classically, a nonzero invariant regular Borel measure on a homogeneous space `G/H` is unique up to a scalar when it exists: [Knapp 2002, Theorem 8.36] for Lie groups, and [Knapp 2017, Theorem 6.18] for locally compact groups. The s-finite form above is Tau Ceti's theorem; ℂPⁿ is the homogeneous space `U(n+1)/(U(1) × U(n))` (`TauCeti.ComplexProjectiveSpace.unitaryQuotientHomeomorph`). The description of the natural measure on pure states as the law of a column of a Haar unitary is [Życzkowski–Sommers 2001, §§I and II.A].

*Needs:* §1.1; RepresentationTheory/CompactGroups §0.1; Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const`, `MeasureTheory.map_smul_const_eq_of_isPretransitive`.

**Checks.**

- For `n = 0` the Haar description gives the Dirac mass at the unique point, for every `p`.
- For `p = basePoint n` the orbit map is `A ↦ [A e₀]`, the line of the first column of `A`, so that line has law `μ_FS` when `A` is Haar distributed.

### 1.3 The Gaussian description

Let `γ_n := (properComplexGaussianMeasure (0 : Fin (n + 1) → ℂ) 1).map (WithLp.toLp 2)`, the law on `E_n` of independent standard complex Gaussian coordinates (`TauCeti.Probability.properComplexGaussianMeasure_zero_one_eq_pi`). Prove:

- `γ_n.map (ofVector n) = fubiniStudyMeasure n` (`map_ofVector_properComplexGaussianMeasure`). `γ_n` gives the origin measure zero because it has a density (`properComplexGaussianMeasure_eq_withDensity`), it is invariant under every unitary matrix (`map_affine_properComplexGaussianMeasure` with covariance `U · 1 · Uᴴ = 1`), and `ofVector n` is equivariant off the origin; conclude by §1.2;
- `(ProbabilityTheory.stdGaussian E_n).map (ofVector n) = fubiniStudyMeasure n` (`map_ofVector_stdGaussian`). The direction of a standard Gaussian vector is uniform on the sphere (`TauCeti.Probability.stdGaussian_map_sphereDirection`), and `ofVector n` factors through the direction.

The construction of a random pure state from a normalized complex Gaussian vector is [Życzkowski–Sommers 2001, §II.A and Appendix A].

*Needs:* §§0.1–1.2; StandardDistributions §11.3, §12.1; Tau Ceti `TauCeti.Probability.properComplexGaussianMeasure_zero_one_eq_pi`.

**Checks.**

- For `n = 0`, both images are the Dirac mass at the unique point, though `γ_0` is not a Dirac mass: the description loses exactly the radius and the phase.

### Dependencies

§1.1 uses Layer 0 and StandardDistributions §12.1; §1.2 adds RepresentationTheory/CompactGroups §0.1; §1.3 adds StandardDistributions §11.3.

## Layer 2: the squared moduli and the simplex

### 2.1 The squared-moduli map

Define `momentMap n : ComplexProjectiveSpace n → EuclideanSpace ℝ (Fin (n + 1))`, `[x] ↦ (‖xᵢ‖²)ᵢ` for unit `x`, descended through `TauCeti.ComplexProjectiveSpace.lift` because the squared moduli are invariant under unit scalars. Prove:

- it is continuous, with values in the simplex, and surjective onto the simplex;
- `momentMap n (D • p) = momentMap n p` for every diagonal unitary `D`;
- `momentMap n (P_σ • p) = (momentMap n p) ∘ σ` for the permutation matrix `P_σ`;
- `momentMap n (ofVector n v) = (‖vᵢ‖² / ‖v‖²)ᵢ` for `v ≠ 0`;
- for every point `b` of the simplex, boundary points included, the fibre over `b` is the orbit of `[(√bᵢ)ᵢ]` under the diagonal unitaries.

This is the projection `ℂPⁿ → Δⁿ` of [Kuperberg 2006, §2].

*Needs:* §0.1; Tau Ceti `TauCeti.Topology.ComplexProjectiveSpace.Basic`; Mathlib `Matrix.permMatrix_mulVec`.

**Checks.**

- `momentMap n (basePoint n) = EuclideanSpace.single 0 1`, a vertex.
- `momentMap 1 [(1, 1)/√2] = (1/2, 1/2) = momentMap 1 [(1, i)/√2]`, though the two points differ: over the relative interior of the simplex the fibre is a torus orbit, not a point.
- `(‖xᵢ‖)ᵢ`, without the squares, does not land in the simplex: at `[(1, 1)/√2]` its coordinates sum to `√2`.

### 2.2 The law of the squared moduli

Prove `(fubiniStudyMeasure n).map (momentMap n) = dirichletMeasure (fun _ ↦ 1)` (`map_momentMap_fubiniStudyMeasure`). By §1.3 the left side is the law of `(‖Zᵢ‖² / ∑ⱼ ‖Zⱼ‖²)ᵢ` for independent standard complex Gaussian coordinates `Zᵢ`, the origin being null. Pushing the product law forward coordinatewise by `z ↦ ‖z‖²` gives the product of `gammaMeasure 1 1 = expMeasure 1` (`Measure.pi_map_pi` with `TauCeti.Probability.map_norm_sq_properComplexGaussianScalar`), so the vector is `dirichletNormalize` of independent `Gamma(1, 1)` coordinates, which is `dirichletMeasure (fun _ ↦ 1)` by `dirichletMeasure_of_pos`. Deduce:

- for `n ≥ 1`, each `‖xᵢ‖²` has law Beta(1, n) (`map_eval_dirichletMeasure`);
- for `n = 1`, `‖x₀‖²` is uniform on `[0, 1]`;
- in the chart deleting one coordinate, the law has the constant density `n!` on the open simplex (`dirichletMeasure_eq_map_withDensity_dirichletChartPDF`);
- for `n ≥ 1` and Haar-distributed `A`, `‖A₀₀‖²` has law Beta(1, n), by the orbit description of §1.2;
- the coordinate moments, with `N = n + 1`: `∫ ‖xᵢ‖² dμ_FS = 1/N`, `∫ ‖xᵢ‖⁴ dμ_FS = 2/(N(N+1))`, and `∫ ‖xᵢ‖² ‖xⱼ‖² dμ_FS = 1/(N(N+1))` for `i ≠ j` (`integral_eval_dirichletMeasure`, and `integral_mul_eval_dirichletMeasure` with the variance and covariance of StandardDistributions §5.6).

That the squared moduli of a random pure state, equivalently of a column of a Haar unitary, are uniform on the simplex is [Życzkowski 1999, Appendix A, Lemma 2] and [Życzkowski–Sommers 2001, §II.C, Eqs. (2.8)–(2.9)]; the Gaussian route is [Życzkowski–Sommers 2001, Appendix A, Eqs. (A1)–(A5)]. Archimedes' hat-box theorem is the case `n = 1` [Kuperberg 2006, §1], and its statement for the map ℂPⁿ → Δⁿ is [Kuperberg 2006, §2].

*Needs:* §1.2, §1.3, §2.1; StandardDistributions §1.6, §1.7, §5.6, §11.3; Tau Ceti `TauCeti.Probability.Distributions.Gaussian.ProperComplex.Modulus`; Mathlib `ProbabilityTheory.expMeasure`, `MeasureTheory.Measure.pi_map_pi`.

**Checks.**

- The moments are consistent with `∑ᵢ ‖xᵢ‖² = 1`: `N · 1/N = 1`, and `N · 2/(N(N+1)) + N(N−1) · 1/(N(N+1)) = 1`.
- Invariance, not Gaussianity, is what §1.3 uses: for the centered proper complex Gaussian on `ℂ²` with covariance `diag(1, 2)`, the image law has `E[‖x₀‖²] = E[X/(X + 2Y)] = ∫₀¹ t/(2 − t) dt = 2 log 2 − 1 ≈ 0.386` for independent rate-one exponentials `X, Y`, not `1/2`.
- The real analogue fails: for a uniform unit vector of `ℝ²`, `x₀²` has the arcsine law Beta(1/2, 1/2) (`TauCeti.Probability.map_sq_eval_uniformSphereMeasure`), not the uniform law.

### 2.3 Cells and squared moduli

For `b` in the simplex and `i : Fin (n + 1)`, define the **cell opposite vertex `i`**, `simplexCell b i := convexHull ℝ (insert b ((fun j ↦ EuclideanSpace.single j 1) '' {j | j ≠ i}))`, the simplex with vertex `eᵢ` replaced by `b`. Prove:

- each cell is closed, hence measurable, and lies in the simplex;
- `dirichletMeasure (fun _ ↦ 1) (simplexCell b i) = ENNReal.ofReal (b i)`;
- for `i ≠ j`, `simplexCell b i ∩ simplexCell b j` has measure zero, and the cells cover the simplex;
- for every unit `ψ : E_n` and every `i`, `fubiniStudyMeasure n (momentMap n ⁻¹' simplexCell (momentMap n (mk n ⟨ψ, _⟩)) i) = ENNReal.ofReal (‖ψ i‖ ^ 2)` (`fubiniStudyMeasure_preimage_simplexCell`).

Route for the cell measure:

- The column-replacement map `R_{b,i}`, the identity with column `i` replaced by `b`, has determinant `b i` by Cramer's rule. It preserves the coordinate-sum functional, so its restriction to the sum-zero hyperplane also has determinant `b i`.
- Conjugate its restriction to the sum-one hyperplane by the Dirichlet chart of §2.2 to an affine self-map of the chart space. Its linear part has determinant `b i`. Apply translation invariance and `MeasureTheory.Measure.addHaar_image_linearMap`, which covers singular maps, so degenerate cells with `b i = 0` need no separate argument.
- With the constant chart density `n!`, the cell's measure is `b i` times the simplex's. The density is stated on the open chart simplex and the cells are closed: the closed chart simplex differs from its interior by its frontier, which is null by `Convex.addHaar_frontier`, so every measurable subset of the closed chart simplex has Dirichlet measure `n!` times its chart volume. The chart pushforward is Tau Ceti's `TauCeti.Probability.map_coords_dirichletMeasure_eq_withDensity`.
- For the cover and the null intersections: a point `t` of the simplex lies in the cell of an index minimizing `tᵢ / bᵢ` over the `i` with `bᵢ > 0`; ties lie on hyperplanes, which are null (`MeasureTheory.Measure.addHaar_affineSubspace`), and cells with `b i = 0` are null.
- The `n = 0` case is the single point, of measure `1 = b 0`.

That barycentric coordinates are proportional to the contents of the simplexes into which a point divides the fundamental simplex is [Sommerville 1929, Ch. VI, §4, p. 74], and the determinant formula for the content of a simplex is [Sommerville 1929, Ch. VIII, §4, Eqs. (4·4)–(4·5), p. 124]; the plane and space cases go back to [Möbius 1827, §§23 and 25]. The same replacement cells, taken with relative interiors, and the computation that the preimage of the `k`-th cell under the squared-moduli map has normalized measure `‖ψ k‖²` on the unit sphere of `ℂᴺ`, are [Aerts 2005, §§3–4, Theorem 1 and Lemma 1]. Here the statement is on ℂPⁿ, with closed cells and boundary points included; the paper's account of measurement is not used.

*Needs:* §2.2; Tau Ceti `TauCeti.Probability.map_coords_dirichletMeasure_eq_withDensity`; Mathlib `convexHull`, `MeasureTheory.Measure.addHaar_image_linearMap`, `MeasureTheory.Measure.addHaar_affineSubspace`, `Convex.addHaar_frontier`, `Matrix.cramer`.

**Checks.**

- At the vertex `b = e₀` the cell opposite `0` is the whole simplex, of measure `1 = b₀`. For `n ≥ 1` and `i ≠ 0` the replacement duplicates the existing vertex `e₀`, leaving a lower-dimensional face of measure `0 = bᵢ`.
- At the barycentre every cell has measure `1/(n+1)`.
- For `n = 1` the simplex is the segment from `e₀` to `e₁`, and in the coordinate `t₀` the cell opposite `0` is `[0, b₀]`, of uniform measure `b₀`. The segment from `e₀` to `b` would have measure `1 − b₀`: the wrong-variant test.
- The cell measure records the cut point, not a rule. For `n = 1` and `ψ = (√(2/3), √(1/3))`, cutting at `momentMap 1 [ψ] = (2/3, 1/3)` gives cells of measure `2/3` and `1/3`. Cutting instead at the normalized fourth powers `(‖ψᵢ‖⁴ / ∑ⱼ ‖ψⱼ‖⁴)ᵢ = (4/5, 1/5)` gives cells of measure `4/5` and `1/5`. The squared moduli appear in the last statement of this section because the cells are cut at `momentMap n [ψ]`, not because the cell measure singles them out.

### Dependencies

§2.1 uses Layer 0; §2.2 uses §§1.2–1.3, §2.1 and StandardDistributions §§1.6–1.7, §5.6, §11.3; §2.3 uses §2.2.

## Layer 3: random pure states

### 3.1 The fidelity law

For a vector `ψ : E_n`, define `fidelity n ψ : ComplexProjectiveSpace n → ℝ`, descending `x ↦ ‖⟪ψ, x⟫‖²` through `lift`, with `fidelity n ψ (mk n x) = ‖⟪ψ, x⟫‖²`. Prove that for `n ≥ 1` and a unit vector `ψ` its law under `μ_FS` is `ProbabilityTheory.betaMeasure 1 n` (`map_fidelity_fubiniStudyMeasure`): choose a unitary `A` with `A • basePoint n = [ψ]` (`instIsPretransitiveUnitaryGroup`); since the fidelity depends only on `[ψ]` up to a unit scalar, invariance (§1.1) reduces to `ψ = e₀`, where the fidelity is the coordinate `‖x₀‖²` of §2.2. Deduce that for `n ≥ 1`, a unit vector `ψ` and `0 ≤ ε ≤ 1`, `μ_FS {[x] : ‖⟪ψ, x⟫‖² ≥ 1 − ε} = ε ^ n`. For `n = 0` the fidelity with a unit vector is identically `1`.

The law of one squared component of a random complex unit vector of `ℂᴺ`, the circular unitary ensemble case, is [Bäcker–Haque–Khaymovich 2019, §III.B, Eq. (25)], written there for the rescaled variable `N‖cᵢ‖²` and attributed to [Kuś–Mostowski–Haake 1988]; with `N = n + 1` and `t = ‖cᵢ‖²` it is the Beta(1, n) density `n(1 − t)^(n−1)`.

*Needs:* §1.1, §2.2; StandardDistributions §1.7; Tau Ceti `TauCeti.Topology.ComplexProjectiveSpace.Sphere2`.

**Checks.**

- For `n = 1` and `ψ = e₀`, the cap `{‖x₀‖² ≥ 1/2}` has measure `1/2`, and `TauCeti.ComplexProjectiveSpace.homeomorphSphere2` carries it to the closed northern hemisphere of `S²`.
- For `n ≥ 1` and a unit vector `ψ`, `ε = 1` gives the whole space, of measure `1`, and `ε = 0` gives the single point `[ψ]`, of measure `0`.

### 3.2 First and second moments

Let `P_x = x x*` be the rank-one projector of a unit vector, which depends only on `[x]` (`TauCeti.Topology.ComplexProjectiveSpace.HermitianProjector`). Prove, for every `n`:

- `∫ P_x dμ_FS = (n + 1)⁻¹ • 1` as a matrix-valued Bochner integral (`integral_hermitianProjector_fubiniStudyMeasure`);
- for all `φ, ψ : E_n`, `∫ ‖⟪φ, x⟫‖² ‖⟪ψ, x⟫‖² dμ_FS = (‖φ‖² ‖ψ‖² + ‖⟪φ, ψ⟫‖²) / ((n + 1)(n + 2))`, the integral of `fidelity n φ * fidelity n ψ` (`integral_fidelity_mul_fidelity_fubiniStudyMeasure`).

Route: expand in coordinates and average over the diagonal unitaries `diag(e^{iθ₀}, …, e^{iθₙ})`, which preserve `μ_FS` (§1.1). A monomial `xᵢ x̄ⱼ` with `i ≠ j` is multiplied by `e^{i(θᵢ − θⱼ)}`. A monomial `xᵢ xⱼ x̄ₖ x̄ₗ` with `{i, j} ≠ {k, l}` as multisets has some coordinate with net exponent `m ∈ {±1, ±2}`, and the phase `θ = π/2` in that coordinate multiplies it by `e^{imπ/2} ≠ 1`. So both kinds integrate to zero. The surviving terms, `‖xᵢ‖²`, `‖xᵢ‖⁴` and `‖xᵢ‖² ‖xⱼ‖²` (`i ≠ j`), have the Dirichlet moments of §2.2.

The identity `∫ (x x*)^⊗t dμ_FS = binom(N + t − 1, t)⁻¹ Π_sym` for `N = n + 1` is [Scott 2006, §II, Lemma 1, Eq. (2)]; the right-hand side for `t = 2` is written out as `(1 + SWAP)/(N(N+1))`, with its partial-trace form, in [Scott 2006, §II, Eqs. (6)–(8)], there for weighted 2-designs, and the same constant is [Renes–Blume-Kohout–Scott–Caves 2004, §II, Eq. (13)]. The second statement above follows from `t = 2` and `2 Tr(Π_sym (A ⊗ B)) = Tr A Tr B + Tr(AB)` with `A = φφ*`, `B = ψψ*`.

*Needs:* §1.1, §2.2, §3.1; StandardDistributions §5.6; Tau Ceti `TauCeti.Topology.ComplexProjectiveSpace.HermitianProjector`.

**Checks.**

- `φ = ψ = e₀` gives `2/((n+1)(n+2))`, and for `n ≥ 1` `φ = e₀, ψ = e₁` gives `1/((n+1)(n+2))`, both matching §2.2.
- The trace of `∫ P_x dμ_FS` is `1`, the trace of every `P_x`.
- For `n = 0`, `∫ P_x = 1` and the second moment is `‖φ‖² ‖ψ‖²`, as on a point.

### Dependencies

§3.1 uses §§1.1 and 2.2 and StandardDistributions §1.7; §3.2 uses §§1.1, 2.2 and 3.1 and StandardDistributions §5.6.

## Scope and ownership

This roadmap owns the Borel structure on Tau Ceti's sphere-quotient ℂPⁿ; the Fubini–Study probability measure, its uniqueness and its sphere, Haar and Gaussian descriptions; the squared-moduli map `momentMap` as a function, its law and the cell theorem; and the fidelity law and the first and second moments of a random pure state.

It uses as supplied: Haar measure on compact groups (RepresentationTheory/CompactGroups); the uniform sphere, proper complex Gaussian, Gamma, Beta and Dirichlet laws (StandardDistributions); and Tau Ceti's uniqueness theorem for invariant measures on transitive spaces.

Outside it: the Fubini–Study form and its normalization (ComplexKahlerGeometry §7.2), and any identification of `μ_FS` with the normalized volume of `ω_FS^n`; the comparison with other models of projective space (ComplexKahlerGeometry §7.1); the Hamiltonian meaning of `momentMap`, its normalization and the Duistermaat–Heckman measure (SymplecticGeometry/ConvexityToric, TensorProductCombinatorics); quantum outcome laws (QuantumFoundations §2.1); Haar entry integrals and Weingarten formulas for random unitaries (RandomMatrices, consumed by FreeProbability), of which the Beta law for `‖A₀₀‖²` in §2.2, a corollary of §§1.2 and 2.2, is not a replacement. Roadmaps that use the Fubini–Study probability on ℂP¹ or uniform complex lines, such as RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles and RiemannHypothesisForDirichletLFunctions/HeightsForLogSingularMetrics, are possible consumers; this roadmap places no requirement on them.

## Exact supplier contracts

### From RepresentationTheory/CompactGroups

§0.1: `TauCeti.haarProb`, a right-invariant probability measure on a compact group.

### From StandardDistributions

- §1.6 and §1.7: `ProbabilityTheory.gammaMeasure`, `ProbabilityTheory.betaMeasure`.
- §5.6: `TauCeti.Probability.dirichletMeasure`, `dirichletMeasure_of_pos`, `dirichletNormalize`, `map_eval_dirichletMeasure`, `dirichletMeasure_eq_map_withDensity_dirichletChartPDF`, `integral_eval_dirichletMeasure`, `variance_eval_dirichletMeasure`, `covariance_eval_dirichletMeasure_of_ne`.
- §11.3: `properComplexGaussianMeasure`, `map_affine_properComplexGaussianMeasure`, `properComplexGaussianMeasure_eq_withDensity`.
- §12.1: `uniformSphereMeasure`, `LinearIsometryEquiv.map_uniformSphereMeasure`, `stdGaussian_map_sphereDirection`, `TauCeti.sphereDirection`.

### From the Tau Ceti library

- `TauCeti.Topology.ComplexProjectiveSpace.{Basic, Homogeneous, ProjectiveUnitary, HermitianProjector, Sphere2}`.
- `TauCeti.MeasureTheory.Group.Action`: `MeasureTheory.eq_measure_univ_smul_map_smul_const`, `MeasureTheory.map_smul_const_eq_of_isPretransitive`.
- `TauCeti.Probability.Distributions.Gaussian.ProperComplex.Product`: `properComplexGaussianMeasure_zero_one_eq_pi`.
- `TauCeti.Probability.Distributions.Gaussian.ProperComplex.Basic`: `properComplexGaussianScalar`.
- `TauCeti.Probability.Distributions.Gaussian.ProperComplex.Modulus`: `map_norm_sq_properComplexGaussianScalar`.
- `TauCeti.Probability.Distributions.Uniform.Sphere.Basic`: `support_uniformSphereMeasure`.
- `TauCeti.Probability.Distributions.Uniform.Sphere.Dirichlet`: `map_sq_eval_uniformSphereMeasure`.
- `TauCeti.Probability.Distributions.Dirichlet.Density`: `map_coords_dirichletMeasure_eq_withDensity`.
- `TauCeti.Probability.Distributions.Dirichlet.Moments`: `integral_mul_eval_dirichletMeasure`.

## Provenance

An earlier Lean 4 formalization of the main measure, pushforward and cell results of Layers 1 and 2, on Mathlib's `Projectivization` carrier, is in [`zblore/born-volume-lean`](https://github.com/zblore/born-volume-lean/tree/f010a36) at commit `f010a36`. It defines the measure through Haar measure, proves uniqueness among invariant probability measures and the Gaussian description, proves the law of the squared moduli in free coordinates as a constant density on the open simplex, and proves the cell theorem for images of the open simplex by vertex-replacement determinants. The s-finite uniqueness, the full-vector Dirichlet form of the law, the closed cells with their cover and null intersections, and the fibres of `momentMap` are not in it. That development was first written in [`zblore/csd-lean4`](https://github.com/zblore/csd-lean4/commit/9d3ab329c51cb6e960a49a51cb1b92105795c098), where the general joint law of the squared moduli first appears in commit `9d3ab329`. This roadmap specifies the mathematics afresh on Tau Ceti's carrier and suppliers; these repositories are cited sources, not the specification.

## References

Locators for arXiv preprints refer to the version named.

- [Aerts 2005] S. Aerts, "The Born rule from a consistency requirement on hidden measurements in complex Hilbert space", *Int. J. Theor. Phys.* 44 (2005) 999–1009; arXiv:quant-ph/0212151v1.
- [Bäcker–Haque–Khaymovich 2019] A. Bäcker, M. Haque and I. M. Khaymovich, "Multifractal dimensions for random matrices, chaotic quantum maps, and many-body systems", *Phys. Rev. E* 100 (2019) 032117; arXiv:1905.03099v2.
- [Bengtsson–Życzkowski 2017] I. Bengtsson and K. Życzkowski, *Geometry of Quantum States*, 2nd ed., Cambridge University Press, 2017, §4.7 "Symplectic geometry and the Fubini–Study measure" and §7.6 "Random pure states", for background.
- [Duistermaat–Heckman 1982] J. J. Duistermaat and G. J. Heckman, "On the variation in the cohomology of the symplectic form of the reduced phase space", *Invent. Math.* 69 (1982) 259–268, for the symplectic meaning of the moment map, which this roadmap does not use.
- [Knapp 2002] A. W. Knapp, *Lie Groups Beyond an Introduction*, 2nd ed., Birkhäuser, 2002, Ch. VIII, §3.
- [Knapp 2017] A. W. Knapp, *Advanced Real Analysis*, digital second edition, corrected 2017 (first edition Birkhäuser, 2005), Ch. VI, §4.
- [Kuperberg 2006] G. Kuperberg, "Numerical cubature from Archimedes' hat-box theorem", *SIAM J. Numer. Anal.* 44 (2006) 908–935; arXiv:math/0405366v2.
- [Kuś–Mostowski–Haake 1988] M. Kuś, J. Mostowski and F. Haake, "Universality of eigenvector statistics of kicked tops of different symmetries", *J. Phys. A* 21 (1988) L1073–L1077.
- [Möbius 1827] A. F. Möbius, *Der barycentrische Calcul*, Barth, Leipzig, 1827.
- [Renes–Blume-Kohout–Scott–Caves 2004] J. M. Renes, R. Blume-Kohout, A. J. Scott and C. M. Caves, "Symmetric informationally complete quantum measurements", *J. Math. Phys.* 45 (2004) 2171; arXiv:quant-ph/0310075v1.
- [Scott 2006] A. J. Scott, "Tight informationally complete quantum measurements", *J. Phys. A* 39 (2006) 13507; arXiv:quant-ph/0604049v6.
- [Sommerville 1929] D. M. Y. Sommerville, *An Introduction to the Geometry of N Dimensions*, Methuen, London, 1929.
- [Życzkowski 1999] K. Życzkowski, "Volume of the set of separable states. II", *Phys. Rev. A* 60 (1999) 3496–3507; arXiv:quant-ph/9902050v2, there titled "Volume of the set of mixed entangled states II".
- [Życzkowski–Sommers 2001] K. Życzkowski and H.-J. Sommers, "Induced measures in the space of mixed quantum states", *J. Phys. A* 34 (2001) 7111–7125; arXiv:quant-ph/0012101v3.
