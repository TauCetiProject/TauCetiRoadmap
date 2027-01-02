# Roadmap: valuations of ordered fields

**Summary.** This roadmap is written for an arithmetic programme whose end goals, each stated from
named inputs, are: every zero of the completed L-function of an elliptic curve over ℚ lies on the
central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of
vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of
abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them through
the planned roadmaps on hyperfinite length categories and on global and local registers
(HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII), whose arguments compare orders of
magnitude in a non-archimedean ordered field. Those comparisons are the valuation theory that an
order carries, which this roadmap builds for every ordered field K.

The natural valuation of K sends x to its archimedean class; its ring is the ring of finite elements.
A subring of K is convex exactly when it contains every finite element; it is then a valuation ring,
its residue field carries exactly one order making the residue map monotone, and the convex subrings
form a chain, which corresponds to the chain of convex subgroups of the value group: the convex
subrings are exactly the coarsenings of the natural valuation. For g in K, the elements bounded by a
power of max(2, |g|) form the smallest convex subring containing g. The headline theorems:

- If K is an ordered real closed field and O a valuation ring of K, the following are equivalent: O
  is convex; O is henselian; the residue field of O is formally real; the residue field of O is real
  closed. In every ordered field, henselian valuation rings are convex.
- If K is an ordered real closed field and A a convex subring with maximal ideal m, every subfield
  of K contained in A lies in a subfield maximal among them, and every such maximal subfield C maps
  isomorphically, as an ordered field, onto the residue field of A; moreover A = C ⊕ m, A is the
  convex hull of C, and C is real closed.
- If every countable system of strict polynomial inequalities in one variable over K that is
  solvable finitely many at a time is solvable, then between any two growth classes of K lies a
  third, so the growth classes below any element form a dense chain without a largest element. Every
  ultrapower of an ordered field along a countably incomplete ultrafilter has this property, and an
  ultrapower of a real closed field is real closed along every ultrafilter.

Mathlib has the archimedean classes, the natural valuation, the finite elements with the standard
part, and the balls of the natural valuation. RealRootCountingAndIsolation characterises real closed
fields by the intermediate value property for polynomials, the form in which real closedness is used
below. LocalFieldsRamificationPartII gives composites of valuation rings of any field and the
correspondence between the overrings of a valuation ring and the convex subgroups of its value group;
the convex subrings are its case for the finite elements. QuadraticFormInvariantsPartII gives the
coefficient fields of henselian valuation rings of residue characteristic zero and their description
as the maximal subfields of the ring, which the order sharpens here. MetricUltraproductsOfNormedRings
gives the diagonal choice along countably incomplete ultrafilters behind the saturation of
ultrapowers.

Layer 1 below treats the natural valuation and the standard part; Layer 2 convex valuation rings,
their ordered residue fields, the coarsenings, the ring at a scale and the balls; Layer 3 real closed
fields, with henselian convex rings, fields of representatives and ultrapowers; Layer 4 growth classes
and their density under countable saturation.

## Conventions

- **Ordered fields.** `K` is a field with `LinearOrder K` and `IsStrictOrderedRing K`, so ℚ ⊆ K
  through its characteristic-zero map; |x| = max(x, −x), and ℕ contains 0. A set S ⊆ K is convex
  when a ≤ x ≤ b with a, b ∈ S implies x ∈ S (Mathlib `Set.OrdConnected`). An ordered real closed
  field adds Mathlib's `IsRealClosed K`, as in UniformQuantifierEliminationForRealClosedFields; its
  order is then its only field order (`IsRealClosed.nonneg_iff_isSquare`).
- **The intermediate value property.** An ordered field has the intermediate value property for
  polynomials if every p ∈ K[X] with p(a) < 0 < p(b) for some a < b has a root c with a < c < b.
  RealRootCountingAndIsolation §1.1 proves that an ordered field has it exactly when it is real
  closed (its form with p(a)·p(b) < 0 is this one for p or for −p). Tau Ceti's
  `Polynomial.exists_root_Ioo` is the direction from real closed fields (ADH, Proposition 3.5.7(ii),
  p. 147).
- **Valuations** are written additively: v(xy) = v(x) + v(y), v(x + y) ≥ min(v(x), v(y)), and
  v(x) = ⊤ exactly for x = 0. A larger value means a smaller element. For a valuation ring A of K
  (Mathlib `ValuationSubring K`), A^× is its group of units, m_A its maximal ideal (as a subset of K,
  Mathlib's `ValuationSubring.nonunits`), k_A = `IsLocalRing.ResidueField A` its residue field and
  π_A : A → k_A the residue map.
- **The natural valuation** v is Mathlib's `ArchimedeanClass.addValuation K`, with
  v(x) = `ArchimedeanClass.mk x`. Its order is Mathlib's, which is the order of a valuation:
  v(x) ≤ v(y) exactly when |y| ≤ n|x| for some n ∈ ℕ (`ArchimedeanClass.mk_le_mk`). Witness: in ℝ(t)
  with t above ℝ, v(t) < 0 = v(1) = v(2) < v(1/t) and v(1/t) = −v(t). The book ADH orders the
  classes the other way and reverses that order to define its standard valuation.
- **The natural value group** Γ is the set {v(x) : x ≠ 0}, the archimedean classes other than ⊤
  (the elements of Mathlib's `FiniteArchimedeanClass K`), a linearly ordered abelian group under the
  addition of `ArchimedeanClass K`. A subgroup Δ of Γ is convex if 0 ≤ γ ≤ δ with δ ∈ Δ implies
  γ ∈ Δ. In Lean, Γ is the group of units of the value monoid `Multiplicative (ArchimedeanClass K)ᵒᵈ`
  of `(ArchimedeanClass.addValuation K).toValuation`, whose order is the reverse one, and a convex
  subgroup is a `TauCeti.ConvexSubgroup` of that group of units: reversing the order does not change
  which subgroups are convex.
- **Finite elements.** O_fin is Mathlib's `ArchimedeanClass.FiniteElement K`, the valuation ring of
  v. That declaration is a type, the type of the valuation subring
  `(ArchimedeanClass.addValuation K).toValuation.valuationSubring`; where O_fin is used as a
  `ValuationSubring K` (in 2.1(a)(iii), in 2.1(b)(iv), and as V = O_fin in the proof route of 2.2)
  it is that subring. m_fin is its maximal ideal, the infinitesimals; k_fin is
  `ArchimedeanClass.FiniteResidueField K` with Mathlib's order; and st is `ArchimedeanClass.stdPart`,
  which is 0 off O_fin.
- **Convex rings.** A convex ring of K is a convex subring. It is a valuation ring (2.1(a)), and its
  residue field is always given the order of 2.1(d).
- **Scales.** For g ∈ K, s_g = max(2, |g|).
- **Ultrapowers.** For an ultrafilter U on a set I and a field K₀, the ultrapower K₀^U is Mathlib's
  `Filter.Germ (U : Filter I) K₀` with `Filter.Germ.instField`, and, when K₀ is ordered,
  `Filter.Germ.instLinearOrder` and `Filter.Germ.instIsStrictOrderedRing`. [x] is the class of a
  family x = (x_i), and "for U-most i" means for all i in some member of U. U is countably
  incomplete when some n : I → ℕ tends to infinity along U, equivalently when U is not closed under
  countable intersections, as in the Conventions of MetricUltraproductsOfNormedRings. Every
  nonprincipal ultrafilter on ℕ is countably incomplete, Mathlib's `Filter.hyperfilter ℕ` among them.
- **Clauses.** Within a section the statements are lettered (a), (b), …, and §2.1(b) names the second
  statement of 2.1.

## Layer 1: the natural valuation

### 1.1 Archimedean classes and the natural value group

The natural valuation, its additive structure (v(xy) = v(x) + v(y), v(1) = 0), its order and its top
element are Mathlib's. So are the facts v(−x) = v(x), v(y) ≤ v(x) for 0 < x ≤ y
(`ArchimedeanClass.mk_antitoneOn`) and v(q) = 0 for nonzero q ∈ ℚ (`ArchimedeanClass.mk_ratCast`).
Define the natural value group Γ of K as in the Conventions. Its API:

- Γ is a linearly ordered abelian group, and an element of `ArchimedeanClass K` lies in Γ exactly
  when it is not ⊤.
- v restricted to the nonzero elements is a surjective homomorphism of groups from K^× onto Γ.

Prove:

- **(a)** Γ = {0} if and only if K is archimedean (Mathlib `Archimedean K`).
- **(b)** If for every n ≥ 1 every positive element of K is an n-th power in K, then Γ is divisible.
  This applies in particular when K is real closed, by `IsRealClosed.exists_eq_pow_of_nonneg`.
- **(c)** Γ is the value group of the valuation ring O_fin. The map sending the class of x ∈ K^× in
  the group of units of Mathlib's `ValuationSubring.ValueGroup` of the valuation subring of v (a
  linearly ordered group with zero adjoined) to v(x) is an isomorphism of groups onto Γ that reverses
  Mathlib's two orders. It carries the convex subgroups of the one onto the convex subgroups of the
  other.

*Proof route.* (a) If K is archimedean, every nonzero element has the class of 1
(`ArchimedeanClass.mk_eq_zero_of_archimedean`). Conversely, if every nonzero element has the class
of 1, any two nonzero elements have the same class, which is the archimedean property
(`ArchimedeanClass.archimedean_of_mk_eq_mk`). (b) For x ≠ 0 write |x| = yⁿ with y ∈ K; then
v(x) = v(|x|) = n·v(y) (`ArchimedeanClass.mk_pow`). (c) Both groups are K^× modulo the units of
O_fin, since x is a unit of O_fin exactly when v(x) = 0
(`ArchimedeanClass.FiniteElement.isUnit_iff_mk_eq_zero`). Mathlib's value group puts x below y when
x/y ∈ O_fin, that is when v(x) ≥ v(y). (ADH, §2.4, pp. 83–84, and the Example on p. 149, for the
standard valuation of an ordered field with ring the convex hull of ℚ; for (b), the first lines of
the proof of Theorem 3.5.16, p. 150.)

*Needs:* Mathlib `ArchimedeanClass.addValuation`, `ArchimedeanClass.mk_le_mk`,
`ArchimedeanClass.mk_pow`, `ArchimedeanClass.mk_eq_zero_of_archimedean`,
`ArchimedeanClass.archimedean_of_mk_eq_mk`, `ArchimedeanClass.FiniteElement.isUnit_iff_mk_eq_zero`,
`ValuationSubring.ValueGroup`, `IsRealClosed.exists_eq_pow_of_nonneg`.

**Checks.**

- The convention witness: in ℝ(t) with t above ℝ, |1| ≤ 1·t gives v(t) ≤ v(1), while no n has
  t ≤ n·1, so v(t) < 0. ADH's standard valuation, with the order on the classes reversed, also has
  v(t) < v(1). Under the opposite order on the classes (the one ADH starts from, in which the class
  of 1 lies below the class of t) t would have positive value, and the set {x : v(x) ≥ 0} would
  contain t and miss 1/t, the reverse of O_fin.
- On ℚ(t) ordered with t above ℚ, a polynomial p of degree d with leading coefficient c satisfies
  |p(t)| ≤ 2|c|tᵈ and |c|tᵈ ≤ 2|p(t)|, so v(p(t)) = d·v(t) and Γ = ℤ·v(t) ≅ ℤ. This group is not
  divisible, and t has no square root in ℚ(t): (b) needs its hypothesis.
- ℝ is archimedean and Γ = {0}; ℚ(t) is not archimedean and v(t) ≠ 0, as (a) says.
- In (c) the order really reverses: t ∉ O_fin in ℝ(t), so the class of t lies above 1 in Mathlib's
  value group, while v(t) < 0 in Γ.

### 1.2 Finite elements, infinitesimals and the standard part

Mathlib proves the following. O_fin = {x : v(x) ≥ 0} = {x : |x| ≤ n for some n ∈ ℕ} is a valuation
subring. Its units are the x with v(x) = 0, and its maximal ideal m_fin = {x : v(x) > 0} is the set
of infinitesimals. Its residue field k_fin is an archimedean ordered field for the order in which
the residue map is monotone, and every archimedean ordered ring mapped into K by an ordered ring map
embeds in k_fin (`ArchimedeanClass.FiniteResidueField.ofArchimedean`). For an ordered ring embedding
f : ℝ → K, st(f(r)) = r. For finite x, st(x) is the only real r with x − f(r) infinitesimal, and
st(x) = sup{r : f(r) < x}. On O_fin, st is additive, multiplicative and monotone, and st(x) = 0
exactly when v(x) ≠ 0. Prove:

- **(a)** O_fin and m_fin are convex, and O_fin is the convex hull of ℚ in K.
- **(b)** If f : ℝ → K is an ordered ring embedding (Mathlib `ℝ →+*o K`), then st restricted to
  O_fin is a monotone ring homomorphism onto ℝ with kernel m_fin. The induced map k_fin → ℝ is an
  isomorphism of ordered fields, inverse to `ArchimedeanClass.FiniteResidueField.ofArchimedean f`.

*Proof route.* (a) If |y| ≤ |x| ≤ n then |y| ≤ n, and if moreover n|x| < 1 for all n, the same holds
for y. A finite x lies between −n and n. (b) st(1) = 1, and st is additive, multiplicative and
monotone on O_fin. It is onto because st(f(r)) = r, and its kernel on O_fin is m_fin because st(x) = 0
exactly when v(x) > 0 for finite x. The inverse is `ArchimedeanClass.ofArchimedean_stdPart`.

MetricUltraproductsOfNormedRings §3.6 treats, for normed fields K_i and an ultrafilter U, the ring of
families bounded for U-most i, its ideal of families tending to 0 along U, and the isomorphism of
the quotient with the metric ultraproduct. For K_i = ℝ these are O_fin, m_fin and (b) for the
ultrapower of ℝ along U, and its isomorphism [x] ↦ lim_U x_i is st. Indeed, if x is bounded for
U-most i and L = lim_U x_i, then |x_i − L| < 1/n for U-most i and every n ≥ 1. So [x] minus the
diagonal image of L is infinitesimal, and st([x]) is the only real with this property. That section
is about normed fields and their norms, this one about any ordered field and its order. The formal
library OAI26lib proves a standard part sup{a : f(a) ≤ x} for an ordered field with a strictly
monotone ring embedding f of ℝ, for its hyperreal field and its residue fields at scales
(RankCircuits/NSA/StdPart.lean). For finite x it is st(x).

*Needs:* Mathlib `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.FiniteResidueField`,
`ArchimedeanClass.FiniteResidueField.ofArchimedean`, `ArchimedeanClass.stdPart`,
`ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_one`,
`ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.stdPart_map_real`,
`ArchimedeanClass.stdPart_eq_zero`, `ArchimedeanClass.ofArchimedean_stdPart`,
`ArchimedeanClass.mk_antitoneOn`.

**Checks.**

- For K = ℝ(t) with t above ℝ, O_fin is the set of p/q with deg p ≤ deg q, and st(p/q) is its limit
  as t → ∞: the ratio of the leading coefficients if the degrees agree, and 0 otherwise.
- st is not a ring homomorphism on all of K: in ℝ(t), st(t)·st(1/t) = 0·0 = 0, while
  st(t·(1/t)) = 1. The junk value 0 off O_fin is why (b) restricts to O_fin.
- (b) needs the embedding of ℝ: on K = ℚ(t) with t above ℚ, k_fin = ℚ, and st maps O_fin onto ℚ, not
  onto ℝ.

### Examples

- ℝ(t) with t above ℝ: Γ = ℤ·v(t), O_fin = {p/q : deg p ≤ deg q}, k_fin = ℝ, and st is the limit at
  infinity.
- The real closure of ℚ(t) with t > 0 infinitesimal: Γ = ℚ·v(t) is divisible (1.1(b)), and k_fin is
  the field of real algebraic numbers.

### Dependencies

1.1 needs Mathlib's archimedean classes and natural valuation and Mathlib's value group of a
valuation subring. 1.2 needs Mathlib's finite elements, finite residue field and standard part.

## Layer 2: convex valuation rings

### 2.1 Convex subrings are valuation rings, and their ordered residue fields

Call a subring A of K a convex ring when it is convex as a subset of K. Prove:

- **(a)** For a subring A of K the following are equivalent: (i) A is convex; (ii) [0, 1] ⊆ A;
  (iii) O_fin ⊆ A. Every such A is a valuation ring of K: x ∈ A or 1/x ∈ A for every x ≠ 0. The convex
  hull of a subring is a subring.
- **(b)** For a valuation ring O of K with maximal ideal m the following are equivalent: (i) O is
  convex; (ii) m is convex; (iii) m ⊆ (−1, 1); (iv) O_fin ⊆ O; (v) m ⊆ m_fin; (vi) the valuation of O
  is compatible with the order: 0 < x ≤ y implies x ∈ yO.
- **(c)** Let A be convex. If a ∈ m_A and u ∈ A^×, then |a| < |u|. If B is a convex ring and b ∈ B
  lies outside A, then |a| < |b| for all a ∈ A, so A ⊆ B. The convex rings of K form a chain under
  inclusion.
- **(d)** If A is convex, k_A carries exactly one linear order for which π_A is monotone. With it,
  k_A is an ordered field, and for x, y ∈ A: π_A(x) > 0 if and only if x > 0 and x ∉ m_A; and
  π_A(x) ≤ π_A(y) if and only if x ≤ y or x − y ∈ m_A. For A = O_fin it is Mathlib's order on
  `ArchimedeanClass.FiniteResidueField K`. Conversely, if O is a valuation ring and some linear order
  on k_O makes π_O monotone, then O is convex.
- **(e)** Let A be convex and F ⊆ K a subfield with the induced order. Then F ∩ A is a convex ring of
  F with maximal ideal F ∩ m_A, and the induced map (F ∩ A)/(F ∩ m_A) → k_A is an embedding of
  ordered fields. If F ⊆ A, then F ∩ m_A = {0}, and π_A restricted to F is an embedding of ordered
  fields F → k_A.

The API of a convex ring is (a), (b) and (c): its characterisations, the valuation ring it is, the
inequalities between nonunits and units, and the chain. The API of the order on its residue field is
(d) and (e): uniqueness, the description by representatives, agreement with Mathlib's order on the
finite residue field, the converse, and restriction to subfields.

*Proof route.* (a) (i) ⇒ (ii): 0, 1 ∈ A. (ii) ⇒ (i): for a ≤ x ≤ b with a < b in A,
(x − a)/(b − a) ∈ [0, 1] ⊆ A, so x = a + (b − a)·(x − a)/(b − a) ∈ A. (i) ⇒ (iii): ℤ ⊆ A, so
[−n, n] ⊆ A. (iii) ⇒ (ii): [0, 1] ⊆ O_fin. If x ≠ 0 and |x| ≤ 1, then x ∈ [−1, 1] ⊆ A; otherwise
|1/x| < 1 and 1/x ∈ A. The convex hull of a subring A is the set of x with |x| ≤ a for some a ∈ A
(as A = −A), and |x + y| ≤ a + b, |xy| ≤ ab. (b) (i) ⇒ (ii): let 0 < x < a with a ∈ m. Then
x ∈ O; if 1/x ∈ O, then 1/a ∈ [0, 1/x] ⊆ O and a would be a unit; so x ∈ m, and m = −m.
(ii) ⇒ (iii): if a ∈ m and |a| ≥ 1, convexity puts 1 ∈ [0, |a|] ⊆ m. (iii) ⇒ (iv): if
0 < a ≤ n and a ∉ O, then 1/a ∈ m and n/a ∈ m with n/a ≥ 1. (iv) ⇒ (i): (a). (iv) ⇒ (v): a nonunit x
of O that is not infinitesimal has 1/x finite, so 1/x ∈ O and x would be a unit. (v) ⇒ (iii):
m_fin ⊆ (−1, 1). (i) ⇒ (vi): x/y ∈ (0, 1]. (vi) ⇒ (a)(ii): 0 < x ≤ 1 gives x ∈ O. (c) a/u ∈ m_A, so
|a/u| < 1 by (b). If |a| ≥ |b| for some a ∈ A, then b ∈ [−|a|, |a|] ⊆ A. (d) m_A is convex by (b),
so each class x + m_A is convex, and the quotient of a linear order by an equivalence with convex
classes is linearly ordered with monotone quotient map (Mathlib `Quotient.instLinearOrder`,
`Quotient.mk_monotone`). Compatibility with sums and with products by elements ≥ 0 is checked on
representatives exactly as for Mathlib's `ArchimedeanClass.FiniteResidueField`, with m_A in place
of the infinitesimals. Uniqueness: if π_A is monotone for an order and π_A(x) ≠ π_A(y), then x < y
forces π_A(x) < π_A(y). If x > 0 and x ∉ m_A, then π_A(x) ≥ π_A(0) and π_A(x) ≠ 0. Conversely, if O
is not convex, (b)(iii) gives a ∈ m with a ≥ 1, and 0 ≤ 1 ≤ a would give
π(0) ≤ π(1) ≤ π(a) = 0. (e) F ∩ A contains [0, 1] ∩ F. An x ∈ F ∩ A is a unit of F ∩ A if and only
if 1/x ∈ A, if and only if x ∉ m_A. The induced map is an injective monotone field homomorphism,
hence an order embedding. If F ⊆ A, a nonzero c ∈ F has 1/c ∈ A. (ADH, Lemma 3.5.10, p. 148, for (a)
without (iii); Lemma 3.5.11, p. 148, for (b)(i)–(v), with (v) in the form |a| < 1/n for all a ∈ m
and n ≥ 1; p. 149 for (vi), in the form that |x| ≤ |y| implies x ∈ yO, and for the order on the
residue field.)

*Needs:* 1.2; Mathlib `ValuationSubring`, `IsLocalRing.ResidueField`, `IsLocalRing.residue`,
`Set.OrdConnected`, `Quotient.instLinearOrder`, `Quotient.mk_monotone`,
`ArchimedeanClass.FiniteResidueField`.

**Checks.**

- ℚ is archimedean, so O_fin = ℚ and the only convex ring of ℚ is ℚ itself. The valuation ring ℤ_(p)
  of ℚ is not convex: p ≥ 1 lies in its maximal ideal, against (b)(iii).
- Non-example for the converse in (d): for ℤ_(p) ⊆ ℚ, any linear order on 𝔽_p making the residue map
  monotone would give π(0) ≤ π(1) ≤ π(p) = π(0), so π(1) = 0. No such order exists.
- On ℝ(t) with t above ℝ, a convex ring A ≠ O_fin contains an element b = p/q with
  deg p > deg q, hence t (as t ≤ |b|/c for a positive rational c), hence ℝ[t]. Every element of
  ℝ(t) is bounded by a power of t, so A = ℝ(t). The convex rings are O_fin and ℝ(t), and k_fin = ℝ.
- In (d) the condition x ∉ m_A cannot be dropped: in ℝ(t), 1/t > 0 but π(1/t) = 0, while
  π(1 + 1/t) = 1 > 0.

### 2.2 Convex rings are the coarsenings of the natural valuation

For a convex subgroup Δ of Γ define O_Δ = {x : v(x) ≥ δ for some δ ∈ Δ} and
m_Δ = {x : v(x) > δ for all δ ∈ Δ}; both contain 0, as v(0) = ⊤. Define the coarsening of v by Δ
as v_Δ(x) = v(x) + Δ, with ⊤ at 0, valued in the ordered quotient Γ/Δ. In Lean it is Tau Ceti's
`Valuation.coarsenByUnits` applied to the natural valuation and Δ, with the order
`TauCeti.ConvexSubgroup.quotientLinearOrder` on the quotient. Prove:

- **(a)** O_Δ is a convex ring with units {x ≠ 0 : v(x) ∈ Δ} and maximal ideal m_Δ. Moreover
  O_Δ = O_fin for Δ = {0}, and O_Δ = K for Δ = Γ.
- **(b)** Δ ↦ O_Δ is an isomorphism of ordered sets, both ordered by inclusion, from the convex
  subgroups of Γ onto the convex rings of K. The inverse sends A to v(A^×).
- **(c)** Γ/Δ is linearly ordered by γ + Δ ≤ γ′ + Δ if and only if γ ≤ γ′ + δ for some δ ∈ Δ, and
  v_Δ is a valuation of K with ring O_Δ and value group Γ/Δ. It is the coarsening of v by Δ in the
  sense of LocalFieldsRamificationPartII §5.1.
- **(d)** Let k_Δ = O_Δ/m_Δ, with the order of 2.1(d), and let π_Δ be its residue map. Then
  π_Δ(O_fin) is the ring of finite elements of the ordered field k_Δ and π_Δ(m_fin) is its ideal of
  infinitesimals; the archimedean residue field of k_Δ is k_fin, as ordered fields; and
  v(u) ↦ v_(k_Δ)(π_Δ(u)), for units u of O_Δ, with v_(k_Δ) the natural valuation of k_Δ, is an
  isomorphism of ordered groups from Δ onto the natural value group of k_Δ. So O_fin is the
  composite of O_Δ with the finite elements of k_Δ, and 0 → Δ → Γ → Γ/Δ → 0 is the exact sequence
  with convex kernel of LocalFieldsRamificationPartII §5.1 for U = O_fin ⊆ V = O_Δ. In particular,
  for Δ ≠ {0} and ℝ ⊆ K as an ordered subfield, the embedding of ℝ into k_Δ given by 2.1(e) is not
  onto. More generally, for convex subgroups Δ′ ⊆ Δ:
  m_Δ ⊆ m_Δ′ ⊆ O_Δ′ ⊆ O_Δ; π_Δ(O_Δ′) is a convex ring of k_Δ with maximal ideal π_Δ(m_Δ′); O_Δ′ is
  its preimage; and its residue field is k_Δ′, as ordered fields. So O_Δ′ is the composite of O_Δ
  with π_Δ(O_Δ′), in the sense of LocalFieldsRamificationPartII §5.1 for U = O_Δ′ ⊆ V = O_Δ.

The order isomorphism of (b), with the formula of O_Δ in (a), is
`exists_orderIso_convexSubgroup_convexSubring`: with Γ and its convex subgroups in the
multiplicative form of the Conventions, there is an isomorphism of ordered sets from the convex
subgroups of Γ onto the convex subrings of K, ordered by inclusion, that sends Δ to the ring of the
x whose value lies below some δ ∈ Δ in that form, which is O_Δ. The units and the maximal ideal of
O_Δ, its two ends and the formula A ↦ v(A^×) of the inverse are not part of that statement.

*Proof route.* (a) and (b) are the correspondence between the overrings of a valuation ring and the
convex subgroups of its value group (LocalFieldsRamificationPartII §5.7), applied to V = O_fin. Its
value group is Γ by 1.1(c), with the order reversed, and its overrings are the convex rings by
2.1(a). The correspondence sends an overring S to the classes of the units of S, which is v(S^×) here,
and a convex subgroup Δ to the ring of the x with v(x) ≥ δ for some δ ∈ Δ, which is O_Δ here; Δ = {0}
and Δ = Γ give its two ends, O_fin and K. The convexity of v(A^×) can also be seen directly: for
0 ≤ γ ≤ v(u) with u ∈ A^× and γ = v(x), x > 0, the element x is finite, hence in A, and |u| ≤ nx gives
|1/x| ≤ n|1/u|, so 1/x ∈ A. (c) Δ is convex, so the relation is a linear order compatible with
addition and the quotient map is monotone (`TauCeti.ConvexSubgroup.quotientLinearOrder`,
`TauCeti.ConvexSubgroup.quotientMk_monotone`). v_Δ(x) ≥ 0 exactly when v(x) ≥ −δ for some δ ∈ Δ.
(d) For x ∈ O_Δ: |π_Δ(x)| ≤ n if and only if |x| ≤ n + a with a ∈ m_Δ (2.1(d)), and |a| < 1
(2.1(c)), so if and only if x ∈ O_fin, as m_Δ ⊆ m_fin ⊆ O_fin. Next, n|π_Δ(x)| < 1 for all n if
and only if 1 − n|x| > 0 and 1 − n|x| ∉ m_Δ for all n, if and only if x ∈ m_fin, because for
infinitesimal x the element 1 − n|x| is a unit. Hence (O_fin/m_Δ)/(m_fin/m_Δ) = k_fin with the same
order. For units u, u′: |π_Δ(u)| ≤ n|π_Δ(u′)| if and only if |u| ≤ n|u′| + a with a ∈ m_Δ, and
|a| < |u′| (2.1(c)). So this holds for some n if and only if |u| ≤ (n + 1)|u′| for some n, if and
only if v(u′) ≤ v(u). The map is therefore well defined, injective and monotone, additive because
π_Δ is multiplicative, and onto because every nonzero element of k_Δ is π_Δ of a unit. For the
sentence on ℝ: a unit u with v(u) < 0 has π_Δ(u) not finite, while π_Δ(ℝ) consists of finite
elements. For Δ′ ⊆ Δ: v(x) > δ for all δ ∈ Δ gives the same for Δ′, so m_Δ ⊆ m_Δ′, and O_Δ′ ⊆ O_Δ
by (b). π_Δ(O_Δ′) is a subring of k_Δ containing π_Δ(O_fin), the finite elements of k_Δ, hence
convex (2.1(a)). O_Δ′ contains m_Δ, so it is the preimage of its image. For x ∈ O_Δ′, π_Δ(x) is a
unit of π_Δ(O_Δ′) if and only if xy ∈ 1 + m_Δ for some y ∈ O_Δ′, if and only if x is a unit of
O_Δ′, since the elements of 1 + m_Δ′ are units. So the maximal ideal is π_Δ(m_Δ′), and the residue
field is O_Δ′/m_Δ′. Its residue map from O_Δ′ is monotone for the order it has as the residue field
of π_Δ(O_Δ′), so that order is the one of k_Δ′ (uniqueness in 2.1(d)). (ADH, §3.4, p. 134: the
coarsening of a valuation by a convex subgroup, its valuation ring and maximal ideal, and the
valuation it induces on the residue field, with value group Δ; ADH, p. 149: the coarsening of a
convex valuation is convex, and so is the valuation induced on its ordered residue field.)

*Needs:* 1.1 and 2.1; LocalFieldsRamificationPartII §§5.1 and 5.7; Tau Ceti `TauCeti.ConvexSubgroup`,
`TauCeti.ConvexSubgroup.quotientLinearOrder`, `TauCeti.ConvexSubgroup.quotientMk_monotone`,
`Valuation.coarsenByUnits`; Mathlib `ArchimedeanClass.mk_le_mk`, `ArchimedeanClass.mk_antitoneOn`.

**Checks.**

- Order ℝ(t, w) lexicographically, with t above ℝ and w above every power of t (inside the Hahn field
  over ℝ with exponents ℤ² in the lexicographic order). Then Γ ≅ ℤ² with v(t) = (0, −1) and
  v(w) = (−1, 0), and v(w) < n·v(t) for every n. Its convex subgroups are {0}, {0} × ℤ and ℤ². The
  convex rings are O_fin, the ring of elements bounded by a power of t, and K. For Δ = {0} × ℤ, k_Δ
  is ℝ(t̄) with t̄ above ℝ, whose natural value group is ℤ = Δ, as (d) says.
- An archimedean K has Γ = {0}, one convex subgroup and one convex ring, K = O_fin.
- The inverse in (b) only returns convex subgroups: in ℝ(t), Γ = ℤ·v(t), and the subgroup 2ℤ·v(t),
  which is not convex, gives by the formula of O_Δ the whole field K. Then v(K^×) = Γ ≠ 2ℤ·v(t), so
  without convexity Δ ↦ O_Δ is not injective.

### 2.3 The ring at a scale, and the balls of the natural valuation

For g ∈ K let P_g = {x : |x| ≤ s_gⁿ for some n ∈ ℕ} and m_g = {x : |x| < s_g^(−n) for all n ∈ ℕ},
the ring at the scale g and its ideal. For R ∈ K let O(R) = {x : |x| ≤ m|R| for some m ∈ ℕ} and
o(R) = {0} ∪ {x : m|x| < |R| for all m ∈ ℕ}, the balls at R. For fixed g and x, y ∈ K define four
comparison relations. x ≼_g y means |x| ≤ s_gⁿ|y| for some n. x ≺_g y means that y ≼_g x fails.
x ≤ₐ_g y means max(x − y, 0) ≺_g 1. x =ₐ_g y means x − y ≺_g 1. Prove:

- **(a)** P_g is the smallest convex ring containing g, that is, the convex hull of ℤ[g], and m_g is
  its maximal ideal. P_g = O_Δ(g) for the convex subgroup Δ(g) = {γ : |γ| ≤ n·|v(s_g)| for some n}
  generated by v(s_g), which is min(v(g), 0) if g ≠ 0. k_g = P_g/m_g is an ordered field (2.1(d)).
  P_g = O_fin if and only if g is finite. P_g ⊆ P_h if and only if g ∈ P_h, if and only if
  s_g ≤ s_hⁿ for some n, and then m_h ⊆ m_g.
- **(b)** O(R) = {x : v(x) ≥ v(R)} is the closed ball of the natural valuation at v(R) (Mathlib
  `ArchimedeanClass.closedBallAddSubgroup` at `ArchimedeanClass.mk R`), and
  o(R) = {x : v(x) > v(R)} ∪ {0} is the open ball (`ArchimedeanClass.ballAddSubgroup` at
  `ArchimedeanClass.mk R` for R ≠ 0; for R = 0 both sets are {0}, which is also Mathlib's value). For
  R ≠ 0, O(R) = R·O_fin and o(R) = R·m_fin are convex additive subgroups and O_fin-submodules of K.
  If ℝ ⊆ K as an ordered subfield, they are ℝ-subspaces (Mathlib `FiniteArchimedeanClass.closedBall`
  and `FiniteArchimedeanClass.ball`). O(R) is a subring of K if and only if v(R) = 0, and then
  O(R) = O_fin and o(R) = m_fin.
- **(c)** Every convex ring A is the union of the balls O(u), u ∈ A^×, and m_A is the intersection
  of the o(u), u ∈ A^×. In particular P_g is the union of the O(s_gⁿ) and m_g is the intersection of
  the o(s_g^(−n)), n ∈ ℕ.
- **(d)** For x, y ∈ K: x ≼_g y if and only if x ∈ y·P_g; x ≺_g y if and only if y ≠ 0 and
  x/y ∈ m_g; x ≤ₐ_g y if and only if max(x − y, 0) ∈ m_g, which for x, y ∈ P_g says
  π(x) ≤ π(y) in k_g; and x =ₐ_g y if and only if x − y ∈ m_g. So ≼_g is the divisibility relation of
  the valuation ring P_g, and ≼_2 is that of O_fin.

The API of P_g is (a) and (c): minimality, maximal ideal, value group of its units, residue field,
monotonicity in g, and its description by balls. The API of the relations is (d).

*Proof route.* (a) [0, 1] ⊆ P_g and g ∈ P_g. Moreover |x + y| ≤ 2s_g^max(a,b) ≤ s_g^(max(a,b)+1)
and |xy| ≤ s_g^(a+b), so P_g is a convex ring (2.1(a)). A convex ring containing g contains s_g,
which is 2 or |g|, its powers and hence P_g. An x ∈ P_g is a nonunit if and only if 1/x ∉ P_g, if
and only if |1/x| > s_gⁿ for all n, if and only if x ∈ m_g. Next, |x| ≤ s_gⁿ gives
v(x) ≥ n·v(s_g) (`ArchimedeanClass.mk_antitoneOn`), and v(x) ≥ n·v(s_g) gives
|x| ≤ m·s_gⁿ ≤ s_g^(n+k) with 2ᵏ ≥ m. So v(P_g^×) = Δ(g), and 2.2(b) applies. If |g| ≥ 2 then
v(s_g) = v(g) ≤ 0; otherwise v(s_g) = 0 and v(g) ≥ 0. g is finite if and only if s_g ∈ O_fin, if
and only if Δ(g) = {0}. For the inclusions: P_g ⊆ P_h if and only if g ∈ P_h (minimality), if and
only if s_g ∈ P_h; and if s_g ≤ s_hᵏ, then |x| < s_h^(−kn) ≤ s_g^(−n). (b) Mathlib
`ArchimedeanClass.mk_le_mk`, `ArchimedeanClass.mk_lt_mk`,
`ArchimedeanClass.mem_closedBallAddSubgroup_iff`, `ArchimedeanClass.mem_ballAddSubgroup_iff`:
x ∈ O(R) if and only if x/R is finite, x ∈ o(R) if and only if x/R is infinitesimal, and
v(ax) ≥ v(x) for a ∈ O_fin. 1 ∈ O(R) if and only if v(R) ≤ 0, and R² ∈ O(R) if and only if
2v(R) ≥ v(R), if and only if v(R) ≥ 0. (c) By 2.2(a) and (b): x ∈ A if and only if v(x) ≥ v(u) for
some unit u, and x ∈ m_A if and only if v(x) > v(u) for all units u. For P_g, every unit has value
between n·v(s_g) and −n·v(s_g) for some n. (d) Unfold the definitions. For y ≠ 0, x/y ∉ P_g if and
only if y/x ∈ m_g (valuation ring). For x, y ∈ P_g, π(x) ≤ π(y) if and only if x − y ≤ 0 or
x − y ∈ m_g (2.1(d)).

The planned roadmap ResolutionInPositiveCharacteristicPartIII, in its section on scales in a fixed
ultrapower of ℝ, defines O(R) ⊇ o(R) as in (b) and adds linear splittings, which stay in that
roadmap's form. By (b), its O(R) and o(R) are the closed and open balls of the natural valuation at
v(R), the fractional ideals R·O_fin ⊇ R·m_fin. These are rings only when v(R) = 0, while the
rings that coarsen the natural valuation are the convex rings of 2.2, unions of balls by (c). The
O(R) ⊇ o(R) are subgroups of (K, +); the convex subgroups of 2.2 are subgroups of the value group Γ.
The formal library OAI26lib defines the four relations of (d) for any field with a linear order
(RankCircuits/Trop/Defs.lean) and s_g (RankCircuits/Trop/Basic.lean). It defines the moderate and
tiny elements at a scale of its hyperreal field, which are P_g and m_g for the scale's
representative, with their closure laws (RankCircuits/NSA/Scale.lean).

*Needs:* 2.1 and 2.2; Mathlib `ArchimedeanClass.closedBallAddSubgroup`,
`ArchimedeanClass.ballAddSubgroup`, `ArchimedeanClass.mem_closedBallAddSubgroup_iff`,
`ArchimedeanClass.mem_ballAddSubgroup_iff`, `FiniteArchimedeanClass.closedBall`,
`FiniteArchimedeanClass.ball`, `ArchimedeanClass.mk_le_mk`, `ArchimedeanClass.mk_lt_mk`,
`ArchimedeanClass.mk_antitoneOn`.

**Checks.**

- g = 0: s_g = 2, P_0 = O_fin and m_0 = m_fin.
- In ℝ(t) with t above ℝ: P_t = K and m_t = {0}, and O(t) = t·O_fin is not a ring, as t² ∉ O(t).
- The open balls are needed in (c): for finite g every O(s_g^(−n)) = O(2^(−n)) is O_fin, so
  the intersection of the closed balls is O_fin ≠ m_g.
- In ℝ(t), 1 ≼_t t⁵ and t⁵ ≼_t 1, since P_t = K; but t ≼_2 1 fails, since t ∉ O_fin.

### Examples

- In ℝ(t, w) of the Checks of 2.2, the convex rings are O_fin = P_2 ⊊ P_t ⊊ P_w = K, with residue
  fields ℝ, ℝ(t̄) and K.
- In the real closure of ℚ(t) with t > 0 infinitesimal, P_(1/t) is the whole field, and
  O(t) = t·O_fin is the closed ball at v(t), with t² ∈ o(t).

### Dependencies

2.1 needs 1.2. 2.2 needs 1.1 and 2.1. 2.3 needs 2.1 and 2.2. 2.2 needs LocalFieldsRamificationPartII
§§5.1 and 5.7, and Tau Ceti's convex subgroups and coarsening of a valuation. 2.3 needs Mathlib's
balls of archimedean classes.

## Layer 3: real closed fields

### 3.1 Divisible value groups

Prove: if K is real closed (Mathlib `IsRealClosed K`; no order is needed), then the value group of
every valuation ring of K is divisible. In particular Γ is divisible, as 1.1(b) also gives.

*Proof route.* For x ≠ 0, x or −x is a square (`IsRealClosed.isSquare_or_isSquare_neg`), hence an
n-th power for every n ≥ 1 (`IsRealClosed.exists_eq_pow_of_isSquare`). −1 has value 0, so the value
of x is that of ±x, which is n times the value of an n-th root. (ADH, Theorem 3.5.16, p. 150, the
first step of its proof.)

*Needs:* 1.1; Mathlib `IsRealClosed`, `IsRealClosed.isSquare_or_isSquare_neg`,
`IsRealClosed.exists_eq_pow_of_isSquare`, `ValuationSubring.ValueGroup`.

**Checks.**

- ℚ is not real closed, and its valuation ring ℤ_(p) has value group ℤ, which is not divisible: the
  hypothesis is needed.
- The real algebraic numbers with a valuation ring lying over ℤ_(p) have value group ℚ: the real n-th
  root of p has value 1/n.

### 3.2 Convex rings of real closed fields are henselian with real closed residue fields

Let K be an ordered real closed field and O a valuation ring of K, with maximal ideal m and residue
field k. Prove:

- **(a)** The following are equivalent: (i) O is convex; (ii) O is henselian (Mathlib
  `HenselianLocalRing`); (iii) k is formally real, that is, −1 is not a sum of squares in k
  (Mathlib `IsSemireal`); (iv) k is real closed. This is
  `tfae_ordConnected_henselian_isSemireal_isRealClosed`.
- **(b)** Let O be convex. For every f ∈ O[X], monic or not, and every a ∈ O with f(a) ∈ m and
  f′(a) ∈ O^×, there is exactly one b ∈ a + m with f(b) = 0, and |b − a| ≤ 2|f(a)/f′(a)|.
- **(c)** If O is convex, then k is an ordered real closed field for the order of 2.1(d), and the
  value group of O is divisible (3.1).
- **(d)** For every ordered field K and every valuation ring O of K, (ii) ⇒ (i) ⇒ (iii) and
  (iv) ⇒ (iii); the middle implication holds because k is then an ordered field (2.1(d)). The first,
  that a henselian valuation ring of an ordered field is convex, is
  `ordConnected_of_henselianLocalRing`. If every positive element of K is a square, then
  (iii) ⇒ (i). The proof of (i) ⇒ (ii) and of (b) uses of K only the intermediate value property for
  polynomials, which characterises real closed fields (RealRootCountingAndIsolation §1.1);
  (i) ⇒ (iv) uses square roots of positive elements and roots of polynomials of odd degree. None of
  (i) ⇒ (ii), (iii) ⇒ (i) and (i) ⇒ (iv) holds for every ordered field (Checks).

*Proof route.* (b), which gives (i) ⇒ (ii) for monic f. If f(a) = 0 take b = a. Otherwise let
u = f′(a), let e = ±1 be the sign of u, and let δ = 2|f(a)|/|u|, an element of m. By Mathlib
`Polynomial.binomExpansion` in the ring O, f(a + y) = f(a) + u·y + c_y·y² with c_y ∈ O, for y = ±eδ;
write c for c_(eδ) or c_(−eδ). Then cδ ∈ m, so |cδ| < |u|/4 (2.1(c); 4 is a unit), and
|cδ²| < δ|u|/4 = |f(a)|/2. Hence f(a + eδ) ≥ f(a) + 2|f(a)| − |f(a)|/2 > 0 and
f(a − eδ) ≤ f(a) − 2|f(a)| + |f(a)|/2 < 0. The intermediate value property (Tau Ceti
`Polynomial.exists_root_Ioo`) gives b strictly between a − δ and a + δ with f(b) = 0, and b − a ∈ m
because m is convex (2.1(b)). Uniqueness: for roots b, b′ in a + m,
f(b′) = f(b) + f′(b)(b′ − b) + c′(b′ − b)² gives 0 = (b′ − b)(f′(b) + c′(b′ − b)), where
f′(b) ≡ f′(a) mod m is a unit and c′(b′ − b) ∈ m. (ii) ⇒ (i), for any ordered field: for a ∈ m, the
polynomial X² + X + a has the simple residue roots 0 and −1, so it has roots r_0 ∈ m and
r_1 ∈ −1 + m, which are distinct. Then (r_0 − r_1)² = 1 − 4a > 0 and a < 1/4; the same holds for −a,
so m ⊆ (−1, 1), and O is convex by 2.1(b). (i) ⇒ (iv): k is ordered (2.1(d)). An element ξ ≥ 0 is
π(x) with x ≥ 0, since a representative x < 0 forces ξ ≤ 0 and so ξ = 0. Then √x ∈ K lies in O as
0 ≤ √x ≤ max(1, x), and π(√x)² = ξ. A polynomial of odd degree over k, divided by its leading
coefficient, lifts to a monic f ∈ O[X] of the same odd degree d. f has a root y in K, and y ∈ O: if
not, 1/y ∈ m, and dividing f(y) = 0 by y^d puts 1 in m. π(y) is then a root, and
`IsRealClosed.of_linearOrderedField` concludes. (iv) ⇒ (iii): a real closed field is formally real
(Mathlib `IsSemireal`, a parent of `IsRealClosed`). (iii) ⇒ (i), when positive elements are squares:
if O is not convex, 2.1(b) gives a ∈ m with a ≥ 1. Then a − 1 = y² with y ∈ K, y ∈ O since y² ∈ O
(a valuation ring is integrally closed), and π(y)² = −1. (c) (a), 2.1(d) and 3.1. (d) The
implications are those of the route, with the hypotheses each one uses. (ADH, Theorem 3.5.16,
p. 150: for real closed K and any valuation ring, a divisible value group, and residue field real
closed if and only if henselian if and only if convex;
ADH, Lemma 3.5.14, p. 149: henselian valuation rings of an ordered field are convex, the route of
(ii) ⇒ (i).) The bound of (b) and the generality of (d) are proved here; the route of (i) ⇒ (ii) is
a Newton step with the intermediate value property.

*Needs:* 2.1 and 3.1; RealRootCountingAndIsolation §1.1; Mathlib `HenselianLocalRing`,
`IsRealClosed`, `IsRealClosed.of_linearOrderedField`, `IsRealClosed.exists_isRoot_of_odd_natDegree`,
`IsRealClosed.nonneg_iff_isSquare`, `IsSemireal`, `Polynomial.binomExpansion`; Tau Ceti
`Polynomial.exists_root_Ioo`.

**Checks.**

- The bound of (b): K the real closure of ℚ(t) with t > 0 infinitesimal, O = O_fin, f = X² − (2 + t)
  and a = √2. Then f(a) = −t and f′(a) = 2√2, and b = √(2 + t) has b − a = t/(b + a) < t/(2√2),
  below the bound 2|f(a)/f′(a)| = t/√2.
- The real algebraic numbers with a valuation ring lying over ℤ_(p): p ≥ 1 lies in m, so the ring is
  not convex, and its residue field has characteristic p and is not formally real, as (a) predicts.
- (i) ⇒ (ii) needs the hypothesis on K: for K = ℚ(s) ordered with s − √2 a positive infinitesimal,
  which is not real closed, O_fin is convex, and X² − 2 has the simple residue root π(s) = √2 but no
  root in K.
- (i) ⇒ (iv) needs it: for K = ℚ and O = ℚ, O is convex, and k = ℚ is formally real but not real
  closed.
- (iii) ⇒ (i) and (iv) ⇒ (ii) need it: for K = ℝ(x) ordered with x above ℝ and O the ring of the p/q
  with q(0) ≠ 0, the maximal ideal is xO and k = ℝ is real closed. But x ≥ 1 lies in the maximal
  ideal, so O is not convex and, by (ii) ⇒ (i), not henselian. Here x > 0 is not a square in K.

### 3.3 Fields of representatives

Let K be an ordered real closed field (equivalently, by RealRootCountingAndIsolation §1.1, an
ordered field with the intermediate value property for polynomials), A a convex ring, m = m_A,
k = k_A and π = π_A. Prove:

- **(a)** Every subfield C₀ ⊆ A lies in a subfield C ⊆ A that is maximal among the subfields of K
  contained in A. Examples of C₀ are ℚ, and f(ℝ) for an ordered ring embedding f : ℝ → K.
- **(b)** For every such maximal C: π restricted to C is an isomorphism of ordered fields C → k, and
  A = C ⊕ m as additive groups. For x ∈ A there is exactly one ρ(x) ∈ C with x − ρ(x) ∈ m, and
  ρ : A → C is a monotone ring homomorphism, the identity on C, with kernel m. For c, c′ ∈ C, c < c′ if
  and only if π(c) < π(c′), and c ≠ c′ implies c − c′ ∉ m. A is the convex hull of C. C is real closed
  and algebraically closed in K. C is not unique in general.
- **(c)** If f : ℝ → K is an ordered ring embedding and A = O_fin, then f(ℝ) is the only maximal C
  containing f(ℝ), and ρ = f ∘ st.
- **(d)** A is a henselian valuation ring whose residue field has characteristic 0 (3.2).
  AxKochenErshov, in its Layer 4, gives for every henselian local ring with such a residue field a
  subfield mapping isomorphically onto the residue field. QuadraticFormInvariantsPartII §6.1 gives
  it for henselian valuation rings as the image of a section of the residue map, a coefficient
  field, and proves that every coefficient field is algebraically closed in K. For these rings (b)
  says more: every maximal subfield C is a coefficient field, so every subfield of A lies in one by
  (a); the isomorphism keeps the order; A = C ⊕ m and A is the convex hull of C; and C is real closed.
- **(e)** In (b), real closedness of K enters only through 3.2, that is, through the facts that A is
  henselian and k is real closed. If K is any ordered field and A a convex ring of K that is
  henselian, then k has characteristic 0 (2.1(d)), and all of (b) holds except that C need not be
  real closed. (c) uses neither real closedness nor henselianity: it holds for every ordered field K
  with an ordered ring embedding f : ℝ → K.

Statement (b) is `maximal_subfield_isFieldOfRepresentatives`, for A a convex valuation subring of K
and C a subfield maximal among those contained in A. Its order part is stated through ρ, since
Mathlib's residue field of a valuation subring carries no order: if x ≤ y and x − c, y − c′ ∈ m with
c, c′ ∈ C, then c ≤ c′. Its other parts are the bijectivity of π on C, the uniqueness of ρ(x), that
every x ∈ A lies strictly between c − 1 and c + 1 for some c ∈ C (so A is the convex hull of C),
real closedness of C, and that every element of K algebraic over C lies in C.

*Proof route.* (a) Zorn's lemma (Mathlib `zorn_le_nonempty₀`) on the subfields of K contained in A
that contain C₀: the union of a nonempty chain is a subfield (`Subfield.mem_iSup_of_directed`)
contained in A. (e), which gives (b) through 3.2(a) and 3.2(c). The maximal C is a coefficient field
of the henselian valuation ring A of residue characteristic 0 (QuadraticFormInvariantsPartII §6.6),
so π restricted to C is a ring isomorphism C → k. It is monotone as π is, hence an isomorphism of
ordered fields, and c ≠ c′ in C gives π(c) ≠ π(c′). For x ∈ A, ρ(x) = (π restricted to C)⁻¹(π(x)) is
the unique c ∈ C with x − c ∈ m, and ρ is a ring homomorphism with kernel m, monotone as π is
monotone and its restriction to C is an order isomorphism. |x − ρ(x)| < 1 (2.1(c)), so
ρ(x) − 1 < x < ρ(x) + 1 and A is the convex hull of C; the hull lies in A as A is convex. C is
algebraically closed in K (QuadraticFormInvariantsPartII §6.1). When K is real closed, C ≅ k is real
closed (3.2(c)). Not unique: see the Checks. (c) A subfield C ⊆ O_fin containing f(ℝ) has π injective
on C and π(C) = π(f(ℝ)) = k_fin (1.2(b)), so C = f(ℝ). Moreover x − f(st(x)) ∈ m_fin
(`ArchimedeanClass.mk_sub_stdPart_pos`). (ADH, Proposition 3.3.8 with Lemma 3.3.9, p. 117, proof
p. 118: for a henselian valued field of equicharacteristic zero, every maximal subfield of the
valuation ring is a lift of the residue field and is algebraically closed in the field; ADH,
Corollary 3.5.17, p. 150: for real closed K, a maximal subfield C of O is a lift and O is the convex
hull of C.) The formal library OAI26lib proves, at a scale of its hyperreal field, the existence of
a maximal subfield of moderate elements containing the reals by Zorn's lemma
(RankCircuits/NSA/Coefficient.lean). It proves the surjectivity of the residue map on it by another
route: maximality gives a polynomial with a nonzero value in m, a Newton step with the intermediate
value property gives a root nearby, and division with remainder lowers the degree. It takes the
residue field at the scale to be that subfield with the induced order and the retraction ρ
(RankCircuits/NSA/Residue.lean). Henselianity is not stated there.

*Needs:* 1.2, 2.1 and 3.2; RealRootCountingAndIsolation §1.1; QuadraticFormInvariantsPartII §§6.1
and 6.6; Mathlib `zorn_le_nonempty₀`, `Subfield.mem_iSup_of_directed`, `HenselianLocalRing`,
`ArchimedeanClass.mk_sub_stdPart_pos`, `Maximal`, `ValuationSubring.nonunits`.

**Checks.**

- (b) fails without the hypothesis on K. Let K = ℚ(s), ordered by s ↦ √2 + t into the ordered field
  ℝ((t)) with t > 0 infinitesimal; K is not real closed. O_fin has residue field ℚ(√2), the residue
  of s being √2. Its only maximal subfield is ℚ: a subfield of O_fin embeds through π into ℚ(√2), so
  it is algebraic over ℚ, and ℚ is algebraically closed in ℚ(s). But ℚ does not map onto ℚ(√2).
- Non-uniqueness. Let K be the real closure of ℝ(t) with t > 0 infinitesimal, A = O_fin, and r a real
  number transcendental over ℚ. A nonzero rational polynomial at r + t has the nonzero residue at r,
  so ℚ(r + t) ⊆ A and some maximal C′ contains r + t. Then C′ ≠ ℝ, both are maximal by (a) and (c),
  and both are isomorphic to ℝ by (b).
- (e): K = ℚ((t)), ordered with t > 0 infinitesimal, is not real closed, t not being a square.
  A = ℚ[[t]] = O_fin is convex and henselian. A subfield of A meets m in 0, so it embeds into k = ℚ,
  and ℚ is the only subfield of A. It maps onto k and is not real closed.

### 3.4 Ultrapowers of real closed fields

Prove `isRealClosed_germ`: for every set I, every ultrafilter U on I and every real closed field K₀
(Mathlib `IsRealClosed K₀`; no order is assumed), the ultrapower K₀^U is real closed. When K₀ is an
ordered field, the diagonal K₀ → K₀^U is an embedding of ordered fields. No countable incompleteness
is assumed.

*Proof route.* Semireal: if −1 = [y_1]² + ⋯ + [y_r]², then −1 = y_(1,i)² + ⋯ + y_(r,i)² for U-most i,
which K₀ excludes, the members of U being nonempty. Squares: for [x], the set of i at which x_i is a
square and the set at which −x_i is a square cover I, so one of them lies in U, and the class of a
family of square roots there (0 elsewhere) squares to [x] or to −[x]. Odd degree: let P be a
polynomial over K₀^U of odd degree d. Choose representatives of its coefficients; its leading
coefficient is nonzero, so its representative is nonzero for U-most i. At those i the polynomial
P_i of representatives has degree d and a root r_i, and [r] is a root of P, because evaluation at a
class is computed coordinatewise. These are the three conditions of Mathlib's `IsRealClosed`. For an
ordered K₀, the diagonal is an injective ring map, and it is strictly monotone
(`Filter.Germ.const_lt_iff`). (ADH, Theorem B.7.7 (Łoś), p. 646, with Theorem 3.5.4(ii), p. 147:
real closedness of a field is expressed by first-order sentences in the language of rings, and an
ultraproduct of models of a set of sentences is a model.)

*Needs:* Mathlib `Filter.Germ`, `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`,
`Filter.Germ.instIsStrictOrderedRing`, `Filter.Germ.const_lt_iff`, `IsRealClosed`, `IsSemireal`.

**Checks.**

- For U = `Filter.hyperfilter ℕ` and K₀ = ℝ (Mathlib `IsRealClosed ℝ`), Mathlib's `Hyperreal` is
  real closed.
- Degenerate case: along the principal ultrafilter at i₀ the ultrapower is K₀ itself, and the
  statement is the hypothesis.
- The hypothesis is needed: along a nonprincipal ultrafilter on ℕ, the ultrapower of ℚ has no square
  root of 2, since [y]² = 2 would make y_i² = 2 for U-most i.
- The hypothesis cannot be weakened to formal reality: the ultrapower of ℚ is formally real, by the
  first step of the route, and is not real closed, by the previous Check.

### Examples

- The real closure of ℚ(t) with t > 0 infinitesimal: O_fin is henselian (3.2), and its residue field
  is the field of real algebraic numbers. That field, embedded in K, is the only maximal subfield of
  O_fin: every maximal subfield is algebraically closed in K by 3.3(b), so it contains the real
  algebraic numbers, and these already map onto the residue field.
- The hyperreals: an ordered real closed field (3.4) whose finite elements have ℝ as a field of
  representatives, the only one containing ℝ (3.3(c)). It is not the only one: for r ∈ ℝ
  transcendental over ℚ and ε a positive infinitesimal, ℚ(r + ε) lies in the finite elements, so a
  maximal subfield contains r + ε, as in the non-uniqueness Check of 3.3.

### Dependencies

3.1 needs 1.1, Mathlib's real closed fields and value groups of valuation subrings. 3.2 needs 2.1
and 3.1. 3.3 needs 1.2, 2.1 and 3.2. 3.4 needs Mathlib's ultrapowers and real closed fields. 3.2 and
3.3 need RealRootCountingAndIsolation §1.1. 3.3 needs QuadraticFormInvariantsPartII §§6.1 and 6.6.

## Layer 4: growth classes and countable saturation

### 4.1 Growth classes

For g, h ∈ K write g ⪯ h (`GrowthLE`) if s_g ≤ s_hⁿ for some n ∈ ℕ, and g ≈ h if g ⪯ h and h ⪯ g.
Define the growth classes of K as the classes [g] of ≈, ordered by [g] ≤ [h] if g ⪯ h. Prove:

- **(a)** g ⪯ h if and only if P_g ⊆ P_h. So ≈ is an equivalence relation, its classes correspond to
  the convex rings P_g generated by one element, and with [g] ≤ [h] if and only if g ⪯ h they form a
  chain. Its least element is the class of the finite elements, with ring O_fin.
  [g] < [h] if and only if s_gⁿ < s_h for all n, if and only if h ∉ P_g.
- **(b)** [g] ↦ Δ(g) (2.3(a)) is an isomorphism of ordered sets from the growth classes onto the
  convex subgroups of Γ generated by one element. [g] ↦ mk(v(s_g)), with mk the archimedean class in
  the ordered group Γ (Mathlib `ArchimedeanClass` of Γ, or `MulArchimedeanClass` of its
  multiplicative form in Lean), is an order-reversing bijection onto the archimedean classes of Γ,
  the finite elements going to ⊤. So the growth classes of K are the archimedean classes of its
  natural value group.
- **(c)** The scales of the formal library OAI26lib (RankCircuits/NSA/Scale.lean) are the classes of
  its hyperreal field under "x ≼_y 1 and y ≼_x 1" that lie below a fixed horizon. They are
  represented by r_G = max(2, |representative of G|), which is 2 for the least class, and ordered by
  G ≤ H if and only if r_G ≼_(r_H) 1. By (a) and 2.3(d) they are the
  growth classes [g] < [horizon], with the order of (a) and least element [2].

*Proof route.* (a) 2.3(a). (b) Δ(g) ⊆ Δ(h) if and only if |v(s_g)| ≤ n·|v(s_h)| for some n, if and
only if mk(v(s_h)) ≤ mk(v(s_g)) (Mathlib `ArchimedeanClass.mk_le_mk` for Γ). The convex subgroup
generated by an element γ (Tau Ceti `TauCeti.ConvexSubgroup.closure`,
`TauCeti.ConvexSubgroup.mem_closure_singleton`) is Δ(y) for y with v(y) = −|γ|: if |y| ≥ 2, then
v(s_y) = v(y); otherwise y is finite, so −|γ| ≥ 0, γ = 0 and Δ(y) = {0}. (c) x ≼_y 1 if and only if
x ∈ P_y. So the equivalence is P_x = P_y, the order is P_G ⊆ P_H, and "1 ≺_x horizon" says that the
horizon is not in P_x, that is [x] < [horizon]. (ADH, §2.4, p. 85: the convex subgroups of an
ordered abelian group correspond to the nonempty cuts in its set of archimedean classes, and the
smallest convex subgroup containing an element g consists of the elements of class at most that of
g.)

*Needs:* 1.1, 2.2 and 2.3; Tau Ceti `TauCeti.ConvexSubgroup.closure`,
`TauCeti.ConvexSubgroup.mem_closure_singleton`; Mathlib `ArchimedeanClass`,
`ArchimedeanClass.mk_le_mk`.

**Checks.**

- An archimedean K has one growth class.
- ℝ(t) with t above ℝ has two growth classes, [2] < [t], with none between: Γ ≅ ℤ has the two convex
  subgroups {0} and Γ.
- The field ℝ(t, w) of the Checks of 2.2 has three, [2] < [t] < [w], matching the three archimedean
  classes of ℤ² in the lexicographic order: ⊤ (the class of 0), the class of (0, 1) and the class of
  (1, 0).
- The cap at 2 in s_g matters: with |g| in place of s_g, 3/2 ≤ (1/2)ⁿ holds for no n ∈ ℕ, so 3/2
  would not lie below 1/2, although both are finite and P_(3/2) = P_(1/2) = O_fin; with the cap,
  s_(3/2) = s_(1/2) = 2 and the two lie in the least class.

### 4.2 Countable saturation for polynomial inequalities, ultrapowers and density

Say that K has property (S) (`HasPropertyS`) if for every sequence (p_n), n ∈ ℕ, in K[X] such that
for each N some x ∈ K has p_n(x) > 0 for all n ≤ N, some x ∈ K has p_n(x) > 0 for all n. Prove:

- **(a)** If K is ℵ₁-saturated as a structure in the language of ordered rings (Mathlib's
  `FirstOrder.Language.ring` together with `FirstOrder.Language.order`; saturation in the sense of
  SaturationAndQuantifierElimination §0.1, Tau Ceti's `FirstOrder.Language.IsSaturated`), then K has
  (S). If K has (S), then for an increasing sequence (a_n) and a decreasing sequence (b_n) with
  a_n < b_m for all n and m, some x has a_n < x < b_n for all n. In particular K has an element above
  ℕ and a positive element below every 1/n.
- **(b)** Let K₀ be an ordered field and U a countably incomplete ultrafilter on a set I. The
  ultrapower K = K₀^U has (S), and if K₀ is real closed, so is K (3.4). In particular the ultrapower
  of ℝ along a nonprincipal ultrafilter on ℕ (Mathlib's `Hyperreal` for `Filter.hyperfilter ℕ`) is
  an ordered real closed field with (S), containing ℝ by the diagonal, with k_fin ≅ ℝ by st (1.2(b)).
  The first sentence is `hasPropertyS_germ`, with countable incompleteness in the form of a map
  I → ℕ tending to infinity along U.
- **(c)** If K has (S) and [g] < [h], there is t ∈ K with [g] < [t] < [h]. Hence, for every H ∈ K,
  the growth classes below [H] form a densely ordered set without a largest element; it is empty if
  H is finite, and has least element [2] otherwise. The first sentence is `exists_growthLT_between`,
  with [g] < [h] written as the failure of h ⪯ g, which is the same as ⪯ is total (4.1(a)).

*Proof route.* (a) The conditions p_n(x) > 0 form a set of formulas in one variable with countably
many parameters, the coefficients, finitely satisfiable in K, hence realised
(SaturationAndQuantifierElimination §0.1: a partial type over fewer than κ parameters, κ = ℵ₁). For
the second claim take X − a_n and b_n − X: the first N + 1 of each are satisfied by (a_N + b_N)/2.
The conditions X − n give an element above ℕ, and X and 1/(n + 1) − X a positive element below every
1/(n + 1). (b) Choose representatives p_(n,i) ∈ K₀[X] coefficientwise. For x = [(x_i)], p_n(x) is
the class of (p_(n,i)(x_i))_i, and a class is > 0 exactly when its representative is > 0 for U-most i
(Mathlib `Filter.Germ.coe_pos`). Let P_N(i) = {y ∈ K₀ : p_(n,i)(y) > 0 for n ≤ N}; it decreases in
N and is nonempty for U-most i, by the hypothesis at N. U is countably incomplete, so some n : I → ℕ
tends to infinity along U (Conventions), and the diagonal choice of MetricUltraproductsOfNormedRings
§5.1 gives (x_i) with x_i ∈ P_N(i) for U-most i, for every N. Then x = [(x_i)] has p_n(x) > 0 for
all n. Real closedness is 3.4. For the last sentence, the diagonal r ↦ [(r)] is an ordered ring
embedding, and 1.2(b) applies. (c) [g] < [h] says s_gⁿ < s_h for all n. Apply (S) to X − s_gⁿ and
s_h − Xⁿ, n ≥ 1: t = s_g^(N+1) satisfies the first N of each, as tⁿ = s_g^(n(N+1)) < s_h. A common
solution t has t > s_g ≥ 2, so s_t = t, s_gⁿ < s_t and s_tⁿ < s_h for all n, and [g] < [t] < [h] by
4.1(a). For the rest, [2] is the least class, and [H] = [2] exactly when H is finite.

SaturationAndQuantifierElimination §0.4 proves that ultraproducts in a countable language along an
ultrafilter that is not countably complete are ℵ₁-saturated. With (a) it gives (S) in (b) by
another route. MetricUltraproductsOfNormedRings §5.3 is the form of countable saturation for norm
conditions; (b) is the form for polynomial sign conditions, with no norm. NonstandardExtensionsAndTransfer
§4.7(c) obtains the polynomial sign conditions of (b) from its countable saturation for internal
sets of an ultrapower, through the same diagonal choice. The formal library OAI26lib proves the
density of its scales below its horizon from its own saturation statement for legal predicates,
with the conditions 2 ≤ t, gⁿ < t and tⁿ < b (RankCircuits/NSA/Between.lean).

*Needs:* 1.2, 2.3, 3.4 and 4.1; SaturationAndQuantifierElimination §0.1 and
MetricUltraproductsOfNormedRings §5.1; Tau Ceti `FirstOrder.Language.IsSaturated`; Mathlib
`FirstOrder.Language.ring`, `FirstOrder.Language.order`, `Filter.Germ`, `Filter.Germ.coe_pos`,
`Filter.hyperfilter`, `Hyperreal`, `IsRealClosed`.

**Checks.**

- ℝ fails (S): the conditions x − n > 0 are solvable finitely many at a time but not all at once.
- ℝ(t) with t above ℝ fails (c): [2] < [t] with nothing between (4.1).
- In the ultrapower of ℝ along a nonprincipal ultrafilter on ℕ, the classes of (n)_n and (2ⁿ)_n
  satisfy [(n)] < [(2ⁿ)], and the class of (n^⌈log₂ n⌉)_n lies strictly between: for each k and all
  large n, k·log₂ n < ⌈log₂ n⌉·log₂ n and k·⌈log₂ n⌉·log₂ n < n.
- Countable incompleteness is needed in (b): along the principal ultrafilter at 0 the ultrapower of
  ℝ is ℝ, which fails (S).

### Examples

- The hyperreals: the growth classes below the class of (2ⁿ)_n form a dense chain with least element
  [2] and no largest element (4.2(c)).
- ℝ(t, w) of the Checks of 2.2 fails (S), by 4.2(c): its three growth classes have nothing between
  them.

### Dependencies

4.1 needs 1.1, 2.2 and 2.3. 4.2 needs 1.2, 2.3, 3.4 and 4.1. 4.1 needs Tau Ceti's convex subgroup
generated by an element. 4.2 needs SaturationAndQuantifierElimination §0.1 and
MetricUltraproductsOfNormedRings §5.1.

## Downstream consumers

The first two roadmaps below, of the same programme, build on the sections named; the last two are
compared with this one.

- **HyperfiniteLengthCategoriesPartII**, a planned roadmap: the comparison relations at a scale, the
  ring at a scale and its residue field, fields of representatives at a scale and the density of
  scales (§§2.1, 2.3, 3.3, 4.1 and 4.2).
- **GlobalAndLocalRegistersPartII**, a planned roadmap: the convexity of the ideal of elements below
  every negative power of a scale (§§2.1(b) and 2.3(a)).
- **NonstandardExtensionsAndTransfer**, compared: its §0.13 states, at the generality of 2.1 and
  1.2(b), the facts on convex subrings, their ordered residue fields and the standard part that its
  residue laws use, and names this roadmap as their place; its §4.7(c) obtains the polynomial sign
  conditions of 4.2(b) for ultrapowers from its own countable saturation of internal sets.
- **ResolutionInPositiveCharacteristicPartIII**, a planned roadmap, compared: its scales
  O(R) ⊇ o(R) are the balls of the natural valuation of 2.3(b), as the comparison in 2.3 says.

## Scope and ownership

This roadmap owns, for every ordered field unless a section says otherwise: the natural value group
and its identification with the value group of the finite elements (1.1); the convexity of the
finite elements and the infinitesimals, and the standard part as an ordered residue isomorphism onto
ℝ (1.2); convex rings as valuation rings, their chain, their ordered residue fields and restriction
to subfields (2.1); the convex rings as the coarsenings of the natural valuation, with the residue
fields of coarsenings (2.2); the ring at a scale, the balls of the natural valuation as fractional
ideals and the comparison relations at a scale (2.3); divisibility of value groups of real closed
fields (3.1); the characterisation of convex valuation rings of real closed fields as the henselian
ones and as those with real closed residue fields, with a Newton step and the generality of each
implication (3.2); fields of representatives of convex rings (3.3); real closedness of ultrapowers
(3.4); growth classes (4.1); and property (S), its source in saturation and in ultrapowers, and the
density of growth classes (4.2).

NonstandardExtensionsAndTransfer states, in a section of its own, NonstandardExtensionsAndTransfer
§0.13, and at the generality of this roadmap, the facts of 2.1(a)–(d) and 1.2(b) that its residue
laws use, and names this roadmap as their place; this roadmap owns them.

Already in the library, and used as stated there: Mathlib's archimedean classes, natural valuation,
finite elements, finite residue field with its order, standard part and its lemmas, and balls of
archimedean classes; v(−x) = v(x), the monotonicity of v on positive elements and v(q) = 0 for
nonzero rationals; Mathlib's real closed fields, henselian local rings and ultrapowers with their
ordered field structure; and Tau Ceti's intermediate value theorem over real closed fields,
convex subgroups, coarsening of a valuation by a convex subgroup and saturated structures.

Stated by other roadmaps and cited:

- The characterisation of real closed ordered fields by the intermediate value property for
  polynomials, and the uniqueness of their order, are stated by RealRootCountingAndIsolation §1.1.
- Saturated structures are stated by SaturationAndQuantifierElimination §0.1; Keisler's theorem on
  the saturation of ultraproducts, SaturationAndQuantifierElimination §0.4, is compared in 4.2.
- Composites of valuation rings and the exact sequence of value groups with convex kernel are stated
  by LocalFieldsRamificationPartII §5.1, and the correspondence between the overrings of a valuation
  ring of any field and the convex subgroups of its value group by LocalFieldsRamificationPartII
  §5.7; 2.2 is its case for the finite elements.
- Coefficient fields of henselian valuation rings of residue characteristic zero and their algebraic
  closedness are stated by QuadraticFormInvariantsPartII §6.1, and that they are exactly the maximal
  subfields of the ring by QuadraticFormInvariantsPartII §6.6; 3.3 adds the order, the convex hull
  and real closedness.
- Countably incomplete filters and the diagonal choice along them are stated in the Conventions of
  MetricUltraproductsOfNormedRings and in MetricUltraproductsOfNormedRings §5.1. Its finite part of
  an algebraic ultraproduct, MetricUltraproductsOfNormedRings §3.6, and its countable saturation for
  norm conditions, MetricUltraproductsOfNormedRings §5.3, are compared in 1.2 and 4.2.
- The lifting of residue fields of henselian local rings of residue characteristic zero is in
  AxKochenErshov Layer 4, and is compared in 3.3(d). Real closed fields without valuations are
  treated in Completed/RealAlgebraicGeometry Layer 1 (polynomial signs over real closed fields)
  and UniformQuantifierEliminationForRealClosedFields, whose convention for ordered real closed
  fields this roadmap uses.

This roadmap does not treat the orders of a field compatible with a given valuation and their
parametrisation, real places, the real closure of a valued ordered field, the characterisation of
real closed valued fields by their residue field and value group, ordered Hahn fields, the
characterisation of saturated real closed fields by their value group, residue field and
pseudo-Cauchy sequences, internal sets, hyperfinite sums, or the standard parts and residues of
hyperfinite sums at a convex ring.

## Exact supplier contracts

### From Mathlib

- `ArchimedeanClass`, `ArchimedeanClass.mk`, `ArchimedeanClass.mk_le_mk`,
  `ArchimedeanClass.mk_lt_mk`, `ArchimedeanClass.mk_pow`, `ArchimedeanClass.mk_antitoneOn`,
  `ArchimedeanClass.mk_ratCast`, `ArchimedeanClass.mk_eq_zero_of_archimedean`,
  `ArchimedeanClass.archimedean_of_mk_eq_mk` (Algebra/Order/Archimedean/Class.lean and
  Algebra/Order/Ring/Archimedean.lean): the archimedean classes of an ordered field, with the order
  in which mk x ≤ mk y exactly when |y| ≤ n|x| for some n, the addition mk(xy) = mk x + mk y, and the
  structure `LinearOrderedAddCommGroupWithTop` for a field; `ArchimedeanClass.addValuation`, the
  natural valuation as an `AddValuation`.
- `ArchimedeanClass.FiniteElement`, defined as the valuation subring of the natural valuation;
  `ArchimedeanClass.FiniteElement.isUnit_iff_mk_eq_zero`; `ArchimedeanClass.FiniteResidueField` with
  its `LinearOrder` built from `Quotient.instLinearOrder` over order-connected classes, its
  `IsOrderedRing` and `Archimedean` instances, and
  `ArchimedeanClass.FiniteResidueField.ofArchimedean`; `ArchimedeanClass.stdPart`, 0 off the finite
  elements, with `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`,
  `ArchimedeanClass.stdPart_one`, `ArchimedeanClass.stdPart_monotoneOn`,
  `ArchimedeanClass.stdPart_map_real`, `ArchimedeanClass.stdPart_eq_zero`,
  `ArchimedeanClass.ofArchimedean_stdPart` and `ArchimedeanClass.mk_sub_stdPart_pos`
  (Algebra/Order/Ring/StandardPart.lean).
- `ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` (junk value ⊥ at ⊤)
  with their membership lemmas (Algebra/Order/Archimedean/Class.lean), and
  `FiniteArchimedeanClass.closedBall`, `FiniteArchimedeanClass.ball`
  (Algebra/Order/Module/Archimedean.lean), submodules over an archimedean ordered scalar ring.
- `ValuationSubring`, `ValuationSubring.ValueGroup` (a linearly ordered commutative group with zero,
  whose group of units is the value group), `ValuationSubring.nonunits` (the maximal ideal as a
  subset of the field), `IsLocalRing.ResidueField`, `IsLocalRing.residue`, `HenselianLocalRing`
  (monic polynomials, simple residue roots), `Polynomial.binomExpansion`, `Set.OrdConnected`,
  `Quotient.instLinearOrder`, `Quotient.mk_monotone`, `zorn_le_nonempty₀`,
  `Subfield.mem_iSup_of_directed`, `Maximal`.
- `IsRealClosed` (a field that is semireal, in which x or −x is a square, and in which odd-degree
  polynomials have roots), `IsRealClosed.of_linearOrderedField`,
  `IsRealClosed.exists_isRoot_of_odd_natDegree`, `IsRealClosed.isSquare_or_isSquare_neg`,
  `IsRealClosed.exists_eq_pow_of_isSquare`, `IsRealClosed.exists_eq_pow_of_nonneg`,
  `IsRealClosed.nonneg_iff_isSquare`, `IsSemireal` (FieldTheory/IsRealClosed/Basic.lean).
- `Filter.Germ` along an ultrafilter with `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`,
  `Filter.Germ.instIsStrictOrderedRing`, `Filter.Germ.coe_pos`, `Filter.Germ.const_lt_iff`
  (Order/Filter/FilterProduct.lean); `Filter.hyperfilter`; `Hyperreal`, the germs of real sequences
  along `Filter.hyperfilter ℕ` (Analysis/Real/Hyperreal.lean).
- `FirstOrder.Language.ring` and `FirstOrder.Language.order` (ModelTheory/Algebra/Ring/Basic.lean,
  ModelTheory/Order.lean), whose sum is the language of ordered rings of 4.2(a).

### From Tau Ceti

- `Polynomial.exists_root_Ioo` (FieldTheory/RealClosure/IVT.lean): for an ordered real closed field,
  a polynomial with p(a) < 0 < p(b), a < b, has a root in the open interval.
- `TauCeti.ConvexSubgroup`, `TauCeti.ConvexSubgroup.closure`,
  `TauCeti.ConvexSubgroup.mem_closure_singleton`, `TauCeti.ConvexSubgroup.quotientLinearOrder`,
  `TauCeti.ConvexSubgroup.quotientMk_monotone` (Algebra/Order/Group/ConvexSubgroup.lean): convex
  subgroups of a multiplicatively written ordered group, the convex subgroup generated by a set (for
  one element, the elements bounded by a power of it), and the ordered quotient.
- `Valuation.coarsenByUnits` (RingTheory/Valuation/Coarsen.lean): the coarsening of a valuation with
  values in a linearly ordered commutative group with zero by a convex subgroup of its units.
- `FirstOrder.Language.IsSaturated` (ModelTheory/Saturation/Basic.lean): κ-saturated structures,
  in which every complete one-type over fewer than κ parameters is realised.

### From TauCetiRoadmap.RealRootCountingAndIsolation

- §1.1: an ordered field is real closed if and only if it has the intermediate value property for
  polynomials; the order of a real closed field is its only field order. Used in 3.2(d) and to state
  3.3 for ordered fields with the intermediate value property.

### From TauCetiRoadmap.SaturationAndQuantifierElimination

- §0.1: κ-saturated structures; for κ ≥ ℵ₀, a partial type over fewer than κ parameters that is
  finitely satisfiable is realised. Used in 4.2(a) for κ = ℵ₁ and the language of ordered rings.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

- §5.1: composites of valuation rings, the residue field of a composite, and the exact sequence of
  value groups with convex kernel (Tau Ceti `ValuationSubring.convexKerMapOfLE`). Used in 2.2(c) and
  2.2(d).
- §5.7: for a valuation subring V of a field K with value group Γ_V (the group of units of Mathlib's
  `ValuationSubring.ValueGroup`), sending a valuation subring S ⊇ V to the values of its units is an
  isomorphism of ordered sets, both ordered by inclusion, from the valuation subrings of K containing
  V onto the convex subgroups of Γ_V, with inverse Δ ↦ {x : |x| ≤ δ for some δ ∈ Δ}, whose maximal
  ideal is {x : |x| < δ for all δ ∈ Δ}. Used in 2.2(a) and 2.2(b) for V = O_fin.

### From TauCetiRoadmap.QuadraticFormInvariantsPartII

- §6.1: for a henselian valuation ring O of K with residue characteristic zero, a section of the
  residue map exists; its image is a coefficient field, a subfield of O mapping isomorphically onto
  the residue field; and every coefficient field is algebraically closed in K. Used in 3.3.
- §6.6: for a henselian valuation ring O of K whose residue field has characteristic zero, a
  subfield of K contained in O is a coefficient field if and only if it is maximal among the
  subfields of K contained in O, so every subfield of K contained in O lies in a coefficient field.
  Used in 3.3(b) and 3.3(e).

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- Conventions, "Countably incomplete filters": a filter along which some n : I → ℕ tends to infinity;
  for an ultrafilter, equivalently one not closed under countable intersections; every nonprincipal
  ultrafilter on ℕ is one. Used in 4.2(b).
- §5.1: for a filter l on I, a function n : I → ℕ tending to infinity along l, nonempty sets X_i and
  subsets P_m(i) ⊆ X_i decreasing in m and nonempty for l-most i, some family x has x_i ∈ P_m(i) for
  l-most i, for every m. Used in 4.2(b).

## References

- **ADH.** Matthias Aschenbrenner, Lou van den Dries and Joris van der Hoeven, *Asymptotic
  Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton
  University Press, 2017; cited by statement number and by the page numbers printed in
  arXiv:1509.02588v7. §2.4, pp. 83–85; Lemmas 3.1.4 and 3.1.5, p. 98; Proposition 3.3.8 and
  Lemma 3.3.9, pp. 117–118; §3.4, p. 134; Theorem 3.5.4 and Proposition 3.5.7, p. 147; Lemmas 3.5.10
  and 3.5.11, p. 148; the remarks on convex valuations, the Example of the standard valuation and
  Lemma 3.5.14, p. 149; Theorem 3.5.16 and Corollary 3.5.17, p. 150; Theorem B.7.7, p. 646.
- **OAI26lib.** OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI/NumberTheory/RankCircuits (Lean 4 with Mathlib; machine-written and not
  refereed), 2026: Trop/Defs.lean, Trop/Basic.lean, NSA/StdPart.lean, NSA/Scale.lean,
  NSA/Coefficient.lean, NSA/Residue.lean and NSA/Between.lean, cited as the formal sources of the
  forms compared in 1.2, 2.3, 3.3, 4.1 and 4.2.
