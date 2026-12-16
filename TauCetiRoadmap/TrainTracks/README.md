# Roadmap: train tracks for automorphisms of free groups

**Summary.** An endomorphism `φ` of a free group with a chosen basis acts on words by
substitution, and the lengths of the substituted words are governed by a nonnegative integer
matrix. The actual lengths of the elements `φᵏ(g)` are smaller in general, because substituted
words need not be reduced. In a train track basis no cancellation ever occurs in the iterated
images of the basis, and then the growth of `φ` is read off from the matrix: when it is
irreducible, every basis element grows like `λᵏ` for its Perron–Frobenius eigenvalue `λ`. This
roadmap builds substitutions and transition matrices, turns and the train track property, the
exact stretching of legal words, the growth rate, and the examples of the book. It follows
Office Hour 6 of *Office Hours with a Geometric Group Theorist*, where `φ` is drawn as a map of
a rose.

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

Neighbours:
- **Mathlib** supplies free groups with reduced words and `FreeGroup.norm`, irreducible
  matrices, and subadditive sequences.
- **Tau Ceti** supplies the Perron–Frobenius theorem for irreducible matrices
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius`).
- **AutomorphismsOfFreeGroups** owns bases, Nielsen automorphisms and the map to `GL(n, ℤ)`,
  whose matrix is the signed version of the transition matrix here.
- **FreeGroupsAndLimitGroups** owns Serre graphs and folding; maps of graphs other than roses
  are not used here.

How to read the build: Layer 1 is substitution, turns and the train track property. Layer 2
is growth. Layer 3 is examples.

## Conventions

- **Alphabet.** `α` is a finite type, the basis; a *letter* is a term of `α × Bool`, with
  `(a, true)` the generator and `(a, false)` its inverse; the inverse of a letter `x` is written
  `x⁻¹`. Words are lists of letters, as for Mathlib's `FreeGroup.mk` and `FreeGroup.toWord`.
- **Endomorphisms.** `φ : FreeGroup α →* FreeGroup α`. Powers are powers in the monoid
  `Monoid.End (FreeGroup α)`.
- **Length.** `FreeGroup.norm g` is the length of the reduced word of `g`.
- **Transition matrix.** `φ.transitionMatrix : Matrix α α ℕ` has entry `(i, j)` the number of
  letters `(i, true)` and `(i, false)` in the reduced word of `φ (of j)`. Column `j` describes
  the image of `j`; clayMargalit17 writes the transpose.
- **Directions and turns.** A direction is a letter. A *turn* is an unordered pair of
  directions, *degenerate* if the two coincide. A word `[…, x, y, …]` *takes* the turn
  `{x⁻¹, y}` at each pair of consecutive letters.
- **Marked roses.** A map of the rose that sends each petal to an edge path is an endomorphism
  with the basis of petals; changing the marking is conjugating `φ` by an automorphism.
- **Names.** A name in code font that is neither in Mathlib or Tau Ceti nor declared in
  `Suggested.lean` is a proposed name for a target of this roadmap.

## Layer 1: substitution and train tracks

### 1.1 Substitution and the transition matrix

Define `φ.subst l`, for a word `l`: replace each letter `(a, true)` by the reduced word of
`φ (of a)` and each `(a, false)` by the reduced word of its inverse, and concatenate, without
reducing. Define `φ.transitionMatrix`. Prove:
- `FreeGroup.mk (φ.subst l) = φ (FreeGroup.mk l)`; `subst` commutes with concatenation and
  with `FreeGroup.invRev`;
- with `count l : α → ℕ` the number of letters at each `a`,
  `count (φ.subst l) = φ.transitionMatrix *ᵥ count l`;
- `FreeGroup.norm (φ g) ≤ (φ.subst g.toWord).length`, with equality iff `φ.subst g.toWord` is
  reduced;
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
  otherwise; a word is *legal* when it is reduced and takes only legal turns;
- `φ.IsTrainTrack`: for every `a`, the reduced word of `φ (of a)` is legal.

Prove:
- for a reduced word `l`, `φ.subst l` is reduced iff `φ.dir` makes no turn taken by `l`
  degenerate; then the turns taken by `φ.subst l` are the images of the turns taken by `l` and
  the turns taken by the words `φ.subst [x]`, `x` in `l`;
- legality of a turn is decidable, as the set of turns is finite;
- if `φ.IsTrainTrack` and `l` is legal, then `φ.subst l` is legal;
- the **criterion**: `φ.IsTrainTrack` iff for all `k` and `a` the word `φ.subst^[k] [(a, true)]`
  is reduced;
- if every `φ (of a)` has a nonempty reduced word without letters `(·, false)`, then
  `φ.IsTrainTrack`.

*Needs:* §1.1; Mathlib `Sym2`, `Function.iterate`.

**Checks.**

- For `x ↦ z y`, `y ↦ z`, `z ↦ x`: `dir` sends `x, y ↦ z`, `z ↦ x`, `x⁻¹ ↦ y⁻¹`, `y⁻¹ ↦ z⁻¹`,
  `z⁻¹ ↦ x⁻¹`. The turn `{x, y}` is sent to the degenerate turn `{z, z}`, so it is illegal.
  The turns `{x, z}` and `{y, z}` are legal, as `{y, z} ↦ {z, x} ↦ {x, z} ↦ {z, x}`. A turn of
  a generator and an inverse of a generator is sent to a turn of the same kind, so it is
  legal. The only illegal turn is `{x, y}` (clayMargalit17, §6.3).
- The images `z y`, `z`, `x` take only the turn `{z⁻¹, y}`, which is legal: a train track map.
- For `a ↦ a b`, `b ↦ b⁻¹`: `dir` sends `a⁻¹` and `b` to `b⁻¹`, and the image `a b` takes the
  turn `{a⁻¹, b}`, which is illegal: not a train track map.

### 1.3 Exact stretching

For `φ.IsTrainTrack` with `M = φ.transitionMatrix`, prove:
- for a legal word `l`, `(φ ^ k) (FreeGroup.mk l)` has reduced word `φ.subst^[k] l`, and
  `FreeGroup.norm ((φ ^ k) (FreeGroup.mk l)) = ∑ i, (M ^ k *ᵥ count l) i`;
- `(φ ^ k).transitionMatrix = M ^ k`, and `FreeGroup.norm ((φ ^ k) (of a)) = ∑ i, (M ^ k) i a`;
- if `ℓ : α → ℝ` satisfies `ℓ ᵥ* M = λ • ℓ`, then for a legal word `l` the `ℓ`-length
  `∑ x ∈ l, ℓ x.1` of the reduced word of `(φ ^ k) (FreeGroup.mk l)` is `λ ^ k` times that of
  `l` (clayMargalit17, §6.3);
- if `l ++ l` is legal, then `(φ ^ k) (FreeGroup.mk l)` is cyclically reduced for every `k`.

*Needs:* §§1.1, 1.2; Mathlib `Matrix.vecMul`.

**Checks.**

- For `a ↦ a b`, `b ↦ a`: `norm ((φ ^ k) (of a)) = Nat.fib (k + 2)` and
  `norm ((φ ^ k) (of b)) = Nat.fib (k + 1)`.
- For `a ↦ a b`, `b ↦ b⁻¹`, not a train track map: `φ ^ 2 = 1`, while the column sums of
  `M ^ k` grow linearly.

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

Write `M.perronRoot` for `λ`.

*Needs:* Mathlib `Matrix.IsIrreducible`, `Matrix.IsIrreducible.transpose`, `Matrix.charpoly`;
Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`,
`Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`.

**Checks.**

- `!![1, 1; 1, 0]`: `λ` is the golden ratio, with `v = ℓ = (λ, 1)`.
- `!![0, 1; 1, 0]` is irreducible with `λ = 1`; `!![1, 0; 1, 1]` is not irreducible.
- Integrality is needed for `1 ≤ λ`: `!![1/2]` is irreducible.

### 2.2 Growth of train track maps

For `φ.IsTrainTrack` with irreducible `M = φ.transitionMatrix` and `λ = M.perronRoot`, prove:
- there are `c, C > 0` with `c * λ ^ k ≤ FreeGroup.norm ((φ ^ k) (of a)) ≤ C * λ ^ k` for all
  `k` and `a`;
- `FreeGroup.norm ((φ ^ k) g) ≤ C * λ ^ k * FreeGroup.norm g` for all `g`;
- if `λ = 1` then every `φ (of a)` is a letter, `φ` is an automorphism and `φ ^ n = 1` for
  some `n ≥ 1`.

*Proof sketch.* With `ℓ` as in §2.1, `∑ i, ℓ i * (M ^ k) i a = λ ^ k * ℓ a`, and the entries of
`ℓ` lie between two positive constants.

*Needs:* §§1.3, 2.1.

**Checks.**

- For `a ↦ a b`, `b ↦ a`: the bounds hold with the Fibonacci numbers of §1.3.
- For `a ↦ b`, `b ↦ a⁻¹`: `λ = 1` and `φ ^ 4 = 1`.

### 2.3 The growth rate

Define `φ.growthRate : ℝ`, the limit of `(N k) ^ (1 / k)` for
`N k = max over a of FreeGroup.norm ((φ ^ k) (of a))`. Prove:
- the limit exists, as `N (j + k) ≤ N j * N k`;
- `FreeGroup.norm ((φ ^ k) g) ≤ N k * FreeGroup.norm g`;
- for `ψ : MulAut (FreeGroup α)`, the conjugate `ψ ∘ φ ∘ ψ⁻¹` has the growth rate of `φ`;
- `φ.growthRate ≤ ρ` for every `ρ > 0` that has a vector `v` with positive entries and
  `φ.transitionMatrix *ᵥ v ≤ ρ • v`; in particular `φ.growthRate ≤ M.perronRoot` when the
  transition matrix `M` is irreducible;
- if `φ.IsTrainTrack` and `M` is irreducible, then `φ.growthRate = M.perronRoot`; hence two
  train track bases for one automorphism, with irreducible matrices, give the same `λ`.

*Needs:* §§1.1, 2.2; Mathlib `Subadditive.tendsto_lim`, `MulAut`.

**Checks.**

- An inner automorphism has growth rate `1`: `N k ≤ 2 k * FreeGroup.norm w + 1` for
  conjugation by `w`.
- For `a ↦ b`, `b ↦ b a b⁻¹`: the matrix `!![0, 1; 1, 2]` is irreducible with
  `λ = 1 + Real.sqrt 2`, and the growth rate is `1`, since `φ ^ 2` is conjugation by `b a`. The
  inequality of the fourth item is strict, and `φ` is not a train track map in this basis.

### Dependencies

Layer 1; Mathlib `Matrix.IsIrreducible`, `Subadditive.tendsto_lim`; Tau Ceti
`Matrix.IsIrreducible.exists_mulVec_eq_smul`.

## Layer 3: examples

### 3.1 The example of the book

Let `φ` be the automorphism of `FreeGroup (Fin 3)`, with basis `a, b, c`, given by
`a ↦ a⁻¹ b`, `b ↦ c`, `c ↦ c a`, and let `ψ` be the automorphism `x ↦ c a`, `y ↦ b`, `z ↦ c`.
Prove (clayMargalit17, §6.3):
- `φ` is an automorphism, with inverse `a ↦ b⁻¹ c`, `b ↦ b⁻¹ c a`, `c ↦ b`;
- `φ` is not a train track map: `φ.subst` of the reduced word of `φ (of c)` is `c a a⁻¹ b`;
- `ψ⁻¹ ∘ φ ∘ ψ` is `x ↦ z y`, `y ↦ z`, `z ↦ x`, a train track map with irreducible transition
  matrix of characteristic polynomial `X³ − X − 1`;
- `φ.growthRate` is the real root of `X³ − X − 1`, which is less than the Perron–Frobenius
  eigenvalue of `φ.transitionMatrix`, the largest real root of `X³ − 2 X² + X − 1`;
- the inverse of `ψ⁻¹ ∘ φ ∘ ψ` is `x ↦ z`, `y ↦ y⁻¹ x`, `z ↦ y`, a train track map with
  characteristic polynomial `X³ − X² − 1`; so `φ⁻¹.growthRate` is its real root, and
  `φ.growthRate < φ⁻¹.growthRate`.

*Needs:* §§1.2, 2.3; Mathlib `FreeGroup.lift`, `Matrix.charpoly`.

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
- Polynomial growth is possible only for reducible matrices, by §2.2.

### Dependencies

Layers 1–2.

## Downstream consumers

- **AutomorphismsOfFreeGroups**: the growth rate is an invariant of conjugacy classes in
  `Aut(Fₙ)`; the theorem of Bestvina and Handel, that every irreducible outer automorphism has
  a train track representative on a graph, would be stated over the definitions of Layer 1
  extended to graphs.

## Scope and ownership

- **Owned here.** Substitutions and transition matrices of endomorphisms of free groups with a
  basis; directions, turns, legality and `IsTrainTrack` (Layer 1); the Perron–Frobenius
  eigenvalue of an irreducible integer matrix, the growth of train track maps and
  `growthRate` (Layer 2); the examples (Layer 3).
- **Supplied by Mathlib and Tau Ceti at the pin.** Free groups and reduced words; irreducible
  matrices; the Perron–Frobenius theorem.
- **Left to AutomorphismsOfFreeGroups.** Bases, Nielsen automorphisms, the map to `GL(n, ℤ)`.
- **Not in scope.** Topological representatives on graphs other than roses, and markings as
  homotopy equivalences; the theorem of Bestvina and Handel and its algorithm; irreducible and
  fully irreducible outer automorphisms; growth of conjugacy classes and invariance under
  inner automorphisms; relative train tracks and polynomial growth; laminations, outer space
  and the Lipschitz metric; automorphism groups of finite groups and of `ℤⁿ` (clayMargalit17,
  §6.1, Exercises 1–4); mapping tori.

## Exact supplier contracts

### From Mathlib

- `FreeGroup`, `FreeGroup.mk`, `FreeGroup.toWord`, `FreeGroup.norm`, `FreeGroup.invRev`,
  `FreeGroup.IsReduced`, `FreeGroup.lift`, `FreeGroup.of`.
- `Matrix.mulVec`, `Matrix.vecMul`, `Matrix.charpoly`; `Matrix.IsIrreducible`,
  `Matrix.IsIrreducible.transpose` (`Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`).
- `Subadditive.tendsto_lim`; `Sym2`; `MulAut`; `Monoid.End`.

### From Tau Ceti

- `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
  `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`,
  `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`).

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 6 (M. Clay, *Automorphisms of free
  groups*): §§6.2–6.3, Theorem 6.1.
- **bestvinaHandel92.** M. Bestvina and M. Handel, *Train tracks and automorphisms of free
  groups*, Ann. of Math. 135 (1992), 1–51.
- **bestvina11.** M. Bestvina, *A Bers-like proof of the existence of train tracks for free
  group automorphisms*, Fund. Math. 214 (2011), 1–12.
- **seneta06.** E. Seneta, *Non-negative Matrices and Markov Chains*, Springer (2006).
