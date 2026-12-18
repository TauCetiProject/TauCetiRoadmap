# Roadmap: entropy profiles and Gaussian models

**Summary.** This roadmap develops the probability theory of filtrations indexed by partitions of a product of finite alphabets, and the functionals on labelled integer matrices from which Gaussian models are built. A coordinate alphabet has a size s(n) ≥ 2 at each coordinate n. Its sample space Ω is the product of the sets {0, …, s(n) − 1}, and its partitions are ordered by refinement. A filtration on a finite set I of coordinates is an increasing, left-constant path of partitions from equality to the trivial partition, controlled by the coordinates in I. The entropy H_I of a partition is taken under the uniform law on the coordinates in I, and is at most H(I) = Σ_(n ∈ I) log s(n). The entropy profile q_x of a filtration x is the decreasing step function on (0, H(I)] inverse to the entropies of its levels. On the other side, an integer matrix whose columns carry L² filtrations of a mass-one system over a commutative ring, and shifts, has an integrated column rank.

The headline theorems:

- *Gram formula.* Let x, x′ be filtrations on I, and let π_I = Y_0 < ⋯ < Y_r = ⊤ be a strict chain of partitions, where π_I is agreement on I, that contains every restricted level x_t ⊔ π_I and x′_t ⊔ π_I. Then the profile pairing ⟨x, x′⟩_I = ∫_0^(H(I)) q_x q_(x′) dh equals Σ_i ξ_i ξ′_i (H_I(Y_i) − H_I(Y_(i+1))), where ξ_i is the last time t with x_t ⊔ π_I ≤ Y_i, and ξ′_i likewise for x′. The ξ_i may be negative.
- *Associativity along a chain.* For L² filtrations x, y, z of a continuous rank lattice, (x ∗ y) ∗ z = x ∗ (y ∗ z) whenever every value of x is comparable with every value of y. Hence ((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y) for a, b ≥ 0.
- *Box inequality.* For L² filtrations z and y_i of a mass-one system over a commutative ring, an integer ρ × κ matrix v containing every unit vector as a column, and shifts β, icr(v, (z ∗ y_i)_i, β) ≤ icr(v, y, β) + card(ρ)·m(z), where m is the first moment. Equality holds when the steps of z and of the y_i lie in independent closed classes.
- *Gaussian chain law.* Let Q be a predicate on paths that implies finite support, holds for zero and is stable under dilations, renamings and sums on disjoint sets of coordinates. If a map F from paths to L² filtrations of a mass-one system has joint step ranks equal to bivariate Gaussian quadrant probabilities with the covariances of the profile pairings, for pairs of paths satisfying Q on a common chain, then F is an isometry for the profile distance on such pairs, F(zero) = const_0, and its integrated column rank satisfies the pair axiom of a Gaussian functional.

ContinuousRankLatticesAndFiltrations supplies L² filtrations, convolution and finite-mass systems, and its Part II the cone structure in which the box sum is convolution. RealisationOfMatrixRankFunctionals supplies column spans. Tau Ceti supplies the entropy of finite labels, and EntropyAndSourceCoding its equality case under relabelling. EntropyProfilesAndGaussianModelsPartII is planned to build the Gaussian models on this roadmap.

## How to read the build

The layers below are built in this order:

- Layers 1–3: the sample space, coordinate partitions, the renaming group and the entropy of partitions.
- Layer 4: filtrations on finite sets of coordinates and their operations, among them lifts, block copies and weighted copy sums.
- Layer 5: entropy profiles, the profile pairing, distance and norm, and the Gram formula.
- Layer 6: associativity of convolution in a continuous rank lattice.
- Layer 7: independent closed classes of distinguished subspaces.
- Layer 8: column systems and the three axiom packages for column functionals.
- Layers 9–10: the integrated column rank and the Gaussian chain law.

## Conventions

- **Alphabets and partitions.**
  - A coordinate alphabet is a type N with sizes s : N → ℕ, s(n) ≥ 2. I, I′, J are finite sets of coordinates, and I ∖ J is the set difference. Ω = ∏_n Fin s(n) and Ω_I = ∏_(n ∈ I) Fin s(n). ω|_I ∈ Ω_I is the restriction, and ext(a) ∈ Ω extends a ∈ Ω_I by 0 off I. The slice of I is the set of the ext(a).
  - A partition is a `Setoid` on Ω, with Mathlib's complete lattice `Setoid.completeLattice`. Y ≤ Y′ means that Y is finer than Y′. ⊥ is equality, ⊤ has one class, Y ⊓ Y′ is the common refinement and Y ⊔ Y′ the finest common coarsening.
  - π_I = `Setoid.ker` of ω ↦ ω|_I ("agree on I") and π^I = `Setoid.ker` of the restriction to the coordinates off I ("agree off I"). Y is supported on I if π_I ≤ Y.
  - "Increasing" and "decreasing" are weak.
- **Two directions of filtrations.** A path ℝ → partitions is increasing: its levels become coarser as t grows, from ⊥ to ⊤. An L² filtration of a continuous rank lattice is decreasing: its values shrink as the level grows, from ⊤ to ⊥ (ContinuousRankLatticesAndFiltrations 3.1). Maps F from paths to L² filtrations pass from the first kind to the second.
- **Systems.** R is a commutative ring.
  - Submodule systems, distinguished subspaces Sub(ι), finite-mass systems, rank and mass are those of ContinuousRankLatticesAndFiltrations 9.1, 10.1 and 10.2. A mass-one system is a finite-mass system of mass 1.
  - An L² filtration of a finite-mass system M is one of the continuous rank lattice Sub(1) (ContinuousRankLatticesAndFiltrations 10.3). Its value y_a is its step at level a. An L² filtration of Sub(ρ) is defined in the same way.
  - ν_(y,y′), μ_y, the first moment m and the mixed moment M are those of ContinuousRankLatticesAndFiltrations 4.2–4.3, and d is the distance of 5.1 there. const_c and shift_c are those of 3.2 there, and a·y is the dilation of 3.3 there. y ∗ z is the convolution of 7.1 there.
  - By ContinuousRankLatticesAndFiltrationsPartII 7.2, const_0 with the dilations is a cone structure in which the box sum is y ⊞ z = y ∗ z, the pairing is ⟨y, z⟩ = M(y, z) and the norm is ‖y‖ = d(y, const_0). This roadmap writes ∗ for both.
- **Index types and matrices.** ρ, κ, ι are finite types. An integer κ × ι matrix acts on W^ι through ℤ → R as in ContinuousRankLatticesAndFiltrations (Conventions there). The column span v[U] = Σ_i v_i·U_i of one-coordinate distinguished subspaces is that of RealisationOfMatrixRankFunctionals 1.3. [s u; 0 s′] is a block upper-triangular matrix (Mathlib `Matrix.fromBlocks`), and e_j is the j-th unit vector. An integer matrix v has the unit-column condition if every e_j, j ∈ ρ, is a column of v. Lean: `HasUnitColumns`.
- **Gaussian quantities.** Z, Z₁, Z₂ are independent standard normal variables, with law `ProbabilityTheory.gaussianReal` 0 1, and P and E are probability and expectation. G(d, ϑ) = E max(dZ − ϑ, 0). Q(a, b) = [a, ∞) × [b, ∞) is the closed upper quadrant, and on ℝⁿ the closed upper orthant at a is Q(a) = {x : x_k ≥ a_k for all k}.
- **Two norms.** ‖x‖ for a path is the profile norm of 5.4. ‖y‖ for an L² filtration is the norm of the cone structure above. The letters make the distinction.
- **Overloaded letters.** F(Y), for a partition Y, is the one-step path of 4.2, and F(x), for a path x, is the value of a map F from paths to L² filtrations (Layers 8–10). Q(x), for a path x, is a predicate on paths (8.1), and Q(a, b) and Q(a), for reals, are the closed upper quadrants and orthants above. N_I(Y) is the negative step of 4.2, and N_c(x, y) the inner join of Layer 6. The arguments tell them apart.
- **Partial objects.** Integrals, suprema and limits exist under the hypotheses stated. A formalisation may give junk values outside them, such as the norm of a path that is not a finitely supported filtration or the integrated column rank of a matrix without the unit-column condition. No statement depends on such values.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of the supplier roadmaps and earlier sections, with two exceptions. Each names the step that carries the difficulty:
  - the measure identity of 7.3(a), in its inclusion–exclusion over finite unions of quadrants;
  - the graded systems of 7.4.

  3.2 rests on the equality case of relabelling, EntropyAndSourceCoding §1.4, in that roadmap's Layer 1 (Scope and ownership).
- **Generality.**
  - Layers 1–5 hold on every coordinate alphabet. The binary alphabet (N = ℕ, all sizes 2) and the mixed alphabet (N = ℕ × ℕ, s(a, b) = a + 2) are the instances the consumers use.
  - Lifts are stated for every real shift ϱ. The Gram formula is stated for every pair on a common chain, with negative times allowed.
  - Layers 7, 9 and 10 hold over every commutative ring. Only the unit clause of 9.6 needs the nonzero integers to act invertibly on distinguished subspaces, which holds over a ℚ-algebra. The instance R = ℚ is the one the consumers use.
  - Layer 6 holds in every continuous rank lattice.
- **Sources.** AAC26 locates statements, with PP = P/Framework/GaussianModelRealization/PartitionPaths, GM = P/Framework/GaussianModelRealization/GaussianModels, SRI = P/Framework/GaussianModels/StepRankIntegrals, CLM = P/Framework/GaussianModels/CentralLimitModels and FM = P/Framework/SubmoduleSystems/FiniteMassSystems under its folder projects/11-abc-roth-subspace-class-groups/src/. The words column system, row allocation, prime-defect axioms, closed class and Gaussian chain law are the source's, and so are the axiom labels add, diag, mono, triangular, move, context, raise, prime, le, star, unit, scale, convex and pair, which are its field names. No declaration name of the companion Lean file is one of the source's. Two field names there, strict and val_bot, come with the definitions restated from ContinuousRankLatticesAndFiltrations and are also field names of the source, and several short definition bodies coincide with the source's where the mathematics leaves one way to write them. The statements here are self-contained.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - a coordinate alphabet is the structure `Alphabet`, partitions are Mathlib's `Setoid` with its complete lattice, a path is a map from ℝ to partitions, and finite sets of coordinates are finsets;
  - the definitions of ContinuousRankLatticesAndFiltrations that the statements use are restated from that roadmap's companion file with the same bodies: `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem`. So are const_c and the dilation, as `constFiltration` and `filtrationDilation`, from the companion file of ContinuousRankLatticesAndFiltrationsPartII, and the column span of RealisationOfMatrixRankFunctionals 1.3, as `colSpan`. As there, a continuous rank lattice carries its complete-lattice structure, and the first moment m(z) is the integrated degree of z with the rank as degree (ContinuousRankLatticesAndFiltrations 8.1(b));
  - the lattice Sub(1) of a finite-mass system is the type `DistOneCoord` of submodules V of W with V^1 distinguished, and its rank is `oneCoordRank`, the real number rel(V^1, 0). Its joins are rank-distance limits, not sums of submodules (ContinuousRankLatticesAndFiltrations 10.3). So an L² filtration of the system is stated through a complete lattice L with an order isomorphism onto Sub(1), and the rank on L is the rank of the image. Such an L exists, and the order fixes its complete-lattice structure;
  - integer matrices act through ℤ → R, and the index types of matrices and of submodule systems are finite types of the lowest universe.

  Every headline statement is in the Lean file: 5.6, both parts of 6.2, the three statements of 9.5, and the three items of 10.3. The other targets, their Checks and the worked examples are not restated there.

## Layer 1: The sample space of a coordinate alphabet

### 1.1 Coordinate alphabets and sample spaces

Define a coordinate alphabet (N, s) with s(n) ≥ 2, its sample space Ω, the finite products Ω_I, the restriction ω ↦ ω|_I and the extension by zero ext : Ω_I → Ω. Define the binary alphabet (ℕ, all sizes 2) and the mixed alphabet (ℕ × ℕ, s(a, b) = a + 2). In the mixed alphabet every size q ≥ 2 occurs at the infinitely many coordinates (q − 2, b).

The API:

- ext(a)|_I = a, so ext is injective, and #Ω_I = ∏_(n ∈ I) s(n);
- for disjoint I, I′, restriction is a bijection Ω_(I ∪ I′) → Ω_I × Ω_(I′), and for I ⊆ I′ it maps the uniform law of Ω_(I′) to that of Ω_I;
- Ω_∅ has one point, and the slice of ∅ is {0}.

Lean: `Alphabet`, with the sample space `Alphabet.Space`, the finite products `Alphabet.Block` and the extension by zero `Alphabet.zeroExtend`.

*Needs:* Mathlib `Fin`, `Finset`, dependent functions.

**Checks.**

- Binary alphabet, I = {0, 1}: #Ω_I = 4, and the slice consists of the four points that vanish off {0, 1}.
- Mixed alphabet: s(0, b) = 2 and s(1, b) = 3 for every b. The size bound s(n) ≥ 2 makes 0 a letter at every coordinate, so ext is defined.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 1.2 Partitions and coordinate partitions

Define partitions of Ω as `Setoid` Ω, the coordinate partitions π_I and π^I, and supports. Prove the lattice relations of coordinate partitions and the correspondence between partitions supported on I and partitions of Ω_I.

The API:

- π_∅ = ⊤ and π^∅ = ⊥; π_I ⊓ π^I = ⊥ and π_I ⊔ π^I = ⊤;
- I ⊆ I′ implies π_(I′) ≤ π_I and π^I ≤ π^(I′);
- π_I ⊔ π_(I′) = π_(I ∩ I′) and π^I ⊓ π^(I′) = π^(I ∩ I′);
- a partition supported on I is supported on every I′ ⊇ I; supported on I and on I′, it is supported on I ∩ I′; meets and joins of partitions supported on I are supported on I;
- Y is supported on I exactly when Y = `Setoid.comap` (ω ↦ ω|_I) Ȳ for a partition Ȳ of Ω_I. Then Ȳ is the trace of Y on the slice, the comap of Y under ext. So Y ↦ Ȳ is an order isomorphism from the partitions supported on I onto the partitions of Ω_I. In particular two partitions supported on I with the same trace on the slice are equal, and there are finitely many partitions supported on I.

Route: π_I ⊔ π_(I′) = π_(I ∩ I′): if ω, ω′ agree on I ∩ I′, the point equal to ω on I and to ω′ elsewhere agrees with ω on I and with ω′ on I′. The meet formula is immediate, and the correspondence is `Setoid.comap` along the surjection ω ↦ ω|_I, with ext as a section.

Lean: `Alphabet.agreeOn` for π_I and `Alphabet.agreeOff` for π^I.

*Needs:* 1.1; Mathlib `Setoid.ker`, `Setoid.comap`, `Setoid.completeLattice`.

**Checks.**

- Binary alphabet: π_({0}) ⊔ π_({1}) = π_∅ = ⊤ and π^({0}) ⊓ π^({1}) = ⊥.
- On the binary alphabet the tail relation, "ω and ω′ differ at finitely many coordinates", lies above every π^I but is supported on no finite I. Points that agree on I may differ at every other coordinate.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, for the definitions of partitions, coordinate partitions and supports; the lattice relations and the correspondence are this roadmap's statements.)

### 1.3 Joins of coordinate partitions

Prove the identities by which every level of a filtration is computed:

- (a) For J ⊆ I and P supported on J, (P ⊓ π^J) ⊔ π_I = P ⊓ π_(I ∖ J). In particular (P ⊓ π^J) ⊔ π_J = P, and π^J ⊔ π_I = π_(I ∖ J).
- (b) For P supported on I, P′ supported on I′ and I ∩ I′ = ∅: (P ⊓ π^I) ⊔ (P′ ⊓ π^(I′)) = P ⊓ P′ ⊓ π^(I ∪ I′), and (P ⊓ π^I) ⊔ (P′ ⊓ π^(I′)) ⊔ π_(I ∪ I′) = P ⊓ P′.
- (c) For finitely many P_j supported on pairwise disjoint I_j: ⨆_j (P_j ⊓ π^(I_j)) = (⨅_j P_j) ⊓ π^(⋃_j I_j). The empty family gives ⊥ on both sides.

Route:

- (a) The left side lies below the right, since P ⊓ π^J ≤ P and π^J ≤ π_(I ∖ J), and π_I ≤ P and π_I ≤ π_(I ∖ J). Conversely, let ω ~ ω′ in P, agreeing on I ∖ J. The point ω″ equal to ω′ on J and to ω elsewhere is P-equivalent to ω′ (P is supported on J), so to ω, and agrees with ω off J. It agrees with ω′ on I.
- (b) Take ω″ equal to ω′ on I and to ω elsewhere. Then ω ~ ω″ in P ⊓ π^I, and ω″ ~ ω′ in P′ ⊓ π^(I′), since I and I′ are disjoint. The second form follows from the first and (a), because P ⊓ P′ is supported on I ∪ I′.
- (c) Induction on the family, with (b) and the support of ⨅_(j ∈ F) P_j on ⋃_(j ∈ F) I_j.

*Needs:* 1.2.

**Checks.**

- *Disjointness is needed in (b).* Binary alphabet, I = I′ = {0}, P = π_({0}) and P′ = ⊤: the left side is ⊥ ⊔ π^({0}) = π^({0}), and the right side is π_({0}) ⊓ π^({0}) = ⊥.
- *Support is needed in (a).* Binary alphabet, J = I = {0} and P = ⊥: the left side is π_({0}) and the right side ⊥.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, for the coordinate partitions; the identities (a)–(c) are this roadmap's statements.)

### Examples

The binary alphabet on I = {0, 1}: the fifteen partitions supported on I, one for each partition of the four points of Ω_I, with π_({0, 1}), π_({0}), π_({1}) and ⊤ among them. The mixed alphabet with the coordinates (0, b) of size 2 and (1, b) of size 3.

### Dependencies

1.1 uses Mathlib's finite products. 1.2 uses 1.1 and Mathlib's partitions. 1.3 uses 1.2.

## Layer 2: The renaming group

### 2.1 Renamings and transport

Define a renaming on I: a permutation g of Ω (Mathlib `Equiv.Perm` Ω) such that g(ω) agrees with ω off I for every ω, and g(ω), g(ω′) agree on I whenever ω, ω′ do. The renaming group 𝒢 of N consists of the permutations that are renamings on some finite I. Define the transport of a partition by a permutation, g·Y = `Setoid.comap` g⁻¹ Y: ω ~ ω′ in g·Y iff g⁻¹(ω) ~ g⁻¹(ω′) in Y.

The API:

- 1·Y = Y and g·(h·Y) = (gh)·Y, so transport is a left action;
- Y ↦ g·Y is an order automorphism of the partitions; it preserves all meets and joins, ⊥ and ⊤;
- the classes of g·Y are the images under g of the classes of Y, and g·(`Setoid.ker` f) = `Setoid.ker` (f ∘ g⁻¹).

Lean: `Alphabet.IsRenamingOn`.

*Needs:* 1.2; Mathlib `Equiv.Perm`, `Setoid.comap`.

**Checks.**

- *Convention witness.* One coordinate of size 3, g the cycle 0 ↦ 1 ↦ 2 ↦ 0, and Y with classes {0, 1}, {2}. Then g·Y has classes {1, 2}, {0}. The comap along g instead of g⁻¹ has classes {0, 2}, {1}, and it is a right action.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/RenamingGroup.lean.)

### 2.2 The groups of renamings

Prove:

- (a) The renamings on I form a subgroup of the permutations of Ω. A renaming on I is a renaming on every finite I′ ⊇ I, and 𝒢 is a subgroup.
- (b) g ↦ (a ↦ g(ext a)|_I) is a group isomorphism from the renamings on I onto the permutations of Ω_I. Its inverse sends σ to the renaming that replaces the I-part of ω by σ(ω|_I). In particular the renamings on I act faithfully on Ω_I.
- (c) 𝒢 is locally finite: every finitely generated subgroup is finite.
- (d) A renaming g on I fixes π_J and π^J for every finite J that contains I or is disjoint from I. It fixes every partition supported on a set disjoint from I, and it maps partitions supported on I to partitions supported on I.

Route:

- (b) A renaming on I fixes the coordinates off I and maps π_I-classes to π_I-classes, so it is determined by the permutation it induces on Ω_I. Conversely, the replacement map of σ is a renaming on I.
- (c) Finitely many renamings are renamings on the union of their sets, by (a), and that group is finite by (b).
- (d) Agreement on J ⊇ I is agreement on I and off I on J, both preserved by g and g⁻¹. For J disjoint from I the coordinates in J are fixed. A partition supported on J is a comap along ω ↦ ω|_J (1.2), and (g⁻¹ω)|_J = ω|_J.

*Needs:* 2.1, 1.2.

**Checks.**

- Binary alphabet: the renamings on {0} form a group of order 2, those on {0, 1} a group of order 4! = 24, and 𝒢 is infinite.
- The swap of the coordinates 0 and 1, ω ↦ ω ∘ (0 1), is a renaming on {0, 1}. The map flipping every coordinate of the binary alphabet is a permutation of Ω outside 𝒢, since it moves every coordinate.

(AAC26, PP/RenamingGroup.lean.)

### 2.3 Conjugacy of maps with supported kernels

Prove: let f, f′ be maps from Ω to a set C whose kernels are supported on I. Suppose that for every c, as many a ∈ Ω_I have f(ext a) = c as have f′(ext a) = c. Then f′ ∘ g = f for a renaming g on I.

Route: choose a permutation σ of Ω_I that carries each fibre of a ↦ f(ext a) onto the fibre of a ↦ f′(ext a) over the same value. The induced renaming g (2.2(b)) satisfies f′(g(ω)) = f′(ext σ(ω|_I)) = f(ext ω|_I) = f(ω), since both kernels are supported on I.

*Needs:* 2.2.

**Checks.**

- Binary alphabet, I = {0, 1}, f(ω) = ω_0 and f′(ω) = ω_1: g is the swap of the two coordinates.
- *The counting hypothesis is needed.* Let I ≠ ∅, f constant with value 0, and f′ the indicator of {ω : ω|_I = a} for one a ∈ Ω_I. Both kernels are supported on I. On the slice f′ takes the value 0 at #Ω_I − 1 points and 1 at one point, against #Ω_I and 0 for f, and no g exists: f′ ∘ g takes the value 1 for every permutation g.

(AAC26, PP/RenamingGroup.lean.)

### 2.4 Renamings from permutations of coordinates

Prove:

- (a) Let σ be a size-preserving permutation of N moving only the coordinates of a finite set S. Then r_σ(ω) = ω ∘ σ⁻¹, read through Fin s(σ⁻¹ n) = Fin s(n), is a renaming on S. It satisfies r_σ·π_J = π_(σ(J)) and r_σ·π^J = π^(σ(J)) for every finite J, and σ ↦ r_σ is a group homomorphism into 𝒢.
- (b) Let ι : N → N be a size-preserving injection and I finite. Then ι restricted to I extends to a size-preserving permutation of N that fixes every coordinate outside I ∪ ι(I).

Route:

- (a) r_σ fixes the coordinates off S and maps agreement on S to agreement on S, since σ⁻¹ maps S onto S. Transport: r_σ⁻¹(ω) = ω ∘ σ, and ω ∘ σ, ω′ ∘ σ agree on J iff ω, ω′ agree on σ(J). Also r_σ r_τ = r_(στ).
- (b) Fix a size q, and write I_q and ι(I)_q for the coordinates of size q. ι is a bijection I_q → ι(I)_q, so the sets (ι(I) ∖ I)_q and (I ∖ ι(I))_q have the same cardinality. Extend ι by a bijection between them, and fix all other coordinates.

*Needs:* 2.2; Mathlib `Equiv.Perm`.

**Checks.**

- *Size preservation is needed.* On the mixed alphabet, exchanging the coordinates (0, 0) of size 2 and (1, 0) of size 3 induces no map of Ω.
- The mixed-alphabet copies ι_c of 4.7 (a later section, used by this Check only) are size-preserving injections, so (b) applies to them.

(AAC26, PP/RenamingGroup.lean, for (a) and the mixed-alphabet copies; (b) is this roadmap's.)

### Examples

The renamings on {0} and on {0, 1} of the binary alphabet; coordinate swaps; on the mixed alphabet, the permutation exchanging (0, 0) and (0, 1), which preserves sizes.

### Dependencies

2.1 uses 1.2. 2.2 uses 2.1. 2.3 and 2.4 use 2.2.

## Layer 3: Entropy of partitions

### 3.1 The entropy of a partition on a finite set of coordinates

Define H_I(Y), the entropy of Y on I, as `TauCeti.labelEntropy` of the uniform law of Ω_I (Mathlib `ProbabilityTheory.uniformOn`) and the label sending a to its class in the trace of Y on the slice. This is the entropy of ProbabilisticAndMetricNumberTheory §5.1a. The trace is a partition of the finite set Ω_I, so the label has finitely many values. Define H(I) = Σ_(n ∈ I) log s(n), with natural logarithms.

The API:

- H_I(Y) = (1/#Ω_I)·Σ_a −log(#{b ∈ Ω_I : ext(a) ~ ext(b) in Y}/#Ω_I);
- H_I(Y) depends only on the trace of Y on the slice;
- H_I(⊥) = H_I(π_I) = H(I), since both traces are equality.

Lean: `Alphabet.traceEntropy` for H_I and `Alphabet.fullEntropy` for H(I).

*Needs:* 1.1, 1.2; ProbabilisticAndMetricNumberTheory §5.1a; Tau Ceti `TauCeti.labelEntropy`; Mathlib `ProbabilityTheory.uniformOn`.

**Checks.**

- Binary alphabet, I = {0}: H(I) = log 2. The points of the slice agree off {0}, so H_I(π^({0})) = 0.
- One coordinate of size 3 and Y with trace classes {0, 1}, {2}: H_I(Y) = (2 log(3/2) + log 3)/3.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean.)

### 3.2 Monotonicity and strictness

Prove: H_I(Y) ≥ 0, H_I(⊤) = 0 and H_I(Y) ≤ H(I). Y ≤ Y′ implies H_I(Y′) ≤ H_I(Y). If moreover Y is supported on I and H_I(Y) ≤ H_I(Y′), then Y = Y′.

Route:

- The bounds are `TauCeti.labelEntropy_nonneg` and `TauCeti.labelEntropy_nonneg_le_log_card`, and ⊤ gives a label with one value.
- For Y ≤ Y′, the Y′-label is g ∘ (the Y-label), where g sends a class of the trace of Y to the class of the trace of Y′ containing it.
- Apply the equality case that EntropyAndSourceCoding §1.4 states (Scope and ownership): for a probability measure and a label X with finitely many values, H(g ∘ X) ≤ H(X), with equality iff g is injective on the values that X takes with positive probability. Under the uniform law every value of the Y-label has positive probability. So equality makes g injective, and the traces of Y and Y′ on the slice agree.
- Y′ ≥ Y is supported on I as well, and partitions supported on I with the same trace are equal (1.2).

*Needs:* 3.1, 1.2; EntropyAndSourceCoding §1.4; Tau Ceti `TauCeti.labelEntropy_nonneg`, `TauCeti.labelEntropy_nonneg_le_log_card`.

**Checks.**

- Binary alphabet, I = {0, 1}: π_({0, 1}) < π_({0}), with entropies 2 log 2 > log 2.
- *Support is needed for strictness.* Binary alphabet, I = {0}: ⊥ < π_({0}), but H_I(⊥) = H_I(π_({0})) = log 2. ⊥ is not supported on {0}.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean.)

### 3.3 Change of support, additivity and invariance

Prove:

- (a) If Y is supported on I ⊆ I′, then H_(I′)(Y) = H_I(Y).
- (b) If I ∩ I′ = ∅ and Y, Y′ are supported on I, I′, then H_(I ∪ I′)(Y ⊓ Y′) = H_I(Y) + H_(I′)(Y′).
- (c) A renaming g on I maps partitions supported on I to partitions supported on I with the same entropy on I. For g a renaming on J and Y supported on I, H_(I ∪ J)(g·Y) = H_I(Y).
- (d) For σ as in 2.4(a) and Y supported on I, H_(σ(I))(r_σ·Y) = H_I(Y).

Route:

- (a) The label on Ω_(I′) factors through restriction to Ω_I, which maps the uniform law to the uniform law (1.1).
- (b) Under the uniform law on Ω_(I ∪ I′) = Ω_I × Ω_(I′) the two labels are independent, so `TauCeti.labelEntropy_pair_of_indepFun` applies. The label of Y ⊓ Y′ is the pair label, up to an injective relabelling (`TauCeti.labelEntropy_comp_of_injective`).
- (c) g induces a permutation of Ω_I (2.2(b)), which preserves the uniform law. For the second clause, Y is supported on I ∪ J (1.2) and g is a renaming on I ∪ J (2.2(a)), so g·Y is supported on I ∪ J (2.2(d)). The first clause on I ∪ J and then (a) give H_(I ∪ J)(g·Y) = H_(I ∪ J)(Y) = H_I(Y).
- (d) r_σ is a renaming on the finite set S that σ moves, and σ(I) ⊆ I ∪ S. Apply (c) on I ∪ S, then (a) twice.

*Needs:* 3.1, 1.1, 1.2, 2.2, 2.4; Tau Ceti `TauCeti.labelEntropy_pair_of_indepFun`, `TauCeti.labelEntropy_comp_of_injective`.

**Checks.**

- *Disjointness is needed in (b).* I = I′ = {0} and Y = Y′ = π_({0}) on the binary alphabet: H(π_({0}) ⊓ π_({0})) = log 2, not 2 log 2.
- *Support is needed in (a).* Binary alphabet, π^({0}), I = {0} and I′ = {0, 1}: H_I(π^({0})) = 0 but H_(I′)(π^({0})) = log 2. π^({0}) is not supported on {0}.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean, PP/RenamingGroup.lean.)

### Examples

Entropies of π_I, π^I and their meets on the binary alphabet; a coordinate of size 3 with a two-class trace.

### Dependencies

3.1 uses Layer 1 and ProbabilisticAndMetricNumberTheory §5.1a. 3.2 uses 3.1 and EntropyAndSourceCoding §1.4. 3.3 uses 3.1, 1.1, 1.2 and Layer 2.

## Layer 4: Partition filtrations on finite sets of coordinates

### 4.1 Paths and filtrations

Define a path as a map x : ℝ → partitions, t ↦ x_t, and its restriction to I, x^I_t = x_t ⊔ π_I. A path x is a filtration on I if:

- (i) s ≤ t implies x_s ≤ x_t;
- (ii) x has finitely many values;
- (iii) every t has an ε > 0 with x constant on (t − ε, t];
- (iv) x_t = ⊥ for some t;
- (v) x_t = ⊤ for some t;
- (vi) x_t is supported on I for t > 0;
- (vii) x_t = x^I_t ⊓ π^I for t ≤ 0.

A path is finitely supported if it is a filtration on some finite I, and nonnegative if moreover x_t = ⊥ for all t ≤ 0. Filtrations x, x′ on I are on a common chain over I if every x^I_s is comparable with every x′^I_t.

The API:

- (ii) follows from (vi) and (vii): every value is determined by a partition of the finite set Ω_I, namely x_t for t > 0 and x^I_t for t ≤ 0 (1.2);
- every x^I_t is supported on I; x_t = x^I_t for t > 0; x_t ≤ π^I for t ≤ 0;
- for a filtration on I, x^I is increasing and left-constant with finitely many values, equal to π_I for small t and to ⊤ for large t. Its values form a finite chain from π_I to ⊤.

Lean: `Alphabet.IsPartitionFiltration`, whose fields are (i)–(vii), and `Alphabet.IsOnCommonChain`.

*Needs:* 1.2, 1.3.

**Checks.**

- *(vii) is not implied by the rest.* Binary alphabet, I = {0}, and the path that is ⊥ for t ≤ −1, π_({1}) for −1 < t ≤ 0 and ⊤ for t > 0. It satisfies (i)–(vi). But x^I_0 = π_({1}) ⊔ π_({0}) = ⊤ (1.2), and ⊤ ⊓ π^({0}) = π^({0}) ≠ π_({1}).

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 4.2 Operations on paths

Define, for partitions Y, a finite I, ξ > 0, a permutation g and a real ϱ:

- the one-step path F(Y): ⊥ for t ≤ 0, Y for 0 < t ≤ 1, ⊤ for t > 1;
- zero = F(⊤), which is ⊥ for t ≤ 0 and ⊤ for t > 0;
- the negative step N_I(Y): ⊥ for t ≤ −1, Y ⊓ π^I for −1 < t ≤ 0, ⊤ for t > 0;
- the dilation D_ξ x : t ↦ x_(t/ξ);
- the sum x + x′: x_t ⊔ x′_t for t ≤ 0 and x_t ⊓ x′_t for t > 0. For a finite family, Σ_j x_j is the join of the x_j(t) for t ≤ 0 and their meet for t > 0, and zero for the empty family;
- the transport g·x : t ↦ g·x_t;
- the lift L^I_ϱ x: x^I_(t−ϱ) ⊓ π^I for t ≤ 0 and x^I_(t−ϱ) for t > 0.

The API: for every path x and every real ϱ, the restriction of L^I_ϱ x at t is x^I_(t−ϱ), by 1.3(a), since every x^I_s is supported on I.

Lean: `Alphabet.zeroPath`, `Alphabet.pathDilation` and `Alphabet.pathSum`; the transport of a path is the levelwise transport of 2.1.

*Needs:* 4.1, 1.3, 2.1.

**Checks.**

- Binary alphabet, I = {0}: N_I(⊤) is ⊥, π^({0}), ⊤ on the three intervals, and its restricted levels are π_({0}) for t ≤ −1 and ⊤ for t > −1.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean.)

### 4.3 Supports of filtrations

Prove: a filtration on I is a filtration on every finite I′ ⊇ I. A filtration on I and on I′ is a filtration on I ∩ I′. Finitely many finitely supported filtrations are filtrations on one finite set. The only filtration on ∅ is zero.

Route:

- *Larger sets.* (vi) passes to I′. For (vii), put P = x^I_t, supported on I, so x_t = P ⊓ π^I. By 1.3(a), x^(I′)_t ⊓ π^(I′) = P ⊓ π_(I′ ∖ I) ⊓ π^(I′) = P ⊓ π^I = x_t.
- *Intersections.* Put J = I ∩ I′. For t > 0 use π_I ⊔ π_(I′) = π_J (1.2). For t ≤ 0, x_t = x^I_t ⊓ π^I relates only points that agree off I, through a relation on their I-parts. And x_t = x^(I′)_t ⊓ π^(I′) relates only points that agree off I′, through a relation on their I′-parts. So x_t relates only points that agree off J, through one relation P̄ on Ω_J that does not depend on the coordinates in I ∖ J or I′ ∖ J. Then x_t = P ⊓ π^J for the partition P supported on J with trace P̄, and 1.3(a) gives x^J_t = P.
- *Unions.* A filtration on I_j is one on the union, by the first clause.
- *The empty set.* (vi) gives x_t = ⊤ for t > 0, and (vii) gives x_t = π_∅ ⊓ π^∅ = ⊥ for t ≤ 0, by (iv) and monotonicity.

*Needs:* 4.1, 1.2, 1.3.

**Checks.**

- F(π_({0, 1})) on the binary alphabet is a filtration on {0, 1} but not on {0}, since π_({0, 1}) is not supported on {0}.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean.)

### 4.4 The operations preserve filtrations

Prove:

- F(Y) and N_I(Y) are filtrations on I when Y is supported on I, and F(Y) is nonnegative. zero is a filtration on every I.
- D_ξ preserves filtrations on I.
- A finite sum of filtrations on pairwise disjoint sets A_j is a filtration on their union.
- If g·π_I = π_(I′) and g·π^I = π^(I′), then g·x is a filtration on I′ for every filtration x on I.
- Elements of 𝒢 preserve finite support and nonnegativity, and a renaming on I fixes every filtration on a set disjoint from I.
- L^I_ϱ preserves filtrations on I for every real ϱ, and L^I_ϱ x is nonnegative for all large ϱ.

Route:

- *Sums.* (vii) is 1.3(c) applied to the levels at t ≤ 0, with P_j = x_j(t)^(A_j). (vi) holds because meets of partitions supported on subsets of the union are supported on the union.
- *Transport.* Transport is an order automorphism (2.1), so it carries (i)–(vii) for I to (i)–(vii) for I′.
- *𝒢.* A renaming g on J and a filtration x on I: x is a filtration on I ∪ J (4.3), and g fixes π_(I ∪ J) and π^(I ∪ J) (2.2(d)). On a set disjoint from J every level of x is fixed (2.2(d)).
- *Lifts.* The values are increasing and left-constant because those of x^I are. For small t the value is π_I ⊓ π^I = ⊥, and for large t it is ⊤. Every value at t > 0 is supported on I. (vii) holds because the restriction at t is x^I_(t−ϱ) (4.2). No sign condition on ϱ enters. If x^I_t = π_I exactly for t ≤ t₀, then for ϱ ≥ −t₀ every value of L^I_ϱ x at t ≤ 0 is ⊥.

*Needs:* 4.1–4.3, 1.3, 2.1, 2.2.

**Checks.**

- *A negative lift.* Binary alphabet, I = {0}: L^I_(−1) zero = N_I(⊤), a filtration on I that is not nonnegative, and L^I_(−1) F(π_I) = zero.
- N_I(Y) is not nonnegative when Y ⊓ π^I ≠ ⊥, as for Y = ⊤ and I ≠ ∅. For I = ∅, π^∅ = ⊥, and N_∅(Y) = zero for every Y.

(AAC26, PP/BlockCopies.lean, PP/PartitionPathsAndColumnAxioms.lean; the source proves the clause on lifts for ϱ ≥ 0, and its form for every real ϱ is this roadmap's.)

### 4.5 Laws of the operations

Prove:

- For all paths: the sum is commutative and associative with neutral element zero; D_1 x = x, D_ξ D_(ξ′) = D_(ξξ′), D_ξ zero = zero and D_ξ(x + x′) = D_ξ x + D_ξ x′. For every permutation g: g·D_ξ x = D_ξ(g·x), g·(x + x′) = g·x + g·x′, g·zero = zero and g·F(Y) = F(g·Y).
- For a filtration x on I and a filtration x′ on I′ disjoint from I: (x + x′)^(I ∪ I′)_t = x^I_t ⊓ x′^(I′)_t for every t.
- For a filtration x on I and all real ϱ, σ: L^I_0 x = x and L^I_σ L^I_ϱ x = L^I_(ϱ+σ) x; L^I_1 N_I(⊤) = zero; L^(I ∪ I′)_ϱ(x + x′) = L^I_ϱ x + L^(I′)_ϱ x′ for x′ on I′ disjoint from I; D_ξ L^I_ϱ x = L^I_(ξϱ) D_ξ x; and g·L^I_ϱ x = L^I_ϱ(g·x) for a renaming g on I.

Route:

- The laws for all paths are levelwise identities of the lattice of partitions, and transport is an automorphism of it.
- *Restricted sums.* For t > 0 the meet x_t ⊓ x′_t is supported on I ∪ I′. For t ≤ 0 apply 1.3(b) with P = x^I_t and P′ = x′^(I′)_t.
- *Lifts.* L^I_0 x = x by (vi) and (vii). The group law holds because the restriction of a lift is the shifted restriction (4.2). L^I_1 N_I(⊤) is ⊥ for t ≤ 0 and ⊤ for t > 0.
- *The sum law.* For t > 0 both sides are x^I_(t−ϱ) ⊓ x′^(I′)_(t−ϱ), by the restricted sums. For t ≤ 0 the right side is (x^I_(t−ϱ) ⊓ π^I) ⊔ (x′^(I′)_(t−ϱ) ⊓ π^(I′)), which equals x^I_(t−ϱ) ⊓ x′^(I′)_(t−ϱ) ⊓ π^(I ∪ I′) by 1.3(b). This is the left side. ϱ enters only as a shift of t.
- Renamings on I fix π_I and π^I and commute with ⊔ and ⊓.

*Needs:* 4.1–4.4, 1.3, 2.1, 2.2.

**Checks.**

- *The sum law at ϱ = −1.* Binary alphabet, x = F(π_({0})) and x′ = F(π_({1})): x + x′ = F(π_({0, 1})), and L^({0, 1})_(−1) F(π_({0, 1})) = zero = zero + zero = L^({0})_(−1) x + L^({1})_(−1) x′.
- L^I_(−1) and L^I_1 exchange zero and N_I(⊤).

(AAC26, PP/BlockCopies.lean, PP/PartitionPathsAndColumnAxioms.lean; the source proves the sum law of lifts for ϱ ≥ 0, and its form for every real ϱ is this roadmap's.)

### 4.6 Block copies

Define a block-copy datum c with m blocks on any coordinate alphabet. It consists of pairwise disjoint finite sets I_0, …, I_(m−1) and integers q_j ≥ 1, together with, for each j and k < q_j, an element g_jk ∈ 𝒢 and a finite set I′_jk with g_jk·π_(I_j) = π_(I′_jk) and g_jk·π^(I_j) = π^(I′_jk). The I′_jk are pairwise disjoint over all pairs (j, k). No condition relates a copy I′_jk to a block I_(j′). For paths x_0, …, x_(m−1), define pow_c(x) = Σ_j D_(1/√q_j)(Σ_k g_jk·x_j).

Prove: if each x_j is a filtration on I_j, then pow_c(x) is a filtration on ⋃_(j,k) I′_jk, and Σ_j x_j is one on ⋃_j I_j. Moreover pow_c(D_ξ x) = D_ξ pow_c(x) and Σ_j D_ξ x_j = D_ξ Σ_j x_j, and both send the family of zeros to zero.

Route: 4.4 for transports and sums on disjoint sets, and 4.5 for the laws.

*Needs:* 4.4, 4.5, 2.1; 2.4, used by a Check only.

**Checks.**

- With all q_j = 1, g_j0 = 1 and I′_j0 = I_j, pow_c(x) = Σ_j x_j.
- The mixed alphabet, where every size occurs infinitely often, has block-copy data with q_j > 1 for every family of blocks (2.4(b)).

(AAC26, PP/BlockCopies.lean, on the mixed alphabet; the form on every coordinate alphabet is this roadmap's.)

### 4.7 Copies and weighted copy sums

Define, for a size-preserving injection ι : N → N, the copy C_ι x of a path. For t > 0 it is the preimage of x_t under ω ↦ ω ∘ ι. For t ≤ 0 it is that preimage met with "agree outside ι(N)". On the mixed alphabet, with ⟨·, ·⟩ = Mathlib `Nat.pairEquiv`, the copies are ι_c(a, b) = (a, ⟨c, b⟩) for c ∈ ℕ. They preserve sizes, and (c, n) ↦ ι_c(n) is injective. A weighted copy datum W consists of a finite set S, size-preserving injections ι_c (c ∈ S) and weights w_c > 0 with Σ_(c ∈ S) w_c² = 1. Its weighted copy sum is T_W x = Σ_(c ∈ S) D_(w_c) C_(ι_c) x.

Prove, for a filtration x on I:

- (a) C_ι x = r·x for some r ∈ 𝒢 with r·π_I = π_(ι(I)) and r·π^I = π^(ι(I)). So C_ι x is a filtration on ι(I).
- (b) If (c, n) ↦ ι_c(n) is injective on S × I, then T_W x is a filtration on ⋃_c ι_c(I).
- (c) T_W zero = zero and T_W D_ξ = D_ξ T_W. If (c, n) ↦ ι_c(n) is injective on S × (I ∪ I′) and x′ is a filtration on I′ disjoint from I, then T_W(x + x′) = T_W x + T_W x′, and T_W x, T_W x′ are filtrations on disjoint sets.
- (d) Under the injectivity of (b), for a renaming g on I there is g′ ∈ 𝒢 with T_W(g·x) = g′·T_W x for every filtration x on I.
- (e) The mixed-alphabet copies satisfy the injectivity of (b) and (c) for all finite S, I and I′.

Route:

- (a) Extend ι restricted to I to a size-preserving permutation σ (2.4(b)) and put r = r_σ (2.4(a)). For t > 0 both C_ι x and r·x relate ω, ω′ iff (ω ∘ ι)|_I and (ω′ ∘ ι)|_I are related by the trace of x_t, since x_t is supported on I. For t ≤ 0 both also require agreement off ι(I).
- (b) and (c): by (a) each D_(w_c) C_(ι_c) x is a filtration on ι_c(I), and injectivity makes these sets pairwise disjoint (4.4). For the sum law use (a) on I ∪ I′, since transport commutes with sums (4.5).
- (d) r_c g r_c⁻¹ is a renaming on ι_c(I), because r_c carries π_I and π^I to π_(ι_c(I)) and π^(ι_c(I)). It fixes the filtrations on the other copies (4.4). So g′ = ∏_(c ∈ S) r_c g r_c⁻¹ works.

*Needs:* 2.4, 4.4, 4.5; Mathlib `Nat.pairEquiv`.

**Checks.**

- *Injectivity is needed.* Binary alphabet, x = F(π_({0})), S = {0, 1} with ι_0 = ι_1 = id and w_0 = w_1 = 1/√2: T_W x = D_(1/√2) x + D_(1/√2) x = D_(1/√2) x, since the sum of a path with itself is the path. Its squared norm is (log 2)/2, not ‖x‖² = log 2 (5.4 and 5.5, later sections, used by this Check only).
- For the mixed alphabet, ι_c(0, 0) = (0, ⟨c, 0⟩), and the coordinates (0, ⟨c, 0⟩), c ∈ S, are pairwise distinct.

(AAC26, PP/BlockCopies.lean, PP/RenamingGroup.lean, for the mixed-alphabet copies ι_c and their weighted sums; copies along every size-preserving injection, and weighted copy data on every coordinate alphabet, are this roadmap's.)

### Examples

On the binary alphabet: F(π_({0})), N_({0})(⊤), zero, their sums on disjoint coordinates and their lifts. On the mixed alphabet: two weighted copies with weights 1/√2.

### Dependencies

4.1 uses Layer 1. 4.2 uses 4.1 and 2.1. 4.3 uses 4.1, 1.2 and 1.3. 4.4 and 4.5 use 4.1–4.3 and Layer 2. 4.6 and 4.7 use 4.4, 4.5 and 2.4.

## Layer 5: Entropy profiles

### 5.1 The entropy profile of a filtration

Define, for a filtration x on I:

- the entropy levels h_x(t) = H_I(x^I_t);
- the entropy quantile q_x(h) = sup {t : h_x(t) ≥ h} for 0 < h ≤ H(I);
- the profile measure μ^I_x, the image of Lebesgue measure on (0, H(I)] under q_x.

The API: h_x is decreasing (3.2) and left-constant with finitely many values. It equals H(I) for small t and 0 for large t. For 0 < h ≤ H(I), {t : h_x(t) ≥ h} = (−∞, q_x(h)], that is, q_x(h) ≥ t iff h_x(t) ≥ h.

Lean: `Alphabet.profileQuantile`, the supremum over all reals t, read for 0 < h ≤ H(I).

*Needs:* 4.1, 3.2.

**Checks.**

- Binary alphabet, I = {0}, x = F(π_I): h_x = log 2 for t ≤ 1 and 0 after, q_x = 1 on (0, log 2], and μ^I_x = (log 2)·δ_1.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 5.2 Properties of the entropy quantile

Prove, for a filtration x on I:

- q_x is a decreasing step function with finitely many values, and q_x ≥ 0 when x is nonnegative;
- μ^I_x([t, ∞)) = h_x(t) for every t, so μ^I_x is the finite measure of total mass H(I) with these tails, and ∫_0^(H(I)) φ(q_x(h)) dh = ∫ φ dμ^I_x for every measurable φ ≥ 0 and every integrable φ;
- q_(F(π_I)) = 1 and q_(N_I(⊤)) = −1.

Route: by the API of 5.1, Lebesgue measure of {h ∈ (0, H(I)] : q_x(h) ≥ t} is that of (0, h_x(t)], which is h_x(t). The values of q_x are among the finitely many jump times of h_x. For a nonnegative x, h_x(t) = H(I) for t ≤ 0. The two one-step values come from the restricted levels π_I, ⊤ of F(π_I) and of N_I(⊤), with jumps at 1 and at −1.

*Needs:* 5.1, 4.2.

**Checks.**

- *Inverse transform sampling.* For 0 < h < H(I), q_x(h) is Tau Ceti `MeasureTheory.Measure.upperQuantile` of μ^I_x/H(I) at the level 1 − h/H(I). Lower and upper quantiles differ at countably many levels, so the image statement agrees with `MeasureTheory.Measure.map_quantile_volume_Ioo`, reflected and rescaled.
- Binary alphabet, I = {0}: N_I(⊤) has h = log 2 for t ≤ −1 and 0 after, so q = −1.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/PartitionPathNorm.lean.)

### 5.3 The profile pairing and distance

Define, for filtrations x, x′ on I, the profile pairing ⟨x, x′⟩_I = ∫_0^(H(I)) q_x q_(x′) dh and the profile distance d_I(x, x′) = (∫_0^(H(I)) (q_x − q_(x′))² dh)^(1/2). Lean: `Alphabet.profilePairing` and `Alphabet.profileDist`, integrals over (0, H(I)].

Prove, for filtrations x, x′ on I:

- (a) The pairing is symmetric, and ⟨D_ξ x, D_(ξ′) x′⟩_I = ξξ′⟨x, x′⟩_I.
- (b) d_I(x, x′)² = ⟨x, x⟩_I + ⟨x′, x′⟩_I − 2⟨x, x′⟩_I, and ⟨x, x′⟩_I² ≤ ⟨x, x⟩_I·⟨x′, x′⟩_I.
- (c) ⟨L^I_ϱ x, x′⟩_I = ϱ⟨F(π_I), x′⟩_I + ⟨x, x′⟩_I for every real ϱ, ⟨N_I(⊤), x′⟩_I = −⟨F(π_I), x′⟩_I, and ⟨F(π_I), x′⟩_I = ∫ t dμ^I_(x′).
- (d) Being on a common chain over I is symmetric. Every filtration on I is on a common chain with F(π_I), with zero and with N_I(⊤), and x is on one with D_ξ x for every ξ > 0. If x, x′ are on a common chain, so are D_ξ x, D_(ξ′) x′ and L^I_ϱ x, L^I_σ x′ for all ξ, ξ′ > 0 and all real ϱ, σ. For all x, x′, d_I(L^I_ϱ x, L^I_ϱ x′) = d_I(x, x′).
- (e) If Y is supported on I and Y ≤ Y′, then F(Y), F(Y′) are on a common chain over I, and ⟨F(Y), F(Y′)⟩_I = H_I(Y′).

Route:

- q_(D_ξ x) = ξ·q_x, since h_(D_ξ x)(t) = h_x(t/ξ). And q_(L^I_ϱ x) = q_x + ϱ, since the restriction of the lift is shifted (4.2).
- (b) is the Cauchy–Schwarz inequality in L²(0, H(I)).
- (d) Restricted levels of the lifts and dilations are those of x, x′, and F(π_I), zero and N_I(⊤) have the restricted levels π_I and ⊤, comparable with every partition supported on I.
- (e) The restricted levels of F(Y) are π_I, Y, ⊤, with entropies H(I), H_I(Y), 0. So q_(F(Y)) is 1 on (0, H_I(Y)] and 0 after.

*Needs:* 5.1, 5.2, 4.2, 4.4, 4.5; Mathlib `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- Binary alphabet, I = {0}: ⟨F(π_I), F(π_I)⟩_I = log 2, ⟨F(π_I), N_I(⊤)⟩_I = −log 2, and d_I(F(π_I), N_I(⊤))² = log 2 + log 2 + 2 log 2 = 4 log 2 = ∫_0^(log 2) (1 − (−1))² dh.
- *Wasserstein form.* For I ≠ ∅, d_I(x, x′) = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I)). Substitute u = 1 − h/H(I): for almost every u, u ↦ q_x(H(I)(1 − u)) is the quantile function of μ^I_x/H(I) (Check of 5.2), and the 2-Wasserstein distance of two laws on ℝ is the L² distance of their quantile functions on (0, 1) (Tau Ceti `TauCeti.WassersteinSpace.isometry_quantileLp`). In the example above the laws are δ_1 and δ_(−1), with W₂ = 2, and d_I = (4 log 2)^(1/2) = (log 2)^(1/2)·2. Without the factor H(I)^(1/2) the two sides would differ.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/PartitionPathNorm.lean; the source proves the clauses of (c) and (d) on lifts for nonnegative shifts, and their form for every real shift is this roadmap's.)

### 5.4 Independence of the support and the norm

Prove: if x, x′ are on a common chain over I and over I′, then ⟨x, x′⟩_I = ⟨x, x′⟩_(I′). Define the norm of a finitely supported filtration as ‖x‖ = ⟨x, x⟩_I^(1/2) for any I on which x is a filtration, and ‖x‖ = 0 for every other path. The first statement makes the norm well defined, so ‖x‖² = ⟨x, x⟩_I for every such I.

Route:

- Both are filtrations on J = I ∩ I′ (4.3). Compare I with J ⊆ I, and put D = H(I) − H(J).
- By 3.3(a) and 1.3(a), h^I_x(t) = h^J_x(t) for t > 0 and h^J_x(t) + D for t ≤ 0. So the profile over I is the profile over J with its block of zeros lengthened by D. The positive part keeps its place, and the negative part moves right by D.
- Products of two positive parts and of two negative parts are unchanged. A difference could come only from an h with q_x(h) > 0 > q_(x′)(h), or conversely.
- Suppose D > 0, and let t > 0. The level x_t is supported on J, and x′^I_0 = x′^J_0 ⊓ π_(I ∖ J) (1.3(a)). The two are comparable only as x′^I_0 ≤ x_t, which gives x′^J_0 ≤ x_t by changing the coordinates in I ∖ J. So h_x(t) ≤ h_(x′)(0) for all t > 0, over J and over I. Hence no h has q_x(h) > 0 > q_(x′)(h), and symmetrically.
- A filtration is on a common chain with itself.

*Needs:* 5.3, 4.3, 3.3, 1.3.

**Checks.**

- *Both common chains are needed.* Binary alphabet, J = {0}, I = {0, 1}, x = F(π_J) and x′ = N_J(⊤). Over J the restricted levels are π_J and ⊤, and ⟨x, x′⟩_J = −log 2. Over I the restricted levels include π_({0}) (of x) and π_({1}) (of x′, by 1.3(a)), which are incomparable. There q_x = 1 on (0, log 2] and 0 after, and q_(x′) = 0 on (0, log 2] and −1 after, so ⟨x, x′⟩_I = 0.
- ‖F(π_({0}))‖² = log 2, computed over {0} or over {0, 1}.

(AAC26, PP/PartitionPathNorm.lean.)

### 5.5 Properties of the norm

Prove, for finitely supported filtrations:

- ‖x‖² = ∫ t² dμ^I_x for every I on which x is a filtration;
- ‖D_ξ x‖ = ξ‖x‖, and ‖x‖ = 0 iff x = zero;
- ‖g·x‖ = ‖x‖ for g ∈ 𝒢, and ‖C_ι x‖ = ‖x‖ for every size-preserving injection ι;
- ‖x + x′‖² = ‖x‖² + ‖x′‖² for x on I and x′ on I′ disjoint from I, and likewise ‖Σ_j x_j‖² = Σ_j ‖x_j‖² for pairwise disjoint sets;
- d_I(D_ξ x, D_(ξ′) x) = abs(ξ − ξ′)·‖x‖ and d_I(x, zero) = ‖x‖;
- ‖pow_c(x)‖ = ‖Σ_j x_j‖ for x_j on I_j, and ‖T_W x‖ = ‖x‖ under the injectivity of 4.7(b).

Route:

- The first clause is 5.2 with φ(t) = t².
- *Disjoint sums.* h_(x+x′) over I ∪ I′ equals h_x + h_(x′) at every t, by the restricted sums of 4.5 and 3.3(b). So μ_(x+x′) = μ_x + μ_(x′).
- *Invariance.* Elements of 𝒢 preserve the entropies of restricted levels on a set containing their own (3.3(c)), and copies are transports (4.7(a)).
- *Zero.* ‖x‖ = 0 forces μ^I_x = H(I)·δ_0. Then h_x(t) = 0 for t > 0 and H(I) for t ≤ 0. Strictness (3.2) gives x^I_t = ⊤ for t > 0 and x^I_t = π_I for t ≤ 0, so x = zero.
- *Copies.* Combine additivity, invariance and ‖D_ξ x‖ = ξ‖x‖: ‖pow_c(x)‖² = Σ_j q_j·q_j⁻¹·‖x_j‖² and ‖T_W x‖² = Σ_c w_c²·‖x‖².

*Needs:* 5.2–5.4, 4.5–4.7, 3.2, 3.3.

**Checks.**

- The witness of 4.7 without injectivity has squared norm (log 2)/2 = ‖x‖²/2.
- One block with q_0 = 2: ‖pow_c(x)‖² = 2·(1/2)·‖x‖².

(AAC26, PP/PartitionPathNorm.lean, PP/BlockCopies.lean; the source states the clauses on block copies and weighted copy sums on the mixed alphabet, and their form on every coordinate alphabet, with ‖C_ι x‖ = ‖x‖ for every size-preserving injection ι, is this roadmap's.)

### 5.6 The Gram formula

Prove: let x, x′ be filtrations on I on a common chain over I. Let π_I = Y_0 < Y_1 < ⋯ < Y_r = ⊤ be any strict chain of partitions supported on I that contains every restricted level x^I_t and x′^I_t. Such a chain exists, since these levels, with π_I and ⊤, form a finite chain. Put ξ_i = sup {t : x^I_t ≤ Y_i} and ξ′_i = sup {t : x′^I_t ≤ Y_i} for i < r. Then ξ_0 ≤ ⋯ ≤ ξ_(r−1), x^I_t ≤ Y_i iff t ≤ ξ_i, likewise for x′, and

⟨x, x′⟩_I = Σ_(i<r) ξ_i ξ′_i e_i, with e_i = H_I(Y_i) − H_I(Y_(i+1)) > 0.

For r ≥ 1, x is nonnegative iff ξ_0 ≥ 0. So the nonnegative case is the instance ξ_0, ξ′_0 ≥ 0.

The hypothesis on the chain implies the other two: members of a chain are pairwise comparable, so x and x′ are on a common chain over I, and every Y_i lies above Y_0 = π_I, so it is supported on I. Lean: `Alphabet.profilePairing_eq_sum`, with the chain indexed by {0, …, r} and the hypothesis that every restricted level of x and of x′ is one of the Y_i.

Route:

- The restricted levels of x form a finite chain (4.1), and those of x and x′ are pairwise comparable by hypothesis. ξ_i is finite, because x^I_t = π_I for small t and = ⊤ for large t, with ⊤ ≰ Y_i for i < r. The supremum is attained, because x^I is left-constant.
- On (H_I(Y_(i+1)), H_I(Y_i)], q_x = ξ_i: every x^I_t is a member Y_m of the chain, and H_I is strictly decreasing along it (3.2). So h_x(t) ≥ h exactly when m ≤ i, that is when x^I_t ≤ Y_i. So e_i > 0, and the integral is the sum.
- Nonnegativity: x_t = ⊥ for t ≤ 0 iff x^I_t = π_I for t ≤ 0.

*Needs:* 5.2, 5.3, 4.1, 3.2.

**Checks.**

- Binary alphabet, I = {0, 1}, with the chain π_I < π_({0}) < ⊤ and e = (log 2, log 2). x = F(π_({0})) has ξ = (0, 1), and ⟨x, x⟩_I = log 2. x′ = N_I(⊤) has ξ′ = (−1, −1), and ⟨x, x′⟩_I = −log 2, which agrees with 5.3(c).
- *The chain must contain every restricted level.* The same x on the chain π_I < ⊤, which omits its level π_({0}): x^I_t ≤ π_I iff t ≤ 0, so ξ_0 = 0, and the sum would be 0·0·2 log 2 = 0, not ⟨x, x⟩_I = log 2.
- r = 0 exactly when I = ∅. Then every pairing is 0.

(AAC26, PP/AntitoneCastSucc.lean, on the binary alphabet for filtrations that are ⊥ at times t ≤ 0, with all ξ_i ≥ 0; the form on every coordinate alphabet with negative times is this roadmap's.)

### Examples

On the binary alphabet: the profiles of F(Y) for the partitions Y supported on {0, 1}, of N_I(⊤) and of lifts, with their pairings computed by the Gram formula.

### Dependencies

5.1 uses Layer 4 and 3.2. 5.2 uses 5.1 and 4.2. 5.3 uses 5.1, 5.2, 4.2, 4.4 and 4.5. 5.4 uses 5.3 and 3.3. 5.5 uses 5.2–5.4, 4.5–4.7, 3.2 and 3.3. 5.6 uses 5.2, 5.3, 4.1 and 3.2.

## Layer 6: Convolution along a chain

Throughout, L is a continuous rank lattice with its complete-lattice structure (ContinuousRankLatticesAndFiltrations 1.3(d)), and x, y, z are L² filtrations of L. Write N_c(x, y) = ⨆_b (x_b ⊓ y_(c−b)), so that (x ∗ y)_c = ⨅_(c′<c) N_(c′)(x, y) (7.1 there). This layer belongs with the laws of convolution, ContinuousRankLatticesAndFiltrations 7.2, which does not state it. It is stated here in a layer of its own, depends on nothing else in this roadmap, and rests on ContinuousRankLatticesAndFiltrations alone.

### 6.1 Associativity under a distributive law

Prove: suppose that z_b ⊓ ⨆_a (x_a ⊓ y_(e−a)) = ⨆_a (z_b ⊓ x_a ⊓ y_(e−a)) for all real b, e. Then (x ∗ y) ∗ z = x ∗ (y ∗ z).

Route:

- N_c(x, y) decreases in c, so (x ∗ y)_c ≥ N_c(x, y).
- Fix c′ < c, e and δ > 0. Then (x ∗ y)_e ⊓ z_(c′−e) ≤ N_(e−δ)(x, y) ⊓ z_(c′−e), which equals ⨆_a (x_a ⊓ y_(e−δ−a) ⊓ z_(c′−e)) by the hypothesis.
- Each term satisfies y_(e−δ−a) ⊓ z_(c′−e) ≤ N_(c′−δ−a)(y, z) ≤ (y ∗ z)_(c′−δ−a). So it lies below x_a ⊓ (y ∗ z)_(c′−δ−a) ≤ N_(c′−δ)(x, y ∗ z).
- Hence ((x ∗ y) ∗ z)_c ≤ N_(c′−δ)(x, y ∗ z) for all c′ < c and δ > 0, so ((x ∗ y) ∗ z)_c ≤ (x ∗ (y ∗ z))_c.
- Both sides have first moment m(x) + m(y) + m(z) (7.2(b) there). A levelwise inequality between L² filtrations with equal first moments is an equality (8.1(d) there).

*Needs:* ContinuousRankLatticesAndFiltrations §1.3, §7.1, §7.2, §8.1.

**Checks.**

- *Associativity fails in general.* In K² with normalised dimension take three distinct lines ℓ₁, ℓ₂, ℓ₃, and x = 1_(ℓ₁), y = 1_(ℓ₂), z = 1_(ℓ₃). Then x ∗ y = y ∗ z = const_1 (ContinuousRankLatticesAndFiltrations 7.1, Checks). So (x ∗ y) ∗ z = shift_1(1_(ℓ₃)) and x ∗ (y ∗ z) = shift_1(1_(ℓ₁)), which differ at level 3/2.
- In that example the hypothesis fails: for 0 < e < 1 and 0 < b ≤ 1, z_b ⊓ N_e(x, y) = ℓ₃ ⊓ K² = ℓ₃, while every term z_b ⊓ x_a ⊓ y_(e−a) is ℓ₃ ⊓ ℓ₁, ℓ₃ ⊓ ℓ₂ or 0.

(AAC26, SRI/StepsClosed.lean, SRI/AtTopGe.lean.)

### 6.2 Filtrations on one chain

Prove:

- (a) If every value of x is comparable with every value of y, then (x ∗ y) ∗ z = x ∗ (y ∗ z) for every z.
- (b) For all a, b ≥ 0, ((a + b)·z) ∗ y = (a·z) ∗ ((b·z) ∗ y).

Lean: `supConv_assoc_of_comparable` for (a) and `supConv_filtrationDilation_add` for (b).

Route:

- (a) The family a ↦ x_a ⊓ y_(e−a) lies in the chain formed by the values of x and y, so it is directed. The meet with z_b distributes over its join (ContinuousRankLatticesAndFiltrations 1.3(d)), and 6.1 applies.
- (b) The values of a·z and b·z are values of z, or ⊤ and ⊥ when a scalar is 0 (3.3(b) there). So they are pairwise comparable, and (a) gives ((a·z) ∗ (b·z)) ∗ y = (a·z) ∗ ((b·z) ∗ y). Finally (a·z) ∗ (b·z) = (a + b)·z. For a, b > 0, (a·z)_s ⊓ (b·z)_(c−s) = z_(max(s/a, (c−s)/b)), since z decreases. The maximum is at least c/(a + b), with equality at s = ac/(a + b). So the join over s is z_(c/(a+b)), and the meet over c′ < c of the z_(c′/(a+b)) is z_(c/(a+b)) by left-continuity (3.1 there). If a scalar is 0, its dilation is const_0, and const_0 ∗ w = w (7.2(a) there).

*Needs:* 6.1; ContinuousRankLatticesAndFiltrations §1.3, §3.1, §3.3, §7.1, §7.2.

**Checks.**

- *Comparability is needed.* The three lines of 6.1, whose values ℓ₁ and ℓ₂ are incomparable.
- For z = const_c, both sides of (b) are shift_((a+b)c)(y), by 7.2(a) there.

(AAC26, SRI/AtTopGe.lean, where the split of (b) occurs inside a proof; (a), and the derivation of (b) from it, are this roadmap's.)

### Examples

Filtrations of the measure algebra of a probability space, where x ∗ y is the filtration of X + Y and comparability of all values holds for comonotone X and Y. The three lines in K².

### Dependencies

6.1 uses ContinuousRankLatticesAndFiltrations §1.3, §7.1, §7.2 and §8.1. 6.2 uses 6.1 and ContinuousRankLatticesAndFiltrations §1.3, §3.1, §3.3, §7.1 and §7.2.

## Layer 7: Independent closed classes

Throughout, M is a finite-mass system over a commutative ring R.

### 7.1 Closed classes and independence

Define a closed class 𝒲 of M: a family of sets 𝒲(ι) ⊆ Sub(ι), one for each finite ι, containing 0 and closed under ∩, + and images and preimages under R-matrices. Equivalently, it is a submodule system on W whose distinguished subspaces are distinguished in M (ContinuousRankLatticesAndFiltrations 9.1). Closed classes 𝒲, 𝒲′ are independent if rank(S ⊠ T) = rank(S)·rank(T) for all finite ι, κ, S ∈ 𝒲(ι) and T ∈ 𝒲′(κ). An L² filtration y has steps in 𝒲 if y_a ∈ 𝒲(1) for every a. Lean: `IsClosedClass` and `AreIndependentClasses`, with the rectangle product S ⊠ T of ContinuousRankLatticesAndFiltrations 9.2 as `rectangleProduct`.

Prove:

- (a) The family generated by a set 𝒰 ⊆ Sub(1) (ContinuousRankLatticesAndFiltrations 9.4) is the least closed class containing 𝒰, and its rank-distance closure (12.5 there) is a closed class. For generated classes, independence is that of 13.3 there.
- (b) A closed class contains W^ι, U^ι for U ∈ 𝒲(1), and the direct sums, products, column images and rectangle products of its members (9.2 there).
- (c) Independence is symmetric. If two closed classes are independent, then W = 0 or the mass is 1.

Route: W^ι is the preimage of 0 under the zero matrix, and the constructions of 9.2 there are images, preimages and intersections. T ⊠ S is the image of S ⊠ T under the exchange of coordinates, which preserves rank. For (c), apply 13.3(a) there to the families generated by W inside the two classes.

*Needs:* ContinuousRankLatticesAndFiltrations §9.1, §9.2, §9.4, §10.2, §12.5, §13.3.

**Checks.**

- Sub(·) of M is a closed class, and the family generated by ∅ is the least one (9.4(b) there).
- With 𝒲 = 𝒲′ the family generated by ∅, independence at S = W and T = W reads mass = mass², as in (c).

(AAC26, GM/Closed.lean, GM/HSInf.lean, GM/LowSub.lean.)

### 7.2 Meets with powers of an independent subspace

Prove: let 𝒲, 𝒲′ be closed and independent, and U ∈ 𝒲′(1). For S, S′ ∈ 𝒲(ι), a κ × ι matrix t, V_i ∈ 𝒲(1) (i ∈ κ) and a ρ × κ matrix v:

- rank(S ∩ U^ι) = rank(S)·rank(U);
- (S + S′) ∩ U^ι = (S ∩ U^ι) + (S′ ∩ U^ι);
- tS ∩ U^κ = t(S ∩ U^ι);
- Σ_i v_i·(V_i ∩ U) = (Σ_i v_i·V_i) ∩ U^ρ.

Route:

- With T = U in one coordinate, S ⊠ U is S ∩ U^ι after reindexing ι × 1 = ι.
- Second identity: the right side lies in the left. By modularity and the first identity, both have rank (rank S + rank S′ − rank(S ∩ S′))·rank U, and rank is strictly monotone (ContinuousRankLatticesAndFiltrations 10.2).
- Third: t(S ∩ U^ι) ⊆ tS ∩ U^κ. Rank–nullity (10.2 there), with the first identity for S, S ∩ ker t and tS, gives equal ranks.
- Fourth: the third for ∏_i V_i ∈ 𝒲(κ), since ∏_i (V_i ∩ U) = (∏_i V_i) ∩ U^κ.

*Needs:* 7.1; ContinuousRankLatticesAndFiltrations §9.2, §10.2.

**Checks.**

- U = W gives S ∩ W^ι = S and rank(S)·1 at mass 1, and U = 0 gives 0.
- *Independence is needed.* In the field system of K² over K with normalised rank (mass 1), take 𝒲 = 𝒲′ = all subspaces and S = U = a line ℓ: rank(ℓ ∩ ℓ) = 1/2, but rank(ℓ)·rank(ℓ) = 1/4.

(AAC26, GM/Closed.lean for the first and fourth identities, GM/HSInf.lean for the second and third.)

### 7.3 Box sums of filtrations with independent steps

Prove: let M have mass 1, and let 𝒲, 𝒲′ be closed and independent. For L² filtrations y, y′ with steps in 𝒲 and z, z′ with steps in 𝒲′:

- (a) ν_(y∗z, y′∗z′) is the image of ν_(y,y′) ⊗ ν_(z,z′) under ((s, t), (u, w)) ↦ (s + u, t + w).
- (b) d(y ∗ z, y′ ∗ z′)² = d(y, y′)² + d(z, z′)² + 2(m(y) − m(y′))(m(z) − m(z′)). In particular the Pythagorean identity holds when m(y) = m(y′) or m(z) = m(z′).
- (c) For x, y with steps in 𝒲 and z with steps in 𝒲′, (x ∗ y) ∗ z = x ∗ (y ∗ z).

Route:

- (a) (outline) Put n_c = ⨆ {y_b ⊓ z_(c₁) : b, c₁ ∈ ℚ, b + c₁ > c}. Every such term lies below y_b ⊓ z_(c−b), and for c″ < c every y_b ⊓ z_(c−b) lies below a term of n_(c″). So (y ∗ z)_c = ⨅_(c′<c) n_(c′) (ContinuousRankLatticesAndFiltrations 7.1), and likewise for n′_e, built from y′ and z′.
  - *Finite joins.* For finite sets F, F′ of such pairs, the partial joins n_F of n_c and n′_(F′) of n′_e are joins of meets of members of 𝒲(1) with members of 𝒲′(1). Finite joins of meets of the two decreasing chains y, y′ in 𝒲(1), and likewise of z, z′ in 𝒲′(1), form distributive lattices on which joins and meets are those of the corresponding finite unions of quadrants (ContinuousRankLatticesAndFiltrations 2.2). By 7.2, meets with members of 𝒲′ distribute over sums in 𝒲. So the rank of n_F ⊓ n′_(F′) follows by inclusion–exclusion from the products rank(y_b ∩ y′_(b′))·rank(z_(c₁) ∩ z′_(e₁)) that independence gives. It is the mass, under ν_(y,y′) ⊗ ν_(z,z′), of the union of the products Q(b, b′) × Q(c₁, e₁) over the pairs (b, c₁) ∈ F and (b′, e₁) ∈ F′.
  - *Countable joins.* As F and F′ grow along enumerations, these joins form directed families. Meets distribute over directed joins, and val passes to their joins (1.3(b), (d) there), while the measure is continuous from below. So val(n_c ⊓ n′_e) is the mass of {s + u > c, t + w > e}.
  - *Regularisation.* The meets over c′ < c and e′ < e are codirected (1.3(b) there), and the measure is continuous from above. So val((y ∗ z)_c ⊓ (y′ ∗ z′)_e) is the mass of {s + u ≥ c, t + w ≥ e}, the quadrant mass of the image measure, and quadrants determine finite measures (4.1 there).

  The step that carries the difficulty is the inclusion–exclusion bookkeeping over the finite unions of quadrants.
- (b) Integrate ((s + u) − (t + w))² against the product of two measures of mass 1, with ∫ (s − t) dν_(y,y′) = m(y) − m(y′) (4.3(a), 5.1 there).
- (c) x_a ⊓ y_(e−a) ∈ 𝒲(1) for every a. Finite partial joins of these form a directed family. By 7.2 the meet with z_b ∈ 𝒲′(1) distributes over each finite join, and by ContinuousRankLatticesAndFiltrations 1.3(d) over the directed join. So 6.1 applies.

*Needs:* 7.1, 7.2, 6.1; ContinuousRankLatticesAndFiltrations §1.3, §2.2, §§4.1–4.3, §5.1, §7.1, §7.2.

**Checks.**

- z = z′ = const_c, whose steps W and 0 lie in every closed class: y ∗ const_c = shift_c(y), ν_(shift_c y, shift_c y′) is the translate of ν_(y,y′) by (c, c), and d(shift_c y, shift_c y′) = d(y, y′), as (b) predicts.

(AAC26, GM/Closed.lean, GM/HSInf.lean, SRI/StepsClosed.lean; GM/Closed.lean has the Pythagorean identity under m(y) = m(y′), and the formula of (b) with the cross term is this roadmap's.)

### 7.4 Graded systems along a chain in a closed class

Prove: let 𝒲, 𝒲′ be closed and independent, and let C : W = c_0 ⊇ ⋯ ⊇ c_n = 0 be a chain with all c_j ∈ 𝒲(1). Let gr_C(M) be its graded system and gr(S) = ∏_j (S ∩ c_j^ι + c_(j+1)^ι) the lax morphism of ContinuousRankLatticesAndFiltrations 12.4(b). For S_0, …, S_(n−1) ∈ Sub(ι), let fr(S) be the distinguished subspace of gr_C(M) with pieces S_j ∩ c_j^ι + c_(j+1)^ι. Then:

- the frames fr(S) of the families with all S_j ∈ 𝒲(ι) form a closed class of gr_C(M);
- the graded images of members of 𝒲′ form a closed class of gr_C(M);
- the two classes are independent;
- gr commutes with +, ∩, images and preimages on 𝒲′.

Route (outline): the rank of a rectangle product of a frame with a graded image is computed piece by piece, and each piece S_j ∩ c_j^ι + c_(j+1)^ι lies in 𝒲 when S_j does. Closedness of the second class uses that gr commutes with the operations on 𝒲′, which follows from 7.2 applied to U = c_j and U = c_(j+1). The step that carries the difficulty is this commutation for preimages, where the lax inclusion of 12.4(a) there must be an equality.

*Needs:* 7.1, 7.2; ContinuousRankLatticesAndFiltrations §12.3, §12.4.

**Checks.**

- n = 1: gr_C(M) = M and gr is the identity, so the statements reduce to the closedness and independence of 𝒲 and 𝒲′.

(AAC26, GM/HSInf.lean, FM/FiniteMassSubmoduleSystemLaxHom.lean.)

### Examples

The field system of K^n with normalised rank, n ≥ 2, where the full class is not independent of itself: a line ℓ in one coordinate has ℓ ⊠ ℓ = ℓ of rank 1/n, against rank(ℓ)² = 1/n². For n = 1 the full class is independent of itself, since in bases adapted to S and T the rectangle product S ⊠ T has dimension dim(S)·dim(T). The family generated by ∅. Constant filtrations, whose steps lie in every closed class.

### Dependencies

7.1 uses ContinuousRankLatticesAndFiltrations §9.1, §9.2, §9.4, §10.2, §12.5 and §13.3. 7.2 uses 7.1. 7.3 uses 7.1, 7.2, 6.1 and ContinuousRankLatticesAndFiltrations §1.3, §2.2, §§4.1–4.3, §5.1, §7.1 and §7.2. 7.4 uses 7.2 and ContinuousRankLatticesAndFiltrations §12.3 and §12.4.

## Layer 8: Column systems and the axiom packages

Throughout, N is a coordinate alphabet, and paths, filtrations and 𝒢 are those of Layers 2 and 4.

### 8.1 Column systems

Define a column system of shape ρ × κ, s = (v, x, β): an integer ρ × κ matrix v and, for each column i ∈ κ, a path x_i (its label) and a real β_i (its shift). For a predicate Q on paths, s is Q-admissible if all labels satisfy Q and v has the unit-column condition. s is supported on I if all labels are filtrations on I. Define the constructions:

- [s u; 0 s′], of shape (ρ ⊔ ρ′) × (κ ⊔ κ′), with blocks v, u, 0, v′ and the labels and shifts of s and s′, and s ⊕ s′ = [s 0; 0 s′];
- the identity system Id(x, β), with v the identity of ρ;
- relabelling: a map applied to every label; the transport g·s for a permutation g, with every label transported; s with shifts β;
- D_ξ s, with labels dilated and shifts multiplied by ξ;
- s with column i multiplied by an integer q and β_i raised by c;
- the two-column test T(x, x′, ϑ): one row (1 1), labels x, x′, shifts 0, ϑ.

A column functional is a real function on column systems of all finite shapes.

*Needs:* 4.1, 4.2; Mathlib `Matrix`, `Matrix.fromBlocks`.

**Checks.**

- Id(x, β) is Q-admissible iff all labels satisfy Q. T(x, x′, ϑ) is Q-admissible when Q(x) and Q(x′), since its two columns equal e_1 = (1).
- A system with no rows has the unit-column condition vacuously.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 8.2 Row allocations and shift subgradients

Define, for an integer ρ × κ matrix v and sh ∈ ℝ^κ, a row allocation of (v, sh): a real ρ × κ matrix w ≥ 0 with w_ji = 0 where v_ji = 0, all row sums 1 and column sums sh_i. Define E(v, w) = Σ_(j,i) (w_ji log abs(v_ji) + negMulLog(w_ji)), over the entries with v_ji ≠ 0 (Mathlib `Real.negMulLog`). For a column functional J and a column system s, sh is a shift subgradient of J at s if J(s) + Σ_i sh_i(β_i − s.β_i) ≤ J(s with shifts β) for all β ∈ ℝ^κ.

The API:

- a row allocation of (v, sh) has Σ_i sh_i = card ρ, and exists only if no row of v vanishes;
- E(v, w) ≤ Σ_j log(Σ_i abs(v_ji)), with equality iff w_ji = abs(v_ji)/Σ_i′ abs(v_ji′). This is the Gibbs inequality for each row.

Route: in row j, over the entries with v_ji ≠ 0, the contribution to E(v, w) is −Σ_i w_ji log(w_ji/abs(v_ji)). The log-sum inequality, Tau Ceti `TauCeti.sum_mul_log_div_le_of_nonneg`, with a = w_j and b = abs(v_j), bounds Σ_i w_ji log(w_ji/abs(v_ji)) below by 1·log(1/Σ_i abs(v_ji)), since the row sum of w is 1. Its equality case, Tau Ceti `TauCeti.sum_mul_log_div_eq_iff`, gives w_j = c·abs(v_j), and the row sum fixes c = 1/Σ_i abs(v_ji).

*Needs:* 8.1; Mathlib `Real.negMulLog`; Tau Ceti `TauCeti.sum_mul_log_div_le_of_nonneg`, `TauCeti.sum_mul_log_div_eq_iff`.

**Checks.**

- v = (1 1): the allocations are (λ, 1 − λ) for λ ∈ [0, 1], and E = negMulLog λ + negMulLog(1 − λ), at most log 2 = log(1 + 1), with equality at λ = 1/2.
- v = (2): w = (1) and E = log 2.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 8.3 The column axioms

Define CA(Q, f) for a predicate Q and a column functional f. In the axioms the systems s and s′ are Q-admissible, and so are the identity system of diag, whose labels satisfy Q, and the block system of triangular. The transported and relabelled systems of move and context carry no hypothesis.

- (add) f(s ⊕ s′) = f(s) + f(s′).
- (diag) f(Id(x, β)) = Σ_j β_j.
- (mono) Let p be an integer ρ′ × ρ matrix with an integer two-sided inverse and q an integer κ × κ′ matrix with s′.v = p·s.v·q. Suppose that q_ii′ ≠ 0 implies that column i of s and column i′ of s′ have the same label and s′.β_(i′) ≤ s.β_i. Then f(s′) ≤ f(s).
- (triangular) f(s ⊕ s′) ≤ f([s u; 0 s′]).
- (move) f(g·s) = f(s) for g ∈ 𝒢.
- (context) If s is supported on I, Q(x′) and x′ is a filtration on I′ disjoint from I, replacing every label x by x + x′ does not change f.
- (raise) Raising every shift by c adds card(ρ)·c.

*Needs:* 8.1, 2.1, 4.1, 4.2.

**Checks.**

- diag excludes the zero functional: for a label x with Q(x), which the closure conditions of 8.5 (a later section, used by this Check only) provide through Q(zero), one column with β = (1) has f(Id(x, β)) = 1. A nonzero β may still give 0, as β = (1, −1) does.
- The integrated column rank of 9.6 (a later section, used by this Check only) with F constant equal to const_0 satisfies CA.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 8.4 Prime-defect and Gaussian functional axioms

Define, for column functionals J and Δ = (Δ_ℓ)_(ℓ ∈ ℕ), the prime-defect axioms PD(Q, J, Δ). The family is indexed by ℕ, and the axioms are required at primes ℓ only (Mathlib `Nat.Prime`). As in 8.3, the system s is Q-admissible in (prime), (le), (star) and in the axioms (unit), (scale) and (convex) below; in (prime) and (unit) so is the modified system. For every prime ℓ:

- CA(Q, Δ_ℓ);
- (prime) Δ_ℓ(s with column i multiplied by ℓ and β_i raised by 1) = Δ_ℓ(s);
- (le) Δ_ℓ(s) ≤ J(s).

PD(Q, J, Δ) also asks, for finitely many primes at once, (star): for every Q-admissible s, finite set P of primes and ε > 0, there are a shift subgradient sh of J at s and a row allocation w of (s.v, sh) with Σ_(ℓ ∈ P) log ℓ·(J(s) − Δ_ℓ(s)) ≤ E(s.v, w) + ε.

Define the Gaussian functional axioms GF(Q, J, Δ): CA(Q, J), PD(Q, J, Δ), and:

- (unit) J does not change when one column is multiplied by a nonzero integer;
- (scale) J(D_ξ s) = ξ·J(s) for ξ > 0;
- (convex) β ↦ J(s with shifts β) is convex on ℝ^κ (Mathlib `ConvexOn`);
- (pair) if Q(x), Q(x′) and x, x′ are filtrations on I on a common chain over I, then J(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ).

The API, for G(d, ϑ) = E max(dZ − ϑ, 0) (Lean: `gaussianExcess`):

- G(d, ϑ) = G(abs(d), ϑ), G(0, ϑ) = max(−ϑ, 0), and G(d, 0) = abs(d)/√(2π);
- ϑ ↦ ϑ + G(d, ϑ) = E max(dZ, ϑ) is increasing and convex.

Remark on the axioms. Convexity in the shifts holds for the integrated column rank of every mass-one system (9.4), and so for every functional represented by one. The axioms constrain Δ_ℓ only at primes.

*Needs:* 8.2, 8.3, 5.3; Mathlib `ProbabilityTheory.gaussianReal`, `ConvexOn`, `Nat.Prime`.

**Checks.**

- G(1, 0) = E max(Z, 0) = 1/√(2π) ≈ 0.399.
- For x a filtration on I with Q(x), pair at x′ = x, where d = 0, reads J(T(x, x, ϑ)) = max(ϑ, 0), which agrees with 9.3 for F(x) = const_0 (a later section, used by this Check only).
- *Admissibility is needed in star.* The system with one row and one column, v = (0), any label and any shift, has no row allocation, since a row allocation vanishes where v does and has row sum 1. So star asked of it fails for every J and Δ. It is not Q-admissible: (0) is not the unit column (1). A Q-admissible v has every e_j as a column, so no row of v vanishes.

(AAC26, PP/PartitionPathsAndColumnAxioms.lean.)

### 8.5 Closure conditions

Define the closure conditions on a predicate Q on paths:

- Q(x) implies that x is finitely supported, Q(D_ξ x) for ξ > 0, and Q(g·x) for g ∈ 𝒢;
- Q(zero);
- Q(x) and Q(x′) for filtrations on disjoint sets imply Q(x + x′).

Under them, the transported, relabelled and dilated systems of move, context and scale are Q-admissible. Prove: "nonnegative filtration" and "finitely supported filtration" satisfy the closure conditions.

Lean: `Alphabet.IsStablePathPredicate`, whose fields are the closure conditions, with stability under 𝒢 read as stability under transport by the renamings on every finite set.

Route: 4.4.

*Needs:* 8.1, 4.4.

**Checks.**

- "Filtration on {0}" is not stable under 𝒢: the swap of the coordinates 0 and 1 maps F(π_({0})) to F(π_({1})).

(AAC26, PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean.)

### 8.6 Systems without rows and the diagonal bound

Prove: if CA(Q, f), then f(s) = 0 for every Q-admissible system with no rows. And Σ_(j ∈ ρ) β_(c(j)) ≤ f(s) for every Q-admissible s and columns c(j) of s equal to e_j.

Route:

- For ρ empty, apply mono with p the empty matrix and q with no entries, from s to the empty identity system and back. With diag this gives 0 ≤ f(s) ≤ 0.
- For the bound, apply mono with p = 1 and q_(i,j) = 1 if i = c(j) and 0 otherwise. Then s.v·q = 1, so f(Id((x_(c(j)))_j, (β_(c(j)))_j)) ≤ f(s). Then use diag.

*Needs:* 8.3.

**Checks.**

- For s = Id(x, β) the bound is the equality diag.
- For s = (1 1) with shifts β_1, β_2, the two choices of c(1) give max(β_1, β_2) ≤ f(s).

(AAC26, SRI/TendstoFstNormal.lean, for the diagonal bound; the clause on systems with no rows is this roadmap's.)

### 8.7 The relabelling bound

Prove: if CA(Q, f) and f ≤ J on Q-admissible systems, then

f(s) − f(s′) ≤ Σ_i J(T(x_i, x′_i, 0))

for every Q-admissible s with labels x_i, shifts β_i and matrix v, and every family x′_i with Q(x′_i). Here s′ is s with labels x′_i.

Route. Let c(j) be columns of s with v_(c(j)) = e_j, and let E be the ρ × ρ identity, read as ρ columns e_j labelled x′_(c(j)) with shifts β_(c(j)). Work with rows κ ⊔ ρ, write every column with its κ-part first, and use three blocks of columns:

- C = [[1, 1, 0], [0, −v, E]], with the first block labelled x′ with shifts β, the second labelled x with shifts β, and the third as above;
- C′ = p·C = [[1, 1, 0], [v, 0, E]], with p = [[1, 0], [v, 1]], which has the integer inverse [[1, 0], [−v, 1]].

Both are Q-admissible: the first block of C and the second block of C′ consist of the units of the κ rows, and E of the units of the ρ rows. Then:

- *Lower bound.* triangular, with the first block as the upper-left system, gives f(Id(x′, β)) + f(S″) ≤ f(C), where S″ = [−v E] carries the labels x and x′_(c(j)). S″ is Q-admissible because of E. By diag, f(Id(x′, β)) = Σ_i β_i. mono with p = 1 and q selecting the columns of −v with coefficient −1 gives f(s) ≤ f(S″).
- *Row operation.* mono with p and with p⁻¹, and q = 1, gives f(C) = f(C′).
- *Upper bound.* Let X = s′ ⊕ ⊕_i T_i, where T_i is T(x_i, x′_i, 0) with both shifts raised by β_i, with its rows permuted to κ ⊔ ρ. Its columns are (0; v_i) labelled x′_i (from s′) and, for each i, (e_i; 0) labelled x_i and (e_i; 0) labelled x′_i (from T_i). Then C′ = X·q for an integer q: the column (e_i; v_i) of C′, labelled x′_i, is the sum of the column of s′ and the column of T_i labelled x′_i; the column (e_i; 0) labelled x_i is the column of T_i labelled x_i; the column (0; e_j) of the third block is the column c(j) of s′, labelled x′_(c(j)). Labels agree and shifts are equal, so mono gives f(C′) ≤ f(X). Here X is an iterated binary sum s′ ⊕ T_(i_1) ⊕ ⋯ ⊕ T_(i_k) over an enumeration of κ, with its rows and columns brought to the order above by mono with permutation matrices in both directions. So add, applied k times, and raise give f(X) = f(s′) + Σ_i (f(T(x_i, x′_i, 0)) + β_i). For κ empty there is nothing to sum, and the bound is the statement of 8.6 that both sides vanish.
- Combining, Σ_i β_i + f(s) ≤ f(s′) + Σ_i f(T(x_i, x′_i, 0)) + Σ_i β_i. Finally f ≤ J on the admissible systems T(x_i, x′_i, 0).

*Needs:* 8.3, 8.6; 8.4, used by a Check only.

**Checks.**

- x′ = x: the bound reads 0 ≤ Σ_i J(T(x_i, x_i, 0)). When each x_i is a filtration on some I_i, as under the closure conditions (8.5), x_i is on a common chain with itself over I_i, and for J satisfying pair each term is G(0, 0) = 0.
- κ empty: both sides vanish (8.6).

(AAC26, SRI/CoordLeWithZero.lean, SRI/TendstoFstNormal.lean; the source proves the bound under the Gaussian functional axioms and further hypotheses on f, and its form under CA(Q, f) and f ≤ J alone is this roadmap's.)

### Examples

Column systems on the binary alphabet labelled by F(π_({0})), zero and N_({0})(⊤); two-column tests; the row allocations of (1 1) and (2).

### Dependencies

8.1 uses Layer 4. 8.2 uses 8.1. 8.3 uses 8.1, Layer 2, 4.1 and 4.2. 8.4 uses 8.2, 8.3 and 5.3. 8.5 uses 8.1 and 4.4. 8.6 and 8.7 use 8.3.

## Layer 9: Integrated column rank

Throughout, M is a mass-one system over a commutative ring R, and integer matrices act through ℤ → R. The source's files on column filtrations and integrated column ranks (SRI and GM/BinaryGaussianModel.lean) work over a field; the statements over a commutative ring are this roadmap's.

### 9.1 Column filtrations and the integrated column rank

Define, for an integer ρ × κ matrix v, L² filtrations y_i of M (i ∈ κ) and β ∈ ℝ^κ:

- the column filtration D_b = v[((y_i)_(b−β_i))_i], the column span of RealisationOfMatrixRankFunctionals 1.3;
- the integrated column rank icr(v, y, β) = ∫_ℝ (rank D_b − card(ρ)·1_(b<0)) db, with junk value 0 when the integrand is not integrable;
- for a map F from paths to L² filtrations of M, icr_F(s) = icr(s.v, (F(x_i))_i, s.β) for a column system s.

Lean: `colRankIntegral`, for any family of maps from levels to one-coordinate subspaces, with the Bochner integral and so the junk value 0.

*Needs:* 8.1; RealisationOfMatrixRankFunctionals §1.3; ContinuousRankLatticesAndFiltrations §3.1, §10.2, §10.3.

**Checks.**

- ρ empty: D_b = 0 in W^∅, and icr = 0.

(AAC26, GM/BinaryGaussianModel.lean, SRI/GaussianRealSub.lean.)

### 9.2 The column filtration is an L² filtration

Prove: if v has the unit-column condition, then D is an L² filtration of Sub(ρ) of total rank card(ρ), and icr(v, y, β) = m(D). For such v and a lax morphism φ from M to a mass-one system (ContinuousRankLatticesAndFiltrations 12.4(a)), write φ∘y_i for the filtration a ↦ φ((y_i)_a). Then icr(v, (φ∘y_i)_i, β) ≤ icr(v, y, β).

Route:

- D decreases. It is left-continuous, because each b ↦ (y_i)_(b−β_i) is left-continuous for the rank distance (ContinuousRankLatticesAndFiltrations 1.3) and column images and sums do not increase rank distance (1.2, 10.2 there).
- D_b → W^ρ as b → −∞, since D contains the product of the steps of the unit columns, and D_b → 0 as b → +∞.
- rank D_b ≤ Σ_i rank (y_i)_(b−β_i) and card(ρ) − rank D_b ≤ Σ_j (1 − rank (y_(c(j)))_(b−β_(c(j)))) give the integrability conditions of 3.1 there. icr is then the layer-cake formula for m(D) (4.3 there).
- φ∘y_i is an L² filtration (3.4 there). For φ, t(φA) ⊆ φ(tA) and monotonicity give v[φ∘U] ⊆ φ(v[U]), which has the rank of v[U].

*Needs:* 9.1; ContinuousRankLatticesAndFiltrations §1.2, §1.3, §3.1, §3.4, §4.3, §10.2, §10.3, §12.4; RealisationOfMatrixRankFunctionals §1.3.

**Checks.**

- *The unit-column condition is needed.* v = (0): D_b = 0 for all b, so ⨆_b D_b = 0 ≠ W and the integrand is −1 on (−∞, 0).

(AAC26, GM/BinaryGaussianModel.lean, SRI/BotLtStep.lean, FM/FiniteMassSubmoduleSystemLaxHom.lean, and SRI/AtTopGe.lean for the inequality under lax morphisms.)

### 9.3 Identity and one-row systems

Prove: icr(1, y, β) = Σ_j (m(y_j) + β_j). icr((1 1), (y, y′), (0, ϑ)) = ∫ max(s, t + ϑ) dν_(y,y′)(s, t), and this is ≤ d(y, y′) when ϑ = 0 and m(y′) = 0.

Route:

- For the identity, D_b = ∏_j (y_j)_(b−β_j), and m(shift_c y) = m(y) + c (ContinuousRankLatticesAndFiltrations 7.2(b)).
- For one row, rank(y_b + y′_(b−ϑ)) = ν_(y,y′){max(s, t + ϑ) ≥ b}, by modularity and 4.3 there; then integrate.
- For ϑ = 0, max(s, t) = t + max(s − t, 0), ∫ t dν = m(y′) = 0, and ∫ abs(s − t) dν ≤ d(y, y′) at total rank 1 (5.2 there).

*Needs:* 9.2; ContinuousRankLatticesAndFiltrations §4.3, §5.2, §7.2.

**Checks.**

- y = y′ = const_0: icr((1 1), (const_0, const_0), (0, ϑ)) = max(0, ϑ). Directly, D_b = W for b ≤ max(0, ϑ) and 0 after.

(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean, for the two integral formulas; the bound by d(y, y′) at ϑ = 0 is this roadmap's.)

### 9.4 Lipschitz bound, homogeneity, raise and convexity

Prove, for v with the unit-column condition:

- abs(icr(v, y, β) − icr(v, y′, β)) ≤ Σ_i d(y_i, y′_i);
- icr(v, ξ·y, ξβ) = ξ·icr(v, y, β) for ξ ≥ 0;
- raising every shift by c adds card(ρ)·c;
- β ↦ icr(v, y, β) is convex on ℝ^κ.

Route:

- abs(rank D_b − rank D′_b) ≤ rd(D_b, D′_b) ≤ Σ_i rd((y_i)_(b−β_i), (y′_i)_(b−β_i)), and ∫ rd(y_a, y′_a) da ≤ d(y, y′) at total rank 1 (ContinuousRankLatticesAndFiltrations 5.2).
- The column filtration of (ξ·y, ξβ) is ξ·D, and that of the raised system is shift_c D (3.3, 7.2(a) there).
- *Convexity.* For shifts λβ + (1 − λ)β′ with 0 < λ < 1, the term v_i·(y_i)_u at level b, with u = b − λβ_i − (1 − λ)β′_i, lies in D^β_(a/λ) ∩ D^(β′)_((b−a)/(1−λ)) for a = λ(u + β_i). So the column filtration lies levelwise below (λ·D^β) ∗ ((1 − λ)·D^(β′)), with left limits by 1.3 there. m is monotone (8.1(d) there) and additive on convolutions (7.2(b) there).

*Needs:* 9.2; 9.3, used by a Check only; ContinuousRankLatticesAndFiltrations §1.2, §1.3, §3.3, §5.2, §7.1, §7.2, §8.1.

**Checks.**

- For the identity matrix, raising by c turns Σ_j (m(y_j) + β_j) into Σ_j (m(y_j) + β_j + c) (9.3).

(AAC26, SRI/GaussianRealSub.lean, SRI/IntegralCongrAeOfForallEq.lean.)

### 9.5 The box inequality

Prove: for v with the unit-column condition, every L² filtration z and all y_i,

icr(v, (z ∗ y_i)_i, β) ≤ icr(v, y, β) + card(ρ)·m(z),

with equality if the steps of all y_i lie in a closed class 𝒲 and those of z in a closed class independent of 𝒲 (7.1). If m(z) = 0, then ϱ ↦ icr(v, (ϱ·z ∗ y_i)_i, β) is decreasing on [0, ∞).

Lean: `colRankIntegral_supConv_le`, `colRankIntegral_supConv_eq_of_independent` and `antitone_colRankIntegral_supConv_filtrationDilation`, where a step V lies in 𝒲 when V^1 ∈ 𝒲(1).

Route:

- v_i·(z_a ∩ (y_i)_(b−β_i−a)) ⊆ z_a^ρ ∩ D_(b−a), and images commute with joins (ContinuousRankLatticesAndFiltrations 10.3). So the column filtration E of (z ∗ y_i) lies levelwise below z^ρ ∗ D, where z^ρ : a ↦ (z_a)^ρ is the image filtration of 3.4 there, with m(z^ρ) = card(ρ)·m(z). Monotonicity and additivity of m (8.1(d), 7.2(b) there) give the inequality.
- Under the independence hypothesis, 7.2 gives z_b^ρ ∩ D_c = Σ_i v_i·((y_i)_(c−β_i) ∩ z_b) ⊆ E_(b+c). So z^ρ ∗ D ≤ E levelwise, and equality holds.
- *Decrease.* For ϱ, η ≥ 0, (ϱ + η)·z ∗ y_i = η·z ∗ (ϱ·z ∗ y_i) by 6.2(b). Apply the inequality to η·z, whose first moment is η·m(z) = 0.

*Needs:* 9.2, 7.1, 7.2, 6.2; 9.4, used by a Check only; ContinuousRankLatticesAndFiltrations §3.3, §3.4, §7.1, §7.2, §8.1, §10.2, §10.3.

**Checks.**

- For z = const_c, z ∗ y_i = shift_c(y_i), and equality holds by the raise formula and m(const_c) = c. The steps W and 0 of const_c lie in every closed class.

(AAC26, SRI/AtTopGe.lean for the inequality and the decrease, SRI/CardIdentity.lean for the equality case.)

### 9.6 Integrated column ranks as column functionals

Prove: let Q be a predicate and F a map from paths to L² filtrations of M. On Q-admissible systems:

- icr_F satisfies add, mono, triangular and raise, and is convex in the shifts;
- icr_F satisfies unit when R is a ℚ-algebra;
- icr_F satisfies diag iff m(F(x)) = 0 whenever Q(x);
- icr_F(D_ξ s) = ξ·icr_F(s) for ξ > 0 if F(D_ξ x) = ξ·F(x) whenever Q(x).

Route:

- add: the span of s ⊕ s′ is the product of the spans.
- mono: each column of s′.v is p·Σ_i q_ii′·s.v_i, with the same labels and (F x)_(b−β′_(i′)) ⊆ (F x)_(b−β_i). So the span for s′ lies in p times the span for s, of equal rank.
- triangular: projection onto the ρ′-coordinates maps the span of [s u; 0 s′] onto that of s′. Its kernel meets the span in a subspace containing the span of s. Apply rank–nullity (ContinuousRankLatticesAndFiltrations 10.2).
- unit: q·U = U for a submodule of a ℚ-module and q ≠ 0.
- diag, raise, convexity and scaling: 9.3 and 9.4.

*Needs:* 9.3, 9.4, 8.3, 8.4; ContinuousRankLatticesAndFiltrations §10.2.

**Checks.**

- *The ℚ-algebra hypothesis is needed for unit.* Over R = ℤ, take W = ℤ/2 with every subgroup of every W^ι distinguished and rank = log₂ of the order. The only L² filtrations are the const_c. For y = const_0 and y′ = const_1, icr((1 1), (y, y′), 0) = 1 by 9.3. Multiplying the second column by 2 kills it, and icr((1 2), (y, y′), 0) = m(const_0) = 0.

(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean, GM/BinaryGaussianModel.lean.)

### 9.7 Convergence of ranks

Prove: let M_i (along a filter) and M′ be mass-one systems over R, and y_i(a), z(a) (a in a set A) L² filtrations of M_i and of M′. Suppose no rank measure μ_(z(a)) has an atom. Suppose also that, for every integer matrix v with the unit-column condition, every labelling of its columns by elements of A or by the filtration const_0, and all shifts β, the integrated column rank of the filtrations y_i(a) so labelled in M_i tends to that of the z(a) in M′. Then, for every integer matrix v and every labelling of its columns by pairs (a, level) or by the whole space W, the rank of the column span of the corresponding steps in M_i tends to that in M′.

Route:

- *Encoding.* Give a column labelled (a, ℓ) the label a and the shift −ℓ, and a column labelled W the label const_0 and the shift 1. Let r(b) be the rank in M′ of the column span of v at level b, with the columns so labelled, and r_i(b) the same in M_i. For b ≤ 1 the columns labelled W are W, so r(0) is the rank to be recovered. r decreases in b, since steps decrease and column spans are monotone (RealisationOfMatrixRankFunctionals §1.3), and 0 ≤ r ≤ m = card(ρ) = rank W^ρ (ContinuousRankLatticesAndFiltrations §10.2).
- *One block of identity columns.* Append the m identity columns, all labelled const_0 with one shift h. The new matrix has the unit-column condition, and its column filtration at level b is W^ρ for b ≤ h and the column span of v at b for b > h. So its integrated column rank f(h) (9.2) satisfies f(t) − f(s) = ∫_(s,t] (m − r(b)) db for s < t, and likewise f_i in M_i.
- *Secants.* m − r increases, so m − (f(δ) − f(0))/δ ≤ r(0) ≤ m − (f(0) − f(−δ))/δ for every δ > 0, and the same holds for r_i and f_i.
- *Limits.* By hypothesis f_i(h) → f(h) at h = −δ, 0, δ. So the upper limit of r_i(0) is at most (1/δ)∫_(−δ,0] r(b) db ≤ r(−δ), and its lower limit at least (1/δ)∫_(0,δ] r(b) db ≥ r(δ). r is continuous at 0: for b < 1 the columns labelled W stay W; each b ↦ z(a)_b is continuous for the rank distance, since rd(z(a)_b, z(a)_(b′)) = μ_(z(a))([b, b′)) for b < b′ and μ_(z(a)) has no atom (ContinuousRankLatticesAndFiltrations §1.2(c), §4.2); and column images and sums do not increase rank distance (ContinuousRankLatticesAndFiltrations §1.2, §10.2). Letting δ → 0 gives r_i(0) → r(0).

*Needs:* 9.2; 9.3, used by a Check only; RealisationOfMatrixRankFunctionals §1.3; ContinuousRankLatticesAndFiltrations §1.2, §4.2, §10.2.

**Checks.**

- *Constant columns have atoms.* The route uses secants only, because integrated column ranks need not be differentiable in the shifts even when no μ_(z(a)) has an atom. For v = (1 1) with both columns labelled const_0 and shifts 0, h, 9.3 gives icr = max(0, h), with slopes 0 and 1 at h = 0.
- RealisationOfMatrixRankFunctionals 3.2 passes from ranks of column spans to ranks of words, and asks for every matrix over R. Over ℚ, where 3.2 there needs only integer matrices (its Check), the two compose.

(AAC26, SRI/IntegralCongrAeOfForallEq.lean for the statement and the encoding of steps and of W by shifts, SRI/FromColsIntervalIntegrableConst.lean for the integral identity of the appended identity columns and the secant bounds, SRI/StepGt.lean for the continuity of steps at levels without atoms.)

### Examples

The field system of K^n with normalised rank and filtrations of flags; identity and one-row matrices; the system ℤ/2 over ℤ, where unit fails.

### Dependencies

9.1 uses 8.1 and RealisationOfMatrixRankFunctionals §1.3. 9.2–9.4 use 9.1. 9.5 uses 9.2, 7.1, 7.2 and 6.2. 9.6 uses 9.3, 9.4 and Layer 8. 9.7 uses 9.2 and RealisationOfMatrixRankFunctionals §1.3.

## Layer 10: The Gaussian chain law

Throughout, M is a mass-one system over a commutative ring R, Q a predicate on paths and F a map from paths to L² filtrations of M. The source's files on the chain law (GM/BinaryGaussianModel.lean and SRI/TendstoFstNormal.lean) work over a field; the statements over a commutative ring are this roadmap's.

### 10.1 The Gaussian chain law

Define γ_(p,q,r), the law of (pZ₁, qZ₁ + rZ₂) on ℝ². It is the centred Gaussian law with covariance entries p², pq and q² + r² (Mathlib `ProbabilityTheory.multivariateGaussian`). F has the Gaussian chain law for Q if, for all x, x′ with Q(x), Q(x′) that are filtrations on I on a common chain over I and all reals p, q, r with p² = ⟨x, x⟩_I, pq = ⟨x, x′⟩_I and q² + r² = ⟨x′, x′⟩_I,

rank((F x)_a ∩ (F x′)_b) = γ_(p,q,r)(Q(a, b)) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b) for all a, b.

The API: such p, q, r exist, by the Cauchy–Schwarz inequality of 5.3, and γ_(p,q,r) depends only on the three pairings. So the condition depends only on them.

Lean: `Alphabet.IsGaussianOnChains`, with γ_(p,q,r)(Q(a, b)) written as the mass of {pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b} under the product of two standard normal laws.

*Needs:* 5.3, 5.4; Mathlib `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.gaussianReal`.

**Checks.**

- x = x′: p = q = ‖x‖ and r = 0, and γ is the image of the law of ‖x‖Z on the diagonal.

(AAC26, GM/BinaryGaussianModel.lean, PP/PartitionPathsAndColumnAxioms.lean.)

### 10.2 Filtrations with Gaussian quadrant ranks

Prove: under γ_(p,q,r), z₁ − z₂ has the law of dZ with d² = (p − q)² + r². So ∫ max(z₁ − z₂ − ϑ, 0) dγ_(p,q,r) = G(d, ϑ) and ∫ (z₁ − z₂)² dγ_(p,q,r) = d². If L² filtrations y, y′ satisfy rank(y_a ∩ y′_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b) for all a, b, then ν_(y,y′) = γ_(p,q,r), ‖y‖² = p², ⟨y, y′⟩ = pq, ‖y′‖² = q² + r² and d(y, y′)² = (p − q)² + r².

Route: z₁ − z₂ = (p − q)Z₁ − rZ₂. The quadrant masses of ν_(y,y′) are those of γ_(p,q,r), and quadrants determine finite measures (ContinuousRankLatticesAndFiltrations 4.1). The moments follow from 5.1(c) there and ContinuousRankLatticesAndFiltrationsPartII 7.2.

*Needs:* 10.1; ContinuousRankLatticesAndFiltrations §4.1, §4.2, §5.1; ContinuousRankLatticesAndFiltrationsPartII §7.2.

**Checks.**

- p = q = r = 0: γ = δ_0, and y = y′ = const_0.
- d(y, y′)² = ‖y‖² + ‖y′‖² − 2⟨y, y′⟩ = p² + q² + r² − 2pq = (p − q)² + r².

(AAC26, SRI/TendstoFstNormal.lean, CLM/MeasureEqProd.lean.)

### 10.3 Consequences of the chain law

Prove: if Q satisfies the closure conditions (8.5) and F has the Gaussian chain law for Q, then:

- F(zero) = const_0;
- for Q(x): m(F x) = 0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) for all b, and F(D_ξ x) = ξ·F x for ξ > 0;
- for Q(x), Q(x′) on a common chain over I: ⟨F x, F x′⟩ = ⟨x, x′⟩_I, d(F x, F x′) = d_I(x, x′), and icr_F(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ).

The third item, and every clause of the second except the dilation, follow from the chain law alone for x a filtration on some I. The closure conditions enter only through the finite support of every x with Q(x), Q(zero) and Q(D_ξ x).

Lean: `Alphabet.IsGaussianOnChains.apply_zeroPath`, `Alphabet.IsGaussianOnChains.single` and `Alphabet.IsGaussianOnChains.pair`, for x a filtration on I; `pair` does not assume the closure conditions. There ‖F x‖ is d(F x, const_0), ⟨F x, F x′⟩ is the mixed moment ∫ st dν_(F x, F x′), and the two-column test is the integer row (1 1) with the filtrations F x, F x′ and the shifts 0, ϑ.

Route:

- *One filtration.* x is on a common chain with itself. With p = q = ‖x‖ and r = 0, the quadrant masses are those of the image on the diagonal of the law of ‖x‖Z. So μ_(F x) is that law: m = 0, ‖F x‖² = ‖x‖², and the step ranks are as stated.
- *zero.* ‖zero‖ = 0 (5.5), so the steps of F(zero) have rank 1 for a ≤ 0 and 0 for a > 0. F(zero) = const_0 by strict monotonicity of rank.
- *Pairs.* 10.2 gives ν_(F x, F x′) = γ_(p,q,r), hence the pairing and d² = ⟨x, x⟩ + ⟨x′, x′⟩ − 2⟨x, x′⟩ = d_I² (5.3(b)). By 9.3, icr_F(T(x, x′, ϑ)) = ∫ max(s, t + ϑ) dγ = ∫ t dγ + ϑ + G(d, ϑ), with ∫ t dγ = 0.
- *Dilation.* x and D_ξ x are on a common chain, with pairing ξ‖x‖² and ‖D_ξ x‖ = ξ‖x‖ (5.3, 5.5). So ⟨F(D_ξ x), ξ·F x⟩ = ξ²‖x‖² (ContinuousRankLatticesAndFiltrationsPartII 4.1(b)), and d(F(D_ξ x), ξ·F x)² = ξ²‖x‖² + ξ²‖x‖² − 2ξ²‖x‖² = 0. Since d is a metric on L² filtrations (ContinuousRankLatticesAndFiltrations 5.3), F(D_ξ x) = ξ·F x.

*Needs:* 10.1, 10.2, 9.3, 8.1, 8.4, 8.5, 5.3, 5.5; ContinuousRankLatticesAndFiltrations §4.3, §5.1, §5.3, §10.2; ContinuousRankLatticesAndFiltrationsPartII §4.1, §7.2; GaussianTailsAndOrthantProbabilities §2.4, used by a Check only.

**Checks.**

- *Sheppard's formula.* For ‖x‖, ‖x′‖ > 0, with a = b = 0 and ρ = ⟨x, x′⟩_I/(‖x‖‖x′‖), rank((F x)_0 ∩ (F x′)_0) = 1/4 + arcsin(ρ)/(2π) (GaussianTailsAndOrthantProbabilities §2.4).
- *Classical counterpart.* On a common chain the joint step ranks are those of the Wiener integrals of q_x and q_(x′) against a Brownian motion on [0, H(I)], whose covariance is ⟨x, x′⟩_I.
- *Finite support is needed in the second item.* On the binary alphabet let Q hold only for the constant path ⊤, which is a filtration on no I since it never takes the value ⊥. The chain law for Q is vacuous, so F constant equal to const_1 has it, and m(F(⊤)) = 1.

(AAC26, GM/BinaryGaussianModel.lean, SRI/TendstoFstNormal.lean, CLM/PowEqMatrix.lean.)

### 10.4 Identification of limits by orthants

Prove: let μ_i (along a nontrivial filter), ν and γ be finite Borel measures on ℝⁿ. Suppose μ_i(Q(a)) → ν(Q(a)) for every closed upper orthant Q(a), and ∫ f dμ_i → ∫ f dγ for every bounded continuous f. Then ν = γ. The case n = 2, with the quadrants Q(a, b), is the one used in the Gaussian models.

Route:

- *Weak convergence.* The hypothesis on bounded continuous f says that μ_i → γ in the space of finite measures (Mathlib `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`). The limit γ = 0 is allowed.
- *Orthants with null boundary.* The boundary of Q(a) lies in the union of the hyperplanes {x_k = a_k}. For each k only countably many a_k give a hyperplane of positive γ-mass (Mathlib `MeasureTheory.Measure.countable_meas_level_set_pos`). For the other a, the portmanteau theorem for finite measures, which covers the zero limit (Tau Ceti `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`), gives μ_i(Q(a)) → γ(Q(a)). So ν(Q(a)) = γ(Q(a)) for a outside a countable union of hyperplanes.
- *All orthants.* Q(a) is the decreasing intersection of the Q(a^m) along a sequence a^m ↑ a outside these hyperplanes, so continuity from above gives ν(Q(a)) = γ(Q(a)) for every a.
- *Uniqueness.* The closed upper orthants form a π-system generating the Borel σ-algebra, and the total masses agree as limits of orthant masses. Mathlib `MeasureTheory.ext_of_generate_finite` gives ν = γ. For n = 2 this is the uniqueness of ContinuousRankLatticesAndFiltrations 4.1.

*Needs:* ContinuousRankLatticesAndFiltrations §4.1; Mathlib `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.Measure.countable_meas_level_set_pos`, `MeasureTheory.ext_of_generate_finite`; Tau Ceti `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`.

**Checks.**

- *Orthant masses need not converge to those of γ.* μ_i = δ_(−1/i, 0) tends weakly to δ_0, but μ_i(Q(0, 0)) = 0 for every i while δ_0(Q(0, 0)) = 1. This sequence satisfies the second hypothesis and not the first. Its orthant masses converge, to 1 when a₁ < 0 and a₂ ≤ 0 and to 0 otherwise; but this limit is 1 along (−1/m, 0) ↑ (0, 0) and 0 at (0, 0), so by continuity from above it is the orthant function of no finite measure. So the first hypothesis does not follow from weak convergence, and the route uses the portmanteau theorem only on orthants with γ-null boundary, then continuity from above.

(AAC26, CLM/MeasureEqProd.lean, CLM/PowEqMatrix.lean, for the plane with quadrants; the form on ℝⁿ with orthants is this roadmap's.)

### Examples

F with the chain law for the finitely supported filtrations of the binary alphabet: the images under F of the paths F(π_({0})) and N_({0})(⊤) have Gaussian rank measures of variance log 2, and their joint rank measure has correlation −1, since ⟨F(π_({0})), N_({0})(⊤)⟩_({0}) = −log 2.

### Dependencies

10.1 uses Layer 5. 10.2 uses 10.1 and ContinuousRankLatticesAndFiltrations §4.1, §4.2 and §5.1. 10.3 uses 10.2, 9.3, 8.1, 8.4, 8.5, 5.3 and 5.5. 10.4 uses the portmanteau theorem for finite measures of Tau Ceti and ContinuousRankLatticesAndFiltrations §4.1.

## Downstream consumers

EntropyProfilesAndGaussianModelsPartII is planned to build binary, seed, represented and power-invariant Gaussian models, Gaussian geometries over a field, the representation theorem, the passage from binary to mixed alphabets, the lift limit and the weighted central limit theorem, citing every layer here. Of the axioms of 8.4, its representation theorem is to use only CA(Q, J), pair, scale and unit.

RealisationOfMatrixRankFunctionalsPartII is planned to use:

- the column systems, the closure conditions and the axiom packages CA, PD and GF (8.1–8.5);
- the bound of 8.6;
- transport and zero (2.1, 4.2).

GaussianModelsFromPlanarPrices is planned to use the binary alphabet and its paths (Layers 1–4), and its Part II Layers 1–5 with the Gram formula 5.6, Layer 8, 9.2, 9.6 and 10.3.

ArithmeticGaussianGeometries is planned to use all ten layers, among them the disjoint copies of 4.7, the pairing laws of 5.3, the closure conditions of 8.5, the box sums of 7.3, the column filtration of 9.2 and the quadrant laws of 10.2, and its Part II Layers 7 and 10.

ArakelovDegreesOnArithmeticGaussianGeometries and its Part II are planned to use the local finiteness of 𝒢 (2.2), the filtrations of Layer 4, and the row allocations of 8.2.

PrimePowerFiltrationSystems and its Part II are planned to use the mixed sample space (1.1), the conjugacy of 2.3 and the preservation statements of 4.4.

HeightsOfFilteredBinaryFormsPartII is planned to use finitely supported filtrations on the mixed alphabet and 𝒢 (Layers 1–4).

## Scope and ownership

This roadmap owns:

- coordinate alphabets, their sample spaces, coordinate partitions and supports, and the joins of coordinate partitions;
- renamings, the renaming group with its transport of partitions, its local finiteness and the conjugacy of maps with supported kernels;
- the entropy H_I of partitions on a finite set of coordinates;
- partition paths, filtrations on finite sets of coordinates, their operations (one-step and negative-step paths, dilations, sums, transports, lifts for every real shift, block copies, copies and weighted copy sums), and their laws;
- entropy quantiles and profile measures, the profile pairing and distance, the norm, the independence of the support, and the Gram formula;
- associativity of convolution under a distributive law and along a chain (Layer 6);
- closed classes of distinguished subspaces and their independence, with box sums and graded systems;
- column systems, row allocations and shift subgradients, the axiom packages CA, PD and GF, closure conditions, and the bounds 8.6–8.7;
- the integrated column rank, its calculus, the box inequality and convergence of ranks;
- the Gaussian chain law, its consequences, and the identification of limits by orthants.

Statements placed here whose natural home is elsewhere:

- *Layer 6* belongs with the laws of convolution, ContinuousRankLatticesAndFiltrations 7.2. It is stated here in a layer of its own, uses nothing else in this roadmap, and rests on ContinuousRankLatticesAndFiltrations alone.

The following belong to other roadmaps of the family and are not in this roadmap:

- binary, seed, represented and power-invariant Gaussian models, Gaussian geometries over a field, the representation theorem and its consequences, the passage from binary to mixed alphabets, the lift limit, and the weighted central limit theorem with power invariance (EntropyProfilesAndGaussianModelsPartII);
- the existence of a binary model from a planar price, a statement outside this roadmap that GaussianModelsFromPlanarPrices and its Part II are planned to state.

No statement is about tensors.

Roadmaps and libraries that use nearby words own other objects:

- *Finite-label and partition entropy.* ProbabilisticAndMetricNumberTheory §5.1a and Tau Ceti `TauCeti.labelEntropy` own finite-label Shannon entropy, and Tau Ceti `TauCeti.countablePartitionEntropy` the entropy of countable partitions of a measure space. ArithmeticDynamics 2.6–2.7 owns entropy of finite measurable partitions in dynamics, and AxiomaticCharacterizationsOfEntropy and EntropyAndSourceCoding own characterisations and coding theorems. Layer 3 uses the first and owns only H_I of partitions of the product space.
- *Quantiles and couplings.* CopulasAndDependenceBounds and StochasticOrders own quantile functions and comonotone couplings of real laws, on the Tau Ceti carrier `MeasureTheory.Measure.quantile`. Layer 5 owns only the entropy profile of a partition filtration.
- *Gaussian quadrant probabilities.* GaussianTailsAndOrthantProbabilities owns the closed forms of bivariate normal quadrant probabilities, among them Sheppard's formula, which 10.3 uses in a Check.
- *Associativity.* ContinuousRankLatticesAndFiltrationsPartII 4.4(a) proves associativity of the box sum on a flat set of a cone structure, a set on which the pairing is additive. Layer 6 proves associativity of convolution for filtrations whose values are comparable, or under a distributive law, with no flatness hypothesis. The two statements are different, and neither implies the other.
- *Independence.* ContinuousRankLatticesAndFiltrations 13.3 defines independence for the families generated by two sets of one-coordinate subspaces. Layer 7 extends it to closed classes, which need not be generated by their one-coordinate members. For generated classes the two notions agree (7.1(a)).
- *Convergence of ranks.* RealisationOfMatrixRankFunctionals 3.2 passes from ranks of column spans to ranks of words, and 9.7 from integrated column ranks to ranks of column spans. Over ℚ, where 3.2 there needs only integer matrices (its Check), the two compose.
- SelfSimilarFragmentations' paths of partitions are partitions of ℕ in fragmentation theory. The finite permutations of Exchangeability permute indices of a sequence, not values on a block of coordinates. The Gaussian models of KalmanFiltering and SpatialLinearPredictionAndLikelihood are state-space and spatial models.

Stated elsewhere and used here, not restated:

- Mathlib: partitions as equivalence relations and their lattice, permutations, finite products, the pairing bijection of ℕ, matrices and block matrices, the Lebesgue and interval integrals, convex functions, negMulLog, the real and multivariate Gaussian laws, weak convergence of finite measures and π-system uniqueness.
- Tau Ceti: finite-label entropy with its chain rule, alphabet bound and additivity; the log-sum inequality with its equality case; quantile functions; the quantile isometry of the Wasserstein space on ℝ; the portmanteau theorem for finite measures.
- ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, RealisationOfMatrixRankFunctionals, ProbabilisticAndMetricNumberTheory, EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities: the sections listed below.
- EntropyAndSourceCoding §1.4, in its Layer 1: the equality case of entropy under relabelling. For a probability measure and a label X with finitely many values, H(g ∘ X) ≤ H(X), with equality iff g is injective on the values that X takes with positive probability. Used in 3.2.

## Exact supplier contracts

### From Mathlib

- `Order/Setoid/Basic.lean`: `Setoid.completeLattice`, `Setoid.ker`, `Setoid.comap`, `Setoid.le_def`, `Setoid.bot_def`, `Setoid.top_def`; used in Layers 1–4.
- `Order/Hom/Basic.lean`: `OrderIso`; used in the Conventions (Formal statements) for the lattice Sub(1).
- `LinearAlgebra/Pi.lean`: `Submodule.pi`; used in the Conventions (Formal statements) for the power V^1 of a one-coordinate subspace.
- `Logic/Equiv/Defs.lean`: `Equiv.Perm`; used in Layer 2.
- `Data/Nat/Pairing.lean`: `Nat.pairEquiv`; used in 4.7.
- `Data/Matrix/Block.lean`: `Matrix.fromBlocks`; used in Layer 8 and 9.6.
- `LinearAlgebra/Matrix/Defs.lean`: `Matrix.map`; used in the Conventions for the action of integer matrices through ℤ → R.
- `LinearAlgebra/Matrix/Notation.lean`: the notation for explicit matrices; used in 10.3 for the row (1 1).
- `Analysis/SpecialFunctions/Log/NegMulLog.lean`: `Real.negMulLog`; used in 8.2.
- `Analysis/Convex/Function.lean`: `ConvexOn`; used in 8.4 and 9.4.
- `Data/Nat/Prime/Defs.lean`: `Nat.Prime`; used in 8.4.
- `Probability/UniformOn.lean`: `ProbabilityTheory.uniformOn`; used in 3.1.
- `Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal`; used in the Conventions, 8.4 and Layer 10.
- `Probability/Distributions/Gaussian/Multivariate.lean`: `ProbabilityTheory.multivariateGaussian`; used in 10.1.
- `MeasureTheory/Measure/Prod.lean`: `MeasureTheory.Measure.prod`; used in 10.1 for the law of (Z₁, Z₂).
- `MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`; used in 5.3.
- `MeasureTheory/Measure/FiniteMeasure.lean`: `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, weak convergence of finite measures through bounded continuous functions; used in 10.4.
- `MeasureTheory/Measure/Typeclasses/SFinite.lean`: `MeasureTheory.Measure.countable_meas_level_set_pos`; used in 10.4.
- `MeasureTheory/Measure/Typeclasses/Finite.lean`: `MeasureTheory.ext_of_generate_finite`; used in 10.4.

### From Tau Ceti

- `TauCeti/InformationTheory/LabelEntropy.lean`: `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_nonneg`, `TauCeti.labelEntropy_nonneg_le_log_card`, `TauCeti.labelEntropy_comp_of_injective`, `TauCeti.labelEntropy_pair_eq_add` (the chain rule), `TauCeti.labelEntropy_pair_of_indepFun`, `TauCeti.condLabelEntropy_nonneg`; used in Layer 3. EntropyAndSourceCoding §1.4 is stated on that roadmap's finite-label entropy, whose body is that of `TauCeti.labelEntropy`, so 3.2 applies it to `TauCeti.labelEntropy`.
- `TauCeti/Analysis/MeanInequalities/LogSum.lean`: `TauCeti.sum_mul_log_div_le_of_nonneg` (the log-sum inequality for nonnegative weights) and `TauCeti.sum_mul_log_div_eq_iff` (its equality case for positive weights); used in 8.2.
- `TauCeti/InformationTheory/PartitionEntropy.lean`: `TauCeti.countablePartitionEntropy`; named in Scope and ownership as a neighbouring carrier.
- `TauCeti/Probability/Quantile.lean`: `MeasureTheory.Measure.quantile`, `MeasureTheory.Measure.upperQuantile`, `MeasureTheory.Measure.map_quantile_volume_Ioo`; used in the Checks of 5.2.
- `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Quantile/Isometry.lean`: `TauCeti.WassersteinSpace.isometry_quantileLp`; used in a Check of 5.3: d_I(x, x′) = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I)) for I ≠ ∅.
- `TauCeti/MeasureTheory/Measure/Portmanteau.lean`: `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`, the portmanteau theorem for finite measures on sets whose boundary the limit does not charge, the zero limit included; used in 10.4.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.2, 1.3: the rank distance, directed joins, and the complete lattice with meet-distributivity over directed families (1.3(d)); used in Layer 6, 7.3, 9.2, 9.4 and 9.7.
- 2.2: meets of joins of two decreasing chains in a modular lattice, and the distributive sublattice they generate; used in 7.3.
- 3.1–3.4: L² filtrations, const_c and shift_c, reparametrisation and dilation, image filtrations including the power map; used in Layer 6 and Layers 9–10.
- 4.1–4.3: bivariate survival functions with uniqueness, the joint rank measure ν_(x,y), the rank measure μ_x, m and M; used in 7.3, 9.2, 9.3, 9.7 and Layer 10.
- 5.1–5.3: the distance d, the levelwise L¹ bound, and that d is a metric (5.3); used in 7.3, 9.3, 9.4, 10.2 and 10.3.
- 7.1, 7.2: convolution, its rank measure and its laws; used in Layers 6, 7 and 9.
- 8.1(b): m(x) is the integrated degree of x with the rank as degree; used in the Conventions (Formal statements).
- 8.1(d): x ≤ y and m(y) ≤ m(x) imply x = y; used in 6.1, 9.4 and 9.5.
- 9.1, 9.2, 9.4: submodule systems, their constructions (direct sums, products, powers, column images, rectangle products) and generated families; used in Layer 7.
- 10.1–10.3: finite-mass systems, rank laws and rank–nullity, the distinguished lattices as continuous rank lattices with images commuting with joins; used in Layers 7, 9 and 10.
- 12.3, 12.4, 12.5: sub-quotients, lax morphisms and graded systems, generated closures; used in 7.1, 7.4 and 9.2.
- 13.3: independent families, mass 0 or 1, and S ⊠ T = S ∩ T in one coordinate; used in 7.1.
- The definitions of that roadmap's companion Lean file for real-valued and continuous rank lattices, relative rank, L² filtrations, joint rank measures, the distance, convolution, the integrated degree, the matrix action, and submodule, measured and finite-mass systems, restated in the companion Lean file here with the same bodies as `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem` (Conventions, Formal statements).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- 4.1: cone structures, norm and pairing, with ⟨a·x, b·y⟩ = ab⟨x, y⟩; used in 10.3.
- 7.2: the cone theorem, with ⊞ = ∗, ⟨x, y⟩ = M(x, y) and ‖x‖² = M(x, x); used in the Conventions and Layer 10.
- 4.4(a): associativity on flat sets; named in Scope and ownership for comparison only.
- The definitions of const_c and of the dilation in that roadmap's companion Lean file, restated in the companion Lean file here with the same bodies as `constFiltration` and `filtrationDilation` (Conventions, Formal statements).

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 1.3: column spans v[U] = Σ_i v_i·U_i, with the morphism law φ(v[U]) = v[φ∘U] and monotonicity in U; used in 9.1, 9.2 and 9.7. Its definition in that roadmap's companion Lean file is restated in the companion Lean file here with the same body as `colSpan` (Conventions, Formal statements).
- 3.2: from ranks of column spans to ranks of words; named in 9.7 and in Scope and ownership for comparison only.

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

- §5.1a: finite-label entropy, conditional entropy, the chain rule, the alphabet bound and additivity for independent labels, whose Lean form is Tau Ceti `TauCeti.labelEntropy`; used in Layer 3.

### From TauCetiRoadmap.EntropyAndSourceCoding

- §1.4, in its Layer 1 (Scope and ownership): for a probability measure and a label X with finitely many values, H(g ∘ X) ≤ H(X), with equality iff g is injective on the values that X takes with positive probability; it rests on the relabelling lemma and the nonnegativity of conditional entropy of 1.1. Used in 3.2.

### From TauCetiRoadmap.GaussianTailsAndOrthantProbabilities

- 2.4: Sheppard's quadrant formula; used in a Check of 10.3 only.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed, Apache-2.0. The files named at each section, under the folders P/Framework/GaussianModelRealization/PartitionPaths, P/Framework/GaussianModelRealization/GaussianModels, P/Framework/GaussianModels/StepRankIntegrals, P/Framework/GaussianModels/CentralLimitModels and P/Framework/SubmoduleSystems/FiniteMassSystems. Cited for definitions and statements.
