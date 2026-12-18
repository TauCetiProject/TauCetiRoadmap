# Roadmap: Algebraic and noncommutative generating functions

**Summary.** This roadmap builds the combinatorial and noncommutative parts of the theory of
algebraic generating functions. Its objects are plane trees whose vertices have their numbers of
children in a prescribed set `S` (plane `S`-trees), with the families equinumerous with them:
Łukasiewicz words, lattice paths below the diagonal, bracketings and dissections of a convex
polygon; walks in `ℕ^σ` with a prescribed set of steps; and formal series in noncommuting
variables, with their rational, recognizable and algebraic subclasses, their abelianizations and
their specializations at noncommutative Laurent monomials.

The headline theorems are these.

- **Plane trees and their relatives.** For every `S ⊆ ℕ`, the plane `S`-trees with `n` vertices
  and `m` leaves correspond bijectively to their Łukasiewicz words, to lattice paths from
  `(0, 0)` to `(m − 1, m − 1)` with `n − 1` steps `(0, 1)` or `(k − 1, 0)`, `k ∈ S`, never above
  the diagonal, and to the `S`-bracketings of `m` letters with `n − m` pairs of parentheses. For
  `S ⊆ {2, 3, …}` they correspond to the dissections of a convex `(m + 1)`-gon into `n − m`
  regions each with `k + 1` sides for some `k ∈ S`. The series `u = ∑ T_S(m, n) tᵐ xⁿ` is the
  unique series without constant term with `u = t x + x ∑_{k ∈ S, k ≥ 1} uᵏ`.
- **Walks.** For any set `S` of steps in `ℕ^σ`, the series counting walks with steps in `S` by
  length and endpoint is `1/(1 − z ∑_{s ∈ S} xˢ)`; if `0 ∉ S`, the series counting them by
  endpoint alone is `1/(1 − ∑_{s ∈ S} xˢ)`.
- **Schützenberger's theorem.** Over a commutative ring `R` and a finite alphabet, a series in
  noncommuting variables is rational, that is, lies in the smallest subalgebra containing the
  polynomials and closed under inverses, exactly when it is recognizable,
  `⟨f, w⟩ = λ μ(w) γ` for a monoid homomorphism `μ` from words to `d × d` matrices. Rational
  series are recognizable over every alphabet, and over every infinite alphabet `∑ xᵢ` is
  recognizable and not rational.
- **Algebraic series.** Every proper algebraic system `zᵢ = pᵢ(x, z)` has exactly one solution
  without constant terms. Over a field `K` and a finite alphabet, the commutative image of a
  component of such a solution is algebraic over `K(x)`; the Hadamard product of a rational and an
  algebraic series is algebraic; and the series of words reducing to the identity in a free group
  is algebraic.
- **Noncommutative diagonals.** If `S` is a rational series in letters `x_a, y_a` (`a` in a finite
  set) with coefficients in `K(t)`, and the coefficients of the words that reduce to a free-group
  element `u` under `y_a ↦ x_a⁻¹` are summable in `K((t))`, their sum is algebraic over `K(t)`. In
  particular, for a Laurent polynomial `P` in noncommuting variables, `∑ₙ [u] Pⁿ tⁿ` is algebraic.

The commutative theory of rational, algebraic and D-finite series in one variable, Hadamard
products and diagonals is HadamardProductsAndDFiniteSeries, whose rationality of series in several
variables and diagonals this roadmap uses. Puiseux expansions and the roots of polynomials over
`K((t))` are FormalLaurentPuiseux. Plane trees and their Łukasiewicz coding come from
BienaymeGaltonWatsonTrees, through Tau Ceti's plane trees, and the solution operator of
`f = x φ(f)` with its tree expansion from FormalLagrangeInversion. The series in noncommuting
variables are Tau Ceti's word series, whose carrier FreeProbability specifies.

Layer 1 treats plane `S`-trees: codings, bracketings, the bivariate generating function and
polygon dissections. Layer 2 counts walks with a set of steps. Layer 3 develops series in
noncommuting variables: units, polynomials, supports and Hadamard products, the abelianization,
rational and recognizable series and Schützenberger's theorem. Layer 4 treats proper algebraic
systems, algebraic series and languages, the free-group identity language, the Jacobian criterion
and the algebraicity of abelianizations and of rational ⊙ algebraic products. Layer 5 specializes
series at `1` and at noncommutative Laurent monomials and proves the theorem on noncommutative
diagonals with its corollary.

## Conventions

- **Coefficients.** In Layers 3 and 4, `R` is a commutative ring unless the section says
  otherwise; §3.1 holds over every ring and the abelianization (§3.3) over every commutative
  semiring. `K` is a field where a section says so (§§3.4 for the abelianization and one-letter
  statements, 3.5 for the Hankel criterion, 4.4, 4.5 and Layer 5). Stanley works over a field; the
  ring generality costs nothing, because a word series is invertible exactly when its constant
  coefficient is a unit (§3.1), and every route in Layers 3 and 4 inverts only such series. It
  covers signed counting over `ℤ`. Series over semirings with a star operation in place of the
  inverse (rational series over `ℕ` or over the Boolean semiring) are not treated.
- **Word series.** A series in noncommuting variables is Tau Ceti's `TauCeti.WordSeries ι R`, a
  function on the free monoid `FreeMonoid ι` with the concatenation product. The alphabet `ι` is
  any type; finiteness (`[Finite ι]`) is written where it is used. `⟨f, w⟩` is `coeff w f`,
  `|w| = w.toList.length` is the length of a word, `1` is the empty word, `xᵢ = X i` is the series
  of the letter `i`, and the constant coefficient is `constantCoeff f = ⟨f, 1⟩`. A series is
  *proper* when its constant coefficient is `0`. The inverse is Mathlib's `Ring.inverse`, which is
  `0` on non-units; every statement about inverses holds with this value.
- **Polynomials.** Noncommutative polynomials are Mathlib's free algebra `FreeAlgebra R ι`. The
  coefficient of a word `w` in a polynomial `p` is `(FreeAlgebra.basisFreeMonoid R ι).repr p w`.
  Polynomials are read as word series through the algebra map `ofFreeAlgebra` of §3.2.
- **Languages.** A language is Mathlib's `Language ι`, a set of `List ι`; words of `FreeMonoid ι`
  and lists are identified by `FreeMonoid.toList` and `FreeMonoid.ofList`. Stanley calls a
  language *rational over `K`* when it is the support of a rational series and *algebraic over
  `K`* when it is the support of an algebraic series. These notions are named
  `Language.IsRationalSupport R L` (§3.6) and `Language.IsAlgebraicSupport R L` (§4.2) and are
  never called "regular" or "context-free": in this roadmap those words mean only Mathlib's
  `Language.IsRegular` and `Language.IsContextFree`, which are different notions (§3.6, Checks).
- **Plane trees.** A plane tree is Tau Ceti's `TauCeti.PlaneTree Unit`, the finite plane trees of
  BienaymeGaltonWatsonTrees §1.1 (the equivalence is BienaymeGaltonWatsonTrees §1.2), with its
  vertices (`TauCeti.PlaneTree.vertices`, Ulam–Harris addresses), the number of children
  `TauCeti.PlaneTree.degreeAt t u` and the number of vertices `TauCeti.PlaneTree.size`. Its
  Łukasiewicz word (the numbers of children in depth-first order) and the predicate
  `IsForestCode` are those of BienaymeGaltonWatsonTrees §2.1. A leaf is a vertex with no
  children. For a set `S ⊆ ℕ`, a plane `S`-tree is a plane tree in which every vertex with at least
  one child has its number of children in `S`; so `S` and `S ∪ {0}` define the same trees.
  `sTrees S n m` is the set of plane `S`-trees with `n` vertices and `m` leaves; Stanley's number
  `T_S(m, n)` is its cardinality, with the arguments in the other order.
- **Polygons.** The convex `N`-gon has vertices `0, …, N − 1` in cyclic order, and diagonals and
  crossings are those of SymbolicMethodAndCombinatorialClasses §6.1 (`Polygon.IsDiagonal`,
  `Polygon.Crosses`). The root side is `(0, N − 1)`. Dissections are treated for `N ≥ 3` and for
  sets `S ⊆ {2, 3, …}` only: Stanley's dissections for `1 ∈ S` contain two-sided regions, which
  this roadmap does not model.
- **Series in several variables.** `MvPowerSeries σ R`; rationality of series in several
  variables is `MvPowerSeries.IsRational` of HadamardProductsAndDFiniteSeries §2.3 (over a field,
  `Q F = P` with `Q ≠ 0`), and the diagonal is `MvPowerSeries.diagonal` of its §1.2. The
  bivariate tree series of §1.3 lies in `R[t]⟦x⟧`, the power series in `x` over the polynomial
  ring in `t`.
- **Free groups.** For a type `A`, the alphabet of the noncommutative Laurent monomials is
  `A ⊕ A`, with `x_a = Sum.inl a` and `y_a = Sum.inr a`; `toFreeGroup A : FreeMonoid (A ⊕ A) →*
  FreeGroup A` sends `x_a` to `a` and `y_a` to `a⁻¹`. The word `w` *reduces to* `u` when
  `toFreeGroup A w = u`.
- **Laurent series.** `K((t))` is Mathlib's `LaurentSeries K` (`K⸨X⸩`), and `K(t)` is `RatFunc K`,
  embedded in it by Mathlib's `RatFunc.coeToLaurentSeries` (the algebra structure is Mathlib's
  scoped instance `RatFunc.liftAlgebra`). A family of Laurent series is
  summable when it is a `HahnSeries.SummableFamily ℤ K`, and its sum is `hsum`.
- **Namespace.** Implementations live in the `TauCeti` namespace, with `WordSeries.` names for
  word series. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.NoncommutativeRationalAndAlgebraicSeries`.

## Layer 1: plane S-trees and their relatives

### 1.1 Plane S-trees and their codings

Define the number of leaves `PlaneTree.leafCount`, the predicate `PlaneTree.IsSTree S` and the
sets `PlaneTree.sTrees S n m` (Conventions). Prove:

- finiteness (`finite_setOf_size_eq`): for every `n` there are finitely many plane trees with `n`
  vertices; hence every `sTrees S n m` is finite;
- the Łukasiewicz coding (`bijOn_degrees_sTrees`): the Łukasiewicz word `t ↦ PlaneTree.degrees t`
  is a bijection from `sTrees S n m` onto the words `w` with `IsForestCode 1 w`, of length `n`,
  with exactly `m` letters `0` and every nonzero letter in `S`; the decoder of
  BienaymeGaltonWatsonTrees §2.1 is its inverse;
- step sequences: for `n ≥ 1`, `w ↦ (w.dropLast).map (· − 1)` (with values in `ℤ`) is a bijection
  from these words onto the sequences `(i_1, …, i_{n−1})` of integers with every `i_j = −1` or
  `i_j + 1 ∈ S` with `i_j + 1 ≥ 1`, exactly `m − 1` entries `−1`, all partial sums
  `i_1 + ⋯ + i_j ≥ 0` and total sum `0`; read as the lattice path with steps `(1, i_j)`, these are
  Stanley's Łukasiewicz paths from `(0, 0)` to `(n − 1, 0)` that never go below the axis;
- paths below the diagonal (`bijOn_codeToDiagPath`): for `n, m ≥ 1`, replacing each letter `0`
  of `w.dropLast` by the step `(0, 1)` and each letter `k ≥ 1` by `(k − 1, 0)` is a bijection from
  these words onto the lattice paths from `(0, 0)` to `(m − 1, m − 1)` with `n − 1` steps, each
  `(0, 1)` or `(k − 1, 0)` with `k ∈ S`, `k ≥ 1`, whose points `(a, b)` all satisfy `b ≤ a`.

The inverse maps are part of the targets, so that the subsequent sections can compute through them.
(Stanley, EC2, Proposition 6.2.1 (i), (ii), (iv), (v).)

*Source:* EC2 Proposition 6.2.1; Axiom `EnumerativeCombinatorics/Tree/PlaneSTree.lean`,
`Tree/StepSequence.lean`.

*Needs:* BienaymeGaltonWatsonTrees §§1.1, 1.2, 2.1; Tau Ceti `TauCeti.PlaneTree`,
`TauCeti.PlaneTree.vertices`, `TauCeti.PlaneTree.degreeAt`, `TauCeti.PlaneTree.size`,
`TauCeti.PlaneTree.sum_map_degreeAt_vertices_add_one`.

**Checks.**

- `S = {2}`, `n = 5`: two trees, with words `[2, 2, 0, 0, 0]` and `[2, 0, 2, 0, 0]`, both with
  `m = 3` leaves; their paths below the diagonal are `(1,0), (1,0), (0,1), (0,1)` and
  `(1,0), (0,1), (1,0), (0,1)`, ending at `(2, 2)`.
- A definition of `S`-trees requiring every number of children, including the `0` of a leaf, to
  lie in `S` would give no trees at all unless `0 ∈ S`; with the definition here `S` and `S ∪ {0}`
  give the same sets.
- `S = {1, 2}`: the numbers of `S`-trees with `n = 1, …, 6` vertices are the Motzkin numbers
  `1, 1, 2, 4, 9, 21`.
- `S = {3}`: `sTrees {3} 7 5` has `3 = (1/7) C(7, 2)` elements, the value of FormalLagrangeInversion
  §7.1's `fussCatalan 3 2` (Stanley's Proposition 6.2.2), and `sTrees {3} n m` is empty unless
  `(n, m) = (3j + 1, 2j + 1)`, for instance for `n = 5`.
- `S = {2}`: the paths below the diagonal from `(0, 0)` to `(j, j)` with unit steps number
  `1, 1, 2, 5, 14, 42` for `j = 0, …, 5`, as Mathlib's `DyckWord.card_dyckWord_semilength_eq_catalan`
  gives for Dyck words (Stanley's Corollary 6.2.3 (iv), (v)).

### 1.2 Bracketings

The bracketing alphabet has three letters, `x`, `(` and `)`. The `S`-bracketings form the
smallest set of words containing `x` and containing `( W₁ ⋯ W_k )` for every `k ∈ S` with `k ≥ 1`
and all `S`-bracketings `W₁, …, W_k` (`IsSBracketing S`). The bracketing of a plane tree
(`PlaneTree.bracketing`) is `x` for a leaf and `( B₁ ⋯ B_k )` for a root whose subtrees have
bracketings `B₁, …, B_k`. Prove:

- unique readability (`eq_of_flatten_eq_of_isSBracketing`): two lists of `S`-bracketings with
  the same concatenation are equal;
- the bijection (`bijOn_bracketing_sTrees`): bracketing is a bijection from `sTrees S n m` onto
  the `S`-bracketings with `m` letters `x` and `n − m` letters `(`, the letters `x` corresponding to
  the leaves and the pairs of parentheses to the other vertices.

(Stanley, EC2, Proposition 6.2.1 (iii).)

*Source:* EC2 Proposition 6.2.1 (iii) and p. 170; Axiom `EnumerativeCombinatorics/Tree/SBracketing.lean`.

*Needs:* §1.1; Mathlib `List.flatten`.

**Checks.**

- `S = {2}` with three letters: `((xx)x)` and `(x(xx))`; with four letters there are
  `5 = catalan 3` bracketings (Stanley's Corollary 6.2.3 (iii), with §1.1 and
  FormalLagrangeInversion §7.1 at `s = 2`).
- `(x)` is a `{1}`-bracketing and not a `{2}`-bracketing; `()` is an `S`-bracketing for no `S`,
  even when `0 ∈ S`, since a leaf is written `x`.
- For `S = {1, 2}`, the word `(xx)(x)` is not an `S`-bracketing but is the concatenation of the
  two `S`-bracketings `(xx)` and `(x)`; unique readability splits it in exactly this way.

### 1.3 The bivariate generating function

For a commutative ring `R`, the series `u_S = ∑_{n, m} T_S(m, n) tᵐ xⁿ` lies in `R[t]⟦x⟧`
(`sTreeSeries`), and `P_S(y) = ∑_{k ∈ S, k ≥ 1} yᵏ` (`stepPowerSeries`). Prove that `u_S` is the
solution `lagrangeSolution (C t + P_S)` of FormalLagrangeInversion §4.1 over `R[t]`, so that
(`sTreeSeries_eq`)

`u_S = t x + x P_S(u_S)`,

and `u_S` is the only series without constant term satisfying this equation. Route: the tree
expansion of FormalLagrangeInversion §5.2 with `φ = t + P_S` gives a plane tree the weight
`t^(number of leaves)` when it is an `S`-tree and `0` otherwise. (Stanley, EC2, Proposition 6.2.4,
(6.15).)

For `S ⊆ {2, 3, …}` a plane `S`-tree with `m` leaves has at most `m − 1` vertices that are not
leaves, so there are finitely many plane `S`-trees with `m` leaves, and the series counting them by
leaves alone, `v_S = ∑_m |{t : IsSTree S t, leafCount t = m}| tᵐ ∈ R⟦t⟧` (`sTreeLeafSeries`), is
defined. Prove (`sTreeLeafSeries_eq`) `v_S = t + P_S(v_S)`, and that `v_S` is the only series
without constant term satisfying it. Route: decompose a tree at its root, a leaf or a root with a
list of `k ∈ S` subtrees, as in BienaymeGaltonWatsonTrees §1.1; uniqueness by comparing
coefficients, since `P_S` has no terms of degree below `2`.

The closed form of `T_S` for `S = {k}` (Stanley's Proposition 6.2.2) is the count of
`k`-ary trees of FormalLagrangeInversion §7.1 and BienaymeGaltonWatsonTrees §2.6, and is not
restated.

*Source:* EC2 Proposition 6.2.4; Axiom `EnumerativeCombinatorics/Tree/PlaneSTreeGF.lean`.

*Needs:* §1.1; FormalLagrangeInversion §§4.1, 5.2; BienaymeGaltonWatsonTrees §1.1; Mathlib
`PowerSeries.subst`, `Polynomial`.

**Checks.**

- `S = {2}`: `u = t x + x u²`, and the coefficient of `t^(j+1) x^(2j+1)` is `catalan j`.
- `S = {1, 2, 3, …}`: the coefficient of `x⁴` is `t + 3t² + t³` (the Narayana numbers), and at
  `t = 1` the coefficients of `x¹, …, x⁵` are `1, 1, 2, 5, 14`, the counts `catalan (n − 1)` of
  BienaymeGaltonWatsonTrees §2.6.
- `S = {1, 2}`: at `t = 1` the coefficients of `x¹, …, x⁶` are the Motzkin numbers
  `1, 1, 2, 4, 9, 21`.
- Putting `0` into `S` does not change `u_S`: `P_S` omits `k = 0`. Including `y⁰ = 1` in `P_S`
  would add `x` to the right side and count every leaf with weight `t + 1`.
- `S = {2, 3, …}`: the coefficients of `t¹, …, t⁶` in `v_S` are `1, 1, 3, 11, 45, 197`. For
  `S = {1, 2}` the series `v_S` is not defined: infinitely many `S`-trees have `2` leaves.

### 1.4 Polygon dissections

For `N ≥ 3`, a dissection of the convex `N`-gon is a set `D` of pairwise noncrossing diagonals
(`Polygon.IsDissection`). For a chord `c = (a, b)` in `D` or the root side, the region of `D`
directly below `c` has as vertices the `v` with `a ≤ v ≤ b` that lie strictly between the
endpoints of no other chord `d ∈ D` with `a ≤ d₁ < d₂ ≤ b`; its number of sides
(`Polygon.regionSides D c`) is the number of these vertices. For `S ⊆ {2, 3, …}`, an
`S`-dissection is a dissection in which every region, below the root side or below a diagonal of
`D`, has `k + 1` sides with `k ∈ S` (`Polygon.IsSDissection`). Prove:

- the side count: `∑_c (regionSides D c − 1) = N − 1 + |D|`, the sum over the chords `c` of `D`
  and the root side;
- the dissection tree: the plane tree `τ_D(c)` of a chord `c` has a root whose children, read
  along the region below `c` from `a` to `b`, are, for consecutive vertices `v < v′` of the region,
  `τ_D(v, v′)` when `(v, v′) ∈ D` and a leaf when `v′ = v + 1`; the dissection tree is `τ_D` of
  the root side. For `S ⊆ {2, 3, …}`, `D ↦ τ_D` is a bijection from the `S`-dissections of the
  `N`-gon with `r − 1` diagonals (`r` regions) onto the plane `S`-trees with `N − 1` leaves and
  `r` vertices that are not leaves (`card_sDissections` states the induced equality of
  cardinalities);
- the count of all dissections (`card_dissections`): the `N`-gon has `Nat.smallSchroder (N − 1)`
  dissections. Route: by the bijection with `S = {2, 3, …}`, summed over `r`, the `N`-gon has as
  many dissections as there are `{2, 3, …}`-trees with `N − 1` leaves, the coefficient of `t^(N−1)`
  in the series `v` of §1.3 (`sTreeLeafSeries`). There `P_S(v) = v²/(1 − v)`, so `w = 2v`
  satisfies `w² − (1 + t) w + 2t = 0` and is its only solution without constant term (the
  coefficients obey `w_n = ∑_(0<i<n) w_i w_(n−i) − w_(n−1)` for `n ≥ 2`, `w_1 = 2`). With
  Mathlib's large Schröder numbers `L_n` (`Nat.largeSchroder`), the recurrence
  `Nat.largeSchroder_succ` says `L = 1 + t L + t L²` for `L = ∑ L_n tⁿ`, and then `t (1 + L)`
  solves the same equation; so `2 v_m = L_(m−1)` for `m ≥ 2`, which is `2 smallSchroder m` by
  `Nat.two_mul_smallSchroder_succ`, and `v_1 = 1 = smallSchroder 1`.

(Stanley, EC2, Proposition 6.2.1 (vi), for `1 ∉ S`.)

*Source:* EC2 Proposition 6.2.1 (vi); Axiom `EnumerativeCombinatorics/Tree/Dissection/Basic.lean`,
`Tree/Dissection/Bijection.lean`.

*Needs:* §§1.1, 1.3; SymbolicMethodAndCombinatorialClasses §6.1; Mathlib `Nat.smallSchroder`,
`Nat.largeSchroder`, `Nat.largeSchroder_succ`, `Nat.two_mul_smallSchroder_succ`.

**Checks.**

- In the hexagon with `D = {(0, 2), (0, 4)}`, the regions below `(0, 5)`, `(0, 4)` and `(0, 2)`
  have the vertices `{0, 4, 5}`, `{0, 2, 3, 4}` and `{0, 1, 2}`, so `3`, `4` and `3` sides, and
  `2 + 3 + 2 = 7 = 6 − 1 + 2`. Its tree is `node [node [node [leaf, leaf], leaf, leaf], leaf]`,
  with `5` leaves and numbers of children `2, 3, 2`; it is a `{2, 3}`-dissection.
- `N = 3, …, 7`: `1, 3, 11, 45, 197` dissections, the values `smallSchroder 2, …, smallSchroder 6`
  and the negative-control values of SymbolicMethodAndCombinatorialClasses §6.1.
- `S = {2}`: the `S`-dissections are the triangulations, and their number for `N = n + 2` is
  `catalan n`, SymbolicMethodAndCombinatorialClasses §6.1's `card_triangulations`.
- `S = {3}`: the `4`-, `6`-, `8`- and `10`-gons have `1, 3, 12, 55` dissections into
  quadrilaterals, the values `fussCatalan 3 j` of FormalLagrangeInversion §7.1.
- The restriction `S ⊆ {2, 3, …}` is needed: for `S = {1, 2}` there are infinitely many
  `S`-trees with `2` leaves (a chain of vertices with one child above a vertex with two), but the
  triangle has one dissection.

## Layer 2: walks with a set of steps

### 2.1 Walk generating functions

Let `σ` be a type of coordinates, `S` a set of steps in `σ →₀ ℕ` (possibly infinite) and `R` a
commutative ring. A walk of length `l` from `0` to `a` with steps in `S` is a sequence
`(s_1, …, s_l)` of elements of `S` with sum `a` (`walks S l a`). Prove:

- finiteness (`finite_walks`): there are finitely many walks of a given length and endpoint,
  since every step is at most the endpoint;
- the walk series (`walkSeries_mul`): `F_S = ∑_{l, a} N_S(a; l) xᵃ zˡ`, an element of
  `(MvPowerSeries σ R)⟦z⟧`, satisfies `F_S · (1 − z ∑_{s ∈ S} xˢ) = 1`; equivalently, the
  coefficient of `zˡ` is the `l`-th power of the step series `∑_{s ∈ S} xˢ` (`stepSeries`);
- the total series (`totalWalkSeries_mul`): if `0 ∉ S`, there are finitely many walks to each
  endpoint `a` (all of length at most the total degree of `a`), and their series
  `G_S = ∑_a N_S(a) xᵃ` satisfies `G_S · (1 − ∑_{s ∈ S} xˢ) = 1`;
- rationality: over a field and for finite `S` with `0 ∉ S`, `G_S` is rational in the sense of
  HadamardProductsAndDFiniteSeries §2.3.

(Stanley, EC2, Proposition 6.3.7, for `σ` with two elements; the general `σ` costs nothing.)

*Source:* EC2 Proposition 6.3.7; Axiom `EnumerativeCombinatorics/LatticePath/StepSetPath.lean`.

*Needs:* HadamardProductsAndDFiniteSeries §2.3; Mathlib `MvPowerSeries`, `PowerSeries`, `Nat.card`.

**Checks.**

- `S = {(1, 0), (0, 1)}`: `N_S((m, n)) = C(m + n, m)`, and `G_S = (1 − x − y)⁻¹`.
- With `(1, 1)` added: the diagonal coefficients `N_S((n, n))` are the central Delannoy numbers
  `1, 3, 13, 63` (the diagonal of `(1 − x − y − xy)⁻¹` of HadamardProductsAndDFiniteSeries §4.2).
- One coordinate, `S = {1, 2}`: `N_S(n)` is the Fibonacci number `1, 1, 2, 3, 5, 8` and
  `G_S = (1 − x − x²)⁻¹`.
- `S = {0, (1, 0)}`: infinitely many walks reach `(0, 0)` (any length), so `N_S((0,0))` is not
  finite and `1 − ∑_{s ∈ S} xˢ` has constant coefficient `0`: the total form needs `0 ∉ S`, while
  the walk series with the variable `z` exists for every `S`.

## Layer 3: series in noncommuting variables

### 3.1 Units and the geometric series

`R` is a ring, not necessarily commutative. Prove:

- units (`WordSeries.isUnit_iff_isUnit_constantCoeff`): a word series is a unit exactly when its
  constant coefficient is a unit of `R`; over a field (more generally a division ring), exactly
  when the constant coefficient is nonzero;
- the geometric series (`WordSeries.inverse_one_sub`): for proper `f`,
  `⟨(1 − f)⁻¹, w⟩ = ∑_{n ≤ |w|} ⟨fⁿ, w⟩`, a finite sum since `⟨fⁿ, w⟩ = 0` for `n > |w|`;
- the general inverse: if `c = constantCoeff f` is a unit, then
  `f⁻¹ = (1 − g)⁻¹ c⁻¹` with `g = 1 − c⁻¹ f` proper.

*Source:* EC2 §6.5, p. 196; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Inverse.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.constantCoeff`,
`TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt`; Mathlib `Ring.inverse`.

**Checks.**

- `(1 − x_a − x_b)⁻¹` has every coefficient `1`.
- `(1 − x_a)⁻¹ (1 − x_b)⁻¹ = ∑ x_aⁱ x_bʲ` has coefficient `0` at `x_b x_a`, while
  `(1 − x_b)⁻¹ (1 − x_a)⁻¹` has coefficient `1` there: inverses of noncommuting series do not
  commute.
- `x_a` is not a unit, and over `ℤ` neither is `2 + x_a`, whose constant coefficient is nonzero but
  not a unit: Stanley's criterion "constant term `≠ 0`" is the field case.

### 3.2 Polynomials, supports and the Hadamard product

`R` is a commutative semiring. Prove:

- polynomials (`WordSeries.ofFreeAlgebra`, `WordSeries.coeff_ofFreeAlgebra`): the `R`-algebra map
  `FreeAlgebra R ι → WordSeries ι R` sending each generator to its letter has coefficients the
  coordinates in the word basis `FreeAlgebra.basisFreeMonoid`; it is injective, and its range is
  the set of series of finite support (`WordSeries.mem_range_ofFreeAlgebra_iff`);
- supports and characteristic series (`WordSeries.support`, `WordSeries.ofLanguage`): the support
  of `f` is the language of the `w.toList` with `⟨f, w⟩ ≠ 0`; the characteristic series of a
  language `L` has coefficient `1` on the words of `L` and `0` elsewhere; over a nontrivial `R`,
  `support (ofLanguage R L) = L`; and `ofLanguage R` sends `⊤` to `∑_w w`, the empty language to
  `0` and `{[]}` to `1`;
- the Hadamard product (`WordSeries.hadamard`): `⟨f ⊙ g, w⟩ = ⟨f, w⟩ ⟨g, w⟩`; it is bilinear,
  associative and commutative with identity `∑_w w`, and
  `ofLanguage R L ⊙ ofLanguage R M = ofLanguage R (L ⊓ M)` (`WordSeries.hadamard_ofLanguage`).

*Source:* EC2 Definition 6.5.2(a), Definition 6.6.4(b) and p. 207; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Basic.lean`, `NoncommutativeSeries/Hadamard.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.coeff_mul`; Mathlib
`FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`, `Language`, `FreeMonoid.toList`.

**Checks.**

- `ofFreeAlgebra (x_a x_b − x_b x_a)` is nonzero, with coefficients `1` at `ab` and `−1` at `ba`.
- Over `ℤ`, `support (2 • ofLanguage ℤ L) = L`; over `ZMod 2` the series `2 • ofLanguage L` is
  `0` and its support is empty: the support depends on the coefficient ring.
- Over a one-letter alphabet, the Hadamard product corresponds under Tau Ceti's
  `TauCeti.WordSeries.powerSeriesEquiv` to the Hadamard product of power series of
  HadamardProductsAndDFiniteSeries §1.1.

### 3.3 The abelianization

`R` is a commutative semiring. The content of a word counts the occurrences of each letter, a
monoid homomorphism `FreeMonoid ι →* Multiplicative (ι →₀ ℕ)` (`WordSeries.content`). Prove:

- the abelianization (`WordSeries.abelianize`) is an `R`-algebra homomorphism
  `WordSeries ι R →ₐ[R] MvPowerSeries ι R` whose coefficient at `xⁿ` is the sum of `⟨f, w⟩` over
  the finitely many words `w` of content `n`, sending `x_i` to the variable `X i`;
- on polynomials it is the map `FreeAlgebra R ι → MvPolynomial ι R` sending each generator to its
  variable, followed by the inclusion into power series (`WordSeries.abelianize_ofFreeAlgebra`);
- it preserves constant coefficients, sends series vanishing on the words of length `< n`
  (Tau Ceti's `TauCeti.WordSeries.filtration n`) to series vanishing in total degree `< n`, and,
  over a commutative ring, commutes with `Ring.inverse` (`WordSeries.abelianize_inverse`).

*Source:* EC2 §6.5, p. 197; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Abelianization.lean`.

*Needs:* §§3.1, 3.2; Tau Ceti `TauCeti.WordSeries.filtration`; Mathlib `MvPowerSeries`,
`MvPolynomial`, `FreeMonoid.lift`, `finsum`.

**Checks.**

- `abelianize (x_a x_b − x_b x_a) = 0`: the abelianization is not injective.
- `abelianize ((1 − x_a − x_b)⁻¹) = (1 − X a − X b)⁻¹`, with coefficient `C(i + j, i)` at
  `X aⁱ X bʲ`, the number of words with `i` letters `a` and `j` letters `b`.
- `abelianize (ofLanguage R {aⁿbⁿ : n ≥ 0}) = ∑ (X a X b)ⁿ`, although the language is not regular.

### 3.4 Rational series

`R` is a commutative ring. The rational series (`WordSeries.rationalSubalgebra R ι`) form the
smallest subalgebra of `WordSeries ι R` that contains the polynomials and contains `Ring.inverse f`
for each of its elements `f`; `WordSeries.IsRational f` is membership. Prove:

- closure under inverses, and generation by the letters
  (`WordSeries.rationalSubalgebra_eq`): the smallest subalgebra containing every `x_i` and closed
  under `Ring.inverse` is the same;
- finitely many letters (`WordSeries.IsRational.exists_finset`): the words in the support of a
  rational series use letters from one finite set;
- over a field `K`: the abelianization of a rational series is rational in the sense of
  HadamardProductsAndDFiniteSeries §2.3 (`WordSeries.IsRational.abelianize`); and over a
  one-letter alphabet, `f` is rational exactly when the power series corresponding to it under
  `TauCeti.WordSeries.powerSeriesEquiv` is rational in the sense of ClassicalArithmeticCompletion
  §2.26 (`WordSeries.isRational_powerSeriesEquiv_iff`).

*Source:* EC2 Definition 6.5.2(b) and pp. 196–197; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Inverse.lean`,
`NoncommutativeSeries/InfiniteAlphabet.lean`.

*Needs:* §§3.1–3.3; HadamardProductsAndDFiniteSeries §2.3; ClassicalArithmeticCompletion §2.26;
Tau Ceti `TauCeti.WordSeries.powerSeriesEquiv`.

**Checks.**

- `(1 − x_a x_b)⁻¹ = ∑ (ab)ⁿ` is rational; for finite `ι`, `∑_w w = (1 − ∑_i x_i)⁻¹` is rational.
- Over an infinite alphabet, `∑_i x_i` uses infinitely many letters and is not rational.

### 3.5 Linear representations and recognizable series

A linear representation with a finite type of states `σ` (`WordSeries.LinearRepresentation ι R σ`,
with `[Fintype σ] [DecidableEq σ]`) is a monoid homomorphism `μ : FreeMonoid ι →* Matrix σ σ R`,
a row vector `λ` and a column vector `γ`; its series has `⟨f, w⟩ = λ μ(w) γ` for every word `w`,
the empty word included (`LinearRepresentation.toSeries`). A series is recognizable when it is the
series of some linear representation with `σ : Type` (`WordSeries.IsRecognizable`), as Mathlib's
`Language.IsRegular` quantifies over its state types. Prove, for a commutative ring `R`:

- Stanley's form (`WordSeries.isRecognizable_iff_forall_ne_one`): `f` is recognizable exactly
  when some representation agrees with `f` on the nonempty words; in particular `f + c` is
  recognizable exactly when `f` is, for every constant `c`;
- closure: constants, letters, sums, scalar multiples, products (`WordSeries.IsRecognizable.mul`,
  by block upper-triangular matrices, Mathlib `Matrix.fromBlocks`), inverses
  (`WordSeries.IsRecognizable.inverse`) and Hadamard products
  (`WordSeries.IsRecognizable.hadamard`, with state type `σ × τ` and Kronecker products, Mathlib
  `Matrix.kroneckerMap`);
- regular languages: if a DFA with finite state type accepts `L`, its transition matrices give a
  linear representation of `ofLanguage R L`, over every alphabet;
- the Hankel criterion, over a field `K` (`WordSeries.isRecognizable_iff_finiteDimensional`):
  with the left quotients `⟨u⁻¹ f, v⟩ = ⟨f, u v⟩`, `f` is recognizable exactly when the `K`-span of
  its left quotients is finite-dimensional, and then a representation with that dimension as the
  number of states exists (Fliess).

*Source:* EC2 Definition 6.5.3 and the proof of Theorem 6.5.7; M. Fliess, *Matrices de Hankel*;
Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Recognizable.lean`.

*Needs:* §§3.1, 3.2; Mathlib `Matrix`, `Matrix.fromBlocks`, `Matrix.kroneckerMap`,
`FreeMonoid.lift`, `DFA`, `Language.IsRegular`, `Submodule.span`, `FiniteDimensional`.

**Checks.**

- `∑_w |w|_a w` over the letters `a, b` has the representation `μ(a) = [[1, 1], [0, 1]]`,
  `μ(b) = 1`, `λ = (1, 0)`, `γ = (0, 1)`.
- The Hadamard product of series with representations on `p` and `q` states has one on `p · q`
  states; for `∑_w |w|_a w ⊙ ∑_w |w|_a w = ∑_w |w|_a² w` that is `4` states.
- `f = ofLanguage K {aⁿbⁿ : n ≥ 0}`: the left quotient by `aᵏ` has coefficient `1` at `bᵏ` and `0`
  at every `bʲ`, `j < k`, so the quotients by `1, a, a², …` are linearly independent and `f` is not
  recognizable.

### 3.6 Schützenberger's theorem

`R` is a commutative ring. Prove:

- triangular systems (`WordSeries.isRational_of_linear_system`,
  `WordSeries.linear_system_unique`): if `c_ij` are proper rational series and `d_i` rational
  series, `i, j` in a finite type, then series `B_j` with `∑_j B_j (δ_ij + c_ij) = d_i` for all
  `i` are rational; for proper `c_ij` and arbitrary `d_i` such `B_j` are unique (Stanley,
  Lemma 6.5.6);
- rational implies recognizable over every alphabet (`WordSeries.IsRational.isRecognizable`), by
  the closure properties of §3.5;
- recognizable implies rational over a finite alphabet; with the previous item,
  **Schützenberger's theorem** (`WordSeries.isRational_iff_isRecognizable`, `[Finite ι]`). Route:
  for a representation `μ`, the row series `A_ij = ∑_{w} μ(w)_ij w`, summed over all words
  including the empty one, satisfy `∑_t A_it (δ_tj − ∑_x μ(x)_tj x) = δ_ij`, a system of the first
  item, and `f = λ A γ`;
- the alphabet hypothesis is needed (`WordSeries.isRecognizable_and_not_isRational_sum_X`): over
  every infinite alphabet and nontrivial `R`, `∑_i x_i` is recognizable and not rational;
- corollaries for a finite alphabet: the Hadamard product of rational series is rational
  (`WordSeries.IsRational.hadamard`), and the characteristic series of a regular language is
  rational (`WordSeries.isRational_ofLanguage_of_isRegular`);
- Stanley's rational languages: define `Language.IsRationalSupport R L`, `L` is the support of a
  rational series over `R`. Every regular language over a finite alphabet is a rational support
  over every nontrivial `R`; the converse fails (Checks).

(Stanley, EC2, Lemma 6.5.6, Theorem 6.5.7, Definition 6.6.4(b); Schützenberger 1961.)

*Source:* EC2 Lemma 6.5.6, Theorem 6.5.7; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Schutzenberger.lean`,
`NoncommutativeSeries/InfiniteAlphabet.lean`.

*Needs:* §§3.4, 3.5; Mathlib `Language.IsRegular`, `DFA`, `Matrix`.

**Checks.**

- Over an infinite alphabet, `∑_i x_i` has the representation on two states `μ(x_i) = [[0, 1],
  [0, 0]]` for every `i`, `λ = (1, 0)`, `γ = (0, 1)`, and is not rational by §3.4: the statement
  "recognizable implies rational" without `[Finite ι]` is false.
- Over `ℚ` and the letters `a, b`, `∑_w (|w|_a − |w|_b) w` is rational (representation
  `μ(a) = [[1, 1], [0, 1]]`, `μ(b) = [[1, −1], [0, 1]]`, `λ = (1, 0)`, `γ = (0, 1)`), so its
  support `{w : |w|_a ≠ |w|_b}` is a rational language in Stanley's sense; it is not regular, since
  its complement `{w : |w|_a = |w|_b}` is not (`isRationalSupport_and_not_isRegular` in
  `Suggested.lean`). So `Language.IsRationalSupport` is not `Language.IsRegular`.
- `ofLanguage R {a}* {b}* = (1 − x_a)⁻¹ (1 − x_b)⁻¹`.
- Over a field, `ofLanguage K {aⁿbⁿ : n ≥ 0}` is not recognizable (§3.5, Checks), hence not
  rational, although its abelianization `∑ (X a X b)ⁿ = (1 − X a X b)⁻¹` is rational: rationality
  of the abelianization does not characterize rational series.
- Over an infinite alphabet, the language of the words of length `1` is regular (a DFA with three
  states), but its characteristic series is `∑_i x_i`, which is not rational: the corollary
  `isRational_ofLanguage_of_isRegular` needs `[Finite ι]`.

## Layer 4: algebraic series

### 4.1 Proper algebraic systems

`R` is a commutative ring and `κ` any type of unknowns. A system is a family
`p : κ → FreeAlgebra R (ι ⊕ κ)` of polynomials in the letters and the unknowns `z_j = Sum.inr j`;
it is proper (`WordSeries.IsProperSystem`) when no `pᵢ` has a constant term or a term `c z_j`. For
a family `r` of series, `WordSeries.substSystem r` is the `R`-algebra map sending each letter to
itself and each `z_j` to `r j`. A solution (`WordSeries.IsSolution`) is a family of proper series
with `rᵢ = substSystem r (pᵢ)` for every `i`. Prove (`WordSeries.existsUnique_isSolution`) that
every proper system has exactly one solution. Route: the coefficient of `w` in
`substSystem r (pᵢ)` depends only on the coefficients of the `r j` at words shorter than `w`;
define the solution by induction on `|w|`. (Stanley, EC2, Proposition 6.6.3, for finitely many
unknowns over a field.)

*Source:* EC2 Definition 6.6.1, Proposition 6.6.3; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/ProperSystem.lean`.

*Needs:* Tau Ceti `TauCeti.WordSeries`, `TauCeti.WordSeries.filtration`; Mathlib
`FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`.

**Checks.**

- One letter `x`, `z = x + z²`: the coefficient of `xⁿ⁺¹` in the solution is `catalan n`.
- Letters `a, b`, `z = ab + azb + abz + azbz`: the solution is the characteristic series of the
  nonempty Dyck words (Mathlib `DyckWord`, `a` an up step).
- `z = z` is not proper, and every proper series solves it; `z = 1 + xz` is not proper, and it has
  no proper solution: both conditions of properness are needed for existence and uniqueness.

### 4.2 Algebraic series and Stanley's algebraic languages

`R` is a commutative ring. A series `f` is algebraic (`WordSeries.IsAlgebraicSeries`) when
`f − constantCoeff f` is a component of the solution of a proper system with finitely many
unknowns (`κ : Type`, `[Finite κ]`). Prove:

- constants, letters and polynomials are algebraic;
- sums, products (`WordSeries.IsAlgebraicSeries.mul`) and inverses
  (`WordSeries.IsAlgebraicSeries.inverse`) of algebraic series are algebraic, so the algebraic
  series form a subalgebra `WordSeries.algebraicSubalgebra R ι` closed under `Ring.inverse`;
  route: for `f = a + z_f` and `g = b + z_g`, adjoin an unknown `z` with the equation
  `z = a p_g + b p_f + z_f z_g` for the product and `z = p_g + p_g z` for `(1 − g)⁻¹ − 1`, where
  `p_f`, `p_g` are the right sides of `z_f`, `z_g`, so that the new system stays proper;
- rational series are algebraic (`WordSeries.IsRational.isAlgebraicSeries`), from the previous
  item and §3.4;
- the support of an algebraic series uses finitely many letters;
- Stanley's algebraic languages: define `Language.IsAlgebraicSupport R L`, `L` is the support of
  an algebraic series over `R`; every rational support is an algebraic support.

*Source:* EC2 Definition 6.6.4; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/ProperSystem.lean`.

*Needs:* §§3.2, 3.4, 4.1.

**Checks.**

- `ofLanguage R {aⁿbⁿ : n ≥ 1}` is algebraic, with the system `z = ab + azb`; over a field it is
  not rational (§3.5, Checks; §3.6).
- The language of Dyck words is an algebraic support over every nontrivial `R` (§4.1, Checks).
- The constant series `c` is algebraic: `c − c = 0` is the solution of the proper system `z = 0`.

### 4.3 The free-group identity language

For a type `A`, the identity language `Δ_A` (`freeGroupIdentityLanguage A`) is the set of words in
the letters `x_a, y_a` that reduce to `1` in the free group on `A`. Prove that for finite `A` the
characteristic series `ofLanguage R Δ_A` is algebraic over every commutative ring `R`
(`isAlgebraicSeries_ofLanguage_freeGroupIdentityLanguage`), so `Δ_A` is an algebraic support over
every nontrivial `R`. Route (Stanley): every word of `Δ_A` factors uniquely into prime words, the
nonempty words of `Δ_A` with no nonempty proper prefix in `Δ_A`; a prime word beginning with the
letter `ℓ` ends with its inverse letter `ℓ̄` and is `ℓ v ℓ̄` with `v ∈ Δ_A` having no prime factor
beginning with `ℓ̄`; these decompositions give a proper system with `2 |A| + 1` unknowns.
(Stanley, EC2, Example 6.6.8.)

*Source:* EC2 Example 6.6.8; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/FreeGroupIdentityLanguage.lean`,
`NoncommutativeSeries/FreeGroupIdentitySeries.lean`.

*Needs:* §4.2; Mathlib `FreeGroup`, `FreeMonoid.lift`.

**Checks.**

- One generator: the words of `Δ` of length `2n` are those with `n` letters `x` and `n` letters
  `y`, `C(2n, n)` of them; none has odd length.
- Two generators: the numbers of words of `Δ` of lengths `0, 2, 4, 6, 8` are `1, 4, 28, 232, 2092`
  (closed walks on the `4`-regular tree).
- For infinite `A`, `ofLanguage R Δ_A` uses infinitely many letters, so it is not algebraic by
  §4.2: the finiteness of `A` is needed.

### 4.4 The Jacobian criterion

Let `F` be a field, `L` a field extension of `F`, `n` a finite type, `f : n → MvPolynomial n F` and
`α : n → L` with `fᵢ(α) = 0` for all `i` and `det (∂fᵢ/∂x_j (α)) ≠ 0`. Prove that every `αᵢ` is
separable (so algebraic) over `F` (`isSeparable_of_aeval_eq_zero_of_det_ne_zero`). Route through
Mathlib: let `A = F[x]/(f)` and `g ∈ A` the image of the Jacobian determinant. The naive
presentation of `A` with `n` variables and `n` relations
(`Algebra.PreSubmersivePresentation.naive` with the identity `n → n`, whose Jacobian matrix is
`(∂fⱼ/∂xᵢ)` by `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`) composed with the
presentation of the localization `A_g` with one variable and one relation
(`Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`)
has Jacobian `g · g` (`Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`),
a unit of `A_g`; so it is an `Algebra.SubmersivePresentation` of dimension `0`, `A_g` is standard
smooth of relative dimension `0` over `F`
(`Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`) and hence étale
(`Algebra.Etale`, Mathlib's instance for relative dimension `0`); an étale algebra over a field is
a finite product of finite separable field extensions (`Algebra.Etale.iff_exists_algEquiv_prod`);
`α` gives an `F`-algebra map `A_g → L`, since `g(α) ≠ 0`, which factors through one of the factors,
and `αᵢ` is the image of a separable element. (Stanley, EC2, Lemma 6.6.9.)

Mathlib states Jacobian conditions only for presentations; no roadmap states this elementwise
form, which is general field theory and is owned here.

*Source:* EC2 Lemma 6.6.9; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Jacobian.lean`.

*Needs:* Mathlib `MvPolynomial.pderiv`, `MvPolynomial.aeval`, `Matrix.det`, `IsSeparable`,
`Algebra.PreSubmersivePresentation.naive`, `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`,
`Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`,
`Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`,
`Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`, `Algebra.Etale`,
`Algebra.Etale.iff_exists_algEquiv_prod`.

**Checks.**

- `n = 1`, `f = Y² − 2` over `ℚ`, `α = √2 ∈ ℝ`: the Jacobian is `2√2 ≠ 0`.
- `n = 1`, `f = 0`: every `α` is a common zero and the Jacobian vanishes; `α = π ∈ ℝ` is not
  algebraic over `ℚ`, so the determinant hypothesis is needed.
- Over `F = 𝔽_p(s)`, `f = Yᵖ − s` has the inseparable root `s^(1/p)`, and its Jacobian `p Yᵖ⁻¹` is
  `0`: the conclusion "separable" is consistent with the hypothesis failing there.

### 4.5 The abelianization of an algebraic series

Let `K` be a field and `ι` finite. Prove (`isAlgebraic_abelianize`) that the abelianization of an
algebraic series is algebraic over `MvPolynomial ι K`; equivalently, by Mathlib's
`IsFractionRing.isAlgebraic_iff`, its image in the fraction field of `MvPowerSeries ι K` is
algebraic over the field of rational functions `K(x)`. Route: abelianize the system to commuting
equations `zᵢ = p̄ᵢ(x, z)` with solution `abelianize ∘ r`; because the system is proper, the matrix
`(δ_ij − ∂p̄ᵢ/∂z_j)` at the solution has determinant with constant coefficient `1`, hence nonzero;
apply §4.4 with `F` the fraction field of `MvPolynomial ι K`, `L` that of `MvPowerSeries ι K` and
`fᵢ = zᵢ − p̄ᵢ`. (Stanley, EC2, Theorem 6.6.10.)

*Source:* EC2 Theorem 6.6.10; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Jacobian.lean`.

*Needs:* §§3.3, 4.2, 4.4; Mathlib `IsFractionRing.isAlgebraic_iff`, `FractionRing`.

**Checks.**

- One generator: the abelianization of `ofLanguage K Δ` is `∑ C(2n, n) xⁿyⁿ = (1 − 4xy)^(−1/2)`
  (characteristic `0`), a root of `(1 − 4xy) Y² − 1`.
- `z = x + z²`: the abelianization of the solution is a root of `Y² − Y + x`.

### 4.6 Rational times algebraic

Prove (`isAlgebraicSeries_hadamard`) that the Hadamard product of a rational and an algebraic
series is algebraic, over every commutative ring `R` and every alphabet. Route: write the rational
series as `λ μ(w) γ` (§3.6); for the system `zᵢ = pᵢ` of the algebraic series, the matrix system
with unknowns `z_i^(jk)` obtained by replacing each letter `x` by `μ(x) x` and each `zᵢ` by the
matrix `(z_i^(jk))` is proper and has the solution `⟨s_i^(jk), w⟩ = μ(w)_jk ⟨rᵢ, w⟩`; the Hadamard
product is a linear combination of these components and a constant. (Stanley, EC2,
Proposition 6.6.12, over a field and a finite alphabet.)

*Source:* EC2 Proposition 6.6.12; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Hadamard.lean`.

*Needs:* §§3.5, 3.6, 4.2; Mathlib `Matrix`.

**Checks.**

- `(∑_w w) ⊙ g = g`.
- One generator, letters `x, y`: `ofLanguage R ({x}* {y}*) ⊙ ofLanguage R Δ = ofLanguage R
  {xⁿyⁿ : n ≥ 0}`, algebraic, and over a field not rational (§3.6, Checks).

## Layer 5: specialization and noncommutative diagonals

### 5.1 Specialization at one

Let `K` be a field and `σ` finite. For `y ∈ MvPowerSeries σ K(t)` and `z ∈ K((t))`, `y(1, …, 1)` is
well defined and equal to `z` (`HasSumAtOne y z`) when the coefficients of `y`, read in `K((t))`,
form a summable family with sum `z`. Prove (`isAlgebraic_of_hasSumAtOne`) that if `y` is algebraic
over `MvPolynomial σ K(t)` and `y(1, …, 1) = z`, then `z` is algebraic over `K(t)`. Stanley's
multivariate Laurent series are the products of a Laurent monomial and such a `y`, and the monomial
does not change the specialization or algebraicity, so his statement is this one (his ring
`K(x)((x_1, …, x_k))` of p. 167 has supports in a translate of `ℕ^k`). Route: by induction on the number
of variables, setting one variable to `1` at a time; for this the statement is generalized to
coefficients in `K((t))` with the algebraic relation still over `K(t)[x]`. In one variable `x₁`,
the series with summable coefficient family form a subring on which `x₁ ↦ 1` is a ring
homomorphism, and it is a domain; dividing a relation `∑ Pᵢ yⁱ = 0` by the largest power of
`x₁ − 1` dividing all `Pᵢ` leaves one in which some `Pᵢ(1) ≠ 0`. (Stanley, EC2, Proposition
6.1.12, there for `K` algebraically closed of characteristic `0`; the proof uses neither.)

*Source:* EC2 Proposition 6.1.12; Axiom `EnumerativeCombinatorics/AlgebraicSeries/EvalOne.lean`.

*Needs:* Mathlib `HahnSeries.SummableFamily`, `HahnSeries.SummableFamily.hsum`,
`RatFunc.coeToLaurentSeries`, `RatFunc.liftAlgebra`, `MvPowerSeries`, `IsAlgebraic`.

**Checks.**

- `y = ∑ x₁ⁿ tⁿ = (1 − t x₁)⁻¹`: `y(1) = (1 − t)⁻¹`.
- `y = (1 − x₁)⁻¹` is algebraic, but its coefficients are all `1` in `K((t))` and are not
  summable: `y(1)` is not defined, and the hypothesis is not automatic.
- `y = ∑ C(2n, n) x₁ⁿ x₂ⁿ t²ⁿ`, a root of `(1 − 4 x₁ x₂ t²) Y² − 1`, specializes to
  `(1 − 4t²)^(−1/2)`, a root of `(1 − 4t²) Y² − 1` (characteristic `0`).

### 5.2 Laurent specialization

Let `A` be a type and `K` a field. For `S ∈ WordSeries (A ⊕ A) K(t)` and `u ∈ FreeGroup A`, the
coefficient `[u] S(X, X⁻¹)` is defined and equal to `z` (`HasLaurentCoeff S u z`) when the
coefficients `⟨S, w⟩` of the words `w` reducing to `u`, read in `K((t))`, form a summable family
with sum `z`. Prove: `toFreeGroup A` is surjective; `z` is unique when it exists; polynomials have
every Laurent coefficient (`exists_hasLaurentCoeff_ofFreeAlgebra`); and multiplying `S` on the left
by a word `v` turns the coefficient at `u` into the coefficient at `toFreeGroup A v * u`.

*Source:* EC2 §6.7, p. 209; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/Diagonal.lean`.

*Needs:* §§3.2, 4.3; Mathlib `FreeGroup`, `HahnSeries.SummableFamily`.

**Checks.**

- One generator, `S = (1 − t (x + y))⁻¹`: the words reducing to `1` have `n` letters `x` and `n`
  letters `y`, coefficient `t²ⁿ`, and `[1] S(X, X⁻¹) = ∑ C(2n, n) t²ⁿ`.
- One generator, `S = (1 − x y)⁻¹` with coefficients in `K ⊆ K(t)`: the words `(xy)ⁿ` reduce to
  `1` and all have coefficient `1`, not summable; `[1] S(X, X⁻¹)` is not defined.

### 5.3 Noncommutative diagonals

Let `A` be finite. Prove (`isAlgebraic_of_hasLaurentCoeff`): if `S ∈ WordSeries (A ⊕ A) K(t)` is
rational and `[u] S(X, X⁻¹)` is defined, then it is algebraic over `K(t)`. Only the given `u`
needs summability; Stanley assumes it for every `u`. Route: by §5.2, reduce to `u = 1` by
multiplying by a word reducing to `u⁻¹`, which keeps `S` rational; `[1] S(X, X⁻¹)` is the sum of
all coefficients of `S ⊙ ofLanguage Δ_A`, which is algebraic (§§4.3, 4.6); the abelianization of
that series is algebraic over `MvPolynomial (A ⊕ A) K(t)` (§4.5) and has the same summable sum of
coefficients; §5.1 concludes. (Stanley, EC2, Theorem 6.7.1.)

*Source:* EC2 Theorem 6.7.1; Axiom `EnumerativeCombinatorics/NoncommutativeSeries/Diagonal.lean`.

*Needs:* §§3.4, 4.3, 4.5, 4.6, 5.1, 5.2.

**Checks.**

- For `S = (1 − t (x + y))⁻¹` (one generator), `[1] S(X, X⁻¹) = ∑ C(2n, n) t²ⁿ` is a root of
  `(1 − 4t²) Y² − 1` in characteristic `0`.

### 5.4 Constant terms of powers and commutative diagonals

Let `A` be finite and `K` a field.

- Prove (`isAlgebraic_mk_pow_apply`): for a Laurent polynomial in noncommuting variables
  `P ∈ MonoidAlgebra K (FreeGroup A)` and `u ∈ FreeGroup A`, the series `∑ₙ [u](Pⁿ) tⁿ` is
  algebraic over `K[t]`. Route: lift `P` to a noncommutative polynomial `P̃` in the letters
  `x_a, y_a`; `(1 − t P̃)⁻¹` is rational over `K(t)`, its Laurent coefficient at `u` exists and
  equals `∑ₙ [u](Pⁿ) tⁿ`; apply §5.3, then `IsFractionRing.isAlgebraic_iff` and
  `isAlgebraic_algHom_iff` for the injective `K[t]`-algebra map `K⟦t⟧ → K((t))`. (Stanley, EC2,
  Corollary 6.7.2.)
- Diagonals as noncommutative diagonals (`hasLaurentCoeff_one_diagonal`): let `F ∈ K⟦s, t⟧` with
  `Q F = P` for polynomials with `Q(0, 0) ≠ 0`, let `P̃`, `Q̃` be noncommutative polynomials in two
  letters `s̃, t̃` over `K` whose abelianizations are `P` and `Q`, and let `ψ` send `s̃` to the letter
  `x` and `t̃` to `X · y`, with `X` the variable of `K(X)`, as series over `K(X)` with
  `A = Unit`. Then `F̃ = ψ(P̃) ψ(Q̃)⁻¹` is rational and `[1] F̃(x, x⁻¹)` is defined and equals the
  diagonal `MvPowerSeries.diagonal F` of HadamardProductsAndDFiniteSeries §1.2. With §5.3 and the
  normal form of HadamardProductsAndDFiniteSeries §2.3 this reproves the algebraicity of the
  diagonal of a bivariate rational series, HadamardProductsAndDFiniteSeries §4.2; that consequence
  is stated in prose and is not a target. (Stanley, EC2, §6.7, second proof of Theorem 6.3.3.)

*Source:* EC2 Corollary 6.7.2 and p. 211; Axiom
`EnumerativeCombinatorics/NoncommutativeSeries/LaurentPolynomialPowers.lean`,
`NoncommutativeSeries/DiagonalSpecialization.lean`.

*Needs:* §§3.3, 5.3; HadamardProductsAndDFiniteSeries §§1.2, 2.3; Mathlib `MonoidAlgebra`,
`FreeGroup`, `IsFractionRing.isAlgebraic_iff`, `isAlgebraic_algHom_iff`.

**Checks.**

- `A = Unit`, `P = x + x⁻¹`, `u = 1`: `∑ C(2m, m) t²ᵐ = (1 − 4t²)^(−1/2)` in characteristic `0`.
- `A = Fin 2`, `P = x₁ + x₁⁻¹ + x₂ + x₂⁻¹`, `u = 1`: the coefficients `1, 0, 4, 0, 28, 0, 232, 0,
  2092` (§4.3, Checks).
- `F = (1 − s − t)⁻¹` with `Q̃ = 1 − s̃ − t̃`: `F̃ = (1 − x − X y)⁻¹`, and the words with as many
  `x` as `y` contribute `∑ C(2n, n) Xⁿ`, the diagonal of HadamardProductsAndDFiniteSeries §1.2's
  Check.

## Scope and ownership

**Owned here.** Plane `S`-trees with their Łukasiewicz words, step sequences, paths below the
diagonal, bracketings, bivariate generating function and polygon dissections for
`S ⊆ {2, 3, …}` (Layer 1); walk generating functions for an arbitrary set of steps (Layer 2);
units and the geometric series of word series, the embedding of noncommutative polynomials,
supports, characteristic series and the Hadamard product of word series, the abelianization,
rational series, linear representations, recognizable series with the Hankel criterion,
Schützenberger's theorem and Stanley's rational languages (Layer 3); proper algebraic systems,
algebraic series and Stanley's algebraic languages, the free-group identity language, the Jacobian
criterion, the algebraicity of abelianizations and of rational ⊙ algebraic products (Layer 4);
specialization at `1`, Laurent specialization, Theorem 6.7.1, Corollary 6.7.2 and the
representation of diagonals as noncommutative diagonals (Layer 5).

**Owned elsewhere and consumed.**

- FreeProbability §5.4 specifies the carrier `TauCeti.WordSeries`: the series, the unit,
  associativity, the degree filtration, coefficient extensionality, substitution for a finite
  alphabet and the comparison with `PowerSeries`, which the pinned Tau Ceti provides. This
  roadmap owns everything else about word series that it states (units and inverses,
  polynomials, supports, Hadamard products, abelianization, rational, recognizable and algebraic
  series), and FreeProbability states none of it.
- HadamardProductsAndDFiniteSeries owns the commutative theory of EC2 §§6.1, 6.3 and 6.4:
  algebraic series in one variable with their closure properties, degree and derivatives,
  rational ⊙ algebraic in one variable, diagonals and the diagonal theorem, rational series in
  several variables with their normal form `Q(0) ≠ 0`, D-finite series and P-recursive sequences.
- FormalLaurentPuiseux owns the Puiseux field and the Newton–Puiseux theorem (EC2 Proposition
  6.1.4, Theorem 6.1.5), the conjugates of a Puiseux root (Proposition 6.1.6, Corollary 6.1.7)
  and the counts of power-series roots (Propositions 6.1.8, 6.1.9).
- Mathlib owns Catalan numbers, Dyck words and binary trees with their counts; Mathlib's
  `Language.IsRegular`, DFAs and context-free grammars are used, not developed.
- SymbolicMethodAndCombinatorialClasses §6.1 owns diagonals, crossings and triangulations of a
  polygon with their count; FormalLagrangeInversion §7.1 and BienaymeGaltonWatsonTrees §2.6 own
  the counts of `k`-ary trees and of plane trees and forests; BienaymeGaltonWatsonTrees §§1.1 and
  2.1 own plane trees and their Łukasiewicz coding; FormalLagrangeInversion owns Lagrange inversion
  and the tree expansion.
- The roadmap TransferMatrixMethod owns the rational generating functions of walks in finite
  graphs counted by transfer matrices; Layer 2 counts walks in `ℕ^σ` with a set of steps and does
  not use them.

**Outside this roadmap.** Rational series over semirings with a star operation and Kleene's
theorem; weighted automata beyond the linear representations of §3.5; the identification of
Stanley's rational and algebraic languages with regular and context-free languages, which is
false over fields (§3.6, Checks); the exercises of EC2 Chapter 6.

Boundary in one sentence: a statement about plane `S`-trees and their encodings, walks with a set
of steps, or series in noncommuting variables and their commutative images and specializations is
here; a statement about commutative series in one variable, or about Puiseux expansions, is in
HadamardProductsAndDFiniteSeries or FormalLaurentPuiseux.

## Exact supplier contracts

### From Mathlib

- Free structures: `FreeMonoid`, `FreeMonoid.lift`, `FreeMonoid.toList`, `FreeMonoid.ofList`,
  `FreeAlgebra`, `FreeAlgebra.lift`, `FreeAlgebra.basisFreeMonoid`, `FreeGroup`, `FreeGroup.of`,
  `MonoidAlgebra`. Used in Layers 3–5.
- Languages: `Language`, `Language.IsRegular`, `DFA`, `Language.IsContextFree`. Used in
  §§3.2, 3.5, 3.6.
- Linear algebra: `Matrix`, `Matrix.fromBlocks`, `Matrix.kroneckerMap`, `Matrix.det`,
  `Submodule.span`, `FiniteDimensional`. Used in §§3.5, 3.6, 4.4, 4.6.
- Series: `PowerSeries`, `PowerSeries.subst`, `MvPowerSeries`, `MvPolynomial`, `LaurentSeries`,
  `RatFunc`, `RatFunc.coeToLaurentSeries`, `RatFunc.liftAlgebra`, `HahnSeries.SummableFamily`,
  `HahnSeries.SummableFamily.hsum`. Used in Layers 1, 2, 5.
- Field theory and smooth algebras: `IsAlgebraic`, `IsSeparable`, `IsFractionRing.isAlgebraic_iff`,
  `FractionRing`, `isAlgebraic_algHom_iff`, `MvPolynomial.pderiv`,
  `Algebra.PreSubmersivePresentation.naive`, `Algebra.PreSubmersivePresentation.jacobiMatrix_naive`,
  `Algebra.PreSubmersivePresentation.localizationAway`, `Algebra.PreSubmersivePresentation.comp`,
  `Algebra.PreSubmersivePresentation.comp_jacobian_eq_jacobian_smul_jacobian`,
  `Algebra.SubmersivePresentation.isStandardSmoothOfRelativeDimension`, `Algebra.Etale`,
  `Algebra.Etale.iff_exists_algEquiv_prod`. Used in §§4.4, 4.5, Layer 5.
- Counting: `catalan`, `DyckWord`, `DyckWord.card_dyckWord_semilength_eq_catalan`,
  `Nat.smallSchroder`, `Nat.largeSchroder`, `Nat.largeSchroder_succ`,
  `Nat.two_mul_smallSchroder_succ`, `Nat.card`, `Ring.inverse`. Used in Layer 1 and
  §3.1.

### From Tau Ceti

- `TauCeti.WordSeries ι R` (`TauCeti/RingTheory/WordSeries/Basic.lean`): `coeff`, `mk`,
  `monomial`, `X`, `C`, `constantCoeff`, `coeff_mul`, the semiring, ring and algebra structures;
  `TauCeti.WordSeries.filtration` and `TauCeti.WordSeries.coeff_pow_eq_zero_of_length_lt`
  (`WordSeries/Filtration.lean`); `TauCeti.WordSeries.powerSeriesEquiv`
  (`WordSeries/PowerSeries.lean`). Used in Layers 3–5.
- `TauCeti.PlaneTree α` (`TauCeti/Combinatorics/Tree/Plane/Basic.lean`) with `size`, and
  `TauCeti.PlaneTree.vertices`, `TauCeti.PlaneTree.degreeAt`,
  `TauCeti.PlaneTree.sum_map_degreeAt_vertices_add_one` (`Tree/Plane/Address.lean`). Used in
  Layer 1.

### From [FreeProbability](../FreeProbability/README.md)

- §5.4 specifies the word series of the Tau Ceti carrier above; this roadmap consumes the carrier
  from Tau Ceti and needs none of FreeProbability's statements about free cumulants.

### From [HadamardProductsAndDFiniteSeries](../HadamardProductsAndDFiniteSeries/README.md)

- §1.1: the Hadamard product of power series (a Check of §3.2). §1.2: `MvPowerSeries.diagonal`
  (§5.4). §2.3: `MvPowerSeries.IsRational` with its closure properties and the normal form
  `Q(0) ≠ 0` in finitely many variables (§§2.1, 3.4, 5.4). §4.2: the diagonal theorem, reproved
  in prose by §5.4.

### From [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md)

- §2.26: `Sequences.IsRational` for one-variable series over a field, with its subring closed under
  inverses (§3.4).

### From [BienaymeGaltonWatsonTrees](../BienaymeGaltonWatsonTrees/README.md)

- §1.1: finite plane trees with addresses, numbers of children and sizes, realised by Tau Ceti's
  `TauCeti.PlaneTree`; §1.2: the equivalence with `TauCeti.PlaneTree Unit`; §2.1:
  `PlaneTree.degrees`, `lukasiewiczPath`, `IsForestCode` and the coding theorem with its decoder;
  §2.6: the counts of plane trees and the count by type (Checks of §§1.1, 1.3). Used in Layer 1.

### From [FormalLagrangeInversion](../FormalLagrangeInversion/README.md)

- §4.1: `lagrangeSolution` with existence and uniqueness; §5.2: the tree expansion of its
  coefficients; §7.1: `fussCatalan` and the count of `k`-ary trees (Checks). Used in §1.3.

### From [SymbolicMethodAndCombinatorialClasses](../SymbolicMethodAndCombinatorialClasses/README.md)

- §6.1: `Polygon.IsDiagonal`, `Polygon.Crosses`, `Polygon.IsTriangulation` and
  `card_triangulations`, with vertices `0, …, N − 1`. Used in §1.4.

## Provenance

The Axiom formalization proves Stanley's statements of EC2 §§6.2, 6.3 and 6.5–6.7 over its own
carriers. The table is a reading aid for implementers; Axiom's definitions are not prescriptive,
and several differ from this roadmap's conventions (Axiom has its own plane trees and
noncommutative series type, states recognizability with `Fin n` states and nonempty words, uses
vertices `0, …, m` for an `(m + 1)`-gon and allows two-sided regions, and works over a field).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `Tree/PlaneSTree.lean`, `Tree/StepSequence.lean` |
| 1.2 | `Tree/SBracketing.lean` |
| 1.3 | `Tree/PlaneSTreeGF.lean` |
| 1.4 | `Tree/Dissection/Basic.lean`, `Tree/Dissection/Bijection.lean` |
| 2.1 | `LatticePath/StepSetPath.lean` |
| 3.1 | `NoncommutativeSeries/Inverse.lean` |
| 3.2 | `NoncommutativeSeries/Basic.lean`, `NoncommutativeSeries/Hadamard.lean` |
| 3.3 | `NoncommutativeSeries/Abelianization.lean` |
| 3.4 | `NoncommutativeSeries/Inverse.lean`, `NoncommutativeSeries/InfiniteAlphabet.lean` |
| 3.5, 3.6 | `NoncommutativeSeries/Recognizable.lean`, `NoncommutativeSeries/Schutzenberger.lean` |
| 4.1, 4.2 | `NoncommutativeSeries/ProperSystem.lean` |
| 4.3 | `NoncommutativeSeries/FreeGroupIdentityLanguage.lean`, `NoncommutativeSeries/FreeGroupIdentitySeries.lean` |
| 4.4, 4.5 | `NoncommutativeSeries/Jacobian.lean` |
| 4.6 | `NoncommutativeSeries/Hadamard.lean` |
| 5.1 | `AlgebraicSeries/EvalOne.lean` |
| 5.2, 5.3 | `NoncommutativeSeries/Diagonal.lean` |
| 5.4 | `NoncommutativeSeries/LaurentPolynomialPowers.lean`, `NoncommutativeSeries/DiagonalSpecialization.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge University Press, 1999.
  Chapter 6: Propositions 6.1.12, 6.2.1, 6.2.2, 6.2.4, 6.3.7, Lemma 6.5.6, Theorem 6.5.7,
  Definitions 6.5.1–6.5.3, 6.6.1, 6.6.4, Proposition 6.6.3, Example 6.6.8, Lemma 6.6.9,
  Theorem 6.6.10, Proposition 6.6.12, Theorem 6.7.1, Corollary 6.7.2. Page numbers in this README
  are those of this edition. The theorem numbers are the same in the second edition (2024), whose
  page numbers HadamardProductsAndDFiniteSeries cites.
- Axiom Math, R. Stanley's *Enumerative Combinatorics* formalized in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
- M.-P. Schützenberger, *On the definition of a family of automata*, Information and Control 4
  (1961), 245–270.
- M. Fliess, *Matrices de Hankel*, J. Math. Pures Appl. 53 (1974), 197–222.
- J. Berstel and C. Reutenauer, *Noncommutative Rational Series with Applications*, Encyclopedia
  of Mathematics and its Applications 137, Cambridge University Press, 2011, Chapters 1–2
  <!-- UNVERIFIED: chapter numbers for Schützenberger's theorem and the Hankel criterion -->.
