# Roadmap: realisation of matrix rank functionals

**Summary.** This roadmap characterises the functionals on matrices that are ranks, or relative sizes, of column spans in submodule systems. Throughout, R is a commutative ring, and the columns of a matrix over R, for some functionals also its rows, carry labels in a preorder. A *one-sided labelled functional* on a preorder T assigns a real number N(a, t) to a matrix t whose columns are labelled by a. It vanishes at 0, does not increase under multiplication on the left, satisfies N(a, st) ≤ N(b, s) when t is label-increasing from a to b (t_ki ≠ 0 only when a_i ≤ b_k), and is subadditive on block-diagonal and superadditive on block upper-triangular matrices. With one label and N((1)) = 1 these are the Sylvester matrix rank functions of R. *Two-sided functionals* also label the rows; *shift-preorder functionals* are one-sided functionals indexed by a real level and linked by a shift of the labels. The column span t[U∘a] is the sum of the images of the subspaces U(a_i) under the columns of t.

The headline theorems:

- *One-sided functionals.* Let T be a preorder with a greatest element ⊤ and N a one-sided functional on T. There are a finite-mass system with module W and a monotone map U from T to its distinguished one-coordinate subspaces, with U(⊤) = W, such that rank(t[U∘a]) = N(a, t) for all matrices t and labellings a. Conversely, for monotone U these ranks form a one-sided functional in every measured system with rel(W, 0) < ∞.
- *One label.* Over a field, every one-sided functional with one label is N((1))·rank. Over ℤ, rank over ℚ and rank over 𝔽_p are two different ones with N((1)) = 1.
- *Two-sided functionals.* For a two-sided functional N on preorders (P, Q) there are a complete strict measured system and monotone maps U on P and K on Q with rel(q[U∘a], p⁻¹(K(b_1) × ⋯ × K(b_κ))) = N(b, a, pq) for all labellings a, b and matrices p, q; when P and Q are finite, the system can be taken of finite mass. Conversely, for monotone U and K in a measured system, the relative sizes rel(m[U∘a], K(b_1) × ⋯ × K(b_κ)) form a two-sided functional when every rel(U(c), K(d)) is finite.
- *Shift-preorder functionals.* A shift-preorder functional (r_φ) on T with base tag o is realised at every level at once: in one complete strict measured system, rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) for all real φ, ρ × κ matrices v and labellings l, where o_φ is o shifted by −φ.

ContinuousRankLatticesAndFiltrations supplies the measured and finite-mass submodule systems, the quotients, ultraproducts and completions from which the realisations are built, and the sub-quotients from which the read maps are built. Mathlib supplies matrices and their ranks, and Tau Ceti the rank criteria over a field that settle the one-label case. Planned roadmaps on entropy profiles and Gaussian models, and a planned Part II on closed systems over ℤ, take column spans, words and the shift-preorder realisation from here.

Guide to the layers below:

- Layers 1–3 treat labelled matrices, column spans and words, whose normal forms make the rank of a word a difference of ranks of column spans.
- Layer 4 gives the read maps of an interval system.
- Layer 5 builds measured systems from length functions and the universal module; Layer 6 treats one-sided functionals and their realisation.
- Layers 7–8 treat two-sided functionals and tags, and their realisation.
- Layer 9 treats shift-preorder functionals.

## Conventions

- **Rings and systems.**
  - R is a commutative ring. Commutativity is forced: the matrix action on W^ι is linear only for central entries (ContinuousRankLatticesAndFiltrations §9.1, Checks). So the noncommutative Sylvester theory of Li21 is a comparison only.
  - "System" means a submodule system over R with module W (ContinuousRankLatticesAndFiltrations §9.1). Sub_M(ι), or Sub(ι), is the set of distinguished subspaces of W^ι.
  - Measured, complete, strict and finite-mass systems, rel, rank and mass are those of ContinuousRankLatticesAndFiltrations §10.1. In a finite-mass system, rel(A, B) = rank(A) − rank(A ∩ B) = rank(A + B) − rank(B) (10.2).
- **Index types and matrices.** ι, κ, μ, ν, ρ and their primes are finite types, possibly empty, and ι ⊔ ι′ is the disjoint union. Every finite type is in bijection with some {1, …, n}, and every one-sided, two-sided and shift-preorder functional is unchanged by a bijective reindexing of its rows and columns that carries the labels along (6.2, 7.2; for shift-preorder functionals, 9.2 on columns and (r6) with a permutation matrix and its inverse on rows). So nothing is lost when the index types are taken in the lowest universe, as ContinuousRankLatticesAndFiltrations takes the coordinate types of its submodule systems. A finite label set such as P, Q or 𝓛 is then used as an index type through a bijection with some {1, …, n} (8.1, 8.2, 9.3), and no value depends on the bijection chosen.
  - A κ × ι matrix t over R acts on W^ι as in ContinuousRankLatticesAndFiltrations (Conventions there). tA is the image, t⁻¹B the preimage and ker t = t⁻¹0. A matrix with an empty index type is the zero matrix.
  - diag(t, t′) is the block-diagonal matrix and [[t, w], [0, t′]] the block upper-triangular one (Mathlib `Matrix.fromBlocks`).
  - [k; p] stacks the rows of k above those of p (`Matrix.fromRows`). [p p′] places the columns of p before those of p′, and [t 1] places the columns of t before those of an identity matrix (`Matrix.fromCols`).
  - (1) is the 1 × 1 identity, J a matrix all of whose entries are 1, and E_ki the matrix unit (`Matrix.single`).
  - For maps e : ι′ → ι and f : κ′ → κ, the reindexed matrix m′ has entry m(f(k′), e(i′)) at (k′, i′) (`Matrix.submatrix`). S_f is the κ′ × κ matrix with entry 1 at (k′, f(k′)) and 0 elsewhere, so m′ = S_f·m·S_eᵀ.
- **Labels.** A labelling of ι by a preorder T is a map a : ι → T. a ⊔ a′ is the labelling of ι ⊔ ι′ equal to a on ι and to a′ on ι′, and (x) labels a single index by x. ⊤ denotes a greatest element of T when there is one.
- **Values.** Relative sizes lie in [0, ∞], and so do ranks rank(A) = rel(A, 0). Ranks are finite in a measured system with rel(W, 0) < ∞, in particular in a finite-mass system (6.3). One-sided functionals are real. Two-sided functionals take values in [0, ∞).
- **Universes.** Each realising system lives in the largest of the universes of R and of the preorders:
  - the universal module of 5.2, and with it the system of 6.6, lies in the larger of the universes of R and T;
  - the systems of 8.2–8.4 lie in the largest of those of R, P and Q;
  - the systems of 9.3–9.4 lie in the larger of those of R and T.

  A formalisation states each realisation with the system in that universe. The quotients, ultraproducts and completions of ContinuousRankLatticesAndFiltrations that the routes pass through keep these universes: for congruence quotients its 11.2 says so, and for the rest 5.4 does.
- **Routes.** Every route is complete from Mathlib, Tau Ceti, the cited sections of ContinuousRankLatticesAndFiltrations and earlier sections. That roadmap outlines two of the routes cited here:
  - its congruence quotients (11.2), used through separation (11.3);
  - the diagonal choice in its ultraproducts of measured systems (11.5(a)).

  The realisation theorems 6.6, 6.7, 8.2–8.4 and 9.3–9.5 rest on 11.3, 11.5(a) and 11.6 there, and on 5.4 for the universes of their systems.
- **Generality.** The source states the two-sided theory (Layers 7–8 and 4) over ℚ, and the shift-preorder theory (Layer 9) over ℤ. Every step used here is one of four kinds:
  - a row or column operation with coefficients in R;
  - a block identity;
  - a label-increasing witness;
  - an ultraproduct.

  None divides by a scalar, so the statements hold over every commutative ring. R = ℚ and R = ℤ are the instances that the planned consumers use (Downstream consumers, below).
- **Sources.** AAC26 locates statements, with SS = P/Framework/SubmoduleSystems and TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization under its folder projects/11-abc-roth-subspace-class-groups/src/. Tags and the shift of a preorder occur in the source's names of structures and files; the other terms (labelled rank functionals, two-sided functionals, shift-preorder functionals, lattice words) are this roadmap's. None of its machine-made identifiers is used, no declaration name of the companion Lean file is one of its declaration names, and the statements here are self-contained. Li21 is a classical comparison.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - the matrix action, submodule systems and measured systems of ContinuousRankLatticesAndFiltrations §§9.1 and 10.1 are restated from that roadmap's companion file with the same bodies, as `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem`; completeness and strictness are the predicate `IsStrictCompleteSystem`, and a finite-mass system is a strict complete system with rel(W, 0) < ∞;
  - a one-coordinate subspace is a submodule V of W, and it is distinguished when V^1 lies in Sub(1);
  - functionals are total functions on matrices over all index types of the lowest universe, with their axioms required for finite ones; one-sided functionals take real values and two-sided functionals values in [0, ∞);
  - the realisation theorems are existence statements for a module, its distinguished subspaces, its relative size and the realising maps, with the module in the universe the Conventions above name.

  Every headline statement is in the Lean file: 6.3, 6.4(b), 6.6, 8.2, both directions of 8.3, and 9.4. The other targets, their Checks and the worked examples are not restated there.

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
- *Transposes reverse the order.* On {0 < 1}, (1) is label-increasing from (0) to (1). Its transpose (1) is label-increasing from (1) to (0) only for the opposite order, which is why transposition (7.5) passes to opposite preorders.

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
- label-increasing inclusion: if U : T → Sub(1) is monotone and q is label-increasing from a′ to a, then (vq)[U∘a′] ⊆ v[U∘a], and in particular q[U∘a′] ⊆ 1[U∘a];
- morphisms: φ(v[U]) = v[φ∘U] for every morphism φ of systems (ContinuousRankLatticesAndFiltrations §9.3);
- field systems: take the system over a field K with every subspace of every K^ι distinguished, and U_i = K. Then v[U] is the column space of v, and its dimension is Mathlib `Matrix.rank` v.

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§9.1–9.3; Mathlib `Matrix.rank`.

**Checks.**

- In the field system of K with v = [[1, 1], [1, 2]], v[K, 0] is the line K·(1, 1) and v[K, K] = K². So the column span depends on U and not only on v.
- Over ℚ, v[U] = (dv)[U] for every nonzero integer d, because d·U_i = U_i. So every column span of a rational matrix is a column span of an integer matrix.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/IsomRelIdentity.lean, TFR/RelEqENNReal.lean.)

### Examples

Label-increasing matrices on {0 < 1} and on ℕ ordered by equality; (2) over ℤ and over ℚ; column spans of lines in the field system of K.

### Dependencies

1.1 and 1.2 use Mathlib's matrices and preorders. 1.3 uses 1.1–1.2 and ContinuousRankLatticesAndFiltrations §§9.1–9.3. The third Check of 1.1 only points ahead to 7.5.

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

Let M be a system and U = (U_g), g ∈ Λ, a family of one-coordinate distinguished subspaces. The value w(U) ∈ Sub(ι) of a word in ι coordinates is defined by induction. Here ⊕ is the direct sum of ContinuousRankLatticesAndFiltrations §9.2, and U_∗ = W.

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

In every system and for every family U, w(U) = p(U_(g_1) × ⋯ × U_(g_n) ∩ ker k) = p(1[U∘g] ∩ ker k). For every lattice word the same holds, with every g_j ∈ Λ and with [k; p] right-invertible.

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

Route: let X = 1[U∘g] and Y = [k; p]X. Apply rank–nullity (ContinuousRankLatticesAndFiltrations §10.2) to the projection onto the first m coordinates. It maps Y onto kX = k[U∘g]. Its kernel meets Y in {(0, px) : x ∈ X ∩ ker k}, and the projection onto the last ι coordinates maps this injectively onto p(X ∩ ker k) = w(U).

*Needs:* 1.3, 2.3; ContinuousRankLatticesAndFiltrations §§10.1, 10.2.

**Checks.**

- *The modular law.* For g ∩ g′, with data (g, g′; [1 −1]; [1 0]), the formula reads rank(U ∩ U′) = rank(U × U′) − rank(U + U′) = rank(U) + rank(U′) − rank(U + U′).
- In the field system of K, the word t⁻¹0_1 with t = [1 1] has value the antidiagonal of K², of rank 1. The formula gives rank([[1, 1], [1, 0], [0, 1]]·K²) − rank([1 1]·K²) = 2 − 1 = 1.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### 3.2 Convergence of ranks

Let F be a filter on a set I. Let M_i (i ∈ I) and M′ be finite-mass systems over R, with families U^i in M_i and V in M′, all indexed by Λ. Suppose that rank(v[U^i∘g]) → rank(v[V∘g]) along F for every matrix v over R and every labelling g of its columns by Λ ∪ {∗}. Then rank(w(U^i)) → rank(w(V)) along F for every subspace word w.

Route: by 3.1, with the data of 2.3, which do not depend on the system, rank(w(U^i)) is a difference of two ranks of column spans. Take limits (Mathlib `Filter.Tendsto.sub`).

*Needs:* 1.3, 2.1, 2.3, 3.1; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `Filter.Tendsto`, `Filter.Tendsto.sub`.

**Checks.**

- Over ℚ the hypothesis needs to be tested only on integer matrices, since v[U] = (dv)[U] for nonzero integers d (1.3).
- *Labels by ∗ are needed.* Let I be a point with F its principal filter, M_i the field system of K, and M′ the same system with rel doubled, a finite-mass system of mass 2. Take Λ = {g} with U_g = 0 and V_g = 0. Column spans labelled by Λ alone are 0 in both systems. The word 0⁻¹0_1, whose value is W, has rank 1 in M_i and rank 2 in M′.

(AAC26, SS/LatticeSystemsAndDegrees/GeneralPosition.lean.)

### 3.3 Lipschitz bounds

Let w be a subspace word or a lattice word, and g_1, …, g_r the list of occurrences of generators in w (2.1). In every measured system and for all families U and V,

rel(w(U), w(V)) ≤ Σ_j rel(U_(g_j), V_(g_j)).

In every finite-mass system, rd(w(U), w(V)) ≤ Σ_j rd(U_(g_j), V_(g_j)), with rd the rank distance (ContinuousRankLatticesAndFiltrations §1.2).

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

The API:

- if U generates 𝓛 densely, it generates densely every subfamily of 𝓛 that contains the U_g;
- let φ be a morphism with rel(φA, φB) = rel(A, B) for all A and B. If U generates 𝓛 densely, then φ∘U generates φ(𝓛) densely, by 2.1.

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

## Layer 4: Interval systems

### 4.1 Read maps

Let M be a strict complete measured system over R, and B ⊆ A in Sub_M(κ) with rel(A, B) < ∞. Let N = A/B be the sub-quotient of ContinuousRankLatticesAndFiltrations §12.3, a finite-mass system of mass rel(A, B). A^ι and B^ι are the subspaces of W^(ι×κ) defined there. For S ∈ Sub_M(ι × κ), (S ∩ A^ι) + B^ι lies in the interval [B^ι, A^ι]. read_ι(S) ∈ Sub_N(ι) is the distinguished subspace of N corresponding to it under 12.3.

The API:

- on the interval [B^ι, A^ι], read_ι is the correspondence of 12.3;
- read_ι(S) = read_ι((S ∩ A^ι) + B^ι).

*Needs:* ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 12.3.

(AAC26, TFR/Reindex.lean, for κ = 1 over ℚ.) The read maps for A and B in κ coordinates are this roadmap's, by ContinuousRankLatticesAndFiltrations §12.3.

### 4.2 Laws of the read maps

In the situation of 4.1:

- read_ι is monotone and onto;
- for S, S′ in [B^ι, A^ι], rel_N(read S, read S′) = rel_M(S, S′), read(S + S′) = read S + read S′, and read(S ∩ S′) = read S ∩ read S′;
- read(A^ι) = W_N^ι and read(B^ι) = 0;
- let t be a ι′ × ι matrix acting on the first factor, S in [B^ι, A^ι] and S′ in [B^ι′, A^ι′]. Then read(tS + B^ι′) = t·read(S) and read(A^ι ∩ t⁻¹S′) = t⁻¹read(S′).

Route:

- S ↦ (S ∩ A^ι) + B^ι is monotone. Every member of Sub_N(ι) corresponds to a subspace in the interval, and is its read.
- The correspondence of 12.3 is an order isomorphism from the interval, a sublattice of Sub_M(ι × κ), onto Sub_N(ι). So it preserves sums and intersections. It preserves rel by 12.3.
- Images and preimages correspond as in 12.3. tS + B^ι′ lies in [B^ι′, A^ι′] because tA^ι ⊆ A^ι′.

*Needs:* 4.1; ContinuousRankLatticesAndFiltrations §§10.1, 12.3.

**Checks.**

- For A = B, N is the zero system and every read_ι is 0.
- For κ = 1, A = K and B = 0 in the field system of K, N is the field system again and read_ι(S) = S.
- *The interval is needed.* In the field system of K, take κ = 2, A = K² and B = K·(1, 0). Let ℓ′ = K·(0, 1) and ℓ″ = K·(1, 1). Then read_1(ℓ′) = read_1(ℓ″) = W_N, since ℓ′ + B = ℓ″ + B = K². But read_1(ℓ′ ∩ ℓ″) = read_1(0) = 0. So read does not preserve intersections outside the interval, and it is not a morphism of systems.

(AAC26, TFR/Reindex.lean, for κ = 1 over ℚ.) The laws for A and B in κ coordinates are this roadmap's, by the route above.

### Examples

The zero interval; the field system as its own interval system; two lines that read to the whole space while their intersection reads to 0.

### Dependencies

4.1 uses ContinuousRankLatticesAndFiltrations §§9.2, 10.1 and 12.3. 4.2 uses 4.1 and ContinuousRankLatticesAndFiltrations §§10.1 and 12.3.

## Layer 5: Length functions and the universal module

### 5.1 Length functions

Let M be a system over R and ℓ a family of functions Sub(ι) → ℝ satisfying two conditions:

- A ⊆ B implies ℓ(A) ≤ ℓ(B);
- ℓ(A) = ℓ(A ∩ ker t) + ℓ(tA) for every A ∈ Sub(ι) and every κ × ι matrix t.

Then:

- ℓ(0) = 0, and ℓ(tA) = ℓ(A) when A ∩ ker t = 0;
- ℓ(A ⊕ B) = ℓ(A) + ℓ(B);
- ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B) for A ∈ Sub(ι) and B ∈ Sub(κ);
- rel(A, B) = ℓ(A) − ℓ(A ∩ B) makes M a measured system with finite values and rel(A, 0) = ℓ(A).

Route:

- For t = 0, with κ = ι, the hypothesis reads ℓ(A) = ℓ(A) + ℓ(0).
- The projection of W^(ι ⊔ κ) onto the κ coordinates maps A ⊕ B onto B. Its kernel meets A ⊕ B in A ⊕ 0, which the projection onto the ι coordinates maps injectively onto A.
- [t 1] maps A ⊕ B onto tA + B. Its kernel meets A ⊕ B in the pairs (x, −tx) with x ∈ A ∩ t⁻¹B, which project injectively onto A ∩ t⁻¹B.
- Axioms (i)–(iii) of ContinuousRankLatticesAndFiltrations §10.1 are immediate, and values are ≥ 0 by monotonicity. Axiom (iv), rel(tA + B, B) = rel(A, t⁻¹B), is the third identity, since (tA + B) ∩ B = B.

*Needs:* ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 10.1.

**Checks.**

- In the field system of K, ℓ = c·dim with c > 0 gives the field system with rel multiplied by c, of mass c. ℓ ≡ 0 gives rel ≡ 0, which is measured but not strict (ContinuousRankLatticesAndFiltrations §10.1, Checks).
- *Monotonicity is a separate condition.* ℓ = −dim satisfies the second condition in the field system, but rel(K, 0) would be −1.

(AAC26, SS/MeasuredSystems/DirectSumSubmodules.lean.)

### 5.2 The universal module and generic solutions

Let T be a preorder with a greatest element ⊤. Take all pairs (α, S) of a map α : ℕ → T and a submodule S of R^ℕ. G is the product, over all these pairs, of R^ℕ/S. For τ ∈ T, V_τ ⊆ G is the set of g each coordinate of which is the class of a vector supported on {n : α_n ≤ τ}.

The statement has two parts.

- V : T → submodules of G is monotone, and V_⊤ = G.
- *Generic solutions.* Let a : ν → T be a labelling and k a μ × ν matrix. There is y ∈ G^ν with y_j ∈ V_(a_j) and ky = 0 with the following property. For every labelling a′ : ν′ → T and every z ∈ G^ν′ with z_j′ ∈ V_(a′_j′), there is a ν′ × ν matrix θ, label-increasing from a to a′, such that for all matrices s and c with the same rows and with ν′ and ν columns, sz = cy implies sθ = c + lk for some l.

G lies in the larger of the universes of R and T.

Route:

- Embed ν in ℕ by e (Mathlib `Fintype.equivFin`). Let α be a∘e⁻¹ on e(ν) and ⊤ elsewhere (Mathlib `Function.extend`). Let S be the set of u whose restriction (u_e(j))_j lies in the row space of k.
- y_j has the class of the e(j)-th unit vector at (α, S) and 0 at the other coordinates. Then ky = 0, since the rows of k restrict into the row space of k.
- Write the coordinate of z_j′ at (α, S) as the class of a vector u_j′ supported on {n : α_n ≤ a′_j′}, and put θ_j′j = u_j′(e(j)). θ is label-increasing, since α_e(j) = a_j.
- If sz = cy, then Σ_j′ s_mj′·u_j′ − Σ_j c_mj·(the e(j)-th unit vector) lies in S. Its restriction to e(ν) is row m of sθ − c, which therefore lies in the row space of k.

*Needs:* 1.1; Mathlib `Submodule`, `Submodule.mkQ`, `Submodule.pi`, `Function.extend`, `Fintype.equivFin`.

**Checks.**

- For k without rows, S is the set of vectors vanishing on e(ν). The coordinate of G at (α, S) is then R^ℕ/S ≅ R^ν, and y is its standard basis.
- For k = (1), ky = 0 forces y = 0. The conclusion holds with l = sθ − c.
- For R nonzero, G has R^ℕ as a factor, the coordinate with S = 0, so it is not finitely generated even for T a point.

(AAC26, SS/MeasuredSystems/GeneralPosition.lean.)

### 5.3 The universal system

Let T, G and V be as in 5.2. For a : ν → T, a μ × ν matrix k and a ι × ν matrix p, put X(a, k, p) = p(1[V∘a] ∩ ker k) ⊆ G^ι. The subspaces X(a, k, p) are exactly the members of the family generated by the V_τ in the system of all submodules of the G^ι. So they form a submodule system on G, the universal system of T (ContinuousRankLatticesAndFiltrations §9.4(a), with V_⊤ = G for the coordinates carrying G).

The API, the closure formulas:

- tX(a, k, p) = X(a, k, tp), and X(a, k, p) ∩ ker t = X(a, [k; tp], p);
- X(a, k, p) + X(a′, k′, p′) = X(a ⊔ a′, diag(k, k′), [p p′]);
- X(a, k, p) ∩ X(a′, k′, p′) = X(a ⊔ a′, [diag(k, k′); [p −p′]], [p 0]);
- for a κ × ι matrix t and X(a, k, p) ⊆ G^κ, the preimage under t is X(⊤ ⊔ a, [[0 k]; [t −p]], [1 0]);
- t[V∘a] = X(a, k₀, t) for k₀ without rows, and G^ι = X(⊤ on ι, k₀, 1).

*Needs:* 1.3, 5.2; ContinuousRankLatticesAndFiltrations §§9.1, 9.4.

**Checks.**

- For T a point, V_⊤ = G and X(a, k, p) = p(ker k). The universal system is then the least system on G (ContinuousRankLatticesAndFiltrations §9.4(b)).
- X(a, k, 0) = 0 for all a and k.

(AAC26, SS/MeasuredSystems/FromColsFromRows.lean, SS/MeasuredSystems/GeneralPosition.lean.)

### 5.4 Universes of quotients, ultraproducts and completions

The systems built in Layer 11 of ContinuousRankLatticesAndFiltrations can be taken with their modules in the following universes. Its congruence quotients are stated there with their module in the larger of the universes of R and W (11.2); its separation, ultraproducts and completions are stated without a universe.

- (a) Let M be a complete measured system over R with module W. Its strict complete quotient N (ContinuousRankLatticesAndFiltrations §11.3) can be taken with its module in the larger of the universes of R and W.
- (b) Let M_i (i ∈ I) be measured systems over R whose modules W_i lie in one universe, and 𝒰 an ultrafilter on I satisfying the hypothesis of ContinuousRankLatticesAndFiltrations §11.5. The product system of 11.5(a) there has module ∏_i W_i, in the larger of the universes of I and of the W_i. Its strict complete quotient can be taken with its module in the largest of the universes of R, I and the W_i.
- (c) Let M be a measured system over R with module W. The strict complete system N of its completion (ContinuousRankLatticesAndFiltrations §11.6) can be taken with its module in the larger of the universes of R and W.

In each case the morphism φ has the properties that the cited section states. Replacing a module by its lift to a higher universe (Mathlib `ULift.moduleEquiv`), with the corresponding distinguished subspaces, gives an isomorphic system with the same rel. So each of these universes may be replaced by any larger one.

This statement belongs in Layer 11 of ContinuousRankLatticesAndFiltrations, beside 11.3, 11.5 and 11.6. It is stated here because the realisation theorems 6.6, 8.3 and 9.4 pass through these constructions and name the universe of their systems.

Route:

- (a) 11.3 applies 11.2 to the congruence preorder rel(A, B) = 0 of M, and 11.2 gives the quotient with its module in the larger of the universes of R and W. The relative size passes to the quotient, and the module does not change.
- (b) A product, indexed by I, of modules of one universe lies in the larger of the universes of I and of that one. Apply (a) to the product system, as 11.5(a) does through 11.3.
- (c) The route of 11.6 takes the ultrapower of M over an ultrafilter on ℕ. Its module W^ℕ lies in the universe of W. Apply (b) with I = ℕ. The closure of the image of the diagonal is a family of distinguished subspaces of the same module.

*Needs:* ContinuousRankLatticesAndFiltrations §§10.1, 11.2, 11.3, 11.5, 11.6; Mathlib `ULift.moduleEquiv`.

(AAC26, SS/MeasuredSystems/LenEq.lean: its final existence theorem, the realisation of 6.6, takes R, T and the realising system all in the lowest universe.) The statement for arbitrary universes is this roadmap's.

### Examples

Multiples of dimension as length functions; −dim as a non-example; generic solutions for k without rows and for k = (1); the universal system of a point as a least system.

### Dependencies

5.1 uses ContinuousRankLatticesAndFiltrations §§9.1, 9.2 and 10.1. 5.2 uses 1.1. 5.3 uses 1.3, 5.2 and ContinuousRankLatticesAndFiltrations §§9.1 and 9.4. 5.4 uses ContinuousRankLatticesAndFiltrations §§10.1, 11.2, 11.3, 11.5 and 11.6.

## Layer 6: One-sided labelled functionals

### 6.1 One-sided labelled functionals

Let T be a preorder. A one-sided labelled functional on T over R assigns a real number N(a, t) to every labelling a : ι → T and every κ × ι matrix t, subject to five axioms:

- (zero) N(a, 0) = 0;
- (row) N(a, st) ≤ N(a, t) for every μ × κ matrix s;
- (col) N(a, st) ≤ N(b, s) whenever t is label-increasing from a to b : κ → T and s is a μ × κ matrix;
- (diag) N(a ⊔ a′, diag(t, t′)) ≤ N(a, t) + N(a′, t′);
- (tri) N(a, t) + N(a′, t′) ≤ N(a ⊔ a′, [[t, w], [0, t′]]) for every κ × ι′ matrix w, where t′ is κ′ × ι′.

Lean: `IsOneSidedFunctional`, whose fields are the five axioms.

The API:

- N vanishes when ι or κ is empty;
- pull-back: for a monotone g : T′ → T, (a, t) ↦ N(g∘a, t) is a one-sided functional on T′;
- sums and nonnegative multiples of one-sided functionals are one-sided functionals.

*Needs:* 1.1; Mathlib `Matrix.fromBlocks`, `Matrix.fromRows`.

**Checks.**

- N ≡ 0 is a one-sided functional on every preorder.
- *The direction of the label condition in (col) matters.* On T = {0 < 1} over a field, rank of the columns labelled 1 is a one-sided functional (6.3, with U(0) = 0 and U(1) = K). For t = (1), s = (1), a = (0) and b = (1), (col) reads 0 ≤ 1. With a and b exchanged it would read 1 ≤ 0, and indeed t is not label-increasing from (1) to (0).

(AAC26, SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean.)

### 6.2 Elementary laws

Let N be a one-sided functional on T.

- N ≥ 0, and (diag) is an equality.
- *Reindexing.* Let e : ι′ → ι satisfy a′_i′ ≤ a_e(i′), and let f : κ′ → κ be any map. Then N(a′, m′) ≤ N(a, m) for the reindexed matrix m′. Equality holds for bijections e and f with a′ = a∘e.
- *Subadditivity.* N(a, t + t′) ≤ N(a, t) + N(a, t′).
- *Entry bound.* N(a, t) ≤ Σ N((a_i), (1)), the sum over the (k, i) with t_ki ≠ 0.
- *Monotonicity in the labels.* N(a′, t) ≤ N(a, t) when a′ ≤ a pointwise.

Route:

- N ≥ 0 is (row) with s = 0. Equality in (diag) is (tri) with w = 0.
- Reindexing: m′ = S_f·m·S_eᵀ. Apply (row) to S_f and (col) to S_eᵀ, which is label-increasing from a′ to a (1.1). For bijections, apply this to the inverses as well.
- Subadditivity: t + t′ = [1 1]·diag(t, t′)·[1; 1], and [1; 1] is label-increasing from a to a ⊔ a.
- Entry bound: x·E_ki is the column x·e_k times (1) times the row e_iᵀ, and e_iᵀ is label-increasing from a to (a_i). Apply (row) and (col), then subadditivity.
- Monotonicity: the identity is label-increasing from a′ to a.

*Needs:* 1.1, 6.1.

**Checks.**

- *One label, N((1)) = 0.* On a point, N((1)) = 0 forces N ≡ 0 by the entry bound.
- The entry bound is not an equality: over a field, rank of the 2 × 2 matrix J is 1, while the bound is 4.

(AAC26, SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, for the axioms, and TFR/Reindex2.lean, for reindexing along the labellings b∘f and a∘e, subadditivity and the entry bound of two-sided functionals over ℚ.) The one-sided forms are this roadmap's, by the route above.

### 6.3 Ranks of column spans

Let M be a measured system over R with rel(W, 0) < ∞, for instance a finite-mass system, and U : T → Sub_M(1) a monotone map. Put rank(A) = rel(A, 0). Then rank is finite on every Sub(κ), and N(a, t) = rank(t[U∘a]) is a one-sided labelled functional on T, with N((x), (1)) = rank(U(x)). No greatest element is needed, and completeness and strictness are not used. Lean: `isOneSidedFunctional_rank_colSpan`.

Route:

- *Finiteness.* Rank–nullity, rel(A, 0) = rel(tA, 0) + rel(A ∩ ker t, 0), holds in every measured system (ContinuousRankLatticesAndFiltrations §10.2). For the two coordinate projections of W^(κ ⊔ κ′) it gives rank(A ⊕ B) = rank(A) + rank(B), and hence rank(W^κ) = card(κ)·rel(W, 0). As rel is increasing in its first argument (10.1), rank(A) ≤ card(κ)·rel(W, 0) < ∞ for A ∈ Sub(κ).
- (zero): the zero span has rank rel(0, 0) = 0.
- (row): (st)[U∘a] = s(t[U∘a]), and images do not increase rank, by rank–nullity.
- (col): t[U∘a] ⊆ 1[U∘b] when t is label-increasing from a to b (1.3), so (st)[U∘a] ⊆ s[U∘b].
- (diag) holds with equality: the span of diag(t, t′) is the direct sum of the two spans (1.3), and rank is additive on direct sums.
- (tri): apply rank–nullity to the projection onto the last κ′ coordinates. It maps the span onto t′[U∘a′], and its kernel meets the span in a subspace containing t[U∘a] ⊕ 0.

*Needs:* 1.1, 1.3, 6.1; ContinuousRankLatticesAndFiltrations §§10.1, 10.2.

**Checks.**

- *Empty index sets.* t[U∘a] = 0 when ι or κ is empty, and N vanishes there by (zero).
- For the field system of K with U ≡ K on a point, N is rank over K.
- On T = {0 < 1} in the field system of K, with U(0) = 0 and U(1) = K, N(a, t) is the rank of the columns of t labelled 1.
- *Finite mass is what makes ranks real.* In the measured system K[x] with every subspace distinguished and rel(A, B) = dim(A/(A ∩ B)), of infinite mass, U ≡ W on a point gives rank(1[U]) = ∞, which no one-sided functional takes. The constant U ≡ K[x]_(<d), the polynomials of degree below d, still gives N = d·rank over K, so the hypothesis rel(W, 0) < ∞ is sufficient and not necessary.

(AAC26, SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean, which states the row labels of 6.7 and the realisation of 6.6, of which 6.3 is the converse.) The statement of 6.3 is this roadmap's, by the route above.

### 6.4 One label: Sylvester rank functions and fields

Let T be a point, and write N(t) for N(a, t).

- (a) The axioms read: N(0) = 0, N(st) ≤ min(N(s), N(t)), N(diag(t, t′)) = N(t) + N(t′) and N([[t, w], [0, t′]]) ≥ N(t) + N(t′). With N((1)) = 1, these are the Sylvester matrix rank functions of the commutative ring R (Li21, Definition 2.2). Every nonnegative multiple of one is a one-label functional.
- (b) Over a field K, N(t) = N((1))·rank(t) for every one-label functional N. Lean: `IsOneSidedFunctional.eq_mul_rank`, with the one-point type as T.
- (c) For every ring homomorphism f : R → K to a field, t ↦ rank of the matrix t mapped by f (Mathlib `Matrix.map`) is a one-label functional with N((1)) = 1. Over ℤ, rank over ℚ and rank over 𝔽_p of the reduction modulo p are two different ones.

Route:

- (a) Every matrix is label-increasing on a point (1.1). So N(st) ≤ N(s) is (col), and N(st) ≤ N(t) is (row).
- (b) Let t have rank r. By Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`, applied in both directions, t = U′·1_r·U and 1_r = V′·t·V for some matrices. So N(t) = N(1_r) by (row) and (col). N(1_r) = r·N((1)) by equality in (diag) (6.2), and N(1_0) = 0 by (zero).
- (c) K, with every subspace of every K^ι distinguished and rel(A, B) = dim(A/(A ∩ B)), is a finite-mass system of mass 1 over R through f. Apply 6.3 with U ≡ K. Then rank_ℚ((p)) = 1 and rank_(𝔽_p)((p)) = 0.

*Needs:* 1.1, 6.1, 6.2, 6.3; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `Matrix.rank`, `Matrix.map`; Tau Ceti `Matrix.rank_le_iff_exists_mul_mul_eq`.

**Checks.**

- *Over a ring that is not a field, (b) fails.* Over ℤ, rank_ℚ((2)) = 1 and rank_(𝔽_2)((2)) = 0, though both functionals take the value 1 at (1).
- Over a field, Mathlib `Matrix.exists_rank_normal_form` gives the same conclusion for square matrices. Invertible V and U bring t to diag(1_r, 0) up to a permutation of rows and columns, and N is unchanged by invertible factors.
- Over the zero ring, (1) = 0 and every one-label functional vanishes.

(AAC26, SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, for the axioms read in (a).) (b) and (c) are this roadmap's, by the route above. Classical comparison: Malcolmson's correspondence between Sylvester matrix rank functions and Sylvester module rank functions (Li21, Theorem 2.4). With one label, 6.6 realises a normalised functional by a finite-mass system of mass 1 instead; no statement here uses the comparison.

### 6.5 The length of a functional on the universal system

Let T have a greatest element ⊤, N a one-sided functional on T, and G, V and X as in 5.2–5.3. Put ℓ(X(a, k, p)) = N(a, [k; p]) − N(a, k). Then:

- ℓ is well defined: it depends only on the subspace X(a, k, p);
- ℓ is monotone, and ℓ(X) = ℓ(X ∩ ker t) + ℓ(tX) for every matrix t;
- by 5.1, the universal system is a measured system with rel(X, 0) = ℓ(X);
- ℓ(G) = N((⊤), (1)), and ℓ(t[V∘a]) = N(a, t).

Route:

- *Monotonicity.* Let X(a, k, p) ⊆ X(a′, k′, p′), and take y generic for (a, k) (5.2). Then py = p′z for some z with z_j′ ∈ V_(a′_j′) and k′z = 0. Applied to k′z = 0·y and p′z = py, 5.2 gives θ, label-increasing from a to a′, with k′θ = lk and p′θ = p + l′k.
- By (tri), N(a, [k; p]) + N(a′, k′) ≤ N(a ⊔ a′, Δ). Here Δ is the block-triangular matrix with diagonal blocks [k; p] and k′ and corner [0; p′].
- Let D = diag(k, [k′; p′])·[[1, 0], [θ, 1]] = [[k, 0], [lk, k′], [p + l′k, p′]]. Subtract l, respectively l′, times the first row block from the second, respectively the third. Up to the order of rows this gives Δ, so N(Δ) ≤ N(D) by (row).
- [[1, 0], [θ, 1]] is label-increasing from a ⊔ a′ to itself. So N(D) ≤ N(a ⊔ a′, diag(k, [k′; p′])) by (col), and (diag) bounds this by N(a, k) + N(a′, [k′; p′]).
- Hence ℓ(a, k, p) ≤ ℓ(a′, k′, p′). Applied in both directions to equal subspaces, this shows that ℓ is well defined.
- *Length identity.* X ∩ ker t = X(a, [k; tp], p) and tX = X(a, k, tp). Also N(a, [k; tp; p]) = N(a, [k; p]) by (row) in both directions.
- G = X((⊤), k₀, (1)) for k₀ without rows, and N(a, k₀) = 0 by (zero).

*Needs:* 5.1, 5.2, 5.3, 6.1, 6.2.

**Checks.**

- For R = K a field, T a point and N = rank, X(a, k, p) depends only on the subspace S = p(ker k) of K^ι, since G is a free K-module. Then ℓ(X) = rank([k; p]) − rank(k) = dim S. So the universal system has the lattices of the field system of K, with ℓ(G) = 1, although G is infinite-dimensional (5.2, Checks).
- ℓ(X(a, k, 0)) = N(a, [k; 0]) − N(a, k) = 0, matching X(a, k, 0) = 0.

(AAC26, SS/MeasuredSystems/LenEq.lean, SS/MeasuredSystems/GeneralPosition.lean, SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean.)

### 6.6 Realisation by finite-mass systems

Let T be a preorder with a greatest element ⊤, and N a one-sided labelled functional on T over R. Then there are:

- a finite-mass system M over R, whose module lies in the larger of the universes of R and T;
- a monotone map U : T → Sub_M(1) with U(⊤) = W;

such that rank(t[U∘a]) = N(a, t) for all ι, κ, a and t. The mass of M is N((⊤), (1)). With 6.3, the one-sided functionals on T are exactly the functions rank(t[U∘a]) of such pairs (M, U). Lean: `IsOneSidedFunctional.exists_rank_colSpan_eq`.

Route:

- Completion (ContinuousRankLatticesAndFiltrations §11.6) gives a rel-preserving morphism φ from the measured universal system of 6.5 into a strict complete measured system. By 5.4(c) its module can be taken in the larger of the universes of R and G, which is that of R and T (5.2).
- There rel(W, 0) = ℓ(G) < ∞, so it is a finite-mass system, and rank(φX) = ℓ(X).
- Put U(τ) = φ(V_τ). Morphisms preserve order, column spans (1.3) and W, so U is monotone and U(⊤) = W.
- t[U∘a] = φ(t[V∘a]) has rank ℓ(t[V∘a]) = N(a, t).

*Needs:* 1.3, 5.2, 5.4, 6.1, 6.3, 6.5; ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.6.

**Checks.**

- *One label over a field.* For N = c·rank with c > 0, the system of all subspaces of the K^ι with rank c·dim, of mass c, realises N. For c = 0 the zero system does; strictness needs c > 0 for the former.
- *The greatest element is needed for finite mass.* On ℕ ordered by equality, over a field K, let N(a, t) = Σ_n n·rank(t_n), where t_n consists of the columns of t labelled n.
  - This satisfies the five axioms. For (col), when t is label-increasing from a to b, the columns of st labelled n are combinations of the columns of s labelled n.
  - A realisation would need rank(U(n)) = N((n), (1)) = n for every n, in a system of finite mass.

  8.4 realises N in relative form.

(AAC26, SS/MeasuredSystems/LenEq.lean, SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean.)

### 6.7 Row labels

Let T be a preorder. A labelled rank functional with row labels on T over R assigns rk(b, a, t) ≥ 0 to every κ × ι matrix t, with labellings b : κ → T of its rows and a : ι → T of its columns. It is subject to three axioms:

- rk(b, a, 0) = 0;
- rk(c, a, st) ≤ rk(c, b, s) and rk(c, a, st) ≤ rk(b, a, t), whenever t is label-increasing from a to b and s from b to c;
- rk(b ⊔ b′, a ⊔ a′, diag(t, t′)) = rk(b, a, t) + rk(b′, a′, t′) ≤ rk(b ⊔ b′, a ⊔ a′, [[t, w], [0, t′]]), whenever t, t′ and w are label-increasing from a to b, from a′ to b′ and from a′ to b.

If T has a greatest element ⊤, then N(a, t) = rk(⊤, a, t), with ⊤ labelling every row, is a one-sided functional. So 6.6 gives M and U with rank(t[U∘a]) = rk(⊤, a, t). Nothing is asserted about rk(b, a, t) for other b, and the axioms constrain rk only on label-increasing matrices.

Route: every matrix is label-increasing into a labelling by ⊤ (1.1). So each axiom of 6.1 is an instance of an axiom here.

*Needs:* 1.1, 6.1, 6.6.

**Checks.**

- For every finite-mass M and monotone U, rk(b, a, t) = rank(t[U∘a]), which ignores b, satisfies the three axioms (6.3).
- On a point, a labelled rank functional with row labels is a one-label functional (6.4).

(AAC26, SS/FiniteMassSystems/PreorderMatrixRankBoundElimLamData.lean.)

### Examples

Rank over ℚ and over 𝔽_p on integer matrices; c·rank over a field and its realisation; the columns labelled 1 on {0 < 1}; Σ_n n·rank(t_n) on ℕ ordered by equality.

### Dependencies

6.1 uses 1.1. 6.2 uses 1.1 and 6.1. 6.3 uses 1.1, 1.3, 6.1 and ContinuousRankLatticesAndFiltrations §§10.1–10.2. 6.4 uses 1.1, 6.1–6.3 and ContinuousRankLatticesAndFiltrations §10.1. 6.5 uses 5.1–5.3 and 6.1–6.2. 6.6 uses 1.3, 5.2, 5.4, 6.1, 6.3, 6.5 and ContinuousRankLatticesAndFiltrations §§9.3, 10.1 and 11.6. 6.7 uses 1.1, 6.1 and 6.6. Some Checks use sections that the statements and routes do not need: the second Check of 6.1 uses 6.3, the second Check of 6.6 points ahead to 8.4, and the Checks of 6.7 use 6.3 and 6.4.

## Layer 7: Two-sided functionals and tags

### 7.1 Two-sided functionals

Let P and Q be preorders, of column labels and of row labels. A two-sided functional on (P, Q) over R assigns N(b, a, m) ∈ [0, ∞) to all labellings b : κ → Q and a : ι → P and all κ × ι matrices m. It is subject to four axioms:

- (zero) N(b, a, 0) = 0;
- (col) N(b, a′, tq) ≤ N(b, a, t) for every ι × ι′ matrix q label-increasing from a′ to a;
- (row) N(b′, a, pt) ≤ N(b, a, t) for every κ′ × κ matrix p label-increasing from b to b′;
- (block) N(b ⊔ b′, a ⊔ a′, diag(t, t′)) = N(b, a, t) + N(b′, a′, t′) ≤ N(b ⊔ b′, a ⊔ a′, [[t, w], [0, t′]]) for every matrix w of the right size, with no condition on labels.

Lean: `IsTwoSidedFunctional`, whose fields are the four axioms, with (block) split into its equality and its inequality.

The API:

- N vanishes when ι or κ is empty;
- sums and nonnegative multiples of two-sided functionals are two-sided functionals.

*Needs:* 1.1; Mathlib `Matrix.fromBlocks`.

**Checks.**

- With P and Q points and a ring homomorphism R → K to a field, rank over K is a two-sided functional. This uses ranks of products (Mathlib `Matrix.rank_mul_le`), of block-diagonal matrices (Tau Ceti `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`) and of block-triangular ones (6.4(c)).
- Every two-sided functional on (T, T) is a labelled rank functional with row labels (6.7). (col) and (row) give the two halves of the product law.

(AAC26, TFR/TagPreorder.lean.)

### 7.2 Elementary laws

Let N be a two-sided functional on (P, Q).

- *Reindexing.* Let e : ι′ → ι and f : κ′ → κ satisfy a′_i′ ≤ a_e(i′) and b_f(k′) ≤ b′_k′. Then N(b′, a′, m′) ≤ N(b, a, m) for the reindexed matrix m′. Equality holds when e and f are bijections, a′ = a∘e and b′ = b∘f.
- *Subadditivity.* N(b, a, m + m′) ≤ N(b, a, m) + N(b, a, m′).
- *Entry bound.* N(b, a, m) ≤ Σ_k Σ_i N((b_k), (a_i), (1)).
- *Pull-back.* For monotone g : P′ → P and h : Q′ → Q, (b, a, m) ↦ N(h∘b, g∘a, m) is a two-sided functional on (P′, Q′). In particular N restricts to subsets of P and Q.

Route:

- Reindexing: m′ = S_f·m·S_eᵀ. S_f is label-increasing from b to b′ and S_eᵀ from a′ to a, so (row) and (col) apply. For bijections, apply this to the inverses as well.
- Subadditivity: m + m′ = [1 1]·diag(m, m′)·[1; 1]. The outer factors join equal labels and are label-increasing, so (block) applies.
- Entry bound: x·E_ki is the column x·e_k times (1) times the row e_iᵀ. (row) and (col) give N(b, a, x·E_ki) ≤ N((b_k), (a_i), (1)); add over the entries.
- Pull-back: monotone maps keep the label conditions (1.1).

*Needs:* 1.1, 7.1.

**Checks.**

- *Subadditivity can be strict.* Over a field on points, rank((1)) + rank((−1)) = 2, while rank((1) + (−1)) = 0.
- Over a field on points, rank(J) = 1 for the 2 × 2 matrix J of ones, while the entry bound is 4.

(AAC26, TFR/Reindex2.lean and TFR/Reindex.lean, for reindexing along the labellings b∘f and a∘e, subadditivity and the entry bound, over ℚ; TFR/TagPreorder.lean, for the pull-back.) Reindexing under the inequalities a′_i′ ≤ a_e(i′) and b_f(k′) ≤ b′_k′ is this roadmap's, by the route above.

### 7.3 One-sided functionals as two-sided functionals

Let T be a preorder. N ↦ ((b, a, m) ↦ N(a, m)) is a bijection from the one-sided labelled functionals on T over R onto the two-sided functionals on (T, point) over R.

Route:

- With one row label, every matrix is label-increasing on rows. So the two-sided (row) is the one-sided (row), and the two-sided (col) is the one-sided (col).
- (block) is (diag) together with (tri), since equality in (diag) is (tri) with w = 0 (6.2).
- Values are ≥ 0 by 6.2.

*Needs:* 6.1, 6.2, 7.1.

**Checks.**

- The functional Σ_n n·rank(t_n) on ℕ ordered by equality (6.6, Checks) is a two-sided functional on (ℕ, point).
- On a point, both sides are the one-label functionals of 6.4.

(AAC26, TFR/TagPreorder.lean and SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean, for the two definitions.) The bijection is this roadmap's, by the route above.

### 7.4 Ultralimits

Let N_σ (σ ∈ S) be two-sided functionals on (P, Q) and 𝒰 an ultrafilter on S. Suppose that for all c ∈ P and d ∈ Q, the numbers N_σ((d), (c), (1)) are bounded on a member of 𝒰. Then N(b, a, m) = lim_𝒰 N_σ(b, a, m) exists for all arguments, and N is a two-sided functional on (P, Q).

Route:

- By the entry bound (7.2), for given arguments the values N_σ(b, a, m) lie in a fixed closed bounded interval for 𝒰-almost every σ. So the limit exists (Mathlib `isCompact_Icc`, `IsCompact.ultrafilter_le_nhds`).
- The axioms are equalities and non-strict inequalities between finitely many values, and they pass to the limit.

*Needs:* 7.1, 7.2; Mathlib `Ultrafilter`, `isCompact_Icc`, `IsCompact.ultrafilter_le_nhds`.

**Checks.**

- *Boundedness is needed.* Over a field on points, N_n = n·rank, with a nonprincipal ultrafilter on ℕ, has N_n((1)) = n and no limit in [0, ∞).
- For the principal ultrafilter at σ₀, the limit is N_(σ₀).

(AAC26, TFR/Reindex2.lean, TFR/Reindex.lean.)

### 7.5 Transposition

For a two-sided functional N on (P, Q), put N^T(b, a, m) = N(a, b, mᵀ) (Mathlib `Matrix.transpose`). Its column labels a lie in the opposite preorder of Q, and its row labels b in the opposite preorder of P. N^T is a two-sided functional on (Q^op, P^op).

Route:

- Transposition exchanges (col) and (row), and opposite orders keep their label conditions.
- For (block): the transpose of [[t, w], [0, t′]] is block lower-triangular. Exchanging the two row blocks and the two column blocks makes it [[t′ᵀ, wᵀ], [0, tᵀ]], a bijective reindexing as in 7.2.

*Needs:* 1.1, 7.1, 7.2; Mathlib `Matrix.transpose`, `OrderDual`.

**Checks.**

- Over a field on points, the transpose of rank is rank, by Mathlib `Matrix.rank_transpose`.
- *The opposite orders are needed.* Let P = {0 < 1}, Q a point, and N(b, a, m) the rank of the columns of m labelled 1, over a field (6.3, 7.3). Then N^T((1), a, (1)) = 1 and N^T((0), a, (1)) = 0. In the order of P, (1) is label-increasing from (0) to (1), so (row) on (Q, P) would require 1 ≤ 0. On (Q, P^op) the same matrix is not label-increasing.

(AAC26, TFR/TagPreorder.lean, which states transposition for tag functionals, composed with the negation of tags as in 7.6, and the comparison of the two block-triangular forms used for (block).) The statement on (Q^op, P^op) for all preorders is this roadmap's, by the route above.

### 7.6 Tags and the exponential shift law

For a set C, Tag(C) is C × ℝ with (c, h) ≤ (c′, h′) when c = c′ and h ≤ h′. Raising by u ∈ ℝ sends (c, h) to (c, h + u), and −(c, h) = (c, −h). A tag functional for (C, D) is a two-sided functional on (Tag(C), Tag(D)).

- A tag functional satisfies the exponential shift law if two conditions hold: raising every column label by u multiplies N by e^u; raising every row label by u multiplies N by e^(−u).
- For a tag functional N for (C, D), N′(b, a, m) = N(−a, −b, mᵀ), with b : κ → Tag(C) and a : ι → Tag(D), is a tag functional for (D, C). It satisfies the exponential shift law if N does.

Route:

- h ↦ −h is an order-reversing bijection of Tag(C). So 7.5 and the pull-back of 7.2 give N′.
- Raising the column labels of N′ by u lowers the row labels of N by u. Raising its row labels by u lowers the column labels of N by u. This gives the shift law.

*Needs:* 7.1, 7.2, 7.5.

**Checks.**

- *A tag functional with the shift law.* Take C and D points, so that Tag(C) = Tag(D) = ℝ, and a ring homomorphism R → K to a field.
  - Put N(b, a, m) = ∫∫ rank_K(m_(y,x))·e^(x−y) dx dy, where m_(y,x) keeps the rows with b_k < y and the columns with a_i ≥ x.
  - It is a tag functional with the shift law, and N((d), (c), (1)) = e^(c−d). For instance N((0), (0), (1)) = 1, N((0), (1), (1)) = e and N((1), (0), (1)) = e^(−1).
  - N′((d), (c), (1)) = N((−c), (−d), (1)) = e^(c−d). So N′ has the shift law with the same signs, not the inverse ones.
- *Without the shift law.* Rank over K, ignoring the labels, is a tag functional. Raising the column labels leaves rank((1)) = 1 unchanged, not multiplied by e^u.

(AAC26, TFR/TagPreorder.lean, for tags, the exponential shift law and N′; TFR/Reindex.lean, for the shift law of N′.)

### Examples

Rank on points; n·rank as an unbounded family; the columns labelled 1 on {0 < 1} and its transpose; the integral tag functional ∫∫ rank_K(m_(y,x))·e^(x−y) dx dy.

### Dependencies

7.1 uses 1.1. 7.2 uses 1.1 and 7.1. 7.3 uses 6.1–6.2 and 7.1. 7.4 uses 7.1–7.2. 7.5 uses 1.1 and 7.1–7.2. 7.6 uses 7.1, 7.2 and 7.5. Some Checks use earlier sections that the statements and routes do not need: those of 7.1 use 6.4(c) and 6.7, those of 7.3 use 6.4 and the second Check of 6.6, and the second Check of 7.5 uses 6.3 and 7.3.

## Layer 8: Realisation of two-sided functionals

### 8.1 The auxiliary preorder

Let P and Q be finite and N a two-sided functional on (P, Q).

- An auxiliary label is a pair τ = (v, π) of a row vector v ∈ R^P and a Q × P matrix π.
- τ ≤ τ′ if there are a P × P matrix f and a Q × Q matrix g, both label-increasing from the identity labelling to itself, with v′f = v and π′f = gπ.

This is a preorder Aux, with greatest element ⊤ = (1, 0), where 1 is the all-ones vector.

For τ : ι → Aux and a κ × ι matrix t, define two matrices:

- Π(τ) is the block-diagonal matrix with blocks π(τ_i), with rows ι × Q and columns ι × P;
- E(τ, t) has rows κ × Q, columns ι × P, and entry t_ki·v(τ_i)_c at ((k, s), (i, c)).

Rows (·, s) are labelled s and columns (·, c) are labelled c. Put L(τ, t) = N([Π(τ); E(τ, t)]) − N(Π(τ)), which is ≥ 0 by (row). Then L is a one-sided labelled functional on Aux.

Route:

- *Preorder.* Products of label-increasing matrices are label-increasing (1.1). For ⊤ take f = diag(v) and g = 0.
- *(zero).* E(τ, 0) = 0.
- *(row).* E(τ, st) is E(τ, t) multiplied on the left by the matrix with entry s_mk at ((m, d), (k, d)) for d ∈ Q and 0 elsewhere, which keeps labels.
- *(col).* Let t be label-increasing from τ to σ. For t_ki ≠ 0, choose witnesses (f^(ki), g^(ki)) of τ_i ≤ σ_k. Let F and G be the matrices with blocks t_ki·f^(ki) and t_ki·g^(ki). They are label-increasing, E(σ, s)·F = E(τ, st), and Π(σ)·F = G·Π(τ).
- *An exchange inequality.* For label-increasing f, g with p′f = gp, N([p; mf]) + N(p′) ≤ N(p) + N([p′; m]).
  - Bound the left side by N of the block-triangular matrix with diagonal blocks [p; mf] and p′ and corner [0; m].
  - Up to the order of rows, that matrix is obtained from diag(p, [p′; m])·[[1, 0], [f, 1]] = [[p, 0], [gp, p′], [mf, m]] by subtracting g times the first row block from the second.
  - (row), (col) and (block) give the bound.

  With p = Π(τ), p′ = Π(σ), m = E(σ, s), f = F and g = G, this is L(τ, st) ≤ L(σ, s).
- *Block laws.* Π(τ ⊔ τ′) = diag(Π(τ), Π(τ′)). After reordering rows and columns, the stacked matrix of (τ ⊔ τ′, [[t, w], [0, t′]]) is block upper-triangular, with diagonal blocks [Π(τ); E(τ, t)] and [Π(τ′); E(τ′, t′)] and corner [0; E(τ′, w)]. The corner vanishes for w = 0.

*Needs:* 1.1, 6.1, 7.1, 7.2.

**Checks.**

- For P and Q points and N = rank over a field, L(⊤, (1)) = rank((1)) − rank(0) = 1.
- If P is empty, E(τ, t) has no columns and L ≡ 0.

(AAC26, TFR/Length.lean, TFR/ElimBound.lean.)

### 8.2 Finite label sets

Let P and Q be finite and N a two-sided functional on (P, Q). There are a finite-mass system M over R, whose module lies in the largest of the universes of R, P and Q, and monotone maps U : P → Sub_M(1) and K : Q → Sub_M(1) with the following property. For all labellings a : ι → P and b : κ → Q, all κ × μ matrices p and all μ × ι matrices q,

rel(q[U∘a], {x ∈ W^μ : p_k·x ∈ K(b_k) for every k}) = N(b, a, pq),

where p_k·x = Σ_m p_km·x_m. The mass of M is N(id_Q, id_P, J), with J the Q × P matrix of ones. Lean: `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq`, with id_Q and id_P taken through bijections of Q and P with some {1, …, n} (Conventions).

Route:

- 6.6, applied to L on Aux (8.1), gives M and a monotone U′ : Aux → Sub_M(1) with rank(t[U′∘τ]) = L(τ, t). Aux, a set of pairs of a vector in R^P and a Q × P matrix, lies in the largest of the universes of R, P and Q, and by 6.6 so does the module of M.
- Put U(c) = U′(e_c, 0), with e_c the unit vector at c, and K(s) = U′(1, δ_s), with δ_s the Q × P matrix whose row s is all ones and whose other rows vanish.
- U and K are monotone: take witnesses f = E_c′c, g = 0 for c ≤ c′, and f = 1, g = E_s′s for s ≤ s′.
- *Key identity.* Write e_a = ((e_(a_i), 0))_i and σ_b = ((1, δ_(b_k)))_k. Then L(e_a ⊔ σ_b, [t 1]) = N(b, a, t) + L(σ_b, 1).
  - Π(e_a) = 0. Let X be the stacked matrix of (e_a ⊔ σ_b, [t 1]), and Y = diag(t, [Π(σ_b); E(σ_b, 1)]). Rows are labelled by b and then by Q, columns by a and then by P. It suffices to show N(X) = N(Y).
  - From Y to X, three label-increasing steps: add t_ki times the column (k, a_i) to the column i, for every k; place the column i at (i, a_i), beside zero columns; subtract the row k of t from the Π-row (k, b_k), both labelled b_k.
  - From X back to Y: subtract t_ki times the column (k, a_i) from the column (i, a_i), for every k. Take for the row k of t the E-row (k, b_k) minus the Π-row (k, b_k). Take for the Π-row (k, s) of Y the E-row (k, s) if s = b_k, and 0 otherwise.
  - Each step is a label-increasing row or column operation, so (row) and (col) give N(X) = N(Y). (block) splits N(Y).
- *The formula.* By axiom (iv) of ContinuousRankLatticesAndFiltrations §10.1, the left side is rel(pq[U∘a] + 1[K∘b], 1[K∘b]). By the block identities of 1.3, this equals rank([pq 1][U′∘(e_a ⊔ σ_b)]) − rank(1[U′∘σ_b]). That is L(e_a ⊔ σ_b, [pq 1]) − L(σ_b, 1) = N(b, a, pq).
- *The mass.* The mass is L((⊤), (1)) = N([0; J]) = N(id_Q, id_P, J).

*Needs:* 1.3, 6.6, 7.1, 7.2, 8.1; ContinuousRankLatticesAndFiltrations §§10.1, 10.2.

**Checks.**

- *One coordinate.* Take μ a point, q the 1 × ι row of ones and p the κ × 1 column of ones. The formula reads rel(Σ_i U(a_i), ⋂_k K(b_k)) = N(b, a, J). In particular rel(U(c), K(d)) = N((d), (c), (1)).
- For P or Q empty, the mass is 0 and M is the zero system.
- For P and Q points and N = rank over a field, the mass is rank((1)) = 1.

(AAC26, TFR/Matrix.lean, TFR/TagPreorder.lean.)

### 8.3 Realisation for arbitrary labels

Let N be a two-sided functional on preorders (P, Q) over R. Then there are:

- a complete strict measured system M over R, whose module lies in the largest of the universes of R, P and Q;
- monotone maps U : P → Sub_M(1) and K : Q → Sub_M(1);

such that, for all labellings a : ι → P and b : κ → Q, all κ × μ matrices p and all μ × ι matrices q,

rel(q[U∘a], {x ∈ W^μ : p_k·x ∈ K(b_k) for every k}) = N(b, a, pq).

The second argument is p⁻¹(1[K∘b]). By axiom (iv) of ContinuousRankLatticesAndFiltrations §10.1, the left side equals rel(pq[U∘a] + 1[K∘b], 1[K∘b]), so it depends only on pq.

Conversely, let M be a measured system and U : P → Sub(1), K : Q → Sub(1) monotone maps with rel(U(c), K(d)) < ∞ for all c and d. Then every rel(m[U∘a], 1[K∘b]) is finite, and N(b, a, m) = rel(m[U∘a], 1[K∘b]) is a two-sided functional on (P, Q).

Lean: `IsTwoSidedFunctional.exists_rel_colSpan_eq` for the existence, and `isTwoSidedFunctional_rel_colSpan` for the converse.

Route, existence:

- Let I be the set of pairs (P_j, Q_j) of finite subsets of P and Q, ordered componentwise. Let 𝒰 be an ultrafilter on I containing every set {j : j ≥ j₀} (Mathlib `Ultrafilter.of` of `Filter.atTop`).
- For j ∈ I, take the realisation (M_j, U_j, K_j) of 8.2 of the restriction of N to (P_j, Q_j) (7.2). Extend U_j by 0 outside P_j and K_j by W outside Q_j. By 8.2 the modules of all M_j lie in the largest of the universes of R, P and Q, so their product is formed in that universe.
- Every M_j is complete, so the hypothesis of ContinuousRankLatticesAndFiltrations §11.5 holds, with the family {I}. 11.5(a) makes the product system a complete measured system with rel the 𝒰-limit, and 11.3 gives a surjective morphism φ onto a strict complete quotient that preserves rel. I lies in the larger of the universes of P and Q, so by 5.4(b) the quotient can be taken with its module in the largest of the universes of R, P and Q.
- Put U(c) = φ(∏_j U_j(c)) and K(d) = φ(∏_j K_j(d)).
- The operations of the product system are coordinatewise, and φ commutes with them (1.3, ContinuousRankLatticesAndFiltrations §9.3). So for given a, b, p and q, the left side is the 𝒰-limit of its values in the M_j. These equal N(b, a, pq) on the member {j : P_j ⊇ a(ι) and Q_j ⊇ b(κ)} of 𝒰.
- If c ≤ c′, then U_j(c) ⊆ U_j(c′) on a member of 𝒰. So rel(U(c), U(c′)) = 0, and U(c) ⊆ U(c′) by strictness. Likewise for K.

Route, converse: put D = 1[K∘b].

- *(zero)* and *(col)*: rel(0, D) = 0. For q label-increasing from a′ to a, (tq)[U∘a′] ⊆ t[U∘a] (1.3), and rel is monotone in its first argument.
- *(row)*: for p label-increasing from b to b′, p(1[K∘b]) ⊆ 1[K∘b′]. So rel(pA, 1[K∘b′]) ≤ rel(pA, pD) ≤ rel(A, D) (ContinuousRankLatticesAndFiltrations §10.1).
- *(block), diagonal.* rel(A ⊕ A′, D ⊕ D′) = rel(A, D) + rel(A′, D′). Apply (iii) along D ⊕ D′ ⊆ (A + D) ⊕ D′ ⊆ (A + D) ⊕ (A′ + D′). Apply (iv) to the inclusions of the two blocks.
- *(block), triangular.* Let S be the span of [[t, w], [0, t′]] and π₂ the projection onto the second row block. Apply (iii) along D ⊕ D′ ⊆ (S + D ⊕ D′) ∩ π₂⁻¹D′ ⊆ S + D ⊕ D′.
  - The upper step is rel(π₂S + D′, D′) = rel(t′[U∘a′], D′), by (ii) and (iv).
  - The lower step is at least rel(t[U∘a] ⊕ 0, D ⊕ D′) = rel(t[U∘a], D).
- *Finiteness.* rel(A + A′, D) ≤ rel(A, D) + rel(A′, D) and rel(A, D₁ ∩ D₂) ≤ rel(A, D₁) + rel(A, D₂). With (iv) these give N(b, a, m) ≤ Σ_k Σ_i rel(U(a_i), K(b_k)) < ∞.

*Needs:* 1.3, 5.4, 7.1, 7.2, 8.2; ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.3, 11.5; Mathlib `Ultrafilter`, `Ultrafilter.of`, `Filter.atTop`.

**Checks.**

- For P and Q points and N = rank over a field K, W = K with all subspaces, U = W and K = 0 realise N. Indeed rel(qK^ι, ker p) = dim(qK^ι/(qK^ι ∩ ker p)) = rank(pq).
- *Empty index sets.* For κ empty the second argument is W^μ and both sides vanish. For μ empty, q[U∘a] = 0 and pq = 0.
- *The converse needs finiteness.* In the measured system K[x] of infinite mass, with every subspace distinguished, U = W and K = 0 give rel(W, 0) = ∞, which is not a value of a two-sided functional.

(AAC26, TFR/HcolsMatrix.lean, TFR/MvPolynomialIdentity.lean, SS/FiniteMassSystems/AppUltrafilter.lean, for the existence.) The converse is this roadmap's, by the route above. Classical comparison: bivariant Sylvester module rank functions (Li21, Definition 3.1, Theorem 3.3).

### 8.4 Relative realisation of one-sided functionals

Let T be any preorder and N a one-sided labelled functional on T over R. There are a complete strict measured system M, a monotone U : T → Sub_M(1) and K ∈ Sub_M(1) with rel(t[U∘a], K^κ) = N(a, t) for all labellings a : ι → T and κ × ι matrices t. When T has a greatest element, 6.6 gives K = 0 and finite mass.

Route: by 7.3, N is a two-sided functional on (T, point). Apply 8.3 with p = 1 and q = t; then p⁻¹(1[K∘b]) = K^κ.

*Needs:* 1.3, 6.1, 7.3, 8.3; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- The functional Σ_n n·rank(t_n) on ℕ ordered by equality (6.6, Checks) is realised here, with rel(U(n), K) = n. These values are unbounded, so M does not have finite mass.
- For rank over a field on a point, W = K, U = W and K = 0 realise N.

(AAC26, TFR/HcolsMatrix.lean, for the two-sided realisation applied.) The one-sided statement is this roadmap's, by the route above.

### Examples

Rank on points realised by the field system; the one-coordinate formula rel(U(c), K(d)) = N((d), (c), (1)); K[x] as a measured system outside the converse; the relative realisation on ℕ ordered by equality.

### Dependencies

8.1 uses 1.1, 6.1 and 7.1–7.2. 8.2 uses 1.3, 6.6, 7.1–7.2, 8.1 and ContinuousRankLatticesAndFiltrations §§10.1–10.2. 8.3 uses 1.3, 5.4, 7.1, 7.2, 8.2 and ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.3 and 11.5. 8.4 uses 1.3, 6.1, 7.3, 8.3 and ContinuousRankLatticesAndFiltrations §10.1. The closing remark of the statement of 8.4 uses 6.6, and its first Check uses the second Check of 6.6.

## Layer 9: Shift-preorder functionals

### 9.1 Shift-preorder functionals

Let T be a preorder. A shift-preorder functional on T over R consists of three pieces of data:

- a base tag o ∈ T;
- maps sh_ϑ : T → T, for ϑ ∈ ℝ;
- real numbers r_φ(v, l), for φ ∈ ℝ, ρ × κ matrices v over R and labellings l : κ → T.

Write o_φ = sh_(−φ)(o). For all tags, reals and matrices, the data satisfy twelve axioms.

- (s1) Each sh_ϑ is monotone.
- (s2) sh_σ(sh_ϑ(x)) and sh_(ϑ+σ)(x) are equivalent: each is ≤ the other.
- (s3) sh_0(x) ≤ x.
- (s4) x ≤ sh_ϑ(x) for ϑ ≥ 0.
- (r1) r_φ(v, l) = 0 if κ is empty.
- (r2) r_φ′([v 1], l ⊔ c_φ) = r_φ(v, l) + card(ρ)·(φ′ − φ) for φ ≤ φ′. Here c_φ labels each of the ρ new columns by o_φ.
- (r3) r_(φ−ϑ)(v, sh_ϑ∘l) = r_φ(v, l).
- (r4) r_φ(diag(v, v′), l ⊔ l′) = r_φ(v, l) + r_φ(v′, l′).
- (r5) r_φ(vq, l′) ≤ r_φ(v, l) for every κ × κ′ matrix q label-increasing from l′ to l.
- (r6) r_φ(pv, l) ≤ r_φ(v, l) for every matrix p with ρ columns.
- (r7) r_φ(v, l) + r_φ(v′, l′) ≤ r_φ([[v, w], [0, v′]], l ⊔ l′) for every matrix w of the right size.
- (r8) r_φ((1), (x)) → 0 as φ → −∞, for every tag x.

R = ℤ is the instance the planned consumers use. Lean: `IsShiftPreorderFunctional`, whose fields are the twelve axioms, with (s2) split into its two inequalities.

*Needs:* 1.1; Mathlib `Filter.Tendsto`, `Filter.atBot`.

**Checks.**

- *A shift-preorder functional on ℝ.* Take T = ℝ, o = 0 and sh_ϑ(x) = x + ϑ, so that o_φ = −φ. Let f : R → K be a ring homomorphism to a field. Put r_φ(v, l) = ∫ from −∞ to φ of rank_K(v_x) dx, where v_x keeps the columns v_i with l_i + x ≥ 0.
  - The integrand vanishes for x below every −l_i.
  - (r1), (r4), (r6) and (r7) hold for every x by the laws of rank (6.4(c)). For (r5), the kept columns of vq are combinations of kept columns of v.
  - (r3) is the substitution x ↦ x + ϑ.
  - For (r2), the identity columns are kept exactly for x ≥ φ. There [v_x 1] has rank card(ρ).
  - r_φ((1), (x₀)) = max(0, φ + x₀). For instance r_1((1), (0)) = 1 and r_(−1)((1), (0)) = 0, and (r8) holds.
- *The sign in o_φ.* In the same example, labelling the new columns of (r2) by sh_φ(o) = φ instead of o_φ = −φ would give r_φ′((1), (φ)) = max(0, φ′ + φ). For φ = 1 and φ′ = 2 this is 3, not φ′ − φ = 1.

(AAC26, TFR/ShiftPreorder.lean.)

### 9.2 Elementary laws

Let (o, sh, r) be a shift-preorder functional on T.

- r_φ(v, l) ≥ 0 and r_φ(0, l) = 0.
- Let f : κ′ → κ satisfy l′_j ≤ l_f(j) for all j, and let v_f have the columns v_f(j). Then r_φ(v_f, l′) ≤ r_φ(v, l). If f is onto, r_φ(v_f, l∘f) = r_φ(v, l).
- Labellings by equivalent tags give equal values.
- o_φ′ ≤ o_φ for φ ≤ φ′.

Route:

- (r5) with κ′ empty and (r1) give r ≥ 0.
- Take v the matrix with ρ rows and no columns, and q the matrix with no rows and κ columns. Then (r5) gives r_φ(0, l) ≤ 0.
- v_f = v·S_fᵀ, and S_fᵀ is label-increasing from l′ to l, so (r5) applies. If f is onto with right inverse g, then (v_f)_g = v and (l∘f)∘g = l, which gives the reverse inequality.
- For equivalent labellings, use (r5) with q the identity in both directions.
- o_φ′ ≤ sh_(φ′−φ)(o_φ′) by (s4), and this is ≤ o_φ by (s2).

*Needs:* 1.1, 9.1.

**Checks.**

- *No functional when two levels are equivalent.* Suppose o_φ and o_φ″ are equivalent for some φ < φ″, as in a one-point preorder. Take κ empty and ρ a point in (r2). For φ′ ≥ φ″ it gives r_φ′((1), (o_φ)) = φ′ − φ and r_φ′((1), (o_φ″)) = φ′ − φ″. These are equal by the third law, a contradiction.
- In the example of 9.1, o_φ = −φ decreases in φ, as the last law requires.

(AAC26, TFR/Below.lean, TFR/ShiftPreorder.lean, for the first two laws.) The last two laws are this roadmap's, by the route above.

### 9.3 Level realisation

Let (o, sh, r) be a shift-preorder functional on T over R. For every finite set 𝓛 of tags and every real n, there are a finite-mass system M over R, whose module lies in the larger of the universes of R and T, and a monotone U : T → Sub_M(1) with two properties:

- rank(v[U∘l]) = r_n(v, l) whenever 𝓛 is nonempty and each l_i lies below an element of 𝓛;
- rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) whenever φ ≤ n and o_φ and every l_i lie below elements of 𝓛.

The second property with o_φ ∈ 𝓛 and every l_i ∈ 𝓛 is a special case.

Route:

- Adjoin a greatest element ⊤ to T (Mathlib `WithTop`). For a label x and m ∈ 𝓛, let β(x, m) = x if x lies below an element of 𝓛, and β(x, m) = m otherwise.
- For a : ι → T ∪ {⊤} and a κ × ι matrix t, let N(a, t) = r_n(t̃, ã). Here t̃, a κ × (ι × 𝓛) matrix, repeats each column of t once for every m ∈ 𝓛, and ã labels the column (i, m) by β(a_i, m).
- N is a one-sided functional on T ∪ {⊤}:
  - (zero) and N ≥ 0 hold by 9.2;
  - (row) holds by (r6), since the repetition of st is s·t̃;
  - (col) holds by (r5). Let t be label-increasing from a to b. For t_ki ≠ 0 and each m there is m′ with β(a_i, m) ≤ β(b_k, m′): take m′ = m if b_k lies below 𝓛 or a_i does not, and otherwise m′ an element of 𝓛 above a_i. The matrix with entry t_ki at ((k, m′), (i, m)) for this choice, and 0 elsewhere, is label-increasing and carries s̃ to the repetition of st.
  - (diag) and (tri) hold by (r4) and (r7), after a bijective reordering of columns (9.2).
- 6.6 gives M and a monotone U on T ∪ {⊤}; restrict U to T. T ∪ {⊤} lies in the universe of T, so by 6.6 the module of M lies in the larger of the universes of R and T.
- *First property.* If 𝓛 is nonempty and every l_i lies below 𝓛, then β(l_i, m) = l_i. So N(l, v) = r_n(v_π, l∘π) = r_n(v, l) by 9.2, since the projection π : κ × 𝓛 → κ is onto.
- *Second property.* v[U∘l] + U(o_φ)^ρ = [v 1][U∘(l ⊔ c_φ)]. By the first property and (r2), it has rank r_n([v 1], l ⊔ c_φ) = r_φ(v, l) + card(ρ)·(n − φ). For κ empty, the same computation with (r1) gives rank(U(o_φ)^ρ) = card(ρ)·(n − φ). Subtract, using rel(X, Y) = rank(X + Y) − rank(Y).

*Needs:* 1.1, 1.3, 6.1, 6.6, 9.1, 9.2; ContinuousRankLatticesAndFiltrations §§10.1, 10.2; Mathlib `WithTop`.

**Checks.**

- In the example of 9.1 with 𝓛 = {0} and n = 1, the first property gives rank(U(0)) = r_1((1), (0)) = 1, and rank(U(−1)) = r_1((1), (−1)) = 0.
- For κ empty and ρ a point, the second property reads rel(0, U(o_φ)) = 0 = r_φ(the 1 × 0 matrix, the empty labelling), as (r1) requires.

(AAC26, TFR/Below.lean, TFR/RelEqENNReal.lean.)

### 9.4 Realisation at all levels

Let (o, sh, r) be a shift-preorder functional on T over R. There are a complete strict measured system M over R, whose module lies in the larger of the universes of R and T, and a monotone U : T → Sub_M(1) with rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l) for all φ, v and l. Lean: `IsShiftPreorderFunctional.exists_rel_colSpan_eq`.

Route:

- Let I be the set of pairs (𝓛_j, n_j) of a finite set of tags and a natural number, ordered componentwise. Let 𝒰 be an ultrafilter on I containing every set {j : j ≥ j₀}. Let (M_j, U_j) be given by 9.3 for (𝓛_j, n_j). By 9.3 the modules of all M_j lie in the larger of the universes of R and T, so their product is formed in that universe.
- Every M_j is complete, so ContinuousRankLatticesAndFiltrations §§11.5(a) and 11.3 give a strict complete measured system M. They also give a surjective morphism φ from the product system with rel(φ∏_j S_j, φ∏_j T_j) = lim_𝒰 rel_j(S_j, T_j). I lies in the universe of T, so by 5.4(b) the module of M can be taken in the larger of the universes of R and T.
- Put U(x) = φ(∏_j U_j(x)). It is monotone, because every U_j is and φ preserves order.
- Products and φ commute with column spans and powers (1.3). For given φ, v and l, the identity of 9.3 holds at every j with n_j ≥ φ and with o_φ and every l_i in 𝓛_j. These j form a member of 𝒰.
- The masses of the M_j are unbounded on every member of 𝒰: by 9.3 and (r2) with κ empty, rel(U_j(o_ψ), U_j(o_φ)) = φ − ψ whenever ψ ≤ φ ≤ n_j and o_ψ, o_φ ∈ 𝓛_j. So ContinuousRankLatticesAndFiltrations §11.5(b) does not apply. M is complete and strict, and never of finite mass (second Check below).

*Needs:* 1.3, 5.4, 9.1, 9.3; ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.3, 11.5; Mathlib `Ultrafilter`, `Ultrafilter.of`, `Filter.atTop`.

**Checks.**

- In the example of 9.1, rel(U(x), U(−φ)) = r_φ((1), (x)) = max(0, φ + x). So rel(U(0), U(−1)) = 1 and rel(U(0), U(1)) = 0.
- *Unbounded mass.* For every shift-preorder functional and φ ≤ φ′, the identity of 9.4 with v = (1) and l = (o_φ) at level φ′ gives rel(U(o_φ), U(o_φ′)) = r_φ′((1), (o_φ)), and (r2) with κ empty and ρ a point, together with (r1), makes this φ′ − φ. As rel(A, B) ≤ rel(W, 0) for one-coordinate A and B, M never has finite mass. In the example of 9.1, rel(U(0), U(−2)) = 2.

(AAC26, TFR/MonoLevel.lean, SS/FiniteMassSystems/AppUltrafilter.lean.)

### 9.5 Consequences in every realisation

Let (M, U) be as in 9.4, and O_φ = U(o_φ).

- O_φ decreases in φ.
- For φ ≤ φ′, rel(O_φ^ρ, O_φ′^ρ) = card(ρ)·(φ′ − φ).
- For φ ≤ φ′, rel(v[U∘l] + O_φ^ρ, O_φ′^ρ) = r_φ(v, l) + card(ρ)·(φ′ − φ).
- rel(U(x), O_φ) → 0 as φ → −∞, for every tag x.
- Equivalent tags have equal images.

Route:

- O_φ decreases by 9.2 and the monotonicity of U.
- Take the formula of 9.4 for the ρ × ρ identity with every column labelled o_φ, at level φ′. With (r2) for κ empty, and 9.2 for the reindexing of the columns, it gives rel(O_φ^ρ, O_φ′^ρ) = card(ρ)·(φ′ − φ).
- Axiom (iii) of ContinuousRankLatticesAndFiltrations §10.1, along O_φ′^ρ ⊆ O_φ^ρ ⊆ v[U∘l] + O_φ^ρ, gives the next formula. It also uses rel(X + Y, Y) = rel(X, Y), axiom (iv) there with t the identity.
- 9.4 for v = (1), together with (r8), gives rel(U(x), O_φ) → 0.
- Equivalent tags have equal images by monotonicity.

*Needs:* 1.3, 9.1, 9.2, 9.4; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- In the example of 9.1, with ρ a point, rel(O_0, O_1) = 1 and rel(U(x), O_φ) = max(0, φ + x), which vanishes for φ ≤ −x.
- For φ = φ′, both formulas reduce to 9.4 and to rel(O_φ^ρ, O_φ^ρ) = 0.

(AAC26, TFR/IsomRelIdentity.lean, TFR/ShiftPreorder.lean.)

### Examples

The integral functional on ℝ, with r_φ((1), (x₀)) = max(0, φ + x₀); the sign of o_φ; the nonexistence on a point; level realisations with 𝓛 = {0}.

### Dependencies

9.1 uses 1.1. 9.2 uses 1.1 and 9.1. 9.3 uses 1.1, 1.3, 6.1, 6.6, 9.1–9.2 and ContinuousRankLatticesAndFiltrations §§10.1–10.2. 9.4 uses 1.3, 5.4, 9.1, 9.3 and ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.3 and 11.5. 9.5 uses 1.3, 9.1–9.2, 9.4 and ContinuousRankLatticesAndFiltrations §10.1. The first Check of 9.1 uses 6.4(c).

## Downstream consumers

The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them.

A planned RealisationOfMatrixRankFunctionalsPartII would realise shift-preorder functionals by closed systems over ℤ. It would cite these sections:

- 9.1–9.5, with R = ℤ: shift-preorder functionals and their realisation at all levels;
- 2.1–2.3 and 3.4: lattice words, their normal forms and dense generation, for its log indices of lattice words;
- 1.2 and 1.3: right-invertible matrices and column spans.

A planned EntropyProfilesAndGaussianModelsPartII would build a shift-preorder functional from column functionals on integer matrices. It would cite these sections:

- 9.1 and 9.4;
- 3.4, for dense generation.

Its rigidity route could cite 2.3, 3.1 and 3.2 for the normal forms, the rank formula and the convergence of ranks of subspace words, instead of deriving them from ContinuousRankLatticesAndFiltrations §9.4.

A planned EntropyProfilesAndGaussianModels would use the column span v[U] of one-coordinate subspaces under its own notation. It could cite 1.3 for it.

Later roadmaps of the same family, on Gaussian models from planar prices and on arithmetic Gaussian geometries, could cite Layers 7–8 and 4, and 3.2.

## Scope and ownership

This roadmap owns:

- label-increasing matrices, right-invertible matrices as a predicate, and column spans of one-coordinate distinguished subspaces;
- subspace words and lattice words: their values, normal forms with data depending only on the word, the rank formula, convergence of ranks, Lipschitz bounds, and dense generation;
- the read maps of an interval system;
- the passage from a length function to a measured system, and the universal module and universal system of a preorder with a greatest element;
- the universes of the modules of the separation quotients, ultraproducts and completions of measured systems (5.4), a statement that belongs in Layer 11 of ContinuousRankLatticesAndFiltrations beside its 11.3, 11.5 and 11.6, which name no universe; the universe of its congruence quotients is stated there (11.2), and 5.4 cites it;
- one-sided labelled functionals: their elementary laws, their characterisation as ranks of column spans in finite-mass systems, the converse in measured systems of finite mass, and the classification with one label over a field;
- labelled rank functionals with row labels;
- two-sided functionals: their elementary laws, ultralimits and transposition, tags with the exponential shift law, and their realisation as relative sizes, with the converse;
- the relative realisation of one-sided functionals on any preorder;
- shift-preorder functionals: their elementary laws, their level realisations, their realisation at all levels, and the consequences in every realisation.

The following are outside this roadmap. They belong to other roadmaps of the same family, none of which this roadmap cites:

- lattice systems with a real shift and their log index, and closed systems with a real scaling (LatticeSystemsWithRealScalingAndPlaces);
- the closed-system realisation of shift-preorder functionals, the rigidity of log indices of lattice words, and actions and scalar laws from dense generation (RealisationOfMatrixRankFunctionalsPartII);
- Euclidean tag functionals, Gaussian charts and the reading off of filtrations;
- every statement about primes or Gaussian laws.

Roadmaps and libraries that use nearby words own other objects.

- ContinuousRankLatticesAndFiltrations owns submodule systems, measured and finite-mass systems, generated families and their normal form, ultraproducts, completion and sub-quotients. Its own "Downstream consumers" section places the realisation of labelled matrix rank functionals here. 2.3 is the uniform, word-level form of its 9.4(a), with data depending only on the word. 4.1–4.2 add only the read maps to its sub-quotients of 12.3.
- Tau Ceti's rank functions of matroids, and its locally constant rank of projective modules, are other objects. Tau Ceti and Mathlib have no Sylvester rank functions; their uses of the name (the Sylvester equation, Sylvester's law of inertia, Sylvester matrices) are other objects.
- PadicFamilies uses "open-submodule system" for a different notion.
- Mathlib `Matrix.rank` is defined over any semiring, through the rank of the span of the columns. Over a field, it is the one-label functional of 6.4(b) with N((1)) = 1.
- Mathlib `Matrix.BlockTriangular` asks of a square matrix M and one labelling b of its rows and columns that M i j = 0 whenever b j < b i. A square matrix label-increasing from b to b (1.1) is block-triangular for b read in the opposite order (Mathlib `OrderDual`). When any two labels are comparable, as on a total preorder, the two conditions agree. They differ as soon as two labels are incomparable: for b = (x, y) with x and y incomparable, every 2 × 2 matrix is block-triangular, while only the diagonal ones are label-increasing. Label-increasing matrices, rectangular and with separate labellings of rows and columns, are the notion of 1.1.

Stated elsewhere and used here, not restated:

- Mathlib: matrices, block matrices, reindexing, transposition and maps of matrices; the rank of matrices over fields; modules, submodules, quotients and products; ultrafilters, filters, limits and compactness of closed bounded intervals; Lebesgue integrals for the Checks of 7.6 and 9.1.
- Tau Ceti: the rank of block-diagonal matrices and the criterion A′ = U′AU for rank inequalities over a field.
- ContinuousRankLatticesAndFiltrations: the sections listed below.

## Exact supplier contracts

### From Mathlib

- `Data/Matrix/Block.lean`: `Matrix.fromBlocks`; `Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`, `Matrix.fromCols`; used in the Conventions and throughout.
- `LinearAlgebra/Matrix/Defs.lean`: `Matrix.submatrix`, `Matrix.reindex`, `Matrix.transpose`, `Matrix.map`; `Data/Matrix/Basis.lean`: `Matrix.single`; used in 6.2, 6.4, 7.2 and 7.5.
- `LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse`, used in 1.2.
- `LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`, `Matrix.rank_mul_le`, `Matrix.rank_transpose`, `Matrix.exists_rank_normal_form`; used in 1.3, 6.4, 7.1 and 7.5.
- `Algebra/Module/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`; `LinearAlgebra/Pi.lean`: `Submodule.pi`; `LinearAlgebra/Quotient/Defs.lean`: `Submodule.mkQ`; used in 5.2 and through the matrix action of ContinuousRankLatticesAndFiltrations.
- `Logic/Function/Basic.lean`: `Function.extend`; `Data/Fintype/EquivFin.lean`: `Fintype.equivFin`; used in 5.2.
- `Order/TypeTags.lean`: `WithTop`, used in 9.3.
- `Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`, `Ultrafilter.of`; `Order/Filter/AtTopBot/Defs.lean`: `Filter.atTop`, `Filter.atBot`; used in 7.4, 8.3, 9.1 and 9.4.
- `Topology/Compactness/Compact.lean`: `IsCompact.ultrafilter_le_nhds`; `Topology/Order/Compact.lean`: `isCompact_Icc`; used in 7.4.
- `Topology/Algebra/Group/Defs.lean`: `Filter.Tendsto.sub`, used in 3.2.
- `MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.integral`, used in the Checks of 7.6 and 9.1.
- `Algebra/Module/ULift.lean`: `ULift.moduleEquiv`, used in 5.4.
- `Algebra/Module/Submodule/Map.lean`: `Submodule.map`, `Submodule.comap`; `SetTheory/Cardinal/NatCard.lean`: `Finite.equivFin`; `LinearAlgebra/Matrix/Defs.lean`: `Matrix.of`; used in the Lean statements of 1.3, 8.2 and 8.3.
- `ENNReal`, `ENNReal.ofReal`, `ENNReal.toNNReal`, `NNReal`, `Preorder`, `OrderTop`, `OrderDual`, `Monotone`, `Filter.Tendsto`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_le_iff_exists_mul_mul_eq` (over a field, A′.rank ≤ A.rank exactly when A′ = U′·A·U for some matrices), used in 6.4(b).
- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` (the rank of a block-diagonal matrix over a field is the sum of the ranks of its blocks), used in the Checks of 7.1.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 1.2: the rank distance rd, used in 3.3.
- 9.1–9.3: submodule systems, direct sums, products, powers and column images, morphisms. Used throughout, and for column spans in 1.3.
- 9.4: the generated family, its normal form 9.4(a) and the least system 9.4(b), used in 2.2, 2.3 and 5.3.
- 10.1: measured, complete, strict and finite-mass systems, the axioms (i)–(iv) and the derived inequalities, used in 3.1–3.4, 4.1–4.2, 5.1, 5.4, 6.3, 6.4, 6.6, 8.2–8.4 and 9.3–9.5.
- 10.2: rank–nullity, which holds in every measured system, the rank of direct sums and powers, and rel as a difference of ranks, used in 3.1, 6.3, 8.2 and 9.3.
- 10.3: rd = rel + rel in the lattices of a finite-mass system, used in 3.3.
- 11.2: congruence quotients, with the module of the quotient in the larger of the universes of R and W, used in 5.4(a) through 11.3.
- 11.3: separation, used in 5.4, 8.3 and 9.4.
- 11.5(a): the product of measured systems over an ultrafilter, under the hypothesis on complete factors that holds when every factor is complete. Used in 5.4, 8.3 and 9.4.
- 11.6: completion, used in 5.4 and 6.6.
- 12.3: sub-quotients, used in 4.1–4.2.
- The definitions of that roadmap's companion Lean file for the matrix action, submodule systems and measured systems, restated in the companion Lean file here with the same bodies as `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` (Conventions, Formal statements).

ContinuousRankLatticesAndFiltrations outlines the construction behind 11.3, its congruence quotients of 11.2, and the diagonal choice of 11.5(a). The realisation theorems here rest on those statements as stated. For the universes of the modules those constructions build, they rest on 11.2, which names its universe, and on 5.4, which adds those of 11.3, 11.5 and 11.6.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders P/Framework/SubmoduleSystems and P/Framework/GaussianModelRealization/TaggedFunctionalRealization. Locators only.
- [Li21] H. Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. (2) 103 (2021), 222–249; arXiv 1901.07158v2, whose numbering is used. Definition 2.2 and Theorem 2.4, comparison for 6.4; Definition 3.1 and Theorem 3.3, comparison for 8.3.
