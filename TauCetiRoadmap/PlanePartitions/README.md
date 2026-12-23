# Roadmap: Plane partitions, reverse plane partitions and the Hillman–Grassl correspondence

**Summary.** A plane partition is a finite array of natural numbers, weakly decreasing along
rows and down columns; stacking π(i, j) unit cubes over the cell (i, j) turns it into a finite
lower set of ℕ³. A reverse plane partition of shape λ is a filling of the cells of the Young
diagram λ by natural numbers that weakly *increases* along rows and down columns. This roadmap
builds both objects with their basic theory and proves their classical generating functions.

The first main theorem is the trace generating function of plane partitions with bounded rows
and columns: with `tr(π)` the sum of the diagonal entries and `|π|`
the sum of all entries,
`Σ q^(tr π) x^(|π|) = ∏_(i=1)^r ∏_(j=1)^c (1 − q x^(i+j−1))⁻¹`, the sum over the plane
partitions with at most r rows and at most c columns. Letting c and then r grow gives
`Σ_(π with ≤ r rows) x^(|π|) = ∏_(i≥1) (1 − x^i)^(−min(i, r))` and MacMahon's generating function
`Σ_π x^(|π|) = ∏_(i≥1) (1 − x^i)^(−i)`. Its proof is a bijection between plane partitions and
pairs of reverse semistandard tableaux of a common shape, built by merging the columns of the two
tableaux as Frobenius coordinates, composed with RSK. The symmetric plane partitions have the
analogous product `∏_(i=1)^r (1 − q x^(2i−1))⁻¹ ∏_(1≤i<j≤r) (1 − q² x^(2(i+j−1)))⁻¹`, and over all
symmetric plane partitions `∏_(i≥1) (1 − x^(2i−1))⁻¹ (1 − x^(2i))^(−⌊i/2⌋)`.

The second concerns the plane partitions in a box, with at most a rows, at most b columns and
entries at most c. Their generating function by size is MacMahon's product
`∏_(i=1)^a ∏_(j=1)^b (1 − q^(i+j+c−1)) / (1 − q^(i+j−1))`, and they correspond bijectively to the
tilings by lozenges of the hexagon with sides a, b, c, a, b, c in cyclic order, whose number is
therefore `∏_(i=1)^a ∏_(j=1)^b (i + j + c − 1) / (i + j − 1)`.

The third is the Hillman–Grassl correspondence: for every Young diagram λ there is an explicit
bijection between the reverse plane partitions π of shape λ and the functions `a` from the cells
of λ to ℕ, with `|π| = Σ_u a(u) h(u)`, where `h(u)` is the hook length of the cell u. It proves
bijectively that `Σ_π q^(|π|) = ∏_(u ∈ λ) (1 − q^(h(u)))⁻¹`, and that with positive entries the sum
is `q^(|λ|) ∏_u (1 − q^(h(u)))⁻¹`. Every generating function is proved with its denominators
cleared, its coefficients being cardinalities.

The roadmap builds on Mathlib's Young diagrams, semistandard tableaux and power series, and on Tau
Ceti's bounded semistandard tableaux, Schur polynomials, hook lengths, Frobenius coordinates and
RSK correspondence. RepresentationTheory/SchurWeyl supplies RSK for matrices of natural numbers
with its transpose symmetry, which turns symmetric plane partitions into symmetric matrices.
SymmetricFunctions supplies MacMahon's formula for antitone maps on a finite rectangle, which is
carried here to plane partitions and to the lozenge tilings of DimerModelsAndLozengeTilings. The
semistandard tableaux of a given shape are in bijection with its reverse plane partitions, so the
third theorem is equivalent to the value of the stable principal specialization of a Schur function,
which SymmetricFunctions owns. TableauEnumeration uses the reverse tableaux of Layer 2.

Layer 1 builds the plane partition carrier, solid diagrams, plane partitions in a box with
MacMahon's formula, and the lozenge tilings of a hexagon. Layer 2 builds reverse semistandard
tableaux, the merge bijection and the generating functions of plane partitions and symmetric plane
partitions. Layer 3 builds reverse plane partitions, the Hillman–Grassl correspondence and the hook
generating functions.

## Conventions

- **Cells and indices.** Cells are zero-indexed pairs `(i, j)` with row i and column j, rows
  numbered downwards, as for Mathlib's `YoungDiagram`. Stanley's entry `π_(i+1, j+1)` is the entry
  at `(i, j)` here. The formulas of the Summary index from 1, as Stanley does; the sections index
  from 0, so Stanley's factor `1 − q x^(i+j−1)` (`i, j ≥ 1`) is the factor `1 − q x^(i+j+1)`
  (`i, j ≥ 0`) here.
- **Orders.** `ℕ × ℕ` and `ℕ × ℕ × ℕ` carry the product (componentwise) order, Mathlib's order on
  `Prod`. A plane partition is antitone for it. Lower sets are Mathlib's `IsLowerSet`.
- **Diagrams and hooks.** Young diagrams are Mathlib's `YoungDiagram`, with `rowLen`, `colLen`,
  `transpose`, `card`. The hook length of a cell is `YoungDiagram.hookLength` (Tau Ceti), its
  arm plus its leg plus one. `n(λ) = Σ_((i, j) ∈ λ) i`.
- **Tableaux.** Semistandard tableaux are Mathlib's `SemistandardYoungTableau μ` (entries in ℕ,
  rows weakly increasing, columns strictly increasing); `TauCeti.BoundedSSYT N μ` are those with
  entries below N. The size of a filling is the sum of its entries over the cells of its shape.
  Entries of all tableaux and of reverse plane partitions start at 0, so Stanley's reverse
  semistandard tableaux, whose entries are positive, are the tableaux here with every entry
  increased by one, and Stanley's "weak" reverse plane partitions (0 allowed) are the reverse plane
  partitions here; Stanley's reverse plane partitions are the positive ones of §3.1.
- **Generating functions.** A generating function is the power series whose coefficients are
  `Nat.card` of the relevant subtypes, each finite by an earlier target. Identities are stated
  with denominators cleared, in `R⟦x⟧` or `R[q]⟦x⟧` for every commutative ring R, with q a
  polynomial variable (the trace never exceeds the size, so a coefficient of `x^n` is a polynomial
  in q). An identity with an infinite product is stated degree by degree: the truncation below
  degree `N + 1` (Mathlib `PowerSeries.trunc`) of the series times the a finite
  product containing every factor of degree at most N is 1. No topology and no division is used.
- **Names.** Lean names are those of `Suggested.lean`, where they live in the namespace
  `TauCetiRoadmap.PlanePartitions`.

## Layer 1: plane partitions

### 1.1 The plane partition carrier

Define `PlanePartition` as the structure of a finitely supported function
`entries : ℕ × ℕ →₀ ℕ` that is antitone for the product order, with the coercion to functions
`ℕ × ℕ → ℕ` (`FunLike`), extensionality, and the empty plane partition `0`. Define:

- the size `|π| = Σ_c π(c)` and the trace `tr(π) = Σ_i π(i, i)`;
- the shape, the Young diagram whose cells are the support of π (a lower set by antitonicity),
  with `c ∈ shape π ↔ π c ≠ 0`; the number of rows `numRows π = (shape π).colLen 0` and of columns
  `numCols π = (shape π).rowLen 0`; the largest part `maxPart π = π(0, 0)`;
- the transpose `πᵗ(i, j) = π(j, i)` and the predicate `IsSymmetric π`, that `πᵗ = π`.

Prove: `π c ≤ maxPart π` for every c; `|π| = 0 ↔ π = 0`; `card (shape π) ≤ |π|` and
`maxPart π ≤ |π|`; `numRows π ≤ r` if and only if `π(i, j) = 0` for all `i ≥ r`, and likewise for
columns; the transpose is an involution, preserves size, trace and largest part, transposes the
shape and exchanges `numRows` with `numCols`. Prove that for each n the plane partitions of size n
form a finite type (`finite_size_eq`, that `{π // |π| = n}` is `Finite`), so that every count below is the
`Nat.card` of a finite type.

Prove two small identifications. The map `π ↦ shape π` is a bijection from the plane partitions with
`maxPart π ≤ 1` onto `YoungDiagram`, under which the size becomes `card`. Plane partitions with at
most one row are equivalent to `Σ n, Nat.Partition n`, the nonzero entries
`π(0, 0) ≥ π(0, 1) ≥ ⋯` of the row being the parts and the size being n.

*Source:* EC2 §7.20, p. 365; Andrews, §11.2; Aigner, p. 377; Axiom
`EnumerativeCombinatorics/Definitions.lean` (structure `PlanePartition`),
`PlanePartition/Basic.lean`.

*Needs:* Mathlib `Finsupp`, `Antitone`, `YoungDiagram`, `Nat.Partition`, `Nat.card`.

**Checks.**

- The numbers of plane partitions of `n = 0, 1, 2, 3, 4` are 1, 1, 3, 6, 13; the six of size 3,
  written by rows separated by `/`, are `3`, `21`, `111`, `2/1`, `11/1`, `1/1/1`.
- The array with rows `01` (an increasing row) is not antitone and is not a plane partition.
- `31` has one row, two columns and trace 3; its transpose `3/1` has two rows, one column and trace
  3. `21/1` is symmetric; `2/2` is not, since `π(1, 0) = 2 ≠ 0 = π(0, 1)`.
- Under the one-row equivalence, `31` is the partition (3, 1) of 4. Under the shape equivalence,
  `11/1` is the diagram (2, 1).

### 1.2 Solid diagrams and row conjugation

Define the solid diagram `solid π = {(i, j, k) | k < π(i, j)}`, a `Finset (ℕ × ℕ × ℕ)` with
`card (solid π) = |π|`. Give plane partitions the pointwise order and prove that `π ↦ solid π` is
an order isomorphism onto the finite lower sets of `ℕ × ℕ × ℕ`, the subtype
`{s : Finset (ℕ × ℕ × ℕ) // IsLowerSet (s : Set (ℕ × ℕ × ℕ))}` ordered by inclusion. Prove that
plane partitions form a distributive lattice under the pointwise maximum and minimum, which the
isomorphism carries to union and intersection.

The permutations of the three coordinates of `ℕ × ℕ × ℕ` preserve finite lower sets and their
cardinality, so `Equiv.Perm (Fin 3)` acts on plane partitions through the isomorphism, preserving
size; the point `(x₀, x₁, x₂)` is sent by σ to the point whose coordinate `σ(t)` is `x_t`. Prove
that the transposition of the first two coordinates acts as the transpose, and that the
transposition of the last two acts as row conjugation,
`rowConj π (i, k) = #{j | k < π(i, j)}`, which replaces each row of π, a partition, by its
conjugate. Prove that `rowConj` is an involution preserving size and the number of rows, and that
it exchanges `numCols` with `maxPart`.

*Source:* EC2 §7.21, pp. 371–372 (the diagram `D(π)`); Bressoud, Chapter 3, and Andrews, §11.2
(plane partitions as stacks of cubes); Axiom `Definitions.lean`
(`PlanePartition.diagram`).

*Needs:* §1.1; Mathlib `IsLowerSet`, `OrderIso`, `DistribLattice`, `Equiv.Perm`, `MulAction`.

**Checks.**

- `solid (21/1) = {(0,0,0), (0,0,1), (0,1,0), (1,0,0)}`, of cardinality 4. The lower set generated
  by `(0, 0, 1)` contains `(0, 0, 0)`; the set `{(0, 0, 1)}` alone is not a lower set and is not a
  solid diagram.
- `rowConj (31) = 211`: the row (3, 1) has conjugate (2, 1, 1). It has three columns and largest
  part 2, where `31` has two columns and largest part 3.
- The orbit of the plane partition `2` (one cell, entry 2) under the six coordinate permutations
  is `2`, `11`, `1/1`: row conjugation sends `2` to `11` and the transpose sends `11` to `1/1`.
  The orbit of `21` is `21`, `2/1`, `11/1`; `21` is its own row conjugate, since the partition
  (2, 1) is self-conjugate.

### 1.3 Plane partitions in a box

For natural numbers a, b, c say that π lies in the `a × b × c` box, `IsInBox a b c π`, when
`numRows π ≤ a`, `numCols π ≤ b` and `maxPart π ≤ c`. Prove the box lemma: this holds exactly when
`solid π ⊆ [0, a) × [0, b) × [0, c)`.

Compare the box with the plane partitions of SymmetricFunctions §3.5, the antitone maps
`f : Fin a × Fin b → Fin (c + 1)` for the product order. Restriction sends a plane partition π in
the box to the map `(i, j) ↦ π(i, j)`; extension by zero sends f to the array with the values of f
on `[0, a) × [0, b)` and 0 elsewhere. Prove that the restriction of π takes values at most c and is
antitone; that the extension of f is a plane partition in the box; that the two maps are inverse to
each other (restricting loses nothing, because π vanishes outside `[0, a) × [0, b)`), which is the
equivalence `boxEquiv`; and that both preserve the weight, `Σ_(i<a, j<b) π(i, j) = |π|`. The sides
may be zero: for `a = 0`, `b = 0` or `c = 0` each side has one element, of size 0. The plane
partitions in the box are therefore a `Fintype`, and the size generating polynomial
`Σ_(π in the a × b × c box) q^(|π|)` in `ℤ[q]` equals `Σ_f q^(Σ f)` over the antitone maps.

Define the box complement `π ↦ ((i, j) ↦ c − π(a − 1 − i, b − 1 − j))` on
`[0, a) × [0, b)`, zero outside, and prove that it is an
involution of the plane partitions in the box with `|π| + |complement of π| = a b c`. Prove that
the transpose maps the `a × b × c` box onto the `b × a × c` box and that row conjugation maps it
onto the `a × c × b` box. Deduce that the size generating polynomial
is unchanged by every permutation of (a, b, c) and is palindromic of degree `a b c`: its
coefficients of `q^k` and `q^(abc − k)` agree.

*Source:* EC2 §7.21, p. 372; Bressoud, Chapter 3; Axiom `PlanePartition/MacMahonBox.lean`
(`PlanePartition.diagram_subset_box_iff`).

*Suggested form:* `zeroExtend`, `boxEquiv`, `sum_boxEquiv`, `boxPoly`, `boxPoly_eq_sum_antitone`,
`boxCompl` in `Suggested.lean`.

*Needs:* §§1.1–1.2; SymmetricFunctions §3.5; Mathlib `Fintype`, `Fin`, `Polynomial`.

**Checks.**

- The `1 × 2 × 1` box holds `00`, `10` and `11`; the increasing pair `01` is not antitone. The
  complement exchanges `00` and `11` and fixes `10`.
- In the `2 × 2 × 1` box, `f = (1, 0; 0, 0)` extends to `1` and has weight 1. The plane partition
  `11/1` is not recovered from its restriction to the `1 × 2 × 1` box: it has two rows and is not in
  that box, and the restriction `11` extends to `11`.
- The `2 × 2 × 2` box holds 20 plane partitions; `c = 0` leaves only `0`.
- The `2 × 3 × 1`, `1 × 2 × 3` and `3 × 1 × 2` boxes each hold 10 plane partitions, with size
  polynomial `1 + q + 2q² + 2q³ + 2q⁴ + q⁵ + q⁶`, palindromic of degree 6.
- `21/1` lies in the `2 × 2 × 2` box and is its own complement: the complement has entries
  `2 − π(1, 1) = 2`, `2 − π(1, 0) = 1`, `2 − π(0, 1) = 1` and `2 − π(0, 0) = 0` at `(0, 0)`,
  `(0, 1)`, `(1, 0)` and `(1, 1)`; and `4 + 4 = 8 = 2 · 2 · 2`.

### 1.4 MacMahon's box formula

Write `[m]_q = 1 + q + ⋯ + q^(m−1)`, with `[0]_q = 0`. Prove, for all natural numbers a, b, c, zero
included, in `ℤ[q]`:

```text
(Σ_(π in the a × b × c box) q^(|π|)) · ∏_(i<a) ∏_(j<b) [i + j + 1]_q
  = ∏_(i<a) ∏_(j<b) [i + j + c + 1]_q,
```

by carrying the formula of SymmetricFunctions §3.5 through the box model of §1.3. With Stanley's
indices from 1 and after multiplication by powers of `1 − q`, it reads
`Σ_π q^(|π|) = ∏_(i=1)^a ∏_(j=1)^b (1 − q^(i+j+c−1)) / (1 − q^(i+j−1))`. Evaluate at `q = 1`, where
`[m]_q` becomes m, to count: the number of plane partitions in the box times
`∏_(i<a) ∏_(j<b) (i + j + 1)` is `∏_(i<a) ∏_(j<b) (i + j + c + 1)`.

*Source:* MacMahon, *Combinatory Analysis*, vol. 2; EC2 Theorem 7.21.7 (2nd ed. p. 413); Bressoud,
Chapters 3 and 4; Andrews, §11.2; Axiom `PlanePartition/MacMahonBox.lean` (`sum_size_subset_box`).

*Suggested form:* `boxPoly_mul_prod`, `card_isInBox_mul_prod` in `Suggested.lean`.

*Needs:* §1.3; SymmetricFunctions §3.5; Mathlib `Polynomial.eval`.

**Checks.**

- `a = b = 2`, `c = 1`: the sum is `1 + q + 2q² + q³ + q⁴`, the left product is
  `[1]_q [2]_q² [3]_q`, the right one `[2]_q [3]_q² [4]_q`, and at `q = 1` they give
  `6 · 12 = 72 = 2 · 3 · 3 · 4`.
- `a = b = c = 2`: `20 · 12 = 240 = 3 · 4 · 4 · 5`.
- `a = 0` or `b = 0`: both products are empty and the box holds only `0`, so `1 = 1`. `c = 0`: the
  two products agree and the sum is 1.

### 1.5 Lozenge tilings of a hexagon

The triangular lattice, its edges and faces and the tilings of a region are those of
DimerModelsAndLozengeTilings: its vertices are `ℤ²`, the edge `(v, k)` joins v to `v + e_k` with
`e₁ = (1, 0)`, `e₂ = (0, 1)`, `e₃ = (1, 1)`, and a tiling is a set of edges, the inner edges of its
lozenges. Project the cubes by `(i, j, k) ↦ i e₁ + j e₂ − k e₃ = (i − k, j − k)`, the view along the
diagonal `(1, 1, 1)`. The image of the box `[0, a] × [0, b] × [0, c]` is the hexagon `H(a, b, c)`,
the region `Faces(V)` of the vertices `(x, y)` with

```text
−c ≤ x ≤ a,   −c ≤ y ≤ b,   −b ≤ x − y ≤ a.
```

Prove that it has `2(ab + bc + ca)` faces and that for positive a, b, c it is the hexagon with
corners `(a − c, −c)`, `(−c, −c)`, `(−c, b − c)`, `(0, b)`, `(a, b)`, `(a, 0)`, whose sides have, in
this cyclic order, the lattice lengths a, b, c, a, b, c.

For a plane partition π in the `a × b × c` box let `T(π)` be the set of the following edges, one for
each unit square seen on the stack of cubes:

- the top of the column over `(i, j)`, for `i < a` and `j < b`: the edge
  `((i − π(i, j), j − π(i, j)), 3)`;
- the walls facing the row axis: for `i ≤ a`, `j < b` and `π(i, j) ≤ k < π(i − 1, j)`, the edge
  `((i − k − 1, j − k), 1)`;
- the walls facing the column axis: for `i < a`, `j ≤ b` and `π(i, j) ≤ k < π(i, j − 1)`, the edge
  `((i − k, j − k − 1), 2)`,

where `π(−1, j)` and `π(i, −1)` are read as c, for the back walls of the box. Prove that `T(π)` is a
tiling of `H(a, b, c)`, with ab lozenges of type 3, bc of type 1 and ac of type 2, and that
`π ↦ T(π)` is a bijection from the plane partitions in the box onto the tilings of `H(a, b, c)`. For
the inverse, on each diagonal `j − i = d` the cells `(i, j)` in increasing order give the type 3
edges of the tiling on the line `y − x = d` in increasing order of x, because `i − π(i, i + d)` is
strictly increasing in i. Deduce that the number of tilings of `H(a, b, c)` times
`∏_(i<a) ∏_(j<b) (i + j + 1)` is `∏_(i<a) ∏_(j<b) (i + j + c + 1)`. The bijection and the count hold
for all a, b, c; when a side is zero the region is a parallelogram, or empty, and has one tiling.

*Source:* Propp, p. 545 (the bijection and the count); Bressoud, Chapter 3; EC2 §7.21.

*Suggested form:* `hexRegion`, `boxTiling`, `boxTiling_bijOn`, `card_isTiling_hexRegion_mul_prod` in
`Suggested.lean`.

*Needs:* §§1.3–1.4; DimerModelsAndLozengeTilings §§1.1, 1.3–1.4; Tau Ceti `TauCeti.TriEdge`,
`TauCeti.TriFace`, `TauCeti.facesOf`, `TauCeti.IsTiling`.

**Checks.**

- `a = b = c = 1`: `H(1, 1, 1)` is the unit hexagon `R₆` at the origin. The empty plane partition
  gives `{((0,0),3), ((−1,0),1), ((0,−1),2)}` and the plane partition `1` gives
  `{((0,0),1), ((0,0),2), ((−1,−1),3)}`, its two tilings `T_a` and `T_b`.
- `a = 1`, `b = 2`, `c = 1`: π = `10` gives the five edges `((−1,−1),3)`, `((0,1),3)`, `((0,0),1)`,
  `((−1,1),1)`, `((0,0),2)`: two of type 3, two of type 1 and one of type 2. The hexagon has 10
  faces and 3 tilings. Leaving out the back walls gives `((−1,−1),3)`, `((0,1),3)`, `((0,0),1)`,
  `((0,0),2)`, which cover only 8 faces.
- `a = b = c = 2`: 24 faces and 20 tilings.
- `c = 0`: the region is the parallelogram `[0, a] × [0, b]`, tiled only by its ab unit squares.

### Examples

The shape of `21/1` is the diagram (2, 1); its solid diagram has four cubes; it is symmetric and
lies in the `a × b × c` box exactly when a, b, c ≥ 2. Its rows (2, 1) and (1) are self-conjugate
partitions, so it is its own row conjugate.

### Dependencies

§1.1 uses only Mathlib; §1.2 uses §1.1; §1.3 uses §§1.1–1.2 and SymmetricFunctions §3.5; §1.4 uses
§1.3 and SymmetricFunctions §3.5; §1.5 uses §§1.3–1.4 and DimerModelsAndLozengeTilings §§1.1,
1.3–1.4.

## Layer 2: reverse tableaux and the generating functions of plane partitions

### 2.1 Reverse semistandard tableaux

Define `ReverseSSYT μ` for a Young diagram μ: a function `entry : ℕ → ℕ → ℕ` vanishing off μ,
weakly decreasing along the rows of μ and strictly decreasing down its columns, mirroring Mathlib's
`SemistandardYoungTableau`, with coercion and extensionality; its size is the sum of its entries.
Prove that the entry at `(0, 0)` is the largest when μ is nonempty, and that the entry at `(i, j)`
is at least `colLen j − 1 − i`. Let `BoundedReverseSSYT N μ` be the subtype with entries below N,
a `Fintype`. Construct the complementation `e ↦ N − 1 − e`, an equivalence
`BoundedReverseSSYT N μ ≃ TauCeti.BoundedSSYT N μ` with `|T| + |Tᶜ| = (N − 1) |μ|`.

Prove, in `R[q]` for every commutative semiring R, that the evaluation of the Schur polynomial
`TauCeti.diagramSchurPoly N R μ` at `x_i = q^i` (`i < N`) equals both
`Σ_(T : BoundedSSYT N μ) q^(|T|)` and `Σ_(T : BoundedReverseSSYT N μ) q^(|T|)`; the second follows
from the first by complementation and the invariance of Schur polynomials under the reversal
`x_i ↦ x_(N−1−i)` of the variables.

*Source:* EC2 §7.10, p. 314 (reverse SSYT), §7.21, p. 375 (the note after Theorem 7.21.2; that
theorem is on p. 410 of the 2nd ed.); Macdonald I.5 (tableaux and the symmetry of Schur functions);
Axiom `PlanePartition/HookContent.lean` (`coeff_principalSpecializationFin_schurFun`).

*Needs:* Mathlib `SemistandardYoungTableau`, `MvPolynomial.aeval`; Tau Ceti `TauCeti.BoundedSSYT`,
`TauCeti.diagramSchurPoly`, `TauCeti.diagramSchurPoly_eq_sum`,
`TauCeti.isSymmetric_diagramSchurPoly`.

**Checks.**

- μ = (2), N = 2: the reverse tableaux are `00`, `10`, `11`, and `h_2(1, q) = 1 + q + q²`. The
  filling `01` increases along the row and is excluded.
- μ = (1, 1), N = 2: the only reverse tableau is the column `1/0`, of size 1, with complement the
  semistandard column `0/1`; `e_2(1, q) = q`.
- μ = (1, 1), N = 1: there is no reverse tableau, a column of two cells needing two distinct
  letters.

### 2.2 Frobenius coordinates and the merge bijection

That every pair of finite sets of naturals of equal cardinality is the arms and legs of a unique
diagram, and the resulting equivalence, are PartitionFunctionAsymptotics §2.2
(`YoungDiagram.exists_frobenius_eq`). The merge uses its variant for sorted lists, in the form of
Tau Ceti's `YoungDiagram.frobeniusCoordinates`, with the diagram explicit: for a list
`l = [(a₀, b₀), …, (a_(r−1), b_(r−1))]` whose first coordinates and whose second coordinates are
each strictly decreasing (`List.SortedGT`), `ofFrobeniusCoordinates l` is the diagram whose cells
`(i, j)` with `i ≤ j` are those with `i < r` and `j ≤ i + a_i`, and whose cells with `j ≤ i` are
those with `j < r` and `i ≤ j + b_j`. Its arms and legs are the sets of first and of second
coordinates of l, and l lists both decreasingly, so its Frobenius coordinates are l
(`frobeniusCoordinates_ofFrobeniusCoordinates`). It is Stanley's merged partition, `ρ(λ, μ)` being
the diagram with coordinates `(λ_i − 1 | μ_i − 1)`, and the lemma of EC2 p. 367 (merging is a
bijection onto the partitions of rank k) is the equivalence of PartitionFunctionAsymptotics §2.2
restricted to diagrams of Durfee size k.

For a Young diagram ν and reverse tableaux P, Q of shape ν define the merge
`merge ν P Q : PlanePartition` by

```text
merge ν P Q (i, s) = #{ c | ((i, c) ∈ ν ∧ i ≤ s ∧ s − i ≤ P(i, c))
                          ∨ ((s, c) ∈ ν ∧ s ≤ i ∧ i − s ≤ Q(s, c)) }.
```

Equivalently, let `π(P, Q)` be the array whose column c is the diagram with Frobenius coordinates
`(P(0, c), P(1, c), … | Q(0, c), Q(1, c), …)`, the entries of column c of P and of Q, read as a
partition by its row lengths; then `merge ν P Q` is the row conjugate (§1.2) of `π(P, Q)`. With
Stanley's positive entries this is his `π′(P, Q)`. Prove that `merge ν P Q` is antitone, and that
`(ν, P, Q) ↦ merge ν P Q` is a bijection from `Σ ν, ReverseSSYT ν × ReverseSSYT ν` onto the plane
partitions. Prove Stanley's (7.98) in this indexing:

- `merge ν P Q (i, i) = ν.rowLen i`, so `tr (merge ν P Q) = |ν|`;
- `|merge ν P Q| = |P| + |Q| + |ν|`;
- for ν nonempty, `numRows (merge ν P Q) = Q(0, 0) + 1` and `numCols (merge ν P Q) = P(0, 0) + 1`;
- `(merge ν P Q)ᵗ = merge ν Q P`; hence `merge ν P Q` is symmetric exactly when `P = Q`.

Deduce that the merge restricts to a bijection from the triples with P bounded by c and Q bounded
by r onto the plane partitions with at most r rows and at most c columns.

*Source:* EC2 §7.20, pp. 366–368; Bender–Knuth (1972), for plane partitions as pairs of tableaux
merged by Frobenius coordinates; Macdonald I.1 (Frobenius notation); Axiom
`PlanePartition/ReverseTableauPair.lean`.

*Needs:* §§1.1–1.2, §2.1; PartitionFunctionAsymptotics §2.2; Tau Ceti
`YoungDiagram.frobeniusCoordinates`, `YoungDiagram.frobeniusCoordinates_injective`,
`YoungDiagram.mk_mem_iff_of_le`, `YoungDiagram.mk_mem_iff_of_ge`, `YoungDiagram.durfeeSize`; Mathlib
`List.SortedGT`.

**Checks.**

- `ofFrobeniusCoordinates [(3, 2), (1, 0)]` is the diagram (4, 3, 1), and
  `ofFrobeniusCoordinates [(1, 0)]` is (2). The list `[(1, 1), (1, 0)]` is excluded: its first
  coordinates do not decrease strictly.
- ν = (1), `P = (p)`, `Q = (q)`: `merge` is the hook with a row of `p + 1` ones and a column of
  `q + 1` ones, of size `p + q + 1`, trace 1, `q + 1` rows and `p + 1` columns; it is symmetric
  exactly when `p = q`.
- Stanley's example (EC2 pp. 367–368), with entries lowered by one: ν = (4, 3, 1),
  P with rows `3310 / 200 / 1` and Q with rows `4211 / 310 / 0`. Then `merge ν P Q` has rows
  `4322 / 4311 / 2211 / 11 / 11`: trace `4 + 3 + 1 = 8 = |ν|`, size `30 = 10 + 12 + 8`, five rows
  `= Q(0, 0) + 1` and four columns `= P(0, 0) + 1`.

### 2.3 Plane partitions with bounded rows and columns

Prove that for all natural numbers r and c there is an equivalence e from the plane partitions
with at most r rows and at most c columns onto the finitely supported matrices
`A : Fin r × Fin c →₀ ℕ` with

```text
tr π = Σ_(i,j) A(i, j)   and   |π| = Σ_(i,j) A(i, j) · (i + j + 1).
```

One route composes the bounded merge of §2.2, the complementation of §2.1 in the alphabets of
sizes c and r, the RSK correspondence for matrices, under which the column indices of A are the
entries of the first tableau and the row indices those of the second, and the reflection
`(i, j) ↦ (r − 1 − i, c − 1 − j)`. This composite is Stanley's reverse RSK. Deduce the trace
generating function for every commutative ring R, in `R[q]⟦x⟧`:

```text
(Σ_n Σ_(a ≤ n) N_(r,c)(a, n) q^a x^n) · ∏_(i<r) ∏_(j<c) (1 − q x^(i+j+1)) = 1,
```

where `N_(r,c)(a, n)` is the number of plane partitions with at most r rows, at most c columns,
trace a and size n. It holds for all r, c, including `r = 0` or `c = 0`, where both sides are 1.
Deduce the generating function for at most r rows and MacMahon's generating function in `R⟦x⟧`,
degree by degree: for every N, the truncation below degree `N + 1` of

```text
(Σ_n #{π | numRows π ≤ r, |π| = n} x^n) · ∏_(i<N) (1 − x^(i+1))^(min(i+1, r))   and
(Σ_n #{π | |π| = n} x^n) · ∏_(i<N) (1 − x^(i+1))^(i+1)
```

is 1. A plane partition of size n has at most n rows and n columns, so the coefficient of `x^n`
of the bounded series stabilizes once `c ≥ n`, and then once `r ≥ n`.

*Source:* EC2 Theorem 7.20.1 (2nd ed. p. 402), Corollaries 7.20.2 and 7.20.3; Bender–Knuth (1972);
Gansner (1981), for the trace; Aigner, p. 377; Andrews, §11.2; Axiom
`PlanePartition/GeneratingFunction.lean`, `PlanePartition/RowColumnBound.lean`.

*Needs:* §§1.1, 2.1–2.2; SchurWeyl §7.2 for RSK of matrices of natural numbers with its shape and
weight identities; Tau Ceti `TauCeti.robinsonSchenstedKnuthEquiv`; Mathlib `PowerSeries`,
`PowerSeries.trunc`, `Polynomial`.

**Checks.**

- `r = c = 1`: a plane partition is a single entry m with trace and size m, and the series is
  `1/(1 − q x)`.
- `r = 1`, `c = 2`: the pairs `m₀ ≥ m₁` have trace `m₀` and size `m₀ + m₁`, and the series is
  `1/((1 − q x)(1 − q x²))`, the pair being `(qx)^(m₀−m₁) (qx²)^(m₁)`. Exponents `i + j` instead of
  `i + j + 1` would give the factor `1 − q`, making the constant coefficient of the left side
  `1 − q` instead of 1.
- The numbers of plane partitions of `n = 0, …, 6` are 1, 1, 3, 6, 13, 24, 48; with at most two
  rows they are 1, 1, 3, 5, 10, 16, 29.
- With at most three rows and three columns the counts for `n = 0, …, 6` are
  1, 1, 3, 6, 11, 18, 32; the first deviation from all plane partitions is at `n = 4`, where `1111`
  and `1/1/1/1` are excluded.
- `r = 1`: the exponent `min(i + 1, 1) = 1` gives the partition generating function,
  coefficients 1, 1, 2, 3, 5; the exponent `i + 1` would give 1, 1, 3.

### 2.4 Symmetric plane partitions

Prove that for every natural number r there is an equivalence from the symmetric plane
partitions with at most r rows onto the symmetric finitely supported matrices
`A : Fin r × Fin r →₀ ℕ` (`A(i, j) = A(j, i)`), with trace and size as in §2.3; one route restricts
the composite of §2.3 at `c = r`, using that the merge is symmetric exactly when `P = Q` (§2.2) and
that RSK of a matrix is a pair of equal tableaux exactly when the matrix is symmetric. Deduce in
`R[q]⟦x⟧`:

```text
(Σ_n Σ_(a ≤ n) S_r(a, n) q^a x^n) · ∏_(i<r) (1 − q x^(2i+1)) · ∏_(i<j<r) (1 − q² x^(2(i+j+1))) = 1,
```

with `S_r(a, n)` the number of symmetric plane partitions with at most r rows, trace a and size n,
and in `R⟦x⟧`: for every N, the truncation below degree `N + 1` of

```text
(Σ_n #{π symmetric | |π| = n} x^n) · ∏_(i<N) (1 − x^(2i+1)) (1 − x^(2i+2))^(⌊(i+1)/2⌋)
```

is 1.

*Source:* EC2 Theorem 7.20.4, Corollary 7.20.5; Macdonald I.5, Examples (symmetric plane
partitions); Bressoud, Chapter 4; Axiom `PlanePartition/Symmetric.lean`,
`PlanePartition/GeneratingFunction.lean`.

*Needs:* §§2.2–2.3; SchurWeyl §7.2 for `RSK(Aᵀ) = (Q(A), P(A))`.

**Checks.**

- `r = 1`: the symmetric plane partitions with one row are the single entries, and the series is
  `1/(1 − q x)`.
- The numbers of symmetric plane partitions of `n = 0, …, 8` are 1, 1, 1, 2, 3, 4, 6, 8, 12. Those
  of size 4 are `4`, `21/1` and `11/11`; `2/2` and `31` are not symmetric.
- `r = 2`, trace 2 and size 4: the two symmetric plane partitions `21/1` (factors `q x · q x³`) and
  `11/11` (factor `q² x⁴`).

### Examples

The plane partition `21/1` has diagonal `(2, 0)`, so it is `merge ν P Q` with ν = (2). It is
symmetric, so `P = Q`, and its size `4 = |P| + |Q| + 2` forces `P = Q` to be the row `10`. Indeed
the formula of §2.2 gives the entry 2 at `(0, 0)` (both columns), 1 at `(0, 1)` and `(1, 0)` (only
column 0, where `P(0, 0) = 1 ≥ 1`) and 0 at `(1, 1)`; it has `P(0, 0) + 1 = 2` columns.

### Dependencies

§2.1 uses Mathlib and Tau Ceti only; §2.2 uses §§1.1–1.2 and 2.1 and PartitionFunctionAsymptotics
§2.2; §§2.3–2.4 use RSK from SchurWeyl §7.2.

## Layer 3: reverse plane partitions and the Hillman–Grassl correspondence

### 3.1 Reverse plane partitions

Define `ReversePlanePartition μ` for a Young diagram μ: a function `entry : ℕ → ℕ → ℕ` vanishing
off μ and weakly increasing along the rows and down the columns of μ, mirroring Mathlib's
`SemistandardYoungTableau`, with coercion and extensionality; its size is the sum of its entries.
Call it positive when every entry on μ is at least 1. Prove that for every n the reverse plane
partitions of shape μ and size n form a finite type. Construct the shift, adding 1 on every cell,
an equivalence from the reverse plane partitions of shape μ onto the positive ones that adds
`|μ|` to the size. Construct the transpose, an equivalence from the reverse plane partitions of
shape μ onto those of shape `μᵗ` preserving size. Construct the subtraction of the row index, an
equivalence from `SemistandardYoungTableau μ` onto the reverse plane partitions of shape μ with
`T(i, j) = π(i, j) + i` on the cells and `|T| = |π| + n(μ)`, and deduce that for every n the
semistandard tableaux of shape μ and size n form a finite type.

*Source:* EC2 §7.22, pp. 379–380; Morales–Pak–Panova (2018), §§1.4 and 2.2; Axiom
`PlanePartition/ReversePlanePartition.lean`.

*Needs:* Mathlib `YoungDiagram`, `SemistandardYoungTableau`, `Nat.card`.

**Checks.**

- μ = (2, 1): the reverse plane partitions of size 1 are `01/0` and `00/1`. The filling `10/0`
  decreases along the row; counting it would give three.
- The semistandard tableau `00/1` of shape (2, 1) corresponds to `00/0`: `1 = 0 + n((2, 1))`.
  The identity map is not a bijection between the two: the reverse plane partition `00/0` is not
  a semistandard tableau, its first column not being strictly increasing.
- The positive reverse plane partitions of shape (1) and size m are the single entry m for
  `m ≥ 1`, and none for `m = 0`.

### 3.2 The Hillman–Grassl correspondence

For a reverse plane partition π of shape μ define the Hillman–Grassl map
`hillmanGrassl π : μ.cells → ℕ` by the following algorithm, which repeats a step while π has a
positive entry.

1. *Start.* Let `j₀` be the leftmost column of μ containing a positive entry, and start at the
   bottom cell `(colLen j₀ − 1, j₀)` of that column, which carries the largest entry of the column.
2. *Path.* From the current cell `(i, j)`: if `i > 0` and `π(i − 1, j) = π(i, j)`, move up to
   `(i − 1, j)`; otherwise, if `(i, j + 1) ∈ μ`, move right to `(i, j + 1)`; otherwise stop. The
   path ends at the last cell `(i₁, μ.rowLen i₁ − 1)` of some row `i₁`.
3. *Step.* Decrease by 1 every entry on the path, and record the cell `(i₁, j₀)`: the row where the
   path ends and the column where it starts.

`hillmanGrassl π u` is the number of times u is recorded. Prove:

- each step leaves a reverse plane partition of shape μ, the path has exactly
  `hookLength μ (i₁, j₀)` cells, so the size drops by that hook length and the algorithm stops
  after at most `|π|` steps;
- the recorded cells come in order of weakly increasing column and, within a column, weakly
  decreasing row;
- the size identity `|π| = Σ_u hillmanGrassl π u · hookLength μ u`;
- `hillmanGrassl` is a bijection from the reverse plane partitions of shape μ onto `μ.cells → ℕ`,
  with the following inverse. Starting from the zero filling, insert the cells u of μ, each
  `a(u)` times, columns from right to left and, within a column, from top to bottom. To insert
  `u = (r, j₀)`: start at the last cell `(r, μ.rowLen r − 1)` of row r; from `(i, j)`, if
  `(i + 1, j) ∈ μ` and the entry there equals the entry at `(i, j)`, move down; otherwise, if
  `j > j₀`, move left; otherwise stop. The reverse path ends at the bottom cell of column `j₀`;
  increase by 1 every entry on it.

*Suggested form:* `Suggested.lean` gives the paths (`hgPath`, `hgStart`, `hgRecord`,
`hillmanGrassl`) and the inverse as a filling (`hgRevPath`, `hgInsert`, `hgInsertionOrder`,
`hillmanGrasslInv`), with the theorems `hillmanGrassl_bijective`,
`hillmanGrasslInv_hillmanGrassl` and `exists_entry_eq_hillmanGrasslInv`.

*Orientation.* Steps 1–3 are the construction of EC2, with no transposition. EC2 starts the path at
the bottom of the leftmost occupied column, prefers a step north when the entry above is equal and
positive, and otherwise steps east; a path that starts in column b and ends in row a is recorded at
`(a, b)`, and the size drops by the hook length of `(a, b)`. With cells numbered from 0 this is the
recorded cell `(i₁, j₀) = (a − 1, b − 1)`. The word "positive" is automatic: the start is positive,
a step north keeps the entry and a step east does not decrease it, so every entry on the path is
positive. Morales, Pak and Panova draw the same paths and give the inverse with the order of
insertion above. The transposed construction, which starts at the right end of the highest occupied
row, prefers steps west and records the column where the path ends and the row where it starts, is
the one above applied to the transpose `πᵗ` of shape `μᵗ`; it uses other paths, records cells in
another order, and is not the one meant here.

*Source:* Hillman–Grassl (1976); EC2 Theorem 7.22.1 and the construction after it (2nd ed.
pp. 416–417); Morales–Pak–Panova (2018), §5.1 (Definitions 5.1 and 5.3); Sagan, §4.2 (Lemma 4.2.4:
the reverse path reaches the bottom of its column); Gansner (1981). Axiom has no formalization of
the bijection (see Provenance).

*Needs:* §3.1; Tau Ceti `YoungDiagram.hookLength`, `YoungDiagram.card_hook`; Mathlib
`List.find?`, `List.count`, `List.mergeSort`.

**Checks.**

- μ = (2, 1) (hook lengths 3, 1, 1): the filling `11/1` has one path, `(1,0) → (0,0) → (0,1)`, of
  three cells, recording `(0, 0)`: `a = δ_(0,0)` and `3 = 3`. The filling `01/1` records `(1, 0)`
  and then `(0, 1)`; `00/2` records `(1, 0)` twice; `02/0` records `(0, 1)` twice.
- μ = (1, 1) (hook lengths 2, 1): `1/2` records `(1, 0)` (the entry above differs, so the path is
  the single cell) and then, from `1/1`, `(0, 0)` (path `(1,0) → (0,0)`); size `3 = 1 + 2`.
  Inserting `(0, 0)` and then `(1, 0)` into the zero filling rebuilds `1/2`. Inserting them in
  the other order fails: after `(1, 0)` the filling is `0/1`, and the reverse path from `(0, 0)`
  cannot move down (the entries 0 and 1 differ) nor left, so it stops above the bottom of the
  column.
- μ = (3, 3, 1) (hook lengths `5 3 2 / 4 2 1 / 1`): the filling `012 / 113 / 2` of size 10 records
  `(2, 0), (0, 0), (1, 2), (1, 2), (0, 2)`, in this order, and `1 + 5 + 1 + 1 + 2 = 10`.
- The orientation on this filling. The first path is the single cell `(2, 0)`: the entry above, 1,
  differs from 2, and there is no cell to the right. It leaves `012 / 113 / 1`, whose path is
  `(2,0) → (1,0) → (1,1) → (0,1) → (0,2)`, north, east, north, east; it starts in column 0 and ends
  in row 0, so it is recorded at `(0, 0)`, which is `(a, b) = (1, 1)` in EC2's numbering, and it has
  `5 = h(0, 0)` cells. The transposed construction starts instead at `(0, 2)`, the right end of the
  first row: the entry to its left, 1, differs from 2, so it goes south to `(1, 2)` and stops there,
  recording column 2 and row 0, the cell `(0, 2)`, first.

### 3.3 Hook generating functions

Prove for every Young diagram μ, the empty one included, and every commutative ring R, in `R⟦q⟧`:

```text
(Σ_n #{π : ReversePlanePartition μ | |π| = n} q^n) · ∏_(u ∈ μ) (1 − q^(h(u))) = 1,
(Σ_n #{π positive | |π| = n} q^n) · ∏_(u ∈ μ) (1 − q^(h(u))) = q^(|μ|),
```

the first from §3.2, since `a ↦ Σ_u a(u) h(u)` has generating function `∏_u (1 − q^(h(u)))⁻¹`, and
the second from the first through the shift of §3.1: adding one to every cell multiplies the series
by `q^(|μ|)`.

Stanley derives these products from the stable principal specialization of `s_μ`; the route here is
bijective. The generating function of semistandard tableaux of shape μ by entry sum,
`q^(n(μ)) / ∏_(u ∈ μ) (1 − q^(h(u)))`, is the value `ps_q(s_μ)` of SymmetricFunctions §3.3, and
is not restated here; through the bijection of §3.1 it is equivalent to the second identity above.

*Source:* EC2 Theorem 7.22.1, (7.112) (2nd ed. p. 416); Hillman–Grassl (1976); Morales–Pak–Panova
(2018), (1.5); Axiom `PlanePartition/ReversePlanePartition.lean`
(`weakRPPGenFun_mul_prod_one_sub_X_pow_hookLength`, `rppGenFun_mul_prod_one_sub_X_pow_hookLength`).

*Needs:* §§3.1–3.2; Tau Ceti `YoungDiagram.hookLength`; Mathlib `PowerSeries`.

**Checks.**

- μ = ∅: the zero filling is the only reverse plane partition, of size 0, and it is positive; both
  series are 1, both products are empty, and `q^(|μ|) = 1`.
- μ = (1): every `m ≥ 0` is a reverse plane partition, and `(Σ q^m)(1 − q) = 1`.
- μ = (2, 1): the coefficients of `1/((1 − q³)(1 − q)²)` are 1, 2, 3, 5, 7, 9, matching the two
  reverse plane partitions of size 1 found in §3.1.
- μ = (1, 1) (hook lengths 2, 1): the positive columns `a / b` with `1 ≤ a ≤ b` have generating
  function `q²/((1 − q)(1 − q²))`, so the second identity holds with `q^(|μ|) = q²`.

### Examples

For μ = (2, 2) (hook lengths 3, 2, 2, 1) the reverse plane partitions are counted by
`1/((1 − q)(1 − q²)²(1 − q³))`, with coefficients 1, 1, 3, 4, 7, 9, 14. The three of size 2 are
`00/02`, `00/11` and `01/01`. Under the Hillman–Grassl map, `00/11` records `(1, 0)` (path
`(1,0) → (1,1)`, hook length 2), `01/01` records `(0, 1)` (path `(1,1) → (0,1)`, hook length 2), and
`00/02` records `(1, 1)` twice (hook length 1): the three functions `a` with
`Σ_u a(u) h(u) = 2`.

### Dependencies

§3.1 uses Mathlib only; §3.2 uses §3.1 and Tau Ceti's hook lengths; §3.3 uses §§3.1–3.2. Layer 3
uses neither Layer 1 nor Layer 2.

## Downstream consumers

TableauEnumeration compares its reverse skew tableaux with the reverse semistandard tableaux of
§2.1.

## Scope and ownership

This roadmap owns: the plane partition carrier with its statistics, transpose, symmetric plane
partitions and finiteness (§1.1); solid diagrams, the lattice of plane partitions, the action of the
permutations of the three coordinates and row conjugation (§1.2); plane partitions in a box, their
comparison with antitone maps on a finite rectangle, the complement and the symmetries of the box
polynomial (§1.3); MacMahon's formula on these arrays (§1.4); the correspondence with the lozenge
tilings of a hexagon and their number (§1.5); reverse semistandard tableaux with complementation
(§2.1); the merge bijection (§2.2); the trace generating functions of plane partitions with bounded
rows and columns, the generating functions with bounded rows and of all plane partitions (§2.3) and
of symmetric plane partitions (§2.4); reverse plane partitions (§3.1); the Hillman–Grassl
correspondence (§3.2); the hook generating functions of reverse plane partitions (§3.3).

Left to named roadmaps: MacMahon's formula for antitone maps `Fin a × Fin b → Fin (c + 1)` and their
bijection with the tableaux of a rectangle belong to SymmetricFunctions §3.5, the hook-content
formula to its §3.2, the stable principal specialization of Schur functions, with the generating
function of semistandard tableaux of a given shape, to its §3.3, the content polynomial to its §3.6
and the major index of standard tableaux to its §5.3; the hook-length formula is Tau Ceti's
`TauCeti.standardCount_mul_prod_hookLength`; reverse semistandard skew tableaux belong to
TableauEnumeration; Schur functions, skew tableaux and RSK belong to RepresentationTheory/SchurWeyl
Layer 7 and Tau Ceti; the diagram with prescribed Frobenius coordinates and the equivalence between
diagrams and pairs of finite sets of naturals of equal cardinality belong to
PartitionFunctionAsymptotics §2.2, of which §2.2 here states only the form for sorted lists;
`(P, γ)`-partitions, of which reverse plane partitions are the case of the
cell poset of a diagram, belong to SymmetricFunctions §5.2; the triangular lattice, tilings
of general regions, height functions, Kasteleyn determinants and random tilings belong to
DimerModelsAndLozengeTilings.

Outside this roadmap: Gansner's refinement of the Hillman–Grassl correspondence by the traces of all
diagonals and its relations to RSK and jeu de taquin; symmetry classes of plane partitions other
than the symmetric ones; shifted and strict plane partitions; plane partitions of higher dimension;
asymptotics of the plane partition numbers.

## Exact supplier contracts

### From Mathlib

- **Finitely supported functions and orders.** `Finsupp`, `Finsupp.onFinset`,
  `Finsupp.equivMapDomain`, `Antitone`, the product order on `Prod`, `IsLowerSet`, `OrderIso`,
  `DistribLattice`, `List.SortedGT`, `List.find?`, `List.count`, `List.mergeSort`.
- **Diagrams and tableaux.** `YoungDiagram` with `rowLen`, `colLen`, `transpose`, `card`,
  `YoungDiagram.decidableMem`; `SemistandardYoungTableau`; `Nat.Partition`.
- **Power series.** `PowerSeries`, `PowerSeries.mk`, `PowerSeries.X`, `PowerSeries.C`,
  `PowerSeries.trunc`; `Polynomial`; `MvPolynomial.aeval`.
- **Counting.** `Nat.card`, `Finite`, `Fintype`, `Equiv`, `Equiv.Perm`, `MulAction`.

Mathlib has no plane partitions, reverse plane partitions or reverse tableaux.

### From Tau Ceti

- **Tableaux and Schur polynomials.** `TauCeti.BoundedSSYT` (`Combinatorics/Young/
  SemistandardTableau.lean`); `TauCeti.diagramSchurPoly`, `TauCeti.diagramSchurPoly_eq_sum`
  (`RingTheory/MvPolynomial/Symmetric/Schur/Basic.lean`), `TauCeti.isSymmetric_diagramSchurPoly`
  (`Schur/Symmetric.lean`).
- **Hooks and Frobenius coordinates.** `YoungDiagram.hookLength`, `YoungDiagram.card_hook`
  (`Combinatorics/Young/HookLength/Basic.lean`); `YoungDiagram.frobeniusCoordinates`,
  `YoungDiagram.frobeniusCoordinates_injective`, `YoungDiagram.mk_mem_iff_of_le`,
  `YoungDiagram.mk_mem_iff_of_ge` (`Combinatorics/Young/FrobeniusCoordinates.lean`);
  `YoungDiagram.durfeeSize` (`Combinatorics/Young/Durfee.lean`).
- **RSK.** `TauCeti.robinsonSchenstedKnuthEquiv`, the RSK correspondence from two-line arrays onto
  pairs of semistandard tableaux of a common shape (`Combinatorics/Young/KnuthCorrespondence.lean`).
- **Lozenge tilings.** `TauCeti.TriEdge`, `TauCeti.TriFace`
  (`Combinatorics/Tiling/Lozenge/Lattice.lean`), `TauCeti.facesOf`
  (`Combinatorics/Tiling/Lozenge/Region/Basic.lean`), `TauCeti.IsTiling`
  (`Combinatorics/Tiling/Lozenge/Tiling.lean`).

### From TauCetiRoadmap.PartitionFunctionAsymptotics

Section 2.2 supplies, for every pair `(A, B)` of finite sets of naturals with `#A = #B`, the diagram
with arms A and legs B (`YoungDiagram.exists_frobenius_eq`), the equivalence between diagrams and
such pairs, and the bridge from the two sets to the decreasing sequences of arm and leg lengths of
the diagonal cells.

### From TauCetiRoadmap.SymmetricFunctions

Section 3.5 supplies MacMahon's box formula in `ℤ[q]` for the antitone maps
`Fin a × Fin b → Fin (c + 1)`, with both products multiplied out and all sides allowed to be zero.

### From TauCetiRoadmap.DimerModelsAndLozengeTilings

Section 1.1 supplies the triangular lattice with its edges and faces, §1.3 the region `Faces(V)` of
a set of vertices, and §1.4 tilings as sets of inner edges and the two tilings of the unit hexagon.

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.2 supplies RSK for matrices of natural numbers, with inverse, shape and weight
identities (the entries of the insertion tableau are the column indices and those of the
recording tableau the row indices, with multiplicity), and `RSK(Aᵀ) = (Q(A), P(A))`, so that RSK
of A is a pair of equal tableaux exactly when A is symmetric.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the
corresponding book statements can be read. It is a reading aid: Axiom's definitions are not
prescriptive, and several differ from this roadmap's conventions (generating functions as
`HasSum` over ℚ there, cleared identities over every commutative ring here; reverse tableaux with
entries shifted by one; Stanley's merged partitions and reverse RSK there, Frobenius coordinates
and complemented RSK here). Axiom has no formalization of the Hillman–Grassl bijection of §3.2,
nor of §1.2's lattice, coordinate permutations and row conjugation, §1.3's box complement and box
model or §1.5's tilings; it proves Theorem 7.22.1 through semistandard tableaux and the stable
principal specialization of Schur functions.

| Section | Axiom files (`EnumerativeCombinatorics/…`) |
|---|---|
| 1.1 | `Definitions.lean` (`PlanePartition`, `size`, `trace`, `shape`, `numRows`, `numCols`, `IsSymmetric`), `PlanePartition/Basic.lean` (`maxPart`) |
| 1.2 | `Definitions.lean` (`PlanePartition.diagram`) |
| 1.3 | `Definitions.lean` (`box`), `PlanePartition/MacMahonBox.lean` (`PlanePartition.diagram_subset_box_iff`) |
| 1.4 | `PlanePartition/MacMahonBox.lean` (`sum_size_subset_box`) |
| 1.5 | none |
| 2.1 | `PlanePartition/HookContent.lean` (`coeff_principalSpecializationFin_schurFun`), `PlanePartition/ReverseTableauPair.lean` (`SkewReverseTableau`) |
| 2.2 | `PlanePartition/ReverseTableauPair.lean` (`mergePartition`, `piPQ`, `piPrime`, `piPrime_bijOn`, the (7.98) lemmas, `isSymmetric_iff_of_toFinsupp_eq_piPrime`) |
| 2.3 | `PlanePartition/GeneratingFunction.lean` (`rskReverse_eq_map_rsk_mapDomain`, `hasSum_trace_size_planePartitionsRC`, `hasSum_size_planePartitionsR`, `hasSum_size_planePartition`), `PlanePartition/RowColumnBound.lean` |
| 2.4 | `PlanePartition/Symmetric.lean`, `PlanePartition/GeneratingFunction.lean` (`rskReverse_transposeMat`, `hasSum_trace_size_symmPlanePartitionsR`, `hasSum_size_isSymmetric_planePartition`) |
| 3.1 | `Definitions.lean` (`WeakRPP`), `PlanePartition/ReversePlanePartition.lean` (`ssytEquivWeakRPP`, `WeakRPP.addOne`) |
| 3.2 | none |
| 3.3 | `PlanePartition/ReversePlanePartition.lean` (`weakRPPGenFun_mul_prod_one_sub_X_pow_hookLength`, `rppGenFun_mul_prod_one_sub_X_pow_hookLength`) |

## References

EC2 is Stanley's second volume. Its theorem, equation and page numbers are those of the first
edition of 1999; a page of the second edition of 2023 is added where it is marked `2nd ed.`.

- R. P. Stanley, *Enumerative Combinatorics*, vol. 2, Cambridge University Press, 1999; 2nd ed.,
  2023. §7.20 (Theorem 7.20.1, Corollaries 7.20.2, 7.20.3, Theorem 7.20.4, Corollary 7.20.5), §7.21
  (the box lemma of p. 372, the note after Theorem 7.21.2, Theorem 7.21.7), §7.22 (Theorem 7.22.1);
  §7.10 for reverse semistandard tableaux.
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007. P. 377.
- G. E. Andrews, *The Theory of Partitions*, Encyclopedia of Mathematics and its Applications 2,
  Addison–Wesley, 1976; reissued by Cambridge University Press, 1998. Chapter 11, §11.2.
- E. A. Bender and D. E. Knuth, *Enumeration of plane partitions*, J. Combin. Theory Ser. A 13
  (1972), 40–54.
- D. M. Bressoud, *Proofs and Confirmations: The Story of the Alternating Sign Matrix Conjecture*,
  Cambridge University Press, 1999. Chapters 3 and 4.
- E. R. Gansner, *The Hillman–Grassl correspondence and the enumeration of reverse plane
  partitions*, J. Combin. Theory Ser. A 30 (1981), 71–89.
- A. P. Hillman and R. M. Grassl, *Reverse plane partitions and tableau hook numbers*, J.
  Combin. Theory Ser. A 21 (1976), 216–221.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press,
  1995, Chapter I, §1 (Frobenius notation) and §5, Examples (plane partitions).
- P. A. MacMahon, *Combinatory Analysis*, vol. 2, Cambridge University Press, 1916.
- A. H. Morales, I. Pak and G. Panova, *Hook formulas for skew shapes I. q-analogues and
  bijections*, J. Combin. Theory Ser. A 154 (2018), 350–405, arXiv:1512.08348. §§1.4, 2.2 and 5.1.
- J. Propp, *Enumeration of tilings*, in: M. Bóna (ed.), *Handbook of Enumerative Combinatorics*,
  CRC Press, 2015. P. 545 (in the author's version of 11 August 2014, the count is displayed on
  p. 3 and the bijection is on p. 4).
- B. E. Sagan, *The Symmetric Group*, 2nd ed., Graduate Texts in Mathematics 203, Springer, 2001.
  §4.2.
- R. P. Stanley's *Enumerative Combinatorics* formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
