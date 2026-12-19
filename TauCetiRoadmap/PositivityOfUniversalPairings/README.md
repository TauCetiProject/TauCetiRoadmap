# Roadmap: Positivity of universal pairings

**Summary.** Fix a closed `(n − 1)`-manifold `S` and let `Ṁ(S)` be the set of compact
`n`-manifolds with boundary identified with `S`, up to diffeomorphism relative to `S`. Gluing two
of them along `S`, the second with its orientation reversed, gives a closed `n`-manifold, and
extending sesquilinearly gives the *universal pairing* `M(S) × M(S) → M` on formal complex
combinations, with values in formal complex combinations of closed `n`-manifolds. It is
*positive* when it has no nonzero lightlike vectors. Every unitary topological quantum field
theory factors through the universal pairing, and a lightlike vector is a difference of manifolds
that no unitary theory can detect; so positivity says that unitary theories can in principle
separate any two manifolds with common boundary. Freedman, Kitaev, Nayak, Slingerland, Walker and
Wang posed the question dimension by dimension. This roadmap answers it in every dimension up to
four: positive in dimensions at most two and for labelled graphs, positive in dimension three for
oriented manifolds and every closed oriented surface (Calegari, Freedman and Walker), and not
positive in dimension four.

The headline theorems are these.

- *Diagonal dominance.* A pairing is positive as soon as some complexity on closed manifolds puts
  every off-diagonal gluing `A ∪_S B̄`, `A ≠ B`, strictly below one of the doubles `A ∪_S Ā`,
  `B ∪_S B̄` (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 2.3; Calegari–Freedman–Walker,
  Lemma 2.5). A lexicographic comparison lemma for multisets assembles such complexities from
  simpler ones, and replaces several case analyses of Calegari–Freedman–Walker that are incomplete
  as written.
- *Low dimensions.* The universal pairings of dimensions one and two are positive, oriented and
  unoriented, and so are the pairings of manifold–submanifold pairs in these dimensions
  (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 2.1 and Remark 2.4). The pairing of
  one-string tangles in the 3-ball is positive, by the unique factorization of knots, and so is the
  pairing of 3-manifolds along unions of 2-spheres (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang,
  Theorem 3.1).
- *Graphs.* The universal pairings of finite labelled graphs glued along cut points, with or
  without vertex symmetries, and along a subgraph of fully symmetric vertices, are positive
  (Calegari–Freedman–Walker, Theorems 6.6–6.9).
- *Theorem A.* For every closed oriented surface `S` the universal pairing of oriented 3-manifolds
  is positive (Calegari–Freedman–Walker, Theorem A). The proof builds a lexicographic complexity
  from the components, finite gauge theory partition functions, sphere systems, prime factors, the
  Seifert fibred and hyperbolic pieces of the JSJ decomposition and a tensor network assembled along
  the JSJ graph. The published argument fails at several steps, which this roadmap repairs: the
  prime terms do not see which primes share a component (two closed manifolds built from lens
  spaces defeat them), one subcase of the prime comparison is false, the Hantzsche–Wendt manifold
  is missing from the closed exceptions, the lexicographic step for the tensor complexity does not
  give the alternative that composes, a domination lemma is false without positivity of the
  dominated form, the tensor complexity is complex-valued, and the change of the gluing number
  under a fibre slip is misstated. The cusped case of the length-spectrum rigidity lemma, whose
  published proof treats every arc as orthogeodesic, is proved after adding a theta-function term
  for the cusp shapes. The published Seifert fibred complexity fails its Lemma Schema, and with it
  the published Theorem 3.20: two manifolds built from the same Seifert fibred piece with its
  frontier annuli paired differently glue to a manifold with fewer JSJ tori than either double, a
  failure of the proof and not of Theorem A. The roadmap replaces the torus counts by counts of JSJ
  tori by the types of their adjacent pieces and proves its Lemma Schema.
- *Hyperbolic gluing rigidity.* If `(A, S)` and `(B, S)` are pared acylindrical, the complexity
  made of minus the volume, the number of cusps, theta functions of the cusp shapes and the real
  length spectrum is strictly larger on one of the doubles `AA`, `BB` than on `AB`, unless
  `(A, S) = (B, S)` (Calegari–Freedman–Walker, Lemma 5.4 and Theorem 5.23, with the cusp terms
  added).
- *Dimension four.* The universal pairing of dimension four, oriented or unoriented, is not
  positive: the two halves of a cork, glued to the rest of an exotic pair of simply connected
  4-manifolds, differ by a nonzero lightlike vector. Consequently unitary TQFTs do not distinguish
  smooth simply connected 4-manifolds related by an orientation-preserving homotopy equivalence,
  nor 4-manifolds related by an oriented s-cobordism (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang,
  Theorems 4.1 and 4.2, with the orientation hypotheses that their statements omit).

Calegari–Freedman–Walker's unoriented three-dimensional theorem is not proved here: the published
sketch fails at the step that recovers the covering involution, and no complete argument is known.
The roadmap proves the reductions and records the counterexample to that step.

The roadmap sits at the end of the family of 3-manifold roadmaps that also leads to Agol's virtual
Haken theorem. TopologicalQuantumFieldTheories supplies the bordism categories, unitary TQFTs and
the finite gauge theories; SphereSystemsInThreeManifolds the sum graphs of sphere systems;
CharacteristicSubmanifoldsOfThreeManifolds and SeifertFiberedSpaces the relative characteristic
submanifold and the mapping classes of Seifert pieces; GeometricConvergenceOfHyperbolicManifolds
and ScalarCurvatureAndHyperbolicVolume the real length spectrum and the volume inequality for
gluings; FourManifolds and TopologicalManifolds the four-dimensional input.

Layer 1 is the abstract theory: gluing data, diagonal dominance, the lexicographic comparison
lemma and free commutative monoids with an involution. Layer 2 instantiates it for manifolds and
unitary TQFTs, Layer 3 treats dimensions at most two, knots and spheres, and Layer 4 labelled
graphs. Layers 5–12 build the complexity of Theorem A term by term: connectivity and finite gauge
theories, sphere systems, prime factors, Seifert pieces, hyperbolic pieces, piece tensors, fibre
slips and the final assembly. Layer 13 is the unoriented three-dimensional pairing as far as it
is proved, and Layer 14 is dimension four.

## Conventions

1. **Manifolds and bounded manifolds.** Manifolds are smooth, compact and follow the conventions of
   TopologicalQuantumFieldTheories: for a closed `(n − 1)`-manifold `S`, an element of `Ṁ_n(S)`
   is a morphism `A : ∅ → S` of the bordism category `Bord_n^SO` (oriented) or `Bord_n^O`
   (unoriented) of TopologicalQuantumFieldTheories §1.4, that is, a compact `n`-manifold with an
   embedding of `S` onto its boundary, up to diffeomorphism relative to `S`. We write `(A, S)`
   for it and `Ṁ_n = Ṁ_n(∅)` for closed manifolds. When `n = 3` the subscript is dropped.
2. **Gluing.** For `A, B ∈ Ṁ_n(S)`, `AB̄ = A ∪_S B̄` is `A ≫ B†` (TopologicalQuantumFieldTheories,
   Conventions, inner products), and we abbreviate it `AB` when the reversal is clear, so that
   `AA` and `BB` are the doubles. `M̄` is `M` with the opposite orientation. In the unoriented case
   `M̄ = M`.
3. **The universal pairing.** `M_n(S) = ℂ[Ṁ_n(S)]` is the space of finitely supported functions
   `Ṁ_n(S) → ℂ` (Mathlib `Finsupp`), and
   `⟨v, w⟩_S = Σ_{A,B} conj(v_A) w_B [B ∪_S Ā] ∈ M_n = ℂ[Ṁ_n]`, conjugate-linear in the first
   argument as in Mathlib. Calegari–Freedman–Walker's Definition 2.2 is linear in the first
   argument; it equals `⟨w, v⟩_S` here, and the two have the same lightlike vectors. With
   TopologicalQuantumFieldTheories' convention `Z(A ∪_S B̄) = ⟨Z(B), Z(A)⟩`, a TQFT extended
   linearly satisfies `Z(⟨v, w⟩_S) = ⟨Z(v), Z(w)⟩`. The unoriented pairing is sesquilinear in the
   same way; for real coefficients it is the bilinear pairing of
   Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Remark 2.4.
4. **Complexities.** A complexity is a function from closed manifolds to a linearly ordered set.
   Lexicographic tuples of different lengths are compared after padding the shorter with `−∞`
   (Calegari–Freedman–Walker, Convention 3.10): Mathlib's lexicographic order on `List`, in which
   a proper prefix is smaller. For a multiset `X` of values, `desc X` is its nonincreasing list.
   A complexity `c` *satisfies the Lemma Schema* with criterion `C` on a class of pairs when for
   every pair either `c(AB) < max(c(AA), c(BB))`, or the three values agree and `(A, S)`, `(B, S)`
   are indistinguishable by `C`.
5. **3-manifolds.** Prime, irreducible, incompressible, Haken and the JSJ decomposition are those
   of GeometricTopology §§8.1–8.5. `Ṗ` is the set of closed connected oriented irreducible
   3-manifolds other than `S³`, up to orientation-preserving diffeomorphism, with the involution
   `ι(M) = M̄`, and `|Ṗ|` its set of orbits.
6. **Surfaces of finite type and pared pairs.** For the hyperbolic layer `S` may be the interior of
   a compact surface, and `(A, S)` is then a pared pair in the sense of
   ScalarCurvatureAndHyperbolicVolume, Conventions 10, with `S` the horizontal boundary: the
   finite-type form of `Ṁ(S)` that Calegari–Freedman–Walker use in §§4–6.
7. **The relative characteristic submanifold.** For `(A, S)` with `A` irreducible and `S`
   incompressible, `A_F`, `A_I`, `A_C` and `A_S = A_F ∪ A_I` are the pieces of the submanifold
   `Σ_CFW` of CharacteristicSubmanifoldsOfThreeManifolds §6.4 (Calegari–Freedman–Walker,
   Remark 4.21), unique up to isotopy. Calegari–Freedman–Walker's Definition 4.4, which
   characterizes it by a minimal number of frontier components, is false as stated
   (CharacteristicSubmanifoldsOfThreeManifolds §6.4, Checks) and is not used.
8. **Proofs not in the literature.** Steps of this roadmap that are not in a published source are
   marked *(proof not in the literature)* where they occur.

## Layer 1: abstract universal pairings

### 1.1 Gluing data and the universal pairing

Define *gluing data* (`GluingData`) as types `X` (bounded objects) and `Y` (closed objects), a
map `glue : X → X → Y`, `glue(a, b) = A ∪_S B̄`, and an involution `rev` of `Y` with
`glue(b, a) = rev(glue(a, b))`. Define the universal pairing (`GluingData.pairing`) on
`ℂ[X] = X →₀ ℂ` by `⟨v, w⟩ = Σ conj(v_a) w_b [glue(b, a)] ∈ ℂ[Y]` and call it *positive*
(`GluingData.IsPositive`) when `⟨v, v⟩ = 0` only for `v = 0`; a *lightlike vector* is a nonzero
`v` with `⟨v, v⟩ = 0`. Prove:

- `⟨w, v⟩ = rev_*(conj ⟨v, w⟩)`, where `rev_*` is the map induced on `ℂ[Y]` and `conj` conjugates
  coefficients; so `⟨v, v⟩` is fixed by `rev_* ∘ conj`;
- if gluing data `D'` maps to `D` by an injection `X' → X` and a map `Y' → Y` commuting with `glue`,
  then positivity of `D` implies positivity of `D'` (`GluingData.IsPositive.comap`).

*Needs:* Mathlib `Finsupp`.

**Checks.**
- *Lightlike vectors exist without positivity.* For `X = {a, b}`, `Y = {y₀, y₁}`, `rev = id`,
  `glue(a, a) = glue(b, b) = y₀` and `glue(a, b) = glue(b, a) = y₁`, the vector `a − b` has
  `⟨a − b, a − b⟩ = 2y₀ − 2y₁ ≠ 0`, while if also `y₁ = y₀` it is lightlike: two distinct
  objects whose three gluings coincide.
- *The conjugation is needed.* With a bilinear pairing the coefficient of a double
  `y = glue(a, a) = glue(b, b)` in the square of `a + i b` is `1 + i² = 0`, so the top-coefficient
  argument for positivity fails; with the sesquilinear pairing it is `|1|² + |i|² = 2`.

### 1.2 Diagonal dominance

A complexity `c : Y → O` into a partial order is *diagonally dominant*
(`GluingData.IsDiagonallyDominant`) when for all `a ≠ b`, `c(glue(a, b)) < c(glue(a, a))` or
`c(glue(a, b)) < c(glue(b, b))`. Prove that diagonal dominance implies positivity
(`GluingData.isPositive_of_isDiagonallyDominant`; Freedman–Kitaev–Nayak–Slingerland–Walker–Wang,
Lemma 2.3; Calegari–Freedman–Walker, Lemma 2.5): for `v ≠ 0`, choose a maximal value `m` of `c`
among the gluings `glue(a, b)` with `a, b` in the support of `v`; every gluing with value `m` is a
double, and the coefficient of a double `y` with `c(y) = m` in `⟨v, v⟩` is `Σ |v_a|²` over the `a`
with `glue(a, a) = y`, which is positive.

Freedman–Kitaev–Nayak–Slingerland–Walker–Wang state the lemma for a partially ordered target with
the conclusion `c(MN̄) < max(c(MM̄), c(NN̄))`; with "less than one of the two" in place of the
maximum, as here, the partial order is enough.

*Needs:* §1.1.

**Checks.**
- *Equal doubles.* Diagonal dominance does not ask the doubles to differ: in §1.1's first Check
  with `y₁ ≠ y₀`, `c(y₀) = 1`, `c(y₁) = 0` is diagonally dominant although `glue(a, a) =
  glue(b, b)`, and the coefficient of `y₀` in `⟨v, v⟩` is `|v_a|² + |v_b|²`.
- *Non-strict inequality fails.* With `y₁ = y₀` the constant complexity satisfies the weak
  inequality and `a − b` is lightlike.

### 1.3 The lexicographic comparison lemma

Prove (`desc_lt_max`), for a linear order `α`, multisets `R_A, R_B` in `α` and, for a finite index
set `J`, values `a_j, b_j, c_j ∈ α` such that for each `j` either `c_j < max(a_j, b_j)` or
`a_j = b_j = c_j`:

`desc(R_A + R_B + {c_j}) < max(desc(2R_A + {a_j}), desc(2R_B + {b_j}))`

unless `R_A = R_B` and `a_j = b_j = c_j` for every `j`, in which case the three lists are equal.
Route: let `t` be the largest value occurring on the right; `c_j = t` forces `a_j = b_j = t`, so
the number of occurrences of `t` on the left is at most the average of the numbers on the right,
with equality only if `R_A` and `R_B` contain `t` equally often and the indices with `a_j = t`,
`b_j = t`, `c_j = t` coincide; if strict, the left list is below the right list with more `t`s;
otherwise remove the occurrences of `t` and those indices, and induct. *(Proof not in the
literature; it replaces the case analyses of Calegari–Freedman–Walker's Theorem 3.27, Claim, and
of the free-factor step after it.)*

Two special cases are used by name: the *averaging lemma* (`desc_lt_max_of_add_eq`: if
`X + Y = Z + Z` as multisets and `X ≠ Y` then `desc Z < max(desc X, desc Y)`: write
`X = K + 2R_A`, `Y = K + 2R_B` with `R_A`, `R_B` disjoint, so that `Z = K + R_A + R_B`, and put
the elements of `K` into `J` with `a_j = b_j = c_j`), and the *pair lemma* (`R_A`, `R_B` empty).
Deduce the *composition of Lemma Schemas*: if `c₁` satisfies the Lemma Schema with criterion `C₁`
on a class of pairs, and `c₂` does on the pairs indistinguishable by `C₁`, then the lexicographic
pair `(c₁, c₂)` satisfies it with the conjunction of the criteria; a complexity whose final
criterion is equality in `Ṁ(S)` is diagonally dominant.

*Needs:* Mathlib `Multiset.sort`, `List.Lex`, the lexicographic linear order on `List`.

**Checks.**
- *Sorting does not lose the strictness.* With `J = {1, 2}`, `a = (5, 1)`, `b = (1, 5)`,
  `c = (4, 4)`: the lists `desc{5, 1} = desc{1, 5} = (5, 1)` are equal, and `(4, 4) < (5, 1)`.
- *The weak alternative does not compose.* For pairs with values `(5, 5)`, `(5, 1)`, `(3, 10)` on
  `AB`, `AA`, `BB`, each coordinate satisfies `c(AB) ≤ max(c(AA), c(BB))`, strictly in the second,
  yet `(5, 5)` is lexicographically above both `(5, 1)` and `(3, 10)`. In the first coordinate
  `AB` attains the maximum without the three values agreeing; the alternative "strictly less, or
  all three equal" is what composes.
- *The averaging lemma needs `X ≠ Y`.* For `X = Y = Z` the three lists agree.

### 1.4 Free commutative monoids with an involution

Let `P` be a set with an involution `σ`, and give the free commutative monoid `ℕ[P]` (`Multiset P`)
the gluing `glue(a, b) = a + σ(b)` and reversal `σ` (`multisetGluingData`). Prove that its universal
pairing, the sesquilinear pairing `⟨v, w⟩ = w · σ(v̄)` on the polynomial ring `ℂ[P]`, with `v̄` the
coefficientwise conjugate, is positive (`isPositive_multisetGluingData`;
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 3.2).
Route: for an orbit `o` of `σ` and a monomial `a`, let `s_o(a)` be the total exponent of `a` on `o`
and `δ_o(a) = 0` if `o = {p}`, and `δ_o(a) = −|a_p − a_{σp}|` if `o = {p, σp}` with `p ≠ σp`; the
complexity `desc{(s_o, δ_o) : o}`, over the orbits meeting the support of the monomial (`P` may be
infinite), is diagonally dominant by the pair lemma of §1.3, since on each orbit `(s_o, δ_o)(a +
σb)` is below the larger of the values on `a + σa` and `b + σb` unless `a` and `b` agree on `o`.

Freedman–Kitaev–Nayak–Slingerland–Walker–Wang use the pair `(s_o, min(a_p, a_{σp}))`; this is the
same order on the doubles, where `δ_o = 0`.

*Needs:* §§1.2–1.3; Mathlib `Multiset`, `MvPolynomial`.

**Checks.**
- *A self-paired generator.* For `P = {p}`, `σ = id`, `⟨p − 1, p − 1⟩ = p² − 2p + 1 ≠ 0`.
- *An exchanged pair.* For `P = {p, q}`, `σ` the swap, `v = p − q` has
  `⟨v, v⟩ = pq − p² − q² + pq = 2pq − p² − q²`; the top-complexity terms are the doubles `pq`.

## Layer 2: manifold pairings

### 2.1 The universal pairings of manifolds

Instantiate §1.1 for the bordism categories of TopologicalQuantumFieldTheories §1.4: for a closed
`(n − 1)`-manifold `S`, `X = Ṁ_n(S)`, `Y = Ṁ_n`, `glue(A, B) = A ≫ B†`, `rev(M) = M̄` (oriented)
or `rev = id` (unoriented). Prove `(A ≫ B†)‾ = B ≫ A†` from the definition of the dagger, so that
this is gluing data. State the variants used below in the same form:

- *pairs*: `Ṁ^{n,k}(S, L)` of pairs `(A, K)` of an `n`-manifold and a properly embedded
  `k`-submanifold with boundary `(S, L)`, glued along `(S, L)`, and the tangle pairing
  `ℑ^{n,k}_L` in which `A` is the ball `Bⁿ` (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, §1,
  equations (4) and (5));
- *finite type*: for `n = 3` and a surface `S` of finite type, pared pairs (Conventions 6).

Prove: `Ṁ_n(∅)` is the free commutative monoid on connected closed `n`-manifolds under disjoint
union, so `M_n` is its monoid algebra; and `S ↦ Ṁ_n(S)` is functorial under diffeomorphisms of
`S`, which act on `M_n(S)` by isometries of the pairing.

*Needs:* §1.1; TopologicalQuantumFieldTheories §1.4.

**Checks.**
- *Orientation enters.* In `Ṁ_4(∅)`, `ℂP²` and `ℂP²‾` are distinct (their signatures are `1`
  and `−1`), although they have the same underlying manifold.
- *The empty boundary.* For `S = ∅` the pairing is `⟨v, w⟩ = (Σ conj(v_A) [Ā]) · (Σ w_B [B])`
  in the monoid algebra.

### 2.2 Unitary TQFTs and lightlike vectors

Prove: for an oriented or unoriented unitary TQFT `Z` over `ℂ` in the sense of
TopologicalQuantumFieldTheories §3.1, and `v ∈ M_n(S)` with `⟨v, v⟩_S = 0`, `Z(v) = Σ v_A Z(A) = 0`
in `Z(S)`. Route: apply `Z` to `⟨v, v⟩_S` and use Conventions 3: `0 = Z(⟨v, v⟩_S) = ‖Z(v)‖²`;
equivalently the Gram form of TopologicalQuantumFieldTheories §3.2. Deduce: if `v = A − B` is
lightlike then `Z(A) = Z(B)` and `Z(C ∪_S A) = Z(C ∪_S B)` for every `C` with boundary `S̄`, so no
unitary TQFT distinguishes closed manifolds that differ by replacing `A` with `B`.

*Needs:* §2.1; TopologicalQuantumFieldTheories §§3.1, 3.2.

**Checks.**
- *Unitarity is used.* For the two-dimensional theory of the Frobenius algebra `ℝ` with
  `ε(1) = −1` (Hermitian, not unitary; TopologicalQuantumFieldTheories §3.1, Checks), the vector
  `D²` has `Z(⟨D², D²⟩) = Z(S²) = −1`, so the norm identity fails.

## Layer 3: dimensions at most two, and knots

### 3.1 Dimensions one and two

Prove that the universal pairings `Ṁ_n(S)` for `n ∈ {1, 2}` and the pair pairings `Ṁ^{n,k}` for
`k < n ≤ 2` are positive, oriented and unoriented
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 2.1 and Remark 2.4; dimension zero is the
monoid algebra of finite sets, positive by §1.4). Route, by diagonal dominance:

- `n = 1`: for `M` a compact 1-manifold, `c(M)` is its number of components; with `S` of `2j`
  points and no closed components, `AA` and `BB` have `j` circles and `AB` fewer unless `A` and
  `B` pair the points identically; closed components are handled by the averaging lemma (§1.3),
  `AB` having the closed components of `A` and of `B̄`;
- `n = 2`, oriented: `c(M) = (number of components, −χ(M), desc{−χ(M_i)})`; if `A` and `B`
  induce different partitions of the components of `S` then `AB` has fewer components than a
  double, else the components are paired and the pair lemma of §1.3 applies to the Euler
  characteristics of paired components, closed components entering through `R_A`, `R_B`;
- `n = 2`, unoriented: `c(M) = (number of components, −χ(M), desc{(−χ(M_i), o(M_i))})` with
  `o(M_i) = 1` if `M_i` is orientable and `0` otherwise. A glued component `A_i ∪ B_i` is
  orientable only if `A_i` and `B_i` are orientable and induce the same pattern of boundary
  orientations on the components of `S` they meet (up to a global sign), so `o` satisfies the
  alternative of the pair lemma; when all terms agree, paired components have equal `χ`, equal
  orientability and, in the orientable case, the same boundary orientation pattern, and the
  classification of compact surfaces (GeometricTopology §1.7) gives `A ≅ B` relative to `S`: in
  the orientable case by the matching pattern, in the nonorientable case because every
  diffeomorphism of the boundary extends over a nonorientable surface;
- pairs: `c(A, K) = (c(A), c(K), c(A ∖ K))` with the complexities above
  (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, end of the proof of Theorem 2.1), using that a
  compact surface with a properly embedded 1-manifold is determined rel boundary by the
  combinatorics of its complement.

*Needs:* §§1.2–1.4, 2.1; GeometricTopology §1.7.

**Checks.**
- *Pairing of discs.* For `S = S¹` and `A = D²`, `B` the punctured torus, `AA = S²`, `BB` the
  closed genus-two surface, `AB` the torus, with complexities `(1, −2, …)`, `(1, 2, …)`,
  `(1, 0, …)`: `AB` is strictly between.
- *Partitions.* For `S = S¹ ⊔ S¹`, `A` two discs and `B` an annulus, `AA` is two spheres, `BB` a
  torus and `AB` one sphere: one component against two.
- *Orientability is needed.* For `S = S¹`, `A` the punctured torus and `B` the punctured Klein
  bottle, both with `χ = −1`, `AA` is the closed genus-two surface and `BB = K # K` and
  `AB = T² # K` are both `#₄ ℝP²`, so the complexity without `o` is `(1, 2, (2))` on all three;
  with `o`, `AA` has `(2, 1)` against `(2, 0)` for `AB`.

### 3.2 Knots, spheres and closed 3-manifolds

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 3.1, the knot case): the tangle
pairing `ℑ^{3,1}_{2}` of oriented one-string tangles in `B³` with two boundary points of opposite
signs is positive. Route: closing a one-string tangle identifies `ℑ^{3,1}_{2}` with oriented knot
types, the gluing `T ∪ T̄'` with `K # ρ(K')` for `ρ` the reflection of knot types (mirror image
composed with reversal, an involution of prime knots), and the knot monoid with the free
commutative monoid on oriented prime knot types (GeometricTopology §4.9); conclude by §1.4.

Prove also: for `S = ∅` the pairing of closed oriented 3-manifolds is positive, by §1.4 applied
to the free commutative monoid on connected closed oriented 3-manifolds (§2.1) with the involution
`M ↦ M̄`.

Prove the sphere case of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Theorem 3.1: for `S` a
disjoint union of 2-spheres the pairing of oriented 3-manifolds is positive. It is not a
polynomial ring with involution, as that paper asserts: gluing along several spheres creates
`S¹ × S²` summands. Route: for a closed connected oriented 3-manifold `N` let `Π(N)` be the
multiset of its prime summands other than `S³` (GeometricTopology §8.2, Kneser–Milnor), and
`κ(N)` the complexity of §1.4 of `Π(N)` in the free commutative monoid on oriented primes with the
involution `P ↦ P̄`; use `(c₀(M), desc{κ(M_i)}, κ'(M))` over the components `M_i`, with `c₀`
the number of components and `κ'` the complexity of §1.4 for the free commutative monoid of closed
connected oriented 3-manifolds under disjoint union, with the involution `N ↦ N̄`. The number of
components satisfies the Lemma Schema with the connectivity partition `π₀(S) → π₀(A)` as
criterion (the join of two partitions is coarser than either, strictly unless they agree, and the
closed components enter by the averaging lemma of §1.3). When the partitions agree, cap each
sphere of `S` by a ball: a component `A_p` meeting the block `p` of the partition becomes a
closed `Â_p`, and the corresponding component of `AB` is `Â_p # B̂_p‾ # (|p| − 1)(S¹ × S²)`,
whose `Π` is `Π(Â_p) + Π(B̂_p)‾` plus `|p| − 1` copies of the amphichiral `S¹ × S²`, a term
common to `AB` and the two doubles. So §1.4 on each block, and the lexicographic comparison lemma
over the blocks with the closed components as free terms, give the second term with equality only
if `Π(Â_p) = Π(B̂_p)` for every block, and the third term with equality only if the closed
components of `A` and `B` agree with orientation. Equality of all terms gives `Â_p ≅ B̂_p`; `A_p`
is `Â_p` with `|p|` balls removed, unique up to diffeomorphism relative to the boundary spheres by
the disc theorem and the transitivity of orientation-preserving diffeomorphisms on embedded balls,
so `A = B`.

*Needs:* §§1.3, 1.4, 2.1; GeometricTopology §§4.9, 8.1, 8.2.

**Checks.**
- *Chiral prime knots.* The trefoil is not isotopic to its mirror image, so the orbit of the
  right-handed trefoil under `ρ` has two elements; the figure-eight knot is fixed by `ρ`.
- *Unknot.* The trivial tangle is the unit, and its double is the unknot.

## Layer 4: graph pairings

### 4.1 Graph tensor TQFTs and the genericity lemma

Define, after Calegari–Freedman–Walker §6.2: finite graphs whose vertices carry labels from a
countable set, each label fixing the valence and a *symmetry group*, a subgroup of the
permutations of the edges at the vertex (*ordinary* graphs: one label per valence, with the full
symmetric group; *asymmetric*: trivial groups); *cut edges*, ending at univalent *cut points*;
for a finite ordered set `C`, the set `Ṅ_C` of graphs with cut points identified with `C`, up to
isomorphisms preserving labels, inducing permutations at each vertex in its symmetry group, and
equal to the identity on `C`; and the gluing `Ṅ_C × Ṅ_C → Ṅ_∅` along `C`, the reversal being the
identity. Define a *graph tensor TQFT* (Calegari–Freedman–Walker, Definition 6.2): a real inner
product space `V` with an orthonormal basis, for each label of valence `k` a tensor
`T_α ∈ V^{⊗k}` invariant under the symmetry group of the label, and `Z(Γ) ∈ V^{⊗C}` the
contraction of the vertex tensors along the edges. Prove the gluing formula
`Z(A ∪_C B) = ⟨Z(A), Z(B)⟩` in `V^{⊗C}`, and the genericity lemma (Calegari–Freedman–Walker, Lemma
6.5 and the proofs of Theorems 6.7–6.8): if `dim V` is at least the number of edges of `A` and of
`B`, and the entries of the unsymmetrized vertex tensors are algebraically independent over `ℚ`,
with `T_α` the symmetrization of its unsymmetrized tensor over the symmetry group, then
`Z(A) = Z(B)` in `V^{⊗C}` implies `A ≅ B` in `Ṅ_C`. Route: `Z(A)`, as a polynomial in the
entries, contains a monomial in which each basis index occurs at most twice, from which the
adjacency of `A` relative to `C` is read off up to the vertex symmetries.

*Needs:* §1.1; Mathlib `TensorProduct`, `AlgebraicIndependent`.

**Checks.**
- *Theta and dumbbell.* The theta graph and the dumbbell (two loops joined by an edge) are
  distinct trivalent graphs with two vertices; for a generic symmetric `T ∈ V^{⊗3}` with
  `dim V ≥ 2` their contractions differ (Calegari–Freedman–Walker, Example 6.3). At `dim V = 1`
  every closed graph with the same vertex labels has the same value, so one dimension cannot
  separate graphs.

### 4.2 Sylvester's criterion and extravagant weights

Prove Sylvester's criterion (Calegari–Freedman–Walker, Lemma 6.10) over an ordered field `K`: a
symmetric matrix over `K` is positive definite if and only if all its leading principal minors
are positive. Route: induction on the size with the Schur complement (Mathlib
`Matrix.PosSemidef.fromBlocks₁₁`, `Matrix.det_fromBlocks₁₁`) and `Matrix.PosDef.det_pos`, or the
`LDLᵀ` decomposition, which uses only the field operations and the order. Prove the estimate used
with it: an `n × n` symmetric matrix with positive diagonal and `|M_ij| < √(M_ii M_jj)/n!` for
`i ≠ j` has every leading principal minor within a factor `(1 ± 1/2)` of the product of its
diagonal entries, hence is positive definite.

*Needs:* Mathlib `Matrix.PosDef`, `Matrix.PosSemidef.fromBlocks₁₁`, `Matrix.PosDef.det_pos`,
`Matrix.det_fromBlocks₁₁`.

**Checks.**
- *The bound is needed.* `[[1, 2], [2, 1]]` has positive diagonal and determinant `−3`.

### 4.3 Positivity along cut points

Prove that the universal pairings of `Ṅ_C` along cut points are positive for ordinary graphs, for
asymmetric graphs and for vertices with symmetry groups (Calegari–Freedman–Walker, Theorems
6.6–6.8). Route: for each `i ≥ 1` fix `V_i` of dimension `i` and a graph tensor TQFT `Z_i`
of §4.1 with real, algebraically independent unsymmetrized entries, the entries for different `i`
independent as well, and put `Z(Γ) = (Z_i(Γ))_{i ≥ 1}` for closed `Γ`, a real lexicographic tuple.
By the gluing formula and the Cauchy–Schwarz inequality,
`Z_i(AB) = ⟨Z_i(A), Z_i(B)⟩ ≤ ‖Z_i(A)‖‖Z_i(B)‖ ≤ max(Z_i(AA), Z_i(BB))`, with equality only if
`Z_i(A) = Z_i(B)`, in which case the three values agree. So at the first `i` with
`Z_i(A) ≠ Z_i(B)` the tuple of `AB` is strictly below, and such an `i` exists for `A ≇ B` by the
genericity lemma, any `i` at least the numbers of edges serving. With complex tensors `Z_i(AB)` is
not real and the tuple is not a complexity; the tensors are real.

*Needs:* §§1.2, 1.3, 4.1.

**Checks.**
- *Symmetry must be matched.* A vertex label with an order-two symmetry exchanging two cut points
  of a graph `Γ` makes `Γ` equal to its relabelling; a tensor without that symmetry would give
  `Z` that is not a function on isomorphism classes.

### 4.4 Positivity along a subgraph

Define the setting of Calegari–Freedman–Walker's Theorem 6.9: all vertex labels fully symmetric;
a finite graph `H` whose cut points are partitioned into *upper* and *lower* ones, each set
identified with `C`, with an automorphism `ι` of order two exchanging the upper and lower cut
points and fixing every vertex and every non-cut edge of `H`; the *permissible permutations* of
`C`, those that extend to an automorphism of `H` fixing every vertex and every non-cut edge; the
set `Ṅ_C^H` of graphs with cut points identified with `C`, up to label-preserving isomorphisms
inducing a permissible permutation of `C`; and the closed graph `AHB` obtained by gluing `A` to
the upper and `B` to the lower cut points of `H`. Prove that the pairing `(A, B) ↦ AHB` is
positive (Calegari–Freedman–Walker, Theorem 6.9). Route:

- the permissible permutations act on `V_i^{⊗C}`; let `Inv_i ⊆ V_i^{⊗C}` be the invariant subspace,
  which contains every `Z_i(A)`, and read `Z_i(H)` as an operator from the lower to the upper
  cut points, symmetric through `ι`;
- choose the vertex tensors so that `Z_i(H)` is positive definite on `Inv_i`: for a vertex of `H`
  with `k` upper and `k` lower cut edges exchanged by `ι` and `n − 2k` horizontal edges, the
  tensor contracted with vectors from the nonnegative cone `V_i^+` on the horizontal edges is a
  positive operator from the lower to the upper symmetric power `S^k V_i` (Calegari–Freedman–Walker,
  (6.2.1)), obtained from entries weighting coincidences of indices extravagantly ((6.2.2)) and
  verified by §4.2; contracting such vertex operators along the horizontal edges of `H` gives a sum,
  over basis inputs on the horizontal edges, of tensor products of positive operators, hence a
  positive operator; positive definiteness is open, so the tensors may then be perturbed to have
  algebraically independent entries;
- on all of `V_i^{⊗C}` positive definiteness fails: a fully symmetric vertex tensor has equal rows
  for permuted indices, so `Z_i(H)` is singular off `Inv_i`;
- writing `Z_i(H) = U†U` with `U` injective on `Inv_i`, the Cauchy–Schwarz argument of §4.3 gives
  `Z_i(AHB) < max(Z_i(AHA), Z_i(BHB))` unless `Z_i(A) = Z_i(B)`, and the genericity lemma, with
  the symmetrized partition functions compared up to permissible permutations of the cut edges,
  gives `A ≅ B` in `Ṅ_C^H` when this holds for all `i`.

*Needs:* §§1.2, 1.3, 4.1–4.3.

**Checks.**
- *Permissible permutations depend on `H`.* If two upper cut points of `H` emanate from one vertex,
  exchanging them is permissible and `Inv_i` contains `S²(V_i)` in the corresponding factor; if they
  emanate from different vertices it is not.

## Layer 5: connectivity and finite gauge theories

### 5.1 The complexity `c₀`

Define `c₀(M)` as the number of components of a closed 3-manifold and the criterion `C₀`
(Calegari–Freedman–Walker, Definitions 3.1–3.2): the *connectivity partition* of `(A, S)`, the
map `π₀(S) → π₀(A)` together with the number of closed components of `A`. Prove the Lemma Schema
for `c₀` (Calegari–Freedman–Walker, Lemma 3.3): the number of components of `AB` is that of the
components meeting `S`, determined by the join of the two partitions of `π₀(S)`, plus the closed
components of `A` and of `B`; the join is coarser than either partition, strictly unless the
partitions agree, and the closed components enter by the averaging lemma of §1.3.

*Needs:* §§1.3, 2.1.

**Checks.**
- *Partitions.* For `S = S² ⊔ S²`, `A` two balls and `B = S² × [0, 1]`, `AA = S³ ⊔ S³` has two
  components, `BB = S² × S¹` one, `AB = S³` one.

### 5.2 The complexity `c₁`

Fix an enumeration `F₁, F₂, …` of the finite groups up to isomorphism and let `Z_k` be the real
untwisted Dijkgraaf–Witten theory of `F_k` (TopologicalQuantumFieldTheories §8.4). Define
`c₁(M) = (Z₁(M), Z₂(M), …)`, an infinite lexicographic tuple of reals
(Calegari–Freedman–Walker, Definition 3.4), and the criterion `C₁`: the *compression set* of
`(A, S)`, the isotopy classes of simple closed curves in `S` bounding embedded discs in `A`
(Definition 3.5). Prove the Lemma Schema for `c₁` on pairs indistinguishable by `C₀`
(Calegari–Freedman–Walker, Lemma 3.8):

- for each `k`, either `Z_k(AB) < max(Z_k(AA), Z_k(BB))` or `Z_k(A) = Z_k(B)` and the three
  values agree (TopologicalQuantumFieldTheories §3.2, third item);
- if an essential simple closed curve `γ ⊂ S` bounds a disc in `A` but not in `B`, some `k` has
  `Z_k(A) ≠ Z_k(B)` (TopologicalQuantumFieldTheories §11.1, three-dimensional form);
- hence, at the first `k` with `Z_k(A) ≠ Z_k(B)` the tuple is strictly below, and otherwise the
  compression sets agree; inessential curves bound discs on both sides.

Calegari–Freedman–Walker's Claim in the proof of Lemma 3.8 obtains the finite quotient from Hempel's
theorem for the Haken prime factor of `B` carrying `γ`; that suffices, since the fundamental group
of the component of `B` containing `γ`, a free product, retracts onto that factor, and the residual
finiteness of compact 3-manifold groups (GeometrizationAndItsConsequences §7.4, through
TopologicalQuantumFieldTheories §11.1) supplies Hempel's theorem. Their bundle `β` is "extended as a
product" from the component `S'` of `S` through `γ` to all of `S`; that extension need not extend
over `B`, since other components of `S` in the component `B'` of `B` carry the restriction of `θ`,
not the trivial bundle. The local system to use is the restriction to `S` of the local system of `θ`
on `B'`, trivial on the other components of `B`, as in TopologicalQuantumFieldTheories §11.1.

*Needs:* §§1.3, 5.1; TopologicalQuantumFieldTheories §§3.2, 8.4, 11.1;
GeometrizationAndItsConsequences §7.4.

**Checks.**
- *A solid torus and its complement.* For `S = T²`, `A` the solid torus with meridian `μ` and `B`
  the solid torus with meridian a longitude `λ`, `AA = S¹ × S²`, `BB = S¹ × S²`, `AB = S³`; for
  `F = ℤ/2`, `Z(S¹ × S²) = |Hom(ℤ, ℤ/2)|/2 = 1` and `Z(S³) = 1/2`.

## Layer 6: sphere systems

### 6.1 The complexity `c₂`

For a closed 3-manifold `M` let `r(M)` be its number of irreducible prime summands other than `S³`
and `s(M)` its number of `S¹ × S²` summands, `c₂'(M) = (r(M), s(M))` and
`c₂(M) = (c₂'(M), desc{c₂'(M_i)})` over the components `M_i` (Calegari–Freedman–Walker,
Definition 3.9). The criterion `C₂` asks for adequate sphere and disc systems `D_A`, `D_B` with
isomorphic relative sum graphs matching the half edges (SphereSystemsInThreeManifolds §2.4;
Calegari–Freedman–Walker, Definition 3.15). Prove the Lemma Schema for `c₂` on pairs
indistinguishable by `C₀` and `C₁` (Calegari–Freedman–Walker, Lemma 3.18), with its Claim:

- *matching discs*: by `C₁`, `D_A` and `D_B` may be chosen with disc components having the same
  boundary curves in `S`;
- *thin half vertices*: an irreducible half label with a sphere boundary component is `B³`, and a
  boundary component of a half label is a sphere exactly when the corresponding piece of `S` is
  planar; so thin half vertices of `G(D_A)` and `G(D_B)` correspond bijectively through the
  planar pieces of `S`;
- *Claim*: `D_A ∪ D_B` is an adequate sphere system of `AB` (the innermost-disc argument of
  Calegari–Freedman–Walker, using boundary irreducibility of the half labels), and its sum graph
  is obtained by gluing `G(D_A)` and the mirror of `G(D_B)` along half edges and half vertices;
- *counting*: with `a_i` fat regular and `b_i` fat half vertices, `r(AA) = 2a₁ + b₁`,
  `r(BB) = 2a₂ + b₂` and `r(AB) = a₁ + a₂ + b'` with `b' ≤ min(b₁, b₂)`; and
  `s(AA) = 2s_A + C`, `s(BB) = 2s_B + C`, `s(AB) = s_A + s_B + C` for the relative Betti numbers
  `s_A, s_B` and a constant `C` of the common half subgraph (SphereSystemsInThreeManifolds §2.3);
- equality forces the graphs to be isomorphic after edge slides, component by component
  (SphereSystemsInThreeManifolds §§3.2–3.3).

*Needs:* §§1.3, 5.2; SphereSystemsInThreeManifolds §§1.2, 2.1–2.4, 3.2–3.4;
GeometricTopology §§8.1–8.2.

**Checks.**
- *Handlebodies.* For `S` of genus `g` and `A`, `B` handlebodies, `AB`, `AA`, `BB` are closed
  manifolds of Heegaard genus at most `g`; `AA = BB = #_g S¹ × S²` with `c₂' = (0, g)`.
- *Planar pieces.* For `S = T²` and `A` the solid torus with one meridian disc, the half label is
  `B³` (the planar piece is an annulus capped by two discs).

## Layer 7: prime factors

### 7.1 Divisors and the prime terms

A *divisor* is a finitely supported function `Ṗ → ℤ` (Calegari–Freedman–Walker, Definition 3.22),
and `Σ(M) ≥ 0` the divisor of irreducible prime summands of a closed 3-manifold with multiplicity.
Given a function `c_p : Ṗ → O_p` to a linear order with `c_p(M̄) = c_p(M)`, define

- `c̄_p(Σ) = desc{c_p(M)}` over the support with multiplicity (Definition 3.23);
- for each orbit `o ∈ |Ṗ|`, `p_o(Σ)` the number of summands in `o` and `δ_o(Σ) = −|Σ(P) − Σ(P̄)|`
  for `P ∈ o`, and `c_ι(Σ) = desc{(p_o(Σ), δ_o(Σ))}` over the orbits meeting the support
  (Definition 3.25);
- `c_κ(M) = desc{(s_o(M), δ_o(M))}`, over the orbits `o` of connected closed oriented 3-manifolds
  under reversal that contain a component of `M`, with `s_o(M)` the number of components of `M` in
  `o` and `δ_o(M) = −|#(components ≅ N) − #(components ≅ N̄)|` for `N ∈ o`: the complexity of §1.4
  for the free commutative monoid of closed 3-manifolds under disjoint union;
- `c₃(M) = (c̄_p(Σ(M)), desc{c̄_p(Σ(M_i))}, c_ι(Σ(M)), desc{c_ι(Σ(M_i))}, c_κ(M))`.

Calegari–Freedman–Walker's `c₃` (Definition 3.26) is the first four terms, and with it Theorem
3.27 is false. Let `P = L(7, 1)` and `R = L(5, 1)`, chiral lens spaces, `S = ∅`, and
`A = (P # R̄) ⊔ R`, `B = (P # R) ⊔ R̄`, distinct by uniqueness of prime decomposition. Then
`AB = (P # R̄) ⊔ R ⊔ (P̄ # R̄) ⊔ R` and `AA = (P # R̄) ⊔ R ⊔ (P̄ # R) ⊔ R̄` have the same numbers of
components, the same Dijkgraaf–Witten partition functions (multiplicative under disjoint union,
multiplicative up to `|F|` under connected sum, and invariant under reversal), the same sum graphs,
the same total divisor `{P, P̄, R, R, R̄, R̄}`, and per component the same lists of `c_p` values and
of pairs `(p_o, δ_o)`, for every reversal-invariant `c_p`; and likewise `BB`. The per-component
terms do not record which orbits occur together in a component, nor with which relative
orientation. The term `c_κ` separates them: `c_κ(AB) = ((2, −2), (1, −1), (1, −1))`, the orbit of
`R` contributing `(2, −2)` and those of `P # R̄` and `P # R` one component each, while
`c_κ(AA) = c_κ(BB) = ((2, 0), (2, 0))`. Adding a common component meeting `S` gives the same
failure for nonempty `S`: with `V` a solid torus, `S = ∂V`, `A' = A ⊔ V` and `B' = B ⊔ V`, the
three gluings acquire the common component `V ∪ V̄ = S¹ × S²` and all four terms of
Calegari–Freedman–Walker's `c₃` still agree.

*Needs:* §§1.3, 1.4; GeometricTopology §8.2.

**Checks.**
- *Balance.* For `M = L(5, 1) ⊔ L(5, 1)‾`, `p_o = 2` and `δ_o = 0` in `c_ι`; for
  `M = L(5, 1) ⊔ L(5, 1)`, `δ_o = −2`. The lens space `L(p, q)` is chiral when `q² ≢ −1 (mod p)`.

### 7.2 The reduction of Theorem A to prime complexity

Assume a function `c_p : Ṗ → O_p` with `c_p(M̄) = c_p(M)` and the property `(PC)`: for distinct
connected, orientable, irreducible `(A, S)`, `(B, S)` with `S` nonempty, incompressible and
without sphere components, `c_p(AB) < max(c_p(AA), c_p(BB))` (the conclusion of
Calegari–Freedman–Walker's Theorem 3.20, which is false for their prime complexity and is proved
here for a corrected one; `AB`, `AA`, `BB` lie in `Ṗ` by
CharacteristicSubmanifoldsOfThreeManifolds §3.1). Prove that `c = (c₀, c₁, c₂, c₃)` is then
diagonally dominant for every closed oriented surface `S` (Calegari–Freedman–Walker, Theorem 3.27
and the end of §3.4). Route, for pairs indistinguishable by `C₀`, `C₁`, `C₂`, so that the
components `A_i`, `B_i` meeting `S` are paired by the gluing:

1. the fat half vertices of `G(D_A)`, `G(D_B)` are paired, a pair `(N_A^j, N_B^j)` giving the
   label `N_A^j ∪ N̄_B^j` of `AB` and the doubles in `AA`, `BB`, to which `(PC)` applies; the fat
   regular vertices give multisets of `c_p` values entering `AB` once each and the doubles twice;
2. the lexicographic comparison lemma (§1.3), with the regular vertices as free terms and the
   half-vertex pairs as paired terms, gives the first term of `c₃`, and equality means
   `N_A^j = N_B^j` relative to their boundary for every `j`; component by component the same lemma
   gives the second term;
3. on an orbit `o` of primes in a paired component `A_i B̄_i`, with `a^±` the multiplicities of
   `P`, `P̄` among the free summands of `A_i` and `b^±` those of `B_i`, `(p_o, δ_o)` is
   `(2(a⁺ + a⁻) + h, 0)` on `A_i Ā_i`, `(2(b⁺ + b⁻) + h, 0)` on `B_i B̄_i` and
   `(a⁺ + a⁻ + b⁺ + b⁻ + h, −|(a⁺ − a⁻) − (b⁺ − b⁻)|)` on `A_i B̄_i`, the glued half labels being
   amphichiral; in the third term, on the total divisor, the summands of the closed components of
   `A` and `B` enter as well, as free terms; the pair lemma gives the third and fourth terms, with
   equality only if the free summands of `A_i` and `B_i` agree with orientation, and the prime
   summands of the closed components of `A` and of `B` agree with orientation as multisets;
4. a component of `A` meeting `S` is recovered relative to `S` from its relative sum graph, its fat
   half labels relative to their boundary and its free summands (relative realization,
   SphereSystemsInThreeManifolds §2.4, keeping track of the identification of the boundary), so
   `A_i = B_i` for every paired component;
5. the closed components then form, in `AB` and in the doubles, the free terms of the monoid of
   closed 3-manifolds, the paired components contributing the common amphichiral doubles
   `A_i Ā_i = A_i B̄_i`; §1.4 with the lexicographic comparison lemma gives the fifth term, with
   equality only if the closed components of `A` and `B` agree with orientation, so `A = B`.

Step 5 needs step 4 first, since `c_κ` counts the paired components too.

Calegari–Freedman–Walker's argument for the Claim of Theorem 3.27 splits on the comparison of the
entry `x_BB` with the entry `u'_AA` of the lists `u` and `x` of their proof. In the subcase
`x_BB ≤ u'_AA` the conclusion holds, with `x'_AB ≤ u'_AA` where they write `<`: values above
`t = u'_AA` occur equally often in `u_AA` and `u_AB`, every `c_j ≤ x_BB ≤ t`, a `c_j` equal to
`t` forces `a_j = b_j = t`, and then `p_AA` has strictly more copies of `t` than `p_AB`. In the
subcase `x_BB > u'_AA` they conclude `p_BB > p_AB`, which is false: for `R_A = {3}`, `R_B = {2}`
and pairs `(a, b, c) = (10, 10, 10), (0, 1, 0)`, `p_BB = (10, 2, 2, 1)` is below
`p_AB = (10, 3, 2, 0)`. The Claim survives there only because `p_AA = (10, 3, 3, 0)`. Steps 2–3
replace this case analysis by §1.3, and step 5 replaces the free-factor step for closed
components, which §7.1 shows to be false. *(Proof not in the literature: the term `c_κ`, steps
2–5, and step 4 as a statement relative to `S`.)*

*Needs:* §§1.3, 1.4, 5.1, 5.2, 6.1, 7.1; CharacteristicSubmanifoldsOfThreeManifolds §3.1;
SphereSystemsInThreeManifolds §2.4.

**Checks.**
- *Free factors in a paired component.* For a chiral `P` and `A = A₀ # P`, `B = A₀ # P̄` with
  `A₀` meeting `S`, the paired component of `AB` contains `P # P`, those of the doubles `P # P̄`:
  `δ_o = −2` against `0`.

## Layer 8: Seifert fibred complexity

### 8.1 Conventions on fiberings

Fix the fiberings of the pieces of `Σ_CFW` (Conventions 7) as Calegari–Freedman–Walker's
Conventions 4.14–4.18 do, citing the facts behind them:

- a solid torus piece of degree 2 meeting `S` in two annuli homotopic to the core is fibred as an
  `I`-bundle over an annulus, and every other solid torus piece by circles with at most one
  exceptional fibre (Convention 4.14; the two fiberings are those of
  CharacteristicSubmanifoldsOfThreeManifolds §4.3);
- the twisted `I`-bundle `K̃` over the Klein bottle, as a JSJ piece or with all of its boundary in
  `S`, carries the fibering over the disc with two cone points of order `2` (Conventions
  4.15–4.16; SeifertFiberedSpaces §§3.4, 5.1);
- a proper `T² × [0, 1]` is a product `I`-bundle, and one with one boundary component in `S` is
  fibred compatibly with that component (Convention 4.18);
- a closed sufficiently large Seifert fibred manifold is given the fibering whose base has the
  largest Euler genus (`2g` for an orientable surface of genus `g`, the number of cross-caps for a
  nonorientable one), orientable bases preferred on ties. The fibering is unique up to isomorphism
  except for `M(−2, 0; ) = K̃ ∪ K̃`, which fibres over `S²(2, 2, 2, 2)` and over the Klein bottle
  (Hatcher, *Notes on basic 3-manifold topology*, Theorem 2.3; SeifertFiberedSpaces §5.1), and which
  is therefore fibred over the Klein bottle.

Prove that with these conventions every Seifert fibred piece of `AA`, `AB` or `BB` with nonempty
boundary that is glued from boundary pieces has a unique fibering up to isotopy and
fibre-preserving homeomorphism (SeifertFiberedSpaces §§3.2, 3.4, 5.2). Calegari–Freedman–Walker's
Theorem 4.17 (big centre) is used in the corrected form of SeifertFiberedSpaces §5.2, which
excludes `T² × I`, `T³`, `M(−2, 0; )` and the Hantzsche–Wendt manifold; Calegari–Freedman–Walker
list only the first three as closed exceptions arising from gluings, and the Hantzsche–Wendt
manifold, closed with vanishing Euler number, must be added to them.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §§4.3, 6.4; SeifertFiberedSpaces §§3.2, 3.4,
5.1, 5.2.

**Checks.**
- *Two fiberings of `K̃`.* `K̃` fibres over the disc with two cone points of order `2` and over the
  Möbius band, with boundary fibre slopes at distance `1`; as a piece only the first is used.

### 8.2 The complexity `c_S♯`

Write `eg(Q)` for the Euler genus of the underlying surface of an orbifold `Q`: `2g` for an
orientable surface of genus `g`, the number of cross-caps for a nonorientable one, and `o(Q)` for
`1` if `Q` is orientable and `0` otherwise. Define `c_CS(X) = (b, −χ°(Q), o(Q), #sing, −|e|)` for
a sufficiently large oriented Seifert fibred `X` over the orbifold `Q` (Calegari–Freedman–Walker,
Definition 4.19, with `o` added), with `#sing` the list over a fixed enumeration of
`(ℚ/ℤ ∖ 0)/±1` of the pairs (number of singular fibres of type `±α/β`, minus the absolute
difference of the numbers of type `α/β` and `−α/β`), `−∞` on other pieces. For a closed
irreducible `X` with Seifert fibred JSJ pieces `X_1, …, X_n` over orbifolds `Q_1, …, Q_n`, let
`t_HH`, `t_SH` and `t_SS` be the numbers of JSJ tori of `X` with a Seifert fibred piece on neither
side, on exactly one side, and on both sides, a torus with the same piece on both sides counting
by the type of that piece, and define

`c_S♯(X) = (Σ −χ°(Q_i), t_HH, t_SH, Σ eg(Q_i), −t_SS, n, desc{c_CS(X_i)})`.

Calegari–Freedman–Walker's `c_S = (m, −m', Σ −χ°(Q_i), Σ genus(Q_i), n, desc{c_CS(X_i)})`
(Definition 4.20), with `m` the maximal number of disjoint non-parallel incompressible tori and
`m'` the number of JSJ tori, does not satisfy their Lemma 4.22, the Lemma Schema it is built for.
`c_S♯` drops `m`, splits the JSJ tori by the types of their adjacent pieces, places these counts
after `Σ −χ°`, and uses the Euler genus in place of the genus. The three counts are intrinsic and
invariant under orientation reversal. Then `c_CS` determines the unoriented Seifert invariants of
a piece up to the Euler number. On orientable bases the Euler genus is twice the genus, so the
comparisons of Calegari–Freedman–Walker between orientable bases are unchanged. Two copies of
`F × I`, for `F` of negative Euler characteristic, may glue to a hyperbolic mapping torus, below
the doubles `F × S¹` at `Σ −χ°`, so `c_S♯` still has to precede the hyperbolic complexity, as
Calegari–Freedman–Walker's Remark 4.23 requires.

*Needs:* SeifertFiberedSpaces §§1.2, 3.1–3.4.

**Checks.**
- *Orientation invariance.* `c_CS(X̄) = c_CS(X)`: reversing orientation negates singular fibre
  types and the Euler number, and `#sing` and `−|e|` see only absolute differences.
- *Genus would not do.* With the genus of the underlying surface in place of `eg` and the
  `D²(2, 2)` fibering of `M(−2, 0; )`, the Hantzsche–Wendt manifold `K̃ ∪ K̃` over `P²(2, 2)`
  (genus `1`) would lie above the double `M(−2, 0; )` of `K̃` over `S²(2, 2, 2, 2)` (genus `0`),
  and fibring `M(−2, 0; )` over the Klein bottle (genus `2`) would put it above `T³` (genus `1`).

### 8.3 Exceptional closed pieces

Prove that the pieces outside the corrected big centre theorem, `T² × I`, `T³`, `M(−2, 0; )` and
the Hantzsche–Wendt manifold, satisfy the alternative `c_S♯(AB) < max(c_S♯(AA), c_S♯(BB))` or
`A = B` relative to `S` when they arise in `AA`, `AB` or `BB` from gluings along `S`
(Calegari–Freedman–Walker assert this in the proof of Lemma 4.22). By
CharacteristicSubmanifoldsOfThreeManifolds §6.4, with Convention 4.18 a proper `T² × [0, 1]` lies
in `A_I` and a torus component of `S` bounding an acylindrical piece has its collar in `A_F`; so
the closed Euclidean components arise from two families of gluings, each compared through the
terms `Σ eg`, `o`, `−|e|` of §8.2 (all of them have `Σ −χ° = 0` and `t_HH = t_SH = 0`):

- `A = B = T² × [0, 1]` with `S` both ends, the end identifications differing by `φ ∈ GL(2, ℤ)`: `AA
  = BB = T³` over the torus (`eg = 2`, `o = 1`, `e = 0`) and `AB` the torus bundle with monodromy
  `φ`. For `φ = −I` it is `M(−2, 0; )` over the Klein bottle, below at `o`; for `φ` of order `3`,
  `4` or `6` it is fibred over `S²(3, 3, 3)`, `S²(2, 4, 4)` or `S²(2, 3, 6)`, below at `eg = 0`; for
  `φ` parabolic it is a Nil manifold, over the torus with `e ≠ 0` (below at `−|e|`) or over the
  Klein bottle (below at `o`); for `φ` Anosov it is a Sol manifold with one JSJ torus and one piece
  `T² × I` over the annulus, below at `Σ eg = 0`; and `φ = I` exactly when `A = B` relative to `S`.
- `A = B = K̃` with `S = ∂K̃`, the identifications differing by `φ`, with `f₁`, `f₂` the boundary
  fibre slopes of the fiberings over `D²(2, 2)` and the Möbius band: `AA = BB = M(−2, 0; )` over the
  Klein bottle (`eg = 2`, `o = 0`, `e = 0`). If `φ(f₁) = ±f₁`, `AB` fibres over `S²(2, 2, 2, 2)`,
  below at `eg = 0` (when its Euler number vanishes it is `M(−2, 0; )` again and is fibred over the
  Klein bottle by §8.1; then `φ` extends over `K̃` and `A = B`); if `φ(f₁) = ±f₂` or `φ(f₂) = ±f₁`,
  `AB` fibres over `P²(2, 2)` and is the Hantzsche–Wendt manifold when its Euler number vanishes,
  below at `eg = 1`; if `φ(f₂) = ±f₂`, `AB` fibres over the Klein bottle, below at `−|e|` unless `e
  = 0`, when `φ` extends over `K̃`; otherwise `AB` has one JSJ torus between two pieces
  `K̃` over `D²(2, 2)`, below at `Σ eg = 0`.

Gluings of these with further pieces are not Euclidean.

Prove also that `c_S♯(AB) < c_S♯(BB)` for the *mixed pairs*, in which exactly one side, say `A`, is
`T² × [0, 1]` with `S` both ends or `K̃` with `S = ∂K̃`, and `B` is connected and irreducible with
`∂B = S` incompressible. Route: the bounded orbifolds with `χ° = 0` are the annulus, the Möbius
band and `D²(2, 2)`, over which the orientable Seifert fibred spaces are `T² × I` and `K̃`, and
those with `χ° > 0` give solid tori (SeifertFiberedSpaces §§1.1, 3.4). As `B` is neither `T² × I`
nor `K̃`, its Seifert fibred JSJ pieces have bases with `χ° ≤ 0`, none is `T² × I`, and a piece
`K̃` of `B` meets no component of `S`. By the recognition of JSJ tori
(CharacteristicSubmanifoldsOfThreeManifolds §6.5), the non-Seifert pieces of `BB` and `AB` are
those of `B` and of its copy `B̄` in `BB`, and their Seifert fibred pieces are unions of those of
`B`, of `B̄` and, for `A = K̃`, of `K̃`, glued along tori of `S` where the fibres match; in `AB` the
side `A = T² × I` only identifies the two tori of `S` with each other. By the additivity of `χ°`
(SeifertFiberedSpaces §1.3), `Σ −χ°(BB) = 2s` and `Σ −χ°(AB) = s`, with `s ≥ 0` the sum of `−χ°`
over the Seifert fibred JSJ pieces of `B`, `K̃` adding `0`. If `s > 0`, `AB` is below `BB` at the
first term. If `s = 0`, the Seifert fibred pieces of `B` are copies of `K̃` off `S`, so no piece of
`B` meeting `S` is Seifert fibred, nothing merges, and every torus of `S` is a JSJ torus of `BB` of
type `HH`; with `t` the number of JSJ tori of `B` with non-Seifert pieces on both sides,
`t_HH(BB) = 2t + |π₀(S)|`, against `t_HH(AB) = t + 1` for `A = T² × I`, the two tori of `S`
becoming one torus of type `HH`, and `t_HH(AB) = t` for `A = K̃`, the torus `S` being of type `SH`:
`AB` is below `BB` at `t_HH`.
*(Proof not in the literature: the Euclidean comparisons with the Hantzsche–Wendt manifold, the
identification of the gluings `φ` with `e = 0` as those extending over `K̃`, and the mixed pairs.)*

*Needs:* §§8.1, 8.2; CharacteristicSubmanifoldsOfThreeManifolds §§6.4, 6.5; SeifertFiberedSpaces
§§1.1, 1.3, 3.3, 3.4, 5.1–5.3.

**Checks.**
- *Monodromy `−I`.* For `A = T² × [0, 1]` with `S` its two ends and `B` the same with one end
  identification composed with `−I`, `AA = BB = T³` over the torus and `AB = M(−2, 0; )` over the
  Klein bottle: both bases have Euler genus `2`, and orientability puts `AB` strictly below.
- *The Hantzsche–Wendt manifold.* For `A = B = K̃` glued by a map carrying `f₁` to `f₂` with Euler
  number `0`, `AB` is the Hantzsche–Wendt manifold over `P²(2, 2)` (SeifertFiberedSpaces §5.2,
  Checks), with `eg = 1` against `eg = 2` for the doubles `M(−2, 0; )` over the Klein bottle.
- *An Anosov gluing.* With `[[2, 1], [1, 1]]` in place of `−I`, `AB` is a Sol torus bundle with one
  JSJ torus and one piece `T² × I` over the annulus, `Σ eg = 0` against `2` for `T³`.
- *A mixed pair.* For `A = T² × [0, 1]` with `S` its two ends and `B` hyperbolic with the same two
  boundary tori, `AA = T³` has `t_HH = 0`, the double `BB` has `t_HH = 2`, and `AB`, which is `B`
  with its two boundary tori identified, has `t_HH = 1`, all three with `Σ −χ° = 0`: `AB` is above
  `AA` and below `BB`, so the comparison must be made with `BB`.

### 8.4 Gluing positions, doubles and the base orbifold term

In this section and the next, `(A, S)` and `(B, S)` are connected and irreducible, with
`S = ∂A = ∂B` nonempty and incompressible, neither of them `T² × I` or `K̃` with all of its boundary
in `S` (pairs with one or both sides of these kinds are §8.3); `A = A_F ∪ A_I ∪ A_C` is the
decomposition of Calegari–Freedman–Walker's Remark 4.21 (CharacteristicSubmanifoldsOfThreeManifolds
§6.4), and `A_S = A_F ∪ A_I`. A *rectangle* is a component `annulus × I` of `A_I` meeting `S` in
its two ends. *Seifert pieces* and *non-Seifert pieces* are the JSJ pieces of `AB`, `AA` or `BB`
that are, or are not, Seifert fibred; the non-Seifert pieces are atoroidal, and nothing in this
section uses their geometry.
Prove the following, each *(proof not in the literature)* except where a source is named.

- *Adapted position.* The JSJ tori of `AB` can be isotoped into the position of
  CharacteristicSubmanifoldsOfThreeManifolds §6.6 (each a component of `S`, inside `A` or `B`, or
  meeting `S` in `2k` circles that cut it into `2k` annuli lying alternately in `A` and `B`,
  essential in their sides), while `Σ_A` and `Σ_B` are isotoped so that the part in `A` of every
  Seifert piece of `AB` lies in `Σ_A`, and likewise for `B`; each frontier annulus of `Σ_A` then
  lies on a JSJ torus or inside a piece. Route: the embedded, simultaneous form of the enclosing
  theorem (CharacteristicSubmanifoldsOfThreeManifolds §6.3), applied in `A` to the disjoint union
  of the parts in `A` of the Seifert pieces, shrunk off the annuli of the JSJ tori, with the JSJ
  annuli as the surfaces `Fᵢ`; parts that are product regions between parallel JSJ annuli are
  inessential and are set aside, and Lemma 2 below treats them.
- *Doubles of simple pieces.* For a component `C` of `A_C` meeting `S`, the double `D(C)` along
  `C ∩ S` is atoroidal and not Seifert fibred. Route: the argument of
  GeometrizationAndItsConsequences §5.1, the frontier annuli of `C` doubling to boundary tori. An
  incompressible torus of `D(C)` in minimal position meets each copy of `C` in essential annuli with
  boundary in `C ∩ S`, which are excluded because `C` with its frontier is pared acylindrical
  (CharacteristicSubmanifoldsOfThreeManifolds §6.3: frontier–frontier and mixed annuli are parallel
  into the frontier and `C ∩ S` has no annulus components), so it lies in one copy and is parallel
  to a boundary torus; if `D(C)` were Seifert fibred, `C ∩ S` would be isotopic to a vertical or
  horizontal surface (GeometricTopology §8.4) and `C` a Seifert pair or an `I`-pair, against
  simplicity. Consequently the JSJ pieces of `AA` meeting `S` are the doubles of the components of
  `A_F` meeting `S`, of the components of `A_I` other than rectangles and of the components of `A_C`
  meeting `S`, merged where their fibres agree, and a rectangle doubles to a product region, giving
  one JSJ torus with non-Seifert pieces on both sides.
- *Standing facts*, with sources. (F1) A Seifert piece meets `S` in a vertical family (annuli and
  tori fibred by their cores) or a horizontal one, never both (GeometricTopology §8.4;
  CharacteristicSubmanifoldsOfThreeManifolds §4.1), and two pieces whose fibrations agree on a
  common torus are not separated by a JSJ torus (GeometricTopologyPartII §§8.1–8.2;
  CharacteristicSubmanifoldsOfThreeManifolds §6.5): they *merge*. (F2) No JSJ torus crossing `S`
  has vertical pieces on both sides, since the circles of `T ∩ S` would be fibres of both. A
  crossing torus can have horizontal pieces on both sides: the spanning arcs of its annuli in `A`
  and in `B` are each unique up to isotopy, but only by isotopies rotating the common circles, so
  the slope of their union on `T` is not determined (last Check). (F3) An atoroidal piece
  containing an essential annulus with boundary on its tori is Seifert fibred
  (CharacteristicSubmanifoldsOfThreeManifolds §4.1), so non-Seifert pieces are anannular.
- *The base orbifold term.*
  - *Definition.* For a Seifert fibred `W ⊂ A` over `Q_W` meeting `S` in vertical annuli and tori,
    with `a_W` annuli, set `κ(W) = −χ°(Q_W) + a_W/2`.
  - *Additivity.* Cutting `Q_W` along `r` disjoint arcs with ends on the arcs of `∂Q_W` in `S`
    gives pieces `p` with `χ°(Q_W) = Σ χ°(p) − r` and `Σ a_p = a_W + 2r`, so `κ` is additive;
    cutting along closed curves changes neither side.
  - *Sign.* A piece `p` cut off by essential arcs and curves has `κ(p) ≥ 0`, with equality only for
    a rectangle with two arcs in `S` and no cone point, a disc with one cone point of order `2` and
    one arc in `S` (a `D(2)` cap), a disc with two cone points of order `2` and no arc in `S` (a
    `K̃` region bounded by a vertical torus), and an annulus or Möbius band without cone points or
    arcs in `S`. `κ < 0` only for a disc with one arc in `S` and no cone point, whose cutting arc is
    inessential, and a disc with at most one cone point bounded by a closed curve, whose torus is
    compressible.
  - **Lemma.** `Σ −χ°(AB) ≤ (Σ −χ°(AA) + Σ −χ°(BB))/2`, with equality exactly when (H) every
    piece `X_h` of `AB` meeting `S` horizontally has two sheets and
    `−χ(S ∩ X_h) = −χ(S ∩ A_I) = −χ(S ∩ B_I)`, so that these surfaces agree up to annuli, and (V)
    for every component `Z` of `A_F` (or `B_F`) meeting `S`, the parts in `A` (or `B`) of the
    vertical Seifert fibred pieces of `AB` cover `Q_Z` up to pieces with `κ = 0`. Such parts lie
    in components of `A_F`, in Euclidean components of `A_I`, or in components `F × I` of `A_I`
    with `χ(F) < 0` as `N(γ) × I` or its twisted form over a one-sided curve `γ`, where `κ = 0`.
  - *Proof, vertical pieces.* A vertical piece `Y` of `AB` is cut by `S ∩ Y` into parts `W` in `A`
    and in `B`, each annulus of `S ∩ Y` bounding one part on each side, so
    `−χ°(Q_Y) = Σ_{W ⊂ Y} κ(W)` (Calegari–Freedman–Walker, (4.3.1), with each annulus shared
    `½ + ½`). By the adapted position each `W` lies in a component of `A_S` as listed in (V), its
    fibres matching on the annuli of `S`, which are fibred by their cores. By additivity and the
    sign of the leftover pieces, the parts in a component `Z` of `A_F` have total `κ` at most
    `κ(Z)`, while in `AA` each part is a whole `Z` and the doubles give exactly `2 Σ_Z κ(Z)`,
    merging of doubled pieces being harmless by additivity.
  - *Proof, horizontal pieces.* A horizontal piece `Y` of `AB` has `χ(S ∩ Y) = n_Y · χ°(Q_Y)` with
    `n_Y ≥ 2` sheets (the Gauss–Bonnet identity), and `S ∩ Y` is an essential subsurface of both
    `S ∩ A_I` and `S ∩ B_I` by the adapted position, on which `−χ` is monotone. So these pieces
    give at most `min(−χ(S ∩ A_I), −χ(S ∩ B_I))/2`, against `−χ(S ∩ A_I)/2` and
    `−χ(S ∩ B_I)/2` for the doubles, which have two sheets.
- *Horizontal pieces under (H).* Every horizontal piece `X` has two sheets, so each circle fibre
  is one interval in `A` and one in `B`, `X ∩ A` and `X ∩ B` are connected `I`-bundles over the
  base `Q_X`, and the two fibre involutions agree on `X ∩ S`, so `X` is a circle bundle without
  cone points. The `A`-annulus of a crossing torus on `∂X` joins a circle `p` to `τ(p)`, and so does
  its `B`-annulus, so every crossing torus bounding a horizontal piece meets `S` in two circles.
- **Lemma 1.** No component of `P ∩ S` is an annulus, for a non-Seifert piece `P` of `AB`. Proof:
  such an annulus `σ` is incompressible, its core being isotopic to a circle of `T ∩ S` for a JSJ
  torus `T`, essential in `S`; by (F3) it cobounds `σ × I` with an annulus `E ⊂ ∂P`. The
  components of `S ∩ (σ × I)` are incompressible annuli with boundary in `E`, parallel into `E`;
  an innermost one cuts off a region with interior disjoint from `S`, in `A` say, bounded by an
  annulus `E'` of `E` containing no circle of `T ∩ S` in its interior. So `E'` is a single annulus
  of `T ∩ A`, `∂`-parallel in `A`, against the essentiality of these annuli.
- **Lemma 2.** Under (H) and (V): no part of a component `Z` of `A_F` lies outside the vertical
  pieces of `AB`, except when the whole of `Z` is a `D(2)` cap absorbed into a non-Seifert piece,
  with its frontier annulus in the interior of that piece; and no part of a component `J` of `A_I`
  with hyperbolic base lies in a non-Seifert piece, except a collar of `∂J`, removed by isotopy.
  Absorbed whole caps are excluded only later, by the term `t_SH`. Proof: by (V) and the sign of
  the leftovers, a leftover of `Q_Z` is a cap, a rectangle, or a piece without arcs in `S`.
  - A cap cut off by an arc `c` cannot lie in a non-Seifert piece, its annulus `σ_c` in `S` being a
    component of `P ∩ S` (Lemma 1); in a horizontal piece `X` it would be `X ∩ A`, so `Q_X` is a
    Möbius band and `X = K̃`, whose fibering over `D²(2, 2)` restricts on `c` to the fibre of `Z`
    (SeifertFiberedSpaces §3.4; CharacteristicSubmanifoldsOfThreeManifolds §4.3), so `X` merges
    with the vertical piece across `c` (F1); in a vertical piece it merges directly.
  - A rectangle with two cutting sides cannot lie in a non-Seifert piece (Lemma 1); in a
    horizontal piece `X` it is `X ∩ A`, so `X = T² × I`, which is not a JSJ piece. A rectangle with
    a frontier side is a collar, removed by isotopy.
  - A leftover bounded by closed curves is a `K̃` or a `T² × I` region, which merges by (F1) or is
    a collar.
  - For `J`, the absorbed regions of `J ∩ S` are annuli `N(γ) × ∂I` by (H), whose boundaries lie
    on JSJ tori unless `γ` is parallel to `∂J`, and Lemma 1 applies.
  - If an absorbed whole cap `Z` had its frontier on a JSJ torus, `Z ∩ S` would be an annulus
    component of `P ∩ S`, against Lemma 1.

*Needs:* §§8.1–8.3; CharacteristicSubmanifoldsOfThreeManifolds §§4.1, 4.3, 6.2, 6.3, 6.4, 6.5, 6.6;
GeometrizationAndItsConsequences §5.1; GeometricTopology §8.4; GeometricTopologyPartII §§8.1, 8.2;
SeifertFiberedSpaces §§1.2, 3.1–3.4.

**Checks.**
- *Invariant tori.* In a double an invariant JSJ torus meets `S` in at most two circles, the fixed
  set of an orientation-reversing involution of the torus.
- *A rectangle in a double.* For a rectangle `R` of `A` between components `C`, `C'` of `A_C`,
  `D(R) = T² × I` is a product region, and `AA` has one JSJ torus between `D(C)` and `D(C')`.
- *Horizontal pieces on both sides of a torus.* Let `A = B = G × I` with `G` closed of genus `2`
  and `S = G × {0, 1}`, the identifications of `G × {1}` differing by a Dehn twist along a
  separating essential curve `γ`. Then `AA = BB = G × S¹` and `AB` is the mapping torus of the
  twist, `G₁ × S¹ ∪_T G₂ × S¹` with `G = G₁ ∪_γ G₂`, whose one JSJ torus `T = γ × S¹` meets `S` in
  two circles and has horizontal pieces on both sides, their fibres differing by `γ`. In `c_S♯`
  the three agree at `Σ −χ°` (`2 = 1 + 1`), `t_HH = t_SH = 0` and `Σ eg` (`4 = 2 + 2`), and `AB`
  is below at `−t_SS`, `−1` against `0`; the later term `n` would have put it above.

### 8.5 The Lemma Schema for `c_S♯`

Prove the Lemma Schema for `c_S♯` (Calegari–Freedman–Walker, Lemma 4.22, for `c_S♯` in place of
their `c_S`) in this form, for `(A, S)`, `(B, S)` as in §8.4: either
`c_S♯(AB) < max(c_S♯(AA), c_S♯(BB))`, or the three values agree, every JSJ torus of `AB` crossing
`S` meets it in two circles in the adapted position of §8.4 and, after an isotopy of `S`,
`S ∩ A_S = S ∩ B_S` and the components of `A_S` and `B_S` meeting `S` correspond, corresponding
components being homeomorphic relative to `S` up to *fibre slips*, regluings along their frontier
tori by fibre-preserving homeomorphisms (Calegari–Freedman–Walker, Definition 6.14). The isotopy is
no loss, `Σ_A` and `Σ_B` being defined only up to isotopy; connected `A`, `B` are all that §7.2
needs. Route: Calegari–Freedman–Walker's proof, with its multiplicity comparisons done by the
lexicographic comparison lemma of §1.3, the closed Euclidean pieces by §8.3, and the following
steps, each *(proof not in the literature)*.

- *Free pieces.* The Seifert fibred pieces of `A` and `B` disjoint from `S`, and the JSJ tori
  between them, enter `AB` once and the doubles twice; a free piece keeps its neighbours in `AB`,
  since simple pieces are never absorbed into Seifert pieces (§8.4, adapted position), so these
  cancel exactly in `2·AB − AA − BB`.
- *The base orbifold term* is the Lemma of §8.4; when it ties, (H), (V) and Lemmas 1–2 of §8.4
  hold.
- *`t_HH`.* Let `r_A` be the number of rectangles of `A`, `k_A` the number of torus components of
  `S` whose side in `A` is a collar next to `A_C` (*type C*; for connected `A` the alternative,
  *type F*, is a torus inside a component of `A_F`), and `h_A` the number of free `T² × I`
  components of `A_F`. By the doubles of §8.4, `t_HH(AA) = r_A + k_A + 2h_A`. In `AB` the free
  tori number `h_A + h_B`; a torus component of `S` is of type `HH` only if it is of type C on both
  sides, so there are at most `min(k_A, k_B)`; and an `A`-annulus `α` of a crossing `HH` torus has
  non-Seifert pieces on both sides, so by Lemma 2 it is isotopic to a frontier annulus of a
  rectangle `R` absorbed into a non-Seifert piece. At most one JSJ annulus is parallel to the core
  annulus of `R`: two such annuli would bound a product region in a non-Seifert piece `P` whose
  annuli in `S` are components of `P ∩ S`, against Lemma 1. So the map from crossing `HH` tori to
  rectangles is injective, and `t_HH(AB) ≤ h_A + h_B + min(k_A, k_B) + min(r_A, r_B)`, at most the
  average, with equality only if `r_A = r_B`, every rectangle is absorbed, every crossing `HH` torus
  meets `S` in two circles and is made of a frontier annulus of a rectangle of each side, and every
  torus of type C on one side is of type C on the other.
- *`t_SH`.* With `N_A` the number of frontier annuli between `A_C` and a component of `A_S` other
  than a rectangle, `t_SH(AA) = N_A` plus the doubled free `SH` tori. In `AB`, when `Σ −χ°` and
  `t_HH` tie, the free `SH` tori average exactly and no torus component of `S` is of type `SH`; the
  `A`-annulus of a crossing `SH` torus has a Seifert and a non-Seifert side, so by Lemma 2 it is
  isotopic to a frontier annulus counted by `N_A` whose side in `Σ_A` is not an absorbed whole cap,
  rectangles being all absorbed. The map is injective by the same argument, one of two parallel
  annuli having `Z`, vertical by Lemma 2, on both sides. So `t_SH(AB) ≤ (N_A + N_B)/2` plus the
  free part, with equality only if every crossing `SH` torus meets `S` in two circles and no whole
  cap is absorbed. With the horizontal pieces of §8.4 and (F2), every crossing JSJ torus of `AB`
  then meets `S` in two circles.
- *The Euler genus.* Each Seifert piece has `eg = 2 − χ − b` for its underlying surface with `b`
  boundary circles, `Σ b = t_SH + 2t_SS`, and `χ = χ° + C` summed over the pieces, with
  `C = Σ (1 − 1/q)` over the cone points, so `Σ eg = 2(n − t_SS) − t_SH − Σ χ° − C`. With `Δ` the
  value on `AB` minus the average of the doubles, and `Σ −χ°`, `t_HH`, `t_SH` tied, the Seifert
  pieces of `AB` meeting `S` are:
  - vertical pieces `Y`, each a union, glued along `S`, of *vertical things*: whole components of
    `A_F` and `B_F` meeting `S` (a whole `Z` lies in one `Y`, two vertical pieces never meeting
    across a crossing torus), and vertical parts `N(γ) × I` of components `J` of `A_I` and `B_I`
    with hyperbolic base, for curves `γ` of a system `Γ_J` of disjoint curves on the base of `J`,
    the part over a one-sided `γ` being a `D(2)` cap; each `Y` contains a vertical thing from each
    side, so `#Y ≤ min(VZ_A, VZ_B)`, `VZ_A` the number of vertical things of `A`;
  - horizontal pieces `X = H_A ∪ H_B`, one horizontal part of each side over the same base. The
    system `Γ_J` also contains the *H–H curves*, those `γ` with no vertical part along which two
    horizontal pieces of `AB` meet in a torus over `γ`, each a single edge of the dual graph; the
    horizontal parts of `J` are the components of `J` cut along `Γ_J`, so `#X = |H_A| = |H_B|`.

  By (F2) and the horizontal pieces of §8.4 each crossing `SS` torus has exactly one `A`-annulus,
  an edge of the graph `Γ_A⁺` whose vertices are the vertical things and horizontal parts of `A`
  and whose edges are the annuli between them, those over H–H curves included, and every edge lies
  on such a torus; the other `SS` tori meeting `S` are `m` fibre mismatches at torus components of
  `S` of type F. So `t_SS(AB) = E(Γ_A⁺) + m = E(Γ_B⁺) + m` on the part meeting `S`. For the doubles,
  with `Γ_A` the graph of the components of `A_F` and the components of `A_I` with hyperbolic base
  meeting `S` and their adjacencies, `n − t_SS = χ(Γ_A)` there. The subgraph replacing a vertex `J`
  is connected, so `χ(Γ_A⁺) = χ(Γ_A) − Σ_J b₁(dual graph of Γ_J) ≤ χ(Γ_A)`, and
  `(n − t_SS)(AB) ≤ min(χ(Γ_A⁺), χ(Γ_B⁺)) − m ≤ (χ(Γ_A) + χ(Γ_B))/2` on that part, so
  `Δ(n − t_SS) ≤ 0`. Every cone point of a component of `A_F` lies in exactly one `Y`, horizontal
  pieces have none, and each one-sided vertical part adds a cone point of order `2` absent from
  both doubles, `D(J)` being a circle bundle; so `ΔC = (V₁^A + V₁^B)/2 ≥ 0`, with `V₁` the number of
  one-sided vertical parts, and `ΔΣ eg = 2Δ(n − t_SS) − ΔC ≤ 0`. When `Σ eg` ties, `V₁ = 0`,
  `m = 0`, every `Γ_J` has a tree as dual graph and `#Y = VZ_A = VZ_B`; then
  `Δt_SS = V₂^A + V₂^B + (HH_A + HH_B)/2 ≥ 0`, with `V₂` the number of two-sided vertical parts and
  `HH` the number of H–H curves, and if `t_SS` ties too there are no vertical parts in `I`-bundles
  and no H–H curves, and `n` ties.
- *The equality case.* With all terms tied there are no vertical parts in `I`-bundles, no H–H
  curves and `m = 0`, by the `−t_SS` tie. Each `Y` is `Z_A ∪ Z_B` with
  `Z_A ∩ S = Y ∩ S = Z_B ∩ S`, the frontier annuli of `Z_A` and `Z_B` paired with common boundary
  circles by the JSJ tori meeting `S` in two circles; each `X` is `J_A ∪ J_B` with
  `J_A ∩ S = J_B ∩ S` and the same fibre involution, so `J_A ≅ J_B` relative to `S`; tori of type C
  face tori of type C; and whole caps are paired like the other vertical things. Each rectangle
  `R_A` is paired by the `t_HH` step with a rectangle `R_B` through a torus `α ∪ β` with
  `∂α = ∂β`, so `R_A ∩ S` and `R_B ∩ S` are annuli with the same cores; an isotopy of `S`
  supported in the larger of two corresponding annuli makes them agree, and it meets no other
  component of `S ∩ A_S` or `S ∩ B_S`, the paired rectangles being disjoint; paired rectangles are
  homeomorphic relative to `S`. For each pair `Z_A`, `Z_B` compare `c_CS(Y)` with `c_CS(D Z_A)` and
  `c_CS(D Z_B)` as paired terms of §1.3: `b(Y)` and `−χ°(Y) = κ(Z_A) + κ(Z_B)` are the averages;
  `o(Y)` is at most the minimum, and is `1` only if both bases are orientable with boundary
  orientations compatible along the common circles; in `#sing` the counts are averages and the
  differences `−|(n_A⁺ − n_A⁻) − (n_B⁺ − n_B⁻)|` are at most `0`, `B` being glued reversed; and
  `−|e|` enters only if `A = Z_A`. Equality throughout gives bases with the same `χ` and
  orientability, whose arcs in `S` and frontier arcs correspond, the frontier arcs being paired by
  the tori meeting `S` in two circles, so that the bases are homeomorphic relative to their arcs in
  `S`; and the same exceptional fibres. Vertical twists along annuli of `S` or along torus
  components of type F can be moved to frontier annuli, so they are fibre slips, and `Z_A ≅ Z_B`
  relative to `S` up to fibre slips. When `A = Z_A`, closed, the equality of `−|e|` forces
  `e(Y) = 0`, and with it the identification on `S`.

Calegari–Freedman–Walker's Lemma 4.22 concludes `(A_S, S_S) = (B_S, S_S)` in `Ṁ(S_S)`, which is
not well formed: `A_S` has frontier off `S`, so it is not an element of `Ṁ(S_S)`. Their Lemma 4.22
is false for their `c_S` (first Check), and with it their Theorem 3.20 for
`c_p = (c_S, c_h, c_a)`, whose hypotheses the pair of that Check meets. Theorem A is not refuted:
their proof of Theorem 3.27 applies Theorem 3.20 only to pairs on which `c₀`, `c₁` and `c₂` agree,
and whether some such pair defeats their `c_S` is not decided here. The mechanism that fails is the
claim of their §6.1 that every JSJ torus crossing `S` meets it in two circles. Their step comparing
free pieces by their multiplicities in the doubles fails as well: `c_S♯` is invariant under
orientation reversal and under fibre slips, so for `A = A₀ ∪_T X` and `B = A₀ ∪_T X̄`, with `X` a
chiral free Seifert piece glued to `A₀` along a JSJ torus `T` disjoint from `S` by maps related by
the reflection, `c_CS(X̄) = c_CS(X)`, `AB` contains `X` twice where `AA` contains `X ⊔ X̄`, and all
three values of `c_S♯` agree. Both ambiguities, the orientation of free pieces and fibre slips, are
left to the assembly complexity (Calegari–Freedman–Walker, §6). The framing of the glued annuli of
(4.3.1) as a step taken after the equalities `S ∩ A_F = S ∩ B_F` is circular, since the base
orbifold term is what produces them. *(Proof not in the literature: the statement as corrected,
the complexity `c_S♯`, the counterexample, the Euler genus and orientability terms, and all the
steps above.)*

*Needs:* §§1.3, 8.1–8.4; CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 5.2, 8.2;
GeometrizationAndItsConsequences §5.3; SeifertFiberedSpaces §§1.2, 3.1–3.4.

**Checks.**

- *Calegari–Freedman–Walker's `c_S` fails Lemma 4.22.* Let `Z` be Seifert fibred over the disc
  `D(2, 3)`, with the boundary of the base divided into arcs `s₁, f₁, s₂, f₂` in cyclic order and
  `σ_i`, `f_i` the vertical annuli over them, `p₁, p₂` the boundary circles of `σ₁` and `p₃, p₄`
  those of `σ₂`, `f₁` joining `p₂` to `p₃` and `f₂` joining `p₄` to `p₁`. Let `R` be connected of
  genus at least `1` with boundary `p₁ ⊔ p₂ ⊔ p₃ ⊔ p₄` and `S = R ∪ σ₁ ∪ σ₂`. Let
  `A = Z ∪_{f₁ ∪ f₂} C_A` and `B = Z' ∪_{g₁ ∪ g₂} C_B`, with `Z' ≅ Z` meeting `S` in `σ₁ ∪ σ₂` and
  with frontier annuli `g₁` from `p₂` to `p₄` and `g₂` from `p₃` to `p₁`, the boundary of its base
  reading `s₁, g₁, s₂⁻¹, g₂`, and `(C_A, f₁ ∪ f₂)`, `(C_B, g₁ ∪ g₂)` pared acylindrical with the
  rest of their boundary `R` (CharacteristicSubmanifoldsOfThreeManifolds §1.5). These exist: with
  `g = g(R) + 2`, an arc in a handlebody of genus `g − 1` meeting its boundary in two points is
  homotopic to an excellent arc (Myers, 1993, Theorem 1.1;
  CharacteristicSubmanifoldsOfThreeManifolds §8.2), whose exterior `M` is irreducible,
  `∂`-irreducible, anannular and atoroidal with connected boundary of genus `g`; for disjoint curves
  `c₁`, `c₂` on `∂M` whose union does not separate, `(M, N(c₁) ∪ N(c₂))` is pared acylindrical (in
  Thurston's sense for maps of annuli by the annulus theorem,
  CharacteristicSubmanifoldsOfThreeManifolds §5.2), and by hyperbolization
  (GeometrizationAndItsConsequences §5.3) it is hyperbolic with totally geodesic boundary. Then
  `A_F = Z`, `A_I = ∅`, `A_C = C_A`, likewise for `B`, and `A ≠ B` relative to `S`, the frontier
  annuli pairing the circles `p_i` differently. In each double the Seifert fibred piece is the
  double of `Z` over an annulus with four cone points, with two JSJ tori, the rest hyperbolic:
  `m' = 2`, `m = 5`, `n = 1`, `Σ eg = 0`. In `AB` the Seifert fibred piece `Z ∪ Z'` lies over a
  Möbius band with four cone points, its boundary torus `f₁ ∪ g₂ ∪ f₂ ∪ g₁` meets `S` in four
  circles, and `C_A ∪_R C_B` is hyperbolic: `m' = 1`, `m = 5`, `n = 1`, `Σ eg = 1`. All three have
  `Σ −χ° = 2(½ + ⅔) = 7/3`. So `c_S(AB)` is above both doubles at `−m'`. In `c_S♯` the three agree
  at `Σ −χ°` and `t_HH = 0`, and `t_SH` is `1` for `AB` against `2` for each double.
- *A torus component of `S`.* If `S₀ ⊂ S` is a torus of type C in `A` and of type F in `B`, next
  to a Seifert fibred `Z_B`, and `Σ −χ°` does not decide, `AA` has a JSJ torus with non-Seifert
  pieces on both sides, `Z_B ∪ Z̄_B` merges in `BB`, and `AB` has one torus of type `SH`: `AB` is
  below at `t_HH`, `0` against the average `½`, where `t_SH` alone would put it above.
- *Fibre mismatches.* If `B` is `A` with a torus component of `S` reglued so that the fibres of the
  adjacent Seifert fibred pieces do not match, `AB` has one more torus of type `SS` and one more
  piece, and is below at `−t_SS`; with two such components, or a piece glued to itself, `Σ eg`
  drops by `2` and decides.
- *`I`-bundles with hyperbolic base.* With `A_I = G × I`, and `B` containing `(G ∖ N(γ)) × I` and a
  component `Z_B` of `B_F` on `N(γ) × ∂I` for a nonseparating `γ`, `Σ −χ°` ties for every
  `κ(Z_B)` (`−χ(G) + κ(Z_B)` on both sides) and `AB` is below at `Σ eg`, with
  `Δ(n − t_SS) = −½`. For two disjoint separating curves `γ` (for `B`) and `δ` (for `A`) on a
  closed `G`, `Σ −χ°`, `t_HH`, `t_SH` and `Σ eg` all tie (`n − t_SS = 1` for all three) and `AB`
  is below at `−t_SS`, `4` against `2`.
- *Rectangles up to isotopy.* Let `Σ_A` be a single rectangle `R_A` on annuli `σ₀ ∪ σ₁` of `S`, and
  `Σ_B` a single rectangle `R_B` on `ρ₀ ⊋ σ₀` and `ρ₁ = σ₁`, the frontier annuli `α` of `R_A` and
  `β` of `R_B` having common boundary circles and `ρ₀ = σ₀ ∪ μ₀` with `μ₀` an annulus of `S ∩ A_C`.
  In `AB`, `α ∪ β` is a JSJ torus meeting `S` in two circles, `R_A ∪ R_B` a product collar of it,
  and `c_S♯` agrees on all three manifolds; the isotopy of `S` shrinking `ρ₀` onto `σ₀`, supported
  in `ρ₀`, makes `S ∩ A_S = S ∩ B_S`, as the conclusion states.

## Layer 9: hyperbolic complexity

### 9.1 Gluing rigidity by cusp shapes and the real length spectrum

Use the real length spectrum `σ(M)` of a finite-volume hyperbolic 3-manifold and its order
(GeometricConvergenceOfHyperbolicManifolds §5.2, unoriented and primitive or not; the manifold with
shorter geodesics is larger). For a cusp `C` with lattice `Λ ⊂ ℂ` of translations of a horosphere,
let `Θ(C) = Σ_{λ ∈ Λ} exp(−π|λ|²/covol(Λ))`, invariant under scaling and reflection and so
intrinsic to the cusp. Write `θ(t) = Σ_{a ∈ ℤ} e^{−πa²t}` and `g(y) = θ(y)θ(1/y) = √y θ(y)²`, the
value of `Θ` on the rectangular lattice `⟨1, iy⟩`.

Prove (Calegari–Freedman–Walker, Lemma 5.4, with the cusp term added): if `(A, S)`, `(B, S)` are
compact with interiors carrying finite-volume hyperbolic structures with totally geodesic boundary
`S`, and the two structures on `S` are isometric by an isometry isotopic to the identity, then
`(κ, desc{Θ(C)}, σ)`, with `κ` the number of cusps and the list over the cusps `C`, is strictly
smaller on `AB` than on one of `AA`, `BB`, or `(A, S) = (B, S)`. Route:

- *the number of cusps*: each annular cusp of `A` joins two cusps of `S`, and so does each one of
  `B`; the cusps of `AB` are the other cusps of `A` and of `B` and one cusp for each cycle of the
  graph on the cusps of `S` whose edges are the annular cusps of both sides, while a double has one
  cusp per annular cusp. So `κ(AB)` is at most the average of `κ(AA)` and `κ(BB)`, with equality
  with their maximum only if `A` and `B` pair the cusps of `S` in the same way, so that every
  transverse cusp of `AB` is formed from one annular cusp of each side;
- *the annular cusps*: put an annular cusp of `A` at `∞` with parabolic `x ↦ x + 1`; the cusp
  region is a strip `0 ≤ y ≤ h_A` between two vertical boundary planes, lifts of cusps of `S`, and
  since the isometry of `S` fixes the parabolic, the height `h_A` and the offset `r_A` (modulo `1`)
  of the gluing are invariants of `(A, S)`. The double has the rectangular lattice
  `⟨1, 2ih_A⟩`, two reflections in parallel planes composing to a translation, and `AB` has
  `⟨1, s + i(h_A + h_B)⟩` with `s ≡ r_A − r_B (mod 1)` once the pairings agree;
- *equal heights*: by Poisson summation in `x`,
  `Θ(⟨1, s + iH⟩) = √H Σ_{k, n} e^{−πH(k² + n²)} cos(2πnks)`, at most the value `g(H)` at `s = 0`,
  with equality only for `s ∈ ℤ` (the term `k = n = 1`); so for `h_A = h_B`, `Θ(AB) < Θ(AA)` unless
  `r_A ≡ r_B`;
- *different heights*: `Θ(AB) ≤ g(h_A + h_B)`, and `g` is strictly decreasing on `(0, 1]` and
  strictly increasing on `[1, ∞)`, so `g(h_A + h_B) < max(g(2h_A), g(2h_B))` for `h_A ≠ h_B`. The
  monotonicity: `d log g / du = φ(e^u) − φ(e^{−u})` for `y = e^u` and `φ(s) = sθ'(s)/θ(s)`, which is
  strictly increasing on `(0, ∞)` (Faulhuber–Steinerberger, *Optimal Gabor frame bounds for
  separable lattices and estimates for Jacobi theta functions*, Theorem 4.1, with their `θ₃ = θ`);
- *the cusp term*: the transverse cusps are paired terms and the other cusps of the pieces free
  terms of the lexicographic comparison lemma (§1.3), so either the list of `AB` is strictly below,
  or every transverse cusp has `h_A = h_B` and `r_A ≡ r_B`, and the identity of `S` extends to an
  isometry `N₀^A → N₀^B` of neighbourhoods of `S` together with the annular cusps;
- *the induction*: Calegari–Freedman–Walker's induction over the lengths `ℓ₁ < ℓ₂ < …` of `σ(AB)`,
  with base `N₀` and neighbourhoods `N_p^A → N_p^B` spanned by arcs, run with this dichotomy for an
  arc of a closed geodesic in `A` with endpoints on `S`: its lift joins two boundary planes of the
  universal cover that are either asymptotic, sharing a parabolic fixed point, when the arc is
  homotopic relative to `S` into a cusp neighbourhood and so into every `N_p`, or ultraparallel,
  when its class has a unique, strictly shortest orthogeodesic
  (GeometricConvergenceOfHyperbolicManifolds §5.3 items 2, 5 and 6), in `N_{p−1}` by induction if
  shorter than `ℓ_p/2`. With "short arc" read as "arc homotopic into `N_{p−1}`", the case split of
  the proof (all arcs of `A` in `N_{p−1}`, all arcs of `B` in `N_{p−1}`, or one orthogeodesic arc of
  length `ℓ_p/2` on each side) and its inequalities (5.2.3)–(5.2.4) hold as written, and
  cusp-crossing arcs never need an orthogeodesic representative;
- *the end*: `π₁(A)` is generated by `π₁(S)` and the classes of orthogeodesics, two boundary planes
  asymptotic at a cusp being joined through a third boundary plane disjoint from both, so for `p`
  large `π₁(N_p^A) → π₁(A)` is onto and the isometry extends to `A → B`.

Calegari–Freedman–Walker state Lemma 5.4 for `σ` alone and say that it "applies directly" to the
cusped case; their argument treats every arc as orthogeodesic. Whether `σ` alone suffices with
cusps is not decided here; the cusp term makes the induction start. *(Proof not in the literature:
the cusp term, the arc dichotomy and the modified lemma.)*

*Needs:* §1.3; GeometricConvergenceOfHyperbolicManifolds §§5.2, 5.3;
GeometrizationAndItsConsequences §§5.2–5.3; GeometricTopology §§7.2, 7.3.

**Checks.**
- *`B = A`.* All three spectra and cusp lists coincide, as they must.
- *The square is the minimum.* `g(y) = g(1/y)` by the Jacobi identity `θ(1/y) = √y θ(y)`, so the
  rectangular lattices `⟨1, iy⟩` and `⟨1, i/y⟩` have the same `Θ`, and `g` has its only critical
  point at `y = 1`.
- *The shear is seen at every height.* For `h_A = h_B = h` the deficit
  `√H Σ e^{−πH(k² + n²)}(1 − cos 2πnks)` with `H = 2h` is positive for `s ∉ ℤ`, exponentially small
  in `H` but nonzero.

### 9.2 The complexity `c_h`

Define `c_ch(M) = (−vol(M), κ(M), desc{Θ(C)}, σ(M))` for a connected finite-volume hyperbolic
3-manifold, the list over its cusps (§9.1), and for a closed irreducible 3-manifold `M` with
hyperbolic JSJ pieces `M_1, …, M_q`, `c_h(M) = (q, desc{c_ch(M_i)})` (Calegari–Freedman–Walker,
Definitions 5.21–5.22, with the cusp list and the count `q` added). Prove
(Calegari–Freedman–Walker, Theorem 5.23): for a surface `S` of finite type each of whose
components has negative Euler characteristic, and distinct pared pairs `(A, S)`, `(B, S)`
(Conventions 6; pared acylindrical, every component of `A` and `B` meeting `S`),
`desc{c_ch(AB_i)} < max(desc{c_ch(AA_i)}, desc{c_ch(BB_i)})` over the components. Route:
`vol(AB) ≥ min(vol(AA), vol(BB))`, with equality only if the three volumes agree and `S` is
totally geodesic (ScalarCurvatureAndHyperbolicVolume §7.5 for closed `S`, §8.8 with cusps); in the
equality case §9.1 applies, the two structures on `S` being isometric by an isometry isotopic to
the identity (GeometrizationAndItsConsequences §5.2, §5.3). For disconnected `A`, `B` the
components are paired by `C₀` and the lexicographic comparison lemma of §1.3 assembles them.

Calegari–Freedman–Walker state Theorem 5.23 for `S` without sphere or torus components and
`(A, S)` irreducible, atoroidal and acylindrical; the volume inequality needs every component of
`S` to have negative Euler characteristic and the pared annulus condition
(ScalarCurvatureAndHyperbolicVolume §8.5, Checks), which these hypotheses state.

Prove the Lemma Schema for `c_h` used in the prime complexity: for `(A, S)`, `(B, S)` as in §8.4,
such that `c_S♯(AB) = c_S♯(AA) = c_S♯(BB)` and, after an isotopy of `S`, `S ∩ A_S = S ∩ B_S`
(§8.5), either `c_h(AB) < max(c_h(AA), c_h(BB))`, or the three values agree and `A_C = B_C`
relative to `S_C`, with `S_C = S ∩ A_C = S ∩ B_C` (Conventions 7). The hypothesis
`S ∩ A_S = S ∩ B_S` excludes Calegari–Freedman–Walker's case of an `I`-bundle of `A` glued to a
component of `B_C`. Route:

- a component of `A_C` is pared acylindrical relative to `S_C`, its frontier annuli being annular
  cusps (CharacteristicSubmanifoldsOfThreeManifolds §6.3; ScalarCurvatureAndHyperbolicVolume §8.5);
  the hyperbolic pieces of `AA` meeting `S` are the doubles of the components of `A_C` (§8.4,
  doubles of simple pieces, with geometrization, GeometrizationAndItsConsequences §3.4), and those
  of `AB` are glued from components of `A_C` and of `B_C` along components of `S_C`, several
  components on one side possibly merging into one piece; a rectangle `R_A` of `A`, paired with
  `R_B` (§8.5), gives in `AB` the collar `R_A ∪ R_B` of the transverse cusp formed by their frontier
  annuli, which is the case the cusp count of §9.1 treats;
- counting: with `f_A`, `f_B` the numbers of hyperbolic pieces of `A`, `B` disjoint from `S`, and
  `a`, `b` the numbers of components of `A_C`, `B_C` meeting `S`, `AA` and `BB` have `2f_A + a` and
  `2f_B + b` hyperbolic pieces, and `AB` has `f_A + f_B + j`, with `j` the number of components of
  the bipartite graph on the components of `A_C` and `B_C` meeting `S`, joined along `S_C`; each
  component of that graph contains a vertex of each side, so `j ≤ min(a, b)`, and the count of
  `AB` is at most the average of the counts of the doubles, with equality with their maximum only
  if `a = b = j`, that is, the components of `A_C` and `B_C` are paired bijectively;
- when they are paired, the free pieces enter as free terms and the paired pieces as paired
  terms of the lexicographic comparison lemma (§1.3), with Theorem 5.23 for each pair, so either
  the second term is strictly below or the paired components of `A_C` and `B_C` agree relative to
  `S_C`.

*(Proof not in the literature: the count `q` and this Lemma Schema, which Calegari–Freedman–Walker
use without statement.)*

*Needs:* §§1.3, 8.4, 8.5, 9.1; ScalarCurvatureAndHyperbolicVolume §§7.5, 8.5, 8.8;
GeometrizationAndItsConsequences §§3.4, 5.2, 5.3; CharacteristicSubmanifoldsOfThreeManifolds §6.3.

**Checks.**
- *Equal volumes are not enough.* When `S` is totally geodesic in `AB` but `vol(A) ≠ vol(B)`,
  `2 vol(AB) = vol(AA) + vol(BB)` with `vol(AA) ≠ vol(BB)`, and `−vol(AB)` is strictly below the
  larger of `−vol(AA)`, `−vol(BB)`.
- *Merging.* If `A_C` has two components meeting the same component of `B_C`, `AB` has one
  hyperbolic piece where `AA` has two, and the count puts `AB` below.

## Layer 10: tensors for JSJ pieces

### 10.1 The vector spaces and the symmetry of piece tensors

For `m ≥ 2` let `V_m` be the complex vector space with basis `H₁(T²; ℤ/m) × {1, …, m}`, on which
`GL(2, ℤ)` acts through `GL(2, ℤ/m)` on the first factor (Calegari–Freedman–Walker, §6.3). For a
JSJ piece `X` with `c` cusps, a tensor `T_X ∈ ⊗_{cusps} V_m` *has the symmetry of `X`* when every
homeomorphism `h` of `X` acts by `h(T_l) = T_{h_*(l)}` if `h` preserves orientation and
`conj(T_{h_*(l)})` if it reverses it (6.3.1), with `T_{X̄} = conj(T_X)`. Prove: the mapping class
group of a finite-volume hyperbolic piece is its isometry group, finite
(GeometricTopology §7.3; GeometricTopologyPartII §8.3); for a Seifert piece with nonempty boundary
its action on the boundary is generated by the permutations of the boundary components, the
reflection, and arcs of Dehn twists (SeifertFiberedSpaces §5.3).

*Needs:* GeometricTopology §7.3; GeometricTopologyPartII §8.3; SeifertFiberedSpaces §5.3.

**Checks.**
- *Intersection of kernels.* The kernels of `GL(2, ℤ) → GL(2, ℤ/m)` for `m ≥ 2` have trivial
  intersection, so the family `(V_m)` sees every gluing matrix.

### 10.2 Block-positive tensors for Seifert pieces

For a Seifert piece `X` with unique fibering (§8.1) and a reflection `r` of `X` (an
orientation-reversing involution with two-dimensional fixed set), the cusps split into upper,
lower and horizontal. Define *property P* (Calegari–Freedman–Walker, Definition 6.11): for every
reflection and all inputs from the cone `V_m^+` at the horizontal cusps, the operator from the
lower to the upper cusps, after the projection `π` killing the fibre coordinate, is positive.
Prove that `X` admits a tensor `T̂_X` with property P, its entries depending only on the indices
modulo the fibre and algebraically generic otherwise (Calegari–Freedman–Walker, Lemma 6.12), by
the extravagant weighting of coincidences of §4.2.

Coincidences of indices at different cusps are compared through the identification of the
quotients `H₁(∂_iX; ℤ/m)/⟨f⟩` induced by the reflections, not through equality of coordinates in
the canonical base classes `b_i` of SeifertFiberedSpaces §5.5. One tensor `T̂_X` must have property
P for every reflection, so prove two facts about the reflections of `X`:

- a reflection reversing `f` induces the identity on the base, so every cusp is horizontal for it
  and it imposes no condition between cusps;
- every reflection `r` preserving `f` induces the same identification, `r_*(b_i) ≡ −b_{r(i)}`
  modulo `f`, so in base-class coordinates `x_i` it reads `x_{r(i)} ≡ −x_i`.

Hence the pairwise relation `x_i + x_j ≡ 0` between coordinates at distinct cusps is invariant
under every reflection, and the weights count the pairs of cusps satisfying it. Equality
`x_i ≡ x_j` would favour the wrong permutation, and property P would fail. The relation is not
transitive, so Calegari–Freedman–Walker's weighting of `k`-tuples of equal indices is replaced by
products over pairs. *(Proof not in the literature: the comparison through the reflections and the
pairwise weighting.)*

*Needs:* §§4.2, 8.1, 10.1; SeifertFiberedSpaces §5.3.

**Checks.**
- *Null directions.* The operator itself is only positive semidefinite, with null vectors
  `e_{b, f} − e_{b, f'}` differing in the fibre coordinate at one cusp (6.3.5); positivity holds
  after `π`.

### 10.3 Hyperbolic tensors and the middle third

For a hyperbolic piece `X` with isometry group `G`, build `T_X` from a tensor network on a
fundamental domain `W` of `G`: vertices at an `ε`-net of the thick part of `W`, the dual graph of
the Voronoi decomposition, algebraically independent generic vertex tensors, `|G|` copies of the
network (conjugated for orientation-reversing elements) contracted across the faces, and the
tensors `τ_{H(C)}` at each cusp `C` with stabilizer `H`, natural and satisfying the reflection
identity property (Calegari–Freedman–Walker, §6.3). Prove: `T_X` has exactly the symmetry of `X`
for `ε` small; for every reflection `r ∈ G` and inputs from `V_m^+` at the horizontal cusps, the
contraction factors as `T̃_Y† T̃_Y`, so it is positive semidefinite; and the labelled network
recovers `X` up to isometry. Define the *geometric middle third* (the boundary pieces of `AB`
glued along `S`, with a `T² × I` at each JSJ torus contained in `S`), the *algebraic middle third*
and the operator `H^m` assembled from the Seifert tensors, the `τ` tensors and identities, and
prove (Calegari–Freedman–Walker, Lemma 6.13): if the geometric middle third is `r`-symmetric,
`H^m` is positive on the subspace `Y` of the reduced symmetric products, the leg spaces and the
upper spaces `U_C`, for every `m`.

*Needs:* §§4.1, 10.1, 10.2; GeometricTopology §7.3; KleinianGroups §2.1 (Dirichlet domains,
`TauCeti.dirichletDomain`).

**Checks.**
- *The tensor must see all of `G`.* For a piece with a symmetry exchanging two cusps, a network on
  all of `X` built without `G`-equivariance has a strictly smaller symmetry group than `X`, and its
  contraction is not an invariant of the homeomorphism type.

## Layer 11: fibre slips

### 11.1 Fibre slips and their parameters

*Fibre slips*, regluings along JSJ tori by fibre-preserving homeomorphisms of the cusps of Seifert
pieces, are those of SeifertFiberedSpaces §5.4 (Calegari–Freedman–Walker, Definition 6.14).
Define *fish equivalence* of closed irreducible 3-manifolds and of elements of `Ṁ(S)`
(Calegari–Freedman–Walker, Definition 6.15): homeomorphism, relative to `S` for elements of
`Ṁ(S)`, after regluing the Seifert pieces by fibre slips. By SeifertFiberedSpaces §5.4
(Calegari–Freedman–Walker, Lemma 6.16), a fibre slip covering the identity of each base orbifold
is determined by one integer per Seifert piece, the sum of its fibre twist parameters, for JSJ
decompositions whose Seifert pieces are not `T² × I`. Prove that no `T² × I` piece occurs in the
JSJ decomposition of a closed irreducible 3-manifold other than a torus bundle (GeometricTopology
§8.5). Torus bundles need no separate treatment: a connected `A` with `S` incompressible in a torus
bundle is `T² × I`, whose double is `T³`, so a Sol torus bundle is never a double, and it occurs
only as a gluing `AB` below its doubles at `Σ eg` (§8.3) or as a closed component, a free term.

*Needs:* §8.3; SeifertFiberedSpaces §5.4; GraphManifolds §§2.4–2.6; GeometricTopology §8.5.

**Checks.**
- *Fibre slips are invisible to `c_S♯`.* A fibre slip changes the relative Euler numbers of the
  two adjacent pieces by opposite amounts; `c_S♯` sees `−|e|` only for closed pieces.

### 11.2 The gluing number

Define the gluing number `gn(P, X) ∈ ℤ[1/2]` of a Seifert piece `X` of a closed oriented
irreducible `P` with the repaired canonical base curves of SeifertFiberedSpaces §5.5
(minimizing over `∂_j b + k f_j`, through the orientation double cover of a nonorientable base),
and prove (Calegari–Freedman–Walker, Lemma 6.18): `gn` is an invariant of orientation-preserving
homeomorphisms of the pair `(X̃, X)` of `X` with its neighbours, changes sign under orientation
reversal, and so vanishes when an orientation-reversing homeomorphism of `X` extends over `X̃`. A
fibre slip with integer `t` of Lemma 6.16 (§11.1) changes `gn` by `−L t`, where `L > 0` is the
fibre pairing of SeifertFiberedSpaces §5.5, and by `−L̂ t` for a nonorientable base, `L̂` being
that of the double cover; the change is injective in `t` because `L ≠ 0`. Calegari–Freedman–Walker
say that `gn` changes by exactly the integer of Lemma 6.16; the factor `−L` is what they omit.

*Needs:* §11.1; SeifertFiberedSpaces §5.5.

**Checks.**
- *Half integers.* When the strictly convex quadratic `k ↦ Φ_j(∂_j b + k f_j)` of the marking
  (for a Seifert neighbour `Φ_j(x) = (x · f')²`, for a hyperbolic one the normalized squared
  length of the cusp) is minimized at two consecutive integers `k`, `k + 1`, then
  `ν_j = −(k + 1/2)` is a half-integer, so `gn ∈ ℤ[1/2]`.

### 11.3 Suitable tensors and domination

Call a Hermitian form `O` *dominant* over `O'` when `O − O'` is positive definite
(Calegari–Freedman–Walker, Definition 6.19). Define *suitable* tensors `T_{X, gn}` (Definition
6.20): the symmetry and property P of `T̂_X`, generic and distinct for distinct `gn`, and `T_{X, 0}`
dominating `T_{X, n}` for `n ≠ 0` after contraction with any horizontal inputs; prove they exist, by
`T_{X, n} = w(n) T̂_X` for a weight `w` with `w(0) − w(n) ≥ δ > 0` for all `n ≠ 0` (for example
`w(n) = 1/(1 + |n|)`), followed by a generic block-positive perturbation. Prove (Lemma 6.21) that
the form `H` contracted from the `T_{X_i, 0}` dominates every form `H'` obtained by replacing some
`T_{X_i, 0}` by `T_{X_i, n_i}`, `n_i ≠ 0`. Pin the coefficients: the perturbations are taken in the
ordered field `K = ℝ(x)` of real rational functions ordered at `0⁺` (`x` positive and smaller than
every positive real), tensors have entries in `K(i)`, and Hermitian forms, positivity and domination
are over `K`; Sylvester's criterion holds over `K` (§4.2) and the genericity lemma over any field of
characteristic zero (§4.1), so every later statement about `c_t^m` is read with values in `K`, a
linearly ordered set.

The perturbation must preserve, uniformly in the horizontal inputs and in `n`, both the strict
block positivity of the tensors, which keeps the dominated forms positive semidefinite on `Y`
(§10.3) for the corrected Lemma 6.22 below, and the domination of `T_{X, n}` by `T_{X, 0}`.
Route: both are strict inequalities with real margins. The contractions are multilinear in the
horizontal inputs, so it suffices to take the inputs in the compact simplex of unit vectors of the
cone `V_m^+`, where the unperturbed block positivity has a real positive margin by compactness and
the domination has margin at least `δ` times that of `T̂_X`; a perturbation `x · E`, with `E`
generic and bounded on the simplex, changes the forms by `x` times a form bounded by a real
constant, which does not affect a strict inequality with real margin, `x` being infinitesimal.
*(Proof not in the literature: this uniformity argument.)*

Prove Calegari–Freedman–Walker's Lemma 6.22 in the corrected form: if `O` dominates `O'` and
`O'` is positive semidefinite, then for all nonzero `x`, `y`,
`|⟨x, O'y⟩| < √(⟨x, Ox⟩⟨y, Oy⟩) ≤ max(⟨x, Ox⟩, ⟨y, Oy⟩)`. Without `O' ⪰ 0` it is false: for
`O = 0` and `O' = −I`, `O` dominates `O'` and `x = −y` gives `⟨x, O'y⟩ = |x|² > 0`. In the
application `O'` is block positive, the contraction of suitable tensors.

*Needs:* §§4.1, 4.2, 10.2, 10.3, 11.2.

**Checks.**
- *Domination with `O' = O`.* When no gluing number changes, `O' = O` and domination does not
  hold; then `Re⟨x, Oy⟩ ≤ (⟨x, Ox⟩ + ⟨y, Oy⟩)/2 ≤ max(⟨x, Ox⟩, ⟨y, Oy⟩)` for `O ⪰ 0`, with
  equality throughout only if `O(x − y) = 0` and `⟨x, Ox⟩ = ⟨y, Oy⟩`.

## Layer 12: assembly and Theorem A

### 12.1 The reflective complexity `c_r`

Call a JSJ torus of a closed irreducible 3-manifold *reflective* when an orientation-reversing
involution of the torus with exactly two fixed circles extends over the pieces on both sides, and
let `c_r(M)` be the number of reflective JSJ tori (Calegari–Freedman–Walker, Definitions 6.23–6.24).
Prove (Lemma 6.25): if `AB`, `AA`, `BB` are closed, irreducible and connected with equal `c_S♯` and
`c_h`, then `c_r(AB) < max(c_r(AA), c_r(BB))`, or the three agree and the geometric middle thirds
are homeomorphic relative to their boundary up to fibre slips. Route: Calegari–Freedman–Walker's
count `c_r = c_r(A) + c_r(B) + c_m`, the vertical JSJ tori of a double being reflective with fixed
set `T ∩ S`; for a torus between hyperbolic or vertically fibred pieces, the reflections extending
over a hyperbolic piece lie in `R_h = {diag(±1, ∓1)}` (with the two swaps on a square cusp, which
fix one circle and are excluded by the definition), and those over a vertically fibred piece in `R_v
= {[[±1, 0], [2k, ∓1]]}`. A reflection `P` on one side is carried across the gluing twisted by `U_n
= [[1, n], [0, 1]]` to `Q = U_n P U_n⁻¹`. For `P = diag(1, −1)`, `Q = [[1, −2n], [0, −1]]`, in `R_h
∪ R_v` only for `n = 0`; for `P = [[1, 0], [2k, −1]]`, `Q = [[1 + 2kn, −2n − 2kn²], [2k, −1 −
2kn]]`, in `R_h` only for `n = 0` and in `R_v` for `n = 0` and for `kn = −1`, when `Q = [[−1, 0],
[2k, 1]]` (`(k, n) = (±1, ∓1)`). That case needs vertically fibred pieces on both sides of the
torus, which does not occur: two vertically fibred pieces never meet along a vertical JSJ torus of
`AA`, hence of `AB` (Calegari–Freedman–Walker, proof of Lemma 6.25, whose computation accordingly
takes `P` in `R_h` only, where `n = 0` is the only solution). In `AA` the reflection
restricts to `diag(1, −1)` on `T`, with `e₁` the direction of `T ∩ S`, and extends over both
adjacent pieces `X`, `X'`; their fiberings are unique (§8.1), so it carries each fibre `f`, `f'` to
`±` itself; a vertical fibre meets `e₁` once, so `f = (a, ±1)`, and `±f = diag(1, −1)f` forces `a =
0`; likewise for `f'`, so `f = ±f'` and `X ∪_T X'` is Seifert fibred, against `T` being a JSJ torus.
The vertical JSJ tori of the middle thirds of `AB` and `AA` correspond, with the same adjacent
pieces and the same vertical or horizontal fiberings: the components of `A_S`, `B_S` meeting `S`
correspond and every JSJ torus crossing `S` meets it in two circles (§8.5), and `A_C = B_C` relative
to `S_C` (§9.2), and the middle thirds are built from these pieces. So no vertical JSJ torus of `AB`
has vertically fibred pieces on both sides either. Next to a horizontally fibred piece every
regluing is a fibre slip. *(Proof not in the literature: the deduction that the vertical JSJ tori
of the middle thirds correspond.)*

*Needs:* §§8.1, 8.5, 9.2, 11.1; CharacteristicSubmanifoldsOfThreeManifolds §6.6.

**Checks.**
- *Two fixed circles.* An orientation-reversing involution of `T²` fixes zero, one or two
  circles: `(x, y) ↦ (x, −y)` fixes two, the swap `(x, y) ↦ (y, x)` one, and
  `(x, y) ↦ (x + 1/2, −y)` none.
- *The order of the factors.* The equation `P U_n = U_{−n} Q` gives `Q = U_n P U_n`, which for
  `P = diag(1, −1)` is `diag(1, −1)` for every `n`, so it does not detect the twist; the
  conjugate `U_n P U_n⁻¹` does.

### 12.2 The tensor complexity and prime complexity

Define `c_t^m(M)` as the real part of the full contraction of the suitable tensors `T_{X, gn}` of
the Seifert pieces, the hyperbolic networks of Layer 10 and the identities on the cusps along the
JSJ graph of `M`, with values in the ordered field `K` of §11.3, and `c_t = (c_t^m)_{m ≥ 2}`
lexicographically. The contraction has values in `K(i)` and `c_t^m(M̄)` is the conjugate of
`c_t^m(M)` before the real part is taken; Calegari–Freedman–Walker use it unreduced, which is not
ordered and does not satisfy `c_p(M̄) = c_p(M)`. Define `c_p = (c_S♯, c_h, c_r, c_t)` on `Ṗ`.
Prove that `c_p` satisfies `(PC)` of §7.2 (Calegari–Freedman–Walker, Theorem 3.20, false for their
`c_p = (c_S, c_h, c_a)` by the first Check of §8.5). Route: a pair with a side `T² × I` or `K̃` is
decided by `c_S♯` alone, strictly or with `A = B` (§8.3); for pairs as in §8.4, assuming `c_S♯`,
`c_h`, `c_r` equal:

- by §8.5, §9.2 and §12.1 the middle thirds of `AB`, `AA`, `BB` differ by fibre slips, and `gn`
  vanishes on the Seifert pieces of the middle thirds of the doubles (§11.2);
- for each `m`, with `x = c_t^m(A^∼)` and `y = c_t^m(B^∼)` in `Y` (§10.3), `H^m` the operator of
  the middle third of the doubles and `H'^m` that of `AB`: `c_t^m(AA) = ⟨x, H^m x⟩`,
  `c_t^m(BB) = ⟨y, H^m y⟩` and `c_t^m(AB) = Re⟨x, H'^m y⟩`;
- if the fibre slip changes a gluing number, `H^m` dominates `H'^m` (Lemma 6.21) and `H'^m` is
  positive semidefinite on `Y`, so the corrected Lemma 6.22 (§11.3) gives
  `c_t^m(AB) < max(c_t^m(AA), c_t^m(BB))` for every `m`;
- otherwise `H'^m = H^m`, positive definite on `Y` (§10.3), and
  `Re⟨x, H^m y⟩ ≤ (⟨x, H^m x⟩ + ⟨y, H^m y⟩)/2 ≤ max(⟨x, H^m x⟩, ⟨y, H^m y⟩)` with equality only
  if `x = y`, when the three values agree;
- so each `m` gives the alternative "strictly below the maximum, or the three values agree and
  `c_t^m(A^∼) = c_t^m(B^∼)`", which composes over `m` (§1.3), the first `m` with
  `c_t^m(A^∼) ≠ c_t^m(B^∼)` deciding;
- finally, equal contractions for all `m` larger than the number of edges of the networks and than
  the entries of the gluing matrices reconstruct `A^∼` and `B^∼` relative to the middle third, up
  to symmetries of the Seifert cusps, and the gluing numbers, which suitable tensors record, remove
  the remaining fibre slips, so `(A, S) = (B, S)`.

Calegari–Freedman–Walker's proof deduces the lexicographic inequality for `c_t` from a strict
inequality `c_t^m(AB) < max(c_t^m(AA), c_t^m(BB))` for each `m`. That inequality fails for the `m`
at which the middle third of `AB` has the same gluing numbers as those of the doubles, where
domination is not available; the averaging bound of the fourth step supplies the alternative
there. *(Proof not in the literature: the equality branch and the real part.)*

*Needs:* §§1.3, 7.1, 7.2, 8.3, 8.5, 9.2, 10.3, 11.2, 11.3, 12.1.

**Checks.**
- *Reversal.* The contraction on `M̄` is the conjugate of that on `M`, so its real part is reversal
  invariant, as `(PC)` needs `c_p(M̄) = c_p(M)`.

### 12.3 Theorem A and its corollaries

Prove Theorem A (Calegari–Freedman–Walker): for every closed oriented surface `S`, the universal
pairing `⟨·, ·⟩_S` of oriented 3-manifolds is positive. Route: by §12.2 the function `c_p` satisfies
`(PC)`, so §7.2 makes `c = (c₀, c₁, c₂, c₃)` diagonally dominant, and §1.2 gives positivity.
Deduce:

- Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Theorem 3.3 (combinations of genus-`g`
  handlebodies with zero norm vanish);
- with §2.2: for distinct `(A, S)`, `(B, S)` there is no lightlike vector `A − B`, and every
  nonzero `v ∈ M(S)` has `⟨v, v⟩_S ≠ 0`.

Every step on which the proof of Theorem A rests now has an argument, here or in a supplier.
Calegari–Freedman–Walker's Lemma 4.22 and Theorem 3.20 are false as stated (§8.5, Checks), and the
published proof of Theorem A breaks there, though Theorem A is not refuted. The steps marked
*(proof not in the literature)* in Layers 7–12 that are argued here, and on which Theorem A rests,
are these: the term `c_κ` and the order of the steps of §7.2; the Euler genus and orientability
terms, the Euclidean cases and the mixed pairs (§§8.2–8.3); the adapted position, the doubles of
simple pieces, the base orbifold Lemma and Lemmas 1–2 (§8.4); the complexity `c_S♯` and the steps
of its Lemma Schema (§8.5); the cusp term `Θ`, the arc dichotomy and the modified Lemma 5.4 (§9.1),
with the monotonicity of `g` from Faulhuber–Steinerberger; the count `q` and the Lemma Schema for
`c_h` (§9.2); the pairwise weighting of §10.2; the uniform perturbation of §11.3; the
correspondence of vertical JSJ tori in §12.1; and the equality branch and real part of §12.2. Two
inputs come from CharacteristicSubmanifoldsOfThreeManifolds §6.3 in forms assembled there rather
than quoted from the literature: the embedded, simultaneous enclosing theorem and the pared
acylindricity of the complementary pieces.

Theorem A does not say that some unitary TQFT separates `A` and `B`
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Problem 1a); that question is not a target here.

*Needs:* §§1.2, 2.2, 7.2, 12.2.

**Checks.**
- *Waldhausen's theorem is recovered.* For distinct handlebodies `A`, `B` of genus `g` bounding
  `S`, both doubles are `#_g S¹ × S²`, which is amphichiral, so `⟨A − B, A − B⟩ ≠ 0` forces
  `AB̄ ≇ #_g S¹ × S²`: genus-`g` Heegaard splittings of `#_g S¹ × S²` are standard (Waldhausen),
  the input of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's proof of Theorem 3.3.

## Layer 13: the unoriented pairing

### 13.1 Orientation covers and the covering involution

Calegari–Freedman–Walker's theorem 7.1 asserts that for every closed surface `S`, orientable or
not, the unoriented universal pairing of 3-manifolds is positive. It is not a target here (Scope
and ownership): the published sketch fails at the recovery of the covering involution, and no
complete argument is known. Prove the reductions that the sketch contains, and the failure of its
remaining step:

- for `(A, S)` with `A` nonorientable, the orientation cover of `AB` is `ÃB̃` glued along `S̃`,
  and that of `AA` is the oriented double of `(Ã, S̃)`, the lift of the reflection being
  orientation-preserving and acting on `S̃` as the deck involution; route: the orientation cover
  of a union along `S` is the union of the orientation covers of the pieces, glued along the
  preimage of `S`, and on the double the reflection commutes with the deck involution;
- in a version of `c_ι` for nonorientable manifolds, count pairs `(P, θ)` of a prime of the cover
  with an orientation-reversing involution, free or with isolated fixed points (giving `ℝP³`
  summands of `P/θ`), in place of primes; the argument of §7.2 then separates free factors with
  the same cover;
- the step that fails: Calegari–Freedman–Walker claim that the number `b_θ(X)` of boundary
  components of `X/θ` determines the propagation of `θ` over a Seifert piece `X`, and that an
  isometric involution of a hyperbolic piece is determined by its germ. For `X = F × S¹` with `F`
  a disc with four holes at the corners of a square, the free orientation-reversing involutions
  `θ_h = ρ_h × (z ↦ −z)` and `θ_v = ρ_v × (z ↦ −z)`, for the reflections `ρ_h`, `ρ_v` in the
  midlines, both have `b_θ = 3` and pair the inner boundary components differently, and they agree
  near the outer boundary torus up to an exact germ: with `ψ` equal to the rotation by a quarter
  turn near the outer circle and the identity near the holes, `ψθ_vψ⁻¹` agrees with `θ_h` exactly
  near the outer torus and still pairs the holes as `θ_v` does. Propagation across JSJ tori
  carries only isotopy classes, which do not determine an isometric involution of a cusped piece.

*Needs:* §7.2; GeometricTopology §1.7.

**Checks.**
- *Orientable `A`.* If `A` is orientable its cover is `A ⊔ Ā` with `θ` the swap, and the
  involution is recovered from the decomposition into the two copies.
- *One cover, two quotients.* `S² × S¹` is the orientation cover of both `ℝP² × S¹` and the
  nonorientable `S²`-bundle over `S¹`, by different involutions: the cover alone does not
  determine the quotient, which is why the count uses pairs `(P, θ)`.

## Layer 14: dimension four

### 14.1 An exotic pair

Let `P = K3 # ℂP²‾` and `Q = 3ℂP² # 20ℂP²‾`. Prove:

- both are closed, smooth and simply connected with odd indefinite intersection forms of rank 23
  and signature `−17`, so their forms are isomorphic, both `3⟨1⟩ ⊕ 20⟨−1⟩` by the classification
  of odd indefinite unimodular forms (IntegralLattices Layer 6), and they are related by an
  orientation-preserving homotopy equivalence (FourManifolds §§1.3, 2.4, 7.2, with K3 the elliptic
  surface `E(2)`);
- `Q` has a metric of positive scalar curvature (PositiveScalarCurvature §§3.2–3.3, connected sums
  of `ℂP²` with the Fubini–Study metric and of `ℂP²‾`), so every Seiberg–Witten invariant of `Q`
  vanishes, `b₂⁺(Q) = 3 > 1` (SeibergWittenTheory §§5.2, 8.3: no solutions for `η` small at a
  metric of positive scalar curvature, and invariance);
- `P` is diffeomorphic, preserving orientation, to the blow-up `X̃` at a point `p` of the smooth
  quartic surface `X ⊂ ℂP³` (FourManifolds §7.2 for `E(2) ≅ X`, FourManifolds §6.1 for
  `X̃ ≅ X # ℂP²‾`);
- `X̃` is Kähler, hence symplectic with `b₂⁺ = 3`, and its canonical Seiberg–Witten invariant is
  `±1` (TaubesGromov §§0.2, 9.1). The Kähler form is a target here, no roadmap supplying Kähler
  forms on blow-ups: embed `X̃` as the closure of the graph of the projection
  `X ∖ {p} → ℂP²` from `p`, a complex submanifold of `ℂP³ × ℂP²`, restrict the Kähler form
  `pr₁*ω_FS + pr₂*ω_FS` (ComplexKahlerGeometry §7.2), and identify this embedded model with the
  blow-up of FourManifolds §6.1 by the incidence description of ComplexKahlerGeometry §7.4 near
  `p` and the identity away from it;
- `P` and `Q` are not diffeomorphic: a diffeomorphism preserves or reverses orientation, the
  second impossible as `b₂⁺(P) = 3 ≠ 20 = b₂⁻(Q)`, the first contradicting the invariance of the
  Seiberg–Witten invariants under orientation-preserving diffeomorphisms.

*Needs:* FourManifolds §§1.3, 2.4, 6.1, 7.2; IntegralLattices Layer 6;
PositiveScalarCurvature §§3.2, 3.3; SeibergWittenTheory §§5.2, 8.3; TaubesGromov §§0.2, 9.1;
ComplexKahlerGeometry §§7.2, 7.4.

**Checks.**
- *Orientation reversal of `Q`.* `Q̄ = 20ℂP² # 3ℂP²‾` has `b₂⁺ = 20`; `P` and `Q̄` are not even
  homotopy equivalent preserving orientation: an orientation hypothesis on homotopy equivalences
  of 4-manifolds is not empty.

### 14.2 Wall's theorem and the cork decomposition

Prove Wall's theorem: two closed smooth simply connected oriented 4-manifolds `M₁`, `M₂` with
isomorphic intersection forms are smoothly h-cobordant by an oriented h-cobordism (Wall, *On
simply-connected 4-manifolds*, Theorem 2). Route, following Wall:

- *bordism*: `M₁` and `M₂` have equal signatures, so they are oriented bordant, `Ω₄^SO ≅ ℤ` by the
  signature (TangentialBordism §8.4); surgery on circles in the interior of a bordism `W⁵` makes it
  simply connected (SurgeryTheory §6.1), and surgery on embedded 2-spheres with trivial normal
  bundles reduces `H₂(W, M₁)` until `W` is built from `M₁` by 2- and 3-handles, as in Wall's
  Theorem 1;
- *the middle step*: Wall's Lemma 2 gives a handlebody `H ⊂ W` of 0- and 2-handles with
  `W − int H` a simply connected h-cobordism to `∂H`, and the isometry of forms gives an
  automorphism of the form of `∂H` carrying one Lagrangian to the other, which is realized by a
  diffeomorphism and used to reglue `H`. For even forms these are the two items of
  TopologicalManifolds §3.5 on Wall's realization of the automorphisms of the form of
  `#_r (S² × S²)` and on bounding with a prescribed kernel. For odd forms, as for the pair
  of §14.1, `H` contains twisted `D³`-bundles over `S²` and `∂H = #_r (ℂP² # ℂP²‾)`. For `r ≥ 2`,
  sliding one twisted 2-handle of `H` over another makes it untwisted, so that
  `∂H ≅ #_{r−1} (ℂP² # ℂP²‾) # (S² × S²)` (on the boundary, `ℂP² # (S² × S²) ≅ 2ℂP² # ℂP²‾`), and
  the realization of every automorphism of its form by a diffeomorphism (Wall, *Diffeomorphisms of
  4-manifolds*, Theorem 2) is proved here by the handle slides of the even case. For `r = 1` the
  automorphisms of `⟨1⟩ ⊕ ⟨−1⟩` are the four sign changes, realized by complex conjugation on the
  summands `ℂP²` and `ℂP²‾`.

Prove that a smooth 5-dimensional h-cobordism with connected ends has a handle decomposition with
handles of index 2 and 3 only. Route: cancel 0-handles against 1-handles and 5-handles against
4-handles (CerfTheory §3.2a, creation and cancellation); trade each 1-handle for a 3-handle as in
WhiteheadTorsionAndSCobordism §5.3, using that `π₁` of the incoming end maps onto `π₁(W)`, the
attaching circle of the new 2-handle being embedded in the 4-dimensional level and isotopic to any
homotopic circle by general position, which is what the dimension bound `n + 1 ≥ 6` is used for
there; dually for the 4-handles.

Prove the decomposition of Curtis–Freedman–Hsiang–Stong and Matveyev in the form used by
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang (§4, conditions (1) and (2)): a smooth simply
connected 5-dimensional h-cobordism `(W; P, Q)` contains a sub-h-cobordism `(X; M, M')` with
`X ≅ B⁵`, its complement a product, `M` and `M'` contractible, `M ∪_∂ M̄' ≅ S⁴`, and the doubles
`M ∪ M̄` and `M' ∪ M̄'` diffeomorphic to `S⁴`. Route: with handles of index 2 and 3 only, engulf the
ascending and descending spheres in the middle level in `N` homotopy equivalent to a wedge of
2-spheres, and choose the 2-handles of `N` so that the presentations of the trivial group read from
`M = N/A` and `M' = N/D` are Andrews–Curtis trivial, so that `M × I ≅ B⁵ ≅ M' × I`
(CerfTheory §3.2a for the handle cancellation in dimension five).
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang carry out the model case and state that the general
configuration needs only more notation. Their condition (3), an involution of `∂M`, is not used
below. *(Proof not in the literature beyond that model case.)*

*Needs:* §14.1; TopologicalManifolds §3.5; TangentialBordism §8.4; SurgeryTheory §6.1;
CerfTheory §3.2a; WhiteheadTorsionAndSCobordism §5.3; FourManifolds §2.4.

**Checks.**
- *The double needs the choice of handles.* The double of a contractible 4-manifold `M` built
  from 0-, 1- and 2-handles is the boundary of `M × I`, a homotopy 4-sphere; it is `S⁴` when the
  presentation of `π₁` read from the handles is Andrews–Curtis trivial, which is not known in
  general, so the route chooses the handles.
- *Odd forms are not hyperbolic.* `⟨1⟩ ⊕ ⟨−1⟩` contains the Lagrangian spanned by `(1, 1)` but no
  complementary isotropic vector `(a, b)` with `a − b = ±1`, since `a² = b²`; so the even route
  does not apply verbatim to odd forms.

### 14.3 Unitary TQFTs and homotopy equivalent 4-manifolds

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 4.1, corrected): no unitary
4-dimensional TQFT distinguishes two smooth closed simply connected oriented 4-manifolds related
by an orientation-preserving homotopy equivalence. Route: by FourManifolds §2.4 their forms are
isomorphic, and by §14.2 they are `C ∪_S M` and `C ∪_S M'` with `S = ∂M`; `x = M − M'` has
`⟨x, x⟩_S = [M ∪ M̄] − [M ∪ M̄'] − [M' ∪ M̄] + [M' ∪ M̄'] = S⁴ − S⁴ − S⁴ + S⁴ = 0`, so
`Z(M) = Z(M')` by §2.2 and `Z(C ∪ M) = Z(C ∪ M')`.

The published statement omits the orientation: `ℂP²` and `ℂP²‾` are simply connected and homotopy
equivalent (they are the same manifold), and the invertible theory `Z(W) = e^{iασ(W)}` with
`α ∉ πℤ` takes the values `e^{iα}` and `e^{−iα}` on them. Prove that it is a unitary TQFT: it is
unitary as `σ(W̄) = −σ(W)`, and functorial by Novikov additivity for gluing along whole closed
boundary components, other boundary allowed: `σ(W ∪_Y W') = σ(W) + σ(W')` for compact oriented
4-manifolds glued along a union `Y` of closed components of their boundaries. This form is a
target here: FourDimensionalTorusSurgery §4.4 states additivity for a closed union `W ∪ W'`, and
no roadmap on main states it. Route: the Mayer–Vietoris argument of the
closed case, with the boundary terms that do not meet `Y` unchanged, which is Wall's
non-additivity formula with empty corner.

*Needs:* §§2.2, 14.1, 14.2; FourManifolds §2.4; FourDimensionalTorusSurgery §4.4.

**Checks.**
- *The vector is nonzero.* For the pair of §14.1, `M ≠ M'` in `Ṁ_4(S)`: otherwise `P ≅ Q`.
- *`α` must avoid `πℤ`.* For `α ∈ πℤ`, `e^{iα} = e^{−iα}` and the theory does not separate `ℂP²`
  from `ℂP²‾`.

### 14.4 Non-positivity in dimension four

Prove: the oriented universal pairing of dimension four is not positive. Route: for the pair
of §14.1 and the cork of §14.2, `x = M − M'` is nonzero (§14.3, Checks) and lightlike (§14.3). Prove
the same for the unoriented pairing: the computation of `⟨x, x⟩` is unchanged, and `M ≠ M'` as
unoriented bounded manifolds because a diffeomorphism `P → Q` must preserve orientation (§14.1).

*Needs:* §§14.1–14.3.

**Checks.**
- *Lightlike, not zero.* `⟨x, x⟩_S = 0` while `x` has two distinct basis elements with
  coefficients `1` and `−1`.

### 14.5 s-cobordant 4-manifolds

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 4.2, corrected): no unitary
4-dimensional TQFT distinguishes closed oriented 4-manifolds `P`, `Q` related by a smooth oriented
s-cobordism, a smooth h-cobordism `W` with `∂W = P̄ ⊔ Q` as oriented manifolds and vanishing
Whitehead torsion (WhiteheadTorsionAndSCobordism §3.1). Route: with a handle decomposition of `W`
by handles of index 2 and 3 only (§14.2), its handle chain complex
(WhiteheadTorsionAndSCobordism §5.1) is `ℤ[π]ᵏ → ℤ[π]ᵏ` with a matrix representing the torsion,
which after handle slides (WhiteheadTorsionAndSCobordism §5.3) is the identity; in the middle level
the ascending and descending spheres then have equivariant intersection numbers of the identity
matrix, and finger moves (FourManifolds §3.2) make `π₁` of their complement map isomorphically
(Freedman–Quinn, *Topology of 4-manifolds*, §7.1D); thicken them with immersed Whitney discs to `N`
and the sub-s-cobordism `(X; M, M')` with `X ≅ ♮_k S¹ × B⁴`, so `M ∪ M̄' ≅ #_k S¹ × S³`; show the
doubles `M ∪ M̄` and `M' ∪ M̄'` are `#_k S¹ × S³` by reading a presentation of the free group from
the model diagram; conclude as in §14.3 with `#_k S¹ × S³` in place of `S⁴`.
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang carry out the model configuration. *(Proof not in
the literature beyond that model case.)*

The published statement, for smoothly s-cobordant 4-manifolds that its proof takes to be
oriented, omits the orientation of the s-cobordism: `ℂP² × [0, 1]` is an s-cobordism from `ℂP²` to
`ℂP²‾` when its ends are not required to carry the boundary orientations, and the theory of §14.3
separates them.

*Needs:* §§2.2, 14.2, 14.3; WhiteheadTorsionAndSCobordism §§3.1, 5.1–5.3; FourManifolds §3.2.

**Checks.**
- *Simply connected case.* For `k = 0` this is §14.3 for h-cobordant manifolds, an s-cobordism
  being an h-cobordism when `π₁ = 1`.

## Downstream consumers

- No roadmap consumes this one: it is an endpoint of the family of 3-manifold roadmaps.
- TopologicalQuantumFieldTheories §3.2 states that a combination of bordisms with zero Gram norm
  vanishes in every unitary TQFT. That roadmap leaves universal pairings, their positivity in every
  dimension and every statement about them to this one, which plans dimensions at most four (Scope
  and ownership); Theorem A (§12.3) and §§14.3–14.5 are the statements a reader of that roadmap is
  sent to.

## Scope and ownership

This roadmap owns: universal pairings of manifolds, manifold–submanifold pairs, tangles and labelled
graphs, and their positivity, in dimensions at most four; diagonal dominance and the lexicographic
comparison lemma; Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Lemma 2.3, Theorems 2.1, 3.1, 3.3,
4.1, 4.2 and Lemma 3.2; Calegari–Freedman–Walker's Theorem A, its complexities `c₀`, `c₁`, `c₂`,
`c₃`, `c_h`, `c_r`, `c_t` and their Lemma Schemas, the corrected Seifert fibred complexity `c_S♯`
and its Lemma Schema, the counterexample to Lemma 4.22 and Theorem 3.20, Lemma 5.4, Theorem 5.23,
Lemma 3.18 with its Claim, the graph positivity theorems 6.6–6.9 with Lemmas 6.5 and 6.10, the
tensors of §§6.3–6.4 and Lemmas 6.12, 6.13, 6.18, 6.21, 6.22, 6.25, and the reductions and
counterexample of §13.1; Wall's h-cobordism theorem for simply connected 4-manifolds, the
elimination of 0- and 1-handles from 5-dimensional h-cobordisms and the cork decomposition, in the
forms of §14.2; the Kähler form on the blown-up quartic and Novikov additivity along closed boundary
components (§§14.1, 14.3).

Not here:

- dimensions five and higher: Kreck–Teichner's non-positivity in dimensions at least five has no
  owner in Tau Ceti;
- Calegari–Freedman–Walker's theorem 7.1, the positivity of the unoriented pairing of dimension
  three, which is not proved here or elsewhere (§13.1 proves its reductions and the failure of the
  published sketch); its §7.2 (orbifolds) and §7.3 (tangles in dimension three), which that paper
  only sketches; its Question 1.3, Conjecture 5.13 and Conjecture C.1;
- the separation of manifolds by a single unitary TQFT (Freedman–Kitaev–Nayak–Slingerland–Walker–
  Wang, Problems 1a–1b);
- TQFTs, unitarity and the finite gauge theories (TopologicalQuantumFieldTheories); the volume
  inequalities of Calegari–Freedman–Walker §§5.1, 5.3 (ScalarCurvatureAndHyperbolicVolume); the
  real length spectrum and orthogeodesics (GeometricConvergenceOfHyperbolicManifolds); sphere
  systems and Laudenbach's theorems (SphereSystemsInThreeManifolds); the relative characteristic
  submanifold (CharacteristicSubmanifoldsOfThreeManifolds); mapping classes of Seifert pieces and
  canonical base curves (SeifertFiberedSpaces); every decomposition theorem for 3-manifolds;
  Whitehead torsion and the s-cobordism theorem (WhiteheadTorsionAndSCobordism).

## Exact supplier contracts

### From Mathlib

`Finsupp`, `Multiset`, `Multiset.sort`, `List.Lex`, `MvPolynomial`, `AlgebraicIndependent`,
`TensorProduct`, `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.PosDef.det_pos`,
`Matrix.PosSemidef.fromBlocks₁₁`, `Matrix.det_fromBlocks₁₁`, `real_inner_le_norm`.

### From Tau Ceti

`TauCeti.Manifold.Orientation`, `TauCeti.IsPrimeManifold`,
`TauCeti.KneserPrimeDecompositionTheorem`, `TauCeti.MilnorPrimeDecompositionTheorem`,
`TauCeti.JSJTheorem`, `TauCeti.IsIncompressible`, `TauCeti.MostowRigidity`,
`TauCeti.HeegaardSplitting`.

### From TauCetiRoadmap.TopologicalQuantumFieldTheories

§1.4 (the bordism categories `Bord_n^SO`, `Bord_n^O`, the dagger), §3.1 (unitary TQFTs), §3.2
(positivity of partition functions, the third item and the Gram matrix), §8.4 (the real
Dijkgraaf–Witten package), §11.1 (separation by finite gauge theories, three-dimensional form).

### From TauCetiRoadmap.GeometricTopology

§1.7 (classification of compact surfaces), §4.9 (unique factorization of knots, the knot
monoid), §7.2 (Mostow rigidity), §7.3 (finite-volume hyperbolic manifolds, finite isometry group
`≅ Out(π₁)`), §§8.1–8.5 (Dehn's lemma, the loop and sphere theorems, prime decomposition, Haken
manifolds, Seifert fibred spaces, the JSJ theorem).

### From TauCetiRoadmap.GeometricTopologyPartII

§§8.1–8.2 (the JSJ decomposition, closed and relative), §8.3 (Waldhausen's isotopy theorem,
`π₀ Homeo ≅ Out(π₁)` for Haken manifolds).

### From TauCetiRoadmap.SphereSystemsInThreeManifolds

§1.2 (sphere and disc systems), §§2.1–2.4 (sum graphs, relative sum graphs, realization), §§3.2–3.4
(uniqueness of sum graphs, the relative theorem, Singer moves).

### From TauCetiRoadmap.GeometrizationAndItsConsequences

§3.4 (geometrization; JSJ pieces are Seifert fibred or finite-volume hyperbolic), §5.1 (doubles
of acylindrical manifolds), §§5.2–5.3 (totally geodesic boundary structures, closed and pared),
§7.4 (residual finiteness of compact 3-manifold groups).

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

§1.5 (pared manifolds), §3.1 (the gluing lemma, Calegari–Freedman–Walker's Remark 3.21), §4.1
(essential annuli and tori in Seifert fibred spaces), §4.3 (small pieces), §5.2 (the annulus
theorem), §6.2 (uniqueness, simple pieces), §6.3 (the enclosing theorem, in its homotopy and
embedded simultaneous forms, and the pared acylindricity of the complementary pieces), §6.4
(`Σ_CFW`, insulators, the decomposition of Remark 4.21, uniqueness), §6.5 (comparison with the JSJ
tori), §6.6 (characteristic submanifolds and gluing; a JSJ torus meets `S` in a nonempty even number
of circles), §8.2 (Myers' theorem on excellent `1`-manifolds).

### From TauCetiRoadmap.SeifertFiberedSpaces

§1.2 (orbifold Euler characteristic, multiplicativity), §§3.1–3.4 (horizontal surfaces,
sufficiently large spaces, `I`-bundles, `K̃`), §5.1 (the two fiberings of `K̃`), §5.2 (big
centre, corrected, with the Hantzsche–Wendt manifold), §5.3 (the boundary action of a bounded
piece), §5.4 (fibre slips, excluding `T² × I`), §5.5 (canonical base curves and the gluing number,
repaired, with the change `−L Σⱼ nⱼ` under a fibre slip).

### From TauCetiRoadmap.GraphManifolds

§§2.4–2.6 (relative Euler number, change of section, additivity, classification relative to
sections).

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

§5.2 (the real length spectrum, its order and multiplicity convention), §5.3 (totally geodesic
boundary, doubles, orthogeodesics, cusp-crossing arcs and their length bound, the decomposition of
closed geodesics of the double).

### From TauCetiRoadmap.ScalarCurvatureAndHyperbolicVolume

§7.5 and §8.8 (`2 vol(AB) ≥ vol(AA) + vol(BB)`, equality iff `S` is totally geodesic, and
`vol(AB) ≥ min(vol(AA), vol(BB))` with equality only if the three agree and `S` is totally
geodesic), §8.5 (the topology of the gluing, pared hypotheses).

### From TauCetiRoadmap.KleinianGroups

§2.1 (Dirichlet fundamental domains, `TauCeti.dirichletDomain`).

### From TauCetiRoadmap.FourManifolds

§1.3 (connected-sum comparisons), §2.4 (intersection forms and the homotopy classification), §3.2
(immersion data, finger and Whitney moves), §6.1 (the blow-up of a complex surface at a point and
`X̃ ≅ X # ℂP²‾`), §7.2 (the elliptic surfaces, `E(2)` and the quartic comparison).

### From TauCetiRoadmap.IntegralLattices

Layer 6 (6A, the indefinite classification: odd indefinite unimodular forms are
`⟨1⟩^{t₊} ⊕ ⟨−1⟩^{t₋}`).

### From TauCetiRoadmap.TopologicalManifolds

§3.5 (Wall's realization of the automorphisms of the form of `#_r (S² × S²)` by diffeomorphisms,
and a simply connected 4-manifold with hyperbolic form bounding with a prescribed kernel).

### From TauCetiRoadmap.WhiteheadTorsionAndSCobordism

§3.1 (the torsion of a homotopy equivalence and of an h-cobordism), §5.1 (the handle chain
complex), §5.2 (the Whitney trick with fundamental group), §5.3 (handle trading and normal form).

### From TauCetiRoadmap.SurgeryTheory

§6.1 (surgery on embedded spheres in a manifold, here on circles in a 5-dimensional bordism).

### From TauCetiRoadmap.TangentialBordism

§8.4 (the low bordism groups, `Ω₄^SO ≅ ℤ` detected by the signature).

### From TauCetiRoadmap.CerfTheory

§3.2a (ordered handle decompositions of a Morse datum, cancellation of a pair of handles whose
belt and attaching spheres meet in one point, handle slides).

### From TauCetiRoadmap.FourDimensionalTorusSurgery

§4.4 (Novikov additivity of the signature for a closed union).

### From TauCetiRoadmap.PositiveScalarCurvature

§3.2 (the surgery theorem), §3.3 (connected sums).

### From TauCetiRoadmap.SeibergWittenTheory

§5.2 (vanishing at positive scalar curvature), §8.3 (invariance).

### From TauCetiRoadmap.TaubesGromov

§0.2 and §9.1 (`SW⁰ = Gr`, the canonical class of a symplectic 4-manifold).

### From TauCetiRoadmap.ComplexKahlerGeometry

§7.2 (the Fubini–Study form), §7.4 (the incidence blow-up).

## References

- D. Calegari, M. H. Freedman and K. Walker, *Positivity of the universal pairing in 3
  dimensions*, J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208.
- M. H. Freedman, A. Kitaev, C. Nayak, J. K. Slingerland, K. Walker and Z. Wang, *Universal
  manifold pairings and positivity*, Geom. Topol. 9 (2005), 2303–2317.
- I. Agol, P. Storm and W. P. Thurston, *Lower bounds on volumes of hyperbolic Haken
  3-manifolds*, J. Amer. Math. Soc. 20 (2007), 1053–1077.
- C. L. Curtis, M. H. Freedman, W. C. Hsiang and R. Stong, *A decomposition theorem for
  h-cobordant smooth simply-connected compact 4-manifolds*, Invent. Math. 123 (1996), 343–348.
- R. Matveyev, *A decomposition of smooth simply-connected h-cobordant 4-manifolds*, J.
  Differential Geom. 44 (1996), 571–582.
- C. T. C. Wall, *On simply-connected 4-manifolds*, J. London Math. Soc. 39 (1964), 141–149.
- C. T. C. Wall, *Diffeomorphisms of 4-manifolds*, J. London Math. Soc. 39 (1964), 131–140.
- M. H. Freedman and F. Quinn, *Topology of 4-manifolds*, Princeton University Press (1990).
- A. Hatcher, *Notes on basic 3-manifold topology*, 2007, Theorem 2.3.
- M. Faulhuber and S. Steinerberger, *Optimal Gabor frame bounds for separable lattices and
  estimates for Jacobi theta functions*, J. Math. Anal. Appl. 445 (2017), 407–422; arXiv:1601.02972
  (Theorem 4.1: `sθ₃'(s)/θ₃(s)` is strictly increasing on `(0, ∞)`).
- F. Laudenbach, *Topologie de la dimension trois: homotopie et isotopie*, Astérisque 12 (1974).
- J. Hempel, *Residual finiteness for 3-manifolds*, in *Combinatorial group theory and topology*,
  Ann. of Math. Stud. 111 (1987), 379–396.
- C. H. Taubes, *The Seiberg–Witten invariants and symplectic forms*, Math. Res. Lett. 1 (1994),
  809–822.
- E. Witten, *Monopoles and four-manifolds*, Math. Res. Lett. 1 (1994), 769–796.
- M. Kreck and P. Teichner, *Positivity of topological field theories in dimension at least 5*,
  J. Topol. 1 (2008), 663–670 (outside the scope of this roadmap).
