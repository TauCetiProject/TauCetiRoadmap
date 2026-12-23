# Roadmap: arithmetic tensor product formula, part IV

**Summary.** This roadmap serves three results that a source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies take the family's modular prices as a hypothesis, and the arithmetic statements that ArithmeticTensorProductFormulaPartIII derives from a *flat* (a dual-test price over ℚ on a Euclidean space whose wire pseudometric is the distance) enter the proof of order ≤ rank; flats on ℝ^k for every k come from an induction on k assembled in ArithmeticTensorProductFormulaPartIX, and this roadmap states the objects of that induction and its four classes, which ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVIII and ArithmeticTensorProductFormulaPartIX prove.

A *scale* is a tower of natural parameters fixed by five free values, and a property holds at all large scales when it holds as the free values grow one after another. *Closeness* is equality up to a multiple of 2^z and an error of size 2^(−z); *balance certificates* bound the two tails of an exact sum through two counters. Over Boolean circuits on encoded types sit sign sums, *permutation calls* and *tagged functions*; *paid functions* bound exact prices from above; and at each scale workers, plans and networks define the predicates Feedback, Speed, Trip and Deploy, and markets and forms the stamp class.

Headline theorems:
- If f has a balance certificate of rates (L, H) and mass m with counters lo, hi, and z + m ≤ L·(b + 1), z + L·m ≤ H·(b + 1), then Σ_i f(i) is z-close to its sum over the i with lo(i) ≤ b and hi(i) ≤ b.
- The mirror bitonic network of h(h + 1)/2 layers on 2^h positions sorts records compared through any key into a linear order.
- At every scale one taggable worker w realises every task t exactly: some plan p has t(x) = p(w, x) for every exterior x.
- For every market there is N > 0 such that for every finite set of demand wires and all L, H > 0 some B > 0 gives every request, at all widths w ≥ N·mass and b ≥ B·mass, a sound form: its tickets sum exactly to the indicator that the pins agree and carry a balance certificate of mass N·mass, its signs are local at the sites, its keys respect the width and mark bounds and are charged at most any quote plus ε·mass + N·(lo + hi) + B, and its test and signs have small circuits.

It rests mainly on five roadmaps. BooleanCircuitsAndBitArithmetic gives the circuits, derivations, codes, bitonic networks, stable sorting and lookup on which Layers 3, 4 and 9 are built; ArithmeticTensorProductFormula (views, layouts, exact prices) and ArithmeticTensorPricesPartII (dual-test prices and their laws) give the prices that payments bound and quotes range over; ArithmeticTensorPrices gives P-closeness of complex numbers with its calculus of sums, shifts and products, of which the closeness of Layer 2 is the rational case; and ArithmeticTensorProductFormulaPartIII gives the flats whose existence the four classes concern. The deployment and stamp classes proved here are inputs of the feedback class, which ArithmeticTensorProductFormulaPartVII proves.

Below, Layers 1–2 hold scales and the two errors, Layers 3–4 circuits, sorting and lookup, Layer 5 paid functions, Layers 6–7 the objects at a scale with Feedback, Speed and Trip, Layer 8 the four classes of the induction, Layer 9 exact deployment and Layer 10 the stamp class.

## Conventions

- **Sources and statuses.**
  - OAI26lib is the collection's Lean library, read as text at commit 25d68c0; locators are files under lean/OAI/NumberTheory followed by declaration names in plain type. ATG is the manuscript *Arithmetic tensor geometry*, cited by printed number and page; it is compared, and no route rests on it.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections.
  - *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; the detailed proof beneath them is the library's, at the files named.
  - *Stated; proved in a later part*: the statement is this roadmap's and is stated here in full, so that the other parts of the family can cite it; its proof is given in the part of the family named. No section of this roadmap uses such a statement. This applies to 5.2 and to the four classes of 8.1. 5.2 and 8.1 cite ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIX in the numbering of the target statements that specify those parts, §n(x) being clause (x) of their section n, and ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartVIII by the sections of their own texts.
  - A statement with a declaration and a closed term in OAI26lib is said to be proved in the collection's Lean development. No statement here rests on that development being free of sorry or of extra axioms: each is this roadmap's target, with the library's route as a guide.
- **Numbers.** Divisions of natural numbers are floors and differences of natural numbers are truncated at 0, as in the library: E/r^100 is ⌊E/r^100⌋. ⌈log₂ m⌉ is Mathlib `Nat.clog` 2 m, which is 0 for m ≤ 1. |X| is the number of elements of a finite set X, [P] is 1 if P holds and 0 otherwise, and ℤ(m) = {z ∈ ℤ : |z| ≤ m}.
- **Words.** {0,1}^n is the set of words of n bits; a numeral is read least significant bit first, as in BooleanCircuitsAndBitArithmetic (Conventions).
- **Points.** ℝ^k is Mathlib `EuclideanSpace` ℝ (Fin k), with the Euclidean distance, and e_i is its i-th basis vector. A *tip* of dimension k is a pair (σ, i) with σ ∈ {−, +} and i < k; its *pole* is σ·e_i. Tip_k is the set of the 2k tips.
- **Views and prices.** Views of a set X on a set of points are those of ArithmeticTensorProductFormula §3.1: an equivalence relation ~_a on X for each point a, the full relation off a finite support. A function on X is *seen at* a under V when it is constant on the classes of ~_a. A view W *sees at least what* V sees when x ~_a y under W implies x ~_a y under V at every point a. Layouts and exact prices are those of ArithmeticTensorProductFormula §§2.2 and 2.3; exact prices are in nats. Dual-test prices are those of ArithmeticTensorPricesPartII §8.4, in bits, with value 0 at the zero object and wire pseudometric d_p(a, b) = p(E_ab(2)).
- **Types** live in the lowest universe, as in the library; the statements of the companion Lean file allow types in any universe.
- **Clause labels.** The definitions of a layer are lettered (a), (b), … through the layer, in the sections that state them; the numbered clauses (i), (ii), … run through their section, or through the layer in Layers 4 and 5. The later parts of the family cite a statement by its section and label, as 2.2(iii) or 4.2(iv). In Layer 3 the cost rules are numbered (1)–(11).
- **Two general sections of other roadmaps.** The calculus of P-closeness of complex numbers, ArithmeticTensorPrices §3.6, is what the route of 2.1 uses: 2.1(ii)–(vi) are its rational case. Balanced splits by multiplicative weights, RegretMinimizationAndEquilibria §2.3, is what 9.2 is compared with: it is the rule of 9.2 without the rounding and the cap, and 9.2 carries its own potential argument.
- **Formal statements.** The companion Lean file states the headline theorems that are statable at the pinned Mathlib and Tau Ceti, in the namespace of this roadmap: z-closeness of rationals is `Close`, a balance certificate `HasBalance`, and the cut `HasBalance.cut` (2.2(i)); the layers of the mirror network are `layerStep`, the merge and the network as lists of layers `mergeLayers` and `mirrorLayers`, a run of layers `runLayers`, and the statement of 4.1(i) on records compared through a key is `runLayers_mirrorLayers_sorts`. Positions are `Fin (2 ^ h)`, the partner i ⊕ m of a position is `partner`, and a mask m ≥ 2^h, which no layer of the network has, pairs nothing there.

## Layer 1: scales and largeness

A scale fixes every parameter of the induction at once; largeness is the order in which they are allowed to grow.

### 1.1 Scales

(a) Let g = 10^18. A *scale* c consists of natural numbers k, M, R0, R, dS (the *free values*) and S, dp, dJ, dH, dT, r0, r, s, p, J, H, T, h, P, E, q such that:
- 1 ≤ k ≤ M, M ≥ g, R0 ≥ g·M, R ≥ g·R0, dS ≥ g·R;
- S = 2^dS, dp = M·S, dJ = S², dH = 10·dJ, dT = S⁴;
- r0 = 2^R0, r = 2^R, s = 2^S, p = 2^dp, J = 2^dJ, H = 2^dH, T = 2^dT;
- h = p^10000, P = 2^h·h/s⁴, E = T·P, q = H/p^20;
- S ≥ g·dS, dp ≥ g·S, dJ ≥ g·dp, dT ≥ g·dJ, h ≥ g·dT.

k is the *dimension* of the scale.

- *Free values.* The free values determine the others. Conversely, for naturals k, M, R0, R, dS with 1 ≤ k ≤ M, M ≥ g, R0 ≥ g·M, R ≥ g·R0 and dS ≥ g·R there is exactly one scale with these free values: the five inequalities of the last line follow from the others. Indeed S = 2^dS ≥ dS² ≥ g·dS as dS ≥ g ≥ 4; dp = M·S ≥ g·S; dJ = S² ≥ g·M·S = g·dp, as S ≥ dS ≥ g³·M; dT = S⁴ ≥ g·S²; and h ≥ p ≥ 2^S ≥ S⁵ ≥ g·S⁴, as S ≥ g ≥ 23.
- *Powers of two.* Every derived value is a power of two: h is, as p is, so P = 2^(h + 10000·dp − 4S) (h ≥ 4S), E = T·P and q = 2^(dH − 20·dp) (dH = 10·S² ≥ 20·M·S, as S ≥ 2M). In particular q divides H, with H/q = 2^(20·dp).

*Needs:* nothing beyond the libraries.

Locators: OAI26lib HeckeWeil/Flats/Scale.lean (Scale, with the constant gap). The library proves inequalities between such expressions with a tactic of its own (HeckeWeil/Flats/Oom.lean, two linear relaxations, in the base-2 logarithms and in the values, refuted by Fourier–Motzkin resolution); it is not stated here, and each section states the inequalities it uses. The large exponents are wrapped there in an identity function opaque to computation, which changes no value.

*Status:* definition; the two bullets T1.

**Checks.**

- *No scale of dimension 0.* The condition 1 ≤ k is part of a scale.
- *Exact divisions.* P/q/T is a power of two: its exponent h + 10000·dp − 4S − dH + 20·dp − dT is positive, as h ≥ g·dT exceeds dH + dT + 4S. So the page count 2k·(P/q/T) of 6.1 is 2k times a power of two, and Tip_k × {0, …, P/q/T − 1} has exactly that many elements.

### 1.2 Largeness

(b) For k ∈ ℕ and a property Q of scales, Q *holds at all large scales of dimension k*, written Large_k(Q), if for all large M, then for all large R0, then for all large R, then for all large dS, every scale of dimension k with these values of M, R0, R and dS has Q. These are four nested eventualities along `Filter.atTop` on ℕ, in this order, and each threshold may depend on the values chosen before it.

- (i) Large_k(Q) and Large_k(Q′) give Large_k(Q and Q′); Large_k(Q), with Q ⇒ Q′ at every scale of dimension k, gives Large_k(Q′).
- (ii) If k ≥ 1 and Large_k(Q), some scale of dimension k has Q.

Route. (i) Intersect the eventualities level by level (Mathlib `Filter.Eventually.and`, `Filter.Eventually.mono`). (ii) Choose M ≥ max(k, g) in the first eventuality, then R0 ≥ g·M, R ≥ g·R0 and dS ≥ g·R in the next three, and take the scale of 1.1 (Free values) with these free values and dimension k.

*Needs:* §1.1; Mathlib `Filter.atTop`, `Filter.Eventually`, `Filter.Eventually.and`, `Filter.Eventually.mono`.

Locators: OAI26lib HeckeWeil/Flats/Scale.lean (Scale.Large, Scale.Large.mono, Scale.Large.and, Scale.Large.exists_scale). The manuscript fixes, at the start of its proof (ATG Section 9.1, p. 35), V = 2^h, T = 2^((log h)^4), H = h^K and P = V/h^A with h → ∞ through powers of two and bounds h^(O(1)); the library has one tower with explicit exponents and four nested eventualities.

*Status:* definition; (i), (ii) T1.

**Checks.**

- *Dimension 0.* No scale has dimension 0, so Large_0(Q) holds for every Q, false ones included; (ii) needs k ≥ 1.
- *The order of the eventualities matters.* Q(c) = [R0 ≥ M²] satisfies Large_k(Q): for each M every R0 ≥ M² works. But no single bound B on R0 works for all M: for M > max(B, g, k), the scale with R0 = g·M has R0 ≥ B and R0 < M². So Large_k is weaker than "every scale whose free values exceed fixed bounds has Q".

### Examples

Dimension 0 and the order of the eventualities (1.2); the exact divisions of the tower (1.1).

### Dependencies

1.1 needs only the libraries. 1.2 needs 1.1.

## Layer 2: two errors

Closeness bounds an error of size 2^(−z) beside a multiple of 2^z; balance certificates control the tails of an exact sum by two counters, one for each kind of error.

### 2.1 Closeness of rationals and integer coefficients

(a) For z ∈ ℕ and rationals x, y, x is *z-close* to y, written x ≈_z y (`Close`), if some integer d has |x − y − 2^z·d| ≤ 2^(−z). An *integer coefficient of n bits* is an integer a with |a| ≤ 2^n. A rational x is *e-divisible*, for e ∈ ℤ, if x ∈ 2^e·ℤ. For rationals, x ≈_z y says exactly that x is z-close to y in the sense of ArithmeticTensorPrices §3.1 (P-closeness of complex numbers at P = z): its third bullet takes the Gaussian integer in ℤ and the error real when x and y are real.

For rationals x, y, u and naturals z, z′, k, m, n:
- (i) ≈_z is reflexive and symmetric; |x − y| ≤ 2^(−z), or x − y ∈ 2^z·ℤ, gives x ≈_z y; more generally |x − y − 2^e·d| ≤ 2^(−z) with an integer d and an integer e ≥ z gives x ≈_z y; x ≈_z y gives x ≈_z′ y for z′ ≤ z, and x + u ≈_z y + u.
- (ii) If x_i ≈_z y_i for i in a finite set I and z′ + ⌈log₂|I|⌉ ≤ z, then Σ_i x_i ≈_z′ Σ_i y_i.
- (iii) If x ≈_z y, i ∈ ℤ and z′ + |i| ≤ z, then 2^i·x ≈_z′ 2^i·y.
- (iv) If x ≈_z y, a is an integer coefficient of k bits and z′ + k ≤ z, then a·x ≈_z′ a·y.
- (v) If x ≈_m y, y ≈_n u and r < min(m, n), then x ≈_r u.
- (vi) If a is an integer coefficient of m bits, i ∈ ℤ and |i| ≥ n + m, then 2^i·a ≈_n 0.
- (vii) A product of coefficients of m and n bits has m + n bits; a sum of |I| coefficients of m bits has m + ⌈log₂|I|⌉ bits; −1, 0 and 1 have 0 bits; and |Σ_(i∈I) f_i| ≤ 2^n for rationals f_i with |f_i| ≤ 2^m and ⌈log₂|I|⌉ + m ≤ n.

Route. (ii)–(vi) are the rational case of the calculus of P-closeness, ArithmeticTensorPrices §3.6(a)–(e), at P = z: an integer is a Gaussian integer with imaginary part 0, and the conclusion is read back through the third bullet of ArithmeticTensorPrices §3.1. (i): d = 0 and −d; 2^e·d = 2^z·(2^(e−z)·d); 2^z·d = 2^z′·(2^(z−z′)·d) and 2^(−z) ≤ 2^(−z′). (vii): |a·b| ≤ 2^m·2^n, and |Σ_i f_i| ≤ |I|·2^m ≤ 2^(m + ⌈log₂|I|⌉), as |I| ≤ 2^⌈log₂|I|⌉ (Mathlib `Nat.le_pow_clog`).

*Needs:* ArithmeticTensorPrices §§3.1 and 3.6; Mathlib `Nat.clog`, `Nat.le_pow_clog`.

Locators: OAI26lib HeckeWeil/Flats/Near.lean (Near, Coeff, abs_sum_bits, Coeff.mul, Coeff.prod, Coeff.sum, Coeff.sign, Near.small, Near.divisible, Near.refl, Near.symm, Near.add_right, Near.cert, Near.mono, Near.mul_coeff, Near.shift, Near.sum, Near.trans, Near.far).

*Status:* definitions; (i)–(vii) T1.

**Checks.**

- *Closeness is not nearness.* 2^z + 2^(−z) ≈_z 0 with d = 1, although it is far from 0.
- *The loss in (ii) is needed.* Each of x_1 = x_2 = x_3 = 1/4 is 2-close to 0, but 3/4 is not: d = 0 leaves 3/4 > 1/4, and d ≠ 0 leaves at least 4 − 3/4. (ii) gives 3/4 ≈_0 0, with ⌈log₂ 3⌉ = 2.
- *The strict inequality in (v) is needed.* 0 ≈_1 1/2 and 1/2 ≈_1 1, but 0 is not 1-close to 1: |−1 − 2d| ≥ 1 > 1/2 for every integer d.

### 2.2 Balance certificates

(b) Let L, H, m ∈ ℕ, I a finite set, lo, hi : I → ℕ counters and f : I → ℚ. Then f has a *balance certificate* of rates (L, H) and mass m, written Bal_(L,H,m)(f; lo, hi) (`HasBalance`), if:
- (low) for every c ∈ ℤ and every t : ℕ → ℚ with |t(l)| ≤ 2^(c + L·l) for all l, |Σ_i f(i)·t(lo(i))| ≤ 2^(c + m);
- (high) for every c ∈ ℤ and every t : ℕ × ℕ → ℚ with t(l, u) ∈ 2^(c − H·u)·ℤ for all l, u, Σ_i f(i)·t(lo(i), hi(i)) ∈ 2^(c − L·m)·ℤ.

- (i) *Cut* (`HasBalance.cut`). If Bal_(L,H,m)(f; lo, hi), b, z ∈ ℕ, z + m ≤ L·(b + 1) and z + L·m ≤ H·(b + 1), then Σ_i f(i) ≈_z Σ f(i) over the i with lo(i) ≤ b and hi(i) ≤ b.
- (ii) Bal is monotone in m; the zero function and the empty family have it at every mass; if Σ_j g(j)·t(lo′(j), hi′(j)) = Σ_i f(i)·t(lo(i), hi(i)) for every t : ℕ × ℕ → ℚ, then Bal_(L,H,m)(f; lo, hi) gives Bal_(L,H,m)(g; lo′, hi′).
- (iii) *Products.* Bal_(L,H,m)(f; lo, hi) and Bal_(L,H,n)(g; lo′, hi′) give Bal_(L,H,m+n) for (i, j) ↦ f(i)·g(j) with the counters lo(i) + lo′(j) and hi(i) + hi′(j). For a finite family, the product (x_i)_i ↦ Π_i f_i(x_i) has the sum of the masses, with the sums of the counters; the empty product is the constant 1 with counters 0.
- (iv) *One term.* If |x| ≤ 2^m and x ∈ 2^(−L·m)·ℤ, the one-term family x with counters 0 has mass m; multiplying a certified f by such an x of mass n gives mass m + n.
- (v) *Sums.* If f_j has Bal_(L,H,m) for every j in a finite set J, with one pair of counters for all j, then Σ_j f_j has Bal_(L,H,n) whenever ⌈log₂|J|⌉ + m ≤ n; the same holds for the disjoint union of the families f_j, each with its own counters.
- (vi) If f(i) ∈ 2^(H·hi(i) − L·m)·ℤ for every i, the high clause holds.
- (vii) *Meaning.* Let F_(l,u) be the sum of the f(i) with lo(i) = l and hi(i) = u, and F_l = Σ_u F_(l,u). Then Bal_(L,H,m)(f; lo, hi) holds if and only if Σ_l 2^(L·l)·|F_l| ≤ 2^m and F_(l,u) ∈ 2^(H·u − L·m)·ℤ for all l, u.

Route. (i) The low clause with t(l) = [l > b] and c = −(z + m) is admissible, as L·l ≥ L·(b + 1) ≥ z + m for l > b, so the terms with lo > b sum to at most 2^(−z) in absolute value. The high clause with t(l, u) = [l ≤ b < u] and c = z + L·m is admissible, as H·u ≥ z + L·m for u > b, so the terms with lo ≤ b < hi sum to a multiple of 2^z; conclude by 2.1(i). (iii) For fixed l the test b ↦ t(l + b) is admissible for g at c + L·l, so t′(l) = Σ_j g(j)·t(l + lo′(j)) has |t′(l)| ≤ 2^(c + n + L·l) and is a test for f at c + n. In the high clause, t′(l, u) = Σ_j g(j)·t(l + lo′(j), u + hi′(j)) is a test for f at c − L·n. Finite products follow by induction on the family. (v) 2.1(vii) for the low clause; multiples of 2^(c − L·m) are multiples of 2^(c − L·n) and add. (ii), (iv) and (vi) follow from the definitions. (vii) Σ_i f(i)·t(lo(i)) = Σ_l F_l·t(l) and Σ_i f(i)·t(lo(i), hi(i)) = Σ_(l,u) F_(l,u)·t(l, u). The low clause at c = 0 and t(l) = ±2^(L·l), with the sign of F_l, gives the first bound; the high clause at c = 0 with the test equal to 2^(−H·u) at one pair (l, u) and 0 elsewhere gives the second; the converse is the triangle inequality and the addition of multiples.

Remark (tables with two exponents). The tables of ArithmeticTensorPrices §6.1 carry the same two-error bookkeeping in another packaging. By (vii), for nonempty I, a certificate of (f; lo, hi) at (L, H, m) gives a table over ℂ with rows the values l of lo, columns the values u of hi, entries F_(l,u), row exponents L·l − m and column exponents H·u − L·m, whose total is Σ_i f(i). Conversely, a table of rationals with these exponents and rows R gives a certificate at mass m + ⌈log₂|R|⌉: a table bounds each row sum on its own, a certificate their sum weighted by 2^(L·l). The cut (i) asks no bound on the number of rows, where trimming (ArithmeticTensorPrices §6.2) asks |R| ≤ 2^b. The packaging by tests with counters, and the cut, are the library's.

The manuscript compares tensor powers with two errors at a rate (ATG Definition 5.1, p. 12: X^⊗n = P_n + G_n + L_n with G_n ∈ 2^(cn)·ℤ and |L_n| ≤ 2^(−cn)), calls a term a high or a low error at a level (ATG Section 9.2, p. 37) and discards low and high corrections by two cutoffs (ATG Lemma 9.2, p. 37, and Corollary 5.11, p. 17); the library has one z for both errors on single rationals, and the two cutoffs become the counters of a certificate and its cut.

*Needs:* §2.1.

Locators: OAI26lib HeckeWeil/Flats/Balance.lean (Ent, Balance, Balance.mono, Balance.transfer, Balance.zero, Balance.cut, Balance.pair, Balance.unit, Balance.scalar, Balance.pi, Balance.sigma, Balance.sum, Balance.high_of_ent). (vii) has no counterpart there.

*Status:* definitions; (i)–(vii) T1.

**Checks.**

- *A cut at the edge.* For the one-term family f = 1 with lo = 5, hi = 0 and L = 1, the low clause at t(l) = 2^(c+l) forces m ≥ 5. With m = 5 and H ≥ 1, the cut at b ≤ 4 asks z + 5 ≤ b + 1, so z = 0 at b = 4; indeed 1 ≈_0 0, while 1 is not 1-close to 0 (|1 − 2d| ≥ 1 > 1/2).
- *The weights see the counters.* f = (1, −1) with lo = (0, 1), hi = (0, 0) and L = 1 has Σ_i f(i) = 0, but F_0 = 1 and F_1 = −1 give Σ_l 2^l·|F_l| = 3, so by (vii) its least mass is 2. A certificate that bounded |Σ_i f(i)| alone would allow mass 0, and the cut at b = 0, z = 1 and H ≥ 1 would then claim 0 ≈_1 1, which is false (2.1, Checks).
- *The high clause fixes a denominator.* The one-term family 1/2 with counters 0 has mass m exactly when 1/2 ≤ 2^m and 1/2 ∈ 2^(−L·m)·ℤ, that is, when L·m ≥ 1.

### Examples

The three closeness Checks (2.1); a cut at the edge, a cancelling pair and a one-term denominator (2.2).

### Dependencies

2.1 needs ArithmeticTensorPrices §§3.1 and 3.6. 2.2 needs 2.1.

## Layer 3: circuits on encoded types

Gate counts of maps between encoded types, by derivations over the binary basis; sign sums, permutation calls and tagged functions; and the cost rules the family uses.

### 3.1 Encodings and gate counts

(a) An *encoding* of a type α is an injective map from α into the words {0,1}^Π on a set Π of *pins*; its *width* is |Π|, and 0 when Π is infinite, as Mathlib `Nat.card` counts. The standard encodings are:
- a bit, on one pin; {0, …, n − 1} by numerals on ⌈log₂ n⌉ bits; {0,1}^n by its n bits;
- ℤ(m) by the offset code z ↦ z + m on ⌈log₂(2m + 1)⌉ bits (BooleanCircuitsAndBitArithmetic §4.3);
- an option of α by the option code of BooleanCircuitsAndBitArithmetic §7.3: a flag pin and the pins of α, the flag 1 and the code of a at a present value a, all pins 0 at the empty option;
- the signs −1, 0, 1 as an option of a bit: 0 is the empty option, −1 the bit 1 and +1 the bit 0, so their codes (flag, bit) are (1, 1), (0, 0) and (1, 0);
- products, finite families and records field by field, by concatenation;
- a natural number by its binary digits on infinitely many pins, and an integer by the digits of its positive part and of its negative part.

When Π is finite, an encoding of α is, after numbering the pins, an encoding of α on width α bits in the sense of BooleanCircuitsAndBitArithmetic §7.2, whose validity test rule (11) of 3.3 uses; the notion here differs only in allowing infinitely many pins, as for ℕ and ℤ.

For encoded types α, β and k ∈ ℕ, a map f : α → β *has k gates*, written Gates(f, k), when the pin bits of f(a), as functions of a ∈ α, are derivable over the basis B₂ of binary Boolean functions in at most k steps from the pin bits of a: a derivation of BooleanCircuitsAndBitArithmetic §1.5 whose set of situations is α, with the constant signals free. When α and β have finitely many pins this says, by the first bullet of BooleanCircuitsAndBitArithmetic §1.5, that some circuit over B₂ with at most k gates maps the code of every a ∈ α to the code of f(a); words that are no codes are unconstrained. The library's derivations also allow moves, compositions of an available signal with a map of the situations from a given set; Gates uses none.

*Needs:* BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3; Mathlib `Nat.card`, `Nat.clog`.

Locators: OAI26lib HeckeWeil/Flats/Wire/Deck.lean (Signals, Op, Makes, Bus, width, Cost, Gates), Wire/Basic.lean (the encodings of Bool, Prop and Unit), Wire/Nat.lean (the encodings of ℕ and of Fin n, width_fin, Bits), Wire/Int.lean (the encoding of ℤ, Signed), Wire/Bus.lean (the encoding of Option), Sign.lean (signEquiv, width_sign).

*Status:* definitions.

**Checks.**

- *Gates sees only codes.* On α = {0, 3} ⊆ {0, 1, 2, 3} with numerals on 2 bits, the map a ↦ [a = 3] is its low bit, with no gate; on all four codes it needs one gate (the conjunction of the two bits).
- *The sign code.* The words of two pins (flag, bit) code 0, −1 and +1 as (0, 0), (1, 1) and (1, 0); the word (0, 1) is no code.
- *Width.* The naturals have width 0, as their pins are infinitely many; the signs have width 2, and ℤ(2) has width ⌈log₂ 5⌉ = 3.

### 3.2 Sign sums, permutation calls and tagged functions

(b) For an encoded type α and g, k ∈ ℕ, a function f : α → ℚ is a *sign sum with g guesses and k gates*, written Checks(f, g, k), if for some b ≤ g and some s : α × {0,1}^b → {−1, 0, 1} with Gates(s, k), f(x) = Σ_(u ∈ {0,1}^b) s(x, u) for every x.

A *permutation call* of arity n and width w is a triple c = (dst, src, tgt) with dst : {0, …, n − 1} → {0, …, n − 1} and src, tgt : {0, …, n − 1} → {0,1}^w. It is *valid* if dst is bijective and tgt(dst(i)) = src(i) for every i, and its *value* is [c valid]. The *idle call* has dst the identity and every word 0. Calls are encoded field by field.

A function f : α → ℚ is *tagged*, written Tagged(f, n, w, N, g, k), if for some t ≤ N and some F : α × (calls of arity n and width w)^t → ℚ with Checks(F, g, k),

    f(x) = Σ_(c_1, …, c_t) F(x, c_1, …, c_t) · Π_(i ≤ t) [c_i valid]   for every x,

the sum running over all t-tuples of calls. The pins of the calls are inputs of F, not guesses.

- The idle call is valid.
- A valid call has tgt = src ∘ dst⁻¹, so for each bijective dst and each src exactly one tgt makes the call valid, and the calls of arity n and width w with value 1 number n!·2^(n·w).
- A sign sum takes integer values, and so does a tagged function.

The manuscript uses the tagged permutation of its reference [32, Definition 8.1] (ATG Section 11, p. 50): it has 2^g words and an address at each output, the output being the input at its address. A valid call carries instead the destination of each input, which is the same tensor after inverting the permutation, and it has any arity.

*Needs:* §3.1; Mathlib `SignType`, `Function.Bijective`.

Locators: OAI26lib HeckeWeil/Flats/CheckSpec.lean (Checks, Call, Call.Valid, Call.eval, Call.idle, Call.valid_idle, Call.eval_idle, Tagged).

*Status:* definitions; the three bullets T1.

**Checks.**

- *Validity.* For n = w = 1 there are 4 triples, of which the 2 with tgt = src are valid, as n!·2^(n·w) = 2 says. The call with dst constant on two positions is invalid whatever the words.
- *No calls.* With t = 0, Tagged(f, n, w, N, g, k) is Checks(f, g, k): there is one empty tuple of calls, and the empty product is 1.
- *Integer values.* The constant 2 is a sign sum with one guess and no gate (s ≡ +1, a constant code); the constant 1/2 is none.

### 3.3 Cost rules

(c) The following rules hold for encoded types and maps between them; "beyond the inputs" means that if the arguments have Gates with k and l then the result has Gates with k + l plus the count named.
1. *Composition.* Gates(f, k) and Gates(g, l) give Gates(g ∘ f, k + l).
2. *Pairing.* Gates(f, k) and Gates(f′, l) give Gates(a ↦ (f(a), f′(a)), k + l).
3. *Free maps.* A map whose output pins are input pins or constants has Gates with 0, and Gates(f, k) with f = f′ pointwise gives Gates(f′, k): projections and changes of encoding along equalities are free.
4. *One gate.* Every binary Boolean function, and every unary one, has Gates with 1.
5. *Maps between finite types.* Every map f : α → β between types with finitely many pins, α finite, has Gates with 64·(1 + |α|)·(width β + width α).
6. *Products of signs.* For a finite ι and a subset t of ι, the map (s_i)_(i∈ι) ↦ Π_(i∈t) s_i on families of signs has Gates with 65536·|ι|.
7. *Linear arithmetic on naturals.* For maps x, y from a finite set of situations to ℕ whose values have at most n binary digits, x + y, [x < y] and the truncated difference x − y cost 16·n beyond the inputs.
8. *Multiplication.* x·y costs span(x)·2048·(1 + span(x) + span(y)) beyond the inputs, where span(x) is the number of binary digits of the largest value of x over the situations.
9. *Quotient and remainder.* (x/y, x mod y), with x/0 = 0 and x mod 0 = x, costs span(x)·65536·(1 + span(x) + span(y)) beyond the inputs.
10. *The integer of a member of ℤ(m)* has Gates with 65536·(1 + ⌈log₂ m⌉).
11. *Validity.* Call an encoding of α *ready* if the map (u, p, p′) ↦ (p ∧ [u is a code], p′ ∧ [every pin of u is 0]), on words u of its pins and bits p, p′, has Gates with 1024·width α. Bits, numerals, ℤ(m), and options, products and finite families of ready encodings with finitely many pins are ready; so the validity test of a ready encoding has Gates with 1024·width α.

Route. (1)–(4) are laws of derivations (BooleanCircuitsAndBitArithmetic §1.5) and one step of a derivation: composition is the pullback of the derivation for g along f followed by transitivity, pairing is union, a free map needs no step, its output pins being input pins or constants, and one gate is one step. A complete route from BooleanCircuitsAndBitArithmetic is written for every other rule but (9), with smaller counts than the library's, which are their corollaries:
- (5) If width α = 0, α has at most one element and every output pin is constant on α. Otherwise each a ∈ α has an indicator [u = code(a)], a conjunction of width α literals, with at most width α gates, and each output pin is the disjunction of the indicators of the a whose image has that pin 1, with at most |α| − 1 gates: at most |α|·(width α + width β) in all (BooleanCircuitsAndBitArithmetic §§1.1 and 1.4).
- (6) The product is 0 exactly when some factor is, and otherwise has the parity of its factors −1: its flag is the conjunction of the flags in t and its bit is that flag and the exclusive or of the bits in t, at most 2|t| − 1 gates; the empty product is the constant +1.
- (7) The digits of the values beyond the n-th are constant 0, hence free; BooleanCircuitsAndBitArithmetic §§5.1, 5.3 and 5.2 give x + y, [x < y] and (x − y mod 2^n, [x < y]) with at most 5n − 3, 4n − 3 and 5n − 3 gates for n ≥ 1, and n conjunctions with the negated borrow truncate the difference; for n = 0 every value is 0.
- (8) BooleanCircuitsAndBitArithmetic §6.1 with a = span(x) and b = span(y): at most a·b + (b − 1)(5a − 3) ≤ 6·a·b gates; if a or b is 0 the product is 0.
- (10) The code is the numeral u = z + m on w = ⌈log₂(2m + 1)⌉ bits, and the positive and negative parts of z are the truncated differences u − m and m − u, at most 2·(6w − 3) gates by (7) with a constant operand; w ≤ ⌈log₂ m⌉ + 2 for m ≥ 1, and m = 0 needs no gate.
- (11) By induction on the type, the validity bit and the all-zero bit together have at most 4·width α − 2 gates when width α ≥ 1, and are constants when width α = 0: for numerals and the offset code on w ≥ 1 bits, the test of BooleanCircuitsAndBitArithmetic §7.2 (at most w gates) and the negated disjunction of the w bits (at most w gates); for products and families, one conjunction for each bit and each factor of positive width after the first, the constant bits of a factor of width 0 entering free (rule (3)); for an option with flag f of a payload of width at least 1, the bits (f ∧ valid) ∨ (¬f ∧ zero) and ¬f ∧ zero, three gates more for one pin more (BooleanCircuitsAndBitArithmetic §7.3); for an option of a payload of width 0, whose two bits are constants, the validity bit 1 (or ¬f when the payload type is empty) and the all-zero bit ¬f, one gate for its one pin. Two conjunctions with p and p′ then give at most 4·width α ≤ 1024·width α, and none when the two bits are constants.
- (9) BooleanCircuitsAndBitArithmetic §6.2 gives it when span(y) ≤ span(x), with at most 8a² + 5a − 1 gates for a = span(x) ≥ 1; in general the route is the library's: one loop over the binary digits of x, each turn a comparison and a conditional subtraction.

The library's steps: a binary function is one step of a derivation; addition and subtraction by recursion on the number of digits, the carry or borrow of the lowest digits being a majority of three bits, within 16 gates per digit, and comparison the last borrow; multiplication and quotient with remainder by one loop over the binary digits of x, each turn a conditional addition for the product and a comparison with a conditional subtraction for the quotient; the product of signs by induction on the family from the truth table of one product; validity by the class of ready encodings, closed under products, finite families and options. BooleanCircuitsAndBitArithmetic §§1.3–1.4, 2.1, 5.1–5.3, 6.1–6.2 and 7.1–7.3 have these constructions on fixed-width words with exact counts; the constants (1)–(11) are the library's, the ones the family cites.

*Needs:* §3.1; BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2 and 7.3; Mathlib `Nat.clog`.

Locators: OAI26lib HeckeWeil/Flats/Wire/Deck.lean (Makes.trans, Makes.union, Makes.weaken, Cost.bind, Cost.map), Wire/Basic.lean (Gates.binary, Gates.unary), Sign.lean (Gates.truth, Gates.mul_sign, Gates.prod_sign), Wire/Nat.lean (span, addNat, ltNat, subNat), Wire/Arith.lean (bitloop, mulNat, qrNat), Wire/Int.lean (Signed.svalue), Wire/Bus.lean (Valid, Ready, Ready.test, the instances of Ready for products, finite families and Option).

*Status:* T2. Composition, pairing, projections and the single gate are proved directly in the library; its other counts are closed there by its own tactics and are taken here from the statements of its rules. The complete routes above make (1)–(8), (10) and (11) T1 given BooleanCircuitsAndBitArithmetic, and (9) when span(y) ≤ span(x).

**Checks.**

- *The mask in (6).* The product of the signs (0, −1) is 0: the flags give 0 and the exclusive or of the bits gives 1, which the flag masks to the code (0, 0). Without the mask the result would be the word (0, 1), which is no code. The product of (−1, −1) has flag 1 and bit 0, the code of +1.
- *Truncation in (7).* For x = 3 and y = 5 on n = 3 digits, the borrow is 1 and the truncated difference 0, while the difference modulo 8 is 6.
- *Why validity carries the all-zero bit.* An option needs the all-zero bit of its payload, and an option of an option needs that bit again one level down; computing it beside the validity bit keeps the count linear in the width, three gates per level.

### Examples

Codes on a two-element subset, the sign code and three widths (3.1); the valid calls for n = w = 1, tagging without calls and integer values (3.2); masks, truncation and nested options (3.3).

### Dependencies

3.1 needs BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3. 3.2 needs 3.1. 3.3 needs 3.1 and BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2 and 7.3.

## Layer 4: sorting and batched lookup

The network the family runs on records, and the gate bounds it uses for stable sorting, filling and lookup, all from the networks and counts of BooleanCircuitsAndBitArithmetic.

### 4.1 The mirror network in layers

(a) For h ∈ ℕ the *positions* are {0, …, 2^h − 1}. A *layer* is given by a bit b < h and a mask m < 2^h whose bit b is 1: position i is paired with i ⊕ m (bitwise exclusive or), and, for a given relation ≤ on records, the two records are exchanged unless the one at the position whose bit b is 0 is ≤ the other, so that this position receives the smaller record when ≤ is a linear order. The network N_h is empty for h = 0, and N_(h+1) is N_h acting on both halves, then the layer with mask 2^(h+1) − 1 and bit h, then the merge M_h on both halves, where M_0 is empty and M_(j+1) is the layer with mask 2^j and bit j followed by M_j on both halves. So N_h runs, for m = 1, …, h, on every aligned block of 2^m positions the layer joining each position to its mirror image in the block, then the layers with masks 2^(m−2), …, 1: h(h + 1)/2 layers, each of 2^(h−1) comparators with the minimum on the smaller position. In the Lean file a layer acting on records is `layerStep`, M_j and N_h are the lists of their layers (bit, mask) `mergeLayers` and `mirrorLayers`, and `runLayers` runs a list of layers from the first.

- (i) N_h has at most h² layers. For every relation ≤ on a set R and every x : positions → R, the output is x ∘ π for a permutation π of the positions. For every map κ from R to a linear order, with records compared through κ, the values of κ on the output are nondecreasing. The last two sentences, for the relation through κ, are `runLayers_mirrorLayers_sorts`.

Route. Each layer permutes the records along an involution of the positions, so the output is x ∘ π. A layer is a stage of 2^(h−1) disjoint comparators of ComparisonSortingAndSelection §4.1, and κ of the output of a layer is that stage applied to κ ∘ x, the record kept below having the smaller κ-value. N_h is the bitonic sorting network of BooleanCircuitsAndBitArithmetic §8.4 in its mirror form: the first stage of phase m joins each position of an aligned block of 2^m to its mirror image, and the later stages are the bitonic merge of BooleanCircuitsAndBitArithmetic §8.3 on each half. That form sorts every linear order, so κ of the output is nondecreasing; its argument passes through ComparisonSortingAndSelection §4.2 to inputs of 0s and 1s and through the clause of BooleanCircuitsAndBitArithmetic §8.3 on cyclic rotations, since an interval of 1s, like the complement of an interval of 0s, is a cyclic interval. The count: L(h + 1) = L(h) + 1 + h, so L(h) = h(h + 1)/2 ≤ h².

*Needs:* BooleanCircuitsAndBitArithmetic §§8.3 and 8.4; ComparisonSortingAndSelection §§4.1 and 4.2.

Locators: OAI26lib HeckeWeil/Flats/Sort/Pass.lean (Pass, Pass.peer, Pass.step, act, perm, natural, Pass.lift, pivot, Tent, merge, network, length_network, merge_sort, network_sort, sorted).

*Status:* definition; (i) T1 given ComparisonSortingAndSelection §4.2 and BooleanCircuitsAndBitArithmetic §§8.3–8.4.

**Checks.**

- *h = 2.* The layers are the pairs {0, 1}, {2, 3}; then {0, 3}, {1, 2}; then {0, 1}, {2, 3}. The input 1, 0, 1, 0 becomes 0, 1, 0, 1 after the first layer and 0, 0, 1, 1 after the second, and the third changes nothing. For h ≤ 4, N_h sorts every input of 0s and 1s, with 0, 1, 3, 6 and 10 layers.
- *Mirror against directed.* In the directed form of BooleanCircuitsAndBitArithmetic §8.4 the comparator of the first phase between positions 2 and 3 puts the minimum on position 3; in N_2 every comparator puts it on the smaller position.
- *Any relation.* For the empty relation every pair is exchanged in every layer, and the output is still a permutation of the input.

### 4.2 Stable sorting, forward fill and batched lookup

For n, w ∈ ℕ put C_sort(n, w) = 2^64·(1 + n)·(1 + ⌈log₂ n⌉)²·(1 + ⌈log₂ n⌉ + w).

- (ii) *Stable sorting.* Let α be linearly ordered with an encoding of finite width whose comparison (x, y) ↦ [x ≤ y] has Gates with k, and β encoded with finite width. For κ : {0, …, n − 1} → α let σ = Mathlib `Tuple.sort` κ, the stable sorting permutation. Then (κ, δ) ↦ δ ∘ σ has Gates with C_sort(n, k + width α + width β); κ ↦ σ has Gates with C_sort(n, k + width α + ⌈log₂ n⌉), and κ ↦ σ⁻¹ with 2^32·C_sort(n, k + width α).
- (iii) *Forward fill.* For α encoded with finite width (no order is needed) and y : {0, …, n − 1} → (options of α), the map sending y to the family whose entry at i is the last y_j present with j ≤ i, or the empty option if there is none, has Gates with 65536·(1 + width α)·n.
- (iv) *Batched lookup.* For a finite set ι of addresses encoded with finite width, a finite set K of queries and α encoded with finite width, the map (d, a) ↦ d ∘ a, for d : ι → α and a : K → ι, has Gates with 2^80·C_sort(|ι| + |K|, width ι + width α).

Route. Put h = ⌈log₂ n⌉, and let S = h(h + 1)·2^h/4 be the comparator count of the bitonic network of BooleanCircuitsAndBitArithmetic §8.4; as 2^h ≤ 2n for n ≥ 1, S ≤ n·(1 + h)²/2. For n = 0 no gate is needed, nor when width α = 0, where α has at most one element and σ is the identity.
- (ii) The strict test [x < y] = ¬[y ≤ x] has k + 1 gates (rules (3) and (4) of 3.3). BooleanCircuitsAndBitArithmetic §9.2, with this test and the bitonic network, gives (κ, δ) ↦ (δ ∘ σ, σ), σ written by numerals on h bits, with at most S·(k + 7 + 6·width α + 8h + 4·width β) gates, and each of δ ∘ σ and σ is a subfunction (BooleanCircuitsAndBitArithmetic §1.2). As k + 7 + 6·width α + 8h + 4·width β ≤ 8·(1 + h + k + width α + width β), this is at most 4n·(1 + h)²·(1 + h + k + width α + width β), below C_sort. The inverse σ⁻¹ is `Tuple.sort` σ, the values of σ being distinct (Mathlib `Tuple.eq_sort_iff`): sort them again as numerals on h bits by BooleanCircuitsAndBitArithmetic §9.3, with S·(16h + 5) more gates, at most 12n·(1 + h)²·(1 + h + k + width α) in all.
- (iii) Code each entry by the option code (3.1). The output at 0 is y_0; at i ≥ 1 its flag is the disjunction of the flag of y_i and the previous output flag, and each payload bit a selector between the previous payload bit and that of y_i, controlled by the flag of y_i (BooleanCircuitsAndBitArithmetic, Conventions, "Selectors"): at most (n − 1)·(1 + 3·width α) gates. The payload stays 0 while no entry is present.
- (iv) BooleanCircuitsAndBitArithmetic §10.1, with all of ι as table records (their addresses are constants, so every query finds its address), the codes of ι compared as numerals, and the bitonic network on 2^h wires for N = |ι| + |K|, h = ⌈log₂ N⌉: Z₁ + Z₂ ≤ S·(8·width ι + 24h + 8·width α + 14) gates for the two sorts and 3·width α·N for the selectors, at most 15N·(1 + h)²·(1 + h + width ι + width α) in all. If width ι = 0 or width α = 0 no gate is needed.

The library's own routes: records (padding bit, key, position, data) padded to 2^h positions and sorted by N_h; and memory records followed by query records sorted by address and forward-filled.

*Needs:* §§3.1 and 3.3; BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3 and 10.1; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`.

Locators: OAI26lib HeckeWeil/Flats/Sort/Reorder.lean (reorder, sortIdx, sortRank, sortRank_eq, sortCost, Gates.reorder_wire, Gates.sortIdx_wire, Gates.sortRank_wire), Sort/Batch.lean (fill, fill_rule, Gates.fill_wire, deliver_batch, batch, Gates.batch_wire).

*Status:* (ii)–(iv) T1 given BooleanCircuitsAndBitArithmetic §§8.4, 9.2, 9.3 and 10.1.

**Checks.**

- *Stability.* Keys (1, 0, 1) give σ = (1, 0, 2): the data (a, b, c) come out as (b, a, c). The permutation (1, 2, 0) also makes the keys nondecreasing, but it is not stable and is not `Tuple.sort`.
- *Forward, not backward.* The fill sends (none, a, none, b, none) to (none, a, a, b, b); a backward fill would give (a, a, b, b, none).
- *Lookup.* For ι = {0, 1}, K = {0, 1, 2}, a = (1, 0, 1) and d = (x, y), the lookup gives (y, x, y).

### Examples

The network for h = 2, the two directions of a comparator and the empty relation (4.1); a stable and an unstable order, a fill and a lookup (4.2).

### Dependencies

4.1 needs BooleanCircuitsAndBitArithmetic §§8.3 and 8.4 and ComparisonSortingAndSelection §§4.1 and 4.2. 4.2 needs 3.1 and 3.3, and BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3 and 10.1.

## Layer 5: certificates of an upper price

A calculus of payments: a function on a finite set with a view on the points of ℝ^k is *paid* at a cost when eight rules derive it, and a payment bounds every exact price of the function from above.

### 5.1 Paid functions

Fix k ∈ ℕ; points are those of ℝ^k, and views are views on the points of ℝ^k (Conventions). For a finite set X, a view V of X, f : X → ℚ and a ∈ ℝ, f is *paid at a under V*, written Paid(V, f, a), if this follows by finitely many applications of eight rules:
- (mono) Paid(V, f, a) and a ≤ b give Paid(V, f, b);
- (zero) Paid(V, 0, a) for every real a;
- (here) if f is seen at one point p, then Paid(V, f, 0);
- (mul) Paid(V, f, a) and Paid(V, g, b) give Paid(V, f·g, a + b);
- (pull) if Paid(V, f, a), Y is finite, s : Y → X, and W is a view of Y that sees at least what the pull-back of V along s sees (y ~_q y′ under W implies s(y) ~_q s(y′) under V, at every point q), then Paid(W, f ∘ s, a);
- (wires) for a finite set I, finite sets Y_i and points p_i, q_i (i ∈ I): if Paid(V × Π_i J_i, f, a) on X × Π_i Y_i, where J_i is the view of Y_i in which p_i and q_i see everything and every other point nothing, then Paid(V, x ↦ Σ_(y ∈ Π_i Y_i) f(x, y), a + Σ_i ‖p_i − q_i‖·⌈log₂|Y_i|⌉);
- (mix) if Paid(V, f_i, a) for every i in a finite set I, r ≥ 0, and every point of the support of V lies within r of a point p, then Paid(V, Σ_i f_i, a + 8·k·r·⌈log₂|I|⌉);
- (place) if Paid(V, f, a), p ∈ ℝ^k and r > 0, then Paid(φ_*V, f, r·a) for φ(x) = r·x + p, the push-forward of ArithmeticTensorProductFormula §3.1.

- (i) Constant functions are paid at 0. Paid(V, f, a) gives Paid(V, c·f, a) for c ∈ ℚ, and Paid(W, f, a) for every view W of X that sees at least what V sees. A product of finitely many functions paid at costs a_i is paid at Σ_i a_i.

Route. (i) A constant is seen at every point (here); c·f by (mul) with the constant; a view that sees more by (pull) with s the identity; products by induction on the family, with (mul) and the empty product a constant.

The rules are the library's; ArithmeticTensorPricesPartII §8.4(a) bounds prices from above by restrictions and moved legs, not by this calculus.

*Needs:* ArithmeticTensorProductFormula §3.1; Mathlib `EuclideanSpace`, `Nat.clog`.

Locators: OAI26lib HeckeWeil/Flats/Paid.lean (Point, joint, Paid, Paid.const, Paid.congr, Paid.mul_left, Paid.weaker, Paid.prod); ExtendedRiemannHypothesis/Price/View/Defs.lean (View, View.Has, the order of views, View.atom, View.comap, View.map, View.prod, View.pi).

*Status:* definition; (i) T1.

**Checks.**

- *Negative costs.* Only the zero function is paid at a negative cost, by induction on the rules: (here) costs 0, the costs added by (wires) and (mix) are at least 0, and (place) multiplies by r > 0.
- *A wire.* The wire (y, y′) ↦ [y = y′] on Y × Y, with y seen at p and y′ at q, is paid at ‖p − q‖·⌈log₂|Y|⌉: [y = z]·[z = y′] is paid at 0 under the view adding z at p and q (here, twice, and mul), and (wires) sums out z. When p ≠ q and |Y| ≥ 2 it is seen at no single point, so (here) alone does not pay it; for |Y| = 1 it is the constant 1, paid at 0.

### 5.2 Soundness of payments against exact prices

- (ii) *Soundness.* If L is a layout of a finite set X on ℝ^k (ArithmeticTensorProductFormula §2.2) and Paid(view of L, f, a), then H(L, f) ≤ a·ln 2 for every exact price H on ℝ^k over ℚ (ArithmeticTensorProductFormula §2.3).

The ln 2 converts the cost, in bits, to the nats of the price.

*Needs:* §5.1; ArithmeticTensorProductFormula §§2.2 and 2.3.

Locators: OAI26lib HeckeWeil/Flats/Barrier/Sound.lean (Trace, Trace.sound, bound): the statement is proved in the collection's Lean development, by induction on the rules.

*Status:* stated; proved in a later part: its route is ArithmeticTensorProductFormulaPartV §8(b).

**Checks.**

- *Zero.* For f = 0, H(L, 0) = −∞, so (ii) holds at every cost, negative ones included (5.1, Checks).
- *The ceiling is not tight.* For the wire of 5.1 on |Y| = 3 letters the payment gives ‖p − q‖·2·ln 2 ≈ 1.386·‖p − q‖, while the wire on 3 letters has the exact price ‖p − q‖·ln 3 ≈ 1.099·‖p − q‖ (ArithmeticTensorProductFormula §2.3, Checks); for |Y| = 4 the two agree.

### Examples

Negative costs, a wire and its exact price (5.1, 5.2).

### Dependencies

5.1 needs ArithmeticTensorProductFormula §3.1. 5.2 needs 5.1 and ArithmeticTensorProductFormula §§2.2 and 2.3.

## Layer 6: the objects at a scale and the compression property

Fix a scale c (1.1) of dimension k, and put n_pg = 2k·(P/q/T), n_ex = T² − T²/r^1000, n_sc = T²/r^2000, n_set = P/J^8, C_w = P·s^128, w_top = h·s^104, e_cmd = r³·E, C_pl = E/J^6, e_net = E·s^400 and n_net = e_net/H.

### 6.1 Pages, sockets and taggable workers

(a) *Pages* are {0, …, n_pg − 1}. An *exterior* x assigns a word of {0,1}^q to each pair (page, j) with j < n_ex, and a *scratch* u assigns one to each pair (page, j) with j < n_sc. *Addresses* are {0, …, n_ex + n_sc − 1}, and fetch(x, u, π, a) is x(π, a) for a < n_ex and u(π, a − n_ex) otherwise. *Slots* are pairs (page, i) with i < T; a *socket* assigns a word of {0,1}^q to each slot; a *setting* is a word of {0,1}^(n_set); an *input* is a pair (setting, socket); a *worker* is a function from inputs to ℚ; *ticks* are {0, …, T − 1}.

(b) A worker w is *taggable* if Tagged(w, 2^h, w_top, s, C_w, C_w) (3.2): calls of arity 2^h and width h·s^104, at most s of them, and a sign sum with at most P·s^128 guesses and gates, inputs encoded by their bits.

*Needs:* §§1.1, 3.1 and 3.2.

Locators: OAI26lib HeckeWeil/Flats/FeedbackSpec.lean (pageCount, extFill, innerFill, Page, Outer, Inner, Addr, Slot, Exterior, Scratch, Setting, Socket, Worker, workerCost, topWidth, Taggable, fetch).

*Status:* definitions.

**Checks.**

- *Taggable workers take integer values* (3.2). The constant worker 1 is taggable, with no call and a sign sum with no guess and no gate; the constant 1/2 is not.
- *Fetch.* fetch(x, u, π, n_ex) = u(π, 0): the first address past the exterior reads the scratch.

### 6.2 Commands and plans

(c) A *command* d consists of a setting d_set(t) for each tick t, an address d_adr(t, σ) for each tick t and slot σ, and an exponent e_d ∈ ℤ(e_cmd). On a worker w and an exterior x,

    d(w, x) = 2^(e_d) · Σ_u Π_t w(d_set(t), σ ↦ fetch(x, u, page of σ, d_adr(t, σ))),

the sum over all scratches u: each slot reads a chunk of its own page. A *plan* p consists of b ≤ C_pl and a map p_cmd from {0,1}^b to commands or none with Gates(p_cmd, C_pl), commands encoded field by field; p(w, x) is the sum over β ∈ {0,1}^b of d(w, x) for the β with p_cmd(β) = d, none contributing 0.

*Needs:* §§1.1, 3.1 and 6.1.

Locators: OAI26lib HeckeWeil/Flats/FeedbackSpec.lean (shellExp, planCost, Cmd, Plan, Cmd.socket, Cmd.eval, Plan.eval).

*Status:* definitions.

**Checks.**

- *The empty plan.* The plan with b = 0 whose single bit string gives none has p(w, x) = 0 for every w and x.
- *Exponents scale.* Of two commands that differ only in their exponents e and e + 1, the second has twice the value of the first on every worker and exterior.

### 6.3 Prepared networks and unlanings

(d) *Lanes* are the vectors of (ℤ/2)^dH, H of them, and *slices* are {0, …, H/q − 1}; an *unlaning* is a bijection υ from lanes to slices × {0, …, q − 1}. A *prepared network* g consists of:
- n ≤ n_net rows;
- an injection pin from the exterior pairs (page, j) into rows × slices;
- for each of six directions δ, a permutation step_δ of the rows and a lane shift shift_δ : rows → lanes;
- for each row v, a coordinate coord(v) < dH and a flag flag_v : ℤ(e_net) → {0, 1} with Gates(flag_v, h²);
- for each row v, a sign table sign_v : {0,1}^6 × {0,1}^6 × {0,1} × ℤ/2 × {0,1} → {−1, 0, 1}.

A *cell* is a pair (v, l) of a row and a lane, and a *cabling* β gives a bit β(v, l, δ) to each cell and direction. The *incoming bit* of (v, l) in direction δ is β(v′, l + shift_δ(v′), δ) with v′ = step_δ^(−1)(v). Its *exterior bit* is the bit υ(l)₂ of x(o) if pin(o) = (v, υ(l)₁), and 0 if no o has this image. For j ∈ ℤ(e_net),

    coeff_g(υ, x, j) = Σ_β Π_(v,l) sign_v(incoming bits of (v, l), (β(v, l, δ))_δ, exterior bit of (v, l), l_(coord v), flag_v(j)),

and g(υ, x) = Σ_j 2^j·coeff_g(υ, x, j).

An unlaning exists: there are H lanes, and slices × {0, …, q − 1} has (H/q)·q = H elements, as q divides H (1.1).

*Needs:* §§1.1, 3.1 and 6.1; Mathlib `ZMod`.

Locators: OAI26lib HeckeWeil/Flats/FeedbackSpec.lean (Lane, Slice, Unlane, card_lane, graphExp, graphSize, GraphIndex, Dir, Prepared, Prepared.input, Prepared.incoming, Prepared.atCell, Prepared.coeff, Prepared.eval).

*Status:* definitions; the existence of an unlaning T1.

**Checks.**

- *Unlanings.* H/q = 2^(20·dp), so each slice carries q lanes and υ is a bijection between sets of 2^dH elements.
- *A network of value 0.* A network one of whose rows has the sign table 0 everywhere has coeff_g = 0 at every j, so g(υ, x) = 0 for every υ and x.

### 6.4 The compression property

(e) *Feedback(c)*: there are a taggable worker w and an unlaning υ such that for every prepared network g some plan p has g(υ, x) ≈_(10·r·E) p(w, x) for every exterior x. The worker and the unlaning do not depend on g; the plan does.

The manuscript's compression lemma (ATG Lemma 10.1, p. 39) is the counterpart of Feedback; the comparison is made where its class is proved (8.1, (F)).

*Needs:* §§1.1, 2.1, 6.1, 6.2 and 6.3; BooleanCircuitsAndBitArithmetic §5.3.

Locators: OAI26lib HeckeWeil/Flats/FeedbackSpec.lean (Feedback).

*Status:* definition.

**Checks.**

- *High terms are free.* Let g have flags with flag_v(j) = 1 exactly when j ≥ 10·r·E (a comparison of the code of j with a constant, within h² gates by BooleanCircuitsAndBitArithmetic §5.3), and sign tables that vanish when the flag is 0. Then coeff_g(υ, x, j) = 0 for j < 10·r·E, so g(υ, x) is a multiple of 2^(10·r·E) and is (10·r·E)-close to 0, the value of the empty plan (6.2), for every worker.

### Examples

Integer values of workers and the scratch address (6.1); the empty plan and exponents (6.2); unlanings and a zero network (6.3); a network approximated by the empty plan (6.4).

### Dependencies

6.1 needs 1.1, 3.1 and 3.2. 6.2 needs 1.1, 3.1 and 6.1. 6.3 needs 1.1, 3.1 and 6.1. 6.4 needs 1.1, 2.1, 6.1, 6.2 and 6.3, and its Check needs BooleanCircuitsAndBitArithmetic §5.3.

## Layer 7: fast functions, acceleration and trips

Fix a scale c of dimension k. A *partition* is a bijection from the pages onto Tip_k × {0, …, P/q/T − 1}; one exists, as n_pg = 2k·(P/q/T). Put C_f = T^100000, e_f = E·s^300 and C_loc = e_f/H.

### 7.1 Fast functions

(a) A *fast function* f consists of:
- a, b ≤ C_f;
- a map f_inst from {0,1}^a to instructions or none with Gates(f_inst, C_f), an *instruction* being an exponent e ∈ ℤ(e_f) and, for each lane index i < H, a code κ_i ∈ {0,1}^b and a list ρ_i : {0, …, T/H − 1} → ticks;
- a *local function* ℓ : {0,1}^b × (inputs)^(T/H) → ℚ with Checks(ℓ, C_loc, C_loc).

For y : ticks → inputs, f(y) is the sum over β ∈ {0,1}^a of 2^e·Π_(i<H) ℓ(κ_i, y ∘ ρ_i) for the β with f_inst(β) = (e, κ, ρ), none contributing 0.

*Needs:* §§1.1, 3.1, 3.2 and 6.1.

Locators: OAI26lib HeckeWeil/Flats/SpeedSpec.lean (Tip, Partition, partition, Tick, Input, fastPublic, fastExp, fastCost, FastInst, Fast, Fast.eval).

*Status:* definitions; the existence of a partition T1.

**Checks.**

- *Partitions.* For k = 1 the tips are (−, 0) and (+, 0), and a partition splits the n_pg = 2·(P/q/T) pages into two halves, one at each pole ±e_0.

### 7.2 Socket and rail views; the return rail

(b) For a partition π, the *socket view* on ticks → sockets is the view in which the chunk at tick t and slot σ is seen exactly at the pole of the tip of π(page of σ). For a finite set A, the *rail view* on Tip_k → A is the view in which the letter at the tip τ is seen exactly at the pole of τ. The *return rail* of z : Tip_k → A is ret(z) = 1 if z(−, i) = z(+, i) for every i < k, and 0 otherwise.

- The return rail on A with |A| = 2^n is paid at 2k·n under the rail view: it is the product over i < k of the wires [z(−, i) = z(+, i)] between the poles −e_i and +e_i, at distance 2 (5.1, Checks, by (pull)), and 5.1(i) adds their costs.

*Needs:* §§5.1 and 7.1.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (pole, railView, returnRail, slotPole, socketView).

*Status:* definitions; the bullet T1.

**Checks.**

- *k = 1.* With A = {0,1}^n the return rail is the wire on A between −e_0 and +e_0, at distance 2, paid at 2n.

### 7.3 Acceleration

(c) *Speed(c)*: for every partition π and every taggable worker w there are a fast function f and d : (ticks → inputs) → ℚ with
1. Π_t w(y_t) ≈_(r⁵·E) f(y) + d(y) for every y;
2. |d(y)| ≤ 2^(E·s^400) for every y;
3. for every family of settings (θ_t)_t, Paid(socket view of π, (z_t)_t ↦ d((θ_t, z_t)_t), 2k·E − E/r^100).

The manuscript's acceleration theorem (ATG Theorem 9.1, p. 35) is the counterpart of Speed; the comparison is made where its class is proved (8.1, (S)).

*Needs:* §§1.1, 2.1, 5.1, 6.1, 7.1 and 7.2.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (fullPrice, speedSave, Speed).

*Status:* definition.

**Checks.**

- *Constant workers.* For the taggable worker w ≡ 1 (6.1), Π_t w(y_t) = 1, and the three clauses hold with d = 0 and the fast function with a = b = 0 whose one instruction has exponent 0 and local function ℓ ≡ 1 (a sign sum with no guess and no gate): f(y) = 1, and d = 0 is paid at every cost (zero). The cost 2k·E in clause 3 is the payment of a return rail on 2^E letters (7.2).

### 7.4 Trips

(d) *Trip(c)*: there are n ≤ E with E ≤ n + E/r^900, a finite set A with |A| = 2^n, and d : (Tip_k → A) → ℚ with ret(z) ≈_(r·E) d(z) and |d(z)| ≤ 2^(E·s^500) for every z, and Paid(rail view, d, 2k·E − E/r^500).

The manuscript's lower bound for opposite terminals (ATG Sections 6–8, pp. 18–33) is the counterpart of the failure of Trip; the comparison is made where it is proved (8.1, (B)).

*Needs:* §§1.1, 2.1, 5.1 and 7.2.

Locators: OAI26lib HeckeWeil/Flats/TripSpec.lean (tripSave, Trip).

*Status:* definition.

**Checks.**

- *The direct payment is no trip.* For d = ret, the payment of 7.2 costs 2k·n ≥ 2k·(E − E/r^900), which exceeds 2k·E − E/r^500, as 2k·E/r^900 < E/r^500 (2k < r^400, and these divisions are exact, 1.1). So the payment of a witness of Trip is below the direct payment 2k·n of the rail by E/r^500 − 2k·(E − n) ≥ E/r^500 − 2k·E/r^900 > 0, and below the full price 2k·E of 7.3 by E/r^500.

### Examples

The two tips of dimension 1 (7.1); the return rail of dimension 1 (7.2); a constant worker (7.3); the direct payment (7.4).

### Dependencies

7.1 needs 1.1, 3.1, 3.2 and 6.1. 7.2 needs 5.1 and 7.1. 7.3 needs 1.1, 2.1, 5.1, 6.1, 7.1 and 7.2. 7.4 needs 1.1, 2.1, 5.1 and 7.2.

## Layer 8: the four classes of the induction

### 8.1 The four classes

(F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 that some dual-test price over ℚ on ℝ^d has the Euclidean distance as wire pseudometric. The collection's induction on d takes four statements as classes. Each is stated here and proved in the later part named, at the term located.

- (F) *Feedback class:* for every k ≥ 1, if (F_(k+1)) fails, then Large_k(Feedback).
- (S) *Speed class:* for every k ≥ 2, if (F_(k+1)) fails, then Large_k(Speed).
- (D) *Diagonal class:* for every k ≥ 2, Large_k(Feedback implies (Speed implies Trip)).
- (B) *Barrier class:* for every k ≥ 2, if (F_k) holds, then Large_k(Trip fails).

At one scale of dimension k ≥ 2 the four conclusions meet: given the four classes, (F_k) and the failure of (F_(k+1)) give Large_k of Feedback, Speed, Feedback ⇒ (Speed ⇒ Trip) and the failure of Trip, hence Large_k(false) by 1.2(i), and 1.2(ii) gives a scale at which false holds. So the classes give (F_k) ⇒ (F_(k+1)) for every k ≥ 2; ArithmeticTensorProductFormulaPartIX §2(a) makes this the induction step. The hypothesis that (F_(k+1)) fails, in (F) and (S), is refuted by the finished family: the classes are used inside a proof by contradiction at each step. Hypotheses that a proof does not use are recorded in the part that proves the class; the library's instance of (D), for example, holds at every k and every scale.

*Needs:* §§1.2, 6.4, 7.3 and 7.4; ArithmeticTensorProductFormulaPartIII §2.1.

Locators: OAI26lib HeckeWeil/Flats/Goal.lean (SpeedAPI, DiagonalAPI, BarrierAPI), Press/FeedbackAPI.lean (FeedbackAPI), Euc/Frame.lean (Flat); the terms: Press/Result.lean (the FeedbackAPI instance, from a class of strategies, the stamp class 10.3 and the deployment class 9.4), Speed/Assemble.lean (speedAPI, from a class of boxes of Speed/Box.lean, itself taking the stamp class, one of the two routing classes and a class of frames, and from two classes of permutation routing), Diag/Close.lean (diagonalAPI), Barrier.lean (the BarrierAPI instance); the conclusion of the induction, Proof.lean (api).

*Status:* four statements; stated; proved in later parts: (F) in ArithmeticTensorProductFormulaPartVII §11.1, from the strategy class of ArithmeticTensorProductFormulaPartVI §3.8 and the stamp and deployment classes 10.3 and 9.4, its use of the failure of (F_(k+1)) outlined in ArithmeticTensorProductFormulaPartVI §7.1; (S) in ArithmeticTensorProductFormulaPartVIII §14.2(c); (D) in ArithmeticTensorProductFormulaPartIX §1; (B) in ArithmeticTensorProductFormulaPartV §10.

**Checks.**

- *Why the meeting needs k ≥ 1.* Large_0(false) holds, as no scale has dimension 0, so at k = 0 a meeting of conclusions would contradict nothing: 1.2(ii) needs k ≥ 1.
- *The diagonal class is scale-wise.* Large_k(Feedback ⇒ (Speed ⇒ Trip)) with Large_k(Feedback) and Large_k(Speed) gives Large_k(Trip) by 1.2(i). The weaker form "Large_k(Feedback) and Large_k(Speed) give Large_k(Trip)" follows from it but, for arbitrary properties of scales, not conversely: it holds vacuously when Large_k(Feedback) fails, whatever Trip does at the scales where Feedback and Speed hold.

### Examples

The meeting of the classes at one scale (8.1).

### Dependencies

8.1 needs 1.2, 6.4, 7.3 and 7.4, and ArithmeticTensorProductFormulaPartIII §2.1.

## Layer 9: exact deployment of tasks by one worker

Fix a scale c and put m_in = p^128, n_key = p^512, n_st = p^4096 (p the value 2^dp of the scale; in 9.4 a plan is also written p, as in 6.2), C_t = E/J^9 and quota = T² − T²/r^1100. Pages, addresses, fetch, scratches, commands and plans are those of Layer 6.

### 9.1 Processors, jobs, rosters and tasks

(a) A *processor* consists of a start state in {0,1}^(n_st), a query map from states to none or pairs (i, j) with i < m_in and j < q, a step map from (state, bit) to states and a finish map from states to {−1, 0, 1}. On chunks y : {0, …, m_in − 1} → {0,1}^q, one step reads bit j of y(i) for the queried (i, j), or the bit 0 for none, and applies the step map; the *output at arity m* is the finish value after 8·m·q steps from the start state. A *dictionary* assigns a processor to every size σ < m_in and every key in {0,1}^(n_key), with no bound on its description.

(b) A *job* consists of a size σ, a key and sources src : {0, …, m_in − 1} → pages × addresses. Its *uses* of a page π are #{i ≤ σ : src(i) lies on π}; its input at (x, u) is fetch(x, u, src(i)) for i ≤ σ and the zero word beyond; its output under a dictionary D is the output of D(σ, key) at arity σ + 1 on its input. A *roster* of n jobs consists of the jobs and an exponent e ∈ ℤ(e_cmd), and R(D, x) = 2^e·Σ_u Π_i (output of job i at (x, u)), the sum over the scratches u.

(c) A *task* t consists of a dictionary D, n ≤ C_t, b ≤ C_t, a map t_plan from {0,1}^b to rosters of n jobs or none with Gates(t_plan, C_t), and the *quota clause*: if t_plan(β) = R and R(D, x) ≠ 0, then the jobs of R use every page at most quota times in total. Its value is t(x) = Σ_β R(D, x) over the β with t_plan(β) = R.

*Needs:* §§1.1, 3.1, 6.1 and 6.2; Mathlib `SignType`.

Locators: OAI26lib HeckeWeil/Flats/TaskSpec.lean (maxInputs, keyBits, stateBits, Size, TaskKey, TaskState, Processor, Dictionary, Job, Roster, taskCost, quota, Processor.run, Processor.eval, Job.uses, Job.input, Job.eval, Roster.eval, Tasks, Tasks.eval).

*Status:* definitions.

**Checks.**

- *Uses count with multiplicity.* A job of size σ = 1 whose two sources lie on the same page uses that page twice.
- *Arity.* A job of size σ runs its processor for 8·(σ + 1)·q steps, so a job of size 0 still reads one chunk.
- *The quota binds only contributing rosters.* A task whose plan issues a roster that uses one page more than quota times satisfies the quota clause exactly when that roster has value 0 at every exterior.

### 9.2 A balanced split by multiplicative weights

Let h ≥ 2, Σ and C finite sets, n ∈ ℕ and κ : Σ × {0, …, n − 1} → C (the *column* that job j visits for σ). Give every cell (σ, b, a) ∈ Σ × {0, 1} × C the weight 1, and take the jobs j = 0, 1, …, n − 1 in turn. For a choice x ∈ {0, 1}, the update of a visited cell (σ, b, κ(σ, j)) replaces its weight w by min(w + ⌊w/h⌋ + 1, 2^(10h)) if b = x and by min(w − ⌊w/h⌋ + 1, 2^(10h)) if b ≠ x; other cells are unchanged. The bit x_j is 1 exactly when the total of the updated weights of the visited cells is smaller for x = 1 than for x = 0, and the update for x_j is then applied.

- If 2·|Σ|·(|C| + n) < 2^(10h), then for every σ ∈ Σ, every b ∈ {0, 1} and every a ∈ C,

      2h·#{j : κ(σ, j) = a, x_j = b} ≤ (h + 2)·#{j : κ(σ, j) = a} + 10h³.

Route. The two choices raise the total of all weights by at most 4 per σ together, the terms ±⌊w/h⌋ cancelling between them, so the chosen one raises it by at most 2|Σ|. After i jobs the total is at most 2|Σ|·(|C| + i) < 2^(10h), so no weight reaches the cap. At a fixed cell, a visit replaces w by at least w·(1 + 1/h) if b = x_j and by at least w·(1 − 1/h) otherwise, and h²·ln(1 + 1/h) ≥ h − 2 and h²·ln(1 − 1/h) ≥ −(h + 2) for h ≥ 2; so h²·ln w rises at each visit by at least 2h·[b = x_j] − (h + 2), from 0, and ends at most 10h³·ln 2 ≤ 10h³. Each x_j depends only on x_0, …, x_(j−1), so the sequence (x_j) is the unique fixed point of the rule.

The rule is the sequential colouring of RegretMinimizationAndEquilibria §2.3 at ε = 1/h, on the sets {j : κ(σ, j) = a}, with the increment ⌊w/h⌋ rounded down, 1 added at every visit, and the weights capped. The rounding and the cap change the potential, so the bound is not an instance of RegretMinimizationAndEquilibria §2.3: the route above carries its potential argument through for the rounded and capped weights, with its own constants.

*Needs:* Mathlib `Real.log`.

Locators: OAI26lib HeckeWeil/Flats/Deploy/Ballot.lean.

*Status:* T1.

**Checks.**

- *Rounding.* For h = 2, a fresh cell goes from 1 to 2 under either choice, so the first visits do not tell the colours apart; from 4 a cell goes to 7 if it agrees with the choice and to 3 if not.
- *Ties go to 0.* For h = 2, one σ, one column and three jobs, the rule gives x = (0, 0, 1). The first two jobs tie (updated totals 4 and 4, then 6 and 6) and take 0, leaving the weights 4 and 2 at the colours 0 and 1; the third gives the totals 7 for x = 1 and 9 for x = 0, and takes 1.

### 9.3 Lookups checked by a permutation call

Let ι be a finite nonempty set of addresses and K a finite set of queries, α a set of values, all encoded with finite width and with ready encodings (3.3, rule (11)), n ≥ |ι| + |K|, and w at least the width of a record (address, value, position). For a table d : ι → α, claims v : K → α at addresses a : K → ι, and a call c of arity n and width w, list the n records: the table records (i, d(i)) for i ∈ ι, the claim records (a(κ), v(κ)) for κ ∈ K, and padding records repeating one table record. The *test* on c asks two things: src(i) is the code on w bits of the i-th record with its position i, for every i; and the records read off tgt, each with its original position, increase in (address, position), addresses compared by their codes read as numerals, and records with equal addresses carry equal values.
- c passes the test and is valid if and only if v = d ∘ a and c is the call of the stable sorting permutation σ of the record addresses, in that order: dst = σ⁻¹, src the records and tgt = src ∘ σ.
- The test has Gates with 2^50·(1 + n)·(1 + w).

Route. By the first clause of the test, a valid call presents the arrangement tgt = src ∘ dst⁻¹ of the records with their positions, a permutation of them. It increases in (address, position) exactly when dst⁻¹ is the stable sorting permutation (Mathlib `Tuple.eq_sort_iff`). Every address of ι carries a table record with its true value, so equal values at equal addresses says v = d ∘ a. This is BooleanCircuitsAndBitArithmetic §10.4 in its form without the tag, with the permutation given as a valid call and its adjacent condition read as "equal addresses carry equal values". The gate count is the library's.

*Needs:* §§3.2 and 3.3; BooleanCircuitsAndBitArithmetic §10.4; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`.

Locators: OAI26lib HeckeWeil/Flats/Deploy/LoadTag.lean (Log, Agrees, key, ordered, ordered_iff, call, valid_call, test, test_iff, test_gates, records, agrees_records, verify, witness, verify_iff); Sort/Batch.lean (serial, the code of an address read as a numeral, which key and ordered compare).

*Status:* T2: the equivalence T1 given BooleanCircuitsAndBitArithmetic §10.4; the count is the library's, closed there by its tactics.

**Checks.**

- *A wrong claim.* For ι = {0, 1}, d = (5, 7), K = {0}, a = (1) and n = 3, the claim v = (5) fails for every valid call: src must be the codes of ((0, 5), 0), ((1, 7), 1) and ((1, 5), 2), so tgt is a rearrangement of them, in which the records (1, 7) and (1, 5) share an address and not a value. With v = (7) exactly one valid call passes: dst the identity and tgt = src.
- *The clause on src is needed.* Without it, for v = (5) the call with dst the identity and src = tgt the codes of ((0, 5), 0), ((1, 7), 1) and ((1, 7), 2) is valid, and its records increase in (address, position) and agree at address 1: a test of tgt alone accepts the wrong claim.

### 9.4 Exact deployment

(d) *Deploy(c)*: some taggable worker w (6.1) has, for every task t, a plan p (6.2) with t(x) = p(w, x) for every exterior x, exactly. The *deployment class* is the statement that Large_k(Deploy) holds for every k.

- Deploy(c) holds at every scale c; hence the deployment class holds.

Route (T2, the library's steps).
1. *One worker.* A setting codes a keypad (a truth table of block challenges), a script for each bank and the slots its shelf reads. w(setting, socket) is the sum, over two permutation calls of arity 2^h and width w_top and over guessed shelves and sheets, of the product of the signs of the sheets when every sheet starts clean, call 0 checking the shelves against the socket chunks and call 1 the block challenges against the keypad, times the values of the two calls. So w is taggable with two calls.
2. *Lookups checked by a call*: 9.3.
3. *Opening keypads.* On a setting whose keypad opens the dictionary and whose scripts fit, w is the product over the banks of the values of the scripts on the socket: by 9.3, applied twice, and the definition of an opening keypad (for every fitting script and every shelf exactly one sheet wins, and its sign is the value of the script under the dictionary), exactly one witness passes with valid calls. Every dictionary has an opening keypad: the table of the challenges met on true runs, for which the winning sheets are the true runs, the runs being those of a program that computes the value of every fitting script in the allotted steps.
4. *A balanced split*: 9.2, with Σ the sizes, C the pairs (tick, page) and a column for none, so that 2·|Σ|·(|C| + C_t) < 2^(10h) by 1.1, as each of 2·m_in, T·n_pg + 1 and C_t is at most 2^(2h).
5. *The plan.* Its free bits are the task plan's bits and a transcript of dT bisections. For each roster exactly one transcript is accepted (from 4). When the roster respects the quota, the accepted casting, the tick that the dT bisections give to each job, is balanced: at every tick the jobs assigned to it use every page at most T times. A balanced casting packs into a safe layout, and the roster's value is that of one compiled command; if packing fails the roster's value is 0, since a nonzero value would satisfy the quota clause and packing would succeed. So t(x) = p(w, x), at every scale, and the class follows.

The manuscript checks the runs of a signed random-access machine, which may interpret a program held in its memory, by sorting its memory accesses with a sorting network of Batcher (ATG Section 9, p. 36), and divides the computation into bounded tasks (ATG Section 10.6, p. 47); the library has one worker with two permutation calls, jobs as branching programs from a dictionary, reads checked by one call, a split by multiplicative weights, and exact equality.

*Needs:* §§1.1, 1.2, 3.2, 3.3, 4.2, 6.1, 6.2, 9.1, 9.2 and 9.3; BooleanCircuitsAndBitArithmetic §10.4.

Locators: OAI26lib HeckeWeil/Flats/TaskSpec.lean (Deploy, DeployAPI); Deploy/Result.lean (Theater.schedule, Theater.schedule_eval, deploy, deployAPI): the statement is proved in the collection's Lean development, the instance deployAPI taking no class; Deploy/Worker.lean (the worker, its taggability and the presentation of script values), Deploy/LoadTag.lean (9.3), Deploy/Ballot.lean (9.2); Deploy/Blocks.lean and Script.lean (keypads and scripts, step 3), Divide.lean, Pack.lean and Layout.lean (the plan, step 5), Scan.lean and Code.lean.

*Status:* T2, with steps 2 and 4 as in 9.3 and 9.2.

**Checks.**

- *The zero task.* The task whose plan gives none at every bit string has t = 0, and the empty plan (6.2) realises it on every worker.
- *Every k.* Deploy holds at every scale, so Large_k(Deploy) holds for every k by the definition of 1.2, each of its four eventualities being of a statement true for all values; at k = 0 it would hold for any property, as no scale has dimension 0.

### Examples

Uses, arity and the quota (9.1); rounding and ties (9.2); a wrong claim and the clause on src (9.3); the zero task and every dimension (9.4).

### Dependencies

9.1 needs 1.1, 3.1, 6.1 and 6.2. 9.2 needs only the libraries. 9.3 needs 3.2 and 3.3, and BooleanCircuitsAndBitArithmetic §10.4. 9.4 needs 1.1, 1.2, 3.2, 3.3, 4.2, 6.1, 6.2, 9.1, 9.2 and 9.3, and BooleanCircuitsAndBitArithmetic §10.4.

## Layer 10: wire templates against dual-test prices

Prices here are dual-test prices over ℚ on a finite set of sites, with wire pseudometric d_p, in bits (ArithmeticTensorPricesPartII §8.4).

### 10.1 Markets, requests and quotes

(a) A *market* M consists of a finite set S of sites with |S| ≥ 2, a finite set A of *supply wires* with ends e_a(0), e_a(1) ∈ S, costs γ(a) ∈ ℚ with γ ≥ 0 (a wire with γ(a) = 0 is *marked*), and a tolerance ε ∈ ℚ with ε > 0, such that S is connected by the wires of positive cost: a property of sites that holds at one end of each wire of positive cost if and only if it holds at the other, and holds at one site, holds at every site.

(b) A *request* r on a finite set D of *demand wires* gives each i ∈ D ends in S and a width ω(i) ∈ ℕ, and a mark allowance μ ∈ ℕ; mass(r) = Σ_i ω(i) + μ. *Pins* x give each i ∈ D two words of {0,1}^ω(i), one at each end, and ask(x) = 1 if the two words agree for every i, and 0 otherwise.

(c) A *quote* for r is a real z ≥ 0 such that for every price p on S and every y ≥ 0 with d_p(e_a(0), e_a(1)) ≤ γ(a) on each wire of positive cost and ≤ y on each marked wire, Σ_i ω(i)·d_p(ends of i) ≤ z + μ·y.

*Needs:* ArithmeticTensorPricesPartII §8.4.

Locators: OAI26lib HeckeWeil/Flats/StampSpec.lean (Market, Request, Request.mass, Pins, ask, distOn, Quote).

*Status:* definitions.

**Checks.**

- *Connectedness counts only paid wires.* Two sites joined only by a marked wire form no market: the property "is the first site" holds at one end of every wire of positive cost if and only if at the other, there being none, and holds at one site but not at both.
- *A marked demand.* A request with one demand wire of width ω along a marked wire and μ = ω has the quote 0: every admissible price has ω·d_p ≤ ω·y = μ·y.
- *A paid demand.* A request with one demand wire of width 1 along a wire of cost γ > 0, and μ = 0, has the quote γ.

### 10.2 Keys, loads, forms and tickets

(d) For w, b ∈ ℕ a *key* consists of a width ω_a ≤ w for each supply wire, an exponent e ∈ ℤ(b) and counters lo, hi ≤ b. A *load* for the key is a word of {0,1}^(ω_a) on each supply wire, padded with 0 to w bits. A *form* F consists of a predicate "valid" on keys and, for each site s, a sign map sign_s(key, pins, padded load) ∈ {−1, 0, 1}. Its *ticket* is t_F(key, x) = 2^e·Σ_load Π_(s∈S) sign_s(key, x, load). Put marked(key) = Σ of ω_a over the marked wires, charge(key) = Σ_a ω_a·γ(a), and hw(w, b, B) = B·(1 + w + b)·(1 + ⌈log₂(w + b)⌉)^100.

*Needs:* §§3.1 and 10.1.

Locators: OAI26lib HeckeWeil/Flats/StampSpec.lean (Key, Load, pad, Form, Form.digit, Form.ticket, Form.Choice, marked, charges, hardware).

*Status:* definitions.

**Checks.**

- *One load.* For a key whose widths are all 0 there is exactly one load, the empty one, and the ticket is 2^e·Π_s sign_s.

### 10.3 Sound forms, offers and the stamp class

(e) A form F is *sound* for (M, r, N, L, H, B) if:
- (total) Σ over the valid keys of t_F(key, x) = ask(x) for every x;
- (balance) for every x, the tickets of the valid keys have Bal_(L,H,N·mass(r)) with their counters lo, hi (2.2);
- (locality) for a valid key and a site s, sign_s(key, x, y) = sign_s(key, x′, y′) whenever the pins x, x′ have the same word at every end of a demand wire that lies at s, the words at other ends being free, and the padded loads y, y′ agree on every supply wire with an end at s;
- (widths) Σ_a ω_a ≤ N·mass(r) for valid keys;
- (mark) marked(key) ≤ μ for valid keys;
- (price) for every valid key and every quote z, charge(key) ≤ z + ε·mass(r) + N·(lo + hi) + B;
- (test, gate) Gates(valid, hw(w, b, B)) and Gates(sign_s, hw(w, b, B)) for every s (3.1).

(f) *Offers(M, D, N, L, H, B)*: for every request r on D and all w ≥ N·mass(r) and b ≥ B·mass(r), some form with these bounds w, b is sound for (M, r, N, L, H, B). The *stamp class* is the statement: for every market M there is N > 0 such that for every finite D and all L, H > 0 there is B > 0 with Offers(M, D, N, L, H, B). N is chosen before D, L and H; B after them.

*Needs:* §§2.2, 3.1, 10.1 and 10.2.

Locators: OAI26lib HeckeWeil/Flats/StampSpec.lean (Sound, Offers, API).

*Status:* definitions.

**Checks.**

- *The empty request.* For D empty and μ = 0 the mass is 0 and ask = 1. The form with one valid key, all widths 0, exponent 0 and counters 0, and every sign 1, is sound for all w and b when B ≥ 2|A| + 6: its ticket is 1; the one-term certificate of mass 0 holds (2.2(iv)); the charge 0 is at most every quote plus B; and the test that a key is this one compares a code of |A|·⌈log₂(w + 1)⌉ + ⌈log₂(2b + 1)⌉ + 2·⌈log₂(b + 1)⌉ ≤ (|A| + 3)·(1 + w + b) bits with a constant, with at most two gates per bit, at most hw(w, b, B).

### 10.4 The stamp class holds

- The stamp class holds.

Route (T2, the library's steps).
1. *Diameter.* The prices with d_p ≤ γ on the wires of positive cost have d_p ≤ some d on S, by connectedness and the triangle inequality, which the laws of ArithmeticTensorPricesPartII §8.4(a) give. The least quote minimum(r) is a quote, and if n copies of a request r′ fit in r, with marks up to n left over, then n·minimum(r′) ≤ minimum(r) + n·d.
2. *Buying.* For a structural constant k and every price p, some supply with at most k·mass(r) bits, marked width at most μ and charge at most minimum(r) + k has at p a price at least that of the demand; so by ArithmeticTensorPricesPartII §8.4(b) the demand is asymptotically spanned by the finite tray of such supplies.
3. *Displays and stencils.* Restrictions of supplies are sums of products of local factors; for large n the n-th power of the request has a stencil: at most 2^n terms within budget such that every integer vector with entries at most 2^h annihilating their cores annihilates ask.
4. *Transference.* By the sup-norm transference of ArithmeticTensorPrices §1.3(a), 2^d·ask = low + 2^h·high + Σ_i a_i·core_i with bounded integers; signed binary digits (BooleanCircuitsAndBitArithmetic §4.4(i)) turn the low part into terms with lo equal to the mass, the high part into terms with hi equal to the mass, and the rest into terms with both counters 0.
5. *All requests.* t·n copies of one of finitely many base requests of mass at most q, plus a remainder served bit by bit, the rounding paid by step 1 and by ε·mass.
6. *Compilation and soundness.* A key sums widths, exponents and counters, and 2.2(iii) gives the balance.

The library's term installs the collection's class of laws of dual-test prices by a term of that class assembled from its diagonal development, and the class has the planar statement (ArithmeticTensorPricesPartII §8.4(d)) among its fields. Of the class, the route uses only the comparison of step 2, a case of ArithmeticTensorPricesPartII §8.4(b), and the pseudometric part of the wire laws in step 1, a consequence of ArithmeticTensorPricesPartII §8.4(a); every use of the class in the files of the stamp folder is one of these two. Transference enters through the library's own closed term for it. So the statement rests on ArithmeticTensorPricesPartII §8.4(a)–(b), ArithmeticTensorPrices §1.3(a) and BooleanCircuitsAndBitArithmetic §4.4, and not on ArithmeticTensorPricesPartII §8.4(d) or the inputs of ArithmeticTensorPricesPartII §8.1.

The manuscript states, as its wire-template lemma (ATG Lemma 5.10, p. 17), for a demand X and alternatives Y_1, …, Y_t, products of binary wires with φ(X) ≤ max_j φ(Y_j) at every modular point, an identity X^⊗m = Z + G + L with Z a sum of at most 2^(δm) restrictions of products of alternatives and G, L high and low errors, and takes products of templates (ATG Corollary 5.11, p. 17). The library asks no inequality at prices, its bound being the quotes over all dual-test prices at once; its sum is exact over keys, the errors becoming counters with a balance certificate; it has marked wires with an allowance, locality and gate clauses; and N precedes D, L and H, with B after.

*Needs:* §§2.2, 3.3 and 10.3; ArithmeticTensorPricesPartII §8.4; ArithmeticTensorPrices §1.3; BooleanCircuitsAndBitArithmetic §4.4.

Locators: OAI26lib HeckeWeil/Flats/Stamp.lean (Engine.sound, the API instance): the statement is proved in the collection's Lean development, with the law class installed by Laws.hwAssembled (HeckeWeil/T/Exact/Laws.lean); Stamp/Minimum.lean (Market.limit_exists, minimum); Stamp/Buy.lean (cushion_exists, Cushion.buy) and Stamp/Grid.lean (grid_all, all_ships); Stamp/Template.lean (stencil_of_buy, template), Stamp/Lattice.lean (the transference step, through Arith.TransferLaws.assemblyStep of Transcendence/Arith/Geometry/Transference.lean), Stamp/Series.lean (exists_digits) and the other files of the folder; Transcendence/Schanuel/TensorPrice/Basic.lean (Laws, buy_of_prices).

*Status:* T2, given ArithmeticTensorPricesPartII §8.4(a)–(b), ArithmeticTensorPrices §1.3(a) and BooleanCircuitsAndBitArithmetic §4.4.

**Checks.**

- *The two laws used.* For a market with sites a, b, c and paid wires a–b and b–c of costs 1 and 2, every admissible price has d_p(a, c) ≤ 3 by the triangle inequality, so d = 3 serves in step 1: the bound follows paths of paid wires, which connectedness provides.

### Examples

Markets and quotes (10.1); one load (10.2); the empty request (10.3); a diameter (10.4).

### Dependencies

10.1 needs ArithmeticTensorPricesPartII §8.4. 10.2 needs 3.1 and 10.1. 10.3 needs 2.2, 3.1, 10.1 and 10.2. 10.4 needs 2.2, 3.3 and 10.3, ArithmeticTensorPricesPartII §8.4, ArithmeticTensorPrices §1.3 and BooleanCircuitsAndBitArithmetic §4.4.

## Downstream consumers

Each entry names a later part of the family and what it uses here.

- ArithmeticTensorProductFormulaPartV: scales and largeness (Layer 1), closeness (2.1), paid functions (5.1) and the proof of the soundness statement 5.2, the rail view and Trip (7.2, 7.4), and the barrier class (8.1, (B)), which it proves.
- ArithmeticTensorProductFormulaPartVII: scales and largeness (1.1, 1.2), closeness and balance certificates (2.1, 2.2), encodings and the cost rules (3.1, 3.3), batched lookup (4.2), the objects at a scale and Feedback (6.1–6.4), the feedback class (8.1, (F)), which ArithmeticTensorProductFormulaPartVII §11.1 proves, processors, jobs and exact deployment (9.1, 9.4), and keys, forms, offers and the stamp class (10.2, 10.3).
- ArithmeticTensorProductFormulaPartVIII: Layers 1–7 (among them 2.1(v)–(vii), 2.2(i), Layer 3, 4.2(ii), Layer 5, 6.1, 7.1 and 7.3), the speed class (8.1, (S)), which ArithmeticTensorProductFormulaPartVIII §14.2(c) proves, Layer 9 and 10.3.
- ArithmeticTensorProductFormulaPartIX: 1.2(i)–(ii), 2.1, 5.2, 6.4, 7.3, 7.4, Layer 8, which its induction step assembles and whose diagonal class (D) it proves, Layer 9 and Layer 10.

## Scope and ownership

This roadmap owns:
- scales and largeness (Layer 1);
- closeness of rationals with integer coefficients, and balance certificates with their cut, products, sums and meaning (Layer 2);
- encodings and gate counts by derivations over B₂, sign sums, permutation calls and tagged functions, and the library's cost rules with their constants (Layer 3);
- the mirror network in layers and the family's bounds for stable sorting, forward filling and batched lookup on encoded types (Layer 4);
- paid functions and the statement of their soundness (Layer 5);
- the objects at a scale and the predicates Feedback, Speed and Trip (Layers 6 and 7);
- the statements of the four classes of the induction (Layer 8);
- processors, jobs, rosters and tasks, the balanced split by multiplicative weights, lookups checked by a permutation call, and exact deployment with the deployment class (Layer 9);
- markets, requests, quotes, keys, forms, sound forms and offers, and the stamp class (Layer 10).

The calculus of P-closeness of complex numbers is ArithmeticTensorPrices §3.6, at the end of its Layer 3, and 2.1 is its rational case. Balanced splits by multiplicative weights are RegretMinimizationAndEquilibria §2.3, at the end of its Layer 2; they are the rule of 9.2 without the rounding and the cap. Both are stated there in the generality of their roadmaps' subjects. CombinatorialDiscrepancy owns colourings of small imbalance and places algorithms that find them outside its scope, so the sequential colouring of RegretMinimizationAndEquilibria §2.3 is not placed there.

Stated by other roadmaps, and cited above:
- layouts, exact prices and views: ArithmeticTensorProductFormula §§2.2, 2.3 and 3.1;
- flats and (F_d): ArithmeticTensorProductFormulaPartIII §2.1;
- dual-test prices, their laws and separation: ArithmeticTensorPricesPartII §8.4;
- P-closeness, its calculus and sup-norm transference: ArithmeticTensorPrices §§3.1, 3.6 and 1.3; tables with two exponents and trimming, ArithmeticTensorPrices §§6.1 and 6.2, are compared in 2.2;
- circuits and derivations, codes, arithmetic circuits, validity tests, the bitonic merge with its clause on cyclic rotations and the bitonic sorting network with its mirror form, stable sorting, batched lookup and lookups checked by a permutation: BooleanCircuitsAndBitArithmetic Layers 1, 4–10;
- comparator networks and the zero–one principle: ComparisonSortingAndSelection §§4.1 and 4.2;
- balanced splits by multiplicative weights: RegretMinimizationAndEquilibria §2.3. The same roadmap states Hedge (its §1.2) and, in the section that ArithmeticTensorProductFormulaPartVI adds at the end of its Layer 2, multiplicative weights against best responses and the rows they give against best responses; no section here uses them.

The proofs of the soundness statement 5.2 and of the four classes of 8.1 are given in later parts of the family: 5.2 and the barrier class in ArithmeticTensorProductFormulaPartV, the feedback class in ArithmeticTensorProductFormulaPartVII, the speed class in ArithmeticTensorProductFormulaPartVIII and the diagonal class in ArithmeticTensorProductFormulaPartIX; the induction on the dimension is ArithmeticTensorProductFormulaPartIX's. Nothing here asserts a flat or one of the four classes.

ArithmeticTensorProductFormulaPartVI comes before this roadmap in the build order and uses none of its sections. A market of ArithmeticTensorProductFormulaPartVI §3.1 (supplies with a direction, positive costs, connected along the directions of the supplies) is a market of 10.1 with no marked wire; conversely, a market of 10.1 with no marked wire, each wire taken as a supply in both directions, is one of ArithmeticTensorProductFormulaPartVI §3.1. The markets of 10.1 also allow marked wires, of cost 0, and undirected wires. ArithmeticTensorProductFormulaPartVI adds to the end of RegretMinimizationAndEquilibria Layer 2 a section on multiplicative weights against best responses and applies its rows against best responses at ε = 1 to its short deck of mixers (ArithmeticTensorProductFormulaPartVI §2.5).

NoPatchRuleByDiagonalizationPartIV (a bit language of derivations of width w and cost k over B_r, r = max(4, w), with presentations and emissions) and NoPatchRuleByDiagonalizationPartV (Batcher's bitonic network with alternating directions on the cube, its traces checked from the neighbours) restate another development of the collection; this roadmap uses neither, and its derivations over B₂ (3.1) and its mirror network (4.1) are the cases of BooleanCircuitsAndBitArithmetic that the family's library uses.

The library is cited as text: OAI26lib is machine-written and unrefereed, and the T2 sections (3.3 in part, 9.3, 9.4, 10.4) rest on its routes as far as each section says. ATG is compared only.

## Exact supplier contracts

### From Mathlib

- `Filter.atTop`, `Filter.Eventually`, `Filter.Eventually.and`, `Filter.Eventually.mono` (Mathlib/Order/Filter): the nested eventualities of 1.2 and their laws.
- `Nat.clog`, `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean): ⌈log₂ m⌉, with value 0 at m ≤ 1, and m ≤ 2^⌈log₂ m⌉.
- `Nat.card`: widths, 0 on infinite sets of pins.
- `SignType` (Mathlib/Basic/Sign/Defs.lean): the signs −1, 0, 1.
- `Function.Bijective`: valid calls.
- `EuclideanSpace` (Mathlib/Analysis/InnerProductSpace/PiL2.lean): the points ℝ^k.
- `ZMod`: lanes.
- `Tuple.sort`, `Tuple.eq_sort_iff` (Mathlib/Data/Fin/Tuple/Sort.lean): the stable sorting permutation, characterised as the permutation that makes the keys monotone and keeps ties in order; `IsStable` (Mathlib/Order/Monotone/Defs.lean).
- `Real.log`: the potential of 9.2.
- `Equiv.Perm`, `Monotone`, `Finset.filter`: the statements of 4.1(i) and 2.2(i) in the Lean file; Lean core `Nat.testBit` and `Nat.xor_lt_two_pow` (a bitwise exclusive or of two numbers below 2^h is below 2^h): the bits of a position and its partner there.

### From Tau Ceti

Nothing directly; comparator networks, `TauCeti.ComparatorNetwork`, enter through BooleanCircuitsAndBitArithmetic.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §2.2: layouts of finite sets on a set of sites (separating and gluing), products and atoms.
- §2.3: exact prices on ℝ^k over ℚ, in nats; and, in its Checks, the value ‖a − b‖·ln q of the wire on q letters between a and b at the Gaussian width.
- §3.1: views, with joins, products, push-forward along a map of points, pull-back along a map into X, and atoms; the view of a layout.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §2.1: flats over a field on a metric space, (F_E) and (F_d).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.4: dual-test prices on a set of sites over a field, in bits, with wire pseudometric d_p; (a) their laws, among them the bounds d_p(g_i, g_j) ≤ w_p(g) ≤ Σ_i d_p(a, g_i), which make d_p a pseudometric; (b) separation gives transactions, so a demand that every price bounds by some member of a finite live set is asymptotically spanned by it. (d), the plane, is named in 10.4 only.

### From TauCetiRoadmap.ArithmeticTensorPrices

- §1.3(a): sup-norm transference for additive subgroups of ℝ^ι.
- §3.1: P-closeness of complex numbers, and its third bullet, the real case.
- §§6.1 and 6.2: tables with two exponents and trimming, compared in 2.2.
- §3.6, at the end of Layer 3: the calculus of P-closeness of complex numbers. (a) If x_i is P-close to y_i for every i of a finite set I and P′ + ⌈log₂|I|⌉ ≤ P, then Σ_i x_i is P′-close to Σ_i y_i; (b) shifts by 2^i lose |i|; (c) multiplication by a Gaussian integer of absolute value at most 2^k loses k; (d) P-close and Q-close give R-close for R < min(P, Q); (e) 2^i·a is P′-close to 0 for a Gaussian integer a with |a| ≤ 2^m and |i| ≥ P′ + m. 2.1(ii)–(vi) are its rational case.

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- Conventions: selectors on three gates; numerals least significant bit first.
- §1.1: circuits over a basis, their size; §1.2: subfunctions; §1.4: juxtaposition; §1.5: derivations over a basis from a set of signals on any set of situations, their laws, and the bridge to circuits for finitely many signals.
- §4.3: the offset code of ℤ(m); §4.4(i): signed binary digits.
- §§5.1, 5.2 and 5.3: addition, subtraction with borrow and comparison of n-bit words with at most 5n − 3, 5n − 3 and 4n − 3 gates.
- §§6.1 and 6.2: multiplication with at most a·b + (b − 1)(5a − 3) gates and division with remainder, Lean core's convention at 0, with at most 8n² + 5n − 1.
- §§7.2 and 7.3: validity tests of numerals and the offset code, and the option code and its test.
- §8.3: the bitonic merge, which sorts every cyclic rotation of a nondecreasing-then-nonincreasing input over every linear order; §8.4: the bitonic sorting network and its mirror form, with h(h + 1)·2^h/4 comparators, sorting every linear order.
- §§9.2 and 9.3: stable sorting of keys with data by a network that sorts Bool, with S·(k + 2w_k + 4h + 2 + 4(L + w_d)) gates, and the numeral instance with S·(8L + 4w_d − 3).
- §10.1: batched lookup with Z₁ + Z₂ + 3w(M + Q) gates; §10.4: checking lookups by a permutation, in its form without the tag.

### From TauCetiRoadmap.ComparisonSortingAndSelection

- §4.1: comparator networks and the permutation of their outputs; §4.2: monotone maps commute with networks, and the zero–one principle.

### From TauCetiRoadmap.RegretMinimizationAndEquilibria

- §2.3, at the end of Layer 2: balanced splits by multiplicative weights; colouring 1, …, n in turn so as to minimise the potential Φ_j of a finite nonempty family 𝒮 at 0 < ε < 1 keeps Φ_n ≤ 2|𝒮| and gives each colour at most (1/2 + ε)·|S| + ln(2|𝒮|)/(2ε) elements of every S ∈ 𝒮. 9.2 is compared with it.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0, 2026. Lean 4 with Mathlib, machine-written and unrefereed, Apache License 2.0; consulted as text. Files under HeckeWeil/Flats (Scale, Near, Balance, Sign, CheckSpec, Paid, FeedbackSpec, SpeedSpec, TripSpec, TaskSpec, StampSpec, Stamp, Goal, Proof, Barrier, Barrier/Sound, Euc/Frame, Press/FeedbackAPI, Press/Result, Speed/Assemble, Diag/Close, and the folders Wire, Sort, Deploy and Stamp), HeckeWeil/T/Exact/Laws.lean, ExtendedRiemannHypothesis/Price/View/Defs.lean, Transcendence/Schanuel/TensorPrice/Basic.lean and Transcendence/Arith/Geometry/Transference.lean.
- [ATG] OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition (title page dated December 9, 2026), repository openai/math, folder preprints/Arithmetic-tensor-geometry-December-11-2026. Not peer reviewed; cited by printed number and page, and compared only.
