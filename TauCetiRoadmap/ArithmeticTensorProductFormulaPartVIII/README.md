# Roadmap: arithmetic tensor product formula, part VIII

**Summary.** The programme this roadmap serves ends, given named inputs, in three results: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through ArithmeticTensorProductFormulaPartIX, whose induction on the dimension is planned to give flats over ℚ in every dimension, and ArithmeticTensorProductFormulaPartIII, which derives from a flat over ℚ the arithmetic statements that enter the proof of order ≤ rank; this eighth part of ten proves, given the stamp class and the orientation class, one input of that induction step, the speed class. In the source collection's formal proofs of all three results, the family's modular prices are a hypothesis.

The roadmap is built on *permutation calls*: a call of arity n and width w is a map dst of {0, …, n − 1} to itself with two families src, tgt of n words of w bits, valid when dst is a bijection and tgt(dst(i)) = src(i) for every i. Functions are signed guess-and-check sums of products of validities, with explicit circuit sizes, and remainders are bounded by certificates of an upper price on views of ℝ^k. Statements are made at a *scale*, a tower of parameters r0 < r < s < … < E determined by a dimension k and four free values M, R0, R, dS.

Headline theorems:
- *Colour pairing.* For every finite set I and every encoded colour set C with finitely many pins there is a rule giving, for colourings a, b : I → C with equal colour populations, a permutation π(a, b) of I with b∘π(a, b) = a, such that for every encoded payload set α with finitely many pins, applying π(a, b) or its inverse to payloads x : I → α costs 2^(10^6)·(1 + |C|)^8·(1 + |I|)·(1 + width C + width α + ⌈log₂|I|⌉) gates.
- *Exact radix reduction.* For powers of two D ≥ 2^(10^9), d ≥ D and w with 2^(10^9)·D·d ≤ w and w^(10^6) ≤ 2^d, the validity of a call of arity 2^(Dd) and width w is a signed sum, over guesses, of products of validities of ⌊2^20·D·2^(Dd)/2^d⌋ calls of arity 2^d and width 4w, with at most 2^(10^15·D)·2^(Dd)·w guess bits and gates.
- *Speed at a scale.* At a scale with free value M and 2^(10^15·D) ≤ r0, where D = 2^(10000·M − 1), that has catalyst boxes, for every partition and every taggable worker, the product of T copies of the worker is, up to two errors at precision r^5·E, a fast form plus a remainder of size at most 2^(E·s^400) that is paid at 2kE − ⌊E/r^100⌋ on the socket view of the partition.
- *The speed class, in every positive dimension.* Given the stamp class and the orientation class, for every k ≥ 1 such that no dual-test price over ℚ on ℝ^(k+1) has the Euclidean distance as wire pseudometric, speed holds at all large scales of dimension k; the speed class itself is the case k ≥ 2. ArithmeticTensorProductFormulaPartIX is planned to refute that hypothesis by contradiction; nothing here asserts that no such price exists.

ArithmeticTensorProductFormulaPartIV, the specification of the induction, supplies the objects the induction shares (scales, closeness and balance certificates, circuits and permutation calls, paid functions, workers, fast forms and Speed, the statement of the speed class, and stamps) and stable sorting by keys with its gate counts; ArithmeticTensorProductFormula supplies views, ArithmeticTensorPricesPartII dual-test prices, ArithmeticTensorProductFormulaPartIII flats, and BooleanCircuitsAndBitArithmetic circuits. Unbalanced random bipartite expanders and unique-neighbour peeling are taken from ExpanderGraphsPartII, and sampling without replacement in sub-Gaussian and permutation form from ChernoffBoundsForBoundedSums.

Below, Layer 0 recalls, with citations of ArithmeticTensorProductFormulaPartIV, the objects the family's induction shares (scales, two errors, calls, paid functions, speed, stamps) and states frames. Layers 1–3 give the calculus of query lists, hiding and two-phase balance, and Layers 4–7 colour pairing, peeling and radix reduction, all without hypothesis on flats; Layers 8–10 build catalyst boxes from a valid frame, the only place flats enter; Layers 11–14 give the advance and the speed theorem.

## Conventions

- **Sources and status.**
  - OAI26lib is the collection's Lean library at commit 25d68c0. Locators are module paths under lean/OAI/NumberTheory/HeckeWeil/Flats, with declaration names. ATG is the manuscript "Arithmetic tensor geometry" and OAI26 the manuscript "Euclidean geometry in the asymptotic spectrum of tensors"; both are compared only, by printed numbers and pages.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections.
  - *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; the detailed proof is the library's, at the files named. Circuit sizes and inequalities between scale parameters are closed in the library by its own tactics without a displayed computation; a route resting on them is T2 unless they are written out.
  - *Notation for* a cited section: the section recalls definitions and statements that the cited section states, with the notation used here; their status is the one they have there.
  - A statement with a library declaration and a closed term is called *proved in the collection's Lean development*. The library's declarations are cited as text at the commit named: a citation vouches for a statement and its route, not for the absence of `sorry` or of extra axioms beneath them. Each T2 statement is this roadmap's target, with the library's route as a guide.
- **Numbers.**
  - Quotients of natural numbers are floors (E/r^100 is ⌊E/r^100⌋), as in the library.
  - ⌈log₂ x⌉ is the least j ≥ 0 with x ≤ 2^j, so 0 for x ≤ 1 (Mathlib `Nat.clog` 2).
  - |X| is the number of elements of a finite set; [P] is 1 if P holds and 0 otherwise; [n] = {0, …, n − 1}.
  - Signed_m is the set of integers z with |z| ≤ m; signs are −1, 0, 1 (Mathlib `SignType`).
  - D_M = 2^(10000·M − 1) and Φ(D) = 2^(10^15·D).
- **Points and views.** ℝ^k is Mathlib `EuclideanSpace` ℝ (Fin k), with unit vectors e_i for i < k. Tips, poles and Tip_k are those of ArithmeticTensorProductFormulaPartIV, Conventions: a *tip* of dimension k is a pair (σ, i) with σ ∈ {−, +} and i < k; its *pole* is σ·e_i, and Tip_k is the set of tips. Views of a finite set X on ℝ^k are those of ArithmeticTensorProductFormula §3.1: an equivalence relation on X for each point, nontrivial at finitely many points.
- **Encoded sets.** An encoded set carries an injective code into binary words on a set of pins (0.4). A *guess space* is a finite set with a fixed-width binary encoding whose valid codes a circuit of 1024·width gates recognises (the library's Bank).
- **Reused letters.** In Layers 9–10, h and P are those of the base (9.1), not the scale's, and K, H are keys. In Layers 11–14, s and r also name an advance stage and a representation; the scale's s and r then appear only as bases of powers (E·s^320, E/r^80).
- **Words.** The family uses some words for other objects, so this roadmap names its objects as follows, with the library's name in parentheses: a *catalyst placement* (Layout) is the pair of 8.1, distinct from the layouts of finite sets of ArithmeticTensorProductFormula §2.2; a *tally* (Score) is the record of 3.2, distinct from the scores of a view of ArithmeticTensorProductFormula §3.2; a *catalyst box* (Box) is the object of 8.2, distinct from the boxes of a view there; the *tick fee* (toll) is r0; a *switchboard* (Fabric) is the object of 5.2; the *mixing permutation* (Mixer) is that of 7.3; a *signed query list* (Finish) is the object of 1.1; an *advance stage* (Stage) is that of 11.2. The predicates Near, Balance, Paid, Side, Twin, Contract, Boxed and Speed keep the library's names. The markets and quotes of 0.9 (wires of cost γ ≥ 0, the marked ones of cost 0, connected along the wires of positive cost in both directions; quotes of a request of demand wires) and the frames of 0.7 are not the markets, quotes and port frames of ArithmeticTensorProductFormulaPartVI §§3.1, 3.5 and 1.2 (supplies of positive cost connecting in the direction of each supply; quotes of the demand of a box against a pseudometric family; frames of bases and lanes).
- **Classes.** The pairing class (4.1), the radix class (7.1), the box class (8.2), the speed class (0.8), the orientation class (0.7) and the stamp class (0.9) are statements. "Given the X class" takes the statement X as a hypothesis. The pairing and radix classes are proved here (6.3, 7.5). The orientation class and the stamp class are hypotheses of every statement that uses them.
- **Flats.** (F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 that there is a flat over ℚ on ℝ^d: a dual-test price over ℚ on ℝ^d whose wire pseudometric is the Euclidean distance (recalled in 0.7). (F_2) holds by ArithmeticTensorPricesPartII §8.4(d) at the field ℚ. ArithmeticTensorProductFormulaPartIX is planned to state (F_d) for every d and to refute "(F_k) and not (F_(k+1))" by contradiction; the statements here that assume "not (F_(k+1))" (the box class, 10.2 and 14.2) are steps of that argument, with no instance once it is complete, and at k = 1 they are vacuous by (F_2). Nothing here asserts a flat or the absence of one.
- **The other parts.** ArithmeticTensorProductFormulaPartIV is the specification of the induction (scales, two errors, circuits, sorting, certificates of an upper price, the objects at a scale, the four classes of the induction, deployment and stamps); Layer 0 cites it, and 7.4, 12.1 and 13.1 cite its stable sorting (its 4.2(ii)). ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartIX are the family's other parts; what this README says of them is what each states or is planned to state: ArithmeticTensorProductFormulaPartV as the geometry of the induction (classes of pseudometrics that exclude a cube, frames, the orientation class and the barrier), ArithmeticTensorProductFormulaPartVI and ArithmeticTensorProductFormulaPartVII as the two halves of the press with the instance of the feedback class, and ArithmeticTensorProductFormulaPartIX as the diagonal step and the induction giving flats over ℚ in every dimension.
- **Clause labels.** Clause letters run through a layer, so that 14.2(c) is clause (c) of Layer 14, and the other parts of the family cite a clause by its layer and letter: their "§14(c)" is 14.2(c) here, "§6(d)" is 6.3(d) and "§7(e)" is 7.5(e). In each of Layers 1–14 each label occurs once; the two clauses that the family's numbering lacks, 7.2(b⁺) and 14.2(e), carry a mark or a letter not otherwise used in their layers. Layer 0 holds the objects shared with the family's other parts: 0.1–0.6, 0.8 and 0.9 cite them from ArithmeticTensorProductFormulaPartIV and keep its clause labels under their own ids, so that 0.2(v) is clause (v) of its 2.1 and 0.9(e) clause (e) of its 10.3; 0.7 states frames.
- **Types** live in the lowest universe, as in the library.
- **Formal statements.** `Suggested.lean` states no theorem: each headline needs a carrier that the pinned Mathlib and Tau Ceti lack. Colour pairing and radix reduction need circuits over B₂ on encoded sets (BooleanCircuitsAndBitArithmetic §§1.1 and 1.5, with the encodings of 0.4); speed at a scale needs views of finite sets on ℝ^k (ArithmeticTensorProductFormula §3.1) for paid functions, and catalyst boxes; the speed class needs dual-test prices over ℚ (ArithmeticTensorPricesPartII §8.4) for the statements (F_d).

## Layer 0: the shared objects of the induction on the dimension

The objects below are those that the parts of the family carrying out the induction on the dimension share. ArithmeticTensorProductFormulaPartIV, the specification of the induction, states scales, closeness and balance certificates, circuits and permutation calls, paid functions, the objects at a scale, fast functions with Speed, the statement of the speed class, and stamps: the sections 0.1–0.6, 0.8 and 0.9 cite its sections, recall each definition in brief, fix the notation used here and name, under their own ids, the clauses that Layers 1–14 apply, which are the clauses of the same labels there. Frames, their validity and the orientation class are stated in 0.7, for the wire pseudometrics of dual-test prices over ℚ.

### 0.1 Scales and largeness

Scales and largeness are those of ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2. A *scale* c (its 1.1(a)) consists of natural numbers k, M, R0, R, dS, the *free values*, with 1 ≤ k ≤ M, M ≥ g = 10^18, R0 ≥ g·M, R ≥ g·R0 and dS ≥ g·R, and the values they determine: S = 2^dS, dp = M·S, dJ = S², dH = 10·dJ, dT = S⁴, r0 = 2^R0, r = 2^R, s = 2^S, p = 2^dp, J = 2^dJ, H = 2^dH, T = 2^dT, h = p^10000, P = 2^h·h/s⁴, E = T·P and q = H/p^20; k is the *dimension* of the scale. For a property Q of scales, Q holds *at all large scales of dimension k*, written Large_k(Q) (its 1.2(b)), if for all large M, then for all large R0, then for all large R, then for all large dS, every scale of dimension k with these free values has Q: four nested eventualities along ℕ, in this order, each threshold allowed to depend on the values chosen before it.

Here 0.1(i) and 0.1(ii) are its 1.2(i) and 1.2(ii):
- (i) Large_k(Q) and Large_k(Q′) give Large_k(Q and Q′); if Large_k(Q) and Q implies Q′ at every scale of dimension k, then Large_k(Q′).
- (ii) If k ≥ 1 and Large_k(Q), some scale of dimension k has Q.

The manuscript fixes its parameters V = 2^h, T, H and P before it states its acceleration theorem (ATG Section 9.1, p. 35), with bounds polynomial in h; the library has one tower with explicit exponents and four nested eventualities.

*Needs:* ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2; Mathlib `Filter.atTop`, `Filter.Eventually`.

Locators: OAI26lib Scale.lean (Scale, Large, Large.mono, Large.and, Large.exists_scale). The library wraps its large exponents in an identity function opaque to computation, which changes no value.

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2, where (i) and (ii) are T1.

**Checks.**

- *Dimension 0.* Every scale has k ≥ 1, so Large_0(Q) holds for every Q, the false property included; (ii) needs k ≥ 1.
- *Thresholds depend on earlier values.* The property "dS ≥ 2^(R0)" holds at all large scales: take 2^(R0) as the threshold for dS. A reading with one threshold for each free value, all fixed in advance, rejects it: for M ≥ g and every R0 ≥ g·M, the scale with R = g·R0 and dS = g²·R0 has dS < 2^(R0) (as R0 ≥ g² = 10^36), and its four free values exceed any fixed thresholds once M and R0 are large.

### 0.2 Closeness of rationals

Closeness of rationals, integer coefficients and divisibility are those of ArithmeticTensorProductFormulaPartIV §2.1. For z ∈ ℕ and rationals x, y, x is *z-close* to y, written x ≈_z y or Near_z(x, y), if some integer d has |x − y − 2^z·d| ≤ 2^(−z) (its 2.1(a), where the relation is written x ≈_z y); for rationals this is P-closeness at P = z in the sense of ArithmeticTensorPrices §3.1, by the real case there. An *integer coefficient of n bits* is an integer a with |a| ≤ 2^n, and x is *e-divisible* (e ∈ ℤ) if x ∈ 2^e·ℤ.

Here 0.2(i)–(vii) are its 2.1(i)–(vii), for rationals and naturals z, z′, k, m, n:
- (i) ≈_z is reflexive and symmetric, and x ≈_z y gives x ≈_(z′) y for z′ ≤ z; |x − y| ≤ 2^(−z) or x − y ∈ 2^z·ℤ gives x ≈_z y; more generally |x − y − 2^e·d| ≤ 2^(−z) with integers d and e ≥ z gives x ≈_z y; and x + u ≈_z y + u.
- (ii) *Sums.* If x_i ≈_z y_i for i in a finite set I and z′ + ⌈log₂|I|⌉ ≤ z, then Σ_i x_i ≈_(z′) Σ_i y_i.
- (iii) *Shifts.* If x ≈_z y, i ∈ ℤ and z′ + |i| ≤ z, then 2^i·x ≈_(z′) 2^i·y.
- (iv) *Coefficients.* If x ≈_z y, a is an integer coefficient of k bits and z′ + k ≤ z, then a·x ≈_(z′) a·y.
- (v) *Transitivity.* If x ≈_m y, y ≈_n u and r < min(m, n), then x ≈_r u.
- (vi) *Far exponents.* If a is an integer coefficient of m bits, i ∈ ℤ and |i| ≥ n + m, then 2^i·a ≈_n 0.
- (vii) *Bits.* Products of coefficients of m and n bits have m + n bits; a sum of |I| coefficients of m bits has m + ⌈log₂|I|⌉ bits; −1, 0 and 1 have 0 bits; and |Σ_(i∈I) f_i| ≤ 2^n if |f_i| ≤ 2^m for every i and ⌈log₂|I|⌉ + m ≤ n.

*Needs:* ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorPrices §3.1; Mathlib `Nat.clog`.

Locators: OAI26lib Near.lean (Near, Coeff and the rules after them: small, divisible, refl, symm, add_right, cert, mono, mul_coeff, shift, sum, trans, far).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §2.1, where (i)–(vii) are T1.

**Checks.**

- *Precision 0 relates everything.* For any rationals x, y take d the integer nearest to x − y: |x − y − d| ≤ 1/2 ≤ 1, so x ≈_0 y. A reading of ≈_z as a ball of radius 2^(−z) alone would make 1 and 0 far at z = 0.
- *Transitivity costs a bit.* For z ≥ 1, 0 ≈_z 2^(−z) and 2^(−z) ≈_z 2^(1−z) (d = 0 in both), but 0 is not z-close to 2^(1−z): d = 0 leaves the error 2^(1−z) > 2^(−z), and every d ≠ 0 leaves at least 2^z − 2^(1−z) ≥ 1 > 2^(−z). By (v) it is (z − 1)-close.

### 0.3 Balance certificates

Balance certificates are those of ArithmeticTensorProductFormulaPartIV §2.2, written there Bal_(L,H,m)(f; lo, hi). For naturals L, H, m, a finite set I, counters lo, hi : I → ℕ and f : I → ℚ, f has a *balance certificate* of rates (L, H) and mass m, written Balance(L, H, m; lo, hi; f), if (its 2.2(b)):
- (low) for every c ∈ ℤ and t : ℕ → ℚ with |t(l)| ≤ 2^(c + L·l) for all l, |Σ_i f(i)·t(lo(i))| ≤ 2^(c + m);
- (high) for every c ∈ ℤ and t : ℕ × ℕ → ℚ with t(l, u) ∈ 2^(c − H·u)·ℤ for all l, u, Σ_i f(i)·t(lo(i), hi(i)) ∈ 2^(c − L·m)·ℤ.

Here 0.3(i)–(vii) are its 2.2(i)–(vii):
- (i) *Cut.* If Balance(L, H, m; lo, hi; f), b, z ∈ ℕ, z + m ≤ L·(b + 1) and z + L·m ≤ H·(b + 1), then Σ_i f(i) ≈_z Σ of f(i) over the i with lo(i) ≤ b and hi(i) ≤ b.
- (ii) Balance is monotone in m; the zero function and the empty family have it at every mass; if Σ_j g(j)·t(lo′(j), hi′(j)) = Σ_i f(i)·t(lo(i), hi(i)) for every t : ℕ × ℕ → ℚ, then Balance(L, H, m; lo, hi; f) gives Balance(L, H, m; lo′, hi′; g).
- (iii) *Products.* Balance(L, H, m; lo, hi; f) and Balance(L, H, n; lo′, hi′; g) give Balance at mass m + n for (i, j) ↦ f(i)·g(j) with counters lo(i) + lo′(j) and hi(i) + hi′(j); for a finite family, the product (x_i)_i ↦ Π_i f_i(x_i) has the sum of the masses with the sums of the counters (the empty product is the constant 1 with counters 0).
- (iv) *One term.* If |x| ≤ 2^m and x ∈ 2^(−L·m)·ℤ, the one-term family x with counters 0 has mass m; multiplying a certified f by such an x of mass n gives mass m + n.
- (v) *Sums.* If f_j has Balance at mass m for every j in a finite J, with one pair of counters for all j, then Σ_j f_j has Balance at mass n whenever ⌈log₂|J|⌉ + m ≤ n; the same holds for the disjoint union of the families f_j, each with its own counters.
- (vi) If f(i) ∈ 2^(H·hi(i) − L·m)·ℤ for every i, the high clause holds.
- (vii) *Meaning.* Let F_(l,u) be the sum of f(i) over the i with lo(i) = l and hi(i) = u, and F_l = Σ_u F_(l,u). Then Balance(L, H, m; lo, hi; f) holds if and only if Σ_l 2^(L·l)·|F_l| ≤ 2^m and F_(l,u) ∈ 2^(H·u − L·m)·ℤ for all l, u.

By (vii) a certificate packages a weighted ℓ¹ bound on the coefficients of Σ_i f(i)·X^lo(i) and a divisibility bound on those of Σ_i f(i)·X^lo(i)·Y^hi(i). The manuscript discards low and high corrections by two cutoffs (ATG Section 9.2, p. 37); the library has one z for both errors and the counters of a certificate.

*Needs:* ArithmeticTensorProductFormulaPartIV §2.2; §0.2.

Locators: OAI26lib Balance.lean (Ent, Balance, mono, transfer, zero, cut, pair, unit, scalar, pi, sigma, sum, high_of_ent).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §2.2, where (i)–(vii) are T1.

**Checks.**

- *A counter forces mass.* For the one-term family f = 1 with lo = 5, hi = 0 and L = 1, the low clause at t(l) = 2^(c+l) gives 2^(c+5) ≤ 2^(c+m), so m ≥ 5. At m = 5 the cut at a b ≤ 4, which removes the term, asks z + 5 ≤ b + 1, so b = 4 and z = 0, and z + 5 ≤ H·(b + 1), which holds when H ≥ 1: it gives 1 ≈_0 0, which holds, while 1 is not 1-close to 0 (|1 − 2d| ≥ 1 > 1/2). For H = 0 the certificate still holds at mass 5, by (vii) (2^5·|F_5| = 2^5 and F_(5,0) = 1 ∈ 2^(−5)·ℤ), but the second condition of the cut fails at every b and z, so the cut gives nothing.

### 0.4 Encodings, gate counts, sign sums and permutation calls

Encodings and gate counts are those of ArithmeticTensorProductFormulaPartIV §3.1(a), and sign sums, permutation calls and tagged functions those of its 3.2(b), where Signed_m is written ℤ(m) and eval(c) is the value of the call. They are recalled here with the notation of this roadmap.

(a) An *encoding* of a set α is an injective map from α into the words {0,1}^Π on a set Π of *pins*; its *width* is |Π|, and 0 when Π is infinite (Mathlib `Nat.card`). The encodings used are: a bit on one pin; [n] by numerals on ⌈log₂ n⌉ bits; {0,1}^n by its n bits; Signed_m by the offset code z ↦ z + m on ⌈log₂(2m + 1)⌉ bits (BooleanCircuitsAndBitArithmetic §4.3); signs on two bits, as an option of a bit with 0 the empty option; an option of α by a flag and the code of α, all zero for the empty option (BooleanCircuitsAndBitArithmetic §7.3); products, finite families and records field by field, by concatenation; naturals by their binary digits and integers by those of their positive and negative parts, on infinitely many pins. For encoded α, β and k ∈ ℕ, f : α → β has *k gates*, Gates(f, k), if the pin bits of f(a), as functions of a ∈ α, are derivable over B₂ in at most k steps from the pin bits of a (BooleanCircuitsAndBitArithmetic §1.5, with α as the set of situations; constants are free). When α and β have finitely many pins this says that some circuit over B₂ with at most k gates maps the code of every a ∈ α to the code of f(a), by the first bullet of BooleanCircuitsAndBitArithmetic §1.5; words that are no codes are unconstrained.

(b) For encoded α and g, k ∈ ℕ, f : α → ℚ is a *sign sum with g guesses and k gates*, Checks(f, g, k), if for some b ≤ g and s : α × {0,1}^b → {−1, 0, 1} with Gates(s, k), f(x) = Σ_(u∈{0,1}^b) s(x, u) for every x. A *permutation call* of arity n and width w is a triple c = (dst, src, tgt) with dst : [n] → [n] and src, tgt : [n] → {0,1}^w; Call(n, w) is the set of these, encoded field by field. The call is *valid* if dst is bijective and tgt(dst(i)) = src(i) for every i, and eval(c) = [c valid]. The *idle call* (dst the identity, all words 0) is valid. f : α → ℚ is *tagged*, Tagged(f, n, w, N, g, k), if for some t ≤ N and F : α × Call(n, w)^t → ℚ with Checks(F, g, k), f(x) = Σ_(c_1, …, c_t) F(x, c_1, …, c_t)·Π_(i ≤ t) eval(c_i) for every x, the sum over all t-tuples of calls: the pins of the calls are inputs of F, not guesses.

The library's cost rules, its gate counts for composition, pairing, arithmetic and validity tests, are not used here as cited statements: every gate count in Layers 1–14 that rests on them is the library's and carries status T2. Gate counts compose and add by the bullet "Laws" of BooleanCircuitsAndBitArithmetic §1.5, on any set of situations; when the pins are finite this is composition and juxtaposition of circuits, BooleanCircuitsAndBitArithmetic §§1.3–1.4. The manuscript's tagged permutation (ATG Section 11, p. 50) has an address at each output; a valid call carries the destination of each input, the same tensor after inverting the permutation, at any arity.

*Needs:* ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2; BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3; Mathlib `Nat.card`, `Nat.clog`, `SignType`.

Locators: OAI26lib Wire/Deck.lean (Bus, width, Gates); CheckSpec.lean (Checks, Call, Call.Valid, Call.eval, Call.idle, Tagged).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2.

**Checks.**

- *Counting valid calls.* A valid call is a bijection dst, any src, and tgt = src∘dst⁻¹, so Call(n, w) has n!·2^(nw) valid calls among n^n·2^(2nw); for n = 2 and w = 1 that is 8 of 64.
- *The direction of dst.* For n = 3, w = 1, dst = (0 ↦ 1, 1 ↦ 2, 2 ↦ 0) and src = (0, 0, 1), the valid target is tgt = (1, 0, 0). The reading tgt(i) = src(dst(i)) would give (0, 1, 0) instead; at w ≥ 1 the two readings give the same valid targets for every src only when dst is an involution.
- *Sign sums are integral.* Checks(f, g, k) forces f to take integer values, so the constant 1/2 is a sign sum for no g and k.

### 0.5 Paid functions

Paid functions are those of ArithmeticTensorProductFormulaPartIV §5.1. Fix k ∈ ℕ; points are those of ℝ^k and views are those of ArithmeticTensorProductFormula §3.1 on them. For a finite set X, a view V of X, f : X → ℚ and a ∈ ℝ, f is *paid at a under V*, Paid(V, f, a), if this follows by finitely many applications of eight rules (its 5.1, recalled here with the names used in Layers 1–14):
- (mono) Paid(V, f, a) and a ≤ b give Paid(V, f, b);
- (zero) Paid(V, 0, a) for every real a;
- (here) if f is seen at one point p, that is constant on the classes of ~_p, then Paid(V, f, 0);
- (mul) Paid(V, f, a) and Paid(V, g, b) give Paid(V, f·g, a + b);
- (pull) if Paid(V, f, a), Y is finite, s : Y → X and W is a view of Y that sees at least what V sees through s (y ~_q y′ under W implies s(y) ~_q s(y′) under V, at every point q), then Paid(W, f∘s, a);
- (wires) for a finite set I, finite sets Y_i and points p_i, q_i (i ∈ I): if Paid(V × Π_i J_i, f, a) on X × Π_i Y_i, where J_i, written joint(p_i, q_i, Y_i), is the view of Y_i seen entirely at p_i and at q_i and nowhere else, then Paid(V, x ↦ Σ_(y∈Π_i Y_i) f(x, y), a + Σ_i ‖p_i − q_i‖·⌈log₂|Y_i|⌉);
- (mix) if Paid(V, f_i, a) for every i in a finite set I, r ≥ 0 and every point of the support of V lies within r of a point p, then Paid(V, Σ_i f_i, a + 8·k·r·⌈log₂|I|⌉);
- (place) if Paid(V, f, a), p ∈ ℝ^k and r > 0, then Paid(φ_*V, f, r·a) for φ(x) = r·x + p.

Here 0.5(i) is its 5.1(i): constant functions are paid at 0; Paid(V, f, a) gives Paid(V, c·f, a) for c ∈ ℚ, and Paid(W, f, a) for every view W of X that sees at least what V sees; a product of finitely many functions paid at a_i is paid at Σ_i a_i.

*Needs:* ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1.

Locators: OAI26lib Paid.lean (Point, joint, Paid, const, congr, mul_left, weaker, prod).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §5.1, where (i) is T1.

**Checks.**

- *Negative costs.* Only the zero function is paid at a negative cost: by induction on the rules, a negative total in (mono), (mul), (pull), (wires), (mix) or (place) forces a negative premise, whose function is 0 by induction, so that the conclusion's function is 0 as well (for (pull), 0∘s = 0); (zero) concludes with 0, and (here) costs 0.
- *A wire.* The equality (y, y′) ↦ [y = y′] on Y × Y, with y seen at p and y′ at q, is paid at ‖p − q‖·⌈log₂|Y|⌉: [y = u]·[u = y′] is paid at 0 under the view that adds u seen at p and at q (here, mul), and (wires) sums out u. For |Y| = 2^E and q = −p a unit vector this is 2E.

### 0.6 Workers, partitions and the return rail

The objects at a scale are those of ArithmeticTensorProductFormulaPartIV: pages, slots, sockets, settings, inputs, workers and ticks of its 6.1(a), taggable workers of its 6.1(b), partitions of its Layer 7, whose existence its 7.1 records, and the socket view, the rail view and the return rail of its 7.2(b). They are recalled here with the notation of this roadmap. Fix a scale c of dimension k. Put n_pg = 2k·(P/q/T), n_set = P/J^8 and w_top = h·s^104.
- *Pages* are [n_pg]; *slots* are the pairs (page, i) with i < T; a *socket* assigns a word of {0,1}^q to each slot; a *setting* is a word of {0,1}^(n_set); an *input* is a pair (setting, socket); a *worker* is a function from inputs to ℚ; *ticks* are [T]; a *tape* is a map from ticks to inputs.
- A worker w is *taggable* if Tagged(w, 2^h, w_top, s, P·s^128, P·s^128) (0.4), inputs encoded by their bits: at most s calls of arity 2^h and width h·s^104, and a sign sum with at most P·s^128 guesses and gates.
- A *partition* is a bijection from the pages onto Tip_k × [P/q/T]; one exists, as n_pg = 2k·(P/q/T).
- For a partition π, the *socket view* on ticks → sockets sees the chunk at tick t and slot σ exactly at the pole of the tip of π(page of σ).
- For a finite set A, the *rail view* on Tip_k → A sees the letter at the tip τ exactly at the pole of τ. The *return rail* of z : Tip_k → A is ret(z) = 1 if z(−, i) = z(+, i) for every i < k, and 0 otherwise.

*Needs:* ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2; §§0.1 and 0.4; §0.5 (for the Check only); ArithmeticTensorProductFormula §3.1; Mathlib `EuclideanSpace`.

Locators: OAI26lib FeedbackSpec.lean (pages, slots, sockets, settings, inputs, workers, Taggable); SpeedSpec.lean (Tip, Partition, Tick, Input); TripSpec.lean (pole, railView, returnRail, slotPole, socketView).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2.

**Checks.**

- *The return rail.* For k = 1 and A = {0, 1}, ret is 1 on the two assignments with z(−, 0) = z(+, 0) and 0 on the other two. The two letters are seen at −e_0 and +e_0, at distance 2, so by 0.5 the rail is paid at 2·⌈log₂|A|⌉ = 2 directly.

### 0.7 Flats, frames and the orientation class

(F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 that there is a flat over ℚ on ℝ^d: some dual-test price over ℚ on ℝ^d (ArithmeticTensorPricesPartII §8.4) has the Euclidean distance as its wire pseudometric.

A *frame* F of dimension k consists of naturals M_F ≥ L ≥ 1, h_F ≥ 1 and m ≥ 1; a finite set Σ of sites with a centre o, a *diode* δ_a ∈ Σ for every tip a and *antipodes* π_i^+, π_i^− (i < k); *marks* μ : Σ → ℝ^k with μ(o) = 0 and μ(π_i^±) = ±M_F·e_i; *caps* c : Σ × Σ → ℚ, positive, with ‖μ(a) − μ(b)‖ ≤ c(a, b) and c(π_i^+, π_i^−) = 2M_F; and a *splice* ς ∈ ℚ with ς > 0. For a dual-test price p over ℚ on a set S, with wire pseudometric d = d_p, and *rows* r, s : Σ → S:
- r *fits* if d(r a, r b) ≤ c(a, b) for all a, b;
- (r, s) is a *pair* if both fit and d(r a, s a) ≤ 1 for all a;
- a *chain* is a family of pairs (r_i, s_i), 0 ≤ i < m, with d(s_i a, r_(i+1) a) ≤ ς for i + 1 < m and d(r_0 a, s_(m−1) a) ≤ 1, for all a;
- catalyst(r) = Σ_(i<k) d(r π_i^+, r π_i^−), credit = 2k·M_F and probe(r, s, a) = d(r o, s δ_a).

For a real η, F is *η-valid* if for every set S and every dual-test price p over ℚ on S:
- (edge) every pair (r, s) has a tip a with d(r o, s o) + h_F·(catalyst(r) + catalyst(s)) ≤ 2h_F·credit − k·L + k·probe(r, s, a) + η;
- (chain) every chain and every tip a have (k/m)·Σ_i probe(r_i, s_i, a) + h_F·Σ_i (catalyst(r_i) + catalyst(s_i)) ≤ 2h_F·m·credit + k·L + η.

The *orientation class* is the statement: for every k ≥ 1, if (F_(k+1)) fails, then for every real η > 0 some frame of dimension k is η-valid.

Frames, their validity and the orientation class are stated here. ArithmeticTensorProductFormulaPartV, planned as the geometry of the induction, is planned to define validity for a class of pseudometrics and to prove the orientation class; the case stated here is the class 𝒞_ℚ of the wire pseudometrics of dual-test prices over ℚ, whose members on a set S are exactly the d_p of dual-test prices over ℚ on S. Here the orientation class is a statement, and every statement that uses it takes it as a hypothesis.

*Needs:* ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4; Mathlib `EuclideanSpace`.

Locators: OAI26lib Euc/Frame.lean (Flat, Axis, Frame, Fits, Joins, Pair, Chain, catalyst, credit, probe, Valid, FrameAPI).

*Status:* definitions; the orientation class is a statement with no route here.

**Checks.**

- *The zero price satisfies both clauses when k ≥ 1.* On every set S the zero function is a dual-test price (each law holds with every value 0), and d = 0. Then (edge) reads 0 ≤ 2h_F·credit − k·L + η = 4k·h_F·M_F − k·L + η, true for η ≥ 0 at any tip as L ≤ M_F, and (chain) reads 0 ≤ 4k·h_F·m·M_F + k·L + η. Validity constrains only prices with long wires. For k = 0 there is no tip, so (edge) fails at every pair and no frame of dimension 0 is valid. 10.1 shows that a flat on ℝ^(k+1) violates it for every η < 1/2.

### 0.8 Fast forms, speed and the speed class

Fast forms are the fast functions of ArithmeticTensorProductFormulaPartIV §7.1(a), Speed is the predicate of its 7.3(c), and the speed class is the statement (S) of its 8.1; they are recalled here with the notation of this roadmap. Fix a scale c of dimension k. Put C_f = T^100000, e_f = E·s^300 and C_loc = e_f/H.
- A *fast form* f consists of a, b ≤ C_f; a map f_inst from {0,1}^a to instructions or none with Gates(f_inst, C_f), an *instruction* being an exponent e ∈ Signed_(e_f) and, for each lane i < H, a code κ_i ∈ {0,1}^b and a list ρ_i : [T/H] → ticks; and a *local function* ℓ : {0,1}^b × (inputs)^(T/H) → ℚ with Checks(ℓ, C_loc, C_loc). For a tape y, f(y) = Σ_(β∈{0,1}^a) of 2^e·Π_(i<H) ℓ(κ_i, y∘ρ_i) over the β with f_inst(β) = (e, κ, ρ).
- *Speed(c)*: for every partition π and every taggable worker w there are a fast form f and d : tapes → ℚ with (1) Π_t w(y_t) ≈_(r^5·E) f(y) + d(y) for every tape y; (2) |d(y)| ≤ 2^(E·s^400) for every y; (3) for every family of settings (θ_t)_t, Paid(socket view of π, (z_t)_t ↦ d((θ_t, z_t)_t), 2kE − E/r^100) (0.5). Here 2kE is the *full price* and E/r^100 the *saving*.
- The *speed class* is the statement: for every k ≥ 2, if (F_(k+1)) fails, then Large_k(Speed).

The speed class is proved here (14.2), given the stamp class and the orientation class. The manuscript's counterpart of Speed is its acceleration theorem (ATG Theorem 9.1, p. 35), compared in 14.2.

*Needs:* ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1; §§0.1, 0.2, 0.4, 0.5, 0.6 and 0.7; ArithmeticTensorProductFormulaPartIII §2.1.

Locators: OAI26lib SpeedSpec.lean (fastPublic, fastExp, fastCost, FastInst, Fast, Fast.eval); TripSpec.lean (fullPrice, speedSave, Speed); Goal.lean (SpeedAPI).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1.

**Checks.**

- *The full price.* A return rail of E bits on each of the k axes, each word seen at the two poles ±e_i, is paid at Σ_i ‖2e_i‖·E = 2kE by 0.5 (the wire Check there): the full price is what a direct certificate costs, and (3) asks for the saving E/r^100 below it.

### 0.9 Markets, quotes, forms and the stamp class

Markets, requests and quotes are those of ArithmeticTensorProductFormulaPartIV §10.1, keys, loads, forms and tickets those of its 10.2, and sound forms, Offers and the stamp class those of its 10.3; the clauses (a)–(f) below are its clauses of the same letters, recalled with the notation of this roadmap. Prices here are dual-test prices over ℚ (ArithmeticTensorPricesPartII §8.4) on a finite set of sites, with wire pseudometric d_p.
- (a) A *market* M consists of finite sets S of sites (|S| ≥ 2) and A of *supply wires*, the ends e_a(0), e_a(1) ∈ S of each wire, costs γ(a) ∈ ℚ with γ ≥ 0 (γ(a) = 0: a *marked* wire), such that S is connected by the wires of positive cost (a property of sites that holds at one end of each such wire if and only if at the other, and holds at one site, holds at all), and a tolerance ε ∈ ℚ with ε > 0.
- (b) A *request* r on a finite set D of demand wires gives each i ∈ D ends in S and a width ω(i) ∈ ℕ, and a mark allowance μ ∈ ℕ; mass(r) = Σ_i ω(i) + μ. *Pins* x give each i ∈ D two words of {0,1}^ω(i), one at each end; ask(x) = 1 if the two words agree for every i, and 0 otherwise.
- (c) A *quote* for r is a real z ≥ 0 such that for every price p on S and every y ≥ 0 with d_p(e_a(0), e_a(1)) ≤ γ(a) on each wire of positive cost and ≤ y on each marked wire, Σ_i ω(i)·d_p(ends of i) ≤ z + μ·y.
- (d) For w, b ∈ ℕ a *key* consists of a width ω_a ≤ w for each supply wire, an exponent e ∈ Signed_b and counters lo, hi ≤ b; a *load* for the key is a word of {0,1}^(ω_a) on each supply wire, padded with 0 to w bits. A *form* F consists of a predicate "valid" on keys and, for each site s, a sign map sign_s(key, pins, padded load) ∈ {−1, 0, 1}. Its *ticket* is t_F(key, x) = 2^e·Σ_load Π_(s∈S) sign_s(key, x, load). Put marked(key) = Σ of ω_a over the marked wires, charge(key) = Σ_a ω_a·γ(a) and hw(w, b, B) = B·(1 + w + b)·(1 + ⌈log₂(w + b)⌉)^100.
- (e) F is *sound* for (M, r, N, L, H, B) if: (total) Σ over valid keys of t_F(key, x) = ask(x) for every x; (balance) for every x the tickets of the valid keys have Balance(L, H, N·mass(r)) with their counters lo, hi (0.3); (locality) for a valid key and a site s, sign_s(key, x, padded load y) = sign_s(key, x′, padded load y′) whenever the pins x, x′ have the same word at every end of a demand wire that lies at s and the loads y, y′ agree on every supply wire with an end at s; (widths) Σ_a ω_a ≤ N·mass(r) for valid keys; (mark) marked ≤ μ for valid keys; (price) for every valid key and every quote z, charge ≤ z + ε·mass(r) + N·(lo + hi) + B; (test, gate) Gates(valid, hw(w, b, B)) and Gates(sign_s, hw(w, b, B)) for every s (0.4).
- (f) Offers(M, D, N, L, H, B): for every request r on D and all w ≥ N·mass(r) and b ≥ B·mass(r), some form with these bounds w, b is sound for (M, r, N, L, H, B). The *stamp class* is the statement: for every market M there is N > 0 such that for every finite D and all L, H > 0 there is B > 0 with Offers(M, D, N, L, H, B). N is chosen before D, L and H, and B after them.

ArithmeticTensorProductFormulaPartIV proves the stamp class in its 10.4; here the stamp class is a statement, and every statement that uses it takes it as a hypothesis. The manuscript's counterpart is its wire templates (ATG Lemma 5.10 and Corollary 5.11, p. 17).

*Needs:* ArithmeticTensorProductFormulaPartIV §§10.1, 10.2 and 10.3; §§0.3 and 0.4; ArithmeticTensorPricesPartII §8.4.

Locators: OAI26lib StampSpec.lean (Market, Request, Request.mass, ask, Quote, Key, pad, Form, Form.ticket, marked, charges, hardware, Sound, Offers, API).

*Status:* notation for ArithmeticTensorProductFormulaPartIV §§10.1–10.3; the stamp class is a statement with no route here.

**Checks.**

- *The empty request.* For D empty and μ = 0, mass(r) = 0 and ask = 1. The key with all widths 0, exponent 0 and counters 0, with every sign 1, has ticket 1 (one load, the empty one) and charge 0 ≤ z + B for every quote z ≥ 0, and its one-term family has Balance at mass 0 by 0.3(iv).

### Examples

Dimension 0 and the order of the quantifiers (0.1); precision 0 and transitivity (0.2); a counter that forces mass (0.3); valid calls counted and the direction of dst (0.4); a paid wire (0.5); the return rail in dimension 1 (0.6); the zero price against a frame (0.7); the full price (0.8); the empty request (0.9).

### Dependencies

0.1 needs ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2 and Mathlib. 0.2 needs ArithmeticTensorProductFormulaPartIV §2.1 and ArithmeticTensorPrices §3.1. 0.3 needs 0.2 and ArithmeticTensorProductFormulaPartIV §2.2. 0.4 needs ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2 and BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3. 0.5 needs ArithmeticTensorProductFormulaPartIV §5.1 and ArithmeticTensorProductFormula §3.1. 0.6 needs 0.1, 0.4, ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2 and ArithmeticTensorProductFormula §3.1. The Check of 0.6 uses 0.5. 0.7 needs ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorPricesPartII §8.4. 0.8 needs 0.1, 0.2, 0.4, 0.5, 0.6, 0.7, ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1 and ArithmeticTensorProductFormulaPartIII §2.1. 0.9 needs 0.3, 0.4, ArithmeticTensorProductFormulaPartIV §§10.1, 10.2 and 10.3 and ArithmeticTensorPricesPartII §8.4.

## Layer 1: signed query lists and their weights

A guess-and-check representation runs a circuit that proposes calls; a slot may also be left disabled. This layer gives the arithmetic of such lists of queries.

### 1.1 Queries, weights, combination and resizing

A *query* of arity n and width w is a call in Call(n, w) or "disabled". called(q) is the call, or the idle call when q is disabled, and valid(q) = eval(called(q)), so a disabled query counts as valid. A *signed query list* over a finite slot set I is a sign σ ∈ {−1, 0, 1} and a query x_i for every slot i; weight(x) = σ·Π_i valid(x_i), and visits(x) is the number of enabled slots. For signed query lists x_i over J (i ∈ I, I finite) and a sign σ, combine(σ, x) is the list over I × J with sign σ·Π_i σ_i and the slots of all x_i side by side. For a list x over [k] and l ∈ ℕ, resize_l(x) is the list over [l] that keeps the slots of index < l and adds disabled slots up to l.

Prove:
- (a) weight(x) ∈ {−1, 0, 1}.
- (b) weight(combine(σ, x)) = σ·Π_i weight(x_i) and visits(combine(σ, x)) = Σ_i visits(x_i). If every x_i with weight(x_i) ≠ 0 has visits(x_i) ≤ ρ_i and weight(combine(σ, x)) ≠ 0, then visits(combine(σ, x)) ≤ Σ_i ρ_i. For lists x_i(κ) (κ in a finite set K), Σ_(u : I → K) weight(combine(σ, (x_i(u_i))_i)) = σ·Π_i Σ_κ weight(x_i(κ)).
- (c) Π_(i<l) valid(resize_l(x)_i) = Π_i valid(x_i) whenever every slot of x of index ≥ l is disabled.
- (d) combine has Gates with 2^32·(1 + |I|) gates (0.4).

Route. (a)–(c) unfold the definitions: products of signs and of values in {0, 1}; a sum over u of a product of independent factors is the product of the sums; padded slots count 1, and the dropped slots are disabled. (d) is the library's count, by composition and juxtaposition (BooleanCircuitsAndBitArithmetic §§1.3–1.4, and on any set of situations the bullet "Laws" of BooleanCircuitsAndBitArithmetic §1.5).

*Needs:* §0.4; BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5.

Locators: OAI26lib Speed/Run.lean (Query, called, valid, Finish, weight, visits); Speed/Bank.lean (Bank); Speed/Assemble/Finish.lean (resize, prod_resize, combine, combine_gates, weight_combine, visits_combine_le, sum_weight_combine, weight_coeff).

*Status:* definitions; (a)–(c) T1; (d) T2.

**Checks.**

- *Disabled slots count as valid.* Padding a list of two valid calls to three slots keeps the product of validities 1. Reading a disabled slot as invalid would make it 0, and resizing would change every weight.
- *The hypothesis of (c).* For the list over [2] with sign −1, slot 0 disabled and slot 1 an invalid call, weight = 0 and visits = 1. resize_1 drops slot 1 and has product 1, so (c) fails when an enabled slot is dropped.

### Examples

Padding and dropping slots (1.1).

### Dependencies

1.1 needs 0.4 and BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5.

## Layer 2: hiding summed variables

Summing out a variable costs, in a paid certificate, the distance between the points that see it times its number of bits. This layer packages that cost for whole views.

### 2.1 Views that hide at a fee

A view W of a finite set Y on ℝ^k *hides at a fee a* if for every finite X, every view V of X on ℝ^k, every f : X × Y → ℚ and every real c, Paid(V × W, f, c) implies Paid(V, x ↦ Σ_(y∈Y) f(x, y), c + a).

Prove:
- (a) A view that hides at a hides at every b ≥ a.
- (b) The view joint(p, q, Y), in which both p and q see y, hides at ‖p − q‖·⌈log₂|Y|⌉; a view in which one point sees y hides at 0.
- (c) If U hides at a, e : Y → Z is a bijection and U sees at least what W pulled back along e sees, then W hides at a.
- (d) If U and W hide at a and b, U × W hides at a + b; a product of views over a finite index set, the i-th hiding at a_i, hides at Σ_i a_i.
- (e) *Equality tests.* If under V the point p sees u : X → Y and q sees v : X → Y, with Y finite, then Paid(V, x ↦ [u(x) = v(x)], ‖p − q‖·⌈log₂|Y|⌉).

Route. (b) is the rule (wires) of 0.5 for one wired variable, after pulling back to a product over a one-element index set; a point p seeing y is joint(p, p, Y), at distance 0. (c) and (d) pull back along the bijection and sum the two variables in turn (induction on the index set for products). (e) Multiply the certificates Paid(V × joint(p, q, Y), [u(x) = y], 0) and Paid(V × joint(p, q, Y), [y = v(x)], 0), each by (here) at p and at q, and hide y by (b).

*Needs:* §0.5; ArithmeticTensorProductFormula §3.1.

Locators: OAI26lib Speed/Hide.lean (Hide, free, mono, edge, atom, via, prod, pi, piZero, paidEq).

*Status:* T1.

**Checks.**

- *Whole bits.* For |Y| = 1 the test of (e) is the constant 1 and the fee is 0. For |Y| = 3 the fee is 2·‖p − q‖, as ⌈log₂ 3⌉ = 2; a fee of log₂ 3·‖p − q‖ ≈ 1.585·‖p − q‖ is not what the rule (wires) gives.

### Examples

Equality tests on one and on three letters (2.1).

### Dependencies

2.1 needs 0.5 and ArithmeticTensorProductFormula §3.1.

## Layer 3: two-phase balance, tallies and contracts

The coefficients built in Layers 8–12 come from two purchases, in two phases, each with its own pair of error counters. This layer extends balance certificates to such meters and records the bookkeeping of tallies and contracts.

### 3.1 Two-phase balance

(a) A *meter* μ gives four counters μ(φ, ι) ∈ ℕ, for the phase φ ∈ {1, 2} and ι ∈ {lo, hi}; μ(1, ·) ∈ ℕ² is the pair of first-phase counters. For a finite set I, meters μ_i and f : I → ℚ, Side(L, H, m; μ; f) holds if:
- (low) for every t : ℕ² × ℕ → ℚ and c ∈ ℤ with |t(κ, l)| ≤ 2^(c + L·l) for all κ, l, |Σ_i f_i·t(μ_i(1, ·), μ_i(2, lo))| ≤ 2^(c + m);
- (high) for every t : ℕ² × ℕ × ℕ → ℚ and c ∈ ℤ with t(κ, l, h) ∈ 2^(c − H·h)·ℤ for all κ, l, h, Σ_i f_i·t(μ_i(1, ·), μ_i(2, lo), μ_i(2, hi)) ∈ 2^(c − L·m)·ℤ.

At a scale c (0.1), Twin_c(m; μ; f) holds if Balance(L1, H1, m) holds for f with the first-phase counters (0.3) and Side(L2, H2, boost·m; μ; f) holds, where L1 = r0^(10^9), H1 = r0^(3·10^9), L2 = r^(10^9), H2 = r^(3·10^9) and boost = r^(10^5).

Prove:
- (a′) Twin_c passes to any g on a finite J with meters ν_j such that Σ_j g_j·t(ν_j) = Σ_i f_i·t(μ_i) for every function t on meters; it holds for f = 0; it holds for one index at meter 0 with value x when |x| ≤ 2^m and x ∈ 2^(−m)·ℤ; it multiplies (index sets I × J, masses and meters added; likewise over finite families); it scales by such an x (mass n + m when |x| ≤ 2^n and x ∈ 2^(−n)·ℤ); and it passes to disjoint unions and to sums over a finite J at every mass n ≥ ⌈log₂|J|⌉ + m.
- (b′) *Cut.* If Twin_c(m; μ; f) and z + m ≤ r0^(5·10^8)·(b + 1), then Near_z(Σ_i f_i, Σ of f_i over the i whose four counters are all ≤ b).

Route. (a′) Side obeys the rules of Balance (0.3) test by test (products: test in one factor with the other's counters added; sums: the bound for |J| terms of 0.2(vii)); Twin applies them in each phase, the second at the masses boost·m (boost ≥ 1; for one term, 2^(−m)·ℤ ⊆ 2^(−L·m)·ℤ and Balance is monotone in the mass). (b′) The cut of Balance (0.3(i)) for the first phase at precision z + 1; the second phase, restricted to the indices whose first-phase counters are ≤ b, is a Balance (tests that vanish elsewhere), cut at z + 1; transitivity (0.2(v)) at z < z + 1. The four conditions z + 1 + m ≤ L1·(b + 1), z + 1 + L1·m ≤ H1·(b + 1), z + 1 + boost·m ≤ L2·(b + 1) and z + 1 + L2·boost·m ≤ H2·(b + 1) follow from z + m ≤ r0^(5·10^8)·(b + 1), as r0 ≤ r and 10^9 + 10^5 + 5·10^8 < 3·10^9.

*Needs:* §§0.1, 0.2 and 0.3.

Locators: OAI26lib Speed/Twin.lean (Ticks, Meter, Side and its rules, L1, H1, L2, H2, boost, Twin, transfer, zero, pair, unit, scalar, sigma, sum, pi, cut).

*Status:* definitions; (a′), (b′) T1.

**Checks.**

- *The exponent margin.* The largest exponent of r used against H2 in the route is 10^9 + 10^5 + 5·10^8 = 1 500 100 000, below 3·10^9 = 3 000 000 000.
- *Nothing to cut.* If b is at least every counter, both sums of (b′) are Σ_i f_i, and the cut is the reflexivity of 0.2(i).

### 3.2 Tallies, aggregation and contracts

(b) A *tally* in Tally(m, p) is an exponent e ∈ Signed_m, a room in {0, …, p} and a meter with counters ≤ m; ticks(σ) is the sum of its four counters. The *aggregate* of finitely many tallies σ_i (i ∈ I) sums every field, a tally in Tally(|I|·m, |I|·p). For a natural hop, fee_hop(σ) = r0·ticks(σ) − room(σ)·hop, a real number.

(c) For f : I → ℚ, tallies σ_i with exponents e_i, x ∈ ℚ and a mass m, Contract_c(m; σ; f; x) holds if Σ_i 2^(e_i)·f_i = x and Twin_c(m; meters of σ_i; i ↦ 2^(e_i)·f_i).

Prove:
- (c′) 2 to the exponent of an aggregate is the product of the 2^(e_i); meters, ticks, rooms and fees add; Σ_i (base + fee_hop(σ_i)) = |I|·base + fee_hop(aggregate); and aggregation has Gates with 2^80·(1 + |I|)·(1 + ⌈log₂|I|⌉ + ⌈log₂ m⌉ + ⌈log₂ p⌉) gates.
- (d′) Contracts multiply over a finite J with a common tally map (index tuples, aggregated tallies, mass |J|·m, values multiplied), add over J (at mass ≥ ⌈log₂|J|⌉ + m), take a sign factor, and can be pushed onto the tallies (index set the tallies, coefficients grouped by tally, same mass).

Route. (c′) and (d′) unfold the definitions with 3.1(a′); the gate count is the library's, by composition and juxtaposition (BooleanCircuitsAndBitArithmetic §§1.3–1.4, and the bullet "Laws" of BooleanCircuitsAndBitArithmetic §1.5).

*Needs:* §§0.4 and 3.1; BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5.

Locators: OAI26lib Speed/Common.lean (Score, Score.meter, ticks); Speed/Assemble/Aggregate.lean (aggregate and its lemmas); Speed/Assemble/Contract.lean (Contract, pi, sum, sign, push).

*Status:* definitions; (d′) and the identities of (c′) T1; the gate count of (c′) T2.

**Checks.**

- *Fees add.* At r0 = 2 and hop = 10, tallies with ticks 3 and 5 and rooms 1 and 2 have fees 6 − 10 = −4 and 10 − 20 = −10; their aggregate has ticks 8 and room 3, and fee 16 − 30 = −14 = −4 + (−10).

### Examples

The exponent margin and the trivial cut (3.1); additive fees (3.2).

### Dependencies

3.1 needs 0.1, 0.2 and 0.3. 3.2 needs 0.4, 3.1 and BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5.

## Layer 4: colour pairing and compaction

The radix reduction of Layer 7 moves records into buckets by colour, and the boxes of Layer 8 compact the enabled slots of a query list. Both rest on one statement: a permutation that matches two colourings with equal populations, applied to payloads by circuits linear in the number of positions. This layer states it and derives compaction from it; Layer 6 proves it.

### 4.1 The pairing class

(a) The *pairing class* is the statement: for every finite set I and every encoded colour set C with finitely many pins there is a map π assigning to a, b : I → C a permutation π(a, b) of I such that
- (i) b(π(a, b)(i)) = a(i) for all i whenever a and b have the same colour populations (|a⁻¹(z)| = |b⁻¹(z)| for every z ∈ C), and
- (ii) for every encoded payload set α with finitely many pins, (a, b, x) ↦ x∘π(a, b) and (a, b, x) ↦ x∘π(a, b)⁻¹, for x : I → α, have Gates with c_pair(I, C, α) = 2^(10^6)·(1 + |C|)^8·(1 + |I|)·(1 + width C + width α + ⌈log₂|I|⌉) gates.

It is proved in 6.3(d).

*Needs:* §0.4.

Locators: OAI26lib Speed/RadixSpec.lean (pairCost, PairAPI).

*Status:* definition (a statement).

**Checks.**

- *Populations.* On I = [3] with colours {0, 1}, a = (1, 1, 0) and b = (1, 0, 0) admit no permutation with b∘π = a, since a takes the colour 1 twice and b once; for a = (0, 0, 1) and b = (1, 0, 0), every such π has π(2) = 0, and two permutations qualify.

### 4.2 Size, compaction and squeezing, given the pairing class

Given the pairing class:
- (b) The size of a subset p ⊆ I, as a function of p, has Gates with 4096·|I|·(1 + ⌈log₂|I|⌉) gates.
- (c) There is a bijection compact_p : I → [|I|] sending p onto the first |p| positions (the order inside p and outside it unspecified). For every encoded payload set α with finitely many pins, pack_p(x) = x∘compact_p⁻¹ for x : I → α and unpack_p(y) = y∘compact_p for y : [|I|] → α, as functions of (p, x) and (p, y), have Gates with c_pack(I, α) = 2^1000100·(1 + |I|)·(1 + width α + ⌈log₂|I|⌉) gates.
- (d) For a signed query list x over I and k ∈ ℕ, squeeze_k(x) packs the enabled slots to the front by (c), sets the sign to 0 if visits(x) > k and resizes to k slots (1.1). weight(squeeze_k(x)) = weight(x) whenever weight(x) ≠ 0 implies visits(x) ≤ k, and squeeze_k has Gates with 2^32·c_pack(I, queries) + 2^32·⌈log₂ k⌉ gates.

By 6.3(d) the pairing class holds, so (b)–(d) hold without hypothesis.

Route. (c) compact_p is π(a, b) for the two-colour maps a = [· ∈ p] and b = [the position under a fixed enumeration of I is < |p|], which have equal populations, followed by the enumeration; its circuits are those of 4.1(ii) at two colours, with (b) for |p|. (d) When visits(x) ≤ k the packed slots of index ≥ k are disabled, so 1.1(c) applies, and the product of the values is invariant under the permutation; otherwise weight(x) = 0, and the masked sign gives 0. (b) and the gate counts are the library's, by composition and juxtaposition (BooleanCircuitsAndBitArithmetic §§1.3–1.4, and the bullet "Laws" of BooleanCircuitsAndBitArithmetic §1.5).

The manuscripts state a linear-time sparse compaction (ATG Lemma 10.2, p. 50, after OAI26 Lemma 10.2, p. 47): for C ≥ 1 and n ≤ C·m inputs, a bipartite graph of degrees bounded in terms of C on which a deterministic procedure matches every set of at most ⌊m/2⌋ active inputs to distinct neighbouring outputs, with a word-operation count linear in m. Neither states the pairing class, a colour-respecting permutation of all of I with an explicit circuit size.

*Needs:* §§0.4, 1.1 and 4.1; BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5 and 2.1.

Locators: OAI26lib Speed/Compact.lean (pop, pop_gates, matchColor, scatterColor, gatherColor, compactCost, compact, compact_lt, pack, unpack, pack_gates, unpack_gates); Speed/Assemble/Finish.lean (squeeze, weight_squeeze, squeeze_gates).

*Status:* (b)–(d) T1 for the identities from 4.1, T2 for the gate counts.

**Checks.**

- *Compaction is a pairing.* For I = [3] with the identity enumeration and p = {2}, a = (0, 0, 1) and b = (1, 0, 0), so compact_p(2) = 0, as in the Check of 4.1.
- *The hypothesis of (d).* A list with sign 1 and two enabled valid calls has weight 1 and visits 2; squeeze_1 masks its sign and has weight 0.

### Examples

Two colourings with and without equal populations (4.1); compaction of one element and an over-full squeeze (4.2).

### Dependencies

4.1 needs 0.4. 4.2 needs 0.4, 1.1, 4.1 and BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5 and 2.1.

## Layer 5: unbalanced fans and unique-neighbour peeling

A fan is a bipartite multigraph with sixteen edges at each left vertex in which small sets have many distinct neighbours. In such a graph every small set has many vertices with a private edge, and peeling them round after round matches the set into the right side. This layer applies two general statements on left-regular bipartite multigraphs, ExpanderGraphsPartII §§2.1 and 3.3.

### 5.1 Fans and private edges

For a finite set I put sparse(I) = ⌊|I|/2^256⌋ and children(I) = ⌊|I|/2^100⌋. A *fan* is a map f : I × [16] → J (sixteen edges from each i, repetitions allowed) such that every a ⊆ I with |a| ≤ sparse(I) has |f(a × [16])| ≥ 13·|a|. For a ⊆ I an edge (i, ℓ) with i ∈ a is *private* if no other edge of a × [16] has the same image, and next(a) is the set of i ∈ a with no private edge.

Prove:
- (a) For finite I and nonempty finite J with |J| = children(I), a fan f : I × [16] → J exists.
- (b) If f is a fan and |a| ≤ sparse(I), then 2·|next(a)| ≤ |a|.

Route. (a) The unbalanced random bipartite expanders of ExpanderGraphsPartII §3.3, with r = 16, A = 13, n = |I|, m = |J| and K = sparse(I). If K = 0 every map is a fan. Otherwise n ≥ 2^256, m ≥ n/2^101 and K ≤ n/2^256, so e^14·13³·n·K² ≤ e^14·2197·2^(−512)·n³ ≤ 2^(−303)·n³/3 ≤ m³/3; with 13 < 15 = r − 1 and K ≤ n, some tuple of the sample space has the expansion, and the left vertex i with its edges (i, ℓ), ℓ < 16, makes it a fan. The library proves this case by the same union bound, with at most (4n/s)^s subsets of size at most s. (b) The unique-neighbour inequality of ExpanderGraphsPartII §2.1, clause (1), at r = 16, A = 13 and K = sparse(I), for the multigraph (i, ℓ) ↦ f(i, ℓ) after enumerations of I and J, whose expansion 13 up to size sparse(I) is the fan condition: next(a) is the set S′ there for S = a, so |next(a)| ≤ (3/13)·|a|.

*Needs:* ExpanderGraphsPartII §§2.1 and 3.3.

Locators: OAI26lib Speed/Radix/Expand.lean (sparse, Rich, children, Fan, fan_exists); Speed/Radix/Peel.lean (privateMask, nextMask); Speed/Radix/Coin.lean (card_masks).

*Status:* (a), (b) T1 given ExpanderGraphsPartII §§2.1 and 3.3.

**Checks.**

- *The margin in (a).* log₂(e^14·2197) ≈ 31.30, so the left side is at most 2^(−480.7)·n³, while m³/3 ≥ 2^(−303)·n³/3 ≈ 2^(−304.6)·n³.
- *Thresholds.* For |I| < 2^100, children(I) = 0 and no nonempty J qualifies, so (a) is vacuous; for 2^100 ≤ |I| < 2^256, sparse(I) = 0 and every map is a fan.
- *Why thirteen distinct images.* A vertex whose sixteen edges share one image has no private edge, so peeling would never remove it; the fan condition at a = {i} forces at least 13 distinct images once sparse(I) ≥ 1.

### 5.2 The packing switchboard

A *switchboard* from I to J is an encoded set of knobs, a relation R_κ ⊆ I × J for each knob κ and a *selection cost* τ such that (κ, x) ↦ R_κ(x) and (κ, y) ↦ R_κ⁻¹(y), on subsets x ⊆ I and y ⊆ J, have Gates with τ gates.

Prove (c): for finite I and nonempty J with |J| = children(I) there are a switchboard from I to J with selection cost at most 2^100·|I| and a map with Gates of 2^100·|I|·(1 + ⌈log₂|I|⌉) gates that sends each a ⊆ I with |a| ≤ sparse(I) to a knob whose relation is a matching (injective on both sides) with domain exactly a.

Route. Take a fan by 5.1(a). Peel in R = ⌈log₂|I|⌉ + 1 rounds: a_0 = a and a_(j+1) = next(a_j), choosing for each i ∈ a_j ∖ a_(j+1) its least private edge. By 5.1(b), 2^j·|a_j| ≤ |a|, so a_R = ∅ and every i ∈ a gets one edge; the chosen edges form a matching by the peeling clause of ExpanderGraphsPartII §2.1, clause (2) (a chosen edge's image receives no other edge from the current set, and later sets are subsets). The relation of the chosen edges is the knob's relation, and its image and preimage circuits are those of the edge list.

*Needs:* §§0.4 and 5.1; ExpanderGraphsPartII §2.1.

Locators: OAI26lib Speed/Radix/Peel.lean (take, drop, rounds, states, pick, finish, matching, dom, peel); Speed/Radix/Fabric.lean (Fabric).

*Status:* (c) T1 for the matching, T2 for the gate counts.

**Checks.**

- *Enough rounds.* 2^R ≥ 2|I| > |a| for nonempty I, so a_R = ∅; for |a| = 1 one round suffices, the vertex having a private edge by the third Check of 5.1.

### Examples

The margin of the union bound, the thresholds and a vertex with one image (5.1); one round of peeling (5.2).

### Dependencies

5.1 needs ExpanderGraphsPartII §§2.1 and 3.3. 5.2 needs 0.4, 5.1 and ExpanderGraphsPartII §2.1.

## Layer 6: exact matchings and the pairing instance

### 6.1 Rich lists

Prove (a): for every finite set I there is a list of 2^520·|I| pairs in I × I that meets a × b for all a, b ⊆ I with |a|, |b| > sparse(I).

Route. For fixed a, b of sizes greater than sparse(I), so greater than |I|/2^256, a list of independent uniform pairs misses a × b with probability (1 − |a||b|/|I|²)^(2^520·|I|) ≤ (1 − 2^(−512))^(2^520·|I|) ≤ e^(−256·|I|), and there are at most 4^|I| pairs (a, b), with 4^|I| < e^(256·|I|) for |I| ≥ 1; so some list meets all. For I = ∅ there are no such a, b.

*Needs:* §5.1; Mathlib `Real.one_sub_le_exp_neg`.

Locators: OAI26lib Speed/Radix/Expand.lean (richSize, Rich, rich_exists).

*Status:* T1.

**Checks.**

- *Counting.* (1 − 2^(−512))^(2^520·|I|) ≤ exp(−2^(−512)·2^520·|I|) = e^(−256·|I|), and ln 4 ≈ 1.386 < 256.

### 6.2 Greedy and exact matchings

Prove:
- (b) There are a switchboard from I to I with selection cost at most 2^600·|I| and a map with Gates of 2^600·|I| gates sending two subsets a, b ⊆ I of equal size to a knob whose relation is a matching from a part of a onto a part of b that leaves equally many elements unmatched in a and in b, at most sparse(I) of each.
- (c) There are a switchboard from I to I with selection cost at most 2^1000·|I| and a map with Gates of 2^1000·|I|·(1 + ⌈log₂|I|⌉) gates sending a, b ⊆ I with |a| = |b| to a knob whose relation is a matching with domain a and range b.

Route. (b) Along the list of 6.1, take an edge whenever both its ends are still free in a and in b (the greedy matching of the list, a recursion along the fixed list); if more than sparse(I) elements stay free on both sides, 6.1 gives an edge between them, which the recursion would have taken. (c) Induction on |I|: (b); if sparse(I) = 0 its matching is exact; otherwise pack the unmatched parts of a and of b into [children(I)] by 5.2 (they have equal sizes at most sparse(I)), match them there by the induction hypothesis, and compose the greedy matching with "pack, match, unpack". The gate counts are the library's.

*Needs:* §§0.4, 5.2 and 6.1.

Locators: OAI26lib Speed/Radix/Greedy.lean (Almost, greedy); Speed/Radix/Pair.lean (pair).

*Status:* (b), (c) T2.

**Checks.**

- *Equal sizes.* For |a| ≠ |b| no matching has domain a and range b, so (c) needs |a| = |b|; (b) leaves |a| − (matched) unmatched elements on each side, equal because |a| = |b|.

### 6.3 The pairing class holds

Prove (d): the pairing class of 4.1 holds. Hence 4.2(b)–(d) hold without hypothesis.

Route. One knob of (c) per colour z, for the subsets a⁻¹(z) and b⁻¹(z): when the populations agree, the union of the per-colour matchings is the graph of a permutation with property (i) of 4.1, and otherwise the identity is taken. x∘π(a, b) and x∘π(a, b)⁻¹ are computed bit by bit through the switchboards, the knobs once per colour, which gives c_pair. The statement is proved in the collection's Lean development, by a closed term with no class argument.

*Needs:* §§4.1 and 6.2.

Locators: OAI26lib Speed/Radix/Pair.lean (pair, balanced, glue, transport, the instance pairAPI).

*Status:* T2.

### Examples

The counting of rich lists (6.1); unequal sizes (6.2).

### Dependencies

6.1 needs 5.1. 6.2 needs 0.4, 5.2 and 6.1. 6.3 needs 4.1 and 6.2.

## Layer 7: mixing permutations and radix reduction

A call of large arity is replaced exactly by calls of small arity: the records are sorted inside rows of the small arity, mixed across rows by one fixed permutation, and moved into buckets by their leading address digit, the few misplaced records being repaired by colour pairing.

### 7.1 The radix class

(a) The *radix class* is the statement: for all natural numbers g, d, D, n, b, w with 2^(10^9) ≤ D, D and d powers of two, D ≤ d, g = D·d, n = 2^g, b = 2^d, w = 0 or a power of two, 2^(10^9)·g ≤ w and w^(10^6) ≤ b, there are a guess space U of width at most Φ(D)·n·w and a map f sending a call x ∈ Call(n, w) and u ∈ U to a sign and a family of N_D(n, b) = ⌊2^20·D·n/b⌋ calls in Call(b, 4w), with Gates of Φ(D)·n·w gates, such that for every call x, Σ_(u∈U) sign(f(x, u))·Π_i eval(f(x, u)_i) = eval(x).

It is proved in 7.5(e).

*Needs:* §§0.4 and 1.1.

Locators: OAI26lib Speed/RadixSpec.lean (radixFee, radixExtra, radixSlots, RadixAPI).

*Status:* definition (a statement).

**Checks.**

- *Sizes.* The hypotheses force w ≥ 2^(10^9), hence d ≥ 10^6·log₂ w ≥ 10^15; d is then a power of two divisible by 128.

### 7.2 Permutations with small discrepancy

Let I and K be finite sets, I nonempty, and x_k, z_k ⊆ I for k ∈ K.
- (b) If 0 < t ≤ 1 and |K| ≤ e^v, some permutation σ of I has t·(|σ⁻¹(x_k) ∩ z_k| − |x_k|·|z_k|/|I|) ≤ v + t²·|I|/2 for every k.
- (b⁺) If t is real and |K| ≤ e^v, some permutation σ of I has t·(|σ⁻¹(x_k) ∩ z_k| − |x_k|·|z_k|/|I|) ≤ v + t²·|I|/8 for every k.

(b) follows from (b⁺), as t²·|I|/8 ≤ t²·|I|/2.

Route of (b⁺). The permutation form of sampling without replacement, ChernoffBoundsForBoundedSums §5.3, clause (2), with a = 0, b = 1, x_k the indicator of the set x_k and z_k the sample positions: Σ_(i∈z_k) [σ(i) ∈ x_k] = |σ⁻¹(x_k) ∩ z_k|, of mean |x_k|·|z_k|/|I| under a uniform σ.

Route of (b), from ChernoffBoundsForBoundedSums §5.2 as it stands. For σ uniform on the permutations of I, (σ(i))_(i∈z) read along an enumeration of z is a sample without replacement of |z| positions (Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`), so S′ = |σ⁻¹(I ∖ x) ∩ z| is the sum of a sample of size |z| without replacement from the indicator of I ∖ x, of mean m′ = |z|·(|I| − |x|)/|I| ≤ |I|, and |σ⁻¹(x) ∩ z| − |x|·|z|/|I| = m′ − S′. The lower Poisson bound of 5.2 gives E[exp(t·(m′ − S′))] ≤ exp(m′·(e^(−t) − 1 + t)) ≤ exp(t²·|I|/2) for t ≥ 0; so the mean over σ of the sum over k of these exponentials is at most e^(v + t²|I|/2), and some σ has the sum, hence each term, below it. The library argues without probability: σ minimises Σ_k exp(t·gap_k(σ)); a transposition changes each gap by at most 1, and averaged over all ordered pairs of positions the change of gap_k is −(2/|I|)·gap_k(σ), so minimality bounds each term by exp(v + t²|I|/2).

*Needs:* ChernoffBoundsForBoundedSums §§5.2 and 5.3; Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`; Mathlib `Equiv.Perm`, `Real.exp`.

Locators: OAI26lib Speed/Radix/Potential.lean (gap, potential).

*Status:* (b) T1; (b⁺) T1 given ChernoffBoundsForBoundedSums §5.3.

**Checks.**

- *Some permutation, not every one.* For I = {0, 1}, one k with x = z = {0}, v = 0 and t = 1, the identity has t·gap = 1 − 1/2 = 1/2 > 1/4 = v + t²·|I|/8, while the transposition has −1/2 ≤ 1/4. With the bound v + t²·|I|/2 = 1 of (b) both qualify.
- *No constraint.* For K empty there is nothing to prove; |K| ≤ e^v then holds for every v.

### 7.3 The mixing permutation

Prove (c): for t ≥ 256, b = t^128 and a finite set I of rows, some permutation σ of I × [b], the *mixing permutation*, has the following property. If x, y : I × [b] → [t] have nondecreasing rows, u : [b] → [t] is nondecreasing, each row of y is a rearrangement of the corresponding row of x∘σ, and y as a whole is a rearrangement of (i, j) ↦ u(j), then y(i, j) ≠ u(j) at no more than ⌊|I|·b/t^8⌋ positions.

Route. 7.2(b) applied to the cuts "row prefix below a threshold", then the binary case by a Hamming count and a union over the t thresholds.

*Needs:* §7.2.

Locators: OAI26lib Speed/Radix/Mixer.lean (Mixer, mixer).

*Status:* T2.

**Checks.**

- *One row.* For |I| = 1, y is the sorted rearrangement of the row of x∘σ and a rearrangement of u, which is sorted, so y = u and there is no mismatch, for every σ.

### 7.4 Reduction by sorted tables

Prove (d): for t ≥ 256 a power of two, b = t^128, k ≥ 0, n = t^k·b and ⌈log₂ n⌉ ≤ w, there are a guess space U of width at most cost_k = 2^(2·10^6·(1+k))·n·w, a canonical witness W(x) ∈ U for every x ∈ Call(n, w), and a map V with Gates of cost_k gates that sends (x, u) to a truth value and (2k + 1)·t^k calls in Call(b, 4w), such that the truth value holds and all these calls are valid if and only if u = W(x) and x is valid.

Route. Induction on k. At k = 0 the call is padded to width 4w. One step: the n records (address, word) of a call sit in B = n/b rows of b. The witness is a pair of row-sorted tables, the first sorting each row by address, the second sorting the rows after the mixing permutation of 7.3. Each sorted row is certified by one call of arity b (its gathering indices as the map) and an order check with ties broken by position, whose accepted table is unique: it is the stable sort of ArithmeticTensorProductFormulaPartIV §4.2(ii), by Mathlib `Tuple.eq_sort_iff'`. By 7.3 the second table differs from the bucket layout by the leading address digit in few positions, repaired by pairing by colour on a packed prefix (4.2, 6.3); a bucket check and t child calls of arity n/t on the corrected buckets finish the digit. The run passes with all calls valid if and only if the witness is the true pair of tables and the call is valid. Counts: 2B + t·(2(k − 1) + 1)·t^(k−1) = (2k + 1)·t^k calls.

*Needs:* §§0.4, 1.1, 4.2, 6.3 and 7.3; ArithmeticTensorProductFormulaPartIV §4.2; Mathlib `Tuple.sort`, `Tuple.eq_sort_iff'`.

Locators: OAI26lib Speed/Radix/Local.lean (verify); Speed/Radix/Repair.lean (repair, prefix_size); Speed/Radix/Step.lean (Frame, frame, run, run_verify); Speed/Radix/Proof.lean (cost, Reduced, base, step, routes).

*Status:* T2.

**Checks.**

- *Counts.* With B = t^k, 2t^k + (2k − 1)·t^k = (2k + 1)·t^k; at k = 0 one call remains, the padded input.

### 7.5 The radix class holds

Prove (e): the radix class of 7.1 holds.

Route. d is a power of two with d ≥ 1024 (7.1, Check), so t = 2^(d/128) ≥ 256 and b = t^128. With k = 128·(D − 1), n = b^D = t^k·b, and ⌈log₂ n⌉ = g ≤ w. The sign is the truth value of 7.4, and the calls are padded with idle calls to N_D(n, b) ≥ (2k + 1)·t^k = (256(D − 1) + 1)·t^k. The sum over u then has exactly the witness term when x is valid and none otherwise. The library counts 256·(1 + cost_k) gates for the sign and the padded calls, at most Φ(D)·n·w as 2·10^6·(1 + k) + 9 ≤ 10^15·D. The statement is proved in the collection's Lean development, by a closed term with no class argument.

The manuscripts lift a short sorter (ATG Lemma 10.3, p. 50, after OAI26 Lemma 14.2, p. 71): from a stable sorter of N records, N ≥ 16 a power of two, they build a stable sorter of every list of length L ≥ N, using the short sorter as a black box between rearrangements fixed in advance, with at most a constant times L times a fixed power of 1 + log L/log N positions. ATG's proof of its Lemma 13.1 (p. 64) certifies a stable sort by one call and an order check with unique witnesses, and keeps the order through stable radix passes. Neither states the radix class: 7.5 is an exact identity between calls with a unique witness, at a cost exponential in the number of digits, and it mixes by the permutation of 7.3, not by a cyclic deal of sorted columns.

*Needs:* §§7.1 and 7.4.

Locators: OAI26lib Speed/Radix/Proof.lean (realise, the instance radixAPI).

*Status:* T1 given 7.4 for the identity; the gate count is the library's.

**Checks.**

- *Enough slots.* N_D(n, b) = 2^20·D·t^k ≥ (256(D − 1) + 1)·t^k for every D ≥ 1, and 2·10^6·(1 + 128(D − 1)) + 9 ≤ 10^15·D: at D = 1 the left side is 2 000 009, and it grows by 2.56·10^8 per unit of D.

### Examples

Some permutation but not every one (7.2); one row (7.3); the call counts (7.4); the slot and size margins (7.5).

### Dependencies

7.1 needs 0.4 and 1.1. 7.2 needs ChernoffBoundsForBoundedSums §§5.2 and 5.3 and Tau Ceti. 7.3 needs 7.2. 7.4 needs 0.4, 1.1, 4.2, 6.3, 7.3, ArithmeticTensorProductFormulaPartIV §4.2 and Mathlib. 7.5 needs 7.1 and 7.4.

## Layer 8: catalyst boxes

A catalyst box replaces one call of the advance, times the return rail of its catalysts, by a dyadic sum of coefficients, each with a price below that of checking the rail directly, a two-phase balance certificate and a guess-and-check run with few enabled calls.

### 8.1 Foci, catalyst placements and box tallies

Fix a scale c of dimension k (0.1).
- A *focus* consists of a power of two d with s ≤ d ≤ h, b = 2^d, w = d·s^104, v = 4·D_M·w and hop = b·w.
- A *catalyst placement* consists of an integer M′ with 1 ≤ M′ ≤ r0 and a power of two factor with 1 ≤ factor ≤ r0; capacity = factor·hop, and the *contact* of a tip t is M′·pole(t).
- Put slots = r0^(10^5), g_box = hop·r0^(10^6) and c_box = hop·s^8; the tick fee is r0. A *box tally* is a tally in Tally(hop·s, slots) (3.2).

*Needs:* §§0.1, 0.6 and 3.2.

Locators: OAI26lib Speed/Common.lean (radixD, Focus, Layout, Focus.hop, Layout.capacity, slots, boxGuess, boxCost, boxScore, toll, BoxScore).

*Status:* definitions.

### 8.2 Catalyst boxes and the box class

(b) A *box input* is a call in Call(b, v) together with a *catalyst*: a word of capacity bits for each of the 2k tips. The *box view* lets the origin see the call and the contact of t see the catalyst word of t. A *catalyst box* for a placement and a focus consists of coefficients coeff(σ, y) ∈ ℚ for box tallies σ and box inputs y, and a guess space U with a run map, such that:
- (total) Σ_σ 2^(e(σ))·coeff(σ, y) = eval(call of y)·ret(catalyst of y), the return rail ret (0.6) being 1 when the words at the tips (−, i) and (+, i) agree for every i, and 0 otherwise;
- (balance) Twin_c(g_box; meter of σ; σ ↦ 2^(e(σ))·coeff(σ, y)) for every input y (3.1);
- (price) Paid(box view, coeff(σ, ·), 2M′·k·capacity + 128·hop + r0·ticks(σ) − room(σ)·hop) for every σ (0.5);
- (hardware) width U ≤ g_box; run sends (σ, y, u) to a signed query list over [slots] with calls in Call(b, w) (1.1), with Gates of c_box gates; coeff(σ, y) = Σ_(u∈U) weight(run(σ, y, u)); and run(σ, y, u) of nonzero weight has at most room(σ) enabled slots.

Boxed(c) holds if some catalyst placement has a catalyst box for every focus.

(c) The *box class* is the statement: for every k ≥ 2, if (F_(k+1)) fails (0.7), then Large_k(Boxed). Its instance, given the stamp class and the orientation class, is 10.2(b).

*Needs:* §§0.4, 0.5, 0.6, 0.7, 1.1, 3.1, 3.2 and 8.1; §2.1 (for the first Check only); ArithmeticTensorProductFormula §3.1; ArithmeticTensorProductFormulaPartIII §2.1.

Locators: OAI26lib Speed/BoxSpec.lean (Layout.contact, Layout.portView, Catalyst, BoxInput, boxView, Box, Boxed, BoxAPI); TripSpec.lean (pole, returnRail).

*Status:* definitions.

**Checks.**

- *The price of the rail.* Checking the return rail directly costs 2M′·k·capacity: the words of tip (±, i) are seen at the contacts ±M′·e_i, at distance 2M′, and each has capacity bits, so 2.1(e) pays each axis at 2M′·capacity. (price) asks each coefficient to beat this by room(σ)·hop, less the overhead 128·hop + r0·ticks(σ).
- *Total.* At the idle call, (total) gives Σ_σ 2^(e(σ))·coeff(σ, y) = 1 when every antipodal pair of catalyst words agrees, and 0 as soon as one pair differs.

### Examples

The rail price and the total at the idle call (8.2).

### Dependencies

8.1 needs 0.1, 0.6 and 3.2. 8.2 needs 0.4, 0.5, 0.6, 0.7, 1.1, 3.1, 3.2, 8.1, ArithmeticTensorProductFormula §3.1 and ArithmeticTensorProductFormulaPartIII §2.1. The first Check of 8.2 uses 2.1.

## Layer 9: the box market of a frame and its two quotes

A valid frame gives a market of sites in m + 1 rows, and its two inequalities quote the two purchases from which a catalyst box is built: one for the payload and the catalysts of two rows, one for the diagonals and catalysts of the whole chain.

### 9.1 The market of a frame and its data

Fix a scale c of dimension k, with M the parameter of c, and put margin(M) = 1/(4·D_M). For a frame F (0.7) write M_F, h_F, L, m, Σ, o, δ_a, π_i^±, μ, cap and ς for its data.

(a) A *base* for (k, M) is a frame F of dimension k that is margin(M)-valid, with natural numbers d₀, h, P such that h ≥ h_F, h + m·h_F = 2^(d₀), P ≥ 1024, and D_M, k, h, m, M_F and |Σ| are at most P. (The library chooses d₀ = h_F + m·h_F, h = 2^(d₀) − m·h_F and P = 1024 + D_M + k + h + m + M_F + |Σ|.) The *market* of a base has vertices (j, x) for rows j ∈ {0, …, m} and sites x ∈ Σ, and supply wires:
- *moves* (j, x, y) inside a row, of cost cap(x, y), and min(cap(x, x), ς) when y = x;
- *links* (j, x) → (j + 1, x) for j < m and, again for each j < m, a *closing link* (0, x) → (m, x) (m parallel copies), all of cost 1;
- for each tip a, a *bridge* from (0, o) to (1, δ_a), of cost 0 (marked);

with tolerance ε = P^(−1000). It is a market (0.9(a)): there are at least 2(m + 1) ≥ 4 vertices, and the moves and links, of positive cost, connect them.

(b) *Data* at the scale c consist of a base for (k, M), integers N, B₁ and B₂ with P^100 ≤ r0, the number of *colours* (maps from the 2k tips to {0, …, P^200}) at most r0, N ≤ r0, B₁ ≤ r and B₂ ≤ S, and offers (0.9(f)) for the market with the demand set "payload and catalysts" (one payload wire and one catalyst wire for each row 0, 1 and each i < k) at (N, L1, H1, B₁) and the demand set "diagonals and catalysts" (one diagonal for each tip and rung j < m, and one catalyst wire for each rung, each of its two rows and each i < k) at (N, L2, H2, B₂), with L1, H1, L2, H2 as in 3.1.

*Needs:* §§0.1, 0.7, 0.9 and 3.1.

Locators: OAI26lib Speed/Box/Market.lean (margin, Base, has_base, market, Data, data_large, layout).

*Status:* definitions.

### 9.2 The two orders and their quotes

(c) Fix data at c (9.1) and a focus (8.1), and put lot = ⌊w/P^100⌋.
- order₁ asks the payload wire (0, o) → (1, o) of width v, the catalyst wires (j, π_i^+) → (j, π_i^−) in the rows j = 0, 1 of width v·h, and the mark k·v.
- For a *colour* C, order₂(C) asks, for each rung j < m and tip a, the diagonal (j, o) → (j + 1, δ_a) of width C(a)·lot, the catalyst wires of the rows j and j + 1 of width v·h_F, and the mark 0.
- The colour of a first-phase key K is C_K(a) = min(P^200, ⌊width_K(bridge a)/(m·lot)⌋ + 1).
- The *stamps* are sound forms (0.9(e)) for these requests, at the widths spool = w·r0^1000 and the exponent bounds w·r^1000 for the first and w·S^1000 for the second; they exist by the offers of the data.

Put credit = k·2M_F, rate₁ = h·2·credit − k·L + margin(M), rate₂ = h_F·m·2·credit + k·L + margin(M) and excess = 2·m·lot. Prove:
- (i) v·rate₁ is a quote for order₁.
- (ii) If Σ_a m·C(a)·lot ≤ k·(v + excess), which holds for C_K with K a valid key of the first stamp, then (v + excess)·rate₂ is a quote for order₂(C).
- (iii) v·rate₁ + (v + excess)·rate₂ ≤ credit·(2v·h + 2m·v·h_F) + 3w.
- (iv) For K valid for the first stamp and H valid for the second at C_K, the charges (0.9(d)) satisfy charge(K) + charge(H) ≤ credit·(2v·h + 2m·v·h_F) + 7w + r0·ticks(K, H), the meter of (K, H) carrying the counters of K in phase 1 and those of H in phase 2.

Route. (i) Let p be a dual-test price over ℚ on the vertices with d_p ≤ cost on the paid wires and d_p ≤ y on the bridges. Rows 0 and 1, as maps of sites to vertices, fit the caps (moves) and are joined within 1 (links), so they form a pair (0.7); (edge) of margin(M)-validity gives a tip a with payload + h_F·bill ≤ 2h_F·credit − k·L + k·d_p((0, o), (1, δ_a)) + margin(M), where bill is the catalyst sum of both rows. The probe is at most y (a bridge), bill ≤ 2·credit (each catalyst wire is at most cap(π_i^+, π_i^−) = 2M_F), and h ≥ h_F, so payload + h·bill ≤ rate₁ + k·y; multiply by v. The quote is ≥ 0, as h·2·credit ≥ 4k·L ≥ k·L. (ii) The pairs (row j, row j + 1), for j < m, form a chain: each is a pair (moves inside a row, links between rows); the step clause holds with distance 0, as the second row of each pair is the first row of the next and d_p vanishes on the diagonal (ArithmeticTensorPricesPartII §8.4(a)); and the closing links of cost 1 give the last clause; (chain) at the tip a that maximises Σ_j d_p(diagonal j at a) gives (k/m)·Σ_j d_p(diagonal j at a) + h_F·Σ_j bill_j ≤ rate₂, and with Σ_a C(a)·lot ≤ (k/m)·(v + excess) this bounds the request. For C_K: m·lot·C_K(a) ≤ width_K(bridge a) + m·lot, and the bridges are the marked wires, so Σ_a m·C_K(a)·lot ≤ marked(K) + 2k·m·lot ≤ k·v + k·excess by (mark). (iii) v·margin(M) = w, and excess·rate₂ ≤ w: h_F, m, k, M_F and L are at most P, so rate₂ ≤ 4P⁴ + P² + 1 ≤ 6P⁴, while excess ≤ 2P·w/P^100 and P ≥ 1024; the terms −k·L and +k·L cancel. (iv) The clause (price) of 0.9(e) for both stamps with (i)–(iii): ε·mass ≤ w for each order (mass ≤ w·P^700), B₁, B₂ ≤ w, and N ≤ r0.

*Needs:* §§0.7, 0.9, 3.1, 3.2, 8.1 and 9.1; ArithmeticTensorPricesPartII §8.4.

Locators: OAI26lib Speed/Box/Orders.lean (spool, book₁, book₂, rail, order₁, lot, stock, order₂, stamp₁, stamp₂, color, Safe, safe); Speed/Box/Quote.lean (rate₁, rate₂, quote₁, quote₂, meter, credit, system_credit, cancel, charge_pair).

*Status:* definitions; (i)–(iii) T1; (iv) T1 for the algebra, the size bounds being the library's.

**Checks.**

- *The margin pays exactly w.* v·margin(M) = 4·D_M·w/(4·D_M) = w, which is the 2w of (iii) for the two orders together; excess·rate₂ ≤ 2P·(w/P^100)·6P⁴ = 12·w/P^95 ≤ w.
- *The lot is positive.* w = d·s^104 ≥ s^105 ≥ r0 ≥ P^100, so lot ≥ 1 and the colour C_K divides by m·lot ≥ 1.

### Examples

The margin and the lot (9.2).

### Dependencies

9.1 needs 0.1, 0.7, 0.9 and 3.1. 9.2 needs 0.7, 0.9, 3.1, 3.2, 8.1, 9.1 and ArithmeticTensorPricesPartII §8.4.

## Layer 10: the box theorem

### 10.1 A flat excludes valid frames

Prove (c): if (F_(k+1)) holds, no frame of dimension k is η-valid with η < 1/2.

Route. Let p be a dual-test price over ℚ on ℝ^(k+1) = ℝ^k × ℝ whose wire pseudometric is the Euclidean distance, e the last unit vector, F a frame with marks μ read in ℝ^k × {0}, and ρ_a = (‖μ(δ_a)‖² + 1)^(1/2). For 0 ≤ i < m put r_i = μ + (i mod 2)·e and s_i = μ + ((i + 1) mod 2)·e. These rows are translates of μ, so they fit the caps and have catalyst sum k·2M_F = credit; d_p(r_i x, s_i x) = 1, s_i = r_(i+1) and d_p(r_0 x, s_(m−1) x) ≤ 1, so they form a chain of pairs, with probe ‖μ(δ_a) ± e‖ = ρ_a at every i. If F is η-valid, (chain) gives k·ρ_a ≤ k·L + η for every tip a, and (edge) for (r_0, s_0) gives 1 + k·L ≤ k·ρ_a + η for some a; so 1 ≤ 2η.

*Needs:* §0.7; ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4; Mathlib `EuclideanSpace`.

Locators: written here; the library has no declaration of this statement.

*Status:* T1.

**Checks.**

- *A frame on the line.* For k = 1, L = M_F = 1 and diodes marked at ±e_0, ρ_a = √2 ≈ 1.414: (chain) asks η ≥ √2 − 1 ≈ 0.414 and (edge) asks η ≥ 2 − √2 ≈ 0.586, so this frame is η-valid against the flat for no η < 0.586, above the bound 1/2.

### 10.2 The box theorem

Let k ≥ 1, and assume the stamp class (0.9) and the orientation class (0.7); the pairing class holds by 6.3.
- (a) If for every M ≥ 1 some frame of dimension k is margin(M)-valid (9.1), then Boxed(c) holds at all large scales of dimension k.
- (b) If (F_(k+1)) fails, then Boxed(c) holds at all large scales of dimension k. The box class (8.2(c)) is the case k ≥ 2.

As margin(M) ≤ 1/4, 10.1 makes the hypothesis of (a), for all M or for one, imply that (F_(k+1)) fails, and the orientation class gives the converse: (a) is (b) in another form. Given (F_d) for every d, as ArithmeticTensorProductFormulaPartIX is planned to state it, and at k = 1 already by the plane (ArithmeticTensorPricesPartII §8.4(d)), the hypotheses of (a), (b) and the box class have no instance: these statements are steps of an argument by contradiction.

The library has (b) in two lemmas, data at all large scales (Box/Market.lean data_large, with the hypotheses k ≥ 1 and not (F_(k+1))) and the box from data (Speed/Box.lean boxed), composed in the term of the class, which is stated for k ≥ 2 and proved in the collection's Lean development from the pairing, stamp and frame classes. The hypotheses on flats are used once (Box/Market.lean has_base), to obtain for each M the frame of the base of 9.1(a); so the orientation class enters only there, and with the frames given, the steps below prove (a) without it.

Route of (a). By 10.1 its hypothesis gives that (F_(k+1)) fails, and (b) applies.

Route of (b) (outline, the library's steps).
1. *Data at all large scales* (Box/Market.lean data_large): for each M a base, from the orientation class at η = margin(M); N from the stamp class; for R0 with r0 ≥ P^100, N and the number of colours, B₁ from the offers at (L1, H1); for R ≥ B₁, B₂ at (L2, H2); for dS ≥ B₂ (the order of Large_k). The placement has M′ = M_F and factor = 8·(h + m·h_F)·D_M ≤ r0, so credit·b·(2v·h + 2m·v·h_F) = 2M′·k·capacity.
2. *Coefficients* (Box/Coeff.lean coeff): books K, H give each of the b slots a key of the first stamp and one of the second (at the colour C_K); their tally has the summed exponents and counters and the room 32 + ⌊transport/hop⌋, transport being the total width on links (Box/Bill.lean); coeff(σ, y) sums, over the books with tally σ and the permutation π = dst of the call, a signed sum over supply words of the products of the stamp signs of both phases (Box/Panel.lean), row j at slot i being placed at slot ρ^j(i) for a colour-preserving successor permutation ρ built from π by colour pairing (6.3; Box/Pins.lean).
3. *Total* (Box/Coeff.lean total): if dst is not bijective everything vanishes; otherwise the clause (total) of the second stamp closes the diagonals, whose pins are the bridge words of the first stamp along ρ, tying the bridges (Box/Pins.lean), and that of the first stamp, whose pins at slot i are the source word of i, the target word at π(i) and the catalysts, gives Π_i ask = eval(call)·[the catalysts agree].
4. *Balance* (Box/Transfer.lean balance): phase 1 from the first stamp with the second keys summed out; phase 2 with the first book frozen (Side with constant phase-1 counters) and a disjoint union over first books (3.1(a′)).
5. *Price* (Box/Price.lean price): rows are collapsed onto the marks of the frame, catalyst wires onto the contacts; for fixed (π, K, H) the panels cost the movement Σ width × cap on move wires (links free, their ends coinciding; supply words hidden at fee 0, 2.1); by 9.2(iv) summed over the slots, movement ≤ 2M′·k·capacity + 39·hop + r0·ticks − room·hop (Box/Bill.lean); the tests are seen at 0; the mix over (π, K, H) at radius M′ costs at most hop more.
6. *Hardware* (Box/Machine.lean run, gates, spec, visited): the guess carries books, supply words, a passport and relay receipts; one child call checks the payload permutation and carries the keys along rows (Box/Control.lean); link ties between slots travel in child calls, at most (live bits)/hop plus a constant per family (Box/Rotation.lean), so visits ≤ room(σ) on nonzero weights; coeff = Σ_u weight by a bijective repainting of the supply words.
7. Speed/Box.lean assembles the box and the class.

The manuscript proves distance changes forced by probes and one layer of tagged routing (ATG Theorem 12.1, p. 55, and Lemma 13.1, p. 57), assuming a modular flat of dimension k and none of dimension k + 1: probes chosen against a convex potential force distance changes, and a layer of calls with its catalysts is a sum of two errors and of dyadic terms over descriptors, one class of which is discarded at low value. The library has no potential: two stamp purchases quoted by the two inequalities of a valid frame, one call per box, an exact identity and a price linear in the room, the dichotomy being made later on totals (12.1).

*Needs:* §§0.1, 0.5, 0.7, 0.9, 1.1, 2.1, 3.1, 3.2, 6.3, 8.2, 9.2 and 10.1; ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4.

Locators: OAI26lib Speed/Box/Market.lean (has_base, data_large); Speed/Box/Coeff.lean (coeff, total); Speed/Box/Transfer.lean (balance); Speed/Box/Price.lean (raw_price, insert_price, price); Speed/Box/Bill.lean; Speed/Box/Machine.lean (run, gates, spec, visited); Speed/Box/{Seal, Pins, Panel, Letters, Post, Sparse, Courier, Rotation, Control, Faces}.lean; Speed/Box.lean (boxed, boxAPI, the term of the box class).

*Status:* (b) T2; (a) T1 given (b) and 10.1.

**Checks.**

- *The placement pays the credit exactly.* With factor = 8·(h + m·h_F)·D_M and M′ = M_F, 2M′·k·capacity = 16·k·M_F·(h + m·h_F)·D_M·b·w, and credit·b·(2v·h + 2m·v·h_F) = 2k·M_F·b·8·D_M·w·(h + m·h_F), the same number.

### Examples

A frame on the line against a flat (10.1); the placement factor (10.2).

### Dependencies

10.1 needs 0.7, ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorPricesPartII §8.4. 10.2 needs 0.1, 0.5, 0.7, 0.9, 1.1, 2.1, 3.1, 3.2, 6.3, 8.2, 9.2, 10.1, ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorPricesPartII §8.4.

## Layer 11: levels, representations, advance stages and savings

The advance lowers the arity of the calls of a representation, stage by stage, from 2^h to 2^s. This layer fixes the budgets of each level and states what one stage must achieve.

### 11.1 Levels and representations

Fix a scale c of dimension k; a tape is a map x : ticks → inputs (0.6).
- (a) A *level* consists of powers of two d, t, G with s ≤ d ≤ h, t ≤ T/H and s^140 ≤ G ≤ s^240. It has count = T/t blocks and t times per block, B = t·P, n = 2^d, w = d·s^104, hop = n·w, volume = G·B, U = G·E and calls = ⌊volume/hop⌋, and the budgets mass = volume·r0^(10^7), cost = volume·s^32, cap = r0^(10^8)·U, bits = T^100·G, knob = t·bits and admin = T^1000·G.
- (b) A *representation* at a level consists of guess spaces of indices, keys and guesses, of widths at most bits, knob and mass; a map issue, with Gates of admin gates, sending an index to a *ticket* (a flag ok, an exponent in Signed_cap and, for each block, a command: a key and a map from the times of the block to ticks); and a map run, with Gates of cost gates, sending a key, the inputs at the times of a block and a guess to a signed query list over [calls] with calls in Call(n, w) (1.1). The value of a block at y = (key, inputs) is Σ_u weight(run(y, u)); the term of a ticket at a tape x is 0 if ok is false and otherwise 2^(exponent)·Π_blocks (the value at the key of the command and x read at its ticks); eval_r(x) is the sum of the terms over all indices.

*Needs:* §§0.1, 0.4, 0.6 and 1.1.

Locators: OAI26lib Speed/Assemble/Level.lean (Level and its budgets); Speed/Assemble/Representation.lean (Tape, Command, Ticket, Frame, Rep, block, term, eval).

*Status:* definitions.

### 11.2 Advance stages, savings and the advance

- (c) An *advance stage* consists of levels src and dst and a catalyst placement (8.1), with Q = factor·2^20·src.G and cells = (2Q)^k (a power of two), such that src.d = D_M·dst.d, dst.t = fanout·cells·src.t (fanout = slots^4) and dst.G = 2^100·src.G. Its focus has d = dst.d, b = dst.n, w = dst.w and v = 4·src.w.
- (d) For a partition π (0.6) and a, g ∈ ℕ, d : tapes → ℚ is a *saving* at (a, g) if |d(x)| ≤ 2^a for every tape x and, for every choice z of one setting per tick, Paid(socket view of π, sockets ↦ d(z, sockets), 2kE − g) (0.5).
- (e) The *advance* holds for (π, s) if for every representation r at s.src there are a representation r′ at s.dst and a saving d at (E·s^320, E/r^80) with Near_(src.U)(eval_r(x), eval_r′(x) + d(x)) for every tape x.

Prove: savings d_i (i in a finite set I) at (a, g) sum to a saving at (b, g′) whenever ⌈log₂|I|⌉ + a ≤ b and g′ + 8k·⌈log₂|I|⌉ ≤ g.

Route. The sum of |I| terms is bounded by 2^(⌈log₂|I|⌉ + a) (0.2(vii)); the rule (mix) of 0.5 at radius 1 around 0 (every point seen by the socket view is a pole, at distance 1 from 0) costs 8k·⌈log₂|I|⌉.

*Needs:* §§0.2, 0.5, 0.6, 8.1 and 11.1.

Locators: OAI26lib Speed/Assemble/Level.lean (fanout, Stage, focus, radSlots, Slot, Pos, grids, L); Speed/Assemble/Advance.lean (populate, Saving, Saving.sum, savingBits, savingGap, Advance).

*Status:* definitions; the statement T1.

**Checks.**

- *The focus of a stage is a focus.* src.w = src.d·s^104 = D_M·dst.d·s^104 = D_M·dst.w, so v = 4·src.w = 4·D_M·w, as 8.1 requires.
- *Summing savings.* One saving loses nothing (⌈log₂ 1⌉ = 0); three savings need two more bits of size and 16k less of gap, as ⌈log₂ 3⌉ = 2.

### Examples

The focus of a stage and three savings (11.2).

### Dependencies

11.1 needs 0.1, 0.4, 0.6 and 1.1. 11.2 needs 0.2, 0.5, 0.6, 8.1 and 11.1.

## Layer 12: the advance lemma

### 12.1 The advance lemma

Let c be a scale with Φ(D_M) ≤ r0, π a partition and s an advance stage with a catalyst box for its placement and its focus (8.2). Then the advance holds for (π, s) (11.2(e)). The pairing class and the radix class, which the library takes as hypotheses here, hold by 6.3 and 7.5.

Route (outline, the library's steps).
1. *Radix* (Assemble/Refine.lean mid): the radix class (7.5) at (g, d, D, n, b, w) = (src.d, dst.d, D_M, src.n, dst.n, src.w) replaces each of the src.calls calls of a block exactly by ⌊2^20·D_M·src.n/dst.n⌋ calls of arity dst.n and width 4·src.w, with guesses of width at most 2^20·src.mass and 2^20·src.cost gates.
2. *Cells* (Assemble/CellProof.lean): each short call, times the return rail of its catalyst (the tips' Q bundles of B bits regrouped), is replaced by the box coefficients; a cell coefficient sums the tuples of box tallies with a given aggregate; Contract at mass 2^40·src.mass with total value·ret (8.2(b)); price base_cell + fee_(dst.hop), base_cell = 2M′·k·Q·src.B + 256·2^20·src.volume, from the box prices (the radix sign and guess seen at 0, hidden at fee 0, 2.1) and a mix at radius M′; hardware by combine (1.1), visits ≤ room.
3. *Splicing* (Assemble/GridProof.lean): the (2Q)^k cells sit on a grid of mesh 2M′ (coordinates ±(2q + 1)·M′); on each axis a cell's rail bundle runs from the terminal on its side (at L·pole, L = r^10·Q) to the cell and from the other terminal through the Q cells of the opposite half-row, each passing its catalyst on; summing the segment variables against equality checks at the terminals gives the product of the block values exactly (Assemble/Paths.lean); Contract at mass 2^60·cells·src.mass; for fixed commands and settings a grid coefficient is paid on the socket view dilated by L at base_grid + fee_(dst.hop)(aggregate), base_grid = 2k·cells·src.B·L + 512·2^20·cells·src.volume: terminal checks by 2.1(e) at distances at most L − x + src.G/r (Assemble/Lengths.lean), cell prices moved to the centres, segments hidden (Assemble/GridView.lean), the cells' catalyst credit cancelling against the line allowances (Assemble/GridProof.lean).
4. *Cut* (Assemble/Cut.lean): old blocks go to the cells of fanout·dst.count grids; a report gives each grid its cell tallies, aggregated to a total; Safe means the four counters ≤ src.U/r0 and |exponent| ≤ 1024·src.cap; Light means room·dst.hop ≤ 2^50·src.U; Keep is Safe and Light, Waste is Safe and not Light; 3.1(b′) at precision 32·src.cap and the dropping of terms with a far exponent (0.2(vi)) give Near_(src.U)(eval_r, keep + waste).
5. *Waste* (Assemble/Waste.lean): a wasted term is paid at the far terminals at L·(2kE − E/r^40), since grids·base_grid = L·2kE + 512·2^20·src.U and room·hop > 2^50·src.U dominates 512·2^20·src.U, r0·ticks ≤ 4·src.U and L·E/r^40; the rule (place) of 0.5 with factor 1/L brings it to the poles; the sum of 11.2 gives a saving at (E·s^320, E/r^80).
6. *Compile* (Assemble/Compile.lean, Assemble/Deal.lean): a new index is an old index and a report, its ticket kept if and only if Keep (exponents added); grids sorted by room (a stable sort, ArithmeticTensorProductFormulaPartIV §4.2(ii)) are dealt cyclically, fanout per new block; under Light each new block's rooms sum to at most dst.calls (dealing a sorted list cyclically into n columns, n·(a column sum) ≤ total + n·(largest item)); execute runs the grids, combines and squeezes to exactly dst.calls slots (4.2(d)); eval_r′ = keep.

The manuscript descends to a smaller trivalent stage (ATG Lemma 14.1, p. 65): from a stage of size at most Y to one of size at most (Y·h^(−a) + e)·h^(4κ), up to a sum of dyadic tensors of low value and two errors; its proof (the paragraphs "Distributing the calls", p. 65, and "Using the original rails", p. 66) has the same grids, terminals and catalysts in series and a cyclic deal, in decreasing order there and increasing here, with heights following a recursion in t. The library has fixed budgets per level and divides d by D_M at each stage.

*Needs:* §§0.2, 0.5, 0.6, 1.1, 2.1, 3.1, 3.2, 4.2, 6.3, 7.5, 8.2 and 11.2; ArithmeticTensorProductFormulaPartIV §4.2.

Locators: OAI26lib Speed/Assemble/Refine.lean (Mid, mid); Speed/Assemble/{Cell, Grid, GridCalc, Report, Tickets}.lean; Speed/Assemble/{CellProof, Paths, Lengths, GridView, GridProof, Cut, Waste, Deal, Compile}.lean; Speed/Assemble.lean (advance).

*Status:* T2.

**Checks.**

- *The cyclic deal.* Dealing the sorted list (1, 1, 2, 5) cyclically into n = 2 columns gives the column sums 1 + 2 = 3 and 1 + 5 = 6, and n·6 = 12 ≤ total + n·(largest item) = 9 + 10 = 19.

### Examples

A cyclic deal (12.1).

### Dependencies

12.1 needs 0.2, 0.5, 0.6, 1.1, 2.1, 3.1, 3.2, 4.2, 6.3, 7.5, 8.2, 11.2 and ArithmeticTensorProductFormulaPartIV §4.2.

## Layer 13: start, close and iteration

### 13.1 Start and close

- (a) *Start.* For a taggable worker w (0.6) and a level with d = h and t = 1 there is a representation r with eval_r(x) = Π_ticks w(x(tick)) for every tape x.
- (b) *Close.* At a level with d = s, every representation r gives a fast form f (0.8) with f(x) = eval_r(x) for every tape x.

Route. (a) (Assemble/Start.lean start) Taggable gives at most s calls of arity 2^h and width h·s^104 and a guess-and-check sum; one index, one key, blocks = ticks (count = T), the guess the calls and the check bits; s ≤ s^32 ≤ calls, as calls = G/s^108. (b) (Assemble/End.lean fast, exact_eval) At d = s every call is decided by a circuit: a call is valid if and only if stably sorting dst by itself gives the identity and sorting src by dst gives tgt (Assemble/Solve.lean; the stable sort and its gate counts, ArithmeticTensorProductFormulaPartIV §4.2(ii), with Mathlib `Tuple.sort`); the blocks are grouped into H lanes of count/H jobs and the times of a lane into T/H ticks; the controller decodes an index, keeps the tickets with ok and passes the exponent, per lane the encoded keys and the ticks read; the lane function is the guess-and-check sum of the product of the settled signs, which is Checks at E·s^300/H.

*Needs:* §§0.4, 0.6, 0.8 and 11.1; ArithmeticTensorProductFormulaPartIV §4.2; Mathlib `Tuple.sort`.

Locators: OAI26lib Speed/Assemble/Start.lean (start); Speed/Assemble/Solve.lean (valid_test, evalSign, settle, settle_gates); Speed/Assemble/End.lean (lane, slot, test, laneSum, cheap, packTicket, fast, exact_eval).

*Status:* (a), (b) T1 for the identities, T2 for the width and gate bounds.

**Checks.**

- *Validity by sorting.* For n = 3 and dst = (0 ↦ 1, 1 ↦ 2, 2 ↦ 0), the stable sort of dst is dst⁻¹ = (0 ↦ 2, 1 ↦ 0, 2 ↦ 1), so dst sorted by itself is (0, 1, 2), the identity, and src = (0, 0, 1) sorted by dst is (src(2), src(0), src(1)) = (1, 0, 0), the valid target of the Check of 0.4. A non-bijective dst = (0, 0, 2) sorts to (0, 0, 2), not the identity.

### 13.2 Iteration

Prove (c): let c be a scale and l₀ a catalyst placement. If the advance holds for every partition π and every advance stage with placement l₀, then Speed(c) (0.8).

Route. (Assemble/Iterate.lean iterate) Levels along a track: after i stages, d = 2^(S + (S − i)·(10000M − 1)), t ≤ 2^(i·S²) and G = 2^(140S + 100i); at i = 0, d = 2^(10000·dp) = h, the start of 13.1(a), and at i = S, d = s; each next stage exists with the given placement (dst.t = r0^(4·10^5)·(2Q)^k·src.t). By induction, Near at precision r^5·E + (S − i) holds between Π w and eval plus the sum of i savings, using the transitivity of Near (0.2(v)) at the precision r^5·E + S − i − 1, below both r^5·E + S − i and src.U = G·E. At i = S, 13.1(b) gives the fast form, and 11.2 sums the S savings at (E·s^400, E/r^100), as ⌈log₂ S⌉ + E·s^320 ≤ E·s^400 and E/r^100 + 8k·⌈log₂ S⌉ ≤ E/r^80.

*Needs:* §§0.1, 0.2, 0.6, 0.8, 11.2 and 13.1.

Locators: OAI26lib Speed/Assemble/Iterate.lean (Track, first, nextStage, last, iterate).

*Status:* T2.

**Checks.**

- *The ends of the track.* At i = 0, S + S·(10000M − 1) = 10000·M·S = 10000·dp, so d = 2^(10000·dp) = p^10000 = h; at i = S, d = 2^S = s; each stage lowers the exponent by 10000M − 1, dividing d by D_M.

### Examples

Validity by sorting (13.1); the ends of the track (13.2).

### Dependencies

13.1 needs 0.4, 0.6, 0.8, 11.1, ArithmeticTensorProductFormulaPartIV §4.2 and Mathlib. 13.2 needs 0.1, 0.2, 0.6, 0.8, 11.2 and 13.1.

## Layer 14: the speed theorem

### 14.1 Speed at a scale

- (a) If Φ(D_M) ≤ r0 and Boxed(c), then Speed(c): for every partition π and taggable worker w there are a fast form f and d : tapes → ℚ with Near_(r^5·E)(Π_t w(x_t), f(x) + d(x)) and |d(x)| ≤ 2^(E·s^400) for every tape x, and Paid(socket view of π, d(z, ·), 2kE − E/r^100) for every choice z of settings.
- (b) Φ(D_M) ≤ r0 at all large scales of every dimension.

The pairing and radix classes, which the library takes as hypotheses here, hold by 6.3 and 7.5.

Route. (a) Take the placement of Boxed(c); for every advance stage with that placement the box of its focus exists, so 12.1 gives the advance, and 13.2 gives Speed(c). (b) For each M take R0 ≥ Φ(D_M); then r0 = 2^R0 > R0.

*Needs:* §§0.1, 0.8, 8.2, 12.1 and 13.2.

Locators: OAI26lib Speed/Assemble.lean (speed, large).

*Status:* (a), (b) T1 given 12.1 and 13.2.

### 14.2 The speed class

- (c) *The speed class* (0.8): for k ≥ 2, if (F_(k+1)) fails, Speed holds at all large scales of dimension k, given the box class (8.2(c)); with 10.2(b), it holds given the stamp class and the orientation class.
- (d) *Frame form.* For k ≥ 1, given the stamp class and the orientation class, if for every M some frame of dimension k is margin(M)-valid (9.1), then Speed holds at all large scales of dimension k.
- (e) *Every positive dimension.* For k ≥ 1, given the stamp class and the orientation class, if (F_(k+1)) fails, then Speed holds at all large scales of dimension k.

By 10.1 the hypothesis of (d) is equivalent, given the orientation class, to the failure of (F_(k+1)): (d) is (e) in another form, and (c) is the case k ≥ 2 of (e). Like the box theorem, these statements have no instance given (F_d) for every d, which ArithmeticTensorProductFormulaPartIX is planned to state, and at k = 1 none already by the plane (ArithmeticTensorPricesPartII §8.4(d)); they are steps of the argument by contradiction planned for that part.

Route. (c) Combine 14.1(b) and the box class by the conjunction of largeness (0.1(i)) and apply 14.1(a). (d) 10.2(a), then 14.1(b) and 14.1(a), by the conjunction of largeness. (e) 10.2(b), then 14.1(b) and 14.1(a), by the conjunction of largeness.

The library's class states k ≥ 2 (Goal.lean SpeedAPI), and its term is proved in the collection's Lean development from the pairing, radix and box classes (Speed/Assemble.lean speedAPI). The manuscript proves acceleration under cube exclusion (ATG Theorem 9.1, p. 35, in its Section 9, p. 34), assuming a modular flat of dimension k and none of dimension k + 1: for every elementary factor, the tensor of its T copies differs on the rails from a dyadic sum of programs by a term of low value at the ordinary real k-flat spectral functionals, a term with entries in a large power of two times ℤ and a term of small supremum norm, each program trivalent and of bounded size with replication across lanes. The library has T copies of a taggable worker, a fast form for the dyadic sum, a remainder paid at 2kE − E/r^100 for the value bound, accuracy r^5·E, and assumes no k-flat.

*Needs:* §§0.1, 0.7, 0.8, 0.9, 8.2, 10.1, 10.2 and 14.1; ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4 (for the Check and the remark after the statement only).

Locators: OAI26lib Speed/Assemble.lean (speedAPI); Goal.lean (SpeedAPI).

*Status:* (c) T1 given 10.2 and 14.1; (d) T1 given 10.2(a) and 14.1; (e) T1 given 10.2(b) and 14.1.

**Checks.**

- *Dimension 1.* (F_2) holds by ArithmeticTensorPricesPartII §8.4(d) at the field ℚ, so the hypothesis of (e) fails at k = 1 and (e) says nothing there; the frame form (d) is likewise empty at k = 1, by 10.1.

### Examples

Dimension 1 (14.2).

### Dependencies

14.1 needs 0.1, 0.8, 8.2, 12.1 and 13.2. 14.2 needs 0.1, 0.7, 0.8, 0.9, 8.2, 10.1, 10.2, 14.1 and ArithmeticTensorProductFormulaPartIII §2.1; its Check and the remark after its statement use ArithmeticTensorPricesPartII §8.4.

## Downstream consumers

- ArithmeticTensorProductFormulaPartIX is planned to take the speed class (14.2(c), and 14.2(e) in every positive dimension) as one of the four inputs of its induction step, with the instances 6.3(d) of the pairing class and 7.5(e) of the radix class; ArithmeticTensorProductFormulaPartIV §10.4, which proves the stamp class, and the part planned to prove the orientation class supply the two hypotheses there.
- Roadmaps on permutation routing by circuits can use colour pairing (6.3) and exact radix reduction (7.5), and roadmaps on the discrepancy of random permutations 7.2.

## Scope and ownership

This roadmap owns:
- *Frames and the orientation class* (0.7): frames of dimension k, their η-validity for the wire pseudometrics of dual-test prices over ℚ, and the statement of the orientation class. ArithmeticTensorProductFormulaPartV is planned to define validity for a class of pseudometrics and to prove the orientation class.
- *The calculus of permutation calls* (Layers 1–3): signed query lists, hiding, two-phase balance, tallies and contracts.
- *Colour pairing and radix reduction* (Layers 4–7): the pairing class and its instance, compaction and squeezing, fans and the packing switchboard, rich lists and exact matchings, permutations with small discrepancy, the mixing permutation, reduction by sorted tables and the instance of the radix class.
- *Catalyst boxes* (Layers 8–10): foci, placements, tallies and boxes, the market of a valid frame with its two quotes, the exclusion of valid frames by a flat, and the box theorem.
- *The advance and the speed theorem* (Layers 11–14), including the speed class (14.2) in every positive dimension.

Left to other roadmaps:
- The objects the induction shares, with the rules that Layers 1–14 apply: scales and largeness, closeness of rationals and balance certificates, encodings, gate counts, sign sums, permutation calls and tagged functions, paid functions, the objects at a scale, fast functions, Speed and the statement of the speed class, and stamps with the statement of the stamp class: ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1 and 10.1–10.3. The sections 0.1–0.6, 0.8 and 0.9 recall them with the notation used here.
- Views: ArithmeticTensorProductFormula §3.1.
- P-closeness, with its symmetry, its monotonicity, the sum of two close pairs and the real case: ArithmeticTensorPrices §3.1; its restriction to rationals, with the further rules, is ArithmeticTensorProductFormulaPartIV §2.1, recalled in 0.2.
- Flats and the statements (F_d): ArithmeticTensorProductFormulaPartIII §2.1; 0.7 recalls (F_d).
- Dual-test prices, their wire pseudometric, their laws and the plane: ArithmeticTensorPricesPartII §8.4.
- Circuits over a basis, derivations, encodings and their validity tests: BooleanCircuitsAndBitArithmetic §§1.3–1.5, 2.1, 4.3, 7.2 and 7.3.
- Stable sorting by keys on encoded sets, with its gate counts: ArithmeticTensorProductFormulaPartIV §4.2(ii), which rests on the sorting circuits of BooleanCircuitsAndBitArithmetic §§9.2 and 9.3.
- Balanced random bipartite expanders and bipartite vertex expansion: ExpanderGraphsPartII §3.1 and ExpanderGraphsPartII Layer 2; Hoeffding's comparison theorem and the Poisson bounds without replacement: ChernoffBoundsForBoundedSums §§5.1–5.2.
- Unique neighbours and peeling in left-regular bipartite multigraphs, and unbalanced random bipartite expanders: ExpanderGraphsPartII §§2.1 and 3.3; sampling without replacement in sub-Gaussian and permutation form: ChernoffBoundsForBoundedSums §5.3. These three sections are stated in those roadmaps, in their generality, for the use made of them in 5.1, 5.2 and 7.2.
- The proof of the stamp class, ArithmeticTensorProductFormulaPartIV §10.4, and of the orientation class, planned for ArithmeticTensorProductFormulaPartV; here both are statements taken as hypotheses.
- The cost rules of the library's circuits, the family's bound for batched lookup, trips and deployment: ArithmeticTensorProductFormulaPartIV §§3.3, 4.2(iv) and 7.4 and ArithmeticTensorProductFormulaPartIV Layer 9.
- The induction on the dimension, (F_d) in every dimension and the refutation of "(F_k) and not (F_(k+1))": planned for ArithmeticTensorProductFormulaPartIX. The feedback, diagonal and barrier classes: the parts planned to prove them.

Already in the library, and cited: the uniformly permuted population read along an embedding is a sample without replacement (Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`); the stable sorting permutation (Mathlib `Tuple.sort`).

## Exact supplier contracts

### From Mathlib

- `Filter.atTop`, `Filter.Eventually` (0.1).
- `Nat.clog`, `Nat.card` (Conventions, 0.2, 0.4).
- `SignType` (Conventions, 0.4).
- `EuclideanSpace` (Conventions, 0.6, 0.7, 10.1).
- `Equiv.Perm`, `Real.exp`, `Real.one_sub_le_exp_neg` (6.1, 7.2).
- `Tuple.sort` (7.4, 13.1), the stable sorting permutation; `Tuple.eq_sort_iff'` (7.4): for f : [n] → α with α linearly ordered, a permutation σ of [n] is `Tuple.sort` f if and only if i ↦ (f(σ(i)), σ(i)) is strictly increasing in the lexicographic order.

### From Tau Ceti

- `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (7.2): for a population x : [n] → α and an embedding e : [m] → [n], the law of (x(σ(e(j))))_(j<m) under σ uniform on the permutations of [n] is sampling m values without replacement from x (`TauCeti.Probability.sampleWithoutReplacement` at the Dirac population).

### From TauCetiRoadmap.ArithmeticTensorPrices

- ArithmeticTensorPrices §3.1: for an integer P ≥ 0, complex numbers x and y are P-close if x − y = 2^P·g + e with g a Gaussian integer and |e| ≤ 2^(−P); the relation is symmetric, P-close implies P′-close for P′ ≤ P, sums of two P-close pairs are (P − 1)-close for P ≥ 1, and for real x and y one may take g ∈ ℤ and e real. Used by 0.2, which restricts the relation to rationals at P = z, and through 0.2 by every statement on closeness.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- ArithmeticTensorProductFormula §3.1: views of a set on a set of points (one equivalence relation per point, nontrivial at finitely many points, the support), with joins, products, push-forward along maps of points, pull-back along maps into the set, and atoms. Used by 0.5, 0.6, 2.1 and 8.2 on the points of ℝ^k.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- ArithmeticTensorProductFormulaPartIII §2.1: a flat over a field on a metric space of sites is a dual-test price (ArithmeticTensorPricesPartII §8.4) whose wire pseudometric is the distance; (F_E) says that there is a flat over ℚ on E, and (F_d) is (F_E) for E = ℝ^d; flats pull back along distance-preserving maps. Used by 0.7, 0.8, 8.2, 10.1, 10.2 and 14.2 through the statement (F_(k+1)); 10.1 takes a flat over ℚ on ℝ^(k+1) itself.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV

The definitions and clauses below, as stated there; 0.1–0.6, 0.8 and 0.9 recall all but the last under their own ids with the same clause labels, and Layers 1–14 use them through those sections; 7.4, 12.1 and 13.1 cite the last, stable sorting, directly.
- ArithmeticTensorProductFormulaPartIV §§1.1 and 1.2: scales (the tower of 1.1(a) with its free values and dimension) and Large_k, with the conjunction and the passage to consequences (1.2(i)) and a scale for every k ≥ 1 (1.2(ii)). Recalled in 0.1.
- ArithmeticTensorProductFormulaPartIV §2.1: z-closeness of rationals, integer coefficients of n bits and divisibility, with the rules 2.1(i)–(vii) (sums, shifts, coefficients, transitivity, far exponents, bit counts). Recalled in 0.2.
- ArithmeticTensorProductFormulaPartIV §2.2: balance certificates with the rules 2.2(i)–(vii), the cut among them. Recalled in 0.3.
- ArithmeticTensorProductFormulaPartIV §§3.1 and 3.2: encodings and widths, Gates by derivations over B₂, sign sums, permutation calls with their validity and value, the idle call and tagged functions. Recalled in 0.4.
- ArithmeticTensorProductFormulaPartIV §5.1: paid functions with the eight rules and 5.1(i). Recalled in 0.5.
- ArithmeticTensorProductFormulaPartIV §§6.1, 7.1 and 7.2: pages, slots, sockets, settings, inputs, workers, ticks and taggable workers; partitions; the socket view, the rail view and the return rail. Recalled in 0.6.
- ArithmeticTensorProductFormulaPartIV §§7.1, 7.3 and 8.1: fast functions (fast forms here), Speed, and the statement (S) of the speed class, which 14.2(c) proves. Recalled in 0.8.
- ArithmeticTensorProductFormulaPartIV §§10.1–10.3: markets, requests, quotes, keys, loads, forms, tickets, sound forms, Offers and the statement of the stamp class. Recalled in 0.9.
- ArithmeticTensorProductFormulaPartIV §4.2(ii): for keys κ : [n] → α in a linearly ordered set α with an encoding of finite width whose comparison has Gates with k, and data δ : [n] → β with β encoded with finite width, σ = `Tuple.sort` κ is the stable sorting permutation, the map (κ, δ) ↦ δ∘σ has Gates with C_sort(n, k + width α + width β), where C_sort(n, w) = 2^64·(1 + n)·(1 + ⌈log₂ n⌉)²·(1 + ⌈log₂ n⌉ + w), and κ ↦ σ and κ ↦ σ⁻¹ have Gates with the bounds stated there. Used by 7.4 (the row-sorted tables of the witness), 12.1 (grids sorted by room, step 6) and 13.1(b) (validity of a call by sorting dst by itself and src by dst).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- ArithmeticTensorPricesPartII §8.4: dual-test prices over a field on any set of sites, the wire pseudometric d_p(a, b) = p(E_ab(2)), its laws (a) (a pseudometric with the two laws of its 6.1), and the plane (d) over every field of characteristic 0. Used by 0.7, 0.9, 9.2 and 10.1; (d) at the field ℚ in the remarks of 10.2 and 14.2. Assumed of the definition: the zero function on objects is a dual-test price on every set of sites (the Check of 0.7).

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- BooleanCircuitsAndBitArithmetic §§1.3 and 1.4: composition and juxtaposition of circuits with the sum of the gate counts (1.1, 3.2, 4.2).
- BooleanCircuitsAndBitArithmetic §1.5: derivations over a basis on any set of situations, and their equivalence with circuits on coordinates; this is the meaning of Gates (0.4). Its bullet "Laws" (composition and union of derivations, the step counts added) gives the gate counts of 1.1, 3.2 and 4.2 on encodings with infinitely many pins.
- BooleanCircuitsAndBitArithmetic §2.1: every function of n bits has a circuit over B₂ (4.2).
- BooleanCircuitsAndBitArithmetic §4.3: the offset code of Signed_m (0.4).
- BooleanCircuitsAndBitArithmetic §§7.2 and 7.3: encodings, validity tests, products and options (0.4).

### From TauCetiRoadmap.ExpanderGraphsPartII

- ExpanderGraphsPartII Layer 1 (finite multidigraphs, outgoing neighbourhoods), ExpanderGraphsPartII Layer 2 (bipartite vertex expansion) and ExpanderGraphsPartII §3.1 (the sample space of tuples of maps, uniform over tuples), as the setting of the two sections below.
- ExpanderGraphsPartII §2.1 (unique neighbours and peeling): a left-regular bipartite multigraph with left vertices [n], right vertices [m] and left degree r is a map E : [n] × [r] → [m]; it has expansion A up to size K if every set S of at most K left vertices has |N(S)| ≥ A·|S|; S′ is the set of vertices of S none of whose edges ends at a right vertex receiving exactly one edge from S. Assumed: (1) |N(S)| + |N(S′)| ≤ r·|S| for every S, and A·|S′| ≤ (r − A)·|S| under expansion A up to size K with |S| ≤ K; (2) under expansion A up to size K with A > 0 and A ≥ 2r/3, and |S| ≤ K, the rounds S_(j+1) = (S_j)′ from S_0 = S empty S after ⌊log₂|S|⌋ + 1 rounds; and for every S whose rounds reach ∅, edges chosen at the vertices of S_j ∖ S_(j+1) towards unique neighbours of S_j have distinct right ends. Used by 5.1(b) at r = 16, A = 13 and by 5.2.
- ExpanderGraphsPartII §3.3 (unbalanced random bipartite expanders): for integers n, m, K ≥ 1 and r ≥ 2 with K ≤ n and a real 1 ≤ A < r − 1 with e^(1+A)·A^(r−A)·n·K^(r−A−1) ≤ m^(r−A)/3, at least half of the tuples M : [r] → ([n] → [m]) give, by E(i, ℓ) = M(ℓ)(i), a multigraph with expansion A up to size K. Used by 5.1(a) at r = 16 and A = 13.

### From TauCetiRoadmap.ChernoffBoundsForBoundedSums

- ChernoffBoundsForBoundedSums §5.1 (Hoeffding's comparison of sampling without and with replacement for convex functions) and ChernoffBoundsForBoundedSums §5.2 (the upper and lower Poisson moment bounds of a sample sum without replacement, used by 7.2(b)).
- ChernoffBoundsForBoundedSums §5.3 (sampling without replacement in sub-Gaussian and permutation form): (1) for a population x : κ → [a, b] on a finite nonempty κ with mean μ and a sample index ι embedding in κ, the sample sum Y without replacement has E exp(t·(Y − |ι|·μ)) ≤ exp(t²·|ι|·(b − a)²/8) for every real t; (2) for a finite nonempty I, finitely many populations x_k : I → [a, b] with means μ_k and subsets z_k ⊆ I (k ∈ K), every real t and every v with |K| ≤ e^v, some permutation σ of I has t·(Σ_(i∈z_k) x_k(σ(i)) − |z_k|·μ_k) ≤ v + t²·|I|·(b − a)²/8 for every k. Used by 7.2(b⁺), through (2) at a = 0 and b = 1.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0, 2026. Machine-written and not refereed; cited as text at that commit. Modules under HeckeWeil/Flats: Scale, Near, Balance, CheckSpec, Wire/Deck, Paid, FeedbackSpec, SpeedSpec, TripSpec, StampSpec, Goal, Euc/Frame; Speed with its files Run, Bank, Hide, Twin, Common, Compact, RadixSpec, BoxSpec, Box and Assemble, and its folders Radix, Box and Assemble.
- [ATG] OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition, same repository. Not peer reviewed; compared only: Section 9 (p. 34), Section 9.1 and Theorem 9.1 (p. 35), Section 9.2 (p. 37), Lemma 5.10 and Corollary 5.11 (p. 17), Lemmas 10.2 and 10.3 (p. 50), Section 11 (p. 50), Theorem 12.1 (p. 55), Lemma 13.1 (p. 57) and its proof (p. 64), Lemma 14.1 with its paragraphs "Distributing the calls" (p. 65) and "Using the original rails" (p. 66).
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, OpenAI Math Release preprint, November 24, 2026 edition, same repository. Not peer reviewed; compared only: Lemma 10.2 (p. 47) and Lemma 14.2 (p. 71).
