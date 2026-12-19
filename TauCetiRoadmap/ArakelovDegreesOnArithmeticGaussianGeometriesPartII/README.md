# Roadmap: Arakelov degrees on arithmetic Gaussian geometries, part II

**Summary.** Fix an arithmetic Gaussian geometry 𝔄, with its Gaussian geometry (M, F, ·) over ℚ of mass 1, its closed systems T_ℓ, realisations r_ℓ and places at every prime ℓ, and fix an Arakelov degree deg on 𝔄. This roadmap develops what the eight conditions defining an Arakelov degree imply. Its basic quantities are the degree defect of a rational matrix t on a step-generated subspace S, δ_ℚ(S, t) = deg S − deg(S ∩ ker t) − deg(tS) + gdef(t, S) up to a denominator correction, and the filtration height D(y) = −∫ deg(y_a) da of a filtration y of Sub(1) whose finitely many values are step-generated. A change of integral structure ν moves the unit lattice at finitely many primes to points n_ℓ of index 0 and changes deg and D by local heights and pairings at those points.

The headline theorems:

- *The Gaussian step estimate.* For every finitely supported filtration x, of norm ‖x‖, every mesh δ > 0, offset θ and truncation level A ≥ 0, the discretised and truncated Gaussian filtration T of F x has D(T) ≤ κ·‖x‖ + δ·log 2, with κ = ∫ h(P(Z ≥ u)) du ≈ 1.81, where Z is a standard Gaussian variable and h the binary entropy.
- *The box-sum inequality.* For filtrations y, z of Sub(1) with finitely many step-generated values, on the grid of mesh δ and radius R ≥ δ, and every C ≥ 24·log 24, D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ), where sci_ℓ ≥ 0 is the box defect at ℓ. Its lattice core holds for every function on a modular lattice that is supermodular up to a constant.
- *The invariance estimate.* On the mixed alphabet, and on every alphabet in which each size that occurs occurs infinitely often and 𝒢-invariant filtrations are constant, if the points n_ℓ of ν are fixed by the coordinate subgroups Fix(I_c(ℓ)) of B pairwise disjoint sets of coordinates and have total size at most a in each class, then −D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C·B^(3/2)·R·log(2 + R·B·a) for every filtration y of Sub(1) with finitely many step-generated values and integer steps within R, and every C ≥ 18·24·log 24 + 33.

Fix an ultrafilter on ℕ finer than the cofinite filter, and natural numbers u_J and lam_J with lam_J → ∞ and lam_J² ≤ c₀·log u_J along it. Sequences of such filtrations with integer steps within c·lam_J, rescaled by lam_J, have limits in a continuous rank lattice of total rank 1 that carries a place, and pairings, box sums, the action of renamings, row-tower quantities and box deficits pass to the limit.

How it sits in Tau Ceti: ArakelovDegreesOnArithmeticGaussianGeometries defines Arakelov degrees, image and join defects and proves existence; ArithmeticGaussianGeometriesPartII gives the geometries, their places, residue data and equivariance; LatticeSystemsWithRealScalingAndPlaces gives local heights and the pairing b at a place; ContinuousRankLatticesAndFiltrations and its Part II give L² filtrations, convolution, the cone of filtrations and ultraproducts.

## How to read the build

The layers below are in build order.

- Layer 1 proves lattice and metric lemmas that use no arithmetic: the grid lemma for approximately supermodular functions, grid filtrations and halving, near-maximisers of approximately midpoint-concave functions, projections onto compatible families of convex sets, and limits of bounded filtrations in an ultraproduct of continuous rank lattices.
- Layer 2 is the calculus of degree defects of matrices: denominators, the cocycle identity, upper bounds from the axioms, lower bounds from controlled left inverses, column joins, the join inequality, a linear form and row towers.
- Layer 3 defines filtration heights and changes of integral structure, with their one-prime forms.
- Layer 4 bounds the degree of a preimage and its rank jump under reduction.
- Layers 5, 6 and 7 prove the three estimates: the Gaussian step estimate, the box-sum inequality and the invariance estimate.
- Layer 8 constructs the asymptotic place.

## Conventions

- **The setting.** In Layers 2–8, 𝔄 is an arithmetic Gaussian geometry (ArithmeticGaussianGeometriesPartII §5.1) on a coordinate alphabet (EntropyProfilesAndGaussianModels §1.1), and deg is an Arakelov degree on 𝔄 (ArakelovDegreesOnArithmeticGaussianGeometries §2.1), fixed throughout. The notation is that of ArakelovDegreesOnArithmeticGaussianGeometries (Conventions):
  - (M, F, ·) is the Gaussian geometry of 𝔄, W the module of M, of mass 1, and Sub(ι) = Sub_M(ι);
  - at each prime ℓ: T_ℓ, o_ℓ, rel_ℓ, the saturated realisation r_ℓ, the space X_ℓ, the point map ev_ℓ and the pairing b^ℓ ((A3)–(A13)), and the local height h of LatticeSystemsWithRealScalingAndPlaces §13.1 in T_ℓ;
  - ldef_ℓ, jdef_ℓ, gdef and jdef are the image and join defects of ArakelovDegreesOnArithmeticGaussianGeometries §1.4;
  - max(g), cost(g) = Σ_k log(1 + n_k(g)), injectivity on integer vectors, step subspaces, the step family and step-generated subspaces are as in the Conventions there; the step family is closed under ∩, +, images and preimages under rational matrices and the action of 𝒢;
  - at each prime P, (N_P, red_P) are the residue data over F̄_P of (A15)–(A21), ranks of subspaces of N_P are taken in N_P, and t̄ is the image of an integer matrix t over F̄_P.
- **Matrices.** Rational κ × ι matrices act on W^ι, a ℚ-module; tS, t⁻¹C, ker t, [s | t], diag(t, t′), P_e, pr and flat are as in ArakelovDegreesOnArithmeticGaussianGeometries (Conventions), and [0 | 1] is the projection onto the second block. For q ≠ 0, (q·t)S = tS. For a rational matrix t, den(t) is the product of the denominators of its entries in lowest terms (Mathlib `Rat.den`), a positive integer with den(t)·t integral, and cost(t) = Σ_k log(1 + n_k(t)) counts nonzero entries as for integer matrices. Witness: t = (1/2 1/3) has den(t) = 6 and 6·t = (3 2).
- **λ.** λ(m) = m·log(2m) for m ∈ ℕ, with λ(0) = 0. It is increasing and nonnegative, and m·log 2 ≤ λ(m) and m·log(1 + m) ≤ λ(m). Witness: λ(1) = log 2, λ(2) = 2·log 4 = 4·log 2.
- **Heights of pairs and linear forms.** For p ∈ ℤ², ht p = log max(abs(p₁), abs(p₂)), and ht 0 = 0. For e ∈ ℕ, m_p is the (e + 1) × e integer matrix with entry −p₁ at (j, j), p₂ at (j + 1, j) and 0 elsewhere, indices from 0: it is multiplication by p₂X − p₁ on the polynomials of degree < e over W, in the monomial bases. Witness: ht(2, −3) = log 3, and for e = 1, m_p is the column (−p₁, p₂)ᵀ.
- **Filtrations.** Sub(1) is a continuous rank lattice of total rank 1 (ContinuousRankLatticesAndFiltrations §10.3). For L² filtrations y, z of a continuous rank lattice (ContinuousRankLatticesAndFiltrations §3.1):
  - y_a is the value at a, m(y) the first moment and M(y, z) the mixed moment (ContinuousRankLatticesAndFiltrations §4.3); ⟨y, z⟩ = M(y, z) and ‖y‖ = M(y, y)^(1/2) are the pairing and norm of the cone of filtrations, d is the L² distance, and y ⊞ z = y ∗ z is the convolution (ContinuousRankLatticesAndFiltrations §§5.1, 7.1; ContinuousRankLatticesAndFiltrationsPartII §7.2);
  - y° = shift_(−m(y))(y) is the centred filtration, with m(y°) = 0 at total rank 1 (ContinuousRankLatticesAndFiltrations §7.2(d)), and ‖y°‖² is the variance of the rank measure of y;
  - const_c, 1_S and shift_c are those of ContinuousRankLatticesAndFiltrations §3.2; ξ·y is the dilation, trunc_A(y) the truncation at A ≥ 0 and disc_(δ,θ)(y) the discretisation with mesh δ > 0 and offset θ, with value y_(θ + δ⌈(a − θ)/δ⌉) at a (ContinuousRankLatticesAndFiltrations §3.3);
  - g·y = (a ↦ g·y_a) is the action of g ∈ 𝒢 on the L² filtrations of Sub(1), by isometries that fix every const_c and commute with dilations, shifts and ∗: on the mixed alphabet this is EntropyProfilesAndGaussianModelsPartII §5.2, and on every coordinate alphabet ContinuousRankLatticesAndFiltrationsPartII §8.2(d) for the rank-preserving automorphisms by which 𝒢 acts, as ArithmeticGaussianGeometriesPartII (Conventions) reads it.

  Witnesses: disc_(1,0)(const_(1/2)) = const_0 and disc_(1,1/2)(const_(1/2)) = const_(1/2), so the offset matters; the truncation at 1 of const_5 is const_1. Lean: `firstMoment`, `centredNorm`, `filtrationTrunc` and `filtrationDisc` for m(y), ‖y°‖, trunc_A and disc_(δ,θ).
- **fsg filtrations.** An fsg (finitely step-generated) filtration is an L² filtration of Sub(1) with finitely many values, all step-generated (ArithmeticGaussianGeometriesPartII §5.1). Every fsg filtration is finite-step. const_c is fsg, and so is 1_S for step-generated S. Lean: `IsFinitelyStepGenerated`.
- **Grids.** For δ > 0 and R ≥ 0, an L² filtration y is *on the grid (δ, R)* if y_a = y_(δ⌈a/δ⌉) for every a, y_(−R) = ⊤ and y_a = ⊥ for every a > R; the statements below take δ ≤ R unless they say otherwise. For R ∈ ℕ, y has *integer steps within R* if y_a = y_⌈a⌉ for every a, y_(−R) = ⊤ and y_(R+1) = ⊥; since y decreases, this is being on the grid (1, R). Lean: `IsOnGrid`. Witnesses: 1_S is on the grid (1, 1); const_0 has integer steps within 0; const_(1/2) is on no grid (1, R), since its value at 1/2 is ⊤ and at ⌈1/2⌉ = 1 it is ⊥.
- **Gaussian law.** Z is a standard Gaussian variable, of law Mathlib `ProbabilityTheory.gaussianReal` with mean 0 and variance 1, h is the binary entropy (Mathlib `Real.binEntropy`) and κ = ∫_ℝ h(P(Z ≥ u)) du. Numerically κ ≈ 1.806. Lean: `gaussianStepConstant`.
- **Values.** Relative sizes, image, join and box defects lie in [0, ∞], with 0·∞ = 0. A sum over all primes of terms in [0, ∞] is the supremum of its finite partial sums (Mathlib `tsum_eq_iSup_sum`). A statement that reads such a quantity as a real number first shows that it is finite.
- **Names.** D(y) is the *filtration height* of y: it is a number attached to a filtration, not a height of a point. "Arakelov degree" is the notion of ArakelovDegreesOnArithmeticGaussianGeometries §2.1, not the degree of a hermitian vector bundle (ArakelovGeometryAndAbelianHeights §1.3).
- **Partial objects.** The data of Layer 8 (the lattice, the place, the limit map and the action) are given by an existence statement and depend on choices; no statement depends on these choices beyond what it asserts.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of the other roadmaps and earlier sections, except Layer 8, whose route is outlined and names the steps that carry the difficulty. Three cited statements have outlined routes in their own roadmap, and 3.2–3.4 and 6.4 use them: LatticeSystemsWithRealScalingAndPlaces §§13.3(a), 13.3(b) and 13.5.
- **Generality.**
  - Layer 1: every modular lattice, every continuous rank lattice, every metric space and every Hadamard space, as stated there;
  - 3.2 and 6.4(a): every saturated realisation of a system of mass 1 in a closed system over a commutative ring, one prime at a time;
  - Layers 2–6: every arithmetic Gaussian geometry on every coordinate alphabet, with every Arakelov degree;
  - Layer 7: alphabets in which every size that occurs occurs at infinitely many coordinates, and geometries in which every 𝒢-invariant L² filtration of Sub(1) is constant. The mixed alphabet has both properties (EntropyProfilesAndGaussianModels §1.1, ArithmeticGaussianGeometriesPartII §5.2(b));
  - Layer 8: every coordinate alphabet.
- **Sources.** AAC26 locates statements and routes. In its folder projects/11-abc-roth-subspace-class-groups/src/P/: MDD = Framework/ArakelovDegreeBounds/MapDegreeDefects, FH = Framework/ArakelovDegreeBounds/FiltrationHeights, BSF = Framework/ArakelovDegreeBounds/BoundedStepFiltrations, PP = Framework/GaussianModelRealization/PartitionPaths, CG = Framework/SubmoduleSystems/CAT0Geometry and LDP = LocalDegreesAtPrimes. The source works on the mixed alphabet and for the realisations of an arithmetic Gaussian geometry; it states several bounds with larger constants (4·card ι in the join inequality, 4·λ in the row-tower step, 96 in the box-sum inequality, the factor 5 in the invariance estimate), which are kept below as consequences. None of its machine-made identifiers is used, and the statements here are self-contained.
- **Formal statements.** The file Suggested.lean of this folder states the headline theorems: the grid lemma 1.1, the Gaussian step estimate 5.2(a), (b), the box-sum inequality 6.3 and the invariance estimate 7.4. It defines only what these need: fsg filtrations, grids, truncations, discretisations and κ (Conventions), filtration heights (3.1), changed filtration heights (3.3), box defects (6.1), rich alphabets and constant invariant filtrations (Layer 7) and coordinate subgroups (7.1). The asymptotic place 8.2 is not stated there, since no carrier for places exists at the pins. The other targets are steps of the routes or first consequences and are stated in this README only. The definitions of the supplier roadmaps that the statements use are restated there with the bodies they have in the suppliers' companion files. In the formal statements:
  - Sub(1) is carried by a complete lattice with an order isomorphism onto the distinguished one-coordinate subspaces, and the degree of a value S is the degree of S^1;
  - a change of integral structure is given by its support and its points at the primes of the support, square-integrable one-coordinate lattices of log index 0; the points off the support play no part;
  - the pairing b^ℓ_y(n) is `placePairing`, the squared Busemann limit of the ray t ↦ n(t·y°) of least closed upper bounds, `filtrationLattice`, as in LatticeSystemsWithRealScalingAndPlaces §§11.2, 12.2 and 12.3;
  - the norm ‖x‖ of a filtration x on a finite set I of coordinates is ⟨x, x⟩_I^(1/2);
  - the sum over the primes in 6.3 is the [0, ∞]-valued sum; 6.3 states that it is finite and then reads it as a real number;
  - in 7.4 the constant is any C ≥ 18·24·log 24 + 33, the value of 18·C₀ + 33 at the least C₀.

## Layer 1: Lattice and metric lemmas

This layer uses no arithmetic. Each section is stated in the generality of its own subject.

### 1.1 The grid lemma

Let L be a modular lattice with least element ⊥, P ⊆ L a sublattice containing ⊥, e a real number, and χ : L → ℝ with χ(⊥) = 0 that is *supermodular up to e* on P: χ(a) + χ(b) − e ≤ χ(a ⊔ b) + χ(a ⊓ b) for all a, b ∈ P. Taking a = b = ⊥ shows e ≥ 0. Let r ∈ ℕ and let Y, Z : ℤ → P be decreasing, with Y_(−r) = Z_(−r), Y_j ≤ Y_(−r) and Z_j ≤ Z_(−r) for every j, and Y_j = Z_j = ⊥ for j > r. Their *grid convolution* is (Y ⋆ Z)_i = ⨆_(−r≤j≤r) (Y_j ⊓ Z_(i−j)) for i ∈ ℤ. Prove: for every q ∈ ℕ with 2r ≤ 2^q,

    Σ_(−r<i≤r) (χ(Y_i) + χ(Z_i)) − 2^q·(q + 1)·e ≤ Σ_(−2r<i≤2r) χ((Y ⋆ Z)_i).

Route, a dyadic induction:

- *Reindexing.* Put S_j = Y_(j−r) and S′_j = Z_(j−r) for j ∈ ℕ. They are decreasing, S_0 = S′_0, S_j = S′_j = ⊥ for j > 2r, and (Y ⋆ Z)_(i−2r) = c_i := ⨆_(j≤i) (S_j ⊓ S′_(i−j)) for i ∈ ℕ. The claim becomes Σ_(j<2^q) (χ(S_(j+1)) + χ(S′_(j+1))) − 2^q·(q + 1)·e ≤ Σ_(i<2^(q+1)) χ(c_(i+1)), for chains vanishing beyond 2^q; the extra terms are χ(⊥) = 0.
- *q = 0.* Then c_1 = S_1 ⊔ S′_1, because S_1 ≤ S_0 = S′_0 and S′_1 ≤ S′_0 = S_0, and c_2 = S_1 ⊓ S′_1. The claim is the hypothesis for S_1 and S′_1.
- *Odd and even parts.* Put S^odd_j = S_(2j−1) for j ≥ 1, S^even_j = S_(2j), with S^odd_0 = S^even_0 = S_0, and likewise for S′. These are decreasing chains in P with equal first terms, vanishing beyond 2^(q−1) when S, S′ vanish beyond 2^q. Write c^odd and c^even for their convolutions. Then c^odd_(i+1) ⊔ c^even_i = c_(2i) and c^odd_(i+1) ⊓ c^even_i = c_(2i+1).
  - The staircase identity (ContinuousRankLatticesAndFiltrations §2.1, with u_k = S_(k−1) decreasing and w_k = S′_(n+1−k) increasing) writes each term both as a join of meets and as a meet of joins: c_n = ⨆_(0≤k≤n) (S_k ⊓ S′_(n−k)) = S_0 ⊓ S′_0 ⊓ ⨅_(1≤k≤n) (S_k ⊔ S′_(n+1−k)). This is where modularity enters.
  - The join identity follows from the first form: the meets with k + k′ = 2i and k even are the terms of c^even_i, those with k odd are the terms of c^odd_(i+1), and the two extra terms S_0 ⊓ S′_(2i+1) and S_(2i+1) ⊓ S′_0 of c^odd_(i+1) lie below S_0 ⊓ S′_(2i) and S_(2i) ⊓ S′_0, which are terms of c^even_i.
  - The meet identity follows from the second form: the joins S_k ⊔ S′_(k′) with k + k′ = 2i + 2 and 1 ≤ k ≤ 2i + 1 are, for k odd, those of c^odd_(i+1) and, for k even, those of c^even_i.
- *Induction step.* Apply the case q − 1 to the odd parts and to the even parts, and the hypothesis to the 2^q − 1 pairs (c^odd_(i+1), c^even_i), which lie in P because P is a sublattice containing every S_j and S′_j. The identities turn the right sides into the terms c_(2i) and c_(2i+1). The errors add up to 2·2^(q−1)·q·e + (2^q − 1)·e ≤ 2^q·(q + 1)·e.

*Needs:* ContinuousRankLatticesAndFiltrations §2.1; Mathlib `IsModularLattice`.

**Checks.**

- *r = 0.* All Y_i and Z_i with i > 0 are ⊥, both sums are empty, and the claim reads −2^q·(q + 1)·e ≤ 0.
- *A chain.* In L = [0, 1] with χ(a) = a, which is modular with e = 0, take r = 1, q = 1, Y_(−1) = Z_(−1) = 1, Y_0 = 0.5, Y_1 = 0.2, Z_0 = 0.4 and Z_1 = 0. The left side is 0.5 + 0.2 + 0.4 + 0 = 1.1. The grid convolution at i = −1, 0, 1, 2 is 0.5, 0.4, 0.2, 0, with sum 1.1. Equality holds, as for a modular function it must.
- *The error is needed.* In the subspaces of K² with val = dim/2, let χ(S) = −val(S)². For distinct lines ℓ₁, ℓ₂, χ(ℓ₁) + χ(ℓ₂) = −1/2 and χ(K²) + χ(0) = −1, so χ is supermodular up to e = 1/2 and no less. Take r = q = 1, Y = (K², ℓ₁, 0) and Z = (K², ℓ₂, 0) at j = −1, 0, 1. The left sum is −1/2; the grid convolution is K², 0, 0, 0 at i = −1, 0, 1, 2, with sum −1. So the inequality fails with no error, and holds with the error 2·2·(1/2) = 2.

(AAC26, MDD/InfLeOfRightLeInfLeOfLeftLe.lean.) For e = 0 this is an exact superadditivity on grids, which ContinuousRankLatticesAndFiltrations §8.2 proves for all finite-step filtrations by another route; the dyadic route here is what keeps the error to 2^q·(q + 1)·e. This section belongs with ContinuousRankLatticesAndFiltrations Layer 8; it is stated here in a section of its own. Lean: `sum_sub_le_sum_gridConvolution`.

### 1.2 Grid filtrations

Let L be a continuous rank lattice, 0 < δ ≤ R and r = ⌊R/δ⌋. Prove:

- (a) An L² filtration y on the grid (δ, R) is finite-step. It is constant on each cell ((j − 1)δ, jδ], with y_(jδ) = ⊤ for j ≤ −r and y_(jδ) = ⊥ for j > r, and it is on the grid (δ, R′) for every R′ ≥ R and on the grid (δ, rδ).
- (b) If y and z are on the grid (δ, R), then y ∗ z is on the grid (δ, 2R), and (y ∗ z)_(iδ) = ⨆_(−r≤j≤r) (y_(jδ) ⊓ z_((i−j)δ)) for every integer i.
- (c) Let χ : L → ℝ with χ(⊥) = χ(⊤) = 0, y on the grid (δ, R) and r′ an integer with r′·δ ≥ R. Then ∫ χ(y_a) da = δ·Σ_(−r′<i≤r′) χ(y_(iδ)).
- (d) *Averaging over offsets.* Let y be finite-step, δ > 0 and χ : L → ℝ with χ(⊥) = χ(⊤) = 0. Then some θ ∈ [0, δ) has ∫ χ(disc_(δ,θ)(y)_a) da ≤ ∫ χ(y_a) da.
- (e) If L has total rank 1 and y is on the grid (δ, R), then ‖y°‖ ≤ R.

Route:

- (a) y_a = y_(δ⌈a/δ⌉) is constant on cells. δ⌈−R/δ⌉ = −rδ gives y_(−rδ) = y_(−R) = ⊤, and jδ > R for j > r. A filtration with finitely many values on (−R, R] and constant outside is finite-step.
- (b) Write the convolution as (y ∗ z)_c = ⨅_(c′<c) ⨆_b (y_b ⊓ z_(c′−b)) (ContinuousRankLatticesAndFiltrations §7.1). For c′ inside the cell of iδ, each term y_b ⊓ z_(c′−b) lies below y_(jδ) ⊓ z_((i−j)δ) with j = ⌈b/δ⌉, and every such term is attained for b slightly below jδ. Terms with j < −r lie below the term j = −r, since y_(jδ) = ⊤ there and z decreases, and terms with j > r vanish. So the inner join is constant on the open cell, and the regularisation gives the formula on the closed cell. At i ≤ −2r the term j = −r is ⊤ ⊓ ⊤, and at i > 2r every term vanishes, which gives the grid (δ, 2R).
- (c) χ∘y is constant on cells and vanishes for a ≤ −rδ and a > rδ, since χ(⊤) = χ(⊥) = 0.
- (d) On the cell (θ + (k − 1)δ, θ + kδ] the discretisation takes the value y_(θ+kδ), so ∫ χ(disc_(δ,θ)(y)_a) da = δ·Σ_(k∈ℤ) χ(y_(θ+kδ)), a finite sum since χ∘y vanishes outside a bounded interval. Its average over θ ∈ [0, δ) is ∫ χ(y_a) da, by Fubini and the substitution a = θ + kδ. Some θ lies at or below the average (Mathlib `MeasureTheory.exists_le_setAverage`). No sign condition on χ is needed.
- (e) The rank measure of y has total mass 1 and lives on [−R, R], since y_a = ⊤ for a ≤ −R and y_a = ⊥ for a > R. Its variance ‖y°‖² is at most its second moment, hence at most R² (ContinuousRankLatticesAndFiltrations §§5.1, 7.2(d)).

*Needs:* ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1 and 7.2; Mathlib `MeasureTheory.exists_le_setAverage`.

**Checks.**

- *Two lines.* In K² with normalised dimension, 1_(ℓ₁) and 1_(ℓ₂) are on the grid (1, 1). The formula of (b) gives (1_(ℓ₁) ∗ 1_(ℓ₂))_1 = (⊤ ⊓ ⊥) ⊔ (⊤ ⊓ ℓ₂) ⊔ (ℓ₁ ⊓ ⊤) = K² and the value ℓ₁ ⊓ ℓ₂ = 0 at 2, so the convolution is const_1, as ContinuousRankLatticesAndFiltrations §7.1 computes.
- *χ(⊤) = 0 is needed in (c).* For χ equal to 1 off ⊥ and to 0 at ⊥, which keeps χ(⊥) = 0, the integral diverges over a ≤ −R, where y_a = ⊤, while the sum is finite.
- *The bound of (e).* For y = 1_ℓ in K² on the grid (1, 1), the rank measure is (δ₀ + δ₁)/2 with variance 1/4, so ‖y°‖ = 1/2 ≤ 1.

(AAC26, MDD/DivRightStep.lean for (a)–(c), FH/StepBound.lean for (a) and (d), FH/MaxLeRange.lean for (e).) The source states (d) for χ ≥ 0 on the values of y; the form without a sign condition is this roadmap's. This section belongs with ContinuousRankLatticesAndFiltrations Layers 3 and 7; it is stated here in a section of its own.

### 1.3 Halving a convolution

Let L be a continuous rank lattice of total rank 1, δ > 0 and r ∈ ℕ with r ≥ 1. For an L² filtration w on the grid (δ, 2rδ), the *halves* of w are u₁ = disc_(δ,0)((1/2)·w) and u₂ = disc_(δ,0)(shift_(δ/2)((1/2)·w)). Prove:

- (a) (u₁)_a = w_(2δ⌈a/δ⌉) and (u₂)_a = w_((2⌈a/δ⌉−1)δ). Both halves are on the grid (δ, rδ), every value of a half is a value of w, and ∫ χ((u₁)_a) da + ∫ χ((u₂)_a) da = ∫ χ(w_a) da for every χ : L → ℝ with χ(⊥) = χ(⊤) = 0.
- (b) ‖(u_k)°‖ ≤ ‖((1/2)·w)°‖ + δ for k = 1, 2.
- (c) Let y, z be finite-step and on the grid (δ, R) with δ ≤ R. Every L² filtration u with ‖u°‖ ≤ ‖((1/2)·(y ∗ z))°‖ + δ satisfies ‖u°‖² ≤ (‖y°‖² + ‖z°‖²)/2 − d(y°, z°)²/4 + 3·R·δ.

Route:

- (a) The values come from the formulas of ContinuousRankLatticesAndFiltrations §3.3: ((1/2)·w)_b = w_(2b), and the discretisation with offset 0 evaluates at δ⌈a/δ⌉. At a = −rδ the halves take the values w_(−2rδ) = ⊤ and w_(−(2r+1)δ) = ⊤, and for a > rδ the values w at 2(r + 1)δ and (2r + 1)δ, both ⊥. By 1.2(c), the two integrals are δ times the sums of χ(w_(kδ)) over the even and over the odd k in (−2r, 2r], which together give ∫ χ(w_a) da.
- (b) The discretisation with mesh δ moves every level by less than δ, so the rank measure of a half is the image of that of (1/2)·w, up to a shift, under a map moving points by at most δ (ContinuousRankLatticesAndFiltrations §§3.3, 4.4). The standard deviation of an image under such a map increases by at most δ, by the triangle inequality in L².
- (c) (1/2)·(y ∗ z) is the convolution midpoint of y and z; centring commutes with convolution and dilation, because first moments add (ContinuousRankLatticesAndFiltrations §7.2(a), (b)). The midpoint of the finite-step filtrations y° and z° satisfies the CN inequality at const_0 (ContinuousRankLatticesAndFiltrationsPartII §7.1(c)), so ‖((1/2)·(y ∗ z))°‖² ≤ (‖y°‖² + ‖z°‖²)/2 − d(y°, z°)²/4 ≤ R², the last step by 1.2(e). Then (‖m°‖ + δ)² ≤ ‖m°‖² + 2Rδ + δ² ≤ ‖m°‖² + 3Rδ.

*Needs:* 1.2; ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1 and 7.2; ContinuousRankLatticesAndFiltrationsPartII §7.1.

**Checks.**

- *A constant.* For w = const_0 both halves are const_0: (u₁)_a = ⊤ exactly when ⌈a/δ⌉ ≤ 0, and (u₂)_a = ⊤ exactly when 2⌈a/δ⌉ − 1 ≤ 0, which for an integer is again ⌈a/δ⌉ ≤ 0.
- *Two lines.* For y = 1_(ℓ₁), z = 1_(ℓ₂) in K², δ = R = 1 and w = const_1, the halves are const_0 and const_1, both of centred norm 0. Here d(y°, z°)² = d(y, z)² = 1, and (c) reads 0 ≤ (1/4 + 1/4)/2 − 1/4 + 3.
- *Both halves are needed.* Let w = 1_S, on the grid (1, 2) with r = 1. Then (u₁)_a = w_(2⌈a⌉) is ⊤ for a ≤ 0 and ⊥ after, so u₁ = const_0, while (u₂)_a = w_(2⌈a⌉−1) is ⊤ for a ≤ 0, S for 0 < a ≤ 1 and ⊥ after, so u₂ = 1_S. All of ∫ χ(w_a) da = χ(S) comes from u₂, and neither half alone satisfies the identity of (a) when χ(S) ≠ 0.

(AAC26, FH/MaxLeRange.lean.) This section belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 7; it is stated here in a section of its own.

### 1.4 Near-maximisers of approximately midpoint-concave functions

Let 𝓕 be a nonempty set, X a metric space, π : 𝓕 → X, Λ > 0 and ε > 0. Call Ψ : 𝓕 → ℝ *midpoint-concave up to ε with defect Λ* if it is bounded above and for all y, z ∈ 𝓕 some u ∈ 𝓕 has (Ψ(y) + Ψ(z))/2 + Λ·d(π y, π z)²/8 − ε ≤ Ψ(u). For such Ψ, prove:

- (a) Some y ∈ 𝓕 satisfies Ψ(z) ≤ Ψ(y) + ε and Ψ(z) ≤ Ψ(y) + 4ε − Λ·d(π y, π z)²/4 for every z ∈ 𝓕.
- (b) For y as in (a), every z ∈ 𝓕 with Ψ(z) = Ψ(y) has d(π y, π z) ≤ 4·(ε/Λ)^(1/2).
- (c) Let Ψ′ be midpoint-concave up to ε with defect Λ too, and y, y′ as in (a) for Ψ and Ψ′. If a ≥ 0 and (Ψ(y) − Ψ′(y)) − (Ψ(y′) − Ψ′(y′)) ≤ a·d(π y, π y′), then d(π y, π y′) ≤ 2a/Λ + 4·(ε/Λ)^(1/2).

Route:

- (a) Take y with Ψ(y) > sup Ψ − ε. For z ∈ 𝓕, the midpoint u of the hypothesis has Ψ(u) ≤ Ψ(y) + ε; rearranging gives the second inequality.
- (b) Λ·d²/4 ≤ 4ε.
- (c) Put t = d(π y, π y′). Add (a) for Ψ at z = y′ and for Ψ′ at z = y: Ψ(y′) − Ψ(y) + Ψ′(y) − Ψ′(y′) ≤ 8ε − Λt²/2. The hypothesis bounds the left side below by −a·t. So t² ≤ 2(a/Λ)·t + 16ε/Λ, whence t ≤ a/Λ + ((a/Λ)² + 16ε/Λ)^(1/2) ≤ 2a/Λ + 4·(ε/Λ)^(1/2).

*Needs:* Mathlib `Real.le_sqrt_of_sq_le`.

**Checks.**

- *A concave quadratic.* On 𝓕 = X = ℝ with π the identity, Ψ(y) = −Λy²/2 satisfies the hypothesis with u = (y + z)/2 and equality: (Ψ(y) + Ψ(z))/2 + Λ(y − z)²/8 = −Λ(y + z)²/8. A y as in (a) has Λy²/2 ≤ ε, and the other point with the same value is −y, at distance 2·abs(y) ≤ 2·(2ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2).
- *The defect is needed.* Ψ ≡ 0 on ℝ satisfies the midpoint condition with Λ = 0 for every ε, and all its points are maximisers; no bound like (b) holds. This is why Λ > 0 is required.

(AAC26, FH/MetricSpaceMemElimFixData.lean, which states it for every set, metric space and map π.) This section belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 2; it is stated here in a section of its own.

### 1.5 Projections onto compatible families of convex sets

Let X be a Hadamard space (a complete CAT(0) metric space, CATZeroSpaces §1.1) and, for K ⊆ X closed, convex and nonempty, P_K the nearest-point projection (CATZeroSpaces §3.3). Prove:

- (a) d(p, P_K(p)) ≤ d(p, q) + d(q, P_K(q)) for all p, q ∈ X.
- (b) Let 𝒥 be a family of sets closed under finite intersections, and K(J) ⊆ X, for J ∈ 𝒥, closed, convex and nonempty, with P_(K(I))(K(J)) ⊆ K(I ∩ J) for all I, J ∈ 𝒥. Then for all J_1, …, J_m ∈ 𝒥 with m ≥ 1 and p ∈ X,

      d(p, P_(K(J_1 ∩ ⋯ ∩ J_m))(p))² ≤ Σ_(i≤m) d(p, P_(K(J_i))(p))².

For m = 2, (b) is the inequality for projections onto three sets of ContinuousRankLatticesAndFiltrationsPartII §5.3, with A = K(J_1), B = K(J_2) and C = K(J_1 ∩ J_2); this section uses it and does not restate it.

Route:

- (a) P_K(x) is the point of K nearest to x (CATZeroSpaces §3.3), so d(x, P_K(x)) is the distance from x to K, Mathlib `Metric.infDist`, for every x ∈ X. The claim is then Mathlib `Metric.infDist_le_infDist_add_dist`.
- (b) Induction on m; for m = 1 both sides agree. For m ≥ 2 put J′ = J_2 ∩ ⋯ ∩ J_m, which lies in 𝒥, and apply ContinuousRankLatticesAndFiltrationsPartII §5.3 at y = p with A = K(J_1), B = K(J′) and C = K(J_1 ∩ J′), which contains P_A(B) by the hypothesis. It gives d(p, C)² ≤ d(p, A)² + d(p, B)², where each distance to one of these closed, convex, nonempty sets is the distance to the projection of p onto it, and J_1 ∩ J′ = J_1 ∩ ⋯ ∩ J_m. The case m − 1 bounds d(p, P_B(p))² by Σ_(2≤i≤m) d(p, P_(K(J_i))(p))².

*Needs:* CATZeroSpaces §§1.1 and 3.3; ContinuousRankLatticesAndFiltrationsPartII §5.3; Mathlib `Metric.infDist`, `Metric.infDist_le_infDist_add_dist`.

**Checks.**

- *Coordinate subspaces.* In ℝ³ let K(J) be the span of the basis vectors e_j, j ∈ J, with K(∅) = {0}. Then P_(K(I))(K(J)) = K(I ∩ J). For p = (1, 1, 1), I = {1, 2} and J = {2, 3}, (b) reads d(p, K({2}))² = 2 ≤ 1 + 1, an equality. For m = 3 with J_1 = {1, 2}, J_2 = {2, 3} and J_3 = {1, 3}, the intersection is ∅, and (b) reads d(p, 0)² = 3 ≤ 1 + 1 + 1, again an equality.
- *Compatibility is needed.* Two lines through 0 in ℝ² at angle θ, with K(I ∩ J) = {0}, fail the hypothesis unless θ = π/2. For p on the bisector, d(p, 0)² = abs(p)² exceeds d(p, ℓ₁)² + d(p, ℓ₂)² = 2·abs(p)²·sin²(θ/2) when θ < π/2, so (b) fails.

(AAC26, CG/DistLePow.lean, which has the case of two sets, and FH/MetricSpaceMemElimFixData.lean, which has (a) and the bound of (b) for the fixed sets of the coordinate subgroups of 7.1 on the mixed alphabet.) The statement of (b) for every compatible family in a Hadamard space is this roadmap's. This section belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 5; it is stated here in a section of its own.

### 1.6 Limits of bounded filtrations in an ultraproduct

Let 𝒰 be an ultrafilter on a set 𝒥, (L_J)_(J∈𝒥) continuous rank lattices whose total ranks are bounded by V on a member of 𝒰, and 𝔏 their ultraproduct (ContinuousRankLatticesAndFiltrations §11.4), in which [S] is the class of a family S = (S_J). Let lam_J be real numbers, positive for 𝒰-almost all J, and c ≥ 0. A family y = (y_J) of L² filtrations y_J of L_J is *bounded at the scales lam with radius c* if, for 𝒰-almost all J, (y_J)_a = ⊤ for a ≤ −c·lam_J and (y_J)_a = ⊥ for a > c·lam_J. For such a family put

    (cls y)_a = ⨅_(b<a) [((y_J)_(lam_J·b))_J],

the meet in the complete lattice 𝔏 (ContinuousRankLatticesAndFiltrations §1.3(d)). For families y, z bounded at the scales lam with radius c, prove:

- (a) cls y is an L² filtration of 𝔏, equal to ⊤ for a ≤ −c and to ⊥ for a > c, and it depends only on the y_J for J in a member of 𝒰. For all a, b, val((cls y)_a ⊓ (cls z)_b) is the limit, as a′ increases to a and b′ to b, of lim_𝒰 val((y_J)_(lam_J·a′) ⊓ (z_J)_(lam_J·b′)).
- (b) ⟨y_J, z_J⟩/lam_J² → ⟨cls y, cls z⟩ and m(y_J)/lam_J → m(cls y) along 𝒰.
- (c) The family y ∗ z = (y_J ∗ z_J) is bounded at the scales lam with radius 2c, and cls(y ∗ z) = cls y ∗ cls z.
- (d) For ξ ≥ 0, the family ξ·y = (ξ·y_J) is bounded at the scales lam with radius ξ·c, cls(ξ·y) = ξ·cls y, and d(ξ·y_J, z_J)/lam_J → d(ξ·cls y, cls z) along 𝒰.

Route:

- (a) *Levels.* For b < a ≤ −c and lam_J > 0, lam_J·b < −c·lam_J, so every class in the meet is ⊤. For a > c choose b with c < b < a; then lam_J·b > c·lam_J for 𝒰-almost all J, and the class [((y_J)_(lam_J·b))_J] is ⊥. The formula decreases in a, and it is left-continuous because a meet over b < a′ for all a′ < a is the meet over b < a. With the bounded range, conditions (1)–(6) of ContinuousRankLatticesAndFiltrations §3.1 hold. Classes of families that agree on a member of 𝒰 are equal (ContinuousRankLatticesAndFiltrations §11.4).
- (a) *Joint ranks.* Finite meets in 𝔏 are coordinatewise and val([S]) = lim_𝒰 val(S_J) (ContinuousRankLatticesAndFiltrations §11.4). So (cls y)_a ⊓ (cls z)_b is the codirected meet of the classes [((y_J)_(lam_J·a′) ⊓ (z_J)_(lam_J·b′))_J] over a′ < a and b′ < b, and its val is the infimum of their vals (ContinuousRankLatticesAndFiltrations §1.3(b)), which is the limit stated, since these vals decrease as a′ and b′ increase.
- *The limit measure.* Put x_J = lam_J⁻¹·y_J and w_J = lam_J⁻¹·z_J for lam_J > 0, so that (x_J)_a = (y_J)_(lam_J·a). Their joint rank measures ν_J are the images of those of (y_J, z_J) under scaling by lam_J⁻¹ (ContinuousRankLatticesAndFiltrations §4.4). For 𝒰-almost all J they live on the square Q = [−c, c]², with mass at most V (ContinuousRankLatticesAndFiltrations §4.3(a)). The finite measures on Q of mass at most V form a compact set (Mathlib `isCompact_setOfPred_finiteMeasure_le_of_compactSpace`), so the ν_J converge along 𝒰 to a finite measure ν on Q (Mathlib `IsCompact.ultrafilter_le_nhds`).
- *Identification.* For a′ < a and b′ < b, the open quadrant (a′, ∞) × (b′, ∞) and the closed quadrant [a′, ∞) × [b′, ∞) give, by the two portmanteau inequalities (Mathlib `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen`, `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto`), ν((a′, ∞) × (b′, ∞)) ≤ lim_𝒰 ν_J([a′, ∞) × [b′, ∞)) ≤ ν([a′, ∞) × [b′, ∞)). As a′ increases to a and b′ to b, both ends tend to ν([a, ∞) × [b, ∞)), and by (a) the middle tends to val((cls y)_a ⊓ (cls z)_b). So ν has the joint survival function of (cls y, cls z), and ν is their joint rank measure, by its uniqueness (ContinuousRankLatticesAndFiltrations §4.2).
- (b) ⟨x_J, w_J⟩ = ⟨y_J, z_J⟩/lam_J² and m(x_J) = m(y_J)/lam_J (ContinuousRankLatticesAndFiltrations §4.4). The functions (s, t) ↦ st and (s, t) ↦ s are continuous on Q, so their integrals against ν_J converge to their integrals against ν (Mathlib `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`), which are ⟨cls y, cls z⟩ and m(cls y), the first moment being taken through the first marginal (ContinuousRankLatticesAndFiltrations §4.3(a)).
- (c) *Radius.* For c′ < c″ ≤ −2c·lam_J the term at b = c′/2 of the convolution formula (ContinuousRankLatticesAndFiltrations §7.1) is ⊤ ⊓ ⊤; for c″ > 2c·lam_J, choose c′ with 2c·lam_J < c′ < c″, and then every term (y_J)_b ⊓ (z_J)_(c′−b) has b > c·lam_J or c′ − b > c·lam_J, so it is ⊥.
- (c) *One inequality.* Each term (y_J)_β ⊓ (z_J)_γ lies below the join over b at β + γ, hence below (y_J ∗ z_J)_(β+γ). Taking β = lam_J·b′ and γ = lam_J·e with b′ < b and e < c′ − b, (cls y)_b ⊓ (cls z)_(c′−b) lies below [((y_J ∗ z_J)_(lam_J·c″))_J] for every c″ < c′, hence below cls(y ∗ z)_(c′). Joining over b and meeting over c′ < c gives (cls y ∗ cls z)_c ≤ cls(y ∗ z)_c, by the left-continuity of cls(y ∗ z) in (a).
- (c) *Equal ranks.* val((cls y ∗ cls z)_c) = ν({s + t ≥ c}) by ContinuousRankLatticesAndFiltrations §7.1 and the identification. By (a) for y ∗ z and by ContinuousRankLatticesAndFiltrations §§4.4 and 7.1, val(cls(y ∗ z)_c) is the limit, as c′ increases to c, of lim_𝒰 ν_J({s + t ≥ c′}), which the portmanteau inequalities for the closed half-planes {s + t ≥ c′} and the open ones {s + t > c′} pin to ν({s + t ≥ c}). Two comparable elements with equal val are equal (ContinuousRankLatticesAndFiltrations §1.1).
- (d) The substitution b ↦ b/ξ in the meet gives cls(ξ·y) = ξ·cls y for ξ > 0; for ξ = 0 both sides are const_0. For L² filtrations u, v, d(ξ·u, v)² = ξ²·⟨u, u⟩ + ⟨v, v⟩ − 2ξ·⟨u, v⟩ (ContinuousRankLatticesAndFiltrations §§4.4 and 5.1). Apply it to y_J, z_J, divide by lam_J², and use (b) and the continuity of the square root.

*Needs:* ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 4.4, 5.1, 7.1 and 11.4; Mathlib `isCompact_setOfPred_finiteMeasure_le_of_compactSpace`, `IsCompact.ultrafilter_le_nhds`, `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen`, `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`.

**Checks.**

- *Constant families.* For y_J = const_0, of radius 0, every class in the meet is ⊤ for b ≤ 0 and ⊥ for b > 0, so cls y = const_0. For y_J = const_(lam_J), of radius 1, the class at b is ⊤ exactly when b ≤ 1, so cls y = const_1, and m(const_(lam_J))/lam_J = val_J(⊤) tends to val(⊤) = m(const_1).
- *One-step filtrations.* Let lam_J → ∞ along 𝒰 and y_J = 1_(S_J), of radius 1. For b > 0, lam_J·b > 1 for 𝒰-almost all J, so the class at b is ⊥, and cls y = const_0. This agrees with (b): ⟨1_(S_J), 1_(S_J)⟩/lam_J² = val(S_J)/lam_J² → 0.
- *The meet over b < a is needed.* Let every L_J be [0, 1] with val the identity, 𝒰 a nonprincipal ultrafilter on ℕ, lam_J = 1 and y_J = const_(−1/(J+1)), of radius 1. The classes [((y_J)_a)_J] are ⊤ for a < 0 and ⊥ for a ≥ 0, since (y_J)_0 = ⊥ for every J. Without the meet over b < a the value at 0 would be ⊥ below the values ⊤ just before it, which breaks left-continuity. With it, cls y = const_0, and m(y_J) = −1/(J+1) → 0 = m(const_0).
- *The radius is needed.* With the same L_J, 𝒰 and lam_J, let y_J = const_J, bounded at no radius. For every b the class at b is ⊤, since (y_J)_b = ⊤ once J ≥ b, so the formula is ⊤ at every level and is not an L² filtration.

(AAC26, LDP/WordMatrices/SignIdentityWittVectorCondition.lean, which defines the limit through a lemma on ultraproducts of complete rank lattices and proves (b)–(d) for filtrations with integer steps within c·lam_J of an arithmetic Gaussian geometry.) This section belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 6, to which ContinuousRankLatticesAndFiltrations leaves ultralimits of filtrations; it is stated here in a section of its own.

### Examples

The chain [0, 1] with χ(a) = a, where the grid lemma is an equality; the subspaces of K² with χ = −val², where the error is needed; the convolution 1_(ℓ₁) ∗ 1_(ℓ₂) = const_1 at grid points and its halves const_0 and const_1; concave quadratics on ℝ; coordinate subspaces of ℝ³ as a compatible family; constant and one-step families in an ultraproduct, whose limits are constant filtrations.

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §2.1 and Mathlib. 1.2 uses ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 4.3, 5.1, 7.1 and 7.2 and Mathlib. 1.3 uses 1.2, ContinuousRankLatticesAndFiltrations §§3.3, 4.4, 5.1 and 7.2 and ContinuousRankLatticesAndFiltrationsPartII §7.1. 1.4 uses Mathlib. 1.5 uses CATZeroSpaces §§1.1 and 3.3, ContinuousRankLatticesAndFiltrationsPartII §5.3 and Mathlib. 1.6 uses ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 3.3, 4.2, 4.3, 4.4, 5.1, 7.1 and 11.4 and Mathlib.

## Layer 2: Degree defects of matrices

Throughout Layers 2–7, 𝔄 and deg are as in the Conventions, and S, S′, S₁, V, X denote step-generated subspaces.

### 2.1 Integral and rational degree defects

For an integer κ × ι matrix t and S ∈ Sub(ι), define the *integral degree defect*

    δ(S, t) = deg S − deg(S ∩ ker t) − deg(tS) + gdef(t, S),

a real number by (D1), since S ∩ ker t and tS are step-generated. For a rational κ × ι matrix t, define the *rational degree defect* δ_ℚ(S, t) = δ(S, den(t)·t) − rank(tS)·log den(t). Prove:

- (a) *Denominators.* For every integer q ≠ 0 with q·t integral, δ_ℚ(S, t) = δ(S, q·t) − rank(tS)·log abs(q). For integer t, δ_ℚ(S, t) = δ(S, t).
- (b) *Calculus.* For rational matrices of the sizes indicated:
  - δ_ℚ(S, q·t) = δ_ℚ(S, t) + rank(tS)·log abs(q) for rational q ≠ 0;
  - δ_ℚ(S, 1) = 0, and δ_ℚ(S, t) = 0 if tS = 0;
  - δ_ℚ(S, t) = δ_ℚ(S, t′) if S ⊆ ker(t − t′);
  - δ_ℚ(S ⊕ S₁, diag(t, t₁)) = δ_ℚ(S, t) + δ_ℚ(S₁, t₁);
  - δ_ℚ(e·S, P_f t P_e⁻¹) = δ_ℚ(S, t) for bijections e : ι → ι′ and f : κ → κ′;
  - δ_ℚ(g·S, t) = δ_ℚ(S, t) for g ∈ 𝒢;
  - δ_ℚ(S, p·t) = δ_ℚ(S, t) + log abs(det p) for a κ × κ matrix p with det p ≠ 0 (Mathlib `Matrix.det`), if tS = W^κ;
  - the *cocycle identity* δ_ℚ(S, s·t) + δ_ℚ(S ∩ ker(st), t) = δ_ℚ(S, t) + δ_ℚ(tS, s) for a μ × κ matrix s;
  - δ(S, t) = deg S − deg(tS) if st = 1 for integer matrices s and t.

Route:

- *Integer matrices.* Each law is the sum of an identity between degrees and an identity between global image defects.
  - Degrees: (D3), (D4) and (D5), and deg(0) = 0 (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(a)). The subspaces match: (q·t)S = tS and ker(q·t) = ker t; for the cocycle, S ∩ ker(st) ∩ ker t = S ∩ ker t and t(S ∩ ker(st)) = tS ∩ ker s; for the determinant law, (p·t)S = W^κ and ker(p·t) = ker t.
  - Global image defects: restriction, the cocycle identity, invariance under matrices with integral left inverses, direct sums and 𝒢 (ArakelovDegreesOnArithmeticGaussianGeometries §1.4(a), (b)); the product formula gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q) and the local determinant law ldef_ℓ(p·t, S) = ldef_ℓ(t, S) + v_ℓ(det p), summed with Σ_ℓ log ℓ·v_ℓ(det p) = log abs(det p) (ArithmeticGaussianGeometriesPartII §5.3(a)). The last law has gdef(t, S) = 0 and S ∩ ker t = 0.
- (a) For two integers q, q′ making t integral, compute δ(S, qq′·t) by the product formula from q·t and from q′·t.
- (b) Put the matrices of each law over a common denominator by (a), apply the integer law, and collect the logarithms of the denominators; rank–nullity (ContinuousRankLatticesAndFiltrations §10.2) matches the rank terms of the cocycle identity, and rank(p·tS) = card κ in the determinant law.

*Needs:* ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1 and 2.2; ArithmeticGaussianGeometriesPartII §5.3; EntropyProfilesAndGaussianModelsPartII §5.2 on the mixed alphabet, and on every coordinate alphabet the stability of the step family under 𝒢 in ArakelovDegreesOnArithmeticGaussianGeometries (Conventions); ContinuousRankLatticesAndFiltrations §§9.2, 9.4 and 10.2; Mathlib `Rat.den`, `Matrix.det`; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *A scalar.* δ(W, (q)) = deg W − deg 0 − deg W + gdef((q), W) = log abs(q) for an integer q ≠ 0, by the product formula. For the rational scalar 1/2, δ_ℚ(W, (1/2)) = δ(W, (1)) − log 2 = −log 2: rational defects can be negative.
- *A line.* For an integer q ≠ 0, v = (q, 1)ᵀ and the line L_q = v·W, δ(W, v) = −deg(L_q), since gdef(v, W) = 0 (the column has the integral left inverse (0 1)). By ArakelovDegreesOnArithmeticGaussianGeometries §2.3 this lies within 2·log 2 of log abs(q).
- *The cocycle identity at a line.* With s = (1 0) and t = v, st = (q), and the identity reads log abs(q) + 0 = −deg(L_q) + δ(L_q, s). So δ(L_q, s) = deg(L_q) + log abs(q), in agreement with gdef(s, L_q) = log abs(q) (ArakelovDegreesOnArithmeticGaussianGeometries §1.4, Checks).
- *The sign of the determinant law.* For p = diag(2, 1), t = 1 and S = W², δ_ℚ(W², p) = gdef(diag(2, 1), W²) = log 2 = log abs(det p). A law with −log abs(det p) would give −log 2.

(AAC26, MDD/ScalarColumnImage.lean for the definitions, MDD/AddBound.lean, MDD/KerCongr.lean and MDD/LogSum.lean for the calculus.)

### 2.2 Upper bounds from the axioms of a degree

Prove:

- (a) If g is an integer κ × ι matrix injective on integer vectors, then δ(S, g) ≤ rank S·log max(g) + cost(g).
- (b) For X ∈ Sub(ι ⊔ κ), δ(X, pr) ≤ card(ι ⊔ κ)·log 2 and δ(X, [0 | 1]) ≤ card(ι ⊔ κ)·log 2.
- (c) If t is a rational κ × ι matrix with a rational left inverse and every abs(t_ki) ≤ N for a real N > 0, then δ_ℚ(S, t) ≤ rank S·log N + cost(t) ≤ rank S·log N + λ(card ι + card κ).

Route:

- (a) g has a rational left inverse, so S ∩ ker g = 0, deg(0) = 0, and (D7) is the claim.
- (b) X ∩ ker pr = 0 ⊕ flat X, of degree deg(flat X) by (D3) and deg(0) = 0. Then (D8) is the claim. For [0 | 1], move the second block first by a bijection of coordinates (2.1(b)).
- (c) u = den(t)·t is an integer matrix injective on integer vectors with max(u) ≤ den(t)·N and cost(u) = cost(t), and rank(tS) = rank S. Apply (a) and 2.1(a). Each row has at most card ι nonzero entries, so cost(t) ≤ card κ·log(1 + card ι) ≤ λ(card ι + card κ).

*Needs:* 2.1; ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *A scalar.* For g = (q), (a) reads log abs(q) ≤ log abs(q) + log 2.
- *A direct sum.* For X = W ⊕ W, δ(X, pr) = deg(W²) − deg(0 ⊕ W) − deg(W) + 0 = 0 ≤ 2·log 2.
- *A line.* For X = L_q ⊆ W^({1} ⊔ {2}), δ(L_q, pr) = deg(L_q) + log abs(q), and (b) reads deg(L_q) ≤ −log abs(q) + 2·log 2, the upper bound of ArakelovDegreesOnArithmeticGaussianGeometries §2.3, with the same constant.
- *A rational scalar.* (c) at t = (1/2) and N = 1/2 reads −log 2 ≤ −log 2 + log 2.

(AAC26, MDD/DegBound2.lean, FH/Swap.lean.) The rational form (c) is this roadmap's.

### 2.3 Arbitrary matrices and controlled left inverses

Prove:

- (a) If t is a rational κ × ι matrix with every abs(t_ki) ≤ N for a real N > 0, then δ_ℚ(S, t) ≤ rank(tS)·log N + 2λ(card ι + card κ).
- (b) Let s be a rational ι × κ and t a rational κ × ι matrix with s·t = c·1 for a rational c ≠ 0, and every abs(s_ik) ≤ M for a real M > 0. Then rank S·log(abs(c)/M) − 2λ(card ι + card κ) ≤ δ_ℚ(S, t).

Route:

- (a) *Integer t and an integer bound q ≥ 1.* Let g = [t; q·1], the (κ ⊔ ι) × ι matrix stacking t over q·1 (Mathlib `Matrix.fromRows`). Then pr·g = t and [0 | 1]·g = q·1, so g is injective on integer vectors with max(g) ≤ q.
  - The cocycle identity (2.1(b)) for pr and g gives δ(S, t) + δ(S ∩ ker t, g) = δ(S, g) + δ(gS, pr).
  - On S ∩ ker t the matrix g agrees with q times the inclusion of the second block, which has an integral left inverse. So δ(S ∩ ker t, g) = rank(S ∩ ker t)·log q, by restriction, scaling and the last law of 2.1(b).
  - 2.2(a) gives δ(S, g) ≤ rank S·log q + cost(g), with cost(g) ≤ card κ·log(1 + card ι) + card ι·log 2, and 2.2(b) gives δ(gS, pr) ≤ (card κ + card ι)·log 2.
  - Rank–nullity gives rank S − rank(S ∩ ker t) = rank(tS), and the constants add up to at most 2λ(card ι + card κ).
- (a) *Rational t.* Put u = den(t)·t and Q = ⌊den(t)·N⌋. If u = 0 then tS = 0 and δ_ℚ(S, t) = 0. Otherwise Q ≥ 1 bounds the entries of u, and 2.1(a) gives δ_ℚ(S, t) ≤ rank(tS)·log(Q/den(t)) + 2λ(card ι + card κ).
- (b) The cocycle identity for s and t: st = c·1 has kernel 0, δ_ℚ(0, t) = 0, and δ_ℚ(S, c·1) = rank S·log abs(c). So δ_ℚ(S, t) = rank S·log abs(c) − δ_ℚ(tS, s), and (a) for s on tS, with s·tS = S, bounds δ_ℚ(tS, s) by rank S·log M + 2λ(card ι + card κ).

*Needs:* 2.1, 2.2; ContinuousRankLatticesAndFiltrations §10.2; Mathlib `Matrix.fromRows`.

**Checks.**

- *Sharpness for scalars.* For t = (q), s = (1), c = q and M = 1, (b) reads rank S·log abs(q) − 2λ(2) ≤ rank S·log abs(q), and (a) with N = abs(q) reads rank S·log abs(q) ≤ rank S·log abs(q) + 2λ(2).
- *The bound is on the left inverse.* For t = (1/q) with q ≥ 2, s = (q), c = 1 and M = q, (b) reads −rank S·log q − 2λ(2) ≤ δ_ℚ(S, (1/q)) = −rank S·log q. A version bounding the entries of t by M = 1/q instead would assert rank S·log q − 2λ(2) ≤ −rank S·log q, which fails at S = W for every q > 16, since λ(2) = 4·log 2.

(AAC26, MDD/AddBound.lean, MDD/DegBound2.lean, MDD/Matrix.lean.) The lower bound (b) for every controlled left inverse is this roadmap's; the source has the instance of 2.6.

### 2.4 Column joins, comparison and raising a block

Let S ∈ Sub(ι), S′ ∈ Sub(ι′), t a rational κ × ι matrix, t′ a rational κ × ι′ matrix, X = S ⊕ S′ and K = X ∩ ker[t | t′] (Mathlib `Matrix.fromCols`). Prove:

- (a) *Column joins.* If t′S′ ⊆ tS, then δ_ℚ(X, [t | t′]) + δ_ℚ(K, [0 | 1]) = δ_ℚ(S, t).
- (b) *Comparison through a bounded map.* Let g be a rational ι × ι′ matrix with every abs(g_ij) ≤ N for a real N > 0, gS′ ⊆ S, S′ ⊆ ker(t′ − t·g) and t′S′ = tS. Then δ_ℚ(S′, t′) ≤ δ_ℚ(S, t) + rank(tS)·log N + 2λ(card ι + card ι′). For N = 1 the logarithmic term vanishes.
- (c) *Raising a block.* If t′S′ ⊆ tS and x is rational with abs(x) ≥ 1, then δ_ℚ(X, [t | x·t′]) ≤ δ_ℚ(X, [t | t′]) + rank S′·log abs(x) + λ(card ι + card ι′).

Route:

- (a) By a common denominator (2.1(a)) it suffices to treat integer t, t′; the rank terms agree because [t | t′]X = tS. The degrees match: [t | t′]X = tS, K ∩ ker[0 | 1] = (S ∩ ker t) ⊕ 0 and [0 | 1]K = S′, so the degree terms of the left side reduce to deg S − deg(S ∩ ker t) − deg(tS) by (D3). The global defects match prime by prime: with Φ = [[t, t′], [0, 1]], the cocycle identity (ArakelovDegreesOnArithmeticGaussianGeometries §1.1(b)) for the projection onto κ after Φ, the factorisation Φ = [[1, t′], [0, 1]]·diag(t, 1) with a unimodular first factor (ArakelovDegreesOnArithmeticGaussianGeometries §1.2(a)), the direct-sum law ldef_ℓ(diag(t, 1), S ⊕ S′) = ldef_ℓ(t, S) (ArithmeticGaussianGeometriesPartII §3.2), and ldef_ℓ([1 | t′], tS ⊕ S′) = 0, since t′·r_ℓ(S′) ⊆ r_ℓ(t′S′) ⊆ r_ℓ(tS) by (R4) and monotonicity (ArithmeticGaussianGeometries §2.1).
- (b) *N = 1.* Apply (a) to [t | t′], and (a) with the blocks exchanged (2.1(b), coordinates), which needs tS ⊆ t′S′. This gives δ_ℚ(S′, t′) = δ_ℚ(S, t) + δ_ℚ(K, [1 | 0]) − δ_ℚ(K, [0 | 1]).
  - 2.2(b) bounds δ_ℚ(K, [1 | 0]) by (card ι + card ι′)·log 2.
  - The square matrix G = [[1, −g], [0, 1]] maps K₀ = (S ∩ ker t) ⊕ S′ onto K, because t′ = t·g on S′ and gS′ ⊆ S, and [0 | 1]·G = [0 | 1]. The cocycle identity for [0 | 1] and G on K₀, with δ_ℚ(K₀, [0 | 1]) = 0 for a direct sum and G the identity on K₀ ∩ ker[0 | 1], gives δ_ℚ(K, [0 | 1]) = −δ_ℚ(K₀, G).
  - G has the left inverse [[1, g], [0, 1]] and entries at most 1, so the first inequality of 2.2(c), with N = 1, bounds δ_ℚ(K₀, G) by cost(G). A row of the first block of G has at most 1 + card ι′ nonzero entries and a row of the second block one, so cost(G) ≤ card ι·log(2 + card ι′) + card ι′·log 2 ≤ λ(card ι + card ι′), since 2 + card ι′ ≤ 2·(card ι + card ι′) when card ι ≥ 1. With (card ι + card ι′)·log 2 ≤ λ(card ι + card ι′), the sum is at most 2λ(card ι + card ι′).
- (b) *General N.* Choose a rational x with max abs(g_ij) ≤ x ≤ N and x > 0, and apply the case N = 1 to x·t and x⁻¹·g; then 2.1(b) gives δ_ℚ(S, x·t) = δ_ℚ(S, t) + rank(tS)·log x.
- (c) Apply (a) to both matrices, since x·t′S′ = t′S′. The difference is δ_ℚ(K_1, [0 | 1]) − δ_ℚ(K_x, [0 | 1]), with K_c = X ∩ ker[t | c·t′]. E = diag(1, x⁻¹) maps K_1 onto K_x, and [0 | 1]·E = x⁻¹·[0 | 1]. The cocycle identity for [0 | 1] and E on K_1, with E the identity on K_1 ∩ ker[0 | 1], gives δ_ℚ(K_1, [0 | 1]) − δ_ℚ(K_x, [0 | 1]) = rank([0 | 1]K_1)·log abs(x) + δ_ℚ(K_1, E). Here [0 | 1]K_1 ⊆ S′, and 2.2(c) for E, which has the left inverse diag(1, x), entries at most 1 and one nonzero entry per row, gives δ_ℚ(K_1, E) ≤ (card ι + card ι′)·log 2.

*Needs:* 2.1, 2.2; ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2, 1.4 and 2.2; ArithmeticGaussianGeometriesPartII §3.2; ArithmeticGaussianGeometries §2.1; ContinuousRankLatticesAndFiltrations §10.2; Mathlib `Matrix.fromCols`; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *No second block.* For S′ = 0, K = (S ∩ ker t) ⊕ 0, δ_ℚ(K, [0 | 1]) = 0 since the image is 0, and (a) reads δ_ℚ(S ⊕ 0, [t | t′]) = δ_ℚ(S, t), which is restriction and the coordinate law.
- *The constant of (c) at lines.* Take ι = ι′ = 1, S = S′ = W and t = t′ = (1). Then K_c is the line (−c, 1)·W, and δ(W², [1 | c]) = −deg((−c, 1)·W), since ldef_ℓ([1 | c], W²) = 0. By ArakelovDegreesOnArithmeticGaussianGeometries §2.3 the left side of (c) at x = q lies within 2·log 2 of log abs(q), so it is at most log abs(q) + 2·log 2. And δ(W², [1 | 1]) = −deg((−1, 1)·W) ≥ 0 by (D2), so the right side is at least log abs(q) + 4·log 2, with λ(2) = 4·log 2. At lines the estimate for lines alone gives (c), with 2·log 2 to spare.

(AAC26, MDD/AddBound.lean for (a), MDD/FromColsHS.lean for (b) and (c), FH/Swap.lean.) The source has (b) for N = 1 with the constant 2λ, and for every N > 0, with the term rank(tS)·log N, with the constant 3λ; the constant 2λ for every N is this roadmap's.

### 2.5 The join inequality

For S, S′ ∈ Sub(ι), deg S + deg S′ + jdef(S, S′) − card ι·log 24 ≤ deg(S + S′) + deg(S ∩ S′). Consequently the inequality holds with 4·card ι in place of card ι·log 24.

Route: let X = S ⊕ S′ ∈ Sub(ι ⊔ ι) and g = [[1, 1], [0, 1]], with the integral inverse [[1, −1], [0, 1]], and Y = gX = {(x + x′, x′)}.

- (D7) for g on X, with gdef(g, X) = 0, max(g) = 1 and cost(g) = card ι·(log 3 + log 2), gives deg Y ≥ deg S + deg S′ − card ι·log 6, using (D3).
- pr Y = S + S′ and flat Y = S ∩ S′, since (0, y) ∈ Y exactly when y = x′ with x + x′ = 0, x ∈ S, x′ ∈ S′.
- The cocycle identity (ArakelovDegreesOnArithmeticGaussianGeometries §1.4(a)) for pr·g = [1 | 1], with gdef(g, ·) = 0, gives gdef(pr, Y) = gdef([1 | 1], X) = jdef(S, S′).
- (D8) for Y gives deg(S ∩ S′) + deg(S + S′) ≥ deg Y + jdef(S, S′) − 2·card ι·log 2. Combine: log 6 + 2·log 2 = log 24 < 4.

*Needs:* ArakelovDegreesOnArithmeticGaussianGeometries §§1.4 and 2.1; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *Equal subspaces.* For S = S′, jdef(S, S) = 0 and the claim is 2·deg S − card ι·log 24 ≤ 2·deg S.
- *A join defect.* For S = W ⊕ 0 and S′ = (1, ℓ)·W in Sub(2), jdef(S, S′) = log ℓ (ArakelovDegreesOnArithmeticGaussianGeometries §1.4, Checks), S + S′ = W² and S ∩ S′ = 0. The claim reads deg((1, ℓ)·W) + log ℓ − 2·log 24 ≤ 0, which holds since deg((1, ℓ)·W) ≤ −log ℓ + 2·log 2.

(AAC26, MDD/DegBound2.lean, MDD/AddBound.lean, with 4·card ι.) The constant log 24 is this roadmap's, by the same route.

### 2.6 A linear form

For e ∈ ℕ, a nonzero p ∈ ℤ² and step-generated S ∈ Sub({0, …, e − 1}): abs(δ(S, m_p) − rank S·ht p) ≤ 2λ(2e + 1).

Route:

- m_p is injective on integer vectors, as multiplication by a nonzero polynomial, so rank(m_p S) = rank S.
- *Upper bound.* 2.3(a) with N = max(abs(p₁), abs(p₂)) ≥ 1.
- *Lower bound.* For e = 0 both terms vanish. For e ≥ 1 and abs(p₁) ≤ abs(p₂), division by p₂X − p₁ from the leading coefficient gives an integer e × (e + 1) matrix s with s·m_p = p₂^e·1 whose entries are 0 or products p₁^i·p₂^(e−1−i), so of absolute value at most abs(p₂)^(e−1). Apply 2.3(b) with c = p₂^e and M = abs(p₂)^(e−1): the bound is rank S·log abs(p₂) − 2λ(2e + 1), and log abs(p₂) = ht p. For abs(p₂) < abs(p₁), division from the constant coefficient gives s·m_p = (−p₁)^e·1 with entries at most abs(p₁)^(e−1).

*Needs:* 2.1, 2.3; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *A coordinate.* For e = 1 and p = (0, 1), m_p = (0, 1)ᵀ has the integral left inverse (0 1), so δ(S, m_p) = 0 = rank S·ht p.
- *A line.* For e = 1, p = (q, 1) and S = W, δ(W, m_p) = −deg((−q, 1)·W), within 2·log 2 of log abs(q) = ht p (ArakelovDegreesOnArithmeticGaussianGeometries §2.3), well inside 2λ(3).
- *Common factors.* m_(2p) = 2·m_p, so δ(S, m_(2p)) = δ(S, m_p) + rank S·log 2 (2.1(b)), and ht(2p) = ht p + log 2: the two sides move together, so no coprimality is needed.

(AAC26, MDD/AddBound.lean for the lower bound at coprime p, MDD/Matrix.lean for the division matrices.) The two-sided form for every nonzero p is this roadmap's.

### 2.7 Row towers

Prove:

- (a) *The step lemma.* Let S ∈ Sub(ι), V ∈ Sub(ι′), t a rational κ × ι matrix, g a rational ι × ι′ matrix with every abs(g_ij) ≤ 1 and gV ⊆ S, and x rational with abs(x) ≥ 1. Then δ_ℚ(S ⊕ V, [t | x·(t·g)]) ≤ δ_ℚ(S, t) + rank V·log abs(x) + 3λ(2·card ι + card ι′). In particular the bound holds with 4λ(2·card ι + card ι′).
- (b) *The tower.* Let U_0 ⊇ U_1 ⊇ ⋯ be step-generated subspaces of Sub(1), r_0 a nonzero rational, x rational with abs(x) ≥ 1, and r_i = x^i·r_0. For n ∈ ℕ, with ∏_(i≤n) U_i ∈ Sub({0, …, n}) and the row (r_0 ⋯ r_n):

      δ_ℚ(∏_(i≤n) U_i, (r_0 ⋯ r_n)) ≤ rank U_0·log abs(r_0) + (Σ_(1≤i≤n) rank U_i)·log abs(x) + 3n·λ(2n + 1),

  and in particular with 4n·λ(2n + 1).
- (c) Let z be fsg with integer steps within R ∈ ℕ and x rational with abs(x) ≥ 1. Put S₀(z, R) = ∏_(0≤i≤2R) z_(i−R) ∈ Sub({0, …, 2R}) and t_R(x) = (x^(i−R))_(0≤i≤2R). Then δ_ℚ(S₀(z, R), t_R(x)) ≤ m(z)·log abs(x) + 120·R²·log(2R), and in particular ≤ m(z)·log abs(x) + 160·R²·log(2R), with 0·log 0 = 0.

Route:

- (a) 2.4(c) with t′ = t·g on X = S ⊕ V, where tgV ⊆ tS: δ_ℚ(X, [t | x·tg]) ≤ δ_ℚ(X, [t | tg]) + rank V·log abs(x) + λ(card ι + card ι′). Then 2.4(b) with N = 1 for the subspaces X ∈ Sub(ι ⊔ ι′) and S, the matrices [t | tg] = t·[1 | g] and t, and the comparison matrix [1 | g]: [1 | g]X = S + gV = S and [t | tg]X = tS, so δ_ℚ(X, [t | tg]) ≤ δ_ℚ(S, t) + 2λ(2·card ι + card ι′). λ is increasing.
- (b) Induction on n. For n = 0, δ_ℚ(U_0, (r_0)) = rank U_0·log abs(r_0) by 2.1(b). For the step, ∏_(i≤n+1) U_i is a relabelling of (∏_(i≤n) U_i) ⊕ U_(n+1), and the row (r_0 ⋯ r_(n+1)) becomes [(r_0 ⋯ r_n) | x·((r_0 ⋯ r_n)·g)] for the column g with entry 1 at n. Since U_(n+1) ⊆ U_n, g·U_(n+1) ⊆ ∏_(i≤n) U_i. (a) with card ι = n + 1 and card ι′ = 1 adds rank U_(n+1)·log abs(x) + 3λ(2n + 3), and Σ_(k<n) λ(2k + 3) ≤ n·λ(2n + 1).
- (c) (b) with U_i = z_(i−R), r_0 = x^(−R) and n = 2R. Here U_0 = W has rank 1, and the layer-cake formula for the first moment (ContinuousRankLatticesAndFiltrations §8.1(b) with S = ⊤) gives m(z) = Σ_(−R<i≤R) rank z_i − R, so Σ_(1≤i≤2R) rank z_(i−R) = R + m(z). The bound is m(z)·log abs(x) + 6R·λ(4R + 1), and for R ≥ 1, 4R + 1 ≤ 5R and log(8R + 2) ≤ 4·log(2R) give 6R·λ(4R + 1) ≤ 120·R²·log(2R). For R = 0 both sides vanish.

*Needs:* 2.1, 2.4; ContinuousRankLatticesAndFiltrations §§3.2 and 8.1.

**Checks.**

- *The coefficient of log abs(x) is sharp.* For ι = ι′ = 1, t = g = (1), S = V = W and x = q, (a) bounds δ(W², [1 | q]), which is at least log abs(q) − 2·log 2 by 2.4, Checks. So rank V = 1 cannot be lowered.
- *R = 0.* z = const_0 has integer steps within 0, S₀ = W in one coordinate and t_0(x) = (1). Both sides of (c) are 0.
- *One step.* For z = 1_U, integer steps within 1, m(1_U) = rank U, and the formula Σ_(−1<i≤1) rank z_i − 1 = (1 + rank U) − 1 agrees.

(AAC26, MDD/Row.lean, with 4λ and 160·R², and MDD/FromColsHS.lean for the two lemmas behind the step.) The constants 3λ and 120·R² are this roadmap's, by the same route.

### Examples

The scalar (q) with δ(W, (q)) = log abs(q); the rational scalar 1/2 with δ_ℚ = −log 2; the column (q, 1)ᵀ with δ = −deg(L_q); the block [1 | q] on W², whose defect lies within 2·log 2 of log abs(q); the linear forms m_p; row towers of a filtration with integer steps.

### Dependencies

2.1 uses ArakelovDegreesOnArithmeticGaussianGeometries §§1.4, 2.1 and 2.2, ArithmeticGaussianGeometriesPartII §5.3, EntropyProfilesAndGaussianModelsPartII §5.2 on the mixed alphabet and the Conventions of ArakelovDegreesOnArithmeticGaussianGeometries on every coordinate alphabet, ContinuousRankLatticesAndFiltrations §§9.2, 9.4 and 10.2 and Mathlib, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 2.2 uses 2.1 and ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 2.3 uses 2.1, 2.2, ContinuousRankLatticesAndFiltrations §10.2 and Mathlib. 2.4 uses 2.1 and 2.2, ArakelovDegreesOnArithmeticGaussianGeometries §§1.1, 1.2, 1.4 and 2.2, ArithmeticGaussianGeometriesPartII §3.2, ArithmeticGaussianGeometries §2.1, ContinuousRankLatticesAndFiltrations §10.2 and Mathlib, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 2.5 uses ArakelovDegreesOnArithmeticGaussianGeometries §§1.4 and 2.1, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 2.6 uses 2.1 and 2.3, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 2.7 uses 2.1 and 2.4 and ContinuousRankLatticesAndFiltrations §§3.2 and 8.1.

## Layer 3: Filtration heights and changes of integral structure

### 3.1 Filtration heights

For an fsg filtration y, define the *filtration height* D(y) = −∫ deg(y_a) da. Prove, for fsg y:

- (a) D(y) is finite, D(y) = −ID_deg(y) for the integrated degree of ContinuousRankLatticesAndFiltrations Layer 8, D(y) ≥ 0 and D(const_c) = 0.
- (b) D(shift_c(y)) = D(y), D(ξ·y) = ξ·D(y) for ξ ≥ 0, and D(g·y) = D(y) for g ∈ 𝒢.
- (c) D(1_S) = −deg S for step-generated S ∈ Sub(1).
- (d) For A ≥ 0, trunc_A(y) is fsg and D(trunc_A(y)) ≤ D(y).
- (e) For every δ > 0 some θ ∈ [0, δ) makes disc_(δ,θ)(y) fsg with D(disc_(δ,θ)(y)) ≤ D(y).
- (f) If y has integer steps within R ∈ ℕ, then D(y) = −Σ_(−R<i≤R) deg(y_i).

Route:

- (a) y is finite-step with step-generated values, deg ≤ 0 there by (D2), and deg W = deg 0 = 0 (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(a)). So the integrand is a step function, nonpositive and zero outside a bounded interval. With deg(⊤) = 0 the two integrals defining ID_deg add up to ∫ deg(y_a) da.
- (b) The substitutions a ↦ a − c and a ↦ a/ξ; 0·y = const_0. The action of g is levelwise and maps the step family onto itself (Conventions), and (D5) gives deg(g·S) = deg S.
- (c) 1_S takes the value S on (0, 1] and ⊤ or ⊥ elsewhere.
- (d) The truncation keeps the values of y on (−A, A] and replaces the others by ⊤ and ⊥, where deg vanishes; −deg ≥ 0 elsewhere.
- (e) 1.2(d) with χ = −deg, which vanishes at ⊤ and ⊥, gives ∫ −deg(disc_(δ,θ)(y)_a) da ≤ ∫ −deg(y_a) da for some θ, which is the claim; a discretisation takes values of y.
- (f) 1.2(c) with δ = 1, and for R = 0 directly.

*Needs:* 1.2; ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2, and its Conventions for the stability of the step family under 𝒢; EntropyProfilesAndGaussianModelsPartII §5.2 and ContinuousRankLatticesAndFiltrationsPartII §8.2, for the action of the Conventions; ContinuousRankLatticesAndFiltrations §§3.2, 3.3 and 8.1.

**Checks.**

- *Constants and steps.* D(1_W) = D(const_1) = 0. For a step subspace U, D(1_U) = −deg U lies in [0, h(rank U)] (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(c)).
- *Dilation by 0.* 0·y = const_0, and D(const_0) = 0 = 0·D(y).
- *Truncation can lower D.* For y = 1_U with U step-generated and deg U < 0, trunc_(1/2)(y) is ⊤ for a ≤ 0, U on (0, 1/2] and ⊥ after, so D(trunc_(1/2)(y)) = −deg(U)/2 < −deg U = D(y).
- *The offset in (e).* For the same y and δ = 2, θ = 0 gives the value y_0 = ⊤ on (−2, 0] and y_2 = ⊥ on (0, 2], so disc_(2,0)(y) = const_0 and D = 0 ≤ D(y). The offset θ = 1 gives the value y_1 = U on (−1, 1], so D(disc_(2,1)(y)) = −2·deg U > D(y). So (e) holds for some offset, not for every one, and the averaging in its route must be applied to −deg, whose integral the good offset lowers, not to deg.

(AAC26, MDD/ScalarColumnImage.lean for the definition, FH/MvPolynomialLog.lean and FH/StepBound.lean for (a)–(f).) Lean: `filtrationHeight`.

### 3.2 Local heights along a saturated realisation

Let A be a commutative ring, M a system of mass 1 over an A-algebra, read over A (ArithmeticGaussianGeometriesPartII §1.1), T a closed system over A, r a saturated realisation of M in T (ArithmeticGaussianGeometries §2.1), and n a one-coordinate lattice of T. For S ∈ Sub_M(ι) put h_r(S, n) = h(r(S), n), the local height of the pure subspace r(S) (LatticeSystemsWithRealScalingAndPlaces §13.1), and let ldef_r and jdef_r be the image and join defects of r, defined in the opening of ArakelovDegreesOnArithmeticGaussianGeometries Layer 1 and in its §1.2(b). Prove:

- (a) h_r(S ⊕ S′, n) = h_r(S, n) + h_r(S′, n) and h_r(∏_j S_j, n) = Σ_j h_r(S_j, n); h_r(0, n) = 0 and h_r(W^ι, n) = card ι·ind(n), which vanishes when ind n = 0.
- (b) For every κ × ι matrix t over A, h_r(S, n) ≤ h_r(S ∩ ker t, n) + h_r(tS, n) + ldef_r(t, S), in (−∞, ∞].
- (c) For S, S′ ∈ Sub_M(ι), h_r(S, n) + h_r(S′, n) − jdef_r(S, S′) ≤ h_r(S + S′, n) + h_r(S ∩ S′, n), in [−∞, ∞).
- (d) Let a group Γ act on T (LatticeSystemsWithRealScalingAndPlaces §8.1) and on M, with a_g(r(S)) = r(g·S). Then h_r(g·S, a_g(n)) = h_r(S, n).

Route:

- (a) r(S ⊕ S′) = r(S) ⊕ r(S′) by (R2), products are relabelled direct sums, r(0) = 0 and r(W^ι) = o^ι (ArithmeticGaussianGeometries §2.1(a), (d)); then LatticeSystemsWithRealScalingAndPlaces §13.2(a), (c), with relabellings by LatticeSystemsWithRealScalingAndPlaces §13.3(c).
- (b) If ldef_r(t, S) = ∞ there is nothing to prove. Otherwise apply LatticeSystemsWithRealScalingAndPlaces §13.3(b) to r(S), t and the pure subspace r(tS) ⊇ t·r(S) (R4), with r(S) ∩ ker t = r(S ∩ ker t) (ArithmeticGaussianGeometries §2.1(a)).
- (c) If jdef_r(S, S′) = ∞ there is nothing to prove. Otherwise apply LatticeSystemsWithRealScalingAndPlaces §13.3(a) to r(S), r(S′) and r(S + S′) ⊇ r(S) + r(S′), with r(S ∩ S′) = r(S) ∩ r(S′).
- (d) a_g is an order automorphism of the closed subspaces preserving rel, ind, purity and every scale_t (LatticeSystemsWithRealScalingAndPlaces §8.1), and the bracket of LatticeSystemsWithRealScalingAndPlaces §13.1 is built from ∩, scale and rel; so h(a_g(C), a_g(n)) = h(C, n).

*Needs:* ArithmeticGaussianGeometriesPartII §1.1; ArithmeticGaussianGeometries §2.1; ArakelovDegreesOnArithmeticGaussianGeometries §§1.1 and 1.2; LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1, 13.2 and 13.3.

**Checks.**

- *The unit lattice.* h_r(W, n) = ind(n); for n = shift_c(o), h_r(W, n) = c. So h_r(W, n) = 0 needs ind n = 0.
- *Identity and zero maps.* In (b), t = 1 gives ldef_r(1, S) = 0 and h_r(S, n) ≤ h_r(0, n) + h_r(S, n); t = 0 gives tS = 0, S ∩ ker t = S and ldef_r(0, S) = 0.
- *Nested subspaces.* In (c), S ⊆ S′ gives jdef_r(S, S′) = 0 (ArakelovDegreesOnArithmeticGaussianGeometries §1.2(b)), S + S′ = S′ and S ∩ S′ = S, and (c) is an equality.

(AAC26, FH/BoundedDegree.lean and FH/MvPolynomialLog.lean, for the realisations of an arithmetic Gaussian geometry.) The statements for every saturated realisation are this roadmap's, so that each one-prime form can be applied wherever such a realisation occurs.

### 3.3 Changes of integral structure

A *change of integral structure* ν of 𝔄 consists of a finite set supp ν of primes and, for every prime ℓ, a point n_ℓ ∈ X_ℓ with ind n_ℓ = 0. The *trivial change* has empty support and n_ℓ = o_ℓ. For g ∈ 𝒢, g·ν has the same support and the points g·n_ℓ, through the action of 𝒢 on X_ℓ by isometries fixing o_ℓ and preserving ind (LatticeSystemsWithRealScalingAndPlaces §8.2, with (A12)). Define, for step-generated S and fsg y,

    deg_ν(S) = deg S + Σ_(ℓ ∈ supp ν) log ℓ·h_(r_ℓ)(S, n_ℓ),
    D_ν(y) = D(y) − Σ_(ℓ ∈ supp ν) log ℓ·b^ℓ_y(n_ℓ).

Prove:

- (a) D_ν(y) = −∫ deg_ν(y_a) da for fsg y.
- (b) deg_ν(S ⊕ S′) = deg_ν S + deg_ν S′; deg_ν(∏_j U_j) = Σ_j deg_ν U_j for step-generated U_j ∈ Sub(1); deg_ν(0) = deg_ν(W^ι) = 0.
- (c) For the trivial change, deg_ν = deg and D_ν = D.
- (d) If y has integer steps within R ∈ ℕ, then D_ν(y) = −Σ_(−R<i≤R) deg_ν(y_i).

Route:

- (a) At each ℓ ∈ supp ν the place at ℓ realises Sub(1) through r_ℓ ((A3), (A7)), and y is finite-step, so b^ℓ_y(n_ℓ) = ∫ h_(r_ℓ)(y_β, n_ℓ) dβ (LatticeSystemsWithRealScalingAndPlaces §13.5). Add 3.1.
- (b) 3.2(a), (D3), and ArakelovDegreesOnArithmeticGaussianGeometries §2.2(a), (b).
- (c) h(C, o) = 0 (LatticeSystemsWithRealScalingAndPlaces §13.2(a)).
- (d) 1.2(c), since deg_ν vanishes at W and 0 by (b).

*Needs:* 1.2, 3.1, 3.2; ArithmeticGaussianGeometriesPartII §5.1; ArakelovDegreesOnArithmeticGaussianGeometries §2.2; LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2 and 13.5.

**Checks.**

- *The trivial change* gives back deg and D.
- *Index 0 is needed.* If n_ℓ = shift_c(o_ℓ) with c ≠ 0 were allowed, deg_ν(W) = c·log ℓ ≠ 0 and the constant filtrations would have D_ν(const_0) = 0 but deg_ν(W) ≠ 0, so (a) would fail through the contribution of a ≤ 0.

(AAC26, MDD/ScalarColumnImage.lean for the definitions, FH/MvPolynomialLog.lean for (a), (b) and (d).) Lean: `changedFiltrationHeight`.

### 3.4 The image inequality, equivariance and the pairing bound

Let ν be a change of integral structure. Prove:

- (a) For an integer κ × ι matrix t, step-generated S ∈ Sub(ι) and a finite set s of primes disjoint from supp ν:

      deg_ν S − deg_ν(S ∩ ker t) − deg_ν(tS) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(t, S) ≤ δ(S, t).

- (b) deg_(g·ν)(g·S) = deg_ν(S) and D_(g·ν)(g·y) = D_ν(y) for g ∈ 𝒢, step-generated S and fsg y.
- (c) −D_ν(y) ≤ (Σ_(ℓ ∈ supp ν) log ℓ·d(n_ℓ, o_ℓ))·‖y°‖ for fsg y.
- (d) (D(y) − D_ν(y)) − (D(z) − D_ν(z)) ≤ (Σ_(ℓ ∈ supp ν) log ℓ·d(n_ℓ, o_ℓ))·d(y°, z°) for fsg y, z.

Route:

- (a) ldef_ℓ(t, S) < ∞ for every ℓ by (D1). Apply 3.2(b) at each ℓ ∈ supp ν and multiply by log ℓ ≥ 0. The defects at the primes of supp ν and of s together are at most gdef(t, S), because the two sets are disjoint and every ldef_ℓ ≥ 0. Add the terms of deg.
- (b) (D5), 3.1(b), 3.2(d) with (A12) and (A13), and b^ℓ_(g·y)(g·n) = b^ℓ_y(n) (ArithmeticGaussianGeometriesPartII §5.2(a)).
- (c) D(y) ≥ 0 by 3.1(a). b^ℓ_y(o_ℓ) = 0 and b^ℓ_y is ‖y°‖-Lipschitz (LatticeSystemsWithRealScalingAndPlaces §12.3(a), (b)).
- (d) LatticeSystemsWithRealScalingAndPlaces §12.3(c) with n′ = o_ℓ.

*Needs:* 2.1, 3.1, 3.2, 3.3; ArakelovDegreesOnArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §§5.1 and 5.2; LatticeSystemsWithRealScalingAndPlaces §12.3.

**Checks.**

- *The trivial change.* (a) reads Σ_(ℓ∈s) log ℓ·ldef_ℓ(t, S) ≤ gdef(t, S), and (c) reads −D(y) ≤ 0.
- *Constants.* For y = const_c, ‖y°‖ = 0 and b^ℓ_(const_c) = 0, so both sides of (c) vanish.
- *Shifts.* For z = shift_c(y), z° = y°, and D and D_ν do not change under shifts (3.1(b), LatticeSystemsWithRealScalingAndPlaces §12.3(a)), so both sides of (d) vanish.

(AAC26, FH/MvPolynomialLog.lean for (a), FH/PsiLeSupp.lean for (b) and (d), FH/BoundedDegree.lean for (c).)

### Examples

The trivial change; D(1_U) = −deg U for a step subspace U; changes supported at one prime ℓ with n_ℓ fixed by a subgroup of 𝒢, as in Layer 7.

### Dependencies

3.1 uses 1.2, ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2 and its Conventions, EntropyProfilesAndGaussianModelsPartII §5.2, ContinuousRankLatticesAndFiltrationsPartII §8.2 and ContinuousRankLatticesAndFiltrations §§3.2, 3.3 and 8.1. 3.2 uses ArithmeticGaussianGeometriesPartII §1.1, ArithmeticGaussianGeometries §2.1, ArakelovDegreesOnArithmeticGaussianGeometries §§1.1 and 1.2 and LatticeSystemsWithRealScalingAndPlaces §§8.1, 13.1, 13.2 and 13.3. 3.3 uses 1.2, 3.1, 3.2, ArithmeticGaussianGeometriesPartII §5.1, ArakelovDegreesOnArithmeticGaussianGeometries §2.2 and LatticeSystemsWithRealScalingAndPlaces §§8.2, 13.2 and 13.5. 3.4 uses 2.1, 3.1–3.3, ArakelovDegreesOnArithmeticGaussianGeometries §2.1, ArithmeticGaussianGeometriesPartII §§5.1 and 5.2 and LatticeSystemsWithRealScalingAndPlaces §12.3.

## Layer 4: Preimages

Throughout, Λ ∈ Sub(κ) is step-generated, t is an integer κ × ι matrix, E = [t | −1] : W^(ι⊔κ) → W^κ, X = W^ι ⊕ Λ and Γ = X ∩ ker E. Then EX = tW^ι + Λ, and Γ = {(x, tx) : tx ∈ Λ} projects bijectively onto t⁻¹Λ under [1 | 0].

### 4.1 The degree of a preimage

If every abs(t_ki) ≤ N for a real N ≥ 1, ν is a change of integral structure and s is a finite set of primes disjoint from supp ν, then

    deg_ν(Λ) − deg_ν(tW^ι + Λ) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(E, X) − card κ·log N − 3λ(card ι + 2·card κ) ≤ deg_ν(t⁻¹Λ).

The statement concerns the whole preimage; no element of small size is produced.

Route:

- 3.4(a) for E on X gives deg_ν X − deg_ν Γ − deg_ν(EX) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(E, X) ≤ δ(X, E), with deg_ν X = deg_ν Λ by 3.3(b).
- 2.3(a) for E, whose entries are at most N because N ≥ 1, gives δ(X, E) ≤ rank(EX)·log N + 2λ(card ι + 2·card κ) ≤ card κ·log N + 2λ(card ι + 2·card κ).
- 3.4(a) for [1 | 0] on Γ, with s empty, Γ ∩ ker[1 | 0] = 0 and [1 | 0]Γ = t⁻¹Λ, together with 2.2(b), gives deg_ν Γ ≤ deg_ν(t⁻¹Λ) + (card ι + card κ)·log 2 ≤ deg_ν(t⁻¹Λ) + λ(card ι + 2·card κ).

*Needs:* 2.2, 2.3, 3.3, 3.4.

**Checks.**

- *Λ = W^κ.* Then tW^ι + Λ = W^κ, t⁻¹Λ = W^ι and every deg_ν term vanishes. ldef_ℓ(E, W^(ι⊔κ)) = 0, since E·o_ℓ^(ι⊔κ) = o_ℓ^κ = r_ℓ(W^κ). The claim reads −card κ·log N − 3λ(card ι + 2·card κ) ≤ 0.
- *t = 0.* Then tW^ι + Λ = Λ, t⁻¹Λ = W^ι and ldef_ℓ([0 | −1], W^ι ⊕ Λ) = rel_ℓ(r_ℓ(Λ), −r_ℓ(Λ)) = 0, so the claim reads −card κ·log N − 3λ ≤ 0.

(AAC26, FH/PowLeAdd.lean for the statement, FH/Swap.lean for the bounds on the block projections that the route uses.)

### 4.2 The rank jump of a preimage under reduction

For every prime P, rank(t̄⁻¹ red_P(Λ)) − rank(t⁻¹Λ) ≤ ldef_P(E, X), the first rank taken in N_P.

Route:

- red_P(X) = W^ι ⊕ red_P(Λ) by (N4) and ArithmeticGaussianGeometriesPartII §4.1(a), and Ē·red_P(X) ⊆ red_P(EX) with rel_(N_P)(red_P(EX), Ē·red_P(X)) ≤ ldef_P(E, X) by (N5).
- The injective matrix [1; t] carries t⁻¹Λ onto Γ and t̄⁻¹ red_P(Λ) onto red_P(X) ∩ ker Ē, so these pairs have equal ranks.
- Rank–nullity in M and in N_P (ContinuousRankLatticesAndFiltrations §10.2), with rank red_P(Y) = rank Y (N1), gives rank(t̄⁻¹ red_P Λ) − rank(t⁻¹Λ) = rank red_P(EX) − rank(Ē·red_P X), which is the relative size above, since Ē·red_P(X) ⊆ red_P(EX).

*Needs:* ArithmeticGaussianGeometriesPartII §§4.1 and 5.3; ContinuousRankLatticesAndFiltrations §10.2.

**Checks.**

- *t = 0 or Λ = W^κ.* Both preimages are W^ι, and the claim reads 0 ≤ ldef_P(E, X).
- *A jump.* In one coordinate let Λ = 0 and t = (q) with P dividing q ≠ 0. Then t⁻¹Λ = 0, while t̄ = 0 over F̄_P and t̄⁻¹ red_P(0) is the whole one-coordinate space of N_P, of rank 1, so the left side is 1. On the right, EX = qW = W and E·r_P(W ⊕ 0) = q·o_P = scale_(v_P(q))(o_P) by (A5), so ldef_P(E, X) = v_P(q) ≥ 1.

(AAC26, FH/PowLeAdd.lean.)

### Examples

The preimage of W^κ, where the bound is −card κ·log N − 3λ ≤ 0; the scalar q with P dividing q, whose preimage of 0 jumps from rank 0 to rank 1 under reduction at P.

### Dependencies

4.1 uses 2.2, 2.3, 3.3 and 3.4. 4.2 uses ArithmeticGaussianGeometriesPartII §§4.1 and 5.3 and ContinuousRankLatticesAndFiltrations §10.2.

## Layer 5: The Gaussian step estimate

### 5.1 Riemann sums of unimodal functions

Let f : ℝ → [0, ∞) be integrable, increasing on (−∞, m] and decreasing on [m, ∞). Then δ·Σ_(k∈ℤ) f(θ + kδ) ≤ ∫ f + δ·f(m) for every δ > 0 and θ ∈ ℝ.

Route: write a_k = θ + kδ, and let a be the grid point with a ≤ m < a + δ.

- *Away from m.* For a_k ≤ a − δ, f increases on [a_k, a_k + δ] ⊆ (−∞, m], so δ·f(a_k) is at most the integral of f over [a_k, a_k + δ]. For a_k ≥ a + 2δ, f decreases on [a_k − δ, a_k] ⊆ (m, ∞), so δ·f(a_k) is at most the integral over [a_k − δ, a_k] (Mathlib `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral` after rescaling to unit step, on finite ranges, then monotone convergence).
- *The two points around m.* The cell [a, a + δ] contains m, and its two ends are bounded together. Since f ≥ f(a) on [a, m] and f ≥ f(a + δ) on [m, a + δ], the integral of f over [a, a + δ] is at least (m − a)·f(a) + (a + δ − m)·f(a + δ). With f(a), f(a + δ) ≤ f(m) this gives δ·(f(a) + f(a + δ)) ≤ ∫ of f over [a, a + δ] + δ·f(m).
- The intervals used cover ℝ and meet only at their ends, so the bounds add up to the claim.

*Needs:* Mathlib `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`.

**Checks.**

- *The extra term is needed.* For the tent f(b) = max(0, 1 − 2·abs(b)/η) of height 1 and width η < 1, with δ = 1 and θ = 0, the sum is f(0) = 1 while ∫ f = η/2. So the claim reads 1 ≤ η/2 + 1, and without the term δ·f(m) it would fail. The grid point 0 = m is bounded by neither neighbouring cell: δ·f(0) = 1 exceeds the integral η/4 of f over [−1, 0] and over [0, 1]. The route bounds the two points 0 and 1 together, by η/4 + 1.
- *The constant is attained.* For f the indicator of [−1/2, 1/2], with m = 0, δ = 1 and θ = 1/2, the grid points ±1/2 give the sum 2 = ∫ f + f(0). Both points next to m carry the full value f(m), so no smaller multiple of δ·f(m) suffices.

(Standard; AAC26, LDP/PrimeWeightedDegrees/HpSumLeSum2.lean, uses a coarser bound.) This section belongs with the comparison of sums and integrals in Mathlib; it is stated here in a section of its own.

### 5.2 The Gaussian step estimate

For every finitely supported filtration x (EntropyProfilesAndGaussianModels §§4.1, 4.3), of norm ‖x‖ (EntropyProfilesAndGaussianModels §5.4), every δ > 0, θ ∈ ℝ and A ≥ 0, let T = trunc_A(disc_(δ,θ)(F x)). Prove:

- (a) T is fsg.
- (b) D(T) ≤ κ·‖x‖ + δ·log 2.
- (c) log 2 ≤ κ ≤ 2·log 2 + 4·3^(1/2). Consequently D(T) ≤ C·(‖x‖ + δ) for every C ≥ κ, in particular for every C ≥ (3 + 4·3^(1/2))·π ≈ 31.19.

Route:

- (a) The discretisation takes the values (F x)_(θ+kδ), which are step subspaces, and the truncation adds W and 0. Only finitely many cells meet (−A, A].
- (b) Put σ = ‖x‖. Then ‖F x‖ = σ and rank((F x)_b) = P(σZ ≥ b) for every b: the clause (chain) of the Gaussian geometry of 𝔄 is the Gaussian chain law for the finitely supported filtrations, which satisfy the closure conditions, so EntropyProfilesAndGaussianModels §§8.5 and 10.3 apply on every coordinate alphabet (on the mixed alphabet this is EntropyProfilesAndGaussianModelsPartII §5.3(a)).
  - By (D6), −deg U ≤ h(rank U) on step subspaces, and deg vanishes at W and 0. On the cell of θ + kδ the value of T is ⊤, ⊥ or (F x)_(θ+kδ). So D(T) ≤ δ·Σ_k φ(θ + kδ) with φ(b) = h(P(σZ ≥ b)).
  - If σ = 0, φ ≡ 0. If σ > 0, b ↦ P(σZ ≥ b) decreases from 1 to 0 and equals 1/2 at 0, and h increases on [0, 1/2] and decreases on [1/2, 1] (Mathlib `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`). So φ is unimodal with maximum h(1/2) = log 2 at 0.
  - 5.1 gives D(T) ≤ ∫ φ + δ·log 2, and ∫ φ = σ·κ by the substitution b = σu.
- (c) P(Z ≥ −u) = 1 − P(Z ≥ u) and h(1 − q) = h(q) (Mathlib `Real.binEntropy_one_sub`), so κ = 2·∫_0^∞ h(P(Z ≥ u)) du.
  - *Upper bound.* On [0, 1], h ≤ log 2 (Mathlib `Real.binEntropy_le_log_two`). On [1, ∞), h(q) ≤ q·log(1/q) + q ≤ 2·q^(1/2), and Markov's inequality for Z⁴ (Mathlib `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`) with E[Z⁴] = 3 (Tau Ceti `TauCeti.Probability.integral_sub_pow_four_gaussianReal`) gives P(Z ≥ u) ≤ 3/u⁴. So ∫_1^∞ h(P(Z ≥ u)) du ≤ 2·3^(1/2)·∫_1^∞ u^(−2) du = 2·3^(1/2).
  - *Lower bound.* u ↦ h(P(Z ≥ u)) decreases on [0, ∞), so κ ≥ 2·h(P(Z ≥ 1)) ≈ 0.875 ≥ log 2.
  - Then κ·σ + δ·log 2 ≤ C·(σ + δ) for C ≥ κ, and 2·log 2 + 4·3^(1/2) ≈ 8.31 ≤ (3 + 4·3^(1/2))·π.

*Needs:* 3.1, 5.1; ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2; ArithmeticGaussianGeometriesPartII §5.1; EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5 and 10.3; EntropyProfilesAndGaussianModelsPartII §5.3 on the mixed alphabet; ContinuousRankLatticesAndFiltrations §3.3; Mathlib `ProbabilityTheory.gaussianReal`, `Real.binEntropy`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`, `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`; Tau Ceti `TauCeti.Probability.integral_sub_pow_four_gaussianReal`.

**Checks.**

- *Degenerate data.* For x = zero, F x = const_0 (EntropyProfilesAndGaussianModels §10.3), and disc_(δ,θ)(const_0) = const_c with c = θ − δ⌈θ/δ⌉ ∈ (−δ, 0]; so T = const_(max(c, −A)), which is const_0 exactly when θ is a multiple of δ or A = 0, and D(T) = 0. For δ = A = 1 and θ = 1/2, c = −1/2 and T = const_(−1/2). For A = 0, T = const_0 whatever x is.
- *The value of κ.* Numerically ∫_0^∞ h(P(Z ≥ u)) du ≈ 0.903, so κ ≈ 1.806, inside [log 2, 2·log 2 + 4·3^(1/2)] = [0.693, 8.31].
- *Scaling.* Replacing x by a path of norm 2σ doubles the main term κ·σ, as the substitution b = σu predicts, while the cell term δ·log 2 does not change.

(AAC26, MDD/ScalarColumnImage.lean for the statement, FH/GaussianReal.lean for h ≤ 2·q^(1/2) and the fourth-moment bound, LDP/PrimeWeightedDegrees/HpSumLeSum2.lean for the bound with (3 + 4·3^(1/2))·π, BSF/DoubleFactorialLePow.lean for the even moments of the standard Gaussian law by double factorials.) The bound with κ is this roadmap's, by the same route with the integral in place of a pointwise bound. Lean: `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_trunc_disc_le` states (a) and (b).

### Examples

The path zero, whose T is a constant filtration with D(T) = 0; paths of norm σ, whose steps have ranks P(σZ ≥ b) and whose estimate is κ·σ + δ·log 2.

### Dependencies

5.1 uses Mathlib. 5.2 uses 3.1 and 5.1, ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2, ArithmeticGaussianGeometriesPartII §5.1, EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.4, 8.5 and 10.3, EntropyProfilesAndGaussianModelsPartII §5.3 on the mixed alphabet, ContinuousRankLatticesAndFiltrations §3.3, Mathlib and Tau Ceti.

## Layer 6: The box-sum inequality

### 6.1 Box defects

For L² filtrations y, z of Sub(1) and a prime ℓ, define the integrand ι_ℓ(c) ∈ [0, ∞] at c ∈ ℝ as the infimum, over finite sets s ⊆ ℝ, of rel_ℓ(r_ℓ((y ⊞ z)_c), ⨆_(a∈s) r_ℓ(y_a ∩ z_(c−a))), with the empty join 0, and the *box defect* sci_ℓ(y, z) = ∫ ι_ℓ(c) dc ∈ [0, ∞]. Prove:

- (a) *Grid values.* For 0 < δ ≤ R, fsg y, z on the grid (δ, R) and r = ⌊R/δ⌋: ι_ℓ is constant on each cell ((i − 1)δ, iδ], where it equals rel_ℓ(r_ℓ((y ⊞ z)_(iδ)), ⨆_(−r≤j≤r) r_ℓ(y_(jδ) ∩ z_((i−j)δ))), and it vanishes outside (−2rδ, 2rδ]. So sci_ℓ(y, z) = δ·Σ_(−2r<i≤2r) ι_ℓ(iδ).
- (b) *Pairs.* For step-generated S, S′ ∈ Sub(1) and closed K ⊆ r_ℓ(S), K′ ⊆ r_ℓ(S′) in T_ℓ:

      rel_ℓ(r_ℓ(S + S′), K + K′) + rel_ℓ(r_ℓ(S ∩ S′), K ∩ K′) = rel_ℓ(r_ℓ(S), K) + rel_ℓ(r_ℓ(S′), K′) + jdef_ℓ(S, S′)  in [0, ∞].

  Call (S, (K_ℓ)_ℓ) a *valued pair* if S ∈ Sub(1) is step-generated, each K_ℓ ⊆ r_ℓ(S) is closed in one coordinate of T_ℓ, and Σ_ℓ log ℓ·rel_ℓ(r_ℓ(S), K_ℓ) < ∞. The valued pairs form a sublattice, containing (0, (0)_ℓ), of the modular lattice Sub(1) × ∏_ℓ C_ℓ(1), where C_ℓ(1) is the lattice of closed subspaces of T_ℓ in one coordinate.
- (c) *Finiteness.* For y, z as in (a), Σ_ℓ log ℓ·ι_ℓ(iδ) < ∞ for every i. Hence every sci_ℓ(y, z) is finite, Σ_ℓ log ℓ·sci_ℓ(y, z) < ∞, and Σ_ℓ w_ℓ·sci_ℓ(y, z) converges absolutely for real weights with abs(w_ℓ) ≤ c′·log ℓ.
- (d) sci_ℓ(shift_c(y), shift_(c′)(z)) = sci_ℓ(y, z) and sci_ℓ(ξ·y, ξ·z) = ξ·sci_ℓ(y, z) for ξ ≥ 0.

Route:

- (a) By 1.2(b), (y ⊞ z)_c = (y ⊞ z)_(iδ) on the cell. Each y_a ∩ z_(c−a) lies below some y_(jδ) ∩ z_((i−j)δ) with −r ≤ j ≤ r, as in the route of 1.2(b), and r_ℓ is monotone, so every finite join lies below J_i = ⨆_(−r≤j≤r) r_ℓ(y_(jδ) ∩ z_((i−j)δ)), which a suitable finite set attains. rel_ℓ decreases in its second argument (ContinuousRankLatticesAndFiltrations §10.1), so the infimum is rel_ℓ(r_ℓ((y ⊞ z)_(iδ)), J_i). For i ≤ −2r the term j = −r is r_ℓ(W) = o_ℓ, and for i > 2r the first argument is r_ℓ(0) = 0.
- (b) Axiom (iii) of ContinuousRankLatticesAndFiltrations §10.1 along K + K′ ⊆ r_ℓ(S) + r_ℓ(S′) ⊆ r_ℓ(S + S′) splits off rel_ℓ(r_ℓ(S + S′), r_ℓ(S) + r_ℓ(S′)) = jdef_ℓ(S, S′). The rank–nullity identity for nested subspaces (LatticeSystemsWithRealScalingAndPlaces §3.3(a)) for D = K ⊕ K′ ⊆ Y = r_ℓ(S) ⊕ r_ℓ(S′) and p = [1 | 1] gives rel(Y, D) = rel(r_ℓ S + r_ℓ S′, K + K′) + rel(r_ℓ S ∩ r_ℓ S′, K ∩ K′), through the inclusion x ↦ (x, −x), which has a left inverse; rel(Y, D) splits over the direct sum by the same identity for the projection. Finally r_ℓ(S ∩ S′) = r_ℓ(S) ∩ r_ℓ(S′) (ArithmeticGaussianGeometries §2.1(a)). For the sublattice: joins of valued pairs are valued because jdef(S, S′) < ∞ by (D1) for [1 | 1], meets because the meet term is bounded by the right side. Sub(1) and C_ℓ(1) are modular, as sublattices of lattices of submodules closed under + and ∩ (ContinuousRankLatticesAndFiltrations §9.1, LatticeSystemsWithRealScalingAndPlaces §4.1).
- (c) Every (S, (r_ℓ(S))_ℓ) is a valued pair, and in the product lattice the meet of two of them is (S ∩ S′, (r_ℓ(S ∩ S′))_ℓ). So (⨆_j (y_(jδ) ∩ z_((i−j)δ)), (J_i)_ℓ) is a join of valued pairs, hence valued by (b), and its value of Σ_ℓ log ℓ·rel_ℓ is Σ_ℓ log ℓ·ι_ℓ(iδ). Then (a).
- (d) (shift_c y) ⊞ (shift_(c′) z) = shift_(c+c′)(y ⊞ z) (ContinuousRankLatticesAndFiltrations §7.2(a)), and the substitution a ↦ a − c in the finite sets shows that the integrand of the shifted pair at γ is ι_ℓ(γ − c − c′). For ξ > 0 the integrand of (ξ·y, ξ·z) at ξγ is ι_ℓ(γ). For ξ = 0 both filtrations become const_0, whose integrand vanishes.

*Needs:* 1.2; ArakelovDegreesOnArithmeticGaussianGeometries §§1.2, 1.4 and 2.1; ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §5.1; LatticeSystemsWithRealScalingAndPlaces §§3.3 and 4.1; ContinuousRankLatticesAndFiltrations §§7.2, 9.1 and 10.1; Mathlib `IsModularLattice`.

**Checks.**

- *Constants.* For y = z = const_0, every integrand vanishes, so sci_ℓ = 0.
- *Nested pairs.* In (b) with S ⊆ S′, K = r_ℓ(S) and K′ = r_ℓ(S′), every term vanishes.
- *An exact realisation.* If r_ℓ(S + S′) = r_ℓ(S) + r_ℓ(S′) for all step-generated S, S′, then jdef_ℓ = 0, the join J_i equals r_ℓ((y ⊞ z)_(iδ)) by (a) and 1.2(b), and sci_ℓ(y, z) = 0.

(AAC26, MDD/ScalarColumnImage.lean for the definition, MDD/DivRightStep.lean for (a), (c) and (d), MDD/WordSupInfLeAssocOfLe.lean for (b) and the sublattice.) Lean: `boxDefect`, at one realisation; sci_ℓ is its value at r_ℓ.

### 6.2 The general form and the grid form

Let 0 < δ ≤ R, y and z fsg on the grid (δ, R), r = ⌊R/δ⌋, χ : Sub(1) → ℝ with χ(0) = 0, real weights (w_ℓ) with abs(w_ℓ) ≤ c′·log ℓ for a constant c′, and e ≥ 0. Suppose

    χ(S) + χ(S′) + Σ_ℓ w_ℓ·jdef_ℓ(S, S′) − e ≤ χ(S + S′) + χ(S ∩ S′)

for all step-generated S, S′ ∈ Sub(1). Prove:

- (a) *Grid form.* δ·Σ_(−r<i≤r) (χ(y_(iδ)) + χ(z_(iδ))) + Σ_ℓ w_ℓ·sci_ℓ(y, z) − 24·R·log(2R/δ)·e ≤ δ·Σ_(−2r<i≤2r) χ((y ⊞ z)_(iδ)).
- (b) *General form.* If moreover χ(W) = 0, then ∫ χ(y_a) da + ∫ χ(z_a) da + Σ_ℓ w_ℓ·sci_ℓ(y, z) − 24·R·log(2R/δ)·e ≤ ∫ χ((y ⊞ z)_a) da.

Route:

- On the valued pairs put χ̃(S, (K_ℓ)_ℓ) = χ(S) − Σ_ℓ w_ℓ·rel_ℓ(r_ℓ(S), K_ℓ), an absolutely convergent sum, and χ̃ = 0 on the other pairs. By 6.1(b), χ̃(a) + χ̃(b) − e ≤ χ̃(a ⊔ b) + χ̃(a ⊓ b) for valued pairs a, b is exactly the hypothesis for their first components. So χ̃ is supermodular up to e on the sublattice of valued pairs, which contains the least pair, where χ̃ = 0.
- Apply 1.1 to χ̃ with Y_j = (y_(jδ), (r_ℓ(y_(jδ)))_ℓ) and Z_j = (z_(jδ), (r_ℓ(z_(jδ)))_ℓ). These are decreasing valued pairs with Y_(−r) = Z_(−r) = (W, (o_ℓ)_ℓ) and Y_j = Z_j = 0 for j > r (1.2(a)), and χ̃(Y_j) = χ(y_(jδ)). By 1.2(b) and 6.1(a), χ̃((Y ⋆ Z)_i) = χ((y ⊞ z)_(iδ)) − Σ_ℓ w_ℓ·ι_ℓ(iδ). Move these terms to the left, multiply by δ and exchange the sums over i and ℓ by absolute convergence (6.1(c)).
- Take q least with 2r ≤ 2^q. Then 2^q < 4r ≤ 4R/δ and q + 1 < 3 + log₂(R/δ), which give δ·2^q·(q + 1) ≤ 24·R·log(2R/δ).
- (b) y and z are on the grid (δ, rδ) and y ⊞ z on the grid (δ, 2rδ) (1.2(a), (b)), so 1.2(c) turns the sums of (a) into the integrals.

*Needs:* 1.1, 1.2, 6.1; ArithmeticGaussianGeometries §2.1; and ContinuousRankLatticesAndFiltrations §8.2 in a Check.

**Checks.**

- *Constants.* For y = z = const_0 every term vanishes except the error, and the claim reads −24·R·log(2R/δ)·e ≤ 0.
- *One cell.* For R = δ the error is 24·δ·log 2·e.
- *Exact supermodularity.* For e = 0 and all w_ℓ = 0, (b) is the superadditivity of integrated degrees, ContinuousRankLatticesAndFiltrations §8.2, for grid filtrations with values in the step family.
- *χ(W) = 0 is needed for (b).* χ ≡ 1 off 0 satisfies the hypothesis with e = 1 and all w_ℓ = 0, and (a) holds, but the integrals of (b) diverge over a ≤ −R.

(AAC26, MDD/WordSupInfLeAssocOfLe.lean for the grid form, MDD/MulLeLog.lean for the constant 24, FH/StepBound.lean for the general form.)

### 6.3 For the degree

For y, z as in 6.2 and every C ≥ 24·log 24 (≈ 76.27):

    D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ).

In particular the inequality holds for every C ≥ 96.

Route: 6.2(b) with χ = deg on Sub(1), which vanishes at 0 and W (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(a)), w_ℓ = log ℓ and e = log 24, the join inequality 2.5 with card ι = 1. Then D = −∫ deg (3.1), and R·log(2R/δ) ≥ R·log 2 > 0.

*Needs:* 2.5, 3.1, 6.2; ArakelovDegreesOnArithmeticGaussianGeometries §2.2.

**Checks.**

- *One cell.* For R = δ the right side is D(y) + D(z) + C·δ·log 2.
- *Constants.* 24·log 24 ≈ 76.27 < 96.

(AAC26, LDP/PrimeWeightedDegrees/HpSumLeSum2.lean, with 96.) The constant 24·log 24 is this roadmap's, from 2.5. Lean: `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.filtrationHeight_supConv_add_le`, which also states that Σ_ℓ log ℓ·sci_ℓ(y, z) is finite.

### 6.4 The local form and changed structures

- (a) *One prime.* Let A be a commutative ring, M a system of mass 1 read over A, T a closed system over A, and r a saturated realisation of M in T, with the place of LatticeSystemsWithRealScalingAndPlaces §12.2(a) for Sub_M(1) (B = X) and its pairing b. Let P ⊆ Sub_M(1) be a sublattice containing 0 and W with jdef_r(S, S′) < ∞ for S, S′ ∈ P, and define the box defect sci_r as in 6.1 with r in place of r_ℓ. For 0 < δ ≤ R, finite-step y, z on the grid (δ, R) with values in P and n ∈ X with ind n = 0, sci_r(y, z) is finite and

      b_y(n) + b_z(n) − sci_r(y, z) ≤ b_(y⊞z)(n).

- (b) For every change of integral structure ν of 𝔄, fsg y, z on the grid (δ, R) and C ≥ 24·log 24: D_ν(y ⊞ z) ≤ D_ν(y) + D_ν(z) + C·R·log(2R/δ).

Route:

- (a) Run the route of 6.2 at the single prime: the valued pairs are now (S, K) with S ∈ P, K ⊆ r(S) closed and rel(r(S), K) < ∞, which form a sublattice by the identity 6.1(b) at one prime; χ(S) = h_r(S, n) with the weight −1 and e = 0, where the hypothesis is 3.2(c). χ(0) = 0 and χ(W) = ind n = 0 (3.2(a)). The integrals are the pairings: ∫ h_r(y_a, n) da = b_y(n) for finite-step y (LatticeSystemsWithRealScalingAndPlaces §13.5), and y ⊞ z is finite-step by 1.2(b).
- (b) Apply (a) at each ℓ ∈ supp ν with P the step-generated subspaces of Sub(1), r = r_ℓ ((A7)) and n = n_ℓ; jdef_ℓ is finite there by (D1). Multiply by log ℓ, subtract from 6.3, and drop the nonnegative terms log ℓ·sci_ℓ(y, z) for ℓ ∉ supp ν.

*Needs:* 1.1, 1.2, 3.2, 3.3, 6.1, 6.2, 6.3; ArithmeticGaussianGeometriesPartII §5.1; LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5.

**Checks.**

- *An exact realisation.* If r(S + S′) = r(S) + r(S′) on P, then sci_r = 0, and (a) is the superadditivity b_y(n) + b_z(n) ≤ b_(y⊞z)(n).
- *The trivial change.* (b) is 6.3 without its box defects.
- *Constants.* For y = const_0, b_y = 0 and y ⊞ z = z, so (a) reads b_z(n) − sci_r(const_0, z) ≤ b_z(n).

(AAC26, FH/MvPolynomialLog.lean for (a) and (b), MDD/DivRightStep.lean.) The one-prime form for every saturated realisation is this roadmap's.

### Examples

const_0 ⊞ z = z with box defect 0; one-step filtrations of step subspaces on the grid (1, 1); exact realisations, where every box defect vanishes.

### Dependencies

6.1 uses 1.2, ArakelovDegreesOnArithmeticGaussianGeometries §§1.2, 1.4 and 2.1, ArithmeticGaussianGeometries §2.1, ArithmeticGaussianGeometriesPartII §5.1, LatticeSystemsWithRealScalingAndPlaces §§3.3 and 4.1, ContinuousRankLatticesAndFiltrations §§7.2, 9.1 and 10.1 and Mathlib. 6.2 uses 1.1, 1.2, 6.1 and ArithmeticGaussianGeometries §2.1, and ContinuousRankLatticesAndFiltrations §8.2 in a Check. 6.3 uses 2.5, 3.1, 6.2 and ArakelovDegreesOnArithmeticGaussianGeometries §2.2. 6.4 uses 1.1, 1.2, 3.2, 3.3 and 6.1–6.3, ArithmeticGaussianGeometriesPartII §5.1 and LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5.

## Layer 7: The invariance estimate

Throughout this layer the coordinate alphabet is *rich*: every size that occurs at some coordinate occurs at infinitely many. And 𝔄 has *constant invariant filtrations*: every L² filtration y of Sub(1) with g·y = y for all g ∈ 𝒢 is const_(m(y)). The mixed alphabet is rich (EntropyProfilesAndGaussianModels §1.1), and on it every arithmetic Gaussian geometry has constant invariant filtrations (ArithmeticGaussianGeometriesPartII §5.2(b)). Lean: `Alphabet.IsRich` and `Alphabet.HasConstantInvariantFiltrations`.

### 7.1 Coordinate subgroups and their fixed sets

For a finite set I of coordinates, let Fix(I) be the set of g ∈ 𝒢 such that g(ω) agrees with ω on I for every point ω of the sample space (Lean: `Alphabet.fixingRenamings`). Prove:

- (a) Fix(I) is a subgroup of 𝒢; Fix(∅) = 𝒢; I ⊆ J implies Fix(J) ⊆ Fix(I); every renaming on a finite set disjoint from I lies in Fix(I).
- (b) Let 𝒢 act by isometries on a Hadamard space X with a fixed point, write X_I for the fixed set of Fix(I) and P_I for the projection onto it. Each X_I is closed, convex and nonempty, and X_∅ is the fixed set of 𝒢. On a rich alphabet, P_I(X_J) ⊆ X_(I∩J) for all finite I and J. Consequently X_I ∩ X_J = X_(I∩J), and for finite J_1, …, J_m with m ≥ 1 and p ∈ X, d(p, P_(J_1∩⋯∩J_m)(p))² ≤ Σ_i d(p, P_(J_i)(p))².
- (c) If every g ∈ Fix(I) moves p ∈ X by at most ρ, then d(p, P_I(p)) ≤ ρ.

Route:

- (a) Agreement on I is an equivalence relation preserved by composition and inverses. A renaming on a set disjoint from I fixes the coordinates of I (EntropyProfilesAndGaussianModels §§2.1, 2.2(d)).
- (b) *Closed convex sets.* ContinuousRankLatticesAndFiltrationsPartII §2.3(a); each X_I contains the fixed point of 𝒢.
- (b) *Approximating subgroups.* Fix finite I, J and p ∈ X_J. For a finite set S of coordinates let H_S be the set of elements of Fix(I ∩ J) that are renamings on S ∖ (I ∖ J). H_S is a subgroup, increasing in S, and H_S ⊆ Fix(I): a renaming on S ∖ (I ∖ J) does not change the coordinates of I ∖ J, and Fix(I ∩ J) does not change those of I ∩ J. So X_I ⊆ K = ⋂_S X^(H_S), which is closed, convex and nonempty.
- (b) *Conjugation.* Let g ∈ Fix(I ∩ J) be a renaming on a finite set T, and S finite. On a rich alphabet, choose for each coordinate of I ∖ J a coordinate of the same size outside the finite set I ∪ J ∪ S ∪ T, distinct coordinates for distinct ones, which richness allows; let σ exchange each coordinate of I ∖ J with its choice and fix every other coordinate. Then σ is a size-preserving permutation of the coordinates that carries I ∖ J onto σ(I ∖ J), outside I ∪ J ∪ S ∪ T, maps σ(I ∖ J) back onto I ∖ J, and fixes every coordinate outside (I ∖ J) ∪ σ(I ∖ J). Its renaming s (EntropyProfilesAndGaussianModels §2.4(a)):
  - lies in Fix(J), since it moves only coordinates outside J;
  - commutes with H_S, since renamings on disjoint sets commute and s moves only the coordinates of (I ∖ J) ∪ σ(I ∖ J), which are outside S ∖ (I ∖ J);
  - conjugates g to s·g·s⁻¹, a renaming on σ(T), which is disjoint from I ∖ J, and an element of Fix(I ∩ J); so s·g·s⁻¹ ∈ H_(σ(T)).
- (b) *Limits.* Let q_S = P_(X^(H_S))(p). The sets X^(H_S) decrease along the directed family of finite S with intersection K, so q_S → q = P_K(p) (ContinuousRankLatticesAndFiltrationsPartII §2.1(b), for directed families). Since s commutes with H_S, it maps X^(H_S) onto itself, so s·q_S = P_(X^(H_S))(s·p) = q_S (ContinuousRankLatticesAndFiltrationsPartII §2.1(a)), as s·p = p. Since q ∈ K is fixed by s·g·s⁻¹, g·s⁻¹·q = s⁻¹·q, and d(g·q, q) ≤ 2·d(s·q, q) ≤ 4·d(q_S, q). Letting S grow, g·q = q. Every element of Fix(I ∩ J) is a renaming on some finite set, so q ∈ X_(I∩J) ⊆ X_I ⊆ K, and the nearest point of K to p is the nearest point of X_I: q = P_I(p).
- (b) *Consequences.* If p ∈ X_I ∩ X_J, then p = P_I(p) ∈ X_(I∩J), and the reverse inclusion is (a). The sum bound is 1.5(b) for the family I ↦ X_I.
- (c) Fix(I) has a fixed point within ρ of p (ContinuousRankLatticesAndFiltrationsPartII §2.3(b)), and P_I(p) is at least as close.

*Needs:* 1.5; EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2 and 2.4; ContinuousRankLatticesAndFiltrationsPartII §§2.1 and 2.3; Mathlib `Subgroup`.

**Checks.**

- *The binary alphabet.* Fix({0}) contains the flip of the coordinate 1 and not the flip of the coordinate 0.
- *Disjoint sets.* For I ∩ J = ∅, (b) gives X_I ∩ X_J = X_∅, the fixed set of 𝒢: a point fixed by the renamings that keep I and by those that keep J is fixed by all of 𝒢.
- *A trivial action.* For 𝒢 acting trivially, every X_I = X and every P_I is the identity, and the sum bound reads 0 ≤ 0.

(AAC26, PP/AIdentity.lean, PP/MvPolynomialIffMatrix.lean and PP/RenamingGroup.lean, on the mixed alphabet; FH/MetricSpaceMemElimFixData.lean for the sum bound of (b), on the mixed alphabet; CG/DistLePow.lean.) The statement on every rich alphabet is this roadmap's.

### 7.2 Approximate midpoint concavity

Let ν be a change of integral structure, δ > 0, r ≥ 1 an integer, R = rδ, Λ ≥ 0 and C ≥ 24·log 24. Let 𝓕 be the set of fsg filtrations on the grid (δ, R), and Ψ(y) = −D_ν(y) − (Λ/2)·‖y°‖² for y ∈ 𝓕. Prove: 𝓕 contains const_0 and is stable under 𝒢, and for all y, z ∈ 𝓕 some u ∈ 𝓕 satisfies

    (Ψ(y) + Ψ(z))/2 + Λ·d(y°, z°)²/8 − ε₀ ≤ Ψ(u),   ε₀ = C·R·log(2r)/2 + (3/2)·Λ·R·δ.

Route:

- *Stability.* g acts levelwise and maps the step family onto itself (Conventions).
- *The box sum.* w = y ⊞ z is on the grid (δ, 2R) (1.2(b)) and fsg, its values being joins of meets of step-generated subspaces. 6.4(b) gives D_ν(w) ≤ D_ν(y) + D_ν(z) + C·R·log(2r).
- *Halving.* The halves u₁, u₂ of w (1.3) are on the grid (δ, R) and fsg, D_ν(u₁) + D_ν(u₂) = D_ν(w) by 1.3(a) with χ = deg_ν (3.3(a), (b)), and ‖(u_k)°‖² ≤ (‖y°‖² + ‖z°‖²)/2 − d(y°, z°)²/4 + 3Rδ by 1.3(b), (c).
- Choose u among u₁, u₂ with −D_ν(u) ≥ −D_ν(w)/2, and add the two estimates.

*Needs:* 1.2, 1.3, 3.3, 6.4, and 6.3 in a Check; EntropyProfilesAndGaussianModelsPartII §5.2 and ContinuousRankLatticesAndFiltrationsPartII §8.2, for the action of the Conventions; the stability of the step family under 𝒢 in ArakelovDegreesOnArithmeticGaussianGeometries (Conventions).

**Checks.**

- *Constants.* For y = z = const_0 the halves are const_0, Ψ(const_0) = 0, and the claim reads −ε₀ ≤ 0.
- *The trivial change and Λ = 0.* The claim is −D(u) ≥ (−D(y) − D(z))/2 − C·R·log(2r)/2, which 6.3 and the halving identity give with u the better half.

(AAC26, FH/MaxLeRange.lean.)

### 7.3 The core statement

Let B ≥ 1 be an integer, I_0, …, I_(B−1) pairwise disjoint finite sets of coordinates, ν a change of integral structure, c a map from the primes to {0, …, B − 1} and a ≥ 0, such that:

- (i′) h·n_ℓ = n_ℓ for every ℓ ∈ supp ν and every h ∈ Fix(I_(c(ℓ)));
- (ii) Σ_(ℓ∈supp ν, c(ℓ)=i) d(n_ℓ, o_ℓ)·log ℓ ≤ a for every i < B.

Let δ, Λ, ε > 0, r ≥ 1 an integer, R = rδ, C ≥ 24·log 24, and ε ≥ C·R·log(2r)/2 + (3/2)·Λ·R·δ. Then for every fsg z on the grid (δ, R) there is t ≥ 0 with t² ≤ B·(2a/Λ + 8·(ε/Λ)^(1/2))² and

    −D_ν(z) ≤ (Λ/2)·‖z°‖² + ε + B·a·t.

Route: let 𝓕 be as in 7.2. For s ⊆ {0, …, B − 1}, let ν_s be ν restricted to the primes ℓ with c(ℓ) ∈ s, I_s = ⋃_(i∈s) I_i, and Ψ_s = −D_(ν_s) − (Λ/2)·‖(·)°‖² on 𝓕. Write s̄ = {0, …, B − 1}. The L² filtrations of Sub(1) form a Hadamard space (LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4) on which 𝒢 acts by isometries fixing every constant filtration (Conventions); put π(y) = y°.

- *Near-maximisers.* Each Ψ_s is midpoint-concave up to ε with defect Λ: by 7.2 for ν_s, and bounded above by (B·a)²/(2Λ), since −D_(ν_s)(y) ≤ B·a·‖y°‖ by 3.4(c) and (ii). Let y_s ∈ 𝓕 be as in 1.4(a).
- *Invariance.* For h ∈ Fix(I_s), (i′) gives h·ν_s = ν_s, so Ψ_s(h·y) = Ψ_s(y) by 3.4(b), with (h·y)° = h·y° and ‖(h·y)°‖ = ‖y°‖. By 1.4(b), every h ∈ Fix(I_s) moves y_s° by at most 4·(ε/Λ)^(1/2), so d(y_s°, P_(I_s)(y_s°)) ≤ 4·(ε/Λ)^(1/2) by 7.1(c).
- *Neighbours.* For i < B, Ψ_s̄ − Ψ_(s̄∖{i}) = Σ_(c(ℓ)=i) log ℓ·b^ℓ_y(n_ℓ), and by 3.4(d) and (ii) its differences between y and y′ are at most a·d(y°, y′°). 1.4(c) gives d(y_s̄°, y_(s̄∖{i})°) ≤ 2a/Λ + 4·(ε/Λ)^(1/2), and 1.5(a) gives d(y_s̄°, P_(I_(s̄∖{i}))(y_s̄°)) ≤ 2a/Λ + 8·(ε/Λ)^(1/2).
- *Assembly.* The sets I_(s̄∖{i}), i < B, have empty intersection, since the I_i are pairwise disjoint. 7.1(b) gives d(y_s̄°, P_∅(y_s̄°))² ≤ B·(2a/Λ + 8·(ε/Λ)^(1/2))². Put t = d(y_s̄°, P_∅(y_s̄°)). P_∅(y_s̄°) is fixed by 𝒢, hence a constant filtration const_γ, and d(y_s̄°, const_γ)² = ‖y_s̄°‖² + γ² ≥ ‖y_s̄°‖², because m(y_s̄°) = 0 (ContinuousRankLatticesAndFiltrations §5.1). So ‖y_s̄°‖ ≤ t.
- *Conclusion.* −D_ν(z) = Ψ_s̄(z) + (Λ/2)‖z°‖² ≤ Ψ_s̄(y_s̄) + ε + (Λ/2)‖z°‖², and Ψ_s̄(y_s̄) ≤ −D_ν(y_s̄) ≤ B·a·‖y_s̄°‖ ≤ B·a·t by 3.4(c) and (ii).

*Needs:* 1.4, 1.5, 3.4, 7.1, 7.2; LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4; EntropyProfilesAndGaussianModelsPartII §5.2 and ContinuousRankLatticesAndFiltrationsPartII §8.2, for the action of the Conventions; ContinuousRankLatticesAndFiltrations §5.1.

**Checks.**

- *The trivial change.* Then a may be 0, t = 0 is allowed, and the claim −D(z) ≤ (Λ/2)·‖z°‖² + ε holds because D(z) ≥ 0.
- *One class.* For B = 1 the set I_(s̄∖{0}) is empty, and the neighbour step compares y_s̄ with y_∅, a near-maximiser of the 𝒢-invariant function −D − (Λ/2)·‖(·)°‖².

(AAC26, FH/PsiLeSupp.lean, FH/MetricSpaceMemElimFixData.lean.)

### 7.4 The invariance estimate

Let B ∈ ℕ, I_0, …, I_(B−1) pairwise disjoint finite sets of coordinates, g ∈ 𝒢, ν a change of integral structure, c a map from the primes to {0, …, B − 1} and a ∈ ℝ, such that:

- (i) (g h g⁻¹)·n_ℓ = n_ℓ for every ℓ ∈ supp ν and every h ∈ Fix(I_(c(ℓ)));
- (ii) Σ_(ℓ∈supp ν, c(ℓ)=i) d(n_ℓ, o_ℓ)·log ℓ ≤ a for every i < B.

Let C₀ ≥ 24·log 24 and C ≥ 18·C₀ + 33; in particular every C ≥ 18·24·log 24 + 33 ≈ 1405.9 works. Then for every R ∈ ℕ and every fsg y with integer steps within R:

    −D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C·B^(3/2)·R·log(2 + R·B·a).

Consequently the same bound with 5 in place of 3 holds for every C ≥ 1761 = 18·96 + 33.

Route:

- *B = 0* is vacuous, as there is no map from the primes to the empty set. Let B ≥ 1; then a ≥ 0 by (ii).
- *Reduction to g = 1.* Replace ν by g⁻¹·ν and y by g⁻¹·y. Then (i) becomes (i′) of 7.3, (ii) is unchanged because 𝒢 acts on X_ℓ by isometries fixing o_ℓ, D_ν(y) = D_(g⁻¹·ν)(g⁻¹·y) by 3.4(b), and g⁻¹·y is fsg with integer steps within R and the same centred norm.
- *Small cases: a ≤ 1 or R = 0.* By 3.4(c), (ii) and ‖y°‖ ≤ R (1.2(e); y = const_0 if R = 0), −D_ν(y) ≤ B·a·‖y°‖ ≤ B·R, and B·R ≤ C·B^(3/2)·R·log(2 + R·B·a) since C ≥ 2 and log(2 + R·B·a) ≥ log 2 ≥ 1/2.
- *Main case: a ≥ 1 and R ≥ 1.* Put β = B^(3/4), so 1 ≤ β ≤ B and β⁴ = B³, N = ⌈2·B·a²⌉, δ = 1/N and r = R·N, so rδ = R; y is on the grid (δ, R). Put ϱ = ‖y°‖ + 1/a, Λ = 2βa/ϱ and ε = C₀·R·log(2RN)/2 + (3/2)·Λ·R·δ. 7.3 (with C₀) gives t with t² ≤ B·(2a/Λ + 8·(ε/Λ)^(1/2))², and −D_ν(y) ≤ (Λ/2)·ϱ² + ε + B·a·t.
  - *Arithmetic–geometric mean.* With 2a/Λ = ϱ/β and B^(3/2) = β², B·a·t ≤ β·a·ϱ + 8·β^(3/2)·(a·ϱ·ε/2)^(1/2) ≤ 2·β·a·ϱ + 8·β²·ε. So −D_ν(y) ≤ 3·β·a·ϱ + 9·β²·ε = 3·β·a·‖y°‖ + 3β + 9β²·ε.
  - *The error.* Λ ≤ 2βa² because ϱ ≥ 1/a, so (3/2)·Λ·R·δ ≤ 3βa²R/N ≤ (3/2)·R. And log(2RN) ≤ 4·log(2 + R·B·a), because 2RN ≤ 6·R·B·a² ≤ 6·(R·B·a)² ≤ (2 + R·B·a)⁴. So 9β²·ε ≤ 18·C₀·β²·R·log(2 + R·B·a) + (27/2)·β²·R, and 3β + (27/2)·β²·R ≤ 33·β²·R·log(2 + R·B·a), as log(2 + R·B·a) ≥ log 3 ≥ 1/2.
- *The factor 5.* 3 ≤ 5, and 18·96 + 33 is a value of 18·C₀ + 33 with C₀ = 96 ≥ 24·log 24.

*Needs:* 1.2, 3.4, 7.3; LatticeSystemsWithRealScalingAndPlaces §8.2.

**Checks.**

- *Small cases.* For B = 1 and a ≤ 1, or R = 0, the bound follows from 3.4(c) with ‖y°‖ ≤ R alone.
- *Where the estimate improves.* Summing (ii) over i gives −D_ν(y) ≤ B·a·‖y°‖ by 3.4(c). The main term 3·B^(3/4)·a·‖y°‖ is smaller only when B > 81, and with the factor 5 only when B > 625.
- *The trivial change.* The left side is −D(y) ≤ 0 and the right side is nonnegative.
- *The constants.* 18·24·log 24 + 33 ≈ 1405.9 < 1761.

(AAC26, LDP/PrimeWeightedDegrees/ArithmeticBox2.lean, which proves the factor 3 for a, R ≥ 1 and the general statement with the factor 5; MDD/ScalarColumnImage.lean for the statement; PP/RenamingGroup.lean for Fix(I).) The factor 3 in all cases, the constant 18·C₀ + 33 with C₀ = 24·log 24, and the statement on every rich alphabet with constant invariant filtrations are this roadmap's. Lean: `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree.neg_changedFiltrationHeight_le`.

### Examples

Changes of integral structure whose points n_ℓ are fixed by Fix(I_(c(ℓ))), for instance n_ℓ = o_ℓ; the class sizes Σ_(c(ℓ)=i) d(n_ℓ, o_ℓ)·log ℓ; the constant filtrations, which are the fixed points of 𝒢.

### Dependencies

7.1 uses 1.5, EntropyProfilesAndGaussianModels §§1.1, 2.1, 2.2 and 2.4, ContinuousRankLatticesAndFiltrationsPartII §§2.1 and 2.3 and Mathlib. 7.2 uses 1.2, 1.3, 3.3 and 6.4, and 6.3 in a Check, EntropyProfilesAndGaussianModelsPartII §5.2, ContinuousRankLatticesAndFiltrationsPartII §8.2 and the Conventions of ArakelovDegreesOnArithmeticGaussianGeometries. 7.3 uses 1.4, 1.5, 3.4, 7.1 and 7.2, LatticeSystemsWithRealScalingAndPlaces §§2.2 and 2.4, EntropyProfilesAndGaussianModelsPartII §5.2, ContinuousRankLatticesAndFiltrationsPartII §8.2 and ContinuousRankLatticesAndFiltrations §5.1. 7.4 uses 1.2, 3.4, 7.3 and LatticeSystemsWithRealScalingAndPlaces §8.2.

## Layer 8: The asymptotic place

Throughout, 𝒰 is an ultrafilter on ℕ finer than the cofinite filter (Mathlib `Ultrafilter`), and u, lam : ℕ → ℕ satisfy lam_J → ∞ along 𝒰 and lam_J² ≤ c₀·log u_J for 𝒰-almost all J, for some real c₀. Put s_J = lam_J·log u_J; then s_J → ∞ along 𝒰 (Mathlib `Filter.Tendsto`).

### 8.1 Words and the word functional

- *Quantities.* For fsg y, z, natural numbers R′, R and a rational x ≠ 0, put

      a(y, z; R′, R, x) = Σ_(−R′<i≤R′) [δ_ℚ(S₀ ∩ t⁻¹(y_i), t) − rank(y_i)·m(z)·log abs(x)],

  with S₀ = S₀(z, R) and t = t_R(x) as in 2.7(c), and, for y, z on a common grid, the *box deficit* pl(y, z) = D(y) + D(z) − D(y ⊞ z) − Σ_ℓ log ℓ·sci_ℓ(y, z), which is at least −24·log 24·R·log(2R/δ) by 6.3. A sequence (y_J) is *admissible with constant c ∈ ℕ* if every y_J is fsg with integer steps within c·lam_J.
- *Words.* A *word* l = (m_J, S_J, t_J)_J consists of m_J ∈ ℕ, step-generated S_J ∈ Sub(m_J) and rational rows t_J of length m_J, such that m_J³ ≤ c·s_J and every abs((t_J)_i) ≤ exp(c·s_J) for 𝒰-almost all J, for some real c. Order words by l′ ≤ l if there is one family (g_J) of rational m_J × m′_J matrices such that S′_J ⊆ ker(t′_J − t_J·g_J) and g_J·S′_J ⊆ S_J for 𝒰-almost all J and, for every η > 0, the entries of g_J are at most exp(η·s_J) for 𝒰-almost all J. The base word is o = (1, W, (1)), and sh_ϑ multiplies every t_J by e_J(ϑ), with e_J(ϑ) = ⌈exp(ϑ·s_J)⌉ for ϑ ≥ 0 and ⌈exp(−ϑ·s_J)⌉⁻¹ for ϑ < 0.
- *The functional.* For real φ, an integer ρ × κ matrix v and words l^k (k ∈ κ), let X_J be the product of the S^k_J placed in disjoint blocks of coordinates, direct sum W^ρ, and T_J = [(v_jk·t^k_J)_(j,k) | e_J(−φ)·1]. Put r_φ(v, l) = card ρ·φ + lim_𝒰 δ_ℚ(X_J, T_J)/s_J.

Prove: r_φ is defined (the normalised defects are bounded along 𝒰), and (words, ≤, o, sh, r) is a shift-preorder functional over ℤ (RealisationOfMatrixRankFunctionals §9.1), invariant under sequences of renamings, which act on words by S_J ↦ g_J·S_J.

Route, outlined:

- *Boundedness.* Put M_J = Σ_k m^k_J. Above, 2.3(a) bounds δ_ℚ(X_J, T_J) by card ρ times the logarithm of the largest entry of T_J plus 2λ(M_J + 2·card ρ), since T_J has card ρ rows and M_J + card ρ columns. Below, 2.3(b) does not apply, since T_J has no left inverse once M_J ≥ 1; instead the column join 2.4(a), with the block W^ρ first (2.1(b), coordinates), the scaling law of 2.1(b) and 2.2(b) give δ_ℚ(X_J, T_J) = card ρ·log e_J(−φ) − δ_ℚ(K_J, [0 | 1]) ≥ card ρ·log e_J(−φ) − (M_J + card ρ)·log 2, where K_J is the kernel of T_J on X_J. The logarithms are O(s_J) by the growth bounds of the words, and the λ-terms are o(s_J) by (m^k_J)³ ≤ c·s_J.
- *The preorder and shifts, (s1)–(s4).* Transitivity composes the matrices g_J; (s2)–(s4) follow from the scaling law of 2.1(b) and the comparison 2.4(b), whose term rank·log N is o(s_J) when N = exp(η·s_J) for every η > 0.
- *The laws (r1)–(r7).* (r1) and (r3) from the scaling law of 2.1(b); (r2), appended unit columns, from the column joins 2.4(a) and 2.2(b); (r4) from the direct-sum law of 2.1(b); (r5) from the comparison 2.4(b); (r6) from the cocycle identity and 2.3(a); (r7), the block-triangular lower bound, from 2.4(a) for the triangular block and 2.2(b), with an error λ(m_J + card ρ) = o(s_J).
- *(r8).* Let every abs((t_J)_i) ≤ exp(c·s_J), with c ≥ 0. For φ ≤ −c, X_J = S_J ⊕ W, T_J = [t_J | e_J(−φ)] and e_J(−φ) ≥ exp(c·s_J). The comparison 2.4(b) with S = W, t = (e_J(−φ)) and the 1 × (m_J + 1) matrix g = [e_J(−φ)⁻¹·t_J | 1], whose entries are at most 1, gives δ_ℚ(X_J, T_J) ≤ log e_J(−φ) + 2λ(m_J + 2); the lower bound of the boundedness step gives δ_ℚ(X_J, T_J) ≥ log e_J(−φ) − (m_J + 1)·log 2. Divided by s_J, both tend to −φ, so r_φ((1), (l)) = 0 for φ ≤ −c.
- *Invariance* under renamings from the 𝒢-invariance of 2.1(b).

The difficulty lies in (r7) and in the uniformity of the errors: every λ-term and every logarithm of an entry bound must be o(s_J) along 𝒰, which is where the growth conditions on words and the choice s_J = lam_J·log u_J enter.

*Needs:* 2.1, 2.2, 2.3, 2.4, 2.7, 3.1, 6.1, 6.3; RealisationOfMatrixRankFunctionals §9.1; Mathlib `Ultrafilter`, `Filter.Tendsto`; and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check.

**Checks.**

- *The base word.* r_φ((1), (o)) = φ + lim_𝒰 δ_ℚ(W², [1 | e_J(−φ)])/s_J. For φ ≤ 0, e = e_J(−φ) is an integer with log e = −φ·s_J + O(1), and δ(W², [1 | e]) = −deg((−e, 1)·W) lies within 2·log 2 of log e (ArakelovDegreesOnArithmeticGaussianGeometries §2.3), so r_φ = φ − φ = 0. For φ > 0, e_J(−φ) = 1/E with E = ⌈exp(φ·s_J)⌉, and δ_ℚ(W², [1 | 1/E]) = δ(W², [E | 1]) − log E lies within 2·log 2 of 0, so r_φ = φ. Thus r_φ((1), (o)) = max(0, φ), the value of the model example of RealisationOfMatrixRankFunctionals §9.1, Checks, at the tag 0.
- *κ empty.* X_J = W^ρ and T_J = e_J(−φ)·1, so δ_ℚ(X_J, T_J) = card ρ·log e_J(−φ) = −card ρ·φ·s_J + O(1), and r_φ = 0, as (r1) requires.

(AAC26, LDP/WordMatrices/WordDiag.lean, LDP/WordMatrices/ExpNonnegHalfPos.lean, LDP/WordMatrices/SignIdentityWittVectorCondition.lean, for the mixed alphabet.)

### 8.2 The asymptotic place

There are:

- a continuous rank lattice 𝔏 of total rank 1;
- a place (T, r, B, Λ) for 𝔏 (LatticeSystemsWithRealScalingAndPlaces §12.2), with space X, point map ev and pairing b;
- a map cls from sequences of L² filtrations of Sub(1) to L² filtrations of 𝔏;
- a group homomorphism g ↦ μ_g from sequences in 𝒢 to the isometries of X that preserve B and ind and fix o,

such that for every c ∈ ℕ and all sequences y, z admissible with constant c:

- (i) ⟨y_J, z_J⟩/lam_J² → ⟨cls y, cls z⟩ and m(y_J)/lam_J → m(cls y) along 𝒰;
- (ii) cls(y ⊞ z) = cls y ⊞ cls z, with y ⊞ z taken termwise;
- (iii) d(ξ·y_J, z_J)/lam_J → d(ξ·cls y, cls z) along 𝒰, for every ξ ≥ 0;
- (iv) ev(cls(g·y)) = μ_g(ev(cls y)) and b_(cls(g·y))(μ_g(n)) = b_(cls y)(n) for every sequence g in 𝒢 and every n ∈ X;
- (v) if y_J and z_J are fsg with integer steps within R′_J and R_J, where R′_J, R_J ≤ c·lam_J, and x_J are rationals with abs(x_J) ≥ 1 and log abs(x_J)/log u_J → ξ ≥ 0 along 𝒰, then a(y_J, z_J; R′_J, R_J, x_J)/(lam_J²·log u_J) → b_(cls y)(ev(ξ·cls z)) along 𝒰;
- (vi) if pl(y_J, z_J) ≤ κ′·lam_J²·log u_J for 𝒰-almost all J, then b_(cls y)(n) + b_(cls z)(n) − κ′ ≤ b_(cls y ⊞ cls z)(n) for every n ∈ B with ind n = 0.

Nothing is asserted on whether B = X.

Route, outlined:

- *The closed system.* T and the map U from words to closed subspaces are the closed-system realisation of the word functional of 8.1 (EntropyProfilesAndGaussianModelsPartII §6.3).
- *The lattice.* 𝔏 is the ultraproduct of the lattices Sub(1) along 𝒰 (ContinuousRankLatticesAndFiltrations §§11.4, 11.5), of total rank 1. The realisation r sends the class of (S_J) to U of the word (1, S_J, (1)); it is monotone and carries rank to local rank by EntropyProfilesAndGaussianModelsPartII §6.3(5), which gives the local rank r_1((1), (1, S_J, (1))). That this equals lim_𝒰 rank(S_J) is a computation in Layer 2: with E = ⌈exp(s_J)⌉, the scaling and coordinate laws of 2.1(b) give δ_ℚ(S_J ⊕ W, [1 | 1/E]) = δ(W ⊕ S_J, [1 | E]) − log E; the column join 2.4(a) and the cocycle identity of 2.1(b) give δ(W ⊕ S_J, [1 | E]) = δ(S_J, (−E, 1)ᵀ); and 2.3(a), (b), with the left inverse (−1, 0), put this within 2λ(3) of rank(S_J)·log E.
- *The place.* Let P be the set of the points U(l) of X for the words l above some shifted base word sh_(−φ)(o), and B its closure. Λ is the map of LatticeSystemsWithRealScalingAndPlaces §11.4, which takes its values in B, and the place axioms are LatticeSystemsWithRealScalingAndPlaces §12.2. Three steps carry the difficulty. (1) P contains U(o) = o (EntropyProfilesAndGaussianModelsPartII §6.3(2)) and is closed under every scale_t, hence under the shifts of X (EntropyProfilesAndGaussianModelsPartII §6.3(3)), under sums and under intersections, the last two realised by words built from the two given words. (2) B is closed, geodesically convex and nonempty: for F, G ∈ P the geodesic point M_τ is the least upper bound of the meets shift_(τs)(F) ⊓ shift_(−(1−τ)s)(G) (LatticeSystemsWithRealScalingAndPlaces §§2.1 and 2.2), whose finite joins lie in P by (1) and converge to M_τ, being squeezed between F ⊓ G and F ⊔ G (LatticeSystemsWithRealScalingAndPlaces §1.5(a)); geodesic points depend continuously on their ends (CATZeroSpaces §2.1). (3) For finite-step y, Λ(y) is the least upper bound of the points scale_(−β)(r(y_β)), which are 0 or points U(l) of shifted words; joined with the term at a level where y is ⊤, which does not change their least upper bound, they lie in P, so Λ(y) lies in B by the squeeze of (2), between that term and Λ(y). The finite-step filtrations are dense (ContinuousRankLatticesAndFiltrations §6.4(a)) and Λ is continuous, so every Λ(y) lies in B.
- *cls and (i)–(iii).* For a sequence y bounded at the scales lam with some radius, cls y is its limit of 1.6, in the ultraproduct 𝔏 of the lattices Sub(1), each of total rank 1; for the other sequences cls y = const_0. A sequence admissible with constant c is bounded with radius c, since integer steps within c·lam_J give the value ⊤ at a ≤ −c·lam_J and ⊥ at a > c·lam_J. So (i), (ii) and (iii) are 1.6(b), (c) and (d), with y ⊞ z = y ∗ z.
- *μ and (iv).* Sequences of renamings act on words preserving the functional (8.1), hence on T (RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3) and on X by isometries fixing o (LatticeSystemsWithRealScalingAndPlaces §8.2); (iv) is LatticeSystemsWithRealScalingAndPlaces §12.4.
- *(v).* The quantity a is a sum of values of the word functional at the row towers of 2.7, and 2.7(c) gives the uniform bound that lets the limit be computed; the limit is identified with the pairing through the local heights of LatticeSystemsWithRealScalingAndPlaces §13.5.
- *(vi).* The grid form 6.2(a), applied to χ(U) = δ_ℚ(S₀ ∩ t⁻¹U, t) + deg U, whose supermodularity up to an error comes from 2.4 and 2.5, gives the box inequality at each J; divide by lam_J²·log u_J and pass to the limit with 6.4(a).

The difficulty lies in fitting the ultraproduct, the realisation, the closure B and the limit cls together: (v) and (vi) need that the limits of the normalised degree defects are the pairings b of the place, which is the content of the realisation theorem and of the local-height formula.

*Needs:* 1.6, 2.1, 2.3, 2.4, 2.5, 2.7, 6.2, 6.4, 8.1; EntropyProfilesAndGaussianModelsPartII §6.3; ContinuousRankLatticesAndFiltrations §§6.4, 11.4 and 11.5; LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1, 2.2, 8.2, 11.4, 12.2, 12.4 and 13.5; RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3; CATZeroSpaces §2.1.

**Checks.**

- *Constant sequences.* For y_J = const_0 for all J, cls y = const_0, and (i) reads 0 → 0.
- *Dilations.* For ξ = 1 and z = y, (iii) reads 0 → 0.
- *(vi) at κ′ = 0 with exact defects.* If every pl(y_J, z_J) ≤ 0, (vi) is the superadditivity of the pairing at index-0 points of B, the limit form of 6.4(a).

(AAC26, MDD/ScalarColumnImage.lean for the data and the six properties, LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean for their existence, LDP/FinrankAndSaturationBounds/IdealInclusionBound.lean, LDP/WordMatrices/Points.lean for the place and B, for the mixed alphabet.) The statement on every coordinate alphabet is this roadmap's; no step of the outline uses more than the action of 𝒢 on words.

### Examples

Constant sequences, whose limit is const_0; the base word o and its shifts; sequences of one-step filtrations 1_(S_J) rescaled by lam_J.

### Dependencies

8.1 uses 2.1–2.4, 2.7, 3.1, 6.1 and 6.3, RealisationOfMatrixRankFunctionals §9.1 and Mathlib, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 in a Check. 8.2 uses 1.6, 2.1, 2.3, 2.4, 2.5, 2.7, 6.2, 6.4 and 8.1, EntropyProfilesAndGaussianModelsPartII §6.3, ContinuousRankLatticesAndFiltrations §§6.4, 11.4 and 11.5, LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.1, 2.2, 8.2, 11.4, 12.2, 12.4 and 13.5, RealisationOfMatrixRankFunctionalsPartII §§4.2 and 5.3, and CATZeroSpaces §2.1.

## Downstream consumers

- HeightsOfFilteredBinaryForms and HeightsOfFilteredBinaryFormsPartII are planned to use the degree calculus (Layer 2, in particular 2.1, 2.3, 2.6 and 2.7), filtration heights and changes of integral structure (Layer 3), preimages (4.1, 4.2), the three estimates (5.2, 6.3, 6.4 and 7.4) and the asymptotic place (8.2). They are planned to assemble the three estimates, with seven estimates of their own, into ten estimates at a common constant.
- PrimePowerFiltrationSystemsPartII is planned to use filtration heights (3.1).
- RankDimensionComparisonAndPrimeVanishingPartIII is planned to use filtration heights and changed degrees (3.1, 3.3 and 3.4).
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry and its Part II are planned to use filtration heights, fsg filtrations, changes of integral structure and the box-sum inequality (3.1, 3.3, 3.4, 6.3 and 6.4), and to apply the one-prime forms 3.2 and 6.4(a) at the places of a number field.

## Scope and ownership

This roadmap owns:

- the calculus of degree defects of matrices: denominators, the cocycle identity and the other laws, the upper bounds from the axioms, the bounds for arbitrary matrices and controlled left inverses, column joins, comparison and raising, the join inequality, the linear forms m_p and row towers (Layer 2);
- filtration heights, local heights along saturated realisations, changes of integral structure, the image inequality, equivariance and the pairing bound (Layer 3);
- the degree of a preimage and its rank jump under reduction (Layer 4);
- the Gaussian step estimate (Layer 5), the box-sum inequality with its grid, general, local and changed forms (Layer 6), and the invariance estimate with its coordinate subgroups (Layer 7);
- the word functional of an ultrafilter and the asymptotic place (Layer 8).

Placed here, with their natural home elsewhere:

- 1.1 belongs with ContinuousRankLatticesAndFiltrations Layer 8.
- 1.2 belongs with ContinuousRankLatticesAndFiltrations Layers 3 and 7.
- 1.3 belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 7.
- 1.4 belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 2.
- 1.5 belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 5.
- 1.6 belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 6.
- 5.1 is a lemma of real analysis on sums and integrals that no roadmap covers.

Each is stated in a section of its own and uses no other section of this roadmap except Layer 1. The one-prime forms 3.2 and 6.4(a) are stated for every saturated realisation so that they can be cited at other places.

Stated elsewhere and used here, not restated:

- ArakelovDegreesOnArithmeticGaussianGeometries: image and join defects and their global calculus (1.1, 1.2, 1.4); Arakelov degrees (D1)–(D8), their first consequences and the estimate for lines (2.1–2.3); step subspaces, the step family and its stability under 𝒢 on every coordinate alphabet (Conventions).
- ArithmeticGaussianGeometriesPartII: systems read over a ring (1.1); the laws of image defects (3.2); residue data (4.1); arithmetic Gaussian geometries, equivariance at primes, constant invariant filtrations on the mixed alphabet and the product formula (5.1–5.3); Gaussian geometries and the action of 𝒢 on L² filtrations read on every coordinate alphabet (Conventions).
- ArithmeticGaussianGeometries: saturated realisations and their calculus (2.1).
- LatticeSystemsWithRealScalingAndPlaces: the Hadamard space of L² points, with the L² filtrations of a continuous rank lattice as an instance (2.2, 2.4), rank–nullity for nested subspaces (3.3), closed systems (4.1), actions (8.1, 8.2), least closed upper bounds (11.2), places, ev and b (11.4, 12.2–12.4), local heights (13.1–13.3, 13.5).
- ContinuousRankLatticesAndFiltrations: continuous rank lattices, their completeness and directed meets (1.1, 1.3), the staircase identity (2.1), L² filtrations and their operations (3.1–3.3), joint rank measures and moments (4.2–4.4), the distance (5.1), convolution (7.1, 7.2), integrated degrees (8.1), submodule systems (9.1–9.4), measured systems and rank (10.1–10.3), ultraproducts (11.4, 11.5).
- ContinuousRankLatticesAndFiltrationsPartII: projections and fixed points in Hadamard spaces (2.1, 2.3), projections onto three sets (5.3), convolution midpoints and the cone theorem (7.1, 7.2), maps of lattices and the actions they give on L² filtrations (8.2).
- EntropyProfilesAndGaussianModels: alphabets (1.1), renamings (2.1, 2.2, 2.4), finitely supported filtrations (4.1, 4.3) and their norm (5.4), the closure conditions and the consequences of the Gaussian chain law (8.5, 10.3).
- EntropyProfilesAndGaussianModelsPartII: the action of 𝒢 on filtrations and the Gaussian law of steps on the mixed alphabet (5.2, 5.3), the closed-system realisation of a shift-preorder functional (6.3).
- RealisationOfMatrixRankFunctionals: shift-preorder functionals (9.1). RealisationOfMatrixRankFunctionalsPartII: actions from dense generation and symmetries of closed realisations (4.2, 5.3).
- CATZeroSpaces: Hadamard spaces and nearest-point projections (1.1, 3.3).

Not in this roadmap:

- heights of filtered binary forms, the further estimates that join the three of Layers 5–7 at a common constant, prime-power filtration systems and the comparison of ranks with dimensions of polynomial spaces;
- counterparts of changes of integral structure and of the box-sum inequality over a number field, which apply 3.2 and 6.4(a) there;
- uniqueness of an Arakelov degree, and statements about tensors;
- the degree of a hermitian vector bundle (ArakelovGeometryAndAbelianHeights §1.3), and any metric at an infinite place.

Boundaries with neighbours:

- *Integrated degrees.* ContinuousRankLatticesAndFiltrations §8.2 proves exact superadditivity for exactly supermodular degrees; 1.1 and 6.2 carry an error per use of approximate supermodularity and the box defects, on grids.
- *Hermitian slopes.* SlopesOfHermitianVectorBundles §1.4 (degrees along a linear map) and SlopesOfHermitianVectorBundles §2.4 (the slope inequality) state the hermitian counterparts of the bounds 2.2 and 2.3, and SlopesOfHermitianVectorBundles §1.5 (supermodularity of the degree) that of the join inequality 2.5, all without error terms or defects; they are a comparison only.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/ModularLattice.lean`: `IsModularLattice`; used in 1.1 and 6.1.
- `Mathlib/MeasureTheory/Integral/Average.lean`: `MeasureTheory.exists_le_setAverage`; used in 1.2(d).
- `Mathlib/Analysis/Real/Sqrt.lean`: `Real.le_sqrt_of_sq_le`; used in 1.4.
- `Mathlib/Topology/MetricSpace/HausdorffDistance.lean`: `Metric.infDist`, `Metric.infDist_le_infDist_add_dist`, the bound infDist(x, K) ≤ infDist(y, K) + d(x, y); used in 1.5(a).
- `Mathlib/Analysis/SumIntegralComparisons.lean`: `MonotoneOn.sum_le_integral`, `AntitoneOn.sum_le_integral`; used in 5.1.
- `Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`: `Real.binEntropy`, `Real.binEntropy_strictMonoOn`, `Real.binEntropy_strictAntiOn`, `Real.binEntropy_one_sub`, `Real.binEntropy_le_log_two`; used in 5.2.
- `Mathlib/Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal`; `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`; used in 5.2.
- `Mathlib/Topology/Algebra/InfiniteSum/Order.lean`: `tsum_eq_iSup_sum`; used in the Conventions and Layer 6.
- `Mathlib/MeasureTheory/Measure/Prokhorov.lean`: `isCompact_setOfPred_finiteMeasure_le_of_compactSpace`, and `MeasureTheory.FiniteMeasure.apply_le_of_tendsto_of_isOpen` for a normal space and an inner regular limit, both of which the square [−c, c]² gives; `Mathlib/MeasureTheory/Measure/Portmanteau.lean`: `MeasureTheory.FiniteMeasure.limsup_measure_closed_le_of_tendsto`, along every filter; `Mathlib/MeasureTheory/Measure/FiniteMeasure.lean`: `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`; `Mathlib/Topology/Compactness/Compact.lean`: `IsCompact.ultrafilter_le_nhds`; used in 1.6.
- `Rat.den`, `Matrix.det`, `Matrix.fromRows`, `Matrix.fromCols`, `Subgroup`, `Ultrafilter`, `Filter.Tendsto`; used in Layers 2, 7 and 8.

### From Tau Ceti

- `TauCeti/Probability/Distributions/Gaussian/Moments.lean`: `TauCeti.Probability.integral_sub_pow_four_gaussianReal`, the fourth centred moment 3·v² of a Gaussian law; used in 5.2(c).

No pinned Tau Ceti declaration states a target here. Tau Ceti has no Arakelov degrees in this sense, no submodule systems and no box defects.

### From TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometries

- 1.1, 1.2: the cocycle identity and split maps for image defects, and join defects; used in 2.4 and 3.2.
- 1.4: global image and join defects with their calculus; used in Layer 2 and 6.1.
- 2.1: Arakelov degrees, (D1)–(D8); used throughout.
- 2.2: deg 0 = deg W^ι = 0, products, and −log 2 ≤ deg U ≤ 0 on steps; used in Layers 2, 3 and 6.
- 2.3: the estimate for lines; used in Checks of Layers 2 and 8.
- Conventions: step subspaces and the step family, closed under the operations listed in the Conventions above and stable under 𝒢 on every coordinate alphabet; used throughout.

### From TauCetiRoadmap.ArithmeticGaussianGeometriesPartII

- 1.1: systems over an algebra read over the base ring; used in 3.2.
- 3.2: the direct-sum law of image defects; used in 2.4.
- 4.1: residue data (N1)–(N5) and (a); used in 4.2.
- 5.1: arithmetic Gaussian geometries, the places at the primes, (A5), (A7), (A12), (A13), fsg filtrations; used throughout.
- 5.2: (a) equivariance of ev_ℓ and b^ℓ, used in 3.4; (b) constant invariant filtrations on the mixed alphabet, the instance of Layer 7.
- 5.3: the product formula, the determinant law and the residue laws at every prime; used in 2.1 and 4.2.
- Conventions: Gaussian geometries, with the clause (chain), and the action of 𝒢 on L² filtrations, read on every coordinate alphabet; used in the Conventions and 5.2.

### From TauCetiRoadmap.ArithmeticGaussianGeometries

- 2.1: saturated realisations (R1)–(R4), with r(S ∩ S′) = r(S) ∩ r(S′), the kernel law and r(W^ι) = o^ι at mass 1; used in 2.4, 3.2, 6.1 and 6.2.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- 1.5, 2.1: meets and joins of L² points, and the geodesic points M_τ as least upper bounds of shifted meets; used in 8.2.
- 2.2, 2.4: the L² points of a shift lattice form a Hadamard space, and the L² filtrations of a continuous rank lattice, with the distance of ContinuousRankLatticesAndFiltrations §5.1, are the L² points of a shift lattice; used in 7.3, and 2.2 in 8.2.
- 3.3: rank–nullity for nested subspaces; used in 6.1.
- 4.1: closed systems and their closed subspaces; used in 6.1.
- 8.1, 8.2: actions on closed systems and on X; used in 3.2, 3.3, 7.4 and 8.2.
- 11.2: the least closed upper bound n(s) of a filtration, which gives the ray t ↦ n(t·y°) of the pairing b; used in the formal statements (Conventions).
- 11.4, 12.2, 12.3, 12.4: the map Λ, places, ev, the pairing b with its Lipschitz bounds, and equivariance; used in 3.4, 6.4 and 8.2.
- 13.1, 13.2, 13.3, 13.5: local heights, their normalisations, the inequalities for sums and maps, and the formula b_y(n) = ∫ h(r(y_β), n) dβ; used in 3.2, 3.3, 6.4 and 8.2. The routes of 13.3(a), (b) and 13.5 are outlined there.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.1, 1.3: continuous rank lattices, the strictness of val, their completeness and val on directed and codirected families; used in 1.6.
- 2.1: the staircase identity; used in 1.1.
- 3.1, 3.2, 3.3: L² filtrations, constants, one-step filtrations, shifts, dilations, truncations and discretisations; used in Layers 1, 3 and 5.
- 4.2, 4.3, 4.4, 5.1: joint rank measures and their uniqueness, moments and the distance; used in Layers 1 and 7.
- 6.4: density of finite-step filtrations; used in 8.2.
- 7.1, 7.2: convolution and its laws; used in Layers 1 and 6.
- 8.1: layer-cake formulas, ID_deg; used in 2.7 and 3.1.
- 8.2: superadditivity of integrated degrees; used in a Check of 6.2.
- 9.1, 9.2, 9.4, 10.1, 10.2, 10.3: submodule systems, measured systems, rank and Sub(1) as a continuous rank lattice; used throughout.
- 11.4, 11.5: ultraproducts; used in 1.6 and 8.2.
- Two statements of Layer 1 above belong with it and are stated in this roadmap, in sections of their own: the grid lemma, with its Layer 8, and grid filtrations, with its Layers 3 and 7.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- 2.1, 2.3: projections onto directed families of convex sets and fixed points near an orbit; used in 7.1.
- 5.3: projections onto three sets, d(y, C)² ≤ d(y, A)² + d(y, B)² when C contains the projection of B onto A; used in 1.5.
- 7.1, 7.2: convolution midpoints, the CN inequality and the cone theorem; used in the Conventions and 1.3.
- 8.2: maps of lattices; by (d), the action of 𝒢 on L² filtrations by isometries on every coordinate alphabet; used in the Conventions and Layers 3 and 7.
- Four statements of Layer 1 above belong with it and are stated in this roadmap, in sections of their own: halving a convolution, with its Layer 7; near-maximisers, with its Layer 2; compatible projections, with its Layer 5; and limits of bounded filtrations in an ultraproduct, with its Layer 6.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 1.1: coordinate alphabets, the mixed alphabet; used in Layer 7.
- 2.1, 2.2, 2.4: renamings, the groups of renamings and renamings from permutations of coordinates; used in 7.1.
- 4.1, 4.3: finitely supported filtrations; used in 5.2.
- 5.4: the norm ‖x‖ of a finitely supported filtration; used in 5.2.
- 8.5, 10.3: the closure conditions, which the finitely supported filtrations satisfy, and the consequences of the Gaussian chain law: F(zero) = const_0, ‖F x‖ = ‖x‖ and rank((F x)_b) = P(‖x‖Z ≥ b); used in 5.2.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII

- 5.2: the action of 𝒢 on L² filtrations, by isometries, levelwise and fixing constants, on the mixed alphabet; used in the Conventions and Layers 2, 3 and 7.
- 5.3: F(zero) = const_0, ‖F x‖ = ‖x‖ and rank((F x)_b) = P(‖x‖Z ≥ b), on the mixed alphabet; used in 5.2.
- 6.3: the closed-system realisation of a shift-preorder functional; used in 8.2.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 9.1: shift-preorder functionals and their twelve axioms; used in 8.1.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII

- 4.2, 5.3: actions from dense generation and symmetries of closed realisations; used in 8.2.

### From TauCetiRoadmap.CATZeroSpaces

- 1.1: Hadamard spaces; used in 1.5.
- 2.1: Busemann convexity, the continuous dependence of geodesic points on their ends; used in 8.2.
- 3.3: nearest-point projections; used in 1.5.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026. Machine-written and unrefereed. The files named at each section, under the folders of the Conventions; locators for statements and proof routes only.
