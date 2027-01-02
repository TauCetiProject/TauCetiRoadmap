# Roadmap: no patch rule by diagonalization, part VI: from the crossing rule to the patch rule

**Summary.** The end goals this roadmap serves are statements made given named inputs: the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make (for a smooth projective scheme of dimension at most 2 over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for an abelian variety over a global function field, Ш is finite and the rank and leading-coefficient formula holds), and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They rest on the failure of the patch rule (NoPatchRuleByDiagonalization), reached modulo a prime through the polygon calculus of PlanarPricesInPositiveCharacteristic, and dyadically through the failure of the two-error crossing rule (ArithmeticTensorPricesPartII) and ArithmeticTensorProductFormula. This sixth part writes that polygon calculus in full and proves the dyadic input that the other parts leave to it: the crossing rule implies the patch rule.

A *patch* is a port map (four darts per vertex, paired by an involution) with a local rule at each vertex; its partition function Z sums weights over the states matching across edges, with prescribed pairs at s legs. A *piece* is a connected patch on at most 3s vertices satisfying the area identity along its legs. The *crossing rule* CR is the two-error crossing rule of ArithmeticTensorPrices with integer errors: the indicator of two crossing w-bit wires is, within 2^(−Aw) modulo 2^(Aw)·ℤ, a sum of at most 2^⌊w/D⌋ square terms of size 2^(O(w)).

The headline theorems:

- *Crossing implies patch.* Assume CR and put M = 12000K + 3. For all L, H ∈ ℕ and all large w, every patch with at most K vertices, rules small at width w and s ≥ 1 distinct darts as legs has Z(x) = Σ_j 2^(e_j)·Z_(P_j)(x) at every x ∈ (ℕ²)^s, for at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces P_j with −Lw ≤ e_j ≤ (H + M)w, rules small at width 1000(K + 1)w, and at width 1000w when (−L + M)w < e_j < Hw. So the patch rule holds in the dyadic reading.
- *Straightening.* Assume CR. For all N, C, A and all large w, the evaluation of every polygon with N sites, width w and 1 ≤ s ≤ N terminals, small with constant C, is (Aw)-close at every boundary value to Σ_j 2^(e_j)·Z_(P_j) for at most 2^w pieces with rules small at width 1000w.
- *Decoders without fat crossings.* If such a polygon has no two crossing strands of width at least k, N²k ≤ w and (2C + 100)w + 2 ≤ 2^(35w), its evaluation τ is Σ_i τ(ρ_i)·M(x, i) over 2^(100w) boundary values ρ_i, and each signed combination Σ_i g_i·M(x, i), g_i ∈ {−1, 0, 1}, is the partition function of a piece with rules small at width 302w.

NoPatchRuleByDiagonalization supplies port maps, local rules, pieces and the patch rule; NoPatchRuleByDiagonalizationPartII the calculus of signed areas of lists, flows, renaming and joins of port maps, and the disc criterion; ArithmeticTensorPrices square terms, the two-error crossing rule and P-closeness; ArithmeticTensorPricesPartII states the step proved here as an input; PlanarPricesInPositiveCharacteristic states the polygon calculus and uses it modulo m.

Below, Layer 1 reads the crossing rule on labels; Layer 2 builds networks, grafting, boxes, decoder trees and decodable tables; Layer 3 signed representatives across a cut and interval trees; Layer 4 webs, polygons, the polygon of a patch and uncrossing by two potentials; Layer 5 straightening by induction on the energy, clipping, masks and the patch rule.

## Conventions

- **Labels, messages and boundary values.** For d ∈ ℕ a *d-label* is a number in {0, …, 2^d − 1}; there are 2^d of them, and 0 is the only 0-label. A *signal* is a pair of natural numbers, and a signal *fits in w bits* when both entries are below 2^w; a *w-message* is a pair of w-labels, so a signal that fits in w bits. diag(i) = (i, i) and swap(α, β) = (β, α). The positions of s legs are 0, …, s − 1; a *boundary value* for s legs is x = (x_0, …, x_(s−1)) with every x_i a w-message, Msg_w^s is their set, with 2^(2ws) elements, and a boundary value is read as an element of (ℕ²)^s. For a list l of positions, splice_l(x, y) agrees with x at the positions in l and with y elsewhere. Witness: for s = 2 and l = (0), splice_l((a, b), (c, d)) = (a, d).
- **Inherited objects.** Port maps on finite sets, darts V × {0, 1, 2, 3}, partners, stubs, connectedness, flows exposed on a list of darts with values in ℚ², their total areas and the area identity Disk(G, l) along every list l of darts (G is a *disk along l*) are those of NoPatchRuleByDiagonalization §2.1; the calculus of signed areas of lists is that of NoPatchRuleByDiagonalizationPartII §1.1, and renaming and joins of port maps are those of NoPatchRuleByDiagonalizationPartII §1.3. Local rules with integer weights, smallness at width w (at most 2^w states, both entries of every message below 2^w, every weight in {−1, 0, 1}), partition functions at legs that are distinct stubs, patches, pieces for s legs with their exponents and the patch rule in a reading are those of NoPatchRuleByDiagonalization §3.2, read in the dyadic reading of NoPatchRuleByDiagonalization §1.1, in which an integer x expands as (e_j, v_j)_j when x = Σ_j 2^(e_j)·v_j in ℝ; the bounds on the pieces of the patch rule are those of ArithmeticTensorPricesPartII §8.1. Square terms of widths (u, v), their load u + v, terms of height C at width w and the two-error crossing rule are those of ArithmeticTensorPrices §5.1, and P-closeness is that of ArithmeticTensorPrices §3.1. The polygons, smallness, load, energy, fat strands, spots, pieces and thinness of PlanarPricesInPositiveCharacteristic §2.3 are instances of the notions of 2.4 and Layer 4 (4.2, Comparison).
- **Areas.** For x, y ∈ ℚ², wedge(x, y) = x₁y₂ − x₂y₁, and area(p_1, …, p_r) = Σ_(i<j) wedge(p_i, p_j), as in NoPatchRuleByDiagonalization (Conventions); Σa is the sum of the entries of a list a. Witness: the unit square (1, 0), (0, 1), (−1, 0), (0, −1) has area 2.
- **Closeness, below and above.** For reals x, y and m ∈ ℕ, x is *m-close* to y when x − y = 2^m·g + e with g ∈ ℤ and |e| ≤ 2^(−m): the P-closeness of ArithmeticTensorPrices §3.1 at P = m, read on real numbers, where the Gaussian integer of that definition may be taken in ℤ (its third bullet). For k ∈ ℤ, a real x is *below k* when |x| ≤ 2^k and *above k* when x ∈ 2^k·ℤ; so x is m-close to y exactly when x − y − z is below −m for some z above m. Witness: 2^m + 2^(−m) is m-close to 0, with g = 1; for m ≥ 1, 1.5·2^(−m) is not.
- **Words and labels.** ArithmeticTensorPrices §5.1 indexes the crossing tensor X_w and the tables of square terms by words in {0, 1}^n; here they are indexed by n-labels, a label being identified with the word of its binary digits, the digit of 2^j at coordinate j. Witness: the 2-label 2 is the word (0, 1).
- **Notation.** [P] is 1 if P holds and 0 otherwise; #X is the number of elements of X; ⌊w/D⌋ is the integer quotient; "for all large w" means for all w beyond some w₀ (Mathlib `Filter.atTop`); ++ concatenates lists, (k) is the list with the single entry k, and |l| is the length of a list.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, and D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. Every statement below with a locator is proved there by the declarations named, and its route is written here in full from Mathlib, the cited sections and earlier sections ("Route detail: in full"). The library is machine-written and unrefereed; it is read as text and cited by file and declaration. A statement without a locator is written here.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and in the namespace of this roadmap, the headline theorems: the step from the crossing rule to the patch rule in two of its three forms (5.4(b) and (c); its form (d) is the composition of 1.1(a) and 5.4(b)), the comparison of the crossing rule with that of ArithmeticTensorPrices (1.1(a)), straightening (5.2(c)) and the decoder of a small polygon without fat crossings in the form of thinness (4.2(b) with 2.4(e)). Each section below names its declarations in a sentence "Lean: …". A roadmap file imports no other, so the objects of NoPatchRuleByDiagonalization §§2.1 and 3.2 that these statements use (`PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule`, `LocalRule.Small`, `PortMap.partitionFunction`, `Piece` and `Piece.value`) and the P-closeness, words, square terms and two-error crossing rule of ArithmeticTensorPrices §§3.1 and 5.1 (`IsPClose`, `Word`, `SquareTerm`, `SquareTerm.contract` and `TwoErrorCrossingRule`) are restated there as those sections define them. Boundary values are `BoundaryValue`, read in (ℕ²)^s by `BoundaryValue.toSignals`, and d-labels are `Label`. Networks, decoders, signed families, interval trees, tags, quads, spots, children, the calculus of closeness, clipping and masks are not stated there: no headline needs them.

## Layer 1: The crossing rule on labels

This layer reads the two-error crossing rule with integer errors on labels and tables, the form in which the uncrossing of 4.4 installs its terms, and compares it with the rule of ArithmeticTensorPrices.

### 1.1 Terms on labels and the crossing rule

Define, for w ∈ ℕ, a *term at width w*: natural numbers u and v with u + v ≤ w, four tables t_1, t_2, t_3, t_4 from (w-labels) × (u-labels) × (v-labels) to ℤ, and an exponent e ∈ ℤ. Its *contraction* at w-labels x_1, x_2, x_3, x_4 is

    c(x_1, x_2, x_3, x_4) = Σ_(i,j) Σ_(a,b) t_1(x_1, i, b)·t_2(x_2, i, a)·t_3(x_3, j, a)·t_4(x_4, j, b),

over u-labels i, j and v-labels a, b: around the square 1, 2, 3, 4 the sides 12 and 34 carry u bits and the sides 23 and 41 carry v bits. The term has *height C*, for C ∈ ℕ, when |e| ≤ Cw and every entry of the four tables has absolute value at most 2^(Cw). Read on words, the contraction is a square term of widths (u, v) and load u + v ≤ w of ArithmeticTensorPrices §5.1, and 2^e·c is a term of height C at width w there.

Define the *crossing rule* CR: for all A, D ∈ ℕ with D ≥ 1 there is C ∈ ℕ such that, for all large w, there are r ≤ 2^⌊w/D⌋ terms τ_1, …, τ_r at width w, each of height C, with exponents e_i and contractions c_i, such that for all w-labels x_1, x_2, x_3, x_4 some integer z has

    |[x_1 = x_3 and x_2 = x_4] − Σ_i 2^(e_i)·c_i(x_1, x_2, x_3, x_4) − 2^(Aw)·z| ≤ 2^(−Aw).

The condition at the labels says that the indicator is (Aw)-close to Σ_i 2^(e_i)·c_i(x_1, x_2, x_3, x_4). CR has no reading parameter.

Prove:

- (a) *Comparison.* CR holds if and only if the two-error crossing rule of ArithmeticTensorPrices §5.1 holds.

Prove the following API.

- A term of height C has height C′ for every C′ ≥ C; a term of height 0 has exponent 0 and table entries in {−1, 0, 1}.
- If the crossing rule is asked with C ranging over the integers, it says the same: a term has no height C < 0 at a width w ≥ 1, and height C implies height max(C, 0).

Comparison. CR is the hypothesis of ArithmeticTensorPricesPartII §8.1(b), "the two-error crossing rule with integer errors in place of Gaussian-integer ones", and the first step of the route of ArithmeticTensorPricesPartII §8.1 passes from the rule of ArithmeticTensorPrices §5.1 to CR by real parts; (a) adds the converse, so that both forms of the step proved in 5.4 are available.

Locator: OAI26lib, D/PatchCrossing.lean (Label, Table, Term, Term.contract, Term.Small, CrossingRule, NoCrossing), where CR and its negation are stated; (a) is written here. Lean: `Label`, `Term` with `Term.contract` and `Term.HasHeight`, and `CrossingRule`; the rule of ArithmeticTensorPrices §5.1 on words as `TwoErrorCrossingRule`, with `IsPClose`, `Word`, `SquareTerm` and `SquareTerm.contract`; (a) is `crossingRule_iff_twoErrorCrossingRule`.

*Needs:* ArithmeticTensorPrices §§3.1 and 5.1.

Route: (a) Identify n-labels with words by binary digits (Conventions) for n = w, u and v. Composing the four tables with this bijection carries the terms of height C at width w here bijectively onto the terms 2^e·τ of height C at width w and load at most w of ArithmeticTensorPrices §5.1, contraction to square term, and carries the indicator [x_1 = x_3 and x_2 = x_4] to the coordinate of X_w, the same bijection being used at the four parties. The rule of ArithmeticTensorPrices §5.1 asks for (Aw)-closeness of the real tensors X_w and Σ_i 2^(e_i)·τ_i with a Gaussian-integer error at each coordinate; for real numbers the Gaussian integer may be taken in ℤ by real parts (ArithmeticTensorPrices §3.1), and an integer is a Gaussian integer, so the two closeness conditions agree coordinatewise. Its C is an integer, and by the API C may be taken in ℕ.

Route detail: in full.

**Checks.**

- *One bit.* At w = 1 the indicator [x_1 = x_3 and x_2 = x_4] on bits equals ε(x_1, x_2)·ε(x_3, x_4) + [x_1 = x_4]·[x_2 = x_3], with ε(0, 1) = 1, ε(1, 0) = −1 and ε(0, 0) = ε(1, 1) = 0 (computed at all 16 quadruples). The first summand is the contraction of a term of widths (1, 0) with tables t_1(x, i) = t_3(x, i) = [x = i] and t_2(x, i) = t_4(x, i) = ε(i, x), the second that of a term of widths (0, 1) with all four tables [x = label]: two = 2^⌊1/1⌋ terms of height 0, exponents 0 and z = 0, the clause D = 1 at w = 1. For every w the clause D = 1 holds with C = 1 (the Check of ArithmeticTensorPrices §5.1, 2^w square terms of load w with entries 0 and ±1), so the content of CR is D ≥ 2.
- *Sides, not diagonals.* Across the cut 12|34 the contraction of a term of widths (u, v) has flattening rank at most 4^v, the cut meeting the sides 23 and 41, and across 14|23 at most 4^u; the crossing indicator has flattening rank 4^w across both. So a single term equal to the indicator needs u ≥ w and v ≥ w, which u + v ≤ w forbids for w ≥ 1. A variant that shared the u-labels along the diagonals 13 and 24 would write the indicator as one term with u = w and make CR trivial.
- *Precision zero is empty.* At A = 0 the condition holds with no term at all, z being the indicator, since |[·] − z| = 0 ≤ 1: the content of CR lies at A ≥ 1.

### Examples

The two-term identity for one bit; the flattening ranks of a term and of the crossing indicator; the empty family at precision 0.

### Dependencies

1.1 uses ArithmeticTensorPrices §§3.1 and 5.1.

## Layer 2: Networks, decoders and decodable tables

A patch with legs is evaluated along a list of darts; grafting two such networks along a pair of stubs turns the evaluation into a sum of products of their evaluations, and a tree of one-vertex boxes, grafted root to leaf, realises a table of the boundary values as a sum of pieces. This layer defines evaluation along a list, grafting, boxes and decoders, and the tables that a decoder writes along a list of positions.

### 2.1 Signed areas of concatenated lists

Prove, for lists a, b, c of vectors in ℚ² and x, y ∈ ℚ²:

- *Substitution.* If x = −y and y + Σc = 0, then area(a ++ (x) ++ b) + area((y) ++ c) = area(a ++ c ++ b).

The calculus of signed areas of lists is that of NoPatchRuleByDiagonalizationPartII §1.1: its concatenation identity area(a ++ b) = area(a) + area(b) + wedge(Σa, Σb) (NoPatchRuleByDiagonalizationPartII §1.1(a)) gives the substitution, which is the form the grafting of 2.2 uses; the boxes of 2.3 use its insertion and deletion of zero vectors (NoPatchRuleByDiagonalizationPartII §1.1(c)).

Locator: OAI26lib, D/PatchNetwork.lean (area_subst), where it is proved from D/DiskBasic.lean (area_cons, area_cons_closed, area_append).

*Needs:* NoPatchRuleByDiagonalizationPartII §1.1.

Route: From y + Σc = 0 and x = −y, Σc = x. By the concatenation identity (NoPatchRuleByDiagonalizationPartII §1.1(a)), area(a ++ (x) ++ b) = area(a) + area(b) + wedge(x, Σb) + wedge(Σa, x + Σb), and area((y) ++ c) = area(c) + wedge(y, Σc) = area(c), wedge being alternating; by the concatenation identity twice, area(a ++ c ++ b) = area(a) + area(c) + area(b) + wedge(Σc, Σb) + wedge(Σa, Σc + Σb), the same sum.

Route detail: in full.

**Checks.**

- *Both summands on the left.* With a = ((1, 0)), b = ((0, 1)), c = ((0, 1), (1, 0)), x = (1, 1) and y = (−1, −1): area(a ++ (x) ++ b) = 3, area((y) ++ c) = −1 and area(a ++ c ++ b) = 2 = 3 + (−1) (computed); a variant without the second summand would give 3.
- *Substitution needs the closing condition.* With a = b = (), c = ((1, 0)), y = (0, 1) and x = −y, the left side of the substitution is 0 + wedge((0, 1), (1, 0)) = −1 and the right side area(c) = 0; here y + Σc = (1, 1) ≠ 0.

### 2.2 Networks, grafting and pieces

Define a *network* A on a finite set V: a port map G on V (NoPatchRuleByDiagonalization §2.1) with a local rule r_v at every vertex v (NoPatchRuleByDiagonalization §3.2). A *state assignment* σ chooses a state σ_v of r_v at every vertex; it gives the message σ(d) of σ_v at the port of a dart d at v, a signal, and the weight Π_v wt(σ_v). For a list l of darts and a list ξ of signals, σ is *legal* for (l, ξ) when the message at the partner of every dart d that does not occur in l is swap(σ(d)) and the messages along l form the list ξ. The *evaluation* ev(A; l; ξ) ∈ ℤ is the sum of the weights of the legal state assignments. A is *good along l* when l is a duplicate-free list of stubs, G is a disk along l and G is connected. For distinct darts leg_1, …, leg_s the *partition function* of A at these legs is Z(x) = ev(A; (leg_1, …, leg_s); x) for x ∈ (ℕ²)^s, read as the list of its s entries in order. For distinct stubs it is the partition function of NoPatchRuleByDiagonalization §3.2, whose definition, read word for word for legs that are distinct darts, gives the same sum.

Prove:

- (a) *Grafting.* Let A on V be good along l ++ (p) ++ r and B on W good along (q) ++ t. The *graft* A ⋈ B is the network on the disjoint union V ⊔ W with the rules of A and of B in which p and q are partners and every other dart keeps its partner.
  - (i) A ⋈ B is good along l ++ t ++ r, and its rules are small at width w when those of A and B are.
  - (ii) If Λ is an injective map from a finite set I to signals and every state assignment of B sends at q a signal in Λ(I), then for lists ξ, η, ζ of signals with |ξ| = |l| and |η| = |t|:

        ev(A ⋈ B; l ++ t ++ r; ξ ++ η ++ ζ) = Σ_(i∈I) ev(A; l ++ (p) ++ r; ξ ++ (swap Λ(i)) ++ ζ)·ev(B; (q) ++ t; (Λ(i)) ++ η).

- (b) *Renaming.* For a bijection e from V to a finite set W, the network on W obtained by carrying the involution of G and the rules along e is good along the image of l under e exactly when A is good along l, and its evaluation along the image of l is ev(A; l; ·).
- (c) *Pieces.* If A on a finite set V is good along a list l of length s, its rules are small at width w, #V ≤ 3s and z ∈ ℤ, there is a piece for s legs (NoPatchRuleByDiagonalization §3.2) with exponent z and rules small at width w whose partition function at every x ∈ (ℕ²)^s is ev(A; l; x).

Prove the following API.

- ev(A; l; ξ) = 0 when |ξ| ≠ |l|; the network on the empty set has evaluation 1 along the empty list at the empty list.
- If the rules are small at width w and #V = n, then |ev(A; l; ξ)| ≤ 2^(wn): there are at most 2^(wn) state assignments, each of weight in {−1, 0, 1}.
- For distinct stubs as legs, Z is the partition function of NoPatchRuleByDiagonalization §3.2.

Comparison. For a connected port map G on a finite set and a nonempty list l of distinct stubs, Disk(G, l) holds exactly when #V − E + F₀ = 1 and the members of l lie in this cyclic order on one cycle of the face permutation, E being the number of edges and F₀ the number of face cycles that meet no member of l (NoPatchRuleByDiagonalizationPartII §2.3(c)); that is, exactly when (G, l) is a disc with boundary l, of Euler characteristic 2 with the members of l met in order along one face (NoPatchRuleByDiagonalizationPartII §2.6(c)). Read so, (a)(i) says, when l, t and r are not all empty, that two discs glued along one boundary stub of each form a disc whose boundary is l, t, r in this order. The route does not pass through that form: it is the area calculus of 2.1.

Locator: OAI26lib, D/PatchNetwork.lean (Network, Legal, eval, Good, Joint, Joint.graft, Joint.good, Joint.small, Joint.eval_graft, rename, good_rename, eval_rename, eval_ofFn, to_piece) and D/PatchLocal.lean (LocalRule.card_states, Map.abs_partition_le), where they are proved. Lean: the objects of NoPatchRuleByDiagonalization §§2.1 and 3.2 that the headline theorems use, restated (Conventions): `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule`, `LocalRule.Small`, `PortMap.partitionFunction`, at legs that are any distinct darts, and `Piece` with `Piece.value`; networks and grafting are not stated there.

*Needs:* 2.1; NoPatchRuleByDiagonalization §§2.1 and 3.2; NoPatchRuleByDiagonalizationPartII §§1.2 and 1.3.

Route:

1. (a)(i) A ⋈ B is the join of A and B along the involution exchanging the stubs p and q (NoPatchRuleByDiagonalizationPartII §1.3). The vertices of p and of q make V and W nonempty and A and B are connected, so A ⋈ B is connected (NoPatchRuleByDiagonalizationPartII §1.3(b)), and the total area of a function on its darts is the sum of the total areas of its restrictions to the darts of A and of B (NoPatchRuleByDiagonalizationPartII §1.3(c)). The members of l, t and r are distinct stubs of A ⋈ B, since only p and q change partners and neither is listed. A flow u on A ⋈ B exposed on l ++ t ++ r restricts to a flow on A exposed on l ++ (p) ++ r and to one on B exposed on (q) ++ t, since a dart of A other than p has the same partner in A and in A ⋈ B (none has partner p, p being a stub of A), and likewise for B; and u(p) = −u(q), p and q being partners outside the list. Put a = u(l), b = u(r), c = u(t), x = u(p) and y = u(q). The boundary sum of NoPatchRuleByDiagonalizationPartII §1.2(b) (for ℚ²-flows, NoPatchRuleByDiagonalization §2.1(a)), for B along the distinct stubs (q) ++ t, gives y + Σc = 0. The total area of u is the sum of the total areas of its two restrictions, which the disk identities of A and B make area(a ++ (x) ++ b) and area((y) ++ c); by 2.1 the sum is area(a ++ c ++ b). Smallness is a condition on each rule.
2. (a)(ii) A state assignment of A ⋈ B is a pair (σ_A, σ_B), with the product of the weights. It is legal for (l ++ t ++ r, ξ ++ η ++ ζ) exactly when σ_B is legal for ((q) ++ t, (μ) ++ η) and σ_A for (l ++ (p) ++ r, ξ ++ (swap μ) ++ ζ), where μ is the message of σ_B at q, the lengths |ξ| = |l| and |η| = |t| splitting the list; and μ = Λ(i) for exactly one i ∈ I.
3. (b) Connectedness and the area identity are carried along e by renaming (NoPatchRuleByDiagonalizationPartII §1.3); stubs, duplicate-free lists, rules and legal state assignments are carried dart by dart, the ports being kept.
4. (c) Number V by {0, …, #V − 1} with (b). The network is then a connected port map on at most 3s vertices with s distinct stubs as legs, a disk along them, and with the exponent z it is a piece; its partition function is the evaluation along l.

Route detail: in full.

**Checks.**

- *Two discs with one boundary stub.* One vertex with four stubs is good along (port 0): a flow exposed on it vanishes at the three other stubs and then at port 0 by the vertex sum, so both sides of the disk identity are 0. Grafting two such vertices at their ports 0 (l, r and t empty) gives a network good along the empty list.
- *The order of the legs.* Let A and B be one vertex with four stubs each, A good along (A0, A1, A2) with l = (A0), p = A1, r = (A2), and B good along (B0, B1, B2) with q = B0, t = (B1, B2). The flow with u(A0) = (1, 0), u(A2) = (0, 1), u(B1) = (−1, 0), u(B2) = (0, −1), u(A1) = (−1, −1), u(B0) = (1, 1) and 0 at the ports 3 has total area 0 (computed); along l ++ t ++ r = (A0, B1, B2, A2) the area is 0, as (a)(i) says, and along l ++ r ++ t = (A0, A2, B1, B2) it is 2, so the graft is not a disk along l ++ r ++ t.
- *Λ injective.* If Λ(1) = Λ(2) for I = {1, 2}, the right side of (a)(ii) counts every legal pair twice: with B a box (2.3) whose only state sends Λ(1) at q, each of the two summands equals the left side, so the right side is twice it whenever the left side is not 0.

### 2.3 Boxes and decoders

Define, for a finite set Q, an injective map f from Q to lists of signals of one length k ≤ 4 and g : Q → ℤ, the *box* of (f, g): the network on one vertex whose four darts are stubs, with states Q, the state a sending the j-th entry of f(a) at the port j < k and (0, 0) at the other ports, with weight g(a).

Define, for d, w, s ∈ ℕ, a list l of positions and M : Msg_w^s × (d-labels) → ℤ, a *decoder* for M on l: a network A on a finite set V with a stub p, its *root*, and a list t of darts such that A is good along (p) ++ t, its rules are small at width 3d + 2w, every state assignment sends at p some diag(i) with i a d-label, |t| = |l|, #V + 1 ≤ 2|l|, and

    ev(A; (p) ++ t; (diag(i)) ++ (x_j)_(j in l)) = M(x, i) for every x ∈ Msg_w^s and every d-label i.

Prove:

- (a) *Boxes.* The box of (f, g) is good along (port 0, …, port k − 1); its rule is small at width b when #Q ≤ 2^b, every signal of every f(a) fits in b bits and |g| ≤ 1; and ev(box; (port 0, …, port k − 1); f(a)) = g(a) for every a ∈ Q.
- (b) *Leaf.* For a position k and g from w-messages and d-labels to ℤ with |g| ≤ 1, there is a decoder for (x, i) ↦ g(x_k, i) on (k).
- (c) *Fork.* Decoders for L on l and for R on r, and g : (d-labels)³ → ℤ with |g| ≤ 1, give a decoder on l ++ r for M(x, k) = Σ_i (Σ_j g(i, j, k)·R(x, j))·L(x, i).
- (d) *Finish.* A decoder for L on (0, 1, …, s − 1), g : (d-labels) → ℤ with |g| ≤ 1 and z ∈ ℤ give a piece for s legs with exponent z, rules small at width 3d + 2w and partition function Σ_i g(i)·L(x, i) at every x ∈ Msg_w^s.

Locator: OAI26lib, D/PatchDecoder.lean (Msg, Bdy, diag, Fits, Node.box, Node.good, Node.small, Node.eval, Decoder, Decoder.leaf, Decoder.fork, Decoder.finish), where they are proved.

*Needs:* 2.2; NoPatchRuleByDiagonalization §§2.1 and 3.2; NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2.

Route:

1. (a) A flow exposed on the first k ports vanishes at the other stubs, as u(d) = −u(d) there (NoPatchRuleByDiagonalizationPartII §1.2(a)), so its total area is the area of its values at the four ports, which is that of its values at the first k ports, zero vectors being deleted (NoPatchRuleByDiagonalizationPartII §1.1(c)); the vertex is connected. The rule has #Q ≤ 2^b states, its messages are entries of the lists f(a) or (0, 0), all fitting b bits, and its weights lie in {−1, 0, 1}. The only state legal for f(a) is a: the messages at the first k ports are f(a), f is injective, and the other ports carry (0, 0), its own swap.
2. (b) The box with states (a, i), a a w-message and i a d-label, sending diag(i) at port 0 and a at port 1, of weight g(a, i). It has 2^(2w+d) ≤ 2^(3d+2w) states, signals of at most max(w, d) bits, root port 0, t = (port 1), and 1 + 1 ≤ 2 vertices; (a) gives the evaluation.
3. (c) The box C with states (k, i, j) of d-labels, sending diag(k), diag(i), diag(j) at the ports 0, 1, 2, of weight g(i, j, k), has 2^(3d) states. Graft the decoder of r at port 2 of C, then the decoder of l at port 1 (2.2(a)). The root is port 0 of C, and the legs are those of l followed by those of r. Twice 2.2(a)(ii) with Λ = diag, whose swap is itself, and (a) give M. There are 1 + #V_l + #V_r ≤ 2|l| + 2|r| − 1 vertices.
4. (d) Graft the decoder at port 0 of the box with states the d-labels i, signal diag(i) at port 0 and weight g(i). It has 1 + #V ≤ 2s ≤ 3s vertices, its rules are small at width 3d + 2w, and 2.2(a)(ii) with (a) gives Σ_i g(i)·L(x, i); 2.2(c) makes it a piece.

Route detail: in full.

**Checks.**

- *Injectivity of f.* Without injectivity, the one-vertex network built in the same way evaluates at f(a) to the sum of g(c) over all states c with f(c) = f(a), every such state being legal there. With Q = {a, b}, k = 1, f(a) = f(b) = ((0, 0)) and g(a) = g(b) = 1, the evaluation at ((0, 0)) is 2, not g(a) = 1 (computed).
- *Unused ports carry (0, 0).* A state sending (1, 0) at an unused port is legal for no list of signals, a stub outside the list asking its message to equal its swap; a box all of whose states did so would evaluate to 0 everywhere.
- *Counts.* At d = 0 and w = 1 the leaf box has 2^(2·1+0) = 4 = 2^(3·0+2·1) states, the bound attained. A leaf is one box; the fork of two leaves has 1 + 1 + 1 = 3 vertices, and 3 + 1 = 2·(1 + 1), the bound #V + 1 ≤ 2|l ++ r| attained.

### 2.4 Spanned and decodable tables

Define, for a table τ : Msg_w^s → ℤ, d ∈ ℕ and a list l of positions:

- τ is *spanned at depth d across l* if there are representatives ρ_i ∈ Msg_w^s, i a d-label, such that for every x some c ∈ {−1, 0, 1}^(d-labels) has τ(splice_l(x, z)) = Σ_i τ(splice_l(ρ_i, z))·c_i for every z;
- τ is *decodable at depth d along l* if there are representatives ρ_i and a decoder for some M on l (2.3) with τ(splice_l(x, z)) = Σ_i τ(splice_l(ρ_i, z))·M(x, i) for all x and z.

Prove:

- (a) *Leaf and fork.* If τ is spanned at depth d across (k), it is decodable at depth d along (k). If τ is decodable at depth d along l and along r, no position is in both, and τ is spanned at depth d across l ++ r, then τ is decodable at depth d along l ++ r.
- (b) *Signed digits.* An integer x with |x| ≤ 2^n is Σ_(i=0)^n 2^i·g_i with g_i ∈ {−1, 0, 1}: this is BooleanCircuitsAndBitArithmetic §4.4(i), which gives more, g_i ∈ {0, 1} for i < n and g_n = ⌊x/2^n⌋.
- (c) *Expansion.* If τ is decodable at depth d along (0, …, s − 1), |τ| ≤ 2^n and e ∈ ℤ, there are pieces P_0, …, P_n for s legs, with rules small at width 3d + 2w and exponents e + k, such that 2^e·τ(x) = Σ_k 2^(e+k)·Z_(P_k)(x) for every x ∈ Msg_w^s.
- (d) *Index sets and wide tables.* In the definition of spanned, representatives indexed by any finite set of at most 2^d elements suffice. For s ≥ 1 every table is decodable at depth 2ws along (0, …, s − 1).
- (e) *Thinness.* If τ is decodable at depth d along (0, …, s − 1), it is thin at depth d in the sense of PlanarPricesInPositiveCharacteristic §2.3: τ(x) = Σ_i τ(ρ_i)·M(x, i) for every x, and for every g ∈ {−1, 0, 1}^(d-labels) and every e ∈ ℤ some piece with exponent e and rules small at width 3d + 2w has partition function Σ_i g_i·M(x, i) at every x ∈ Msg_w^s.

Prove the following API of splices: splices along lists without common positions commute; splice_(l++r)(x, z) = splice_l(x, splice_r(x, z)); splice along (0, …, s − 1) returns its first argument.

Locator: OAI26lib, D/PatchDecoder.lean (splice, splice_append, splice_comm, Spanned, Thin, Thin.leaf, Thin.fork, exists_digits, Thin.expand, spanned_of_small_family, thin_wide), where they are proved; the library calls decodable tables thin. (e) is written here. Lean: thinness in the sense of PlanarPricesInPositiveCharacteristic §2.3 is `IsThin`, on boundary values `BoundaryValue` read in (ℕ²)^s by `BoundaryValue.toSignals`; decoders and decodable tables are not stated there.

*Needs:* 2.3; BooleanCircuitsAndBitArithmetic §4.4; PlanarPricesInPositiveCharacteristic §2.3.

Route:

1. (a) τ(splice_(k)(x, z)) depends on x through x_k only, so choose the coefficients for each value of x_k and take the leaf of 2.3(b) with them. For the fork let a_i, b_j, ρ_k be the representatives for l, r and l ++ r, L and R the functions of the two decoders, and g(i, j, ·) the coefficients of splice_l(a_i, b_j) across l ++ r. By the API, τ(splice_(l++r)(x, z)) = Σ_i L(x, i)·τ(splice_l(a_i, splice_r(x, z))) = Σ_(i,j) L(x, i)·R(x, j)·τ(splice_(l++r)(splice_l(a_i, b_j), z)) = Σ_k M(x, k)·τ(splice_(l++r)(ρ_k, z)), with M the fork of 2.3(c).
2. (b) BooleanCircuitsAndBitArithmetic §4.4(i). The library inducts on n and finds the same digits: for |x| ≤ 2^(n+1), x = 2q + g_0 with g_0 ∈ {0, 1}, q = ⌊x/2⌋ and |q| ≤ 2^n.
3. (c) Take the digits g(i, ·) of τ(ρ_i) by (b), and P_k the finish (2.3(d)) of the decoder with g(·, k) and exponent e + k. Along the full list τ(x) = Σ_i τ(ρ_i)·M(x, i) = Σ_k 2^k·Σ_i g(i, k)·M(x, i).
4. (d) Embed the index set into the d-labels and extend by any representative with coefficient 0. For the wide tables take all 2^(2ws) boundary values as representatives, with c_y = [y = x]: every list is spanned at depth 2ws; then induct on a nonempty duplicate-free list with (a).
5. (e) The splice along the full list is the identity, and 2.3(d) gives the pieces.

Route detail: in full.

**Checks.**

- *n = 0 in (b).* g_0 = x for |x| ≤ 1; at x = −2^n the top digit is −1 and the others are 0.
- *s = 0.* No table is decodable along the empty list, a decoder needing #V + 1 ≤ 0; this is why (d) asks s ≥ 1.
- *Splices.* For s = 3, l = (0) and r = (2): splice_(0,2)(x, z) = (x_0, z_1, x_2) = splice_(0)(x, splice_(2)(x, z)).

### Examples

The two discs with one boundary stub and the graft of two one-vertex networks in two leg orders; boxes with a repeated or a nonzero unused signal; the leaf at d = 0, w = 1; the digits of −2^n; splices on three positions.

### Dependencies

2.1 uses NoPatchRuleByDiagonalizationPartII §1.1. 2.2 uses 2.1, NoPatchRuleByDiagonalization §§2.1 and 3.2, and NoPatchRuleByDiagonalizationPartII §§1.2 and 1.3. 2.3 uses 2.2, NoPatchRuleByDiagonalization §§2.1 and 3.2, and NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2. 2.4 uses 2.3, BooleanCircuitsAndBitArithmetic §4.4 and PlanarPricesInPositiveCharacteristic §2.3.

## Layer 3: Signed representatives and interval trees

A table that is a short sum of rectangles across a cut is spanned there by few representatives; along a non-crossing family of chords, the cuts compatible with every chord nest as a binary tree, along which the leaves and forks of 2.4 assemble a decoder.

### 3.1 Signed representatives on a cut

Prove:

- (a) *Dissociated sets.* In an abelian group a subset is dissociated (Mathlib `AddDissociated`) when distinct finite subsets of it have distinct sums. If every dissociated subset of a subset S of a finite abelian group has at most d elements, some S′ ⊆ S with #S′ ≤ d spans S with coefficients in {−1, 0, 1} (Mathlib `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`, with `Finset.addSpan`). A dissociated subset u of a finite abelian group G has 2^#u ≤ #G, its subsets injecting into G by their sums: the additive reading of AlmostPeriodicityAndBohrSets §5.6 (the size of a dissociated set).
- (b) *Signed family.* Let X, T be finite sets, φ : X × T → ℤ with |φ| ≤ 2^b, and (b + d + 2)·#T ≤ 2^d. There are a finite set I with #I ≤ 2^d and ρ : I → X such that for every x some c ∈ {−1, 0, 1}^I has φ(x, t) = Σ_i φ(ρ_i, t)·c_i for every t.
- (c) *Rectangles.* Let τ = Σ_(t∈T) π_t on Msg_w^s with T finite, |π_t| ≤ 2^b, every π_t satisfying the rectangle identity π_t(splice_l(x, y))·π_t(splice_l(y, x)) = π_t(x)·π_t(y) for all x, y, and (b + d + 2)·#T ≤ 2^d. Then τ is spanned at depth d across l.

Comparison. AlmostPeriodicityAndBohrSets §5.3 (Chang's lemma) uses the multiplicative form of the same Mathlib lemma in the same way, a maximal dissociated subset of a large spectrum spanning it; here the bound on dissociated sets is the counting bound of (a), not Rudin's inequality.

Locator: OAI26lib, D/PatchCut.lean (dissociated_size, signed_family, spanned_of_decomp), where they are proved.

*Needs:* 2.4; AlmostPeriodicityAndBohrSets §5.6; Mathlib `AddDissociated`, `Finset.addSpan`, `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`, `ZMod`.

Route:

1. (b) Put m = 2^(b+d+2) and read the rows φ(x, ·) in G = (ℤ/m)^T. A dissociated set u of rows has 2^#u ≤ m^#T = 2^((b+d+2)·#T) ≤ 2^(2^d) by (a), so #u ≤ 2^d, and (a) gives at most 2^d rows ρ_i spanning every row modulo m. The integer φ(x, t) − Σ_i φ(ρ_i, t)·c_i is divisible by m and of absolute value at most 2^b + 2^d·2^b < m, so it is 0.
2. (c) For each t with π_t not identically 0 fix p_t with π_t(p_t) ≠ 0 (any p_t when π_t = 0), and apply (b) to φ(x, t) = π_t(splice_l(x, p_t)). The rectangle identity at (splice_l(y, z), p_t) gives π_t(splice_l(y, z))·π_t(p_t) = φ(y, t)·π_t(splice_l(p_t, z)); so π_t(splice_l(x, z))·π_t(p_t) = Σ_i c_i·π_t(splice_l(ρ_i, z))·π_t(p_t). Cancel π_t(p_t), sum over t, and use 2.4(d).

Route detail: in full, given AlmostPeriodicityAndBohrSets §5.6 (the size of a dissociated set).

**Checks.**

- *The margin of (b).* 2^b·(1 + 2^d) < 2^(b+d+2) for all b and d (computed for b, d < 40; in general 1 + 2^d < 4·2^d).
- *The counting bound is attained.* In ℤ/4 the set {1, 2} is dissociated (the subset sums 0, 1, 2, 3 are distinct) and 2^2 = 4 = #(ℤ/4); {1, 3} is not, as 1 + 3 ≡ 0.
- *Equality is no rectangle.* For w ≥ 1, on s = 2 positions with l = (0), the table π(x) = [x_0 = x_1] has π(splice_l(x, y))·π(splice_l(y, x)) = 0 at x = ((0, 0), (0, 0)) and y = ((1, 0), (1, 0)), while π(x)·π(y) = 1; it is the sum over the 4^w values a of the rectangles [x_0 = a]·[x_1 = a].

### 3.2 Non-crossing relations and interval trees

Define, for a relation χ on ℕ whose pairs are read as chords: χ is *non-crossing* if no a < i < b < j has χ(a, b) and χ(i, j); a pair (a, b) of natural numbers is *compatible* with χ if for every chord (i, j) neither a < i < b < j nor i < a < j < b.

Prove:

- (a) *Splitting.* If χ is non-crossing, (a, b) is compatible and a + 1 < b, then some m with a < m < b has (a, m) and (m, b) compatible. This is SymbolicMethodAndCombinatorialClasses §6.6 (a triangle on every pair that crosses no member of a non-crossing set), applied to the set D of the pairs (i, j) of χ with i < j: the other pairs of χ occur in neither pattern, χ is non-crossing exactly when no two members of D cross, and a pair (a, b) with a < b is compatible exactly when it crosses no member of D.
- (b) *Interval trees.* Let 1 ≤ s ≤ N, every chord (i, j) have j < N, χ be non-crossing, and τ : Msg_w^s → ℤ be spanned at depth d across the positions in [a, b) for every compatible (a, b). Then τ is decodable at depth d along (0, …, s − 1).

Comparison. For a < b and i < j, the pairs (a, b) and (i, j) cross in the sense of the definition exactly when the half-open intervals [a, b) and [i, j) are neither nested nor disjoint (computed for all pairs below 10). So χ is non-crossing exactly when the intervals [i, j) of its pairs with i < j are pairwise nested or disjoint in the sense of Tau Ceti's `TauCeti.NestedOrDisjoint`, a laminar family, and (a, b) is compatible exactly when [a, b) is nested or disjoint with each of them; this is why the positions in [a, b) appear in (b). Closed intervals would not do: (0, 2) and (2, 4) do not cross, but [0, 2] and [2, 4] meet without nesting.

Locator: OAI26lib, D/PatchCut.lean (Noncrossing, Allowed, Allowed.split, interval, mem_interval, interval_append, thin_noncrossing), where they are proved. Lean: non-crossing relations as `Noncrossing`; compatibility and interval trees are not stated there.

*Needs:* 2.4; SymbolicMethodAndCombinatorialClasses §6.6.

Route:

1. (a) SymbolicMethodAndCombinatorialClasses §6.6 (a triangle on every pair that crosses no member of a non-crossing set), read as stated. Its route takes m largest with a < m < b and m = a + 1 or χ(a, m).
2. (b) Induction on b − a: every compatible (a, b) with a < s and a < b is decodable along the positions in [a, b). For b = a + 1 this is the leaf of 2.4(a), the only position being a. Otherwise split at m by (a); [a, m) is decodable by induction; if m < s, so is [m, b), and the fork of 2.4(a) with the spanning across [a, b) applies, the two lists of positions being disjoint and concatenating to that of [a, b); if m ≥ s, [m, b) holds no position and [a, b) and [a, m) hold the same. The pair (0, N) is compatible, as every chord ends below N, and its positions are 0, …, s − 1 as s ≤ N.

Route detail: in full, given SymbolicMethodAndCombinatorialClasses §6.6 (a triangle on every pair that crosses no member of a non-crossing set).

**Checks.**

- *No chords.* Every pair is compatible, (a) may split at m = a + 1, and (b) builds a comb of leaves.
- *The route's choice of m.* For χ = {(0, 3)} and (a, b) = (0, 5), the candidates are m = 1 and m = 3. The largest, 3, splits into (0, 3) and (3, 5), both compatible; the smallest, 1, leaves (1, 5), which crosses (0, 3) as 0 < 1 < 3 < 5 (computed).

### Examples

Dissociated subsets of ℤ/4; the equality table as a sum of 4^w rectangles; the comb without chords; the split of (0, 5) around the chord (0, 3); closed intervals that meet without crossing.

### Dependencies

3.1 uses 2.4, AlmostPeriodicityAndBohrSets §5.6 (the size of a dissociated set) and Mathlib. 3.2 uses 2.4 and SymbolicMethodAndCombinatorialClasses §6.6 (a triangle on every pair that crosses no member of a non-crossing set).

## Layer 4: Webs, polygons and uncrossing

A patch is rewritten as a polygon: a finite state space that can be mixed along any set of sites, strands of labels between sites that must agree, and a weight that is multiplicative across cuts. Without fat crossing strands, Layer 3 decodes its evaluation; a fat crossing is uncrossed by installing a square term along the sides of the square it spans, which lowers the energy.

### 4.1 Mixing spaces, strands and webs

Define:

- A *mixing space* is a finite set Ω with, for every set S ⊆ ℕ of sites, a map mix_S : Ω × Ω → Ω such that mix_S(mix_S(x, y), mix_S(y, x)) = x. Products mix componentwise; a finite set placed at a site i mixes by mix_S(x, y) = x if i ∈ S and y otherwise; a family of finite sets placed at sites pos(v) mixes coordinatewise. A map between mixing spaces *preserves mixing* when it commutes with every mix_S. A function f on Ω is *local at i* when f(mix_S(x, y)) is f(x) for i ∈ S and f(y) otherwise; g : Ω → ℤ is *separable at S* when g(mix_S(x, y))·g(mix_S(y, x)) = g(x)·g(y) for all x, y, and *separable* when it is so at every S.
- Fix N ∈ ℕ. An *edge* is a pair (src, tgt) with src ≤ tgt < N, loops allowed; it *cuts* S when exactly one end lies in S. A *strand* on an edge e is a width d ∈ ℕ and two maps α, β from Ω to d-labels, α local at src and β local at tgt; it *holds* at x when α(x) = β(x). A *web* is a strand on every edge, of width d_e on e; it holds at x when all its strands do; for f from edges to ℕ its *cost* is Σ_e d_e·f(e). The *load* at a site i is the cost of inc_i, where inc_i(e) = [i = src] + [i = tgt]; the *potential* of an edge is (tgt − src)·(N − (tgt − src)), and the *energy* of a web is the cost of the potential. For k ∈ ℕ, Fat_k is the relation on sites: some strand from a to b has width at least k.

Prove:

- (a) *Separability.* Local functions are separable; products of separable functions are separable; locality and separability pull back along maps preserving mixing; if g on X × Y is separable at S, so is x ↦ Σ_y g(x, y); if g is separable at S and a predicate P holds at mix_S(x, y) whenever it holds at x and at y, then [P]·g is separable at S.
- (b) *Adding and splitting strands.* A strand of width d′ can be added on e: the new web holds exactly when the old one and the strand hold, and every cost grows by d′·f(e). For k ≤ d_e, k bits can be split off e: there are a web V with the widths of W except d_e − k at e, and k-bit maps α local at src and β local at tgt, such that W holds exactly when V holds and α = β, and cost_f(W) = cost_f(V) + k·f(e).
- (c) *Tags.* The *tag* of x at S is the family of the values α(x) of the strands on the edges that cut S; there are 2^(Σ d_e) tags, the sum over the edges cutting S. If the web holds at x and at y and they have the same tag at S, it holds at mix_S(x, y), with that tag.
- (d) *Cuts.* If (a, b) is compatible with Fat_k (3.2), then Σ d_e over the edges cutting [a, b) is at most load(a) + load(b) + N²·k.
- (e) *Energy.* If every load is at most λ, the energy is at most N²·λ·N².

Locator: OAI26lib, D/PatchPolygon.lean (Space, Space.prod, Space.atom, Space.family, Preserves, Local, SeparableAt, Separable, Local.separable, Separable.mul, Separable.pull, SeparableAt.trace, SeparableAt.mask, Edge, Strand, Web, Web.add, Web.split, Web.Tag, Web.card_tag, Web.tag, Web.rect, Web.Fat, inc, band, potential, thin_cut_bound, energy_le), where they are proved. Lean: mixings as `Mixing`, with `Mixing.IsLocal`, `Mixing.IsSeparable` and the joint mixing `Mixing.joint` of 4.2, and edges as `Edge`, with `Edge.src` and `Edge.tgt`; webs enter only as the strands of a polygon (4.2).

*Needs:* 3.2.

Route:

1. (a) From the definitions. For the sum, (y, y′) ↦ (mix_S(y, y′), mix_S(y′, y)) is an involution of Y × Y, by the axiom, so the product of the two sums is a sum over pairs of the identity of g. For [P]·g, P holds at mix_S(x, y) and at mix_S(y, x) exactly when it holds at x and at y: one direction is the hypothesis, the other the hypothesis applied to the mixed pair and the axiom.
2. (b) Pairs of a d-label and a d′-label are (d + d′)-labels under a bijection; for the split, the inverse bijection.
3. (c) Count the families. On an edge with both ends on one side of S both values are read from x, or both from y; on a cutting edge with src ∈ S, say, α(mix_S(x, y)) = α(x) = α(y) = β(y) = β(mix_S(x, y)).
4. (d) A cutting edge with d_e ≥ k has exactly one end in [a, b), and compatibility excludes a < src < b < tgt and src < a < tgt < b, so a or b is an end and inc_a(e) + inc_b(e) ≥ 1; the at most N² other edges have d_e < k.
5. (e) d_e ≤ load(src) and the potential is at most N², over at most N² edges.

Route detail: in full.

**Checks.**

- *A strand across its cut is not separable; a fixed tag makes it so.* On bits placed at the sites 0 and 1, [x_0 = x_1] at S = {0} gives [x_0 = x_1](mix_S(x, y))·[x_0 = x_1](mix_S(y, x)) = 0 at x = (0, 0) and y = (1, 1), against 1·1; the kernel [x_0 = x_1]·[x_0 = t] is separable at every S for both tags t (computed). This is why 4.2 sums over tags.
- *The axiom.* The constant map mix_S(x, y) = c is not a mixing on a set with two points, as mix_S(c, c) = c ≠ x for x ≠ c.
- *Loads and potentials.* For N = 4, a loop at site 0 of width 1 adds 2 to the load at 0 and has potential 0; a strand of width 1 on (0, 2) has potential 2·2 = 4, and on (0, 3) potential 3·1 = 3.
- *(d) and (e) on random webs.* For N ≤ 8 and random widths, (d) held at all 37,427 compatible pairs tried, and (e) on 2,000 webs (computed).

### 4.2 Polygons and their decoders

Define, for N, w, s ∈ ℕ, a *polygon* with N sites, width w and s terminals: a mixing space Ω, a web on the joint space Msg_w^s × Ω, where the position i of Msg_w^s is placed at the site i, and a separable kernel g : Msg_w^s × Ω → ℤ. Its *evaluation* is eval(x) = Σ_(y∈Ω) [the web holds at (x, y)]·g(x, y) for x ∈ Msg_w^s; its *energy* is that of its web. It is *small with constant C* when #Ω ≤ 2^(Cw), |g| ≤ 2^(Cw) and every load is at most 32w.

Prove:

- (a) If P is small with constant C, then |eval| ≤ 2^(2Cw).
- (b) *Decoders.* Let P be small with constant C, N²·k ≤ w and 2Cw + 100w + 2 ≤ 2^(35w). If (a, b) is compatible with Fat_k, eval is spanned at depth 100w across the positions in [a, b). If moreover 1 ≤ s ≤ N and Fat_k is non-crossing, eval is decodable at depth 100w along (0, …, s − 1), hence thin at depth 100w in the sense of PlanarPricesInPositiveCharacteristic §2.3 (2.4(e)).

Comparison. The polygons of PlanarPricesInPositiveCharacteristic §2.3 are the polygons here whose mixing space is a set of families of local parts at the sites, closed under splicing along every set of sites and mixed by splicing: a function read from the local data at a site is then exactly a function local at that site, the strand d(a, b) for a ≤ b is the strand on the edge (a, b), the rectangle identity along every set of sites is separability, and smallness, load, energy (the sum of d(a, b)·(b − a)·(N − b + a)), fat strands and their crossing are those above. The polygons constructed below from such polygons (4.3, 4.4(c)) are again of that kind. Hence PlanarPricesInPositiveCharacteristic §2.3(b) holds: it is 4.1(e) for polygons, a small polygon having energy at most 32·N⁴·w; and PlanarPricesInPositiveCharacteristic §2.3(c) holds: it is (b).

Locator: OAI26lib, D/PatchPolygon.lean (terminal, Joint, Polygon, Polygon.eval, Polygon.Small, Polygon.energy, Small.sum_bound, Small.eval_bound, Small.interval_span, Small.thin), where they are proved. Lean: `Polygon`, which carries its web, with `Polygon.Holds`, `Polygon.eval`, `Polygon.load`, `Polygon.Small` and `Polygon.Fat`; the second clause of (b), in the form of 2.4(e), is `Polygon.isThin_eval`.

*Needs:* 2.4, 3.1, 3.2, 4.1; PlanarPricesInPositiveCharacteristic §2.3.

Route: (a) at most 2^(Cw) states, each contributing at most 2^(Cw). (b) Let S = [a, b). For a tag t at S put π_t(x) = Σ_y [the web holds at (x, y) with tag t]·g(x, y); then eval = Σ_t π_t and |π_t| ≤ 2^(2Cw). On Msg_w^s the splice along the positions in [a, b) is mix_S, and π_t satisfies the rectangle identity of 3.1(c) by 4.1(a) and (c). By 4.1(d) there are at most 2^(32w + 32w + N²k) ≤ 2^(65w) tags, and (2Cw + 100w + 2)·2^(65w) ≤ 2^(35w)·2^(65w) = 2^(100w): 3.1(c) with b = 2Cw and d = 100w gives the first claim, and 3.2(b) with χ = Fat_k, whose chords end below N, the second.

Route detail: in full.

**Checks.**

- *The budget at N = 4.* With k = ⌊w/17⌋, N²·k = 16⌊w/17⌋ ≤ w, the tags number at most 2^(64w + 16⌊w/17⌋) ≤ 2^(65w), and the pieces of 2.4(e) have rules small at width 3·100w + 2w = 302w ≤ 1000w.
- *The hypothesis on C.* (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w) holds whenever 2Cw + 100w + 2 ≤ 2^(35w) (computed for C < 6 and w < 12); at w = 1 the hypothesis reads 2C + 102 ≤ 2^35.

### 4.3 The initial polygon

Prove: let V be a finite set with #V ≤ K, G a port map on V with rules small at width w, and leg_1, …, leg_s distinct darts. Then s ≤ 4K, and there is a polygon with 4K sites, width w and s terminals, small with constant K, with eval(x) = Z(x) for every x ∈ Msg_w^s, Z being the partition function at these legs (2.2). In particular PlanarPricesInPositiveCharacteristic §2.3(a) holds, its legs being distinct stubs; the patch need not be connected or a disk.

Locator: OAI26lib, D/PatchInitial.lean (hit, Web.link, few_hits, Web.links, leg_bound, initial), where it is proved.

*Needs:* 2.2, 4.1, 4.2; NoPatchRuleByDiagonalization §3.2; PlanarPricesInPositiveCharacteristic §2.3.

Route: The darts are 4·#V ≤ 4K, so s ≤ 4K. Number V by sites pos(v) < #V ≤ 4K; Ω is the family of the state sets of the rules placed at the sites pos(v), and g = Π_v (weight of the state at v), separable as a product of local functions (4.1(a)). The message of a dart d, a w-message since the rules are small at width w, is local at pos(v(d)). A link between sites i and j imposing the equality of two w-messages local at i and at j is a strand of width 2w on the edge {i, j}, adding 2w to the load of each end, 4w at a loop (4.1(b)). Start from the web of strands of width 0 and link, for every dart d that is not a leg, the message at the partner of d with the swap of the message at d, and, for every leg, its message with the position i at the site i. A site is the vertex site of at most four darts and the site of at most one position, so at most eight ends of links of each family lie at it, a loop having both its ends there, and each family adds at most 16w to a load: loads are at most 32w. #Ω ≤ 2^(w·#V) ≤ 2^(Kw) and |g| ≤ 1. The web holds at (x, y) exactly when y is a state assignment legal for the legs with the messages x, so eval(x) = Z(x).

Route detail: in full.

**Checks.**

- *Loads at one vertex.* One vertex v with four stubs, legs (v, 0) and (v, 1) (s = 2) and pos(v) = 0: the darts (v, 2) and (v, 3) give two loops of width 2w at site 0, 8w; the leg (v, 0) a loop at site 0, 4w; the leg (v, 1) a strand from site 0 to site 1, 2w at each end. The loads are 14w at site 0 and 2w at site 1, within 32w.
- *The empty patch.* At K = 0 there are no darts, so s = 0, and the polygon has 0 sites, one internal state (the empty family) of weight 1 and no strands; its evaluation at the empty boundary value is 1, the partition function of the empty patch.

### 4.4 Uncrossing by two potentials

Uncrossing runs on two potentials: the loads, which no child raises, and the energy, which every child lowers by at least k.

Define a *quad*: sites a < b < c < d < N, with the diagonals (a, c) and (b, d), the horizontal sides (a, b) and (c, d), and the vertical sides (b, c) and (a, d); for f from edges to ℕ, cross(f), horiz(f) and vert(f) are the sums of f over these pairs. A *spot* at width k of a polygon P is a quad, k-bit maps α, β, γ, δ on the joint space, local at a, b, c, d, and a web, the *core*, such that P's web holds at z exactly when the core holds, α(z) = γ(z) and β(z) = δ(z), and cost_f(P's web) = cost_f(core) + k·cross(f) for every f. Its kernel is κ(z) = [the core holds at z]·g(z).

Prove:

- (a) *The potentials.* For every site i, horiz(inc_i) = vert(inc_i) = cross(inc_i). With the potential p of 4.1, cross(p) − horiz(p) = 2(c − b)(N − (d − a)) > 0 and cross(p) − vert(p) = 2(b − a)(d − c) > 0. Hence, if u + v ≤ k, then u·horiz(p) + v·vert(p) + k ≤ k·cross(p).
- (b) *Spots.* If Fat_k is not non-crossing, P has a spot at width k, and a spot at width k gives k ≤ energy(P). For a spot, eval(x) = Σ_y κ(x, y)·[α = γ and β = δ at (x, y)].
- (c) *Children.* Let P be small with constant C with a spot at width k ≤ w, and τ a term at width k of height B (1.1). There is a polygon Q with the same N, w and s, small with constant C + 4B + 4, with energy(Q) + k ≤ energy(P) and eval_Q(x) = Σ_y κ(x, y)·c_τ(α, β, γ, δ at (x, y)), c_τ being the contraction of τ.

In particular PlanarPricesInPositiveCharacteristic §2.3(e) holds: its spot is a spot here, and its square term of load at most k with integral tables bounded by 2^(Bk) is a term at width k of height B with exponent 0. The exponent of τ enters only 5.1(d).

Locator: OAI26lib, D/PatchUncross.lean (Quad, Quad.cross, Quad.horiz, Quad.vert, Quad.horiz_inc, Quad.vert_inc, Quad.horiz_potential, Quad.vert_potential, Quad.drop, Polygon.Spot, Polygon.spot, Spot.floor, Spot.kernel, Spot.test, Spot.eval_test, Spot.resolved, Spot.linked, Spot.weight, Spot.contract, Spot.aux_card, Spot.weight_bound, Spot.sep, Spot.new_web, Spot.child), where they are proved; the closed forms of the two differences in (a) are written here, the library proving their positivity.

*Needs:* 1.1, 3.2, 4.1, 4.2; PlanarPricesInPositiveCharacteristic §2.3.

Route:

1. (a) Each site is an end of as many diagonals as sides of either kind, counted with multiplicity. Expand p(x) = Nx − x² at the lengths: the linear terms give 2N(c − b) and 0, and (c − a)² − (b − a)² + (d − b)² − (d − c)² = 2(c − b)(d − a), (c − a)² − (c − b)² + (d − b)² − (d − a)² = −2(b − a)(d − c); d − a < N. For k = u + v + r: u·horiz(p) + u ≤ u·cross(p), likewise for v, and r ≤ r·cross(p) as cross(p) ≥ 1.
2. (b) Two fat strands (a, c) and (b, d) with a < b < c < d; split k bits off each (4.1(b)), the second keeping its width after the first split, the edges being distinct. Then energy(P) = energy(core) + k·cross(p) ≥ k. The formula for eval rewrites the indicator of the web.
3. (c) Colours are pairs (u-label, v-label). Add to Ω four colours r_1, r_2, r_3, r_4 placed at a, b, c, d, and put the kernel g(z)·t_1(α, r_1)·t_2(β, r_2)·t_3(γ, r_3)·t_4(δ, r_4), separable (4.1(a)). The web is the core with four strands: on (a, b) and (c, d) of width u, equating the first entries of r_1, r_2 and of r_3, r_4; on (b, c) and (a, d) of width v, equating the second entries of r_2, r_3 and of r_1, r_4. Summing over the colours that satisfy them, r = ((i, b′), (i, a′), (j, a′), (j, b′)), gives the contraction at (α, β, γ, δ). States: #Ω·2^(4(u+v)) ≤ 2^((C+4)w); kernel: 2^(Cw)·2^(4Bk) ≤ 2^((C+4B)w), as k ≤ w; loads: core + (u + v)·cross(inc_i) ≤ core + k·cross(inc_i) = load in P ≤ 32w; energy: core + u·horiz(p) + v·vert(p) ≤ core + k·cross(p) − k by (a).

Route detail: in full.

**Checks.**

- *N = 4.* At the quad 0 < 1 < 2 < 3, cross(p) = 4 + 4 = 8 and horiz(p) = vert(p) = 3 + 3 = 6; the differences are 2 = 2·1·(4 − 3) and 2 = 2·1·1.
- *N = 5.* At 0 < 1 < 2 < 3, cross(p) = 12, horiz(p) = 8 and vert(p) = 10; the differences 4 = 2·1·(5 − 3) and 2 = 2·1·1 are those of PlanarPricesInPositiveCharacteristic §2.3 (Checks). A term of widths (1, 1) at k = 3 replaces 3·12 = 36 by 1·8 + 1·10 = 18 ≤ 36 − 3.
- *The second factor of the potential is needed.* With the length tgt − src alone as potential, at the quad 0 < 1 < 3 < 5 cross − horiz = 4 but cross − vert = 0: vertical sides would not lower the energy.
- *All quads.* Both closed forms, their positivity and the inequality of (a) for k ≤ 5 hold at all 3,003 quads with N ≤ 14 (computed).

### Examples

Mixing on bits at two sites and the strand indicator with and without a fixed tag; loads and potentials at N = 4; the budget of 4.2 at N = 4; the loads of the initial polygon of one vertex with two legs and the empty patch; the quads 0 < 1 < 2 < 3 at N = 4 and N = 5 and the quad 0 < 1 < 3 < 5 under the length potential.

### Dependencies

4.1 uses 3.2. 4.2 uses 2.4, 3.1, 3.2, 4.1 and PlanarPricesInPositiveCharacteristic §2.3. 4.3 uses 2.2, 4.1, 4.2, NoPatchRuleByDiagonalization §3.2 and PlanarPricesInPositiveCharacteristic §2.3. 4.4 uses 1.1, 3.2, 4.1, 4.2 and PlanarPricesInPositiveCharacteristic §2.3.

## Layer 5: Approximation, straightening and the patch rule

The crossing rule resolves a fat crossing only up to two errors, so polygons are approximated, not expanded: an approximation by pieces is carried through the children of a spot with a controlled loss of precision, the energy falls by k at each level, and at the bottom the decoders of 4.2 give exact expansions. Clipping the exponents to the window of the patch rule leaves two integer remainders, which the wide decoders of 2.4(d) expand exactly; masks make the identity hold at boundary values that do not fit.

### 5.1 Precision and approximation by pieces

Prove, for reals x, y, z, an integer k and m, n ∈ ℕ:

- (a) *Calculus of closeness.* (i) If x is above k and below k + n, then x = 2^k·z with z ∈ ℤ and |z| ≤ 2^n. (ii) m-closeness is reflexive, weakens from m to every n ≤ m, and two (m + 1)-closenesses compose to an m-closeness. (iii) If x is m-close to y, and z is above −k and below k with k + n ≤ m, then zx is n-close to zy. (iv) If x_i is m-close to y_i for i in a set of at most 2^k elements and k + n ≤ m, then Σ_i x_i is n-close to Σ_i y_i. For k < 0 both hold trivially: then z = 0, and the set is empty.

Define: a polygon P with width w and s terminals has an *approximation (n, d)* when there are at most 2^d pieces P_j for s legs, with rules small at width 1000w and any exponents e_j, such that eval(x) is n-close to Σ_j 2^(e_j)·Z_(P_j)(x) for every x ∈ Msg_w^s.

Prove:

- (b) *From decoders.* If eval is decodable at depth 100w along (0, …, s − 1), P is small with constant C and 2Cw + 1 ≤ 2^d, then P has an approximation (n, d) for every n.
- (c) *Combination.* Let e_1, …, e_r be integers with |e_i| ≤ c, Q_1, …, Q_r polygons with the N, w and s of P and with approximations (m, d₂), eval_P(x) (n + 1)-close to Σ_i 2^(e_i)·eval_(Q_i)(x) for every x, r ≤ 2^(d₁), d₁ + d₂ ≤ d and c + d₁ + n + 1 ≤ m. Then P has an approximation (n, d).
- (d) *At a spot.* Let P be small with constant C with a spot at width k ≤ w (4.4), and τ_1, …, τ_r terms at width k of height B such that [α = γ and β = δ] is prec-close to Σ_i 2^(e_i)·c_(τ_i)(α, β, γ, δ) at every point. If every polygon Q with the N, w and s of P that is small with constant C + 4B + 4 and has energy(Q) + k ≤ energy(P) has an approximation (m, d₂), and r ≤ 2^(d₁), d₁ + d₂ ≤ d, 2Cw + n + 1 ≤ prec and Bk + d₁ + n + 1 ≤ m, then P has an approximation (n, d).

ArithmeticTensorPrices §3.1 proves symmetry and monotonicity of closeness and that sums of two pairs lose one unit; (ii) follows, reflexivity with g = e = 0 and composition by that sum rule applied to x + y and y + z. In the crossing rule (1.1), the condition at the labels says that the indicator is (Aw)-close to Σ_i 2^(e_i)·c_i.

Locator: OAI26lib, D/PatchStraighten.lean (Below, Above, Below.sum, Above.sum, strip, Almost, Almost.refl, Almost.mono, Almost.trans, Almost.scale, Almost.sum, Polygon.Approx, Approx.of_thin, Approx.combine, Spot.approx), where they are proved; the library calls closeness Almost. Lean: closeness as `IsClose` and approximations as `Polygon.HasApprox`.

*Needs:* 1.1, 2.4, 4.2, 4.4; ArithmeticTensorPrices §3.1; NoPatchRuleByDiagonalization §3.2.

Route:

1. (a) (i) Divide by 2^k. (ii) As above; the errors 2^(−m−1) + 2^(−m−1) = 2^(−m) add up, and the multiples of 2^(m+1) are multiples of 2^m. (iii) z times the error is below k − m ≤ −n, and z times a multiple of 2^m is above m − k ≥ n. (iv) The errors add up to at most 2^k·2^(−m) ≤ 2^(−n), and multiples of 2^m add up.
2. (b) 2.4(c) with e = 0 and n = 2Cw, as |eval| ≤ 2^(2Cw) (4.2(a)): 2Cw + 1 pieces with rules small at width 302w ≤ 1000w and an exact identity.
3. (c) Shift the exponents of the pieces of Q_i by e_i. 2^(e_i) is above −c and below c, so (iii) and (iv) give (n + 1)-closeness of Σ_i 2^(e_i)·eval_(Q_i)(x) to the shifted sum, and (ii) composes it with the hypothesis; the pieces number at most 2^(d₁)·2^(d₂).
4. (d) Take the children Q_i of the τ_i (4.4(c)), and (c) with the exponents e_i, |e_i| ≤ Bk, and c = Bk. By 4.4(b) and (c), eval_P(x) − Σ_i 2^(e_i)·eval_(Q_i)(x) = Σ_y κ(x, y)·([α = γ and β = δ] − Σ_i 2^(e_i)·c_(τ_i)), with κ an integer of absolute value at most 2^(Cw) and at most 2^(Cw) values of y: (iii) and (iv) give (prec − 2Cw)-closeness, hence (n + 1)-closeness.

Route detail: in full.

**Checks.**

- *(iii) needs k + n ≤ m.* x = 1/4 is 2-close to 0 (g = 0); z = 2 is above −1 and below 1. Then zx = 1/2 is 1-close to 0 (k + n = 2) but not 2-close: 1/2 − 4g lies outside [−1/4, 1/4] for every integer g.
- *(i).* 12 is above 2 and below 4, and 12 = 2^2·3 with |3| ≤ 2^2.
- *(b).* The pieces number 2Cw + 1 ≤ 2^d, one for each binary digit position of the values τ(ρ_i).

### 5.2 Straightening

Prove:

- (a) *Growth.* For a, b ∈ ℕ and D ≥ 1: a·w + b ≤ 2^⌊w/D⌋ for all large w. For 1 ≤ D ≤ w: w ≤ 2D·⌊w/D⌋.
- (b) *Depth lemma.* Assume CR (1.1). Let N ∈ ℕ and J ≥ 1 with N² ≤ J. For every h ∈ ℕ and all C, A, D ∈ ℕ with D ≥ 1, for all large w: every polygon P with N sites, width w and s terminals, 1 ≤ s ≤ N, small with constant C and with energy(P) < h·⌊w/J⌋, has an approximation (Aw, ⌊w/D⌋).
- (c) *Straightening.* Assume CR. For all N, C, A ∈ ℕ, for all large w, every polygon with N sites, width w and s terminals, 1 ≤ s ≤ N, small with constant C, has an approximation (Aw, w).

Locator: OAI26lib, D/PatchStraighten.lean (tendsto_div_const, eventually_exp, div_lower, depth_lemma, straighten), where they are proved. Lean: (c) is `Polygon.straighten`.

*Needs:* 1.1, 4.1, 4.2, 4.4, 5.1; Mathlib `Filter.atTop`.

Route:

1. (a) With q = ⌊w/(2D)⌋ ≥ 2aD + b for large w and w ≤ 2D(q + 1): a·w + b ≤ (2aD + b)(q + 1) ≤ q·(q + 1) < 2^q·2^q ≤ 2^⌊w/D⌋. For D ≤ w, w < D·⌊w/D⌋ + D ≤ 2D·⌊w/D⌋.
2. (b) Induction on h, for all C, A, D at once; the quantity that decreases is the energy, counted in units of k = ⌊w/J⌋. For h = 0 there is no P. Step h → h + 1: put R = (2C + A + 1)·2J; CR at (R, 2D) gives B, with terms at every large width; the hypothesis at h gives the claim for (C + 4B + 4, B + A + 2, 2D). Take w so large that CR holds at width k (k grows with w), the hypothesis at h holds at w, w ≥ J, and (2C + 100)w + 2 ≤ 2^⌊w/D⌋ by (a). Let P be as stated. If Fat_k is non-crossing: N²k ≤ Jk ≤ w and 2Cw + 100w + 2 ≤ 2^⌊w/D⌋ ≤ 2^(35w), so 4.2(b) makes eval decodable and 5.1(b) gives the approximation at d = ⌊w/D⌋, as 2Cw + 1 ≤ 2^⌊w/D⌋. Otherwise P has a spot at width k (4.4(b)); CR at width k gives r ≤ 2^⌊k/(2D)⌋ terms of height B whose identity is (Rk)-close at the four labels α, β, γ, δ; apply 5.1(d) with prec = Rk, m = (B + A + 2)w, d₁ = ⌊k/(2D)⌋ and d₂ = ⌊w/(2D)⌋. A child Q has energy(Q) + k ≤ energy(P) < (h + 1)k, so energy(Q) < hk, and the hypothesis at h applies. The inequalities: d₁ + d₂ ≤ 2⌊w/(2D)⌋ ≤ ⌊w/D⌋; 2Cw + Aw + 1 ≤ (2C + A + 1)w ≤ (2C + A + 1)·2J·k = Rk by (a), as w ≥ J; Bk + d₁ + Aw + 1 ≤ Bw + w + Aw + w.
3. (c) Take J = N² + 1, D = 1 and h = 32N⁴·2J + 1. By 4.1(e) with loads at most 32w, energy ≤ 32N⁴·w ≤ 32N⁴·2J·⌊w/J⌋ < h·⌊w/J⌋ for w ≥ J, by (a); apply (b).

Route detail: in full.

**Checks.**

- *Constants change at each level.* (C, A, D) becomes (C + 4B + 4, B + A + 2, 2D), with B depending on them, and the depth h is fixed by N before w is chosen: the threshold in w exists because the induction quantifies over C, A, D before "for all large w".
- *The depth at K = 1.* For the initial polygon of a patch with one vertex, N = 4, J = 17 and h = 32·256·34 + 1 = 278,529; at w = 17 the energy bound 32·4⁴·17 = 139,264 is below h·⌊17/17⌋.
- *Growth.* 2w + 2 ≤ 2^w holds from w = 3 on (computed), and w ≤ 2D·⌊w/D⌋ fails for D > w: at w = 2, D = 3 the right side is 0.

### 5.3 Clipping and the exact expansion

Define: a piece *meets the bounds (K, M, L, H, w)* when its exponent e has −Lw ≤ e ≤ (H + M)w, its rules are small at width 1000(K + 1)w, and they are small at width 1000w when (−L + M)w < e < Hw: the bounds of the pieces of the patch rule (NoPatchRuleByDiagonalization §3.2, from ArithmeticTensorPricesPartII §8.1).

Prove:

- (a) *Clipping.* Let x ∈ ℤ with |x| ≤ 2^b; f_i real numbers, i in a set I with #I ≤ 2^w, with f_i above e_i and below e_i + b for integers e_i; l, h, m ∈ ℕ with b + w + 2 ≤ m; and x (l + h)-close to Σ_i f_i. Then there are integers y, z with |y|, |z| ≤ 2^m and x = Σ_(−l ≤ e_i ≤ h) f_i + 2^(−l)·y + 2^h·z.
- (b) *Edge expansion.* Let 1 ≤ s ≤ 4K, τ : Msg_w^s → ℤ with |τ| ≤ 2^(Mw), and e = −Lw or e = Hw. There are Mw + 1 pieces meeting the bounds (K, M, L, H, w) with 2^e·τ(x) = Σ_i 2^(e_i)·Z_i(x) for every x.
- (c) *Exact expansion.* Let P be a polygon with width w and s terminals, 1 ≤ s ≤ 4K, small with constant K, with an approximation ((L + H)w, w), and 12000Kw + w + 2 ≤ Mw. There are at most 2^w + 2(Mw + 1) pieces meeting the bounds (K, M, L, H, w) with eval(x) = Σ_i 2^(e_i)·Z_i(x) for every x ∈ Msg_w^s.

Locator: OAI26lib, D/PatchFinish.lean (clip, edge_expansion, Polygon.Approx.exact_expansion), and D/PatchSpec.lean (Piece.Bounds), where they are proved. Lean: the bounds as `Piece.MeetsBounds`.

*Needs:* 2.2, 2.4, 4.2, 5.1; NoPatchRuleByDiagonalization §3.2; ArithmeticTensorPricesPartII §8.1.

Route:

1. (a) Split Σ_i f_i = mid + low + high by e_i in [−l, h], below −l and above h. Let u be the multiple of 2^(l+h) of the hypothesis; hi = u + high is above h, and lo = x − mid − hi is above −l. lo = (x − Σ_i f_i − u) + low is below w − l + b + 1, and hi = (x − mid) − lo is below w + h + b + 2, mid being below w + h + b; 5.1(a)(i) gives y and z with |y| ≤ 2^(w+b+1) and |z| ≤ 2^(w+b+2).
2. (b) 2.4(d) and 2.4(c) at depth 2ws with n = Mw: rules small at width 3·2ws + 2w ≤ 24Kw + 2w ≤ 1000(K + 1)w; exponents e + i with 0 ≤ i ≤ Mw, so −Lw ≤ e + i ≤ (H + M)w, and the narrow window is empty: for e = −Lw, e + i ≤ (−L + M)w, and for e = Hw, e + i ≥ Hw.
3. (c) |eval| ≤ 2^(2Kw) ≤ 2^(12000Kw) (4.2(a)). A piece P_j of the approximation has at most 3s ≤ 12K vertices with rules small at width 1000w, so |Z_(P_j)| ≤ 2^(1000w·12K) by the API of 2.2; so 2^(e_j)·Z_(P_j)(x) is above e_j and below e_j + 12000Kw. Clip at each x by (a) with b = 12000Kw, l = Lw, h = Hw and m = Mw; keep the pieces with −Lw ≤ e_j ≤ Hw, which meet the bounds, their rules being small at width 1000w; and expand y and z, as functions of x, by (b).

Route detail: in full.

**Checks.**

- *A clipping.* b = 3, w = 1, l = h = 1, m = 6: x = 5, f_1 = 4 = 2^2·1 (e_1 = 2 > h) and f_2 = 3/4 = 2^(−2)·3 (e_2 = −2 < −l); x − (f_1 + f_2) = 1/4 ≤ 2^(−2). No f_i is kept, hi = 4 = 2^1·2 and lo = 1 = 2^(−1)·2, so 5 = 2^(−1)·2 + 2^1·2 with y = z = 2.
- *The two edge expansions miss the narrow window.* At e = −Lw the exponents run over [−Lw, (−L + M)w], at e = Hw over [Hw, (H + M)w]; neither meets the open interval ((−L + M)w, Hw).
- *The constant.* 12000Kw + w + 2 ≤ (12000K + 3)w exactly when w ≥ 1 (computed for K < 20 and w < 30).

### 5.4 Masks and the step from the crossing rule to the patch rule

Define, for local rules r on V, legs leg_1, …, leg_s and w ∈ ℕ, the *mask* of r_v: it keeps the states and messages of r_v and gives weight 0 to every state that sends, at some port of v carrying a leg, a signal that does not fit in w bits.

Prove:

- (a) *Masks.* (i) A mask of a rule small at width d is small at width d. (ii) If every r_v is small at width w, the masks are r. (iii) The partition function with the masked rules is Z(x) at every x ∈ (ℕ²)^s all of whose entries fit in w bits, and 0 at every other x. (iv) Masking the rules of a piece along its own legs gives a piece, and keeps the bounds (K, M, L, H, w).
- (b) *Theorem.* CR implies the patch rule in the dyadic reading (NoPatchRuleByDiagonalization §3.2; ArithmeticTensorPricesPartII §8.1), with M = 12000K + 3 > 0 for every K: for all L, H > 2M and all large w, every port map G on a finite set V with #V ≤ K, rules small at width w and s ≥ 1 distinct stubs as legs has at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces P_j for s legs, meeting the bounds (K, M, L, H, w), with Z(x) = Σ_j 2^(e_j)·Z_(P_j)(x) in ℝ at every x ∈ (ℕ²)^s. The library states the implication, with some M > 0 and the count 2^(2w); the value of M and the count 2^w + 2(Mw + 1) are those of its proof. That proof, the route below, uses neither L, H > 2M nor that the legs are stubs, and gives (c). The threshold: w ≥ 1, 2Mw + 2 ≤ 2^w (5.2(a)), and w beyond the threshold of 5.2(c) at (N, C, A) = (4K, K, L + H).
- (c) *General form.* Assume CR. For every K, with M = 12000K + 3, for all L, H ∈ ℕ and all large w, every port map G on a finite set V with #V ≤ K, rules small at width w and s ≥ 1 distinct darts leg_1, …, leg_s as legs has at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces P_j for s legs, meeting the bounds (K, M, L, H, w), with Z(x) = Σ_j 2^(e_j)·Z_(P_j)(x) at every x ∈ (ℕ²)^s, Z being the partition function at these legs (2.2). (b) is the case of distinct stubs and L, H > 2M.
- (d) *The form of ArithmeticTensorPrices.* The two-error crossing rule of ArithmeticTensorPrices §5.1 implies the patch rule in the dyadic reading, with the constants and the count of (b).

Uses. (b) gives ArithmeticTensorPricesPartII §8.1(b), with an explicit constant: input (b) of the failure of the two-error crossing rule there, and NoPatchRuleByDiagonalization §5.2 names this part as its route. With the failure of the patch rule in the dyadic reading (NoPatchRuleByDiagonalization §5.2) it gives the failure of CR, and with the first step of the route of ArithmeticTensorPricesPartII §8.1, or with (d), the failure of the rule of ArithmeticTensorPrices §5.1, which is the statement of ArithmeticTensorPricesPartII §8.1. PlanarPricesInPositiveCharacteristic §3.2, the residue counterpart (an exact resolution modulo m gives the patch rule at m), derives it from PlanarPricesInPositiveCharacteristic §2.3, whose statements (a), (b), (c), (e) and (f) have their complete routes here (4.2–4.4 and (a)). The library's proof of that counterpart (FF/Exact.lean, in the folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices) uses, of this part, the terms and their height (1.1), the bounds of pieces (the definition that opens 5.3), the masks ((a)), the initial polygon and s ≤ 4K (4.3), the decoders of small polygons without fat crossings (4.2(b), with Layers 2 and 3 and the finish of 2.3), the spot, its child and the formula for the evaluation (4.4), the energy bound (4.1(e)) and the growth lemmas (5.2(a)); it replaces 5.1, 5.2(b)–(c) and 5.3(a)–(c) by exact expansions modulo m, with all exponents 0.

Locator: OAI26lib, D/PatchFinish.lean (Keeps, mask, mask_small, mask_id, Legal, to_bdy, partition_mask, Piece.masked, Piece.Bounds.masked, CrossingImpliesPatch.assemblyStep), D/PatchSpec.lean (Piece, Piece.Bounds, CanExpand, PatchRule, CrossingImpliesPatch), read in the default dyadic reading of D/Flavor.lean (Flavor, Working), where (a) and (b) are proved; (c) and (d) are written here, (c) by the same route. The uses: D/Final.lean (NoCrossing.assemblyStep), lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean (noCrossing) and FF/Exact.lean (Resolution, Expanded, of_thin, of_spot, depth_lemma, straighten, impossible). Lean: an expansion by pieces meeting the bounds, with the count of (b), as `ExpandsByPieces`; (b) is `crossingRule_imp_patchRule` and (c) is `crossingRule_imp_patchRule_darts`; (d), which is `crossingRule_imp_patchRule` composed with `crossingRule_iff_twoErrorCrossingRule`, is not stated there.

*Needs:* 1.1, 2.2, 4.3, 5.2, 5.3; NoPatchRuleByDiagonalization §§1.1 and 3.2; ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.3.

Route:

1. (a) (i) Weights stay in {−1, 0, 1}. (ii) Every message of a rule small at width w fits. (iii) If the entries of x fit, a legal state assignment sends x_i at leg i, so no weight changes; if x_i does not fit, every legal state assignment sends x_i at leg i, and the vertex of leg i has weight 0. (iv) Only the rules change, by (i).
2. (c), and so (b). Let G be as stated; s ≤ 4K (4.3), and 12000Kw + w + 2 ≤ Mw as w ≥ 1. 4.3 gives a polygon P with 4K sites, small with constant K, with eval = Z on Msg_w^s; 5.2(c) gives an approximation ((L + H)w, w); 5.3(c) gives at most 2^w + 2(Mw + 1) ≤ 2^(w+1) ≤ 2^(2w) pieces meeting the bounds with eval(x) = Σ_j 2^(e_j)·Z_(P_j)(x) on Msg_w^s, the middle inequality being 2Mw + 2 ≤ 2^w. Mask the pieces ((a)(iv)). By (a)(ii) Z is the partition function with masked rules, so by (a)(iii) both sides of the identity vanish at an x with an entry that does not fit, and at the other x, which are boundary values in Msg_w^s, it is the identity of 5.3(c). For (b), distinct stubs are distinct darts, and the patch rule of NoPatchRuleByDiagonalization §3.2 in the dyadic reading asks exactly this for L, H > 2M, its expansion being the identity in ℝ (NoPatchRuleByDiagonalization §1.1).
3. (d) By 1.1(a) and (b).

Route detail: in full.

**Checks.**

- *The threshold at K = 1.* M = 12003, and 2Mw + 2 ≤ 2^w holds from w = 19 on: 456,116 ≤ 524,288 at w = 19, while at w = 18, 432,110 > 262,144 (computed).
- *K = 0.* No patch on the empty set has a leg, so the rule holds vacuously, with M = 3.
- *A mask.* A rule small at width 3 may send (5, 1) at a leg; masking at width 2 gives that state weight 0, as 5 ≥ 2², keeps the rule small at width 3, and makes the partition function 0 at every value of the legs with (5, 1) at that leg (PlanarPricesInPositiveCharacteristic §2.3, Checks).
- *s ≥ 1.* A patch of one vertex with four stubs and one state of weight −1, all messages (0, 0), has closed partition function −1, while a piece for 0 legs has no vertex and partition function 1, and −1 = Σ_j 2^(e_j) has no solution: (c) needs s ≥ 1 as (b) does (NoPatchRuleByDiagonalization §3.2, Checks).

### Examples

The closeness of 1/2 to 0 at two precisions; the depth 278,529 at K = 1; the clipping of 5 against 4 + 3/4; the two edge windows; the threshold w = 19 at K = 1; the mask of (5, 1) at width 2.

### Dependencies

5.1 uses 1.1, 2.4, 4.2, 4.4, ArithmeticTensorPrices §3.1 and NoPatchRuleByDiagonalization §3.2. 5.2 uses 1.1, 4.1, 4.2, 4.4, 5.1 and Mathlib. 5.3 uses 2.2, 2.4, 4.2, 5.1, NoPatchRuleByDiagonalization §3.2 and ArithmeticTensorPricesPartII §8.1. 5.4 uses 1.1, 2.2, 4.3, 5.2, 5.3, NoPatchRuleByDiagonalization §§1.1 and 3.2, ArithmeticTensorPrices §5.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.3.

## Downstream consumers

- *ArithmeticTensorPricesPartII §8.1.* Its input (b), from the crossing rule with integer errors to the patch rule, is 5.4(b); 5.4(d) is the implication its route uses after its first step. Through §8.1 the step reaches §§8.2–9.3 there and their consumers, among them ArithmeticTensorProductFormula and, through it, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.
- *NoPatchRuleByDiagonalization §5.2* names this part as the route of that input; the failure of the crossing rule in the dyadic reading is what the planned NoPatchRuleByDiagonalizationPartX is to assemble from 1.1 (the crossing rule and its comparison) and 5.4(b).
- *PlanarPricesInPositiveCharacteristic §2.3(a), (b), (c), (e) and (f)* have their complete routes in 4.3, 4.2, 4.4 and 5.4(a); its §3.2, and through §3.3 the planar input of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields, uses the statements listed under Uses in 5.4.

## Scope and ownership

This roadmap owns:

- the crossing rule with integer errors read on labels and tables, and its equivalence with the rule of ArithmeticTensorPrices §5.1 (1.1);
- the substitution identity of signed areas that grafting uses (2.1); evaluation of networks along any list of darts, good networks, grafting with its evaluation formula, renaming and pieces from good networks (2.2); one-vertex boxes, decoders and their leaf, fork and finish (2.3); tables spanned or decodable along a list, their leaf and fork, binary expansion into pieces, wide decodability and the passage to thinness (2.4);
- signed families from a maximal dissociated set of rows and the rectangle criterion for spanning (3.1); non-crossing relations on ℕ, compatible pairs and interval trees (3.2);
- mixing spaces, locality, separability, strands, webs, tags, cut and energy bounds (4.1); polygons over mixing spaces, their spanning across compatible intervals and decoders without fat crossings (4.2); the initial polygon for legs that are any distinct darts (4.3); quads, the closed forms of the potential differences, spots and children (4.4);
- the calculus of closeness beyond ArithmeticTensorPrices §3.1, approximations of polygons by pieces, their combination and the approximation at a spot (5.1); the growth lemmas, the depth lemma and straightening (5.2); clipping, edge expansions and the exact expansion (5.3); masks keeping the bounds of pieces, the step from the crossing rule to the patch rule with M = 12000K + 3, its form for legs that are darts and any L, H, and its form for the rule of ArithmeticTensorPrices (5.4).

The substitution 2.1 is the one identity of signed areas that this roadmap states, derived from the concatenation identity of NoPatchRuleByDiagonalizationPartII §1.1, which owns the calculus of signed areas of lists; the graft of 2.2 is the join of NoPatchRuleByDiagonalizationPartII §1.3 along the involution exchanging p and q, and its reading as two discs glued along one boundary stub of each is the Comparison of 2.2, through the disc criterion of NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6.

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization §§1.1, 2.1 and 3.2: the dyadic reading and expansions; port maps, connectedness, flows exposed on a list, the area identity and boundary sums; local rules, smallness, partition functions at distinct stubs, patches, pieces and the patch rule; §5.2: the failure of the patch rule, with the assembly of the inputs of the diagonal argument.
- NoPatchRuleByDiagonalizationPartII §§1.1–1.3, 2.3 and 2.6: the calculus of signed areas of lists, with its concatenation identity and the insertion and deletion of zero vectors; flows with boundary a list, their vanishing at stubs off the list and their boundary sums; renaming and joins of port maps, the connectedness of joins and the additivity of total areas; the disc criterion in counts and as a disc with a boundary.
- ArithmeticTensorPrices §§3.1 and 5.1: P-closeness with its symmetry, monotonicity and sum rule; square terms, terms of height C and the two-error crossing rule.
- ArithmeticTensorPricesPartII §8.1: the patch rule in the dyadic reading with the bounds of its pieces, its input (b) as a statement, the first step of its route and its statement, the failure of the two-error crossing rule.
- PlanarPricesInPositiveCharacteristic §2.3: polygons, smallness, load, energy, fat strands, spots and their kernels, pieces and thinness; its statements (a), (b), (c), (e) and (f), stated there for its polygons and patches with outlines of their routes, are instances of targets above that this roadmap states over mixing spaces and for legs that are any distinct darts, with their routes: (a) of 4.3, (b) of 4.1(e), (c) of 4.2(b), (e) of 4.4(b)–(c) and (f) of 5.4(a)(i)–(iii); §§3.1 and 3.2: exact resolutions modulo m and the residue step, compared in 5.4.
- BooleanCircuitsAndBitArithmetic §4.4: signed digits.
- AlmostPeriodicityAndBohrSets §5.6: the size of a dissociated set, 2^#Δ ≤ #F for a finite dissociated set whose subset products lie in a finite set F; §5.3: Chang's lemma, compared in 3.1.
- SymbolicMethodAndCombinatorialClasses §6.6: the splitting of a pair of integers that crosses no member of a set of pairwise non-crossing pairs, and the triangles of a triangulation; §6.1: diagonals of the convex polygon, their crossing and triangulations.
- Mathlib: dissociated sets, their spans and the span of a maximal dissociated subset.

Not in this roadmap: the residue form of the step (PlanarPricesInPositiveCharacteristic §3.2), the assembly of the inputs of the diagonal argument (NoPatchRuleByDiagonalization §§5.1 and 5.2), and the failure of the crossing rule, which is the statement of ArithmeticTensorPricesPartII §8.1. Not proved and not used: a drawing of a disc, or any surface; "disc" means the area identity throughout.

## Exact supplier contracts

### From Mathlib

- `AddDissociated` and `Finset.addSpan` (`Mathlib/Combinatorics/Additive/Dissociation.lean`), the additive forms of `MulDissociated` (distinct finite subsets have distinct products) and of `Finset.mulSpan` (products with exponents in {−1, 0, 1}): 3.1.
- `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated` (same file): in a finite abelian group with decidable equality, if every dissociated subset of s has at most d elements, some subset of s with at most d elements spans s (3.1(a)).
- `ZMod` (`Mathlib/Data/ZMod/Defs.lean`): the rows of 3.1(b) modulo 2^(b+d+2).
- `Filter.atTop` (`Mathlib/Order/Filter/AtTopBot/Defs.lean`): "for all large w" (1.1, 5.2, 5.4).
- `Finset.sum` and `Finset.prod` over finite types: evaluations, partition functions and weights (2.2, 4.2).
- `GaussianInt` and `GaussianInt.toComplex` (`Mathlib/NumberTheory/Zsqrtd/GaussianInt.lean`): the Gaussian integers of P-closeness, restated as `IsPClose` (1.1).
- `Relation.ReflTransGen`: the chains of vertices of connectedness, restated as `PortMap.Connected` (2.2).

### From Tau Ceti

- `TauCeti.NestedOrDisjoint` (`TauCeti/Order/NestedOrDisjoint.lean`): two elements nested or disjoint; laminar families, for the comparison of 3.2 only. Tau Ceti has no networks, decoders, mixing spaces, webs or crossing rule at the pin.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.1: the dyadic reading and its expansion, x = Σ_j 2^(e_j)·v_j in ℝ (5.4).
- §2.1: port maps on finite sets, connectedness, flows exposed on any list of darts with values in ℚ², total areas, the area identity Disk(G, l), and the boundary sums (a) along distinct stubs (2.2, 2.3, 4.3).
- §3.2: local rules with integer weights and their smallness at a width, partition functions at distinct stubs, patches, pieces for s legs with exponents, and the patch rule PR_φ with the bounds of its pieces (2.2, 2.3, 4.3, 5.1, 5.3, 5.4).
- §5.2: the failure of the patch rule and the pointer to this part, for the uses in 5.4 only.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §1.1: the signed area of lists of vectors in ℚ², its concatenation identity (a) and the insertion and deletion of zero vectors (c) (Conventions, 2.1, 2.3).
- §1.2: flows with boundary a list, their vanishing at the stubs off the list (a) and their boundary sums along a duplicate-free list of stubs on a finite set (b), for values in ℚ² (2.2, 2.3).
- §1.3: renaming port maps along a bijection, with connectedness and the area identity carried along it; joins of port maps along stubs, connected when the pieces are connected and nonempty and the indices are joined (b), with total areas adding over the pieces (c) (Conventions, 2.2).
- §§2.3 and 2.6: for a connected port map on a finite set with distinct boundary stubs, the area identity as the count #V − E + F₀ = 1 with the stubs in order on one face cycle (§2.3(c)), and as a disc with a boundary (§2.6(c)), for the Comparison of 2.2 only.

### From TauCetiRoadmap.ArithmeticTensorPrices

- §3.1: P-closeness of complex numbers, its symmetry, monotonicity and the loss of one unit under sums of two pairs, and real parts for real numbers (Conventions, 1.1, 5.1).
- §5.1: square terms of widths (u, v) as contractions of four tables, their load, terms of height C at width w, the two-error crossing rule, and its Check that the clause D = 1 holds (1.1, 4.4, 5.4(d)).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: the bounds of the pieces of the patch rule, the patch rule in the dyadic reading, its input (b) as a statement and the first step of its route (5.3, 5.4).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.3: polygons, their smallness, load, energy, fat strands, spots, pieces and thinness at depth d, and the statements (a), (b), (c), (e) and (f), of which 4.2–4.4 and 5.4(a) are the complete routes (2.4(e), 4.2, 4.3, 4.4, 5.4).
- §§3.1 and 3.2: exact resolutions modulo m and the residue step, for the comparison in 5.4 only.

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §4.4(i): every z with |z| ≤ 2^m is Σ_(j≤m) d_j·2^j with d_j ∈ {0, 1} for j < m and d_m = ⌊z/2^m⌋ ∈ {−1, 0, 1} (2.4(b)).

### From TauCetiRoadmap.AlmostPeriodicityAndBohrSets

- §5.3: Chang's lemma and its use of the span of a maximal dissociated subset, for the comparison in 3.1 only.
- §5.6 (the size of a dissociated set): if Δ is a finite dissociated subset of a commutative group (Mathlib `MulDissociated`) and F a finite set containing the product of every subset of Δ, then 2^#Δ ≤ #F; in particular, in additive notation, a dissociated subset of a finite abelian group G has 2^#Δ ≤ #G (3.1(a), (b)).

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

- §6.6 (a triangle on every pair that crosses no member of a non-crossing set): pairs (a, b) and (i, j) of integers with a < b and i < j cross when a < i < b < j or i < a < j < b; if D is a set of such pairs no two of which cross, and a + 2 ≤ b are integers such that (a, b) crosses no member of D, then some m with a < m < b has neither (a, m) nor (m, b) crossing a member of D (3.2(a)).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder NumberTheory/Transcendence/Tensor/Diagonal named per section: PatchCrossing, PatchNetwork, DiskBasic, PatchDecoder, PatchCut, PatchPolygon, PatchInitial, PatchUncross, PatchStraighten, PatchFinish, PatchSpec, PatchLocal, Flavor and Final; for the uses of 5.4, NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean and AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean.
