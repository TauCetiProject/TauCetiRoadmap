# Roadmap: labelled matrices, column spans and lattice words

**Summary.** This roadmap works in the submodule and measured systems of ContinuousRankLatticesAndFiltrations over a commutative ring R. A labelling of a finite type ι by a preorder T is a map a : ι → T. A matrix t is label-increasing from a column labelling a to a row labelling b if t_ki ≠ 0 implies a_i ≤ b_k, and is right-invertible if ts = 1 for some matrix s. The column span t[U∘a] is the sum of the images of the subspaces U(a_i) under the columns of t. Subspace words are built from one-coordinate generators and zero subspaces by intersections, sums, matrix images and preimages. Lattice words are built from the generators by direct sums, images under right-invertible matrices and intersections e ∩ t⁻¹e′ for arbitrary matrices t.

The headline theorems:

- *Normal forms.* Every subspace word w on generators Λ determines a list g with entries in Λ ∪ {∗} and matrices k and p such that w(U) = p(1[U∘g] ∩ ker k) in every system with module W and for every family U of one-coordinate distinguished subspaces, with U_∗ = W. For lattice words the list uses only generators and [k; p] is right-invertible.
- *Rank formula.* In every finite-mass system and for every family U, a subspace word w with data (g; k; p) satisfies rank(w(U)) = rank([k; p][U∘g]) − rank(k[U∘g]).
- *Lipschitz bounds.* In every measured system and for all families U and V, a word w of either kind satisfies rel(w(U), w(V)) ≤ Σ_j rel(U_(g_j), V_(g_j)), where g_1, …, g_r list the occurrences of generators in w with repetitions. In every finite-mass system the same bound holds for the rank distance rd.
- *Dense generation.* If U generates a family 𝓛 of distinguished subspaces densely in a measured system and φ is a morphism with rel(φA, φB) = rel(A, B) for all A and B, then φ∘U generates φ(𝓛) densely.

ContinuousRankLatticesAndFiltrations supplies the measured and finite-mass submodule systems, the normal form for generated families and rank–nullity. Mathlib supplies matrices and their ranks.

Guide to the layers below:

- Layer 1 gives the inclusion of column spans under label-increasing matrices for monotone families.
- Layer 2 gives normal forms for both kinds of words, with data depending only on the word.
- Layer 3 uses the rank formula to prove convergence of ranks and treats Lipschitz bounds and dense generation.

## Conventions

- **Rings and systems.**
  - R is a commutative ring. Commutativity is forced: the matrix action on W^ι is linear only for central entries (ContinuousRankLatticesAndFiltrations §9.1, Checks).
  - "System" means a submodule system over R with module W (ContinuousRankLatticesAndFiltrations §9.1). Sub_M(ι), or Sub(ι), is the set of distinguished subspaces of W^ι. A one-coordinate subspace is a submodule V of W, and it is distinguished when V^1 lies in Sub(1).
  - Measured, complete, strict and finite-mass systems, rel, rank and mass are those of ContinuousRankLatticesAndFiltrations §10.1. In a finite-mass system, rel(A, B) = rank(A) − rank(A ∩ B) = rank(A + B) − rank(B) (ContinuousRankLatticesAndFiltrations §10.2).
- **Index types and matrices.** ι, κ, ρ and their primes are finite types, possibly empty, and ι ⊔ ι′ is the disjoint union.
  - A κ × ι matrix t over R acts on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions there). tA is the image, t⁻¹B the preimage and ker t = t⁻¹0. A matrix with an empty index type is the zero matrix.
  - diag(t, t′) is the block-diagonal matrix and [[t, w], [0, t′]] the block upper-triangular one (Mathlib `Matrix.fromBlocks`).
  - [k; p] stacks the rows of k above those of p (`Matrix.fromRows`). [p p′] places the columns of p before those of p′, and [t 1] places the columns of t before those of an identity matrix (`Matrix.fromCols`).
  - (1) is the 1 × 1 identity.
  - For maps e : ι′ → ι and f : κ′ → κ, the reindexed matrix m′ has entry m(f(k′), e(i′)) at (k′, i′) (`Matrix.submatrix`). S_f is the κ′ × κ matrix with entry 1 at (k′, f(k′)) and 0 elsewhere, so m′ = S_f·m·S_eᵀ.
- **Labels.** A labelling of ι by a preorder T is a map a : ι → T. a ⊔ a′ is the labelling of ι ⊔ ι′ equal to a on ι and to a′ on ι′, and (x) labels a single index by x. ⊤ denotes a greatest element of T when there is one.
- **Values.** Relative sizes lie in [0, ∞], and so do ranks rank(A) = rel(A, 0). Ranks are finite in a finite-mass system.
- **Routes.** Every route is complete from Mathlib, the cited sections of ContinuousRankLatticesAndFiltrations and earlier sections.
- **Sources.** AAC26 locates statements, with SS = P/Framework/SubmoduleSystems and TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization under its folder projects/11-abc-roth-subspace-class-groups/src/. The term "lattice words" is this roadmap's. None of its machine-made identifiers is used, no declaration name of the companion Lean file is one of its declaration names, and the statements here are self-contained.
- **Formal statements.** The companion Lean file states, against the pinned Mathlib and in the namespace of this roadmap, the four headline theorems of the Summary (2.3, 3.1, 3.3 and 3.4) and the label-increasing inclusion of 1.3 with its field-system case, together with the definitions they need. Each declaration is named at its section below. There:
  - submodule, measured and finite-mass systems restate the definitions of the companion file of ContinuousRankLatticesAndFiltrations with the same bodies (`matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem`), and `IsSystemMorphism` states the morphisms of ContinuousRankLatticesAndFiltrations §9.3. A system has a family Sub(ι) for every type ι of the lowest universe, and its axioms concern finite ι;
  - a one-coordinate subspace V is distinguished when its power over the one-point type lies in Sub(1);
  - the coordinates of a word form a type of the lowest universe, finite for every word, and the symbol ∗ is the value `none` of an option type.

  The rank-distance bound of 3.3 is the sum of the two bounds for rel (ContinuousRankLatticesAndFiltrations §10.3) and is not restated. The other targets, their Checks and the worked examples are not restated there.

## Layer 1: Labelled matrices and column spans

### 1.1 Labellings and label-increasing matrices

Let T be a preorder, and a : ι → T and b : κ → T labellings. A κ × ι matrix t is label-increasing from a to b if t_ki ≠ 0 implies a_i ≤ b_k. Lean: `IsLabelIncreasing`.

The API:

- the zero matrix is label-increasing between any two labellings;
- products: if t is label-increasing from a to b and s from b to c, then st is label-increasing from a to c;
- blocks: diag(t, t′) is label-increasing from a ⊔ a′ to b ⊔ b′ when t and t′ are; so is [[t, w], [0, t′]] when, in addition, w is label-increasing from a′ to b;
- selection matrices: S_f is label-increasing from b to b′ when b_f(k′) ≤ b′_k′ for all k′; S_eᵀ is label-increasing from a′ to a when a′_i′ ≤ a_e(i′) for all i′;
- the identity is label-increasing from a′ to a when a′ ≤ a pointwise;
- a monotone map g : T → T′ keeps the condition: t label-increasing from a to b is label-increasing from g∘a to g∘b;
- on a one-point preorder, and into a labelling constant at ⊤, every matrix is label-increasing.

*Needs:* Mathlib `Matrix`, `Preorder`.

**Checks.**

- On T = {0 < 1} over ℤ, (1) is label-increasing from (0) to (1) but not from (1) to (0). The row [1 1] is label-increasing from (0, 1) to (1) but not to (0).
- On ℕ ordered by equality, t is label-increasing from a to b exactly when t_ki ≠ 0 implies a_i = b_k. After grouping the indices by label, t is then block-diagonal.
- *Transposes reverse the order.* On {0 < 1}, (1) is label-increasing from (0) to (1). Its transpose (1) is label-increasing from (1) to (0) only for the opposite order.

(AAC26, SS/MeasuredSystems/GeneralPosition.lean.)

### 1.2 Right-invertible matrices

A ρ × κ matrix v over R is right-invertible if vs = 1 for some κ × ρ matrix s. Equivalently, v maps R^κ onto R^ρ (Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse`).

The API:

- right-invertible matrices are closed under products and block-diagonal sums;
- [t 1] is right-invertible for every t, with right inverse [0; 1];
- S_f is right-invertible for injective f, with right inverse S_fᵀ;
- the matrix with no rows is right-invertible;
- a right-invertible v maps W^κ onto W^ρ for every module W, since v(s·x) = x.

*Needs:* Mathlib `Matrix`, `Matrix.mulVec_surjective_iff_exists_right_inverse`.

**Checks.**

- Over ℤ, (2) is not right-invertible, since 2s = 1 has no integer solution, although its rank over ℚ is 1. Over ℚ it is right-invertible.
- Over a field, v is right-invertible exactly when rank(v) = card(ρ).
- The 0 × 1 matrix is right-invertible. Over a nonzero ring the 1 × 0 matrix is not, since its product with any matrix is the 1 × 1 zero matrix.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean.)

### 1.3 Column spans

Let M be a system, U = (U_i), i ∈ κ, a family of one-coordinate distinguished subspaces and v a ρ × κ matrix. The column span is v[U] = Σ_i v_i·U_i ⊆ W^ρ. Here v_i is the i-th column and v_i·U_i its column image (ContinuousRankLatticesAndFiltrations §9.2). The column span equals v(U_1 × ⋯ × U_κ) and is distinguished. For a map U from labels to Sub(1) and a labelling a, v[U∘a] is the column span of the U(a_i), and 1[U∘a] = U(a_1) × ⋯ × U(a_κ). Lean: `colSpan`, defined as the sum of the column images for a family of submodules of W indexed by any type; for finite κ it is the image above.

The API:

- (sv)[U] = s(v[U]), and v[U] = v(1[U]);
- [v v′][U ⊔ U′] = v[U] + v′[U′] and diag(v, v′)[U ⊔ U′] = v[U] ⊕ v′[U′];
- v[U] is monotone in U, and v[U] = 0 when κ is empty;
- powers: 1[V, …, V] = V^ρ, and v[V, …, V] = V^ρ for right-invertible v, since vV^κ ⊆ V^ρ = vsV^ρ ⊆ vV^κ;
- label-increasing inclusion: if U : T → Sub(1) is monotone and q is label-increasing from a′ to a, then (vq)[U∘a′] ⊆ v[U∘a], and in particular q[U∘a′] ⊆ 1[U∘a] (Lean: `colSpan_mul_le_colSpan`, stated for every monotone map from T to the submodules of W, with no system, and columns of q indexed by any type);
- morphisms: φ(v[U]) = v[φ∘U] for every morphism φ of systems (ContinuousRankLatticesAndFiltrations §9.3);
- field systems: take the system over a field K with every subspace of every K^ι distinguished, and U_i = K. Then v[U] is the column space of v, and its dimension is Mathlib `Matrix.rank` v. Lean: `finrank_colSpan_top`, for index types of any size.

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§9.1–9.3; Mathlib `Matrix.rank`.

**Checks.**

- In the field system of K with v = [[1, 1], [1, 2]], v[K, 0] is the line K·(1, 1) and v[K, K] = K². So the column span depends on U and not only on v.
- Over ℚ, v[U] = (dv)[U] for every nonzero integer d, because d·U_i = U_i. So every column span of a rational matrix is a column span of an integer matrix.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/IsomRelIdentity.lean, TFR/RelEqENNReal.lean.)

### Examples

Label-increasing matrices on {0 < 1} and on ℕ ordered by equality; (2) over ℤ and over ℚ; column spans of lines in the field system of K.

### Dependencies

1.1 and 1.2 use Mathlib's matrices and preorders. 1.3 uses 1.1–1.2 and ContinuousRankLatticesAndFiltrations §§9.1–9.3.

## Layer 2: Words and their normal forms

### 2.1 Subspace words and lattice words

Let Λ be a set of generators and ∗ a symbol not in Λ. A word comes with a finite type of coordinates. There are two kinds of words.

- *Subspace words.*
  - Each g ∈ Λ is a word in one coordinate, and 0_ι is a word in ι coordinates.
  - For words w, w′ in ι coordinates, w ∩ w′ and w + w′ are words in ι coordinates.
  - For a κ × ι matrix t, t·w is a word in κ coordinates when w is one in ι coordinates. t⁻¹w is a word in ι coordinates when w is one in κ coordinates.
- *Lattice words.*
  - Each g ∈ Λ is a word in one coordinate.
  - e ⊕ e′ is a word in ι ⊔ κ coordinates, for words e in ι and e′ in κ coordinates.
  - t·e is a word in κ coordinates, for a word e in ι coordinates and a right-invertible κ × ι matrix t.
  - e ∩ t⁻¹e′ is a word in ι coordinates, for words e in ι and e′ in κ coordinates and any κ × ι matrix t.

Let M be a system and U = (U_g), g ∈ Λ, a family of one-coordinate distinguished subspaces. The value w(U) ∈ Sub(ι) of a word in ι coordinates is defined by induction. Here ⊕ is the direct sum of ContinuousRankLatticesAndFiltrations §9.2, and U_∗ = W. Lean: `SubspaceWord` and `LatticeWord`, with values `SubspaceWord.wordValue` and `LatticeWord.wordValue`, defined for every family of submodules of W; the lists of occurrences of generators below are `SubspaceWord.generators` and `LatticeWord.generators`.

The API:

- every lattice word gives a subspace word with the same value in every system, since e ⊕ e′ is the intersection of the preimages of e and e′ under the two coordinate projections;
- values are monotone in U;
- renaming generators along f : Λ → Λ′ turns a word w over Λ into a word over Λ′ whose value at V is w(V∘f);
- morphisms: φ(w(U)) = w(φ∘U) for every morphism φ of systems (ContinuousRankLatticesAndFiltrations §9.3) and every word of either kind;
- the list of occurrences of generators in a word, with repetitions, depends only on the word.

*Needs:* 1.2; ContinuousRankLatticesAndFiltrations §§9.1–9.3.

**Checks.**

- *Lattice words cannot cut down a constant family.* Suppose U_g = V for every g. Then every lattice word in ι coordinates has value V^ι. Images of V^ι under right-invertible matrices are powers of V (1.3), and V^ι ⊆ t⁻¹V^κ. By contrast, the subspace word t⁻¹0_1 with t = [1 1] has value {(x, −x) : x ∈ W}.
- With Λ empty there are no lattice words. The subspace words are built from the 0_ι alone.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean.)

### 2.2 Values of words

Let M be a system and U a family as in 2.1.

- (a) The values of subspace words at U are exactly the members of the family generated by the U_g (ContinuousRankLatticesAndFiltrations §9.4).
- (b) Consider a family of distinguished subspaces that contains every U_g and is closed under ⊕, under images by right-invertible matrices and under (S, S′) ↦ S ∩ t⁻¹S′. It contains the value of every lattice word.
- (c) Let e, e′ be lattice words in ι coordinates and e″ one in κ coordinates, t a κ × ι matrix, g ∈ Λ and ι′ a finite type. Then e(U) + e′(U), t·e(U) + e″(U), e(U) ∩ e′(U) and U_g^ι′ are values of lattice words. These words are the same for every system and every family U.

Route:

- (a) Both are the least family that contains the U_g and every 0_ι and is closed under intersections, sums, images and preimages.
- (b) Induction on lattice words.
- (c) The first three are given by explicit words:
  - e + e′ = [1 1]·(e ⊕ e′) and t·e + e″ = [t 1]·(e ⊕ e″), and [1 1] and [t 1] are right-invertible (1.2);
  - e ∩ e′ = e ∩ 1⁻¹e′.

  For ι′ nonempty, U_g^ι′ is an iterated ⊕ of copies of g followed by a permutation matrix. For ι′ empty, it is 0, the image of g under the right-invertible matrix with no rows and one column.

*Needs:* 1.2, 1.3, 2.1; ContinuousRankLatticesAndFiltrations §§9.2, 9.4.

**Checks.**

- With Λ empty, the values of subspace words are the members of the least system on W (ContinuousRankLatticesAndFiltrations §9.4(b)). For W = ℤ/4 over ℤ, Sub(1) = {0, {0, 2}, W}.
- In the field system of K, take U_g = K and U_h = 0. For every κ × ι matrix t, ker t = U_g^ι ∩ t⁻¹U_h^κ is the value of a lattice word by (c). So every subspace of every K^ι is the value of a lattice word.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean.)

### 2.3 Normal forms

Let w be a subspace word in ι coordinates. It determines the following data:

- natural numbers n and m;
- symbols g_1, …, g_n ∈ Λ ∪ {∗};
- an m × n matrix k and a ι × n matrix p.

In every system and for every family U, w(U) = p(U_(g_1) × ⋯ × U_(g_n) ∩ ker k) = p(1[U∘g] ∩ ker k). For every lattice word the same holds, with every g_j ∈ Λ and with [k; p] right-invertible. Lean: `SubspaceWord.exists_normalForm` and `LatticeWord.exists_normalForm`, where the identity holds for every module W and every family U of submodules of W, distinguished or not.

Route: induction on words, as in the route of ContinuousRankLatticesAndFiltrations §9.4(a). The data are written (g; k; p).

- *Subspace words.*
  - g gives (g; the matrix with no rows; (1)), and 0_ι gives n = 0 and m = 0, with k the matrix with no rows and no columns and p = 0.
  - t·w gives (g; k; tp).
  - w + w′ gives (g ⊔ g′; diag(k, k′); [p p′]).
  - w ∩ w′ gives (g ⊔ g′; [diag(k, k′); [p −p′]]; [p 0]).
  - t⁻¹w gives (∗ on ι, then g; [[0 k]; [t −p]]; [1 0]).
- *Lattice words.*
  - g is as before, and (1) is right-invertible.
  - e ⊕ e′ gives (g ⊔ g′; diag(k, k′); diag(p, p′)). Up to the order of rows, the stacked matrix is diag([k; p], [k′; p′]).
  - t·e gives (g; k; tp), with [k; tp] = diag(1, t)·[k; p].
  - e ∩ t⁻¹e′ gives (g ⊔ g′; [diag(k, k′); [tp −p′]]; [p 0]). Its stacked matrix maps onto. Given targets for ky, k′y′, tpy − p′y′ and py, choose y by right-invertibility of [k; p], then y′ by that of [k′; p′].

*Needs:* 1.2, 1.3, 2.1, 2.2; ContinuousRankLatticesAndFiltrations §9.4.

**Checks.**

- The subspace word g ∩ g′ has data (g, g′; [1 −1]; [1 0]).
- The subspace word t⁻¹0_1 with t = [1 1] has data (∗, ∗; [1 1]; the 2 × 2 identity).
- The lattice word g ⊕ g has data (g, g; the matrix with no rows; the 2 × 2 identity), whose stacked matrix is right-invertible.

(AAC26, SS/LatticeSystemsAndDegrees/DirectSumSubmodules.lean, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### Examples

Constant families, where every lattice word gives a power; kernels as lattice words in the field system; the least system of ℤ/4; the data of g ∩ g′ and of t⁻¹0_1.

### Dependencies

2.1 uses 1.2 and ContinuousRankLatticesAndFiltrations §§9.1–9.3. 2.2 uses 1.2–1.3, 2.1 and ContinuousRankLatticesAndFiltrations §§9.2 and 9.4. 2.3 uses 1.2–1.3, 2.1–2.2 and ContinuousRankLatticesAndFiltrations §9.4. The first Check of 2.1 also uses 1.3.

## Layer 3: Ranks, distances and dense generation of words

### 3.1 The rank formula

Take the data (g; k; p) of a subspace word w (2.3). In every finite-mass system and for every family U,

rank(w(U)) = rank([k; p][U∘g]) − rank(k[U∘g]).

Lean: `SubspaceWord.rank_wordValue_eq`, for data (g; k; p) that satisfy the identity of 2.3 for every module and every family.

Route: let X = 1[U∘g] and Y = [k; p]X. Apply rank–nullity (ContinuousRankLatticesAndFiltrations §10.2) to the projection onto the first m coordinates. It maps Y onto kX = k[U∘g]. Its kernel meets Y in {(0, px) : x ∈ X ∩ ker k}, and the projection onto the last ι coordinates maps this injectively onto p(X ∩ ker k) = w(U).

*Needs:* 1.3, 2.3; ContinuousRankLatticesAndFiltrations §§10.1, 10.2.

**Checks.**

- *The modular law.* For g ∩ g′, with data (g, g′; [1 −1]; [1 0]), the formula reads rank(U ∩ U′) = rank(U × U′) − rank(U + U′) = rank(U) + rank(U′) − rank(U + U′).
- In the field system of K, the word t⁻¹0_1 with t = [1 1] has value the antidiagonal of K², of rank 1. The formula gives rank([[1, 1], [1, 0], [0, 1]]·K²) − rank([1 1]·K²) = 2 − 1 = 1.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### 3.2 Convergence of ranks

Let F be a filter on a set I. Let M_i (i ∈ I) and M′ be finite-mass systems over R, with families U^i in M_i and V in M′, all indexed by Λ. Suppose that rank(v[U^i∘g]) → rank(v[V∘g]) along F for every matrix v over R and every labelling g of its columns by Λ ∪ {∗}. Then rank(w(U^i)) → rank(w(V)) along F for every subspace word w. All these ranks are finite (Conventions), and they are read as real numbers here.

Route: by 3.1, with the data of 2.3, which do not depend on the system, rank(w(U^i)) is a difference of two ranks of column spans. Take limits of the real differences (Mathlib `Filter.Tendsto.sub`).

*Needs:* 1.3, 2.1, 2.3, 3.1; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `Filter.Tendsto`, `Filter.Tendsto.sub`.

**Checks.**

- Over ℚ the hypothesis needs to be tested only on integer matrices, since v[U] = (dv)[U] for nonzero integers d (1.3).
- *Labels by ∗ are needed.* Let I be a point with F its principal filter, M_i the field system of K, and M′ the same system with rel doubled, a finite-mass system of mass 2. Take Λ = {g} with U_g = 0 and V_g = 0. Column spans labelled by Λ alone are 0 in both systems. The word 0⁻¹0_1, whose value is W, has rank 1 in M_i and rank 2 in M′.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### 3.3 Lipschitz bounds

Let w be a subspace word or a lattice word, and g_1, …, g_r the list of occurrences of generators in w (2.1). In every measured system and for all families U and V,

rel(w(U), w(V)) ≤ Σ_j rel(U_(g_j), V_(g_j)).

In every finite-mass system, rd(w(U), w(V)) ≤ Σ_j rd(U_(g_j), V_(g_j)), with rd the rank distance (ContinuousRankLatticesAndFiltrations §1.2).

Lean: `SubspaceWord.rel_wordValue_le` and `LatticeWord.rel_wordValue_le`, for the bound for rel.

Route: induction on words. Every operation is nonexpansive for rel, by the inequalities of ContinuousRankLatticesAndFiltrations §10.1.

- Intersections: rel(A ∩ B, A′ ∩ B′) ≤ rel(A ∩ B, A′ ∩ B) + rel(A′ ∩ B, A′ ∩ B′) ≤ rel(A, A′) + rel(B, B′). This uses the triangle inequality and rel(X ∩ C, Y ∩ C) ≤ rel(X, Y).
- Sums: the same, with rel(X + C, Y + C) ≤ rel(X, Y).
- Images and preimages do not increase rel.
- e ⊕ e′ is the intersection of the preimages of e and e′ under the coordinate projections.

In a finite-mass system, rd(A, B) = rel(A, B) + rel(B, A) (ContinuousRankLatticesAndFiltrations §10.3). Add the two bounds.

*Needs:* 2.1; ContinuousRankLatticesAndFiltrations §§1.2, 10.1, 10.3.

**Checks.**

- *Repetitions are needed.* In the field system of K, take the lattice word g ⊕ g with U_g = K and V_g = 0. Then rel(K², 0) = 2 = 2·rel(K, 0). So the list (g, g) is needed, and the bound with g counted once fails.
- The subspace word 0_ι has the empty list, and both sides vanish.

(AAC26, TFR/GenDirectSumSubmodules.lean, for the rel bound for lattice words in every measured system; SS/LatticeSystemsAndDegrees/GeneralPosition.lean, for the rank-distance bound for subspace words in finite-mass systems.) The rel bound for subspace words in every measured system is this roadmap's own extension, by the route above.

### 3.4 Dense generation

Let M be a measured system and 𝓛 a family of distinguished subspaces, with 𝓛(ι) ⊆ Sub(ι) for every finite ι. A family U = (U_g), g ∈ Λ, generates 𝓛 densely if two conditions hold:

- every U_g lies in 𝓛(1);
- for every ι, every S ∈ 𝓛(ι) and every ε > 0, there is a lattice word e in ι coordinates with rel(S, e(U)) + rel(e(U), S) < ε.

Lean: `GeneratesDensely`.

The API:

- if U generates 𝓛 densely, it generates densely every subfamily of 𝓛 that contains the U_g;
- let φ be a morphism with rel(φA, φB) = rel(A, B) for all A and B. If U generates 𝓛 densely, then φ∘U generates φ(𝓛) densely, by 2.1. Here φ∘U is the family V with V_g^1 = φ(U_g^1), and φ(𝓛)(ι) is the image of 𝓛(ι) (Lean: `GeneratesDensely.map`, with the morphism `IsSystemMorphism`).

*Needs:* 2.1, 2.2; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- With Λ empty, the empty family generates 𝓛 densely exactly when every 𝓛(ι) is empty.
- In the field system of K:
  - the family U_g = K, U_h = 0 generates the family of all subspaces densely, with distance 0 (2.2, Checks);
  - the family U_g = K alone does not. Every value of a lattice word is then a power K^ι (2.1, Checks), and the line ℓ = K·(1, 1) has rel(K², ℓ) + rel(ℓ, K²) = 1.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### Examples

The modular law; the antidiagonal; doubling rel to show that labels by ∗ are needed; the word g ⊕ g; dense generation of all subspaces of the field system by K and 0.

### Dependencies

3.1 uses 1.3, 2.3 and ContinuousRankLatticesAndFiltrations §§10.1–10.2. 3.2 uses 1.3, 2.1, 2.3, 3.1 and ContinuousRankLatticesAndFiltrations §10.1. 3.3 uses 2.1 and ContinuousRankLatticesAndFiltrations §§1.2, 10.1 and 10.3. 3.4 uses 2.1–2.2 and ContinuousRankLatticesAndFiltrations §10.1.

## Downstream consumers

DimensionModulesAndDefinableSubspaces compares its labelled formulas with the lattice words of 2.1 and the normal forms of 2.3.

DimensionModulesAndDefinableSubspacesPartII uses the label-increasing matrices of 1.1.

## Scope and ownership

This roadmap owns:

- label-increasing matrices, right-invertible matrices as a predicate, and column spans of one-coordinate distinguished subspaces;
- subspace words and lattice words: their values, normal forms with data depending only on the word, the rank formula, convergence of ranks, Lipschitz bounds, and dense generation.

Roadmaps and libraries that use nearby words own other objects.

- ContinuousRankLatticesAndFiltrations owns submodule systems, measured and finite-mass systems, and generated families and their normal form. 2.3 is the uniform, word-level form of its 9.4(a), with data depending only on the word.
- Tau Ceti's rank functions of matroids, and its locally constant rank of projective modules, are other objects.
- PadicFamilies uses "open-submodule system" for a different notion.
- Mathlib `Matrix.rank` is defined over any semiring, through the rank of the span of the columns.
- Mathlib `Matrix.BlockTriangular` asks of a square matrix M and one labelling b of its rows and columns that M i j = 0 whenever b j < b i. A square matrix label-increasing from b to b (1.1) is block-triangular for b read in the opposite order (Mathlib `OrderDual`). When any two labels are comparable, as on a total preorder, the two conditions agree. They differ as soon as two labels are incomparable: for b = (x, y) with x and y incomparable, every 2 × 2 matrix is block-triangular, while only the diagonal ones are label-increasing. Label-increasing matrices, rectangular and with separate labellings of rows and columns, are the notion of 1.1.

Stated elsewhere and used here, not restated:

- Mathlib: matrices, block matrices, reindexing and transposition; the rank of matrices over fields; modules, submodules and products; filters and limits.
- ContinuousRankLatticesAndFiltrations: the sections listed below.

## Exact supplier contracts

### From Mathlib

- `Data/Matrix/Block.lean`: `Matrix.fromBlocks`; `Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`, `Matrix.fromCols`; used in the Conventions and throughout.
- `LinearAlgebra/Matrix/Defs.lean`: `Matrix.submatrix`, `Matrix.transpose`; used in the Conventions and 1.1.
- `LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse`, used in 1.2.
- `LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`; used in 1.3.
- `Algebra/Module/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`; used through the matrix action of ContinuousRankLatticesAndFiltrations.
- `Topology/Algebra/Group/Defs.lean`: `Filter.Tendsto.sub`, used in 3.2.
- `Algebra/Module/Submodule/Map.lean`: `Submodule.map`, `Submodule.comap`; used in the Lean statements of 1.3 and Layers 2–3.
- `LinearAlgebra/Pi.lean`: `Submodule.pi`; `Algebra/Module/Submodule/Ker.lean`: `LinearMap.ker`; `Algebra/Module/Equiv/Basic.lean`: `LinearMap.funLeft`; used in the Lean statements of Layers 2–3.
- `ENNReal`, `Preorder`, `OrderTop`, `OrderDual`, `Monotone`, `Filter.Tendsto`.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.2: the rank distance rd, used in 3.3.
- 9.1–9.3: submodule systems, direct sums, products, powers and column images, morphisms. Used throughout, and for column spans in 1.3.
- 9.4: the generated family, its normal form 9.4(a) and the least system 9.4(b), used in 2.2 and 2.3.
- 10.1: measured, complete, strict and finite-mass systems, the axioms (i)–(iv) and the derived inequalities, used in 3.1–3.4.
- 10.2: rank–nullity, which holds in every measured system, the rank of direct sums and powers, and rel as a difference of ranks, used in 3.1.
- 10.3: rd = rel + rel in the lattices of a finite-mass system, used in 3.3.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders P/Framework/SubmoduleSystems and P/Framework/GaussianModelRealization/TaggedFunctionalRealization. Locators only.
