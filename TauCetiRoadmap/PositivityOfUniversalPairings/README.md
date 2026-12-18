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
every closed surface (Calegari, Freedman and Walker), and not positive in dimension four.

The headline theorems are these.

- *Diagonal dominance.* A pairing is positive as soon as some complexity on closed manifolds puts
  every off-diagonal gluing `A ∪_S B̄`, `A ≠ B`, strictly below one of the doubles `A ∪_S Ā`,
  `B ∪_S B̄` (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 2.3; Calegari–Freedman–Walker,
  Lemma 2.5). The lexicographic comparison lemma of §1.3 assembles such complexities from
  multisets of simpler ones, and replaces several case analyses of Calegari–Freedman–Walker that
  are incomplete as written.
- *Low dimensions.* The universal pairings of dimensions one and two are positive, oriented and
  unoriented, and so are the pairings of manifold–submanifold pairs in these dimensions
  (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 2.1 and Remark 2.4). The pairing of
  one-string tangles in the 3-ball is positive, by the unique factorization of knots
  (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 3.1).
- *Graphs.* The universal pairings of finite labelled graphs glued along cut points, with or
  without vertex symmetries, and along subgraphs of fully symmetric vertices, are positive
  (Calegari–Freedman–Walker, Theorems 6.6–6.9).
- *Theorem A.* For every closed oriented surface `S` the universal pairing of oriented 3-manifolds
  is positive (Calegari–Freedman–Walker, Theorem A). The proof builds a lexicographic complexity
  from the components, finite gauge theory partition functions, sphere systems, prime factors, the
  Seifert fibred and hyperbolic pieces of the JSJ decomposition and a tensor network assembled along
  the JSJ graph. This roadmap repairs the steps where the published argument fails: the prime terms
  of `c₃` do not see which primes share a component (two closed manifolds built from lens spaces
  defeat them, §7.1), the comparison in the Claim of Theorem 3.27 and the lexicographic step of the
  proof of Theorem 3.20 do not give strict inequalities, Lemma 6.22 is false without positivity of
  the dominated form, the tensor complexity is complex-valued, and Lemma 4.22 claims more than its
  complexity can see. The cusped case of Lemma 5.4 is stated with an additional step that the
  literature does not supply.
- *Hyperbolic gluing rigidity.* If `(A, S)` and `(B, S)` are pared acylindrical, the pair
  `(−vol, σ)` of minus the volume and the real length spectrum is strictly larger on one of the
  doubles `AA`, `BB` than on `AB`, unless `(A, S) = (B, S)` (Calegari–Freedman–Walker, Lemma 5.4
  and Theorem 5.23).
- *Unoriented.* The unoriented universal pairing of dimension three is stated as a target
  (Calegari–Freedman–Walker, theorem 7.1); the published sketch fails at the step that recovers
  the covering involution, and §13.1 states the equivariant reconstruction that the proof needs.
- *Dimension four.* The universal pairing of dimension four, oriented or unoriented, is not
  positive: the two halves of a cork, glued to the rest of an exotic pair of simply connected
  4-manifolds, differ by a nonzero lightlike vector. Consequently unitary TQFTs do not distinguish
  smooth simply connected 4-manifolds related by an orientation-preserving homotopy equivalence,
  nor smoothly s-cobordant ones (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorems 4.1 and
  4.2, the first with the orientation hypothesis that its statement omits).

The roadmap sits at the end of the family of 3-manifold roadmaps that also leads to Agol's virtual
Haken theorem. TopologicalQuantumFieldTheories supplies unitary TQFTs and the finite gauge
theories; SphereSystemsInThreeManifolds the sum graphs of sphere systems;
CharacteristicSubmanifoldsOfThreeManifolds and SeifertFiberedSpaces the relative characteristic
submanifold and the mapping classes of Seifert pieces; GeometricConvergenceOfHyperbolicManifolds
the real length spectrum and orthogeodesics; ScalarCurvatureAndHyperbolicVolume the volume
inequality for gluings along acylindrical manifolds. This roadmap owns every statement about
universal pairings and the complexity functions built for them.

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

Define *gluing data* as types `X` (bounded objects) and `Y` (closed objects), a map
`glue : X → X → Y`, `glue(a, b) = A ∪_S B̄`, and an involution `rev` of `Y` with
`glue(b, a) = rev(glue(a, b))`. Define the universal pairing on `ℂ[X] = X →₀ ℂ` by
`⟨v, w⟩ = Σ conj(v_a) w_b [glue(b, a)] ∈ ℂ[Y]` and call it *positive* when `⟨v, v⟩ = 0` only for
`v = 0`; a *lightlike vector* is a nonzero `v` with `⟨v, v⟩ = 0`. Prove:

- `⟨w, v⟩ = rev_*(conj ⟨v, w⟩)`, where `rev_*` is the map induced on `ℂ[Y]` and `conj` conjugates
  coefficients; so `⟨v, v⟩` is fixed by `rev_* ∘ conj`;
- if gluing data `D'` maps to `D` by injections `X' → X`, `Y' → Y` commuting with `glue`, then
  positivity of `D` implies positivity of `D'`.

**Checks.**
- *Lightlike vectors exist without positivity.* For `X = {a, b}`, `Y = {y₀, y₁}`, `rev = id`,
  `glue(a, a) = glue(b, b) = y₀` and `glue(a, b) = glue(b, a) = y₁`, the vector `a − b` has
  `⟨a − b, a − b⟩ = 2y₀ − 2y₁ ≠ 0`, while if also `y₁ = y₀` it is lightlike: two distinct
  objects whose three gluings coincide.
- *The conjugation is needed.* With a bilinear pairing the coefficient of a double
  `y = glue(a, a) = glue(b, b)` in the square of `a + i b` is `1 + i² = 0`, so the top-coefficient
  argument for positivity fails; with the sesquilinear pairing it is `|1|² + |i|² = 2`.

*Needs:* Mathlib `Finsupp`.

### 1.2 Diagonal dominance

A complexity `c : Y → O` into a partial order is *diagonally dominant* when for all `a ≠ b`,
`c(glue(a, b)) < c(glue(a, a))` or `c(glue(a, b)) < c(glue(b, b))`. Prove that diagonal dominance
implies positivity (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 2.3;
Calegari–Freedman–Walker, Lemma 2.5): for `v ≠ 0`, choose a maximal value `m` of `c` among the
gluings `glue(a, b)` with `a, b` in the support of `v`; every gluing with value `m` is a double,
and the coefficient of a double `y` with `c(y) = m` in `⟨v, v⟩` is `Σ |v_a|²` over the `a` with
`glue(a, a) = y`, which is positive.

Freedman–Kitaev–Nayak–Slingerland–Walker–Wang state the lemma for a partially ordered target with
the conclusion `c(MN̄) < max(c(MM̄), c(NN̄))`; with "less than one of the two" in place of the
maximum, as here, the partial order is enough.

**Checks.**
- *Equal doubles.* Diagonal dominance does not ask the doubles to differ: in §1.1's first Check
  with `y₁ ≠ y₀`, `c(y₀) = 1`, `c(y₁) = 0` is diagonally dominant although `glue(a, a) =
  glue(b, b)`, and the coefficient of `y₀` in `⟨v, v⟩` is `|v_a|² + |v_b|²`.
- *Non-strict inequality fails.* With `y₁ = y₀` the constant complexity satisfies the weak
  inequality and `a − b` is lightlike.

*Needs:* §1.1.

### 1.3 The lexicographic comparison lemma

Prove, for a linear order `α`, multisets `R_A, R_B` in `α` and, for a finite index set `J`,
values `a_j, b_j, c_j ∈ α` such that for each `j` either `c_j < max(a_j, b_j)` or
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

Two special cases are used by name: the *averaging lemma* (`J` empty: if `X + Y = Z + Z` as
multisets and `X ≠ Y` then `desc Z < max(desc X, desc Y)`), and the *pair lemma* (`R_A`, `R_B`
empty). Deduce the *composition of Lemma Schemas*: if `c₁` satisfies the Lemma Schema with
criterion `C₁` on a class of pairs, and `c₂` does on the pairs indistinguishable by `C₁`, then the
lexicographic pair `(c₁, c₂)` satisfies it with the conjunction of the criteria; a complexity whose
final criterion is equality in `Ṁ(S)` is diagonally dominant.

**Checks.**
- *Sorting does not lose the strictness.* With `J = {1, 2}`, `a = (5, 1)`, `b = (1, 5)`,
  `c = (4, 4)`: the lists `desc{5, 1} = desc{1, 5} = (5, 1)` are equal, and `(4, 4) < (5, 1)`.
- *Coordinatewise strictness is not lexicographic strictness.* For tuples, `(7, 5)` is
  coordinatewise below the maximum of `(7, 1)` and `(3, 10)` in each place, yet lexicographically
  above `(7, 1) = max((7, 1), (3, 10))`: the alternative "strictly less, or all three equal" is
  what composes, not "strictly less than the maximum" alone.
- *The averaging lemma needs `X ≠ Y`.* For `X = Y = Z` the three lists agree.

*Needs:* Mathlib `Multiset.sort`, `List.Lex`, the lexicographic linear order on `List`.

### 1.4 Free commutative monoids with an involution

Let `P` be a set with an involution `σ`, and give the free commutative monoid `ℕ[P]`
(`Multiset P`) the gluing `glue(a, b) = a + σ(b)` and reversal `σ`. Prove that its universal
pairing, the sesquilinear pairing `x ⊗ y ↦ x · σ(conj y)` on the polynomial ring `ℂ[P]`, is
positive (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Lemma 3.2). Route: for an orbit `o` of
`σ` and a monomial `a`, let `s_o(a)` be the total exponent of `a` on `o` and `δ_o(a) = 0` if
`o = {p}`, and `δ_o(a) = −|a_p − a_{σp}|` if `o = {p, σp}` with `p ≠ σp`; the complexity
`desc{(s_o, δ_o) : o}` is diagonally dominant by the pair lemma of §1.3, since on each orbit
`(s_o, δ_o)(a + σb)` is below the larger of the values on `a + σa` and `b + σb` unless `a` and `b`
agree on `o`.

Freedman–Kitaev–Nayak–Slingerland–Walker–Wang use the pair `(s_o, min(a_p, a_{σp}))`; this is the
same order on the doubles, where `δ_o = 0`.

**Checks.**
- *A self-paired generator.* For `P = {p}`, `σ = id`, `⟨p − 1, p − 1⟩ = p² − 2p + 1 ≠ 0`.
- *An exchanged pair.* For `P = {p, q}`, `σ` the swap, `v = p − q` has
  `⟨v, v⟩ = pq − p² − q² + pq = 2pq − p² − q²`; the top-complexity terms are the doubles `pq`.

*Needs:* §§1.2–1.3; Mathlib `Multiset`, `MvPolynomial`.

## Layer 2: manifold pairings

### 2.1 The universal pairings of manifolds

Instantiate §1.1 for the bordism categories of TopologicalQuantumFieldTheories §1.4: for a closed
`(n − 1)`-manifold `S`, `X = Ṁ_n(S)`, `Y = Ṁ_n`, `glue(A, B) = A ≫ B†`, `rev(M) = M̄` (oriented)
or `rev = id` (unoriented). Prove `(A ≫ B†)‾ = B ≫ A†` from the definition of the dagger, so that
this is gluing data. State the variants used below in the same form:

- *pairs*: `Ṁ^{n,k}(S, L)` of pairs `(A, K)` of an `n`-manifold and a properly embedded
  `k`-submanifold with boundary `(S, L)`, glued along `(S, L)`, and the tangle pairing
  `ℑ^{n,k}_L` in which `A` is the ball `Bⁿ` (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang,
  equation (1) and §2);
- *finite type*: for `n = 3` and a surface `S` of finite type, pared pairs (Conventions 6).

Prove: `Ṁ_n(∅)` is the free commutative monoid on connected closed `n`-manifolds under disjoint
union, so `M_n` is its monoid algebra; and `S ↦ Ṁ_n(S)` is functorial under diffeomorphisms of
`S`, which act on `M_n(S)` by isometries of the pairing.

**Checks.**
- *Orientation enters.* In `Ṁ_4(∅)`, `ℂP²` and `ℂP²‾` are distinct (their signatures are `1`
  and `−1`), although they have the same underlying manifold.
- *The empty boundary.* For `S = ∅` the pairing is `⟨v, w⟩ = (Σ conj(v_A) [Ā]) · (Σ w_B [B])`
  in the monoid algebra.

*Needs:* §1.1; TopologicalQuantumFieldTheories §1.4.

### 2.2 Unitary TQFTs and lightlike vectors

Prove: for an oriented or unoriented unitary TQFT `Z` over `ℂ` in the sense of
TopologicalQuantumFieldTheories §3.1, and `v ∈ M_n(S)` with `⟨v, v⟩_S = 0`, `Z(v) = Σ v_A Z(A) = 0`
in `Z(S)`. Route: apply `Z` to `⟨v, v⟩_S` and use Conventions 3: `0 = Z(⟨v, v⟩_S) = ‖Z(v)‖²`;
equivalently the Gram form of TopologicalQuantumFieldTheories §3.2. Deduce: if `v = A − B` is
lightlike then `Z(A) = Z(B)` and `Z(C ∪_S A) = Z(C ∪_S B)` for every `C` with boundary `S̄`, so no
unitary TQFT distinguishes closed manifolds that differ by replacing `A` with `B`.

**Checks.**
- *Unitarity is used.* For the two-dimensional theory of the Frobenius algebra `ℝ` with
  `ε(1) = −1` (Hermitian, not unitary; TopologicalQuantumFieldTheories §3.1, Checks), the vector
  `D²` has `Z(⟨D², D²⟩) = Z(S²) = −1`, so the norm identity fails.

*Needs:* §2.1; TopologicalQuantumFieldTheories §§3.1, 3.2.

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
- `n = 2`: `c(M) = (number of components, −χ(M), desc{−χ(M_i)})`; if `A` and `B` induce
  different partitions of the components of `S` then `AB` has fewer components than a double,
  else the components are paired and the pair lemma of §1.3 applies to the Euler characteristics
  of paired components, closed components entering through `R_A`, `R_B`;
- pairs: `c(A, K) = (c(A), c(K), c(A ∖ K))` with the complexities above
  (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, end of the proof of Theorem 2.1), using that a
  compact surface with a properly embedded 1-manifold is determined rel boundary by the
  combinatorics of its complement.

The unoriented cases use the classification of compact surfaces with nonorientable ones
(GeometricTopology §1.7); the complexity is the same with `χ`.

**Checks.**
- *Pairing of discs.* For `S = S¹` and `A = D²`, `B` the punctured torus, `AA = S²`, `BB` the
  closed genus-two surface, `AB` the torus, with complexities `(1, −2, …)`, `(1, 2, …)`,
  `(1, 0, …)`: `AB` is strictly between.
- *Partitions.* For `S = S¹ ⊔ S¹`, `A` two discs and `B` an annulus, `AA` is two spheres, `BB` a
  torus and `AB` one sphere: one component against two.

*Needs:* §§1.2–1.4, 2.1; GeometricTopology §1.7.

### 3.2 Knots and closed 3-manifolds without boundary

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 3.1, the knot case): the tangle
pairing `ℑ^{3,1}_{2}` of oriented one-string tangles in `B³` with two boundary points of opposite
signs is positive. Route: closing a one-string tangle identifies `ℑ^{3,1}_{2}` with oriented knot
types, the gluing `T ∪ T̄'` with `K # ρ(K')` for `ρ` the reflection of knot types (mirror image
composed with reversal, an involution of prime knots), and the knot monoid with the free
commutative monoid on oriented prime knot types (GeometricTopology §4.9); conclude by §1.4.

Prove also: for `S = ∅` the pairing of closed oriented 3-manifolds is positive, by §1.4 applied
to the free commutative monoid on connected closed oriented 3-manifolds (§2.1) with the involution
`M ↦ M̄`.

The sphere case of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Theorem 3.1 (`S` a union of
2-spheres) is not a polynomial ring with involution as that paper asserts: gluing along several
spheres creates `S¹ × S²` summands. It is the case of Calegari–Freedman–Walker's Theorem A for
spherical `S`.

**Checks.**
- *Chiral prime knots.* The trefoil is not isotopic to its mirror image, so the orbit of the
  right-handed trefoil under `ρ` has two elements; the figure-eight knot is fixed by `ρ`.
- *Unknot.* The trivial tangle is the unit, and its double is the unknot.

*Needs:* §§1.4, 2.1; GeometricTopology §4.9.

## Layer 4: graph pairings

### 4.1 Graph tensor TQFTs

Define, after Calegari–Freedman–Walker §6.2: finite graphs with labelled vertices, *cut points*
(univalent marked points along which graphs glue), and for subgraph gluing *half vertices* and
*half edges*; the gluing `Γ ∪ Γ'` along common cut points or a common subgraph, with the reversal
being the identity; and a *graph tensor TQFT* (Calegari–Freedman–Walker, Definition 6.2): a
finite-dimensional real or complex vector space `V`, a tensor `T_v ∈ V^{⊗ deg v}` for each vertex
label with the symmetries of the label, and the partition function obtained by contracting the
tensors along the edges. Prove the gluing formula `Z(Γ ∪ Γ') = ⟨Z(Γ), Z(Γ')⟩` for gluing along cut
points, and the genericity lemma (Calegari–Freedman–Walker, Lemma 6.5): for tensors with
algebraically independent entries (subject to the label symmetries), two closed labelled graphs
with the same partition function for all `dim V = m` large are isomorphic as labelled graphs.

**Checks.**
- *Theta and dumbbell.* The theta graph and the dumbbell (two loops joined by an edge) are
  distinct trivalent graphs with two vertices; for a generic symmetric `T ∈ V^{⊗3}` their
  contractions differ (Calegari–Freedman–Walker, Example 6.3).

*Needs:* §1.1; Mathlib `TensorProduct`, `MvPolynomial.AlgebraicIndependent`.

### 4.2 Sylvester's criterion and extravagant weights

Prove Sylvester's criterion (Calegari–Freedman–Walker, Lemma 6.10): a Hermitian complex matrix is
positive definite if and only if all its leading principal minors are positive. Route: induction
on the size with the Schur complement (Mathlib `Matrix.PosDef.fromBlocks₁₁`) and
`Matrix.PosDef.det_pos`. Prove the estimate used with it: an `n × n` Hermitian matrix with
positive diagonal and `|M_ij| < √(M_ii M_jj)/n!` for `i ≠ j` has every leading principal minor
within a factor `(1 ± 1/2)` of the product of its diagonal entries, hence is positive definite.

**Checks.**
- *The bound is needed.* `[[1, 2], [2, 1]]` has positive diagonal and determinant `−3`.

*Needs:* Mathlib `Matrix.PosDef`, `Matrix.PosDef.det_pos`, `Matrix.det_fromBlocks₁₁`.

### 4.3 Positivity of graph pairings

Prove that the following universal pairings of labelled graphs are positive
(Calegari–Freedman–Walker, Theorems 6.6–6.9), each by a graph tensor TQFT of §4.1 whose
partition function is a diagonally dominant complexity after a choice of generic tensors:

- ordinary graphs glued along cut points (Theorem 6.6), by positivity of the inner product on
  `V^{⊗ cut points}` and the genericity lemma;
- graphs with asymmetric vertices (ordered incident edges) glued along cut points (Theorem 6.7);
- vertices with symmetry groups, glued along cut points (Theorem 6.8), with tensors symmetric
  under exactly the label symmetries;
- fully symmetric vertices glued along a subgraph (Theorem 6.9), with vertex tensors whose entries
  weight coincidences of indices extravagantly (Calegari–Freedman–Walker, (6.2.2)), so that the
  operator obtained by contracting the half vertices is positive definite by §4.2, and then
  perturbed to generic tensors, positivity being open.

**Checks.**
- *Symmetry must be matched.* A vertex label with an order-two symmetry exchanging two cut points
  of a graph `Γ` makes `Γ` equal to its relabelling; a tensor without that symmetry would give
  `Z` that is not a function on isomorphism classes.

*Needs:* §§1.2, 4.1, 4.2.

## Layer 5: connectivity and finite gauge theories

### 5.1 The complexity `c₀`

Define `c₀(M)` as the number of components of a closed 3-manifold and the criterion `C₀`
(Calegari–Freedman–Walker, Definitions 3.1–3.2): the *connectivity partition* of `(A, S)`, the
map `π₀(S) → π₀(A)` together with the number of closed components of `A`. Prove the Lemma Schema
for `c₀` (Calegari–Freedman–Walker, Lemma 3.3): the number of components of `AB` is that of the
components meeting `S`, determined by the join of the two partitions of `π₀(S)`, plus the closed
components of `A` and of `B`; the join is coarser than either partition, strictly unless the
partitions agree, and the closed components enter by the averaging lemma of §1.3.

**Checks.**
- *Partitions.* For `S = S² ⊔ S²`, `A` two balls and `B = S² × [0, 1]`, `AA = S³ ⊔ S³` has two
  components, `BB = S² × S¹` one, `AB = S³` one.

*Needs:* §§1.3, 2.1.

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

Calegari–Freedman–Walker's Claim in the proof of Lemma 3.8 obtains the finite quotient from
Hempel's theorem for the Haken prime factor of `B` carrying `γ`, which also needs the residual
finiteness of free products; the residual finiteness of the fundamental groups of all compact
3-manifolds (GeometrizationAndItsConsequences §7.4, through TopologicalQuantumFieldTheories §11.1)
gives it directly. Their bundle `β` is "extended as a product" from the component `S'` of `S`
through `γ` to all of `S`; that extension need not extend over `B`, since other components of `S`
in the component `B'` of `B` carry the restriction of `θ`, not the trivial bundle. The local system
to use is the restriction to `S` of the local system of `θ` on `B'`, trivial on the other
components of `B`, as in TopologicalQuantumFieldTheories §11.1.

**Checks.**
- *A solid torus and its complement.* For `S = T²`, `A` the solid torus with meridian `μ` and `B`
  the solid torus with meridian a longitude `λ`, `AA = S¹ × S²`, `BB = S¹ × S²`, `AB = S³`; for
  `F = ℤ/2`, `Z(S¹ × S²) = |Hom(ℤ, ℤ/2)|/2 = 1` and `Z(S³) = 1/2`.

*Needs:* §§1.3, 5.1; TopologicalQuantumFieldTheories §§3.2, 8.4, 11.1;
GeometrizationAndItsConsequences §7.4.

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

**Checks.**
- *Handlebodies.* For `S` of genus `g` and `A`, `B` handlebodies, `AB`, `AA`, `BB` are closed
  manifolds of Heegaard genus at most `g`; `AA = BB = #_g S¹ × S²` with `c₂' = (0, g)`.
- *Planar pieces.* For `S = T²` and `A` the solid torus with one meridian disc, the half label is
  `B³` (the planar piece is an annulus capped by two discs).

*Needs:* §§1.3, 5.2; SphereSystemsInThreeManifolds §§1.2, 2.1–2.4, 3.2–3.4;
GeometricTopology §§8.1–8.2.

## Layer 7: prime factors

### 7.1 Divisors and the prime terms

A *divisor* is a finitely supported function `Ṗ → ℤ` (Calegari–Freedman–Walker, Definition 3.22),
and `Σ(M) ≥ 0` the divisor of irreducible prime summands of a closed 3-manifold with multiplicity.
Given a function `c_p : Ṗ → O_p` to a linear order with `c_p(M̄) = c_p(M)`, define

- `c̄_p(Σ) = desc{c_p(M)}` over the support with multiplicity (Definition 3.23);
- for each orbit `o ∈ |Ṗ|`, `p_o(Σ)` the number of summands in `o` and `δ_o(Σ) = −|Σ(P) − Σ(P̄)|`
  for `P ∈ o`, and `c_ι(Σ) = desc{(p_o(Σ), δ_o(Σ)) : o ∈ |Ṗ|}` (Definition 3.25);
- `c_κ(M) = desc{(s_o(M), δ_o(M)) : o}`, over the orbits `o` of connected closed oriented
  3-manifolds under reversal, with `s_o(M)` the number of components of `M` in `o` and
  `δ_o(M) = −|#(components ≅ N) − #(components ≅ N̄)|` for `N ∈ o`: the complexity of §1.4 for the
  free commutative monoid of closed 3-manifolds under disjoint union;
- `c₃(M) = (c̄_p(Σ(M)), desc{c̄_p(Σ(M_i))}, c_ι(Σ(M)), desc{c_ι(Σ(M_i))}, c_κ(M))`.

Calegari–Freedman–Walker's `c₃` (Definition 3.26) is the first four terms, and with it Theorem
3.27 is false. Let `P = L(7, 1)` and `R = L(5, 1)`, chiral lens spaces, `S = ∅`, and
`A = (P # R̄) ⊔ R`, `B = (P # R) ⊔ R̄`, distinct by uniqueness of prime decomposition. Then
`AB = (P # R̄) ⊔ R ⊔ (P̄ # R̄) ⊔ R` and `AA = (P # R̄) ⊔ R ⊔ (P̄ # R) ⊔ R̄` have the same numbers of
components, the same Dijkgraaf–Witten partition functions (multiplicative under disjoint union,
multiplicative up to `|F|` under connected sum, and invariant under reversal), the same sum graphs,
the same total divisor `{P, P̄, R, R, R̄, R̄}`, and per component the same lists of `c_p` values and
of pairs `(p_o, δ_o)`; and likewise `BB`. The per-component terms do not record which orbits occur
together in a component, nor with which relative orientation. The term `c_κ` separates them: the
orbit of `P # R̄` has `(2, 0)` in `AA` and `(1, 0)` in `AB`. The same pair with `R̄` replaced by any
`Q` with `c_p(Q) = c_p(R)`, `Q ≠ R`, is a second instance of the failure, which `c_κ` also
separates.

**Checks.**
- *Balance.* For `M = L(5, 1) ⊔ L(5, 1)‾`, `p_o = 2` and `δ_o = 0` in `c_ι`; for
  `M = L(5, 1) ⊔ L(5, 1)`, `δ_o = −2`. The lens space `L(p, q)` is chiral when `q² ≢ −1 (mod p)`.

*Needs:* §§1.3, 1.4; GeometricTopology §8.2.

### 7.2 The reduction of Theorem A to prime complexity

Assume a function `c_p : Ṗ → O_p` with `c_p(M̄) = c_p(M)` and the property `(PC)`: for distinct
connected, orientable, irreducible `(A, S)`, `(B, S)` with `S` nonempty, incompressible and
without sphere components, `c_p(AB) < max(c_p(AA), c_p(BB))` (the conclusion of
Calegari–Freedman–Walker's Theorem 3.20; `AB`, `AA`, `BB` lie in `Ṗ` by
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
   amphichiral; the pair lemma gives the third and fourth terms, with equality only if the free
   summands of `A_i` and `B_i` agree with orientation;
4. the components disjoint from `S` are free terms of the monoid of closed 3-manifolds, and §1.4
   with the lexicographic comparison lemma gives the fifth term, with equality only if the closed
   components of `A` and `B` agree with orientation;
5. a component of `A` meeting `S` is recovered relative to `S` from its relative sum graph, its fat
   half labels relative to their boundary and its free summands (relative realization,
   SphereSystemsInThreeManifolds §2.4, keeping track of the identification of the boundary), so
   `A = B`.

Calegari–Freedman–Walker's argument for the Claim of Theorem 3.27 compares only the first
differing entries of the lists `u` and `x`; in the subcase `x_BB ≤ u'_AA` it does not show that
the merged list for `AB` is below that of `AA`. Steps 2–3 replace it, and step 4 the free-factor
step for closed components, which §7.1 shows to be false. *(Proof not in the literature: the term
`c_κ`, steps 2–4, and step 5 as a statement relative to `S`.)*

**Checks.**
- *Free factors in a paired component.* For a chiral `P` and `A = A₀ # P`, `B = A₀ # P̄` with
  `A₀` meeting `S`, the paired component of `AB` contains `P # P`, those of the doubles `P # P̄`:
  `δ_o = −2` against `0`.

*Needs:* §§1.3, 1.4, 5.1, 5.2, 6.1, 7.1; CharacteristicSubmanifoldsOfThreeManifolds §3.1;
SphereSystemsInThreeManifolds §2.4.

## Layer 8: Seifert fibred complexity

### 8.1 Conventions on fiberings

Fix the fiberings of the pieces of `Σ_CFW` (Conventions 7) as Calegari–Freedman–Walker's
Conventions 4.14–4.18 do, citing the facts behind them:

- a solid torus piece of degree 2 meeting `S` in two annuli homotopic to the core is fibred as an
  `I`-bundle over an annulus, and every other solid torus piece by circles with at most one
  exceptional fibre (Convention 4.14; the two fiberings are those of
  CharacteristicSubmanifoldsOfThreeManifolds §4.3);
- the twisted `I`-bundle `K̃` over the Klein bottle, in the closed manifold or with all of its
  boundary in `S`, carries the fibering `M(0, 1; 1/2, −1/2)` (Conventions 4.15–4.16;
  SeifertFiberedSpaces §3.4);
- a proper `T² × [0, 1]` is a product `I`-bundle, and one with one boundary component in `S` is
  fibred compatibly with that component (Convention 4.18).

Prove that with these conventions every Seifert fibred piece of `AA`, `AB` or `BB` with nonempty
boundary that is glued from boundary pieces has a unique fibering up to isotopy and
fibre-preserving homeomorphism (SeifertFiberedSpaces §§3.2, 3.4, 5.2). Calegari–Freedman–Walker's
Theorem 4.17 (big centre) is used in the corrected form of SeifertFiberedSpaces §5.2, which
excludes `T² × I`, `T³`, `M(−2, 0; )` and the Hantzsche–Wendt manifold; Calegari–Freedman–Walker
list only the first three as closed exceptions arising from gluings, and the Hantzsche–Wendt
manifold, closed with vanishing Euler number, must be added to them.

**Checks.**
- *Two fiberings of `K̃`.* `K̃` fibres over the disc with two cone points of order `2` and over the
  Möbius band; only the first is used.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §§4.3, 6.4; SeifertFiberedSpaces §§3.2, 3.4,
5.2.

### 8.2 The complexity `c_S`

Define `c_CS(X) = (b, −χ°(Q), #sing, −|e|)` for a sufficiently large oriented Seifert fibred `X`
over the orbifold `Q` (Calegari–Freedman–Walker, Definition 4.19), with `#sing` the list over a
fixed enumeration of `(ℚ/ℤ ∖ 0)/±1` of the pairs (number of singular fibres of type `±α/β`, minus
the absolute difference of the numbers of type `α/β` and `−α/β`), `−∞` on other pieces; and
`c_S(X) = (m, −m', Σ −χ°(Q_i), Σ genus(Q_i), n, desc{c_CS(X_i)})` for closed irreducible `X`
(Definition 4.20), with `m` the maximal number of disjoint non-parallel incompressible tori
(CharacteristicSubmanifoldsOfThreeManifolds §3.2) and `m'` the number of JSJ tori. Pin
`genus(Q)` as the genus of the underlying surface of `Q`, orientable or not, and add to `c_CS` the
orientability of the base as a coordinate after `−χ°(Q)`, so that `c_CS` determines the unoriented
Seifert invariants of a piece up to the Euler number.

Prove the Lemma Schema for `c_S` (Calegari–Freedman–Walker, Lemma 4.22) in this form: for `(A, S)`,
`(B, S)` with `A`, `B` irreducible and `S` incompressible, either `c_S(AB) < max(c_S(AA), c_S(BB))`,
or the three values agree, `S ∩ A_S = S ∩ B_S`, and the components of `A_S` and `B_S` meeting `S`
correspond, corresponding components being homeomorphic relative to `S` up to *fibre slips*,
regluings along their frontier tori by fibre-preserving homeomorphisms (Calegari–Freedman–Walker,
Definition 6.14). Route: Calegari–Freedman–Walker's proof, with its multiplicity comparisons for
pieces done by the lexicographic comparison lemma of §1.3, the count `m` by
CharacteristicSubmanifoldsOfThreeManifolds §3.2, the compatibility of the relative and closed
decompositions by CharacteristicSubmanifoldsOfThreeManifolds §6.6, and the Gauss–Bonnet identity in
the corrected form `χ(S ∩ X_h) = n · χ°(Q)` for a piece `X_h` meeting `S` horizontally in `n`
sheets.

Calegari–Freedman–Walker's Lemma 4.22 concludes `(A_S, S_S) = (B_S, S_S)` in `Ṁ(S_S)`. That is
false: `c_S` is invariant under orientation reversal and under fibre slips, so it does not separate
a chiral free piece from its mirror image, nor two gluings differing by a fibre slip; for `A = A₀
∪_T X` and `B = A₀ ∪_T X̄`, with `X` a chiral free Seifert piece glued to `A₀` along a JSJ torus `T`
disjoint from `S` by maps related by the reflection, all three values agree. Both ambiguities are
left to the assembly complexity (Calegari–Freedman–Walker, §6). The proof also leaves to be written:
that the terms `m` and `−m'` are maximized exactly when the lower terms are, and that the number of
glued annuli in `AB` is at most the larger of the numbers in the doubles when annuli from `A` and
from `B` interleave. *(Proof not in the literature: the statement as corrected, and these two
steps.)*

**Checks.**
- *Orientation invariance.* `c_CS(X̄) = c_CS(X)`: reversing orientation negates singular fibre
  types and the Euler number, and `#sing` and `−|e|` see only absolute differences.
- *A JSJ torus meeting `S` in four circles.* In `AB` a vertical JSJ torus may meet `S` in four
  circles (CharacteristicSubmanifoldsOfThreeManifolds §6.6), while in a double an invariant one
  meets it in at most two, the fixed set of an orientation-reversing involution of the torus.

*Needs:* §§1.3, 8.1; CharacteristicSubmanifoldsOfThreeManifolds §§3.2, 6.4, 6.6;
SeifertFiberedSpaces §§1.2, 3.1–3.4.

### 8.3 Exceptional closed pieces

Prove that the pieces outside the corrected big centre theorem, `T² × I`, `T³`, `M(−2, 0; )` and
the Hantzsche–Wendt manifold, satisfy the conclusion of §8.2 when they arise in `AA`, `AB` or
`BB` from gluings along `S` (Calegari–Freedman–Walker assert this in the proof of Lemma 4.22).
Route: by CharacteristicSubmanifoldsOfThreeManifolds §6.4, with Convention 4.18 a proper
`T² × [0, 1]` lies in `A_I` and a torus component of `S` bounding an acylindrical piece has its
collar in `A_F`; a closed component glued from proper copies of `T² × [0, 1]` is a torus bundle
whose monodromy is the composite of the end identifications, the doubles being `T³`; the closed
Euclidean pieces are compared by their base orbifolds, which have vanishing orbifold Euler
characteristic and are separated by the genus and singular-fibre terms. *(Proof not in the
literature for the Hantzsche–Wendt manifold.)*

**Checks.**
- *Monodromy `−I`.* For `A = T² × [0, 1]` with `S` its two ends and `B` the same with one end
  identification composed with `−I`, `AA = BB = T³` and `AB` is the torus bundle `M(−2, 0; )`,
  Seifert fibred over `S²(2, 2, 2, 2)`; both have `m = 1`, `m' = 0` and `χ° = 0`, and the genus
  term (`1` for the base `T²` of `T³`, `0` for `S²(2, 2, 2, 2)`) puts `AB` strictly below.
- *An Anosov gluing.* With `[[2, 1], [1, 1]]` in place of `−I`, `AB` is a Sol torus bundle with one
  JSJ torus, `m' = 1` against `0` for `T³`.

*Needs:* §8.2; CharacteristicSubmanifoldsOfThreeManifolds §6.4; SeifertFiberedSpaces §§3.3, 5.2.

## Layer 9: hyperbolic complexity

### 9.1 Gluing rigidity by the real length spectrum

Use the real length spectrum `σ(M)` of a finite-volume hyperbolic 3-manifold and its order
(GeometricConvergenceOfHyperbolicManifolds §5.2, unoriented and primitive or not; the manifold with
shorter geodesics is larger). Prove (Calegari–Freedman–Walker, Lemma 5.4): if `(A, S)`, `(B, S)`
are compact with interiors carrying finite-volume hyperbolic structures with totally geodesic
boundary `S`, and the two structures on `S` are isometric by an isometry isotopic to the identity,
then `σ(AB) < max(σ(AA), σ(BB))` or `(A, S) = (B, S)`.

Route in the closed case (no annular cusps, GeometricConvergenceOfHyperbolicManifolds §5.3):
induction over the lengths `ℓ₁ < ℓ₂ < …` of `σ(AB)`. The closed geodesics of `AB` of length `ℓ_p`
are those inside `A` or `B`, those in `S`, and those crossing `S` in `2m` points, cut into
orthogeodesic arcs (§5.3 items 3 and 6); the doubles count the doubled orthogeodesics of length
`ℓ_p/2` exactly (item 3), and in `AB` an arc of `A` and an arc of `B` close up to a geodesic of
real complex length only if their endpoints and holonomies match, which gives Calegari–Freedman–
Walker's inequality (5.2.4). Equality at every length extends the isometry of `S` over the
neighbourhoods `N_p^A → N_p^B` spanned by the arcs, and for `p` large `π₁(N_p^A) → π₁(A)` is onto,
so the isometry extends to `A → B`.

With annular cusps (`S` of finite type) a closed geodesic may also contain cusp-crossing arcs,
which have no orthogeodesic representative (§5.3 items 2, 5, 6). Prove additionally that the
identification extends across the annular cusps: for an annular cusp of `A` and the corresponding
one of `B`, the cusp torus of `AB` has shape `(w_A + w_B) + i(r_A − r_B)` relative to the common
horocycle direction, where `w` is the width and `r` the shear of the annular cusp relative to the
horocycles of `S`, while those of `AA` and `BB` have shapes `2w_A` and `2w_B`; the step to be
proved is that `w_A = w_B` and `r_A = r_B` whenever `σ(AB) = max(σ(AA), σ(BB))`, using the bound
of §5.3 item 5 to control geodesics with short cusp-crossing arcs. Calegari–Freedman–Walker state
that the lemma "applies directly" to the cusped case; their argument does not treat these arcs,
and volume does not detect the shear, since `S` is totally geodesic for every `w`, `r`. *(Proof not
in the literature; possibly new mathematics.)*

**Checks.**
- *`B = A`.* All three spectra coincide, as they must.
- *Short cusp-crossing arcs.* By §5.3's Check on annular cusps, arcs crossing an annular cusp at
  height `t` have length `2 arsinh(1/(2t)) → 0`, so no lower bound on arc lengths holds in the
  cusped case: the induction must use §5.3 item 5 instead.

*Needs:* GeometricConvergenceOfHyperbolicManifolds §§5.2, 5.3;
GeometrizationAndItsConsequences §§5.2–5.3; GeometricTopology §§7.2, 7.3.

### 9.2 The complexity `c_h`

Define `c_ch(M) = (−vol(M), σ(M))` for a connected finite-volume hyperbolic 3-manifold and
`c_h(M) = desc{c_ch(M_i)}` over its components, and for a closed irreducible 3-manifold over its
hyperbolic JSJ pieces (Calegari–Freedman–Walker, Definitions 5.21–5.22). Prove
(Calegari–Freedman–Walker, Theorem 5.23): for a surface `S` of finite type each of whose
components has negative Euler characteristic, and distinct pared pairs `(A, S)`, `(B, S)`
(Conventions 6; pared acylindrical, every component of `A` and `B` meeting `S`),
`c_h(AB) < max(c_h(AA), c_h(BB))`. Route: `vol(AB) ≥ min(vol(AA), vol(BB))`, with equality only if
the three volumes agree and `S` is totally geodesic (ScalarCurvatureAndHyperbolicVolume §7.5 for
closed `S`, §8.8 with cusps); in the equality case §9.1 applies, the two structures on `S` being
isometric by an isometry isotopic to the identity (GeometrizationAndItsConsequences §5.2, §5.3).
For disconnected `A`, `B` the components are paired by `C₀` and the lexicographic comparison lemma
of §1.3 assembles the components.

Calegari–Freedman–Walker state Theorem 5.23 for `S` without sphere or torus components and
`(A, S)` irreducible, atoroidal and acylindrical; the volume inequality needs every component of
`S` to have negative Euler characteristic and the pared annulus condition
(ScalarCurvatureAndHyperbolicVolume §8.5, Checks), which these hypotheses state.

**Checks.**
- *Equal volumes are not enough.* When `S` is totally geodesic in `AB` but `vol(A) ≠ vol(B)`,
  `2 vol(AB) = vol(AA) + vol(BB)` with `vol(AA) ≠ vol(BB)`, and `−vol(AB)` is strictly below the
  larger of `−vol(AA)`, `−vol(BB)`.

*Needs:* §§1.3, 9.1; ScalarCurvatureAndHyperbolicVolume §§7.5, 8.5, 8.8;
GeometrizationAndItsConsequences §§5.2, 5.3.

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

**Checks.**
- *Intersection of kernels.* The kernels of `GL(2, ℤ) → GL(2, ℤ/m)` for `m ≥ 2` have trivial
  intersection, so the family `(V_m)` sees every gluing matrix.

*Needs:* GeometricTopology §7.3; GeometricTopologyPartII §8.3; SeifertFiberedSpaces §5.3.

### 10.2 Block-positive tensors for Seifert pieces

For a Seifert piece `X` with unique fibering (§8.1) and a reflection `r` of `X` (an
orientation-reversing involution with two-dimensional fixed set), the cusps split into upper,
lower and horizontal. Define *property P* (Calegari–Freedman–Walker, Definition 6.11): for every
reflection and all inputs from the cone `V_m^+` at the horizontal cusps, the operator from the
lower to the upper cusps, after the projection `π` killing the fibre coordinate, is positive.
Prove that `X` admits a tensor `T̂_X` with property P, its entries depending only on the indices
modulo the fibre and algebraically generic otherwise (Calegari–Freedman–Walker, Lemma 6.12), by
the extravagant weighting of coincidences of §4.2.

Coincidences of indices at different cusps are compared through the identification of the quotients
`H₁(∂_iX; ℤ/m)/⟨f⟩` induced by `r`, not through the canonical base classes `b_i` of
SeifertFiberedSpaces §5.5: for an orientation-reversing `r` with `r(f) = f`, as on Seifert pieces
whose fibres are parallel to `S ∩ T`, `r_*(b_i) ≡ −b_{r(i)}` modulo `f`, so weighting coincidences
of the base coordinates favours the negation permutation and property P fails. *(Proof not in the
literature: the comparison through `r`.)*

**Checks.**
- *Null directions.* The operator itself is only positive semidefinite, with null vectors
  `e_{b, f} − e_{b, f'}` differing in the fibre coordinate at one cusp (6.3.5); positivity holds
  after `π`.

*Needs:* §§4.2, 8.1, 10.1; SeifertFiberedSpaces §5.3.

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

**Checks.**
- *The tensor must see all of `G`.* For a piece with a symmetry exchanging two cusps, a network on
  all of `X` built without `G`-equivariance has a strictly smaller symmetry group than `X`, and its
  contraction is not an invariant of the homeomorphism type.

*Needs:* §§4.1, 10.1, 10.2; GeometricTopology §7.3; KleinianGroups §2.1 (Dirichlet domains,
`TauCeti.dirichletDomain`).

## Layer 11: fibre slips

### 11.1 Fibre slips and their parameters

Define *fibre slips* and *fish equivalence* of closed irreducible 3-manifolds and of elements of
`Ṁ(S)` (Calegari–Freedman–Walker, Definitions 6.14–6.15): regluing along JSJ tori by
fibre-preserving homeomorphisms of the cusps of Seifert pieces. Prove (Calegari–Freedman–Walker,
Lemma 6.16, in the form of SeifertFiberedSpaces §5.4): a fibre slip covering the identity of each
base orbifold is determined by one integer per Seifert piece, the sum of its fibre twist
parameters; the statement needs the pieces other than `T² × I`, which SeifertFiberedSpaces §5.4
excludes. Prove that no `T² × I` piece occurs in the JSJ decomposition of a closed irreducible
3-manifold other than a torus bundle (GeometricTopology §8.5), and treat torus bundles with Anosov
monodromy separately: the relevant gluings are those of §8.3, whose matrices the spaces `V_m`
of §10.1 see modulo every `m`.

**Checks.**
- *Fibre slips are invisible to `c_S`.* A fibre slip changes the relative Euler numbers of the two
  adjacent pieces by opposite amounts; `c_S` sees `−|e|` only for closed pieces.

*Needs:* §§8.3, 10.1; SeifertFiberedSpaces §5.4; GraphManifolds §§2.4–2.6;
GeometricTopology §8.5.

### 11.2 The gluing number

Define the gluing number `gn(P, X) ∈ ℤ[1/2]` of a Seifert piece `X` of a closed oriented
irreducible `P` with the repaired canonical base curves of SeifertFiberedSpaces §5.5
(minimizing over `∂_j b + k f_j`, through the orientation double cover of a nonorientable base),
and prove (Calegari–Freedman–Walker, Lemma 6.18): `gn` is an invariant of orientation-preserving
homeomorphisms of the pair `(X̃, X)` of `X` with its neighbours, changes sign under orientation
reversal, and so vanishes when an orientation-reversing homeomorphism of `X` extends over `X̃`. A
fibre slip with parameters `t_i` changes `gn` by `Σ_i t_i r_i`, `r_i = b_i · f_i`, an injective
function of the slip; Calegari–Freedman–Walker's "exactly the integer of Lemma 6.16" omits the
factors `r_i`.

**Checks.**
- *Half integers.* When the convex function `g(k) = |(b + kf) ∩ f'|` is minimized at two
  consecutive integers, the marking is `{−1/2, 1/2}`, so `gn ∈ ℤ[1/2]`.

*Needs:* §11.1; SeifertFiberedSpaces §5.5.

### 11.3 Suitable tensors and domination

Call a Hermitian form `O` *dominant* over `O'` when `O − O'` is positive definite
(Calegari–Freedman–Walker, Definition 6.19). Define *suitable* tensors `T_{X, gn}` (Definition
6.20): the symmetry and property P of `T̂_X`, generic and distinct for distinct `gn`, and
`T_{X, 0}` dominating `T_{X, n}` for `n ≠ 0` after contraction with any horizontal inputs; prove
they exist, by `T_{X, n} = θ(n) T̂_X` for `θ` with a strict maximum at `0` followed by a generic
block-positive perturbation. Prove (Lemma 6.21) that the form `H` contracted from the `T_{X_i, 0}`
dominates every form `H'` obtained by replacing some `T_{X_i, 0}` by `T_{X_i, n_i}`, `n_i ≠ 0`,
with perturbations taken in the linear term of `ℂ[x]` under the lexicographic norm.

Prove Calegari–Freedman–Walker's Lemma 6.22 in the corrected form: if `O` dominates `O'` and
`O'` is positive semidefinite, then for all nonzero `x`, `y`,
`|⟨x, O'y⟩| < √(⟨x, Ox⟩⟨y, Oy⟩) ≤ max(⟨x, Ox⟩, ⟨y, Oy⟩)`. Without `O' ⪰ 0` it is false: for
`O = 0` and `O' = −I`, `O` dominates `O'` and `x = −y` gives `⟨x, O'y⟩ = |x|² > 0`. In the
application `O'` is block positive, the contraction of suitable tensors.

**Checks.**
- *The geometric mean matters.* The form `|⟨x, O'y⟩| < √(⟨x, Ox⟩⟨y, Oy⟩)` gives, for each `m`, the
  alternative "strictly below the maximum, or the three values equal", which composes
  lexicographically (§1.3, second Check); the bound by the maximum alone does not.

*Needs:* §§10.2, 10.3, 11.2.

## Layer 12: assembly and Theorem A

### 12.1 The reflective complexity `c_r`

Call a JSJ torus of a closed irreducible 3-manifold *reflective* when an orientation-reversing
involution of the torus with exactly two fixed circles extends over the pieces on both sides, and
let `c_r(M)` be the number of reflective JSJ tori (Calegari–Freedman–Walker, Definitions
6.23–6.24). Prove (Lemma 6.25): if `AB`, `AA`, `BB` are closed, irreducible and connected with equal
`c_S` and `c_h`, then `c_r(AB) < max(c_r(AA), c_r(BB))`, or the three agree and the geometric middle
thirds are homeomorphic relative to their boundary up to fibre slips. Route: Calegari–Freedman–
Walker's count `c_r = c_r(A) + c_r(B) + c_m`, the vertical JSJ tori of a double being reflective
with fixed set `T ∩ S`; for a torus between hyperbolic or vertically fibred pieces, the reflections
extending over a hyperbolic piece lie in `{diag(±1, ∓1)}` (with the two swaps on a square cusp,
which fix one circle and are excluded by the definition), those over a vertically fibred piece in
`{[[±1, 0], [2k, ∓1]]}`, and `P · [[1, n], [0, 1]] = [[1, −n], [0, 1]] · Q` has only the solution
`n = 0`; next to a horizontally fibred piece every regluing is a fibre slip.

**Checks.**
- *Two fixed circles.* An orientation-reversing involution of `T²` fixes zero, one or two
  circles: `(x, y) ↦ (x, −y)` fixes two, the swap `(x, y) ↦ (y, x)` one, and
  `(x, y) ↦ (x + 1/2, −y)` none.

*Needs:* §§8.2, 9.2, 11.1; CharacteristicSubmanifoldsOfThreeManifolds §6.6.

### 12.2 The tensor complexity and prime complexity

Define `c_t^m(M)` as the real part of the full contraction of the suitable tensors `T_{X, gn}` of
the Seifert pieces, the hyperbolic networks of Layer 10 and the identities on the cusps along the
JSJ graph of `M`, and `c_t = (c_t^m)_{m ≥ 2}` lexicographically. The contraction is complex in
general and `c_t^m(M̄) = conj(c_t^m(M))`; Calegari–Freedman–Walker use it unreduced, which is not
ordered and does not satisfy `c_p(M̄) = c_p(M)`. Define `c_p = (c_S, c_h, c_r, c_t)` on `Ṗ`.
Prove that `c_p` satisfies `(PC)` of §7.2
(Calegari–Freedman–Walker, Theorem 3.20). Route, assuming `c_S`, `c_h`, `c_r` equal: by §12.1 the
middle thirds of `AB`, `AA`, `BB` differ by fibre slips; `gn` vanishes on the Seifert pieces of
the middle thirds of the doubles (§11.2); for each `m`, `c_t^m(AB) = ⟨c_t^m(A^∼) | H^m_AB |
c_t^m(B^∼)⟩` and by Lemma 6.21 and the corrected Lemma 6.22 (§11.3), with `H^m` positive on
`Y` (§10.3), either `c_t^m(AB) < max(c_t^m(AA), c_t^m(BB))` or the three values agree, the middle
thirds coincide and `c_t^m(A^∼) = c_t^m(B^∼)`; the alternative composes over `m` (§1.3); finally,
equal contractions for all `m` larger than the number of edges of the networks and than the
entries of the gluing matrices reconstruct `A^∼` and `B^∼` relative to the middle third, up to
symmetries of the Seifert cusps, and the gluing numbers, which suitable tensors record, remove the
remaining fibre slips, so `(A, S) = (B, S)`.

Calegari–Freedman–Walker's proof deduces the lexicographic inequality for `c_t` from the strict
inequality `c_t^m(AB) < max(c_t^m(AA), c_t^m(BB))` for each `m`. That does not follow: values
`(7, 5)`, `(7, 1)`, `(3, 10)` for `AB`, `AA`, `BB` at `m = 2, 3` satisfy it in each coordinate and
violate it lexicographically. The geometric-mean form of §11.3 gives the alternative that
composes. *(Proof not in the literature: this step and the real part.)*

**Checks.**
- *Reversal.* `c_t^m(M̄) = conj(c_t^m(M))`, so `Re c_t^m` is reversal invariant, as `(PC)`
  needs `c_p(M̄) = c_p(M)`.

*Needs:* §§1.3, 7.1, 7.2, 10.3, 11.2, 11.3, 12.1.

### 12.3 Theorem A and its corollaries

Prove Theorem A (Calegari–Freedman–Walker): for every closed oriented surface `S`, the universal
pairing `⟨·, ·⟩_S` of oriented 3-manifolds is positive. Route: by §12.2 the function `c_p` satisfies
`(PC)`, so §7.2 makes `c = (c₀, c₁, c₂, c₃)` diagonally dominant, and §1.2 gives positivity.
Deduce:

- Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Theorem 3.1 for `S` a union of 2-spheres, and
  its Theorem 3.3 (combinations of genus-`g` handlebodies with zero norm vanish);
- with §2.2: for distinct `(A, S)`, `(B, S)` there is no lightlike vector `A − B`, and every
  nonzero `v ∈ M(S)` has `⟨v, v⟩_S ≠ 0`.

Theorem A does not say that some unitary TQFT separates `A` and `B`
(Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Problem 1a); that question is not a target here.

**Checks.**
- *Waldhausen's theorem is recovered.* For distinct handlebodies `A`, `B` of genus `g` bounding
  `S`, both doubles are `#_g S¹ × S²`, which is amphichiral, so `⟨A − B, A − B⟩ ≠ 0` forces
  `AB̄ ≇ #_g S¹ × S²`: genus-`g` Heegaard splittings of `#_g S¹ × S²` are standard (Waldhausen),
  the input of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's proof of Theorem 3.3.

*Needs:* §§1.2, 2.2, 7.2, 12.2.

## Layer 13: the unoriented pairing

### 13.1 The unoriented three-dimensional pairing

State as a target (Calegari–Freedman–Walker, theorem 7.1): for every closed surface `S`, orientable
or not, the unoriented universal pairing of 3-manifolds is positive. Prove the reductions that
Calegari–Freedman–Walker's sketch contains:

- the orientation cover of `AB` is `ÃB̃` glued along `S̃`, and that of `AA` is the oriented double
  of `(Ã, S̃)`, the lift of the reflection being orientation-preserving and acting on `S̃` as the
  deck involution;
- in `c_ι`, count pairs `(P, θ)` of a prime of the cover with an orientation-reversing involution,
  free or with isolated fixed points (giving `ℝP³` summands of `P/θ`), in place of primes; the
  argument of §7.2 then separates free factors with the same cover.

The remaining step, which the sketch asserts and which is false as stated, is the recovery of the
covering involution `θ` from the complexity: Calegari–Freedman–Walker claim that the number
`b_θ(X)` of boundary components of `X/θ` determines the propagation of `θ` over a Seifert piece
`X`, and that an isometric involution of a hyperbolic piece is determined by its germ. For
`X = F × S¹` with `F` a disc with four holes at the corners of a square, the free
orientation-reversing involutions `θ_h = ρ_h × (z ↦ −z)` and `θ_v = ρ_v × (z ↦ −z)`, for the
reflections `ρ_h`, `ρ_v` in the midlines, act isotopically on the outer boundary and have
`b_θ = 3`, yet pair the inner boundary components differently; and propagation across JSJ tori
carries only isotopy classes, which do not determine an isometric involution of a cusped piece.
State the needed lemma: *equivariant reconstruction*, a complexity on pairs `(M̃, θ)` of a closed
oriented 3-manifold with a free orientation-reversing involution, built from tensors on
fundamental domains of the group generated by the symmetries and `θ`, whose equality case recovers
`(Ã, θ_A)` from `(B̃, θ_B)` equivariantly relative to `S̃`. *(Proof not in the literature; the
lemma is new mathematics.)*

**Checks.**
- *Orientable `A`.* If `A` is orientable its cover is `A ⊔ Ā` with `θ` the swap, and the
  involution is recovered from the decomposition into the two copies.
- *One cover, two quotients.* `S² × S¹` is the orientation cover of both `ℝP² × S¹` and the
  nonorientable `S²`-bundle over `S¹`, by different involutions: the cover alone does not
  determine the quotient, which is why `c_ι` counts pairs `(P, θ)`.

*Needs:* §§7.2, 12.2, 12.3; MinimalSurfacesInThreeManifolds §8.2 (equivariant least-area
surfaces, for the hyperbolic pieces of the cover).

## Layer 14: dimension four

### 14.1 An exotic pair

Let `P = K3 # ℂP²‾` and `Q = 3ℂP² # 20ℂP²‾`. Prove:

- both are closed, smooth and simply connected with odd indefinite intersection forms of rank 23
  and signature `−17`, so their forms are isomorphic (both `3⟨1⟩ ⊕ 20⟨−1⟩`) and they are related by
  an orientation-preserving homotopy equivalence (FourManifolds §§1.3, 2.4, 7.2, with K3 the
  elliptic surface `E(2)`);
- `Q` has a metric of positive scalar curvature (PositiveScalarCurvature §§3.2–3.3, connected sums
  of `ℂP²` with the Fubini–Study metric and of `ℂP²‾`), so every Seiberg–Witten invariant of `Q`
  vanishes, `b₂⁺(Q) = 3 > 1` (SeibergWittenTheory §§5.2, 8.3: no solutions for `η` small at a
  metric of positive scalar curvature, and invariance);
- `P` is the blow-up at a point of a smooth quartic surface, a projective and hence Kähler
  surface, so it carries a symplectic form with `b₂⁺ = 3`, and its canonical Seiberg–Witten
  invariant is `±1` (TaubesGromov §§0.2, 9.1); the identification of the blow-up with
  `K3 # ℂP²‾` and the restriction of the Fubini–Study form to it are proved here (Griffiths–Harris,
  *Principles of algebraic geometry*, §4.6), no roadmap supplying blow-ups of complex surfaces;
- `P` and `Q` are not diffeomorphic: a diffeomorphism preserves or reverses orientation, the
  second impossible as `b₂⁺(P) = 3 ≠ 20 = b₂⁻(Q)`, the first contradicting the invariance of the
  Seiberg–Witten invariants under orientation-preserving diffeomorphisms.

**Checks.**
- *Orientation reversal of `Q`.* `Q̄ = 20ℂP² # 3ℂP²‾` has `b₂⁺ = 20`; `P` and `Q̄` are not even
  homotopy equivalent preserving orientation: an orientation hypothesis on homotopy equivalences
  of 4-manifolds is not empty.

*Needs:* FourManifolds §§1.3, 2.4, 7.2; PositiveScalarCurvature §§3.2, 3.3;
SeibergWittenTheory §§5.2, 8.3; TaubesGromov §§0.2, 9.1; ComplexKahlerGeometry §7.2.

### 14.2 Wall's theorem and the cork decomposition

Prove Wall's theorem: two closed smooth simply connected oriented 4-manifolds with isomorphic
intersection forms are smoothly h-cobordant (Wall, *On simply-connected 4-manifolds*, J. London
Math. Soc. 39 (1964)), through an orientation-preserving homotopy equivalence and surgery on an
oriented bordism between them below the middle dimension. Prove the decomposition of
Curtis–Freedman–Hsiang–Stong and Matveyev in the form used by
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang (§4, conditions (1)–(3)): a smooth simply connected
5-dimensional h-cobordism `(W; P, Q)` contains a sub-h-cobordism `(X; M, M')` with `X ≅ B⁵`, its
complement a product, `M` and `M'` contractible, `M ∪_∂ M̄' ≅ S⁴`, the doubles `M ∪ M̄` and
`M' ∪ M̄'` diffeomorphic to `S⁴`, and `M' ≅ M` by a diffeomorphism whose boundary restriction,
composed with the gradient identification, is an involution `τ` of `∂M`. Route: cancel handles of
index `0, 1, 4, 5` (CerfTheory §6.2, MorseTheory §2.3), engulf the ascending and descending spheres
in the middle level in `N` homotopy equivalent to a wedge of 2-spheres, and choose the 2-handles of
`N` so that the presentations read from `M = N/A` and `M' = N/D` are Andrews–Curtis trivial, so
that `M × I ≅ B⁵ ≅ M' × I` (HomotopySpheres §§1.1–1.3 for the handle cancellation in dimension
five). Freedman–Kitaev–Nayak–Slingerland–Walker–Wang carry out the model case and state that the
general configuration needs only more notation. *(Proof not in the literature beyond that model
case.)*

**Checks.**
- *The double needs the choice of handles.* The double of a contractible 4-manifold `M` built
  from 0-, 1- and 2-handles is the boundary of `M × I`, a homotopy 4-sphere; it is `S⁴` when the
  presentation of `π₁` read from the handles is Andrews–Curtis trivial, which is not known in
  general. The presentation read from Figure 5 of
  Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, `t⁻¹ata⁻¹s⁻¹as`, becomes trivial after
  2-handles representing `t` and `s` are added.

*Needs:* §14.1; CerfTheory §6.2; HomotopySpheres §§1.1–1.3; MorseTheory §2.3;
FourManifolds §2.4.

### 14.3 Unitary TQFTs and homotopy equivalent 4-manifolds

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 4.1, corrected): no unitary
4-dimensional TQFT distinguishes two smooth closed simply connected oriented 4-manifolds related
by an orientation-preserving homotopy equivalence. Route: by §14.2 they are `C ∪_S M` and
`C ∪_S M'` with `S = ∂M`; `x = M − M'` has `⟨x, x⟩_S = [M ∪ M̄] − [M ∪ M̄'] − [M' ∪ M̄] +
[M' ∪ M̄'] = S⁴ − S⁴ − S⁴ + S⁴ = 0`, so `Z(M) = Z(M')` by §2.2 and `Z(C ∪ M) = Z(C ∪ M')`.

The published statement omits the orientation: `ℂP²` and `ℂP²‾` are simply connected and homotopy
equivalent (they are the same manifold), and the invertible unitary theory `Z(M) = e^{iασ(M)}`,
which is a TQFT by Novikov additivity of the signature (FourDimensionalTorusSurgery §4.4) and
unitary as `σ(M̄) = −σ(M)`, takes the values `e^{iα}` and `e^{−iα}` on them.

**Checks.**
- *The vector is nonzero.* For the pair of §14.1, `M ≠ M'` in `Ṁ_4(S)`: otherwise `P ≅ Q`.

*Needs:* §§2.2, 14.1, 14.2; FourDimensionalTorusSurgery §4.4.

### 14.4 Non-positivity in dimension four

Prove: the oriented universal pairing of dimension four is not positive. Route: for the pair
of §14.1 and the cork of §14.2, `x = M − M'` is nonzero (§14.3, Checks) and lightlike (§14.3). Prove
the same for the unoriented pairing: the computation of `⟨x, x⟩` is unchanged, and `M ≠ M'` as
unoriented bounded manifolds because a diffeomorphism `P → Q` must preserve orientation (§14.1).

**Checks.**
- *Lightlike, not zero.* `⟨x, x⟩_S = 0` while `x` has two distinct basis elements with
  coefficients `1` and `−1`.

*Needs:* §§14.1–14.3.

### 14.5 s-cobordant 4-manifolds

Prove (Freedman–Kitaev–Nayak–Slingerland–Walker–Wang, Theorem 4.2): no unitary 4-dimensional TQFT
distinguishes smoothly s-cobordant closed oriented 4-manifolds. Route: in the middle level of the
s-cobordism, choose ascending and descending spheres exhibiting the vanishing of the Whitehead
torsion with `π₁` of their complement mapping isomorphically, by finger moves (Freedman–Quinn,
*Topology of 4-manifolds*, §7.1D); thicken them with immersed Whitney discs to `N` and the
sub-s-cobordism `(X; M, M')` with `X ≅ ♮_k S¹ × B⁴`, so `M ∪ M̄' ≅ #_k S¹ × S³`; show the doubles
`M ∪ M̄` and `M' ∪ M̄'` are `#_k S¹ × S³` by reading a presentation of the free group from the
model diagram; conclude as in §14.3 with `#_k S¹ × S³` in place of `S⁴`.
Freedman–Kitaev–Nayak–Slingerland–Walker–Wang carry out the model configuration. *(Proof not in
the literature beyond that model case.)*

**Checks.**
- *Simply connected case.* For `k = 0` this is §14.3 for h-cobordant manifolds, an s-cobordism
  being an h-cobordism when `π₁ = 1`.

*Needs:* §§2.2, 14.2, 14.3; CerfTheory §6.2.

## Downstream consumers

- No roadmap consumes this one: it is an endpoint of the family of 3-manifold roadmaps.
- TopologicalQuantumFieldTheories states that unitary TQFTs factor through the universal pairing
  and defers every statement about universal pairings here; Theorem A (§12.3) and §§14.3–14.5 are
  the statements a reader of that roadmap is sent to.

## Scope and ownership

This roadmap owns: universal pairings of manifolds, manifold–submanifold pairs, tangles and
labelled graphs, and their positivity, in dimensions at most four; diagonal dominance and the
lexicographic comparison lemma; Freedman–Kitaev–Nayak–Slingerland–Walker–Wang's Lemma 2.3,
Theorems 2.1, 3.1, 3.3, 4.1, 4.2 and Lemma 3.2; Calegari–Freedman–Walker's Theorem A, its
complexities `c₀`, `c₁`, `c₂`, `c₃`, `c_S`, `c_h`, `c_r`, `c_t` and their Lemma Schemas, Lemma 5.4,
Theorem 5.23, Lemma 3.18 with its Claim, the graph positivity theorems 6.6–6.9 with Lemmas 6.5 and
6.10, the tensors of §§6.3–6.4 and Lemmas 6.12, 6.13, 6.18, 6.21, 6.22, 6.25, and theorem 7.1;
Wall's theorem and the cork decomposition in the form of §14.2.

Not here:

- dimensions five and higher (Kreck–Teichner's non-positivity);
- Calegari–Freedman–Walker's §7.2 (orbifolds) and §7.3 (tangles in dimension three), which that
  paper only sketches; its Question 1.3, Conjecture 5.13 and Conjecture C.1;
- the separation of manifolds by a single unitary TQFT (Freedman–Kitaev–Nayak–Slingerland–Walker–
  Wang, Problems 1a–1b);
- TQFTs, unitarity and the finite gauge theories (TopologicalQuantumFieldTheories); the volume
  inequalities of Calegari–Freedman–Walker §§5.1, 5.3 (ScalarCurvatureAndHyperbolicVolume); the
  real length spectrum and orthogeodesics (GeometricConvergenceOfHyperbolicManifolds); sphere
  systems and Laudenbach's theorems (SphereSystemsInThreeManifolds); the relative characteristic
  submanifold (CharacteristicSubmanifoldsOfThreeManifolds); mapping classes of Seifert pieces and
  canonical base curves (SeifertFiberedSpaces); every decomposition theorem for 3-manifolds.

## Exact supplier contracts

### From Mathlib

`Finsupp`, `Multiset`, `Multiset.sort`, `List.Lex`, `MvPolynomial`, `AlgebraicIndependent`,
`TensorProduct`, `Matrix.PosDef`, `Matrix.PosSemidef`, `Matrix.PosDef.det_pos`,
`Matrix.PosDef.fromBlocks₁₁`, `Matrix.det_fromBlocks₁₁`, `inner_mul_le_norm_mul_norm`,
`CategoryTheory.MonoidalCategory`.

### From Tau Ceti

`TauCeti.SmoothEmbedding`, `TauCeti.Manifold.Orientation`, `TauCeti.IsPrimeManifold`,
`TauCeti.KneserPrimeDecompositionTheorem`, `TauCeti.MilnorPrimeDecompositionTheorem`,
`TauCeti.JSJTheorem`, `TauCeti.IsIncompressible`, `TauCeti.MostowRigidity`,
`TauCeti.HeegaardSplitting`.

### From TauCetiRoadmap.TopologicalQuantumFieldTheories (pull request 7151)

§1.4 (the bordism categories `Bord_n^SO`, `Bord_n^O`, the dagger), §3.1 (unitary TQFTs), §3.2
(positivity of partition functions, the third item and the Gram matrix), §8.4 (the real
Dijkgraaf–Witten package), §11.1 (separation by finite gauge theories, three-dimensional form).
`Suggested.lean` copies `BordObj`, `Bordism`, `Bord`, its category and monoidal instances and
`dagger` verbatim.

### From TauCetiRoadmap.GeometricTopology

§1.7 (classification of compact surfaces), §4.9 (unique factorization of knots, the knot
monoid), §7.2 (Mostow rigidity), §7.3 (finite-volume hyperbolic manifolds, finite isometry group
`≅ Out(π₁)`), §§8.1–8.5 (Dehn's lemma, the loop and sphere theorems, prime decomposition, Haken
manifolds, Seifert fibred spaces, the JSJ theorem).

### From TauCetiRoadmap.GeometricTopologyPartII (pull request 3784)

§8.3 (Waldhausen's isotopy theorem, `π₀ Homeo ≅ Out(π₁)` for Haken manifolds).

### From TauCetiRoadmap.SphereSystemsInThreeManifolds (pull request 7149)

§1.2 (sphere and disc systems), §§2.1–2.4 (sum graphs, relative sum graphs, realization), §§3.2–3.4
(uniqueness of sum graphs, the relative theorem, Singer moves).

### From TauCetiRoadmap.GeometrizationAndItsConsequences (pull request 7213)

§§5.2–5.3 (totally geodesic boundary structures, closed and pared), §7.4 (residual finiteness of
compact 3-manifold groups).

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds (pull request 7202)

§3.1 (the gluing lemma, Calegari–Freedman–Walker's Remark 3.21), §3.2 (independent tori), §4.3
(small pieces), §6.4 (`Σ_CFW`, insulators, the decomposition of Remark 4.21, uniqueness), §6.6
(characteristic submanifolds and gluing; a JSJ torus meets `S` in a nonempty even number of
circles).

### From TauCetiRoadmap.SeifertFiberedSpaces (pull request 7165)

§1.2 (orbifold Euler characteristic, multiplicativity), §§3.1–3.4 (horizontal surfaces,
sufficiently large spaces, `I`-bundles, `K̃`), §5.2 (big centre, corrected), §5.3 (the boundary
action of a bounded piece), §5.4 (fibre slips, excluding `T² × I`), §5.5 (canonical base curves and
the gluing number, repaired).

### From TauCetiRoadmap.GraphManifolds

§§2.4–2.6 (relative Euler number, change of section, additivity, classification relative to
sections).

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds (pull request 7235)

§5.2 (the real length spectrum, its order and multiplicity convention), §5.3 (totally geodesic
boundary, doubles, orthogeodesics, cusp-crossing arcs and their length bound, the decomposition of
closed geodesics of the double).

### From TauCetiRoadmap.ScalarCurvatureAndHyperbolicVolume (pull request 7237)

§7.5 and §8.8 (`2 vol(AB) ≥ vol(AA) + vol(BB)`, equality iff `S` is totally geodesic, and
`vol(AB) ≥ min(vol(AA), vol(BB))` with equality only if the three agree and `S` is totally
geodesic), §8.5 (the topology of the gluing, pared hypotheses).

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds (pull request 7158)

§8.2 (equivariant least-area surfaces, the two-sided case).

### From TauCetiRoadmap.KleinianGroups

§2.1 (Dirichlet fundamental domains, `TauCeti.dirichletDomain`).

### From TauCetiRoadmap.CerfTheory, HomotopySpheres and MorseTheory

CerfTheory §6.2 (handle cancellation); HomotopySpheres §§1.1–1.3 (handle decompositions and
cancellation, the h-cobordism theorem in dimensions at least five); MorseTheory §2.3 (handles and
change of chart).

### From TauCetiRoadmap.FourManifolds, FourDimensionalTorusSurgery and gauge theory

FourManifolds §1.3 (connected-sum comparisons), §2.4 (homotopy classification by the intersection
form), §7.2 (the elliptic surfaces, `E(2) ≅ K3`, its form); FourDimensionalTorusSurgery §4.4
(Novikov additivity of the signature); PositiveScalarCurvature §§3.2–3.3 (the surgery theorem and
connected sums); SeibergWittenTheory §5.2 (vanishing at positive scalar curvature), §8.3
(invariance); TaubesGromov §0.2 and §9.1 (`SW⁰ = Gr`, the canonical class); ComplexKahlerGeometry
(the Fubini–Study form).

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
- M. H. Freedman and F. Quinn, *Topology of 4-manifolds*, Princeton University Press (1990).
- F. Laudenbach, *Topologie de la dimension trois: homotopie et isotopie*, Astérisque 12 (1974).
- J. Hempel, *Residual finiteness for 3-manifolds*, in *Combinatorial group theory and topology*,
  Ann. of Math. Stud. 111 (1987), 379–396.
- C. H. Taubes, *The Seiberg–Witten invariants and symplectic forms*, Math. Res. Lett. 1 (1994),
  809–822.
- E. Witten, *Monopoles and four-manifolds*, Math. Res. Lett. 1 (1994), 769–796.
- M. Kreck and P. Teichner, *Positivity of topological field theories in dimension at least 5*,
  J. Topol. 1 (2008), 663–670 (outside the scope of this roadmap).
