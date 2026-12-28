# Roadmap: Real algebraic geometry, part II — cell descriptions by indexed roots

**Summary.** RealAlgebraicGeometry constructs, over a connected base `S ⊆ ℝⁿ` on which a
projection set is invariant, a common stack of continuous root functions `θ₀ < ⋯ < θₖ₋₁` for a
finite family of polynomials, and proves that its sections and sectors are connected and
sign-invariant for every member, and semialgebraic when `S` is. This roadmap describes those
cells through the individual members of the family, by **indexed root expressions**: the `b`-th
distinct real root, in increasing order, of one member. Its headline results are:

* for each member `p` and each index `b`, the `b`-th distinct real root of `p` is the same
  section of the stack at every point of the base;
* each section is cut out by one member and a root count; each sector is the set where no
  member vanishes at the height and every member has a prescribed number of distinct roots
  below it; a bounded sector is the open region between two indexed root expressions; and away
  from its roots, the sign of each member is the sign of its leading coefficient times `-1`
  raised to the number of its roots above the height, counted with multiplicity;
* the cell of the stack containing a point `(x, t)` is determined by the fiber over `x` alone;
* order and equality between indexed root expressions at one point of the base hold at every
  point, so a region between two indexed root expressions is a fixed union of cells, and a
  covering of one fiber by such regions lifts to a covering of the cylinder.

These are the statements needed to validate a cylindrical cell over a delineated base cell,
given by indexed root expressions of the input polynomials, and to lift a covering of a
sample fiber to the cylinder. The roadmap builds on RealAlgebraicGeometry: its Layer 5 (Collins
delineability and stacks) supplies the delineations of Layer 1 here, and its Layers 7 and 8
(McCallum and Lazard) supply those of Layer 2. Layer 1 works with an arbitrary delineation and
with the Collins projection; Layer 2 states the descriptions for McCallum's lifting over a
preconnected order-invariant analytic submanifold and for Lazard delineations, which exist over a
preconnected analytic submanifold on which the Lazard projection of an irreducible basis is
valuation-invariant.

## Conventions

Use the vocabulary of RealAlgebraicGeometry and its Tau Ceti implementation:
`TauCeti.Delineation P` for a family `P : ι → X → ℝ[X]` over a topological space `X`, with
fields `count`, `root`, `multiplicity`; `TauCeti.sectionSet` and `TauCeti.sectorSet` for the
cells of a stack in `X × ℝ`, sector `j` being the points above exactly the first `j` sections;
`TauCeti.cylinder` and `TauCeti.stackCells` for their ambient images, with the distinguished
coordinate first; and `TauCeti.LazardDelineation F S`.

Root counts count **distinct** real roots. The distinct real roots of `p : ℝ[X]` are
`p.roots.toFinset`; the zero polynomial has none. For `b : Fin m` and
`h : #p.roots.toFinset = m`, the indexed root expression `root(p, b)` is
`p.roots.toFinset.orderEmbOfFin h b`, indexed from `0`. Use `Finset.orderEmbOfFin` directly; do
not introduce a second enumeration of roots. Where a statement attaches a count to an index
`b : Fin m`, the count is `b.val`. When an index is a natural number `a` certified at one point,
the statement proves `a < m` at every point of the base and passes that proof to
`orderEmbOfFin`.

A **nullified** member is one whose fiber is the zero polynomial; it vanishes at every height.
Statements about a member at a height use membership in `p.roots.toFinset`, never `p.IsRoot`,
so that a nullified member imposes no condition. "Every member vanishes at `t`" and "`t` is a
root of a member" mean membership of `t` in the member's `roots.toFinset`.

A sign is a `SignType`. For every `p : ℝ[X]` and `t ∉ p.roots.toFinset` (for `p = 0` both
sides are zero),

```
sign (p.eval t) = sign p.leadingCoeff * (-1 : SignType) ^ m,
m = Σ r ∈ p.roots.toFinset with t < r, p.rootMultiplicity r.
```

## Layer 1: Indexed roots over a delineation

Dependencies: §§1.1–1.4 use RealAlgebraicGeometry Layer 5.

### 1.1 Root positions of a member

For a delineation `D` of `P` and a member `k`, define `rootIndices D k : Finset (Fin D.count)`,
the positions `i` with `0 < D.multiplicity k i`, and `rootOrderEmb D k`, its increasing
enumeration `Fin #(rootIndices D k) ↪o Fin D.count`. Prove, for every `x : X`:

* the distinct real roots of `P k x` are the image of `rootIndices D k` under
  `fun i ↦ D.root i x`, so `#(P k x).roots.toFinset = #(rootIndices D k)`
  (`card_roots_toFinset`);
* `root(P k x, b) = D.root (rootOrderEmb D k b) x` for every `b : Fin #(rootIndices D k)`
  (`orderEmbOfFin_roots`);
* for `a : ℕ`, `t ∈ (P k x).roots.toFinset` with exactly `a` distinct roots of `P k x` below
  it if and only if there is `ha : a < #(rootIndices D k)` with
  `t = D.root (rootOrderEmb D k ⟨a, ha⟩) x`.

No hypothesis that `P k` is nonzero is imposed. The position of the `b`-th root of a member
does not depend on the base point.

*Needs:* RealAlgebraicGeometry Layer 5; Mathlib `Finset.orderEmbOfFin`.

Checks: for the family `(X² - y, X)` over `y ∈ (0, ∞)` the stack is `-√y < 0 < √y`, the root
positions of `X² - y` are `{0, 2}` and those of `X` are `{1}`. Over a nonempty base, a
nullified member has `rootIndices` empty.

### 1.2 Sections, sectors and signs from individual members

Let `D` be a delineation of `P` over `X`. Prove, for every `x : X` and `t : ℝ`:

* **Sections.** If `i = rootOrderEmb D k b`, then `(x, t) ∈ sectionSet D.root i` if and only
  if `t ∈ (P k x).roots.toFinset` and exactly `b.val` distinct roots of `P k x` are below `t`.
  Every section is of this form for some `k` and `b`.
* **Sectors.** `(x, t) ∈ sectorSet D.root j` if and only if for every member `k`,
  `t ∉ (P k x).roots.toFinset` and the number of distinct roots of `P k x` below `t` equals
  `#{i ∈ rootIndices D k | i.castSucc < j}` (`mem_sectorSet_iff`). This includes the empty
  family, which forces `D.count = 0`, and members sharing roots.
* **Sectors by indexed root expressions.** For `i₋, i₊ : Fin D.count` with `i₋.succ = j` and
  `i₊.castSucc = j`, and `i₋ = rootOrderEmb D k₁ b₁`, `i₊ = rootOrderEmb D k₂ b₂`, sector `j`
  is `{(x, t) | root(P k₁ x, b₁) < t ∧ t < root(P k₂ x, b₂)}`. The sector `0` (when
  `D.count > 0`) is `{(x, t) | t < root(P k₂ x, b₂)}`, the sector `Fin.last D.count` (when
  `D.count > 0`) is `{(x, t) | root(P k₁ x, b₁) < t}`, and for `D.count = 0` the sole sector is
  the cylinder. These are the bounds by indexed root expressions of a locally cylindrical cell
  (Ábrahám–Davenport–England–Kremer, Definition 6).
* **Signs.** Prove the sign formula of the Conventions for every `p : ℝ[X]` and
  `t ∉ p.roots.toFinset`, by splitting off the real linear factors with multiplicity and
  using the intermediate value theorem and the sign at `+∞` for the quotient, which has no real
  root. For a delineation, deduce: on sector `j` every member has sign
  `sign (P k x).leadingCoeff * (-1) ^ Σ {i | j ≤ i.castSucc}, D.multiplicity k i`
  (`sign_eval_of_mem_sectorSet`); on section `i` it has sign zero when `i ∈ rootIndices D k`,
  and otherwise the same formula with the sum over `{i' | i < i'}`. A non-nullified member
  vanishes on section `i` exactly when `i ∈ rootIndices D k`; a nullified member has leading
  coefficient zero, so the formulas give it sign zero on every cell.

State the section and sector descriptions also for the ambient cells
`cylinder S '' sectionSet D.root i` and `cylinder S '' sectorSet D.root j` over `S ⊆ ℝⁿ`.

*Needs:* §1.1; Mathlib `Polynomial.roots`, `Polynomial.rootMultiplicity`,
`Polynomial.mul_div_eq_iff_isRoot`, `intermediate_value_Icc`; Tau Ceti
`TauCeti.mem_sectorSet_iff_of_monotone`, `TauCeti.mem_sectionSet_iff_mem_image_card_lt`,
`TauCeti.mem_sectorSet_iff_notMem_image_card_lt`, `TauCeti.cylinder`.

Checks: in the example of §1.1, the sector `-√y < t < 0` is described by the counts `(1, 0)` of
roots of `(X² - y, X)` below `t`, with both evaluations nonzero; there `t² - y < 0`, matching
`sign 1 * (-1) ^ 1`. For `p = X²` and `t < 0` the exponent is `2` and the sign is positive. For
the family `(X, X²)` the single section `s = 0` is `root(X, 0)` and `root(X², 0)`, and the point
`(x, 0)` lies in neither sector.

### 1.3 The cell of a point

Let `D` be a delineation of `P` over `X`, `x : X` and `t : ℝ`. Prove:

* If `t ∈ (P k x).roots.toFinset` with exactly `a` distinct roots of `P k x` below it, then
  `a < #(P k y).roots.toFinset` for every `y`, and the cell of the stack containing `(x, t)` is
  the section `{(y, s) | s = root(P k y, ⟨a, _⟩)}`. Any other member `k'` with `t` its `a'`-th
  root gives the same section.
* Otherwise, let `t⁻` be the largest distinct root below `t` of any member at `x`, if any, and
  `t⁺` the smallest above, if any. For any member `k₁` and `a₁ : ℕ` with `t⁻` the `a₁`-th
  distinct root of `P k₁ x`, and any `k₂`, `a₂` with `t⁺` the `a₂`-th distinct root of
  `P k₂ x`, the cell containing `(x, t)` is
  `{(y, s) | root(P k₁ y, a₁) < s ∧ s < root(P k₂ y, a₂)}`, with a missing bound omitted. When
  no member has a real root at `x` the cell is the whole cylinder.

These are the descriptions of a locally cylindrical cell by indexed root expressions
(Ábrahám–Davenport–England–Kremer, Definition 6). By §1.2 the same cell is the set of `(y, s)` at
which every member has the root data it has at `(x, t)`: `s ∈ (P k y).roots.toFinset` exactly when
`t ∈ (P k x).roots.toFinset`, and `P k y` has as many distinct roots below `s` as `P k x` has
below `t`.

Every input to this description is computed from the fiber over `x`. The resulting set is a
section or sector of `D`, so over a connected `X` it is connected and every member is
sign-invariant on it with the sign given by §1.2. When `P` is the family of fibres
`p.map (MvPolynomial.eval₂Hom φ y)`, `p ∈ F`, of a finite family `F` of polynomials over
`MvPolynomial (Fin n) A` along a ring homomorphism `φ : A →+* ℝ`, over a base `S ⊆ ℝⁿ`, the set
is moreover semialgebraic in ambient form when `S` is semialgebraic; for a family whose
coefficients are not polynomial in the base point it need not be.

Combine this with Collins delineability. For a finite family `F` of polynomials in one
distinguished variable over `MvPolynomial (Fin n) A`, a ring homomorphism `φ : A →+* ℝ`, a
connected `S ⊆ ℝⁿ` on which every element of the Collins projection of `F` is sign-invariant
after evaluation along `φ`, and a point `(x, t)` with `x ∈ S`, prove that the ranks used above
are in range at every point of `S`, that the indexed root expressions are continuous on `S`,
and that the set the description produces, placed in `ℝⁿ⁺¹` by `cylinder S`, is connected,
sign-invariant for every member of `F`, and semialgebraic when `S` is (`collins_cell`, which
describes the set by the root data of the members of `F`). No delineation appears in the
statement.

*Needs:* §1.2; RealAlgebraicGeometry Layer 5; Tau Ceti
`TauCeti.nonempty_delineation_of_signInvariant_collinsProjection`,
`TauCeti.Delineation.isSemialgebraicStack`, `TauCeti.isConnected_sectionSet`,
`TauCeti.isConnected_sectorSet`.

Checks: for the family `(X² - y, X)` over `y ∈ (0, ∞)` and the point `(1, 1/2)`, the cell is
`{(y, s) | 0 < s < √y}`, with lower bound `root(X, 0)` and upper bound `root(X² - y, 1)`; for
the point `(1, 0)` it is the section `s = 0`. For the family `(X, X²)` and the point `(x, 0)`
both labels give the section `s = 0`. The one-member family `X - sin y` over `y ∈ ℝ` has a
delineation whose single section is `s = sin y`, of multiplicity `1`; that section meets the line
`s = 0` in the infinite discrete set `y ∈ πℤ`, so it is not semialgebraic although the base `ℝ`
is, which is why the semialgebraicity clause is stated for polynomial families.

### 1.4 Comparing indexed root expressions across the base

Let `D` be a delineation of `P` over `X`. An indexed root expression of a member is a pair
`(k, b)` with `b : Fin #(rootIndices D k)`, denoting `y ↦ root(P k y, b)`. Prove:

* For two such pairs, if `root(P k y, b) < root(P k' y, b')` at one point `y`, then at every
  point; the same for equality. Both are decided by the positions `rootOrderEmb D k b` and
  `rootOrderEmb D k' b'`.
* Each of the sets `{(y, s) | s = r(y)}`, `{(y, s) | r(y) < s ∧ s < r'(y)}`,
  `{(y, s) | s < r'(y)}` and `{(y, s) | r(y) < s}`, for indexed root expressions `r`, `r'`, is
  the union of an explicit set of sections and sectors of `D`, given by the positions of `r`
  and `r'`. The same holds for the closed and half-open variants.
* **Lifting fiber coverings.** If finitely many such sets cover the fiber `{x} × ℝ` over one
  point `x`, they cover `X × ℝ`. If they are pairwise disjoint on that fiber, they are pairwise
  disjoint on `X × ℝ`.
* **Comparison patterns.** For all `x, y : X` and `s : ℝ` there is `t : ℝ` such that, for every
  indexed root expression `(k, b)`, `t` compares with `root(P k x, b)` (less, equal or greater)
  as `s` compares with `root(P k y, b)` (`exists_forall_compare_eq`). The first bullet is the case
  `s = root(P k' y, b')`, and the lifting statements follow by applying it to a point `(y, s)` of
  the cylinder: the point `(x, t)` lies in exactly the same sets.

*Needs:* §1.2; Tau Ceti `TauCeti.iUnion_sectionSet_union_iUnion_sectorSet`,
`TauCeti.pairwise_disjoint_sectionSet`, `TauCeti.pairwise_disjoint_sectorSet`,
`TauCeti.disjoint_sectionSet_sectorSet`, `TauCeti.fst_image_sectionSet`,
`TauCeti.fst_image_sectorSet`.

Checks: for `(X² - y, X)` over `y ∈ (0, ∞)`, the sets `s < root(X, 0)`, `s = root(X, 0)` and
`root(X, 0) < s` cover the fiber over `y = 1` and are disjoint there, hence on the cylinder; the
set `root(X² - y, 0) < s < root(X² - y, 1)` is the union of two sectors and one section.

## Layer 2: McCallum and Lazard cells

Dependencies: §2.1 uses RealAlgebraicGeometry Layer 7 and §1.3; §2.2 uses RealAlgebraicGeometry
Layer 8 and §§1.1–1.4.

### 2.1 McCallum cells

Let `F` be a finite family with squarefree basis `B` (`F.IsSquarefreeBasis B`), and let `S ⊆ ℝⁿ`
be a preconnected set with `TauCeti.IsAnalyticSubmanifold d S`, on which every element of
`F.mcCallumProjection B` has constant `MvPolynomial.orderAt` and every fiber of every member of
`B` is nonzero. For a point `(x, t)` with `x ∈ S`, form the set of §1.3 from the indexed root
expressions of the members of `B` at `x`. Prove that, placed in `ℝⁿ⁺¹` by `cylinder S`, it is an
analytic submanifold of dimension `d` when it is a section and `d + 1` when it is a sector, and
that every member of `F` has constant ambient order and is sign-invariant on it (`mcCallum_cell`,
which describes the set by the root data of the members of `B`, as in §1.3). The root labels
are members of `B`, not of `F`: a member of `F` may have no root of its own on a section.

*Needs:* §1.3; RealAlgebraicGeometry Layer 7; Tau Ceti
`Finset.IsSquarefreeBasis.exists_delineation_orderAt_eq_of_mcCallumProjection`,
`TauCeti.Delineation.isAnalyticSubmanifold_sectionSet` (its coefficient hypothesis from
`TauCeti.IsAnalyticSubmanifold.analyticOnSubmanifold_coeff_map_eval`),
`TauCeti.isAnalyticSubmanifold_image_cylinder_sectorSet`.

### 2.2 Lazard cells

Let `D` be a Lazard delineation of a family `F` over `S ⊆ ℝⁿ`, and write `L k x` for the Lazard
evaluation of `F k` over `x ∈ S`, the univariate polynomial whose roots `D` enumerates. Prove:

* the root positions of each member `k` (the `i` with `0 < D.multiplicity k i`) and their
  increasing enumeration, and the identity of `root(L k x, b)` with the root function at the
  `b`-th position, as in §1.1;
* the descriptions of sections and sectors of `D` by membership in `(L k x).roots.toFinset` and
  root counts of `L k x`, and by indexed root expressions of the `L k`, as in §1.2;
* the cell of a point determined by the `L k x` over its base point, and the comparison and
  covering statements, as in §§1.3–1.4;
* for preconnected `S`, every member of `F` is sign-invariant on each such cell, where the sign
  is that of the original polynomial `F k` evaluated in Lazard order at `Fin.snoc x t`, and in
  ambient form through `cylinder` composed with `finRotate`;
* the corollary with no Lazard delineation in the statement: for a finite family `F` of
  polynomials in one distinguished variable over `MvPolynomial (Fin n) ℝ`, an irreducible basis
  `B` of `F` (`F.IsIrreducibleBasis B`), and a preconnected `S` with
  `TauCeti.IsAnalyticSubmanifold d S` on which every element of `F.lazardProjection B` has
  constant `MvPolynomial.lazardValuation`, every member of `F`, as a function of the base point
  `y` and the height `s`, is sign-invariant on the set of points `(y, s)` with `y ∈ S` at which
  the Lazard evaluation of every member of `F` over `y` has the root data at `s` that it has over
  a given `x` at a given `t` (`lazard_cell`). This is Lazard's lifting over an analytic
  submanifold (McCallum–Parusiński–Paunescu, Theorem 5.1 and §5.3), applied through
  `TauCeti.nonempty_lazardDelineation_of_lazardProjection`.

A member nullified at `x` contributes the roots of its Lazard evaluation, not its zero fiber,
to the description. Lazard delineations carry no sign-invariance field and the degrees of the
`L k x` may vary along `S`; this is why the statements are made for `LazardDelineation` rather
than deduced from Layer 1.

*Needs:* §§1.1–1.4; RealAlgebraicGeometry Layer 8; Tau Ceti `TauCeti.LazardDelineation`,
`TauCeti.LazardDelineation.range_root`, `TauCeti.LazardDelineation.signInvariant_sectionSet`,
`TauCeti.LazardDelineation.signInvariant_sectorSet`,
`TauCeti.nonempty_lazardDelineation_of_lazardProjection`, `Finset.IsIrreducibleBasis`,
`Finset.lazardProjection`, `MvPolynomial.lazardValuation`, `MvPolynomial.lazardEval`,
`TauCeti.IsAnalyticSubmanifold`.

Checks: for `F(y, T) = y T` over `S = {0}`, the Lazard evaluation is `T`, which contributes the
section `t = 0`, while `F` has sign zero on the whole cylinder. For `F(y, T) = y` over
`S = {-1, 1}`, which is not preconnected, there are no roots and the sole sector carries both
signs, so the sign statement needs preconnectedness. For `F = {T² - y}` and `B` empty, which is
not an irreducible basis of `F`, the Lazard projection is `{1}`, valuation-invariant on `S = ℝ`,
while the Lazard evaluation `T² - a` has two real roots for `a > 0`, one for `a = 0` and none for
`a < 0`; so the corollary needs `B` to be an irreducible basis.

## Downstream consumers

Validating a cell of a cylindrical algebraic decomposition, or a sample interval of a
cylindrical algebraic covering, over a base cell on which the relevant projection set is
invariant (sign-invariant for Collins; order-invariant for McCallum and valuation-invariant for
Lazard, the base cell then being an analytic submanifold), reduces by §§1.3–1.4 and Layer 2 to
checking root data of the fiber over a sample point. Recursive coverage of the base and
cylindricity of a full decomposition are the business of RealAlgebraicGeometry Layer 6 and of
the consumer.

## Scope and ownership

This roadmap owns the descriptions of the cells of a delineation, of a McCallum lifting and of
a Lazard delineation by indexed root expressions, root counts and signs of individual members,
the cell of a given point, and the comparison of indexed root expressions across a delineated
base. The construction of delineations, projections, CAD and quantifier elimination belongs to
RealAlgebraicGeometry. Algorithms for computing cells, certificate formats, and the cylindrical
algebraic covering algorithm itself are outside this roadmap.

## Exact supplier contracts

### From RealAlgebraicGeometry

Layer 5: `TauCeti.Delineation`, its stack API, Collins delineability
(`TauCeti.nonempty_delineation_of_signInvariant_collinsProjection`) and semialgebraicity of
delineations (`TauCeti.Delineation.isSemialgebraicStack`). Layer 7: McCallum lifting over an
order-invariant base
(`Finset.IsSquarefreeBasis.exists_delineation_orderAt_eq_of_mcCallumProjection`) and analytic
stack cells. Layer 8: `TauCeti.LazardDelineation`, its sign-invariance over a preconnected base,
and Lazard lifting over a preconnected analytic submanifold for an irreducible basis
(`TauCeti.nonempty_lazardDelineation_of_lazardProjection`). The statements above also use the
carriers `TauCeti.SignInvariant`, `TauCeti.IsSemialgebraic`, `Finset.collinsProjection`,
`Finset.IsSquarefreeBasis`, `Finset.mcCallumProjection`, `MvPolynomial.orderAt`,
`TauCeti.IsAnalyticSubmanifold`, `Finset.IsIrreducibleBasis`, `Finset.lazardProjection`,
`MvPolynomial.lazardValuation` and `MvPolynomial.lazardEval`, and the stack lemmas
`TauCeti.fst_image_sectionSet`, `TauCeti.fst_image_sectorSet`,
`TauCeti.mem_sectionSet_iff_mem_image_card_lt` and
`TauCeti.mem_sectorSet_iff_notMem_image_card_lt`.

### From Mathlib

`Polynomial.roots`, `Polynomial.rootMultiplicity`, `Polynomial.leadingCoeff`,
`Finset.orderEmbOfFin`, `SignType.sign`, `MvPolynomial.finSuccEquiv`,
`MvPolynomial.optionEquivLeft`, `MvPolynomial.optionEquivRight`, the intermediate value theorem.

## References

* S. Basu, R. Pollack and M.-F. Roy, *Algorithms in Real Algebraic Geometry*, second edition,
  Springer (2006), Chapters 5 and 11.
* C. W. Brown, Simple CAD construction and its applications, *J. Symbolic Comput.* 31 (2001),
  521–547 (cells described by indexed root expressions).
* C. W. Brown and M. Košta, Constructing a single cell in cylindrical algebraic decomposition,
  *J. Symbolic Comput.* 70 (2015), 14–48.
* E. Ábrahám, J. H. Davenport, M. England and G. Kremer, Deciding the consistency of
  non-linear real arithmetic constraints with a conflict driven search using cylindrical
  algebraic coverings, *J. Log. Algebr. Methods Program.* 119 (2021), 100633; arXiv:2003.05633v2,
  to whose numbering the locators above refer.
* S. McCallum, An improved projection operation for cylindrical algebraic decomposition, in
  *Quantifier Elimination and Cylindrical Algebraic Decomposition*, Springer (1998), 242–268.
* S. McCallum, A. Parusiński and L. Paunescu, Validity proof of Lazard's method for CAD
  construction, *J. Symbolic Comput.* 92 (2019), 52–69; arXiv:1607.00264v2, to whose numbering
  the locators above refer.
