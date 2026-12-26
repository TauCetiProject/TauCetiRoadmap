# Roadmap: train tracks for automorphisms of free groups

**Summary.** An endomorphism `φ` of a free group with a chosen basis acts on words by
substitution, and the lengths of the substituted words are governed by a nonnegative integer
matrix. The actual lengths of the elements `φᵏ(g)` are smaller in general, because substituted
words need not be reduced. In a train track basis no cancellation ever occurs in the iterated
images of the basis, and then the growth of `φ` is read off from the matrix: when it is
irreducible, every basis element grows like `λᵏ` for its Perron–Frobenius eigenvalue `λ`. This
roadmap builds substitutions and transition matrices, turns and the train track property, the
exact stretching of legal words, the growth rate, and the examples of the book. Its main
source is Office Hour 6 of *Office Hours with a Geometric Group Theorist*, where `φ` is drawn as
a map of a rose.

Not every automorphism has a train track basis. Bestvina and Handel replace the rose by a finite
graph whose fundamental group is identified with the free group, and represent an outer
automorphism by a map of that graph. The roadmap builds this theory for irreducible outer
automorphisms: maps of graphs up to homotopy, marked graphs, irreducibility, the moves that
simplify a representative, and the theorem that a train track representative exists.

The headline theorems are these.

- *Criterion.* `φ` is a train track map (the image of each generator takes only legal turns) if
  and only if no cancellation occurs in any iterated substitution of a generator. Endomorphisms
  whose images of generators are nonempty positive words are train track maps.
- *Exact stretching.* For a train track map with transition matrix `M`, the word length of
  `φᵏ(a)` is the sum of the column of `Mᵏ` at `a`. If `ℓ` is a left eigenvector of `M` for `λ`,
  the `ℓ`-length of a legal word is multiplied by exactly `λ` (clayMargalit17, §6.3).
- *Growth.* If moreover `M` is irreducible, then `λ ≥ 1`, there are `c, C > 0` with
  `c λᵏ ≤ |φᵏ(a)| ≤ C λᵏ`, the growth rate of `φ` is `λ`, and `λ = 1` only if `φ` permutes the
  generators and their inverses. The growth rate is invariant under conjugation by
  automorphisms, so it does not depend on the train track basis.
- *Examples.* The automorphism `a ↦ a⁻¹ b, b ↦ c, c ↦ c a` of the book is not a train track map
  in the basis `(a, b, c)` and is one in the basis `(c a, b, c)`; its growth rate is the real
  root of `x³ − x − 1`, and that of its inverse is the real root of `x³ − x² − 1`.
- *Existence* (Bestvina–Handel). Every irreducible outer automorphism of a free group of finite
  positive rank is represented by a train track map with irreducible transition matrix on a finite
  marked graph. Precisely, the Perron–Frobenius eigenvalues of its representatives with irreducible
  matrix have a least element, and every representative that attains it is a train track map.
- *Stretch factor.* This least eigenvalue is the growth rate of every automorphism in the class and
  the largest growth rate of a conjugacy class. It is `1` iff the outer automorphism has finite
  order.
- *Graphs are needed.* The class of `a ↦ b, b ↦ b⁻¹ a⁻¹` is irreducible, has a train track
  representative on a graph with two vertices and three edges, and has none on a rose.

Neighbours:
- **Mathlib** supplies free groups with reduced words and `FreeGroup.norm`, irreducible
  matrices, and submultiplicative sequences.
- **Tau Ceti** supplies the Perron–Frobenius theorem for irreducible matrices
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius`), Serre graphs with their folds, collapses and
  subdivisions, and the outer automorphism group.
- **AutomorphismsOfFreeGroups** owns bases, Nielsen automorphisms and the map to `GL(n, ℤ)`,
  whose matrix is the signed version of the transition matrix here.
- **FreeGroupsAndLimitGroups** owns Serre graphs, the freeness of their path groups, and the
  folding of labelled graphs. The maps of graphs here send an edge to a path, not to an edge.

How to read the build: Layers 1–3 are the theory on roses. Layer 1 is substitution, turns and the
train track property, Layer 2 is growth and Layer 3 is examples. Layers 4–8 are the theory on
graphs. Layer 4 is maps of graphs and markings, Layer 5 is train track maps and irreducibility,
Layer 6 is the moves and their effect on the eigenvalue, Layer 7 is the existence theorem and the
stretch factor, and Layer 8 is examples.

## Conventions

- **Alphabet.** `α` is a finite type, the basis; a *letter* is a term of `α × Bool`, with
  `(a, true)` the generator and `(a, false)` its inverse; the inverse of a letter `x` is written
  `x⁻¹`. Words are lists of letters, as for Mathlib's `FreeGroup.mk` and `FreeGroup.toWord`.
- **Endomorphisms.** `φ : FreeGroup α →* FreeGroup α`. Powers are powers in the monoid
  `Monoid.End (FreeGroup α)`; `Suggested.lean` writes `(φ ^ k) g` as the iterate `(⇑φ)^[k] g`.
  An automorphism with given values on the generators enters `Suggested.lean` as a variable with
  hypotheses on these values.
- **Length.** `FreeGroup.norm g` is the length of the reduced word of `g`.
- **Transition matrix.** `φ.transitionMatrix : Matrix α α ℕ` has entry `(i, j)` the number of
  letters `(i, true)` and `(i, false)` in the reduced word of `φ (of j)`. Column `j` describes
  the image of `j`; clayMargalit17 writes the transpose.
- **Directions and turns.** A direction is a letter. A *turn* is an unordered pair of
  directions, *degenerate* if the two coincide. A word `[…, x, y, …]` *takes* the turn
  `{x⁻¹, y}` at each pair of consecutive letters.
- **Marked roses.** A map of the rose that sends each petal to an edge path is an endomorphism
  with the basis of petals; changing the marking is conjugating `φ` by an automorphism. Layers 1–3
  use this form; §5.1 compares it with the maps of graphs of Layers 4–8.
- **Graphs.** A graph is a Serre graph, Tau Ceti's `TauCeti.SerreGraph`; its names are written
  without the prefix `TauCeti.`. A *dart* `e` has a reverse `ē`, and an *edge* is a pair `{e, ē}`
  (`SerreGraph.GeomEdge`). The valence of a vertex is the number of darts with this source.
- **Paths.** A path is an edge path `SerreGraph.Path`; it is *reduced* when no dart is followed by
  its reverse, and *homotopic* to another when both have the same reduced form. `γ̄` is the reverse
  of `γ`, and `|γ|` is its number of darts. `π₁(Γ, v)` is `SerreGraph.PathGroup Γ v`.
- **Subgraphs and forests.** A subgraph is a set of vertices with a reversal-closed set of darts
  between them; a single vertex is a subgraph. A reversal-closed set of darts stands for the
  subgraph whose vertices are the ends of the darts. It is a *forest* when no nonempty reduced
  closed path lies in it.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap. The dot form of this text
  (`M.perronRoot`) is the intended one; `Suggested.lean` declares its names inside the roadmap
  namespace, where a name whose first explicit argument has a Mathlib or Tau Ceti type is applied
  as a function (`perronRoot M`).

## Layer 1: substitution and train tracks

### 1.1 Substitution and the transition matrix

Define `φ.subst l`, for a word `l`: replace each letter `(a, true)` by the reduced word of
`φ (of a)` and each `(a, false)` by the reduced word of its inverse, and concatenate, without
reducing. Define `φ.transitionMatrix`. Prove:
- `FreeGroup.mk (φ.subst l) = φ (FreeGroup.mk l)` (`mk_subst`); `subst` commutes with
  concatenation and with `FreeGroup.invRev`;
- the *letter count* of a word `l` is the vector `α → ℕ` of the numbers of letters of `l` at each
  `a`; if `w` is the letter count of `l`, that of `φ.subst l` is `φ.transitionMatrix *ᵥ w`;
- `FreeGroup.norm (φ g) ≤ (φ.subst g.toWord).length` (`norm_apply_le`), with equality iff
  `φ.subst g.toWord` is reduced;
- `(ψ.comp φ).transitionMatrix ≤ ψ.transitionMatrix * φ.transitionMatrix` entrywise, with
  equality iff `ψ.subst (φ (of a)).toWord` is reduced for every `a`.

*Needs:* Mathlib `FreeGroup.toWord`, `FreeGroup.mk`, `FreeGroup.invRev`, `FreeGroup.norm`,
`FreeGroup.IsReduced`, `Matrix.mulVec`.

**Checks.**

- For `a ↦ a b`, `b ↦ a`: the matrix is `!![1, 1; 1, 0]`, and `subst` of `[a, b]` is
  `[a, b, a]`.
- For `a ↦ a b`, `b ↦ b⁻¹`: `subst` of `[a, b]` is `[a, b, b⁻¹]`, not reduced; the matrix of
  the square is the identity, and the square of the matrix is `!![1, 0; 2, 1]`.
- The image of the transition matrix modulo signs: the matrix of `φ` on the abelianization has
  entries of absolute value at most those of `φ.transitionMatrix` and the same parity.

### 1.2 Turns and the train track property

Suppose `φ (of a) ≠ 1` for all `a`. Define:
- `φ.dir x`, for a direction `x`: the first letter of `φ.subst [x]`; it acts on turns;
- a turn is *illegal* for `φ` when some iterate of `φ.dir` makes it degenerate, and *legal*
  (`IsLegalTurn`) otherwise; a word is *legal* (`IsLegal`) when it is reduced and takes only
  legal turns;
- `φ.IsTrainTrack`: for every `a`, the reduced word of `φ (of a)` is legal.

`Suggested.lean` makes the hypothesis `φ (of a) ≠ 1` a part of `IsTrainTrack`, lets `dir φ x` be
`x` when `φ.subst [x]` is empty, and writes `IsLegalTurn φ x y` for the turn `{x, y}`.

Prove:
- for a reduced word `l`, `φ.subst l` is reduced iff `φ.dir` makes no turn taken by `l`
  degenerate; then the turns taken by `φ.subst l` are the images of the turns taken by `l` and
  the turns taken by the words `φ.subst [x]`, `x` in `l`;
- legality of a turn is decidable, as the set of turns is finite;
- if `φ.IsTrainTrack` and `l` is legal, then `φ.subst l` is legal;
- the **criterion** (`isTrainTrack_iff`): `φ.IsTrainTrack` iff for all `k` and `a` the `k`-fold
  substitution of `[(a, true)]` is reduced, where the *`k`-fold substitution* of a word is the
  result of applying `φ.subst` to it `k` times (`(subst φ)^[k]` in `Suggested.lean`);
- if every `φ (of a)` has a nonempty reduced word without letters `(·, false)`, then
  `φ.IsTrainTrack` (`isTrainTrack_of_positive`).

*Needs:* §1.1; Mathlib `Sym2`, `Nat.iterate`.

**Checks.**

- For `x ↦ z y`, `y ↦ z`, `z ↦ x`: `dir` sends `x, y ↦ z`, `z ↦ x`, `x⁻¹ ↦ y⁻¹`, `y⁻¹ ↦ z⁻¹`,
  `z⁻¹ ↦ x⁻¹`. The turn `{x, y}` is sent to the degenerate turn `{z, z}`, so it is illegal.
  The turns `{x, z}` and `{y, z}` are legal, as `{y, z} ↦ {z, x} ↦ {x, z} ↦ {z, x}`. A turn of
  a generator and an inverse of a generator is sent to a turn of the same kind, so it is
  legal. The only nondegenerate illegal turn is `{x, y}` (clayMargalit17, §6.3).
- The images `z y`, `z`, `x` take only the turn `{z⁻¹, y}`, which is legal: a train track map.
- For `a ↦ a b`, `b ↦ b⁻¹`: `dir` sends `a⁻¹` and `b` to `b⁻¹`, and the image `a b` takes the
  turn `{a⁻¹, b}`, which is illegal: not a train track map.

### 1.3 Exact stretching

For `φ.IsTrainTrack` with `M = φ.transitionMatrix`, prove:
- for a legal word `l` with letter count `w` (§1.1), the reduced word of
  `(φ ^ k) (FreeGroup.mk l)` is the `k`-fold substitution of `l`, and
  `FreeGroup.norm ((φ ^ k) (FreeGroup.mk l)) = ∑ i, (M ^ k *ᵥ w) i`;
- `(φ ^ k).transitionMatrix = M ^ k`, and `FreeGroup.norm ((φ ^ k) (of a)) = ∑ i, (M ^ k) i a`
  (`norm_iterate_of`);
- if `ℓ : α → ℝ` satisfies `ℓ ᵥ* M = λ • ℓ`, then for a legal word `l` the `ℓ`-length
  `∑ x ∈ l, ℓ x.1` of the reduced word of `(φ ^ k) (FreeGroup.mk l)` is `λ ^ k` times that of
  `l` (`sum_map_toWord_iterate_mk`; clayMargalit17, §6.3);
- if `l ++ l` is legal, then `(φ ^ k) (FreeGroup.mk l)` is cyclically reduced for every `k`.

*Needs:* §§1.1, 1.2; Mathlib `Matrix.vecMul`.

**Checks.**

- For `a ↦ a b`, `b ↦ a`: `norm ((φ ^ k) (of a)) = Nat.fib (k + 2)` and
  `norm ((φ ^ k) (of b)) = Nat.fib (k + 1)`.
- For `a ↦ a b`, `b ↦ b⁻¹`, not a train track map: `φ ^ 2 = 1`, while the column sum of
  `M ^ k` at `a` is `k + 1`.

### Dependencies

Mathlib `FreeGroup.toWord`, `FreeGroup.norm`, `Matrix`.

## Layer 2: growth

### 2.1 The Perron–Frobenius eigenvalue

For `M : Matrix α α ℕ`, nonempty `α`, whose image in `Matrix α α ℝ` is irreducible
(`Matrix.IsIrreducible`), prove (clayMargalit17, Theorem 6.1):
- there are `λ : ℝ` and `v ℓ : α → ℝ` with positive entries, `M *ᵥ v = λ • v` and
  `ℓ ᵥ* M = λ • ℓ`; `λ` is the same for both, and any eigenvector with nonnegative entries is
  a multiple of `v` or `ℓ`;
- `1 ≤ λ`, and `λ` is a root of the characteristic polynomial of `M`, an algebraic integer;
- `λ = 1` iff `M` is a permutation matrix.

Write `M.perronRoot` for `λ`. `Suggested.lean` declares `perronRoot M` as the spectral radius of
`M`, and states for it the existence of `v` and `ℓ` and `1 ≤ λ`
(`exists_mulVec_eq_perronRoot_smul`).

Tau Ceti has the first item for irreducible real matrices: `v` with an eigenvalue `λ > 0`
(`Matrix.IsIrreducible.exists_mulVec_eq_smul`), `ℓ` for the same `λ`
(`Matrix.IsIrreducible.exists_vecMul_eq_smul`), and the uniqueness for `v`
(`Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`), which gives that for `ℓ` on the
transpose. By `Matrix.spectralRadius_eq_of_mulVec_eq_smul` this `λ` is the spectral radius of `M`,
which is `perronRoot M`. Left to prove are the second and third items, which use that the entries
are integers.

*Needs:* Mathlib `Matrix.IsIrreducible`, `Matrix.IsIrreducible.transpose`, `Matrix.charpoly`;
Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.exists_vecMul_eq_smul`,
`Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`,
`Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`.

**Checks.**

- `!![1, 1; 1, 0]`: `λ` is the golden ratio, with `v = ℓ = (λ, 1)`.
- `!![0, 1; 1, 0]` is irreducible with `λ = 1`; `!![1, 0; 1, 1]` is not irreducible.
- Integrality is needed for `1 ≤ λ`: `!![1/2]` is irreducible.

### 2.2 Growth of train track maps

For `φ.IsTrainTrack` with irreducible `M = φ.transitionMatrix` and `λ = M.perronRoot`, prove:
- there are `c, C > 0` with `c * λ ^ k ≤ FreeGroup.norm ((φ ^ k) (of a)) ≤ C * λ ^ k` for all
  `k` and `a` (`exists_growth_bounds`);
- `FreeGroup.norm ((φ ^ k) g) ≤ C * λ ^ k * FreeGroup.norm g` for all `g`;
- if `λ = 1` then every `φ (of a)` is a letter, `φ` is an automorphism and `φ ^ n = 1` for
  some `n ≥ 1` (`exists_iterate_eq_id_of_perronRoot_eq_one`).

*Proof sketch.* With `ℓ` as in §2.1, `∑ i, ℓ i * (M ^ k) i a = λ ^ k * ℓ a`, and the entries of
`ℓ` lie between two positive constants.

*Needs:* §§1.3, 2.1.

**Checks.**

- For `a ↦ a b`, `b ↦ a`: the bounds hold with the Fibonacci numbers of §1.3.
- For `a ↦ b`, `b ↦ a⁻¹`: `λ = 1` and `φ ^ 4 = 1`.

### 2.3 The growth rate

Define `φ.growthRate : ℝ`, the limit of `(N k) ^ (1 / k)` for
`N k = max over a of FreeGroup.norm ((φ ^ k) (of a))`, which is `0` for empty `α`. Prove:
- the limit exists (`tendsto_growthRate`), as `N (j + k) ≤ N j * N k`;
- `FreeGroup.norm ((φ ^ k) g) ≤ N k * FreeGroup.norm g`;
- for `ψ : MulAut (FreeGroup α)`, the conjugate `ψ ∘ φ ∘ ψ⁻¹` has the growth rate of `φ`
  (`growthRate_conj`);
- `φ.growthRate ≤ ρ` for every `ρ > 0` that has a vector `v` with positive entries and
  `φ.transitionMatrix *ᵥ v ≤ ρ • v`; in particular `φ.growthRate ≤ M.perronRoot` when the
  transition matrix `M` is irreducible;
- if `φ.IsTrainTrack` and `M` is irreducible, then `φ.growthRate = M.perronRoot`
  (`growthRate_eq_perronRoot`); hence two train track bases for one automorphism, with
  irreducible matrices, give the same `λ`.

*Needs:* §§1.1, 2.1, 2.2; Mathlib `Submultiplicative.tendsto_lim`, `MulAut`.

**Checks.**

- For nonempty `α`, an inner automorphism has growth rate `1`:
  `1 ≤ N k ≤ 2 k * FreeGroup.norm w + 1` for conjugation by `w`. For empty `α` the growth rate
  is `0`.
- For `a ↦ b`, `b ↦ b a b⁻¹`: the matrix `!![0, 1; 1, 2]` is irreducible with
  `λ = 1 + Real.sqrt 2`, and the growth rate is `1`, since `φ ^ 2` is conjugation by `b a`. The
  inequality of the fourth item is strict, and `φ` is not a train track map in this basis.

### Dependencies

Layer 1; Mathlib `Matrix.IsIrreducible`, `Submultiplicative.tendsto_lim`; Tau Ceti
`Matrix.IsIrreducible.exists_mulVec_eq_smul`.

## Layer 3: examples

### 3.1 The example of the book

Let `φ` be the automorphism of `FreeGroup (Fin 3)`, with basis `a, b, c`, given by
`a ↦ a⁻¹ b`, `b ↦ c`, `c ↦ c a`, and let `ψ` be the automorphism `x ↦ c a`, `y ↦ b`, `z ↦ c`.
Prove (clayMargalit17, §6.3):
- `φ` is an automorphism, with inverse `a ↦ b⁻¹ c`, `b ↦ b⁻¹ c a`, `c ↦ b`;
- `φ` is not a train track map (`not_isTrainTrack_of_book`): `φ.subst` of the reduced word of
  `φ (of c)` is `c a a⁻¹ b`;
- `ψ⁻¹ ∘ φ ∘ ψ` is `x ↦ z y`, `y ↦ z`, `z ↦ x` (`conj_eq_bookExample`, for the endomorphism
  `bookExample` with these values), a train track map (`isTrainTrack_bookExample`) with
  irreducible transition matrix of characteristic polynomial `X³ − X − 1`
  (`charpoly_transitionMatrix_bookExample`);
- `φ.growthRate` is the real root of `X³ − X − 1` (`growthRate_of_book`), which is less than the
  Perron–Frobenius eigenvalue of `φ.transitionMatrix`, the largest real root of
  `X³ − 2 X² + X − 1`;
- the inverse of `ψ⁻¹ ∘ φ ∘ ψ` is `x ↦ z`, `y ↦ y⁻¹ x`, `z ↦ y`, a train track map with
  characteristic polynomial `X³ − X² − 1`; so `φ⁻¹.growthRate` is its real root
  (`growthRate_of_book`), and `φ.growthRate < φ⁻¹.growthRate`.

*Needs:* §§1.2, 2.1, 2.3; Mathlib `FreeGroup.lift`, `Matrix.charpoly`.

**Checks.**

- The roots are about `1.3247`, `1.7549` and `1.4656`.
- `z ↦ x ↦ z y ↦ x z ↦ z y x ↦ x z z y`: no cancellation, of lengths `1, 1, 2, 2, 3, 4`.
- For `x ↦ z`, `y ↦ y⁻¹ x`, `z ↦ y`, the image `y⁻¹ x` takes the turn `{y, x}`, whose iterated
  images under `dir` are `{y⁻¹, z}`, `{x⁻¹, y}`, `{z⁻¹, y⁻¹}`, `{y⁻¹, x⁻¹}`, `{x⁻¹, z⁻¹}`,
  `{z⁻¹, y⁻¹}`, never degenerate.

### 3.2 Rank two

For `FreeGroup (Fin 2)`, with basis `a, b`, prove:
- `a ↦ a b`, `b ↦ a` is a train track automorphism with growth rate the golden ratio; so is
  its inverse `a ↦ b`, `b ↦ b⁻¹ a`, with the same growth rate;
- `a ↦ a b`, `b ↦ b` has transition matrix `!![1, 0; 1, 1]`, not irreducible, is a train track
  map, and has growth rate `1` with `FreeGroup.norm ((φ ^ k) (of a)) = k + 1`.

*Needs:* §§1.2, 1.3, 2.3.

**Checks.**

- For `a ↦ b`, `b ↦ b⁻¹ a` the matrix is `!![0, 1; 1, 1]`, with the characteristic polynomial
  `X² − X − 1` of `!![1, 1; 1, 0]`.
- Unbounded polynomial growth of a train track map is possible only for reducible matrices, by
  §2.2.

### Dependencies

Layers 1–2.

## Layer 4: marked graphs

### 4.1 Path maps

Define a *path map* `f : Γ → Δ` of Serre graphs (`PathMap Γ Δ`): a map `f` on vertices and, for
each dart `e`, a path `f(e)` in `Δ` from `f(src e)` to `f(tgt e)`, such that `f(ē)` is the reverse
of `f(e)`. It is a morphism from the quiver of `Γ` to the paths of `Δ` that commutes with
reversal. The path `f(e)` (`f.mapDart e`) may be empty and need not be reduced. A path map acts on
paths by concatenation (`f.mapPath`). Define:
- the identity (`PathMap.id Γ`), and the composition `(g ∘ f)(e) = g(f(e))` (`g.comp f`), without
  reducing; the path map of a morphism of Serre graphs (`PathMap.ofHom`);
- the *tightening* of `f`, which replaces each `f(e)` by its reduced form; `f` is *tight* when it
  equals its tightening (`f.IsTight`, stated as: every `f(e)` is reduced);
- *homotopy*: `f ≃ g` (`f.Homotopic g`) when there are paths `h(a)` from `f(a)` to `g(a)`, one for
  each vertex `a`, such that `f(e) · h(tgt e)` is homotopic to `h(src e) · g(e)` for each dart
  `e`.

Prove:
- composition is associative and unital; a path map sends the reverse of a path to the reverse
  of its image, and homotopic paths to homotopic paths;
- `f` induces `f_* : π₁(Γ, v) →* π₁(Δ, f(v))` (`f.mapPathGroup v`), with
  `(g ∘ f)_* = g_* ∘ f_*`;
- `f` is homotopic to its tightening, with all `h(a)` empty; homotopy is an equivalence relation
  compatible with composition;
- a homotopy `h` from `f` to `g` makes `g_*` the composite of `f_*` with the change of base
  vertex along `h(v)`.

*Needs:* FreeGroupsAndLimitGroups §2.1; Tau Ceti `SerreGraph`, `SerreGraph.Path.Homotopic`,
`SerreGraph.Path.reduce`, `SerreGraph.PathGroup`, `SerreGraph.PathGroup.mulEquivOfPath`; Mathlib
`Quiver.Path`.

**Checks.**

- A path map from the rose on `α` to itself assigns a word to each `a : α`. It is tight when the
  words are reduced; it is then the endomorphism `φ` of `FreeGroup α` with these values, and its
  action on paths is `φ.subst` of §1.1.
- On the segment, the identity is homotopic to a constant map. On the rose with one petal it is
  not, since the two induce different maps of `π₁`.
- The path map of the rose with one petal `a` with `a ↦ a ā` is not tight, and its tightening has
  `a ↦` the empty path.

### 4.2 Homotopy equivalences

A path map `f : Γ → Δ` is a *homotopy equivalence* (`f.IsHomotopyEquiv`) when there is a path map
`g : Δ → Γ` with `g ∘ f` and `f ∘ g` homotopic to the identities. For connected `Γ` and `Δ` prove:
- `f` is a homotopy equivalence iff `f_*` is an isomorphism at one vertex, iff it is one at every
  vertex (`PathMap.isHomotopyEquiv_iff`); then sending a reduced path `γ` from `a` to `b` to the
  reduced form of `f(γ)` is a bijection onto the reduced paths from `f(a)` to `f(b)`;
- homotopy equivalences are closed under composition and homotopy, and if two of `f`, `g`,
  `g ∘ f` are homotopy equivalences then so is the third;
- *collapse*: for a reversal-closed set `S` of darts that is a forest, the collapse map
  `π_S : Γ → Γ/S`, which sends the darts of `S` to empty paths and every other dart to itself,
  is a homotopy equivalence;
- *fold* (`PathMap.isHomotopyEquiv_ofHom_foldHom`): for darts `c`, `c'` with the same source and
  different targets, the folding map onto `Γ.fold c c'` is a homotopy equivalence;
- if `f` is a homotopy equivalence and `c ≠ c'` are darts with the same source and
  `f(c) = f(c')`, then `c` and `c'` have different targets and lie on different edges.

*Proof sketch.* For the first item, choose for each vertex `y` of `Δ` a vertex `g(y)` of `Γ` and
a path from `y` to `f(g(y))`; the bijection on reduced paths then determines `g` on darts. An
inverse of the fold sends a dart leaving `tgt c'` to `c̄ c'` followed by that dart, and fixes the
other darts up to the same correction at their targets. For the last item, `c c̄'` would be a
nonempty reduced closed path with trivial image.

*Needs:* §4.1; FreeGroupsAndLimitGroups §2.2; Tau Ceti `SerreGraph.collapse`,
`SerreGraph.IsAcyclic`, `SerreGraph.fold`, `SerreGraph.foldHom`.

**Checks.**

- For two parallel edges `c`, `c'`, identifying `c` with `c'` is not a homotopy equivalence: the
  rank drops from `1` to `0`. This is why the fold above needs different targets.
- Collapsing a loop is not a homotopy equivalence.
- The inclusion of one end of the segment is a homotopy equivalence.

### 4.3 Marked graphs and topological representatives

Let `ι` be finite. A *marked graph* is a finite connected Serre graph `Γ` with a vertex `v` and
an isomorphism `m : FreeGroup ι ≃* π₁(Γ, v)`, the *marking* (`Marking ι Γ`). Let `φ` be an outer
automorphism, an element of `TauCeti.OuterAut (FreeGroup ι)`. A path map `f : Γ → Γ` *represents*
`φ` (`Marking.Represents`) when, for some path `δ` from `f(v)` to `v`, the composite of `m`, of
`f_*`, of the change of base vertex along `δ` and of `m⁻¹` is an automorphism of class `φ`. Prove:
- this then holds for every path `δ` from `f(v)` to `v`; `f` represents some `φ` iff it is a
  homotopy equivalence, and `φ` is then unique and depends only on the homotopy class of `f`;
- the identity represents `1`, and if `f` and `g` represent `φ` and `ψ` then `g ∘ f` represents
  `ψ * φ`;
- *transport*: if `b : Γ → Γ'` is a homotopy equivalence of finite connected graphs and
  `f' : Γ' → Γ'` satisfies `f' ∘ b ≃ b ∘ f`, then `f'` represents `φ` for the marking `b_* ∘ m`
  of `Γ'` iff `f` represents `φ` for `m`;
- *marked roses*: for `Φ : MulAut (FreeGroup ι)`, the tight path map of the rose on `ι` that
  sends the petal `i` to the reduced word of `Φ (of i)` represents the class of `Φ`, for the
  marking that sends `of i` to the petal `i`.

A *topological representative* of `φ` is a path map `f : Γ → Γ` of a marked graph that represents
`φ` and for which every `f(e)` is reduced and nonempty (`f.IsTopological`). The map in the last
item is one.

*Needs:* §4.2; FreeGroupsAndLimitGroups §2.2; Tau Ceti `TauCeti.OuterAut`,
`SerreGraph.PathGroup.mulEquivOfPath`, `SerreGraph.rosePathGroupEquivFreeGroup`.

**Checks.**

- For the inner automorphism by `w`, the map of the rose in the last item represents `1`, as the
  identity does. Representing a class is insensitive to inner automorphisms.
- Let `Γ` be the theta graph, with vertices `p`, `q` and darts `x`, `y`, `z` from `p` to `q`, and
  mark it at `p` by `a ↦ x ȳ`, `b ↦ y z̄`. The map `x ↦ y ↦ z ↦ x` that fixes `p` and `q`
  represents the class of `a ↦ b`, `b ↦ b⁻¹ a⁻¹`, as `z x̄` is homotopic to
  `(x ȳ y z̄)` reversed.
- On the rose with one petal, the two classes of `OuterAut (FreeGroup (Fin 1))` are represented
  by the identity and by `a ↦ ā`.

### 4.4 Subgraphs, free factors and valences

For a group `G` and a finite family of subgroups `A_k`, define: the family is a *free factor
family* (`IsFreeFactorFamily`) when there is a subgroup `K` such that the homomorphism from the
free product of all the `A_k` and `K` to `G` given by the inclusions is an isomorphism. A *free
factor* is a family with one member. Prove:
- subfamilies of a free factor family, and images of one under an automorphism, are free factor
  families;
- if `G` is free of finite rank, `A` is a free factor and `Ψ : MulAut G` has `Ψ(A) ≤ A`, then
  `Ψ(A) = A` (`map_eq_of_map_le`);
- for a finite connected graph `Γ` with a vertex `v`, and pairwise vertex-disjoint connected
  subgraphs `C_k` with vertices `c_k`, there are paths `δ_k` from `v` to `c_k` such that the
  subgroups `δ_k π₁(C_k, c_k) δ̄_k` of `π₁(Γ, v)` form a free factor family; other paths give
  conjugate subgroups, and the subgroup is trivial iff `C_k` is a tree;
- if moreover `Γ` has no vertex of valence one and `C` is a connected subgraph other than `Γ`,
  then `δ π₁(C, c) δ̄` is not all of `π₁(Γ, v)`;
- a finite connected graph of rank `n ≥ 2` in which every vertex has valence at least three has
  at most `3n − 3` edges (`card_geomEdge_le`, where the rank is given by `E + 1 = V + n` for the
  numbers `E` of edges and `V` of vertices).

*Proof sketch.* For the second item, `A` is free, and it has finite rank because it is a retract of
`G`. The retraction of `G` onto `Ψ(A)` restricts to a surjection from `A` onto `Ψ(A) ≤ A` that
fixes `Ψ(A)`. It is injective, as `A ≅ Ψ(A)` is Hopfian, so `A = Ψ(A)`. For the third, extend
spanning trees of the `C_k` to one of `Γ`. For the fourth, collapsing `C` would otherwise give a
finite tree with an edge, which has an end other than the image of `C`. For the last, the sum of
the valences is twice the number of edges.

*Needs:* §4.2; FreeGroupsAndLimitGroups §2.2; Mathlib `Monoid.Coprod`, `Monoid.CoprodI`,
`Subgroup.isFreeGroupOfIsFreeGroup`; Tau Ceti `SerreGraph.degree`,
`SerreGraph.card_E_eq_two_mul_card_geomEdge`, `SerreGraph.IsTree.exists_ne_and_degree_eq_one`,
`Group.ResiduallyFinite.injective_of_surjective` and Tau Ceti's instance that free groups are
residually finite (free groups of finite rank are Hopfian).

**Checks.**

- In `FreeGroup (Fin 2)`, with basis `a`, `b`: `⟨a⟩` and `⟨b⟩` form a free factor family, `⟨a⟩`
  taken twice does not, and `⟨a²⟩` is not a free factor.
- The theta graph has rank `2` and `3 = 3n − 3` edges. Dividing its edges gives graphs of rank
  `2` with any larger number of edges, so the bound needs the hypothesis on valences.
- A rose with a further edge to a vertex of valence one has the rose as a proper connected
  subgraph with the same `π₁`.

### Dependencies

FreeGroupsAndLimitGroups §§2.1, 2.2.

## Layer 5: train track maps on graphs and irreducibility

### 5.1 Transition matrices, turns and train track maps

For a path map `f : Γ → Δ` of finite graphs, define `f.transitionMatrix`, indexed by the edges of
`Δ` and of `Γ`: the entry at `(i, j)` is the number of darts of `f(e)` on the edge `i`, for a dart
`e` on the edge `j`. For a path map `f : Γ → Γ` with every `f(e)` reduced and nonempty, define:
- `f.dir`, the map on darts that sends `e` to the first dart of `f(e)`;
- a *turn*, an unordered pair of darts with the same source; it is *degenerate* if they coincide,
  *illegal* if some iterate of `f.dir` makes it degenerate, and *legal* (`f.IsLegalTurn`)
  otherwise; a path `… x y …` takes the turn `{x̄, y}`;
- a *legal* path, which is reduced and takes only legal turns;
- `f.IsTrainTrack`: every `f(e)` is legal.

Prove:
- `(g ∘ f).transitionMatrix = g.transitionMatrix * f.transitionMatrix`
  (`PathMap.transitionMatrix_comp`);
- the matrix of the tightening of `f` is entrywise at most that of `f`, with equality iff `f` is
  tight;
- the criterion (`PathMap.isTrainTrack_iff`): `f.IsTrainTrack` iff for all `k` and `e` the path
  `f^k(e)`, formed without reducing, is reduced;
- if `f.IsTrainTrack`, then `f` maps legal paths to legal paths; if moreover `ℓ` is a vector on
  the edges with `ℓ ᵥ* f.transitionMatrix = λ • ℓ`, then the `ℓ`-length of `f^k(γ)` is `λ ^ k`
  times that of `γ`, for a legal path `γ`;
- *agreement with Layer 1*: for an endomorphism `φ` of `FreeGroup α` with `φ (of a) ≠ 1` for all
  `a`, the tight path map of the rose given by `φ` has the transition matrix and the map on
  directions of §§1.1, 1.2, and it is a train track map iff `φ.IsTrainTrack`.

*Needs:* §§1.1–1.3, 4.1; Tau Ceti `SerreGraph.GeomEdge`, `SerreGraph.roseGeomEdgeEquiv`.

**Checks.**

- The rotation `x ↦ y ↦ z ↦ x` of the theta graph is a train track map without illegal turns
  between different darts, and its matrix is a cyclic permutation matrix.
- The equality `(g ∘ f).transitionMatrix = …` fails for tightened composites: for `a ↦ a b`,
  `b ↦ b⁻¹` on the rose, the square tightens to the identity.

### 5.2 Irreducible outer automorphisms

An outer automorphism `φ` of `FreeGroup ι`, `ι` finite, is *reducible* when there are a nonempty
free factor family `A_k` whose members are neither trivial nor the whole group, and a permutation
`σ` of its index set, such that for each `k` some automorphism of class `φ` maps `A_k` onto
`A_{σ k}`. Otherwise `φ` is *irreducible* (`IsIrreducibleOuter φ`). For a path map `f : Γ → Γ`, a
reversal-closed set `S` of darts is *invariant* when the darts of `f(e)` lie in `S` for every `e`
in `S`. Prove:
- irreducibility is invariant under conjugation in `OuterAut (FreeGroup ι)`, under `φ ↦ φ⁻¹` and
  under `OuterAut.congr`;
- the **graph criterion** (`isIrreducibleOuter_iff`), for `ι` nonempty: `φ` is irreducible iff
  for every topological representative `f : Γ → Γ` of `φ` such that `Γ` has no vertex of valence
  one and the only invariant forest is empty (`f.HasNoInvariantForest`), the transition matrix of
  `f` is irreducible (bestvinaHandel92, §1; lyman22, Proposition 2.11).

*Proof sketch.* Suppose the matrix of such an `f` is not irreducible. The darts crossed by the
iterates of a suitable `e` span a nonempty proper invariant subgraph, which is not a forest. Its
components that are not trees are mapped to each other, so some of them, `C_1, …, C_r`, are
permuted cyclically. By §4.4 they give a free factor family with proper nontrivial members. The
class `φ` maps each member into a conjugate of the next one, and onto it, by the second item of
§4.4 applied to `φ^r`. So `φ` is reducible.

Conversely let `φ` permute the classes of `A_1, …, A_r` cyclically, with complement `K`. Take the
graph with a rose for each `A_i` at a vertex `p_i`, a rose for `K` at a vertex `p`, and an edge
`E_i` from `p_i` to `p`. Choose `Φ` of class `φ`, and `Φ_i` of class `φ` with
`Φ_i(A_i) = A_{i+1}`; then `Φ_i(x) = g_i Φ(x) g_i⁻¹` for some `g_i`. The map that is `Φ` on the rose
at `p`, is `Φ_i` from the rose at `p_i` to the rose at `p_{i+1}`, and sends `E_i` to the reduced
form of `E_{i+1} g_i`, with `g_i` read as a closed path at `p`, is a topological representative. No
vertex has valence one, and the roses at the `p_i` form a nonempty proper invariant subgraph. A
nonempty invariant forest must consist of all the `E_i`, with `f(E_i) = E_{i+1}` and `g_i = 1`. In
that case replace `Φ_1` by its composite with conjugation by a nontrivial `h` in `A_2` (in `A_1` if
`r = 1`), which still maps `A_1` onto `A_2`. Then `f(E_1)` becomes `h E_2`, which leaves the forest.

*Needs:* §§4.2–4.4, 5.1; Mathlib `Matrix.IsIrreducible`; Tau Ceti `TauCeti.OuterAut.congr`.

**Checks.**

- For rank one both classes are irreducible; for rank at least two the class `1` is reducible.
- The swap `a ↦ b`, `b ↦ a` is reducible, with the family `⟨a⟩`, `⟨b⟩`, although its transition
  matrix `!![0, 1; 1, 0]` on the rose is irreducible. The criterion detects it on the graph with
  loops `A` at `p₁` and `B` at `p₂` and edges `E₁`, `E₂` to `p`: the map `A ↦ B`, `B ↦ A`,
  `E₁ ↦ B E₂`, `E₂ ↦ E₁` represents the swap, has no nonempty invariant forest, and leaves
  `{A, B}` invariant. One representative with an irreducible matrix does not suffice.
- The class of `a ↦ b`, `b ↦ b a b⁻¹` of §2.3 is reducible for the same reason; conjugating the
  members separately is needed to see it.
- The classes of `a ↦ a b`, `b ↦ a` and of `a ↦ b`, `b ↦ b⁻¹ a⁻¹` are irreducible: neither the
  matrix on `ℤ²` nor its square has a rational eigenvector.

### 5.3 Collapsing invariant forests

Let `f : Γ → Γ` be a tight path map that represents `φ`, and `S` an invariant forest. Define
`f_S : Γ/S → Γ/S` on a dart `e` outside `S` by deleting the darts of `S` from `f(e)`. Prove:
- `f_S ∘ π_S = π_S ∘ f`, so `f_S` represents `φ` for the transported marking; `f_S` is tight, and
  its transition matrix is the block of that of `f` at the edges outside `S`;
- there is a maximal invariant forest `S`; for such an `S`, the map `f_S` is a topological
  representative whose only invariant forest is empty; and if `Γ` has no vertex of valence one
  then neither has `Γ/S`.

A topological representative with an irreducible transition matrix (`f.IsIrreducible`) is an
*irreducible representative* (`IrreducibleRepresentative φ`). Deduce, for `φ` irreducible and `ι`
nonempty:
- if `Γ` has no vertex of valence one and `S` is maximal, then `f_S` is an irreducible
  representative (bestvinaHandel92, p. 7; lyman22, Lemma 2.1);
- the transition matrix of every automorphism of class `φ`, in the sense of §1.1, is irreducible;
  in particular irreducible representatives exist.

*Proof sketch.* If `x σ x̄` occurs in the reduced path `f(e)` with `σ` a path in `S`, then `σ` is
a reduced closed path in a forest, hence empty; so deleting `S` creates no cancellation. If `f(e)`
lies in `S` for some `e` outside a maximal `S`, then `S` with `e` and `ē` is invariant, and it is
a forest because `f` is a homotopy equivalence. If `F` is an invariant forest of `f_S`, then `S`
and `F` together are invariant. They form a forest, since deleting `S` from a reduced closed path
in them leaves a reduced closed path in `F`; so `F` is empty. A component of `S` with `m` vertices
is a tree with `m − 1` edges. If all its vertices have valence at least two in `Γ`, its image has
valence at least `2m − 2(m − 1) = 2`. For the last item, a rose has no nonempty forest.

*Needs:* §§4.2, 4.3, 5.1, 5.2; Tau Ceti `SerreGraph.collapse`, `SerreGraph.IsAcyclic.collapse`.

**Checks.**

- For loops `A` at `p`, `B` at `q` and an edge `E` from `p` to `q`, with `A ↦ A`, `B ↦ B`,
  `E ↦ E`, collapsing `{E, Ē}` gives the identity of the rose with two petals.
- For `S` not a forest, deleting `S` can create cancellation: `x s x̄` with `s` a loop in `S`
  becomes `x x̄`.

### Dependencies

Layers 1, 4; Mathlib `Matrix.IsIrreducible`.

## Layer 6: moves on representatives

In this layer `ι` is finite and nonempty, `φ` is an irreducible outer automorphism of
`FreeGroup ι`, and `λ(f)` is the Perron–Frobenius eigenvalue (§2.1) of the transition matrix of a
path map `f`, when that matrix is irreducible (`IrreducibleRepresentative.eigenvalue`).

### 6.1 Tightening, collapsing and comparison of eigenvalues

Prove, for square matrices `A`, `B` with nonempty index types and entries in `ℕ`, whose real images
are irreducible:
- *subinvariance*: if `w` has positive entries and `A *ᵥ w ≤ r • w`, then `A.perronRoot ≤ r`, with
  equality iff `A *ᵥ w = r • w` (seneta06, Theorem 1.6);
- *comparison* (`perronRoot_le_of_injective`): if `j` is an injection of the index type of `A`
  into that of `B` and `A i i' ≤ B (j i) (j i')` for all `i`, `i'`, then
  `A.perronRoot ≤ B.perronRoot`, with equality iff `j` is a bijection and
  `A i i' = B (j i) (j i')` for all `i`, `i'`.

Deduce: if `g : Γ → Γ` represents `φ` and has an irreducible matrix, and an irreducible
representative `f` arises from `g` by tightening and collapsing an invariant forest `S`, then
`λ(f) ≤ λ(g)`, with equality iff `g` is tight and `S` is empty.

*Proof sketch.* Pair `A *ᵥ w ≤ r • w` with a positive left eigenvector of `A`. For the comparison,
let `w` be the restriction of a positive eigenvector of `B`.

Tau Ceti has the inequality of subinvariance, as the bound `‖μ‖ ≤ r` for every complex eigenvalue
`μ` of `A` (`Matrix.norm_le_of_mulVec_le_smul`), and the strict comparison on one index type: if
`B` is irreducible, `0 ≤ A ≤ B` entrywise and `A ≠ B`, the spectral radius of `A` is less than
that of `B` (`Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`). Left to prove for the two
items are the case of equality of subinvariance, for which
`Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec` applies to `−w`, and the passage from one
index type to an injection `j`.

*Needs:* §§2.1, 5.1, 5.3; Tau Ceti `Matrix.norm_le_of_mulVec_le_smul`,
`Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`,
`Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`.

**Checks.**

- `!![1, 1; 1, 0] ≤ !![1, 1; 1, 1]`: the eigenvalues are the golden ratio and `2`.
- Irreducibility of `B` is needed for the case of equality: `!![1]` is a proper block of the
  identity matrix of size two, and both have the eigenvalue `1`.

### 6.2 Exchange and subdivision

**Exchange.** Let `b : Γ → Γ'` be a homotopy equivalence of finite connected graphs and
`a : Γ' → Γ` a path map, such that `f = a ∘ b` represents `φ`; the equality is one of paths,
without reducing. Let `f' = b ∘ a`. Prove:
- `f' ∘ b = b ∘ f`, so `f'` represents `φ` for the transported marking;
- the matrices of `f` and `f'` are `A * B` and `B * A`, for the matrices `A` of `a` and `B` of
  `b`; if the first is irreducible, no `a(e')` is empty and every edge of `Γ'` is crossed by some
  `b(e)`, then the second is irreducible and `λ(f') = λ(f)` (`isIrreducible_mul_comm`, stated
  for matrices `A` without a zero column and `B` without a zero row).

The map `f'` need not be tight.

**Subdivision.** Let `f : Γ → Γ` be a topological representative of `φ`. Let `Γ^f` be the graph
with darts `(e, t)`, `0 ≤ t < |f(e)|`, in which `(e, 0), …, (e, |f(e)| − 1)` is a path that
replaces `e`, and `(e, t)` reversed is `(ē, |f(e)| − 1 − t)`. Its vertices are those of `Γ` and one
division point between consecutive darts of each of these paths; the division points of `ē` are
those of `e`. Let `σ : Γ → Γ^f` send `e` to
its path, and let `h : Γ^f → Γ` be the morphism of graphs that sends `(e, t)` to the dart of `f(e)`
in position `t`. Then `f = h ∘ σ`. The *subdivision* of `f` is `f^σ = σ ∘ h`. Prove:
- `σ` is a homotopy equivalence, `f^σ` is a topological representative of `φ`, and if `f` is an
  irreducible representative then so is `f^σ`, with `λ(f^σ) = λ(f)` (bestvinaHandel92,
  Lemma 1.10; lyman22, Lemma 2.3);
- `f^σ` agrees with `f` on the vertices of `Γ`, and the division points have valence two;
- `d ↦ d^σ = (d, 0)` is a bijection from the darts of `Γ` with a given source to the darts of
  `Γ^f` with that source, with `f^σ.dir d^σ = (f.dir d)^σ`, and `f^σ(d^σ) = σ(f.dir d)`. Hence if
  `f.dir d = f.dir d'`, then `f^σ(d^σ) = f^σ(d'^σ)`;
- the `N`-fold subdivision `f_N : Γ_N → Γ_N` divides `e` into `|f^N(e)|` edges, where `f^N(e)` is
  formed without reducing. If `f` is an irreducible representative with `λ(f) > 1`, there is an
  `N ≥ 1` with `|f^N(e)| ≥ 2` for every `e`. Then no dart of `Γ_N` with source in `Γ` has its
  target in `Γ`.

*Proof sketch.* To see that `σ` is a homotopy equivalence, choose one dart of `Γ^f` on each edge of
`Γ`. The other darts and their reverses form a forest, each component of which consists of arcs
that leave one vertex of `Γ`. The collapse of this forest followed by the identification with `Γ`
is a homotopy equivalence `κ`, and `κ ∘ σ` is the identity of `Γ`. For the last item, a positive
left eigenvector gives `|f^N(e)| ≥ c λ(f)^N` for some `c > 0` and all `N` and `e`.

*Needs:* §§2.1, 4.2, 4.3, 5.1, 5.3, 6.1; Tau Ceti `SerreGraph.subdivide`.

**Checks.**

- For `a ↦ a b`, `b ↦ a` on the rose, `Γ^f` has the edges `a₁`, `a₂`, `b`, and the subdivision is
  `a₁ ↦ a₁ a₂`, `a₂ ↦ b`, `b ↦ a₁ a₂`. The characteristic polynomial of its matrix is
  `X (X² − X − 1)`.
- `λ(f) > 1` is needed for the last item: for `λ(f) = 1` every `f^N(e)` is a single dart.

### 6.3 Valence-one homotopies

Let `g : Γ → Γ` represent `φ`, let `v` be a vertex of valence one, `b` the dart with source `v`,
`u` its target, and `s : Γ/{b, b̄} → Γ` the morphism that is the identity on the remaining darts and
sends the class of `u` and `v` to `u`. The *valence-one homotopy* of `g` at `v` is the tightening
of `π ∘ g ∘ s`, for the collapse `π` of `{b, b̄}`. Prove:
- it represents `φ` for the transported marking, and its matrix is entrywise at most the block of
  the matrix of `g` at the edges other than that of `b`;
- **cleaning**: from `g`, by tightening, performing valence-one homotopies until no vertex has
  valence one, and collapsing a maximal invariant forest, one obtains an irreducible representative
  `f` of `φ` on a graph without vertices of valence one. The edges of that graph are identified
  with some of the edges of `Γ`, and the matrix of `f` is entrywise at most the corresponding block
  of that of `g`;
- hence if the matrix of `g` is irreducible, then `λ(f) ≤ λ(g)`, and the inequality is strict if
  `g` is not tight or `Γ` has a vertex of valence one (bestvinaHandel92, Lemma 1.11; lyman22,
  Lemma 2.4).

*Needs:* §§4.2, 4.3, 5.3, 6.1.

**Checks.**

- On the rose with one petal `a` and a further edge `b` from `v` to the vertex of the rose, the
  map `a ↦ a`, `b ↦ b a` cleans to the identity of the rose. Its matrix `!![1, 1; 0, 1]` has the
  largest eigenvalue `1` as well; the strict inequality needs an irreducible matrix.

### 6.4 Valence-two homotopies

Let `f : Γ → Γ` be an irreducible representative of `φ`, and `v` a vertex of valence two whose two
darts lie on different edges. Write them as `ā` and `b`, so that `a b` is a path through `v`, and
let `u = tgt b`. Let `s : Γ/{b, b̄} → Γ` send `a` to `a b`, the other darts to themselves and the
class of `u` and `v` to `u`. The *valence-two homotopy* of `f` at `v` that collapses `b` is the
tightening of `π ∘ f ∘ s`, for the collapse `π` of `{b, b̄}`. Prove:
- it represents `φ` for the transported marking;
- let `w` be a positive vector with `M *ᵥ w = λ(f) • w` for the matrix `M` of `f`, and suppose
  `w_a ≤ w_b`. Cleaning the valence-two homotopy that collapses `b` gives an irreducible
  representative `f'` on a graph with fewer edges, with `λ(f') ≤ λ(f)`, and strict inequality if
  `w_a < w_b` (bestvinaHandel92, Lemma 1.13; lyman22, Lemma 2.5, which assumes that `Γ` has no
  vertex of valence one; here `Γ` may have some, and cleaning removes them);
- **small representatives**: if `ι` has `n ≥ 2` elements, then for every irreducible
  representative `f` of `φ` there is an irreducible representative `f'` with `λ(f') ≤ λ(f)` on a
  graph in which every vertex has valence at least three, so with at most `3n − 3` edges.

*Proof sketch.* Before tightening, the column of `π ∘ f ∘ s` at `a` is the sum of the columns of
`M` at `a` and `b` without the row of `b`, and the other columns are those of `M`. So for the
restriction `w'` of `w` the product is at most `λ(f) • w'`, and §6.1 applies. If equality held
with `w_a < w_b`, the edges removed in cleaning together with `b` would be a nonempty proper
`M`-invariant set. For the last item, first clean `f` by §6.3, so that no vertex has valence one.
Let `v` be a vertex of valence two. Its darts lie on different edges, as otherwise `Γ` would be a
circle and `n = 1`. After exchanging the names of the two edges, `w_a ≤ w_b`. Collapse `b`, clean,
and repeat; the number of edges decreases.

*Needs:* §§2.1, 4.2–4.4, 5.3, 6.1, 6.3.

**Checks.**

- The choice of the edge matters. Take darts `s : p → r`, `x, y : r → ∗`, `u : p → ∗`, `b : ∗ → ∗`
  and the map `s ↦ x̄ s̄`, `x ↦ u`, `y ↦ s y`, `u ↦ b`, `b ↦ ȳ x`, with the eigenvalue `1.5816…`.
  The vertex `p` has darts on the edges `s` and `u`, and `w_u < w_s`. Collapsing `s` leads to the
  eigenvalue `1.3247…`. Collapsing `u` instead leads to `s ↦ b̄ s̄`, `y ↦ s y`, `b ↦ ȳ` with the
  eigenvalue `1.7549…`.

### 6.5 Folding

Let `f : Γ → Γ` be an irreducible representative of `φ`, and `c ≠ c'` darts with the same source
and `f(c) = f(c')`. By §4.2 their targets differ. Let `q : Γ → Γ'` be the folding map of `c` and
`c'`. The darts of `Γ'` are those of `Γ` other than `c'` and its reverse, and the values of `f` on
them define the unique path map `g : Γ' → Γ` with `f = g ∘ q`. The *fold* of `f` is `f' = q ∘ g`.
Prove:
- `f'` represents `φ` for the transported marking, its matrix is irreducible and
  `λ(f') = λ(f)`; it is tight iff no `f(e)` takes the turn `{c, c'}`;
- if `f'` is not tight, cleaning it gives an irreducible representative with an eigenvalue less
  than `λ(f)` (bestvinaHandel92, Lemma 1.15; lyman22, Lemma 2.7);
- **small folds**: let `λ(f) > 1`, let `d ≠ d'` be darts with the same source and
  `f.dir d = f.dir d'`, and let `N` be as in the last item of §6.2. Write `e_N` for the dart of
  `Γ_N` that begins the path of `e`, for a dart `e` of `Γ`. Then `f_N(d_N) = f_N(d'_N)`; let `f'` be
  the fold of `f_N` along `d_N` and `d'_N`, and `q` its folding map. The map `q` is injective on the
  vertices of `Γ`. The valence of the source of `d` drops by one, and the other valences at these
  vertices do not change. If `f'` is tight, then `f'.dir (q(e_N)) = q((f.dir e)_N)` for every dart
  `e` of `Γ`, and for `e ≠ e'` with the same source `q(e_N) = q(e'_N)` iff `{e, e'} = {d, d'}`.

*Needs:* §§4.2, 4.3, 5.1, 6.2, 6.3; Tau Ceti `SerreGraph.fold`, `SerreGraph.foldHom`.

**Checks.**

- Folds that are not small need not make progress. On the rose, `a ↦ b`, `b ↦ b̄ ā` has the illegal
  turn `{ā, b}`. Folding all of `ā` with the first half of `b` gives a rose with edges `t = ā` and
  `w`, where `b = t w`, and the map `t ↦ w̄ t̄`, `w ↦ t`. In the basis `w̄`, `t̄` this is the
  original map again.

### Dependencies

Layers 4–5; §2.1.

## Layer 7: existence of train track maps

### 7.1 Finiteness

For `M` a matrix of size `k ≥ 1` with entries in `ℕ` and irreducible real image, prove that every
entry of `M` is at most `M.perronRoot ^ k` (`entry_le_perronRoot_pow`). Deduce that for `m : ℕ`
and `r : ℝ` there are finitely many such matrices of size at most `m` with eigenvalue at most
`r`; in particular every nonempty set of eigenvalues of such matrices of size at most `m` has a
least element.

*Proof sketch.* For an entry `M i j`, a shortest path from `j` to `i` in the graph of `M` gives
`s < k` with `(M ^ s) j i ≥ 1`. Then `M i j ≤ (M ^ (s + 1)) j j ≤ M.perronRoot ^ (s + 1)`.

*Needs:* §2.1; Mathlib `Matrix.pow_apply_pos_iff_nonempty_path`.

**Checks.**

- Irreducibility is needed: `!![1, N; 0, 1]` has the only eigenvalue `1` for every `N`.
- The bound on the size is needed: the companion matrices of `X ^ k − X − 1`, `k ≥ 2`, are
  irreducible with eigenvalues `1.6180…, 1.3247…, 1.2207…`, which decrease to `1`.

### 7.2 The theorem of Bestvina and Handel

Let `ι` be finite and nonempty and `φ` an irreducible outer automorphism of `FreeGroup ι`. Prove
(bestvinaHandel92, §1; lyman22, Theorem 2.2):
- the set of the eigenvalues `λ(f)` of the irreducible representatives `f` of `φ` has a least
  element (`exists_eigenvalue_le`);
- every irreducible representative whose eigenvalue is least is a train track map
  (`exists_eigenvalue_lt`, in the form: one that is not a train track map has another with a
  smaller eigenvalue);
- hence `φ` is represented by a train track map with irreducible transition matrix on a finite
  marked graph (`exists_isTrainTrack`), which has one vertex and one edge if `ι` has one element,
  and in which every vertex has valence at least three otherwise;
- if the least eigenvalue is `1`, such a map is an automorphism of the graph, and `φ` has finite
  order.

bestvina11 proves the existence of train track maps by another route, through the Lipschitz
metric on outer space, which is not in scope.

*Proof sketch.* Representatives exist by §5.3. In rank one the rose gives the eigenvalue `1`, which
is least by §2.1. For rank at least two, §6.4 reduces the first item to representatives with at
most `3n − 3` edges, and §7.1 applies. Let `f` have the least eigenvalue `λ`. If `λ = 1`, the
matrix is a permutation matrix by §2.1, and `f` maps darts to darts. Let `λ > 1`, and suppose that
some `f(e) = … x y …` takes an illegal turn `{x̄, y}`. Pass to the subdivision of `f`. The division
point `p` of `e` between `x` and `y` has valence two, and some iterate `D^k` of the map on darts
identifies its two darts `d` and `d'`; take the least `k`.

Perform a small fold (§6.5) along `D^(k−1) d` and `D^(k−1) d'`. The result is tight, as otherwise
§6.5 gives a smaller eigenvalue. If `k ≥ 2`, these darts are not `d` and `d'`, as `D d ≠ D d'`; and
`p` has no other darts, so their common source is not `p`. By the small folds of §6.5, the image of
`p` still has valence two, and the images of its two darts are first identified by the iterate
`k − 1` of the new map on darts: an earlier pair `D^j d`, `D^j d'` is not the folded pair, as `D`
does not identify it. Repeat with the new representative, which has the same eigenvalue. When
`k = 1`, the fold identifies `d` and `d'`, so `p` has valence one, and §6.3 gives a smaller
eigenvalue. This is a contradiction.

*Needs:* §§2.1, 5.1–5.3, 6.1–6.5, 7.1.

**Checks.**

- A train track map need not have an irreducible matrix: the identity of the rose with two petals
  is one, and it represents the reducible class `1`.
- The class of `a ↦ b`, `b ↦ b⁻¹ a⁻¹` is irreducible, with the representative `!![0, 1; 1, 1]` of
  eigenvalue `1.6180…` on the rose. The least eigenvalue is `1`, attained by the rotation of the
  theta graph of §4.3.

### 7.3 The stretch factor

For `φ` as in §7.2, the *stretch factor* `λ(φ)` is the least eigenvalue of §7.2. For an element `g`
of `FreeGroup ι` let `‖g‖` be the length of the cyclic reduction of its reduced word; it depends
only on the conjugacy class of `g`. Prove, for an automorphism `Φ` of class `φ` and an irreducible
representative `f` of `φ` that is a train track map:
- for every `g` there is a `C` with `‖(Φ ^ k) g‖ ≤ C * λ(f) ^ k` for all `k`, and there are `g ≠ 1`
  and `c > 0` with `c * λ(f) ^ k ≤ ‖(Φ ^ k) g‖` for all `k` (`growth_conjugacy`);
- hence `λ(f) = λ(φ)` (`eigenvalue_le_of_isTrainTrack`): all irreducible train track
  representatives of `φ` have the same eigenvalue;
- `Φ.growthRate = λ(φ)`, for the growth rate of §2.3 (`growthRate_eq_eigenvalue`);
- `λ(ψ * φ * ψ⁻¹) = λ(φ)`, and `λ(φ) = 1` iff `φ` has finite order (`eigenvalue_eq_one_iff`).

These statements are proved here, from the train track property of `f` (§5.1) and the growth rate
of §2.3, as in the sketch below. bestvina11 states the first two, and one direction of the last,
for metric graphs, as statements on the displacement `log λ` of a class in the Lipschitz metric
on outer space, which is not in scope: Corollary 7 and its proof, that a legal loop has its
length multiplied by exactly `λ ^ k`; Remark 8, that a graph with a train track map has the
least displacement of the class; and §3.1, that a class fixing a point of outer space has
finite order. The equality with the growth rate of §2.3 and the invariance under conjugation
are proved here without a source.

`Suggested.lean` states the second item as `λ(f) ≤ λ(f')` for every irreducible representative
`f'` of `φ`, and writes `λ(φ)` as `λ(f)` in the items after it.

*Proof sketch.* Homotopy equivalences change cyclic lengths by bounded factors, and `f` stretches
the length of a path given by a left eigenvector by at most `λ(f)`. If `λ(f) > 1`, the entries of
the powers of the matrix of `f` are unbounded, and by irreducibility so are the diagonal entries.
So some `f^j(e)` crosses the edge of `e` at least three times, and hence twice in the same
direction. The part `e σ` between these crossings is a closed path whose iterated images are
cyclically reduced, as the turn at its ends is taken by `f^j(e)`; its length is multiplied by
exactly `λ(f)`. For the growth rate, a word at the base vertex picks up paths of length at most a
multiple of `∑ i < k, λ(f) ^ i`.

*Needs:* §§2.1, 2.3, 4.2, 4.3, 5.1, 5.2, 7.2; FreeGroupsAndLimitGroups §1.1; Mathlib
`FreeGroup.reduceCyclically`.

**Checks.**

- In rank one, `λ(φ) = 1` for both classes.
- The class of `a ↦ a b`, `b ↦ a` has the golden ratio as its stretch factor, by §3.2.
- The upper bound of the first item fails for word length in place of `‖·‖`. Let `Φ` be
  `a ↦ b`, `b ↦ b⁻¹ a⁻¹`, so `Φ ^ 3 = 1`, and let `Ψ` be `Φ` followed by conjugation by `a²`.
  Then `Ψ ^ 3` is conjugation by `w = a² b² (b⁻¹ a⁻¹)²`, which does not commute with `a`. So the
  word length of `(Ψ ^ (3 k)) a` is unbounded, while `λ(φ) = 1`.

### Dependencies

Layers 2, 4–6; FreeGroupsAndLimitGroups §1.1.

## Layer 8: examples on graphs

### 8.1 Folding the example of the book

Let `φ` be the automorphism `a ↦ a⁻¹ b`, `b ↦ c`, `c ↦ c a` of §3.1, and `f` its path map of the
rose. Prove:
- the class of `φ` is irreducible;
- let `Γ₁` have vertices `∗`, `p` and darts `t : ∗ → p`, `u : p → ∗`, `b : ∗ → ∗`, `v : ∗ → p`.
  The path map `a ↦ t u`, `b ↦ b`, `c ↦ v t̄` from the rose to `Γ₁` is a homotopy equivalence, and
  followed by `t ↦ ā`, `u ↦ b`, `b ↦ c`, `v ↦ c` it is `f`. The exchange of §6.2 gives the
  irreducible representative `f₁ : t ↦ ū t̄, u ↦ b, b ↦ v t̄, v ↦ v t̄`, with the eigenvalue of `f`;
- let `Γ₂` have a further vertex `r` and darts `s : p → r`, `x : r → ∗`, `y : r → ∗`, `u : p → ∗`,
  `b : ∗ → ∗`. The path map `t ↦ x̄ s̄`, `v ↦ ȳ s̄`, `u ↦ u`, `b ↦ b` from `Γ₁` to `Γ₂` is a
  homotopy equivalence, and followed by `s ↦ t`, `x ↦ u`, `y ↦ v̄`, `u ↦ b`, `b ↦ v t̄` it is
  `f₁`. The exchange gives `s ↦ x̄ s̄, x ↦ u, y ↦ s y, u ↦ b, b ↦ ȳ s̄ s x`, which is not
  tight. Its tightening `f₂` has `b ↦ ȳ x`, is an irreducible representative, and its matrix has
  the characteristic polynomial `X⁵ − 2 X⁴ + X³ − X² + 2 X − 2`;
- the vertex `p` of `Γ₂` has valence two. The valence-two homotopy that collapses `s` gives
  `x ↦ u, y ↦ y, u ↦ x b, b ↦ ȳ x`, and collapsing the invariant forest `{y, ȳ}` gives the map
  `u ↦ x b, b ↦ x, x ↦ u` of a rose. This is the train track map of §3.1, so `λ(φ)` is the real
  root of `X³ − X − 1`.

*Proof sketch.* For the first item, `X³ − X − 1` is the characteristic polynomial of `φ` on `ℤ³`
and is irreducible over `ℚ`. So a free factor family as in §5.2 would have to consist of three
members of rank one permuted cyclically, and `φ³` would have finite order on `ℤ³`.

*Needs:* §§3.1, 4.2, 5.1–5.3, 6.1–6.5, 7.3.

**Checks.**

- The eigenvalues are about `1.7549`, `1.7549`, `1.5816` and `1.3247`.
- The map `f₁` takes the illegal turn `{v̄, t̄}`: both darts are sent to paths that begin with `t`.
  The second fold identifies their initial segments, which is why its result is not tight.

### 8.2 An irreducible class without a train track map on a rose

Let `φ` be the class of `a ↦ b`, `b ↦ b⁻¹ a⁻¹` in `OuterAut (FreeGroup (Fin 2))`. Prove:
- `φ` has order three and is irreducible, and `λ(φ) = 1`;
- the rotation of the theta graph of §4.3 is a train track representative of `φ` with irreducible
  transition matrix (`exists_isTrainTrack_of_order_three`, as the existence of such a
  representative with eigenvalue `1` on a graph with two vertices and three edges);
- no automorphism of class `φ` is a train track map in any basis: for `Φ` of class `φ` and
  `ψ : MulAut (FreeGroup (Fin 2))`, the conjugate `ψ⁻¹ * Φ * ψ` does not satisfy `IsTrainTrack`
  (`not_isTrainTrack_of_order_three`, together with the irreducibility of `φ`).

*Proof sketch.* Such a conjugate would have an irreducible matrix by §5.3 and the eigenvalue `1` by
§7.3. So it would permute the generators and their inverses by §2.2, and its fourth power would be
`1`. As `φ` has order three, it would be trivial.

*Needs:* §§2.2, 4.3, 5.1–5.3, 7.3.

**Checks.**

- On the rose, `b ↦ b⁻¹ a⁻¹` takes the turn `{b, a⁻¹}`, and both directions are sent to `b⁻¹`.
- The theorem of §7.2 is therefore false if marked graphs are replaced by marked roses.

### Dependencies

Layers 2–7.

## Downstream consumers

- The growth rate (§2.3) is an invariant of conjugacy classes in `Aut(Fₙ)`, and the stretch
  factor (§7.3) is one of conjugacy classes of irreducible elements in `Out(Fₙ)`. A roadmap on
  the dynamics of `Out(Fₙ)` would build on them. AutomorphismsOfFreeGroups states neither.

## Scope and ownership

- **Owned here.** Substitutions and transition matrices of endomorphisms of free groups with a
  basis; directions, turns, legality and `IsTrainTrack` (Layer 1); the Perron–Frobenius
  eigenvalue of an irreducible integer matrix, the growth of train track maps and
  `growthRate` (Layer 2); the examples (Layers 3, 8); path maps of Serre graphs and their
  homotopies, marked graphs, free factor families (Layer 4); train track maps on graphs and
  irreducible outer automorphisms (Layer 5); the moves on representatives (Layer 6); the
  existence theorem and the stretch factor (Layer 7). The marking of §4.3, the collapse item of
  §4.2 and the edge bound of §4.4 are owned here, and SphereSystemsInThreeManifolds (its section
  7.1) uses the same three for its poset of marked graphs.
- **Supplied by Mathlib and Tau Ceti at the pin.** Free groups and reduced words; irreducible
  matrices; the Perron–Frobenius theorem; Serre graphs with folds, collapses and subdivisions as
  graphs; `OuterAut`; the Hopfian property of free groups of finite rank.
- **Left to FreeGroupsAndLimitGroups.** Serre graphs, spanning trees, the freeness of `π₁`, and
  the folding of labelled graphs.
- **Left to AutomorphismsOfFreeGroups.** Bases, Nielsen automorphisms, the map to `GL(n, ℤ)`.
- **Not in scope.** Relative train track maps and polynomial growth; representatives of reducible
  outer automorphisms beyond the definitions; fully irreducible outer automorphisms; the growth of
  every conjugacy class of infinite order; fixed subgroups; graphs of groups; geometric
  realizations of graphs; the computability or complexity of the procedure in §7.2; laminations,
  outer space and the Lipschitz metric; automorphism groups of finite groups and of `ℤⁿ`
  (clayMargalit17, §6.1, Exercises 1–4); mapping tori.

## Exact supplier contracts

### From Mathlib

- `FreeGroup`, `FreeGroup.mk`, `FreeGroup.toWord`, `FreeGroup.norm`, `FreeGroup.invRev`,
  `FreeGroup.IsReduced`, `FreeGroup.lift`, `FreeGroup.of`.
- `Matrix.mulVec`, `Matrix.vecMul`, `Matrix.charpoly`; `Matrix.IsIrreducible`,
  `Matrix.IsIrreducible.transpose` (`Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`).
- `Submultiplicative.tendsto_lim`; `Sym2`; `Nat.iterate`; `MulAut`; `Monoid.End`.
- `Matrix.pow_apply_pos_iff_nonempty_path`; `FreeGroup.reduceCyclically`; `Quiver.Path`;
  `Monoid.Coprod`, `Monoid.CoprodI`; `Subgroup.isFreeGroupOfIsFreeGroup` (Nielsen–Schreier).

### From Tau Ceti

- `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
  `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`,
  `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`).
- `Matrix.IsIrreducible.exists_vecMul_eq_smul`,
  `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec` (the same file);
  `Matrix.spectralRadius_eq_of_mulVec_eq_smul`, `Matrix.norm_le_of_mulVec_le_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`);
  `Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Comparison.lean`). For §2.1 they give the positive
  left eigenvector and the equality of `λ` with the spectral radius; for §6.1 the inequality of
  subinvariance, an input to its case of equality, and the strict comparison on one index type.
- `SerreGraph`, `SerreGraph.GeomEdge`, `SerreGraph.Path.Homotopic`, `SerreGraph.Path.reduce`,
  `SerreGraph.IsAcyclic`, `SerreGraph.degree`, `SerreGraph.card_E_eq_two_mul_card_geomEdge`,
  `SerreGraph.IsTree.exists_ne_and_degree_eq_one` (`TauCeti/Combinatorics/Graph/Serre`).
- `SerreGraph.PathGroup`, `SerreGraph.PathGroup.mulEquivOfPath`,
  `SerreGraph.rosePathGroupEquivFreeGroup`, `SerreGraph.roseGeomEdgeEquiv`.
- `SerreGraph.collapse`, `SerreGraph.IsAcyclic.collapse`, `SerreGraph.fold`, `SerreGraph.foldHom`,
  `SerreGraph.subdivide`. These are constructions on graphs; their effect on path groups is part of
  §§4.2 and 6.2 here.
- `TauCeti.OuterAut`, `TauCeti.OuterAut.congr`
  (`TauCeti/GroupTheory/Automorphism/Outer/Basic.lean`).
- `Group.ResiduallyFinite.injective_of_surjective` (`TauCeti/GroupTheory/ResiduallyFinite.lean`)
  and the instance that free groups are residually finite
  (`TauCeti/GroupTheory/FreeGroup/ResiduallyP.lean`): free groups of finite rank are Hopfian, for
  the second item of §4.4.

### From FreeGroupsAndLimitGroups

- §1.1: conjugacy in free groups through cyclic reduction.
- §2.1: Serre graphs, reduced paths and the reduced form of a path.
- §2.2: spanning trees, the freeness and rank of `π₁(Γ, v)`, and its compatibility with connected
  subgraphs and changes of the spanning tree.

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 6 (M. Clay, *Automorphisms of free
  groups*): §§6.2–6.3, Theorem 6.1.
- **bestvinaHandel92.** M. Bestvina and M. Handel, *Train tracks and automorphisms of free
  groups*, Ann. of Math. 135 (1992), 1–51. §1 is the irreducible case; Layers 5–7 state its
  results in the form of lyman22, §2, which gives the numbers of its lemmas.
- **lyman22.** R. A. Lyman, *Train track maps on graphs of groups*, Groups Geom. Dyn. 16 (2022),
  1389–1422, arXiv:2102.02848. §2, for graphs with trivial vertex and edge groups, in the
  numbering of arXiv:2102.02848v3. In the published version this is §3, and each number `2.n`
  cited here is `3.n`.
- **bestvina11.** M. Bestvina, *A Bers-like proof of the existence of train tracks for free
  group automorphisms*, Fund. Math. 214 (2011), 1–12, arXiv:1001.0325. Corollary 7, Remark 8
  and §3.1, in the numbering of arXiv:1001.0325v2.
- **seneta06.** E. Seneta, *Non-negative Matrices and Markov Chains*, Springer (2006).
