# Roadmap: commutative association schemes, Terwilliger algebras and Leonard pairs

**Summary.** A commutative association scheme on a finite set `X` partitions `X × X` into
relations `R_0, …, R_d`, with `R_0` the diagonal, such that the converse of a relation is a relation
and the number of `z` with `(x, z) ∈ R_i` and `(z, y) ∈ R_j` depends only on the relation of
`(x, y)` and is symmetric in `i, j`. The `0/1` matrices `A_i` of the relations span a commutative
algebra with a second basis of orthogonal idempotents `E_i`. The conjugacy classes of a finite
group give an example, whose eigenvalues are the character table. This roadmap builds the theory of
these schemes over `ℂ`, the noncommutative algebra that Terwilliger attached to a scheme and a base
point, and the linear algebra of the pairs of matrices that control it.

The headline theorems are these.

- *Fusion and primitivity.* Merging relations gives a scheme again exactly when the idempotents can
  be merged so that the blocks of the table of eigenvalues have constant row sums (the
  Bannai–Muzychuk criterion). A scheme is primitive exactly when all its nondiagonal relations are
  connected, and exactly when the same holds for the dual graphs on the set of idempotents.
- *The split decomposition and the tridiagonal relations.* Let `A, A*` be diagonalizable maps of a
  finite-dimensional space over a field, each acting tridiagonally on suitably ordered eigenspaces
  of the other, with no common invariant subspace. Then they have the same number `d + 1` of
  eigenspaces, the dimensions of these form the same symmetric unimodal sequence for both, and
  `A, A*` satisfy two explicit cubic relations.
- *Classification of Leonard pairs.* When all these eigenspaces are lines, the pairs with ordered
  eigenvalues are classified, over any field, by the sequences `θ_i, θ*_i, φ_i, ϕ_i` that satisfy
  explicit polynomial conditions, and each gives a finite family of orthogonal polynomials with a
  dual family.
- *Leonard's theorem for schemes.* In a symmetric scheme that is both metric and cometric, the
  normalised eigenvalues `P_ji / k_i = Q_ij / m_j` are the values of the polynomials of such a
  sequence.
- *Terwilliger's balanced set theorem.* For an idempotent `E_e` whose columns are pairwise
  distinct, the graph on `{0, …, d}` that records the nonzero Krein numbers of `E_e` is a tree
  exactly when a local balance condition holds for the columns of `E_e`. For a distance-regular
  graph of diameter at least `3`, one instance of the condition already makes the scheme cometric.
- *Designs.* The Assmus–Mattson theorem: a binary code with few dual weights carries `t`-designs on
  the supports of the words of each weight; and Delsarte's version for cometric schemes. A spherical
  `t`-design with `s` distances and `t ≥ 2s − 2` is a cometric scheme.

The roadmap extends AssociationSchemes, which treats symmetric schemes over `ℝ`, to commutative
schemes over `ℂ`, and agrees with it on symmetric ones. DelsarteTheoryOfCodesAndDesigns supplies
cometric schemes and designs in schemes; DistanceRegularGraphsCodesAndPolygons supplies the
polynomial description of cometric schemes and names the Terwilliger algebra and Leonard systems as
its natural continuation; LatticePackingsAndPerfectForms supplies the definition of spherical
designs.

Layer 1 sets up commutative schemes with their two eigenmatrices and Krein numbers. Layer 2 treats
self-duality, fusion, and subschemes and quotients. Layer 3 builds the Terwilliger algebra and its
principal module. Layer 4 is the linear algebra of tridiagonal pairs and Layer 5 the classification
of Leonard pairs; these two use no scheme. Layer 6 applies them to metric and cometric schemes, and
Layer 7 proves the theorems on designs.

## Conventions

- **Schemes.** A commutative scheme with `d` classes on a finite type `X` is a class function
  `rel : X → X → Fin (d + 1)` satisfying `IsCommScheme`: `rel x y = 0` exactly when `x = y`; every
  class is nonempty; for each class `i` there is a class `i'` with `rel x y = i ↔ rel y x = i'`; the
  number of `z` with `rel x z = i` and `rel z y = j` depends only on `rel x y`; and this number is
  unchanged when `i` and `j` are exchanged. A scheme is symmetric when `rel x y = rel y x`.
- **Matrices are complex.** `A_i` (`adj rel i`) has entry `1` at `(x, y)` when `rel x y = i`. The
  entrywise product is `∘` (Lean `⊙`), `J` is the all-ones matrix, `Mᵀ` the transpose and `M̄` the
  entrywise conjugate. For `x : X` we write `x̂` for the unit vector at `x` and `𝟙` for the all-ones
  vector.
- **Parameters.** `k_i` (`val`) is the valency of class `i` and `p^k_ij` (`inter rel i j k`) the
  number of `z` with `rel x z = i` and `rel z y = j` when `rel x y = k`. As in AssociationSchemes
  both are defined as averages, so that they make sense for every class function.
- **Idempotents and eigenmatrices.** `IsPrimitiveFamily rel E` says that `E_0, …, E_d` are nonzero
  complete orthogonal idempotents in the span of the `A_i` with `E_0 = |X|⁻¹ J`. Then
  `m_i = tr E_i`. The matrix `P` (`eigP`) has rows indexed by idempotents and columns by classes,
  `A_j E_i = P_ij E_i`; the matrix `Q` (`eigQ`) has rows indexed by classes,
  `E_j = |X|⁻¹ ∑_i Q_ij A_i`. These are the conventions of AssociationSchemes. The book [BBIT]
  writes `P_j(i)` for `P_ij` and `Q_j(i)` for `Q_ij`.
- **Krein numbers.** `q^k_ij` (`krein E i j k`) is normalised by
  `E_i ∘ E_j = |X|⁻¹ ∑_k q^k_ij E_k`.
- **Converse indices.** `i'` is the class with `A_(i') = A_iᵀ` and `î` the index with
  `E_î = E_iᵀ = Ē_i`.
- **Base point.** For `x₀ : X`, `E*_i` (`dualIdem`) is the diagonal matrix with entry `1` at the `x`
  with `rel x x₀ = i`, and `A*_i` (`dualAdj`) the diagonal matrix with entries `|X| (E_i)_(x x₀)`.
  The order `(x, x₀)` matters for nonsymmetric schemes: it gives `E*_i 𝟙 = A_i x̂₀` and
  `A*_i 𝟙 = |X| E_i x̂₀` without converse indices.
- **Tridiagonal systems.** Layers 4 and 5 work over an arbitrary field `K` and a `K`-vector space
  `V`. The second map is written `A*` in the text and `B` in Lean; it is not an adjoint. `V_i` is
  the eigenspace of `A` for `θ_i`, `V*_i` that of `A*` for `θ*_i`, and `E_i`, `E*_i` are the
  projections onto them along the other eigenspaces. A subspace with an index out of range is `0`.
- **Split sequences are indexed from `0`.** `φ_0, …, φ_(d−1)` and `ϕ_0, …, ϕ_(d−1)` are the numbers
  written `λ_i` and `λ̂_i` in [BBIT, §6.3]; much of the literature numbers them from `1`.
- **Class index `1`** is `(1 : Fin (d + 1))`, which is `0` when `d = 0`. The statements of Layer 6
  hold in that case, with `X` a single point.

## Layer 1: commutative schemes over the complex numbers

### 1.1 Schemes and the Bose–Mesner algebra

Define `IsCommScheme`, `adj`, `bmSpan`, `val` and `inter` as in the Conventions [BBIT,
Definition 2.1, p. 49]. Prove:

- `A_0 = I`, `∑_i A_i = J`, `A_iᵀ = A_(i')`, `A_i ∘ A_j = δ_ij A_i`, the `A_i` are linearly
  independent, and `A_i A_j = ∑_k p^k_ij A_k`; so `bmSpan rel` is a commutative algebra of dimension
  `d + 1`, closed under `∘`, transposition and conjugation, containing `I` and `J`;
- every row and every column of `A_i` has `k_i` ones, `k_(i') = k_i`, and the numbers `p^k_ij`
  satisfy `p^0_ij = δ_(i' j) k_i`, `p^k_0j = δ_jk`, `∑_j p^k_ij = k_i` and
  `k_k p^k_ij = k_j p^j_(i' k) = k_i p^i_(k j')` [BBIT, Proposition 2.17].

Route: count triples; the `(x, y)` entry of `A_i A_j` is the number in the axiom.

**Checks.**
- The class function `x − y` on `ℤ/3` is a commutative scheme that is not symmetric, with `1' = 2`.
- Commutativity is an axiom and does not follow from the others: for a nonabelian group `G` the
  classes `y x⁻¹ = g` satisfy all the others.

*Needs:* Mathlib `Matrix`, `Submodule.span`.

### 1.2 Primitive idempotents

Define `IsPrimitiveFamily`. Prove `exists_isPrimitiveFamily`: every commutative scheme has such a
family [BBIT, §2.3]. Prove also that the family is unique up to a permutation of the indices fixing
`0`; that it is a basis of `bmSpan rel`; that every `E_i` is Hermitian and positive semidefinite
with `tr E_i = rk E_i`, a positive integer; and that `E_iᵀ = Ē_i` is again a member, which defines
`î`.

Route. The `A_i` commute and are normal, as `A_iᴴ = A_(i')`, so `ℂ^X` is the orthogonal sum of their
maximal common eigenspaces. The projections onto these lie in the algebra, are linearly independent
and span it, so there are `d + 1` of them; `J` has rank one and `J² = |X| J`, so `|X|⁻¹ J` is one.

*Needs:* §1.1; Mathlib `CompleteOrthogonalIdempotents`, `Matrix.IsHermitian`, `Matrix.PosSemidef`.

### 1.3 The eigenmatrices

Define `eigP` and `eigQ`. Prove `eigP_mul_eigQ`: `PQ = QP = |X| I` and
`Q_ij / m_j = conj (P_ji / k_i)` [BBIT, Theorem 2.22]. Prove the two expansions
`A_j = ∑_i P_ij E_i` and `E_j = |X|⁻¹ ∑_i Q_ij A_i`, the values `P_i0 = Q_i0 = 1`, `P_0j = k_j`,
`Q_0j = m_j`, the symmetries `P_(i j') = P_(î j) = conj P_ij`, the bounds `|P_ij| ≤ k_j` and
`|Q_ij| ≤ m_j`, and the two orthogonality relations that follow by substituting the second
statement into the first.

Route: both products express that the two changes of basis are inverse; the third statement
evaluates `tr (A_i E_j)` for the class `i'` in two ways.

**Checks.**
- `ℤ/3` with `x − y`: for a suitable order of the idempotents `P = Q̄`, with rows `(1, 1, 1)`,
  `(1, ω, ω²)`, `(1, ω², ω)` for `P`, `ω = e^(2πi/3)`. Here `P ≠ Q`, so the conjugate in the
  third statement cannot be dropped.
- The conjugacy classes of `S_3`, in the order identity, transpositions, `3`-cycles: `P` has rows
  `(1, 3, 2)`, `(1, 0, −1)`, `(1, −3, 2)`, the multiplicities are `1, 4, 1`, and `Q` has rows
  `(1, 4, 1)`, `(1, 0, −1)`, `(1, −2, 1)`.

*Needs:* §§1.1–1.2.

### 1.4 Krein numbers

Define `krein`. Prove `krein_conditions`: the expansion `E_i ∘ E_j = |X|⁻¹ ∑_k q^k_ij E_k`, and that
every `q^k_ij` is a nonnegative real [BBIT, Theorem 2.26, p. 62]. Prove the identities
`q^k_0j = δ_jk`, `q^0_ij = δ_(î j) m_i`, `q^k_ij = q^k_ji`, `∑_j q^k_ij = m_i`,
`m_k q^k_ij = m_j q^j_(î k) = m_i q^i_(k ĵ)` and `q^(k̂)_(î ĵ) = q^k_ij` [BBIT, Proposition 2.24,
p. 62], and the dual product formula `Q_li Q_lj = ∑_k q^k_ij Q_lk`.

Route: `bmSpan rel` is closed under `∘`. The number `|X|⁻¹ q^k_ij` is the eigenvalue of `E_i ∘ E_j`
on the image of `E_k`, and `E_i ∘ E_j` is positive semidefinite by the Schur product theorem.

**Checks.**
- The conjugacy classes of `S_3`, idempotents as in §1.3: `(q^0_11, q^1_11, q^2_11) = (4, 2, 4)`.
  For a group the number is `χ_i(1) χ_j(1) ⟨χ_i χ_j, χ_k⟩ / χ_k(1)`, and the square of the
  two-dimensional character of `S_3` contains each irreducible character once.

*Needs:* §§1.2–1.3; Mathlib `Matrix.PosSemidef.hadamard`.

### 1.5 Schemes from groups

Prove `isCommScheme_conjClasses`: the conjugacy classes of a finite group `G`, numbered with the
class of `1` first, give a commutative scheme on `G` with class function `cl (y x⁻¹)` [BBIT,
Example 2.8]. Prove that for complex irreducible characters `χ_0 = 1, …, χ_d` the matrices with
entries `|G|⁻¹ χ_i(1) conj (χ_i (y x⁻¹))` form a family of primitive idempotents, with
`P_ij = |C_j| χ_i(C_j) / χ_i(1)` and `Q_ij = χ_j(1) conj (χ_j(C_i))`.

Prove also the general form for a group action: if a finite group acts transitively on `X`, the
orbits on `X × X`, numbered with the diagonal first, give a class function that satisfies all
conditions of `IsCommScheme` except possibly the last, and the last holds exactly when the
endomorphism algebra of the permutation representation `ℂ^X` is commutative [BBIT, Example 2.3 and
Remark 2.4].

**Checks.**
- The scheme of `ℤ/3` in §1.1 and that of `S_3` in §1.3 are instances.
- The right regular action of a nonabelian group is transitive and its scheme is not commutative.

*Needs:* §§1.1–1.3; Mathlib `ConjClasses`, `FDRep.char_orthonormal`, `MulAction`.

### 1.6 Agreement with symmetric schemes

Prove `isCommScheme_of_isAssocScheme`: a symmetric scheme in the sense of AssociationSchemes
(`TauCeti.IsAssocScheme`) is a commutative scheme, and a symmetric commutative scheme is one of
those. Under this identification `adj`, `val` and `inter` are the images in `ℂ` of the real
`adjMat`, `valency` and `intersectionNumber`; the entrywise image in `ℂ` of a real family of
primitive idempotents is a family as in §1.2, and for a symmetric scheme every family as in §1.2
arises so; and `eigP`, `eigQ`, `krein` are the images of `eigenmatrix`, `dualEigenmatrix`,
`kreinParam`.

Route: for a symmetric scheme `î = i`, so every `E_i` is real.

*Needs:* §§1.1–1.4; AssociationSchemes §§1.1–1.2, §2.1, §3.1.

## Layer 2: duality, fusion and imprimitivity

### 2.1 Self-dual schemes

A duality of the Bose–Mesner algebra is a linear automorphism `Ψ` with `Ψ(MN) = Ψ(M) ∘ Ψ(N)` and
`Ψ(Ψ(M)) = |X| Mᵀ` [BBIT, Definition 2.44, p. 70]. Prove `exists_duality_iff`: a duality exists
exactly when `P = Q̄` for some family of primitive idempotents [BBIT, Proposition 2.47, p. 71].
Prove that then `p^k_ij = q^k_ij` for all `i, j, k` in that order.

Prove that the scheme of `x − y` on a finite abelian group `G` has a duality [BBIT, §2.10.1, pp.
89–90; the printed `P = Q` there should read `P = Q̄`].

Route. A duality takes the ordinary idempotents to the entrywise ones, so `Ψ(E_i)` is some
`A_σ(i)`; renumber the `E_i` so that `Ψ(E_i) = A_i`. Applying `Ψ` again gives `Ψ(A_i) = |X| E_iᵀ`,
and applying `Ψ` to `A_j = ∑_i P_ij E_i` gives `|X| Ē_j = ∑_i P_ij A_i`, that is `P = Q̄`.
Conversely define `Ψ` by `Ψ(E_i) = A_i`. For `G` abelian take a symmetric nondegenerate pairing
`G × G → ℂˣ`, which exists on each cyclic factor and hence on `G`, and number the characters by it.

**Checks.**
- The scheme of `ℤ/3` satisfies `P = Q̄` and not `P = Q`.
- The conjugacy classes of `S_3` have no duality: the valencies are `1, 3, 2` and the multiplicities
  `1, 4, 1`.

*Needs:* §§1.2–1.5; Mathlib `AddChar`.

### 2.2 Fusion schemes

Prove `isCommScheme_fusion_iff`. Let `π : {0, …, d} → {0, …, e}` be surjective with
`π(i) = 0 ↔ i = 0`. Then `π ∘ rel` is a commutative scheme exactly when

- the converse of a merged class is a merged class; and
- there is a surjection `ρ : {0, …, d} → {0, …, e}` with `ρ(i) = 0 ↔ i = 0` such that, for every
  `l`, the sum `∑_(π(j) = l) P_ij` depends only on `ρ(i)`

[BBIT, Lemma 2.48, p. 72, with the attribution to Bannai and to Muzychuk]. The number of blocks is
the same on both sides, which is part of the statement. Prove that in this case the merged
idempotents `∑_(ρ(i) = r) E_i` are the primitive idempotents of the merged scheme, and that its
eigenmatrix has these common sums as entries.

Route. Forward: the primitive idempotents of the merged scheme lie in the larger algebra, so each is
a sum of `E_i`, and comparing eigenvalues gives the constant sums. Backward: the merged `A`'s lie in
the span of the merged `E`'s, both families are independent and have `e + 1` members, so the two
spans agree; the span is then closed under both products and under transposition.

**Checks.**
- `x − y` on `ℤ/5`: merging into `{0}, {1, 4}, {2, 3}` gives the scheme of the pentagon; merging
  into `{0}, {1, 4}, {2}, {3}` does not give a scheme, although it is closed under converse.
- The Hamming scheme `H(3, 2)`: merging the distances into `{1, 3}, {2}` or into `{1, 2}, {3}` gives
  a scheme; merging into `{1}, {2, 3}` does not.

*Needs:* §§1.1–1.3.

### 2.3 Closed sets and primitivity

A set `Ω` of classes is closed (`IsClosedSet`) when `⋃_(i ∈ Ω) R_i` is an equivalence relation, and
a scheme is primitive (`IsPrimitive`) when its only closed sets are `{0}` and the set of all
classes. Prove that `Ω` is closed exactly when it is nonempty and `p^k_ij = 0` for all `i, j ∈ Ω`
and `k ∉ Ω`. Prove `isPrimitive_iff`: for a commutative scheme the following are equivalent [BBIT,
Propositions 2.57–2.61, pp. 75–77]:

- it is primitive;
- for every `i ≠ 0` the graph joining the pairs of class `i` or `i'` is connected;
- `Q_ij ≠ Q_0j` for all `i, j ≠ 0`.

Prove also the dual form of the last condition: for every `j ≠ 0` the graph on `{0, …, d}` joining
`i` and `k` when `q^k_ji ≠ 0` or `q^i_jk ≠ 0` is connected.

Route. The classes met by walks in the graph of class `i` form a closed set. The multiplicity of
the eigenvalue `k_j` of the matrix `(p^k_ji)_(i,k)` is the number of its components, and its
eigenvalues are the `P_ij`; the same argument applies to the nonnegative matrix `(q^k_ji)_(i,k)`,
with eigenvalues `Q_ij` and constant sum `m_j`. The relation `Q_ij / m_j = conj (P_ji / k_i)`
exchanges the two.

**Checks.**
- `H(3, 2)` has exactly two closed sets besides the trivial ones, `{0, 2}` and `{0, 3}`; so does
  the distance scheme of the hexagon.
- The Petersen scheme and `H(2, 3)` are primitive. The octahedron `J(4, 2)` is not: `{0, 2}` is
  closed.

*Needs:* §§1.1–1.4; Mathlib `SimpleGraph.Connected`.

### 2.4 Subschemes and quotient schemes

Let `Ω` be a closed set of a commutative scheme and `k_Ω = ∑_(i ∈ Ω) k_i`.

- *Subschemes.* Every equivalence class `Y` of `Ω` has `k_Ω` points, and `rel` restricted to `Y`,
  with the classes of `Ω`, is a commutative scheme with the intersection numbers of the large one
  [BBIT, Definition 2.64, p. 79]. For `j ∈ Ω`, its eigenmatrix has as rows the distinct rows
  `(P_ij)_(j ∈ Ω)` of `P` [BBIT, Proposition 2.65, p. 80].
- *Quotients.* Call `i, j` equivalent when `p^j_(a l) ≠ 0` for some `l` with `p^l_(i b) ≠ 0`,
  `a, b ∈ Ω`. This is an equivalence relation on `{0, …, d}` with `Ω` as the class of `0`, and
  the relation between two equivalence classes of points is well defined up to it. It gives a
  commutative scheme on `X/Ω` [BBIT, Propositions 2.66–2.67, pp. 81–82].
- *Eigenmatrices of the quotient.* Let `Λ` be the set of `i` with `∑_(j ∈ Ω) P_ij = k_Ω`. The
  idempotents of the quotient are indexed by `Λ`. For a block `Ω_l` its first eigenmatrix has the
  entries `k_Ω⁻¹ ∑_(j ∈ Ω_l) P_ij` for `i ∈ Λ`, while this sum is `0` for `i ∉ Λ`; its second has
  the entries `Q_ji`, with `j` any member of `Ω_l` and `i ∈ Λ` [BBIT, Proposition 2.69, p. 82].

Route. `k_Ω⁻¹ ∑_(j ∈ Ω) A_j` is an idempotent, equal to `∑_(i ∈ Λ) E_i`. The span of the `E_i` with
`i ∈ Λ` is an ideal closed under `∘`; its entrywise idempotents are the matrices of the blocks, and
each is a block matrix with blocks `0` and `J`.

**Checks.**
- `H(3, 2)` with `Ω = {0, 3}`: the quotient identifies antipodal points and is the scheme with one
  class on `4` points, with eigenvalues `(3 + 3)/2 = 3` and `(−1 − 1)/2 = −1`; here `Λ` consists of
  the two idempotents of multiplicities `1` and `3` on which `A_3` is the identity.

*Needs:* §§1.1–1.3, §2.3.

## Layer 3: the Terwilliger algebra

### 3.1 Dual idempotents and triple products

Define `dualIdem` and `dualAdj` for a base point `x₀`. Prove that the `E*_i` are complete orthogonal
idempotents with `tr E*_i = k_i`; that `A*_j = ∑_i Q_ij E*_i` and `E*_j = |X|⁻¹ ∑_i P_ij A*_i`; and
that `A*_i A*_j = ∑_k q^k_ij A*_k` [BBIT, Proposition 2.32, p. 66]. Prove
`triple_product_eq_zero_iff`:

- `E*_i A_j E*_k = 0` exactly when `p^i_jk = 0`;
- `E_i A*_j E_k = 0` exactly when `q^i_jk = 0`

[BBIT, Corollary 2.37, pp. 67–68]. Prove also the norms behind these: the matrices `E*_i A_j E*_k`
are pairwise orthogonal for `⟨M, N⟩ = tr (M Nᴴ)`, with squared norm `k_i p^i_jk`, and the
`E_i A*_j E_k` are pairwise orthogonal with squared norm `m_i q^i_jk` [BBIT, Lemma 2.36, p. 67].

Route: the first squared norm counts pairs of points; the second is
`|X|² ∑_(x, y) (E_i)_xy (E_k)_yx (E_j)_(y x₀) (E_j)_(x₀ x)`, evaluated by the Krein expansion of
`E_i ∘ E_kᵀ`.

**Checks.**
- Both equivalences hold for all triples `(i, j, k)` on the schemes `K_2`, `K_3`, `K_5`, `H(2, 2)`,
  `H(3, 2)`, `H(4, 2)`, `H(2, 3)`, the cycles of length `5, 6, 7`, `J(4, 2)`, `J(5, 2)`, `J(6, 2)`,
  `J(6, 3)`, and on the nonsymmetric schemes `x − y` of `ℤ/3` and `ℤ/4` (computed numerically). The
  last two fix the order of the indices.

*Needs:* §§1.1–1.4.

### 3.2 The algebra and its modules

Define `terwilliger rel x₀` as the algebra generated by the `A_i` and the `E*_i` [BBIT,
Definition 2.35, p. 67]. Prove:

- it is also generated by the `A_i` and the `A*_i`, and is closed under conjugate transposition;
- the orthogonal complement of an invariant subspace of `ℂ^X` is invariant [BBIT, Proposition 2.39,
  p. 69], so `ℂ^X` is an orthogonal sum of irreducible modules;
- `isSemisimpleRing_terwilliger`: the algebra is semisimple; and every irreducible module occurs in
  `ℂ^X`;
- its dimension is at least the number of triples `(i, j, k)` with `p^i_jk ≠ 0`.

Route: `ℂ^X` is a faithful semisimple module. The last statement is the independence in §3.1.

**Checks.**
- For the scheme with one class on `n` points the dimension is `4` for `n = 2` and `5` for
  `n ≥ 3`.
- `H(D, 2)` has dimensions `4, 10, 20, 35` for `D = 1, 2, 3, 4`, equal to the number of triples
  (see §6.5).
- The lower bound is not always attained: for `J(5, 2)` the dimension is `15` and the number of
  triples is `14`; for `J(6, 2)` they are `16` and `15`.

*Needs:* §3.1; Mathlib `IsSemisimpleRing`, `Algebra.adjoin`.

### 3.3 The principal module

Let `v_i = E*_i 𝟙 = A_i x̂₀` and `v*_i = E_i x̂₀ = |X|⁻¹ A*_i 𝟙`. Prove that each of these families
is an orthogonal basis of one and the same subspace of dimension `d + 1`, which is an irreducible
module of the Terwilliger algebra, the principal module [BBIT, Lemma 2.40 and Definition 2.41, p.
69]. Prove that

- `A_j v_i = ∑_k p^k_ji v_k` and `A*_j v*_i = ∑_k q^k_ji v*_k` [BBIT, Proposition 2.43, p. 70];
- `v_j = ∑_i P_ij v*_i` and `v*_j = |X|⁻¹ ∑_i Q_ij v_i`;
- it is the only irreducible submodule of `ℂ^X` not orthogonal to `x̂₀`, and the only one not
  orthogonal to `𝟙`.

The book's statements of the first two items hold as printed for symmetric schemes. With the
Conventions of this roadmap they hold for every commutative scheme.

Route for irreducibility: a submodule contains the image of each `E*_i` it meets, and
`E_0 v_i ≠ 0`, so a nonzero submodule contains `𝟙` and then all `E*_i 𝟙`.

**Checks.**
- `x − y` on `ℤ/3`, `x₀ = 0`: `v_1` is the unit vector at `1` and `A_1 v_1 = v_2`, in accordance
  with `p^2_11 = 1`.

*Needs:* §§3.1–3.2, §1.3.

## Layer 4: tridiagonal pairs

### 4.1 Tridiagonal systems

Define `IsTridiagonalSystem A A* θ θ*` for sequences `θ_0, …, θ_d` and `θ*_0, …, θ*_e` in `K`: the
members of each sequence are distinct; every `V_i` and `V*_i` is nonzero; `V` is the sum of the
`V_i` and the sum of the `V*_i`; `A V*_i ⊆ V*_(i−1) + V*_i + V*_(i+1)` and
`A* V_i ⊆ V_(i−1) + V_i + V_(i+1)`; and the only subspaces invariant under both maps are `0` and
`V` [BBIT, Definition 6.27, pp. 275–276]. Prove that the following are again tridiagonal systems:
the pair with `A` and `A*` exchanged; the pair with one or both sequences reversed; the pair
`a A + b, a* A* + b*` with `a, a* ≠ 0`; and the image under a linear isomorphism. Prove that for
`d ≥ 1` the given order of the eigenvalues of `A` and its reverse are the only ones that make the
pair a tridiagonal system [BBIT, Remark 6.28, p. 276].

Route for the last statement: the graph on the eigenspaces joining `i ≠ j` when `E_i A* E_j ≠ 0`
or `E_j A* E_i ≠ 0` is contained in a path, and connected by irreducibility.

**Checks.**
- `d = e = 0`: `V` is one-dimensional, by irreducibility.
- `A = diag(1, −1)` and `A* = [[0, 1], [1, 0]]` over a field with `2 ≠ 0` form a tridiagonal system
  with `d = 1`; `A` and `diag(1, 0)` do not, since there are invariant lines.

*Needs:* Mathlib `Module.End.eigenspace`.

### 4.2 The split decomposition

Let `V` be finite-dimensional. Prove `IsTridiagonalSystem.diam_eq`: `d = e` [BBIT, Corollary 6.33,
p. 278]. Define `U_i = (V*_0 + ⋯ + V*_i) ∩ (V_i + ⋯ + V_d)` (`weightSpace`) and prove

- `IsTridiagonalSystem.isInternal_weightSpace`: `V = U_0 ⊕ ⋯ ⊕ U_d`;
- `U_0 + ⋯ + U_i = V*_0 + ⋯ + V*_i` and `U_i + ⋯ + U_d = V_i + ⋯ + V_d`;
- `(A − θ_i) U_i ⊆ U_(i+1)` and `(A* − θ*_i) U_i ⊆ U_(i−1)`

[BBIT, Lemma 6.35 and Theorem 6.36, p. 278].

Route. For `r ≥ 1` let `W_h` be the intersection of `V*_0 + ⋯ + V*_h` (read as `V` for `h ≥ e`)
with `V_(h+r) + ⋯ + V_d`. Then `A − θ_(h+r)` maps `W_h` into `W_(h+1)` and `A* − θ*_h` maps `W_h`
into `W_(h−1)` for `h < e`, while `A* W_h ⊆ W_(h−1)` for `h > e` and, for `h = e`,
`(A* − θ*_e) W_e` lies in `W_(e−1)`. So `∑_h W_h` is invariant; it lies in `V_r + ⋯ + V_d ≠ V`,
hence is `0`. If `e < d` this contradicts `W_e ⊇ V_d ≠ 0` for `r = d − e`; so `d ≤ e`, and `d = e`
by symmetry. The sum of the `U_i` is invariant and contains `V*_0`, so it is `V`, and it is direct
since `W_h = 0` for `r = 1`.

*Needs:* §4.1; Mathlib `DirectSum.IsInternal`.

### 4.3 The shape

Prove `IsTridiagonalSystem.finrank_eigenspace`: `dim V_i = dim V*_i = dim U_i =: ρ_i`,
`ρ_i = ρ_(d−i)`, and `ρ_i ≤ ρ_j` when `i ≤ j` and `i + j ≤ d` [BBIT, Corollary 6.37, p. 279, and
Theorem 6.39, p. 280]. Let `R` act on `U_i` as `A − θ_i` and `L` as `A* − θ*_i`. Prove that for
`i ≤ j` the map `R^(j−i) : U_i → U_j` is injective when `i + j ≤ d` and surjective when `i + j ≥ d`,
and that `L^(j−i) : U_j → U_i` is surjective when `i + j ≤ d` and injective when `i + j ≥ d`. Prove
the nonvanishing `E*_i A^r E*_j ≠ 0` and `E_i A*^r E_j ≠ 0` for `r = |i − j|` [BBIT,
Proposition 6.41, p. 281].

Route. `V_i ≅ (V_i + ⋯ + V_d)/(V_(i+1) + ⋯ + V_d) ≅ U_i`, and similarly for `V*_i`; reversing one
sequence changes `V_i` to `V_(d−i)` and leaves the `V*_i` alone. If `u ∈ U_i` and `R^(j−i) u = 0`
then `u` lies in `(V*_0 + ⋯ + V*_i) ∩ (V_0 + ⋯ + V_(j−1))`, which vanishes by §4.2 for the reversed
system when `i < d − j + 1`.

*Needs:* §4.2.

### 4.4 The tridiagonal relations

Prove `IsTridiagonalSystem.exists_relations`: there are `β, γ, γ*, δ, δ* ∈ K` with

    A³A* − (β + 1)(A²A*A − AA*A²) − A*A³ = γ(A²A* − A*A²) + δ(AA* − A*A)
    A*³A − (β + 1)(A*²AA* − A*AA*²) − AA*³ = γ*(A*²A − AA*²) + δ*(A*A − AA*)

and, with these constants, `θ_(i+1)² − βθ_(i+1)θ_i + θ_i² − γ(θ_(i+1) + θ_i) = δ` for `0 ≤ i < d`,
`θ_(i+1) − βθ_i + θ_(i−1) = γ` for `0 < i < d`, and the same for `θ*, γ*, δ*` [BBIT, Theorem 6.44,
p. 283]. In particular `(θ_(i−2) − θ_(i+1))/(θ_(i−1) − θ_i)` and
`(θ*_(i−2) − θ*_(i+1))/(θ*_(i−1) − θ*_i)` are equal to `β + 1` for `2 ≤ i ≤ d − 1`. Prove that the
five constants are unique when `d ≥ 3`.

Route. Let `D` be the algebra generated by `A` and `𝓛` the span of the `XA*Y − YA*X` with
`X, Y ∈ D`. As `E_i A* E_j = 0` for `|i − j| > 1`, it is spanned by the `d` elements
`E_i A* E_(i+1) − E_(i+1) A* E_i`; the elements `A^r A* − A* A^r` with `1 ≤ r ≤ d` are independent,
by multiplying with `E*_r` and `E*_0` and using §4.3, so they are a basis. Expand `A²A*A − AA*A²`
in it. Multiplying by `E*_r` and `E*_0` shows that no term with `r > 3` occurs, and that for
`d ≥ 3` the coefficient of `r = 3` is `(θ*_1 − θ*_2)/(θ*_0 − θ*_3)`, whose inverse is `β + 1`.
Multiplying the relation by `E_(i+1)` and `E_i` gives the recurrences of `θ`. The second relation
is the first for the exchanged pair, and its `β` is the same by the formula for `β + 1` and the
recurrences. For `d ≤ 2` choose `β` freely and solve for the others.

**Checks.**
- `H(D, 2)`, `A = A_1` and `A* = A*_1`: `β = 2`, `γ = γ* = 0`, `δ = δ* = 4`, and the stronger
  relation `[A, [A, A*]] = 4A*` holds.
- `J(6, 3)` with its second cometric order `θ = (9, −3, −1, 3)`, `θ* = (5, −5/3, 5/3, −5)` has
  `β = −4`, and with the standard order `θ = (9, 3, −1, −3)`, `θ* = (5, 5/3, −5/3, −5)` it has
  `β = 2`.

*Needs:* §4.3.

## Layer 5: Leonard pairs

### 5.1 Leonard systems

Define `IsLeonardSystem`: a tridiagonal system in which every `V_i` and every `V*_i` is a line
[BBIT, Definition 6.49, p. 291]. Prove that `(A, A*)` is a Leonard system for some orders exactly
when there are a basis in which `A` is diagonal and `A*` is irreducible tridiagonal and a basis in
which `A*` is diagonal and `A` is irreducible tridiagonal, where a tridiagonal matrix is
irreducible when all entries next to the diagonal are nonzero. Prove that the products
`A^i E*_0 A^j`, for `0 ≤ i, j ≤ d`, form a basis of `End V`, and so do the `E_i E*_0 E_j`; in
particular `A` and `A*` generate `End V` [BBIT, Theorem 6.50, p. 292].

*Needs:* §§4.1–4.3; Mathlib `LinearMap.toMatrix`.

### 5.2 The split form

Define `splitA θ`, the lower bidiagonal matrix with diagonal `θ` and entries `1` below it, and
`splitB θ* φ`, the upper bidiagonal matrix with diagonal `θ*` and entries `φ_0, …, φ_(d−1)` above
it. Prove `IsLeonardSystem.existsUnique_split`: for a Leonard system there is exactly one sequence
`φ` such that `A` and `A*` have these matrices in some basis; and all `φ_i ≠ 0`. This `φ` is the
first split sequence. The second split sequence `ϕ` is the first one of the system with `θ`
reversed. Prove, with `a_i = tr(E*_i A)`,

    φ_i / (θ*_(i+1) − θ*_i) = ∑_(h ≤ i) (θ_h − a_h)
    ϕ_i = φ_i − (θ*_(i+1) − θ*_i) ∑_(h ≤ i) (θ_h − θ_(d−h))

[BBIT, Theorem 6.55, p. 301, and (6.168), p. 304], and that exchanging `A` and `A*` keeps `φ` and
reverses `ϕ`.

Route. By §4.2 the `U_i` are lines; take `u_0 ≠ 0` in `U_0` and `u_(i+1) = (A − θ_i) u_i`. If some
`φ_i = 0`, then `U_(i+1) + ⋯ + U_d` is invariant. For the first formula apply `E*_i A` to the
eigenvector of `A*` in `u_i + K u_(i−1) + ⋯`. The second follows, since `a_i` does not depend on the
order of the `θ`.

**Checks.**
- For `d = 1`: `φ_0 − ϕ_0 = (θ*_1 − θ*_0)(θ_0 − θ_1)`.

*Needs:* §5.1, §4.2.

### 5.3 The classification

Let `ϑ_i = ∑_(h ≤ i) (θ_h − θ_(d−h)) / (θ_0 − θ_d)` for `0 ≤ i < d`. A parameter array
(`IsParameterArray`) consists of `θ_0, …, θ_d`, `θ*_0, …, θ*_d`, `φ_0, …, φ_(d−1)`,
`ϕ_0, …, ϕ_(d−1)` in `K` with

- `θ_i ≠ θ_j` and `θ*_i ≠ θ*_j` for `i ≠ j`;
- `φ_i ≠ 0` and `ϕ_i ≠ 0`;
- `φ_i = ϕ_0 ϑ_i + (θ*_(i+1) − θ*_0)(θ_i − θ_d)`;
- `ϕ_i = φ_0 ϑ_i + (θ*_(i+1) − θ*_0)(θ_(d−i) − θ_0)`;
- `(θ_(i−2) − θ_(i+1))/(θ_(i−1) − θ_i)` and `(θ*_(i−2) − θ*_(i+1))/(θ*_(i−1) − θ*_i)` are equal and
  independent of `i` for `2 ≤ i ≤ d − 1`.

Prove that the eigenvalue sequences and split sequences of a Leonard system form a parameter array,
and `isLeonardSystem_split_iff`: the split matrices of `θ, θ*, φ` form a Leonard system exactly when
there is a `ϕ` completing them to a parameter array. Together with §5.2: over every field, Leonard
systems up to isomorphism correspond to parameter arrays. This is Terwilliger's theorem; the book
proves an equivalent form over `ℂ`, in which the arrays are listed in seven families [BBIT,
Theorem 6.60, p. 306, Theorem 6.61, pp. 315–317, and Theorem 6.69, p. 327].

Route, necessity.
1. The last condition is §4.4, and `φ_i, ϕ_i ≠ 0` is §5.2.
2. `A` maps `V*_2 + ⋯ + V*_d` into `V*_1 + ⋯ + V*_d` exactly when
   `E*_0 (A − a_0)(A* − θ*_1) = 0`, and dually `A*` maps `V_0 + ⋯ + V_(d−2)` into
   `V_0 + ⋯ + V_(d−1)` exactly when `E_d (A* − a*_d)(A − θ_(d−1)) = 0` with `a*_d = tr(E_d A*)`
   [BBIT, Lemma 6.59, p. 305].
3. Put `φ'_i = φ_i − (θ_i − θ_d)(θ*_(i+1) − θ*_0)`. Evaluated on the split basis, the second
   condition of step 2 reads `φ'_i = φ'_0 + φ'_(i−1) (θ_i − θ_(d−1))/(θ_(i−1) − θ_d)` for
   `1 ≤ i ≤ d − 1`. The `ϑ_i` satisfy the same recurrence with `ϑ_0 = 1`, by the recurrences of
   §4.4, so `φ'_i = φ'_0 ϑ_i`, and this in turn implies both conditions of step 2; and `φ'_0 = ϕ_0`
   by §5.2. This is the third condition, and the fourth is the third for the system with `θ`
   reversed.

Route, sufficiency.
4. Let `A, A*` be the split matrices of a parameter array. They are diagonalizable with eigenvalues
   `θ_i` and `θ*_i`. Choose `β, γ, γ*, δ, δ*` as in §4.4. A computation on the split basis shows
   that they satisfy the two relations of §5.4.
5. Multiplying the first relation of §5.4 by `E_i` and `E_j` with `i ≠ j` gives
   `(θ_i² − βθ_iθ_j + θ_j² − γ(θ_i + θ_j) − δ) E_i A* E_j = 0`. As a polynomial in `θ_j` the factor
   is quadratic with roots `θ_(i−1), θ_(i+1)`, where the sequence is continued to `θ_(−1)` and
   `θ_(d+1)` by its recurrence. So `E_i A* E_j = 0` for `|i − j| > 1`, except possibly when
   `{i, j} = {0, d}`. The form of the split matrices gives `E_0 A* E_d = 0` for `d ≥ 2`, and step 2,
   read backwards, gives `E_d A* E_0 = 0`. The same holds with `A` and `A*` exchanged.
6. Irreducibility: `u_d` spans `V_d`, and as all `φ_i ≠ 0` its images under powers of `A*` span
   `V`; with step 5 this gives `E_(i−1) A* E_i ≠ 0` for all `i`. The reversed system, with split
   sequence `ϕ`, gives `E_(i+1) A* E_i ≠ 0`. A nonzero invariant subspace is a sum of some `V_i`,
   hence all of `V`.

**Checks.**
- `θ_i = θ*_i = d − 2i` with `φ_i = −2(i + 1)(d − i)` and `ϕ_i = 2(i + 1)(d − i)` is a parameter
  array over `ℚ`, checked for `d = 1, 2, 3, 4`.
- The equivalence was checked in exact arithmetic for `61` choices of `θ, θ*, φ` over `ℚ` with
  `1 ≤ d ≤ 3`: `51` are parameter arrays and `10` are not, and exactly the `51` give Leonard
  systems. In all `51` the sequence `ϕ` given by the fourth condition agrees with the formula of
  §5.2.
- For `d = 1` the third and fourth conditions both say `φ_0 − ϕ_0 = (θ*_1 − θ*_0)(θ_0 − θ_1)`.

*Needs:* §§5.1–5.2, §4.4.

### 5.4 The Askey–Wilson relations

Prove `IsLeonardSystem.exists_askeyWilson`: there are `β, γ, γ*, δ, δ*, ω, η, η* ∈ K` with

    A²A* − βAA*A + A*A² = γ(AA* + A*A) + δA* + γ*A² + ωA + η*
    A*²A − βA*AA* + AA*² = γ*(A*A + AA*) + δ*A + γA*² + ωA* + η

where `β, γ, γ*, δ, δ*` can be taken as in §4.4 [BBIT, Theorem 6.64, p. 319]. Prove the converse
for a tridiagonal system over an algebraically closed field: if it satisfies relations of this
form, it is a Leonard system [BBIT, Theorem 6.68, p. 327].

Route. By §4.4 the matrix `A²A* − βAA*A + A*A² − γ(AA* + A*A) − δA*` commutes with `A`, so it is a
polynomial in `A`; its entries between `V*_i` and `V*_j` vanish for `|i − j| > 2`, so the degree is
at most `2`, and comparing entries for `|i − j| = 2` gives the coefficient `γ*`. For the converse
take an eigenvector `u_0 ∈ U_0` of `LR` and show by induction that `L R^(i+1) u_0 ∈ K R^i u_0`; the
span of the `R^i u_0` is invariant.

*Needs:* §§4.2–4.4, §5.1.

### 5.5 The polynomials of a parameter array

For a parameter array put

    u_i(θ_j) = ∑_(n ≥ 0) ∏_(h < n) (θ*_i − θ*_h)(θ_j − θ_h) / φ_h

(`polyValue`); the sum stops at `n = min(i, j)`, so `u_i` is a polynomial of degree `i` in `θ_j`
and, symmetrically, a polynomial of degree `j` in `θ*_i`. Prove:

- *three-term recurrence.* `θ_j u_i(θ_j) = b_i u_(i+1)(θ_j) + a_i u_i(θ_j) + c_i u_(i−1)(θ_j)`,
  with `a_i` as in §5.2, `c_0 = b_d = 0`, the other `b_i, c_i` nonzero and `c_i + a_i + b_i = θ_0`;
  and the dual recurrence in `j`;
- `IsParameterArray.orthogonality`: there are nonzero `k_i`, `m_j` and `ν` with `k_0 = m_0 = 1` and

      ∑_i k_i u_i(θ_j) u_i(θ_l) = δ_jl ν / m_j,      ∑_j m_j u_i(θ_j) u_l(θ_j) = δ_il ν / k_i;

- *characterization.* Let `u` be a `(d + 1) × (d + 1)` matrix over `K` with `u_0j = u_i0 = 1` and
  let `θ`, `θ*` be sequences of distinct elements such that the rows of `u` satisfy a three-term
  recurrence with eigenvalues `θ_j` and its columns one with eigenvalues `θ*_i`, both irreducible
  as above. Then `θ, θ*` belong to exactly one parameter array, and `u_ij = u_i(θ_j)` for it

[BBIT, §6.3.1 and §6.3.6].

Route. Let `v ∈ V_0` be nonzero. Then the `E*_i v` form a basis in which `A` is irreducible
tridiagonal with constant row sums `θ_0`, and evaluating the split form gives the recurrence. An
irreducible tridiagonal matrix becomes symmetric after scaling by a nonsingular diagonal matrix
`diag(k_i)`, so the matrix `U = (u_i(θ_j))` satisfies `Uᵀ diag(k) U = diag(ν_j)` with all
`ν_j ≠ 0`; put `ν = ν_0` and `m_j = ν_0/ν_j`. The second relation is the inverse of the first. For
the characterization, the two recurrences define a Leonard system on `K^(d+1)`.

**Checks.**
- For the first array in the Checks of §5.3, `u_i(θ_j) = K_i(j)/C(d, i)` with `K_i` the binary
  Krawtchouk polynomials (Tau Ceti `TauCeti.krawtchouk`), `k_i = m_i = C(d, i)` and `ν = 2^d`.

*Needs:* §§5.1–5.3.

### 5.6 The eigenvalue sequences in closed form

Let `K` be algebraically closed and let `x_0, …, x_d` with `d ≥ 3` satisfy
`x_(i−2) − x_(i+1) = (β + 1)(x_(i−1) − x_i)` for `2 ≤ i ≤ d − 1`. Prove that there are `a, b, c ∈ K`
such that for all `i`

- `x_i = a + b qⁱ + c q⁻ⁱ` when `β ≠ ±2`, where `β = q + q⁻¹`;
- `x_i = a + b i + c i(i − 1)/2` when `β = 2`;
- `x_i = a + (−1)ⁱ (b + c i)` when `β = −2` and `2 ≠ 0` in `K`

[BBIT, §6.2.2, pp. 286–287]. Here `i(i − 1)/2` is the image of a natural number, so that the second
case includes characteristic `2`, where it also covers `β = −2`.

**Checks.**
- The eigenvalues of `J(n, k)` are of the second form with `c ≠ 0`, those of `H(D, q)` of the second
  form with `c = 0`. The first column of `P` for `J(6, 3)` in its second cometric order,
  `(9, −3, −1, 3)`, has `β = −4`.

*Needs:* §4.4.

## Layer 6: metric and cometric schemes

### 6.1 Irreducible modules are tridiagonal pairs

A symmetric scheme is metric for the given order of its classes (`IsMetricOrder`) when `p^k_1j = 0`
for `k > j + 1` and `p^(j+1)_1j ≠ 0`, and cometric for the given order of its idempotents
(`IsCometricOrder`) when the same holds for the `q^k_1j`. Under §1.6 these are the conditions of
AssociationSchemes §6.1 and DelsarteTheoryOfCodesAndDesigns §4.1.

For a scheme with both properties and a base point, put `A = A_1` and `A* = A*_1`. Prove that `A`
and `A*` generate the Terwilliger algebra, and `exists_isTridiagonalSystem_restrict`: on every
irreducible submodule `W` of `ℂ^X` they form a tridiagonal system, and there are `n, r, t` with
`r + n ≤ d` and `t + n ≤ d` such that the eigenvalues of `A` on `W` are `P_(t,1), …, P_(t+n,1)` and
those of `A*` are `Q_(r,1), …, Q_(r+n,1)`, in these orders [BBIT, Remark 6.30, p. 277]. So
`E_i W ≠ 0` exactly for `t ≤ i ≤ t + n` and `E*_i W ≠ 0` exactly for `r ≤ i ≤ r + n`, and by §4.3
`dim E_(t+i) W = dim E*_(r+i) W`.

Route. By §3.1, `E*_i A E*_j = 0` for `|i − j| > 1` and `E_i A* E_j = 0` for `|i − j| > 1`. The
`P_i1` are distinct because `A_1` generates the Bose–Mesner algebra, and the `Q_i1` are distinct
likewise. If the set of `i` with `E_i W ≠ 0` had a gap, the part of `W` below the gap would be
invariant.

**Checks.**
- The principal module has `n = d` and `r = t = 0`.

*Needs:* §§3.1–3.3, §§4.1–4.3, §1.6; AssociationSchemes §6.1; DelsarteTheoryOfCodesAndDesigns §4.1.

### 6.2 Leonard's theorem

Prove `exists_isParameterArray`: for a symmetric scheme that is metric and cometric for the given
orders, the sequences `θ_i = P_i1` and `θ*_i = Q_i1` belong to a parameter array over `ℂ`, and

    P_ji / k_i = Q_ij / m_j = u_i(θ_j)      for all i, j,

with the polynomials of §5.5; moreover the constants of §5.5 are the valencies `k_i`, the
multiplicities `m_j` and `ν = |X|` [BBIT, §6.3]. In particular all `P`, `Q`, `p^k_ij`, `q^k_ij` are
determined by the numbers `θ_0, …, θ_d, θ*_0, …, θ*_d, φ_0`.

Route. By §3.3 and §6.1 the pair acts on the principal module as a Leonard system. There
`v_i = A_i x̂₀` and `A_i = k_i u_i(A)`, since both sides satisfy the same three-term recurrence and
agree for `i = 0`; so `P_ji = k_i u_i(θ_j)`. The other equality is §1.3 for real matrices.

**Checks.**
- `H(D, q)`: `θ_i = θ*_i = (q − 1)D − q i`, `φ_i = −q(q − 1)(i + 1)(D − i)`,
  `ϕ_i = q(i + 1)(D − i)`; checked against the schemes `H(3, 2)`, `H(2, 3)` and `H(3, 3)`.
- `J(5, 2)`, standard order: `θ = (6, 1, −2)`, `θ* = (4, 2/3, −8/3)`, `φ = (−20, −40/3)`,
  `ϕ = (20/3, 40/3)`.
- `J(7, 3)`: `θ = (12, 5, 0, −3)`, `θ* = (6, 5/2, −1, −9/2)`, `φ = (−42, −42, −21)`,
  `ϕ = (21/2, 28, 63/2)`. For this scheme, the ones above, and `J(6, 3)`, all entries of `P` and `Q`
  were compared with `u_i(θ_j)`.

*Needs:* §§5.1–5.5, §6.1, §3.3, §1.3.

### 6.3 The balanced set theorem

Let the scheme be symmetric and fix an index `e`. Its representation graph (`reprGraph E e`) has
vertices `0, …, d`, with `i ≠ j` joined when `q^j_ei ≠ 0`. Call `E_e` weakly nondegenerate when
`Q_ie ≠ Q_0e` for all `i ≠ 0`; by §1.3 this says that the columns of `E_e` are pairwise distinct.
Prove that `E_e` is weakly nondegenerate exactly when its representation graph is connected [BBIT,
Proposition 2.101, p. 101].

For classes `i, j` the matrix `E_e` is `{i, j}`-balanced (`IsBalancedFor`) when for all `x ≠ y` the
vector

    ∑ {E_e ẑ : rel x z = i, rel y z = j} − ∑ {E_e ẑ : rel x z = j, rel y z = i}

is a multiple of `E_e x̂ − E_e ŷ`. Prove `isTree_reprGraph_iff_balanced`: for a weakly nondegenerate
`E_e` the representation graph is a tree exactly when `E_e` is `{i, j}`-balanced for all `i, j`
[BBIT, Theorem 2.102, p. 102]. Prove that the multiple is then
`p^k_ij (Q_ie − Q_je)/(Q_0e − Q_ke)` for `rel x y = k`.

Route. Fix `x₀` and `A* = A*_e(x₀)`. Let `𝓛` be the span of the `MA*N − NA*M` with `M, N` in the
Bose–Mesner algebra. By §3.1 a basis of `𝓛` is formed by the `E_i A* E_j − E_j A* E_i` with `i < j`
joined in the graph, so `dim 𝓛` is the number of edges. The `d` elements `A*A_k − A_kA*` with
`k ≥ 1` are independent when `E_e` is weakly nondegenerate, by looking at the row of `x₀`. So the
connected graph is a tree exactly when these span `𝓛`, that is when every `A_iA*A_j − A_jA*A_i` is a
combination of them. Read at the entry `(x, y)`, for all `x₀`, this is the balance condition.

**Checks.**
- The `5`-class scheme on `12` points that is the product of the distance schemes of the `4`-cycle
  and the triangle, `E_e` of multiplicity `4`: weakly nondegenerate, connected, not a tree, and not
  balanced.
- Weak nondegeneracy is needed: in `H(3, 2)` the idempotent of multiplicity `1` is balanced for all
  `i, j`, and its graph is not connected.

*Needs:* §§3.1–3.2, §1.3, §2.3; Mathlib `SimpleGraph.IsTree`.

### 6.4 Terwilliger's characterization of cometric distance-regular graphs

Prove `exists_isCometricOrder_of_balanced`: let a symmetric scheme with `d ≥ 3` classes be metric
for the given order of its classes and let `E_e` be weakly nondegenerate and `{1, 2}`-balanced.
Then the idempotents can be ordered as `E_0, E_e, …` so that the scheme is cometric [BBIT, Theorem
2.107, p. 105]. Conversely, if a scheme is cometric with `E_e` as first nontrivial idempotent,
`E_e` is weakly nondegenerate and balanced for all `i, j`, by §6.3, as the representation graph is
a path.

Route. As in §6.3 the hypothesis gives
`A_1A*A_2 − A_2A*A_1 = ∑_(k ≤ 3) g_k (A*A_k − A_kA*)` with
`g_k = p^k_12 (θ*_1 − θ*_2)/(θ*_0 − θ*_k)` and `θ*_i = Q_ie`.
1. `g_3 ≠ 0`. Otherwise `θ*_1 = θ*_2` and `A_1A*A_2 = A_2A*A_1`; with `A_2 = c_2⁻¹(A² − a_1A − k)`,
   where `A = A_1`, `c_2 = p^2_11`, `a_1 = p^1_11` and `k = k_1`, multiplying by `E_i` and `E_j` for
   adjacent `i, j` gives `θ_iθ_j = −k`. So each vertex has at most one neighbour, against
   connectedness with `d ≥ 2`.
2. Expressing `A_2, A_3` as polynomials in `A` gives a relation
   `A³A* − A*A³ − (β + 1)(A²A*A − AA*A²) = γ(A²A* − A*A²) + δ(AA* − A*A)`. Multiplying by `E_i` and
   `E_j` shows that for fixed `i` the `θ_j` with `j` adjacent to `i` are roots of one quadratic
   polynomial. So every vertex has at most two neighbours.
3. The vertex `0` has the only neighbour `e`, since `q^k_e0 = δ_ek`. A connected graph with these
   two properties is a path from `0`, which is the cometric condition.

**Checks.**
- In the distance schemes of `H(4, 2)`, `J(6, 3)` and the cycles of length `7` and `8` the weakly
  nondegenerate `{1, 2}`-balanced idempotents are exactly those that are the first of a cometric
  order: two of multiplicity `4`, two of multiplicity `5`, three and two respectively.

*Needs:* §6.3; AssociationSchemes §6.1; DelsarteTheoryOfCodesAndDesigns §4.1.

### 6.5 The binary Hamming schemes

For `H(D, 2)` with a base point, put `A = A_1` and `A* = A*_1` for the standard orders. Prove

- `A²A* − 2AA*A + A*A² = 4A*` and `A*²A − 2A*AA* + AA*² = 4A`;
- every irreducible submodule of `ℂ^X` is determined up to isomorphism by its first index `r` of
  §6.1, which satisfies `0 ≤ 2r ≤ D` and equals `t`; its dimension is `D − 2r + 1` and all its
  eigenspaces are lines; it occurs with multiplicity `C(D, r) − C(D, r − 1)` (`1` for `r = 0`);
- the Terwilliger algebra has dimension `∑_(0 ≤ 2r ≤ D) (D − 2r + 1)² = C(D + 3, 3)`.

Route. Identify `ℂ^X` with the `D`-th tensor power of `ℂ²`, so that `A` and `A*` become the sums
over the factors of `[[0, 1], [1, 0]]` and `diag(1, −1)`. The relations are checked on one factor.
On an irreducible module they are the relations of §5.4 with `β = 2`, `γ = γ* = 0`, `δ = δ* = 4`,
`ω = 0`, `η = η* = 0`, so it is a Leonard system by §5.4. The eigenvalue recurrence and the
vanishing of `tr A = 4⁻¹ tr [A*, [A*, A]]` make its eigenvalues `n, n − 2, …, −n`, whence
`n = D − 2r` and `r = t`. Counting `dim E*_i ℂ^X = C(D, i)` gives the multiplicities.

**Checks.**
- The dimensions are `4, 10, 20, 35` for `D = 1, 2, 3, 4`, computed from the generators.

*Needs:* §§3.1–3.3, §5.1, §§5.3–5.4, §6.1; DelsarteTheoryOfCodesAndDesigns §2.1, §4.1.

## Layer 7: designs

### 7.1 Weighted and relative designs

Let the scheme be symmetric and cometric. A function `χ : X → ℂ` is a `t`-design
(`IsWeightedDesign`) when `E_j χ = 0` for `1 ≤ j ≤ t`, and a `t`-design relative to `x₀`
(`IsRelativeDesign`) when `E_j χ` is a multiple of `E_j x̂₀` for `1 ≤ j ≤ t` [BBIT, Definition 4.7,
p. 151]. For the characteristic function of a set the first notion is that of
DelsarteTheoryOfCodesAndDesigns §3.1. Prove

- if `χ` is a `t`-design and `i + j ≤ t`, then `|X| E_i Δ_χ E_j = δ_ij (∑_x χ(x)) E_i`, where `Δ_χ`
  is the diagonal matrix of `χ` [BBIT, Lemma 4.6];
- every `t`-design is a relative `t`-design for every `x₀`, and the characteristic function of
  `{x : rel x x₀ = i}` is a relative `t`-design for every `t` and `i` [BBIT, Proposition 4.9,
  p. 151];
- *the binary case.* Let `x₀ = 0` in `H(n, 2)` and let `𝓑` be a family of `k`-subsets of
  `{1, …, n}`, seen as words of weight `k`. For `t ≤ k` its characteristic function is a `t`-design
  relative to `0` exactly when every `t`-set lies in the same number of members of `𝓑` [BBIT,
  Lemma 4.10, p. 152].

Route. For the first item, the squared norm of `E_i Δ_χ E_j` for real `χ`, expanded by the Krein
numbers, involves only the `E_l χ` with `q^l_ij ≠ 0`, hence `l ≤ i + j`; complex `χ` follow by
linearity. For the binary case, `E_j` projects onto the span of the characters
`x ↦ (−1)^|x ∩ S|` with `|S| = j`; so the left side says that `∑_(B ∈ 𝓑) (−1)^|B ∩ S|` depends only
on `|S|` for `|S| ≤ t`. As `(−1)^|B ∩ S| = ∑_(T ⊆ S, T ⊆ B) (−2)^|T|`, this holds exactly when the
number of members of `𝓑` containing `T` depends only on `|T|` for `|T| ≤ t`; and for `t ≤ k` a
`t`-design is a `j`-design for all `j ≤ t`.

**Checks.**
- The binary case was checked for every family of `k`-subsets of an `n`-set with `n ≤ 5` and every
  `t ≤ k` (`7778` cases).
- `t ≤ k` is needed: for `n = 3` and `𝓑 = {{1}}` every `2`-set lies in no member, but the
  characteristic function is not a relative `2`-design.

*Needs:* §§3.1–3.3, §1.4, §1.6; DelsarteTheoryOfCodesAndDesigns §2.1, §3.1, §4.1;
DistanceRegularGraphsCodesAndPolygons §9.1.

### 7.2 Delsarte's Assmus–Mattson theorem for cometric schemes

Prove `isRelativeDesign_restrict`: let `χ` be a `τ`-design in a symmetric cometric scheme and let
`s ≥ 1` be the number of `i ≠ 0` for which `χ` does not vanish on `{x : rel x x₀ = i}`. If
`t + s ≤ τ + 1`, then for every `i` the restriction of `χ` to that set is a `t`-design relative to
`x₀` [BBIT, Theorem 4.12, p. 156].

Route. For `i = 0` the restriction is a multiple of `x̂₀`. Otherwise let `f` be the polynomial of
degree `s − 1` with `f(θ*_i) = 1` and `f(θ*_j) = 0` for the other `j ≠ 0` met by `χ`, where
`θ*_j = Q_j1`. As `Q_jl` is a polynomial of degree `l` in `θ*_j`, one can write
`∑_j f(θ*_j) A_j = |X| ∑_(l < s) f_l E_l`. Applying `Δ_χ` to this matrix times `x̂₀` gives
`E*_i χ + f(θ*_0) χ(x₀) x̂₀`. Multiply by `E_j` with `1 ≤ j ≤ t` and use the first item of §7.1, as
`j + l ≤ τ`.

**Checks.**
- The extended Hamming code of length `8` and dimension `4` in `H(8, 2)`, `x₀ = 0`: it is a
  `3`-design with nonzero weights `4` and `8`, so `s = 2` and the theorem gives `t = 2`. By §7.3 the
  words of weight `4` even form a `3`-design, so for binary linear codes this theorem can be weaker
  than that of §7.3.

*Needs:* §7.1; DistanceRegularGraphsCodesAndPolygons §9.1.

### 7.3 The Assmus–Mattson theorem

Prove `assmus_mattson`: let `C` be a linear subspace of `𝔽₂ⁿ` with dual `D`, let every nonzero word
of `C` have weight at least `δ`, let `t < δ`, and suppose that the words of `D` have at most `δ − t`
different weights in `{1, …, n − t}`. Then for every `m` the supports of the words of weight `m` in
`C` form a `t`-design (every `t`-set lies in the same number of them), and so do the supports of the
words of weight `m` in `D` [BBIT, Theorem 4.1, p. 145, from Assmus and Mattson].

Route [BBIT, pp. 145–147]. Fix a `t`-set `T`. Let `C'` be the code of length `n − t` obtained from
`C` by deleting the coordinates in `T`, and `D₀` the code obtained from the words of `D` that
vanish on `T`, by the same deletion. As `t < δ`, the deletion is injective on `C`, and `D₀` is the
dual of `C'`. The nonzero words of `C'` have weight at least `δ − t`, and those of `D₀` have at
most `δ − t` weights, so the MacWilliams identities for the weights below `δ − t` determine the
weight distribution of `D₀`, independently of `T`; then the same holds for `C'`. So for `m ≤ n − t`
the number of words of weight `m` of `D` vanishing on `T` does not depend on `T`; the complements
of their supports form a `t`-design and hence so do the supports. For `m > n − t` use sets of size
`n − m` instead. For `C` use induction on `m`, counting the words of `C'` of weight `m − t` by the
size of the intersection of the support with `T`.

**Checks.**
- The extended Hamming code of length `8` is its own dual with weights `0, 4, 8` and `δ = 4`. For
  `t = 3` the weights in `{1, …, 5}` are `{4}`, and `1 ≤ 4 − 3`; the `14` words of weight `4` form a
  `3`-design, and not a `4`-design.
- The case `C = 0` holds for every `δ` and `t`: the supports in `D` are all sets.

*Needs:* Tau Ceti `TauCeti.krawtchouk`, `TauCeti.natCard_mul_weightDistribution_euclideanDual`
(the MacWilliams identity).

### 7.4 The scheme of a spherical design

Let `Y` be a spherical `t`-design on the unit sphere of a real inner product space of dimension `n`
(`IsSphericalDesign t Y 1`), and let `1 = α_0, α_1, …, α_s` be the distinct inner products of
members of `Y`. Prove

- if `t ≥ s − 1`, for each `i` the number of `y ∈ Y` with `⟨x, y⟩ = α_i` is the same for all
  `x ∈ Y`;
- `isCometric_of_isSphericalDesign`: if `t ≥ 2s − 2`, the relations `⟨x, y⟩ = α_i` form a symmetric
  scheme on `Y`, cometric for an order of its idempotents in which `E_1 = (n/|Y|) (⟨x, y⟩)_(x, y)`
  when `s ≥ 2`

[BBIT, Theorem 5.18, p. 190, from Delsarte, Goethals and Seidel].

Route. For the first item, the averages over `Y` of `y ↦ ⟨x, y⟩^r` for `r ≤ s − 1` are those over
the sphere, so do not depend on `x`; solve the Vandermonde system for the numbers of `y` with
`⟨x, y⟩ = α_i`, `i ≥ 1`. For the second let `s ≥ 2`, so `n ≥ 2`, and for `j ≤ s − 1` let `κ_j` be
the reproducing kernel of the functions on the sphere given by polynomials of degree `≤ j`, for the
normalised measure. By invariance under the orthogonal group `κ_j(x, y)` is a polynomial of degree
exactly `j` in `⟨x, y⟩`. As products of two such functions have degree at most `2s − 2 ≤ t`,
averages over `Y` compute their inner products, so `|Y|⁻¹ κ_j`, restricted to `Y × Y`, is the
orthogonal projection onto the restrictions to `Y`. Put `E_j = |Y|⁻¹ (κ_j − κ_(j−1))` for `j < s`
and `E_s = I − E_0 − ⋯ − E_(s−1)`. These are orthogonal idempotents in the span of the `s + 1`
matrices `A_i` of the relations. `E_s ≠ 0`, since otherwise the polynomial `κ_(s−1)` of degree
`s − 1` would vanish at the `s` numbers `α_1, …, α_s`. So the `E_j` are a basis of the span, which
is therefore closed under multiplication; this gives the scheme. The cometric condition follows by
comparing degrees in `E_1 ∘ E_j`. For `s = 1` the scheme has one class.

**Checks.**
- The regular pentagon (`s = 2`, a `4`-design), the hexagon (`s = 3`, a `5`-design), the octahedron
  (`s = 2`, a `3`-design) and the icosahedron (`s = 3`, a `5`-design) give cometric schemes.
- The hypothesis `t ≥ 2s − 2` cannot be replaced by `t ≥ 2s − 3`: the triangular prism with square
  sides, inscribed in the unit sphere, has `s = 2` and is a `1`-design and not a `2`-design, and its
  relations do not form a scheme.
- It is not necessary: the cube has `s = 3`, is a `3`-design and not a `4`-design, and gives a
  cometric scheme.

*Needs:* §§1.1–1.4, §1.6; DelsarteTheoryOfCodesAndDesigns §4.1; LatticePackingsAndPerfectForms §5.1;
Mathlib `Matrix.vandermonde`, `MeasureTheory.Measure.toSphere`.

## Scope and ownership

This roadmap owns commutative association schemes over `ℂ` with their idempotents, eigenmatrices
and Krein numbers; the schemes of a finite group and of a transitive action; self-duality, fusion,
closed sets, primitivity, subschemes and quotients; the Terwilliger algebra and its modules;
tridiagonal pairs and Leonard pairs over a field, with the classification of the latter and their
polynomials; the application of these to schemes that are metric and cometric; the balanced set
theorems; relative designs, the Assmus–Mattson theorem for binary codes and its version for
cometric schemes; and the scheme of a spherical design with few distances.

Left to other roadmaps, and not restated:

- AssociationSchemes owns symmetric schemes over `ℝ`. Layer 1 states the wider theory over `ℂ`; for
  a symmetric scheme §1.6 identifies the two, and no result of that roadmap is a target here in its
  real form. It also owns the equivalence of metric and `P`-polynomial schemes (its §6.1) and
  Delsarte's inequalities.
- DelsarteTheoryOfCodesAndDesigns owns the Hamming scheme as a scheme, cometric schemes, the
  cometric property of the Johnson and Hamming schemes, designs in schemes with their combinatorial
  meaning, and the bounds for designs and codes, also on the sphere.
- DistanceRegularGraphsCodesAndPolygons owns distance-regular graphs and the equivalence of
  cometric and `Q`-polynomial schemes (its §9.1).
- LatticePackingsAndPerfectForms owns spherical designs as such.
- BoundsOnCodes owns codes over finite alphabets; the MacWilliams identity is in Tau Ceti.

Outside the scope: coherent configurations and noncommutative schemes; the classification of
tridiagonal pairs that are not Leonard pairs; the classification of schemes that are metric and
cometric; the Assmus–Mattson theorem over fields with more than two elements; tight designs, regular
semilattices and Euclidean designs.

## Exact supplier contracts

### From Mathlib

- `CompleteOrthogonalIdempotents`, `Matrix.hadamard`, `Matrix.PosSemidef.hadamard`,
  `Matrix.IsHermitian`, `Matrix.trace`, `Matrix.vandermonde`.
- `Module.End.eigenspace`, `DirectSum.IsInternal`, `LinearMap.toMatrix`, `Algebra.adjoin`,
  `IsSemisimpleRing`.
- `ConjClasses`, `FDRep.char_orthonormal`, `AddChar`, `MulAction`.
- `SimpleGraph.fromRel`, `SimpleGraph.Connected`, `SimpleGraph.IsTree`.
- `MeasureTheory.Measure.toSphere`.

### From Tau Ceti

- `TauCeti.IsAssocScheme`, `TauCeti.adjMat`, `TauCeti.valency`, `TauCeti.intersectionNumber`, used
  in §1.6.
- `TauCeti.krawtchouk` and `TauCeti.natCard_mul_weightDistribution_euclideanDual`, used in §5.5
  (a Check) and §7.3.

### From TauCetiRoadmap.AssociationSchemes

- 1.1, 1.2, 2.1, 3.1: the real Bose–Mesner algebra, idempotents, eigenmatrices and Krein parameters,
  identified with those of Layer 1 in §1.6.
- 6.1: a metric scheme is `P`-polynomial, that is `A_k` is a polynomial of degree `k` in `A_1`, used
  in §§6.1 and 6.4.

### From TauCetiRoadmap.DelsarteTheoryOfCodesAndDesigns

- 2.1: the Hamming scheme with its idempotents in the standard order, used in §§6.5 and 7.1.
- 3.1: designs in a scheme, compared with weighted designs in §7.1.
- 4.1: the definition of cometric schemes, used in Layers 6 and 7, and the cometric property of the
  Hamming schemes, used in §§6.5 and 7.1.

### From TauCetiRoadmap.DistanceRegularGraphsCodesAndPolygons

- 9.1: in a cometric scheme `Q_ij` is a polynomial of degree `j` in `Q_i1`, used in §§7.1 and 7.2.

### From TauCetiRoadmap.LatticePackingsAndPerfectForms

- 5.1: `polynomialsOfDegreeLE` and `IsSphericalDesign`, copied in `Suggested.lean` and used in §7.4.

## References

- [BBIT] Eiichi Bannai, Etsuko Bannai, Tatsuro Ito and Rie Tanaka, *Algebraic Combinatorics*, De
  Gruyter Series in Discrete Mathematics and Applications 5, De Gruyter, 2021,
  [doi:10.1515/9783110630251](https://doi.org/10.1515/9783110630251). Locators are to its numbered
  results and printed pages. Where a printed statement needs a correction, this roadmap states the
  corrected form: the base-point conventions of §3.3 for nonsymmetric schemes, the index
  conventions in the route of §4.2, and "exactly when" for the two conditions of §5.3, step 2,
  which the book prints as necessary conditions and uses in both directions.
- Original sources of the main results, cited through the bibliography of [BBIT]; the statements and
  locators used in this roadmap are those of [BBIT].
  - Fusion criterion (§2.2): Ei. Bannai, *Subschemes of some association schemes*, J. Algebra 144
    (1991), 167–188; M. E. Muzichuk, Ph.D. thesis, Kiev State University, 1987.
  - Terwilliger algebra (Layer 3): P. Terwilliger, *The subconstituent algebra of an association
    scheme I, II, III*, J. Algebraic Combin. 1 (1992), 363–388; 2 (1993), 73–103; 2 (1993),
    177–210.
  - Tridiagonal pairs (Layer 4): T. Ito, K. Tanabe and P. Terwilliger, *Some algebra related to P-
    and Q-polynomial association schemes*, in: Codes and Association Schemes, DIMACS Ser. Discrete
    Math. Theoret. Comput. Sci. 56 (2001), 167–192.
  - Leonard pairs (Layer 5): P. Terwilliger, *Two linear transformations each tridiagonal with
    respect to an eigenbasis of the other*, Linear Algebra Appl. 330 (2001), 149–203;
    P. Terwilliger and R. Vidunas, *Leonard pairs and the Askey–Wilson relations*, J. Algebra Appl.
    3 (2004), 411–426.
  - Leonard's theorem (§6.2): D. A. Leonard, *Orthogonal polynomials, duality and association
    schemes*, SIAM J. Math. Anal. 13 (1982), 656–663.
  - Balanced sets (§§6.3–6.4): P. Terwilliger, *A characterization of P- and Q-polynomial
    association schemes*, J. Combin. Theory Ser. A 45 (1987), 8–26, and *A new inequality for
    distance-regular graphs*, Discrete Math. 137 (1995), 319–332.
  - Relative designs (§§7.1–7.2): P. Delsarte, *Pairs of vectors in the space of an association
    scheme*, Philips Res. Rep. 32 (1977), 373–411.
  - Assmus–Mattson theorem (§7.3): E. F. Assmus and H. F. Mattson, *New 5-designs*, J. Combin.
    Theory 6 (1969), 122–151.
  - Spherical designs (§7.4): P. Delsarte, J.-M. Goethals and J. J. Seidel, *Spherical codes and
    designs*, Geom. Dedicata 6 (1977), 363–388.
