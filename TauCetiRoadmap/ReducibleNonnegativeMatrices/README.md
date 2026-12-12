# Roadmap: reducible nonnegative matrices

**Summary.** The Perron–Frobenius theorem in its sharp form concerns irreducible nonnegative
matrices: the spectral radius is a simple eigenvalue with an eigenvector whose entries are all
positive. A general nonnegative matrix breaks into irreducible pieces, its classes, and this
roadmap develops the theory that tells, from the classes, their radii and the way they reach one
another, what is left of the irreducible picture. The classes are the strongly connected
components of the directed graph with an arrow `i → j` when the entry `(i, j)` is positive,
ordered by reachability; a class is basic when the spectral radius of its diagonal block is the
spectral radius of the matrix, and final when it reaches no other class.

The headline theorems are these.

- *The Frobenius normal form.* After a relabelling of the indices the matrix is block upper
  triangular with the classes as diagonal blocks, each irreducible or a single zero; the
  characteristic polynomial factors over the blocks and the spectral radius is the largest radius
  of a class.
- *Nonnegative eigenvectors.* The Frobenius–Victory theorem: a real `r` is the eigenvalue of a
  nonzero nonnegative eigenvector exactly when it is the radius of a class whose radius exceeds
  that of every class below it; for each such class there is one that is positive on the classes
  below it and zero elsewhere, unique up to a scalar among the eigenvectors for `r` that vanish
  outside those classes. Frobenius's criterion: there is an eigenvector with positive entries
  exactly when the basic classes are the final ones. On a nonempty index set the
  Collatz–Wielandt infimum, over vectors `x` with positive entries, of `max (Ax)ᵢ / xᵢ` equals
  the spectral radius, and it is attained exactly when every basic class is final.
- *The generalized eigenspace of the spectral radius.* Its dimension is the number of basic
  classes; it has a preferred basis of nonnegative vectors, one for each basic class, on which
  `A − ρ` acts by a nonnegative triangular matrix read off from the order of the basic classes;
  and Rothblum's index theorem: the size of the largest Jordan block for `ρ` is the largest number
  of basic classes in a chain.
- *Stochastic matrices.* A nonnegative matrix with row sums at most one has spectral radius less
  than one exactly when every index reaches a row with sum less than one. For a row-stochastic
  matrix the eigenvalue `1` is semisimple of multiplicity the number of final classes, and the
  Cesàro means of the powers converge to a row-stochastic idempotent of that rank.

The roadmap builds on Mathlib's irreducible matrices and block triangular matrices, and on Tau
Ceti's strongly connected components of a quiver with their reachability order and its
Perron–Frobenius theorem for nonnegative and irreducible matrices, which supplies the Perron
vectors of the irreducible blocks, the simplicity of their Perron roots and the Collatz–Wielandt
bounds; the routes here induct along the order of the classes. The irreducible theory, and its
periodic refinement in PeriodicNonnegativeMatrices, is not restated. Layers 1 to 4 treat the normal
form, eigenvectors, the generalized eigenspace and stochastic matrices.

## Conventions

- **Matrices.** `A : Matrix n n ℝ` with `[Fintype n] [DecidableEq n]`; the index type may be
  empty. Nonnegativity is the hypothesis `∀ i j, 0 ≤ A i j`, as in Tau Ceti's Perron–Frobenius
  files. Irreducibility is Mathlib's `Matrix.IsIrreducible`: nonnegative entries and, in the quiver
  `Matrix.toQuiver A` with an arrow `i ⟶ j` when `0 < A i j`, a path of positive length from every
  index to every index.
- **Classes.** The classes of `A` are the strongly connected components of `Matrix.toQuiver A`,
  Tau Ceti's `Quiver.StronglyConnectedComponent` for that quiver. Define `Class A` as this type,
  `classOf A i` as the class of the index `i` (`Quiver.StronglyConnectedComponent.mk`), and give
  `Class A` Tau Ceti's partial order `Quiver.StronglyConnectedComponent.instPartialOrder`:
  `classOf A i ≤ classOf A j` iff there is a path, possibly empty, from `i` to `j`
  (`Quiver.StronglyConnectedComponent.mk_le_mk`). It is a finite type. The quiver and order are
  the ones Tau Ceti and Mathlib already use, so the roadmap sits on them rather than on a separate
  accessibility relation.
- **Final, initial, trivial.** A class is final when it is maximal (`IsMax`): no positive entry
  leads out of it. It is initial when it is minimal (`IsMin`). A class is trivial when it is a
  single index `i` with `A i i = 0`; it is the only kind of class whose block is not irreducible.
- **Blocks and radii.** `block A C` is the principal submatrix of `A` on the indices of the class
  `C`, indexed by the subtype `{i // classOf A i = C}`. Spectral radii are those of the
  complexified matrix, Mathlib's `spectralRadius ℂ (A.map (↑))` with values in `[0, ∞]`, as in
  Tau Ceti; `classRadius A C` is that of `block A C`, and `radius A` is the real number
  `(spectralRadius ℂ (A.map (↑))).toReal`, written `ρ`. A trivial class has radius `0`.
- **Basic and distinguished classes.** A class `C` is basic (`IsBasic A C`) when
  `classRadius A C` is the spectral radius of `A`. A class `C` is distinguished when
  `classRadius A D < classRadius A C` for every class `D < C`.
- **Eigenspaces.** Over `ℝ`, through `Matrix.toLin' A`: `Module.End.eigenspace`,
  `Module.End.maxGenEigenspace` (the generalized eigenspace) and
  `Module.End.maxGenEigenspaceIndex` (the least `k` with `ker (A − ρ)ᵏ` equal to it, the size of
  the largest Jordan block). Algebraic multiplicity is `Polynomial.rootMultiplicity` in
  `Matrix.charpoly`.
- **Dictionary.** Gantmacher [G] writes the normal form block lower triangular, so that his
  isolated blocks are our final classes. Schneider [S] and Hershkowitz–Schneider [HS] say that
  `j` accesses `i` when there is a path from `j` to `i`; their "`D` accesses `C`" is `D ≤ C`
  here, their final classes are our final classes, and their singular vertices of `ρI − A` are our
  basic classes. Eigenvectors in [G], [S], [HS] and here are column vectors, `A x = r x`.
- **The resolvent fact.** Let `B` be a nonnegative square matrix whose spectral radius is less
  than the real `t`; then `t > 0`. The matrix `t − B` is invertible with nonnegative inverse
  `X`: apply supplier 1.3 of RegularSplittingsAndMMatrices to `t⁻¹ B`. Iterating
  `X = t⁻¹ + t⁻¹ B X` gives `X ≥ t⁻¹ (1 + t⁻¹ B + ⋯ + t⁻ᵏ Bᵏ)` entrywise for every `k`. Hence
  `X ≥ t⁻¹ • 1` entrywise, so `X v ≥ t⁻¹ v` for `v ≥ 0`; and when `B` is irreducible, or is the
  `1 × 1` zero matrix, every entry of `X` is positive (Mathlib
  `Matrix.pow_apply_pos_iff_nonempty_path`), so `X v` has positive entries for every nonzero
  `v ≥ 0`. It is used in 2.2, 2.3 and 2.5.

## Layer 1: Classes and the Frobenius normal form

### 1.1 The classes and the normal form

Prove `block_isIrreducible_or`: for a nonnegative `A` and a class `C`, `block A C` is irreducible,
or `C` is trivial (a single index `i` with `A i i = 0`).

Prove `exists_blockTriangular`: for a nonnegative `A` there is `b : n → ℕ` with
`A.BlockTriangular b` (Mathlib: `b j < b i → A i j = 0`) whose fibres are exactly the classes,
`b i = b j ↔ classOf A i = classOf A j`. This is the Frobenius normal form ([G], ch. XIII §4,
(69), pp. 74–75; [S] §2, p. 164).

Route. For the first statement: let `i, j` be in `C`, and take paths `i → j` and `j → i`. Every
vertex `k` on the first path has paths `i → k` and `k → j → i`, so `k` is in `C`: the path stays in
`C` and is a path in the quiver of `block A C`. If `C` has two distinct indices, composing a path
`i → j` with one `j → i` gives positive-length paths between all pairs, including `i` to `i`. If
`C = {i}`, a positive-length path from `i` to `i` inside `C` is a loop, which exists iff
`0 < A i i`. Nonnegativity of the block is that of `A`. For the second statement: a positive entry
`A i j` is an arrow, so `classOf A i ≤ classOf A j`. Compose `classOf A` with a strictly monotone
map from the finite partial order `Class A` to `ℕ` (from Mathlib's `toLinearExtension`, or by
counting the classes strictly below); if `b j < b i` then `classOf A i ≤ classOf A j` fails, so
`A i j` is not positive and, being nonnegative, is zero. Injectivity of the map on classes gives
the fibres.

**Checks.**
- `[[0, 1], [0, 0]]`: two trivial classes `{0} < {1}`, neither block irreducible.
  `[[1, 1], [0, 1]]`: classes `{0} < {1}`, both irreducible `1 × 1` blocks.
- Nonnegativity is needed: for `[[0, −1], [1, 0]]` the quiver has only the arrow `1 ⟶ 0`, so the
  classes are `{1} < {0}`, but the entry `A 0 1 = −1` is nonzero below the order, and no labelling
  with these fibres makes `A` block triangular.
- On the empty index type there are no classes and both statements are vacuous.

*Needs:* Mathlib `Matrix.toQuiver`, `Matrix.IsIrreducible`, `Matrix.BlockTriangular`,
`toLinearExtension`; Tau Ceti `Quiver.StronglyConnectedComponent.mk_le_mk`. (Proved here.)

### 1.2 The characteristic polynomial

Prove `charpoly_eq_prod_block`: for a nonnegative `A`,
`A.charpoly = ∏ C : Class A, (block A C).charpoly`.

Route. Mathlib's `Matrix.BlockTriangular.charpoly` applied to the labelling `b` of 1.1 gives
`A.charpoly = ∏ a ∈ Finset.image b Finset.univ, (A.toSquareBlock b a).charpoly`. The map
`C ↦ b i` for any `i` with `classOf A i = C` is a bijection from `Class A` onto
`Finset.image b Finset.univ` (classes are nonempty by `mk_surjective`, and fibres of `b` are
classes), and for `a = b i` the square block is `block A (classOf A i)` reindexed by the
equivalence `{j // b j = b i} ≃ {j // classOf A j = classOf A i}`; `Matrix.charpoly_reindex`
finishes. This is the factorization used in [G], ch. XIII §3, proof of Proposition 4, p. 70.

**Checks.**
- `[[1, 1], [0, 2]]`: `(X − 1)(X − 2)`, the product over the classes `{0}` and `{1}`.
- `[[0, 1], [1, 0]]`: one class, and the statement is trivial; `[[0, 1], [0, 0]]`: `X · X`.
- Empty index type: both sides are `1`.

*Needs:* 1.1; Mathlib `Matrix.BlockTriangular.charpoly`, `Matrix.charpoly_reindex`.
(Proved here.)

### Examples

The matrices `[[0, 1], [0, 0]]`, `[[1, 1], [0, 1]]`, `[[1, 1], [0, 2]]`, `[[2, 1], [0, 1]]`,
`[[1, 0], [0, 2]]`, the `1 × 1` zero matrix and the empty matrix, used throughout the roadmap.

### Dependencies

Mathlib `Matrix.toQuiver`, `Matrix.IsIrreducible`, `Matrix.BlockTriangular`,
`Matrix.BlockTriangular.charpoly`, `Matrix.charpoly_reindex`, `Matrix.submatrix`,
`toLinearExtension`; Tau Ceti `Quiver.StronglyConnectedComponent`,
`Quiver.StronglyConnectedComponent.instPartialOrder`, `Quiver.StronglyConnectedComponent.mk_le_mk`,
`Quiver.StronglyConnectedComponent.mk_surjective`. No other layer.

## Layer 2: The spectral radius and nonnegative eigenvectors

### 2.1 The spectral radius is the largest radius of a class

Prove `spectralRadius_eq_iSup_classRadius`: for a nonnegative `A`,
`spectralRadius ℂ (A.map (↑)) = ⨆ C : Class A, classRadius A C`.

([G], ch. XIII §3, Proposition 4, pp. 69–70, for the normal form with two diagonal blocks.)

Route. By `Matrix.charpoly_map` the characteristic polynomial of `A.map (↑)` is the image of that
of `A`, and similarly for each block, whose complexification is the block of the complexification.
By 1.2 and `Matrix.mem_spectrum_iff_isRoot_charpoly` over `ℂ`, the spectrum of `A.map (↑)` is the
union of the spectra of the complexified blocks. The spectral radius is the supremum of `‖μ‖₊`
over the spectrum, and a supremum over a finite union is the supremum of the suprema. On the empty
index type both sides are `0`.

**Checks.**
- `[[1, 1], [0, 2]]`: radii `1` and `2`, spectral radius `2`. `[[0, 1], [0, 0]]`: `0`.
- `[[0, 1], [1, 0]]`: a single class of radius `1`, the radius being attained at `±1`.

*Needs:* 1.2; Mathlib `Matrix.charpoly_map`, `Matrix.mem_spectrum_iff_isRoot_charpoly`,
`spectralRadius`. (Proved here.)

### 2.2 Nonnegative eigenvectors: the Frobenius–Victory theorem

Prove `exists_nonneg_eigenvector_iff`: for a nonnegative `A` and a real `r`, there is a nonzero
`x ≥ 0` with `A *ᵥ x = r • x` iff `0 ≤ r` and some distinguished class `C` has
`classRadius A C = ENNReal.ofReal r`.

Prove `exists_eigenvector_of_distinguished`: if `0 ≤ r` and `C` is a distinguished class of radius
`r`, there is `x` with `A *ᵥ x = r • x`, `0 < x i` when `classOf A i ≤ C` and `x i = 0`
otherwise, and every `y` with `A *ᵥ y = r • y` vanishing at the indices `i` with
`¬ classOf A i ≤ C` is a multiple of `x`.

([S] Theorem 3.7, p. 168, after Frobenius and Victory; the extremal nonnegative eigenvectors are
described with proof in [HS] Corollary 5.13 and Remark 5.14, pp. 20–21.)

Route, by induction along the order of the classes. Write `W = {i | classOf A i ≤ C}`. For a class
`D` and a vector `x`, the rows of `D` read `(A x)_D = block A D · x_D + b_D` with
`b_D = Σ A i j x j` over `i ∈ D` and `j` in classes strictly above `D`, because a positive entry
`A i j` forces `classOf A i ≤ classOf A j`.

- *Existence.* Put `x = 0` off `W`. On `C`: if `C` is trivial then `r = 0` and `x_C = 1`;
  otherwise `x_C` is the positive Perron vector of the irreducible `block A C`
  (`Matrix.IsIrreducible.exists_mulVec_eq_smul`), whose eigenvalue is its radius
  (`Matrix.spectralRadius_eq_of_mulVec_eq_smul`), that is `r`. For a class `D < C`, treated after
  every class of `W` above it, `classRadius A D < r` (distinguished), so `r > 0`. A path from `D`
  to `C` leaves `D` by an arrow into a class `E` with `D < E ≤ C`, where `x` is already positive,
  so `b_D ≥ 0` is nonzero, and `x_D = (r − block A D)⁻¹ b_D` has positive entries by the resolvent
  fact (Conventions), also when `D` is trivial. Then `(A x)_D = r x_D` on every class of `W`; for
  `i ∉ W` every `j` with `0 < A i j` lies outside `W` (else `classOf A i ≤ C`), so `(A x) i = 0`.
- *Uniqueness.* Let `y` vanish off `W` with `A *ᵥ y = r • y`. No class of `W` lies strictly above
  `C`, so `block A C · y_C = r y_C`; by `Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`
  (or directly when `C` is trivial) `y_C = c x_C`. If `z = y − c x` is nonzero, take a class `D`
  maximal among those where `z` is nonzero; it lies in `W` and below `C`, and
  `block A D · z_D = r z_D`, so `r` is an eigenvalue of the block and `r ≤ classRadius A D < r`, a
  contradiction (Tau Ceti `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul` and the definition of
  `spectralRadius` as a supremum over the spectrum).
- *Necessity.* Let `x ≥ 0` be nonzero with `A x = r x`. At an `i` with `x i > 0`,
  `0 ≤ (A x) i = r x i` gives `0 ≤ r`. Take `C` maximal among the classes where `x` is nonzero:
  `block A C · x_C = r x_C`. If `C` is trivial, `r x_C = 0` and `r = 0`, its radius; otherwise
  `x_C` has positive entries (`Matrix.IsIrreducible.pos_of_mulVec_eq_smul`) and `r` is its
  radius. If `r = 0`, no class is below `C`: for `i` in such a class and a path of length `k ≥ 1`
  to `j ∈ C`, `0 = rᵏ x i = (Aᵏ x) i ≥ (Aᵏ) i j · x j > 0`. If `r > 0`, the same inequality gives
  `x i > 0` for every `i` with `classOf A i ≤ C`. For `D < C`, `b_D` is then nonzero and
  `block A D · x_D ≤ r x_D` with `x_D` positive and strict inequality in some row. If `D` is
  trivial its radius is `0 < r`. Otherwise take the positive Perron vector `u` of
  `(block A D)ᵀ` (`Matrix.IsIrreducible.transpose`), for the eigenvalue `classRadius A D` (Mathlib
  `Matrix.spectralRadius_transpose`); then `r u ⬝ᵥ x_D = classRadius A D · u ⬝ᵥ x_D + u ⬝ᵥ b_D` with
  `u ⬝ᵥ b_D > 0`, so `classRadius A D < r`.

**Checks.**
- `[[1, 1], [0, 2]]`: `r = 1` has `(1, 0)` (class `{0}`, nothing below); `r = 2` has `(1, 1)`.
- `[[2, 1], [0, 1]]`: the class `{1}` of radius `1` lies above `{0}` of radius `2`, so it is not
  distinguished, and indeed the eigenvectors for `1` are the multiples of `(1, −1)`.
- `[[1, 1], [0, 1]]`: only `{0}` is distinguished for `r = 1`, eigenvector `(1, 0)`; the class
  `{1}` has a class of the same radius below it.
- `0 ≤ r` is needed in the statement: for `r < 0`, `ENNReal.ofReal r = 0` is the radius of the
  trivial class of the `1 × 1` zero matrix, which has no eigenvector for `r`.
- Empty index type: both sides are false.

*Needs:* 2.1 (radii are at most the spectral radius); the resolvent fact; Tau Ceti
`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.pos_of_mulVec_eq_smul`,
`Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`;
Mathlib `Matrix.IsIrreducible.transpose`, `Matrix.spectralRadius_transpose`,
`Matrix.pow_apply_pos_iff_nonempty_path`. (Proved here.)

### 2.3 Positive eigenvectors: Frobenius's criterion

Prove `exists_pos_eigenvector_iff`: a nonnegative `A` has an eigenvector with positive entries iff
its basic classes are exactly its final classes.

([G], ch. XIII §4, Theorem 6, pp. 77–78, with proof; [S] Corollary 3.5, p. 167.)

Route. *Necessity* ([G]'s argument): if `x` has positive entries and `A x = r x`, then on a
nonempty index type `r` is the spectral radius `ρ` (Tau Ceti
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`). With the notation of 2.2,
`block A C · x_C + b_C = ρ x_C`, and `b_C` is zero iff `C` is final. A final class has a positive
eigenvector of its block for `ρ`, so it is basic. A class that is not final has `b_C ≥ 0` nonzero,
and the transposed Perron vector argument of 2.2 (or `ρ x_C = b_C ≠ 0` for a trivial class) gives
`classRadius A C < ρ`. *Sufficiency*: build `x` class by class from the top. A final class is
basic, so its block has radius `ρ`; take its Perron vector, or `1` if it is trivial (then
`ρ = 0`). A class `C` that is not final is not basic, so `classRadius A C < ρ` by 2.1, `b_C` is
nonzero and nonnegative, and `x_C = (ρ − block A C)⁻¹ b_C` is positive by the resolvent fact.
Then `A x = ρ x`.

**Checks.**
- `[[1, 1], [0, 2]]`: basic = final = `{1}`, eigenvector `(1, 1)`.
- `[[1, 1], [0, 1]]` (both classes basic, `{0}` not final) and `[[2, 1], [0, 1]]` (basic `{0}` not
  final): no positive eigenvector. `[[1, 0], [0, 2]]`: `{0}` is final but not basic: none.
- `1 × 1` zero matrix: the trivial class is basic and final, eigenvector `(1)` for `0`.
- Empty index type: both sides hold.

*Needs:* 2.1, 2.2's notation and Perron-vector argument; the resolvent fact; Tau Ceti
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.IsIrreducible.exists_mulVec_eq_smul`.
(Proved here.)

### 2.4 Positive eigenvectors of a matrix and its transpose

Prove `exists_pos_eigenvector_and_transpose_iff`: a nonnegative `A` and its transpose both have
eigenvectors with positive entries iff no positive entry joins two different classes and every
class is basic, that is, `A` is, up to a relabelling, block diagonal with diagonal blocks of the
same spectral radius.

([G], ch. XIII §4, Theorem 7, pp. 78–79, with proof.)

Route. The quiver of `Aᵀ` is that of `A` with arrows reversed, so it has the same classes with
the opposite order, and the block of `Aᵀ` on a class is the transpose of the block of `A`, with the
same radius (`Matrix.spectralRadius_transpose`). By 2.3 for `A` and for `Aᵀ`, the left side says
that the basic classes of `A` are exactly the final classes and exactly the initial classes. Given
this, every class is basic: a nonbasic class `D` is not initial, so a minimal class `E` below it
exists; `E` is initial, hence basic, hence final, contradicting `E < D`. So every class is both
final and initial and no arrow joins two classes. Conversely the right side makes every class
basic, final and initial.

**Checks.**
- `[[1, 0], [0, 1]]`: both hold. `[[1, 0], [0, 2]]`: no arrow between classes, but `{0}` is not
  basic, and indeed `A` has no positive eigenvector.
- `[[1, 1], [0, 1]]`: all classes basic, but an arrow joins them; `A` has no positive eigenvector.
- Empty index type: both sides hold.

*Needs:* 2.3. (Proved here.)

### 2.5 The Collatz–Wielandt infimum

Prove `isGLB_collatzWielandt`: on a nonempty index type, for a nonnegative `A`, `radius A` is the
greatest lower bound of the set of reals `t` with `A *ᵥ x ≤ t • x` for some `x` with positive
entries.

Prove `exists_pos_mulVec_le_iff`: some `x` with positive entries has `A *ᵥ x ≤ radius A • x` iff
every basic class is final.

([S] Theorem 4.1, p. 169, in the equivalent form for `ρI − A`; [S] gives no proofs, and the route
below is complete.)

Route. *Lower bound*: if `x` is positive and `A x ≤ t x`, every complex eigenvalue has modulus at
most `t` (Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`), so `ρ ≤ t`. *Approach*: for `t > ρ`, put
`x = (t − A)⁻¹ 1`; by the resolvent fact `x ≥ t⁻¹ · 1 > 0`, and `A x = t x − 1 ≤ t x`. So every
`t > ρ` is in the set, and no number above `ρ` is a lower bound. *Attainment, necessity*: let `x`
be positive with `A x ≤ ρ x` and `C` a basic class that is not final. Then
`block A C · x_C + b_C ≤ ρ x_C` with `b_C` nonzero; for a trivial `C`, `ρ = 0` forces `b_C ≤ 0`,
and otherwise the transposed Perron vector `u` of the block, for the eigenvalue `ρ`, gives
`ρ u ⬝ᵥ x_C + u ⬝ᵥ b_C ≤ ρ u ⬝ᵥ x_C`; both contradict `b_C ≠ 0`. *Attainment, sufficiency*: build
`x` from the top; on a basic class (final by hypothesis) the Perron vector of its block, or `1` if
trivial; on a nonbasic class `C`, `x_C = (ρ − block A C)⁻¹ (b_C + 1)`, positive by the resolvent
fact, with `block A C · x_C + b_C = ρ x_C − 1`.

**Checks.**
- `[[2, 1], [0, 1]]`: `ρ = 2` is the infimum, approached by `x = (1, ε)`, but not attained, since
  `2 x₀ + x₁ ≤ 2 x₀` forces `x₁ ≤ 0`; the basic class `{0}` is not final.
- `[[1, 0], [0, 2]]`: attained by `x = (1, 1)`, although there is no positive eigenvector (2.3): the
  final nonbasic class `{0}` does not matter here.
- The hypothesis `Nonempty n` is needed: on the empty index type the set is all of `ℝ`.

*Needs:* 2.1, the resolvent fact, 2.2's notation; Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.IsIrreducible.exists_mulVec_eq_smul`. (Proved here.)

### Examples

`[[1, 1], [0, 2]]` (positive eigenvector), `[[1, 1], [0, 1]]` and `[[2, 1], [0, 1]]` (none, and the
Collatz–Wielandt infimum not attained), `[[1, 0], [0, 2]]` (attained without a positive
eigenvector), the identity (positive eigenvectors of `A` and `Aᵀ`).

### Dependencies

Layer 1. Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.pos_of_mulVec_eq_smul`,
`Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`; Mathlib `Matrix.IsIrreducible.transpose`,
`Matrix.spectralRadius_transpose`, `Matrix.charpoly_map`, `Matrix.mem_spectrum_iff_isRoot_charpoly`,
`Matrix.pow_apply_pos_iff_nonempty_path`; RegularSplittingsAndMMatrices 1.3, through the resolvent
fact.

## Layer 3: The generalized eigenspace of the spectral radius

### 3.1 The multiplicity of the spectral radius

Prove `rootMultiplicity_charpoly_radius`: for a nonnegative `A`, the algebraic multiplicity of `ρ`
is the number of basic classes.

(Stated and used in [HS], proof of Theorem 4.14, p. 13.)

Route. By 1.2 and `Polynomial.rootMultiplicity_mul` (characteristic polynomials are monic, so
nonzero), the multiplicity is the sum over the classes. A basic irreducible block has a positive
Perron vector for its radius `ρ` and multiplicity `1` by Tau Ceti
`Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`; a basic trivial block is `(0)` with
`ρ = 0` and characteristic polynomial `X`, multiplicity `1`. A nonbasic block has radius below `ρ`,
so `ρ` is not an eigenvalue of it and has multiplicity `0`.

**Checks.**
- `[[1, 1], [0, 1]]`: multiplicity `2`, two basic classes. `[[1, 1], [0, 2]]`: `1`.
- `[[0, 1], [0, 0]]`: `ρ = 0`, two trivial basic classes, multiplicity `2`.
- Empty index type: `ρ = 0`, the characteristic polynomial is `1`, both sides `0`.

*Needs:* 1.2, 2.1; Tau Ceti `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`; Mathlib
`Polynomial.rootMultiplicity_mul`. (Proved here.)

### 3.2 The preferred basis

Prove `exists_preferredBasis`: for a nonnegative `A` there are vectors `x C`, one for each basic
class `C`, and reals `c C D`, such that `x C i > 0` when `classOf A i ≤ C` and `x C i = 0`
otherwise; `c C D > 0` when `D < C` and `c C D = 0` otherwise; `(A − ρ) (x C) = Σ_D c C D • x D`;
and the `x C` are linearly independent and span the generalized eigenspace of `ρ`.

([S] Theorem 7.1, p. 177, after Rothblum and Richman–Schneider; proof in [HS] Theorem 4.14,
pp. 12–16, for the M-matrix `ρ I − A`, with Lemmas 3.1–3.3, p. 10, and Lemma 4.8, pp. 11–12.)

Route, following [HS] by induction on the number of classes. Remove a final class `F`: the
indices `W'` outside `F` carry the principal submatrix `A'`, whose classes are those of `A` other
than `F`, with the same order (a path between indices of `W'` cannot pass through the final `F`).
A vector of `W'` extended by `0` on `F` satisfies `(A v)_F = 0` and `(A v)_{W'} = A' v_{W'}`
([HS] Lemma 3.1), so the preferred basis for `A'`, when `A'` has spectral radius `ρ`, extends to
preferred vectors for `A`. If `F` is not basic these already form a basis, by 3.1. If `F` is
basic, choose a generalized eigenvector `u` that is nonzero on `F` and zero at the indices not
below `F` ([HS] Lemma 3.3, a dimension count with 3.1); it is an eigenvector of the block on `F`,
so after scaling `u_F` is positive (Perron–Frobenius on the block). Expanding `(A − ρ) u` in the
basis, the coefficient of `u` is `0` and the coefficients of the `x D` with `D` not below `F`
vanish; [HS] Lemma 4.8, by induction along the classes below `F`, shows that `u` is positive on
the classes reaching `F` without another basic class in between, and the adjustment of `u` by
multiples of the `x D` on pp. 14–16 makes all coefficients for basic `D < F` positive and all
entries below `F` positive. In our order the sign of `A − ρ` is the opposite of [HS]'s
`ρ I − A`, which turns their `−A x = Σ c x` into the statement above.

**Checks.**
- `[[1, 0], [1, 1]]` (arrow `1 ⟶ 0`, so `{1} < {0}`): `x {1} = (0, 1)` with `(A − 1) x {1} = 0`, and
  `x {0} = (1, 1)` with `(A − 1) x {0} = (0, 1) = 1 • x {1}`.
- `[[0, 1], [0, 0]]` (`{0} < {1}`, `ρ = 0`): `x {0} = (1, 0)`, `x {1} = (1, 1)`,
  `A x {1} = (1, 0) = x {0}`.
- `[[1, 1], [0, 2]]`: one basic class `{1}`, `x = (1, 1)`, `c = 0`.
- Empty index type: no basic class, generalized eigenspace `0`.

*Needs:* 2.1, 2.2's notation, 3.1; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`,
`Matrix.IsIrreducible.pos_of_mulVec_eq_smul`;
the resolvent fact. (Proved here.)

### 3.3 Rothblum's index theorem

Prove `isGreatest_basicChain_maxGenEigenspaceIndex`: for a nonnegative `A`, the index of `ρ`
(`Module.End.maxGenEigenspaceIndex (toLin' A) ρ`) is the largest `k` for which there are `k`
basic classes forming a strictly increasing chain.

([S] Corollary 7.5, p. 177, after Rothblum; [HS] Corollary 4.38, p. 18, with the remark before it,
p. 17, deriving it from the preferred basis.)

Route. Let `N = A − ρ` on the generalized eigenspace `E`, with the preferred basis of 3.2. By
induction on `k`, `Nᵏ (x C)` is the sum, over chains `C > D₁ > ⋯ > Dₖ` of basic classes, of the
products of the coefficients along the chain times `x Dₖ`; all these products are positive, so the
coefficient of `x D` in `Nᵏ (x C)` is positive iff such a chain ends at `D`, and by linear
independence `Nᵏ (x C) ≠ 0` iff a chain of `k + 1` basic classes starts at `C`. Hence the least `k`
with `Nᵏ = 0` on `E`, which is the index, is the largest length of a chain of basic classes. On
the empty index type both are `0`.

**Checks.**
- `[[1, 1], [0, 1]]`: chain of two basic classes, index `2` (a Jordan block of size 2).
- `[[1, 1], [0, 2]]` and `[[1, 0], [0, 1]]`: index `1`. `[[0, 1], [0, 0]]`: index `2`.
- `[[2, 1, 0], [0, 1, 1], [0, 0, 2]]`: classes `{0} < {1} < {2}` of radii `2, 1, 2`; the basic
  classes `{0}` and `{2}` form a chain through the nonbasic `{1}`: index `2`.

*Needs:* 3.2; Mathlib `Module.End.maxGenEigenspaceIndex`, `Module.End.genEigenspace`.
(Proved here.)

### Examples

`[[1, 1], [0, 1]]` (multiplicity 2, index 2), `[[1, 0], [0, 1]]` (multiplicity 2, index 1), the
`3 × 3` matrix of 3.3 (two basic classes joined through a nonbasic one), the nilpotent
`[[0, 1], [0, 0]]`.

### Dependencies

Layers 1 and 2. Tau Ceti `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`,
`Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.pos_of_mulVec_eq_smul`,
`Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`; Mathlib
`Polynomial.rootMultiplicity_mul`, `Module.End.maxGenEigenspace`,
`Module.End.maxGenEigenspaceIndex`, `Module.End.genEigenspace`, `Matrix.toLin'`.

## Layer 4: Substochastic and stochastic matrices

### 4.1 Substochastic matrices

Prove `spectralRadius_lt_one_iff`: for a nonnegative `A` with every row sum at most `1`, the
spectral radius is less than `1` iff for every `i` there is `k` with row sum `Σ j, A k j < 1` and
`classOf A i ≤ classOf A k`, that is, a path, possibly empty, from `i` to a deficient row.

(The route below is complete.)

Route. *Sufficiency.* The row sums `s_m = Aᵐ 1` satisfy `s_{m+1} = Aᵐ (A 1) ≤ s_m ≤ 1`. If `i`
reaches a deficient `k` by a path of length `ℓ`, then
`(A^(ℓ+1) 1) i ≤ (Aˡ 1) i − (Aˡ) i k · (1 − (A 1) k) < 1`. Shortest paths have length less than
`card n`, so `A^(card n) 1 ≤ θ 1` for some `θ < 1`. For a complex eigenvector `z` of `A` for `μ`,
`A^(card n) z = μ^(card n) z`, and Tau Ceti `Matrix.norm_le_of_mulVec_le_smul` applied to
`A^(card n)` and the vector `1` gives `‖μ‖^(card n) ≤ θ`. The spectrum is finite, so the spectral
radius is below `1`. *Necessity.* If `i` reaches no deficient row, the set `R` of indices reachable
from `i` is closed under arrows and its rows have sum `1`, so its indicator `y` satisfies
`y ≤ A y`; Tau Ceti `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec` gives spectral radius at
least `1`.

**Checks.**
- `[[0, 1], [0, 1/2]]`: index `0` reaches the deficient row `1`; spectral radius `1/2`.
- `[[1/2, 1/2], [0, 1]]`: index `1` reaches only itself, with row sum `1`; spectral radius `1`.
- `[[0, 0], [0, 1]]`: the zero row is deficient; index `1` does not reach it; spectral radius `1`.
- Empty index type: both sides hold. `1 × 1` zero matrix: deficient, radius `0`.

*Needs:* Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`; Mathlib
`Matrix.pow_apply_pos_iff_nonempty_path`. (Proved here.)

### 4.2 The eigenvalue one of a stochastic matrix

Prove `rowStochastic_eigenvalue_one`: for `A ∈ Matrix.rowStochastic ℝ n`, the basic classes are
the final classes, the generalized eigenspace of `1` is its eigenspace, and the dimension of that
eigenspace and the algebraic multiplicity of `1` both equal the number of final classes.

([S] remarks after Corollary 3.5, p. 167, and after Theorem 6.1, p. 174.)

Route. On a nonempty index type `A 1 = 1` with `1` positive, so `ρ = 1`
(`Matrix.spectralRadius_eq_of_mulVec_eq_smul`) and by 2.3 basic = final. By 3.1 the multiplicity
is the number of final classes. Final classes are pairwise incomparable, so by 3.3 the index is at
most `1` and the generalized eigenspace is `Module.End.genEigenspace 1`, the eigenspace; by 3.2 its
dimension is the number of basic classes. On the empty index type all four quantities are `0`.

**Checks.**
- The identity on two indices: two final classes, multiplicity and dimension `2`.
- `[[1/2, 1/2], [0, 1]]`: one final class `{1}`, eigenvalues `1/2` and `1`.
- `[[0, 1], [1, 0]]`: one class, eigenvalues `±1`, multiplicity of `1` equal to `1`.

*Needs:* 2.3, 3.1, 3.2, 3.3; Mathlib `Matrix.rowStochastic`, `Matrix.mem_rowStochastic_iff_sum`.
(Proved here.)

### 4.3 Cesàro limits of stochastic powers

Prove `rowStochastic_tendsto_cesaro`: for `A ∈ Matrix.rowStochastic ℝ n`, the Cesàro means
`N⁻¹ • Σ_{k < N} Aᵏ` converge to a row-stochastic `P` with `P A = A P = P = P P` whose rank is the
number of final classes.

(The mean ergodic theorem in finite dimension; the route below is complete.)

Route. Row-stochastic matrices are power bounded for the sup norm. Let `L = A − 1`. If `v = L w`
and `A v = v`, then `Aᵏ w = w + k v` is bounded, so `v = 0`: `ker L` and `range L` are
independent and, by rank–nullity (`LinearMap.finrank_range_add_finrank_ker`), complementary. On
`ker L` the means are the identity; on `v = L w` they are `N⁻¹ (A^N w − w) → 0`. So the means
converge to the projection `P` onto `ker L` along `range L`. Each mean is row-stochastic (the
submonoid `Matrix.rowStochastic` is convex) and that set is closed, so `P` is row-stochastic.
`A P = P` since `range P = ker L`, `P A = P` since `P L = 0`, `P P = P`, and
`rank P = dim ker L`, the number of final classes by 4.2. The term `N = 0` is `0 • 0`.

**Checks.**
- `[[0, 1], [1, 0]]`: the powers do not converge, the means tend to `[[1/2, 1/2], [1/2, 1/2]]`,
  of rank `1`.
- The identity on two indices: `P = 1`, rank `2`.
- `[[1/2, 1/2], [0, 1]]`: `P = [[0, 1], [0, 1]]`, rank `1`.
- Empty index type: `P` is the empty matrix, rank `0`.

*Needs:* 4.2; Mathlib `Matrix.rowStochastic`, `LinearMap.finrank_range_add_finrank_ker`,
`Matrix.rank`. (Proved here.)

### Examples

`[[0, 1], [0, 1/2]]` and `[[0, 0], [0, 1]]` (substochastic, radius below and equal to `1`); the
identity, the transposition matrix `[[0, 1], [1, 0]]` and `[[1/2, 1/2], [0, 1]]` (stochastic).

### Dependencies

Layers 2 and 3. Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`, `Matrix.spectralRadius_eq_of_mulVec_eq_smul`;
Mathlib `Matrix.rowStochastic`, `Matrix.mem_rowStochastic_iff_sum`, `Matrix.rank`,
`LinearMap.finrank_range_add_finrank_ker`.

## Prior formalization

This roadmap restates for Tau Ceti results that google-deepmind/formal-papers already has in Lean
in its shared library PaperLib (Apache-2.0, commit `91adefe6461210c45db016e24d90cbff62062886`).
The statements here are written in Tau Ceti's shape from the published sources, not copied. The
overlaps, by file and declaration:

- `PaperLib/LinearAlgebra/Matrix/PerronReducible.lean`: communicating classes
  (`Matrix.IsCommunicatingClass`, `Matrix.communicatingClass`, `Matrix.submatrixClass`), their
  irreducibility (`Matrix.isIrreducible_submatrixClass`, part of 1.1), the inequality
  `Matrix.perronRoot_submatrixClass_le` (one half of 2.1), and basic classes and chains
  (`Matrix.IsBasicClass`, `Matrix.IsBasicChain`, `Matrix.basicClassHeight`), without the index
  theorem 3.3.
- `PaperLib/LinearAlgebra/Matrix/PerronGrowth.lean`: `Matrix.perronRoot_eq_selfCommMaxPerronRoot`
  (2.1: the Perron root is the supremum of the class radii) and
  `Matrix.exists_isBasicClass_of_nonneg_of_perronRoot_pos`.
- `PaperLib/LinearAlgebra/Matrix/PeripheralSpectrum.lean`:
  `Matrix.exists_communicatingClass_mem_spectrum_of_ne_zero` and
  `Matrix.exists_isBasicClass_mem_spectrum_of_perronRoot_pos` (nonzero eigenvalues come from
  classes).
- `PaperLib/Probability/MarkovProcess/QuasiStationary/PollettSchneider.lean`:
  `PaperLib.Matrix.IsDistinguishedClass.exists_right_eigenvector` and
  `PaperLib.Matrix.IsDistinguishedClass.eq_smul_of_support_subset_backwardBasin` (the existence
  half of 2.2, and uniqueness among nonnegative eigenvectors), and
  `PaperLib.Matrix.perronRoot_eq_sup_commClass` (2.1 for sub-Markov matrices).
- `PaperLib/LinearAlgebra/Matrix/SmallGain.lean`: `Matrix.collatzQuotient` and
  `Matrix.sInf_collatzQuotient_eq_perronRoot` (the infimum in 2.5), and
  `Matrix.exists_pos_collatzQuotient_eq_perronRoot_of_isIrreducible` (attainment for irreducible
  matrices).
- `PaperLib/LinearAlgebra/Matrix/Substochastic.lean`:
  `Matrix.perronRoot_lt_one_of_forall_exists_pow_rowSum_lt_one` and
  `Matrix.perronRoot_submatrixClass_lt_one_of_forall_reaches_compl` (sufficiency in 4.1, with a
  hypothesis on the row sums of powers); `Matrix.inv_smul_one_sub_pos_of_isIrreducible` (the
  positivity in the resolvent fact).
- `PaperLib/LinearAlgebra/Matrix/BlockDiagonal.lean`:
  `Matrix.IsBlockReducible.isBlockDiagonal_of_pos_eigenvectors` (the necessity half of 2.4, in
  the form of a block splitting).
- `PaperLib/Probability/MarkovChain/StochasticDrazin.lean`:
  `Matrix.drazinIndex_one_sub_le_one_of_mem_rowStochastic` (the eigenvalue `1` of a
  row-stochastic matrix is semisimple, part of 4.2), `Matrix.tendsto_cesaro_pow_ergodicProjection`
  and `Matrix.ergodicProjection_mem_rowStochastic` (4.3 without the rank).
- `PaperLib/Probability/MarkovChain/CesaroLimit.lean`:
  `ProbabilityTheory.IsStochasticMatrix.exists_tendsto_cesaro_pow`,
  `ProbabilityTheory.IsStochasticMatrix.isStochasticMatrix_cesaroLimit`,
  `ProbabilityTheory.IsStochasticMatrix.mul_cesaroLimit`,
  `ProbabilityTheory.IsStochasticMatrix.cesaroLimit_mul`,
  `ProbabilityTheory.IsStochasticMatrix.cesaroLimit_mul_self` (4.3 without the rank).

Elsewhere: google-deepmind/formal-papers-2024 (commit `cd973309d7d55f77deddbb646ecc46bae3dbf757`,
`arxiv/2410.01863`, `WeightedDigraph.spectralRadius_eq_sup_accessClass`) proves 2.1 for weighted
digraphs; the-omega-institute/trureturing has a Cesàro-mean stochasticity lemma
(`NativePaidHistoryCommonRowLimits.cesaro_stochastic`); google-deepmind/formal-papers-2022
(`arxiv/2209.12514`, `reducible_nonneg_blockDiagonal_of_pos_eigenvectors`) has the block-diagonal
criterion of 2.4. None of these prove 2.3, the attainment criterion of 2.5, 3.1, 3.2 or 3.3, the
dimension count of 4.2 or the rank in 4.3. No route step here uses an outside repository.

**Relation to PaperLib.** PaperLib describes a class as a set of indices (`Set ι` with
`IsCommunicatingClass`, or `IsCommClass` with its own reachability `ReflReach`), and the Perron
root as the real number `perronRoot`. This roadmap uses Tau Ceti's strongly connected components
of Mathlib's quiver `Matrix.toQuiver`, so that classes form a finite type with Tau Ceti's partial
order and the order-theoretic words (final is `IsMax`, initial is `IsMin`, chains are
`StrictMono` maps) come from Mathlib; and it uses `spectralRadius ℂ` of the complexified matrix,
in `[0, ∞]`, as Tau Ceti's Perron–Frobenius files do. A PaperLib class `J` corresponds to the
fibre `{i | classOf A i = C}`, PaperLib's `backwardBasin P J` to `{i | classOf A i ≤ C}`, and its
`perronRoot` to `radius`. Stochastic matrices are Mathlib's `Matrix.rowStochastic`, as in
PaperLib's `StochasticDrazin.lean`, rather than `IsStochasticMatrix` and `IsSubMarkov`; the Cesàro
mean in 4.3 is written in the standard form `(N : ℝ)⁻¹ • ∑ k ∈ Finset.range N, A ^ k`, which
`Matrix.tendsto_cesaro_pow_ergodicProjection` also uses.

## Scope and ownership

This roadmap owns the targets stated above: the irreducibility of the class blocks and the
Frobenius normal form; the factorization of the characteristic polynomial over the classes; the
spectral radius as the largest class radius; the Frobenius–Victory theorem with the support and
uniqueness of the eigenvectors; Frobenius's criteria for a positive eigenvector of `A` and of `A`
and `Aᵀ`; the Collatz–Wielandt infimum and its attainment; the multiplicity of `ρ`, the preferred
basis and Rothblum's index theorem; the substochastic criterion, the eigenvalue `1` of a stochastic
matrix and the Cesàro limit with its rank.

Already in the libraries and therefore not targets:

- Mathlib's irreducible matrices with the quiver of positive entries, block triangular matrices
  and their characteristic polynomials, row-stochastic matrices.
- Tau Ceti's strongly connected components of a quiver and their order, and its Perron–Frobenius
  theorem at the pin: the nonnegative eigenvector for the spectral radius
  (`Matrix.exists_mulVec_eq_smul_of_nonneg`), the Collatz–Wielandt bounds
  (`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`, `Matrix.norm_le_of_mulVec_le_smul`), the
  positive Perron vector, the uniqueness of positive eigenvectors and the simplicity of the Perron
  root of an irreducible matrix.
- Tau Ceti's current main, beyond the pin, has
  `Matrix.spectralRadius_map_lt_one_iff_isUnit_one_sub_and_inv_nonneg` (the statement of
  RegularSplittingsAndMMatrices 1.3), the growth of the entry sums of powers
  (`Matrix.expGrowthSup_sum_pow_mulVec_eq`) and the convergence of normalized powers of primitive
  matrices; they are not used here.

Left to other roadmaps:

- RegularSplittingsAndMMatrices, 1.3, proves that for a nonnegative `B`, `ρ(B) < 1` iff `1 − B` is
  invertible with nonnegative inverse; it is consumed here through the resolvent fact. That
  roadmap leaves the Frobenius normal form out of its scope.
- PeriodicNonnegativeMatrices owns the period and the peripheral spectrum of irreducible matrices;
  nothing here depends on it, and the peripheral spectrum of a reducible matrix is not treated.
- ClassicalErgodicTheory, §8.6, owns the primitive Perron–Frobenius theorem and the convergence of
  normalized primitive powers; 4.3 concerns Cesàro means of arbitrary stochastic matrices.
- MarkovChainsAndRenewal and MCMCAsymptoticVariance treat communicating classes and invariant
  measures of Markov kernels; 4.1–4.3 are statements about matrices and do not depend on them.

Outside the scope: the growth `‖Aᵏ‖ ≍ kᵛ⁻¹ ρᵏ` with `ν` the index; the Jordan structure beyond the
index (the level and height characteristics of Richman and Schneider); nonnegative eigenvectors for
eigenvalues other than real ones; M-matrices and Z-matrices as such.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`: `Matrix.toQuiver` (an arrow `i ⟶ j` when
  `0 < A i j`); `Matrix.IsIrreducible`; `Matrix.IsIrreducible.transpose`;
  `Matrix.pow_apply_pos_iff_nonempty_path` (for nonnegative `A`, `0 < (A ^ k) i j` iff a path of
  length `k` from `i` to `j`).
- `Mathlib/LinearAlgebra/Matrix/Block.lean`: `Matrix.BlockTriangular` (`b j < b i → M i j = 0`).
  `Mathlib/Data/Matrix/Block.lean`: `Matrix.toSquareBlock`.
  `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`: `Matrix.BlockTriangular.charpoly` (the
  product over `Finset.image b Finset.univ` of the characteristic polynomials of the square
  blocks), `Matrix.charpoly_reindex`, `Matrix.charpoly_map`.
  `Mathlib/LinearAlgebra/Matrix/Charpoly/Eigs.lean`: `Matrix.mem_spectrum_iff_isRoot_charpoly`
  (over a field).
- `Mathlib/Order/Extension/Linear.lean`: `toLinearExtension`.
- `Mathlib/Analysis/Normed/Algebra/Spectrum.lean`: `spectralRadius` (the supremum of `‖μ‖₊` over
  the spectrum, in `ℝ≥0∞`). `Mathlib/Analysis/Matrix/Spectrum.lean`:
  `Matrix.spectralRadius_transpose`.
- `Mathlib/Algebra/Polynomial/RingDivision.lean`: `Polynomial.rootMultiplicity_mul` (over a
  domain, for a nonzero product).
- `Mathlib/LinearAlgebra/Eigenspace/Basic.lean`: `Module.End.eigenspace`,
  `Module.End.genEigenspace`, `Module.End.maxGenEigenspace`, `Module.End.maxGenEigenspaceIndex`.
- `Mathlib/LinearAlgebra/Matrix/Stochastic.lean`: `Matrix.rowStochastic`,
  `Matrix.mem_rowStochastic_iff_sum`. `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`.
  `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`: `LinearMap.finrank_range_add_finrank_ker`.

### From Tau Ceti

- `TauCeti/Combinatorics/Quiver/StronglyConnectedComponent.lean`:
  `Quiver.StronglyConnectedComponent`, `Quiver.stronglyConnectedSetoid`,
  `Quiver.StronglyConnectedComponent.mk`, `Quiver.StronglyConnectedComponent.instPartialOrder`
  (`mk a ≤ mk b` iff a path from `a` to `b`), `Quiver.StronglyConnectedComponent.mk_le_mk`,
  `Quiver.StronglyConnectedComponent.mk_surjective`.
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`:
  `Matrix.exists_mulVec_eq_smul_of_nonneg`, `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`
  (for nonnegative `A` and nonzero `y ≥ 0` with `t • y ≤ A *ᵥ y`, `ENNReal.ofReal t` is at most
  the spectral radius).
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`:
  `Matrix.norm_le_of_mulVec_le_smul` (for nonnegative `A` and positive `v` with
  `A *ᵥ v ≤ r • v`, every complex eigenvalue has modulus at most `r`),
  `Matrix.spectralRadius_eq_of_mulVec_eq_smul` (on a nonempty index type, the eigenvalue of a
  positive eigenvector of a nonnegative matrix is its spectral radius).
- `TauCeti/LinearAlgebra/Eigenspace/Matrix.lean`: `Matrix.mem_spectrum_iff_exists_mulVec_eq_smul`
  (`μ ∈ spectrum K A` iff `A *ᵥ v = μ • v` for some nonzero `v`, over a field).
- `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`:
  `Matrix.IsIrreducible.exists_mulVec_eq_smul` (a positive eigenvector for a positive eigenvalue,
  on a nonempty index type), `Matrix.IsIrreducible.pos_of_mulVec_eq_smul`,
  `Matrix.IsIrreducible.exists_eq_smul_of_mulVec_eq_smul`,
  `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`.

### From TauCetiRoadmap.RegularSplittingsAndMMatrices

Consume 1.3, `spectralRadius_map_lt_one_iff`: for an entrywise nonnegative real square matrix `B`,
`spectralRadius ℂ (B.map (↑)) < 1` iff `IsUnit (1 − B)` and `0 ≤ (1 − B)⁻¹ i j` for all `i, j`.
Only the forward direction is used, in the resolvent fact.

## References

- [G] F. R. Gantmacher, *The Theory of Matrices*, vol. II, Chelsea, New York, 1959, ch. XIII
  (scan at `archive.org/download/gantmacher-the-theory-of-matrices-vol-2-1959/`): §3, Proposition 4
  with proof, pp. 69–70; §4, the normal form (69), pp. 74–77; Theorem 6 with proof, pp. 77–78;
  Theorem 7 with proof, pp. 78–79.
- [S] H. Schneider, The influence of the marked reduced graph of a nonnegative matrix on the Jordan
  form and on related properties: a survey, *Linear Algebra Appl.* 84 (1986) 161–189,
  doi `10.1016/0024-3795(86)90313-7` (author's copy:
  `people.math.wisc.edu/hans/paper_archive/other_papers/hs085.pdf`): §2, pp. 163–165; Corollary 3.5,
  p. 167; Theorem 3.7, p. 168; Theorem 4.1, p. 169; Theorem 6.1, p. 174; Theorem 7.1 and
  Corollary 7.5, p. 177. The survey states results without proofs.
- [HS] D. Hershkowitz and H. Schneider, On the generalized nullspace of M-matrices and Z-matrices,
  *Linear Algebra Appl.* 106 (1988) 5–23, doi `10.1016/0024-3795(88)90019-5` (author's copy:
  `people.math.wisc.edu/hans/hs1988.pdf`): Lemmas 3.1–3.3, p. 10; Definition 4.1, Lemma 4.8 and
  Theorem 4.14 with proofs, pp. 11–16; Corollary 4.38, pp. 17–18; Corollaries 5.9–5.13 and
  Remark 5.14, pp. 19–21.
