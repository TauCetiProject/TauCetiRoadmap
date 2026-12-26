# Roadmap: gaussian models from planar prices, part II

**Summary.** This roadmap continues GaussianModelsFromPlanarPrices, which ends with the Gaussian pair limit of planar product families, and builds a binary Gaussian model from a Liouville flat certificate. A flat is a tensor valuation on the Euclidean plane whose pair distance is the Euclidean distance; a Liouville flat certificate is a flat F with a closed set of positively homogeneous flats that contains F as a minimal member, subject to a Liouville clause that limits the S-adic approximations of integral tensors; a tag functional assigns a nonnegative number to every matrix whose rows and columns carry labels with real heights. Exponential values of a flat on contractions of the planar families that encode partition paths of the binary alphabet converge, along the hyperfilter on ℕ, to a tag functional on paths, and L² filtrations are read off its realisations in measured systems; ℓ-adically smoothed values of the flat measure how cheaply a tensor splits into pieces divisible by powers of a prime ℓ. A binary model is a mass-one system over ℚ with a map from paths to its L² filtrations and a family of prime functionals, subject on nonnegative filtrations to the model clauses (renaming invariance, the Gaussian chain law, additivity and independence on disjoint coordinates) and the prime-defect axioms.

The headline theorems:

- *Gaussian functionals.* Let N be a tag functional over a commutative ring on a real inner product space E, with the exponential shift law, log-convex in the tag of an extra row or column, and with N(((ζ, 0)), ((ξ, 0)), (1)) = exp(‖ξ − ζ‖²/2). In every realisation of N, the step of the ray of ξ at level b (the greatest lower bound, over y ≥ 0, of the sum of the base subspace and the subspace realising the column tag (y·ξ, −y·b)) has relative size P(‖ξ‖Z ≥ b) over the base subspace, and the meet of the steps of the rays of ξ and η at levels a and b has relative size P(X ≥ a, Y ≥ b), for (X, Y) centred normal with covariance the Gram matrix of ξ and η.
- *Sandwich theorem.* Let M be a commutative monoid, L a finite set, w_ℓ > 0 and q_ℓ : M → ℝ subadditive with q_ℓ(a + a) = 2·q_ℓ(a), and B a submonoid of M × ℝ with t ≤ Σ_ℓ w_ℓ·q_ℓ(x) on B. Suppose every a has some d and r with (d, (Σ_ℓ w_ℓ)·r) ∈ B, q_ℓ(d) ≤ r and q_ℓ(d + u) ≤ q_ℓ(a + u) for all u and ℓ. Then there are additive Δ_ℓ : M → ℝ with t ≤ Σ_ℓ w_ℓ·Δ_ℓ(x) on B and Δ_ℓ(a) ≤ Δ_ℓ(b) + c whenever q_ℓ(a + u) ≤ q_ℓ(b + u) + c for all u.
- *Product-formula inequality.* Let (𝒦, F) be a Liouville flat certificate, T a nonzero integral tensor at positions y, t a leg of T, A a set of letters of t containing every letter that t carries where T is nonzero, j ≥ 0, and G > 0 at least the first intrinsic volume W(y) of the convex hull of the positions. If, for some ε₀ > 0, every flat whose value at (T; y) is at least F(T; y) − ε₀ spreads (T; y) at the rate log card A − j, and the slices of T at the letters of t have ℓ¹ norm at most e^h, then Σ_(ℓ ∈ S) log ℓ·(F(T; y) − smoothed_ℓ(T)) ≤ h + j for every finite set S of primes, with smoothed values at the parameter G.
- *Realisations and binary models.* Every positively homogeneous flat over ℚ has a realisation: a mass-one system over ℚ with a map from paths to its L² filtrations that satisfies the model clauses (additivity sending sums on disjoint coordinates to box sums) and whose integrated column ranks are normalised limits of weighted type-class values of the flat at encoded tensors. A realisation of the flat of a Liouville flat certificate carries prime functionals with the prime-defect axioms and is then a binary model; since a certificate exists, a binary model exists.

GaussianModelsFromPlanarPrices supplies flats, certificates and their existence, leg valuations, planar tensor families and the encoding of paths by uniform dyadic samples; RealisationOfMatrixRankFunctionals tag functionals, their ultralimits and realisations; ContinuousRankLatticesAndFiltrations and its Part II finite-mass systems, L² filtrations and box sums; EntropyProfilesAndGaussianModels paths, column systems, integrated column ranks, the prime-defect axioms and the Gaussian chain law. EntropyProfilesAndGaussianModelsPartII takes a binary model, with the same clauses, as the first hypothesis of its chain to Gaussian geometries.

## How to read the build

Below, Layer 1 treats Euclidean Gaussian functionals and Gaussian charts, Layer 2 an analytic lemma on exponential transforms, and Layer 3 the sandwich theorem; none of them involves a flat. Layers 4–8 build the realisation of a flat: the limit functional, the reading off of filtrations, enlargements and independence, the layer-cake identity and the link, and the realisation theorem. Layers 9–10 treat ℓ-adically smoothed values and the product-formula inequality. Layer 11 combines both chains into prime functionals and the binary model.

## Conventions

- **The base.** "Base k.l" is section k.l of GaussianModelsFromPlanarPrices in statements, routes and Checks (the needs lines and the Dependencies paragraphs write the roadmap's full name), and its notation is used unchanged: labelled tensors (T; y), restrictions, Kronecker products ⊗, juxtapositions ⊠, equality tensors Δ_S(M), integral tensors and integer restrictions (base Conventions, 1.1); tensor valuations val, the shared bit δ and the pair distance (base 2.1); flats and positive homogeneity (base 3.1), the mirror flat F′ (base 3.3) and W, the first intrinsic volume of the convex hull (base Conventions, 3.4); S-adic approximations and Liouville flat certificates (𝒦, F), with the clauses (i)–(v) of base 6.2; leg valuations φ = (val, w, (w_S)) and weighted type-class values Ψ_φ (base 7.1, 7.2); placed weighted tensors, their values Φ_F and exponential values e_G (base 7.4); planar tensor families, contractions and product families (base 8.2, 8.3, 9.3); uniform dyadic samples, w_j = (2/2^j)^(1/2), the costs c_j and the family of a path at stage j (base 9.1, 9.2).
- **Fields and rings.** Layers 1, 2, 3, 5, 6.1, 6.2, 6.4, 7.1 and 7.2 involve no flat. Layer 1, Layer 5, 6.1, 6.2, 6.4, 7.1 and 7.2 hold for tag functionals over every commutative ring R, with realisations over R. Layer 4 holds for flats over every field K, as base Layers 7–9 do, and its tag functionals are over K; the definition of (D) in 4.4 is made over every commutative ring R. From 6.3 on, flats are flats over ℚ and realisations are over ℚ: certificates read integrality and ℓ-adic divisibility of rational tensors (base Layer 6), and the routes of 6.3 and 7.3 count multiplicities of tensors.
- **Paths.** Paths are those of EntropyProfilesAndGaussianModels on the binary alphabet (its 1.1, 4.1): maps from ℝ to partitions of {0, 1}^ℕ. Filtrations on a finite set I, nonnegative filtrations, zero, dilations D_ξ, sums x + x′, renamings and the renaming group 𝒢, the profile pairing ⟨x, x′⟩_I, the profile distance d_I(x, x′), the norm ‖x‖ and common chains are those of its 2.1, 4.1–4.3, 5.3 and 5.4. For y ∈ ℝ, x·y is D_y x when y > 0 and zero when y ≤ 0. Q_I(x) says that x is a nonnegative filtration and a filtration on I. The binary alphabet is the general case here: the passage to every countable alphabet starts from a binary model (Downstream consumers).
- **Systems and filtrations.** Submodule systems, complete strict measured systems, finite-mass and mass-one systems, distinguished subspaces Sub(ι), the relative size rel and rank are those of ContinuousRankLatticesAndFiltrations 9.1, 10.1 and 10.2. L² filtrations, their steps, joint rank measures ν_(y,y′), rank measures μ_y, moments, const_c and the convolution y ∗ y′ are those of its 3.1, 3.2, 4.2 and 7.1; by ContinuousRankLatticesAndFiltrationsPartII 7.2 the convolution is the box sum of the cone of L² filtrations, with pairing ⟨y, y′⟩ = ∫ st dν_(y,y′) and norm ‖y‖ = d(y, const_0). Independent families are those of ContinuousRankLatticesAndFiltrations 13.3. Column spans v[U] are those of RealisationOfMatrixRankFunctionals 1.3.
- **Tag functionals.** For a set C, Tag(C) = C × ℝ, with (c, h) ≤ (c′, h′) when c = c′ and h ≤ h′, and a tag functional for (C, D) is a two-sided functional on (Tag(C), Tag(D)) (RealisationOfMatrixRankFunctionals 7.1, 7.6). Its value N(b, a, m) ≥ 0 is taken at row tags b_k = (r_k, h_k) ∈ Tag(D) (k ∈ κ), column tags a_i = (c_i, h_i) ∈ Tag(C) (i ∈ ι) and a κ × ι matrix m. The exponential shift law says that raising every column height by u multiplies N by e^u and raising every row height by u multiplies it by e^(−u). (1) is the 1 × 1 identity matrix and (1 1) the 1 × 2 row of ones.
- **Realisations.** A realisation (M, U, K) of a tag functional N for (C, D) is that of RealisationOfMatrixRankFunctionals 8.3: a complete strict measured system M and monotone maps U : Tag(C) → Sub(1) and K : Tag(D) → Sub(1) with rel(q[U∘a], p⁻¹(1[K∘b])) = N(b, a, pq). In particular rel(U(c, h), K(r, h′)) = N(((r, h′)), ((c, h)), (1)) (the first Check of RealisationOfMatrixRankFunctionals 8.2).
- **Normal laws.** Z, Z₁, Z₂ are independent standard normal variables (Mathlib `ProbabilityTheory.gaussianReal` 0 1). For σ ≥ 0 and b ∈ ℝ, tail(σ, b) = P(σZ ≥ b); so tail(0, b) is 1 for b ≤ 0 and 0 for b > 0. γ_(p,q,r) is the law of (pZ₁, qZ₁ + rZ₂) on ℝ² (EntropyProfilesAndGaussianModels 10.1), and Q(a, b) = [a, ∞) × [b, ∞).
- **Normalisation witness.** The Gaussian pair value exp(‖ξ − ζ‖²/2) carries the factor 1/2: at ‖ξ − ζ‖ = 1 it is e^(1/2) ≈ 1.6487, and it makes the rank measure of 1.3 the law of ‖ξ‖Z, of variance ‖ξ‖², because the moment generating function of N(0, σ²) at 1 is e^(σ²/2). With exp(‖ξ − ζ‖²) the same route would give variance 2‖ξ‖².
- **Units.** Logarithms are natural, tensor valuations are in nats (base Conventions), and ℓ-adic exponents enter smoothed values as plain integers: smoothed_ℓ(ℓT) = smoothed_ℓ(T) − 1, not − log ℓ (9.2). The weight log ℓ appears in the product-formula inequality (10.3), as in the prime-defect axioms of EntropyProfilesAndGaussianModels 8.4.
- **Partial objects.** Infima, integrals and limits along filters are asserted to exist under the hypotheses stated. Ultralimits, enlargements and realisations are given by existence statements. A formalisation may give junk values elsewhere, and no statement depends on them.
- **Routes.** Every route below is complete from Mathlib, the cited sections of the supplier roadmaps and earlier sections, except where a route names a step as outlined and as the source's: such a step is located in AAC26, at the file named, and the difficulty it carries is named there. The routes of 1.1, 1.2, 2.1, 3.1, 4.2, 5.1, 7.2, 8.2, 9.1, 9.2, 10.1, 11.2 and 11.3 are complete given the sections they cite; the other routes outline at least one step.
- **Formal statements.** The companion Lean file states, against the pinned Mathlib and Tau Ceti and in the namespace of this roadmap, the tail and two-step laws of 1.3, the sandwich theorem of 3.2 and the existence of a binary model of 11.3; each declaration is named at its section. Its own definitions are those these statements need: tags `HeightTag` with their order, realisations `IsTwoSidedRealisation` (the conclusion of RealisationOfMatrixRankFunctionals 8.3 as a property), `IsEuclideanGaussianFunctional`, the Gaussian tail `gaussianTail`, steps of rays `IsRayStep`, `IsSubadditiveDoubling`, `LeWithin`, the model clauses `SatisfiesModelClauses` and binary models `IsBinaryModel`. It restates, with the same bodies, the definitions of the supplier roadmaps that these use: `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`, `IsFiniteMassSystem`, `IsLabelIncreasing`, `colSpan`, `IsTwoSidedFunctional`, `IsSquareIntegrableFiltration` and `supConv` of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals; `Alphabet` with `Alphabet.Space`, `Alphabet.Block`, `Alphabet.zeroExtend`, `Alphabet.agreeOn`, `Alphabet.agreeOff`, `Alphabet.fullEntropy`, `Alphabet.traceEntropy`, `Alphabet.IsPartitionFiltration`, `Alphabet.IsOnCommonChain`, `Alphabet.pathSum`, `Alphabet.IsRenamingOn`, `Alphabet.profileQuantile` and `Alphabet.profilePairing`, and `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral` and `Alphabet.IsGaussianOnChains` of EntropyProfilesAndGaussianModels. The notions that EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations state in prose only are formalised there from that prose: `Alphabet.binary`, `Alphabet.pathTransport`, `Alphabet.IsFiniteRenaming`, `Alphabet.IsFinitelySupported`, `Alphabet.IsNonnegFiltration`, `Alphabet.ColumnMap`, `Alphabet.IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `Alphabet.SatisfiesColumnAxioms`, `IsRowAllocationOf`, `allocationEntropy`, `Alphabet.SatisfiesPrimeDefect`, `Alphabet.colRankMap`, `generatedFamily` and `Alphabet.stepSet`. The file does not state the realisation theorem 8.2, nor 11.1 and the first part of 11.2, whose datum is a realisation of a flat: the clause (link) of 8.1 evaluates the weighted type-class values of base 7.2 at encoded tensors, a supremum over the type classes of Kronecker powers, and neither Mathlib nor Tau Ceti splits the powers of a coordinate tensor into type classes or has the uniform dyadic samples of base 9.1. It does not state the product-formula inequality 10.3: spreading evaluates flats at copies whose legs coincide for some shifts, which needs the grouping of legs at one point (SpectralPointsOfPlacedTensors 1.1), and neither library has it. The other targets of this README are not restated there.
- **Sources.** AAC26 locates statements, with these abbreviations under its folder projects/11-abc-roth-subspace-class-groups/src/: TF = P/Framework/GaussianModelRealization/TaggedFunctionalRealization, PT = P/Framework/GaussianModelRealization/PlanarTensorFamilies, FE = P/Framework/GaussianModelRealization/FlatEvaluations, GM = P/Framework/GaussianModelRealization/GaussianModels, CH = P/Framework/FlatPrimeFunctionals/ConvexHullPerimeters, PV = P/Framework/FlatPrimeFunctionals/PadicTensorValuations, UL = P/Framework/FlatPrimeFunctionals/UltrafilterLimits and GGE = P/GaussianGeometryExistence. The source states its results over ℚ. The terms flat, Liouville flat certificate and binary model are the source's; Euclidean Gaussian functional, Gaussian chart, limit functional, the model clauses, step-label and product enlargement, smoothed value and spreading are this roadmap's names for structures the source defines. Apart from the one-word clause labels, such as (move), (chain) and (agree), which are the source's, none of the source's identifiers is a name of this roadmap. The statements over every commutative ring in Layer 1, Layer 5, 6.1, 6.2, 6.4, 7.1 and 7.2, and over every field in Layer 4, are this roadmap's.

## Layer 1: Euclidean Gaussian functionals and Gaussian charts

Throughout this layer R is a commutative ring, tag functionals are over R, and E is a real inner product space.

### 1.1 Steps of a ray

Let (M, U, K) be a realisation of a tag functional N for (C, D), r₀ ∈ D, γ : [0, ∞) → C and c, b ∈ ℝ. Define the step St(γ, c, b) of the ray γ at height c and level b as the greatest lower bound in Sub(1) of the subspaces Y_y = U(γ(y), c − y·b) + K(r₀, 0), y ≥ 0. Prove that it exists, and:

- (a) K(r₀, 0) ⊆ St(γ, c, b) ⊆ Y_y for every y ≥ 0;
- (b) St(γ, c, b) decreases in b and increases in c;
- (c) rel(St(γ, c, b), K(r₀, 0)) ≤ inf over y ≥ 0 of N(((r₀, 0)), ((γ(y), c − y·b)), (1)).

Locator: AAC26, TF/TagPreorder.lean (the step of a ray, as a greatest lower bound); GM/Step.lean (its two bounds and its relative size at ξ = 0); TF/GaussianRealReal.lean (the steps of rays y ↦ y·ξ in E).

Lean: `IsRayStep` is the step of the ray y ↦ y·ξ of a real inner product space at height c = 0 with r₀ = 0, the case 1.3 uses, given as the greatest lower bound among the distinguished one-coordinate subspaces.

*Needs:* RealisationOfMatrixRankFunctionals §§7.6 and 8.3; ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3.

Route: every Y_y contains K(r₀, 0), and rel(Y_0, K(r₀, 0)) = rel(U(γ(0), c), K(r₀, 0)) is a value of N, hence finite (axiom (iv) of ContinuousRankLatticesAndFiltrations 10.1 with t the identity, and the realisation formula). The interval [K(r₀, 0), Y_0] is the one-coordinate lattice of the sub-quotient Y_0/K(r₀, 0), a finite-mass system (ContinuousRankLatticesAndFiltrations 12.3), so it is a complete lattice (10.3, 1.3(d) there). The greatest lower bound S of the Y_y ∩ Y_0 in the interval is the greatest lower bound of the family in Sub(1): a distinguished Z below every Y_y has Z + K(r₀, 0) in the interval and below every Y_y ∩ Y_0. (b) holds because c − y·b decreases in b and increases in c for y ≥ 0, and U is monotone. (c) is monotonicity of rel in its first argument with the realisation formula.

**Checks.**

- *Points.* For C and D points, R a field and N(b, a, m) = ∫∫ rank(m_(y,x))·e^(x−y) dx dy, the tag functional with the shift law of RealisationOfMatrixRankFunctionals 7.6 (Checks), the members Y_y have relative sizes e^(c − y·b) over K(r₀, 0). For b > 0 their infimum is 0, so St(γ, c, b) = K(r₀, 0) by strictness; for b ≤ 0 the members increase with y and St(γ, c, b) = Y_0, of relative size e^c.

### 1.2 Euclidean Gaussian functionals

Define: a Euclidean Gaussian functional on E is a tag functional N for (E, E) with the exponential shift law such that:

- (i) *log-convexity in a column.* For all row tags b, column tags a, every matrix m with one column more than a, all ξ, ξ′ ∈ E, β, β′ ∈ ℝ and θ ∈ [0, 1], N with the extra column tagged ((1 − θ)ξ + θξ′, (1 − θ)β + θβ′) is at most N with it tagged (ξ, β), raised to the power 1 − θ, times N with it tagged (ξ′, β′), raised to the power θ;
- (ii) *log-convexity in a row*, the same for one extra row;
- (iii) *the Gaussian pair value* N(((ζ, 0)), ((ξ, 0)), (1)) = exp(‖ξ − ζ‖²/2) for all ξ, ζ ∈ E.

Prove:

- (a) N(((ζ, d)), ((ξ, c)), (1)) = exp(c − d + ‖ξ − ζ‖²/2) for all ξ, ζ ∈ E and c, d ∈ ℝ.
- (b) *Pull-backs.* If f : E′ → E is an affine map between real inner product spaces with ‖f(u) − f(u′)‖ = ‖u − u′‖, then N with every position u replaced by f(u) is a Euclidean Gaussian functional on E′. In particular translates of N are Euclidean Gaussian functionals.
- (c) *Transposition.* The functional N′(b, a, m) = N(−a, −b, mᵀ) of RealisationOfMatrixRankFunctionals 7.6, where −(ξ, h) = (ξ, −h), is a Euclidean Gaussian functional on E.
- (d) Every Euclidean Gaussian functional has a realisation (RealisationOfMatrixRankFunctionals 8.3).

Over every field K that carries a flat, ℚ among them (base 3.5, 6.5), Euclidean Gaussian functionals over K on every Euclidean space ℝ^q with q ≥ 1 exist: 4.2 obtains them as limits of contractions of planar product families. On ℝ^0 they are the pull-backs (b) along the map ℝ^0 → ℝ^1. Over the zero ring there is none: there the matrix (1) is 0, so (zero) of RealisationOfMatrixRankFunctionals 7.1 makes the pair value 0, against (iii).

Lean: `IsEuclideanGaussianFunctional`, a two-sided functional on the tags `HeightTag E` with the conditions (i)–(iii) and the shift law; the extra column of (i) and the extra row of (ii) are indexed by `Option`. A realisation in the sense of (d) is `IsTwoSidedRealisation`.

Locator: AAC26, TF/TagMatrixIccData.lean (the three conditions over ℚ, the pair value with heights, transposition).

*Needs:* RealisationOfMatrixRankFunctionals §§7.1, 7.2 (pull-backs), 7.6 and 8.3.

Routes: (a) is (iii) with the shift law, raising the column height by c and the row height by d. (b) An affine map preserves the convex combinations of (i) and (ii), an isometry preserves (iii), and f is monotone on tags (pull-back, RealisationOfMatrixRankFunctionals 7.2). (c) Transposition exchanges (i) and (ii), and negating the heights turns the convex combination of heights into the convex combination of the negated heights; (iii) is symmetric in ξ and ζ; the shift law is that of N′ (RealisationOfMatrixRankFunctionals 7.6).

**Checks.**

- *The heights enter through the shift law.* (iii) is asked at height 0 only. At heights, N(((0, 0)), ((0, 1)), (1)) = e ≈ 2.718 by (a), not 1, and N(((0, 1)), ((0, 0)), (1)) = e^(−1).
- *Degenerate.* On E = 0 the conditions say that N(((0, 0)), ((0, 0)), (1)) = 1 and that N is log-convex in the height of one extra row or column.

### 1.3 Tail and two-step laws

Prove: let N be a Euclidean Gaussian functional on E with a realisation (M, U, K). Put r₀ = 0, B = K(0, 0) and St_b(ξ) = St(y ↦ y·ξ, 0, b) (1.1). Then for all ξ, η ∈ E and a, b, β, β′ ∈ ℝ:

- (a) rel(St_b(ξ), B) = tail(‖ξ‖, b);
- (b) rel(St_a(ξ) ∩ St_b(η), B) = γ_(p,q,r)(Q(a, b)) whenever p, q, r are real with p² = ‖ξ‖², pq = ⟨ξ, η⟩ and q² + r² = ‖η‖²;
- (c) N(((0, 0)), ((ξ, β), (0, β′)), (1 1)) = E exp(max(‖ξ‖Z + β, β′)).

Lean: `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq` states (a), together with the existence of the step (1.1), and `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep` states (b), for every realisation `IsTwoSidedRealisation` of N, with tail(σ, b) the Gaussian tail `gaussianTail`.

Locator: AAC26, TF/GaussianRealReal.lean (the three identities), TF/MeasureIdentity.lean (the rank measure and its moment generating function), TF/TagMatrixIccData.lean (the inclusions from log-convexity).

*Needs:* 1.1, 1.2; RealisationOfMatrixRankFunctionals §§8.2 and 8.3; ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3 and 12.3; EntropyProfilesAndGaussianModels §10.1; Mathlib `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.mgf_gaussianReal`, `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf`.

Route:

1. *The interval.* A = U(0, 0) + B has rel(A, B) = N(((0, 0)), ((0, 0)), (1)) = 1 by 1.2(a), and the interval [B, A] is the one-coordinate lattice of the mass-one system A/B (ContinuousRankLatticesAndFiltrations 12.3). Every St_b(ξ) lies in it (1.1(a) at y = 0).
2. *The rank measure.* b ↦ rel(St_b(ξ), B) is decreasing with values in [0, 1] (1.1(b)). Its left-continuous version is the survival function of a finite measure ν_ξ on ℝ of mass at most 1 (the one-variable case of ContinuousRankLatticesAndFiltrations 4.1). A decreasing function that agrees with a continuous one on a dense set agrees with it everywhere, so identifying ν_ξ identifies every rel(St_b(ξ), B) when ξ ≠ 0; ξ = 0 is the first Check.
3. *The moment generating function on [0, ∞).* ∫ e^(y·x) dν_ξ(x) = N(((0, 0)), ((y·ξ, 0)), (1)) = exp(y²‖ξ‖²/2) for y > 0, and at y = 0, where it says that ν_ξ has mass 1, by dominated convergence as y → 0⁺ with the bound e^(y·x) ≤ 1 + e^x for 0 ≤ y ≤ 1. The subspaces U(y·ξ, h) + B, whose relative sizes over B are e^(h + y²‖ξ‖²/2) by the realisation formula and 1.2(a), contain the steps St_b(ξ) with −y·b ≤ h (1.1(a)), that is with b ≥ −h/y when y > 0, and log-convexity of N in the height of a column turns these inclusions into the identity of a layer-cake integral.
4. *Reflection and scaling.* Rescaling the infimum gives ν_(tξ) = (x ↦ t·x)_*ν_ξ for t > 0, and the log-convexity (i)–(ii) of 1.2 applied at ξ and −ξ gives ν_(−ξ) = (x ↦ −x)_*ν_ξ. So the moment generating function of ν_ξ is exp(t²‖ξ‖²/2) for every real t, that of N(0, ‖ξ‖²) (`ProbabilityTheory.mgf_gaussianReal`), and moment generating functions finite on a neighbourhood of 0 determine a probability law (`ProbabilityTheory.eqOn_complexMGF_of_mgf`, `MeasureTheory.Measure.ext_of_complexMGF_eq`). This is (a).
5. *Two rays.* The log-convexity of N in a column and in a row ((i) and (ii) of 1.2), through a limit in the height of the base row, places the meet St_a(ξ) ∩ St_b(η) inside a step along the ray of ξ + η. With the vanishing first moments of step 4, this gives the joint rank measure of the two step families (ContinuousRankLatticesAndFiltrations 4.2) normal marginals and a normal law of each combination along a ray of the plane they span, which identifies it as γ_(p,q,r) (EntropyProfilesAndGaussianModels 10.1). This is (b).
6. *(c)* By the realisation formula (RealisationOfMatrixRankFunctionals 8.2, first Check, at J = (1 1)), the value in (c) is rel(U(ξ, β) + U(0, β′), B), and the comparison of step 3 for this sum gives E exp(max(‖ξ‖Z + β, β′)).

Route detail: steps 3, 5 and 6, which turn the inequalities of the functional into identities of measures, and the reflection of step 4, are the source's (TF/MeasureIdentity.lean, TF/GaussianRealReal.lean) and are outlined here; steps 1 and 2 and the identification of the law in step 4 are complete.

**Checks.**

- *ξ = 0.* St_b(0) is A for b ≤ 0 (the member at y = 0 is A, the others contain it) and B for b > 0 (relative sizes e^(−y·b) → 0, and strictness). So rel(St_b(0), B) = 1 for b ≤ 0 and 0 for b > 0, which is tail(0, b).
- *Below the Chernoff bound.* For ‖ξ‖ = 1 and b = 1, (a) gives tail(1, 1) ≈ 0.1587, below the bound inf over y of exp(−y + y²/2) = e^(−1/2) ≈ 0.6065 of 1.1(c), as the definition of the step requires.
- *Orthogonal and opposite rays.* For orthonormal ξ, η, p = 1, q = 0, r = 1 and (b) at a = b = 0 gives 1/4. For η = −ξ with ‖ξ‖ = 1, p = 1, q = −1, r = 0 and it gives P(Z ≥ 0, −Z ≥ 0) = 0. For η = ξ it gives 1/2.
- *(c) at ξ = 0* reads exp(max(β, β′)): the column span is U(0, max(β, β′)), of relative size e^(max(β, β′)) by 1.2(a). At ‖ξ‖ = 1 and β = β′ = 0 it is 1/2 + e^(1/2)·P(Z ≤ 1) ≈ 0.5 + 1.6487·0.8413 ≈ 1.887, above max(E e^Z, 1) = e^(1/2).

### 1.4 Gaussian charts

Define: let N be a tag functional for (C, D), J a set, pc_j : [0, ∞) → C and pr_j : [0, ∞) → D maps (j ∈ J), and Γ a real J × J matrix. These form a Gaussian chart if there are q ∈ ℕ, vectors ξ_j ∈ ℝ^q (`EuclideanSpace ℝ (Fin q)`) with ⟨ξ_j, ξ_j′⟩ = Γ_jj′, and a Euclidean Gaussian functional N′ on ℝ^q such that N(b, a, m) = N′(b′, a′, m) for all finite families of row tags b_k = (pr_(j_k)(y_k), h_k) and column tags a_i = (pc_(j_i)(y_i), h_i) with all y ≥ 0 and every matrix m, where b′_k = (y_k·ξ_(j_k), h_k) and a′_i = (y_i·ξ_(j_i), h_i). Γ is then positive semidefinite.

Prove: take a Gaussian chart with pc_j(0) = c₀ and pr_j(0) = r₀ for all j. Then:

- (a) N(((r₀, d)), ((pc_j(y), c)), (1)) = exp(c − d + y²·Γ_jj/2) for y ≥ 0 and c, d ∈ ℝ;
- (b) for every realisation of N, rel(St(pc_j, c, b), K(r₀, 0)) = e^c·tail(Γ_jj^(1/2), b);
- (c) for every realisation of N, rel(St(pc_j, 0, a) ∩ St(pc_j′, 0, b), K(r₀, 0)) = γ_(p,q,r)(Q(a, b)) whenever p² = Γ_jj, pq = Γ_jj′ and q² + r² = Γ_j′j′.

Locator: AAC26, TF/BelowKillAckMembershipKillData.lean (the step bounds transported along a chart), TF/GaussianRealReal.lean.

*Needs:* 1.1–1.3; RealisationOfMatrixRankFunctionals §8.3.

Route: (a) is 1.2(a) for N′ at the positions 0 = 0·ξ_j and y·ξ_j. For (b) and (c), the relative sizes of steps and of meets of two steps are determined by the values of the functional on the tags of the rays involved, through the realisation formula, the layer-cake identity and the moment arguments of 1.3; those values are the values of N′ on the rays y ↦ y·ξ_j, so 1.3(a), (b) for N′ give (b) at c = 0 and (c). The factor e^c in (b) comes from the shift law through the layer-cake identity at height c. Route detail: the transport of the moment arguments of 1.3, which use tags off the chart rays (ξ_j + ξ_j′ and −ξ_j), to the chart is the source's (TF/BelowKillAckMembershipKillData.lean) and is outlined here.

**Checks.**

- *y = 0* in (a) gives e^(c−d), the value of the base labels c₀, r₀ at heights c, d.
- *A chart of one ray.* For E = ℝ^q, N a Euclidean Gaussian functional on E and pc_1 = pr_1 = (y ↦ y·ξ), the identity data form a chart with Γ_11 = ‖ξ‖², and (b) at c = 0 is 1.3(a).

### Examples

Rays at ξ = 0, whose steps are the two ends of the interval; orthogonal and opposite rays, with quadrant ranks 1/4 and 0; charts of one ray.

### Dependencies

1.1 uses RealisationOfMatrixRankFunctionals §§7.6 and 8.3 and ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3. 1.2 uses RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6 and 8.3. 1.3 uses 1.1, 1.2, RealisationOfMatrixRankFunctionals §§8.2 and 8.3, ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3 and 12.3, EntropyProfilesAndGaussianModels §10.1 and Mathlib's Gaussian laws and moment generating functions. 1.4 uses 1.1–1.3 and RealisationOfMatrixRankFunctionals §8.3. The sentence on existence after 1.2 uses GaussianModelsFromPlanarPrices §§3.5 and 6.5, which the statements do not need.

## Layer 2: Exponential transforms of bounded functions

### 2.1 The logarithmic limit of an exponential transform

Prove: let f : ℝ → ℝ be measurable and m > 0 with:

- 0 ≤ f(β) ≤ m for all β;
- β ↦ m − f(β) integrable on (−∞, 0);
- for every a > 0, β ↦ e^(aβ)·f(β) integrable, with V(a) = ∫ a·e^(aβ)·f(β) dβ.

Then V(a) > 0 for a > 0, and m·L·(log V(1/L) − log m) → ∫ (f(β) − m·[β < 0]) dβ as L → ∞ through the positive integers, where [β < 0] is 1 for β < 0 and 0 otherwise.

Locator: AAC26, GM/TendstoGtLog.lean.

*Needs:* Mathlib `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, `Real.log`, `MeasureTheory.Integrable`.

Route: put g = f − m·[β < 0]. On β < 0, g = −(m − f) is integrable by hypothesis; on β ≥ 0, 0 ≤ g = f ≤ e^(aβ)·f, so g is integrable. Since ∫_(−∞)^0 a·e^(aβ) dβ = 1, V(a) = m + a·∫ e^(aβ)·g(β) dβ. As a → 0⁺, e^(aβ)·g(β) → g(β), dominated by abs(g) on β < 0 and by e^β·f(β) on β ≥ 0 for a ≤ 1 (dominated convergence), so ∫ e^(aβ)·g → ∫ g, and V(a) = m + a·(∫ g + o(1)). Then L·(log V(1/L) − log m) = L·log(1 + (1/(mL))·(∫ g + o(1))) → (∫ g)/m, by log(1 + u) = u + O(u²). V(a) > 0: if V(a) = 0 then f = 0 almost everywhere, and m − f = m is not integrable on (−∞, 0).

**Checks.**

- *A step function.* f = m·[β < c] gives V(a) = m·e^(ac), so m·L·(log V(1/L) − log m) = m·c for every L, and ∫ (m·[β < c] − m·[β < 0]) dβ = m·c for c of either sign.
- *The integrability on (−∞, 0) is needed.* f = (m/2)·[β < 0] has V(a) = m/2 and m·L·(log(m/2) − log m) = −m·L·log 2 → −∞, while m − f = m/2 is not integrable on (−∞, 0).

### Examples

Indicator functions of half-lines, whose transforms are exponentials.

### Dependencies

2.1 uses Mathlib's dominated convergence theorem.

## Layer 3: A sandwich theorem for additive functionals

Throughout, M is a commutative monoid, written additively, and L a finite set.

### 3.1 Subadditive doubling functionals and their comparison relations

Define: q : M → ℝ is subadditive doubling if q(a + b) ≤ q(a) + q(b) for all a, b and q(a + a) = 2·q(a) for all a. For such q and c ∈ ℝ write a ≤_(q, c) b if q(a + u) ≤ q(b + u) + c for every u ∈ M. Prove:

- (a) q(0) = 0 and q(n·a) = n·q(a) for every a ∈ M and n ∈ ℕ.
- (b) a ≤_(q, 0) a; a ≤_(q, c) b and b ≤_(q, c′) e give a ≤_(q, c + c′) e; a ≤_(q, c) b and a′ ≤_(q, c′) b′ give a + a′ ≤_(q, c + c′) b + b′; a ≤_(q, c) b gives z + a ≤_(q, c) z + b for every z; and a ≤_(q, c) b gives q(a) ≤ q(b) + c.

Lean: `IsSubadditiveDoubling` and the relation `LeWithin`, with `LeWithin q c a b` for a ≤_(q, c) b.

Locator: AAC26, UL/GrothendieckAddGroupAddSubmonoid.lean (the relation and its calculus).

*Needs:* Mathlib `AddCommMonoid`.

Route: (a) q(0) = q(0 + 0) = 2·q(0). Subadditivity gives q(m·a) ≤ m·q(a) for m ≥ 1. For 1 ≤ n ≤ 2^k, doubling k times gives 2^k·q(a) = q(2^k·a) ≤ q(n·a) + q((2^k − n)·a) ≤ q(n·a) + (2^k − n)·q(a), so q(n·a) ≥ n·q(a). (b) is immediate from the definition, with u = 0 for the last clause, and u + a′ resp. u + b in the sum and transitivity clauses.

**Checks.**

- *On ℕ every subadditive doubling q is linear:* q(n) = n·q(1) by (a).
- *A nonlinear one.* On ℕ², q(a) = max(a₁, a₂) is subadditive doubling and not additive: q(1, 0) + q(0, 1) = 2 > 1 = q(1, 1). There (1, 1) ≤_(q, 1) 0 and no smaller c works, since max(1 + u₁, 1 + u₂) = max(u₁, u₂) + 1.
- *Subadditivity alone is not enough for (a).* On ℕ, q(n) = min(n, 1) is subadditive and q(2) = 1 ≠ 2 = 2·q(1).

### 3.2 The sandwich theorem

Prove: let w_ℓ > 0 (ℓ ∈ L), q_ℓ : M → ℝ subadditive doubling (ℓ ∈ L), and B a submonoid of M × ℝ. Write ≤_(ℓ, c) for ≤_(q_ℓ, c). Assume:

- (H1) t ≤ Σ_ℓ w_ℓ·q_ℓ(x) for every (x, t) ∈ B;
- (H2) for every a ∈ M there are d ∈ M and r ∈ ℝ with (d, (Σ_ℓ w_ℓ)·r) ∈ B, q_ℓ(d) ≤ r for every ℓ, and d ≤_(ℓ, 0) a for every ℓ.

Then there are additive Δ_ℓ : M → ℝ (ℓ ∈ L) such that a ≤_(ℓ, c) b implies Δ_ℓ(a) ≤ Δ_ℓ(b) + c for all a, b, c and ℓ, and t ≤ Σ_ℓ w_ℓ·Δ_ℓ(x) for every (x, t) ∈ B.

Lean: `exists_addMonoidHom_of_sandwich`, with the Δ_ℓ additive maps M →+ ℝ.

Locator: AAC26, UL/AddSubmonoid.lean (the statement, the regularisation, (H1) for the regularised functions and the separation on L → GrothendieckAddGroup M), UL/GrothendieckAddGroupAddSubmonoid.lean (the majorant D_ℓ and the bound q̃_ℓ(x) ≤ D_ℓ([x])).

*Needs:* 3.1; Mathlib `Algebra.GrothendieckAddGroup`, `exists_extension_of_le_sublinear`, `AddMonoidHom`.

Route:

1. *Regularisation.* Let X be the set of (x, r) ∈ M × ℝ with (x, (Σ_ℓ w_ℓ)·r) ∈ B and q_ℓ(x) ≤ r for every ℓ. By (H1) and w_ℓ > 0, every (x, r) ∈ X has q_ℓ(x) = r for every ℓ, and X is closed under addition (subadditivity) and contains (0, 0) (q_ℓ(0) = 0 by 3.1(a)). Put q̃_ℓ(a) = inf over (x, r′) ∈ X of q_ℓ(a + x) − r′. (H2) bounds this infimum below by r for the d, r of a, since (d, r) and (d + x, r + r′) lie in X and q_ℓ(a + x) ≥ q_ℓ(d + x) = r + r′, and above by q_ℓ(a) (take (0, 0)). q̃_ℓ is subadditive doubling, ≤_(q_ℓ, c) implies ≤_(q̃_ℓ, c), and q̃_ℓ(u) + r ≤ q̃_ℓ(x + u) for (x, r) ∈ X. Hence every b ∈ M has some r with q̃_ℓ(u) + r ≤ q̃_ℓ(b + u) for all u: for the d, r of b in (H2), q̃_ℓ(u) + r ≤ q̃_ℓ(d + u) ≤ q̃_ℓ(b + u). And (H1) holds for the q̃_ℓ on all of B: for (x, t) ∈ B and (x_ℓ, r_ℓ) ∈ X (ℓ ∈ L), their sum (y, ρ) lies in X, subadditivity and q_ℓ(x_ℓ′) = r_ℓ′ give q_ℓ(x + y) ≤ q_ℓ(x + x_ℓ) + ρ − r_ℓ, and (H1) at (x + y, t + (Σ_ℓ w_ℓ)·ρ) ∈ B gives t ≤ Σ_ℓ w_ℓ·(q_ℓ(x + x_ℓ) − r_ℓ); take the infimum over each (x_ℓ, r_ℓ). For L empty, X is the set of (x, r) with (x, 0) ∈ B, and the conclusion of the theorem is (H1).
2. *Separation.* The majorant at ℓ is D_ℓ(ξ), for ξ ∈ G, the Grothendieck group of M (`Algebra.GrothendieckAddGroup`), the infimum of the constants c with a ≤_(q̃_ℓ, c) b over the pairs a, b ∈ M with ξ = [a] − [b], where [a] is the class of a in G. It is subadditive by 3.1(b), with D_ℓ(0) = 0 (a ≤_(q̃_ℓ, c) b with [a] = [b] forces c ≥ 0), finite since a ≤_(q̃_ℓ, c) b holds with c = q̃_ℓ(a) − r for the r of b in step 1 and D_ℓ(ξ) + D_ℓ(−ξ) ≥ 0, and q̃_ℓ(x) ≤ D_ℓ([x]): if a ≤_(q̃_ℓ, c) b with [a] − [b] = [x], then z + a = x + v with v = z + b for some z ∈ M, so q̃_ℓ(v + n·x) ≤ q̃_ℓ(v) + n·c for all n, and the bound of step 1 at v with q̃_ℓ(2^k·x) = 2^k·q̃_ℓ(x) gives q̃_ℓ(x) ≤ c. The homogeneity 3.1(a) for q̃_ℓ makes the majorant sublinear. A Hahn–Banach argument (`exists_extension_of_le_sublinear`) on the real vector space spanned by L → G gives an additive f on L → G with f(ζ) ≤ Σ_ℓ w_ℓ·D_ℓ(ζ_ℓ) for every ζ and with the lower bounds f((ℓ ↦ [x])) ≥ t for all (x, t) ∈ B, which are compatible with the majorant because B is closed under addition and t ≤ Σ_ℓ w_ℓ·q̃_ℓ(x) ≤ Σ_ℓ w_ℓ·D_ℓ([x]) on B. Put Δ_ℓ(a) = f(ζ)/w_ℓ, with ζ_ℓ = [a] and ζ_ℓ′ = 0 for ℓ′ ≠ ℓ. The bounds from X alone would not do: in the nonlinear Check below, X = {((n, n), n)} and q̃ = q, and Δ(a) = a₁ meets them and respects every comparison, but Δ(0, 1) = 0 < 1/2 at ((0, 1), 1/2) ∈ B.
3. *Conclusion.* The Δ_ℓ are additive. Domination gives Δ_ℓ(a) − Δ_ℓ(b) ≤ D_ℓ([a] − [b]) ≤ c when a ≤_(ℓ, c) b, since then a ≤_(q̃_ℓ, c) b (step 1), and Σ_ℓ w_ℓ·Δ_ℓ(x) = f((ℓ ↦ [x])) ≥ t for every (x, t) ∈ B.

Route detail: step 1 and the properties of D_ℓ and the compatibility of the bounds from B in step 2 are complete; the separating functional, built with these lower bounds, is the source's (UL/AddSubmonoid.lean) and is outlined here.

**Checks.**

- *On M = ℕ* the conclusion forces Δ_ℓ = q_ℓ: q_ℓ is linear (3.1, Checks), 1 ≤_(ℓ, q_ℓ(1)) 0 gives Δ_ℓ(1) ≤ q_ℓ(1), and 0 ≤_(ℓ, −q_ℓ(1)) 1 gives Δ_ℓ(1) ≥ q_ℓ(1).
- *A nonlinear instance.* M = ℕ², one ℓ of weight 1, q(a) = max(a₁, a₂), and B generated by ((1, 0), 1/2) and ((0, 1), 1/2), so B = {((a₁, a₂), (a₁ + a₂)/2)}. (H1) holds since (a₁ + a₂)/2 ≤ max(a₁, a₂), and (H2) with d = 0 and r = 0, since q is monotone. B forces Δ(1, 0), Δ(0, 1) ≥ 1/2, and (1, 1) ≤_(q, 1) 0 forces Δ(1, 1) ≤ 1, so Δ(a) = (a₁ + a₂)/2 is the only solution. It satisfies the first conclusion: a ≤_(q, c) b gives a₁ − b₁ ≤ c and a₂ − b₂ ≤ c (take u = (n, 0) and u = (0, n) with n large), hence Δ(a) − Δ(b) ≤ c. q itself does not: it is not additive.
- *(H1) is needed.* On M = ℕ with one ℓ, w = 1, q(n) = n and B generated by (1, 2), (H2) holds with d = 0 and r = 0, (H1) fails at (1, 2), and the conclusion is impossible: the first part forces Δ = q (first Check), and the second asks 2 ≤ Δ(1) = 1.

### Examples

Linear functionals on ℕ; the maximum on ℕ² with the averaging submonoid.

### Dependencies

3.1 uses Mathlib's commutative monoids. 3.2 uses 3.1, Mathlib's Grothendieck group and the Hahn–Banach theorem.

## Layer 4: The limit functional of a flat

Throughout this layer K is a field, F a flat over K, and tag functionals are over K. Exponential values e_G, contractions and the families at stage j are those of base 7.4, 8.3 and 9.2.

### 4.1 Ultralimits of contracted planar families

Prove: let 𝒰 be an ultrafilter on a set Σ, s > 0, and C, D sets. For σ ∈ Σ let A(σ) be a finite set with planar tensor families u_c(σ) (c ∈ C) and t_r(σ) (r ∈ D) over A(σ) (base 8.2). Assume:

- (i) for all c and r, the largest norm of a leg position of u_c(σ) and of t_r(σ) tends to 0 along 𝒰;
- (ii) for all c and r, e_s of the pair contraction at height s of t_r(σ) as rows and u_c(σ) as columns (base 8.3) is bounded on a member of 𝒰.

Then there is a tag functional N for (C, D) with the exponential shift law such that N(b, a, m), for row tags b_k = (r_k, h_k), column tags a_i = (c_i, h_i) and a matrix m over K, is the 𝒰-limit of e_s of the contraction at height s (base 8.3) whose rows are the families t_(r_k)(σ) with their constants lowered by s·h_k, whose columns are the families u_(c_i)(σ) with their constants raised by s·h_i, and whose matrix is m.

Locator: AAC26, PT/ComapSubmodule.lean and PT/ScalarColumnImage2.lean (the limit and its laws), PT/RecLoc.lean and PT/ExpIdentity.lean (the finite-stage inequalities). The source states it over ℚ; every step uses laws of base Layers 7–8, which hold over every field, and the integral formula for W of base 3.4.

*Needs:* GaussianModelsFromPlanarPrices §§3.4, 7.4 and 8.1–8.6; RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4 and 7.6; Mathlib `Ultrafilter`.

Route:

1. *Finite-stage laws.* Each law of a two-sided functional (RealisationOfMatrixRankFunctionals 7.1) holds at each σ up to an error factor that depends only on s, the sizes of the index sets and the largest norm ρ of a leg position: (zero) exactly, since m = 0 gives the zero tensor; (col) and (row), for label-increasing matrices q of shape ι × ι′ and p of shape κ′ × κ, up to the factors exp(π·ρ·log card(ι × ι′)/s) and exp(π·ρ·log card(κ × κ′)/s): index the assembly by the pairs (i, i′) with q_(ii′) ≠ 0 (for rows, the pairs (k′, k) with p_(k′k) ≠ 0), a local restriction at the index leg; copy the pair from the index leg to the positions of the legs of the families (base 8.5(b)), which lie within ρ of the index leg, so that W rises by at most π·ρ (the integral of base 3.4); then restrict locally at each place, with a weight condition that the heights satisfy (base 8.1). The copy is needed: for one old column and q = (1 1), the new tensor flattened at a position of the family can have twice the rank of the old one, which no local restriction allows; (block) in three parts, with e(m) the value e_s of the contraction with matrix m and the rows and columns m needs: e(t) + e(t′) ≤ e(diag(t, t′)) exactly, by the block bound (base 8.5(c)) at G = s on the two index legs, which read the block as a common colour on the support and lie at distance s, so that W = s there, each block being related to the contraction of its own rows and columns by local restrictions both ways (base 8.1); e(diag(t, t′)) ≤ e(t) + e(t′) up to the factor 2^(4ρ/s), by the sum bound (base 8.5(a)) at G = s + 4ρ, since the tensor of diag(t, t′) is the sum of the two block tensors above and the positions of a contraction lie within ρ of the origin or of (0, s); and e(diag(t, t′)) ≤ e([[t, w], [0, t′]]) exactly, by the local degeneration of degree 1 at the two index legs (base 8.1) that multiplies the letters of the rows of t and of the columns of t′ by X, under which the entries of t and t′ have degree 1, those of w degree 2 and the zero block degree 0, so that the coefficient of X is the tensor of diag(t, t′) and the constant coefficient vanishes. Exponential values at G and at G′ differ by the power G′/G (base 7.4(c)), so the error factors tend to 1 as ρ → 0.
2. *Limits.* By (ii) and the entry bound of RealisationOfMatrixRankFunctionals 7.2, which the finite-stage laws give up to the error factors, every value is bounded on a member of 𝒰, so the 𝒰-limits exist; by (i) the errors vanish in the limit, and the limit is a two-sided functional, as in RealisationOfMatrixRankFunctionals 7.4.
3. *Shift law.* Raising every column height by u raises the weights at the index leg of the column assembly by s·u, which multiplies e_s by e^u at every σ (base 7.4(b)); rows likewise with e^(−u).

Route detail: only (col), (row) and the upper half of the equality in (block) carry error factors. The finite-stage inequalities of step 1 for (col) and (row), with their copying factors, and for that upper half, with its factor, are the source's (PT/RecLoc.lean, PT/ExpIdentity.lean, PT/ComapSubmodule.lean) and are outlined here; the lower half and the triangular inequality of (block) hold exactly at every stage, by the block bound and the local degeneration, as in the source (PT/ScalarColumnImage2.lean). Positive homogeneity of F is not used.

**Checks.**

- *Degenerate.* With C and D points, u(σ) = t(σ) the trivial family over a one-point set (base 8.2) and s = 1, every contraction sits at the origin and at (0, 1), with one letter per index leg when m is 1 × 1, and N((h′), (h), (1)) = e^(h − h′). The pair contraction has e_1 = 1, as in the first Check of base 8.3.
- *Boundedness is needed.* Constants c(σ) → ∞ on the column families of the previous Check make e_1 = e^(c(σ)) unbounded, and no limit exists in [0, ∞) (the first Check of RealisationOfMatrixRankFunctionals 7.4).

### 4.2 Euclidean Gaussian functionals from product families

Prove: let q ≥ 1 and let n_r(j) ≥ 1 be integers (r < q, j ∈ ℕ) with log n_r(j)/2^j → ρ_r > 0. For ξ ∈ ℝ^q let P_j(ξ) be the product family of base 9.5. Then the limits along the hyperfilter on ℕ (Mathlib `Filter.hyperfilter`) of e_1 of the contractions at height 1 with rows P_j(ζ_k), constants lowered by h_k, columns P_j(ξ_i), constants raised by h_i, and matrix m, form a Euclidean Gaussian functional on ℝ^q, with value N(b, a, m) at the tags b_k = (ζ_k, h_k) and a_i = (ξ_i, h_i).

Locator: AAC26, FE/TendstoBound.lean (the limit of contractions of product families as a Euclidean Gaussian functional, over ℚ).

*Needs:* 1.2, 4.1; GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a) and 9.5; Mathlib `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop`.

Route: apply 4.1 with Σ = ℕ, 𝒰 the hyperfilter and s = 1. (i) holds because the leg positions of P_j(ξ) are (−w_j^(1/2), 0) and (w_j·ξ_r/ρ_r^(1/2), 0), and w_j → 0. (ii) holds because the pair contractions converge (base 9.5), and the hyperfilter is finer than the cofinite filter (`Nat.hyperfilter_le_atTop`). The contraction with one row, one column and m = (1) is the pair contraction: the index legs then have one letter and the blank letters of the assemblies lie outside the support (base 8.2, 8.3), so (iii) of 1.2 is base 9.5. For (i) and (ii) of 1.2: all P_j(ξ) have the same tensors, and their positions and constants are affine in ξ; so moving the tag of one extra column or row along a segment moves the positions, weights and constant of the contraction affinely, and base 8.6(a) gives log-convexity of e_1 at every stage, which passes to the limit.

**Checks.**

- *ζ = ξ.* The value at one row and one column with equal positions and heights 0 is 1, as the third Check of base 9.5 gives at every large j.
- *The normalisation.* At q = 1 and ξ − ζ = 1, the limit e^(1/2) ≈ 1.6487 is the one computed in the second Check of base 9.5, which is the value 1.2(iii) asks for.

### 4.3 Limit functionals

Define: a tag functional r for (paths, paths) is a limit functional of F if, for every finite set I of coordinates, all row tags b_k = (x_k, h_k) and column tags a_i = (x′_i, h′_i) whose labels satisfy Q_I, and every matrix m over K, e_1 of the contraction at height 1 whose rows are the families at stage j (base 9.2) of the x_k, constants lowered by h_k, whose columns are those of the x′_i, constants raised by h′_i, all over the uniform dyadic samples of I at stage j, and whose matrix is m, tends to r(b, a, m) along the hyperfilter on ℕ in j. For j < card I there is no sample and the contraction is zero, which the hyperfilter ignores.

Prove: every flat over K has a limit functional with the exponential shift law. On tags whose labels satisfy some Q_I, a limit functional is determined by F, since limits along an ultrafilter are unique; its values at other labels are not constrained.

Locator: AAC26, FE/TagKroneckerMap.lean (the contraction values at stage j, their limits for each I and the passage to all I); PT/UltrafilterRec.lean (the family of a path).

*Needs:* 4.1; GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.3, 8.5(b) and 9.1–9.4; RealisationOfMatrixRankFunctionals §7.4; EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6; Mathlib `Filter.hyperfilter`, `Ultrafilter`.

Route:

1. *Each I.* Apply 4.1 with Σ = ℕ, 𝒰 the hyperfilter, s = 1, C = D the paths satisfying Q_I and u_x(j) = t_x(j) the family of x at stage j. (i) holds because the legs sit at e·w_j for e in the finite jump set of x (base 9.2) and w_j → 0. (ii) holds because the pair contractions of families at stage j are bounded along the hyperfilter: for x, x′ on a common chain over I, the comparison of steps 2 and 3 of 4.4 and the exact value of base 9.4 give e_1 → exp(d_I(x, x′)²/2), by the Gram formula and the expansion of d_I² (EntropyProfilesAndGaussianModels 5.6, 5.3(b)). That comparison does not use 4.3: step 2 is the product decomposition, from the strict chain and its times of EntropyProfilesAndGaussianModels 5.6 and the integers n_r(j) of base 9.1 and 9.3, and step 3 is the hull comparison, from base 7.4(a), 8.1 and 8.5(b). For other pairs the bound is the source's.
2. *All I.* A filtration on I is one on every J ⊇ I (EntropyProfilesAndGaussianModels 4.3). For labels satisfying Q_I and J ⊇ I, the contraction values at stage j for J and for I differ by factors that tend to 1, so the functionals r_I of step 1 agree on the labels of Q_I; an ultralimit over the finite sets J (RealisationOfMatrixRankFunctionals 7.4), along an ultrafilter containing every {J : J ⊇ I}, extends them to a tag functional for (paths, paths). Its shift law is that of the r_I.

Route detail: the bound of step 1 for pairs that are not on a common chain and the comparison of the contraction values for J and for I in step 2 are the source's (FE/TagKroneckerMap.lean) and are outlined here.

**Checks.**

- *The zero path.* zero satisfies Q_I for every I; its family at stage j has only the leg at the origin carrying the sample, with cost 0 (base 9.2, Checks), so the contraction of one row and one column of zero, at heights 0, is the pair contraction of two copies of the trivial family over the samples, whose value is 0 (base 8.3, Checks): r(((zero, 0)), ((zero, 0)), (1)) = 1.
- *Heights.* By the shift law r(((zero, d)), ((zero, c)), (1)) = e^(c−d).

### 4.4 Renaming invariance and Gaussian charts

Define, over every commutative ring R: a tag functional r for (paths, paths) over R has (D) if:

- (move) r(b, a, m) is unchanged when every label, assumed a nonnegative filtration, is transported by one element g of the renaming group 𝒢 (EntropyProfilesAndGaussianModels 2.1);
- (chain) for nonnegative filtrations x₀, x₁ on a common chain over I, the maps y ↦ x_i·y (i = 0, 1), as column maps and as row maps, form a Gaussian chart (1.4) with Γ_ii′ = ⟨x_i, x_i′⟩_I;
- (add) for x on I and x′ on I′ disjoint from I with Q_I(x) and Q_I′(x′), the maps y ↦ x·y, y ↦ x′·y and y ↦ (x + x′)·y form a Gaussian chart with Γ = ((α, 0, α), (0, β, β), (α, β, α + β)), where α = ‖x‖² and β = ‖x′‖².

Prove: every limit functional of F has (D).

Locator: AAC26, FE/TagMove.lean (move), FE/HyperfilterLeAtTopFinSumFinEquiv.lean (chain and add), FE/TendstoBound.lean (the product families).

*Needs:* 1.4, 4.2, 4.3; GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b) and 9.1–9.5; EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4 and 5.3–5.6.

Route:

1. *(move).* A renaming g on a finite set J and labels on I give filtrations on I ∪ J (EntropyProfilesAndGaussianModels 4.4); g permutes the points of the cube {0, 1}^(I ∪ J), hence the uniform dyadic samples and the sequences of subsets, and carries the family at stage j of x to that of g·x up to reindexing the index set and relabelling letters (base 8.2). Contractions of equivalent families have equal values at every stage.
2. *(chain): product decomposition.* For x₀, x₁ on a common chain over I, take a strict chain π_I = Y_0 < ⋯ < Y_q = ⊤ containing all their restricted levels, with times ξ_(i,r) of x_i (i = 0, 1) and gaps e_r = H_I(Y_r) − H_I(Y_(r+1)) > 0 (EntropyProfilesAndGaussianModels 5.6); the letter j is the stage throughout. Base 9.3 gives integers n_r(j) with log n_r(j) = λ_j(Y_r) − λ_j(Y_(r+1)), so log n_r(j)/2^j → e_r by base 9.1, and a bijection of the samples with ∏_r {0, …, n_r(j) − 1} under which the leg at time e of the family at stage j of x_i carries the components r with x_i(e) ≤ Y_r, that is with e ≤ ξ_(i,r).
3. *(chain): hull and base-leg comparisons.* Each component r is read by the base leg and by the legs at times up to ξ_(i,r), all on the segment from the origin to ξ_(i,r)·y·w_j for the label x_i·y. Copying a component to positions inside this segment costs nothing (base 8.5(b), W unchanged) and grouping legs at one position does not change values (base 7.4(a)), so the contraction values of families at stage j of labels x_i·y equal those of the product families with legs at y·ξ_(i,r)·w_j and the base leg at the origin. Moving the base legs to (−w_j^(1/2), 0) and adjusting the constants turns these into the families P_j(y·ξ_i) of base 9.5 with ξ_i = (ξ_(i,r)·e_r^(1/2))_r and ρ_r = e_r. 4.2 then gives the chart, and its Gram matrix is ⟨ξ_i, ξ_i′⟩ = Σ_r ξ_(i,r)·ξ_(i′,r)·e_r = ⟨x_i, x_i′⟩_I by the Gram formula.
4. *(add).* The chain of x + x′ on I ∪ I′ refines the chains of x and of x′ (EntropyProfilesAndGaussianModels 1.3(b)), and the same comparison places x, x′ and x + x′ on the rays of (ξ, 0), (0, ξ′) and (ξ, ξ′) in ℝ^(q + q′), whose Gram matrix is Γ.

Route detail: steps 1 and 2 and the hull comparison of step 3 are complete: copying adds legs at no cost, and the reverse passage is a local restriction at each leg by the map from a tuple of components to one component (base 8.1), so the two contraction values are equal at every stage. The base-leg comparison of step 3, with its constants, and the form of the comparison for x + x′ in step 4 are the source's (FE/HyperfilterLeAtTopFinSumFinEquiv.lean) and are outlined here.

**Checks.**

- *The pair value of (chain).* For x₀ = x₁ = x, 1.4(a) at y = 1 and heights 0 gives r(((zero, 0)), ((x, 0)), (1)) = exp(‖x‖²/2). For the one-step path F(π_({0})) of EntropyProfilesAndGaussianModels 4.2, ‖x‖² = log 2 and the value is 2^(1/2) ≈ 1.414.
- *The exact computation behind step 3.* For x₀ = x₁ = x and heights 0, the pair contraction value at stage j is, by base 9.4 and the cancellation of the constants in the route of base 9.5, Σ_r ((1 + Δ_r²·w_j²)^(1/2) − 1)/2·log n_r(j) with Δ_r = ξ_(0,r) − ξ_(1,r) = 0, that is 0, and e_1 = 1 = exp(d_I(x, x)²/2), as (chain) requires.
- *(add) at x′ = zero.* Then β = 0, x + x′ = x, and the chart says that x·y and (x + zero)·y have the same values.

### Examples

Trivial families and their contractions; product families converging to a Euclidean Gaussian functional; the one-step path F(π_({0})), of norm² log 2.

### Dependencies

4.1 uses GaussianModelsFromPlanarPrices §§3.4, 7.4 and 8.1–8.6, and RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4 and 7.6. 4.2 uses 1.2, 4.1 and GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6 and 9.5. 4.3 uses 4.1, GaussianModelsFromPlanarPrices §§7.4, 8.1, 8.3, 8.5 and 9.1–9.4, RealisationOfMatrixRankFunctionals §7.4 and EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6. 4.4 uses 1.4, 4.2, 4.3, GaussianModelsFromPlanarPrices §§7.4, 8.1, 8.2, 8.5 and 9.1–9.5, and EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4 and 5.3–5.6. The first Check of 4.4 uses EntropyProfilesAndGaussianModels §4.2, which the statements do not need.

## Layer 5: Reading filtrations off a realisation

Throughout this layer R is a commutative ring, r is a tag functional for (paths, paths) over R with the exponential shift law and (D) (4.4), and (M, U, K) is a realisation of r. Put B = K(zero, 0) and A = U(zero, 0) + B.

### 5.1 The interval system and the step map

Prove:

- (a) rel(A, B) = 1, and the sub-quotient N = A/B (ContinuousRankLatticesAndFiltrations 12.3) is a mass-one system over R, with the read maps read_ι of RealisationOfMatrixRankFunctionals 4.1.
- (b) For every nonnegative filtration x, the map b ↦ read_1(St(y ↦ x·y, 0, b)), with steps taken at r₀ = zero (1.1), is an L² filtration of N whose steps have rank tail(‖x‖, b). Let Θx be this filtration for nonnegative filtrations x, and Θx = const_0 for every other path. Then Θ(zero) = const_0.

The pair (N, Θ) is the reading data of the realisation.

Locator: AAC26, GM/AevalIff.lean (the reading data as a structure, the step of a path), GM/GramRead.lean (mass one).

*Needs:* 1.1, 1.3, 1.4, 4.4; RealisationOfMatrixRankFunctionals §§4.1 and 4.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3 and 12.3; EntropyProfilesAndGaussianModels §§4.3, 5.4 and 5.5.

Route: x is a filtration on some finite I (EntropyProfilesAndGaussianModels 4.3), on a common chain with itself, and ⟨x, x⟩_I = ‖x‖² (5.4 there). (chain) with x₀ = x₁ = x is a Gaussian chart with Γ = (‖x‖²) whose maps send 0 to zero. 1.4(a) at y = 0 gives rel(A, B) = r(((zero, 0)), ((zero, 0)), (1)) = 1, so N has mass 1 (ContinuousRankLatticesAndFiltrations 12.3). The steps lie in [B, A] (1.1(a) at y = 0), on which read is an order isomorphism preserving rel (RealisationOfMatrixRankFunctionals 4.2), so the rank of the read step is tail(‖x‖, b) by 1.4(b) at c = 0. The read steps decrease in b (1.1(b)). For b′ ↑ b their meet contains the step at b and has rank lim tail(‖x‖, b′) = tail(‖x‖, b), by continuity of tail when ‖x‖ > 0 and by the first Check of 1.3 when ‖x‖ = 0, which happens only for x = zero (5.5 there); strictness makes the two equal, so the filtration is left-continuous. Its ranks tend to 1 and 0 at ∓∞, and the Gaussian tails give the integrability conditions of ContinuousRankLatticesAndFiltrations 3.1. For x = zero the steps are A for b ≤ 0 and B for b > 0, so Θ(zero) = const_0.

**Checks.**

- *Gaussian steps.* For x = F(π_({0})), of norm² log 2, the step of Θx at level 0 has rank 1/2 and at level (log 2)^(1/2) ≈ 0.833 rank P(Z ≥ 1) ≈ 0.1587.
- *zero.* Θ(zero) = const_0 has steps of rank 1 at levels b ≤ 0 and 0 at b > 0, which is tail(0, b).

### 5.2 The model clauses; renaming invariance, the chain law and box sums

Define the model clauses for a mass-one system M over R and a map Θ from paths to L² filtrations of M. Each is asked for nonnegative filtrations only, and Θ is unconstrained on other paths:

- (move) rank Σ_i v_i·(Θ(g·x_i))_(a_i) = rank Σ_i v_i·(Θx_i)_(a_i), the ranks of column spans (RealisationOfMatrixRankFunctionals 1.3), for every integer ρ × κ matrix v, all nonnegative filtrations x_i (i ∈ κ), all levels a_i and every g ∈ 𝒢;
- (normal) Θ has the Gaussian chain law for the nonnegative filtrations (EntropyProfilesAndGaussianModels 10.1);
- (add) Θ(x + x′) = Θx ∗ Θx′ for a nonnegative filtration x on I and a nonnegative filtration x′ on I′ disjoint from I;
- (prod) for disjoint finite sets I and I′, the steps (Θx)_a (a ∈ ℝ) of the nonnegative filtrations x on I and the steps of the nonnegative filtrations on I′ form independent families (ContinuousRankLatticesAndFiltrations 13.3).

Prove: the step map Θ of the reading data (5.1) satisfies (move), (normal) and (add). (prod) is 6.4.

Lean: `SatisfiesModelClauses`, over every commutative ring R, for a mass-one system M = (D, rel) with its lattice Sub(1) taken through an order isomorphism `e : L ≃o DistOneCoord D` and Θ a map from paths to L² filtrations of M; (prod) is asked of the families generated by the steps (`generatedFamily`, `Alphabet.stepSet`). 8.1 and 11.2 use it over ℚ.

Locator: AAC26, GM/AevalIff.lean, GM/GramRead.lean (move, through the ranks of column spans of steps); GM/BinaryGaussianModel.lean (the clauses).

*Needs:* 1.4, 4.4, 5.1; RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2 and 8.3; ContinuousRankLatticesAndFiltrations §§4.2, 7.1, 10.1 and 13.3; ContinuousRankLatticesAndFiltrationsPartII §§4.2(f) and 7.2; EntropyProfilesAndGaussianModels §§10.1 and 10.2.

Routes:

- *(normal).* For x, x′ nonnegative on a common chain over I, (chain) gives a chart with Γ the matrix of profile pairings. Read preserves intersections and rel on [B, A] (RealisationOfMatrixRankFunctionals 4.2), so rank((Θx)_a ∩ (Θx′)_b) = γ_(p,q,r)(Q(a, b)) by 1.4(c), which is the chain law.
- *(add).* (add) of (D) gives a chart for x, x′ and x + x′ with the Gram matrix Γ above. By 1.4(c) for each pair and EntropyProfilesAndGaussianModels 10.2, the pairings in the cone of L² filtrations of N are ⟨Θx, Θx′⟩ = 0, ⟨Θ(x + x′), Θx⟩ = α, ⟨Θ(x + x′), Θx′⟩ = β and ‖Θ(x + x′)‖² = α + β. Then ‖Θx ∗ Θx′‖² = α + β = ‖Θ(x + x′)‖² and ⟨Θ(x + x′), Θx⟩ + ⟨Θ(x + x′), Θx′⟩ = α + β, so the criterion of ContinuousRankLatticesAndFiltrationsPartII 4.2(f), with the box sum the convolution (7.2 there), gives Θ(x + x′) = Θx ∗ Θx′.
- *(move).* A column span of read steps is the read of the column span of the steps (RealisationOfMatrixRankFunctionals 4.2), whose rank over B^ρ is a limit, along finite meets, of relative sizes of values of subspace words in the subspaces U(x_i·y, h) and K(zero, 0). By the normal forms and the rank formula (RealisationOfMatrixRankFunctionals 2.3, 3.1) and the realisation formula (8.3 there), these are determined by values of r at the labels x_i·y, which (move) of (D) leaves unchanged under g.

Route detail: (normal) and (add) are complete given 1.4; the expression of the ranks of column spans of steps through values of r in (move) is the source's (GM/GramRead.lean) and is outlined here.

**Checks.**

- *Opposite steps do not occur.* Nonnegative filtrations on a common chain have ⟨x, x′⟩_I ≥ 0, since all their times are ≥ 0 (EntropyProfilesAndGaussianModels 5.6), so the chain law gives rank((Θx)_0 ∩ (Θx′)_0) ≥ 1/4. When both norms are positive the rank is above 1/4: the times do not decrease along the chain, so the last times of x and of x′ are then positive, and by the Gram formula ⟨x, x′⟩_I is at least their product times the last gap of the chain, which is positive; Sheppard's formula (GaussianTailsAndOrthantProbabilities §2.4) gives the rank 1/4 + arcsin(ρ)/(2π) with ρ = ⟨x, x′⟩_I/(‖x‖·‖x′‖), above 1/4 exactly when ρ > 0. The value 1/4 occurs for filtrations on disjoint coordinates (6.4, Checks).
- *(add) at x′ = zero.* Θx ∗ const_0 = Θx (ContinuousRankLatticesAndFiltrations 7.2(a)), as Θ(x + zero) = Θx requires.
- *(move) and (add) do not fix the ranks of steps.* The constant map Θ = const_0 on every path satisfies (move) and (add): its step at a level is the whole space or zero whatever the label, so both sides of (move) are the same rank, and const_0 ∗ const_0 = const_0 (ContinuousRankLatticesAndFiltrations 7.2(a)). It fails (normal) at the one-step path x = F(π_({0})), of norm² log 2: the chain law asks the step at level 0 to have rank tail(‖x‖, 0) = 1/2, and const_0 gives rank 1.

### Examples

The one-step path and its Gaussian steps; the zero path and const_0; sums on disjoint coordinates read as box sums.

### Dependencies

5.1 uses 1.1, 1.3, 1.4, the definition of (D) in 4.4, RealisationOfMatrixRankFunctionals §§4.1–4.2, ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3 and 12.3, and EntropyProfilesAndGaussianModels §§4.3, 5.4 and 5.5. 5.2 uses 1.4, the definition of (D) in 4.4, 5.1, RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2 and 8.3, ContinuousRankLatticesAndFiltrations §§4.2, 7.1, 10.1 and 13.3, ContinuousRankLatticesAndFiltrationsPartII §§4.2 and 7.2, and EntropyProfilesAndGaussianModels §§10.1–10.2. The Checks of 5.2 use EntropyProfilesAndGaussianModels §5.6, ContinuousRankLatticesAndFiltrations §7.2(a) and GaussianTailsAndOrthantProbabilities §2.4, which the statements do not need.

## Layer 6: Enlargements and independence on disjoint coordinates

Throughout, r is a tag functional for (paths, paths) over a commutative ring R with the exponential shift law and (D); in 6.3, r is over ℚ.

### 6.1 Dominated labels and step-label enlargements

Define: for a tag functional r′ for (C, D), a column label u ∈ C is dominated by c₀ ∈ C if, for all tag families, every matrix with one extra column and every height h, r′ with the extra column tagged (u, h) is at most r′ with it tagged (c₀, h). Row labels are dominated in the same way, with an extra row.

Define: a step-label enlargement of r over a finite set I consists of sets C and D, a tag functional r′ for (C, D) with the exponential shift law, maps pc and pr from paths to C and D with c₀ = pc(zero) and r₀* = pr(zero), and labels u(x, b) ∈ C and τ(x, b) ∈ D for paths x and reals b, such that, where (source) and (target) are asked for Q_I(x) with ‖x‖ > 0 and every b:

- (agree) r′(pr∘b, pc∘a, m) = r(b, a, m) whenever all labels satisfy Q_I, where pr∘b and pc∘a apply pr and pc to the labels and keep the heights;
- (source) u(x, b) is dominated by c₀; r′(((pr(x·y), 0)), ((u(x, b), 0)), (1)) ≤ e^(−y·b) for y ≥ 0; and tail(‖x‖, b) ≤ r′(((r₀*, 0)), ((u(x, b), 0)), (1));
- (target) τ(x, b) is dominated by r₀*; r′(((τ(x, b), 0)), ((pc(x·y), 0)), (1)) ≤ e^(y·b) for y ≥ 0; and 1 − tail(‖x‖, b) ≤ r′(((τ(x, b), 0)), ((c₀, 0)), (1));
- (column layer cake) for column labels a_i (i ∈ ι), each c₀ or some u(x, b) with Q_I(x) and ‖x‖ > 0, a matrix v of shape ρ × ι and c ≥ 0: r′ with ρ rows (r₀*, 0), the columns (a_i, c) followed by ρ columns (c₀, 0), and matrix [v | 1], equals (e^c − 1)·r′(rows (r₀*, 0); columns (a_i, 0); v) + card ρ;
- (row layer cake) the same for row labels b_k (k ∈ κ), each r₀* or some τ(x, β), with the rows (b_k, −c) followed by ρ rows (r₀*, 0), ρ columns (c₀, 0), and v stacked over the identity.

Locator: AAC26, GM/AevalIff.lean (the enlargement as a structure), TF/BelowKillAckMembershipKillData.lean (the conditions (source) and (target)).

*Needs:* 1.1; RealisationOfMatrixRankFunctionals §§7.1 and 7.6; EntropyProfilesAndGaussianModels §§4.1 and 5.4.

**Checks.**

- *I = ∅.* The only filtration on ∅ is zero (EntropyProfilesAndGaussianModels 4.3), of norm 0, so (source) and (target) are vacuous and the layer cakes involve only c₀ and r₀*. With ι empty the column layer cake reads r′(ρ rows (r₀*, 0); ρ columns (c₀, 0); 1) = card ρ, which (agree), the block law and r(((zero, 0)), ((zero, 0)), (1)) = 1 (4.3, Checks) confirm.
- *The two bounds of (source) at b ≤ 0.* At y = 0 the upper bound reads r′(((r₀*, 0)), ((u(x, b), 0)), (1)) ≤ 1 and the lower bound tail(‖x‖, b) ≥ 1/2: a label carrying between half and all of the mass.

### 6.2 Product enlargements

Define: a product enlargement of r over disjoint finite sets I and I′ consists of step-label enlargements 𝔄 over I and 𝔅 over I′ and a tag functional r″ for (C_𝔄 × C_𝔅, D_𝔄 × D_𝔅) with the exponential shift law such that:

- (mul) r″ at the product tags ((c, c′), h + h′) of tag families over 𝔄 and over 𝔅, with the Kronecker product m ⊗ m′ (Mathlib `Matrix.kroneckerMap`), equals r′_𝔄(b, a, m)·r′_𝔅(b′, a′, m′);
- (agree) r″ with the labels (pr_𝔄 x, pr_𝔅 x′) and (pc_𝔄 x, pc_𝔅 x′) equals r with the labels x + x′, the same heights and the same matrix, whenever Q_I(x) and Q_I′(x′);
- (dominations) (u_𝔄(x, b), u′) is dominated by (c₀_𝔄, u′) for every u′ ∈ C_𝔅, and (u, u_𝔅(x, b)) by (u, c₀_𝔅) for every u ∈ C_𝔄; likewise for the row labels τ; each for x satisfying Q with positive norm on its side.

Locator: AAC26, GM/AevalIff.lean (the product enlargement as a structure), GM/AevalIff2.lean (its label lemmas).

*Needs:* 6.1; Mathlib `Matrix.kroneckerMap`.

**Checks.**

- *I′ = ∅.* 𝔅 is then an enlargement over ∅, the only filtration on ∅ being zero (6.1, Checks), and (agree) reads r″((pr_𝔄 x, pr_𝔅 zero), …) = r(x + zero, …) = r(x, …): the enlargement 𝔄 over I is recovered.
- *(mul) at one entry.* For 1 × 1 matrices (1) and (1), the Kronecker product is (1), and (mul) multiplies the two pair values: at zero labels both are 1.

### 6.3 Existence of product enlargements

Prove: let F be a positively homogeneous flat over ℚ, r a limit functional of F with the exponential shift law (4.3), and I, I′ disjoint finite sets, I′ possibly empty. Then r has a product enlargement over (I, I′).

Locator: AAC26, PT/HFExistsFlat.lean, PT/Target.lean and PT/DualNumberFilterCondition.lean (the enlargement and its limit), PT/UltrafilterRec.lean, PT/ElimDistinctLeP.lean, PT/CardElim.lean and PT/AdjoinIdentity.lean (the tilted families and their counting), PT/FlatEvaluationAsymptotics.lean (the kill and mass bounds of tilted families), PT/CardLeN.lean (products of copies of families and their limits), CH/ExistsFlat.lean.

*Needs:* 4.1, 4.3, 4.4, 6.2; GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6 and 9.2–9.5.

Route:

1. *Labels.* The column and row labels are the paths and the step labels (x, b). The family of a step label is a tilted family built from the family of x at stage j: a product of copies of that family and of trivial families, indexed by (m, n, Ξ, j) ∈ ℕ⁴, with the copies counted by ⌊exp(Ξ²‖x‖²/2 − Ξ·b)/Ξ⌋ and the positions rescaled. Row families use F, and column families use the mirror flat F′ (base 3.3), transposed.
2. *Limits.* Rescaling sends leg norms to 0, and positive homogeneity (base 8.6(b)) bounds the pair values, so 4.1 gives the iterated hyperfilter limit r″, and with it r′_𝔄 and r′_𝔅.
3. *Conditions.* (agree) comes from 4.3 for the path labels; (source) and (target) from the kill bound (the value above the level b is at most e^(−y·b)) and the mass bound (the value at the base labels is at least tail(‖x‖, b)) of the tilted families; the layer cakes from the counting identity of tilted families; (mul) from products of families (base 8.4(a)); the dominations from local restrictions (base 8.1).

Route detail: the tilted families, their kill and mass bounds, the counting identity, (mul) for the product functional and the change of coordinates are the source's (the files named in the locator) and are outlined here. Positive homogeneity enters through the rescaling: in step 2, and in the source's proofs of the kill and mass bounds, the dominations and the layer cakes of step 3.

**Checks.**

- *The count in step 1.* For ‖x‖ = 1, b = 0 and Ξ = 4, ⌊exp(8)/4⌋ = 745 copies; the count grows with Ξ when ‖x‖ > 0, which is what lets the mass bound approach tail(‖x‖, b).

### 6.4 Independence of steps on disjoint coordinates

Prove: let (M, U, K) be a realisation of r with reading data (N, Θ) (5.1), and suppose that r has a product enlargement over every pair of disjoint finite sets. Then Θ satisfies (prod) (5.2): for disjoint finite I and I′, the steps (Θx)_a of nonnegative filtrations x on I and those of nonnegative filtrations on I′ form independent families (ContinuousRankLatticesAndFiltrations 13.3).

Locator: AAC26, GM/InfiniteExistsNotMemFinset.lean (the statement), GM/SubSumMatrixCases.lean and GM/SingleIdentityCondition.lean (the reduction to column spans and row-cut intersections), GM/AevalIff2.lean (the four label lemmas).

*Needs:* 5.1, 5.2, 6.1, 6.2; RealisationOfMatrixRankFunctionals §§4.2 and 8.3; ContinuousRankLatticesAndFiltrations §§9.2, 9.4 and 13.3.

Route: by the normal form of generated families (ContinuousRankLatticesAndFiltrations 9.4(a)), independence reduces to the multiplicativity of ranks of rectangle products of column spans and of row-cut intersections of steps. In a realisation of an enlargement (RealisationOfMatrixRankFunctionals 8.3), the step of x at level b is the subspace U′(u(x, b), c) + K′(r₀*, 0), by the shift law and (source). Four label lemmas, from (mul) and the dominations, give the multiplicativity of these ranks; (agree) transfers them to the realisation of r, through the realisation formula.

Route detail: the reduction through normal forms, the four label lemmas and the correspondence of normal forms are the source's (the files named in the locator) and are outlined here.

**Checks.**

- *Mass one is forced.* Independence of two families forces mass 0 or 1 (ContinuousRankLatticesAndFiltrations 13.3(a)); N has mass 1 (5.1).
- *One coordinate.* For steps S = (Θx)_a and T = (Θx′)_b with x on I and x′ on I′ disjoint, (prod) gives rank(S ∩ T) = tail(‖x‖, a)·tail(‖x′‖, b) (13.3(b) there); at a = b = 0 and positive norms this is 1/4, the quadrant rank of orthogonal directions in 1.3(b) (Checks there), which steps of two nonnegative filtrations of positive norm on a common chain never reach (5.2, Checks).

### Examples

Enlargements over the empty set; product enlargements with one empty side; tilted families of a one-step path.

### Dependencies

6.1 uses 1.1, RealisationOfMatrixRankFunctionals §§7.1 and 7.6, and EntropyProfilesAndGaussianModels §§4.1 and 5.4. 6.2 uses 6.1. 6.3 uses 4.1, 4.3, 4.4, 6.2 and GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6 and 9.2–9.5. 6.4 uses 5.1, 5.2, 6.1, 6.2, RealisationOfMatrixRankFunctionals §§4.2 and 8.3, and ContinuousRankLatticesAndFiltrations §§9.2, 9.4 and 13.3. The first Check of 6.1 uses EntropyProfilesAndGaussianModels §4.3, which the statements do not need.

## Layer 7: The exponential transform of column systems and the link

Column systems s = (v, x, β) of shape ρ × κ, with an integer matrix v, labels x_i and shifts β_i, Q-admissibility (labels satisfying Q and the unit-column condition) and the integrated column rank icr_Θ(s) are those of EntropyProfilesAndGaussianModels 8.1 and 9.1. For a tag functional r for (paths, paths), a column system s whose labels are nonnegative filtrations and a > 0, put

    r(s; a) = r(one row (zero, 0) per row of s; columns (x_i·a, a·β_i); v).

In 7.1–7.2, r is over a commutative ring R with the exponential shift law and (D), (M, U, K) is a realisation of r and (N, Θ) its reading data (5.1).

### 7.1 The layer-cake identity

Prove: suppose that r has a step-label enlargement over a finite set I (6.1). Let s be Q_I-admissible and put f(β) = rank Σ_i v_i·(Θx_i)_(β − β_i), the rank in N of the column filtration of EntropyProfilesAndGaussianModels 9.1. Then for every a > 0, β ↦ e^(aβ)·f(β) is integrable and r(s; a) = ∫ a·e^(aβ)·f(β) dβ.

Locator: AAC26, GM/Step.lean (the step of a path seen through an enlargement, and the identity).

*Needs:* 1.1, 5.1, 6.1; RealisationOfMatrixRankFunctionals §§1.3, 4.2 and 8.3; ContinuousRankLatticesAndFiltrations §10.2; EntropyProfilesAndGaussianModels §§8.1, 9.1 and 9.2; Mathlib `ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `ProbabilityTheory.mgf_gaussianReal`.

Route: realise the enlargement r′ (RealisationOfMatrixRankFunctionals 8.3). By (agree), r(s; a) is a value of r′ at the labels pc(x_i·a). The column layer cake writes the value at the labels shifted by c as (e^c − 1) times the value at height 0 plus card ρ, and (source) identifies the steps of the rays y ↦ pc(x_i·y) with the subspaces spanned by the step labels u(x_i, b); summing these identities over levels writes r(s; a) as ∫ a·e^(aβ)·f(β) dβ, with f the rank of the column span of the read steps (RealisationOfMatrixRankFunctionals 4.2). Integrability: f is decreasing, since the steps decrease in the level (1.1(b)) and column spans are monotone (RealisationOfMatrixRankFunctionals 1.3), hence measurable. f ≤ card ρ, the rank of N^ρ (ContinuousRankLatticesAndFiltrations 10.2), which gives integrability on (−∞, 0]. And f(β) ≤ Σ_i tail(‖x_i‖, β − β_i), since rank is modular, hence subadditive on sums, a column image v_i·U has rank at most that of U by rank–nullity (10.2 there), and the steps have the ranks of 5.1(b). Each e^(aβ)·tail(σ, β − β_i) is integrable on (0, ∞), because tail(σ, t) ≤ exp(−t²/(2σ²)) for t ≥ 0 and σ > 0 (the Chernoff bound, Mathlib `ProbabilityTheory.measure_ge_le_exp_mul_mgf` with `ProbabilityTheory.mgf_gaussianReal`) and tail(0, t) = 0 for t > 0. Route detail: the passage from the layer cakes to the integral over levels is the source's (GM/Step.lean) and is outlined here.

**Checks.**

- *An identity system.* For s = Id(zero, (β)) of one row, f(β′) = rank (const_0)_(β′ − β), which is 1 for β′ ≤ β and 0 after (5.1(b)), so ∫ a·e^(aβ′)·f(β′) dβ′ = e^(aβ). On the other side r(s; a) = r(((zero, 0)), ((zero, a·β)), (1)) = e^(aβ), by the shift law and the value 1 at the zero labels (5.1).
- *Rows without a step.* For a system with ρ empty, f = 0 and r(s; a) = 0 by the empty-index law of RealisationOfMatrixRankFunctionals 7.1.

### 7.2 Integrated column ranks as limits

Prove: under the hypotheses of 7.1, for s with a nonempty row set ρ, card ρ·L·(log r(s; 1/L) − log card ρ) → icr_Θ(s) as L → ∞ through the positive integers.

Locator: AAC26, GM/TendstoGtCard.lean.

*Needs:* 2.1, 7.1; EntropyProfilesAndGaussianModels §§9.1 and 9.2; ContinuousRankLatticesAndFiltrations §§3.1 and 10.2.

Route: f is decreasing, hence measurable, with 0 ≤ f ≤ card ρ = rank W^ρ (ContinuousRankLatticesAndFiltrations 10.2). The column filtration is an L² filtration of Sub(ρ) of total rank card ρ (EntropyProfilesAndGaussianModels 9.2), so card ρ − f is integrable on (−∞, 0), by condition (6) of ContinuousRankLatticesAndFiltrations 3.1 on (−∞, −1) and boundedness on [−1, 0]. 7.1 gives the transform V(a) = r(s; a). 2.1 with m = card ρ gives the limit ∫ (f(β) − card ρ·[β < 0]) dβ, which is icr_Θ(s) (EntropyProfilesAndGaussianModels 9.1).

**Checks.**

- *An identity system.* For s = Id(zero, (β)), icr_Θ(s) = m(const_0) + β = β (EntropyProfilesAndGaussianModels 9.3), and card ρ·L·(log e^(β/L) − log 1) = β for every L.
- *A two-column test of one path.* For s = T(x, x, 0) = ((1 1), (x, x), (0, 0)) with x nonnegative, f(β) = rank (Θx)_β = tail(‖x‖, β), and the limit is ∫ (tail(‖x‖, β) − [β < 0]) dβ = E(‖x‖Z) = 0, which is ϑ + G(0, ϑ) = 0 at ϑ = 0 in the pair formula of EntropyProfilesAndGaussianModels 10.3.

### 7.3 The finite-stage link

Define, for a finite set I, a finite set E of positive reals, j ∈ ℕ and L > 0:

- the placement y_(j,L) of the legs o, o′ and e ∈ E at 0, (0, L) and (e·w_j, 0);
- for a column system s with rows ρ, columns κ and matrix v, the alphabet (κ ⊔ ρ) × Λ_j at every leg, where Λ_j is the set of sequences of length 2^j of subsets of {0, 1}^I;
- the tensor T_(s,j), the sum over rows k, columns i and uniform dyadic samples ω of I at stage j (base 9.1) of v_ki times the indicator of the letters o ↦ (i, [ω]_⊥), o′ ↦ (k, [ω]_⊥) and e ↦ (i, [ω]_(x_i(e))), where [ω]_⊥ is the sequence of the singletons {ω_n} and x_i(e) is the value of the path x_i at time e;
- the weights wt_(s,j), equal to β_i − c_j(x_i) (base 9.2) at the letters (i, ·) of the leg o and to 0 elsewhere.

Prove: let F be a positively homogeneous flat over ℚ, r a limit functional of F (4.3), and s a column system with the unit-column condition, ρ nonempty, and labels that are nonnegative filtrations on I jumping only at E (base 9.2). Then r(s; 1/L) > 0 and, with Ψ the weighted type-class value for the leg valuation of F at y_(j,L) (base 7.1, 7.2), Ψ(T_(s,j), wt_(s,j)) − L·log(number of uniform dyadic samples of I at stage j) → L·log r(s; 1/L) along the hyperfilter in j.

Locator: AAC26, FE/Local.lean (the placement, the tensor, the weights), FE/TagMove.lean (the limit), FE/FlatEvaluationComparison.lean (the comparison of the encoded tensor with a contraction).

*Needs:* 4.3; GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2; EntropyProfilesAndGaussianModels §8.1; Mathlib `Filter.hyperfilter`.

Route: the encoded tensor T_(s,j) at y_(j,L), with its weights, is equivalent, up to a constant L·log(number of samples), to the contraction at height L of the families at stage j of the labels x_i, as columns with constants raised by the shifts, against rows of zero, with matrix v: the leg o′ carries the row index with the sample, the leg o the column index with the sample and the cost, and the legs e the classes [ω]_(x_i(e)). Positive homogeneity (base 8.6(b)) rescales the positions by 1/L, turning the contraction at height L with exponential value e_L into the contraction at height 1 of the labels x_i·(1/L) with e_1, whose limit along the hyperfilter is r(s; 1/L) by 4.3. Positivity of r(s; 1/L) comes from the unit columns. Route detail: the equivalence of the encoded tensor with the contraction is the source's (FE/FlatEvaluationComparison.lean, FE/TagMove.lean) and is outlined here.

**Checks.**

- *One row, the zero label.* For s = Id(zero, (β)) and I = ∅, there is one sample at every stage, the legs e are absent, and the tensor is the single entry at o ↦ (1, ·), o′ ↦ (1, ·), of weight β; at points at distance L its value is β, and L·log r(s; 1/L) = L·(β/L) = β.
- *The sample count.* For I = {0} and j = 1 there are 2 samples, so the correction is L·log 2.

### Examples

Identity systems on the zero label; two-column tests of one path; the encoding at I = ∅.

### Dependencies

7.1 uses 1.1, 5.1, 6.1, RealisationOfMatrixRankFunctionals §§1.3, 4.2 and 8.3, ContinuousRankLatticesAndFiltrations §10.2, EntropyProfilesAndGaussianModels §§8.1, 9.1 and 9.2, and Mathlib's Chernoff bound and Gaussian moment generating function. 7.2 uses 2.1, 7.1, EntropyProfilesAndGaussianModels §§9.1–9.2 and ContinuousRankLatticesAndFiltrations §§3.1 and 10.2. 7.3 uses 4.3, GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6, 9.1 and 9.2, and EntropyProfilesAndGaussianModels §8.1. Some Checks use RealisationOfMatrixRankFunctionals §7.1 and EntropyProfilesAndGaussianModels §§9.3 and 10.3, which the statements do not need.

## Layer 8: Realisations of flats

Throughout, F is a flat over ℚ.

### 8.1 Realisations of a flat

Define: a realisation of F is a pair (M, Θ) of a mass-one system M over ℚ and a map Θ from paths to L² filtrations of M such that:

- the model clauses (move), (normal), (add) and (prod) of 5.2 hold for Θ;
- (link) for every column system s over finite ρ and κ, finite set I and finite set E of positive reals such that s is admissible for "nonnegative filtration on I jumping only at E", card ρ·(Ψ(T_(s,j), wt_(s,j)) − L·(log card ρ + log(number of samples of I at stage j))) → icr_Θ(s) along the filter on (L, j) ∈ ℕ² of "for all large L, for hyperfilter-many j" (Mathlib `Filter.curry` of `Filter.atTop` and `Filter.hyperfilter`), with the notation of 7.3 and Ψ for the leg valuation of F at y_(j,L). The left side is 0 when ρ is empty.

Locator: AAC26, FE/Local.lean (the realisation as a structure).

*Needs:* 5.2, 7.3; GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1 and 9.2; EntropyProfilesAndGaussianModels §§8.1 and 9.1; Mathlib `Filter.curry`, `Filter.hyperfilter`.

**Checks.**

- *Empty rows.* For ρ empty both sides of (link) vanish: icr_Θ(s) = 0 (EntropyProfilesAndGaussianModels 9.1, Checks).
- *The filter.* The filter of (link) asks a property for all L ≥ L₀ and, for each such L, on a member of the hyperfilter in j; it is finer than the product of the two filters (Mathlib `Filter.curry_le_prod`), so a limit along the product filter would be a stronger statement.

### 8.2 The realisation theorem

Prove: every positively homogeneous flat over ℚ has a realisation.

Locator: AAC26, FE/MoveHcolsMatrix.lean.

*Needs:* 4.3, 4.4, 5.1, 5.2, 6.2, 6.3, 6.4, 7.2, 7.3, 8.1; RealisationOfMatrixRankFunctionals §8.3; Mathlib `Filter.eventually_curry_iff`.

Route:

1. *The functional.* 4.3 gives a limit functional r of F with the shift law, and 4.4 gives (D).
2. *The system.* RealisationOfMatrixRankFunctionals 8.3 realises r over ℚ. 5.1 gives the reading data (N, Θ), of mass 1, and 5.2 gives (move), (normal) and (add).
3. *(prod).* 6.3 gives product enlargements over all disjoint finite pairs, and 6.4 gives (prod).
4. *(link).* For a column system s as in (link) with ρ nonempty, the product enlargement over (I, ∅) contains a step-label enlargement over I (6.2). 7.3 gives, for every L, the limit card ρ·L·(log r(s; 1/L) − log card ρ) of the left side of (link) along the hyperfilter in j, and 7.2 gives the limit icr_Θ(s) of these as L → ∞. For ε > 0 choose L₀ with the second within ε/2 for L ≥ L₀, and for each such L a member of the hyperfilter on which the first is within ε/2; this is the curried filter (`Filter.eventually_curry_iff`).

Positive homogeneity is used only in 6.3 and 7.3.

**Checks.**

- *Mass one.* The mass of the realisation is rel(U(zero, 0) + B, B) = r(((zero, 0)), ((zero, 0)), (1)) = 1 (4.3, Checks; 5.1).
- *Gaussian steps.* In a realisation, the steps of Θ(F(π_({0}))) have the ranks of 5.1, Checks: 1/2 at level 0.

### Examples

The realisation of the flat of an arithmetic geometric price (base 3.5); its steps at the one-step path.

### Dependencies

8.1 uses 5.2, 7.3, GaussianModelsFromPlanarPrices §§7.1–7.2 and 9.1–9.2, and EntropyProfilesAndGaussianModels §§8.1 and 9.1. 8.2 uses 4.3, 4.4, 5.1, 5.2, 6.2, 6.3, 6.4, 7.2, 7.3, 8.1 and RealisationOfMatrixRankFunctionals §8.3.

## Layer 9: ℓ-adically smoothed values

Throughout, val is a tensor valuation over ℚ on a set P (base 2.1), ℓ a prime, G > 0, V a finite set and y : V → P. Tensors are over ℚ on the legs V. For a nonzero tensor T, ν_ℓ(T) is the least ℓ-adic valuation (Mathlib `padicValRat`) of a nonzero value of T, and the ℓ-adic absolute value is Mathlib `padicNorm`.

### 9.1 Soft, regularised and smoothed values

Define, for a nonzero tensor T:

- the soft value soft_ℓ(T), the infimum over decompositions T = Σ_(j < J) t_j into nonzero tensors of the format of T, with integers m_j such that every value of t_j has ℓ-adic absolute value at most ℓ^(−m_j), of G·log Σ_j exp((val(t_j; y) − m_j)/G), the soft maximum of the numbers val(t_j; y) − m_j at scale 1/G (Tau Ceti `TauCeti.softMaximum`);
- the regularised value reg_ℓ(T) = inf over n ≥ 1 of soft_ℓ(T^⊗n)/n;
- equality products Z = ⊗_(i < k) Δ_(S_i)(n_i + 1), Kronecker products on V of equality tensors on subsets S_i ⊆ V with n_i + 1 letters (base 1.1); for k = 0, Z is the tensor 1 with one-letter alphabets;
- the smoothed value smoothed_ℓ(T), the infimum over equality products Z of reg_ℓ(T ⊗ Z) − val(Z; y). It is at most reg_ℓ(T) (take Z = 1). It is finite, and has the scalar, restriction and product laws of soft_ℓ and reg_ℓ, under the hypothesis of 9.2 (9.2(a), (c), (d)); without that hypothesis the infimum can be −∞ (Checks).

Prove, for nonzero T:

- (a) *Scalars.* soft_ℓ(c·T) = soft_ℓ(T) − v_ℓ(c) for rational c ≠ 0, with v_ℓ = `padicValRat` ℓ; the same holds for reg_ℓ.
- (b) *Bounds.* −ν_ℓ(T) ≤ soft_ℓ(T) ≤ val(T; y) − ν_ℓ(T), and the same bounds hold for reg_ℓ(T).
- (c) *Integer restrictions.* If S ≠ 0 is an integer restriction of T, then soft_ℓ(S) ≤ soft_ℓ(T) and reg_ℓ(S) ≤ reg_ℓ(T).
- (d) *Products.* soft_ℓ(S ⊗ T) ≤ soft_ℓ(S) + soft_ℓ(T) for nonzero S, and the same for reg_ℓ.

Locator: AAC26, PV/SInfIntegral.lean (the definitions over ℚ).

*Needs:* GaussianModelsFromPlanarPrices §§1.1, 2.1 and 2.3; Mathlib `padicNorm`, `padicValRat`, `padicValRat.mul`, `Nat.Prime`, `Subadditive.lim`, `Subadditive.tendsto_lim`; Tau Ceti `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum`.

Routes: (a) multiply every term of a decomposition by c, which shifts every m_j by v_ℓ(c) and keeps every value (base 2.1, API: val(c·t; y) = val(t; y)); for reg_ℓ use (c·T)^⊗n = c^n·T^⊗n. (b) The lower bound: at a value T(x) with v_ℓ(T(x)) = ν_ℓ(T), T(x) = Σ_j t_j(x) forces min_j m_j ≤ ν_ℓ(T), and G·log Σ_j exp((val(t_j; y) − m_j)/G) ≥ max_j (−m_j), since val ≥ 0. The upper bound is the decomposition with one term t_0 = T and m_0 = ν_ℓ(T). For reg_ℓ, ν_ℓ(T^⊗n) = n·ν_ℓ(T) and val(T^⊗n; y) = n·val(T; y) (base 2.3(a)). (c) The integer restriction of a decomposition of T is a decomposition of S after dropping zero terms: integer matrices do not lower ℓ-adic valuations, val does not increase under restrictions (base 2.1, (mono)), and dropping terms lowers the soft maximum. For reg_ℓ, S^⊗n is an integer restriction of T^⊗n. (d) The Kronecker products s_i ⊗ t_j of the terms of two decompositions decompose S ⊗ T with exponents m_i + m′_j, val is additive (base 2.1, (mul)), and the soft maximum of the sums is the sum of the soft maxima. For reg_ℓ, an infimum of sums is not the sum of the infima, and the law needs Fekete's lemma: (S ⊗ T)^⊗n is S^⊗n ⊗ T^⊗n up to a reordering of letters, an integer restriction both ways, so soft_ℓ((S ⊗ T)^⊗n) ≤ a_n + b_n with a_n = soft_ℓ(S^⊗n) and b_n = soft_ℓ(T^⊗n). Both sequences are subadditive by the law for soft_ℓ, and a_n ≥ −n·ν_ℓ(S), b_n ≥ −n·ν_ℓ(T) by (b), so a_n/n and b_n/n converge to their infima reg_ℓ(S) and reg_ℓ(T) (Mathlib `Subadditive.tendsto_lim` for `Subadditive.lim`), and reg_ℓ(S ⊗ T) ≤ lim (a_n + b_n)/n = reg_ℓ(S) + reg_ℓ(T).

**Checks.**

- *Scalars and the exponent convention.* On one leg with a one-letter alphabet, or with all labels equal, val vanishes, and for T = (n) with n ∈ ℤ ∖ {0} the bounds (b) coincide: soft_ℓ((n)) = reg_ℓ((n)) = −v_ℓ(n). So soft_ℓ((ℓ)) = −1, not −log ℓ.
- *A decomposition that does not help.* For T = (2) and ℓ = 2, the decomposition 2 = 1 + 1 with m = (0, 0) gives G·log 2 > −1 = soft_2((2)).
- *The smoothed value can be −∞.* Let V be two legs with δ(y) = 1, as for a flat at two points at distance 1 (base 4.3), G = 1/2, T the tensor 1 and Z_M = Δ_V(M). The M terms of Z_M with one nonzero entry 1 are restrictions of the tensor 1, of value 0; with m_j = 0 they give soft_ℓ(Z_M) ≤ (log M)/2, while val(Z_M; y) = log M (base 2.3(b)). So reg_ℓ(T ⊗ Z_M) − val(Z_M; y) ≤ −(log M)/2 for every M, and smoothed_ℓ(T) = −∞; the same holds for ℓ·T, so with a junk value 0 for both infima the scalar law at c = ℓ would read 0 = 0 − 1. The hypothesis of 9.2 fails here: for M ≥ 2, val(Z_M; y) = log M > (log M)/2 ≥ reg_ℓ(Z_M).

### 9.2 Finiteness, bounds and the shift law

Prove: assume val(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V. Then for all nonzero tensors S and T:

- (a) soft_ℓ(T), reg_ℓ(T) and smoothed_ℓ(T) are finite, and smoothed_ℓ(T) ≥ −ν_ℓ(T);
- (b) smoothed_ℓ(T) ≤ val(T; y) if T is integral;
- (c) smoothed_ℓ(c·T) = smoothed_ℓ(T) − v_ℓ(c) for rational c ≠ 0; in particular smoothed_ℓ(ℓ·T) = smoothed_ℓ(T) − 1;
- (d) smoothed_ℓ(S) ≤ smoothed_ℓ(T) if S is an integer restriction of T, and smoothed_ℓ(S ⊗ T) ≤ smoothed_ℓ(S) + smoothed_ℓ(T).

Locator: AAC26, PV/SInfIntegral.lean (the hypothesis on equality products), PV/VleftIdentityLeRfl2.lean (finiteness, the bounds, the shift law at c = ℓ, and the restriction and product laws under the hypothesis). The scalar law (c) for every rational c ≠ 0 is this roadmap's, by the route below.

*Needs:* 9.1; GaussianModelsFromPlanarPrices §§1.1 and 2.1.

Route: (a) soft_ℓ and reg_ℓ are finite by 9.1(b). smoothed_ℓ(T) ≤ reg_ℓ(T) by Z = 1, of value 0 (base 2.1, API). For the lower bound, let x be an index with v_ℓ(T(x)) = ν_ℓ(T); T(x)·Z is an integer restriction of T ⊗ Z (covectors at the letters x_v), so reg_ℓ(T ⊗ Z) ≥ reg_ℓ(T(x)·Z) = reg_ℓ(Z) − ν_ℓ(T) by 9.1(c), (a), and reg_ℓ(Z) − val(Z; y) ≥ 0 by hypothesis. (b) smoothed_ℓ(T) ≤ reg_ℓ(T) ≤ val(T; y) − ν_ℓ(T) ≤ val(T; y), since ν_ℓ(T) ≥ 0 for integral T. (c) (c·T) ⊗ Z = c·(T ⊗ Z), so by 9.1(a) for reg_ℓ every term of the infimum shifts by −v_ℓ(c), and v_ℓ(ℓ) = 1. (d) S ⊗ Z is an integer restriction of T ⊗ Z, so 9.1(c) for reg_ℓ compares the terms at each Z. For products, Z ⊗ Z′ is an equality product with val(Z ⊗ Z′; y) = val(Z; y) + val(Z′; y) (base 2.1, (mul)), and (S ⊗ T) ⊗ (Z ⊗ Z′) is (S ⊗ Z) ⊗ (T ⊗ Z′) up to a reordering of letters, so 9.1(c), (d) for reg_ℓ give reg_ℓ((S ⊗ T) ⊗ (Z ⊗ Z′)) − val(Z ⊗ Z′; y) ≤ (reg_ℓ(S ⊗ Z) − val(Z; y)) + (reg_ℓ(T ⊗ Z′) − val(Z′; y)); take the infimum over Z and Z′, all values being finite by (a).

**Checks.**

- *Scalars.* For T = (n) on one leg with a one-letter alphabet, the equality products are the all-ones vectors, of value 0 at one leg, and reg_ℓ of them is 0 by 9.1(b); so the hypothesis holds and smoothed_ℓ((n)) = −v_ℓ(n). For n = 12 and ℓ = 2 this is −2, and (c) gives smoothed_2((24)) = −3.
- *(b) needs integrality.* For T = (1/ℓ), smoothed_ℓ(T) = 1 > 0 = val(T; y).

### 9.3 Smoothed values as a leg valuation

Prove: assume val(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V. Then δ(y) ≤ G, and T ↦ smoothed_ℓ(T), on the nonzero tensors on V, is a leg valuation on V (base 7.1) with w = G and w_S = δ(y|_S) for S ⊆ V.

Locator: AAC26, PV/VleftIdentityLeRfl.lean and PV/VleftIdentityLeRfl2.lean (the leg-valuation laws).

*Needs:* 9.1, 9.2; GaussianModelsFromPlanarPrices §§2.1, 2.3 and 7.1; Mathlib `Subadditive.lim`.

Route: δ(y) ≤ G. For V empty, δ(y) = 0 (base 2.3(b)). Otherwise Z = Δ_V(2) is an equality product with val(Z; y) = δ(y)·log 2 (base 2.1), and Z is the sum of its two tensors with a single entry 1, each a restriction of the tensor 1 and so of value 0 (base 2.1, (mono) and API); with exponents 0 they give reg_ℓ(Z) ≤ soft_ℓ(Z) ≤ G·log 2, so the hypothesis at Z gives δ(y)·log 2 ≤ G·log 2. Then w_S = δ(y|_S) ∈ [0, G], since δ is nonnegative and monotone (base 2.3(c)). (mono) and (sub) are 9.2(d). (pow): reg_ℓ(T^⊗n) = n·reg_ℓ(T), since n ↦ soft_ℓ(T^⊗n) is subadditive by 9.1(d) and reg_ℓ is its limit rate (`Subadditive.lim`); smoothed_ℓ inherits it. (sum): concatenating decompositions of the T_i decomposes Σ_i T_i, and the soft maximum at temperature G gives the constant G·log card ι. (eq): an equality tensor Δ_S(M) is absorbed into the equality products of the infimum, which makes w_S = δ(y|_S) through the label law of val (base 2.3(b)). (deg): polynomial degenerations with integer coefficients pass to decompositions, as in base 2.3(g). Route detail: (mono), (sub) and the bound on w_S are complete; (pow) for smoothed_ℓ, (sum), (eq) and (deg) are the source's (PV/VleftIdentityLeRfl.lean, PV/VleftIdentityLeRfl2.lean) and are outlined here.

**Checks.**

- *Where δ(y) ≤ G enters.* It is what makes w_S ≤ w, and the hypothesis on equality products implies it, at Z = Δ_V(2): at two points at distance 1 for a flat, δ(y) = W(y) = 1, so the hypothesis forces G ≥ 1, and it fails at G = 1/2, as in the third Check of 9.1.
- *(eq) at one point.* With all labels equal, δ = 0, and smoothed_ℓ(T ⊗ Δ_S(M)) = smoothed_ℓ(T): for T = (n) on one leg and Δ the all-ones vector of length M, both sides are −v_ℓ(n).

### Examples

Scalars and their ℓ-adic exponents; integral tensors at one point.

### Dependencies

9.1 uses GaussianModelsFromPlanarPrices §§1.1, 2.1 and 2.3, Mathlib's ℓ-adic valuations and Fekete's lemma, and Tau Ceti's soft maximum; its last Check uses GaussianModelsFromPlanarPrices §4.3, which the statements do not need. 9.2 uses 9.1 and GaussianModelsFromPlanarPrices §§1.1 and 2.1. 9.3 uses 9.1, 9.2 and GaussianModelsFromPlanarPrices §§2.1, 2.3 and 7.1.

## Layer 10: The product-formula inequality

Throughout, flats are flats over ℚ, integral tensors have entries in ℤ, and smoothed values are those of Layer 9 for the flat in question, at the parameter G.

### 10.1 Copies and spreading

Define: for a tensor T on legs V, a finite nonempty set B and k : B → ℝ², the copy of T over B is the tensor on the legs V × B in which the leg (v, b) has the alphabet X_v, with value T(x) when every copy (v, b) of each leg v carries x_v, and 0 otherwise. A flat G′ spreads (T; y) at rate c if G′(T; y) + c·W(k) ≤ G′(copy of T over B; (v, b) ↦ y_v + k_b) for every such B and k. Spr(T, y, f₀, c) says that every flat G′ with G′(T; y) ≥ f₀ spreads (T; y) at rate c.

Prove: every flat spreads every labelled tensor at rate 0, and spreading at rate c implies spreading at every rate c′ ≤ c.

Locator: AAC26, CH/EquivPermRangeChainData.lean (the copy over a set of shifts and the spreading condition). The two facts proved here, spreading at rate 0 and the monotonicity in the rate, are this roadmap's, by the route below.

*Needs:* GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2 and 4.3.

Route: T is a restriction of its copy, by summing the letters of the copies (v, b) with b ≠ b₀ against the all-ones covector at each leg and placing the remaining copies at y_v + k_(b₀); a translation of all positions does not change values of flats (base 4.2). So G′(T; y) ≤ G′(copy; y + k), the case c = 0. W(k) ≥ 0 gives the monotonicity in c.

**Checks.**

- *A one-leg tensor.* For the one-leg tensor with q letters, all of value 1, the copy over B is the equality tensor with q letters on the legs of B at the points y_v + k_b, of value W(k)·log q (base 4.3), and the tensor itself has value 0. So every flat spreads it at rate log q and at no larger rate when W(k) > 0. This is the rate log card A − j of 10.3 with A all q letters and j = 0.
- *One-point B.* W(k) = 0 and the copy is T, so the condition holds at every rate.

### 10.2 Equality products below the regularised value

Prove: let (𝒦, F) be a Liouville flat certificate (base 6.2), V nonempty, y : V → ℝ², ℓ a prime and G > 0 with W(y) ≤ G. Then F(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V. Consequently 9.2 and 9.3 apply to F at y with parameter G, the shared bit of F being W (base 4.3).

Locator: AAC26, PV/VleftIdentityLeRfl.lean, PV/PosNode.lean.

*Needs:* 9.1, 9.2, 9.3, 10.1; GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b).

Route: suppose reg_ℓ(Z) < F(Z; y). A decomposition of a power Z^⊗n with small soft value splits into the terms divisible by a high power of ℓ and the rest; the rest is an integral approximation of Z^⊗n at the prime ℓ, congruent modulo that power, whose value under F is bounded through the ordinary-sum law (base 2.3(f)), the values of the equality tensors being those of base 8.4(b). These give S-adic approximations (base 6.1) with S = {ℓ}, and near-minimality (base 6.3(b)), the compactness of base 6.3(a) and the Liouville clause (v) of base 6.2 contradict them. Route detail: the construction of the approximations and the contradiction are the source's (PV/VleftIdentityLeRfl.lean, PV/PosNode.lean) and are outlined here. They are the case T = 1 (the tensor with one-letter alphabets), A its one letter, h = j = 0 and S = {ℓ} of the key lemma of step 3 of 10.3, which, for given equality products, uses neither 10.2 nor the finiteness of smoothed values: the spreading it asks is that at rate 0 (10.1), and 1 ⊗ Z and Z are integer restrictions of each other. 10.3 then follows from that lemma and 10.2.

**Checks.**

- *One point.* If y is constant, F(Z; y) = 0 (base 2.1, (const)) and reg_ℓ(Z) ≥ −ν_ℓ(Z) = 0 by 9.1(b), since Z has entries 0 and 1 with some 1.
- *The label at two points.* For Z = Δ_V(2) at two points at distance 1, F(Z; y) = log 2 (base 4.3), and 10.2 says that no decomposition of the powers of Z, however divisible by ℓ, brings the regularised value below log 2; the one-term decomposition attains log 2.

### 10.3 The product-formula inequality

Prove: let (𝒦, F) be a Liouville flat certificate, T a nonzero integral tensor on legs V with labels y, t ∈ V a leg, and A a set of letters of t containing every letter that t carries at a nonzero value of T. Let ε₀ > 0, j ≥ 0, h ∈ ℝ and G > 0 with W(y) ≤ G. Assume:

- Spr(T, y, F(T; y) − ε₀, log card A − j);
- Σ over x with x_t = a of abs(T(x)) ≤ e^h for every letter a of t.

Then for every finite set S of primes, Σ_(ℓ ∈ S) log ℓ·(F(T; y) − smoothed_ℓ(T)) ≤ h + j.

Locator: AAC26, PV/VleftIdentityLeRfl.lean, PV/LogBound.lean, PV/OrdPsum.lean, PV/LogCard.lean and PV/DetGtFromBlocks.lean (the steps of the argument), CH/EquivPermRangeChainData.lean (spreading and the equivalent causal tensor).

*Needs:* 9.2, 10.1, 10.2; GaussianModelsFromPlanarPrices §§2.1, 2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4(b).

Route:

1. *Near-optimal equality products.* By 10.2 the smoothed values are finite (9.2). For each ℓ ∈ S choose an equality product Z_ℓ near the infimum defining smoothed_ℓ(T).
2. *A causal tensor.* Pass to an equivalent tensor of causal ℓ¹ height h that spreads at the given rate.
3. *The key lemma.* For any equality products Z_ℓ (ℓ ∈ S), merged into one, bound Σ_(ℓ ∈ S) log ℓ·(F(T ⊗ Z_ℓ; y) − reg_ℓ(T ⊗ Z_ℓ)) by h + j, by contradiction: near-minimality (base 6.3(b)), tile tensors, the compactness of base 6.3(a) and the Liouville clause (v) of base 6.2, with S-adic approximations (base 6.1) built from the decompositions near the regularised values, their values bounded through the ordinary-sum law (base 2.3(f)). This bound uses neither 10.2 nor the finiteness of smoothed values. At the Z_ℓ of step 1, F(T ⊗ Z_ℓ; y) − reg_ℓ(T ⊗ Z_ℓ) is within any given ε > 0 of F(T; y) − smoothed_ℓ(T), by (mul) of base 2.1, which gives the conclusion.

Route detail: the tile construction, the existence of the near-optimal equality products and approximations, the equivalence with a causal tensor and the merging of the Z_ℓ are the source's (the files named in the locator) and are outlined here.

**Checks.**

- *The product formula.* For T = (n) on one leg t with one letter a and n ∈ ℤ ∖ {0}, at any point: F(T; y) = 0, smoothed_ℓ(T) = −v_ℓ(n) (9.2, Checks), Spr holds at the rate log 1 − j = −j for j ≥ 0 (the copies have one-letter alphabets and value 0), and the least admissible h is log abs(n). The conclusion reads Σ_(ℓ ∈ S) v_ℓ(n)·log ℓ ≤ log abs(n) + j, which is the product formula for n when S contains the prime factors of n and j = 0, with equality. So h cannot be lowered: with h = log abs(n) − 1 the inequality fails at such S.
- *S empty.* The left side is 0 and the bound reads 0 ≤ h + j, which holds since e^h ≥ max over a of the ℓ¹ norms of the slices ≥ 1 for an integral nonzero T.

### Examples

Integers as one-letter tensors, where the inequality is the product formula; one-leg tensors spreading at rate log q.

### Dependencies

10.1 uses GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2 and 4.3. 10.2 uses 9.1, 9.2, 9.3, 10.1 and GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4. 10.3 uses 9.2, 10.1, 10.2 and GaussianModelsFromPlanarPrices §§2.1, 2.3(f), 3.1, 3.2, 4.3, 6.1–6.3 and 8.4. The first Check of 10.2 uses GaussianModelsFromPlanarPrices §2.1, which the statement of 10.2 does not need.

## Layer 11: Prime functionals and the binary Gaussian model

### 11.1 Prime functionals of a realisation of a certificate's flat

Prove: let (𝒦, F) be a Liouville flat certificate and (M, Θ) a realisation of F (8.1); F is positively homogeneous by the clauses (ii) and (iii) of base 6.2, so a realisation exists (8.2). Then there are column functionals Δ = (Δ_ℓ)_(ℓ ∈ ℕ) with PD(nonnegative filtrations, icr_Θ, Δ), the prime-defect axioms of EntropyProfilesAndGaussianModels 8.4.

Locator: AAC26, UL/ExistsPrimeFunctionalsOfFlatRealization.lean (the statement), UL/ExistsUltrafilterMatrix.lean, UL/FlatIdentity.lean, UL/Matrix.lean, UL/UltrafilterFlat.lean, UL/ExistsLogLogPos.lean, UL/Below.lean, UL/SValid.lean, UL/MonoHs.lean and PV/InlInrIdentity.lean (the steps).

*Needs:* 3.2, 7.3, 8.1, 9.2, 9.3, 10.2, 10.3; GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1 and 7.2; EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6 and 10.3; Mathlib `Ultrafilter`, `Nat.Prime`.

Route: fix a finite set I, a finite set E of positive reals and a finite set P of primes; the tests are the column systems admissible for "nonnegative filtration on I jumping only at E".

1. *Finite-test functionals.* For ℓ ∈ P and a test s, take the smoothed value at the parameter G = W(y_(j,L)) of F at the encoded tensor T_(s,j) at y_(j,L) (7.3), with its weights and normalised as in (link); 10.2 gives the hypotheses of 9.2–9.3, the leg-valuation laws give a weighted type-class value of the smoothed values (base 7.2), and a limit along an ultrafilter finer than the filter of (link) defines q_ℓ(s). Its laws, among them q_ℓ ≤ icr_Θ, come from 9.2(b) and (link).
2. *Star on tests.* 10.3, applied at the encoded tensors, and (link) give the star inequality of EntropyProfilesAndGaussianModels 8.4 for the q_ℓ on tests, with the row allocations of 8.2 there.
3. *Separation.* Apply 3.2 on the monoid of tests up to bijections, under the direct sum ⊕, with weights log ℓ (ℓ ∈ P), the q_ℓ and the submonoid B of the pairs ([s], r) with r + E(s.v, w) ≤ (Σ_(ℓ ∈ P) log ℓ)·icr_Θ(s) for every shift subgradient sh of icr_Θ at s and every row allocation w of (s.v, sh) (EntropyProfilesAndGaussianModels 8.2). B is closed under ⊕: icr_Θ is additive on tests (EntropyProfilesAndGaussianModels 9.6), so the blocks of a shift subgradient of icr_Θ at s ⊕ s′ are shift subgradients at s and at s′, a row allocation of s ⊕ s′ vanishes off the diagonal blocks, which are row allocations for s and for s′, and E adds over the blocks. (H1) on B is the star inequality of step 2 for the q_ℓ, and the lower bound of 3.2 on B is the star inequality for the Δ_ℓ. The graph of icr_Θ would not do: for P = {2} and the one-row identity system on zero with shift 1, icr_Θ = 1 (7.2, Checks) and (log 2)·q_2 ≤ log 2 < 1, so (H1) would fail there. The additive Δ_ℓ that 3.2 gives satisfy the column axioms, (prime) and (le) on tests.
4. *Ultralimit.* Take an ultralimit over (I, E, P).

Route detail: steps 1 and 2, in which the finite-test functionals are built and their laws proved, and the verification of the hypothesis (H2) of 3.2 in step 3 are the source's (the files named in the locator) and are outlined here; the finite-test functionals are internal to this route.

**Checks.**

- *The exponent convention matches (prime).* (prime) asks Δ_ℓ(s) to be unchanged when a column is multiplied by ℓ and its shift raised by 1, for an admissible s whose modified system is admissible too, such as the pair ((1 1), (zero, zero), (0, 0)) and ((ℓ 1), (zero, zero), (1, 0)) of the second Check of 11.2. On the part of the encoded tensor that belongs to the modified column, the summands of T_(s,j) at that column, multiplying the column by ℓ multiplies that part by ℓ, which lowers its smoothed value by exactly 1 (9.2(c)), and raising the shift by 1 raises its weights at the leg o by 1, which raises its weighted value by 1 (base 7.2(c)). With exponents counted as log ℓ the compensating raise would be log ℓ, and (prime) would fail.
- *The weight log ℓ.* The star inequality weighs J − Δ_ℓ by log ℓ, as 10.3 weighs the defects; for the integers of the first Check of 10.3 the weighted sum is log abs(n).

### 11.2 Binary models and the binary model of a certificate

Define: a binary model is a triple (M, Θ, Δ) of a mass-one system M over ℚ, a map Θ from paths (on the binary alphabet) to L² filtrations of M, and a family Δ = (Δ_ℓ)_(ℓ ∈ ℕ) of column functionals (EntropyProfilesAndGaussianModels 8.1) such that:

- the model clauses (move), (normal), (add) and (prod) of 5.2 hold for Θ;
- (prime defect) PD(nonnegative filtrations, icr_Θ, Δ), the prime-defect axioms of EntropyProfilesAndGaussianModels 8.4 for the integrated column rank icr_Θ of 9.1 there; they constrain Δ_ℓ at primes ℓ only.

Prove: for (𝒦, F), (M, Θ) and Δ as in 11.1, the triple (M, Θ, Δ) is a binary model. Consequently every Liouville flat certificate gives a binary model.

Lean: `IsBinaryModel`, the model clauses `SatisfiesModelClauses` with the prime-defect axioms `Alphabet.SatisfiesPrimeDefect` for `Alphabet.colRankMap`.

Locator: AAC26, GM/BinaryGaussianModel.lean (binary models as a structure); UL/ExistsPrimeFunctionalsOfFlatRealization.lean (the composite of the realisation and the prime functionals).

*Needs:* 5.2, 8.1, 8.2, 11.1; GaussianModelsFromPlanarPrices §6.2; EntropyProfilesAndGaussianModels §§8.1, 8.4 and 9.1.

Route: the first four clauses are those of the realisation (8.1), and (prime defect) is 11.1. For the consequence, F is positively homogeneous (base 6.2, (ii) and (iii)), 8.2 gives a realisation, and 11.1 the prime functionals.

**Checks.**

- *The axioms constrain Θ only on nonnegative filtrations*: Θ = const_0 on other paths (5.1) is admissible.
- *The prime functionals are not the integrated column rank.* The family Δ_ℓ = icr_Θ for every ℓ satisfies (le) of the prime-defect axioms with equality, but not (prime). Take the two-column test with zero labels, ((1 1), (zero, zero), (0, 0)), and the system obtained by multiplying its first column by a prime ℓ and raising its shift to 1. Over ℚ the column span of ℓ·U and U′ is U + U′, so the second system has column rank 1 at levels β ≤ 1 and 0 after, and icr_Θ = 1. The first has column rank 1 at levels β ≤ 0 and 0 after, and icr_Θ = 0. (prime) asks the two values to agree.

### 11.3 Existence of a binary model

Prove: a binary model exists.

Lean: `exists_isBinaryModel`.

Locator: AAC26, GGE/Diophantine/BinaryGaussianModel.lean, which reaches it through the source's own certificate; the route here goes through base 6.5.

*Needs:* 11.2; GaussianModelsFromPlanarPrices §6.5.

Route: base 6.5 gives a Liouville flat certificate, and 11.2 makes a binary model of it.

### Examples

The binary model of the certificate of an arithmetic geometric price (base 6.4, 6.5).

### Dependencies

11.1 uses 3.2, 7.3, 8.1, 9.2, 9.3, 10.2, 10.3, GaussianModelsFromPlanarPrices §§4.3, 6.2 and 7.1–7.2, and EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6 and 10.3. 11.2 uses 5.2, 8.1, 8.2, 11.1, GaussianModelsFromPlanarPrices §6.2 and EntropyProfilesAndGaussianModels §§8.1, 8.4 and 9.1. 11.3 uses 11.2 and GaussianModelsFromPlanarPrices §6.5.

## Downstream consumers

- *ArithmeticGaussianGeometriesPartII* takes the existence of a binary model (11.3), a binary seed model in its terms, as the hypothesis of its 6.2(c), which gives an arithmetic Gaussian geometry; the binary model comes from the binary model of a certificate (11.2) and its prime functionals (11.1).
- *RankDimensionComparisonAndPrimeVanishingPartIII*, a planned roadmap, takes the existence of a binary model (11.3) as one of its existence inputs.
- *FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry*, a planned roadmap, takes the existence of a binary model (11.3).

Results here complete statements of earlier roadmaps, which do not depend on this one. EntropyProfilesAndGaussianModelsPartII defines seed models on every countable alphabet, with binary models those on the binary alphabet (its 3.1), and passes from a binary model to seed models on every countable alphabet, represented Gaussian models, power-invariant models and Gaussian geometries over ℚ (its 4.3, 9.5, 11.4, 11.5), each step taking the previous model as hypothesis. Its binary models and those of 11.2 are given by the same data and the same clauses: a mass-one system over ℚ, the map from paths and the family of column functionals, with (move), (normal), (add), (prod) and (prime defect) for nonnegative filtrations. So 11.3 meets the first hypothesis of that chain, and the consumers above, which use both roadmaps, identify the two definitions clause by clause. RealisationOfMatrixRankFunctionals realises tag functionals and leaves the Euclidean tag functionals, Gaussian charts and the reading off of filtrations to this roadmap (Layers 1 and 5).

## Scope and ownership

This roadmap owns:

- Euclidean Gaussian functionals, steps of rays, Gaussian charts and the tail and two-step laws of their realisations (Layer 1);
- the logarithmic limit of exponential transforms of bounded functions (Layer 2);
- subadditive doubling functionals, their comparison relations and the sandwich theorem for additive functionals (Layer 3);
- ultralimits of contracted planar families, Euclidean Gaussian functionals from product families, limit functionals of flats and the properties (D) (Layer 4);
- the reading data of a realisation, the model clauses (move), (normal), (add) and (prod), and the first three for the step map (Layer 5);
- dominated labels, step-label and product enlargements, their existence for limit functionals of positively homogeneous flats, and independence of steps on disjoint coordinates (Layer 6);
- the layer-cake identity, integrated column ranks as limits and the finite-stage link (Layer 7);
- realisations of flats and the realisation theorem (Layer 8);
- soft, regularised and smoothed values and their laws (Layer 9);
- copies, spreading, equality products below the regularised value and the product-formula inequality (Layer 10);
- prime functionals of a realisation of a certificate's flat, binary models, the binary model of a certificate and the existence of a binary model (Layer 11).

The finite-test functionals of the source development are internal to the route of 11.1 and are stated by neither this roadmap nor GaussianModelsFromPlanarPrices.

Placed here, with a second statement elsewhere: the model clauses (5.2) and binary models (11.2) are, on the binary alphabet, the seed-model clauses and binary models of EntropyProfilesAndGaussianModelsPartII 3.1, which states them for every countable alphabet. This roadmap states them in full in its own words, and none of its statements depends on that roadmap, which plans its existence chain on the hypothesis of a binary model and leaves the construction of one to this roadmap. The components of the clauses (column spans, the Gaussian chain law, independent families, column functionals, the prime-defect axioms and integrated column ranks) are cited from RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations and are not restated.

Not in this roadmap:

- labelled tensors, tensor valuations, flats, certificates and their existence, leg valuations, planar tensor families, contractions, product families, uniform dyadic samples, the family of a path and the Gaussian pair limit: stated by GaussianModelsFromPlanarPrices (its Layers 1–9);
- two-sided functionals, tags, ultralimits, realisations, read maps, words and the rank formula: stated by RealisationOfMatrixRankFunctionals (its 2.3, 3.1, 4.1–4.2, 7.1–7.6, 8.1–8.3);
- submodule systems, measured and finite-mass systems, sub-quotients, L² filtrations, joint rank measures, convolution and independent families: stated by ContinuousRankLatticesAndFiltrations; the cone of L² filtrations and its box sum: stated by ContinuousRankLatticesAndFiltrationsPartII (its 4.2, 7.2);
- paths, renamings, profile pairings, the Gram formula, column systems, the prime-defect axioms, integrated column ranks and the Gaussian chain law: stated by EntropyProfilesAndGaussianModels; seed models on other alphabets and the passage from a binary model to Gaussian geometries: stated by EntropyProfilesAndGaussianModelsPartII (its 3.1, 4.3, 9.5, 11.4, 11.5);
- the integral structure of Gaussian geometries at primes and arithmetic Gaussian geometries, which ArithmeticGaussianGeometries and its Part II treat;
- the source's route to a certificate through dyadic four-cycle tensors, which the source composes with 11.2 in GGE/Diophantine/BinaryGaussianModel.lean; 11.3 composes 11.2 with GaussianModelsFromPlanarPrices 6.5 instead.

Nearby objects. The tag functionals here are the two-sided functionals of RealisationOfMatrixRankFunctionals on tags; a Euclidean Gaussian functional is the tag-functional counterpart of the Gaussian kernel exp(‖ξ − ζ‖²/2), and its realisations carry Gaussian rank measures (Layer 1). The sandwich theorem of 3.2 is a Hahn–Banach separation (Mathlib `exists_extension_of_le_sublinear`) on a Grothendieck group; neither Mathlib nor Tau Ceti has it for subadditive doubling functionals on commutative monoids. The ℓ-adic quantities of Layer 9 use Mathlib's `padicNorm` and `padicValRat`; leg valuations are not valuations of rings (Mathlib `Valuation`).

## Exact supplier contracts

### From Mathlib

- `Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`, in 4.1, 4.3 and 11.1; `Order/Filter/Ultrafilter/Basic.lean`: `Filter.hyperfilter` and `Nat.hyperfilter_le_atTop`, in 4.2–4.4, 7.3 and 8.1; `Order/Filter/Defs.lean`: `Filter.curry`, and `Order/Filter/Curry.lean`: `Filter.eventually_curry_iff`, `Filter.curry_le_prod`, in 8.1 and 8.2.
- `Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal` and `ProbabilityTheory.mgf_gaussianReal`, in the Conventions, 1.3 and 7.1; `Probability/Distributions/Gaussian/Multivariate.lean`: `ProbabilityTheory.multivariateGaussian`, through γ_(p,q,r); `Probability/Moments/ComplexMGF.lean`: `MeasureTheory.Measure.ext_of_complexMGF_eq` and `ProbabilityTheory.eqOn_complexMGF_of_mgf`, in 1.3; `Probability/Moments/Basic.lean`: `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (the Chernoff bound), in 7.1.
- `MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, in 2.1; `MeasureTheory.Integrable` and `Real.log`, in 2.1 and 7.2.
- `GroupTheory/MonoidLocalization/GrothendieckGroup.lean`: `Algebra.GrothendieckAddGroup`, and `Analysis/Convex/Cone/Extension.lean`: `exists_extension_of_le_sublinear` (Hahn–Banach), in 3.2; `AddCommMonoid` and `AddMonoidHom`, in Layer 3.
- `NumberTheory/Padics/PadicNorm.lean`: `padicNorm`; `NumberTheory/Padics/PadicVal/Basic.lean`: `padicValRat`, `padicValRat.mul`; `Data/Nat/Prime/Defs.lean`: `Nat.Prime`; in Layers 9–11.
- `Analysis/Subadditive.lean`: `Subadditive.lim` and `Subadditive.tendsto_lim` (Fekete's lemma), in 9.1 and 9.3.
- `LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.kroneckerMap`, in 6.2; `Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`, in 1.4; `Analysis/InnerProductSpace/Defs.lean`: `InnerProductSpace` and `inner`, in Layer 1.
- `Analysis/SpecialFunctions/Pow/Real.lean`: `Real.rpow`, in the log-convexity of 1.2; `Data/Matrix/Block.lean`: `Matrix.fromBlocks`, in the block laws of two-sided functionals and in the column axioms; `Order/CompleteLattice/Defs.lean` and `Order/Hom/Basic.lean`: `CompleteLattice` and `OrderIso`, for the lattice Sub(1); `Probability/UniformOn.lean`: `ProbabilityTheory.uniformOn`, through the entropies of EntropyProfilesAndGaussianModels 3.1; `Analysis/SpecialFunctions/Log/NegMulLog.lean`: `Real.negMulLog`, in the entropy of row allocations.

### From Tau Ceti

- `InformationTheory/LabelEntropy.lean`: `TauCeti.labelEntropy`, the entropy H_I of EntropyProfilesAndGaussianModels 3.1, through the profile pairings of the Gaussian chain law in the model clauses (5.2, 11.2).
- Through GaussianModelsFromPlanarPrices, `TauCeti.CoordTensor` carries the tensors.
- `Analysis/SpecialFunctions/Log/SoftMaximum.lean`: `TauCeti.softMaximum`, which at scale 1/G is the quantity G·log Σ_j exp(x_j/G) of the soft values (9.1), and `TauCeti.sup'_le_softMaximum`: at positive scale the soft maximum is at least the largest x_j (the lower bound of 9.1(b)).

### From TauCetiRoadmap.GaussianModelsFromPlanarPrices

- Conventions and 1.1: legs, alphabets, restrictions, Kronecker products, juxtapositions, equality tensors, integral tensors and integer restrictions; used throughout and in Layers 9–10.
- 2.1, 2.3: tensor valuations, their axioms, the shared bit and the laws in natural units; used in Layers 9–10.
- 3.1, 3.2, 3.3, 3.4: flats, positive homogeneity, compactness, the mirror flat and W in the plane; used in 4.1, 6.3, 10.1–10.3.
- 3.5, 6.4: flats from geometric prices and the certificate of an arithmetic geometric price; used in the sentence on existence after 1.2 and in the Examples of Layers 8 and 11.
- 4.2, 4.3: translation invariance of flats and the shared bit W of a flat; used in a Check of 9.1, in 10.1–10.3 and in 11.1.
- 6.1, 6.2, 6.3, 6.5: S-adic approximations, Liouville flat certificates with the clauses (i)–(v), near-minimality and the existence of a certificate; used in 10.2, 10.3, 11.1–11.3.
- 7.1, 7.2, 7.4: leg valuations, weighted type-class values Ψ_φ, placed weighted tensors, Φ_F and e_G; used in Layers 4, 7, 9 and 11.
- 8.1–8.6: local restriction, planar tensor families, contractions, products and labels, the sum, copying and block bounds, log-convexity and symmetries; used in Layer 4, 6.3 and 7.3, and the values of equality tensors (8.4(b)) in 10.2 and 10.3.
- 9.1–9.5: uniform dyadic samples and λ_j, the family of a path at stage j and its cost, product families and the product decomposition of samples, the exact value of pair contractions and the Gaussian pair limit; used in Layer 4, 6.3, 7.3 and 8.1.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 1.1: labellings and label-increasing matrices; used in the laws (col) and (row) in the route of 4.1.
- 1.3: column spans; used in the Conventions, in (move) of 5.2 and in 7.1.
- 2.3, 3.1: normal forms of subspace words and the rank formula; used in 5.2.
- 4.1, 4.2: read maps of an interval system and their laws; used in 5.1, 5.2, 6.4 and 7.1.
- 7.1, 7.2, 7.4, 7.6: two-sided functionals, their elementary laws and pull-backs, ultralimits, tags, the exponential shift law and transposition; used in Layers 1, 4 and 6.
- 8.2, 8.3: the realisation formula and its one-coordinate form, and realisation for arbitrary labels, with R = ℚ for flats; used in Layers 1, 5–8.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.3: completeness of continuous rank lattices; used in 1.1, 1.3 and 5.1.
- 3.1, 3.2, 4.1, 4.2: L² filtrations, their steps and the constants const_c, bivariate survival functions and joint rank measures; used in the Conventions, 1.3, 5.1, 5.2 and 7.2.
- 7.1: the sup-convolution y ∗ y′ and its measure; used in (add) of 5.2 and the Conventions.
- 7.2(a): convolution with constants; used in a Check of 5.2.
- 9.1, 9.2, 9.4: submodule systems, constructions in them and the normal form of generated families; used in the Conventions and 6.4.
- 10.1–10.3, 12.3: measured and finite-mass systems, rank, distinguished lattices as continuous rank lattices and sub-quotients; used in 1.1, 1.3, 5.1, 5.2, 7.1 and 7.2.
- 13.3: independent families; used in (prod) of 5.2 and in 6.4.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- 4.2(f): the criterion for a box sum; used in 5.2.
- 7.2: the cone of L² filtrations, with box sum the convolution and pairing the mixed moment; used in 5.2 and the Conventions.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 1.1–1.3, 2.1, 4.1–4.4: the binary alphabet, partitions and coordinate partitions, joins of coordinate partitions, renamings, paths, filtrations and their operations; used throughout, in 4.4 and 5.1.
- 3.1, 5.1: the entropy H_I of a partition and the entropy profile of a filtration, on which profile pairings rest; used through the Conventions.
- 5.3–5.6: profile pairings, the norm and the Gram formula; used in 4.4, 5.1, 6.1 and the Checks of 5.2.
- 7.1: closed classes, rectangle products and independent classes; used through the clause (prod) of 5.2 in the companion Lean file.
- 8.1–8.4, 9.1, 9.2, 9.6: column systems, row allocations, the column and prime-defect axioms, integrated column ranks, the column filtration and integrated column ranks as column functionals; used in Layers 7, 8 and 11.
- 9.3: identity and one-row systems; used in Checks of Layer 7.
- 10.1–10.3: the Gaussian chain law, Gaussian quadrant ranks and their consequences; used in 1.3, 5.2 and 11.1.

### From TauCetiRoadmap.GaussianTailsAndOrthantProbabilities

- 2.4: Sheppard's quadrant formula; used in a Check of 5.2 only.

## References

- [AAC26] L. Alpöge, A. V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written Lean development, unrefereed, Apache-2.0. The folders cited are listed in the Conventions.
