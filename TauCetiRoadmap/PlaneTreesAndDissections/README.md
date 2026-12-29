# Roadmap: Plane trees and dissections

**Summary.** This roadmap treats plane trees through the words, bracketings and polygon
dissections that encode them. A plane tree is a rooted tree whose children are ordered; its word of
outdegrees lists the numbers of children of its vertices in depth-first order. For a set `S` of
natural numbers, a plane `S`-tree is a plane tree in which every vertex that is not a leaf has its
number of children in `S`.

The headline theorems are these.

- **Circular decoding.** Give a word `w` of natural numbers the height `h(w) = ∑ (a − 1)`, summed
  over its letters. Concatenations of words of plane trees decode uniquely, by cutting at the first
  visits of the prefix heights to `−1, −2, …`. If `uv` and `vu` are both such concatenations, so are
  `u` and `v`: a cyclic cut that produces another forest word falls between two trees. A nonempty
  word has a rotation that is the word of a plane forest exactly when its height is negative.
- **Encodings of plane `S`-trees.** For every `S`, the plane `S`-trees with `n` vertices and `m`
  leaves correspond bijectively to their words, to lattice paths from `(0, 0)` to `(m − 1, m − 1)`
  with `n − 1` steps `(0, 1)` or `(k − 1, 0)`, `k ∈ S`, never above the diagonal, and to the
  bracketings of `m` letters by `n − m` pairs of parentheses, each enclosing `k ∈ S` factors.
- **Counting.** For a set `D` of allowed outdegrees (with `0 ∈ D` if there are to be any trees),
  the series `T = ∑ₙ tₙ xⁿ` counting trees by vertices is the only series without constant term with
  `T = x ∑_{j ∈ D} Tʲ`, and `n tₙ` is the number of words of length `n` with letters in `D` and
  sum `n − 1`. Counting leaves as well gives the series `u` with `u = t x + x ∑_{k ∈ S, k ≥ 1} uᵏ`.
- **Polygons.** For `m ≥ 2`, the plane `S`-trees with `m` leaves and `r` other vertices correspond
  to the dissections of a convex `(m + 1)`-gon into `r` regions with `k + 1` sides each, `k ∈ S`,
  where two-sided regions occur when `1 ∈ S`. Binary trees with `n` internal nodes, hence `n + 1`
  leaves, correspond to the triangulations of a convex `(n + 2)`-gon. The number of all dissections
  of a convex `N`-gon by noncrossing diagonals, `N ≥ 3`, is the small Schröder number
  `s_(N−1) = 1, 3, 11, 45, 197, …`.

Plane trees, their depth-first words and the cycle lemma come from BienaymeGaltonWatsonTrees. The
solution of `f = x φ(f)`, its expansion over plane trees and Lagrange inversion come from
FormalLagrangeInversion. Unique circular factorization of forest words is the hypothesis under which
TransferMatrixMethod counts the rotations of a free submonoid of words.
Diagonals, crossings and triangulations of a polygon come from
SymbolicMethodAndCombinatorialClasses.

Layer 1 treats words of outdegrees: unique decoding, cyclic cuts and rotations. Layer 2 treats plane
`S`-trees and their encodings by words, paths and bracketings. Layer 3 counts trees by generating
functions and Lagrange inversion. Layer 4 carries binary trees to triangulations and general plane
trees to dissections.

## Conventions

- **Plane trees.** A plane tree is Tau Ceti's `TauCeti.PlaneTree Unit`, the form in which the
  library has the finite plane trees of BienaymeGaltonWatsonTrees §1.1 (its §1.2 is the
  equivalence), and a plane forest is a list of plane trees. Sizes count vertices:
  `TauCeti.PlaneTree.size`. A leaf is a vertex with no children; the other vertices are *internal*.
  The number of children of a vertex is its *outdegree*.
- **Words.** A word of outdegrees is a `List ℕ`. The depth-first word of a tree or forest
  (`PlaneTree.degrees`, `PlaneForest.degrees`), the path `lukasiewiczPath w j`, which is the height
  of the prefix of length `j`, and the predicate `IsForestCode` are those of
  BienaymeGaltonWatsonTrees §2.1. Here `IsForestCode w r` takes the word first, the argument
  order of Tau Ceti's `List.IsForestCode` (`TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.lean`).
- **The alphabet.** The letters are all natural numbers, an infinite alphabet. Definitions and
  statements about single words hold over it. A finite alphabet is assumed only where words of a
  given length are summed or counted without any other condition.
- **Products of words.** `B*` is the set of concatenations of finite lists of words of `B`, the
  empty word included (`freeHull B`). `B` freely generates `B*` when it
  is uniquely decodable, Mathlib's `InformationTheory.IsUniquelyDecodable`. Rotations are Mathlib's
  `List.rotate`: for `|u| = i`, the rotation of `uv` by `i` is `vu`.
- **Two roles of the degree set.** In a plane `S`-tree the leaves are always allowed, so `S` and
  `S ∪ {0}` define the same trees. In §3.1, `D` is the set of *all* allowed outdegrees, leaves
  included; the plane `S`-trees are the trees with outdegrees in `D = S ∪ {0}`.
- **Order of the arguments.** `sTrees S n m` is the set of plane `S`-trees with `n` vertices and `m`
  leaves. Stanley's `T_S(m, n)` is its cardinality, with the arguments in the other order.
- **Which vertices carry the size.** For binary trees, the size `n` of Mathlib's
  `BinaryTree.numNodes` counts internal nodes; there are `n + 1` leaves and `2n + 1` vertices. For
  polygons, *leaves* carry the size: a tree with `m` leaves belongs to the `(m + 1)`-gon, and
  internal vertices count regions. The series of §3.1 counts all vertices.
- **Polygons.** The convex `N`-gon has vertices `0, …, N − 1` in cyclic order, represented by
  `Fin N`. Diagonals, crossings and triangulations are those of
  SymbolicMethodAndCombinatorialClasses §6.1. A *side* is a pair `(i, i + 1)`; the *root side* is
  `(0, N − 1)`. A *chord* is a diagonal, a side or the root side.
- **No truncated subtraction.** Counts such as `n − m` are read as integers. In Lean a
  condition "`c = n − m`" is written `c + m = n`; the truncated form admits `c = 0` when `n < m`.
- **Series.** `R` is a commutative ring. `R⟦x⟧` is Mathlib's `PowerSeries R` and `f(g)` is
  `PowerSeries.subst g f`, used for `g` without constant term. Counts are natural numbers; they
  enter series through the cast to `R`.
- **Namespace.** Implementations live in the `TauCeti` namespace. `Suggested.lean` uses
  `TauCetiRoadmap.PlaneTreesAndDissections`.

## Layer 1: forest words and circular decoding

### 1.1 Heights, tree words and unique decoding

Define the height `h(w) = ∑_{a ∈ w} (a − 1) ∈ ℤ` of a word (`wordHeight`). A *tree word* is a word of
height `−1` all of whose proper prefixes have height `≥ 0`; `B` is the set of tree words
(`treeWords`). Prove:

- basic rules: `h(uv) = h(u) + h(v)`, `h([]) = 0`, `h(w) = ∑ w − |w|`, rotations preserve `h`, and
  `lukasiewiczPath w j` is the height of the prefix of length `j`;
- tree words are codes of trees (`treeWords_eq`): `w ∈ B` exactly when `IsForestCode w 1`, so by
  BienaymeGaltonWatsonTrees §2.1 the tree words are the depth-first words of plane trees;
- products are forest words (`mem_freeHull_treeWords_iff`, `isForestCode_iff`): `w` is the word of a
  forest of `k` trees exactly when `w ∈ B*` and `h(w) = −k`. So `B*` is the set of words of plane
  forests, the empty forest included;
- the prefix criterion (`mem_freeHull_treeWords_iff_lt`): `w ∈ B*` exactly when every proper prefix
  of `w` has height greater than `h(w)`;
- unique decoding (`isUniquelyDecodable_treeWords`, `firstVisit_flatten_take`): `B` freely generates
  `B*`; in `w = b₁ ⋯ b_k` with `b_i ∈ B`, the end of `b_i` is the first time the prefix heights
  reach `−i`;
- the first letter (`cons_mem_treeWords_iff`): the word `j` followed by `v` is a tree word exactly
  when `v` is the word of a forest of `j` trees.

Route. The prefix criterion says that the path first reaches its final value at the end, which is
the definition of `IsForestCode` for `k = −h(w)`; a path with steps `≥ −1` that ends at `−k` visits
`−1, …, −k` in this order, and cutting at the first visits gives `k` tree words. No hypothesis on the
alphabet occurs.

*Source:* EC2 §5.3, (5.50), Lemma 5.3.9 (1st ed. pp. 31–34); Flajolet–Sedgewick, §I.5.3, pp. 74–76;
Gessel, §4.5, Lemma 4.5.1 (in the reversed, children-first convention); Axiom
`Tree/PlaneForestWord.lean`.

*Needs:* BienaymeGaltonWatsonTrees §§1.1, 1.2, 2.1; Mathlib
`InformationTheory.IsUniquelyDecodable`, `List.rotate`, `List.take`, `List.flatten`.

**Checks.**

- `[2, 0, 0]` has prefix heights `0, 1, 0, −1` and is a tree word. `[0, 2, 0]` has height `−1` too,
  but its prefix `[0]` has height `−1`, and it is not in `B*`.
- `[1, 0, 2, 0, 0, 0]` has height `−3` and prefix heights `0, 0, −1, 0, −1, −2, −3`: the first visits
  to `−1, −2, −3` are at times `2, 5, 6`, and the factors are `[1, 0]`, `[2, 0, 0]`, `[0]`. Cutting
  at the *last* visits, `4, 5, 6`, would give `[1, 0, 2, 0]`, of height `−1` but not a tree word.
- The empty word is in `B*`, with height `0` and no factors, and is not a tree word.
- `[2, 0]` has height `0` and is not in `B*`: its prefix `[]` has height `0`, not greater.

### 1.2 Cyclic cuts

Prove:

- cyclic cuts are tree boundaries (`mem_freeHull_of_append_mem`): if `uv ∈ B*` and `vu ∈ B*`, then
  `u ∈ B*` and `v ∈ B*`;
- unique circular factorization (`isVeryPure_treeWords`): if `w = b₁ ⋯ b_k` with `b_i ∈ B` and the
  rotation of `w` by `i < |w|` is in `B*`, then `i` is one of the lengths `|b₁ ⋯ b_j|`, `0 ≤ j ≤ k`;
  together with unique decoding (§1.1) this says that `B` is *very pure* (`IsVeryPure B`);
- finite alphabets (`isVeryPure_finTreeWords`): for every `M`, the tree words with all letters `< M`,
  read as words over `Fin M` (`finTreeWords M`), are very pure. This is the form needed for sums over
  all words of a given length.

Route. First statement: let `p` be a proper prefix of `u`. Then `vp` is a proper prefix of `vu`, so
`h(v) + h(p) > h(v) + h(u)` by §1.1, hence `h(p) > h(u)`, and `u ∈ B*` by the prefix criterion;
exchange `u` and `v`. Second statement: write `w = xy` with `|x| = i`. Then `xy` and `yx` are in
`B*`, so `x` and `y` are, and by unique decoding their factors, put together, are `b₁, …, b_k`; so
`i = |b₁ ⋯ b_r|` for the number `r` of factors of `x`. Third statement: the same argument over
`Fin M`, the factors of a word with letters `< M` having letters `< M`.

*Source:* EC2 Lemma 5.3.6 (2nd ed. p. 32); EC1 Proposition 4.7.12, pp. 582–583, for the criterion;
Axiom `Tree/PlaneForestWord.lean`.

*Needs:* §1.1; Mathlib `List.rotate_append_length_eq`, `InformationTheory.IsUniquelyDecodable`.

**Checks.**

- `w = [1, 0, 0]`, with factors `[1, 0]`, `[0]`: the rotation by `2`, `[0, 1, 0]`, is in `B*`, and
  `2` is a boundary; the rotation by `1`, `[0, 0, 1]`, ends with a letter `1` and is not in `B*`.
- Both hypotheses are needed: `u = [1]`, `v = [0]` have `uv = [1, 0] ∈ B*`, and neither
  `vu = [0, 1]` nor `u` is in `B*`.
- Unique decoding alone does not suffice: over one letter `a`, `{aa}` is uniquely decodable, while
  `u = v = a` violate the first statement.

### 1.3 Rotations

Prove:

- rotations and height (`exists_rotate_mem_freeHull_iff`): a *nonempty* word `w` has a rotation in
  `B*` exactly when `h(w) < 0`;
- conjugates of forest words (`setOf_rotate_isForestCode`): for `k ≥ 1`, the rotations of the words
  of forests of `k` trees are exactly the words of height `−k`.

Route. A rotation has the same height, and a nonempty word of `B*` is a product of `k ≥ 1` tree
words, so has height `−k < 0`. Conversely, if `h(w) = −k` with `k ≥ 1`, then
`(∑ w) + k = |w|`, and the cycle lemma of BienaymeGaltonWatsonTrees §2.4 gives `k` indices
`i < |w|` for which the rotation by `i` is the word of a forest of `k` trees.

The cycle lemma counts *indices*, not distinct rotated words, and the two statements here assert
only existence; the two counts differ when `w` is a proper power.

Combining the second statement with TransferMatrixMethod §4.3 for `finTreeWords M`, with one
indeterminate weight per letter, gives `n f = k g`, where `g = n!/∏ r_i!` is the number of words
with `r_i` letters `i` and `f` the number of forests of `k` trees with `r_i` vertices of outdegree
`i`, for `∑ r_i = n` and `∑ (1 − i) r_i = k`. This is Stanley's proof of the count by type, EC2
Theorem 5.3.10 (2nd ed. p. 36). The count is the one of BienaymeGaltonWatsonTrees §2.6 and is not a
target here.

*Source:* EC2 Lemma 5.3.7, with Example 5.3.8 (2nd ed. p. 33); Graham–Knuth–Patashnik, §7.5, pp.
360–363; Gessel, §4.5, Lemma 4.5.2 (in the reversed, children-first convention); Flajolet–Sedgewick,
Note I.47, pp. 75–76; Axiom `Tree/CycleLemma.lean`.

*Needs:* §1.1; BienaymeGaltonWatsonTrees §2.4; Mathlib `List.rotate`.

**Checks.**

- The empty word is in `B*` and has height `0`: without "nonempty" the first statement is false.
- `[1, 0, 1, 0]` has height `−2`. The rotations by `0` and `2` are in `B*`, two indices, and both are
  the word `[1, 0, 1, 0]`, one word.
- `[2, 0]` has height `0`, and neither it nor `[0, 2]` is in `B*`.
- By type: one vertex with two children and two leaves, `n = 3`, `k = 1`: `g = 3` words `[2, 0, 0]`,
  `[0, 2, 0]`, `[0, 0, 2]`, and `3 f = g` gives the one tree word `[2, 0, 0]`.

### Dependencies

§1.1 uses BienaymeGaltonWatsonTrees §§1.1, 1.2, 2.1; §1.2 uses §1.1; §1.3 uses §1.1 and BienaymeGaltonWatsonTrees §2.4.

## Layer 2: plane S-trees and their encodings

### 2.1 Plane S-trees and their words

Define the number of leaves (`leafCount`), the predicate `IsSTree S` and the sets `sTrees S n m`
(Conventions). Prove:

- finiteness (`finite_setOf_size_eq`): for every `n` there are finitely many plane trees with `n`
  vertices; hence every `sTrees S n m` is finite;
- the words of `S`-trees (`bijOn_degrees_sTrees`): the depth-first word is a bijection from
  `sTrees S n m` onto the set `sCodes S n m` of tree words of length `n` with exactly `m` letters
  `0` and every other letter in `S`; its inverse is the decoder of BienaymeGaltonWatsonTrees §2.1;
- a tree with `n` vertices and `m` leaves has `n − m` internal vertices, and `1 ≤ m ≤ n`.

Route. A tree word of length `n` has sum `n − 1`, so all its letters are `< n`, and there are
finitely many words of length `n` over a finite alphabet. The second statement restricts the coding
theorem of BienaymeGaltonWatsonTrees §2.1.

*Source:* EC2 Proposition 6.2.1 (i) (2nd ed. p. 184); Flajolet–Sedgewick, §I.5.1, pp. 65–66, for
trees with restricted outdegrees; Axiom `Tree/PlaneSTree.lean`.

*Needs:* §1.1; BienaymeGaltonWatsonTrees §§1.1, 2.1; Tau Ceti `TauCeti.PlaneTree`,
`TauCeti.PlaneTree.size`.

**Checks.**

- `S = {2}`, `n = 5`: two trees, with words `[2, 2, 0, 0, 0]` and `[2, 0, 2, 0, 0]`, each with three
  leaves.
- Requiring the outdegree `0` of a leaf to lie in `S` would leave no trees at all for `S = {2}`.
- `S = {1, 2}`: the numbers of `S`-trees with `1, …, 7` vertices are the Motzkin numbers
  `1, 1, 2, 4, 9, 21, 51`.
- `S = {1}`: the trees are the paths, and `sTrees {1} n 1` has one element for every `n ≥ 1`. So a
  bound on the number of leaves does not bound the number of vertices when `1 ∈ S`.

### 2.2 Step sequences and paths below the diagonal

Prove, for every `S`, `n` and `m`:

- step sequences (`bijOn_codeToSteps`): deleting the last letter of a word and subtracting `1` from
  every other letter is a bijection from `sCodes S n m` onto the sequences of `n − 1` integers, each
  equal to `−1` or to `k − 1` with `k ∈ S`, with exactly `m − 1` entries `−1`, all partial sums
  `≥ 0` and total sum `0` (`stepSeqs S n m`). Read as steps `(1, i_j)`, these are the Łukasiewicz
  paths from `(0, 0)` to `(n − 1, 0)` that never go below the horizontal axis;
- paths below the diagonal (`bijOn_codeToDiagPath`): deleting the last letter and replacing a letter
  `0` by the step `(0, 1)` and a letter `k ≥ 1` by the step `(k − 1, 0)` is a bijection from
  `sCodes S n m` onto the sequences of `n − 1` steps, each `(0, 1)` or `(k − 1, 0)` with `k ∈ S`,
  `k ≥ 1`, that lead from `(0, 0)` to `(m − 1, m − 1)` through points `(a, b)` with `b ≤ a`
  (`diagPaths S n m`).

The inverse maps, which append the letter `0`, are part of the targets. Route: the last letter of a
tree word is `0`, since the last step of its path goes from `0` to `−1`; after `j` steps the
difference of the coordinates of the path below the diagonal is the height of the prefix of length
`j`. For `n = 0` or `m = 0` both sides of each bijection are empty.

*Source:* EC2 Proposition 6.2.1 (ii), (iv), (v) (2nd ed. p. 184); Flajolet–Sedgewick, §I.5.3,
pp. 74–76, for Łukasiewicz paths; Axiom `Tree/PlaneSTree.lean`, `Tree/StepSequence.lean`.

*Needs:* §§1.1, 2.1; Mathlib `List.dropLast`, `List.map`.

**Checks.**

- `S = {2}`, `n = 5`, `m = 3`: the paths are `(1,0), (1,0), (0,1), (0,1)` and
  `(1,0), (0,1), (1,0), (0,1)`, ending at `(2, 2)`.
- If `1 ∈ S`, the step `(0, 0)` occurs. The word `[1, 0]` gives the sequence with the one step
  `(0, 0)`, the one-vertex tree the empty sequence; as sets of points the two paths are equal, so
  the bijection is with sequences of steps.
- `S = {2}`: the paths from `(0, 0)` to `(j, j)` number `1, 1, 2, 5, 14, 42` for `j = 0, …, 5`,
  Mathlib's `DyckWord.card_dyckWord_semilength_eq_catalan`.

### 2.3 Bracketings

The bracketing alphabet has three letters, `x`, `(` and `)`. The `S`-bracketings are the smallest
set of words that contains `x` and contains `( W₁ ⋯ W_k )` for every `k ∈ S` with `k ≥ 1` and all
`S`-bracketings `W₁, …, W_k` (`IsSBracketing S`). The bracketing of a plane tree
(`PlaneTree.bracketing`) is `x` for a leaf and `( W₁ ⋯ W_k )` for a root whose subtrees have the
bracketings `W₁, …, W_k`. Prove:

- unique readability (`eq_of_flatten_eq_of_isSBracketing`): two lists of `S`-bracketings with the
  same concatenation are equal;
- the bijection (`bijOn_bracketing_sTrees`): bracketing is a bijection from `sTrees S n m` onto the
  `S`-bracketings with exactly `m` letters `x` in which the number of letters `(`, plus `m`, is
  `n`. The letters `x` are the leaves and the pairs of parentheses the internal vertices.

Route. Give `(` the value `1`, `)` the value `−1` and `x` the value `0`. In a concatenation of
bracketings the first factor is `x` if the first letter is `x`; otherwise it ends where the sum of
the values first returns to `0`. Induct on the length.

*Source:* EC2 Proposition 6.2.1 (iii) (2nd ed. p. 184); Stanley, *Catalan Numbers*, Theorem 1.5.1
(v), p. 8, for `S = {2}`; Flajolet–Sedgewick, Example I.15, pp. 69–70, for `S = {2, 3, …}`; Axiom
`Tree/SBracketing.lean`.

*Needs:* §2.1; Mathlib `List.flatten`, `List.count`.

**Checks.**

- `n = 0`, `m = 1`: there is no tree with `0` vertices, and no word with one `x` has `−1`
  parentheses. With truncated subtraction, "`n − m = 0` letters `(`" would admit the word `x`, and
  the bijection would be false.
- `S = {2}`, three letters `x`: `((xx)x)` and `(x(xx))`; four letters: five bracketings.
- `(x)` is a `{1}`-bracketing and not a `{2}`-bracketing. `()` is never an `S`-bracketing, even for
  `0 ∈ S`: a leaf is written `x`.
- `S = {1, 2}`: the word `(xx)(x)` is no bracketing; its only factorization into bracketings is
  `(xx)`, `(x)`.

### Dependencies

Layer 1 (§1.1) and BienaymeGaltonWatsonTrees §§1.1, 2.1. Within the layer, §§2.2 and 2.3 use §2.1.

## Layer 3: generating functions and Lagrange inversion

### 3.1 Trees with prescribed outdegrees

Let `D ⊆ ℕ`. `degreeTrees D n` is the set of plane trees with `n` vertices, and `degreeForests D k n`
the set of plane forests of `k` trees with `n` vertices, all outdegrees, leaves included, lying in
`D`. Put `φ_D = ∑_{j ∈ D} xʲ` (`degreeSeries`) and `T_D = ∑ₙ |degreeTrees D n| xⁿ ∈ R⟦x⟧`
(`degreeTreeSeries`). Prove:

- the functional equation (`degreeTreeSeries_eq`, `eq_degreeTreeSeries`): `T_D` is the
  `lagrangeSolution φ_D` of FormalLagrangeInversion §4.1, the only series without constant term with

  `T_D = x ∑_{j ∈ D} T_Dʲ`;

- forests (`coeff_pow_degreeTreeSeries`): the coefficient of `xⁿ` in `T_Dᵏ` is the number of forests
  in `degreeForests D k n`, for all `k, n ≥ 0`;
- the Lagrange count (`mul_card_degreeForests`): for all `k, n ≥ 0`,

  `n · |degreeForests D k n| = k · #{w ∈ Dⁿ : w₁ + ⋯ + w_n + k = n}`,

  where for `k ≤ n` the last number is the coefficient of `x^(n−k)` in `φ_Dⁿ`.

Route. Take for the weights in FormalLagrangeInversion §5.2 the coefficients of `φ_D`: a tree or
forest has weight `1` if all its outdegrees are in `D` and `0` otherwise. The weighted cycle lemma
of FormalLagrangeInversion §5.3 with the same weights in `ℕ`, through the reindexing of forests by
their words (FormalLagrangeInversion §5.2), is the last statement. For `k ≤ n` it also follows from
FormalLagrangeInversion §4.3 with `H = xᵏ`. The count for one fixed type (so many vertices of each
outdegree) is BienaymeGaltonWatsonTrees §2.6; the statement here is its sum over the types
supported in `D`.

*Source:* Flajolet–Sedgewick, Proposition I.5, p. 66, and Note I.38, p. 68; Gessel, §4.4, (4.4.1);
EC2 §5.4, (5.58)–(5.62) (2nd ed. pp. 40–41); Drmota, §1.2.7, p. 9, for simply generated trees;
Axiom `Tree/PlaneSTreeGF.lean`.

*Needs:* §2.1 (finiteness); BienaymeGaltonWatsonTrees §2.1; FormalLagrangeInversion §§4.1, 4.3, 5.2,
5.3; Mathlib `PowerSeries.subst`, `Nat.card`.

**Checks.**

- `D = ℕ`: `T = x/(1 − T)`, with coefficients `1, 1, 2, 5, 14` at `x, …, x⁵`; `n · tₙ = C(2n − 2, n − 1)`.
- `D = {0, 1, 2}`: the Motzkin numbers `1, 1, 2, 4, 9, 21`; for `n = 4`, `4 · 4 = 16` is the
  coefficient of `x³` in `(1 + x + x²)⁴`.
- `D = {2}`, `0 ∉ D`: `T = x T²` has only the solution `0` without constant term, and indeed a finite
  tree has a leaf.
- `D = {0, 1}`, `k = 2`, `n = 3`: the forests (leaf, edge) and (edge, leaf); `3 · 2 = 2 · 3`.
- `k > n`: no forest, and no word satisfies `∑ w + k = n`. With sum `n − k` in truncated
  subtraction, the zero word would be counted when `0 ∈ D`.
- `k = 0`: the count of words may be positive, for example for `D = {1}`, `n = 1`, but both sides
  are `0`.

### 3.2 Counting by vertices and leaves

For `S ⊆ ℕ` put `P_S(y) = ∑_{k ∈ S, k ≥ 1} yᵏ` (`stepPowerSeries`). The bivariate series
`u_S = ∑_{n, m} |sTrees S n m| tᵐ xⁿ` lies in `R[t]⟦x⟧` (`sTreeSeries`). Prove:

- (`sTreeSeries_eq`, `eq_sTreeSeries`) `u_S = t x + x P_S(u_S)`, and `u_S` is the only series in
  `R[t]⟦x⟧` without constant term satisfying this equation; that is, `u_S` is the
  `lagrangeSolution (t + P_S)` of FormalLagrangeInversion §4.1 over `R[t]`;
- (`mul_card_sTrees`) `n · |sTrees S n m|` is the number of words of length `n` with sum `n − 1`, with
  exactly `m` letters `0` and every other letter in `S`, which for `n ≥ 1` is the coefficient of
  `tᵐ x^(n−1)` in `(t + P_S(x))ⁿ`.

For `S ⊆ {2, 3, …}` a plane `S`-tree with `m` leaves has at most `m − 1` internal vertices, so the
trees with `m` leaves are finite in number, and leaves alone can carry the size. Put
`v_S = ∑_m #{plane S-trees with m leaves} tᵐ ∈ R⟦t⟧` (`sTreeLeafSeries`). Prove:

- (`sTreeLeafSeries_eq`, `eq_sTreeLeafSeries`) `v_S = t + P_S(v_S)`, and `v_S` is the only series
  without constant term satisfying it.

Route. For `u_S`, give a leaf the weight `t` and a vertex of outdegree `k ≥ 1` the weight `1` or `0`
in FormalLagrangeInversion §5.2, and use its §5.3 over `ℕ[t]` for the count. For `v_S`, a tree is a
leaf or a root with a list of `k ∈ S` subtrees (BienaymeGaltonWatsonTrees §1.1); uniqueness holds
because `P_S` has no terms of degree `< 2`, so the coefficient of `tᵐ` in `P_S(f)` depends only on
earlier coefficients of `f`.

*Source:* EC2 Proposition 6.2.4, (6.15) (1st ed. p. 173); Flajolet–Sedgewick, Example I.15 and
Note I.41, pp. 69–70, for `v_S` with `S = {2, 3, …}`, and Proposition I.5, p. 66, for the method;
Axiom `Tree/PlaneSTreeGF.lean`.

*Needs:* §2.1; BienaymeGaltonWatsonTrees §§1.1, 2.1; FormalLagrangeInversion §§4.1, 5.2, 5.3; Mathlib
`PowerSeries.subst`, `Polynomial`.

**Checks.**

- `S = {2}`: `u = t x + x u²`, and the coefficient of `t^(j+1) x^(2j+1)` is `catalan j`; for `n = 5`,
  `m = 3` there are `2` trees and `10 = 5 · 2` words.
- `S = {1, 2, 3, …}`: the coefficient of `x⁴` in `u_S` is `t + 3t² + t³`, the Narayana numbers.
- Replacing `S` by `S ∪ {0}` does not change `u_S`. Including `y⁰` in `P_S` would give a leaf the
  weight `t + 1`.
- `S = {2, 3, …}`: the coefficients of `t, …, t⁶` in `v_S` are `1, 1, 3, 11, 45, 197`.
- `S = {1, 2}`: the trees with `2` leaves and `r = 1, 2, 3, 4` internal vertices number
  `1, 3, 6, 10`, so there are infinitely many trees with `2` leaves and `v_S` does not exist.

### 3.3 One outdegree

Let `k ≥ 1`. Prove:

- (`exists_of_sTrees_singleton_nonempty`) a plane `{k}`-tree with `j` internal vertices has `kj + 1`
  vertices and `(k − 1)j + 1` leaves; for other pairs `(n, m)` the set `sTrees {k} n m` is empty;
- (`card_sTrees_singleton`) the number of plane `{k}`-trees with `j` internal vertices is the
  Fuss–Catalan number `fussCatalan k j = C(kj + 1, j)/(kj + 1)`.

Route. By §3.1 with `D = {0, k}`, the vertex series satisfies `T = x (1 + Tᵏ)`. With the Fuss–Catalan
series `C_k = 1 + X C_kᵏ` of FormalLagrangeInversion §7.1, the series `x C_k(xᵏ)` satisfies the same
equation and has no constant term, so it is `T` by uniqueness, and the coefficient of `x^(kj+1)` is
`fussCatalan k j`. The number of vertices determines the number of leaves by the first statement.

*Source:* EC2 Proposition 6.2.2 (1st ed. p. 172); Flajolet–Sedgewick, Example I.14, (70), p. 68;
Graham–Knuth–Patashnik, (7.67), p. 362; Axiom `Tree/PlaneSTree.lean`.

*Needs:* §§2.1, 3.1; FormalLagrangeInversion §§4.1, 7.1.

**Checks.**

- `k = 3`: `1, 1, 3, 12` trees for `j = 0, …, 3`; for `j = 2` they have `7` vertices and `5` leaves,
  and there is no `{3}`-tree with `5` vertices.
- `k = 2`: `fussCatalan 2 j = catalan j`. `k = 1`: one tree for every `j`, the path.
- `k = 0` is excluded: the only `{0}`-tree is the one-vertex tree, while `kj + 1 = 1` for every `j`.

### Dependencies

Layer 2 (§2.1), BienaymeGaltonWatsonTrees §§1.1, 2.1 and FormalLagrangeInversion §§4.1, 4.3, 5.2, 5.3,
7.1. Within the layer, §3.3 uses §3.1.

## Layer 4: binary trees, triangulations and dissections

### 4.1 Binary trees

Mathlib's `BinaryTree Unit` has the empty tree `nil` and the trees `node _ l r`. Send `nil` to the
one-vertex plane tree and `node _ l r` to the plane tree whose root has the two subtrees of `l` and
`r` (`binaryToPlaneTree`). Prove (`bijOn_binaryToPlaneTree`) that this is a bijection from the binary
trees with `n` internal nodes, `BinaryTree.numNodes t = n`, onto the plane `{2}`-trees with `2n + 1`
vertices, of which `n` are internal and `n + 1 = BinaryTree.numLeaves t` are leaves. Composing with
§2.3 gives the bijection with the bracketings of `n + 1` letters `x` by `n` pairs of parentheses,
each enclosing two factors.

Route: induction on the tree, with `BinaryTree.numLeaves_eq_numNodes_succ`.

*Source:* Stanley, *Catalan Numbers*, Theorem 1.5.1 (ii), (v), p. 8; EC2 Corollary 6.2.3 (1st ed.
p. 173); Flajolet–Sedgewick, Example I.13, p. 67.

*Needs:* §§2.1, 2.3; Mathlib `BinaryTree`, `BinaryTree.numNodes`, `BinaryTree.numLeaves`,
`BinaryTree.numLeaves_eq_numNodes_succ`.

**Checks.**

- `n = 2`: `node (node nil nil) nil` and `node nil (node nil nil)` go to the trees with words
  `[2, 2, 0, 0, 0]` and `[2, 0, 2, 0, 0]` and bracketings `((xx)x)` and `(x(xx))`.
- The counts agree: Mathlib's `BinaryTree.treesOfNumNodesEq_card_eq_catalan` and §3.3 at `k = 2`.
- A binary tree is not a plane tree with outdegrees at most `2`: there are `5` binary trees with `3`
  internal nodes and only `2` plane trees with `3` vertices. A left and a right only child are
  different in a binary tree; here they become trees in which the missing child is a leaf.

### 4.2 Dissections and their trees

A dissection of the convex `N`-gon is a set `D` of pairwise noncrossing diagonals
(`Polygon.IsDissection`). For a chord `c = (a, b)` that is in `D` or is the root side, the region
directly below `c` has as vertices those `v` with `a ≤ v ≤ b` that do not lie strictly between the
endpoints of a diagonal `d ≠ c` in `D` with both endpoints in `[a, b]`
(`Polygon.regionVertices D c`); its number of sides is its number of vertices. Every region has at
least three sides for `N ≥ 3`.

Two-sided regions are recorded by multiplicities: `μ(c)` is the number of further copies of the
chord `c` drawn beside it, where `c` is in `D`, a side or the root side, and each copy bounds one
two-sided region. For `S ⊆ ℕ`, an `S`-dissection (`Polygon.IsSDissection`) is a pair `(D, μ)` in
which the region below the root side and below every diagonal of `D` has `k + 1` sides for some
`k ∈ S`, and `μ = 0` unless `1 ∈ S`. Its number of regions is `|D| + 1 + ∑_c μ(c)`
(`Polygon.regionCount`). Prove, for `N ≥ 3`:

- the side count (`sum_card_regionVertices`): the numbers of sides of the regions below the root
  side and below the diagonals of `D` add up to `N + 2|D|`;
- the dissection tree. For `c` in `D` or the root side let `τ(c)` be the following tree: below a
  chain of `μ(c)` vertices with one child each, a vertex whose children, read along the region
  below `c` from `a` to `b`, are, for consecutive vertices `v < v′` of the region, `τ(v, v′)` if
  `(v, v′) ∈ D`, and otherwise (then `v′ = v + 1`) a chain of `μ(v, v′)` vertices with one child each
  ending in a leaf. Then `(D, μ) ↦ τ(0, N − 1)` is a bijection from the `S`-dissections of the
  `N`-gon with `r` regions onto the plane `S`-trees with `N − 1` leaves and `r` internal vertices.
  The leaves are the sides other than the root side, in order, and the internal vertices are the
  regions (`card_sDissections` states the induced equality of cardinalities).

Route. Two consecutive vertices of a region that are not adjacent are joined by a diagonal of `D`;
this gives the tree by recursion on `b − a`. Conversely, the leaves below a vertex of a tree are
consecutive, the `(a + 1)`-st to the `b`-th say, and the vertex has the chord `(a, b)`; `D` is the
set of the diagonals so obtained, and a chain of `j + 1` internal vertices with the same chord
`c ∈ D ∪ {(0, N − 1)}`, or of `j` internal vertices above a leaf with side `c`, gives `μ(c) = j`.

*Source:* EC2 Proposition 6.2.1 (vi) (2nd ed. p. 184); Stanley, *Catalan Numbers*, Theorem 1.5.1,
p. 8, and Flajolet–Sedgewick, §I.5.3, pp. 73–74, for triangulations; Axiom
`Tree/Dissection/Basic.lean`, `Tree/Dissection/Bijection.lean`.

*Needs:* §2.1; SymbolicMethodAndCombinatorialClasses §6.1; Mathlib `Finset`, `Finsupp`.

**Checks.**

- The hexagon with `D = {(0, 2), (0, 4)}` and `μ = 0`: the regions below `(0, 5)`, `(0, 4)`, `(0, 2)`
  have vertices `{0, 4, 5}`, `{0, 2, 3, 4}`, `{0, 1, 2}`, and `3 + 4 + 3 = 10 = 6 + 2 · 2`. The tree
  has the word `[2, 3, 2, 0, 0, 0, 0, 0]`, with `5` leaves and `3` internal vertices, and this is a
  `{2, 3}`-dissection.
- `S = {1, 2}`, the triangle: there are no diagonals, so a dissection into `r` regions has one
  triangle and distributes `r − 1` two-sided regions over the three chords; for `r = 1, 2, 3, 4` there
  are `1, 3, 6, 10`, the numbers of trees in §3.2. With sets of chords and no multiplicities there
  would be one dissection.
- `S = {3}`: the `4`-, `6`-, `8`- and `10`-gon have `1, 3, 12, 55` dissections into quadrilaterals, the
  numbers `fussCatalan 3 j` for `j = 1, …, 4`.

### 4.3 Triangulations

Prove:

- (`isTriangulation_iff_isSDissection`) for `N ≥ 3`, a set of diagonals of the `N`-gon is a
  triangulation in the sense of SymbolicMethodAndCombinatorialClasses §6.1, that is, a maximal set of
  pairwise noncrossing diagonals, exactly when it is a dissection in which every region has three
  sides, that is, a `{2}`-dissection with `μ = 0`;
- (`nonempty_equiv_triangulation_binaryTree`) for every `n ≥ 0`, the triangulations of the convex
  `(n + 2)`-gon correspond bijectively to the binary trees with `n` internal nodes. For `n ≥ 1` the
  bijection is the one of §4.2 for `S = {2}`, followed by the inverse of §4.1: internal nodes are
  triangles and leaves are the `n + 1` sides other than the root side; the bracketing of the tree
  (§2.3) multiplies these sides in order. For `n = 0` the `2`-gon has one triangulation, the empty
  one, and corresponds to `nil`.

Route. A region with at least four vertices has a diagonal joining two of its vertices that crosses
no diagonal of `D`; a diagonal outside `D` that crosses none of `D` joins two vertices of one
region, which then has at least four.

*Source:* Stanley, *Catalan Numbers*, Theorem 1.5.1 (i), (ii), (v), p. 8; Flajolet–Sedgewick, §I.5.3,
pp. 73–74; EC2 Corollary 6.2.3 (1st ed. p. 173); Axiom `Tree/Dissection/Bijection.lean`.

*Needs:* §§2.3, 4.1, 4.2; SymbolicMethodAndCombinatorialClasses §6.1.

**Checks.**

- Binary trees with `n` internal nodes ↔ triangulations of the `(n + 2)`-gon: `1, 1, 2, 5, 14, 42`
  for `n = 0, …, 5`, both Mathlib's `BinaryTree.treesOfNumNodesEq_card_eq_catalan` and the
  `card_triangulations` of SymbolicMethodAndCombinatorialClasses §6.1.
- The square, `n = 2`: the diagonal `(0, 2)` gives `((xx)x)`, the diagonal `(1, 3)` gives `(x(xx))`.
- For `n ≥ 1` a triangulation of the `(n + 2)`-gon has `n − 1` diagonals and `n` triangles. Counting
  leaves in place of internal nodes would pair the `(n + 2)`-gon with trees with `n` leaves, and
  give `1` in place of `2` for the square.

### 4.4 All dissections

Prove (`card_dissections`): for `N ≥ 3`, the convex `N`-gon has `Nat.smallSchroder (N − 1)`
dissections, that is, sets of pairwise noncrossing diagonals.

Route. Every region has at least three sides, so the dissections are the `{2, 3, …}`-dissections
with `μ = 0`. By §4.2, summed over the number of regions, their number is the number of plane
`{2, 3, …}`-trees with `N − 1` leaves, the coefficient of `t^(N−1)` in the series `v` of §3.2. There
`P_S(v) = v²/(1 − v)`, so `w = 2v` satisfies `w² − (1 + t) w + 2t = 0` and is its only solution
without constant term: the coefficients obey `w₁ = 2` and
`w_n = ∑_{0 < i < n} w_i w_(n−i) − w_(n−1)` for `n ≥ 2`. For `L = ∑ L_n tⁿ`, with Mathlib's large
Schröder numbers `L_n`, Mathlib's
`largeSchroderSeries_eq_one_add_X_mul_largeSchroderSeries_add_X_mul_largeSchroderSeries_sq` (in the
namespace `PowerSeries`) is `L = 1 + t L + t L²`, and then `t (1 + L)` solves the same equation. So
`2 v_m = L_(m−1) = 2 smallSchroder m` for `m ≥ 2`, by `Nat.two_mul_smallSchroder_succ`.

*Source:* EC2 §6.2 for the bijection; Flajolet–Sedgewick, Example I.15, pp. 69–70, for the series of
bracketings and its numbers.

*Needs:* §§3.2, 4.2; Mathlib `Nat.smallSchroder`, `Nat.largeSchroder`,
`Nat.two_mul_smallSchroder_succ`, `PowerSeries.largeSchroderSeries` and, in the same namespace,
`largeSchroderSeries_eq_one_add_X_mul_largeSchroderSeries_add_X_mul_largeSchroderSeries_sq`.

**Checks.**

- `N = 3, …, 8`: `1, 3, 11, 45, 197, 903` dissections.
- The square: the empty set and the two one-element sets. The two diagonals together cross and do not
  count.
- The index is `N − 1`, the number of leaves: `smallSchroder N` would give `3` for the triangle.

### Dependencies

Layer 2, §3.2 (for §4.4) and SymbolicMethodAndCombinatorialClasses §6.1. Within the layer, §4.2 does
not use §4.1, §4.3 uses both, and §4.4 uses §4.2.

## Scope and ownership

**Owned here.** The height of words of outdegrees, tree words and their unique linear and circular
decoding, and the criterion for a rotation to be a forest word (Layer 1); plane `S`-trees with their
words, step sequences, paths below the diagonal and bracketings (Layer 2); the series and counts of
plane trees with prescribed outdegrees, by vertices and by leaves (Layer 3); the bridge to Mathlib's
binary trees, and dissections of a convex polygon with their trees and their number (Layer 4).

**Owned elsewhere and used.**

- BienaymeGaltonWatsonTrees owns plane trees and forests (§1.1), the coding theorem (§2.1), the
  cycle lemma for words of natural numbers (§2.4) and the counts of plane trees and forests by size
  and by type (§2.6), which include EC2 Theorem 5.3.10.
- FormalLagrangeInversion owns the solution of `f = x φ(f)`, Lagrange inversion, the expansions over
  plane trees and forests, the weighted cycle lemma and the Fuss–Catalan numbers and series. §3.1
  takes them at the weights `0` and `1`.
- TransferMatrixMethod owns the criterion for very purity of an arbitrary uniquely decodable set of
  words, the generating functions of free and very pure submonoids (its §§4.1–4.4), and the
  transfer-matrix method. The two notions `freeHull` and `IsVeryPure` are stated in full here, in
  the Conventions and in §1.2, over an arbitrary alphabet, and agree with those of its §§4.1–4.2;
  this roadmap proves only that tree words satisfy them, and none of its targets needs that roadmap.
- SymbolicMethodAndCombinatorialClasses owns diagonals, crossings and triangulations of a polygon
  with the count of triangulations (§6.1), and the Narayana numbers (§6.4).
- Mathlib owns binary trees, Dyck words, Catalan and Schröder numbers and unique decodability.

**Outside this roadmap.** Labelled trees and forests (FormalLagrangeInversion §§7.2–7.3 and
SpanningTreesAndShortestPaths); random plane trees and weighted trees with nonnegative weights
(BienaymeGaltonWatsonTrees, Layers 3–5); noncrossing partitions (FreeProbability); walks with a
prescribed set of steps and their series (TransferMatrixMethod); series in noncommuting variables
(NoncommutativeRationalAndAlgebraicSeries); asymptotic counts of trees
(AnalyticCombinatoricsSingularityAnalysis).

Boundary in one sentence: a statement about the words, bracketings and polygon dissections that encode
finite plane trees, or about the number of plane trees with prescribed outdegrees, is here; a
statement about arbitrary weights, labels or random trees is not.

## Exact supplier contracts

### From Mathlib

- Words: `List.rotate`, `List.rotate_append_length_eq`, `List.take`, `List.dropLast`,
  `List.flatten`, `List.count`, `InformationTheory.IsUniquelyDecodable`. Used in Layers 1 and 2.
- Binary trees: `BinaryTree`, `BinaryTree.numNodes`, `BinaryTree.numLeaves`,
  `BinaryTree.numLeaves_eq_numNodes_succ`, `BinaryTree.treesOfNumNodesEq_card_eq_catalan`. Used in
  §§4.1, 4.3.
- Numbers: `catalan`, `DyckWord.card_dyckWord_semilength_eq_catalan`, `Nat.smallSchroder`,
  `Nat.largeSchroder`, `Nat.two_mul_smallSchroder_succ`, `Nat.card`. Used in §4.4 and in Checks.
- Series: `PowerSeries`, `PowerSeries.subst`, `Polynomial`; `PowerSeries.largeSchroderSeries` and
  its functional equation (`Mathlib/RingTheory/PowerSeries/Schroder.lean`). Used in Layer 3 and
  §4.4.

### From Tau Ceti

- `TauCeti.PlaneTree α`, `TauCeti.PlaneForest α`, `TauCeti.PlaneTree.size`
  (`TauCeti/Combinatorics/Tree/Plane/Basic.lean`), at `α = Unit`. Used in Layers 2–4.

### From [BienaymeGaltonWatsonTrees](../BienaymeGaltonWatsonTrees/README.md)

- §§1.1, 1.2: plane trees and forests and the equivalence with the labelled trees at one label. §2.1:
  `PlaneTree.degrees`, `PlaneForest.degrees`, `lukasiewiczPath`, `IsForestCode`, the coding theorem
  and its decoder, for forests of any number of trees, the empty forest included. §2.4: the number of
  rotation indices that give forest codes. §2.6 is named in prose.

### From [FormalLagrangeInversion](../FormalLagrangeInversion/README.md)

- §4.1: `lagrangeSolution` with existence and uniqueness over every commutative ring. §4.3: Lagrange
  inversion. §5.2: the expansions of the powers of the solution over plane trees and forests, and
  the reindexing by words with `IsForestCode`. §5.3: the weighted cycle lemma over every commutative
  semiring. §7.1: `fussCatalan` and the functional equation of `fussCatalanSeries`.

### From [SymbolicMethodAndCombinatorialClasses](../SymbolicMethodAndCombinatorialClasses/README.md)

- §6.1: `Polygon.IsDiagonal`, `Polygon.Crosses`, `Polygon.IsTriangulation` on `Fin N × Fin N`, and
  `card_triangulations` for Checks. Used in Layer 4.

## Provenance

The Axiom formalization proves Stanley's statements of EC2 §§5.3 and 6.2 over its own carriers. The
table is a reading aid; Axiom's definitions are not prescriptive, and several differ from the
conventions here (it has its own plane trees, and it numbers the vertices of an `(m + 1)`-gon by
natural numbers).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1, 1.2 | `Tree/PlaneForestWord.lean` |
| 1.3 | `Tree/CycleLemma.lean` |
| 2.1 | `Tree/PlaneSTree.lean` |
| 2.2 | `Tree/PlaneSTree.lean`, `Tree/StepSequence.lean` |
| 2.3 | `Tree/SBracketing.lean` |
| 3.1, 3.2 | `Tree/PlaneSTreeGF.lean` |
| 3.3 | `Tree/PlaneSTree.lean` |
| 4.2, 4.3 | `Tree/Dissection/Basic.lean`, `Tree/Dissection/Bijection.lean` |

## References

- R. P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge University Press, first edition
  1999 and second edition 2023. Used: §5.3, (5.50), Lemmas 5.3.6, 5.3.7, 5.3.9, Example 5.3.8 and
  Theorem 5.3.10; §5.4, (5.58)–(5.62); §6.2, Propositions 6.2.1, 6.2.2, 6.2.4 and Corollary 6.2.3.
  Numbers are those of the first edition, as recorded in the Axiom formalization; a page is marked
  with the edition it belongs to. Corrections to the first edition are at
  https://math.mit.edu/~rstan/ec/ec2supp.pdf; none changes a statement used here.
- R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University Press,
  2012. Used: §4.7.4, Proposition 4.7.12. Pages are those of the author's version of 15 July 2011,
  https://math.mit.edu/~rstan/ec/ec1.pdf.
- R. P. Stanley, *Catalan Numbers*, Cambridge University Press, 2015. Used: Theorem 1.5.1, p. 8.
- P. Flajolet and R. Sedgewick, *Analytic Combinatorics*, Cambridge University Press, 2009,
  https://algo.inria.fr/flajolet/Publications/book.pdf. Used: §I.5.1 with Proposition I.5,
  Examples I.13–I.15 and Notes I.38, I.41, pp. 65–70; §I.5.3 with Note I.47, pp. 73–76.
- I. M. Gessel, *Lagrange inversion*, J. Combin. Theory Ser. A 144 (2016), 212–249;
  arXiv:1609.05988. Used: §4.4, (4.4.1); §4.5, Lemmas 4.5.1, 4.5.2.
- R. L. Graham, D. E. Knuth and O. Patashnik, *Concrete Mathematics*, 2nd ed., Addison-Wesley, 1994.
  Used: §7.5, pp. 360–363, with (7.67), p. 362.
- M. Drmota, *Random Trees: An Interplay between Combinatorics and Probability*, Springer, 2009.
  Used: §1.2.7, p. 9.
- Axiom Math, R. Stanley's *Enumerative Combinatorics* formalized in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
