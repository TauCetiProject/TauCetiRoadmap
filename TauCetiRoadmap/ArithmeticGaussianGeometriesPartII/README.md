# Roadmap: arithmetic Gaussian geometries, part II

**Summary.** This roadmap turns the integral structure of a Gaussian model at each prime into the object on which arithmetic estimates are made: an arithmetic Gaussian geometry. Such a geometry is a Gaussian geometry (M, F, ·) over ℚ, whose steps are independent on disjoint coordinates and dense, together with, at every prime ℓ, a closed system T_ℓ over ℤ with the scalar condition at ℓ, a saturated realisation r_ℓ of M in T_ℓ compatible with an action of the renaming group, the prime defect bound summed over all primes, and, at every prime P, a residue Gaussian geometry over an algebraic closure F̄_P of F_P with a rank-preserving reduction map red_P. Two general constructions carry it: base change of finite-mass systems along field extensions, and residue data of a saturated realisation.

The headline theorems:

- *Base change.* If K′/K is an algebraic field extension, every finite-mass system M over K has a base change to a finite-mass system over K′, unique up to a unique rank-preserving isomorphism, and every rank-preserving morphism and every group action extends uniquely. For every K-automorphism σ of K′ and every matrix t over K′, rank(σ(t)·B(X)) = rank(t·B(X)).
- *Residue geometries.* Let r be a saturated realisation of a Gaussian geometry over ℚ in a closed system over ℤ with the scalar condition at a prime P. If r is moreover equivariant for an action of the renaming group, additive on two step subspaces and power invariant in local rank, then residue data exist over every algebraic extension of F_P. For residue data of r over any field of characteristic P, every distinguished S in ι coordinates and every integer κ × ι matrix t, rank(t̄·red(S)) = rel(t·r(S), scale_1(o^κ)), and the pairing of the place of r in one coordinate satisfies b_y(ev z) ≤ ⟨(red∘y)°, (red∘z)°⟩ for every L² filtration y and every finite-step z with integer jumps.
- *Existence.* Every power-invariant Gaussian model, and through the existence chain every represented model, every seed model on the mixed alphabet and every binary seed model, gives an arithmetic Gaussian geometry in which every r_ℓ is additive on two step subspaces and rank(σ(t)·red_P(S)) = rank(t·red_P(S)) for every σ ∈ Gal(F̄_P/F_P) and every matrix t over F̄_P.

ArithmeticGaussianGeometries provides saturated realisations, local data at a prime and the prime defect bound; EntropyProfilesAndGaussianModelsPartII, Gaussian geometries over a commutative ring and the chain from binary seed models to power-invariant models; LatticeSystemsWithRealScalingAndPlaces, closed systems, places, local heights and the reduction of a closed system over F_P; ContinuousRankLatticesAndFiltrations and its Part II, finite-mass systems, their completion and the maps of lattices along which filtrations are transported.

Below, Layer 1 builds base change of finite-mass systems, Layer 2 moves Gaussian geometries along rank-preserving maps and field extensions, Layer 3 gives the calculus of image defects of a saturated realisation, Layer 4 defines residue data and proves their existence, the rank identity and the pairing bound, Layer 5 defines arithmetic Gaussian geometries, and Layer 6 builds them from Gaussian models.

## Conventions

- **Fields, rings and matrices.** K, K′ and E are fields, R, R′ and A commutative rings, and ι, κ, ρ finite types. A κ × ι matrix t acts on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions); tS is an image, t⁻¹C a preimage and ker t = t⁻¹(0). For a field extension K′/K, a matrix over K acts on a system over K′ through K → K′. Integer matrices act on systems over ℚ through ℤ → ℚ, on closed systems over ℤ directly, and on systems over a field K′ through ℤ → K′; the image of an integer matrix t in K′ is written t̄. For a matrix t over K′ and a field automorphism σ, σ(t) applies σ to every entry.
- **Finite-mass systems.** A system is a finite-mass system (ContinuousRankLatticesAndFiltrations 10.1). Sub_M(ι), rank, rel, rd and mass are as there (10.1–10.3); each Sub_M(ι) is a continuous rank lattice whose finite joins are sums, and A ⊕ C, ∏_j A_j and U^ι are the direct sum, product and power of 9.2 there. Rank-preserving morphisms and actions are those of 12.1 there. For a homomorphism of commutative rings R → R′, a system N over R′ read over R is N with the matrices over R acting through R → R′ (restriction of scalars); it is a finite-mass system over R with the same distinguished subspaces, relative size, rank and mass (1.1(a)). For lattice and closed systems this is LatticeSystemsWithRealScalingAndPlaces 4.5. A system over ℚ read over ℤ, and a system over K′ read over K, are the cases used below.
- **The matrices λ_b(t).** Let E be an intermediate field of K′/K with a finite K-basis b = (b_m), m ∈ n. For c ∈ E, λ_b(c) is the n × n matrix over K of multiplication by c on E in the basis b (Mathlib `Algebra.leftMulMatrix`): its column m is the coordinate vector of c·b_m. For a κ × ι matrix t over E, λ_b(t) is the (κ × n) × (ι × n) matrix over K whose (k, i) block is λ_b(t_ki). For A ∈ Sub_M(ι), A^n ∈ Sub_M(ι × n) is the product of n copies of A. Witness: for E = ℚ(i) and b = (1, i), i·1 = i and i·i = −1, so λ_b(i) = [[0, −1], [1, 0]].
- **Gaussian geometries.** Paths are paths on a coordinate alphabet (EntropyProfilesAndGaussianModels 1.1), the same throughout a statement; "finitely supported" means a finitely supported filtration. 5.2(b) and Layer 6 take the mixed alphabet, on which EntropyProfilesAndGaussianModelsPartII states all of its Layer 5 (5.1–5.5) and its existence chain; everything else holds on every coordinate alphabet. Gaussian geometries (M, F, ·) over a commutative ring, with the action g ↦ φ_g of the renaming group 𝒢 written g·S, are those of EntropyProfilesAndGaussianModelsPartII 5.1, with the action g·y = (a ↦ φ_g(y_a)) of 𝒢 on L² filtrations of 5.2 there. On any other coordinate alphabet a Gaussian geometry is defined by the clauses of 5.1 there read word for word for paths on that alphabet: every notion they use (paths, filtrations and finitely supported filtrations, 𝒢, zero, dilations, sums, lifts, block-copy data and pow_c, the Gaussian chain law) is stated on every coordinate alphabet in EntropyProfilesAndGaussianModels 1.1, 2.1, 2.2, 4.1–4.6 and 10.1. The action g·y is then that of ContinuousRankLatticesAndFiltrationsPartII 8.2(d) for the rank-preserving automorphisms φ_g: by isometries that preserve joint rank measures (8.2(c) there), and so first moments, commute with dilations, shifts and centring, and fix const_0 and so every const_c; these are the laws of 5.2 there that are used below. This reading on every coordinate alphabet belongs with EntropyProfilesAndGaussianModelsPartII Layer 5. A step subspace is (F x)_a with x finitely supported and a real; the step family is the family generated by the step subspaces (ContinuousRankLatticesAndFiltrations 9.4), and its members are step-generated. Block-copy data c and pow_c are those of EntropyProfilesAndGaussianModels 4.6, and independent closed classes those of 7.1 there. Seed, represented and power-invariant models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4.
- **Closed systems.** Closed systems over R, with unit lattice o, closed subspaces, scale_t, trunc_φ(S) = S + scale_φ(o^ι), purity, the local rank lr(S) = rel(S, scale_1(o^ι)), saturation and the v-scalar conditions, are those of LatticeSystemsWithRealScalingAndPlaces 4.1 and 4.2; the scalar condition at a prime ℓ is q·C = scale_(v_ℓ(q))(C) for closed C and integers q ≠ 0, with v_ℓ the ℓ-adic valuation (Mathlib `padicValInt`). Actions of a group on a closed system are those of 8.1 there. Saturated realisations r of a finite-mass system in a closed system, with the laws (R1)–(R4), are those of ArithmeticGaussianGeometries 2.1, and local data of a Gaussian model at a prime those of 5.1 there.
- **Places.** For a continuous rank lattice of total rank 1, places (T, r, B, Λ), the space X, the point ev(y) = Λ(y°), the pairing b_y and local heights h(S, n) are those of LatticeSystemsWithRealScalingAndPlaces 12.2, 12.3 and 13.1. For an L² filtration y, y° is the centred filtration shift_(−m(y))(y), and ⟨y, z⟩ is the mixed moment M(y, z) (ContinuousRankLatticesAndFiltrations 4.3), the pairing of the cone of L² filtrations (ContinuousRankLatticesAndFiltrationsPartII 7.2). A finite-step L² filtration z has *integer jumps* if z_a = z_⌈a⌉ for every real a.
- **Residue fields.** F_P = ℤ/P (Mathlib `ZMod`), and F̄_P is an algebraic closure of F_P: an algebraically closed field that is algebraic over F_P (Mathlib `IsAlgClosed`, `Algebra.IsAlgebraic`), such as Mathlib's `AlgebraicClosure`. Any two are isomorphic over F_P, and what is said of F̄_P holds for each of them. The Frobenius of an algebraic extension of F_P is c ↦ c^P (Mathlib `FiniteField.frobeniusAlgEquivOfAlgebraic`), the arithmetic Frobenius. Witness: in F_4 = F_2(ω) with ω² = ω + 1, the Frobenius sends ω to ω² = ω + 1 and fixes F_2.
- **Values.** Relative sizes, image defects and their sums lie in [0, ∞], with 0·∞ = 0. A sum over all primes of terms in [0, ∞] is the supremum of its finite partial sums (Mathlib `tsum_eq_iSup_sum`).
- **Partial objects.** Base changes, residue data, places and the choices made at every prime are asserted to exist, and to be unique where they are, under the hypotheses stated. A formalisation may give junk values outside them, and no statement depends on such values.
- **Routes.** Every route below is complete from Mathlib, the cited sections of the supplier roadmaps and earlier sections. Two routes cite supplier statements whose own routes are outlined there: the completion of ContinuousRankLatticesAndFiltrations 11.6 (in 1.5) and the computation of the pairing by local heights of LatticeSystemsWithRealScalingAndPlaces 13.5 (in 4.6).
- **Generality.** Layer 1 holds for every field extension in its definitions and laws, and for every algebraic extension in its congruence, Galois, morphism and existence statements; no separability is used. 2.1 holds for Gaussian geometries over every commutative ring and target systems over every commutative ring. Layer 3 holds for saturated realisations over every commutative ring A, the scalar laws for systems over a ℚ-algebra. Residue data are defined over every field; the rank identity and the pairing bound hold over every field of characteristic P, one prime at a time.
- **Sources.** AAC26 locates statements and routes. In its folder projects/11-abc-roth-subspace-class-groups/src/: FMS = P/Framework/SubmoduleSystems/FiniteMassSystems, FH = P/Framework/ArakelovDegreeBounds/FiltrationHeights, SRI = P/Framework/GaussianModels/StepRankIntegrals, MDD = P/Framework/ArakelovDegreeBounds/MapDegreeDefects, LSD = P/Framework/SubmoduleSystems/LatticeSystemsAndDegrees and GGE = P/GaussianGeometryExistence. In its folder projects/14-l-function-zeros/src/, marked P14: ISS = P/IntegralSubmoduleSystems/PrimeIdealComponents, RPA = P/RationalPointApproximation/StepIntegrals, GRE = P/GaloisReductionEstimates/PrimeDigitCones, GGG = P/GaloisGaussianGeometry/BaseGeometryExistence and GGE14 = P/GaussianGeometryExistence. The terms base change, residue geometry and arithmetic Gaussian geometry are the source's; residue data is this roadmap's name for the structure of SRI/NumberFieldFinrankCondition.lean. None of the source's machine-made identifiers is used, and the statements here are self-contained.
- **Lean.** The Lean names below are those of the file Suggested.lean of this folder, which states the headline theorems; the definitions of the supplier roadmaps that they need are restated there with the bodies of the suppliers' companion files, except saturated realisations and the morphisms and isomorphisms of closed systems, which are written from the statements of ArithmeticGaussianGeometries 2.1 and RealisationOfMatrixRankFunctionalsPartII 3.1. There the place at ℓ of an arithmetic Gaussian geometry is not carried as data (5.1, first API bullet), and the column spans of (H4) in 4.2 are written v·r(∏_i U_i) (3.1(a)).

## Layer 1: Base change of finite-mass systems

Throughout, K′/K is a field extension, M a system over K with module W, and N a system over K′.

### 1.1 Base changes

Define a base change (`IsSystemBaseChange`) from M to N along K′/K as a family B of maps B_ι : Sub_M(ι) → Sub_N(ι), for finite ι, such that, for all finite ι, κ:

- (B1) each B_ι preserves ∩ and +, and sends 0 to 0 and W^ι to W^ι;
- (B2) rank(B(A)) = rank(A) for A ∈ Sub_M(ι);
- (B3) B(tA) = t·B(A) and B(t⁻¹C) = t⁻¹B(C) for every κ × ι matrix t over K, A ∈ Sub_M(ι) and C ∈ Sub_M(κ);
- (B4) card(n)·rank(t·B(A)) = rank(λ_b(t)·A^n) for every intermediate field E of K′/K with a finite K-basis b = (b_m)_(m∈n), every κ × ι matrix t over E and every A ∈ Sub_M(ι);
- (B5) every C ∈ Sub_N(ι) is an rd-limit of subspaces t·B(A) with A ∈ Sub_M(κ) for some finite κ and t an ι × κ matrix over K′.

Prove:

- (a) For a homomorphism of commutative rings R → R′ and a finite-mass system N over R′, N read over R is a finite-mass system over R with the same distinguished subspaces, relative size, rank and mass. In particular N read over K is a system over K, and (B1)–(B3) say exactly that B is a rank-preserving morphism from M to N read over K (ContinuousRankLatticesAndFiltrations 9.3, 12.1).
- (b) For a base change B, and A, A′ ∈ Sub_M(ι), C ∈ Sub_M(κ) and A_j ∈ Sub_M(ι) (j ∈ J finite): B(A ⊕ C) = B(A) ⊕ B(C); B(∏_j A_j) = ∏_j B(A_j); rel_N(B(A), B(A′)) = rel_M(A, A′); B is injective and commutes with arbitrary joins and meets of Sub(ι); and N has the mass of M.
- (c) For E = K and a basis b = (c) with c ≠ 0, λ_b(t) = t and (B4) is the case of (B2) and (B3) for matrices over K.

Lean: `IsSystemBaseChange`, with λ_b(t) written through `Algebra.leftMulMatrix` and A^n as the intersection of the preimages of A under the n coordinate restrictions W^(ι × n) → W^ι.

Route:

- (a) LatticeSystemsWithRealScalingAndPlaces 4.5 for the submodule system. The axioms (i)–(iv) of ContinuousRankLatticesAndFiltrations 10.1 for matrices over R are their cases for the images of these matrices in R′, and completeness, strictness and finite mass do not involve matrices.
- (b) A ⊕ C and ∏_j A_j are intersections of preimages under coordinate matrices over K (ContinuousRankLatticesAndFiltrations 9.2), which B preserves by (B1) and (B3). rel = rank − rank of the meet (10.2 there) with (B1) and (B2). The rest is ContinuousRankLatticesAndFiltrations 12.1 for the morphism of (a).
- (c) Multiplication by x ∈ K on K has the 1 × 1 matrix (x) in every basis (c).

*Needs:* ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 10.1, 10.2, 12.1; LatticeSystemsWithRealScalingAndPlaces §4.5; Mathlib `Algebra.leftMulMatrix`, `IntermediateField`, `Module.Basis`.

**Checks.**

- *The identity.* For K′ = K, the identity M → M is a base change: the only intermediate field is K, every basis is (c) with c ≠ 0, and (B4) is (c).
- *Field systems.* Let M be the field system of K (all subspaces of every K^ι, rank the dimension; ContinuousRankLatticesAndFiltrations 10.1, Checks) and N the field system of K′. Then A ↦ K′ ⊗_K A, the K′-span of A, is a base change. For (B4): λ_b(t) is the K-linear map t from E^ι to E^κ written in the coordinates b, and A^n is E ⊗_K A in those coordinates, so rank(λ_b(t)·A^n) = dim_K(t·(E ⊗_K A)) = card(n)·dim_E(t·(E ⊗_K A)) = card(n)·dim_(K′)(t·(K′ ⊗_K A)). For (B5): a line K′·v, v = Σ_j c_j·w_j with c_j ∈ K′ and w_j ∈ K^ι, is t·B(A) for the line A = K·(w_j)_j ∈ Sub_M(ι × J) and the ι × (ι × J) matrix t with entries t_(i,(i′,j)) = δ_ii′·c_j. A sum of two such images is again one, t·B(A) + t₁·B(A₁) = [t | t₁]·B(A ⊕ A₁) by (b), and every subspace of K′^ι is a finite sum of lines, so every subspace is some t·B(A) and (B5) holds without limits.

(AAC26, FMS/BaseChange.lean, for the definition and the laws of (b).) The description of (B1)–(B3) as a morphism into N read over K is this roadmap's.

### 1.2 The explicit base change along a finite extension

Let E/K be a finite extension with a K-basis b = (b_m), m ∈ n. Through b, (E ⊗_K W)^ι is identified with W^(ι × n), Σ_m b_m ⊗ w_(i,m) corresponding to (w_(i,m)) (Mathlib `TensorProduct`); under this identification multiplication by c ∈ E is λ_b(c·1_ι), and an E-matrix t acts as λ_b(t). Define M_E:

- its module is E ⊗_K W;
- its distinguished subspaces in ι coordinates are the E-subspaces X of (E ⊗_K W)^ι whose image X_b in W^(ι × n) lies in Sub_M(ι × n); equivalently, the X_b ∈ Sub_M(ι × n) with λ_b(c·1_ι)·X_b ⊆ X_b for every c ∈ E;
- rank_(M_E)(X) = rank_M(X_b)/card(n), and rel_(M_E)(X, Y) = rel_M(X_b, Y_b)/card(n).

Prove:

- (a) The distinguished subspaces and the relative size of M_E do not depend on b, and M_E is a system over E with the mass of M.
- (b) A ↦ E ⊗_K A, which is A ↦ A^n in the coordinates b, is a base change from M to M_E along E/K. Every C ∈ Sub_(M_E)(ι) equals t·(E ⊗_K C_b) for the ι × (ι × n) matrix t over E with entries t_(i,(i′,m)) = δ_ii′·b_m, so (B5) holds without limits.
- (c) *Towers.* For an intermediate field E₀ of E/K, Y ↦ E ⊗_(E₀) Y is a base change from M_(E₀) to M_E along E/E₀, and rank_(M_E)(E ⊗_(E₀) Y) = rank_(M_(E₀))(Y).

Route:

- (a) Two bases differ by an invertible matrix P over K, and the coordinate images differ by the invertible K-matrix 1_ι ⊗ P, which maps Sub_M(ι × n) onto itself and preserves rank (rank–nullity, ContinuousRankLatticesAndFiltrations 10.2). Images and preimages under an E-matrix t are images and preimages under the K-matrix λ_b(t), and they keep E-subspaces E-stable, since λ_b is a K-algebra homomorphism on blocks (Mathlib `Algebra.leftMulMatrix`, an algebra homomorphism) and E is commutative. The axioms (i)–(iv) of 10.1 there are those of M divided by card(n). Stability under λ_b(c·1_ι) is closed for rd: X is stable exactly when rel(λ_b(c·1_ι)·X, X) = 0, and images do not increase rd (10.2 there). So limits of stable subspaces are stable, M_E is complete, and strictness and finite mass come from M, with rank(E ⊗_K W) = rank_M(W^n)/card(n) = mass.
- (b) A^n is stable and rank(A^n) = card(n)·rank(A) (10.2 there), which gives (B1)–(B3), a matrix t over K acting as t ⊗ 1_n. For the last claim, t·(e ⊗ x) = e·x for e ∈ E and x ∈ C_b read in (E ⊗_K W)^ι, so t·(E ⊗_K C_b) is the E-span of C, which is C. (B4) for an intermediate field E₀ ⊆ E is (c) and the definition of M_(E₀).
- (c) Choose an E₀-basis e = (e_k), k ∈ d, of E and a K-basis b₀ of E₀ with n₀ elements; then (b₀_m·e_k) is a K-basis of E. In its coordinates E ⊗_(E₀) Y is the product of card(d) copies of Y_(b₀), distinguished in M with rank card(d)·rank_M(Y_(b₀)), and card(d)·card(n₀) = card(n). Images and preimages commute with E ⊗_(E₀) − because E is flat over E₀ (Mathlib `Module.Flat`). This gives the rank identity, which is all that (b) and 1.5 use of (c). For (B4) and (B5) along E/E₀: an E-subspace of (E ⊗_K W)^ι is E₀-stable, and its coordinates in the basis (b₀_m·e_k) are its coordinates in e read in b₀; with card(d)·card(n₀) = card(n), M_E is the system (M_(E₀))_E of M_(E₀) along E/E₀ in the basis e, with the same distinguished subspaces, ranks and relative sizes, and Y ↦ E ⊗_(E₀) Y is its map of (b). So (b), applied to the system M_(E₀) over E₀ (a system by (a)), gives (B1)–(B5) along E/E₀.

*Needs:* 1.1; ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2; Mathlib `Algebra.leftMulMatrix`, `TensorProduct`, `Module.Basis`, `Module.Flat`.

**Checks.**

- *E = K.* With b = (1), M_K = M and the base change is the identity.
- *Gaussian integers.* For E = ℚ(i) and b = (1, i), λ_b(i·1) is block-diagonal with blocks [[0, −1], [1, 0]]. So the distinguished subspaces of M_E in one coordinate are the X ∈ Sub_M(2) stable under (w₁, w₂) ↦ (−w₂, w₁).
- *An inseparable extension.* For K = F_2(s) and E = K(√s) with b = (1, √s), √s·1 = √s and √s·√s = s, so λ_b(√s) = [[0, s], [1, 0]]. Nothing in (a)–(c) uses separability.
- *Base change of a field read over a subfield.* Let L = ℚ(i), σ its conjugation, and M the field system of L read over ℚ (all L-subspaces of every L^ι, rank dim_L). Then M_L is the product of two field systems of L: J = [[0, −1], [1, 0]] has the eigenlines V₊ = L·(1, −i) and V₋ = L·(1, i) for the eigenvalues i and −i, the J-stable L-subspaces of (L²)^ι are X₊ ⊕ X₋ with X_± ⊆ V_±^ι, c ∈ L acts on them by c and σ(c), and rank = (dim X₊ + dim X₋)/2.
- *(B4) is a condition.* In the previous Check, give the two factors the weights α and 1 − α with α ≠ 1/2 instead of 1/2 and 1/2. Then A ↦ E ⊗_ℚ A, which is A ↦ A × A, still satisfies (B1)–(B3) and (B5), since rank(A × A) = α·dim A + (1 − α)·dim A. But for t = (1, i) and A = L·(1, −i), t·B(A) = L × 0: on the first factor u + i(−iu) = 2u, on the second σ(t) = (1, −i) gives u − u = 0. So card(n)·rank(t·B(A)) = 2α, while rank(λ_b(t)·A²) = dim_L{(p + iq, −i(p + iq))} = 1. (B4) holds only for α = 1/2.

(AAC26, FMS/Length.lean and FMS/ComapSubmodule.lean, for the system over an extension field; FH/Matrix.lean, for the matrices λ_b(t) and for the invariance of rank(λ_b(t)·A^n) under a change of basis and in towers.) The system M_E as a finite-mass system over E, and (b), (c) as base changes, are this roadmap's.

### 1.3 Congruence and Galois invariance

Let K′/K be algebraic, and B : M → N and B′ : M′ → N′ base changes along K′/K, with M and M′ over K.

- (a) *Congruence.* Let (U_a) and (U′_a), a ∈ 𝒜, be one-coordinate distinguished subspaces of M and M′ with rank(Σ_i t_i·U_(α_i)) = rank(Σ_i t_i·U′_(α_i)) for every ρ × κ matrix t over K and every α : κ → 𝒜. Then rank(Σ_i t_i·B(U_(α_i))) = rank(Σ_i t_i·B′(U′_(α_i))) for every matrix t over K′ and every α.
- (b) *Galois invariance.* For every K-automorphism σ of K′, every κ′ × κ matrix t over K′ and every X ∈ Sub_M(κ), rank(σ(t)·B(X)) = rank(t·B(X)).

Lean: `IsSystemBaseChange.rel_map_algEquiv_eq`, for (b).

Route:

- (a) Σ_i t_i·B(U_(α_i)) = t·B(∏_i U_(α_i)) by 1.1(b), the product being in κ coordinates. The entries of t are algebraic over K, so they generate a finite intermediate field E (Mathlib `IntermediateField.finiteDimensional_adjoin`); fix a K-basis b of E. By (B4), card(n)·rank(t·B(A)) = rank(λ_b(t)·A^n) for A = ∏_i U_(α_i), and λ_b(t)·A^n = Σ_((i,m)) λ_b(t)_((i,m))·U_(α_i) is a column span over K with labels α_i, whose rank is the same for U′ by hypothesis. The same holds for B′ with the same E and b.
- (b) Let E and b be as in (a). Then σ(E) is an intermediate field (Mathlib `IntermediateField.map`), σ restricts to a K-linear isomorphism E → σ(E) (`IntermediateField.equivMap`), and σ∘b is a K-basis of σ(E) (`Module.Basis.map`). Since σ fixes K, σ(c)·σ(b_m) = σ(c·b_m) has in σ∘b the coordinates of c·b_m in b, so λ_(σ∘b)(σ(c)) = λ_b(c) and λ_(σ∘b)(σ(t)) = λ_b(t). (B4) for E and for σ(E) gives card(n)·rank(σ(t)·B(X)) = rank(λ_b(t)·X^n) = card(n)·rank(t·B(X)).

*Needs:* 1.1, and 1.2 in a Check; ContinuousRankLatticesAndFiltrations §9.2; Mathlib `IntermediateField.finiteDimensional_adjoin`, `IntermediateField.map`, `IntermediateField.equivMap`, `Module.Basis.map`, `Algebra.leftMulMatrix`.

**Checks.**

- *Matrices over the base field.* If t has entries in K, then σ(t) = t and (b) is trivial. In particular, for K = F_P and the Frobenius σ(c) = c^P of K′ = F̄_P, σ(t) = t^(P), the matrix of P-th powers, and (b) is trivial for t over F_P.
- *Ranks, not subspaces.* In the last two Checks of 1.2 (L = ℚ(i), weights 1/2), σ(t)·B(A) = 0 × L for t = (1, i) and A = L·(1, −i), while t·B(A) = L × 0. The subspaces differ and the ranks are both 1/2.
- *(a) does not use (B5).* For M the field system of K, the map B₂ : A ↦ (K′ ⊗_K A)² into the system N₂ of all K′-subspaces of the (K′²)^ι with rank dim_(K′)/2 (the system of the Checks of 1.4) satisfies (B1)–(B4) but not (B5), and the conclusion of (a) holds for it: a matrix over K′ acts on both coordinate slices, so Σ_i t_i·B₂(U_(α_i)) = (Σ_i t_i·(K′ ⊗ U_(α_i)))², whose rank dim_(K′) Σ_i t_i·(K′ ⊗ U_(α_i)) is the rank of the same column span under the base change into the field system of K′. So (a) rests on (B1)–(B4), as its route says.

(AAC26, FMS/BaseChange.lean, for (a); P14 GGG/AppRange.lean, for (b) with K = F_P, K′ = F̄_P and σ the Frobenius.) The route of (b) through the image field σ(E) and the statement for every automorphism are this roadmap's.

### 1.4 Morphisms, actions and uniqueness

Let K′/K be algebraic, and B : M → N and B′ : M′ → N′ base changes along K′/K. Prove:

- (a) Every rank-preserving morphism ψ : M → M′ (ContinuousRankLatticesAndFiltrations 12.1) has exactly one rank-preserving morphism χ : N → N′ with χ∘B = B′∘ψ.
- (b) An action γ ↦ ψ_γ of a group Γ on M by rank-preserving morphisms extends uniquely to an action on N by rank-preserving morphisms with B(ψ_γ(A)) = γ·B(A).
- (c) *Uniqueness.* Two base changes B : M → N and B′ : M → N′ along K′/K are related by exactly one rank-preserving isomorphism χ : N → N′ with χ∘B = B′.

Lean: `IsSystemBaseChange.existsUnique_comp_eq` for (a), `IsSystemBaseChange.existsUnique_isRankPreservingAction` for (b) and `IsSystemBaseChange.existsUnique_bijOn` for (c), uniqueness being agreement on distinguished subspaces among rank-preserving morphisms, and an isomorphism a morphism that is a bijection on the distinguished subspaces in every number of coordinates.

Route:

- (a) *Uniqueness.* Two such χ agree on every t·B(A), since a morphism commutes with images: χ(t·B(A)) = t·B′(ψ(A)). These are dense (B5), and rank-preserving morphisms are rd-isometries (12.1 there), so they agree everywhere.
- (a) *Existence.* Let R_ι be the relation of the pairs (t·B(A), t·B′(ψ(A))), with A ∈ Sub_M(κ) and t an ι × κ matrix over K′. Its two members have equal ranks: with E and b as in 1.3(a), card(n)·rank(t·B(A)) = rank(λ_b(t)·A^n) = rank(λ_b(t)·ψ(A)^n) = card(n)·rank(t·B′(ψ(A))), since ψ commutes with matrices over K and with products. R_ι is closed under sums: t·B(A) + t₁·B(A₁) = [t | t₁]·B(A ⊕ A₁) by 1.1(b), and ψ(A ⊕ A₁) = ψ(A) ⊕ ψ(A₁). Its first members are dense (B5). The join form of the extension lemma (ArithmeticGaussianGeometries 1.1(d)), on the real-valued lattices Sub_N(ι) and Sub_(N′)(ι) (ContinuousRankLatticesAndFiltrations 10.3), gives an rd-isometric lattice homomorphism χ_ι extending R_ι, which preserves rank, 0 and W^ι.
- (a) *Images and preimages.* For a matrix s over K′, C ↦ χ(s·C) and C ↦ s·χ(C) are rd-nonexpanding (10.2 there) and agree on the dense set, so they agree (ArithmeticGaussianGeometries 1.1(b)). Then s·χ(s⁻¹C) = χ(C ∩ s·W^ι) ⊆ χ(C), so χ(s⁻¹C) ⊆ s⁻¹χ(C). Both have rank rank(C ∩ s·W^ι) + rank(ker s), by rank–nullity and because rank(ker s) = card(ι)·mass − rank(s·W^ι) is the same in N and N′, whose masses are those of M and M′, equal since ψ preserves rank. Strict monotonicity gives equality.
- (b) Apply (a) to M′ = M, B′ = B and ψ = ψ_γ; uniqueness gives χ_γ χ_δ = χ_(γδ) and χ_1 = id.
- (c) Apply (a) to ψ = id in both directions; uniqueness makes the two composites identities.

*Needs:* 1.1, 1.3, and 1.2 in a Check; ArithmeticGaussianGeometries §1.1; ContinuousRankLatticesAndFiltrations §§9.3, 10.2, 10.3, 12.1.

**Checks.**

- *Extending the conjugation.* Let L = ℚ(i), σ its conjugation, M the field system of L read over ℚ and M_L its base change (1.2, Checks). σ acts on M by the rank-preserving automorphisms A ↦ σ(A), σ applied to every coordinate. Its extension (b) to M_L applies σ to every coordinate of W^(ι × 2): this carries L-subspaces to L-subspaces of the same dimension, commutes with the rational matrices λ_b(c), and sends B(A) = A² to σ(A)² = B(σ(A)). Since σ(V₊) = V₋, it exchanges the two factors of M_L. The identity of M_L is not the extension: for A = L·(1, i) ⊆ L², σ(A) = L·(1, −i) ≠ A, so B(σ(A)) ≠ B(A), B being injective (1.1(b)).
- *(B5) is needed for uniqueness.* Let M be the field system of K, and N₂ the system over K′ of all K′-subspaces of the (K′²)^ι with rank dim_(K′)/2, mass 1. The map A ↦ (K′ ⊗_K A)², the subspaces whose two coordinate slices lie in K′ ⊗_K A, satisfies (B1)–(B4): rank((K′ ⊗ A)²) = dim A and rank(t·(K′ ⊗ A)²) = dim_(K′)(t·(K′ ⊗ A)), as for the field system of K′ in 1.1, Checks. It fails (B5): every t·B(A) in one coordinate is 0 or K′², while the line K′·(1, 0) ⊆ K′² has rank 1/2. And N₂ is not isomorphic to the field system of K′, whose one-coordinate subspaces are 0 and K′, of ranks 0 and 1.

(AAC26, FMS/BaseChange.lean, for (a) and (b); FH/AppIdentity.lean, for the extension lemma in its join form.) Uniqueness of base change (c) is this roadmap's.

### 1.5 Existence along algebraic extensions

Let K′/K be algebraic. Then every system M over K has a base change B : M → N along K′/K. One such N is the completion (ContinuousRankLatticesAndFiltrations 11.6) of the system N₀ on the module K′ ⊗_K W whose distinguished subspaces in ι coordinates are the K′ ⊗_E X, for E a finite intermediate field and X ∈ Sub_(M_E)(ι) (1.2), with rank_(N₀)(K′ ⊗_E X) = rank_(M_E)(X); and B(A) is the image of K′ ⊗_K A. For K′/K finite, N₀ = M_(K′) is already complete.

Lean: `IsFiniteMassSystem.exists_isSystemBaseChange`, for the existence of a base change, with N on a module in the universe of K′ ⊗_K W.

Route:

- *Well defined.* K′ is the directed union of its finite intermediate fields, the compositum of two finite ones being finite. If K′ ⊗_E X = K′ ⊗_(E′) X′, pass to the compositum E″: by 1.2(c), E″ ⊗_E X and E″ ⊗_(E′) X′ lie in Sub_(M_(E″))(ι) with the ranks of X and X′, and they are equal because K′ ⊗_(E″) − is injective on E″-subspaces (Mathlib `Submodule.baseChangeOrderEmbedding`, K′ being faithfully flat over E″).
- *N₀ is a measured system.* Finitely many members, and finitely many matrices over K′, are defined over one finite E. Over E the operations are those of M_E, and K′ ⊗_E − commutes with intersections, sums, images and preimages (flatness). So N₀ is a submodule system over K′, rel = rank − rank of the meet satisfies the axioms (i)–(iv) of ContinuousRankLatticesAndFiltrations 10.1, and N₀ is strict with rel(W, 0) the mass of M.
- *Completion.* ContinuousRankLatticesAndFiltrations 11.6 gives a strict complete system N with a rel-preserving morphism φ : N₀ → N of dense image; N has finite mass, since φ(W) = W. Put B(A) = φ(K′ ⊗_K A).
- *The axioms.* (B1)–(B3) hold on N₀ and pass through φ. (B4): for t over a finite E, t·B(A) = φ(K′ ⊗_E (t·(E ⊗_K A))), of rank rank_(M_E)(t·(E ⊗_K A)), and 1.2(b) gives (B4) for M_E. (B5): every member of N₀ is K′ ⊗_E X = t·(K′ ⊗_K X_b) for the matrix t of 1.2(b), and φ has dense image.

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§10.1, 11.6; Mathlib `IntermediateField.finiteDimensional_adjoin`, `Submodule.baseChange`, `Submodule.baseChangeOrderEmbedding`, `Module.Flat`, `Algebra.IsAlgebraic`.

**Checks.**

- *A finite extension.* For K′/K finite, the base change is M_(K′) of 1.2 and no completion is needed.
- *Finite fields.* For M the field system of F_P and K′ = F̄_P, N₀ consists of the F̄_P-subspaces defined over some F_(P^k), which are all subspaces of every F̄_P^ι, since a finite-dimensional subspace is spanned by finitely many vectors with entries in some finite subfield. N₀ is the field system of F̄_P, already complete, and φ is an isomorphism (ContinuousRankLatticesAndFiltrations 11.6, Checks).

(AAC26, FMS/BaseChange.lean for the statement, FMS/Length.lean and FMS/ComapSubmodule.lean for the construction.) The description of N₀ through the explicit finite base changes is this roadmap's.

### Examples

The field system of K, whose base change along K′/K is the field system of K′; the field system of ℚ(i) read over ℚ, whose base change to ℚ(i) is the product of two field systems with the conjugate actions; the field system of F_P and its base change to F̄_P, where completion is trivial; the system N₂ of K′² with rank dim/2, which shows that (B5) is needed.

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §§9.2, 9.3, 10.1, 10.2 and 12.1 and LatticeSystemsWithRealScalingAndPlaces §4.5. 1.2 uses 1.1 and ContinuousRankLatticesAndFiltrations §§9.2, 10.1 and 10.2. 1.3 uses 1.1, 1.2 (in a Check) and ContinuousRankLatticesAndFiltrations §9.2. 1.4 uses 1.1, 1.3, 1.2 (in a Check), ArithmeticGaussianGeometries §1.1 and ContinuousRankLatticesAndFiltrations §§9.3, 10.2, 10.3 and 12.1. 1.5 uses 1.1, 1.2 and ContinuousRankLatticesAndFiltrations §§10.1 and 11.6.

## Layer 2: Gaussian geometries along maps and field extensions

### 2.1 Transport along a rank-preserving map

Let:

- (M, F, ·) be a Gaussian geometry over a commutative ring R;
- N a system over a commutative ring R′ with an action g ↦ b_g of 𝒢 by rank-preserving morphisms;
- f : Sub_M(1) → Sub_N(1) monotone, with rank(f(S)) = rank(S) for every S, f(W) = W, and b_g(f((F x)_a)) = f((F(g·x))_a) for every g ∈ 𝒢, finitely supported x and real a.

Suppose:

- (pair) rank(f((F x)_a) ∩ f((F x′)_(a′))) = rank((F x)_a ∩ (F x′)_(a′)) for finitely supported x, x′ and reals a, a′;
- (power) rank Σ_i v_i·f((F(pow_c(x_i)))_(a_i)) = rank Σ_i v_i·f((F(Σ_j x_ij))_(a_i)) for every block-copy datum c with m blocks I_0, …, I_(m−1), every ρ × κ matrix v over R′, all filtrations x_ij on I_j and all reals a_i.

Then (N, x ↦ f∘F(x), b) is a Gaussian geometry over R′, whose step at (x, a) is f((F x)_a). For finitely supported x, x′, the joint rank measures, norms, pairings and distances of f∘F(x) and f∘F(x′) are those of F x and F x′.

Route:

- *Mass and filtrations.* rank(W_N) = rank(f(W)) = 1. Each f∘F(x) is an L² filtration of Sub_N(1) by ContinuousRankLatticesAndFiltrationsPartII 8.2, whose hypotheses are monotonicity, rank preservation and f(W) = W.
- *Joint measures.* By (pair), the quadrant masses rank(f(y_a) ∩ f(y′_b)) of the pair f∘F(x), f∘F(x′) are those of F x, F x′, so the joint rank measures agree (ContinuousRankLatticesAndFiltrations 4.2), and with them norms, pairings and distances (5.1 there). This gives (chain), (normal) and (dist lift) from those of M.
- *Sums.* d(f∘F x, f∘F x′) = d(F x, F x′), so ContinuousRankLatticesAndFiltrationsPartII 8.2(b) gives f∘(F x ∗ F x′) = (f∘F x) ∗ (f∘F x′), which with add of M is add. For lift, ϱ·F(F(π_I)) = F(D_ϱ F(π_I)) for ϱ > 0 by scale, so the same argument applies to the pair (ϱ·F(F(π_I)), F x); for ϱ = 0, ϱ·F(F(π_I)) = const_0 and lift reads F(L^I_0 x) = F x.
- *The rest.* f commutes with dilations (8.2(a) there), which gives scale. Equivariance is the hypothesis on b, and (power) is the hypothesis (power).

Nothing divides, so R and R′ may be any commutative rings.

*Needs:* EntropyProfilesAndGaussianModelsPartII §5.1; EntropyProfilesAndGaussianModels §4.6; ContinuousRankLatticesAndFiltrations §§4.2, 5.1; ContinuousRankLatticesAndFiltrationsPartII §8.2.

**Checks.**

- *The identity.* R′ = R, N = M, b = φ and f = id give (M, F, ·) back.
- *Rank-preserving morphisms.* For R′ = R and f the one-coordinate part of a rank-preserving morphism ψ : M → N with b_g∘ψ = ψ∘φ_g, (pair) holds because ψ preserves ∩ and rank, and (power) because ψ commutes with sums and column images. So Gaussian geometries move along rank-preserving equivariant morphisms.

(AAC26, SRI/CardIdentity2.lean, over two fields K and K′, with equivariance asked of every one-coordinate subspace.) The statement over commutative rings, with equivariance asked of step subspaces only, is this roadmap's.

### 2.2 Base change of a Gaussian geometry

Let K′/K be algebraic, (M, F, ·) a Gaussian geometry over K, and B : M → N a base change along K′/K, with the action of 𝒢 on N of 1.4(b). Then (N, x ↦ B∘F(x), ·) is a Gaussian geometry over K′, whose step at (x, a) is B((F x)_a). If M is generated by its steps up to closure, so is N.

Route: apply 2.1 to f = B_1.

- f is monotone and rank-preserving with f(W) = W by 1.1, and equivariant by 1.4(b).
- (pair): B preserves ∩ and rank.
- (power): fix c. Index the families U_(x,a) = (F(pow_c(x)))_a and U′_(x,a) = (F(Σ_j x_j))_a by the pairs (x, a) of a family x = (x_j) of filtrations on the I_j and a real a. (power) of M is the hypothesis of 1.3(a) for M′ = M and B′ = B, and its conclusion is (power) for matrices over K′.
- *Generation.* N is the closure of the t·B(A) (B5). Since M is generated by its steps up to closure, every A ∈ Sub_M(κ) is an rd-limit of members A_k of the step family of M. Each t·B(A_k) lies in the family generated by the steps B((F x)_a) of N, since B commutes with the operations over K ((B1), (B3), 1.1(b)), and t·B(A_k) converges to t·B(A), since B is an rd-isometry (1.1(b)) and images do not increase rd (ContinuousRankLatticesAndFiltrations 10.2).

*Needs:* 1.1, 1.3, 1.4, 2.1; EntropyProfilesAndGaussianModelsPartII §5.1; ContinuousRankLatticesAndFiltrations §§9.4, 10.2.

**Checks.**

- *K′ = K.* The identity base change gives (M, F, ·) back.
- *Galois invariance of step spans.* For σ ∈ Aut_K(K′) and a matrix v over K′, rank Σ_i σ(v)_i·B((F x_i)_(a_i)) = rank Σ_i v_i·B((F x_i)_(a_i)), by 1.3(b) applied to X = ∏_i (F x_i)_(a_i).

(AAC26, SRI/AppEqRel.lean.)

### Examples

The identity transport; Gaussian geometries over F̄_P obtained from geometries over F_P by base change (4.3); the transport along the reduction of a closed system over F_P (4.2).

### Dependencies

2.1 uses EntropyProfilesAndGaussianModelsPartII §5.1, EntropyProfilesAndGaussianModels §4.6, ContinuousRankLatticesAndFiltrations §§4.2 and 5.1 and ContinuousRankLatticesAndFiltrationsPartII §8.2. 2.2 uses 1.1, 1.3, 1.4, 2.1, EntropyProfilesAndGaussianModelsPartII §5.1 and ContinuousRankLatticesAndFiltrations §§9.4 and 10.2.

## Layer 3: Image defects of a saturated realisation

Throughout, A is a commutative ring, K a commutative A-algebra, M a system over K of mass 1, read over A (a finite-mass system over A, 1.1(a)), T a closed system over A, and r a saturated realisation of M in T (ArithmeticGaussianGeometries 2.1). Matrices are over A. For a κ × ι matrix t and S ∈ Sub_M(ι), the image defect is ldef_r(t, S) = rel_T(r(tS), t·r(S)) ∈ [0, ∞]; it is defined because t·r(S) ⊆ r(tS) (R4).

### 3.1 Products, split images and direct sums

For S ∈ Sub_M(ι), S₁ ∈ Sub_M(ι₁), a κ × ι matrix t, a κ₁ × ι₁ matrix t₁ and V_j ∈ Sub_M(ι), j ∈ J finite:

- (a) r(∏_j V_j) = ∏_j r(V_j);
- (b) if st = 1 for an ι × κ matrix s over A, then t·r(S) is pure and r(tS) = t·r(S);
- (c) r(diag(t, t₁)·(S ⊕ S₁)) = r(tS) ⊕ r(t₁S₁), and diag(t, t₁)·(r(S) ⊕ r(S₁)) = t·r(S) ⊕ t₁·r(S₁).

Route:

- (a) ∏_j V_j is the meet of the preimages π_j⁻¹(V_j) under the restrictions π_j to the j-th block. r preserves meets and r(π_j⁻¹ V_j) = o^(ι×J) ∩ π_j⁻¹ r(V_j) (ArithmeticGaussianGeometries 2.1(a), (d)), and r(V_j) ⊆ o^ι.
- (b) r(tS) = sat(t·r(S)) (2.1(a) there), and t·r(S) is pure when t has a left inverse over A (LatticeSystemsWithRealScalingAndPlaces 13.3(c)).
- (c) diag(t, t₁)·(S ⊕ S₁) = tS ⊕ t₁S₁, then (R2).

*Needs:* 1.1(a) (M read over A); ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §13.3, and §5.3(b) in a Check.

**Checks.**

- *The left inverse must be integral.* Let A = ℤ, K = ℚ and T satisfy the scalar condition at ℓ, and t = (ℓ). Over ℚ, ℓ is invertible, so ℓS = S and r(ℓS) = r(S). But ℓ·r(S) = scale_1(r(S)), and rel(r(S), scale_1 r(S)) = lr(r(S)) = rank(S) (LatticeSystemsWithRealScalingAndPlaces 5.3(b)). So r(ℓS) ≠ ℓ·r(S) when rank(S) > 0, although t has the left inverse 1/ℓ over ℚ.
- *Empty products.* For J empty both sides of (a) are the zero subspace of the zero module.

(AAC26, MDD/RedBound.lean, for the saturated realisations of an arithmetic Gaussian geometry.)

### 3.2 Laws of the image defect

For S ∈ Sub_M(ι), matrices t (κ × ι), s (μ × κ) and t₁, and S₁ ∈ Sub_M(ι₁):

- (a) ldef_r(t, S) = 0 exactly when r(tS) = t·r(S); in particular ldef_r(t, S) = 0 if st = 1 for a matrix s over A.
- (b) *Subadditivity.* ldef_r(st, S) ≤ ldef_r(s, tS) + ldef_r(t, S).
- (c) *Direct sums.* ldef_r(diag(t, t₁), S ⊕ S₁) = ldef_r(t, S) + ldef_r(t₁, S₁).
- (d) *Invariance.* If a group Γ acts on M by rank-preserving morphisms and on T (LatticeSystemsWithRealScalingAndPlaces 8.1), with a_γ(r(S)) = r(γ·S) for all γ and S, then ldef_r(t, γ·S) = ldef_r(t, S).

Suppose moreover that A = ℤ, that K is a ℚ-algebra and that T satisfies a v-scalar condition (LatticeSystemsWithRealScalingAndPlaces 4.2). Then:

- (e) *Scalars.* ldef_r(q·t, S) = ldef_r(t, S) + v(q)·rank(tS) for every integer q ≠ 0.
- (f) *Determinants.* If tS = W^κ and p is an integer κ × κ matrix with det p ≠ 0, then ldef_r(p·t, S) = ldef_r(t, S) + v(det p).

Route:

- (a) Strictness (ContinuousRankLatticesAndFiltrations 10.1) and 3.1(b).
- (b) The triangle inequality for rel and rel(s·X, s·Y) ≤ rel(X, Y) (10.1 there): rel(r(stS), st·r(S)) ≤ rel(r(stS), s·r(tS)) + rel(s·r(tS), s·t·r(S)).
- (c) 3.1(c) and the additivity of rel on direct sums (RealisationOfMatrixRankFunctionalsPartII 1.1).
- (d) a_γ preserves rel and commutes with images (LatticeSystemsWithRealScalingAndPlaces 8.1), and γ·(tS) = t·(γ·S) for a morphism.
- (e) q acts bijectively on the K-module W, so q·tS = tS. By the scalar condition, q·t·r(S) = scale_(v(q))(t·r(S)), a closed subspace inside t·r(S) since v(q) ≥ 0 (4.2 there). Axiom (iii) of 10.1 along scale_(v(q))(t·r(S)) ⊆ t·r(S) ⊆ r(tS), and rel(X, scale_u X) = u·rate(X) with rate(t·r(S)) = lr(sat(t·r(S))) = lr(r(tS)) = rank(tS) (LatticeSystemsWithRealScalingAndPlaces 5.2(b), 5.4(a); ArithmeticGaussianGeometries 2.1(a)).
- (f) det p is a unit of K, so p·W^κ = W^κ and r(p·tS) = r(W^κ) = o^κ = r(tS). Then LatticeSystemsWithRealScalingAndPlaces 7.2 with Y = t·r(S) gives rel(o^κ, p·t·r(S)) = v(det p) + rel(o^κ, t·r(S)).

*Needs:* 1.1(a) (M read over A), 3.1; ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §§4.2, 5.2, 5.4, 7.2, 8.1; RealisationOfMatrixRankFunctionalsPartII §1.1; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *The trivial scalar condition.* For the finite-length realisation V ↦ [V on (−∞, 0]] of the field system of ℚ read over ℤ in the ℚ system (ArithmeticGaussianGeometries 2.1, Checks), r(tV) = t·r(V), so every image defect is 0, and (e), (f) read 0 = 0 + 0 with v = 0.
- *One prime.* Under the scalar condition at ℓ, for S in one coordinate, (a) and (e) give ldef_r(ℓ·1, S) = 0 + v_ℓ(ℓ)·rank(S) = rank(S), and for q prime to ℓ, ldef_r(q·1, S) = 0.
- *Subadditivity and scalars agree.* For s = q·1 and t = q′·1, (b) reads (v(q) + v(q′))·rank(S) ≤ v(q)·rank(q′S) + v(q′)·rank(S), an equality since q′S = S.
- *A determinant.* For κ = 2, p = diag(2, 3) and the scalar condition at 2, (f) adds v_2(6) = 1; for p = [[1, 1], [1, −1]] it adds v_2(−2) = 1 at 2 and 0 at 3.

(AAC26, MDD/RedBound.lean, for the image defects of an arithmetic Gaussian geometry.) The statements for every saturated realisation, and (d) for every group, are this roadmap's. This layer belongs with ArithmeticGaussianGeometries Layer 2; it is stated here in a layer of its own.

### Examples

The finite-length realisation over ℚ, all of whose image defects vanish; the scalar ℓ under the scalar condition at ℓ, whose defect on S is rank(S); the determinant law for diag(2, 3).

### Dependencies

3.1 uses 1.1(a), ArithmeticGaussianGeometries §2.1 and LatticeSystemsWithRealScalingAndPlaces §13.3, and in a Check LatticeSystemsWithRealScalingAndPlaces §5.3(b). 3.2 uses 1.1(a), 3.1, ArithmeticGaussianGeometries §2.1, LatticeSystemsWithRealScalingAndPlaces §§4.2, 5.2, 5.4, 7.2 and 8.1, RealisationOfMatrixRankFunctionalsPartII §1.1 and ContinuousRankLatticesAndFiltrations §10.1.

## Layer 4: Residue data

Throughout, (M, F, ·) is a Gaussian geometry over ℚ, T a closed system over ℤ, r a saturated realisation of M, read over ℤ (1.1(a)), in T (ArithmeticGaussianGeometries 2.1), and ldef_r its image defect (Layer 3).

### 4.1 Residue data

Let K′ be a field. Define residue data (`Alphabet.IsResidueData`) of (M, F, ·; T, r) over K′ as a Gaussian geometry (N, Φ, ·) over K′ (EntropyProfilesAndGaussianModelsPartII 5.1) together with monotone maps red_ι : Sub_M(ι) → Sub_N(ι), for finite ι, such that for all S ∈ Sub_M(ι), S′ ∈ Sub_M(κ), integer κ × ι matrices t, finitely supported x, reals a and g ∈ 𝒢:

- (N1) rank(red(S)) = rank(S);
- (N2) red((F x)_a) = (Φ x)_a;
- (N3) red(g·S) = g·red(S);
- (N4) red(S ⊕ S′) = red(S) ⊕ red(S′);
- (N5) t̄·red(S) ⊆ red(tS) and rel_N(red(tS), t̄·red(S)) ≤ ldef_r(t, S).

Prove, for residue data over K′, S, S′ ∈ Sub_M(ι), S″ ∈ Sub_M(κ), V_j ∈ Sub_M(ι) and integer κ × ι matrices t:

- (a) red(W^ι) = W^ι and red(0) = 0.
- (b) red(∏_j V_j) = ∏_j red(V_j).
- (c) red(S ∩ t⁻¹S″) ⊆ red(S) ∩ t̄⁻¹red(S″).
- (d) If ldef_r(t, S) < ∞, then for every X ∈ Sub_N(ι),

      rd(red(tS), t̄·X) + rd(red(S ∩ ker t), X ∩ ker t̄) ≤ rd(red(S), X) + 2·ldef_r(t, S).

- (e) *Reduced filtrations.* For an L² filtration y of Sub_M(1), red∘y : a ↦ red(y_a) is an L² filtration of Sub_N(1). The map y ↦ red∘y preserves rank measures, first moments and norms; it commutes with every reparametrisation (ContinuousRankLatticesAndFiltrations 3.3), in particular with shifts, dilations, truncations and discretisations, with centring and with the action of 𝒢; it sends 1_V to 1_(red(V)) and F x to Φ x; and it is 1-Lipschitz with ⟨y, z⟩ ≤ ⟨red∘y, red∘z⟩.

Lean: `Alphabet.IsResidueData`, for the definition, with the image defect written out as rel_T(r(tS), t·r(S)).

Route:

- (a) N has mass 1 (EntropyProfilesAndGaussianModelsPartII 5.1), so red(W^ι) and W^ι have the rank card ι, and red(0) has rank 0; strict monotonicity of rank (ContinuousRankLatticesAndFiltrations 10.2).
- (b) ∏_j V_j is ⊕_j V_j moved by a permutation matrix P. Applying (N5) to P and to P⁻¹ gives red(P·Y) = P̄·red(Y); then (N4).
- (c) t̄·red(S ∩ t⁻¹S″) ⊆ red(t(S ∩ t⁻¹S″)) ⊆ red(S″), by (N5) and monotonicity.
- (d) Put D = red(S) and δ = ldef_r(t, S). By (N5), rd(red(tS), t̄·D) ≤ δ. By (c) with S″ = 0, red(S ∩ ker t) ⊆ D ∩ ker t̄, and rank–nullity in N and in M gives rank(D ∩ ker t̄) − rank(red(S ∩ ker t)) = rank(tS) − rank(t̄·D) ≤ δ. Rank–nullity and modularity give rd(t̄·D, t̄·X) + rd(D ∩ ker t̄, X ∩ ker t̄) ≤ rd(D, X) in any system, because (D ∩ ker t̄) + (X ∩ ker t̄) ⊆ (D + X) ∩ ker t̄. Add.
- (e) red is monotone, preserves rank and red(W) = W, so ContinuousRankLatticesAndFiltrationsPartII 8.2(a) applies. A monotone rank-preserving map preserves the joins and meets of chains, since the ranks of both sides are the limits of the ranks (ContinuousRankLatticesAndFiltrations 1.3) and rank is strictly monotone; the values of a reparametrisation are such joins (3.3 there). Centring is a shift by the first moment, which is preserved. 𝒢 by (N3), and F x by (N2).

*Needs:* 1.1(a) (M read over ℤ); Layer 3 (the image defect ldef_r of its opening; 3.2(a) in a Check); ArithmeticGaussianGeometries §2.1; EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.2, 3.3, 10.2; ContinuousRankLatticesAndFiltrationsPartII §8.2.

**Checks.**

- *t = 1 and t = 0 in (d).* For t = 1, ker t = 0 and ldef_r(1, S) = 0, and (d) reads rd(red(S), X) + 0 ≤ rd(red(S), X). For t = 0, tS = 0 and ldef_r(0, S) = rel(0, 0) = 0, and (d) reads 0 + rd(red(S), X) ≤ rd(red(S), X).
- *One-step filtrations.* red∘1_V = 1_(red(V)), with first moment rank(V) on both sides.

(AAC26, SRI/NumberFieldFinrankCondition.lean, for the definition over any field; MDD/RedBound.lean and LSD/SubHI.lean, for (b)–(e) at the residue data of an arithmetic Gaussian geometry.)

### 4.2 Residue data over F_P

Let P be a prime, and suppose:

- (H1) T satisfies the scalar condition at P;
- (H2) an action a of 𝒢 on T (LatticeSystemsWithRealScalingAndPlaces 8.1) has a_g(r(S)) = r(g·S) for every g and every S ∈ Sub_M(ι), in all ι;
- (H3) r(U + U′) = r(U) + r(U′) for step subspaces U, U′ in one coordinate;
- (H4) for every block-copy datum c with m blocks I_0, …, I_(m−1), every integer μ × κ matrix v, all filtrations x_ij on I_j and all reals a_i,

      rel_T(Σ_i v_i·r((F(pow_c(x_i)))_(a_i)), scale_1(o^μ)) = rel_T(Σ_i v_i·r((F(Σ_j x_ij))_(a_i)), scale_1(o^μ)).

  By 3.1(a), Σ_i v_i·r(U_i) = v·r(∏_i U_i) for one-coordinate U_i, so (H4) compares the relative sizes of v·r(∏_i (F(pow_c(x_i)))_(a_i)) and v·r(∏_i (F(Σ_j x_ij))_(a_i)) above scale_1(o^μ).

Let e, ρ be the reduction of T and its reduction map (LatticeSystemsWithRealScalingAndPlaces 9.1, 9.2), whose system N_P is over F_P by (H1) (9.3(a) there), with the action b of 𝒢 induced by a (9.4 there). Then N_P, Φ(x) = (a ↦ ρ(r((F x)_a))), b and red = ρ∘r are residue data of (M, F, ·; T, r) over F_P.

Route:

- *Residue laws.* rank(ρ(r S)) = lr(r S) = rank(S) (9.2 there, (R1)); ρ commutes with ⊕ and r with ⊕ (R2); b_g(ρ(r S)) = ρ(a_g(r S)) = ρ(r(g·S)) by (H2). For an integer matrix t, t̄·ρ(r S) = ρ(t·r(S)) ⊆ ρ(r(tS)) by (R4), and rel(ρ(r(tS)), ρ(t·r S)) = rel_T(r(tS), t·r(S) + scale_1(o^κ)) ≤ ldef_r(t, S) (9.2 there and ContinuousRankLatticesAndFiltrations 10.1).
- *The Gaussian geometry.* Apply 2.1 to f = ρ∘r in one coordinate, with R′ = F_P. f is monotone, rank-preserving and equivariant as above, and f(W) = ρ(o) = ⊤, as r(W) = o at mass 1 (ArithmeticGaussianGeometries 2.1(d)).
  - (pair): rank(ρA ∩ ρB) = lr(A) + lr(B) − lr(A + B) by modularity in N_P and ρ(A + B) = ρA + ρB. For A = r(U) and B = r(U′), (H3) makes A + B = r(U + U′), so the right side is rank(U) + rank(U′) − rank(U + U′) = rank(U ∩ U′).
  - (power): a matrix over F_P lifts to an integer matrix v, and Σ_i v̄_i·ρ(r(U_i)) = ρ(Σ_i v_i·r(U_i)), of rank rel_T(Σ_i v_i·r(U_i), scale_1(o^μ)) for a matrix with μ rows. (H4) equates these for the two families.

*Needs:* 2.1, 3.1, 4.1; ArithmeticGaussianGeometries §2.1; EntropyProfilesAndGaussianModels §4.6 (in (H4)), and EntropyProfilesAndGaussianModels §§4.2, 4.3 in a Check; LatticeSystemsWithRealScalingAndPlaces §§8.1, 9.1–9.4, and §6.1 in a Check; ContinuousRankLatticesAndFiltrations §§10.1, 10.2, and §3.1 in a Check; EntropyProfilesAndGaussianModelsPartII §5.3 in a Check.

**Checks.**

- *(H1) is what makes the characteristic P.* Under the trivial scalar condition instead, LatticeSystemsWithRealScalingAndPlaces 9.3(b) puts the reduction over ℚ; for the finite-length system of ℚ read over ℤ (6.1 there) it is a system over ℚ whose one-coordinate distinguished subspaces form the chain [0, 1], with rank the identity (9.1 and 9.3, Checks there), so ρ∘r gives no system over F_P.
- *The step at zero.* zero is a filtration on ∅ with D_ξ(zero) = zero for every ξ > 0 (EntropyProfilesAndGaussianModels 4.2, 4.3), so (scale) makes F(zero) an L² filtration fixed by every dilation, and conditions (2)–(4) of ContinuousRankLatticesAndFiltrations 3.1 force F(zero) = const_0 on every coordinate alphabet (on the mixed alphabet, EntropyProfilesAndGaussianModelsPartII 5.3). So (F zero)_a is W for a ≤ 0 and 0 after, and Φ(zero) = const_0 in N_P, as for every Gaussian geometry.

(AAC26, SRI/IntCastSurjectiveAct.lean and SRI/DepSubalgebraEndDegreeDepData.lean, for the local data of a power-invariant model.) The construction from the four hypotheses (H1)–(H4) is this roadmap's.

### 4.3 Extension along algebraic extensions and Galois invariance

- (a) Let (N, Φ, ·; red) be residue data over a field K, K′/K algebraic, and B : N → N′ a base change along K′/K with the action of 1.4(b). Then (N′, B∘Φ, ·; B∘red) are residue data over K′.
- (b) Under (H1)–(H4) of 4.2, residue data of (M, F, ·; T, r) exist over every algebraic extension K′ of F_P, in particular over F̄_P, with red′ = B∘ρ∘r for a base change B from N_P along K′/F_P.
- (c) *Galois invariance of residue ranks.* For residue data of the form red′ = B∘red as in (a), every K-automorphism σ of K′, every κ′ × κ matrix t over K′ and every S ∈ Sub_M(κ): rank(σ(t)·red′(S)) = rank(t·red′(S)). In particular this holds for the residue data of (b) over F̄_P and every σ ∈ Gal(F̄_P/F_P), and for the Frobenius it reads rank(t^(P)·red′(S)) = rank(t·red′(S)).

Lean: `IsSaturatedRealisation.exists_isResidueData`, for (b), with (H2) an action by automorphisms of closed systems (RealisationOfMatrixRankFunctionalsPartII 3.1(d)) and (H4) in the form v·r(∏_i U_i) of 4.2.

Route:

- (a) 2.2 makes (N′, B∘Φ, ·) a Gaussian geometry over K′. (N1) by (B2); (N2) by definition; (N3) by 1.4(b); (N4) by 1.1(b); (N5): t̄·B(red S) = B(t̄·red S) ⊆ B(red(tS)) by (B3) and monotonicity, and B preserves rel (1.1(b)).
- (b) 4.2, then (a) with B from 1.5.
- (c) 1.3(b) with X = red(S).

*Needs:* 1.1, 1.3, 1.4, 1.5, 2.2, 4.1, 4.2; RealisationOfMatrixRankFunctionalsPartII §3.1 (for (H2) in the Lean statement); Mathlib `IsAlgClosed`, `Algebra.IsAlgebraic`, `AlgebraicClosure`, `ZMod`, `FiniteField.frobeniusAlgEquivOfAlgebraic`.

**Checks.**

- *Ranks, not subspaces.* Let K = F_2, K′ = F_4 = F_2(ω) with ω² = ω + 1, σ the Frobenius, and S = W in one coordinate, so red′(W) = B(red(W)) = W (4.1(a) and (B1)). For t = (1, ω)ᵀ, t·red′(W) = {(w, ωw)} and σ(t)·red′(W) = {(w, (ω + 1)·w)} meet in 0, so they differ whenever W ≠ 0, while both have rank 1, t and σ(t) having the left inverse (1, 0).
- *Matrices over F_P.* If t has entries in F_P, σ(t) = t and (c) is trivial.

(AAC26, SRI/AppEqRel.lean for (a), SRI/SurjectiveEqCone.lean for F̄_P; P14 GGG/AppRange.lean and GGG/PrimesEqRed.lean for (c) with the Frobenius.) The extension along every algebraic extension is the source's; (c) for every automorphism is this roadmap's.

### 4.4 The rank identity

Let P be a prime, T satisfy the scalar condition at P, and (N, Φ, ·; red) be residue data over a field K′ of characteristic P. Then for S ∈ Sub_M(ι), S‴ ∈ Sub_M(ι) and every integer κ × ι matrix t:

- (a) rank(t̄·red(S)) = rel_T(t·r(S), scale_1(o^κ));
- (b) rank(red(S) ∩ red(S‴)) = rel_T(trunc_1 r(S) ∩ trunc_1 r(S‴), scale_1(o^ι)).

Lean: `Alphabet.IsResidueData.rank_map_eq_rel`, for (a).

Route:

- (a) "≥": apply (N5) to u = [t | P·1_κ] on S ⊕ W^κ. Over ℚ, u(S ⊕ W^κ) = tS + P·W^κ = W^κ, while ū = [t̄ | 0] in characteristic P, so ū·red(S ⊕ W^κ) = t̄·red(S) (4.1(a), (N4)). With r(S ⊕ W^κ) = r(S) ⊕ o^κ and P·o^κ = scale_1(o^κ), (N5) reads card κ − rank(t̄·red S) ≤ rel_T(o^κ, t·r(S) + scale_1(o^κ)) = card κ − rel_T(t·r(S), scale_1(o^κ)), by axiom (iii) of ContinuousRankLatticesAndFiltrations 10.1 along scale_1(o^κ) ⊆ t·r(S) + scale_1(o^κ) ⊆ o^κ.
- (a) "≤": let Y = (S ⊕ W^κ) ∩ ker[t | −P·1_κ] ∈ Sub_M(ι ⊕ κ) and p₁ the projection to the first block, so p₁Y = S over ℚ. By 4.1(a), (c), and because [t | −P·1_κ] reduces to [t̄ | 0], red(Y) ⊆ (red(S) ⊕ W^κ) ∩ ker[t̄ | 0] = (red(S) ∩ ker t̄) ⊕ W^κ, so p̄₁·red(Y) ⊆ red(S) ∩ ker t̄, and (N5) for p₁ gives rank(red(S) ∩ ker t̄) ≥ rank(S) − ldef_r(p₁, Y). Now r(Y) = (r(S) ⊕ o^κ) ∩ ker[t | −P·1] (ArithmeticGaussianGeometries 2.1(a)), so r(p₁Y) = r(S) and p₁·r(Y) = r(S) ∩ t⁻¹(P·o^κ) = r(S) ∩ t⁻¹(scale_1(o^κ)). Axioms (ii) and (iv) give ldef_r(p₁, Y) = rel_T(r(S), t⁻¹ scale_1(o^κ)) = rel_T(t·r(S), scale_1(o^κ)). Rank–nullity in N concludes.
- (b) rank(red S ∩ red S‴) = rank(S) + rank(S‴) − rank([1 1]·red(S ⊕ S‴)), and (a) for [1 1] gives rel_T(r(S) + r(S‴), scale_1(o^ι)). On the interval between scale_1(o^ι) and o^ι, rel(·, scale_1(o^ι)) is modular (the sub-quotient of ContinuousRankLatticesAndFiltrations 12.3), and lr(X) = rel(trunc_1 X, scale_1(o^ι)) for closed X ⊆ o^ι.

*Needs:* 4.1; ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §4.2, and §4.4(c) in a Check; ContinuousRankLatticesAndFiltrations §§10.1, 10.2, 12.3.

**Checks.**

- *t = 1 and t = 0.* t = 1 gives rank(red S) = lr(r S) = rank(S), and t = 0 gives 0 = rel(0, scale_1(o^κ)) = 0.
- *t = P·1.* P̄ = 0, so the left side is 0; on the right, P·r(S) = scale_1(r(S)) and rel(scale_1(r S), scale_1(o^ι)) = rel(r(S), o^ι) = 0 (LatticeSystemsWithRealScalingAndPlaces 4.4(c)).
- *The characteristic is needed.* Over a field in which P̄ ≠ 0, t = P·1 would give rank(red S) on the left and 0 on the right, so the identity would force red(S) = 0 for every S.
- *q prime to P.* For t = q·1, q̄ is invertible and the left side is rank(S); on the right q·r(S) = scale_0(r(S)) = r(S), of local rank rank(S).
- *The meet form at S‴ = S.* rank(red S) = rel(trunc_1 r(S), scale_1(o^ι)) = lr(r S).

(P14 ISS/ResRed.lean and ISS/SupIdem.lean, for the residue data of an arithmetic Gaussian geometry; the meet form (b) is the condition of P14 RPA/PrimesSubCondition.lean.) The statement for residue data at one prime is this roadmap's.

### 4.5 Local heights at the lattice of a filtration with integer jumps

Let T be a closed system over a commutative ring R and S pure in one coordinate (LatticeSystemsWithRealScalingAndPlaces 4.2).

- (a) Let m ∈ ℕ, Y_1 ⊇ Y_2 ⊇ ⋯ ⊇ Y_m pure in one coordinate, and G = o + Σ_(k=1..m) scale_(−k)(Y_k). Then G is a lattice with o ⊆ G ⊆ scale_(−m)(o), and

      h(S, G) ≤ Σ_(k=1..m) rel(trunc_1 S ∩ trunc_1 Y_k, scale_1(o)).

- (b) Let r be a realisation of a continuous rank lattice 𝔏 of total rank 1 in T (11.1 there) and z a finite-step L² filtration of 𝔏 with integer jumps, and let k₀ be the largest integer with z_(k₀) = ⊤. Then n(z) = scale_(−k₀)(o) + Σ_(k>k₀) scale_(−k)(r(z_k)), with finitely many nonzero terms, and

      h(S, n(z)) ≤ Σ_(k∈ℤ) (rel(trunc_1 S ∩ trunc_1 r(z_k), scale_1(o)) − lr(S)·1_(k≤0)),

  a sum with finitely many nonzero terms.

Route:

- (a) G lies between o and scale_(−m)(o), so it is a lattice (4.3(c) there) and h(S, G) = m·lr(S) − rel(scale_(−m)(S), G) (13.1(a), (b) there). Put G_j = G + scale_(−j)(S), so G_0 = G; axiom (iii) of ContinuousRankLatticesAndFiltrations 10.1 along G_0 ⊆ ⋯ ⊆ G_m, and rel(scale_(−j) S, scale_(−(j−1)) S) = lr(S) (LatticeSystemsWithRealScalingAndPlaces 5.3(b)), write m·lr(S) − rel(G_m, G) as Σ_j rel(scale_(−j)(S) ∩ G_(j−1), scale_(−(j−1))(S)). Applying scale_j and the modular law, the j-th term is rel(S ∩ scale_j(G), scale_1(S)). Now scale_j(G) ⊆ scale_1(o) + scale_(−(m−j))(Y_j), because the Y_k decrease and scale_u(Y_k) ⊆ scale_1(o) for u ≥ 1; and o ∩ (scale_1(o) + scale_(−u)(Y_j)) = scale_1(o) + Y_j = trunc_1 Y_j for u ≥ 0, by the modular law and purity of Y_j. So S ∩ scale_j(G) ⊆ S ∩ trunc_1 Y_j, and since S ∩ scale_1(o) = scale_1(S) by purity of S, the j-th term is at most rel(S ∩ trunc_1 Y_j, scale_1(o)) ≤ rel(trunc_1 S ∩ trunc_1 Y_j, scale_1(o)).
- (b) The form of n(z) is the finite-step case of LatticeSystemsWithRealScalingAndPlaces 11.2(a), since r(⊤) = o and r(⊥) = 0 (11.1 there). Let z′ = shift_(−k₀)(z). Then n(z′) = scale_(k₀)(n(z)) (11.3(b) there) has the form of (a) with Y_k = r(z_(k+k₀)), and h(S, n(z)) = h(S, n(z′)) + k₀·lr(S) (13.2(b) there). The terms with z_k = ⊤ are lr(S) − lr(S)·1_(k≤0), since trunc_1 S ∩ o = trunc_1 S, and those with z_k = ⊥ vanish, since r(⊥) = 0.

*Needs:* LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1, 13.2, and §6.1 in a Check; ContinuousRankLatticesAndFiltrations §§3.2, 10.1.

**Checks.**

- *Extreme families.* If every Y_k = o, then G = scale_(−m)(o), h(S, G) = m·lr(S) by 13.2(a), (b) there, and the right side is Σ_k rel(trunc_1 S, scale_1 o) = m·lr(S): equality. If every Y_k = 0, then G = o, h(S, o) = 0, and every term is rel(scale_1 o, scale_1 o) = 0.
- *Two lines.* In the finite-length system of K² (LatticeSystemsWithRealScalingAndPlaces 6.1) with S = r(ℓ), m = 1 and Y_1 = r(ℓ′): for ℓ′ = ℓ both sides are 1/2, and for ℓ′ ≠ ℓ both sides are 0, since trunc_1 r(ℓ) ∩ trunc_1 r(ℓ′) = scale_1(o).
- *Constants.* For z = const_0, n(z) = o and both sides of (b) are 0; for z = const_1, n(z) = shift_1(o), h(S, shift_1 o) = lr(S), and the only nonzero term of (b) is the one at k = 1, equal to lr(S).

(P14 RPA/IntegralIdentityRes.lean, for the lattice of the place of an arithmetic Gaussian geometry.) This section belongs with LatticeSystemsWithRealScalingAndPlaces Layer 13; it is stated here in a section of its own, for every closed system.

### 4.6 The pairing bound

Let P, T and the residue data (N, Φ, ·; red) over a field of characteristic P be as in 4.4. Let (T, r₁, X, Λ) be the place of the realisation r₁ of Sub_M(1), the one-coordinate part of r (LatticeSystemsWithRealScalingAndPlaces 12.2(a)), with its point map ev and pairing b. Then for L² filtrations y, z of Sub_M(1) with z finite-step with integer jumps,

    b_y(ev z) ≤ ⟨(red∘y)°, (red∘z)°⟩.

With 12.3(d) there this is a sandwich: ⟨y°, z°⟩ ≤ b_y(ev z) ≤ ⟨(red∘y)°, (red∘z)°⟩.

Lean: `Alphabet.IsResidueData.sqBusemann_le_pairing`, with X metrised by its distance (LatticeSystemsWithRealScalingAndPlaces 3.4), the ray ξ ↦ ev(ξ·y) and the point ev z given as the least closed upper bounds n(ξ·y°) and n(z°) (11.2 there), b_y as the limit of 12.1 there, and ⟨(red∘y)°, (red∘z)°⟩ as the mixed moment, about its means, of the joint rank measure of red∘y and red∘z.

Route:

- *Finite-step y.* ind(ev z) = 0 (12.2(b) there), so b_y(ev z) = ∫ h(r(y_β), ev z) dβ (13.5 there). Since ev z = scale_(m(z))(n(z)), 13.2(b) there gives h(r(y_β), ev z) = h(r(y_β), n(z)) − m(z)·rank(y_β).
- *The local bound.* By 4.5(b) and 4.4(b), h(r(y_β), n(z)) ≤ Σ_k (rank(red(y_β) ∩ red(z_k)) − rank(y_β)·1_(k≤0)), and this is M(1_(red(y_β)), red∘z) by the layer-cake identity of ContinuousRankLatticesAndFiltrations 8.1(b), red∘z having the integer jumps red(z_k). With m(red∘z) = m(z) (4.1(e)), h(r(y_β), ev z) ≤ M(1_(red(y_β)), w) for w = (red∘z)°.
- *Integration.* m(w) = 0, so M(1_⊤, w) = 0, and 8.1(b) there gives ∫ M(1_((red∘y)_β), w) dβ = M(red∘y, w) = M((red∘y)°, w).
- *General y.* Finite-step filtrations are dense (ContinuousRankLatticesAndFiltrations 6.4(a)). y ↦ b_y(ev z) is continuous, since abs(b_y(n) − b_(y′)(n)) ≤ d(y°, y′°)·d(n, o) (LatticeSystemsWithRealScalingAndPlaces 12.3(c) with n′ = o). y ↦ ⟨(red∘y)°, w⟩ is continuous by 4.1(e), the Lipschitz bound of the pairing (ContinuousRankLatticesAndFiltrationsPartII 4.1(d)) and d(y°, y′°) ≤ 2·d(y, y′).

*Needs:* 4.1, 4.4, 4.5; LatticeSystemsWithRealScalingAndPlaces §§11.1, 12.2, 12.3, 13.2, 13.5, and §§3.4, 11.2, 12.1 for the Lean statement; ContinuousRankLatticesAndFiltrations §§4.3, 5.1, 6.4, 8.1; ContinuousRankLatticesAndFiltrationsPartII §§4.1, 7.2.

**Checks.**

- *z = const_0.* ev(const_0) = o and b_y(o) = 0, while (red∘const_0)° = const_0 and the right side is 0: 0 ≤ 0.
- *y = z.* For z finite-step with integer jumps and y = z, b_z(ev z) = ‖z°‖² (LatticeSystemsWithRealScalingAndPlaces 12.3, Checks), and ⟨(red∘z)°, (red∘z)°⟩ = ‖z°‖² because red∘ preserves rank measures (4.1(e)). Both ends of the sandwich equal ‖z°‖².
- *Constants y.* For y = const_c, y° = const_0, the ray of y is constant at o and b_y = 0, and (red∘y)° = const_0: 0 ≤ 0.

(P14 RPA/IntegralIdentityRes.lean and RPA/PrimesSubCondition.lean, P14 GRE/DigitsCore.lean, for an arithmetic Gaussian geometry at every prime.) The statement for residue data at one prime is this roadmap's.

### Examples

The residue data of the local data of a power-invariant model over F_P and F̄_P (6.1); the rank identity at t = P·1, where both sides vanish; the lattice of const_1, at which the local bound is an equality.

### Dependencies

4.1 uses 1.1(a), Layer 3 (the image defect; 3.2(a) in a Check), ArithmeticGaussianGeometries §2.1, EntropyProfilesAndGaussianModelsPartII §§5.1 and 5.2, ContinuousRankLatticesAndFiltrations §§1.3, 3.2, 3.3 and 10.2 and ContinuousRankLatticesAndFiltrationsPartII §8.2. 4.2 uses 2.1, 3.1, 4.1, ArithmeticGaussianGeometries §2.1, EntropyProfilesAndGaussianModels §4.6, LatticeSystemsWithRealScalingAndPlaces §§8.1 and 9.1–9.4 and ContinuousRankLatticesAndFiltrations §§10.1 and 10.2, and in its Checks EntropyProfilesAndGaussianModels §§4.2 and 4.3, LatticeSystemsWithRealScalingAndPlaces §6.1, ContinuousRankLatticesAndFiltrations §3.1 and EntropyProfilesAndGaussianModelsPartII §5.3. 4.3 uses 1.1, 1.3, 1.4, 1.5, 2.2, 4.1 and 4.2, and in its Lean statement RealisationOfMatrixRankFunctionalsPartII §3.1. 4.4 uses 4.1, ArithmeticGaussianGeometries §2.1, LatticeSystemsWithRealScalingAndPlaces §4.2 and ContinuousRankLatticesAndFiltrations §§10.1, 10.2 and 12.3, and in a Check LatticeSystemsWithRealScalingAndPlaces §4.4(c). 4.5 uses LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1 and 13.2 and ContinuousRankLatticesAndFiltrations §§3.2 and 10.1, and in a Check LatticeSystemsWithRealScalingAndPlaces §6.1. 4.6 uses 4.1, 4.4, 4.5, LatticeSystemsWithRealScalingAndPlaces §§11.1, 12.2, 12.3, 13.2 and 13.5, ContinuousRankLatticesAndFiltrations §§4.3, 5.1, 6.4 and 8.1 and ContinuousRankLatticesAndFiltrationsPartII §§4.1 and 7.2, and in its Lean statement LatticeSystemsWithRealScalingAndPlaces §§3.4, 11.2 and 12.1.

## Layer 5: Arithmetic Gaussian geometries

### 5.1 Arithmetic Gaussian geometries

Define an arithmetic Gaussian geometry 𝔄 (`Alphabet.IsArithmeticGaussianGeometry`) as a Gaussian geometry (M, F, ·) over ℚ (EntropyProfilesAndGaussianModelsPartII 5.1) with the following data and conditions; ℓ and P range over the primes.

- *On (M, F).*
  - (A1) For disjoint finite sets I, I′ of coordinates, the families generated by the steps (F x)_a with x a finitely supported filtration on I, respectively on I′, are independent closed classes (EntropyProfilesAndGaussianModels 7.1).
  - (A2) The step-generated subspaces are rd-dense in every Sub_M(ι).
- *The place at ℓ.*
  - (A3) A place 𝔓_ℓ = (T_ℓ, 𝔯_ℓ, B_ℓ, Λ_ℓ) for the continuous rank lattice Sub_M(1) of total rank 1 (LatticeSystemsWithRealScalingAndPlaces 12.2), with T_ℓ a closed system over ℤ; o_ℓ is its unit lattice, rel_ℓ its relative size, X_ℓ its space X, ev_ℓ its point map and b^ℓ its pairing (12.3 there).
  - (A4) B_ℓ = X_ℓ.
  - (A5) T_ℓ satisfies the scalar condition at ℓ: q·C = scale_(v_ℓ(q))(C) for every closed C and every integer q ≠ 0.
- *The local realisation at ℓ.*
  - (A6) Monotone maps r_ℓ : Sub_M(ι) → Sub_(T_ℓ)(ι), for finite ι;
  - (A7) r_ℓ = 𝔯_ℓ on Sub_M(1);
  - (A8)–(A11) the laws (R1)–(R4) of ArithmeticGaussianGeometries 2.1 for r_ℓ and integer matrices, so that r_ℓ is a saturated realisation of M, read over ℤ, in T_ℓ;
  - (A12) an action a^ℓ of 𝒢 on T_ℓ (LatticeSystemsWithRealScalingAndPlaces 8.1);
  - (A13) a^ℓ_g(r_ℓ(S)) = r_ℓ(g·S) for every g and every S ∈ Sub_M(ι), in all ι;
  - (A14) *the prime defect bound*: for every finite ρ, n ∈ ℕ, step subspaces U_j (j ∈ ρ), integer ρ × n matrix v with columns v_0, …, v_(n−1), and S_0, …, S_n ∈ Sub_M(ρ) with S_0 = ∏_j U_j, S_(i+1) = S_i + v_i·W and S_n = W^ρ, some row allocation w of [1 | v] (EntropyProfilesAndGaussianModels 8.2) with column sums rank(U_j) on the identity column j and rank(S_(i+1)) − rank(S_i) on the column i of v satisfies

        Σ_ℓ log ℓ·Σ_(i<n) rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w).

- *The residue geometry at P.* (A15)–(A21): residue data (Res_P, red_P) of (M, F, ·; T_P, r_P) over F̄_P (4.1): (A15) a Gaussian geometry Res_P = (N_P, Φ_P, ·) over F̄_P; (A16) monotone maps red_P : Sub_M(ι) → Sub_(N_P)(ι); (A17)–(A21) the laws (N1)–(N5) of 4.1 relative to r_P.

Derived notions:

- the local image defect ldef_ℓ(t, S) = ldef_(r_ℓ)(t, S) = rel_ℓ(r_ℓ(tS), t·r_ℓ(S)) and the global image defect gdef(t, S) = Σ_ℓ log ℓ·ldef_ℓ(t, S), both in [0, ∞], for integer matrices t;
- the reduced filtration red_P∘y of an L² filtration y of Sub_M(1) (4.1(e));
- the finitely step-generated filtrations: L² filtrations of Sub_M(1) with finitely many values, all step-generated;
- the actions of 𝒢 on X_ℓ by isometries fixing o_ℓ (LatticeSystemsWithRealScalingAndPlaces 8.2, through a^ℓ) and on the L² filtrations of Sub_M(1) (EntropyProfilesAndGaussianModelsPartII 5.2; on every coordinate alphabet ContinuousRankLatticesAndFiltrationsPartII 8.2(d), as in the Conventions).

The API:

- Λ_ℓ is the map n of LatticeSystemsWithRealScalingAndPlaces 11.4(c) for 𝔯_ℓ, so the place at ℓ is determined by T_ℓ and r_ℓ (12.2(a) there); nothing else ties the place to r_ℓ.
- r_ℓ is a saturated realisation, so ArithmeticGaussianGeometries 2.1 and Layer 3 apply to it, with the scalar condition at ℓ; (Res_P, red_P) are residue data, so 4.1 applies, and 4.4 and 4.6 apply with P, since F̄_P, a field and an F_P-algebra, has characteristic P (Mathlib `charP_of_injective_algebraMap`).

Lean: `Alphabet.IsArithmeticGaussianGeometry`, on any coordinate alphabet, with ρ = {0, …, m − 1} in (A14) and the place at ℓ not carried as data, since (A3), (A4) and (A7) determine it from T_ℓ and r_ℓ (first API bullet).

*Needs:* 4.1; EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2; ContinuousRankLatticesAndFiltrationsPartII §8.2 (the action on L² filtrations on every coordinate alphabet); EntropyProfilesAndGaussianModels §§7.1, 8.2; ArithmeticGaussianGeometries §2.1, and §6.3 in a Check; LatticeSystemsWithRealScalingAndPlaces §§4.2, 8.1, 8.2, 11.4, 12.2, 12.3, and §7.2 in a Check; ContinuousRankLatticesAndFiltrations §§9.4, 10.3; Mathlib `padicValInt`, `Nat.Primes`, `IsAlgClosed`, `Algebra.IsAlgebraic`, `ZMod`, `charP_of_injective_algebraMap`.

**Checks.**

- *(A5) at q = ℓ.* rel_ℓ(o_ℓ, ℓ·o_ℓ) = rel_ℓ(o_ℓ, scale_1(o_ℓ)) = 1 (LatticeSystemsWithRealScalingAndPlaces 7.2, Checks). So no T_ℓ is the ℚ system, where ℓ·o = o. For q = −1, v_ℓ(−1) = 0 and (A5) reads −C = C.
- *No coordinates.* For ι empty every condition on Sub_M(ι) holds trivially, and for ρ empty both sides of (A14) are 0.
- *One step subspace.* In (A14) with ρ = {∗}, U = (F x)_b of rank u, n = 1 and v = (q), q ≠ 0, the only allocation is (u, 1 − u), and the left side is (1 − u)·log abs(q) (ArithmeticGaussianGeometries 6.3, Checks), below η(u) + (1 − u)·log abs(q) + η(1 − u) with η(x) = −x·log x, by the binary entropy of u.

(AAC26, SRI/ArithmeticGaussianGeometry.lean, for the definition and the derived notions; SRI/SurjectiveIffValuation.lean, for the place.)

### 5.2 Equivariance at primes and fixed filtrations

For an arithmetic Gaussian geometry 𝔄, every prime ℓ, g ∈ 𝒢, L² filtrations y, z of Sub_M(1) and n ∈ X_ℓ:

- (a) ev_ℓ(g·y) = g·ev_ℓ(y) and b^ℓ_(g·z)(g·n) = b^ℓ_z(n);
- (b) on the mixed alphabet, if g·y = y for every g ∈ 𝒢, then y = const_(m(y)).

Route:

- (a) LatticeSystemsWithRealScalingAndPlaces 12.4 with σ(y) = g·y and g acting on X_ℓ through a^ℓ (8.2 there). σ is an isometry commuting with dilations and centring (EntropyProfilesAndGaussianModelsPartII 5.2; on every coordinate alphabet ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d), as in the Conventions). For finite-step y, Λ_ℓ(y) is the least closed upper bound of the scale_(−β)(r_ℓ(y_β)); a^ℓ_g commutes with scale and preserves least closed upper bounds (LatticeSystemsWithRealScalingAndPlaces 8.1), and a^ℓ_g(r_ℓ(y_β)) = r_ℓ(g·y_β) by (A13), so Λ_ℓ(g·y) = a^ℓ_g(Λ_ℓ(y)).
- (b) EntropyProfilesAndGaussianModelsPartII 5.5, whose hypotheses are (A1) and (A2) in one coordinate.

*Needs:* 5.1; LatticeSystemsWithRealScalingAndPlaces §§8.1, 8.2, 12.2, 12.4; EntropyProfilesAndGaussianModelsPartII §§5.2, 5.5; ContinuousRankLatticesAndFiltrationsPartII §8.2.

**Checks.**

- *Constants.* const_c is fixed by 𝒢 and has m(const_c) = c; ev_ℓ(const_c) = o_ℓ, which every a^ℓ_g fixes, as (a) requires.

(AAC26, SRI/ArithmeticGaussianGeometry.lean.)

### 5.3 Consequences at every prime

For an arithmetic Gaussian geometry 𝔄, S, S‴ ∈ Sub_M(ι) and integer κ × ι matrices t:

- (a) *Local.* At every ℓ, the laws of Layer 3 hold for r_ℓ with v = v_ℓ: products, split images, subadditivity, direct sums, invariance under 𝒢 by (A13), ldef_ℓ(q·t, S) = ldef_ℓ(t, S) + v_ℓ(q)·rank(tS) and ldef_ℓ(p·t, S) = ldef_ℓ(t, S) + v_ℓ(det p) when tS = W^κ and det p ≠ 0. Moreover gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q) for every integer q ≠ 0.
- (b) *Residue.* At every P, the laws of 4.1 hold for red_P.
- (c) *Rank identity.* At every P, rank(t̄·red_P(S)) = rel_P(t·r_P(S), scale_1(o_P^κ)), and rank(red_P(S) ∩ red_P(S‴)) = rel_P(trunc_1 r_P(S) ∩ trunc_1 r_P(S‴), scale_1(o_P^ι)).
- (d) *Pairing bound.* At every P, b^P_y(ev_P(z)) ≤ ⟨(red_P∘y)°, (red_P∘z)°⟩ for L² filtrations y, z of Sub_M(1) with z finite-step with integer jumps.

Route: (a) is 3.1 and 3.2 with A = ℤ, K = ℚ and the scalar condition (A5), and Σ_ℓ v_ℓ(q)·log ℓ = log abs(q) (Mathlib `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`). (b) is 4.1. (c) is 4.4 with (A5) at P and the field F̄_P of characteristic P. (d) is 4.6 for the place of (A3), (A4), (A7), which is that of LatticeSystemsWithRealScalingAndPlaces 12.2(a).

*Needs:* 3.1, 3.2, 4.1, 4.4, 4.6, 5.1; LatticeSystemsWithRealScalingAndPlaces §12.2; Mathlib `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`.

**Checks.**

- *One coordinate.* ldef_ℓ(ℓ·1, S) = rank(S), and gdef(q·1, W) = log abs(q), since rank(qW) = 1 and gdef(1, W) = 0; for q = ±1 both are 0.
- *Rank identity at t = P·1.* Both sides vanish, as in 4.4, Checks.

(AAC26, MDD/RedBound.lean and LSD/SubHI.lean for (a), (b); P14 ISS/ResRed.lean and ISS/SupIdem.lean for (c); P14 RPA/IntegralIdentityRes.lean for (d).)

### Examples

The arithmetic Gaussian geometries of power-invariant models (6.1); the defect of the scalar ℓ at ℓ, equal to the rank; the sandwich of the pairing bound for y = z, where both ends are ‖z°‖².

### Dependencies

5.1 uses 4.1, EntropyProfilesAndGaussianModelsPartII §§5.1 and 5.2, ContinuousRankLatticesAndFiltrationsPartII §8.2, EntropyProfilesAndGaussianModels §§7.1 and 8.2, ArithmeticGaussianGeometries §2.1, LatticeSystemsWithRealScalingAndPlaces §§4.2, 8.1, 8.2, 11.4, 12.2 and 12.3 and ContinuousRankLatticesAndFiltrations §§9.4 and 10.3, and in its Checks ArithmeticGaussianGeometries §6.3 and LatticeSystemsWithRealScalingAndPlaces §7.2. 5.2 uses 5.1, LatticeSystemsWithRealScalingAndPlaces §§8.1, 8.2, 12.2 and 12.4, EntropyProfilesAndGaussianModelsPartII §§5.2 and 5.5 and ContinuousRankLatticesAndFiltrationsPartII §8.2. 5.3 uses 3.1, 3.2, 4.1, 4.4, 4.6, 5.1 and LatticeSystemsWithRealScalingAndPlaces §12.2.

## Layer 6: Arithmetic Gaussian geometries from Gaussian models

### 6.1 Power-invariant models

Let Z = (J, Δ, M, F) be a power-invariant Gaussian model (EntropyProfilesAndGaussianModelsPartII 11.4), and (M, F, ·) its Gaussian geometry over ℚ, with an action φ of 𝒢 as in 8.5 there (11.5 there).

- (a) *Residue geometries.* For every prime P and local data (T, U, a, r) of Z at P (ArithmeticGaussianGeometries 5.1), the hypotheses (H1)–(H4) of 4.2 hold. So residue data of (M, F, ·; T, r) exist over every algebraic extension of F_P (4.2, 4.3(b)).
- (b) *Existence.* Choose, at every prime ℓ, local data (T_ℓ, U^ℓ, a^ℓ, r_ℓ) of Z at ℓ, the place of LatticeSystemsWithRealScalingAndPlaces 12.2(a) for the one-coordinate part of r_ℓ, and residue data over F̄_P as in (a). This is an arithmetic Gaussian geometry with the same M, F and action.
- (c) *Exact two-step joins.* Every arithmetic Gaussian geometry built as in (b) has r_ℓ(U + U′) = r_ℓ(U) + r_ℓ(U′) for every prime ℓ and all step subspaces U, U′ in one coordinate.
- (d) *Galois-invariant residue ranks.* Every arithmetic Gaussian geometry built as in (b) with the residue data of 4.3(b) has, for every prime P, every σ ∈ Gal(F̄_P/F_P), every κ′ × κ matrix t over F̄_P and every S ∈ Sub_M(κ), rank(σ(t)·red_P(S)) = rank(t·red_P(S)); for the Frobenius, rank(t^(P)·red_P(S)) = rank(t·red_P(S)).

Neither (c) nor (d) is among the conditions of 5.1, and (d) is about the subspaces red_P(S) only.

Lean: `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry`, for (b)–(d) together: data at all primes exist that make an arithmetic Gaussian geometry with (c) and (d).

Route:

- (a) Z is a normal represented model and Δ_P is J-dominated with bounded defect and power invariant (ArithmeticGaussianGeometries 4.1(a), (c); EntropyProfilesAndGaussianModelsPartII 11.4). (H1) is ArithmeticGaussianGeometries 5.1(c). (H2) is 5.1(b) there, with a an action in the sense of LatticeSystemsWithRealScalingAndPlaces 8.1 by RealisationOfMatrixRankFunctionalsPartII 3.1(d). (H3) is ArithmeticGaussianGeometries 5.3. (H4) is 4.5 there at φ = 1, with r((F x)_b) = A_b(x) (5.1 there).
- (b) Condition by condition: (M, F, ·) is a Gaussian geometry by EntropyProfilesAndGaussianModelsPartII 11.5; (A1) is (prod) and (A2) the generation of M by its steps up to closure, both from 9.1 there. (A3), (A4) and (A7) are LatticeSystemsWithRealScalingAndPlaces 12.2(a), the one-coordinate part of r_ℓ being a realisation (11.1 there). (A5) is ArithmeticGaussianGeometries 5.1(c), (A6) and (A8)–(A11) are 2.1 there, (A12) is a^ℓ through RealisationOfMatrixRankFunctionalsPartII 3.1(d), (A13) is ArithmeticGaussianGeometries 5.1(b), and (A14) is 6.3 there. (A15)–(A21) are (a). The choices at all primes use the axiom of choice.
- (c) ArithmeticGaussianGeometries 5.3 for the local data at ℓ.
- (d) 4.3(c) for red_P = B∘ρ∘r_P.

*Needs:* 4.2, 4.3, 5.1; ArithmeticGaussianGeometries §§2.1, 4.1, 4.5, 5.1, 5.3, 6.3; EntropyProfilesAndGaussianModelsPartII §§8.5, 9.1, 11.4, 11.5; LatticeSystemsWithRealScalingAndPlaces §§8.1, 11.1, 11.4, 12.2; RealisationOfMatrixRankFunctionalsPartII §3.1.

**Checks.**

- *Distances at every prime.* By (c), r_ℓ satisfies the hypothesis of LatticeSystemsWithRealScalingAndPlaces 11.4(b) for the filtrations F x and F x′ of finitely supported x, x′, since their finite joins are sums. So d(Λ_ℓ(F x), Λ_ℓ(F x′)) = d(F x, F x′) in X_ℓ at every ℓ, whereas a realisation without (c) gives only ≤ (11.4(a) there).
- *Matrices over F_P.* If t has entries in F_P, (d) is trivial.
- *The step at zero.* (F zero)_0 = W and r_ℓ(W) = o_ℓ, matching A_0(zero) = o_ℓ (ArithmeticGaussianGeometries 5.1, Checks), and red_P(W) = W (4.1(a)).

(AAC26, SRI/SurjectiveIffValuation.lean, for (b); P14 GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean, GGG/PrimesEqRed.lean, GGG/Pair.lean and GGG/AppRange.lean, for (c) and (d) with the Frobenius.) The form of (d) for all of Gal(F̄_P/F_P) is this roadmap's.

### 6.2 The existence chain

Each of the following gives an arithmetic Gaussian geometry with the properties (c) and (d) of 6.1:

- (a) a represented Gaussian model, through EntropyProfilesAndGaussianModelsPartII 11.4 and then 6.1 above;
- (b) a seed model on the mixed alphabet, through EntropyProfilesAndGaussianModelsPartII 9.5 and (a);
- (c) a binary seed model, through EntropyProfilesAndGaussianModelsPartII 4.3, for the mixed alphabet with bin(n, j) = ⟨⟨n₁, n₂⟩, j⟩, and (b).

In particular, an arithmetic Gaussian geometry exists as soon as a binary seed model does. The system and F are rebuilt on the way, the passages take limits along chosen ultrafilters, and 6.1(b) chooses data at every prime, so the geometry is not canonical.

Lean: `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` for (a), `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed` for (b) and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` for (c).

Route: each item is one composition, as listed.

*Needs:* 6.1; EntropyProfilesAndGaussianModelsPartII §§4.3, 9.5, 11.4.

(AAC26, SRI/SurjectiveIffValuation.lean and P14 GGE14/Analytic/BinaryGaussianModel.lean, for the chain from a binary model, the latter with exact two-step joins; P14 GGG/PrimesEqRed.lean, for its last step with (c), and (d) for the Frobenius. GGE/Diophantine/BinaryGaussianModel.lean states the existence of a binary model, which is outside this roadmap.)

### Examples

The chain binary seed model → seed model on the mixed alphabet → represented model → power-invariant model → arithmetic Gaussian geometry; its residue geometries over F_P and F̄_P.

### Dependencies

6.1 uses 4.2, 4.3, 5.1, ArithmeticGaussianGeometries §§2.1, 4.1, 4.5, 5.1, 5.3 and 6.3, EntropyProfilesAndGaussianModelsPartII §§8.5, 9.1, 11.4 and 11.5, LatticeSystemsWithRealScalingAndPlaces §§8.1, 11.1, 11.4 and 12.2 and RealisationOfMatrixRankFunctionalsPartII §3.1. 6.2 uses 6.1 and EntropyProfilesAndGaussianModelsPartII §§4.3, 9.5 and 11.4.

## Downstream consumers

- ArakelovDegreesOnArithmeticGaussianGeometries is planned to use the definition and the prime defect bound (5.1), image defects with their laws (3.2, 5.3(a)) and the existence chain (6.2).
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII is planned to use 5.1–5.3.
- HeightsOfFilteredBinaryForms and its Part II are planned to use 5.1 and 5.3(a), (b).
- PrimePowerFiltrationSystems and its Part II are planned to use the residue geometries as Gaussian geometries over F̄_P (5.1), the density (A2) and reduced filtrations (4.1(e)).
- RankDimensionComparisonAndPrimeVanishingPartIII is planned to use Layers 4–6.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry is planned to use the matrices λ_b and the explicit base change along a number field (1.1, 1.2), transport along ℚ → L (2.1), arithmetic Gaussian geometries with their image defects and rank identity (5.1, 5.3(a), (c)), and 6.1, 6.2; its Part II, the Galois invariance of 4.3(c).

## Scope and ownership

This roadmap owns:

- base change of finite-mass systems along field extensions: the definition, the explicit base change along a finite extension, congruence and Galois invariance, extension of morphisms and actions, uniqueness, and existence along algebraic extensions (Layer 1);
- transport of Gaussian geometries along rank-preserving maps over commutative rings, and base change of Gaussian geometries (Layer 2);
- image defects of saturated realisations and their laws (Layer 3);
- residue data of a saturated realisation: their consequences, their construction over F_P from (H1)–(H4) and over every algebraic extension of F_P, the Galois invariance of residue ranks, the rank identity, local heights at lattices of filtrations with integer jumps, and the pairing bound (Layer 4);
- arithmetic Gaussian geometries with their derived notions and consequences at every prime (Layer 5), and their construction from power-invariant models and along the existence chain (Layer 6).

Placed here, with their natural home elsewhere: Layer 3 belongs with ArithmeticGaussianGeometries Layer 2, and 4.5 with LatticeSystemsWithRealScalingAndPlaces Layer 13. Each is stated here in a layer or section of its own; Layer 3 uses of this roadmap only the restriction of scalars of 1.1(a), and 4.5 uses nothing of it.

Stated elsewhere and used here, not restated:

- ArithmeticGaussianGeometries: the extension lemma (1.1), saturated realisations (2.1), normal represented models (4.1), power invariance of local ranks (4.5), local data (5.1), two step subspaces (5.3) and the prime defect bound (6.3).
- EntropyProfilesAndGaussianModelsPartII: Gaussian geometries over a commutative ring on the mixed alphabet, the action on L² filtrations, F(zero) = const_0 and fixed filtrations (5.1, 5.2, 5.3, 5.5), the action of 8.5, represented, seed and power-invariant models and the existence chain (4.3, 9.1, 9.5, 11.4, 11.5).
- LatticeSystemsWithRealScalingAndPlaces: closed systems, purity, saturation and scalar conditions (4.1–4.5, 5.2–5.4), determinants (7.2), actions (8.1, 8.2), the finite-length system (6.1), the reduction of a closed system and its change of coefficient ring (9.1–9.4), realisations and the lattice of a filtration (11.1–11.4), places and the pairing (12.2–12.4), and local heights (13.1, 13.2, 13.5).
- ContinuousRankLatticesAndFiltrations: finite-mass systems, morphisms and rank-preserving actions (9.1–9.4, 10.1–10.3, 12.1), completion (11.6), sub-quotients (12.3), L² filtrations and their layer-cake identities (3.1–3.3, 6.4, 8.1); ContinuousRankLatticesAndFiltrationsPartII: maps of lattices (8.2) and the pairing (4.1, 7.2).
- RealisationOfMatrixRankFunctionalsPartII: additivity of rel on direct sums (1.1) and actions as automorphisms (3.1(d)); EntropyProfilesAndGaussianModels: coordinate alphabets, the renaming group, paths and their operations and the Gaussian chain law on every coordinate alphabet (1.1, 2.1, 2.2, 4.1–4.5, 10.1), block copies (4.6), independent closed classes (7.1) and row allocations (8.2).

Not in this roadmap:

- the existence of a binary seed model, which GaussianModelsFromPlanarPricesPartII is planned to construct from a certificate; with it, 6.2(c) gives an arithmetic Gaussian geometry;
- Arakelov degrees and the asymptotic place, heights of filtered binary forms, prime-power filtration systems and the residue-side structures on Gaussian geometries over F̄_P, the comparison of ranks with dimensions of polynomial spaces, and Gaussian geometries over number fields built from an arithmetic Gaussian geometry, which belong to the later roadmaps of the family named above;
- the replacement of the residue data of a given arithmetic Gaussian geometry; 4.2 and 4.3 give such data wherever (H1)–(H4) hold;
- statements about tensors. Primes enter through the scalar conditions, the places, the prime defect bound and the residue fields.

Boundaries with neighbours:

- *The change of coefficient ring of LatticeSystemsWithRealScalingAndPlaces 9.3* changes the ring over which one reduced system is read; it is not base change, which changes the system.
- *Lax morphisms.* A residue map satisfies the laws of ContinuousRankLatticesAndFiltrations 12.4 for integer matrices, but between systems over different rings, and preimages enter only through 4.1(c); it is not a lax morphism there.
- *Fixed filtrations.* 5.2(b) is EntropyProfilesAndGaussianModelsPartII 5.5 for the geometry of an arithmetic Gaussian geometry on the mixed alphabet, and has no route of its own.
- *ArakelovDegreesOnArithmeticGaussianGeometries* is planned to state the cocycle identity ldef_ℓ(st, S) + ldef_ℓ(t, S ∩ ker(st)) = ldef_ℓ(s, tS) + ldef_ℓ(t, S), which implies the subadditivity of 3.2(b); this roadmap keeps the subadditivity, which its routes use, and no statement is shared.
- *FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry* is planned to build, for a number field L with an integral basis, the system on W^(n_L) of the L-subspaces whose underlying ℚ-subspace is distinguished, with rank rank_M/n_L; this is the explicit base change M_L of 1.2.
- *Nearby names.* "Base change" of modules in Mathlib (`Submodule.baseChange`) is extension of scalars of one submodule; it is the module-level step of 1.2 and 1.5, not a base change of systems. "Residue field" elsewhere is the residue field of a local ring; here F_P and F̄_P are fields of characteristic P only.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/ToLin.lean`: `Algebra.leftMulMatrix`, an algebra homomorphism to matrices, with `Algebra.leftMulMatrix_eq_repr_mul`; used for λ_b in Layer 1.
- `Mathlib/FieldTheory/IntermediateField/Basic.lean`: `IntermediateField`, `IntermediateField.map`, `IntermediateField.equivMap`; `Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean`: `IntermediateField.finiteDimensional_adjoin`; `Mathlib/RingTheory/Algebraic/Defs.lean`: `Algebra.IsAlgebraic`; used in 1.3–1.5.
- `Mathlib/LinearAlgebra/Basis/Defs.lean`: `Module.Basis`, `Module.Basis.map`; used in 1.2 and 1.3.
- `Mathlib/LinearAlgebra/TensorProduct/Tower.lean`: `Submodule.baseChange`; `Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean`: `Submodule.baseChangeOrderEmbedding`; `Mathlib/RingTheory/Flat/Basic.lean`: `Module.Flat`; `TensorProduct`; used in 1.2 and 1.5.
- `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`: `IsAlgClosed`; `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`: `AlgebraicClosure`, one algebraic closure; `Mathlib/Algebra/Field/ZMod.lean`: `ZMod`, a field at a prime; `Mathlib/FieldTheory/Finite/Basic.lean`: `FiniteField.frobeniusAlgEquivOfAlgebraic`, whose underlying map is c ↦ c^q; used in 4.3, 5.1 and 6.1.
- `Mathlib/Algebra/CharP/Defs.lean`: `CharP`; used in 4.4 and 4.6. `Mathlib/Algebra/CharP/Algebra.lean`: `charP_of_injective_algebraMap`; used in 5.1, for the characteristic of F̄_P.
- `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`: `padicValInt`; `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log_nat_eq_sum_factorization`; `Mathlib/Data/Nat/Factorization/Defs.lean`: `Nat.factorization_def`; `Nat.Primes`; used in 5.1 and 5.3.
- `Mathlib/Topology/Algebra/InfiniteSum/Order.lean`: `tsum_eq_iSup_sum`; used for sums over primes.
- `Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`: `Real.negMulLog`; used in a Check of 5.1.

### From Tau Ceti

- `TauCeti/InformationTheory/LabelEntropy.lean`: `TauCeti.labelEntropy`, the entropy of a label under a probability measure; the entropy of a partition (EntropyProfilesAndGaussianModels 3.1), restated in Suggested.lean as part of the Gaussian geometries, is built on it.

No pinned Tau Ceti declaration states a target here: Tau Ceti has no submodule systems, base change of rank functions, Gaussian geometries or residue data.

### From TauCetiRoadmap.ArithmeticGaussianGeometries

- 1.1(b), (d): uniqueness of rd-nonexpanding extensions and the extension lemma in its join form; used in 1.4.
- 2.1: saturated realisations and their calculus; used in Layers 3–6.
- 4.1(a), (c): power-invariant models are normal represented models, and Δ_ℓ is J-dominated with bounded defect; used in 6.1.
- 4.5: power invariance of local ranks; used in 6.1.
- 5.1, 5.3: local data with equivariance and the scalar condition, and two step subspaces; used in 6.1.
- 6.3: the prime defect bound; used in 6.1, and in a Check of 5.1.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.3, 3.1–3.3: directed joins, L² filtrations, one-step filtrations and reparametrisations; used in 4.1, and 3.1 in a Check of 4.2.
- 4.2, 5.1, 6.4, 8.1: joint rank measures, the distance, density of finite-step filtrations and the layer-cake identities for one-step filtrations; used in 2.1 and 4.6.
- 4.3: the first moment and the mixed moment M(y, z), which is the pairing ⟨y, z⟩ of the Conventions; used in the Conventions and 4.6.
- 9.2–9.4, 10.1–10.3: products and direct sums, morphisms, generated families, measured and finite-mass systems, rank–nullity and the lattices Sub(ι); used throughout.
- 11.6: completion of a measured system with its universal property; used in 1.5.
- 12.1, 12.3: rank-preserving morphisms and actions, and sub-quotients; used in Layer 1, 2.1 and 4.4.
- 7.1, 9.1, 12.5: the sup-convolution, submodule systems and generated closures; restated in Suggested.lean, where the Gaussian geometries and the density condition (A2) are written with them.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- 4.1(d), 7.2: the pairing of the cone of L² filtrations and its Lipschitz bound; used in 4.6.
- 8.2: maps of lattices, their action on L² filtrations and the box sum at preserved distance, and in (c), (d) the action of a group of rank-preserving automorphisms on L² filtrations by isometries that preserve joint rank measures; used in the Conventions, 2.1, 4.1, 5.1 and 5.2.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- 4.1–4.5: closed systems, purity, local rank, scalar conditions, truncation, the scaling flow and restriction of scalars; used throughout.
- 5.2–5.4, 7.2, 13.3(c): the rate, purity, saturation, determinants and split images; used in Layer 3, and 7.2 in a Check of 5.1.
- 6.1: the finite-length system of a module of finite length; used in Checks of 4.2 and 4.5.
- 8.1, 8.2: actions and the induced action on X; used in 3.2, 4.2, 5.2 and 6.1.
- 9.1–9.4: the reduction, the reduction map, the change of coefficient ring and induced actions; used in 4.2.
- 3.4: the space X of points and its distance; used in 4.6.
- 11.1–11.4, 12.2–12.4: realisations, the lattice of a filtration, places, ev, the pairing b and equivariance; used in 4.5, 4.6, 5.1–5.3 and 6.1.
- 13.1, 13.2, 13.5: local heights, their normalisations and the computation of b by local heights; used in 4.5 and 4.6.
- 12.1: squared Busemann limits of constant-speed rays; used in the Lean statement of 4.6, where b_y is written as such a limit.
- 1.4, 3.1: the distance of lattices, and lattice systems; restated in Suggested.lean, the first for the distance of X in 4.6, the second as the base of closed systems.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 1.3: column spans v[U] = Σ_i v_i·U_i; restated in Suggested.lean as `colSpan`, in which the restated Gaussian geometries and the prime defect bound (A14) are written.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII

- 1.1: additivity of rel on direct sums; used in 3.2.
- 3.1: morphisms and isomorphisms of closed systems, restated in Suggested.lean, and in (d) actions on a closed system as homomorphisms to its automorphisms; used in 6.1 and in the Lean statement of 4.3.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 1.1, 2.1, 2.2, 4.1–4.5, 10.1: coordinate alphabets, the renaming group, paths, filtrations and their operations, and the Gaussian chain law, all on every coordinate alphabet; used in the Conventions, and 4.2, 4.3 in a Check of 4.2.
- 4.6: block-copy data and pow_c; used in 2.1 and 4.2.
- 7.1: closed classes and independence; used in 5.1.
- 8.2: row allocations and E(v, w); used in 5.1.
- 1.2, 3.1, 5.1, 5.3, 8.1, 8.3, 8.4, 9.1, 10.2: coordinate partitions, the entropy of a partition, entropy profiles with their pairing and distance, column systems, the column, prime-defect and Gaussian functional axioms, the integrated column rank and Gaussian quadrant ranks; restated in Suggested.lean, where the Gaussian geometries and the models of Layer 6 are written with them.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII

- 4.3, 9.1, 9.5, 11.4, 11.5: the limit seed model, represented models, seed models yield represented models, power-invariant models and their Gaussian geometries; used in Layer 6.
- 5.1, 5.2, 5.3, 5.5: Gaussian geometries over a commutative ring on the mixed alphabet, the action on L² filtrations, F(zero) = const_0 and fixed filtrations; used throughout (5.3 in a Check of 4.2), and on every other coordinate alphabet read as the Conventions say.
- 8.5: the action of 𝒢 on a step-generated system; used in 6.1.
- 3.1, 11.3: seed models, binary models and representing pairs, and power-invariant column functionals; used in the Conventions and Layer 6, and restated in Suggested.lean.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, projects 11-abc-roth-subspace-class-groups and 14-l-function-zeros, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders of the Conventions. Locators for statements and proof routes only.
