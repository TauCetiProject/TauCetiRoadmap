# Roadmap: dimension modules and definable subspaces, part II

**Summary.** This roadmap continues DimensionModulesAndDefinableSubspaces, whose submodule calculi over a commutative ring R have, in every finite arity ι, objects, R-modules hom(A, B) of matrices, a relative image tA + B, a relative preimage A ∩ t⁻¹B and a monotone value val with val(tA + B) + val(A ∩ t⁻¹B) = val A + val B. In a strict calculus the objects, its subspaces, carry a metric d; a reduction along a ring map σ keeps differences of values and carries t ∈ hom(A, B) to σ(t) ∈ hom(rA, rB). The base roadmap stops at these maps and at labelled formulas; this part adds limit constructions and two ways of building new calculi.

The headline theorems:

- *Extension.* Let σ : O → S be a ring map, M a strict calculus over an O-algebra R, and N a strict calculus over S, complete in every arity. A map g from dense sets D_ι of subspaces of M, stable under relative preimages along matrices over O, to subspaces of N, carrying these to relative preimages along σ(t) and keeping differences of values, extends to exactly one reduction of M to N along σ, which commutes with relative preimages along matrices over O. When R is a localisation of O and N has a least subspace of arity one, values on generators fix a reduction: if subspaces U_a (a ∈ T) of arity one of M, the least and the greatest among them, have definable subspaces dense in every arity, and subspaces V_a of arity one of N give each σ(v)(∏_i V_(a_i)) the value above the least subspace that v(∏_i U_(a_i)) has, for every matrix v over O and every labelling a, then exactly one reduction along σ sends the value of every labelled formula over O with labels in T at the U_a to its value at the V_a.
- *Completion.* Every submodule calculus C over R has a completion: a strict calculus complete in every arity, with a map A ↦ Â of dense range that commutes with both operations and keeps values. A map from C to a strict calculus complete in every arity that commutes with relative preimages and keeps differences of values extends uniquely to a reduction of the completion to that calculus.
- *Subquotients.* Let 𝒲 be a family of subspaces of a strict calculus N over R, nonempty in every arity and closed under relative images and relative preimages, whose arity one has a smallest member ⊥₁ and a largest member ⊤₁, of values m > 0 apart, and let 𝔞 be the ideal of the scalars that map ⊤₁ into ⊥₁. For every ring map ℓ : S → R/𝔞, the members form a strict calculus over S with value (val − val ⊥_ι)/m, a dimension module when every 𝒲(ι) is complete.
- *Log volumes.* Let T be a nonempty preorder and vol a log-volume function of matrices over R with columns labelled in T. Some strict calculus over R, complete in every arity, has subspaces U(a) of arity one, increasing in a, with val(v(∏_i U(a_i)) + ∏_j U(b_j)) = vol((v | 1), (a, b)) for every matrix v and all labellings a, b. A monoid acting on T and shifting vol on surjective matrices by a constant per row acts on it by exact maps that move U(a) to U(g·a).

DimensionModulesAndDefinableSubspaces supplies calculi, reductions, exact maps and labelled formulas. For strict calculi with a least and a greatest subspace of arity one, the completion here is that of measured systems in ContinuousRankLatticesAndFiltrations, whose sub-quotients of finite-mass systems are subquotients here, as is the reduction modulo a prime of LatticeSystemsWithRealScalingAndPlaces. RealisationOfMatrixRankFunctionals supplies label-increasing matrices; its one-sided labelled functionals are log-volume functions.

## How to read the build

The layers below continue the numbering of DimensionModulesAndDefinableSubspaces, so that the ids of the two roadmaps never coincide.

- Layer 9: maps defined on dense families of subspaces, their isometry, and their unique extension to reductions; the form for families indexed by labelled formulas.
- Layer 10: the completion of a submodule calculus, its structure as a strict calculus complete in every arity, least and greatest objects, the universal property, and the comparison with the completion of measured systems.
- Layer 11: reductions determined by values on generators, and their equivariance.
- Layer 12: subquotients of a strict calculus, their length and annihilator, change of scalars, completeness, and restriction of exact maps.
- Layer 13: log-volume functions of labelled matrices, the log volume of labelled formulas, the calculus of formulas, its completion as a realisation, and the action of symmetries.

## Conventions

- **The base roadmap.** The notions, notation and conventions of DimensionModulesAndDefinableSubspaces are used unchanged: submodule calculi and their axioms (P0)–(P6), the preorder ≤ and the pseudometric d of a calculus, completeness in an arity, strict calculi, subspaces, rel, val₀ = val − val ⊥_ι and the mass, dimension modules (R1)–(R4), lax maps, reductions and exact maps along a ring map, labelled formulas, their values and definable subspaces. Its test calculi are used by name: the trivial calculus, the two-object calculus, the field and normalised field calculi of K^n, the ℤ/4 calculus over ℤ (val half the length), the lattice calculus of a discrete valuation ring O with uniformiser π (val(π^a·O) = −a), and the dyadic calculus.
- **Rings.** O, R and S are commutative rings. When matrices over O act on a calculus over R, R is an O-algebra and t acts through `algebraMap`; on a calculus over S, t acts as σ(t) for the given ring map σ : O → S.
- **Density.** The subspaces of arity ι of a strict calculus carry the metric d. A set of subspaces of arity ι is dense if it is dense for d. Continuity of a map between such sets is for d.
- **Labels.** The labels of formulas form a set T (Layers 9 and 11); where matrices carry labels (Layer 13), T is a preorder. A labelling of an index type ι is a map a : ι → T, and (a, b) labels ι ⊔ κ by a on ι and b on κ. A κ × ι matrix t is label-increasing from a : ι → T to b : κ → T if t_ki ≠ 0 implies a_i ≤ b_k (RealisationOfMatrixRankFunctionals §1.1): the labelling of the columns comes first. A labelled matrix is a matrix v with a labelling a of its columns, written (v, a). Lean: `IsLabelIncreasing`, restated from RealisationOfMatrixRankFunctionals with its body.
- **Witness for the direction of labels.** On T = {0 < 1}, the 1 × 1 matrix (1) is label-increasing from (0) to (1) and not from (1) to (0). For subspaces U(a) increasing in a, a matrix label-increasing from a to b maps ∏_i U(a_i) into ∏_k U(b_k) (13.4(e)); so (1) maps U(0) into U(1).
- **Formulas.** Labelled formulas are those of DimensionModulesAndDefinableSubspaces §8.1. For w = (k, p) with variables V, equations E and labels λ, [k; p] is surjective and so is k. The box formula of b : κ → T has the variables κ labelled by b, no equation and the output 1, and box(a) for a ∈ T is the box formula of one variable labelled a.
- **Length.** The length of a subquotient is a real number m ≥ 0, not necessarily an integer: the ℤ/4 calculus has a subquotient of length 1/2 (12.1, Checks).
- **Sources.** LSABC26 locates the statements, by file under its folder src/ at commit 6b1a33c and by declaration, with RM = New/Foundations/RankModule. Its structure names are not used: its premodules, valued modules and rank modules are submodule calculi, strict calculi and dimension modules; its positive primitive formulas are labelled formulas; its log volumes are log-volume functions; its subquotients are subquotients; and its matrices that respect labels are the label-increasing matrices. No declaration name of the companion Lean file is a declaration name of LSABC26. The statements here are self-contained.
- **Formal statements.** The companion Lean file states the headline theorems, and each of its declarations is named in this bullet or at its section below.
  - It restates the definitions of DimensionModulesAndDefinableSubspaces that it needs with identical bodies, in this roadmap's own namespace, so that no declaration has the fully qualified name of one of that roadmap: the data of a calculus and its axioms (`CalculusData`, `CalculusData.IsSubmoduleCalculus`), the distance d and completeness (`CalculusData.objDist`, `CalculusData.IsComplete`), strict calculi (`CalculusData.IsStrict`), least and greatest subspaces (`CalculusData.IsLeastObject`, `CalculusData.IsGreatestObject`), dimension modules (`CalculusData.IsDimensionModule`), boxes (`CalculusData.IsBox`), labelled formulas, their values and definable subspaces (`LabelledFormula`, `CalculusData.IsFormulaValue`, `CalculusData.IsDefinableSubspace`). The reductions along a ring map and the exact maps of DimensionModulesAndDefinableSubspaces §§7.2 and 7.3 are predicates on families of maps indexed by the finite arities (`CalculusData.IsReduction`, `CalculusData.IsExactMap`).
  - Density and completeness are stated for the distance d: a set of subspaces of arity ι is dense when every subspace lies within every ε > 0 of a member, and completeness is the convergence of every Cauchy sequence.
  - The headline theorems are the extension theorem 9.2; the completion 10.2, in existence form, with its universal property 10.5; reductions from generators 11.1; the strict calculus of a subquotient over S, 12.3(a), and the dimension module of a complete subquotient 12.4; and the realisation 13.4 with the action 13.5, in existence form. The uniqueness clause of 13.5 speaks of the map from the labelled formulas to the completion of their calculus, a construction of 13.3 and 13.4, and only the README states it.
  - Log-volume functions are a structure whose fields are the function and the laws (V1)–(V3) (`LogVolumeFunction`).
  - The other sections are the rules and API on which these theorems rest; the README alone states them, with their Checks.

## Layer 9: Extension from dense families

Throughout, σ : O → S is a ring map, M a strict calculus over an O-algebra R, and N a strict calculus over S, complete in every arity.

### 9.1 Isometries from relative preimages

For every arity ι let D_ι be a set of subspaces of arity ι of M such that A ∩ t⁻¹B ∈ D_ι for all A ∈ D_ι, B ∈ D_κ and κ × ι matrices t over O. Let g send each member of D_ι to a subspace of arity ι of N such that:

- (i) g(A ∩ t⁻¹B) = gA ∩ σ(t)⁻¹gB for all such A, B and t;
- (ii) val gA − val gA′ = val A − val A′ for A, A′ ∈ D_ι.

Prove:

- (a) g(A ⊓ A′) = gA ⊓ gA′, and d(gA, gA′) = d(A, A′), for A, A′ ∈ D_ι. So g is injective and an isometry of D_ι onto its image.
- (b) rel(gA, gA′) = rel(A, A′); in particular gA ≤ gA′ exactly when A ≤ A′.

Route: the identity matrix lies over O and σ(1) = 1. A ∩ 1⁻¹A′ = A ⊓ A′ (DimensionModulesAndDefinableSubspaces §3.1(a)) lies in D_ι, and (i) gives g(A ⊓ A′) = gA ⊓ gA′. By DimensionModulesAndDefinableSubspaces §4.1(b)–(c), rel(A, A′) = val A − val(A ⊓ A′) and d(A, A′) = rel(A, A′) + rel(A′, A). Apply (ii) to the pairs (A, A ⊓ A′) and (A′, A ⊓ A′). Finally rel(A, A′) = 0 exactly when A ≤ A′ (§4.1(b) there).

*Needs:* DimensionModulesAndDefinableSubspaces §§3.1 and 4.1.

**Checks.**

- *(ii) is needed.* In the normalised field calculus of K, with D_ι all subspaces and σ the identity, the map sending every subspace to ⊤ satisfies (i), since ⊤ ∩ t⁻¹⊤ = ⊤. It fails (ii) and is not an isometry: in arity one d(⊤, ⊤) = 0 while d(0, K) = 1.
- *Only differences of values.* The identity, from the field calculus of K to the same subspaces with val = dim + 5·#ι (a strict calculus, DimensionModulesAndDefinableSubspaces §4.6, Checks), satisfies (i) and (ii); values rise by 5·#ι and distances are unchanged.

(LSABC26, RM/Completion.lean, the first step of the proof of ValuedModule.exists_extension_of_denseRange, for families indexed by formulas. The form for sets D_ι is this roadmap's.)

### 9.2 Extension to a reduction

In the setting of 9.1, suppose moreover that every D_ι is dense. Prove:

- (a) There is exactly one reduction r of M to N along σ with rA = gA for every A ∈ D_ι and every ι.
- (b) r(A ∩ t⁻¹B) = rA ∩ σ(t)⁻¹rB for all subspaces A of arity ι and B of arity κ of M and every κ × ι matrix t over O. In particular r commutes with ⊓, and r is injective and an isometry for d.
- (c) Two reductions of M to N along σ that agree on every D_ι are equal. Only the density of the D_ι is used here, not (i), (ii) or completeness.

Lean: `CalculusData.IsStrict.existsUnique_isReduction_of_dense`, with `CalculusData.IsReduction` for the reductions along σ.

Route:

- *Existence.* By 9.1, g is uniformly continuous on D_ι. The inclusion of D_ι is uniformly inducing with dense range, and the subspaces of arity ι of N form a complete metric space. So g extends to a continuous map r_ι on the subspaces of arity ι of M that agrees with g on D_ι (Mathlib `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`).
- *Laws.* val r X − val r X′ = val X − val X′ is an equality of continuous functions of (X, X′), since val is 1-Lipschitz (DimensionModulesAndDefinableSubspaces §1.2(c)). It holds on D_ι × D_ι by (ii), and D_ι × D_ι is dense (Mathlib `DenseRange.prodMap`), so it holds everywhere (Mathlib `isClosed_eq`, `DenseRange.induction_on₂`). Likewise r(X ∩ t⁻¹Y) = rX ∩ σ(t)⁻¹rY is an equality of continuous maps of (X, Y), relative preimages being continuous in M and in N (§1.2(c) there), and it holds on D_ι × D_κ by (i).
- *A reduction.* By DimensionModulesAndDefinableSubspaces §7.1(c), a family that maps A ∩ t⁻¹B into rA ∩ σ(t)⁻¹rB for every matrix t over O is lax along σ; with the law on values it is a reduction (§7.2 there). With t = 1, r commutes with ⊓, and the computation of 9.1(a) makes r an isometry.
- *Uniqueness.* Reductions are 1-Lipschitz (DimensionModulesAndDefinableSubspaces §7.2(a)), hence continuous. d is a metric on the subspaces of N (§4.1(c) there), and two continuous maps into a Hausdorff space that agree on a dense set are equal (Mathlib `Continuous.ext_on`).

*Needs:* §9.1; DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 7.1 and 7.2; Mathlib `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `DenseRange.prodMap`, `DenseRange.induction_on₂`, `isClosed_eq`, `Continuous.ext_on`.

**Checks.**

- *Density is needed for uniqueness.* Let M = N be the normalised field calculus of K², with σ the identity, and identify (K²)^ι with (K^ι)². The products A × A, for subspaces A of K^ι, form a family D stable under relative preimages: (A × A) ∩ t⁻¹(B × B) = (A ∩ t⁻¹B) × (A ∩ t⁻¹B). It is not dense: in arity one it is {0, K²}, and a line ℓ has d(ℓ, 0) = d(ℓ, K²) = 1/2. The identity and the exact map induced by the coordinate swap of K² both fix every A × A, and they differ at the line K·(1, 0), which the swap sends to K·(0, 1).
- *Not every reduction is an extension.* Reduction modulo π (DimensionModulesAndDefinableSubspaces §7.2, Checks) is a reduction along O → k that does not commute with relative preimages: for A = K, t = (π) and B = 0, r(A ∩ t⁻¹B) = 0 while rA ∩ σ(t)⁻¹rB = k. By (b), it is not the extension of any g as in 9.1 given on dense families.

(LSABC26, RM/Completion.lean, ValuedModule.exists_extension_of_denseRange, for families indexed by formulas, existence only; Lib/ValuedLattice/Basic.lean, DenseRange.exists_continuous_extension; RM/LogVolume.lean, the uniqueness step inside the proof of exists_action. The form for sets D_ι, the isometry and the uniqueness statement are this roadmap's.)

### 9.3 Families indexed by labelled formulas

Let T be a set. For every arity ι let φ and ψ assign to each labelled formula w over O with labels in T and free variables ι (DimensionModulesAndDefinableSubspaces §8.1) a subspace φ(w) of arity ι of M and a subspace ψ(w) of arity ι of N. Assume:

- (a) in every arity, the subspaces φ(w) are dense;
- (b) φ(w ∩ t⁻¹w′) = φ(w) ∩ t⁻¹φ(w′), with t read over R, for formulas w and w′ of arities ι and κ and every κ × ι matrix t over O;
- (c) ψ(w ∩ t⁻¹w′) = ψ(w) ∩ σ(t)⁻¹ψ(w′) for the same data;
- (d) val ψ(w) − val ψ(w′) = val φ(w) − val φ(w′) for formulas w and w′ of one arity.

Prove that d(ψ(w), ψ(w′)) = d(φ(w), φ(w′)) for formulas of one arity, and that exactly one reduction r of M to N along σ has r(φ(w)) = ψ(w) for every formula w. It commutes with every relative preimage along a matrix over O. Neither φ nor ψ need be values of formulas (DimensionModulesAndDefinableSubspaces §8.2), and M need not be complete.

Route: let D_ι be the set of the φ(w) of arity ι. It is stable under relative preimages along matrices over O by (b), as w ∩ t⁻¹w′ is a formula (DimensionModulesAndDefinableSubspaces §8.1). For w and w′ of arity ι put m = w ∩ 1⁻¹w′. By (b), (c) and §3.1(a) there, φ(m) = φ(w) ⊓ φ(w′) and ψ(m) = ψ(w) ⊓ ψ(w′). The computation of 9.1(a), with (d) for the pairs (w, m) and (w′, m), gives the equality of distances. As d is a metric (§4.1(c) there), φ(w) = φ(w′) forces ψ(w) = ψ(w′). So g(φ(w)) = ψ(w) is well defined on D_ι, satisfies (i) and (ii) of 9.1, and 9.2 applies.

*Needs:* §§9.1 and 9.2; DimensionModulesAndDefinableSubspaces §§3.1, 4.1 and 8.1.

**Checks.**

- *One subspace per arity.* Let M be the trivial calculus over R, and T nonempty, so that every arity has a formula: the box formula of a constant label. Then (a) and (b) hold for every φ, and for every ψ satisfying (c) and (d) the equality of distances forces all ψ(w) of one arity to coincide, as they must, r being a function.
- *Labels are needed.* Over a ring O ≠ 0, a formula with labels in the empty set has no variable, and surjectivity of [k; p] then forces E and ι to be empty. So for T = ∅ there is no formula of nonempty arity, and (a) fails in every nonempty arity.

(LSABC26, RM/Completion.lean, ValuedModule.exists_extension_of_denseRange; RM/LogVolume.lean, the uniqueness step inside exists_action. The uniqueness statement is this roadmap's.)

### Examples

The constant map to ⊤, which satisfies (i) and not (ii); the products A × A in the normalised field calculus of K², a family stable under relative preimages that is not dense, on which two exact maps agree; families indexed by formulas over the trivial calculus.

### Dependencies

9.1 uses DimensionModulesAndDefinableSubspaces §§3.1 and 4.1. 9.2 uses 9.1 and DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 7.1 and 7.2. 9.3 uses 9.1, 9.2 and DimensionModulesAndDefinableSubspaces §§3.1, 4.1 and 8.1. The Checks of 9.1 also use DimensionModulesAndDefinableSubspaces §4.6, and those of 9.2 use DimensionModulesAndDefinableSubspaces §§7.2 and 7.3.

## Layer 10: The completion of a submodule calculus

Throughout, C is a submodule calculus over R, not necessarily strict, with the pseudometric d on each Obj(ι) (DimensionModulesAndDefinableSubspaces §1.2).

### 10.1 Completed objects and the extended operations

For an arity ι let Ĉ(ι) be the completion of Obj(ι) for d (Mathlib `UniformSpace.Completion`), a complete metric space, and A ↦ Â the canonical map. It has dense range, and d(Â, Â′) = d(A, A′) (Mathlib `UniformSpace.Completion.denseRange_coe`, `UniformSpace.Completion.dist_eq`). For a κ × ι matrix t, the relative image and the relative preimage are uniformly continuous on Obj(ι) × Obj(κ), and val is 1-Lipschitz (DimensionModulesAndDefinableSubspaces §1.2(c)). For X ∈ Ĉ(ι) and Y ∈ Ĉ(κ), let tX + Y and X ∩ t⁻¹Y be the extensions of the two operations (Mathlib `UniformSpace.Completion.map₂`), and v the extension of val (Mathlib `UniformSpace.Completion.extension`). Prove:

- (a) Â = Â′ exactly when d(A, A′) = 0. In particular objects that lie below each other have the same image, and if t ∈ hom(A, B), then (tA + B)^ = B̂.
- (b) (tA + B)^ = tÂ + B̂, (A ∩ t⁻¹B)^ = Â ∩ t⁻¹B̂ and v(Â) = val A.
- (c) The extended operations are jointly continuous, v is 1-Lipschitz, and d(X, X′) = 2·v(1X + X′) − v(X) − v(X′) on Ĉ(ι).
- (d) *Associativity.* s(tX + Y) + Z = (st)X + (sY + Z) for X ∈ Ĉ(ι), Y ∈ Ĉ(κ), Z ∈ Ĉ(μ), a κ × ι matrix t and a μ × κ matrix s.

Route:

- *The method.* An identity between continuous maps of points of the Ĉ(ι) into a metric space holds everywhere once it holds at the points Â, as these are dense in each factor (Mathlib `UniformSpace.Completion.induction_on₂`, `UniformSpace.Completion.induction_on₃`, `isClosed_eq`). Below, "at objects" means this.
- (a) The first claim is `UniformSpace.Completion.dist_eq` in the metric space Ĉ(ι). If A ≤ A′ ≤ A, then A + A′ lies below A and below A′, and above both (DimensionModulesAndDefinableSubspaces §1.1(a)–(c)); so val(A + A′) = val A = val A′ by (P5), and d(A, A′) = 0. If t ∈ hom(A, B), then tA + B ≤ B by §1.1(c) there and B ≤ tA + B by §1.1(a) there.
- (b) Mathlib `UniformSpace.Completion.map₂_coe_coe` and `UniformSpace.Completion.extension_coe`, with the uniform continuity of §1.2(c) there.
- (c) Mathlib `UniformSpace.Completion.continuous_map₂` and `UniformSpace.Completion.continuous_extension`. The bound on v and the distance formula hold at objects by §1.2(a) there.
- (d) At objects, an object E of arity μ lies above s(tA + B) + D exactly when st ∈ hom(A, E), s ∈ hom(B, E) and D ≤ E, by (P3) and §1.1(c) there; the same holds for (st)A + (sB + D). Each of the two lies above itself, so each lies below the other, and (a) applies.

*Needs:* DimensionModulesAndDefinableSubspaces §§1.1 and 1.2; Mathlib `UniformSpace.Completion`, `UniformSpace.Completion.denseRange_coe`, `UniformSpace.Completion.dist_eq`, `UniformSpace.Completion.map₂`, `UniformSpace.Completion.map₂_coe_coe`, `UniformSpace.Completion.continuous_map₂`, `UniformSpace.Completion.extension`, `UniformSpace.Completion.extension_coe`, `UniformSpace.Completion.continuous_extension`, `UniformSpace.Completion.induction_on₂`, `UniformSpace.Completion.induction_on₃`, `isClosed_eq`.

**Checks.**

- *Equal images without inclusion.* In the field calculus of K with val = 0 (DimensionModulesAndDefinableSubspaces §1.2, Checks), d vanishes, so every Ĉ(ι) is a single point. K and 0 of arity one have the same image, although 1 ∉ hom(K, 0).
- *Distances are kept.* In the lattice calculus, the images of π^a·O and π^b·O are at distance abs(a − b).

(LSABC26, RM/Completion.lean: coe_eq_of_forall_ge_iff, coe_mapSup, completion_dist and mapSup_assoc; the local notation for the extended operations.)

### 10.2 The completion is a strict calculus

The completion Ĉ of C has the points of Ĉ(ι) as its objects of arity ι, hom(X, Y) = {t : tX + Y = Y} for X of arity ι and Y of arity κ, the extended operations and the value v. Prove:

- (a) Ĉ is a strict submodule calculus over R. Its order is X ≤ X′ exactly when 1X + X′ = X′, and its distance (DimensionModulesAndDefinableSubspaces §1.2) is the metric of Ĉ(ι). So Ĉ is complete in every arity.
- (b) In every arity the Â are dense. A ↦ Â commutes with both operations and keeps values (10.1(b)), t ∈ hom(A, B) implies t ∈ hom(Â, B̂), and A ≤ A′ implies Â ≤ Â′.

A strict calculus over R, complete in every arity, with maps from the objects of C of dense range in every arity that commute with both operations and keep values, is called a *completion* of C; (a) and (b) say that Ĉ with A ↦ Â is one. Lean: `CalculusData.IsCompletion` for a completion, and `CalculusData.IsSubmoduleCalculus.exists_isCompletion` for the existence of one.

Route:

- *hom is a submodule.* 0X + Y = Y holds at objects by 10.1(a), as 0 ∈ hom(A, B). For matrices s, t and scalars a, b, the identity (as + bt)X + (sX + (tX + Y)) = sX + (tX + Y) holds at objects: s and t lie in hom(A, sA + (tA + B)) by DimensionModulesAndDefinableSubspaces §1.1(a), (c), hence so does as + bt, and 10.1(a) applies. If sX + Y = Y and tX + Y = Y, it reads (as + bt)X + Y = Y.
- *(P0)–(P6).* (P0): the Â. (P1): 1X + X = X at objects by 10.1(a). (P2): if sY + Z = Z and tX + Y = Y, then (st)X + Z = (st)X + (sY + Z) = s(tX + Y) + Z = Z by 10.1(d). (P3): tX + (tX + Y) = tX + Y and 1Y + (tX + Y) = tX + Y hold at objects, so s ∈ hom(tX + Y, Z) gives st ∈ hom(X, Z) and s ∈ hom(Y, Z) by (P2); conversely s(tX + Y) + Z = (st)X + (sY + Z) = Z. (P4): 1(X ∩ t⁻¹Y) + X = X and t(X ∩ t⁻¹Y) + Y = Y hold at objects, which with (P2) gives one direction. For the other, sZ + ((sZ + X) ∩ t⁻¹((ts)Z + Y)) = (sZ + X) ∩ t⁻¹((ts)Z + Y) holds at objects by (P4) of C, and with sZ + X = X and (ts)Z + Y = Y it says s ∈ hom(Z, X ∩ t⁻¹Y). (P6) holds at objects. (P5) and strictness: if 1X + X′ = X′, then d(X, X′) = v(X′) − v(X) by 10.1(c); this is nonnegative, and if v(X′) ≤ v(X) it is 0 and X = X′.
- *Distance and completeness.* 10.1(c) and Mathlib `UniformSpace.Completion.completeSpace`. (b) is 10.1(a), (b) and `UniformSpace.Completion.denseRange_coe`.

*Needs:* §10.1; DimensionModulesAndDefinableSubspaces §§1.1, 1.2 and 2.1; Mathlib `UniformSpace.Completion.completeSpace`, `UniformSpace.Completion.denseRange_coe`, `UniformSpace.Completion.induction_on`.

**Checks.**

- *The converse of (b) needs strictness.* In the field calculus of K with val = 0, 1 ∈ hom(K̂, 0̂) in arity one, as both are the one object of Ĉ(1), while 1 ∉ hom(K, 0).
- *The dyadic calculus.* Its subspaces of arity one have dyadic values. The increasing sequence A_n of DimensionModulesAndDefinableSubspaces §4.1, Checks, with values ⌊4^n/3⌋/4^n, is Cauchy, since d(A_n, A_k) = val A_k − val A_n for n ≤ k. Its limit in the completion is a subspace of value 1/3, which the dyadic calculus does not have.

(LSABC26, RM/Completion.lean: completionHom, mem_completionHom, mul_mem_completionHom, mem_completionHom_mapSup, mem_completionHom_infComap, Premodule.completion, completionEquiv, the CompleteSpace instance, toSub, denseRange_toSub, mem_toSub_hom, toSub_mapSup, toSub_infComap and val_toSub.)

### 10.3 Strict and complete calculi

Prove:

- (a) If C is strict, A ↦ Â is injective on every Obj(ι), t ∈ hom(A, B) holds exactly when t ∈ hom(Â, B̂), and A ↦ Â is an exact map C → Ĉ (DimensionModulesAndDefinableSubspaces §7.3).
- (b) If C is strict and complete in every arity, A ↦ Â is bijective in every arity and its inverse is an exact map Ĉ → C. So C and Ĉ are isomorphic.

Route:

- (a) d is a metric on the subspaces of a strict calculus (DimensionModulesAndDefinableSubspaces §4.1(c)), so 10.1(a) gives injectivity. If tÂ + B̂ = B̂, then (tA + B)^ = B̂ by 10.1(b), so tA + B = B and t ∈ hom(A, B) by §3.3(a) there. A ↦ Â keeps values and commutes with relative preimages (10.1(b)), which is the definition of an exact map.
- (b) The canonical map of a complete metric space to its completion is bijective (Mathlib `UniformSpace.Completion.UniformCompletion.completeEquivSelf`). The inverse keeps values and relative preimages because A ↦ Â does.

*Needs:* §§10.1 and 10.2; DimensionModulesAndDefinableSubspaces §§3.3, 4.1 and 7.3; Mathlib `UniformSpace.Completion.UniformCompletion.completeEquivSelf`.

**Checks.**

- *Finite calculi.* A strict calculus with finitely many objects in each arity, such as the field calculi of a finite field or the ℤ/4 calculus, is complete, a finite metric space being complete. So it is its own completion.
- *Without least or greatest subspaces.* The lattice calculus is strict and complete, its distances being integers (DimensionModulesAndDefinableSubspaces §1.2, Checks). It is its own completion, which has neither a least nor a greatest subspace.

(LSABC26, RM/Completion.lean, mem_toSub_hom for one direction of (a). The rest is this roadmap's.)

### 10.4 Least and greatest objects

Suppose C has an object ⊥₁ of arity one below every object of arity one, and an object ⊤₁ of arity one above every object of arity one. Prove:

- (a) Every κ × 1 matrix lies in hom(⊥₁, B) for every object B of arity κ, and every 1 × ι matrix lies in hom(A, ⊤₁) for every object A of arity ι.
- (b) For every arity ι, an object ⊥_ι with the inclusions i_j ∈ hom(⊥₁, ⊥_ι) and the projections p_j ∈ hom(⊥_ι, ⊥₁), for the one-element blocks j of ι (a product of copies of ⊥₁, which exists by DimensionModulesAndDefinableSubspaces §1.3), lies below every object of arity ι. Dually, a product ⊤_ι of copies of ⊤₁ lies above every object of arity ι.
- (c) ⊥̂_ι and ⊤̂_ι are the least and the greatest subspace of arity ι of Ĉ, with the values val ⊥_ι and val ⊤_ι.
- (d) If val ⊥_ι = 0 in every arity and val ⊤₁ = 1, then Ĉ is a dimension module (DimensionModulesAndDefinableSubspaces §6.1).

Route:

- (a) For a column γ, ⊥₁ lies below the object ⊥₁ ∩ γ⁻¹B of arity one, so γ ∈ hom(⊥₁, B) by DimensionModulesAndDefinableSubspaces §1.1(c). For a row ρ, ρA + ⊤₁ ≤ ⊤₁, so ρ ∈ hom(A, ⊤₁) by the same section.
- (b) The identity matrix of ι is the sum of the i_j p_j. For A of arity ι, i_j ∈ hom(⊥₁, A) by (a), so i_j p_j ∈ hom(⊥_ι, A) by (P2), and 1 ∈ hom(⊥_ι, A), hom being a submodule. Dually p_j ∈ hom(A, ⊤₁) by (a) and i_j ∈ hom(⊤₁, ⊤_ι). In the empty arity the identity is the zero matrix, and every object is both.
- (c) The set of the X with 1⊥̂_ι + X = X is closed (10.1(c)) and contains every Â (10.1(a)), so it is everything (10.2(b)); likewise for ⊤̂_ι. Ĉ is strict (10.2), so these are the least and greatest subspaces. The values come from 10.1(b).
- (d) Ĉ is strict and complete in every arity (10.2), which gives (R2). (R1) and (R3) come from (c), and (R4) from val ⊤₁ = 1 and DimensionModulesAndDefinableSubspaces §6.1(a).

*Needs:* §§10.1 and 10.2; DimensionModulesAndDefinableSubspaces §§1.1, 1.3 and 6.1.

**Checks.**

- *The dyadic calculus.* It has ⊥ and ⊤ with val ⊥_ι = 0 and val ⊤₁ = 1, so its completion is a dimension module. By 10.2, Checks, that dimension module has a subspace of dimension 1/3 in arity one.
- *(R3) in every arity is needed.* The normalised field calculus of K with val + c_ι, where c_ι = 0 for #ι ≤ 1 and 1 otherwise, is strict and complete, so it is its own completion (10.3). It has val ⊥₁ = 0 and val ⊤₁ = 1, but val ⊥ = 1 in arity two, and it is not a dimension module (DimensionModulesAndDefinableSubspaces §6.1, Checks).
- *Values may collapse.* The field calculus of K with val = 0 has the least object 0 and the greatest object K in arity one. Its completion has one subspace in each arity, which is both ⊥̂ and ⊤̂, of value 0.

(LSABC26, RM/Completion.lean, the module docstring; the source completes calculi with least and greatest objects in New/Foundations/Sections/Subbundle.lean. The statement, and the sufficiency of arity one, are this roadmap's.)

### 10.5 The universal property

Let σ : O → S be a ring map, C a calculus over an O-algebra R, and N a strict calculus over S, complete in every arity. Let f assign to every object A of arity ι of C a subspace fA of arity ι of N, such that f(A ∩ t⁻¹B) = fA ∩ σ(t)⁻¹fB for all objects A, B and matrices t over O, and val fA − val fA′ = val A − val A′ for objects of one arity. Prove:

- (a) Exactly one reduction r of Ĉ to N along σ has r(Â) = fA for every object A. It commutes with every relative preimage along a matrix over O.
- (b) Conversely, for every reduction r of Ĉ to N along σ that commutes with relative preimages along matrices over O, A ↦ r(Â) is such a map f. So r ↦ (A ↦ r(Â)) is a bijection between these reductions and these maps.
- (c) (a) holds for every completion of C in the sense of 10.2, with its maps in place of A ↦ Â. In this form C need satisfy none of the axioms (P0)–(P6): its objects, hom sets, operations and value suffice.

Lean: `CalculusData.IsCompletion.existsUnique_isReduction`, for (a) in the form (c).

Route:

- (a) f(A ∩ 1⁻¹A′) = fA ⊓ fA′ (DimensionModulesAndDefinableSubspaces §3.1(a)). By §4.1(c) there, d(fA, fA′) = val fA + val fA′ − 2·val(fA ⊓ fA′), which is val A + val A′ − 2·val(A ∩ 1⁻¹A′). By (P6) for t = 1 and §1.2(a) there, this is d(A, A′). So fA depends only on Â (10.1(a)). Put D_ι = {Â} and g(Â) = fA in the strict calculus Ĉ (10.2): D_ι is dense and stable under relative preimages (10.1(b)), and g satisfies (i) and (ii) of 9.1. Then 9.2 gives r.
- (b) 10.1(b) and the definition of a reduction (§7.2 there).
- (c) The route of (a) uses only that Ĉ is strict and complete in every arity and that A ↦ Â has dense range, commutes with both operations and keeps values: the distance d(Â, Â′) = 2·v(Â + Â′) − v(Â) − v(Â′) is then d(A, A′). No axiom of C enters: val A + val A′ − 2·val(A ∩ 1⁻¹A′), which is d(fA, fA′), equals v(Â) + v(Â′) − 2·v(Â ⊓ Â′), which is d(Â, Â′) by (P6) of Ĉ, so Â = Â′ forces fA = fA′.

*Needs:* §§9.1, 9.2, 10.1 and 10.2; DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 4.1 and 7.2.

**Checks.**

- *Strict input.* For C strict, O = R = S, σ the identity, N = Ĉ and fA = Â, r is the identity of Ĉ.
- *Completeness of N is needed.* Let C = N be the dyadic calculus, σ the identity and f the identity. It satisfies the hypotheses, but no reduction r of Ĉ to N along the identity has r(Â) = A. Such an r would send the subspace of value 1/3 of 10.2, Checks, to a subspace of N of value val r(0̂) + 1/3 = 1/3, and the dyadic calculus has none.

(The statement is this roadmap's. LSABC26, RM/Completion.lean, ValuedModule.exists_extension_of_denseRange, is the extension it rests on.) ContinuousRankLatticesAndFiltrations §11.6 states the analogous property for measured systems; 10.6 compares the two.

### 10.6 Comparison with the completion of measured systems

Let C be a strict calculus over R whose arity one has a least and a greatest subspace. By 10.4, so has Ĉ. Let (D_C, rel) and (D_Ĉ, rel) be the measured systems of C and Ĉ on their modules of points (DimensionModulesAndDefinableSubspaces §5.2). Prove:

- (a) points(A) ↦ points(Â) is a morphism of submodule systems D_C → D_Ĉ (ContinuousRankLatticesAndFiltrations §9.3) that keeps rel, with dense image in every arity for δ = rel + rel, into a strict complete measured system.
- (b) Let φ : D_C → N be the completion of ContinuousRankLatticesAndFiltrations §11.6, and χ : N → D_Ĉ the morphism that its universal property gives for the morphism of (a), with constant 1. Then χ is bijective in every arity, keeps rel, and its inverse is a morphism. So the measured system of Ĉ is the completion of the measured system of C.

Route:

- (a) A ↦ Â commutes with ⊓ and ⊔ (the operations with t = 1) and fixes ⊥ and ⊤ (10.4(c)). So it commutes with images tA + ⊥ and preimages ⊤ ∩ t⁻¹B (DimensionModulesAndDefinableSubspaces §3.4(b)), all read through points (§5.1 there). rel(Â, B̂) = v(Â) − v(Â ⊓ B̂) = rel(A, B) by 10.1(b). δ is d (§5.2(a) there), so the image is dense by 10.2(b). The target is strict and complete by §5.2(a), (b) there, Ĉ being complete (10.2).
- (b) χ keeps rel between strict systems, so it is injective and an isometry for δ. N is complete for δ (ContinuousRankLatticesAndFiltrations §10.1), so the image of each Sub_N(ι) is complete, hence closed (Mathlib `IsUniformInducing.isComplete_range`, `IsComplete.isClosed`). It contains the dense image of (a), so χ is onto. The inverse of a bijective morphism keeps ∩, +, images and preimages, as χ does.

*Needs:* §§10.1, 10.2 and 10.4; DimensionModulesAndDefinableSubspaces §§3.4, 5.1 and 5.2; ContinuousRankLatticesAndFiltrations §9.3; ContinuousRankLatticesAndFiltrations §10.1; ContinuousRankLatticesAndFiltrations §11.6; Mathlib `IsUniformInducing.isComplete_range`, `IsComplete.isClosed`.

**Checks.**

- *Complete input.* For a dimension module C, both completions are C itself: 10.3(b) here, and the Check of ContinuousRankLatticesAndFiltrations §11.6 for a complete strict input.
- *The dyadic calculus.* Its measured system is strict, of mass 1 and not complete (DimensionModulesAndDefinableSubspaces §5.2, Checks). Both completions are the finite-mass system of mass 1 of the dimension module of 10.4, Checks.

(The comparison is this roadmap's.)

### Examples

The field calculus with val = 0, whose completion is a point in every arity; the dyadic calculus, whose completion is a dimension module with a subspace of dimension 1/3; finite strict calculi and the lattice calculus, which are their own completions; the normalised field calculus with values shifted in arity two, which completes to itself and is not a dimension module.

### Dependencies

10.1 uses DimensionModulesAndDefinableSubspaces §§1.1 and 1.2. 10.2 uses 10.1 and DimensionModulesAndDefinableSubspaces §§1.1, 1.2 and 2.1. 10.3 uses 10.1, 10.2 and DimensionModulesAndDefinableSubspaces §§3.3, 4.1 and 7.3. 10.4 uses 10.1, 10.2 and DimensionModulesAndDefinableSubspaces §§1.1, 1.3 and 6.1. 10.5 uses 9.1, 9.2, 10.1, 10.2 and DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 4.1 and 7.2. 10.6 uses 10.1, 10.2, 10.4, DimensionModulesAndDefinableSubspaces §§3.4, 5.1 and 5.2, and ContinuousRankLatticesAndFiltrations §9.3, ContinuousRankLatticesAndFiltrations §10.1 and ContinuousRankLatticesAndFiltrations §11.6. The Checks of 10.2 and 10.4–10.6 also use 10.3 and DimensionModulesAndDefinableSubspaces §§4.1, 5.2 and 6.1; those of 10.3 use DimensionModulesAndDefinableSubspaces §1.2.

## Layer 11: Reductions from values on generators

Throughout, R is the localisation of O at a submonoid (Mathlib `IsLocalization`), σ : O → S a ring map, M a strict calculus over R whose arity one has a least and a greatest subspace, and N a strict calculus over S whose arity one has a least subspace, complete in every arity. In both, val₀ = val − val ⊥_ι (DimensionModulesAndDefinableSubspaces §4.6). T is a set, U_a and V_a (a ∈ T) are subspaces of arity one of M and of N, and 𝒰 is a set of subspaces of arity one of M. Values of formulas are taken along O → R at U and along σ at V (DimensionModulesAndDefinableSubspaces §8.2).

### 11.1 Reductions from generators

Assume:

- (i) in every arity, the subspaces of M definable from 𝒰 (DimensionModulesAndDefinableSubspaces §8.3) are dense;
- (ii) every member of 𝒰, and ⊥ and ⊤ of arity one, are among the U_a;
- (iii) val₀ σ(v)(∏_i V_(a_i)) = val₀ v(∏_i U_(a_i)) for all arities ι and κ, every κ × ι matrix v over O and every a : ι → T.

Prove that exactly one reduction r of M to N along σ has r(w(U)) = w(V) for every labelled formula w over O with labels in T. It satisfies r(U_a) = V_a for every a ∈ T, and r(A ∩ t⁻¹B) = rA ∩ σ(t)⁻¹rB for all subspaces A, B of M and every matrix t over O.

Lean: `CalculusData.IsStrict.existsUnique_isReduction_of_generators`, with the images in (iii) taken against the least subspaces and the products written as boxes.

Route: put φ(w) = w(U) and ψ(w) = w(V), and check the hypotheses of 9.3.

- (b) and (c) of 9.3 are DimensionModulesAndDefinableSubspaces §8.2(a).
- (d): for w = (k, p) with labels λ, §8.2(b) there gives val₀ w(U) = val₀ [k; p]X_U − val₀ kX_U, where X_U is the box of the U_λ(j) over the variables j, and likewise in N. (iii) for [k; p] and for k, with the labelling λ, gives val₀ ψ(w) = val₀ φ(w). So the differences of values agree.
- (a): every subspace definable from 𝒰 is a value w(U), by clearing denominators (§8.5 there) and (ii). So (i) gives density.

9.3 gives r. The box formula of one variable labelled a has the value U_a (§§3.2 and 8.2(a) there), so r(U_a) = V_a.

*Needs:* §9.3; DimensionModulesAndDefinableSubspaces §§3.2, 4.6, 8.2, 8.3 and 8.5; Mathlib `IsLocalization`.

**Checks.**

- *Fraction fields.* For O a domain, R its field of fractions (Mathlib `IsFractionRing`), and M and N dimension modules, val₀ is the dimension, and (iii) says that, for every matrix v over O and every labelling a, the images v(∏_i U_(a_i)) and σ(v)(∏_i V_(a_i)) have equal dimensions.
- *Doubling.* Take O = R = S = 𝔽₂, σ the identity, M the normalised field calculus of 𝔽₂, N the normalised field calculus of 𝔽₂², T = {z, u}, U_z = 0, U_u = 𝔽₂, V_z = 0, V_u = 𝔽₂² and 𝒰 = ∅. Every subspace of M is definable from ∅ (DimensionModulesAndDefinableSubspaces §8.3, Checks), so (i) holds, and (ii) holds. Reading (𝔽₂²)^κ as (𝔽₂^κ)², σ(v)(∏_i V_(a_i)) is A × A for A = v(∏_i U_(a_i)), whose halved dimension is dim A; so (iii) holds. The reduction is r(A) = A × A, the exact map of §7.3, Checks, there.
- *(iii) is needed.* In the same setting with V_u a line ℓ of 𝔽₂², (iii) fails at v = (1) and a = (u), where the two sides are 1/2 and 1. No reduction sends 0 to 0 and 𝔽₂ to ℓ, as val ℓ − val 0 = 1/2 differs from val 𝔽₂ − val 0 = 1.

(LSABC26, RM/GeneratedHom.lean, RankModule.exists_reduction, for O a domain, R its field of fractions and dimension modules M and N. The clause on relative preimages, which its proof obtains, the uniqueness, and the generality over a localisation with val₀ are this roadmap's.)

### 11.2 Equivariance

In the setting of 11.1, let f : T → T, and let b : M → M and c : N → N be exact maps (DimensionModulesAndDefinableSubspaces §7.3) with b(U_a) = U_(f(a)) and c(V_a) = V_(f(a)) for every a. Prove that r(bA) = c(rA) for every subspace A of M.

Route: for a formula w, let w_f be w relabelled by f. Exact maps carry values of formulas to values at the image family (DimensionModulesAndDefinableSubspaces §8.4(a)), and relabelling changes the family (§8.2(a) there). So b(w(U)) = w(b∘U) = w(U∘f) = w_f(U), and likewise c(w(V)) = w_f(V). Hence r(b(w(U))) = w_f(V) = c(r(w(U))). The maps A ↦ r(bA) and A ↦ c(rA) are continuous (§§7.2(a) and 7.3(b) there) and agree on the dense set of the w(U) (11.1), so they are equal (Mathlib `Continuous.ext_on`).

*Needs:* §11.1; DimensionModulesAndDefinableSubspaces §§7.2, 7.3, 8.2 and 8.4; Mathlib `Continuous.ext_on`.

**Checks.**

- In the doubling example of 11.1, take f, b the identities and c the exact map induced by the coordinate swap of 𝔽₂², which fixes V_z = 0 and V_u = 𝔽₂². Then r = c∘r, as the swap fixes every A × A.

(LSABC26, RM/GeneratedHom.lean, the equivariance clause of RankModule.exists_reduction.)

### Examples

Fraction fields of domains; doubling A ↦ A × A from the subspaces of 𝔽₂^ι, determined by its values on 0 and 𝔽₂; a line in place of 𝔽₂², for which no reduction exists.

### Dependencies

11.1 uses 9.3 and DimensionModulesAndDefinableSubspaces §§3.2, 4.6, 8.2, 8.3 and 8.5. 11.2 uses 11.1 and DimensionModulesAndDefinableSubspaces §§7.2, 7.3, 8.2 and 8.4. The Checks of 11.1 also use DimensionModulesAndDefinableSubspaces §§7.3 and 8.3.

## Layer 12: Subquotients and change of scalars

Throughout, N is a strict calculus over R.

### 12.1 Subquotients, their length and annihilator

A *subquotient* 𝒲 of N assigns to every arity ι a nonempty set 𝒲(ι) of subspaces of arity ι of N, its members, such that tA + B ∈ 𝒲(κ) and A ∩ t⁻¹B ∈ 𝒲(ι) for all A ∈ 𝒲(ι), B ∈ 𝒲(κ) and κ × ι matrices t over R, and such that 𝒲(1) has a least member ⊥₁ and a greatest member ⊤₁ for inclusion. Its *length* is m = val ⊤₁ − val ⊥₁, and its *annihilator* is the set 𝔞 of the c ∈ R for which the 1 × 1 matrix (c) lies in hom(⊤₁, ⊥₁). Prove:

- (a) The members, with the hom, the operations and the value of N, form a strict calculus over R.
- (b) Every 𝒲(ι) has a least member ⊥_ι and a greatest member ⊤_ι, and val ⊤_ι − val ⊥_ι = m·#ι, with m ≥ 0.
- (c) 𝔞 is an ideal of R. Moreover m = 0 exactly when 𝔞 = R, exactly when every 𝒲(ι) has one member.

Lean: `CalculusData.IsSubquotient`.

Route:

- (a) (P0) is nonemptiness. (P1)–(P6) and strictness are statements about members, inherited from N, and the operations stay among the members.
- (b) DimensionModulesAndDefinableSubspaces §§3.4(a) and 4.6(a), applied to the strict calculus of (a), whose order is that of N.
- (c) 𝔞 is the preimage of the submodule hom(⊤₁, ⊥₁) under the R-linear map c ↦ (c). If m = 0, then ⊥₁ = ⊤₁ by strictness, so 1 ∈ 𝔞, and every arity has one member by §4.6(a) there. If 1 ∈ 𝔞, then ⊤₁ ≤ ⊥₁, and m ≤ 0 by (P5).

*Needs:* DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.4 and 4.6; Mathlib `Ideal`.

**Checks.**

- *A length that is not an integer.* In the ℤ/4 calculus, the subgroups that contain 2·(ℤ/4)^ι form a subquotient with ⊥_ι = 2·(ℤ/4)^ι, ⊤_ι = (ℤ/4)^ι, m = 1/2 and 𝔞 = 2ℤ. In arities of 0, 1 and 2 elements there are 1, 2 and 5 members, among 1, 3 and 15 subgroups.
- *All subgroups.* In the ℤ/4 calculus, all subgroups form a subquotient with m = 1 and 𝔞 = 4ℤ.
- *Lattices between two powers.* In the lattice calculus of O, the lattices A with (π^n·O)^ι ⊆ A ⊆ O^ι form a subquotient of length n, with annihilator π^n·O: a matrix over O maps O^ι into O^κ and (π^n·O)^ι into (π^n·O)^κ.
- *Length zero.* In the field calculus of K^n, the family {(K^n)^ι} has m = 0 and 𝔞 = K.

(LSABC26, RM/Subquotient.lean, Subquotient and annihilator, which ask for least and greatest members and the formula val ⊤_ι − val ⊥_ι = n·#ι in every arity, n a natural number. That arity one suffices, the real length and (c) are this roadmap's.)

### 12.2 Matrices with entries in the annihilator

Prove that a κ × ι matrix t with all entries in 𝔞 lies in hom(A, B) for all members A of arity ι and B of arity κ. Hence, if t − t′ has all entries in 𝔞, then for members A and B: t ∈ hom(A, B) exactly when t′ ∈ hom(A, B), tA + B = t′A + B, and A ∩ t⁻¹B = A ∩ t′⁻¹B.

Route: for a 1 × ι row ρ, ρA + ⊥₁ is a member of arity one, so it lies below ⊤₁ and ρ ∈ hom(A, ⊤₁) (DimensionModulesAndDefinableSubspaces §1.1(c)). For a κ × 1 column γ, ⊥₁ ∩ γ⁻¹B is a member of arity one, so ⊥₁ lies below it and γ ∈ hom(⊥₁, B) by the same section. Now t is the sum over (k, i) of e_k·(t_ki)·e_iᵀ (Mathlib `Matrix.matrix_eq_sum_single`), with e_k a unit column and e_iᵀ a unit row. Each term composes e_iᵀ ∈ hom(A, ⊤₁), (t_ki) ∈ hom(⊤₁, ⊥₁) and e_k ∈ hom(⊥₁, B), so it lies in hom(A, B) by (P2), and hom(A, B) is a submodule. For the rest, t − t′ ∈ hom(A, B), and §3.3(c) there gives the two equalities.

*Needs:* §12.1; DimensionModulesAndDefinableSubspaces §§1.1 and 3.3; Mathlib `Matrix.matrix_eq_sum_single`.

**Checks.**

- In the subquotient of 2·(ℤ/4)^ι ⊆ A of 12.1, Checks, every matrix with even entries maps every member into every member, as it maps (ℤ/4)^ι into 2·(ℤ/4)^κ. The matrix (1) does not map ℤ/4 into 2·(ℤ/4), so 1 ∉ 𝔞.
- *Members only.* (2) ∉ hom(ℤ/4, 0) in the ℤ/4 calculus; 0 is not a member of that subquotient.

(LSABC26, RM/Subquotient.lean: mem_hom_of_map_eq_zero and mem_hom_congr.)

### 12.3 Change of scalars

Let m > 0, S a commutative ring and ℓ : S → R/𝔞 a ring map. A lift of a matrix t over S is a matrix t′ over R whose entries reduce modulo 𝔞 to those of ℓ(t). The calculus 𝒲_ℓ over S has the members of 𝒲(ι) as its objects of arity ι; t ∈ hom(A, B) when a lift t′ of t lies in hom(A, B) in N; tA + B = t′A + B and A ∩ t⁻¹B = A ∩ t′⁻¹B for a lift t′; and val_ℓ A = (val A − val ⊥_ι)/m. Prove:

- (a) By 12.2 none of these depends on the lift, and 𝒲_ℓ is a strict calculus over S.
- (b) Its order is the inclusion of N, val_ℓ ⊥_ι = 0 and val_ℓ ⊤_ι = #ι. Relative values and distances of members in N are m times those in 𝒲_ℓ.

Lean: `CalculusData.subquotientCalculus`, the calculus 𝒲_ℓ for one lift of the entries, a map S → R whose reduction modulo 𝔞 is ℓ, with the least members ⊥_ι and the length m as arguments; `CalculusData.IsSubquotient.isStrict_subquotientCalculus` for (a), with the least members of 12.1(b), the greatest member of arity one and the annihilator given with the properties that identify them.

Route: lifts exist. If s′, t′ and c′ lift s, t and c ∈ S, then s′ + t′, c′t′ and s′t′ lift s + t, ct and st, as ℓ and reduction modulo 𝔞 are ring maps; and 1 lifts 1. So hom(A, B) of 𝒲_ℓ is an S-submodule, and (P1)–(P4) follow from those of N and 12.2. (P0) holds with ⊥_ι. (P6) is that of N less val ⊥_ι + val ⊥_κ, divided by m, and (P5) and strictness come from those of N, as m > 0. Joins and meets are those of N (t = 1). rel and d are differences of values (DimensionModulesAndDefinableSubspaces §4.1(b)–(c)), which scale by 1/m; the values of ⊥_ι and ⊤_ι come from 12.1(b).

*Needs:* §§12.1 and 12.2; DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.1 and 4.1; Mathlib `Ideal.Quotient.mk`, `Ideal.Quotient.eq_zero_iff_mem`.

**Checks.**

- *ℤ/4 to 𝔽₂.* For the subquotient 2·(ℤ/4)^ι ⊆ A, with S = 𝔽₂ and ℓ the identity of 𝔽₂ = ℤ/2ℤ, A ↦ A/2·(ℤ/4)^ι is a bijection onto the subspaces of 𝔽₂^ι. It matches hom and both operations, and val_ℓ A = (length(A)/2 − #ι/2)/(1/2) = dim_(𝔽₂)(A/2·(ℤ/4)^ι). So 𝒲_ℓ is the field calculus of 𝔽₂.
- *Lattices to a quotient ring.* For n ≥ 1 and the lattices between (π^n·O)^ι and O^ι, with S = O/π^n·O and ℓ the identity, A ↦ A/(π^n·O)^ι identifies 𝒲_ℓ with the submodules of (O/π^n·O)^ι, valued by length/n.
- *No change of ring.* For S = R and ℓ the quotient map, 𝒲_ℓ is the calculus of 12.1(a) with its value normalised.

(LSABC26, RM/Subquotient.lean: valuedModule, val_coe, val_sub, mem_hom_iff, coe_le_coe, coe_infComap, coe_mapSup, relVal_coe, dist_coe and isUniformInducing_coe. The source takes one chosen lift; the statement for every lift is mem_hom_congr there.)

### 12.4 Complete subquotients are dimension modules

In the setting of 12.3, suppose that every 𝒲(ι) is complete for d; for instance, every 𝒲(ι) is closed and N is complete in every arity. Prove that 𝒲_ℓ is a dimension module over S (DimensionModulesAndDefinableSubspaces §6.1), with ⊥ = ⊥_ι, ⊤ = ⊤_ι and dimension val_ℓ.

Lean: `CalculusData.IsSubquotient.isDimensionModule_subquotientCalculus`, with the least members of 12.1(b), the greatest member of arity one and the annihilator given with the properties that identify them.

Route: (R1) is 12.1(b), with the order of N (12.3(b)). (R3) and (R4) are 12.3(b). (R2): distances in 𝒲_ℓ are those of N divided by m, so a Cauchy sequence of members converges among the members (Mathlib `IsClosed.isComplete` for the closed case).

*Needs:* §§12.1 and 12.3; DimensionModulesAndDefinableSubspaces §§1.2 and 6.1; Mathlib `IsClosed.isComplete`.

**Checks.**

- *Completeness is needed.* In the dyadic calculus, the family of all subspaces is a subquotient of length 1 with 𝔞 = 0. For ℓ the identity, 𝒲_ℓ is the dyadic calculus, which fails (R2) and is not a dimension module.
- *Finite-mass systems: sub-quotients.* Let (D, rel) be a finite-mass system and N its strict calculus (DimensionModulesAndDefinableSubspaces §5.3), complete by §5.3(c) there. For B ⊊ A in Sub(1), the S ∈ D(ι) with B^ι ⊆ S ⊆ A^ι form a subquotient of N, closed in every arity, of length rel(A, B), with annihilator {c ∈ R : cA ⊆ B}. For ℓ the quotient map R → R/𝔞, S ↦ S/B^ι identifies 𝒲_ℓ with the dimension module (§6.2(b) there) of the sub-quotient A/B of ContinuousRankLatticesAndFiltrations §12.3, whose rank rel(S, B^ι) is rel(A, B) times val_ℓ.
- *Closed systems modulo a prime.* Let 𝒯 be a closed system over R (LatticeSystemsWithRealScalingAndPlaces §4.1). Its lattices form a strict calculus (DimensionModulesAndDefinableSubspaces §2.1, Checks), complete in every arity by LatticeSystemsWithRealScalingAndPlaces §3.2(b) and DimensionModulesAndDefinableSubspaces §4.1(e). The closed subspaces between scale_1(o^ι) and o^ι are lattices and form a subquotient of length 1, closed in every arity (LatticeSystemsWithRealScalingAndPlaces §9.1). For R = ℤ under the scalar condition at a prime P (LatticeSystemsWithRealScalingAndPlaces §4.2), P·o = scale_1(o), so 𝔞 = Pℤ. For ℓ the identity of 𝔽_P, 𝒲_ℓ is the dimension module of the finite-mass system of mass 1 of LatticeSystemsWithRealScalingAndPlaces §§9.1 and 9.3(a), through its embedding e.
- The subquotients of the ℤ/4 calculus and of the lattice calculus in 12.1, Checks, the latter for n ≥ 1, have finitely many members in each arity, or integer distances, so they are complete, and their 𝒲_ℓ are dimension modules.

(LSABC26, RM/Subquotient.lean, rankModule, for natural lengths n ≥ 1 and closed families in a complete N.)

### 12.5 Exact maps and monoid actions

Prove that an exact map φ : N → N (DimensionModulesAndDefinableSubspaces §7.3) that maps members to members restricts to an exact map 𝒲_ℓ → 𝒲_ℓ, and that restriction is a monoid homomorphism from the monoid of such exact maps (§7.3(c) there) to the exact maps of 𝒲_ℓ. So a monoid homomorphism from a monoid G to the exact maps of N, whose values map members to members, restricts to a monoid homomorphism from G to the exact maps of 𝒲_ℓ. No condition on φ(⊥_ι) is needed.

Route: for t over S with a lift t′, φ(A ∩ t′⁻¹B) = φA ∩ t′⁻¹φB. Differences of values in 𝒲_ℓ are those of N divided by m (12.3(b)). Composition and the identity are those of N.

*Needs:* §12.3; DimensionModulesAndDefinableSubspaces §7.3.

**Checks.**

- *A trivial restriction.* In the normalised field calculus of K², the subspaces that contain L^ι, for a line L of K², form a subquotient of length 1/2 with 𝔞 = 0; for ℓ the identity of K, 𝒲_ℓ is the field calculus of K²/L. The stabiliser of L in GL₂(K) acts on N by exact maps that keep the members, and on K²/L by scalars. So its restriction to 𝒲_ℓ is the trivial homomorphism.
- *Members must be kept.* A ↦ π·A is an exact map of the lattice calculus (DimensionModulesAndDefinableSubspaces §7.3, Checks). For n ≥ 1 it sends the least member (π^n·O)^ι, for ι nonempty, to (π^(n+1)·O)^ι, which does not contain (π^n·O)^ι and so is not among the lattices between (π^n·O)^ι and O^ι; in arity one its value −n − 1 is below val ⊥₁ = −n. So it does not restrict.

(LSABC26, RM/Subquotient.lean, action. The restriction of a single exact map is this roadmap's.)

### Examples

Subgroups of (ℤ/4)^ι above 2·(ℤ/4)^ι, a subquotient of length 1/2 that becomes the field calculus of 𝔽₂; lattices between (π^n·O)^ι and O^ι, which for n ≥ 1 become the submodules of (O/π^n·O)^ι; sub-quotients of finite-mass systems; closed subspaces of a closed system between scale_1(o^ι) and o^ι; the dyadic calculus, which is not complete.

### Dependencies

12.1 uses DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.4 and 4.6. 12.2 uses 12.1 and DimensionModulesAndDefinableSubspaces §§1.1 and 3.3. 12.3 uses 12.1, 12.2 and DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.1 and 4.1. 12.4 uses 12.1, 12.3 and DimensionModulesAndDefinableSubspaces §§1.2 and 6.1. 12.5 uses 12.3 and DimensionModulesAndDefinableSubspaces §7.3. The Checks of 12.4 also use DimensionModulesAndDefinableSubspaces §§2.1, 4.1, 5.3 and 6.2, ContinuousRankLatticesAndFiltrations §12.3, and LatticeSystemsWithRealScalingAndPlaces §3.2, LatticeSystemsWithRealScalingAndPlaces §4.1, LatticeSystemsWithRealScalingAndPlaces §4.2, LatticeSystemsWithRealScalingAndPlaces §9.1 and LatticeSystemsWithRealScalingAndPlaces §9.3; those of 12.5 use DimensionModulesAndDefinableSubspaces §7.3.

## Layer 13: Log-volume functions and their realisation

Throughout, R is a commutative ring and T a preorder.

### 13.1 Log-volume functions

A *log-volume function* over R with labels in T assigns a real number vol(v, a) to every labelled matrix (v, a), such that:

- (V1) vol(lvθ, a′) ≤ vol(v, a) whenever v is a κ × ι matrix with labelling a, l is a κ′ × κ matrix with #κ′ = #κ, θ is an ι × ι′ matrix label-increasing from a′ : ι′ → T to a, and v and lvθ are surjective;
- (V2) vol(v, a) + vol(v′, a′) ≤ vol([[v, u], [0, v′]], (a, a′)) for surjective v (κ × ι, labelling a) and v′ (κ′ × ι′, labelling a′) and every κ × ι′ matrix u;
- (V3) vol(diag(v, v′), (a, a′)) = vol(v, a) + vol(v′, a′) for all labelled matrices (v, a) and (v′, a′).

Prove:

- (a) A block upper-triangular matrix [[v, u], [0, v′]] with v and v′ surjective is surjective.
- (b) If θ is label-increasing from a′ to a, vθ and v′ are surjective with equally many rows, and v′x = 0 whenever vθx = 0, then vol(v′, a′) ≤ vol(v, a).
- (c) Surjective matrices with the same columns, the same labelling, the same kernel and equally many rows have the same vol. In particular vol(lv, a) = vol(v, a) for surjective v and invertible l.
- (d) A matrix without rows has vol 0.
- (e) vol(v, a′) ≤ vol(v, a) for surjective v and a′ ≤ a pointwise.

Lean: `LogVolumeFunction`, whose fields are vol and the laws (V1)–(V3).

Route:

- (a) Given (y, y′), solve v′x′ = y′, then vx = y − ux′.
- (b) vθ is surjective, so it has a right inverse u (Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse`). Then 1 − u·vθ takes its values in the kernel of vθ, on which v′ vanishes; hence v′ = (v′u)·v·θ. v is surjective, as vθ is. (V1) with l = v′u gives the claim.
- (c) (b) in both directions with θ = 1, which is label-increasing from a to a (RealisationOfMatrixRankFunctionals §1.1).
- (d) Let v have no rows. Then v, diag(v, v) and their products with the zero matrix map onto R^∅ = 0 and kill every vector, so (b), with the zero matrix as θ, gives vol(diag(v, v), (a, a)) ≤ vol(v, a) and the reverse inequality. By (V3) the left side is 2·vol(v, a), so vol(v, a) = 0.
- (e) (V1) with l = 1 and θ = 1, which is label-increasing from a′ to a.

*Needs:* RealisationOfMatrixRankFunctionals §1.1; Mathlib `Matrix.fromBlocks`, `Matrix.mulVec_surjective_iff_exists_right_inverse`.

**Checks.**

- *Constants per row.* vol(v, a) = C·#κ, for κ × ι matrices and any real C, satisfies (V1)–(V3), with equality throughout.
- *The row count in (V1) is needed.* Without #κ′ = #κ, take κ′ empty: (V1) would give 0 = vol(lvθ, a′) ≤ vol(v, a) = C·#κ, which fails for C = −1 and #κ = 1.
- *Columns labelled 1.* For T = {0 < 1} and a field K, vol(v, a) = the rank of the columns of v labelled 1 satisfies (V1)–(V3). For (V1), each column of vθ labelled 1 is a combination of columns of v labelled 1, θ being label-increasing; (V2) is the rank inequality for block-triangular matrices, and (V3) additivity on block-diagonal ones. The direction of labels matters: (1), read as label-increasing from (1) to (0), would give 1 ≤ 0.
- *One-sided functionals.* For a one-sided labelled functional N on T (RealisationOfMatrixRankFunctionals §6.1), vol(v, a) = N(a, v) is a log-volume function: (V1) by (col) and then (row), (V2) is (tri), and (V3) is (diag), an equality by §6.2 there. The converse fails: C·#κ with C ≠ 0 is not of this form, since N vanishes at zero matrices.
- *The zero ring.* Over the zero ring every matrix is zero and surjective, and the zero matrix is label-increasing. So (V1) makes vol depend only on #κ, and (V3) makes it additive: the log-volume functions are exactly the C·#κ.

(LSABC26: Lib/LinearAlgebra/Rank/Sylvester.lean, Matrix.RespectsLabels, .one and .mul; RM/LogVolume.lean: Matrix.mulVec_surjective_fromBlocks_zero₂₁, LogVolume, vol_le_of_ker_mul_le_ker, eq_of_ker and of_isEmpty. Part (e) is this roadmap's.)

### 13.2 The log volume of a labelled formula and maps of formulas

Let vol be a log-volume function. For a labelled formula w = (k, p) over R with labels λ in T (DimensionModulesAndDefinableSubspaces §8.1), put vol(w) = vol([k; p], λ) − vol(k, λ). For formulas w with free variables ι, variables V and labels λ, and w′ = (k′, p′) with free variables κ, variables V′ and labels λ′, let hom(w, w′) be the set of the κ × ι matrices t over R for which some V′ × V matrix θ, label-increasing from λ to λ′, has k′θx = 0 and p′θx = tpx for every x ∈ R^V with kx = 0; such a θ serves t. Prove:

- (a) hom(w, w′) is an R-submodule, 1 ∈ hom(w, w), and st ∈ hom(w, w″) for s ∈ hom(w′, w″) and t ∈ hom(w, w′). For the box formulas of labellings a : ι → T and b : κ → T, t lies in hom between them exactly when t is label-increasing from a to b.
- (b) *Monotonicity.* If 1 ∈ hom(w, w′) for formulas of one arity, then vol(w) ≤ vol(w′).
- (c) *Modularity.* vol(tw + w′) + vol(w ∩ t⁻¹w′) = vol(w) + vol(w′), for the formulas tw + w′ and w ∩ t⁻¹w′ of DimensionModulesAndDefinableSubspaces §8.1.
- (d) A formula without equations has vol(w) = vol(p, λ). In particular the box formula of b has vol(1, b).

Route:

- (a) θ = 0, θ + θ′ and cθ serve 0, t + t′ and ct; 1 serves 1; θ′θ serves st (RealisationOfMatrixRankFunctionals §1.1). For box formulas, both output matrices are identities, so a label-increasing θ serves t exactly when θ = t.
- (b) Let θ serve 1. The matrix Δ = [[k, 0], [p, p′], [0, k′]], with rows E ⊔ ι ⊔ E′ and columns V ⊔ V′, is block triangular with the surjective diagonal blocks [k; p] and k′. By 13.1(a) and (V2), vol([k; p]) + vol(k′) ≤ vol(Δ). Let D = diag(k, [k′; p′]) and Q = [[1, 0], [θ, 1]], which is invertible and label-increasing from (λ, λ′) to itself; so DQ is surjective (Mathlib `Matrix.mulVec_surjective_iff_isUnit`). If DQ(x, x′) = 0, then kx = 0, so k′θx = 0 and p′θx = px, whence k′x′ = 0 and px + p′x′ = 0, that is Δ(x, x′) = 0. Δ and D have equally many rows, so 13.1(b) and (V3) give vol(Δ) ≤ vol(D) = vol(k) + vol([k′; p′]).
- (c) The stacked matrix of tw + w′ is the equation matrix of w ∩ t⁻¹w′ (DimensionModulesAndDefinableSubspaces §8.1), so these two terms cancel in the sum. The stacked matrix of w ∩ t⁻¹w′ kills (x, x′) exactly when kx = px = 0 and k′x′ = p′x′ = 0, as diag([k; p], [k′; p′]) does, with as many rows; by 13.1(c) and (V3) its vol is vol([k; p]) + vol([k′; p′]). The equation matrix of tw + w′ is diag(k, k′), of vol vol(k) + vol(k′) by (V3). What remains is vol(w) + vol(w′).
- (d) vol(k) = 0 by 13.1(d), and [k; p] and p have the same columns, kernel and number of rows (13.1(c)).

*Needs:* §13.1; DimensionModulesAndDefinableSubspaces §8.1; RealisationOfMatrixRankFunctionals §1.1; Mathlib `Matrix.mulVec_surjective_iff_isUnit`.

**Checks.**

- *Modularity in one case.* For the columns labelled 1 over 𝔽₂ (13.1, Checks), w = w′ = box(1) and t = (1): tw + w′ has no equations and the output (1 1), of vol 1; w ∩ t⁻¹w′ has the equation (1 1) and the output (1 0), of vol 2 − 1 = 1; and 1 + 1 = 1 + 1.
- *Monotonicity and the direction of labels.* For the same function, (1) ∈ hom(box(0), box(1)) and vol(box(0)) = 0 ≤ 1 = vol(box(1)); (1) ∉ hom(box(1), box(0)).
- *Agreement with dimensions.* For the same function, with U(0) = 0 and U(1) = 𝔽₂ in the field calculus of 𝔽₂, vol(w) = dim w(U) for every formula (DimensionModulesAndDefinableSubspaces §8.2(b)), and t ∈ hom(w, w′) implies that t maps w(U) into w′(U).

(LSABC26, RM/LogVolume.lean: PPFormula.hom, mul_mem_hom, PPFormula.logVolume, logVolume_of_isEmpty, logVolume_le_logVolume_of_one_mem_hom and logVolume_mapSup_add_logVolume_infComap. The description of hom between box formulas is this roadmap's.)

### 13.3 The calculus of a log-volume function

Let T be nonempty. Prove that the labelled formulas over R with labels in T, those with free variables ι as the objects of arity ι, with hom of 13.2, the formulas tw + w′ and w ∩ t⁻¹w′ (DimensionModulesAndDefinableSubspaces §8.1) as the two operations, and vol(w) as the value, form a submodule calculus C_vol over R (§1.1 there).

Route: (P0): the box formula of a constant label. (P1), (P2) and the module structure: 13.2(a). (P3): write a matrix that serves s from tw + w′ as (θ | θ′), split along the variables of w and of w′. Restricting to x′ = 0 shows that the block θ serves st from w, and restricting to x = 0 that θ′ serves s from w′; conversely, blocks θ and θ′ that do so assemble to (θ | θ′), which serves s from tw + w′. (P4): (1 | 0) serves 1 from w ∩ t⁻¹w′ to w, and (0 | 1) serves −t from it to w′, which with (P2) gives one direction. Conversely, if θ serves s from w″ to w and θ′ serves −ts from w″ to w′, then [θ; θ′] serves s into w ∩ t⁻¹w′. (P5) is 13.2(b) and (P6) is 13.2(c).

*Needs:* §13.2; DimensionModulesAndDefinableSubspaces §§1.1 and 8.1.

**Checks.**

- *C_vol is never strict.* box(a) and box(a) ∩ 1⁻¹box(a) are distinct formulas, with one and two variables, each below the other (DimensionModulesAndDefinableSubspaces §1.1(a)) and of equal value. This is why C_vol is completed (13.4).
- *Constants per row.* For vol = C·#κ, vol(w) = C·#ι for every formula of arity ι, and the pseudometric of C_vol vanishes.
- *Labels are needed.* For T empty and R ≠ 0 there is no formula of nonempty arity (9.3, Checks), and (P0) fails.

(LSABC26, RM/LogVolume.lean: mem_mapSup_hom, mem_hom_infComap and premodule.)

### 13.4 Realisation in the completion

Let T be nonempty, Ĉ the completion of C_vol (10.2) and w ↦ ŵ its canonical map, and let U(a) be the image of box(a), a subspace of arity one. Prove:

- (a) Ĉ is a strict calculus over R, complete in every arity, and the value of ŵ is vol(w).
- (b) a ≤ a′ implies U(a) ≤ U(a′).
- (c) The image of the box formula of b : κ → T is the box ∏_j U(b_j), of value vol(1, b).
- (d) val(v(∏_i U(a_i)) + ∏_j U(b_j)) = vol((v | 1), (a, b)) for every κ × ι matrix v over R and all labellings a : ι → T and b : κ → T.
- (e) A matrix label-increasing from a to b maps ∏_i U(a_i) into ∏_j U(b_j).

Route: (a) is 10.2 with 10.1(b). For (b) and (e), 13.2(a) puts the matrix in hom between the box formulas, and 10.2(b) carries it to Ĉ. (c): the inclusions i_j and projections p_j are label-increasing between (b_j) and b, so they lie in hom between the images of the box formulas (13.2(a), 10.2(b)), and DimensionModulesAndDefinableSubspaces §3.2(b) identifies the box; its value is vol(1, b) by 13.2(d). (d): v·box(a) + box(b) is the formula without equations with output (v | 1) and labelling (a, b) (§8.1 there). Its image is v(∏_i U(a_i)) + ∏_j U(b_j) by 10.1(b) and (c), and its value is vol((v | 1), (a, b)) by 13.2(d).

*Needs:* §§10.1, 10.2, 13.2 and 13.3; DimensionModulesAndDefinableSubspaces §§3.2 and 8.1.

**Checks.**

- *Columns labelled 1.* For T = {0 < 1} over 𝔽₂ and vol the rank of the columns labelled 1, w ↦ w(U), with U(0) = 0 and U(1) = 𝔽₂, is onto the subspaces of 𝔽₂^ι: a subspace spanned by the columns of s is the value of the formula without equations and output (s | 1), the columns of s labelled 1 and those of 1 labelled 0. With 13.2, Checks, distances agree. So Ĉ is the field calculus of 𝔽₂, with U(0) = 0 and U(1) = 𝔽₂, and (d) reads: dim(v(∏_i U(a_i)) + ∏_j U(b_j)) is the rank of the columns of (v | 1) labelled 1.
- *Constants per row.* For vol = C·#κ, Ĉ has one subspace in each arity, and both sides of (d) are C·#κ.

(LSABC26, RM/LogVolume.lean: lattice, mem_toSub_box_hom, lattice_mono, toSub_box, val_box and val_mapSup_box.)

### 13.5 Symmetries

Let T be nonempty, let a monoid G act on T, with no condition relating the action to the preorder, and let d : G → ℝ satisfy vol(v, g·a) = vol(v, a) + #κ·d(g) for every g ∈ G, every surjective κ × ι matrix v and every labelling a, where (g·a)_i = g·a_i. Prove that there is exactly one monoid homomorphism c from G to the exact maps Ĉ → Ĉ (DimensionModulesAndDefinableSubspaces §7.3) such that c(g) sends ŵ to the image of w relabelled by a ↦ g·a, for every formula w. Moreover c(g)U(a) = U(g·a), and val c(g)X = val X + #ι·d(g) for every subspace X of arity ι.

Lean: `LogVolumeFunction.exists_realisation`, in existence form: a strict calculus over R, complete in every arity, with subspaces U(a) of arity one that satisfy 13.4(b), (d) and (e), on which every such monoid acts by exact maps with c(g)U(a) = U(g·a) and the formula for values. The uniqueness of c is the README's alone.

Route: let ψ_g(w) be the image of w relabelled by g. As [k; p] (rows E ⊔ ι) and k are surjective, val ψ_g(w) = vol(w) + #ι·d(g). Relabelling commutes with w ∩ t⁻¹w′ (DimensionModulesAndDefinableSubspaces §8.1), and so does w ↦ ŵ (10.1(b)). 9.3, with O = R = S, σ the identity, M = N = Ĉ (complete in every arity, 10.2) and φ(w) = ŵ (dense, 10.2), gives a reduction c(g) with c(g)ŵ = ψ_g(w) that commutes with relative preimages: an exact map. The uniqueness in 9.3 gives c(1) = id and c(gh) = c(g)∘c(h), both sides sending ŵ to the image of w relabelled by a ↦ (gh)·a = g·(h·a). The formula for values holds on the dense set of the ŵ, and both sides are continuous.

*Needs:* §§9.3, 10.1, 10.2, 13.1, 13.2, 13.3 and 13.4; DimensionModulesAndDefinableSubspaces §§7.3 and 8.1.

**Checks.**

- *Translations.* Over a field K with T = ℤ, let vol(v, a) be the largest sum of the labels of a set of columns of v that is a basis of the column space of v. (V3) and (V2) hold by joining bases of the diagonal blocks. For (V1), let B′ and B be bases of greatest label sum among the columns of lvθ and of v; both have #κ members. A basis of greatest label sum contains a basis of the span of the columns labelled at least s, for every integer s. The columns of lvθ labelled at least s lie in l times the span of the columns of v labelled at least s, so at most as many members of B′ as of B have a label at least s; summing over s gives the inequality. ℤ acts on T by translation, with d(g) = g, as every basis of the column space of a surjective v has #κ columns. So c(g)U(a) = U(a + g), and val U(a) = vol((1), (a)) = a.
- *The sign of d.* In the same example, d(g) = −g fails the hypothesis at v = (1): vol((1), (a + g)) = a + g, not a − g, for g ≠ 0.
- *Constants per row.* For vol = C·#κ, every action satisfies the hypothesis with d = 0, and every c(g) is the identity.
- *Groups.* When G is a group, each c(g) is an exact automorphism, with inverse c(g⁻¹).

(LSABC26, RM/LogVolume.lean, exists_action. The uniqueness and the formula for values are this roadmap's.)

### Examples

Constants per row; the rank of the columns labelled 1, whose calculus completes to the subspaces of 𝔽₂^ι; one-sided labelled functionals; the largest label sum of a basis, on which ℤ acts by translation; the zero ring, where every log-volume function is a constant per row.

### Dependencies

13.1 uses RealisationOfMatrixRankFunctionals §1.1. 13.2 uses 13.1, DimensionModulesAndDefinableSubspaces §8.1 and RealisationOfMatrixRankFunctionals §1.1. 13.3 uses 13.2 and DimensionModulesAndDefinableSubspaces §§1.1 and 8.1. 13.4 uses 10.1, 10.2, 13.2, 13.3 and DimensionModulesAndDefinableSubspaces §§3.2 and 8.1. 13.5 uses 9.3, 10.1, 10.2, 13.1, 13.2, 13.3, 13.4 and DimensionModulesAndDefinableSubspaces §§7.3 and 8.1. The Checks of 13.1 also use RealisationOfMatrixRankFunctionals §6.1 and RealisationOfMatrixRankFunctionals §6.2; those of 13.2 and 13.4 use DimensionModulesAndDefinableSubspaces §8.2; those of 13.3 use 9.3.

## Downstream consumers

- LogVolumesOfLabelledMatricesAndTheirModels takes its convex log volumes to be log-volume functions with further laws. It uses log-volume functions (13.1), the calculus of a log-volume function (13.3), the completion (10.2), the realisation (13.4) and the action of symmetries (13.5).

## Scope and ownership

This roadmap owns:

- maps defined on dense families of subspaces that commute with relative preimages and keep differences of values, their isometry and their unique extension to reductions, also for families indexed by labelled formulas;
- the completion of a submodule calculus: the extended operations, its structure as a strict calculus complete in every arity, the strict and complete cases, least and greatest objects from arity one, the universal property for maps commuting with relative preimages, and its identification with the completion of measured systems;
- reductions from values on generators over a localisation, with their equivariance;
- subquotients of a strict calculus of any real length, their annihilator, change of scalars along a map to the quotient by the annihilator, their completeness as dimension modules, and the restriction of exact maps and monoid actions;
- log-volume functions of labelled matrices, the log volume and hom of labelled formulas, the calculus of a log-volume function, its realisation in the completion, and the action of its symmetries.

Stated elsewhere and used here, not restated:

- DimensionModulesAndDefinableSubspaces: submodule calculi, their pseudometric, contraction and completeness (§§1.1–1.3); strict calculi (§2.1); subspaces, their lattice, products, rules and least and greatest subspaces (§§3.1–3.4); relative values, the metric and the mass and dimension formulas (§§4.1 and 4.6); the measured system of a strict calculus with ⊥ and ⊤ and back (§§5.1–5.3); dimension modules (§§6.1–6.2); lax maps, reductions and exact maps (§§7.1–7.3); labelled formulas, their values, definable subspaces, transport by exact maps and clearing denominators (§§8.1–8.5). This roadmap continues it in the direction its scope names; its numbering continues that roadmap's.
- ContinuousRankLatticesAndFiltrations: morphisms of submodule systems (§9.3), measured systems and their completeness (§10.1), and the completion of measured systems (§11.6), which 10.6 identifies with the completion here for strict calculi with least and greatest subspaces. Its sub-quotients A/B of strict complete measured systems (§12.3) are, for finite-mass systems, the subquotients of 12.1 between B^ι and A^ι, compared in a Check of 12.4.
- RealisationOfMatrixRankFunctionals: label-increasing matrices (§1.1), which are the source's matrices that respect labels. Its one-sided labelled functionals (§§6.1–6.2) are nonnegative and vanish at zero matrices; they are log-volume functions (13.1, Checks). Log-volume functions are given on surjective matrices by (V1) and (V2), may be negative, and are realised here in strict complete calculi, which need not have least or greatest subspaces, while that roadmap realises its functionals in finite-mass systems (§6.6 there).
- LatticeSystemsWithRealScalingAndPlaces: closed systems (§4.1) and their reduction to a finite-mass system of mass 1 over 𝔽_P (§§9.1 and 9.3(a)), which is an instance of 12.4 (Checks there). Its coefficients ℚ (§9.3(b)), on the same family, are not a change of scalars of 12.3: under the trivial scalar condition (§4.2) no nonzero integer maps o into scale_1(o), so the annihilator is 0, and there is no ring map ℚ → ℤ; the ℚ-structure comes from the nonzero integers acting bijectively.
- Mathlib: completions of pseudometric spaces and the extension of uniformly continuous maps, closed and complete sets, ideals and quotient rings, matrices and their block forms, monoid homomorphisms and actions, localisations.

Outside this roadmap:

- Sylvester rank functions of labelled matrices and their block inequalities, which the source states beside label-increasing matrices; the nearest owner is RealisationOfMatrixRankFunctionals, Layers 6–7.
- Convex log volumes, their families at the primes of a number field and their realisation by lattices, which belong to LogVolumesOfLabelledMatricesAndTheirModels.
- Places of lattice systems, which belong to LatticeSystemsWithRealScalingAndPlaces (Layer 12). Here the closed systems of that roadmap appear only in a Check of 12.4.
- The further constructions of the source development: reduction modulo prime powers through subquotients (12.3–12.4), Gaussian models of a log volume built from the realisation (13.4) and subquotients, adelic step lattices defined by reductions from generators (11.1), and the completion of the calculus of families of subspaces over the projective line (10.2, 10.4).

## Exact supplier contracts

### From Mathlib

- `Topology/UniformSpace/Completion.lean`: `UniformSpace.Completion`, `UniformSpace.Completion.completeSpace`, `UniformSpace.Completion.denseRange_coe`, `UniformSpace.Completion.UniformCompletion.completeEquivSelf` (for a complete T0 space), `UniformSpace.Completion.induction_on`, `UniformSpace.Completion.induction_on₂`, `UniformSpace.Completion.induction_on₃`, `UniformSpace.Completion.extension`, `UniformSpace.Completion.extension_coe`, `UniformSpace.Completion.continuous_extension`, `UniformSpace.Completion.map₂`, `UniformSpace.Completion.map₂_coe_coe` (for a `UniformContinuous₂` map), `UniformSpace.Completion.continuous_map₂`; used in Layer 10.
- `Topology/MetricSpace/Completion.lean`: the metric-space instance on the completion of a pseudometric space and `UniformSpace.Completion.dist_eq`; used in 10.1.
- `Topology/UniformSpace/UniformEmbedding.lean`: `uniformContinuous_uniformly_extend` and `uniformly_extend_of_ind`, for a uniformly inducing map of dense range and a uniformly continuous map into a complete space, the second for a T0 target; `IsUniformInducing.isComplete_range`; used in 9.2 and 10.6.
- `Topology/DenseEmbedding.lean`: `DenseRange.induction_on₂`; `Topology/Constructions/SumProd.lean`: `DenseRange.prodMap`; `Topology/Separation/Hausdorff.lean`: `isClosed_eq` and `Continuous.ext_on`, for a T2 target; used in 9.2, 10.1 and 11.2.
- `Topology/UniformSpace/Cauchy.lean`: `IsClosed.isComplete`; `Topology/UniformSpace/CompleteSeparated.lean`: `IsComplete.isClosed`; used in 10.6 and 12.4.
- `Data/Matrix/Basis.lean`: `Matrix.matrix_eq_sum_single`, used in 12.2. `Data/Matrix/Block.lean`: `Matrix.fromBlocks`, used in 13.1.
- `LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse` and `Matrix.mulVec_surjective_iff_isUnit`, used in 13.1 and 13.2.
- `RingTheory/Ideal/Quotient/Defs.lean`: `Ideal.Quotient.mk` and `Ideal.Quotient.eq_zero_iff_mem`; `Ideal`; used in Layer 12.
- `RingTheory/Localization/Defs.lean`: `IsLocalization`; `RingTheory/Localization/FractionRing.lean`: `IsFractionRing`; used in Layer 11.
- `MonoidHom` and `MulAction`, used in 12.5 and 13.5.

### From Tau Ceti

Nothing. The pinned Tau Ceti has no submodule calculus, completion of a lattice with a real value, subquotient of a family of subspaces or log-volume function; its subquotients are quotients of submodules.

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

- §1.1: submodule calculi, (P0)–(P6), the preorder and the rules (a)–(d), used in 10.1, 10.2, 10.4, 12.1–12.3 and 13.3.
- §1.2: the pseudometric d, the contraction of the two operations, their uniform continuity, the 1-Lipschitz value, and completeness in an arity, used in 9.2, 10.1, 10.2, 10.5 and 12.4.
- §1.3: existence of products, used in 10.4.
- §2.1: strict calculi, used in 10.2, 12.1 and 12.3.
- §3.1: the lattice of subspaces, with A ⊓ A′ = A ∩ 1⁻¹A′, used in 9.1, 9.3, 10.5 and 12.3.
- §3.2: products and their hom criterion, used in 11.1 and 13.4.
- §3.3: the rules of calculation, used in 10.3 and 12.2.
- §3.4: least and greatest subspaces from arity one, images, kernels and preimages, used in 10.6 and 12.1.
- §4.1: rel, the metric d = rel + rel on subspaces, used in 9.1–9.3, 10.3, 10.5 and 12.3.
- §4.6: the mass formula and val₀, used in 11.1 and 12.1.
- §§5.1 and 5.2: the submodule system and the measured system of a strict calculus with least and greatest subspaces, used in 10.6.
- §6.1: dimension modules and the reduction of (R4) to arity one, used in 10.4 and 12.4.
- §§7.1–7.3: lax maps, the criterion (c) for laxness, reductions and their 1-Lipschitz bound, exact maps and their monoid, used in 9.2, 10.3, 10.5, 11.2, 12.5 and 13.5.
- §8.1: labelled formulas, box formulas, relabelling and the formulas tw + w′ and w ∩ t⁻¹w′, used in 9.3 and 13.2–13.5.
- §§8.2–8.5: values of formulas with the val₀ formula, definable subspaces, transport by exact maps and clearing denominators over a localisation, used in 11.1 and 11.2.
- In Checks: §§1.2, 2.1, 4.1, 4.6, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3, 8.2 and 8.3, as the Dependencies paragraphs of Layers 9–13 say.
- The definitions of its companion Lean file that the headline statements use are restated with identical bodies (Conventions, Formal statements).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §9.3: morphisms of submodule systems, used in 10.6.
- §10.1: measured systems, strictness, completeness, and the completeness of δ in a strict complete measured system, used in 10.6.
- §11.6: the completion of a measured system with its universal property, used in 10.6.
- §12.3: sub-quotients of a strict complete measured system, used in a Check of 12.4.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- §1.1: label-increasing matrices, the identity and product rules, used in 13.1, 13.2 and 13.4; its Lean definition of label-increasing matrices is restated with its body.
- §§6.1 and 6.2: one-sided labelled functionals and the equality in (diag), used in a Check of 13.1.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- §§3.2, 4.1, 4.2, 9.1 and 9.3: the log index of lattices, closed systems, the scalar condition at a prime and the trivial one, the reduction to a finite-mass system of mass 1 and its change of coefficient ring, used in a Check of 12.4.

## References

- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/New/Foundations/RankModule/Completion.lean, GeneratedHom.lean, Subquotient.lean and LogVolume.lean; src/Lib/LinearAlgebra/Rank/Sylvester.lean; src/Lib/ValuedLattice/Basic.lean; and src/New/Foundations/Sections/Subbundle.lean. Locators only.
