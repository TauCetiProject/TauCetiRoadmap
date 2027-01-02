# Roadmap: activation of projected products, part III

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies take as one field of their data the activation inequality that the planned ActivationOfProjectedProductsPartII is to state; this roadmap proves the engine bound on which its proof rests, the planned ActivationOfProjectedProductsPartIV is to turn that bound into banks at every prime, and the planned ActivationOfProjectedProductsPartV is to carry a bank at the prime 2 to the inequality.

An *engine* assigns an extended real cost to a configuration of records and sensors together with a tape of taps and splits. A *hydro engine* is one whose cost does not change when a split with signal 0 is added on a fresh row, and which earns, when fresh rows are installed in slot windows by a *cage* and tapped at a level a ≥ 1 by a *flash*, at least a times the total Λ-mass of the windows plus the payoff of a wet fleet whose rates lie below those masses. The roadmap proves that the engines of nominal inner data are hydro engines, and builds the calculus beneath that theorem.

Its headline theorems:
- *The hydro theorem.* For every scene S, every field K, every prime p, every ring map v : K → ℂ_p and every representative r of the inner datum fin(v) over S, the engine E_r of r is a hydro engine.
- *Averaging under two spins.* Let K be a field with a nonarchimedean absolute value, ι a finite set and u ⊆ ℝ^ι a closed set, closed under midpoints and containing p. If u is stable under two spins (a spin is a pair of mutually inverse matrices A, B with all entries of absolute value at most 1, together with an order on ι), one for which an index o comes first and row o of A is all ones, the other for which o comes last and column o of B has entries of absolute value at least exp(−e), then some r ∈ u has every coordinate at least the average of p minus e.
- *The storm estimate.* Let 0 < q ≤ 1/10, 1 ≤ n ≤ q²l, a ≥ 1/q, b > 0 and l(a + b) ≤ mb. If independent geometric variables of mean a sit on the l·n mark slots and of mean b on the l·m node slots of a patch, the expected largest number of marks of a packing of routes is at least (1 − 20q)·l·n·a.
- *The multinomial loss.* Let K be a field of characteristic 0 with a nonarchimedean absolute value |·|, k ≥ 0, M a real function on a finite set σ and ε > 0. For all large t, at the absolute value |·|^(k/t), every multinomial coefficient Π_s D(s)!/Π_i m_s(i)! of a register with #I copies and totals D(s) ≤ M(s)·t·#I has size at least exp(−ε·#I).

PressureLawsAndTaggedPacketsPartII supplies configurations, tapes, engines, inner data, assets and the engines E_r; ArithmeticTensorProductFormulaPartII prices at a width, sector prices, devices and bills; PressureLawsAndTaggedPackets frames, cells and the measure Λ; and PadicFunctionalAnalysis, CompactOperators and QueueingNetworksAndReversibility each hold one general section that this roadmap rests on: distance attainment for weighted max-norms over any nonarchimedean valued field, the determinant bound with weights on rows and columns over an ultrametric ring, and the exchange of independent geometric variables with its stationary sweeps.

Below, Layer 1 treats leading terms for an additive weight, weak compositions, registers and their integral tilts, pivot steps over a nonarchimedean field with the fixed-point and averaging argument, the rotation of registers and the multinomial loss; Layer 2 routes, route determinants, the geometric model of route packings with its sweeps and heights, the storm, the scalar case and tail domination, with the chunks, fleets, wet rates and payoffs they are stated for; Layer 3 gases with their bills and the yield estimate, cages and the class of hydro engines, the hydro theorem, and a comparison with the manuscript.

## Conventions

- **Sources and status.**
  - OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated AX = lean/OAI/NumberTheory/EllipticRank/Apex, RC = lean/OAI/NumberTheory/RankCircuits and VAL = lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Pressure/Tag. They are the library's names, not Lean names of this roadmap. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route is an outline naming the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry. A section or part of a section without a theorem has status *definitions*; 3.17 is a *comparison*. No statement takes an instance argument beyond the algebraic structures, and none takes a deep term.
- **Numbering.** The other parts of the family cite the sections of this roadmap as §1–§17; here the minor id is that number, and each clause keeps its letter:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | leading terms; registers and tilts; pivot steps; rotation of registers; the multinomial loss |
  | §§6–12 | 2.6–2.12 | routes and the bonus; route determinants; geometric laws and sweeps; heights and packings; the storm; the scalar case; tail domination |
  | §§13–17 | 3.13–3.17 | gas devices; the yield estimate; cages and hydro engines; the hydro theorem; the manuscript |

  The clauses 1.1(d) and 3.16(b) and the section 2.18 have no counterpart in that numbering.
- **Counting and polynomials.** Logarithms are natural, #X is the number of elements of a finite set, and [l] = {0, …, l − 1}. ℕ^(σ) is the set of finitely supported exponent vectors on a set σ (Mathlib `Finsupp`), |a| = Σ_s a(s) the total degree and X^a the monomial; K[X_σ] is Mathlib's `MvPolynomial σ K`. linear_c(a) = Σ_s c_s·a(s) for c : σ → ℝ. A *weight* on σ is an additive map ℕ^(σ) → ℤ (1.1).
- **Geometric laws.** For a ∈ ℝ, ρ(a) = max(a, 0)/(max(a, 0) + 1), and geom(a) is the law n ↦ (1 − ρ(a))·ρ(a)^n on ℕ, Mathlib's `ProbabilityTheory.geometricMeasure` with success probability 1/(max(a, 0) + 1). For a finite set I and A : I → ℝ, iid(A) is the product of the laws geom(A_i) on ℕ^I. A function f on a countable set has *mean* c under a law w if the family z ↦ w(z)·f(z) has sum c (Mathlib `HasSum`). Witness: ρ(1) = 1/2, ρ(3) = 3/4 and ρ(−1) = 0, so geom(−1) is the point mass at 0 and geom(1) gives 0, 1, 2 the masses 1/2, 1/4, 1/8.
- **Exponentials.** exp(t) = e^t. The real parameter of a loss bound is written e, as in exp(−e) and exp(−e·#I); it is never the base of the exponential.
- **The family's vocabulary, recalled.**
  - *Chunks and fleets* (2.18). Chunks (l, m, n) with their slots x_ij, y_ki and entries (k, j), fleets, wet rates Wet(R, q) with their scalar and matrix cases, and the payoffs payoff(R, q) and payoff(R, q, h) are defined in 2.18; they belong to the subject of the planned ActivationOfProjectedProductsPartII.
  - *Scenes and frames* (PressureLawsAndTaggedPackets §1.1). A frame F has momentum space M_F = ℝ ⊕ E, k₁ the first coordinate of k ∈ M_F, H the unit vector with H₁ = 1, and site_F : M_F → ℝ × Y; its cells form the least family containing M_F and ∅ and closed under the cut U ↦ U ∩ {⟨x, ·⟩ < c} with x ≠ 0 and c ≠ 0 whenever 0 ∈ U. Λ is the measure of PressureLawsAndTaggedPackets §1.2 on M_F and mass(U) = Λ(U). A *window* is a cell contained in {a < k₁ < b} for some 0 < a < b (PressureLawsAndTaggedPacketsPartIII §1.2(a)).
  - *Configurations and engines* (PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.5). Sites, core(r) = (r, 0), configurations on a finite nonempty set α of labels, signals (polynomials in variables X_r, r ∈ R, with coefficients functions α → L), the extras tap(z, p) and split(r, z, s), tapes, used(t), engines E(c, t) ∈ [−∞, ∞] over a set R of rows at a ring map v : K → L, and the tap bill tapBill(A, p) = ∫ max(0, prof_p − prof_A) dΛ of a book A and a pair p on M_F.
  - *The rows of the library.* R(S, L) is the disjoint union of a copy of ℕ with the disjoint union of ℕ, L and the set of sequences of splits on the sites of S; it is infinite, and for L = ℂ_p it is the set of row names of PressureLawsAndTaggedPacketsPartIII §1.3.
  - *Prices and devices* (ArithmeticTensorProductFormulaPartII §§3.2, 5.1–5.4, 6.1–6.3 and 6.7). Prices P on a set S of sites at a width W for a nonarchimedean absolute value; layouts, scores, trials and the sector price P^sec(L, w, T); pairs, books and their profiles, devices, pure(α), tap(s, b, x), products, bundle(F, x), readers, bill(R, D), the preorder ≤ and the equivalence ≡ on devices, and thermal values. The *value* of a trial at a word a is (P°(M, T^φ) + Σ_i w(φ(a)_i))/#I, the quantity whose supremum is the sector price.
  - *Assets* (PressureLawsAndTaggedPacketsPartII §3.10, which defines them for the price of a state and its field L; here they are taken in the same way for any price P at a width for a nonarchimedean absolute value on a field K). For a commutative K-algebra A, an asset is a device with values in A up to the equivalence ≡ for P, ordered by ≤; the sum of two assets is the class of the product, coin(c) is the class of pure(1) + c, and run(R, x) = bill(R, D) for a reader R and the class x of D.
- **Conventions with a witness.**
  - *Tilts.* For I = {0, 1} and one slot, the expanding tilt at 0 sends X_0 ↦ X_0 + X_1 and X_1 ↦ −X_1, and the folding tilt at 0 sends X_0 ↦ X_0 and X_1 ↦ X_0 − X_1; applied twice each returns X_0 and X_1 (1.2(b)). The expanding tilt sends X_0² to X_0² + 2X_0X_1 + X_1², whose coefficients 1, 2, 1 are the multinomials of the register with D = 2 (1.2(d)).
  - *Leading in pivot steps.* With A = B = 1 and wt(0) < wt(1) on ι = {0, 1}, the vectors that lead at 1 are e_1 alone, while those that lead at 0 are the x with x_0 = 1 and x_1 free: the condition binds the coordinates of smaller wt only (1.3).
  - *Priorities.* For the chunk (2, 2, 1), β = 2(2² + 1) = 10; the slot x_10 has priority 10⁰·1 = 1, y_11 has 10¹·1 = 10 and y_01 has 10²·1 = 100, while every slot of column 0 has priority 0 (2.7).
  - *West fences.* west(1) = (−H, −1) has side {k : ⟨−H, k⟩ < −1} = {k₁ > 1}: it contains k = (2, 0) and not k = (1/2, 0) (3.15).
- **Words with other meanings.** The *gas bill* gbill(p, b) of 3.13 is the library's "scene" of a gas, not a scene of PressureLawsAndTaggedPackets §1.1, which 3.15 and 3.16 also use. A *bundle asset* (3.13) is the class of a bundle, not a bank of the planned ActivationOfProjectedProductsPartIV. The *storm condition* of 2.10 is not Wet(R, q): it allows q ≤ 1/10 and asks a ≥ 1/q. A *pivot step* (1.3) is neither the Step relation of sites of PressureLawsAndTaggedPacketsPartII §1.1 nor the pivot of the planned ActivationOfProjectedProductsPartII (the family's Part II §5). The *tilts* of 1.2 are integral substitutions of variables, not the tilt lemma for subadditive homogeneous functions that ArithmeticTensorProductFormulaPartIII uses. The *registers* of 1.2 are products of sets of weak compositions, not the radix register of PressureLawsAndTaggedPacketsPartXI §4.11. The split cut(n, s) of 3.15 is a split in the sense of PressureLawsAndTaggedPacketsPartII §1.5, not the cut of a cell of PressureLawsAndTaggedPackets §1.1.
- **Values.** [−∞, ∞] is Mathlib's `EReal`; gas bills, steam, baselines and engine costs take values there. bonus(x, y) (2.6) is the largest number of marks of a packing, a natural number that exists because every packing has at most Σ x marks.
- **Universes.** Index sets of registers and the linear orders of spins may lie in any universe; the library takes them in the lowest one, which changes nothing in the statements. Sets of labels and row names lie in the lowest universe, as in PressureLawsAndTaggedPacketsPartII, whose engines are defined on them, and so do the index sets of trials, as in ArithmeticTensorProductFormulaPartII.
- **Formal statements.** `Suggested.lean` states the three headline theorems that are statable against the pinned libraries, with the few definitions they need: averaging under two spins, 1.3(d), as `exists_le_of_two_spins`, with `IsBoundedAtDepth`, `Spin`, `Spin.Leads`, `Spin.IsPivotStep` and `Spin.IsStable`; the multinomial loss, 1.5(b), as `eventually_exp_neg_le_registerMult`, with `register` and `registerMult`; and the storm estimate, 2.10(b), as `storm_estimate`, with `Route`, `Packs`, `bonus`, `Patch`, `Patch.win`, `geomRatio`, `iidMass` and `StormCondition`. The hydro theorem 3.16, the yield estimate 3.14(f) and the other statements on prices, devices, configurations and engines rest on carriers of other roadmaps that the pinned libraries do not have, so they are stated in this README only; the remaining statements on fleets (2.7, 2.11(b), 2.12(d)) are not headline theorems, and the definitions of 2.18 are stated in this README only.

## Layer 1: leading terms, registers and pivot steps

This layer proves the algebra beneath the averaging argument of the gas: leading terms for an additive weight, weak compositions and registers with their integral tilts, pivot steps over a field with a nonarchimedean absolute value and the fixed-point argument that averages under two spins, the rotation of registers, and the multinomial loss.

### 1.1 Leading terms for an additive weight

Let R be a commutative semiring, σ a set and w a weight on σ, an additive map ℕ^(σ) → ℤ, that is, Mathlib's `Finsupp.weight` of its values on the unit vectors. For p ∈ R[X_σ] and a ∈ ℕ^(σ), *p leads with a for w*, written Lead_w(p, a), if the coefficient of X^a in p is 1 and the coefficient of X^b is 0 for every b ≠ a with w(b) ≤ w(a): the part of p of least weight is the single monomial X^a.

**Statement.**

(a) Lead_w(X^a, a).

(b) If Lead_w(p, a), every b at which p has a nonzero coefficient has w(a) ≤ w(b), and at every b with w(b) ≤ w(a) the coefficients of p and of X^a agree.

(c) Lead_w(p, a) and Lead_w(q, b) give Lead_w(pq, a + b). Hence a finite product of polynomials p_i with Lead_w(p_i, a_i) leads with Σ_i a_i, the empty product 1 = X^0 leading with 0.

(d) Let M be a linearly ordered cancellative commutative monoid and w : ℕ^(σ) → M additive. With Lead_w defined by the same words, (a)–(c) hold; (a)–(c) above are the case M = ℤ.

Route (T1). (b) is the definition read twice. (c) The coefficient of pq at c is Σ_(c₁+c₂=c) p_(c₁)·q_(c₂) (Mathlib `MvPolynomial.coeff_mul`). If w(c) ≤ w(a + b) and p_(c₁)·q_(c₂) ≠ 0, then both factors are nonzero, so w(c₁) ≥ w(a) and w(c₂) ≥ w(b) by (b), while w(c₁) + w(c₂) = w(c) ≤ w(a) + w(b); so both are equalities, and the definition gives c₁ = a and c₂ = b. The only term at such c is p_a·q_b = 1, at c = a + b. Products follow by induction on the number of factors. (d) The same route uses only that the order of M is total and that x < y gives x + z < y + z.

*Needs:* Mathlib `MvPolynomial`, `MvPolynomial.coeff_mul`, `Finsupp.weight`.

Locators: OAI26lib AX/Lead.lean (Weight, Lead, lower, coeff_match, mon, mul, prod); (a)–(c) proved in the collection's Lean development; (d) is written here.

*Status:* T1.

*Comparison.* Mathlib's `MonomialOrder.degree_mul` is the form of (c) for a monomial order, with the largest monomial and the hypothesis `NoZeroDivisors`; GroebnerGeometry §1.9 states weight-initial forms with the maximal-weight convention and their product rule over a domain. Neither is used for the other: (c) needs no domain, because the coefficients at the least weight are 1.

**Checks.**

- *No domain is needed.* Over ℤ/4 with one variable x and w(a) = a, p = 1 + 2x leads with 0, and p² = 1 + 4x + 4x² = 1 leads with 0, as (c) says; the largest-degree convention of `MonomialOrder.degree_mul` fails here, since the top coefficients multiply to 2·2 = 0.
- *The non-strict inequality is needed.* With the zero weight on {x, y}, a version of the definition that only kills the b with w(b) < w(a) would let x + y lead with x and also with y, and then (x + y)² = x² + 2xy + y² would have to lead with x + y, where its coefficient is 2. Under the definition above x + y leads with neither, since y has weight 0 ≤ 0.

### 1.2 Weak compositions, registers and tilts

Let K be a field, I a finite set (the copies) and σ a finite set (the slots). The definitions are these.
- *Weak compositions.* Parts(I, n), for n ∈ ℕ, is the set of p : I → ℕ with Σ_i p(i) = n.
- *Registers.* For D : σ → ℕ the register is Reg(I, D) = Π_s Parts(I, D(s)). For m in it: expo(m) ∈ ℕ^(I×σ) is expo(m)(i, s) = m_s(i); mon(m) = X^expo(m) in K[X_(I×σ)]; copy_i(m) = (m_s(i))_s ∈ ℕ^σ; mult(m) = Π_s D(s)!/Π_i m_s(i)!, a product of multinomial coefficients (Mathlib `Nat.multinomial`); and, for o ∈ I, pure_o is the point putting all of D(s) on the copy o for every s. The grade of b ∈ ℕ^(I×σ) is grade(b)(s) = Σ_i b(i, s).
- *In Suggested.lean.* The register Reg(I, D), as a set of families m = (m_s)_s, is `register`, and mult(m) is `registerMult`.
- *Tilts.* A tilt at o ∈ I is the K-algebra endomorphism of K[X_(I×σ)] given on variables, for the *expanding* tilt, by X_(o,s) ↦ Σ_j X_(j,s) and X_(i,s) ↦ −X_(i,s) for i ≠ o, and, for the *folding* tilt, by X_(o,s) ↦ X_(o,s) and X_(i,s) ↦ X_(o,s) − X_(i,s) for i ≠ o (Mathlib `MvPolynomial.aeval`). For a tilt t, entry_t(m, n) is the coefficient of mon(m) in t(mon(n)), for m, n ∈ Reg(I, D).

**Statement.**

(a) #Parts(I, n) = C(#I + n − 1, n), with truncated subtraction. The exponent vectors of grade D are exactly the expo(m), m ∈ Reg(I, D), each once.

(b) Every tilt is an involution. t(X^a) has coefficient 0 at every b of a grade other than that of a, and every coefficient of t(X^a) is an integer, so of absolute value at most 1 for every nonarchimedean absolute value on K.

(c) t(mon(n)) = Σ_m entry_t(m, n)·mon(m), and Σ_l entry_t(m, l)·entry_t(l, n) = [m = n].

(d) For the folding tilt at o, entry_t(pure_o, m) = 1 for every m. For the expanding tilt at o, entry_t(m, pure_o) = mult(m).

Route (T1). (a) Parts(I, n) is in bijection with the multisets of size n on I, Mathlib's `Sym I n`, counted by `Sym.card_sym_eq_choose`; the second sentence unfolds the definitions. (b) On variables: expanding twice sends X_(o,s) to Σ_j X_(j,s) − Σ_(i≠o) X_(i,s) = X_(o,s) and X_(i,s) to X_(i,s); folding twice sends X_(i,s) to X_(o,s) − (X_(o,s) − X_(i,s)) = X_(i,s). Each variable of slot s goes to an integer combination of variables of slot s, so by induction on a, t(X^a) is an integer combination of monomials of the grade of a; an integer has absolute value at most 1 at a nonarchimedean absolute value. (c) From (a) and (b): t(mon(n)) has grade D, and t∘t is the identity. (d) Folding: the evaluation X_(j,s) ↦ [j = o] sends every t(X_(i,s)) to 1, hence t(mon(m)) to 1, and sends mon(n) to [n = pure_o]; so the coefficient of mon(pure_o) in t(mon(m)) is 1. Expanding: t(mon(pure_o)) = Π_s (Σ_j X_(j,s))^D(s), and the multinomial theorem (Mathlib `Finset.sum_pow_eq_sum_piAntidiag`) gives the coefficient mult(m) at mon(m).

*Needs:* Mathlib `Sym.card_sym_eq_choose`, `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `MvPolynomial.aeval`.

Locators: OAI26lib AX/Register.lean (Parts, card, Reg, pure, copy, mult, expo), AX/Twist.lean (grade, range_expo, mon, Tilt, act, act_act, coeff_guard, entry, act_mon, square, ones, expands); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Two copies, degree 2.* For I = {0, 1}, one slot and D = 2, Reg(I, D) = {(2, 0), (1, 1), (0, 2)}, of size C(2 + 2 − 1, 2) = 3, with mult = 1, 2, 1. The folding tilt at 0 sends X_0^(m_0)·X_1^(m_1) to X_0^(m_0)·(X_0 − X_1)^(m_1), whose coefficient at X_0² is 1 in each of the three cases; the expanding tilt sends X_0² to X_0² + 2X_0X_1 + X_1² (Conventions).
- *No copies.* For I empty, Parts(∅, 0) has one element and Parts(∅, 1) none, matching C(0, 0) = 1 and C(0, 1) = 0 under truncated subtraction.
- *One copy.* For I = {o} both tilts are the identity, Reg({o}, D) = {pure_o} and mult(pure_o) = 1.

### 1.3 Pivot steps over a nonarchimedean field

Let K be a field with a nonarchimedean absolute value |·|, ι a finite set and p ∈ ℝ^ι. The definitions are these.
- *Depth.* x ∈ K^ι is *bounded at depth t* for p if |x_i| ≤ exp(p_i − t) for every i.
- *Spins.* A spin is (A, B, wt) with A, B ∈ K^(ι×ι), AB = 1, all entries of A and B of absolute value at most 1, and wt an injective map from ι into a linear order.
- *Leading.* x *leads at i* for the spin if (Ax)_i = 1 and (Ax)_j = 0 whenever wt(j) < wt(i).
- *Pivot steps.* A pivot step from p to q ∈ ℝ^ι is a matrix C ∈ K^(ι×ι) whose column i, for every i, leads at i, is bounded at depth q_i for p, and has q_i ≥ t whenever some x leading at i is bounded at depth t for p.
- *Stability.* A set u ⊆ ℝ^ι is stable under a spin if every pivot step from a point of u goes to a point of u.
- *In Suggested.lean.* Depth bounds are `IsBoundedAtDepth`, spins `Spin`, leading `Spin.Leads`, pivot steps `Spin.IsPivotStep` and stability `Spin.IsStable`; (d) is `exists_le_of_two_spins`, with the hypotheses of (c).

**Statement.**

(a) A pivot step exists from every p.

(b) For a pivot step C from p to q: det A·det C = 1; if Cz is bounded at depth t for p, then z is bounded at depth t for q; Σ_i q_i = Σ_i p_i; if a ≤ p_i for all i, then a ≤ q_j for all j; and Σ_i max(q_i, t) ≤ Σ_i max(p_i, t) for every real t.

(c) Let ι be nonempty, u ⊆ ℝ^ι closed and closed under midpoints, and p ∈ u. Some r ∈ u with Σ_i r_i = Σ_i p_i has a pivot step from r to r under every spin, with values in any linear order, under which u is stable.

(d) If moreover u is stable under spins s and t and some o ∈ ι has wt_s(o) least, row o of A_s all ones, wt_t(o) greatest and |B_t(j, o)| ≥ exp(−e) for all j, then some r ∈ u has r_j ≥ (Σ_i p_i)/#ι − e for every j.

Route (T1).
- (a) The vectors leading at i form an affine subspace of K^ι that contains column i of B and not 0. The depth of x ≠ 0 is −log of its weighted max-norm max_j exp(−p_j)·|x_j|, so a vector leading at i of greatest depth is a point of least weighted max-norm on that subspace, which exists by the distance attainment for weighted max-norms over any field with a nonarchimedean absolute value (PadicFunctionalAnalysis §1.5); its depth is q_i.
- (b) *Determinant.* AC is triangular with unit diagonal in the order wt, so det(AC) = 1. *Reverse bound.* Induct on the support of z: for the index i of least wt in it, z_i⁻¹·Cz leads at i and is bounded at depth t + log|z_i|, so |z_i| ≤ exp(q_i − t); then z − z_i·e_i satisfies the hypothesis, column i of C being bounded at depth q_i. *Σq ≤ Σp:* the determinant bound with weights on rows and columns (CompactOperators §1.8) is stated for an ultrametric normed commutative ring with ‖1‖ = 1, and K with |·| is one through Mathlib's `WithAbs.normedField`, whose norm is |·| (`WithAbs.norm_eq_apply_ofAbs`), ultrametric because |·| is nonarchimedean. |C_ij| ≤ exp(p_i − q_j), so that bound, with a_i = exp(p_i) and b_j = exp(−q_j), gives |det C| ≤ exp(Σp − Σq), while |det C| = 1/|det A| = 1, since A·B = 1 with all entries of absolute value at most 1 gives |det A| = 1 (Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one`). *Σp ≤ Σq:* the reverse bound for z the column j of C⁻¹ (Cz = e_j, bounded at depth p_j) gives |C⁻¹_ij| ≤ exp(q_i − p_j), and the same weighted bound, with a_i = exp(q_i) and b_j = exp(−p_j), gives 1 = |det C⁻¹| ≤ exp(Σq − Σp). *Lower bound:* column j of B leads at j and is bounded at depth a. *Truncation:* a pivot step from p′ = max(p, t) goes to some q′ with q′_i ≥ q_i (the columns of C are bounded at depth q_i for p′) and q′_i ≥ t (the lower bound), so Σ_i max(q_i, t) ≤ Σ_i q′_i = Σ_i p′_i.
- (c) On the compact set U = {x ∈ u : min p ≤ x_i ≤ max p, Σ x = Σ p} take r minimising the energy Σ_(i,j) max(x_i, x_j) (Mathlib `IsCompact.exists_isMinOn`). A pivot step from r to q ≠ r, under a spin under which u is stable, would give m = (r + q)/2 ∈ U of smaller energy: m ∈ u by midpoints, the bounds hold by truncation at t = max p and by the lower bound, and Σ q = Σ r. With f_x(t) = Σ_i max(x_i, t), truncation and convexity of max give f_m ≤ f_r everywhere, strictly at t = m_k for an index k with r_k ≠ q_k; then the energy of m is Σ_j f_m(m_j) < Σ_j f_r(m_j) = Σ_i f_m(r_i) ≤ Σ_i f_r(r_i), the energy of r.
- (d) Take r from (c). With the pivot step from r to r for s, every unit vector e_i leads at o, since row o of A_s is all ones and o has least wt_s; so r_i ≤ r_o for all i, and r_o ≥ (Σ p)/#ι. With the pivot step D from r to r for t, column o of D leads at o and o is last, so it is column o of B_t; its depth bound gives exp(−e) ≤ |B_t(j, o)| ≤ exp(r_j − r_o).

*Needs:* Mathlib `Matrix.det`, `Matrix.det_apply`, `IsNonarchimedean`, `IsCompact.exists_isMinOn`, `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`; Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one`; PadicFunctionalAnalysis §1.5; CompactOperators §1.8.

Locators: OAI26lib AX/Pivot.lean (Bound, optimum, Spin, Leads, Step, exists_step, Step.det, Step.reverse, det_bound, Step.total, Step.min, Step.truncate, Stable, fixed, two); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *A pivot step that exchanges.* Over any field with a nonarchimedean absolute value, let ι = {0, 1}, A = [[1, 1], [0, 1]], B = A⁻¹ = [[1, −1], [0, 1]] and wt(0) < wt(1), and p = (0, 2·log 2). The only vector leading at 1 is (−1, 1), of depth 0; a vector leading at 0 has x_0 + x_1 = 1, its greatest depth is 2·log 2, at (0, 1). So the pivot step C with columns (0, 1) and (−1, 1) goes to q = (2·log 2, 0): det A·det C = 1·1, Σq = Σp, and the truncated sums agree, as (b) says. From p = (2·log 2, 0) and from the midpoint (log 2, log 2) the pivot steps go to p itself.
- *The empty index set.* For ι empty the only pivot step is the empty matrix, with determinant 1, and all sums are 0.

### 1.4 Rotation of registers

Let K be a field with a nonarchimedean absolute value, I a finite nonempty set, σ a finite set and D : σ → ℕ. A set u ⊆ ℝ^Reg(I,D) is *stable under rotation* if q ∈ u whenever p ∈ u and there are a tilt t (1.2), a weight w on I × σ and x(m, n) ∈ K for m, n ∈ Reg(I, D) with |x(m, n)| ≤ exp(p(n) − q(m)) and Lead_w(Σ_n x(m, n)·t(mon(n)), expo(m)) for every m.

**Statement.** Let u ⊆ ℝ^Reg(I,D) be closed, closed under midpoints and stable under rotation. If p ∈ u and |mult(m)| ≥ exp(−e) for all m ∈ Reg(I, D), then some q ∈ u has q(m) ≥ (Σ_n p(n))/#Reg(I, D) − e for all m.

Route (T1). Fix o ∈ I. A weight w on I × σ that is least at expo(pure_o) among the register monomials and injective on them is built lexicographically: one variable (i, s) at a time, counted with sign −1 if i = o and +1 otherwise, each new coordinate multiplied by more than the spread of the previous weight over the finite register. For a tilt t, (entry_t, entry_t, w∘expo) is a spin by 1.2(b) and (c); if x leads at m for it, then Σ_n x_n·t(mon(n)) leads with expo(m) for w (1.1), its coefficient at expo(m′) being (entry_t x)(m′) and its coefficients off grade D being 0 (1.2(b)). So u is stable under these spins. Apply 1.3(d) with s the folding tilt at o and the weight w, where o comes first and row pure_o is all ones by 1.2(d), and t the expanding tilt at o and the weight −w, where o comes last and B_t(m, pure_o) = mult(m) by 1.2(d).

*Needs:* §§1.1, 1.2 and 1.3.

Locators: OAI26lib AX/Rotate.lean (sep, rotor, rotor_lead, rotate); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *One copy.* For I = {o} the register has the one point pure_o with mult = 1, so the hypothesis asks e ≥ 0, and q = p satisfies the conclusion q(pure_o) ≥ p(pure_o) − e.

### 1.5 The multinomial loss

For a prime p and j ∈ ℕ, defect_p(j) = j/(p − 1) − v_p(j!), v_p the p-adic valuation (Mathlib `padicValNat`).

**Statement.**

(a) 0 ≤ defect_p(j) ≤ ε·j + 2/ε for every ε > 0.

(b) Let K be a field of characteristic 0 with a nonarchimedean absolute value |·|, k ≥ 0, σ a finite set, M : σ → ℝ and ε > 0. For all sufficiently large real t: for every absolute value w on K with log w(x) = k·log|x|/t for x ≠ 0, every finite set I, every D : σ → ℕ with D(s) ≤ M(s)·t·#I for all s, and every m ∈ Reg(I, D), w(mult(m)) ≥ exp(−ε·#I).

Route (T1).
- (a) Legendre's formula (Mathlib `Nat.Prime.sub_one_mul_multiplicity_factorial`: (p − 1)·v_p(j!) = j − s_p(j), s_p the sum of the base-p digits) gives defect_p(j) = s_p(j)/(p − 1) ≥ 0 and defect_p(j) = defect_p(⌊j/p⌋) + (j mod p)/(p − 1). Induction on j: if j ≤ 2/ε, defect_p(j) ≤ j/(p − 1) ≤ 2/ε; otherwise defect_p(j) ≤ ε·⌊j/p⌋ + 2/ε + 1 ≤ ε·j + 2/ε, as 2·⌊j/p⌋ ≤ j and 1 < ε·j/2.
- (b) An integer prime to a prime p with |p| < 1 has absolute value 1, by a Bézout relation and the ultrametric inequality. If |p| = 1 for every prime p, then w(n) = 1 for every n ≥ 1 and w(mult(m)) = 1. Otherwise fix the prime p with |p| < 1 and put c = −k·log|p| ≥ 0; then −t·log w(n!) = c·v_p(n!), so for m_s ∈ Parts(I, D(s)), −t·log w(D(s)!/Π_i m_s(i)!) = c·(Σ_i defect_p(m_s(i)) − defect_p(D(s))) ≤ c·(δ·D(s) + #I·2/δ) by (a). Choose δ > 0 with c·δ·Σ_s M(s) ≤ ε/2; then −t·log w(mult(m)) ≤ (ε/2)·t·#I + #σ·#I·2c/δ ≤ ε·t·#I once t > 0 and t ≥ 4c·#σ/(ε·δ).

*Needs:* §1.2; Mathlib `padicValNat`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `IsNonarchimedean`.

Locators: OAI26lib VAL/Valuation.lean (av_natCast_of_not_dvd, av_natCast, defect, defect_nonneg, defect_div, defect_le), AX/Loss.lean (eventually_loss); proved in the collection's Lean development. In Suggested.lean, (b) is `eventually_exp_neg_le_registerMult`.

*Status:* T1.

**Checks.**

- *Values.* defect_2(4) = 4 − v_2(24) = 4 − 3 = 1, the digit sum of 100 in base 2; defect_2(7) = 7 − v_2(5040) = 7 − 4 = 3; defect_3(9) = 9/2 − v_3(9!) = 9/2 − 4 = 1/2, the digit sum 1 of 100 in base 3 divided by 2.
- *Characteristic 0 is needed.* In 𝔽_p(T) with the T-adic absolute value, the register with I = {0, 1}, one slot, D = p and m = (1, p − 1) has mult(m) = p = 0, so w(mult(m)) = 0 < exp(−2ε) at every temperature.

### Examples

The register of two copies in degree 2 with its tilts (1.2, Checks); a pivot step that exchanges two depths (1.3, Checks); the defects of 4, 7 and 9 (1.5, Checks).

### Dependencies

1.1 and 1.2 need Mathlib only. 1.3 needs PadicFunctionalAnalysis §1.5 (distances for weighted max-norms) and CompactOperators §1.8 (determinant bounds with weights). 1.4 needs 1.1, 1.2 and 1.3. 1.5 needs 1.2.

## Layer 2: route determinants and a geometric model of route packings

This layer gives the income of a wet fleet: routes and their packings, route determinants that lead with the path of a route and carry a fuel bound, a geometric model in which stationary sweeps of independent geometric variables produce heights that colour packings, the storm estimate for the matrix case, the scalar case, and tail domination that moves the geometric means onto the registers of Layer 1. The chunks, fleets, wet rates and payoffs these statements are made for are defined in 2.18.

### 2.6 Routes, packings and the bonus

The definitions are these.
- *Routes.* A route of shape (l, m, n) is a pair of relations, nodes ⊆ [l] × [m] (column i, row k) and marks ⊆ [l] × [n] (column i, lane j), such that two nodes (i, k), (i′, k′) with i ≤ i′ and k′ ≤ k are equal; two marks (i, j), (i′, j′) with i ≤ i′ and j ≤ j′ are equal; the columns carrying nodes form an initial segment of [l]; and a marked column carries a node. So the rows of the nodes increase and the lanes of the marks decrease strictly with the column, and a column carries at most one node and one mark.
- *Packings.* For capacities x : [l] × [n] → ℕ and y : [l] × [m] → ℕ, Packs(x, y, a) holds if some finite family of routes uses each (i, j) as a mark at most x(i, j) times and each (i, k) as a node at most y(i, k) times, with a marks in all.
- *The bonus.* bonus(x, y) is the largest a with Packs(x, y, a).
- *In Suggested.lean.* Routes are `Route`, packings `Packs` and the bonus `bonus`, with a finite family of routes written as a list.

**Statement.**

(a) Packs(x, y, a) gives a ≤ Σ_(i,j) x(i, j); bonus(x, y) exists, is attained, and is monotone in (x, y).

(b) If l = m = 1 and Σ_j x(0, j) ≤ y(0, 0), then bonus(x, y) ≥ Σ_j x(0, j).

Route (T1). (a) Each mark (i, j) is used at most x(i, j) times, and the empty family packs 0 marks; a packing for (x, y) is one for larger capacities. (b) For each j take x(0, j) copies of the route with the node (0, 0) and the mark (0, j).

*Needs:* Mathlib `Nat.sSup_mem`.

Locators: OAI26lib AX/Burke/Route.lean (Route, Route.marks, Packs, bonus, win, bonus_mono, bonus_unit); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The scalar chunk.* For l = m = 1 every route has at most one mark and uses the node (0, 0) when it has one, so bonus(x, y) = min(Σ_j x(0, j), y(0, 0)). For n = 2, x = (1, 2): y(0, 0) = 3 gives bonus 3, as (b) says, and y(0, 0) = 1 gives bonus 1.
- *No lanes.* For n = 0 there are no marks and the bonus is 0 = Σ x.

### 2.7 Route determinants and the witness

Let F be a fleet (2.18), k a chunk of F of shape (l, m, n) and r a route of that shape, with node columns N_r, row(i) the row of the node in column i and, for a marked column, lane(i) the lane of its mark. The definitions are these.
- *Priorities and the fleet weight.* With β = 2(l² + 1), the priority of the slot x_ij of k is β^j·i and that of y_ki is β^(m−k)·i. w_F(a) = Σ_s a(s)·priority(s) is a weight on the slots of F.
- *Quadratics.* quad_(k′,j′) = Σ_i X_(x_ij′)·X_(y_k′i) for an entry (k′, j′) of k.
- *Route matrices.* mat(r), over K[X_slots] for a commutative ring K, has rows and columns N_r and entry (j, i) equal to quad_(row(j), lane(i)) if column i is marked, and to X_(y_row(j),i) otherwise. path(r) is the exponent vector with a 1 at x_(i,lane(i)) for every marked column i and at y_(row(i),i) for every i ∈ N_r, and 0 elsewhere.
- *Fuels.* A fuel on a commutative ring A is a relation ok(c, z) between reals c and elements z of A with ok(c, 0) and ok(0, 1), closed under negation and under sums at a common c, and with ok(c, z) and ok(c′, z′) giving ok(c + c′, zz′).
- *Income.* For a function e on the chunks of F and an exponent vector a on the slots, bonus_k(a) is the bonus (2.6) of the chunk k with the capacities x(i, j) = a(x_ij) and y(i, k′) = a(y_k′i), and income_e(a) = Σ_k e(k)·bonus_k(a).

**Statement.**

(a) Lead_(w_F)(det mat(r), path(r)).

(b) Let a fuel on K[X_slots], s ∈ ℝ and a function e on the chunks satisfy ok(s, X_t) for every slot t and ok(2s + e(k), quad_j) for every entry j of every chunk k. Then ok(s·|path(r)| + e(k)·marks(r), det mat(r)), marks(r) being the number of marks of r.

(c) Under the hypotheses of (b), for every exponent vector a on the slots some p ∈ K[X_slots] has Lead_(w_F)(p, a) and ok(s·|a| + income_e(a), p).

Route (T1).
- (a) Write entry (j, i) as Σ_c f_i(c)·X_(y_row(j),c), with f_i(c) = X_(x_c,lane(i)) if i is marked and f_i(c) = [c = i] otherwise. Multilinearity in the columns gives det mat(r) = Σ_g det(g) over maps g : N_r → [l], and det(g) = 0 unless g is injective and fixes the unmarked columns. Its term at a permutation π has an exponent of weight Σ_i (cx(i, g(i)) + β^(m−row(π i))·g(i)), with cx(i, c) = β^lane(i)·c for marked i and 0 otherwise. If g is not the identity, the first moved column a is marked with g(a) > a (g fixes the earlier columns, and the node columns form an initial segment); its x-cost rises by at least β^lane(a), and every later moved column, of smaller lane, changes its cost by at most l·β^lane(a)/β, with fewer than l of them; as l² < β the x-part of the weight rises strictly. Likewise the y-part, with g∘π⁻¹ and the exponents m − row(i), which decrease along the columns. So the identity term, of coefficient 1, is the only term of weight at most w_F(path(r)).
- (b) The Leibniz formula (Mathlib `Matrix.det_apply`): each term takes one entry from each column, ok at 2s + e(k) if the column is marked and at s otherwise; signs by negation; the levels add to s·|path(r)| + e(k)·marks(r).
- (c) Take for each chunk k a packing with bonus_k(a) marks (2.6(a)); b = Σ_k Σ_routes path(r) ≤ a by the capacities; put p = X^(a−b)·Π_k Π_routes det mat(r). p leads with a by (a) and 1.1(c), and ok(s·|a| + income_e(a), p) holds by (b) and the product rule.

*Needs:* §§1.1, 2.6 and 2.18; Mathlib `Matrix.det`, `Matrix.det_apply`, `MvPolynomial`.

Locators: OAI26lib AX/Burke/Badge.lean, AX/Burke/Flag.lean (priority, weight, quad, path, mat, lead), AX/Burke/Coupon.lean (Fuel, linear, coupon), AX/Burke/Witness.lean, AX/Burke/Income.lean (Fleet.income); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Two columns.* In the chunk (2, 2, 1), the route with nodes (0, 0) and (1, 1) and the mark (1, 0) has det mat(r) = X_(y_00)·(X_(x_00)X_(y_10) + X_(x_10)X_(y_11)) − X_(y_10)·(X_(x_00)X_(y_00) + X_(x_10)X_(y_01)) = X_(y_00)X_(x_10)X_(y_11) − X_(y_10)X_(x_10)X_(y_01). The first monomial is X^path(r), of weight 0 + 1 + 10 = 11 (Conventions), and the second has weight 0 + 1 + 100 = 101, so det mat(r) leads with path(r), as (a) says.
- *The empty route.* With no nodes, mat(r) is empty, det mat(r) = 1 and path(r) = 0, and (b) is the axiom ok(0, 1).

### 2.8 Geometric laws, exchanges and sweeps

Let I be a finite set and A : I → ℝ. The definitions are these.
- *Stable maps.* A map φ of ℕ^I is stable for A if it is bijective and preserves the masses of iid(A).
- *Exchanges.* For distinct i, j, k ∈ I the exchange turn_(i,j,k), with μ = min(z_i, z_j), sets z_i ↦ z_i − μ + z_k, z_j ↦ z_j − μ + z_k and z_k ↦ μ, keeping the other coordinates.
- *Strips and sweeps.* A strip of shape (l, m) in I is injective maps v : [l] → I, h : [m] → I and b : [l] × [m] → I with disjoint images. The rain step at (i, k) is turn_(v_i, b_ik, h_k) and the drain step is turn_(v_i, h_k, b_ik). The rain (drain) sweep applies the rain (drain) steps at (i, k) for k = 0, …, m − 1 and, for each k, i = 0, …, l − 1. grid_k(z) is the state after the rounds k′ < k, round k being the steps at (i, k), i = 0, …, l − 1.
- *Heights.* From P ∈ ℤ, L(k, 0) = P + Σ_(k′<k) δ(z(h_k′)) and L(k, i + 1) = L(k, i) − grid_k(z)(v_i), with δ(x) = x for the rain sweep and δ(x) = −x for the drain sweep.

**Statement.** Clause (a) is proved here; clauses (b), (c) and (d) are QueueingNetworksAndReversibility §3.5 (its statement on the exchange, its bullet *Sweeps* and its bullet *Heights*) for the law iid(A), written in the notation above.

(a) For a ≥ 0, geom(a) has mean a and E(n − a)² = a(a + 1); for every real a and k ∈ ℕ, geom(a)(n ≥ k) = ρ(a)^k.

(b) If ρ(A_k) = ρ(A_i)·ρ(A_j), then turn_(i,j,k) is an involution stable for A.

(c) The rain sweep is stable for A if ρ(A(h_k)) = ρ(A(v_i))·ρ(A(b_ik)) for all i, k; the drain sweep is stable if ρ(A(b_ik)) = ρ(A(v_i))·ρ(A(h_k)) for all i, k.

(d) For the rain sweep, L(k + 1, i + 1) = min(L(k, i), L(k, i + 1) + z(b_ik)); for the drain sweep, L(k + 1, i + 1) = min(L(k + 1, i), L(k, i + 1)) − z(b_ik). In both, L(m, 0) = P + Σ_k δ(z(h_k)) and L(m, l) = L(m, 0) − Σ_i (final state)(v_i).

Route (T1).
- (a) geom(a) is Mathlib's `ProbabilityTheory.geometricMeasure` with success probability 1/(max(a, 0) + 1). The moments come from Mathlib `hasSum_coe_mul_geometric_of_norm_lt_one` and `hasSum_choose_mul_geometric_of_norm_lt_one`: E(n + 1)(n + 2) = 2(a + 1)², so E(n − a)² = 2(a + 1)² − (3 + 2a)·a + a² − 2 = a(a + 1). The tail is a geometric sum.
- (b), (c) and (d) are, in this order, the statement on the exchange, the bullet *Sweeps* and the bullet *Heights* of the exchanges of independent geometric variables and their stationary sweeps (QueueingNetworksAndReversibility §3.5), read for the law iid(A), whose coordinates are independent geometric variables with the parameters ρ(A_i): a stable map is a bijection of the states preserving the joint law, turn_(i,j,k) is the exchange at (i, j, k), the sweeps are the compositions of the bullet *Sweeps* of that section, and the heights are those of its bullet *Heights* with ε = 1 for rain and ε = −1 for drain. For instance, in (b) the exchange preserves z_i + z_k and z_j + z_k, the mass is a constant times ρ_i^(z_i)·ρ_j^(z_j)·(ρ_iρ_j)^(z_k) = ρ_i^(z_i+z_k)·ρ_j^(z_j+z_k), and the new minimum at i, j is z_k (for ratios in (0, 1), Sep09, Lemma 2.3, p. 11, in the form of the increments of last-passage times with boundary weights).

*Needs:* Mathlib `ProbabilityTheory.geometricMeasure`, `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`, `HasSum`; QueueingNetworksAndReversibility §3.5.

Locators: OAI26lib AX/Burke/Mean.lean, AX/Burke/Geom.lean (geom, iid), AX/Burke/Turn.lean (Stable, turn, stable_turn), AX/Burke/Run.lean, AX/Burke/Strip.lean (Strip, stable, level, rain, drain, last_top, last_base); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *An exchange.* With ρ = (1/2, 1/2, 1/4) at (i, j, k), the state (2, 0, 1) goes to (3, 1, 0); the masses are (1/2)(1/4)·(1/2)·(3/4)(1/4) = 3/256 and (1/2)(1/8)·(1/2)(1/2)·(3/4) = 3/256. With ρ = (1/2, 1/2, 1/2), where ρ_k ≠ ρ_iρ_j, they are 1/64 and 1/128: the rate condition of (b) is needed.
- *Moments.* geom(1) has mean Σ_n n·2^(−n−1) = 1 and variance 2 = 1·(1 + 1).
- *One cell.* For l = m = 1 and the rain sweep, L(1, 1) = L(1, 0) − (z(v_0) − min(z(v_0), z(b_00)) + z(h_0)) = P − z(v_0) + min(z(v_0), z(b_00)) = min(L(0, 0), L(0, 1) + z(b_00)), the recursion of (d).

### 2.9 Heights give packings

Let x : [l] × [n] → ℕ and y : [l] × [m] → ℕ be capacities as in 2.6. *Colours* for (x, y) are integer heights before(k, i) (k ≤ m, i ≤ l) and after(j, i) (j ≤ n, i ≤ l) with before(m, i) = after(0, i), before(0, 0) = 0, before(k, ·) and after(j, ·) nonincreasing, before(·, i) nondecreasing, after(·, i) nonincreasing, before(k + 1, i + 1) = min(before(k, i), before(k, i + 1) + y(i, k)) and after(j + 1, i + 1) = min(after(j + 1, i), after(j, i + 1)) − x(i, j).

**Statement.** For colours of (x, y), Σ_(i,j) x(i, j) ≤ bonus(x, y) + n·max(−after(n, l), 0).

Route (T1). For a level u ∈ ℤ, (i, j) is a mark of u if after(j + 1, i + 1) < u ≤ after(j + 1, i + 1) + x(i, j), and (i, k) is a node of u if before(k, i + 1) < u ≤ before(k + 1, i + 1). The recursion for after (a mark of u at (i, j) has u ≤ after(j + 1, i) and u ≤ after(j, i + 1)), that for before and the monotonicities make the marks of u a chain with lanes decreasing and its nodes a chain with rows increasing, one per column; for u > 0 every column left of a node or a mark carries a node, since before(0, i + 1) ≤ 0 < u ≤ before(m, i + 1). So each positive level is a route; (i, j) is a mark of exactly x(i, j) levels and (i, k) a node of before(k + 1, i + 1) − before(k, i + 1) ≤ y(i, k) levels, so the positive levels pack, and their marks number at most bonus(x, y). All marks lie at levels in (after(n, l), after(0, 0)], of which at most max(−after(n, l), 0) are ≤ 0, and a level has at most n marks, one per lane.

*Needs:* §2.6.

Locators: OAI26lib AX/Burke/Paint.lean (Colors, route, win_count, tally, earned); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *One cell.* For l = m = n = 1 and x = y = 1, the heights before = 0 throughout, after(0, ·) = 0, after(1, 0) = 0 and after(1, 1) = min(0, 0) − 1 = −1 are colours, and the statement reads 1 ≤ bonus(x, y) + 1; here bonus(x, y) = 1 (2.6, Checks).

### 2.10 The storm

The *storm condition* Storm(l, m, n, a, b, q) means 0 < q ≤ 1/10, 1 ≤ n ≤ q²·l, 1/q ≤ a, b > 0 and l(a + b) ≤ mb. Put C = (1 + q)a, D = Cb/(1 + C + b) and U = (1 + C)/q. A *patch* of shape (l, m, n) in a finite set I is a pair of injective maps x : [l] × [n] → I and y : [l] × [m] → I with disjoint images, and win_P(z) = bonus((i, j) ↦ z(x_ij), (i, k) ↦ z(y_ik)) for z ∈ ℕ^I. In Suggested.lean the storm condition is `StormCondition`, patches are `Patch` with win_P as `Patch.win`, ρ is `geomRatio`, the masses of iid(A) are `iidMass`, and (b) is `storm_estimate`.

**Statement.**

(a) If Storm(l, m, n, a, b, q), then C, D, U > 0, ρ(D) = ρ(C)·ρ(b) and ρ(a) = ρ(C)·ρ(U).

(b) Let A : I → [0, ∞) have A(x_ij) = a and A(y_ik) = b for all i, j, k. If Storm(l, m, n, a, b, q) holds and win_P has mean p under iid(A), then (1 − 20q)·l·n·a ≤ p.

Route (T1).
- (a) For x ≥ 0, ρ(x) = x/(x + 1); so ρ(C)·ρ(b) = Cb/((C + 1)(b + 1)) = ρ(D) and ρ(C)·ρ(U) = C/(1 + C + q) = ρ(a).
- (b) Add l vertical positions of mean C, m rain horizontals of mean D and n drain horizontals of mean U; win_P keeps its mean. Sweep the y-strip (bulk y) in the rain orientation, then the x-strip (bulk x, untouched by the first sweep) in the drain orientation on the same vertical positions; by (a) and 2.8(c) the composite is stable. The heights of 2.8(d), from 0 for the rain sweep and from its last top height for the drain sweep, are colours for (z(x), z(y)) with −after(n, l) = drains + exit − drops, where drains and drops are the sums of the drain and the rain horizontals and exit the sum of the final vertical values. 2.9 gives Σ z(x) ≤ win_P + n·max(drains + exit − drops, 0). With c₀ = lC, d₀ = mD and loss = 8qla, for u ≥ 0, max(u + c − d, 0) ≤ u + (c − c₀)²/(qc₀) + (d − d₀)²/(qd₀) + loss, from x ≤ α + x²/α (α > 0) at α = qc₀ and α = qd₀ and from (1 + q)c₀ ≤ (1 − q)d₀ + loss: indeed 1 + C + b ≤ (1 + 2q)(a + b) as qa ≥ 1, so lC ≤ (1 + 2q)mD by l(a + b) ≤ mb, and (1 + q)(2 + q)/(1 + 2q) ≤ 4. Expectations: E(drains) = nU; by stability the final vertical values are independent of mean C, so E(exit − c₀)² = lC(C + 1); E(drops − d₀)² = mD(D + 1); and E Σ z(x) = l·n·a (2.8(a)). So l·n·a ≤ p + n(nU + (C + 1)/q + (D + 1)/q + 8qla) ≤ p + 20q·l·n·a, since C + 1 ≤ 2a (as (1 − q)a ≥ 9), D ≤ C, q²l ≥ n ≥ 1, nU ≤ 2qla and (C + 1)/q ≤ 2qla.

*Needs:* §§2.6, 2.8 and 2.9.

Locators: OAI26lib AX/Burke/Sky.lean (Wet, which is the storm condition here, Sky, rates, funding, deficit, mean_fee, storm), AX/Burke/Storm.lean (Patch, win, first, last, colors, gather); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The rates.* For q = 1/10, a = 10 and b = 1: C = 11, D = 11/13 and U = 120; ρ(C)·ρ(b) = (11/12)(1/2) = 11/24 = ρ(11/13), and ρ(C)·ρ(U) = (11/12)(120/121) = 10/11 = ρ(10), as (a) says.
- *Where the estimate has content.* win_P ≤ Σ_(i,j) z(x_ij), whose mean is l·n·a, so (b) loses at most the factor 1 − 20q. At q = 1/10 that factor is −1 and (b) is trivial; at the q ≤ 1/100 of Wet(R, q) (2.18), with which 2.11(b) applies (b), it is at least 4/5.

### 2.11 The scalar case and the bonus of a wet chunk

**Statement.**

(a) Let I be a finite set, A : I → [0, ∞), J a finite set, x : J → I injective, y ∈ I outside the image of x, and f : ℕ^I → [0, ∞) with Σ_j z(x_j) ≤ f(z) whenever Σ_j z(x_j) ≤ z(y). If f has mean c under iid(A), then M·(1 − (2M + 1)/(A(y) + 1)) ≤ c, where M = Σ_j A(x_j).

(b) Let P be a patch of shape (l, m, n) in I, R rates on the slots of the chunk (l, m, n) with Wet(R, q) (2.18), t > 0 and A : I → ℝ with A ≥ 1/q everywhere, A(x_ij) = t·R(x_ij) and A(y_ik) = t·R(y_ki). Then win_P has a mean under iid(A), and t·payoff(R, q) is at most that mean.

Route (T1).
- (a) Let ship(z) add N(z) = Σ_j z(x_j) at y. ship is injective, f(ship z) ≥ N(z), and iid(A)(ship z) = iid(A)(z)·ρ_y^N(z) with ρ_y = 1 − 1/(A(y) + 1); and ρ_y^N ≥ 1 − N/(A(y) + 1) by Bernoulli's inequality (Mathlib `one_add_mul_le_pow`). So c ≥ E[N − N²/(A(y) + 1)] = M − (V + M²)/(A(y) + 1) with V = Σ_j A(x_j)(A(x_j) + 1) ≤ M(M + 1), by 2.8(a).
- (b) win_P ≤ Σ z(x), which has a mean, gives the mean of win_P. If n = 0 both sides vanish. Scalar case: (a) with f = win_P and 2.6(b); M ≤ 4q·A(y) and q·A(y) ≥ 1 give (2M + 1)/(A(y) + 1) ≤ 20q, and t·payoff(R, q) = (1 − 20q)·M. Matrix case: 2.10(b) at (tα, tβ, q), whose storm condition holds: q ≤ 1/100, n ≥ 1, n ≤ q²l (so l ≥ 1 and an x-slot exists, where A = tα ≥ 1/q), tβ > 0 and l(tα + tβ) ≤ m·tβ.

*Needs:* §§2.6, 2.8, 2.10 and 2.18; Mathlib `one_add_mul_le_pow`.

Locators: OAI26lib AX/Burke/Single.lean, AX/Burke/Income.lean (Fleet.patch, Burke.Patch.win_mean, Burke.Patch.win_est); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *One mark slot.* For J = {0}, A(x_0) = 1, A(y) = 20 and the least admissible f, f(z) = z(x_0)·[z(x_0) ≤ z(y)], the mean is Σ_n n·2^(−n−1)·(20/21)^n = (1/2)(10/21)/(11/21)² = 105/121 ≈ 0.867769, and (a) gives the lower bound 1 − 3/21 = 6/7 ≈ 0.857143. At A(y) = 2 the mean is 3/8 and the bound is 0.

### 2.12 Tail domination and the survey

**Statement.**

(a) Let I be a finite set and, for each i ∈ I, Y_i a finite set, v_i : Y_i → ℕ, q_i : Y_i → [0, ∞), s_i ⊆ ℕ finite and p_i : ℕ → [0, ∞) with Σ_(n∈s_i, n≥k) p_i(n) ≤ Σ_(y : v_i(y)≥k) q_i(y) for every k ∈ s_i. Let f : ℕ^I → [0, ∞) be monotone and t ⊆ Π_i s_i finite. Then Σ_(z∈t) Π_i p_i(z_i)·f(z) ≤ Σ_(y∈Π_i Y_i) Π_i q_i(y_i)·f((v_i(y_i))_i).

(b) For a finite set I, i ∈ I, a ≥ 0 and natural numbers k, d with #I·a + k ≤ d: Σ_(n∈s, n≥k) geom(a)(n) ≤ #{p ∈ Parts(I, d) : p(i) ≥ k}/#Parts(I, d) for every finite s ⊆ ℕ.

(c) Let σ be a finite set, A : σ → [0, ∞) and f : ℕ^σ → [0, ∞) monotone with mean c under iid(A), and b < c. Some N ∈ ℕ has: for every finite set J, every i ∈ J and every D : σ → ℕ with #J·A(s) + N ≤ D(s) for all s, the average over Reg(J, D) of f(copy_i(m)) is at least b.

(d) Let F be a fleet, R rates with Wet(R, q) (2.18), t > 0 with t·R ≥ 1/q on the slots, h ≥ 0 heights on the chunks and b < t·payoff(R, q, h). Some N ∈ ℕ has: for every finite set J, every i ∈ J and every D on the slots with #J·t·R(s) + N ≤ D(s) for all s, the average over Reg(J, D) of income_h(copy_i(m)) is at least b, income_h being that of 2.7.

Route (T1).
- (a) From the largest element of s_i down, spread p_i(n) over the room left at {v_i ≥ n}, in proportion; the tail hypothesis at n makes the room suffice. This gives a_i(n, y) ≥ 0, nonzero only if n ≤ v_i(y), with row sums p_i(n) and column sums at most q_i(y). Expand Π_i p_i(z_i) = Σ_y Π_i a_i(z_i, y_i) and use f(z) ≤ f(v(y)) on the support, f being monotone and nonnegative. When every q_i has mass 1, this is the finite form of StochasticOrders §2.3 (increasing functions of independent variables): give p_i its missing mass at 0; the tail hypothesis puts it below the image of q_i under v_i in the usual order (StochasticOrders §2.1), and the products of StochasticOrders §2.3 with the bounded monotone test x ↦ min(f(⌊max(x, 0)⌋), the largest value of f on the finite supports) give the inequality for the sum over Π_i s_i, which bounds the sum over t because f and the p_i are nonnegative.
- (b) The left side is at most ρ(a)^k (2.8(a)). (d + 1)·#Parts(I, d + 1) = (#I + d)·#Parts(I, d), and ρ(a) ≤ (d − j)/(#I + d − j − 1) for j < k because #I·a ≤ d − j; so ρ(a)^k·#Parts(I, d) ≤ #Parts(I, d − k), and adding k at i injects Parts(I, d − k) into {p : p(i) ≥ k}.
- (c) Take a finite t ⊆ ℕ^σ with Σ_(z∈t) iid(A)(z)·f(z) > b and N its largest entry. Apply (a) with p_s = geom(A_s) on {0, …, N}, q_s the uniform law on Parts(J, D(s)) and v_s(p) = p(i), the tails by (b); Reg(J, D) = Π_s Parts(J, D(s)).
- (d) (c) with A = t·R and f = income_h, which is monotone and has mean at least t·payoff(R, q, h) by 2.11(b), chunk by chunk.

*Needs:* §§1.2, 2.7, 2.8, 2.11 and 2.18; StochasticOrders §§2.1 and 2.3.

The StochasticOrders sections serve only the second route of (a), for families of mass 1; the first route of (a) needs neither of them.

Locators: OAI26lib AX/Burke/Draw.lean (kernel, dominate), AX/Burke/Survey.lean (add_count, pow_card, geom_le, survey), AX/Burke/Income.lean (Fleet.Wet.survey); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Two copies.* For I = {0, 1}, i = 0, a = 1, k = 1 and d = 3, the left side of (b) is at most ρ(1) = 1/2, and Parts(I, 3) has the 4 points (0, 3), (1, 2), (2, 1), (3, 0), of which 3 have p(0) ≥ 1: 1/2 ≤ 3/4.
- *Mass below 1 is allowed.* In (a) with one index, Y = {y}, v(y) = 5, q(y) = 1/2 and p = (1/2)·δ_5 on s = {5}, the tail hypothesis holds with equality at k = 5, and both sides equal f(5)/2.

### 2.18 Chunks, fleets, wet rates and payoffs

The definitions are these.
- *Chunks.* A chunk of shape (l, m, n) has columns i < l, rows k < m and lanes j < n. Its slots are the x_ij (i < l, j < n) and the y_ki (k < m, i < l), and its entries are the pairs (k, j) with k < m and j < n.
- *Wet rates.* Rates on a chunk are real numbers R(s) on its slots. They are *wet* at a real number q, written Wet(R, q), if 0 < q ≤ 1/100, R(s) > 0 for every slot s, and, when n ≥ 1, one of two cases holds: the *scalar case*, l = m = 1 and Σ_j R(x_0j) ≤ 4q·R(y_00); or the *matrix case*, R(x_ij) = α and R(y_ki) = β for all i, j, k, for some α, β > 0, with n ≤ q²·l and l(α + β) ≤ m·β.
- *Payoffs.* payoff(R, q) = (1 − 20q)·Σ_(i,j) R(x_ij), the sum over the x-slots; it is 0 when n = 0.
- *Fleets.* A fleet is a finite family of chunks; its slots and entries are the disjoint unions of those of its chunks. Rates R on the slots of a fleet are wet at q if the restriction of R to every chunk is, and for heights h, real numbers h_k on its chunks k, payoff(R, q, h) = Σ_k h_k·payoff_k(R, q), where payoff_k(R, q) is the payoff of the restriction of R to the chunk k.

These definitions belong to the subject of the planned ActivationOfProjectedProductsPartII, in its layer on activation problems and certificates (the family's Part II §14(d)); they are stated here because 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16 are stated with them.

*Needs:* nothing beyond the libraries.

The Checks below mention 2.6, 2.11(b), 2.12(d), 3.14(f) and the route of 3.16 for comparison only.

Locators: OAI26lib AX/Shape.lean (Chunk, Chunk.Slot, Chunk.Entry, Chunk.Wet, Chunk.payoff, Fleet, Fleet.Slot, Fleet.Entry, Fleet.Wet, Fleet.payoff); definitions of the collection's Lean development.

*Status:* definitions.

**Checks.**

- *The factor 4q is needed.* Let l = m = n = 1 and q = 1/100. The rates R(x_00) = 4 and R(y_00) = 100 are wet, since 4 ≤ 4·(1/100)·100, and payoff(R, q) = (4/5)·4 = 16/5; at t = 25, where t·R ≥ 1/q, 2.11(b) says that t·payoff(R, q) = 80 is at most the mean of the bonus min(z(x_00), z(y_00)) of the scalar chunk (2.6, Checks) under geom(100) ⊗ geom(2500), which is r/(1 − r) = 250000/2601 ≈ 96.12 with r = (100/101)·(2500/2501). The rates R(x_00) = R(y_00) = 100, at t = 1, satisfy Σ_j R(x_0j) ≤ R(y_00) but are not wet, since 100 > 4·(1/100)·100 = 4; for them t·payoff(R, q) = 80 exceeds the mean (100/101)²/(1 − (100/101)²) = 10000/201 ≈ 49.75, so a scalar case without the factor 4q would make 2.11(b) false.
- *Scaling.* Both cases of Wet are homogeneous in R: for t > 0, Wet(t·R, q) holds exactly when Wet(R, q) does, and payoff(t·R, q, h) = t·payoff(R, q, h) = payoff(R, q, t·h). So Wet bounds no rate from below: the condition t·R ≥ 1/q of 2.11(b), 2.12(d) and 3.14(f) is a separate hypothesis, and the route of 3.16 uses T·payoff(R, q, h/T) = payoff(R, q, h).

### Examples

The scalar chunk with bonus min(Σ x, y) (2.6, Checks); the route determinant of a two-column route (2.7, Checks); an exchange of three geometric variables (2.8, Checks); the storm rates at q = 1/10 (2.10, Checks); the one-mark scalar case (2.11, Checks).

### Dependencies

2.6 needs Mathlib only. 2.7 needs 1.1, 2.6 and 2.18. 2.8 needs QueueingNetworksAndReversibility §3.5 (exchanges of geometric variables and stationary sweeps). 2.9 needs 2.6. 2.10 needs 2.6, 2.8 and 2.9. 2.11 needs 2.6, 2.8, 2.10 and 2.18. 2.12 needs 1.2, 2.7, 2.8, 2.11, 2.18 and StochasticOrders §§2.1 and 2.3. 2.18 needs nothing beyond the libraries.

## Layer 3: gas prices, the yield estimate and hydro engines

This layer prices gases with the device calculus, proves that leading terms, bounded combinations and tilts lower the gas bill and that a register can be averaged at the cost of the multinomial loss, derives the yield estimate, defines cages and the class of hydro engines, and proves that the engines of nominal inner data belong to it.

### 3.13 Gas devices

Let K be a field with a nonarchimedean absolute value |·| and P a price on a set S of sites at a width W for it (ArithmeticTensorProductFormulaPartII §3.2(b)); prices of devices, readers and bills are those of ArithmeticTensorProductFormulaPartII §§6.1 and 6.2, with values in [−∞, ∞]. The definitions are these.
- *Gases.* A gas on a finite set σ is a row pair (c_r, β_r) on S, a finite set F_s of pairs on S (the facets) for each s ∈ σ, and a core site c ∈ S.
- *Its reader and facet device.* out is the reader with the words e ∈ ℕ^(σ), all seen at c_r, with score −β_r·|e| and value the K-linear map p ↦ coefficient of X^e in p on K[X_σ]. The facet device is facet = Π_s bundle(F_s, X_s), with values in K[X_σ].
- *Atoms.* For polynomials p_i ∈ K[X_σ] and scores b_i, i in a set J, atom(c, b, p) is the device with the words i ∈ J, all seen at c, with scores b_i and values p_i.
- *Gas bills and steam.* gbill(p, b) = bill(out, facet·atom(c, b, p)), and steam(a, b) = gbill((X^(a_i))_i, b) for exponent vectors a_i ∈ ℕ^(σ).
- *Batches and registers.* The batch of I copies is the gas on I × σ with the facets F_(i,s) = F_s and the same row pair and core. For a finite set I, D : σ → ℕ and p : Reg(I, D) → ℝ, reg(p) is the steam of the batch at the monomials expo(m), m ∈ Reg(I, D), with the scores p(m) (1.2).
- *The asset form.* In the assets for P with values in a commutative K-algebra A (Conventions; PressureLawsAndTaggedPacketsPartII §3.10 defines them for the price of a state): a *port* is the class of a tap, a *bundle asset* the class of a bundle; a K-algebra map carries assets along with their values; and a *stock* is the class of a stock device of ArithmeticTensorProductFormulaPartII §6.2 (pure(1) ≤ D and D·D ≤ D), that is, an asset x with coin(0) ≤ x and x + x ≤ x. For K the field L of an inner datum, P the price of a state and A = L^α, these are the ledgers of PressureLawsAndTaggedPacketsPartII §3.10; 3.16 uses the asset form with K = L, carrying the absolute value of the state, and P the price of the state. In this form gbill(p, b) = run(out, walls + [atom(c, b, p)]), where walls is the sum over s of the bundle assets of F_s at X_s and [·] is the class.

**Statement.**

(a) If Lead_w(p_i, a_i) for all i ∈ J, for one weight w on σ, then steam(a, b) ≤ gbill(p, b).

(b) For a finite set J and x ∈ K^(J×J) with |x_ij| ≤ exp(b_j − q_i) for all i, j: gbill((Σ_j x_ij·p_j)_i, q) ≤ gbill(p, b).

(c) For a tilt t of the copies (1.2), the batch has gbill((t(p_j))_j, b) ≤ gbill(p, b).

(d) steam(a, b) is monotone in b, and for every z ∈ [−∞, ∞] the set {b ∈ ℝ^J : steam(a, b) ≤ z} is closed and closed under midpoints.

(e) Let I be nonempty. If reg(p) ≤ z, |mult(m)| ≥ exp(−e) for all m ∈ Reg(I, D), and the real number b satisfies b + e ≤ (Σ_m p(m))/#Reg(I, D), then reg(b) ≤ z for the constant score b.

(f) For a layout L of a set X, any real function w on X, T : X → K and z ∈ [−∞, ∞]: P^sec(L, w, T) ≤ z as soon as the value of every trial of L whose words all have the same histograms is at most z at every word a with T^φ(a) ≠ 0.

Clause (f) belongs to the subject of ArithmeticTensorProductFormulaPartII Layer 5, whose route of §5.2 uses it as a step; it is stated here because (d) and 3.14(a) take it as a statement.

Route (T2).
- (a) d(e, a, i) = w(e) − w(flow(a)) − w(a_i), where flow(a)_s is the sum of the facet exponents at s, is a score of the gas layout, a sum of functions each seen at one site. The value of the gas device at (e, a, i), the coefficient of X^e in X^flow(a)·p_i, vanishes where d < 0 and equals that of X^(flow(a)+a_i) where d = 0 (1.1(b), (c)); the steam device is nonzero only where d = 0. Conclude by the second rule of ArithmeticTensorProductFormulaPartII §5.2(d).
- (b) atom(c, q, Σ_j x_ij·p_j) ≤ atom(c, b, p) by the last rule of ArithmeticTensorProductFormulaPartII §6.3(a), for finite sums, as q_i + log|x_ij| ≤ b_j; bills are monotone.
- (c) In the asset form: the reader composed with t is below the reader, since t keeps the grade and has integral coefficients (1.2(b); AX/Gas/Batch.lean); and the tilted facet stock covers the facet stock, since t is an involution sending each variable to a signed sum of variables of its slot, which the stock supplies (the tap and bundle rules of ArithmeticTensorProductFormulaPartII §§6.3(c) and 6.3(d); AX/Gas/Batch.lean, AX/Gas/Furnace.lean).
- (d) Monotone: the first rule of ArithmeticTensorProductFormulaPartII §5.2(d). Closed and midpoint-closed: the bill is a supremum of trial values, each affine and continuous in b, over trials whose words have equal histograms, which suffice by (f) (AX/Gas/Flash.lean).
- (e) The set of p with reg(p) ≤ z is closed and midpoint-closed by (d) and stable under rotation by (a)–(c): tilt, then combine, then pass to the leading monomials. 1.4 gives the constant score.
- (f) A trial of a trial: the inner trial has fixed histograms and is chosen for the trial tensor (RC/ScoreSector/Slice.lean, sector_le_of_hist); this is the first step of the route of ArithmeticTensorProductFormulaPartII §5.2.

*Needs:* §§1.1, 1.2 and 1.4; ArithmeticTensorProductFormulaPartII §§3.2, 5.1, 5.2, 6.1, 6.2 and 6.3; PressureLawsAndTaggedPacketsPartII §3.10.

Locators: OAI26lib AX/Gas/Vapor.lean (Gas, out, scene, steam, lead), AX/Gas/Batch.lean (combine, batch, batch_turn), AX/Gas/Furnace.lean, AX/Gas/Element.lean, AX/Gas/Flash.lean (reg, flash), RC/Aero/Asset.lean (Asset, coin), RC/ScoreSector/Slice.lean (sector_le_of_hist) for (f); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Monomials lead with their exponents.* For p_i = X^(a_i), (a) holds with equality, by 1.1(a).
- *One copy.* For I = {o}, Reg({o}, D) = {pure_o} and mult = 1, so (e) asks e ≥ 0 and b ≤ p(pure_o) − e, and its conclusion reg(b) ≤ z follows from reg(p) ≤ z by the monotonicity of (d).

### 3.14 Long trials and the yield estimate

Let F be a fleet (2.18) and fix a gas on its slots (3.13), with K and P as there. The definitions are these.
- *The baseline.* For c on the slots, baseline(c) = steam(id, linear_c): the atom has every exponent vector a on the slots as a word, with value X^a and score linear_c(a). For a constant c ≡ β write baseline(β); β + η·1_s is the constant score β with η added at the slot s.
- *Gross.* gross(β, h) = bill(out, facet·Π_s tap(c, β, X_s)·Π_j tap(c, 2β + h_k(j), quad_j)), the product over the slots s and the entries j of F, k(j) the chunk of j and quad_j that of 2.7. In the asset form of 3.13, gross(β, h) = run(out, walls + the ports of these centre taps).
- *Boosted scores.* boosted(β, g)(a) = β·|a| + g(a) for a function g on exponent vectors.

**Statement.**

(a) For a score w of a layout L, a real x < P^sec(L, w, T) and N ∈ ℕ, some trial with at least N letters, whose words all have the same histograms, has a word a with T^φ(a) ≠ 0 and value greater than x.

(b) If x < baseline(β), then for every N ∈ ℕ there are a nonempty finite set I with #I ≥ N and D on the slots such that #I·x + θ < reg(p) for every real θ and every p with p(m) = β·Σ_s D(s) + θ for all m ∈ Reg(I, D).

(c) For such (I, D), baseline(β + η·1_s) ≤ x + η·z implies η·D(s) < η·#I·z.

(d) If moreover |mult(m)| ≥ exp(−e·#I) for all m ∈ Reg(I, D) and, for every i ∈ I, the average of g(copy_i(m)) over Reg(I, D) is at least b, then x + b − e < steam(id, boosted(β, g)).

(e) steam(id, boosted(β, income_h)) ≤ gross(β, h).

(f) *The yield estimate.* Let R satisfy Wet(R, q), T > 0 with T·R ≥ 1/q on the slots, h ≥ 0, x < baseline(β), M a real function on the slots and η > 0 with baseline(β + η·1_s) ≤ x + η·M(s) and baseline(β − η·1_s) ≤ x − η·(T·R(s) + 1) for all s, and e a real number such that |mult(m)| ≥ exp(−e·#J) for every finite set J, every D with D(s) ≤ M(s)·#J for all s and every m ∈ Reg(J, D). Then x + T·payoff(R, q, h) − e ≤ gross(β, h).

Route (T2).
- (a) Otherwise, with n = N + 1, every trial of L^n with equal histograms, unfolded into a trial of L with n times the letters and again equal histograms, has value at most n·x at its nonzero words; by 3.13(f) the sector price of the n-th power is at most n·x, against ArithmeticTensorProductFormulaPartII §5.3(e) and x < P^sec(L, w, T) (AX/Gas/Long.lean, long).
- (b) The trial of (a) for the baseline has fixed centre totals D and embeds into the register gas, whose price is at least its value times its length (AX/Gas/Cylinder.lean; AX/Gas/Yield.lean, round).
- (c) The register gas with the shifted scores costs at most #I times the shifted baseline (ArithmeticTensorProductFormulaPartII §5.3(e); AX/Gas/Cylinder.lean); compare with (b) (AX/Gas/Yield.lean, Round.slope).
- (d) If not, the register gas at the boosted totals costs at most #I·(x + b − e) (AX/Gas/Cylinder.lean), and 3.13(e) moves this bound to the constant score β·Σ_s D(s) + #I·(b − e), against (b) (AX/Gas/Yield.lean, Round.boost).
- (e) The centre taps give a fuel (2.7) with ok(β, X_s) and ok(2β + h_k(j), quad_j) (AX/Gas/Furnace.lean); 2.7(c) and 3.13(a), then the stock bound (AX/Gas/Yield.lean, gross_lower).
- (f) If not, take b strictly between: 2.12(d) gives N, (b) gives (I, D), (c) at ±η gives D(s) ≤ M(s)·#I and D(s) ≥ #I·T·R(s) + N, and (d) with g = income_h and (e) contradict (AX/Gas/Yield.lean, yield_est).

*Needs:* §§1.2, 2.7, 2.12, 2.18 and 3.13; ArithmeticTensorProductFormulaPartII §§5.1, 5.3, 6.1, 6.2 and 6.3.

Locators: OAI26lib AX/Gas/Long.lean (long), AX/Gas/Cylinder.lean, AX/Gas/Yield.lean (baseline, shift, Round, round, Round.slope, boosted, Round.boost, gross, gross_lower, yield_est); proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Signs of the slot shifts.* In (c) with η > 0 the conclusion is the upper bound D(s) < #I·z, and with η < 0 it is the lower bound D(s) > #I·z; (f) uses both, at z = M(s) and at z = T·R(s) + 1.
- *A fleet with no entries.* If every chunk has n = 0, then income_h = 0 and the payoff is 0, so boosted(β, income_h) is the linear score β and (e) gives baseline(β) ≤ gross(β, h); (f) then reads x − e ≤ gross(β, h), which follows from x < baseline(β), since the loss hypothesis at a point pure_o, where mult = 1, forces e ≥ 0.

### 3.15 Cages and hydro engines

Let S be a scene, F a frame, K a field, L a normed field and v : K → L a ring map; engines are those over the rows R(S, L) at v (Conventions). The definitions are these.
- *Fences.* A fence of F is (u, γ) with u ∈ M_F nonzero and γ real; its side is {k : ⟨u, k⟩ < γ}. The west fence west(ϱ) = (−H, −ϱ) has the side {k₁ > ϱ}.
- *Cages.* For a fleet (2.18) and sets D(s) ⊆ M_F on its slots, a cage on D is, for each slot s, a finite set G_s of fences such that D(s) is obtained from M_F by the successive cuts by the fences of G_s, in some order, each admissible in the sense of the cells of PressureLawsAndTaggedPackets §1.1; together with ϱ > 0 such that west(ϱ) ∈ G_s for every slot s.
- *Books and cuts.* At level n ∈ ℕ the book book(n, s) at the slot s has the walls (0, 0) and (n·u, −n·γ) for (u, γ) ∈ G_s and the row pair (−(A_n/ϱ)·H, A_n), where A_n > n is a chosen number above the scores of all walls (ArithmeticTensorProductFormulaPartII §6.1). cut(n, s) is that book as a split with lo = (0, 0) (PressureLawsAndTaggedPacketsPartII §1.5).
- *Ignition and flash.* For an injective map f from the slots to R(S, L), a ≥ 1 and heights h ≥ 0 on the chunks: ignite = Σ_s split(f(s), 0, (cut(n, s) carried to sites by site_F)_n); the slot signal is spawn_s = −X_f(s); for w from the slots to a commutative ring and an entry e = (k, (r, j)) of the chunk k, emit_e(w) = Σ_i w(x_ij)·w(y_ri), so emit_e(spawn) = Σ_i X_f(x_ij)·X_f(y_ri); and flash(a, h) = Σ_s tap(spawn_s, (core 0, a)) + Σ_e tap(emit_e(spawn), (core 0, 2a + h_k)), with constant sequences of pairs.

**Definition.** An engine E is a *hydro engine* if it satisfies:
- *blank*: E(c, t + split(r, 0, s)) = E(c, t) for every finite nonempty α, configuration c and tape t on α, row r ∉ used(t) and sequence s of splits on sites;
- *earn*: for every fleet, frame F, sets D(s) ⊆ M_F, rates R with Wet(R, q) and R(s) < mass(D(s)) for all slots s, a ≥ 1, heights h ≥ 0, finite nonempty α, configuration c and tape t on α, cage on D and injective f with f(s) ∉ used(t) for all s: E(c, t) + Σ_s a·mass(D(s)) + payoff(R, q, h) ≤ E(c, t + ignite + flash(a, h)).

**Statement.**

(a) If every D(s) is a window (Conventions), there is a cage on D.

(b) For a cage on D, a ≥ 0 and every slot s, tapBill(book(n, s), (0, a)) → a·mass(D(s)) as n → ∞.

Route (T1).
- (a) A window is a cell, so it is cut from M_F by finitely many admissible cuts (induction on the definition of cells, the empty cell by two opposite cuts); take their fences, and ϱ > 0 at most the lower end of the band of every window. west(ϱ) is one more admissible cut, its constant −ϱ being nonzero, and it removes nothing, since k₁ > ϱ on every D(s).
- (b) The profile of the book is max(0, n(⟨u, k⟩ − γ) over G_s, A_n(1 − k₁/ϱ)): it is 0 on D(s), which lies in every side and in {k₁ > ϱ}, and it is ≥ 0. tapBill = ∫ max(0, a − profile) dΛ. On D(s) the integrand is a. Off D(s) and off the fence hyperplanes, which are Λ-null, some wall profile tends to ∞, so the integrand tends to 0; near 0 the west wall gives n(ϱ − k₁) → ∞. Dominated convergence (Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`) with the bound a on {‖k‖ > ε} concludes. Both facts on Λ come from its definition (PressureLawsAndTaggedPackets §1.2): a Lebesgue-null set is Λ-null, each of its dilates being null for the Gaussian law, and Λ({‖k‖ > ε}) = √(2π)·E‖g‖/ε for the standard Gaussian vector g.

*Needs:* §2.18; PressureLawsAndTaggedPackets §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.5; PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3; ArithmeticTensorProductFormulaPartII §6.1; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

Locators: OAI26lib AX/Burn/Cage.lean (Cage, Cage.nonempty, book, cut, zero, bill), AX/Burn/Hydro.lean (Fleet.emit, ignite, spawn, flash, Hydro), RC/Virtual/Fence.lean (fences and cutting paths), RC/Virtual/Names.lean (Row); proved in the collection's Lean development.

*Status:* definitions; the Statement T1.

**Checks.**

- *A cage on the line.* Let E = 0, so M_F = ℝ and Λ has density 1/k² on each half-line, and D = (1, 2), a window. The fences (1, 2) and (−1, −1) cut D from ℝ, and ϱ = 1 makes the second one the west fence. At level n the profile is max(0, n(k − 2), n(1 − k), A_n(1 − k)), zero exactly on [1, 2]; tapBill(book(n), (0, a)) = a·Λ((1, 2)) + ∫_2^(2+a/n) (a − n(k − 2)) dΛ + ∫_(1−a/A_n)^1 (a − A_n(1 − k)) dΛ, and the last two terms tend to 0, so the limit is a·mass(D) = a/2, as (b) says.
- *Admissible cuts.* The cut by a fence with γ = 0 of a set containing 0 is not admissible, so {k₁ > 0} is not cut from M_F and has no cage: Λ({k₁ > 0}) is infinite (PressureLawsAndTaggedPackets §1.2), and (b) could not hold for it.

### 3.16 The engines of nominal inner data are hydro engines

Inner data, their states and representatives, the named data fin(v) and the engines E_r are those of PressureLawsAndTaggedPacketsPartII §3.10, with the modes of its §2.6. An inner datum d over (K, L) is *nominal* if its charge is 1 and its absolute value is the norm of L; the nominal data are exactly the data fin(v) for ring maps v : K → ℂ_p, p prime (PressureLawsAndTaggedPacketsPartII §3.10), and ℂ_p has characteristic 0.

**Theorem.**

(a) Let K be a field, L a normed field of characteristic 0, d a nominal inner datum over (K, L), S a scene and r a representative of d over S. The engine E_r of PressureLawsAndTaggedPacketsPartII §3.10(a), with the rows R(S, L), is a hydro engine. Equivalently: for every prime p, every field K, every ring map v : K → ℂ_p and every representative r of fin(v) over S, the engine E_r of fin(v) is a hydro engine.

(b) In particular, for every scene S, prime p, field K, ring map v : K → ℂ_p and representative r of fin(v), there is a hydro engine E over R(S, ℂ_p) at v whose value E(c, empty tape) at every valid configuration c on a finite nonempty set is the limit of the spot cost of c along r.

*The board.* E_r is the library's construction in the route of PressureLawsAndTaggedPacketsPartII §3.10(a), which the route below uses (RC/Aero/Laurent.lean, RC/Aero/Spool.lean, RC/Aero/Board.lean, RC/Aero/Rent.lean). The wire algebra on the rows R is the L-algebra of functions from α to the group algebra of ℤ^R over L, with letters Y_r and their inverses; a signal is routed into it by X_r ↦ −Y_r, its coefficients as constants; echo is the sum over α of the constant coefficients. A rack is an asset for the price P_i of a state i with values in the wire algebra; a ledger is planted in a rack along the constants; play is run for the reader echo; a rack is wound on Z ⊆ R if it is the class of a device whose values involve only the letters of Z. With billed pairs (scores divided by t_i), rent(A) the thermal value of a book A (ArithmeticTensorProductFormulaPartII §6.7) and rentUp(A, q) that of A with the pair q added, a tap(z, p) is compiled at level n into the port of the routed z at the billed p_n, and a split(r, z, s), with book B and lower pair lo at level n, into bank(billed pairs of B, Y_r) + bank({billed lo}, routed z + Y_r) + port((site, −score) of the billed row of B, Y_r⁻¹) + coin(−rentUp(B, lo)), where bank(G, x) is the bundle asset of G at x. The board of (c, t) at (n, i) is the planted raw ledger of c plus the compiled extras of t, and its value is its play. E_r(c, t) is the limit of the board values along the ultrafilter on pairs (n, i) that takes, for most levels n of an ultrafilter on ℕ finer than n → ∞, most states i of r. The library fixes one such ultrafilter on the levels; (a) holds for every choice of it, since the route below uses of it only that it is finer than n → ∞.

Route (T2).
- *Blank.* A split with signal 0 on a fresh row adds to the board a mask at 0, whose price is the rent the board subtracts for it (AX/Burn/Hot.lean, hydro).
- *Earn.* It suffices that for every κ > −(Σ_s a·mass(D(s)) + payoff(R, q, h)) the board of (c, t) is eventually at most that of (c, t + ignite + flash(a, h)) plus κ (RC/Aero/Spin.lean). At level n and state i, with temperature T = t_i: the blank splits supply the walls of the gas (row pair and facets from the books at T) and the reader ports, less a fee, the sum of the rents of the books; flash supplies its centre taps at a/T and h/T exactly; and the splice adds gross to the board. Indeed the board of (c, t) is wound on used(t), the rows f(s) are distinct and outside used(t), and for a rack x wound on a set of rows without the f(s) and an asset z with values in L[X_slots] at the price of the state, play(x + Σ_s port((c_r, −β_r), Y_f(s)⁻¹) + z carried along X_s ↦ Y_f(s)) = play(x) + run(out, z), (c_r, β_r) the row pair of the gas (AX/Gas/Winder.lean, splice); so the play of the new board is at least that of the old plus gross minus the fee (AX/Burn/Board.lean).
- *The baseline.* baseline(b/T) = fee + vent, vent being the sum of the rent increments of the books by a centre tap at b_s, for b_s ≤ n; the baseline is the sum over the slots of the model prices of the facets with the centre tap (AX/Gas/Element.lean). vent → Σ_s b_s·mass(D(s)): along the representative each increment tends to the tap bill of its book and centre tap, a good tap (RC/Aero/Rise.lean), and these tend to b_s·mass(D(s)) by 3.15(b) (AX/Burn/Vent.lean).
- *The estimate.* Fix 0 < δ < (mass(D(s)) − R(s))/3 for all s and δ < (κ + Σ_s a·mass(D(s)) + payoff(R, q, h))/2. Eventually: x = fee + Σ_s a·mass(D(s)) − δ < baseline(a/T); the shifts by ±1/T (a ≥ 1 keeps a − 1 ≥ 0) give the hypotheses of 3.14(f) with η = 1/T and M(s) = (mass(D(s)) + 2δ)·T, as 1/T ≤ δ; T·R ≥ 1/q; and 1.5(b) for the norm of L, nonarchimedean as for every inner datum, with k = 1 and log w = log|·|/T, the state's absolute value, gives the loss bound with e = δ. 3.14(f), with the heights h/T, yields gross ≥ fee + Σ_s a·mass(D(s)) + payoff(R, q, h) − 2δ > fee − κ (AX/Burn/Hot.lean, Cage.gross_lower).
- (b) from (a): E = E_r, whose values at the empty tape are those of PressureLawsAndTaggedPacketsPartII §3.10(a) (RC/Aero/Chipped.lean, engine_empty).

*Needs:* §§1.5, 2.18, 3.13, 3.14 and 3.15; PressureLawsAndTaggedPacketsPartII §§1.5, 2.6 and 3.10; PressureLawsAndTaggedPacketsPartIII §1.3; ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.7.

Locators: OAI26lib AX/Burn/Hot.lean (Cage.gross_lower, hydro), AX/Burn/Board.lean, AX/Burn/Vent.lean, AX/Gas/Winder.lean (splice), RC/Aero/Chipped.lean (engine, engine_empty), RC/Aero/Inner.lean (Inner, fin); (a) proved in the collection's Lean development; (b) is its composition with engine_empty.

*Status:* T2.

**Checks.**

- *The loss at a finite temperature.* For fin(v) with p = 3 and a state with t_i = 2, the state's absolute value has w(3) = 3^(−1/2) ≈ 0.577350. The register with I = {0, 1}, one slot, D = 3 and m = (1, 2) has mult(m) = 3, so the loss bound of 3.14(f) asks e·2 ≥ (1/2)·log 3 ≈ 0.549306 at this state; as t → ∞ the bound tends to 0 at every fixed density M, as 1.5(b) says, and the route takes e = δ.
- *Cold data are not nominal.* The datum cold(σ) has charge 0 and the trivial absolute value of ℂ, so (a) says nothing about it; at its trivial absolute value the loss bound of 1.5(b) holds trivially, w(n) being 1 for n ≥ 1.

### 3.17 What the manuscript states

This section compares; it states no target. OAI26TSF states Theorem 8.45 (Products on momentum cells) for the pure tasks of Definition 8.44 (p. 204), with its rules and the Wishart estimate (p. 204), and argues in Section 8.6.2 (p. 207; Definitions 8.46–8.50, pp. 207–210) and Section 8.6.3 (p. 213; Definitions 8.51 and 8.52, p. 213, and 8.53, p. 215). The differences, one each:
1. Definition 8.44 and Theorem 8.45 assign a cost to pure tasks, with rules; no section here defines the cost of a task. Their counterparts are inequalities: earn of a hydro engine (3.15) and the inequality that is to define a bank in the planned ActivationOfProjectedProductsPartIV.
2. The pure variable of Definition 8.48 (a row variable with steep facet reads and a centre read, translated with the help of linear programming duality) has as its counterpart the cage with its blank split (3.15), with no duality argument.
3. Definitions 8.51 (the leading coefficient bound, as a maximum) and 8.52 (the mean gain, as a limit) have no counterpart here: Layers 2 and 3 use fuels, leading terms and the explicit income of packed routes (2.7, 3.14).
4. The manuscript has more than half of the monomials succeed, by a Chernoff bound, stars and bars and Stirling's formula; here the average over all monomials is taken by tail domination (2.12).
5. The rotations of Definition 8.53 use an unramified extension, the Smith form, a largest maximising submodule and O(1 + log D) rotations; here two tilts and a fixed point suffice (1.3, 1.4), with the same multinomial loss by Legendre's formula (1.5).
6. The Wishart estimate bounds h(lJA − E tr((XX* − Y*Y)₊)) with Gaussian matrices and Haar integration; here the saturated regime of Wet (n ≤ q²l, l(a + b) ≤ mb, loss 20q) is proved by route determinants and the storm (2.7, 2.10).
7. In the scalar case the manuscript states hM(1 − M/B); here Σ_j R(x_0j) ≤ 4q·R(y_00) with the loss 20q, from 2.11(a).

*Needs:* nothing beyond the libraries.

The differences mention 1.3, 1.4, 1.5, 2.7, 2.10, 2.11, 2.12, 3.14 and 3.15 for comparison only.

Locators: OAI26TSF Definition 8.44, Theorem 8.45 and the Wishart estimate (p. 204), Section 8.6.2 and Definitions 8.46–8.50 (pp. 207–210), Section 8.6.3 and Definitions 8.51–8.53 (pp. 213–215).

*Status:* comparison.

### Examples

A cage on the line with its tap bills (3.15, Checks); the loss of a register of two copies at a finite temperature (3.16, Checks).

### Dependencies

3.13 needs 1.1, 1.2, 1.4, ArithmeticTensorProductFormulaPartII §§3.2, 5.1, 5.2, 6.1, 6.2 and 6.3, and PressureLawsAndTaggedPacketsPartII §3.10. 3.14 needs 1.2, 2.7, 2.12, 2.18, 3.13 and ArithmeticTensorProductFormulaPartII §§5.1, 5.3, 6.1, 6.2 and 6.3. 3.15 needs 2.18, PressureLawsAndTaggedPackets §§1.1 and 1.2, PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.5, PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3, and ArithmeticTensorProductFormulaPartII §6.1. 3.16 needs 1.5, 2.18, 3.13, 3.14, 3.15, PressureLawsAndTaggedPacketsPartII §§1.5, 2.6 and 3.10, PressureLawsAndTaggedPacketsPartIII §1.3 and ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.7. 3.17 needs nothing beyond the libraries.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions). The consumers below are planned.
- *ActivationOfProjectedProductsPartIV* is to use 3.15 (fences and their sides, cages, 3.15(a), ignite, flash, the slot signals spawn_s, the products emit_e, and the class of hydro engines) in its sections on dials, lifts and rehearsals, and 3.16 for its banks at every finite place (the family's Part IV §8(b)).
- Through Part IV, the activation inequality of the planned ActivationOfProjectedProductsPartII (the family's Part II §15(c)). In the chain below, an id written Part IV §n or Part V §n is one of the family's numbering of those planned roadmaps: a scene with modular prices (ArithmeticTensorProductFormulaPartX §2.5) gives costs with, at every prime p and every embedding into ℂ_p, an arena that is a bank (Part IV §8(b), through 3.16); certificates give light (Part V §§4 and 5(e)) and light a good beacon (Part IV §13(b)); under WAPI (PressureLawsAndTaggedPackets §2.1) a bank at an embedding into ℂ_2 and a good beacon give the radar (Part IV §17), the radar a call (Part V §9(d)), and a call the activation inequality (Part V §14(c), (d)). Banks are built at every prime; only the prime 2 enters that inequality.
- The library's AX/Bank/Earn.lean and AX/Bank/FromScene.lean, which take the hydro theorem for their banks.
- Roadmaps on initial forms over semirings (1.1), on nonarchimedean reduction with weights (1.3, with PadicFunctionalAnalysis §1.5 and CompactOperators §1.8), and on stationary last passage with geometric weights (2.8 and 2.9, with QueueingNetworksAndReversibility §3.5) may cite them.

## Scope and ownership

This roadmap owns:
- leading terms for an additive weight, with values in ℤ and in any linearly ordered cancellative commutative monoid (1.1); weak compositions, registers, multinomials, pure points, grades, the expanding and folding tilts with their entries (1.2); spins, leading, pivot steps, stability, existence, the determinant identity, the reverse bound, conservation of the total, the lower bound, truncation, the fixed point and averaging under two spins (1.3); stability under rotation and the rotation of registers (1.4); defect_p and the multinomial loss (1.5);
- routes, packings and the bonus (2.6); priorities, the fleet weight, quadratics, route matrices, paths, fuels, route determinants and the witness with its income (2.7); stable maps, geometric laws, exchanges, strips, sweeps and heights, as the dictionary to QueueingNetworksAndReversibility §3.5 (2.8); colours that give packings (2.9); the storm condition, patches and the storm estimate (2.10); the scalar case and the bonus of a wet chunk (2.11); tail domination for families of any mass and the survey (2.12); chunks, fleets, wet rates and payoffs (2.18);
- gases, their readers, facet devices, atoms, gas bills, steam, batches and registers of a gas, ports and bundle assets in the asset form, the gas calculus (a)–(e) and the reduction to trials with equal histograms (3.13); long trials, baselines, slot shifts, gross and boosted scores, and the yield estimate (3.14); fences, west fences, cages with their books and cuts, ignite, spawn, emit, flash, the class of hydro engines, cages on windows and the limit of cage bills (3.15); the hydro theorem (3.16); the comparison with OAI26TSF (3.17).

The reduction to trials with equal histograms, 3.13(f), belongs to the subject of ArithmeticTensorProductFormulaPartII Layer 5.

Three general statements it rests on stand in their suppliers, in the generality of those roadmaps: distance attainment for weighted max-norms over any field with a nonarchimedean absolute value (PadicFunctionalAnalysis §1.5), the determinant bound with weights on rows and columns over an ultrametric normed commutative ring (CompactOperators §1.8), and exchanges of independent geometric variables, stationary sweeps and the min-plus recursion of heights (QueueingNetworksAndReversibility §3.5).

The chunks, fleets, wet rates and payoffs of 2.18 belong to the subject of the planned ActivationOfProjectedProductsPartII, in its layer on activation problems and certificates.

It cites and does not restate:
- scenes, frames, M_F, site_F, cells and cuts (PressureLawsAndTaggedPackets §1.1), Λ and mass (PressureLawsAndTaggedPackets §1.2); WAPI (PressureLawsAndTaggedPackets §2.1) is named only in the chain of the Downstream consumers;
- sites and core (PressureLawsAndTaggedPacketsPartII §1.1), configurations (PressureLawsAndTaggedPacketsPartII §1.2), signals, extras, tapes, used rows, splits, engines and tap bills (PressureLawsAndTaggedPacketsPartII §1.5), states, representatives and modes (PressureLawsAndTaggedPacketsPartII §2.6), inner data, fin(v), assets, ledgers and the engines E_r with the board of their construction (PressureLawsAndTaggedPacketsPartII §3.10);
- windows (PressureLawsAndTaggedPacketsPartIII §1.2(a)) and the library's row names (PressureLawsAndTaggedPacketsPartIII §1.3);
- prices at a width (ArithmeticTensorProductFormulaPartII §3.2(b)), sector prices and their laws (ArithmeticTensorProductFormulaPartII §§5.1–5.4), pairs, books, devices, taps, bundles, readers, bills, ≤ and ≡, stocks of devices, the rules of devices (ArithmeticTensorProductFormulaPartII §§6.1–6.3) and thermal values (ArithmeticTensorProductFormulaPartII §6.7); the stocks of 3.13 are the classes of its stocks;
- products of the usual stochastic order (StochasticOrders §§2.1 and 2.3).

Already in the library: stars and bars (Mathlib `Sym.card_sym_eq_choose`), the multinomial theorem (Mathlib `Finset.sum_pow_eq_sum_piAntidiag`), Legendre's formula (Mathlib `Nat.Prime.sub_one_mul_multiplicity_factorial`), the geometric law with its moments (Mathlib `ProbabilityTheory.geometricMeasure`, `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`), the leading term of a product for a monomial order (Mathlib `MonomialOrder.degree_mul`, compared in 1.1), and, for a nonarchimedean absolute value, the row and the column bounds of a determinant and the unit determinant of a matrix with entries of absolute value at most 1 whose inverse has the same property (Tau Ceti `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'`, `Matrix.abv_det_eq_one_of_mul_eq_one`; the first two are the cases b ≡ 1 and a ≡ 1 of CompactOperators §1.8 for absolute values).

Boundaries:
- Banks, beacons, the radar and everything after the hydro theorem in the chain to the activation inequality belong to the planned ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV; the activation inequality itself belongs to the planned ActivationOfProjectedProductsPartII (the family's Part II §15(c)). No statement here involves a zero of a zeta function, a rank or a Tate–Shafarevich group.
- The construction of E_r (the wire algebra, racks, play and the compiled extras) is the library's construction in the route of PressureLawsAndTaggedPacketsPartII §3.10(a); 3.16 recalls it for its route and defines no new object with it.
- Weight-initial forms with the maximal-weight convention are GroebnerGeometry §1.9 (compared in 1.1); Brownian last passage values are KPZUniversalityClassDictionary §3.2, a semi-discrete counterpart, over continuous functions, of the last-passage recursion that the heights of 2.8 obey; the row form of the determinant bound for a nonarchimedean absolute value stands in the route of SubspaceTheorem §9.2 and is the case b ≡ 1 of the weighted bound that 1.3(b) uses (CompactOperators §1.8). None of them is used.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial`, `MvPolynomial.coeff_mul`, `MvPolynomial.aeval`, `Finsupp.weight` (1.1, 1.2, 2.7); `MonomialOrder.degree_mul`, compared in 1.1.
- `Sym.card_sym_eq_choose` (the number of multisets of size k on a finite type is C(card + k − 1, k)), `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag` (the multinomial theorem over a commutative semiring) (1.2).
- `Matrix.det`, `Matrix.det_apply` (the Leibniz formula), `IsNonarchimedean`, `IsCompact.exists_isMinOn` (a continuous function on a nonempty compact set attains its minimum) (1.3, 2.7); `WithAbs.normedField` (a field with an absolute value v as a normed field) and `WithAbs.norm_eq_apply_ofAbs` (its norm is v) (1.3(b)).
- `padicValNat`, `Nat.Prime.sub_one_mul_multiplicity_factorial` ((p − 1) times the multiplicity of p in n! is n minus the base-p digit sum of n) (1.5).
- `Nat.sSup_mem` (2.6).
- `ProbabilityTheory.geometricMeasure` (the law n ↦ (1 − p)^n·p for p ≠ 0), `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`, `HasSum` (2.8, Conventions); `one_add_mul_le_pow` (Bernoulli's inequality, for a ≥ −2) (2.11).
- `EReal`, `MeasureTheory.tendsto_integral_of_dominated_convergence` (3.13–3.16).

### From Tau Ceti

- `Matrix.abv_det_eq_one_of_mul_eq_one` (`TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`): for a nonarchimedean absolute value on a nontrivial commutative ring, if A·B = 1 and every entry of A and of B has absolute value at most 1, then |det A| = 1 (1.3(b), for the two matrices of a spin).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, frames, M_F = ℝ ⊕ E with its first coordinate, site_F, cells and admissible cuts (3.15).
- §1.2: Λ on every finite-dimensional real inner product space, mass(U) = Λ(U), Λ({⟨x, ·⟩ > c}) = 1/c for a unit vector x and c > 0, and the definition of Λ as an image of the Gaussian law times Lebesgue measure, from which the two facts of the route of 3.15(b) follow (3.15).
- §2.1: WAPI, named in the chain of the Downstream consumers only.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: sites, core(r) = (r, 0); §1.2: configurations, validity (3.15, 3.16).
- §1.5: signals over a set R of rows with coefficients functions α → L, the extras tap(z, p) and split(r, z, s), tapes and used(t), splits (a book with a lower pair), engines over R at v : K → L with their laws, and tapBill (3.15, 3.16).
- §2.6: states, representatives and modes (3.16).
- §3.10: inner data, fin(v) for v : K → ℂ_p at every field K, the price of a state, assets with values in a commutative L-algebra (devices up to ≡, sum as product, coin), ledgers and raw ledgers, spot costs, and the engine E_r of every representative of fin(v) with its value at the empty tape (§3.10(a)), whose construction its route gives (3.13, 3.16).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- §1.2(a): windows, the cells of M_F contained in {a < k₁ < b} for a band (a, b) (3.15).
- §1.3: the library's row names over ℂ_p, an infinite set (3.15, 3.16).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §3.2(b): prices on a set S of sites at a width W for a nonarchimedean absolute value (3.13).
- §§5.1–5.3: layouts, histograms, scores, trials and their values, sector prices; the degeneration rules of §5.2(d) (first rule: monotone in a score; second rule: passing to the part where a score vanishes); the product rule of §5.3(e) (3.13, 3.14).
- §6.1: pairs, books and their profiles, devices, pure, taps, products, bundles (3.13, 3.14, 3.15, 3.16).
- §6.2: prices of devices, readers, bills, the preorder ≤ and the equivalence ≡, stocks (3.13, 3.14, 3.16).
- §6.3: the rules of devices, among them the multiplier rule for finite sums in §6.3(a), the stock rules §6.3(b), the tap rules §6.3(c) and the bundle rules §6.3(d) (3.13, 3.14).
- §6.7: billed pairs and thermal values, the rents of 3.16.

### From TauCetiRoadmap.StochasticOrders

- §2.1: the usual order on a preordered space and its test by bounded monotone functions; §2.3: products and increasing functions of independent variables (2.12(a), as the second route when every q_i has mass 1).

### From TauCetiRoadmap.PadicFunctionalAnalysis

- §1.5 (distances for weighted max-norms): for a field K with a nonarchimedean absolute value, with no completeness and any value group, a finite set ι and weights c ∈ (0, ∞)^ι, the weighted max-norm max_i c_i·|x_i| attains its infimum on every nonempty affine subspace of K^ι; and for a field F ⊇ K with a nonarchimedean absolute value extending that of K, its infimum over the F-points of a nonempty affine subspace defined over K is attained at a K-point. Used by 1.3(a), with c_j = exp(−p_j) and the affine subspace of the vectors that lead at i.

### From TauCetiRoadmap.CompactOperators

- §1.8 (determinant bounds with weights): over an ultrametric normed commutative ring with ‖1‖ = 1, a square matrix M on a finite index set with ‖M_ij‖ ≤ a_i·b_j for nonnegative a, b has ‖det M‖ ≤ Π_i a_i·b_i. Used by 1.3(b), over the field K made a normed field by Mathlib's `WithAbs.normedField`, with a_i = exp(p_i) and b_j = exp(−q_j), and, for C⁻¹, with a_i = exp(q_i) and b_j = exp(−p_j).

### From TauCetiRoadmap.QueueingNetworksAndReversibility

- §3.5 (exchanges of geometric variables and stationary sweeps): for independent geometric variables X_l on ℕ with parameters 0 ≤ ρ_l < 1 and distinct i, j, k with ρ_k = ρ_i·ρ_j, the exchange (z_i, z_j, z_k) ↦ (z_i − μ + z_k, z_j − μ + z_k, μ), μ = min(z_i, z_j), is an involution preserving the joint law (its statement on the exchange); the rain and drain sweeps of a strip under the two rate conditions preserve it, and the final values at the vertical positions are independent geometric variables (its bullet *Sweeps*); and the heights of the sweeps obey the two min-plus recursions, with the telescoped values at the ends (its bullet *Heights*). Used by 2.8(b)–(d) and, through 2.8, by 2.10.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Definition 8.44, Theorem 8.45 and the Wishart estimate (p. 204); Section 8.6.2 (p. 207) with Definitions 8.46 (p. 207), 8.47 (p. 208), 8.48 and 8.49 (p. 209) and 8.50 (p. 210); Section 8.6.3 (p. 213) with Definitions 8.51 and 8.52 (p. 213) and 8.53 (p. 215).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under EllipticRank/Apex, RankCircuits and ExtendedRiemannHypothesis/Pressure/Tag.
- [Sep09] T. Seppäläinen, *Lecture notes on the corner growth model*, version of February 8, 2009, on the author's page at the University of Wisconsin–Madison: Section 2.2, last-passage times with boundary weights (2.19)–(2.21) (pp. 10–11) and Lemma 2.3 (p. 11).
