# Roadmap: no patch rule by diagonalization

**Summary.** The end goals this roadmap serves are statements made given named inputs: the two that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make, that for smooth projective schemes of dimension at most 2 over finite fields the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1), and that for abelian varieties over global function fields Ш is finite and the rank and leading-coefficient formula holds; and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The failure of the patch rule reaches the first two modulo a prime, through the planar input of PlanarPricesInPositiveCharacteristic, and the others in the dyadic reading, through ArithmeticTensorProductFormula.

This roadmap is the first of ten parts planned to write out the diagonal argument by which the patch rule fails. The patch rule says that every small patch of local rules on a map with four ports at each vertex is a short combination of disc-shaped pieces. It is read in a *reading* φ: the dyadic reading weights a term of exponent e by 2^e and measures nearness modulo 2; the reading modulo an integer m ≥ 2 keeps only the terms of exponent 0 and measures nearness modulo m. One fast host on the hypercube of processors exceeds every small fast soup by exactly 1 at some input, while two phases of compression, available if the patch rule holds, bring every fast host within 1/4 of a small fast soup, and that soup within 1/4 of a smaller one.

The headline theorems, for every reading φ, followed by two lemmas of the formats on which the argument runs:

- *Every reading.* The patch rule fails in the dyadic reading and modulo every m ≥ 2; the proof rests on the inputs that ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic state for the two readings.
- *The diagonal.* The host diagonal, phase A and phase B cannot all hold in φ. Hence the patch rule fails in φ as soon as the four inputs of the argument hold in φ, with the classes on open lifts, sparse minors, panel certificates and separators that two of them take as hypotheses.
- *Pins.* If at an input the pin counts of a host are those of a soup, plus 1 at pin 0, the value of the host is 1 plus the value of the soup, in both readings at once.
- *Sockets.* Records carrying an ordered pair of keys at each of four ports, placed at the vertices of a finite set, are realised by some map exactly when the multiset of their pairs is unchanged by reversing every pair, and by at most one map when distinct darts carry distinct pairs.

ArithmeticTensorPricesPartII supplies the objects of the argument in the dyadic reading and the dyadic inputs; PlanarPricesInPositiveCharacteristic supplies the reading modulo m, tests, limitation and sparseness on port maps, the seven classes, the inputs modulo m and the failure modulo m. PlanarMaps and LaplacianSpectraAndSpanningTrees are comparisons. The later parts of this roadmap, planned as roadmaps of their own, are to write the routes of the classes and the inputs.

Below, Layer 1 holds the readings, nearness, scales and the bit language; Layer 2 flows, the area identity and cuts on port maps; Layer 3 values in a reading: soups and hosts, local rules and the patch rule, sockets, kits and decks, slabs and compression, and looms; Layer 4 the classes and the four inputs as named statements; Layer 5 the diagonal and the failure of the patch rule.

## Conventions

- **Readings.** A reading φ is either dyadic or, for an integer m ≥ 2, modulo m (1.1). Exactly three definitions depend on it: the exponent weight ω_φ, the modulus μ_φ and expansion. Witness: ω_φ(−1) is 1/2 in the dyadic reading and 0 modulo 2, while μ_φ = 2 in both, so the reading modulo 2 is not the dyadic one.
- **Inherited objects.** Scales, B(i) = 2^(iT), L = B(10⁶), N = 2^L, n = B(10^1000), D = N², processors, inputs and neighbours; derivability, two's complement digits, presentations and fast presentations; hosts, wirings and fast hosts; soups, validity, group sparsity, smallness and fastness of types A and B; maps with four darts at the ports 0, 1, 2, 3 of each vertex, an involution and its stubs, connectedness and the area identity ("disk") along a list of distinct stubs; the bounds of the patch rule; compressions: these are those of ArithmeticTensorPricesPartII §8.1. Local rules, their smallness at a width, partition functions at legs, patches and pieces (3.2), kits, configurations, costs and cost gates (3.3, 3.4) and slabs with their values (3.4) are taken on wider carriers than there: a local rule has integer weights, the bound |weight| ≤ 1 being part of smallness; kits and cost gates, and the decks of 3.3, are over any set Δ, which a compression takes finite; a slab carries such rules. Those of ArithmeticTensorPricesPartII §8.1 are the instances with weights in {−1, 0, 1} and finite Δ. Environments and tests, limited maps, partitions into connected blocks, arcs, sparseness up to k (written k-sparse), the crossing number (the cut size) and amounts at grades are those of PlanarPricesInPositiveCharacteristic §2.2. Cuts are defined in 2.3 for names and keys in any set, neither injective, and for all a, K ∈ ℕ; for distinct names and K ≥ 1 they are those of PlanarPricesInPositiveCharacteristic §2.2. Flows exposed on a list, with values in ℚ or ℚ², disks and open lifts are defined in 2.1 along every list of darts, a dart occurring more than once or not being a stub allowed; along a list of distinct stubs the flows with values in ℚ², the disks and the open lifts are those of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. Panels with b terminals are defined in 2.1 for every b ∈ ℕ; for b ≥ 1 they are those of PlanarPricesInPositiveCharacteristic §2.2. Pieces for s legs with small rules are those of PlanarPricesInPositiveCharacteristic §2.3. The partner of a dart is its image under the involution.
- **Notation.** [P] is 1 if P holds and 0 otherwise; #X is the number of elements of X; logarithms are to base 2; err(n) = 2^(−n) for n ∈ ℕ; peak = 10^1000 and gap = 10^900, so that gap/10 = 10^899; "for all large w" means for all w beyond some w₀ (Mathlib `Filter.atTop`). Vertex sets of maps are finite. A bit on a set Σ is a function Σ → {0, 1}.
- **Areas.** For vectors p_1, …, p_r in ℚ², wedge(x, y) = x₁y₂ − x₂y₁ and area(p) = Σ_(i<j) wedge(p_i, p_j), which is twice the signed area of the closed polygon with these edge vectors when they sum to 0. Witness: the edge vectors (1, 0), (0, 1), (−1, 0), (0, −1) of the positively oriented unit square have area 2. ArithmeticTensorPricesPartII §8.1 speaks of signed areas; every area identity below is homogeneous, so the factor 2 changes nothing (as PlanarPricesInPositiveCharacteristic §2.2 notes).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (the folder D) or lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices (the folder FF). Its flavour is the reading, given as a parameter and selected by a class whose default instance is dyadic; its cash, modulus and Expands are ω_φ, μ_φ and expansion. The definitions of D that carry values or nearness take the flavour as a parameter; the scales, port maps, local rules and kits beneath them do not. So each statement below is one declaration there for both readings. The library is machine-written and unrefereed; it is read as text, cited by file and declaration at that commit, and nothing here rests on a step that is not written here or in a cited section.
- **Routes and named statements.** Each section with a route has a line "Route detail": "in full" means that every step is written here from Mathlib, the cited sections and earlier sections. A *named statement* (Layer 4) is a proposition defined here with an exact statement; its proof is not given in this part, and the later part of this roadmap planned to write its route is named with it. Its instances in the two readings are statements of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.2 and 2.4, which state them with locators and outlines. A statement whose route uses named statements says "given" them and holds as far as they do. Parts II–X are planned roadmaps of their own that continue this one, and "Part N" names the part planned to write a route; the outlines of the routes of the classes and the inputs are those that PlanarPricesInPositiveCharacteristic §§2.2 and 2.4 give, and the library proves each class and each input once for both readings (4.1, 4.3). No statement here presupposes them, since each class is one of the supplier statements just cited and each input follows from them in each reading (4.1, 4.3(a)), and holds as far as they do.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib, in the namespace of this roadmap and with the reading as a parameter, the failure of the patch rule in every reading (5.2), the diagonal (5.1(a)) and the existence half of the socket theorem (3.3(a)(i)), with the definitions these need; the objects of ArithmeticTensorPricesPartII §8.1 that they use (scales, derivability, presentations, soups, hosts, their smallness and fastness) are restated there as ArithmeticTensorPricesPartII §8.1 defines them, since a roadmap file imports no other. Each section below names its declarations in a sentence "Lean: …". The regrouping by pins (3.1(a)) and the uniqueness half of the socket theorem (3.3(a)(ii)) are not stated there: the first regroups a finite sum, and the second follows at once from the distinctness of the sockets. The conditional failure 5.1(b) is not stated there: given 5.1(a) it is the composition of the four inputs of 4.3, and stating them needs the seven classes of 4.1 and the compression property of 3.4 as well, which no statement of the file uses.

## Layer 1: Readings, nearness, scales and the bit language

This layer fixes the three definitions in which the readings differ, the nearness through which every comparison of values is made, the existence of arbitrarily large scales, and the names of the bit-level formats on which fastness rests.

### 1.1 Readings and expansions

Define a *reading* φ as either the dyadic reading or, for an integer m ≥ 2, the reading modulo m. A reading fixes three definitions:

- the *exponent weight* ω_φ(e) for e ∈ ℤ: ω_φ(e) = 2^e in the dyadic reading and ω_φ(e) = [e = 0] modulo m;
- the *modulus* μ_φ: 2 in the dyadic reading and m modulo m;
- *expansion*: for x ∈ ℤ and integers e_j, v_j indexed by a finite set J, x *expands as* (e_j, v_j)_(j∈J) in the dyadic reading when x = Σ_j 2^(e_j)·v_j in ℝ, and modulo m when e_j = 0 for every j and x ≡ Σ_j v_j modulo m (in Mathlib `ZMod` m).

Locator: OAI26lib, D/Flavor.lean (Flavor, Working, cash, modulus, Expands). Lean: `Reading`, with `Reading.weight`, `Reading.modulus` and `Reading.Expands`.

Prove the following API.

- ω_φ(0) = 1, ω_φ(e) ≥ 0 and μ_φ ≥ 2 in every reading.
- In the dyadic reading ω_φ(a + b) = ω_φ(a)·ω_φ(b); modulo m, ω_φ(a)·ω_φ(b) = [a = 0]·[b = 0] ≤ ω_φ(a + b), with strict inequality at a = 1, b = −1.
- In every reading x expands as the one-term family (0, x); if x expands as (e_j, v_j)_(j∈J) and y as (f_k, w_k)_(k∈K), then x + y expands as the family indexed by the disjoint union of J and K; modulo m, whether x expands as (e_j, v_j)_j depends on x and the v_j only through their residues modulo m.

Where the readings act. Among the definitions below, the reading enters exactly through ω_φ, μ_φ and expansion, and exactly in: the values of soups and hosts (3.1), the patch rule (3.2), the coefficients of cost gates, bundle values and the compression property (3.4), the values of looms (3.5), and every nearness (1.2). The intermediate values of Parts VIII–X of this roadmap carry it in the same way, through ω_φ, and Part VIII also through expansions, where it applies the patch rule. Modulo m, ω_φ keeps only the terms of exponent 0. Scales, the bit language, maps, certificates, the table of the diagonal host and every bound are the same in both readings. Apart from the facts ω_φ(0) = 1 and μ_φ ≥ 2, the library splits by the reading in exactly two proofs of D, both in the step from the patch rule to compression (Part VIII): a product of expansions (dyadic: tails are clipped with an error; modulo m: exact, the clipping being vacuous at exponent 0 and both sides vanishing below it; OAI26lib, D/Clip.lean), and the one-term expansion of a part kept unchanged (OAI26lib, D/GrammarExpand.lean). The crossing rule, the step from it to the patch rule and the failure of the crossing rule are dyadic statements (ArithmeticTensorPricesPartII §8.1); modulo m their place is taken by the exact resolutions of PlanarPricesInPositiveCharacteristic Layer 3.

*Needs:* Mathlib `ZMod`.

Route detail: in full; each item is an evaluation of the definitions.

**Checks.**

- *The empty family.* x expands as the empty family exactly when x = 0 in the dyadic reading, and exactly when m divides x modulo m.
- *Modulo 2 is not dyadic.* 3 expands as ((1, 1), (0, 1)) in the dyadic reading, since 2·1 + 1·1 = 3, and not modulo 2, where an exponent is 1; 3 expands as the one-term family (0, 1) modulo 2, since 3 ≡ 1, and not in the dyadic reading, since 1 ≠ 3.
- *A plausible wrong residue weight.* Reading ω_φ modulo m as the constant 1 would make the residue values sums over all exponents; the definition keeps exponent 0 only, as the host Check of 3.1 shows by a computed value.

### 1.2 Nearness in a reading

Define, for reals ε, u and u′: u is *ε-near* u′ in reading φ when |u − u′ − μ_φ·z| ≤ ε for some z ∈ ℤ. In the dyadic reading this is ε-nearness modulo 2 of ArithmeticTensorPricesPartII §8.1, and modulo m it is that of PlanarPricesInPositiveCharacteristic §2.1(iv), whose API states (b)(i) below in that reading. Locator: OAI26lib, D/Near.lean (Near, err). Lean: `Reading.Near`.

Prove:

- (a) *The circle.* u is ε-near u′ in φ if and only if the class of u − u′ in the circle group ℝ/μ_φℤ, the normed group Mathlib `AddCircle` μ_φ, has norm at most ε.
- (b) *Calculus.* (i) If u is ε-near u′ and u′ is δ-near u″, then u is (ε + δ)-near u″. (ii) If u_i is err(n)-near u′_i for every i in a finite set of at most 2^k elements and k + l ≤ n, then Σ_i u_i is err(l)-near Σ_i u′_i. (iii) If u is err(a)-near u′, u′ is err(b)-near u″, c < a and c < b, then u is err(c)-near u″. (iv) If u is ε-near u′ and u = 1 + u′, then ε ≥ 1.

API: nearness is symmetric in u and u′, monotone in ε, and u is 0-near u; no two reals are ε-near for ε < 0; if u_i is ε_i-near u′_i for i in a finite set, Σ_i u_i is (Σ_i ε_i)-near Σ_i u′_i.

Locator: OAI26lib, D/Near.lean (Near.symm, Near.mono, Near.sum, Near.trans, Near.sum_budget, Near.trans_budget, Near.diag).

*Needs:* 1.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1; Mathlib `AddCircle`, `AddCircle.norm_eq`, `round_le`, `norm_add_le`.

Route: (a) By `AddCircle.norm_eq`, the class of x has norm |x − round(x/μ_φ)·μ_φ|, so a norm at most ε gives z = round(x/μ_φ); conversely, for every integer z, |x/μ_φ − round(x/μ_φ)| ≤ |x/μ_φ − z| (`round_le`), and multiplying by μ_φ > 0 bounds the norm by |x − μ_φ·z|. (b)(i) Add the two integers: |u − u″ − μ_φ(z + z′)| ≤ |u − u′ − μ_φz| + |u′ − u″ − μ_φz′|; in the circle this is `norm_add_le`. (ii) The errors add up to at most 2^k·2^(−n) ≤ 2^(−l). (iii) (i) with 2^(−a) + 2^(−b) ≤ 2·2^(−c−1) = 2^(−c). (iv) ε ≥ |1 − μ_φ·z| for an integer z, and |1 − μ_φ·z| ≥ 1 since μ_φ ≥ 2: 1 − μ_φ·z ≥ 1 if z ≤ 0, and μ_φ·z − 1 ≥ 1 if z ≥ 1. In the circle, (iv) says that the class of 1 has norm at least 1.

Route detail: in full.

**Checks.**

- *m = 1 is excluded.* Modulo 1 every real is 1/2-near 0, its distance to ℤ being at most 1/2, and 1 is 0-near 0, since |1 − 0 − 1·1| = 0: (iv) fails at modulus 1.
- *(iv) is sharp.* With z = 0, 1 + u′ is 1-near u′ in every reading; modulo 2 also z = 1 gives |1 − 2| = 1.
- *The circle.* Modulo 3 and u − u′ = 2.6, the class of 2.6 has norm |2.6 − 3| = 0.4: u is 0.4-near u′ (with z = 1) and not 0.3-near.
- *(iii) needs c < a.* At modulus 2, 0 is 1/2-near 1/2 and 1/2 is 1/2-near 1, but 0 is not 1/2-near 1, since |−1 − 2z| ≥ 1: the conclusion fails at a = b = c = 1. At a = b = c + 1 the bound 2^(−c−1) + 2^(−c−1) = 2^(−c) is attained.
- *(ii) needs the count.* Modulo 4, 1 is 1-near 0, but the sum of two such terms, 2, is not 1-near 0, since |2 − 4z| ≥ 2: two terms exceed the count 2^0 allowed at k = 0, n = l = 0.

### 1.3 Scales

Scales are those of ArithmeticTensorPricesPartII §8.1: natural numbers f, T with 10^5000 ≤ f < T and T^f < 2^T, with B(i) = 2^(iT), L = B(10⁶), N = 2^L, n = B(peak) and D = N². A processor is a word p ∈ {0, 1}^L, an input x assigns a bit x(p) to every processor, and the neighbour of p across j < L differs from p exactly at the coordinate j.

Prove: for every t ∈ ℕ there is a scale with T ≥ t. Locator: OAI26lib, D/Scale.lean (Scale, Scale.exists_large). Lean, restating the scales of ArithmeticTensorPricesPartII §8.1: `Scale`, with `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input` and `Scale.neighbour`.

*Needs:* ArithmeticTensorPricesPartII §8.1.

Route: take f = 10^5000, an integer u ≥ max(t, 2f) and T = 2^(2u). Then t ≤ u < T and f < T, and T^f = 2^(2uf) < 2^T because 2uf ≤ u² < 2^(2u).

Route detail: in full.

**Checks.**

- *Size.* At every scale B(1) = 2^T and T > 10^5000.
- *A non-scale.* f = 10^5000 and T = f + 1 is not a scale: T^f ≥ 2^(f·log₂(10^5000)) and log₂(10^5000) > 16000, while 2^T = 2^(10^5000 + 1).
- *The construction at t = 0.* u = 2·10^5000 and T = 2^(4·10^5000) give T^f = 2^(4·10^10000), and 4·10^10000 < 2^(4·10^5000) = T.
- *Neighbours.* The neighbour across j of the neighbour across j of p is p, so the hypercube relation is symmetric.

### 1.4 The bit language

Fix a set Σ of situations. Derivability of a set E of bits from a set A of bits with width w and cost k, the reading of an integer-valued function by its two's complement digits (Batteries' `Int.testBit`, through Mathlib), presentations of finite sets and their fastness are those of ArithmeticTensorPricesPartII §8.1. In other words, a derivation is a Boolean circuit with at most k gates, each an arbitrary Boolean function of at most max(4, w) arguments taken among the bits of A, the two constants and earlier gates, and every bit of E is a bit of A, a constant or a gate, all read as functions on Σ: derivability with width w and cost k is circuit size at most k over the basis of all Boolean functions of at most max(4, w) arguments, relative to A. One derivation serves all of E; a single bit, a predicate (by its indicator) or an integer-valued function (each digit by its own derivation) is derivable when the corresponding bits are.

Define:

- *Presentation bits.* For a presentation Y → {0, 1}^I, the presentation bits are its I coordinates read as bits on Y, and its length is #I.
- *Easy functions.* g : Σ → Y is easy with width w and cost k from A when every presentation bit composed with g is derivable with width w and cost k from A.
- *Emissions.* For a presentation of a set C, q : Σ → ℤ^C is emitted with width w and cost k from A when there are at most k slots, each with a destination Σ → C that is easy and an amount Σ → ℤ of absolute value at most 2^k that is derivable, both with width w and cost k from A, such that q(σ) is the sum over the slots of the amount at σ placed at the destination of σ.
- *Standard presentations.* A word in {0, 1}^I by itself; a bit by one coordinate; {0, …, M − 1} by its ⌈log₂ M⌉ binary digits (Mathlib `Nat.clog` 2 M of them); products and finite families by juxtaposition of the index sets.

In ArithmeticTensorPricesPartII §8.1, the clause of fastness of a soup on keys says that the key of a row is easy from the presentation bits of the row, and the clause on charges says that the charges of a row, and of a processor with its bit, are emitted in this sense.

Prove (monotonicity): derivability, easiness, emission and fastness of a presentation with width w and cost k from A persist for every width w′ ≥ w, cost k′ ≥ k and set A′ ⊇ A. The bits of A and the two constants are derivable at cost 0, and the zero charge is emitted at cost 0, with no slots. The word presentation of {0, 1}^I is fast with every width and every cost k ≥ #I: its image is everything and its indicator the constant 1.

Locator: OAI26lib, D/DSL.lean (Makes, Makes.weaken, Bit, Test, Digits, Codec, Codec.Easy, Codec.Fast, Codec.word, Codec.bool, Codec.fin, Codec.prod, Codec.pi) and D/SoupFast.lean (Codec.Emissions, Codec.Emits). The calculus of these formats (composition of derivations, arithmetic and comparison of amounts, sorting) is planned for Part IV of this roadmap. Lean, restating derivability and presentations of ArithmeticTensorPricesPartII §8.1: `Derivable`, `IntDerivable` (each digit by its own derivation), `Presentation` with `Presentation.bitSet` (the presentation bits) and `Presentation.Fast`; easy functions and emissions are `Presentation.Easy` and `Presentation.Emits`.

*Needs:* ArithmeticTensorPricesPartII §8.1; Mathlib `Nat.clog`, `Int.testBit`.

Route detail: in full; a derivation from A at cost k is one from every A′ ⊇ A, its steps take at most max(4, w) ≤ max(4, w′) arguments, and at most k ≤ k′ steps are used; the bound 2^k ≤ 2^(k′) on amounts and #I ≤ k ≤ k′ on lengths persist.

**Checks.**

- *Binary digits.* {0, …, 4} is presented by ⌈log₂ 5⌉ = 3 digits b₂b₁b₀; its image is the five words of value below 5, whose indicator ¬(b₂ ∧ (b₁ ∨ b₀)) is one Boolean function of 3 ≤ 4 bits, so the presentation is fast with every width and every cost k ≥ 3. With ⌊log₂ 5⌋ = 2 digits the map would not be injective.
- *Degenerate.* The one-point set {0} has the presentation of length `Nat.clog` 2 1 = 0.
- *Two's complement.* The constant −1 has every digit 1 and is derivable at cost 0 from the constants; a sign-and-magnitude reading would give it a sign digit and a single digit 1.

### Examples

ω_φ(−1) = 1/2 against 0 modulo 2; nearness modulo 3 at 2.6; nearness modulo 4 of a sum of two terms; the scale at t = 0; the binary presentation of {0, …, 4}.

### Dependencies

1.1 uses Mathlib. 1.2 uses 1.1, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.1 and Mathlib. 1.3 uses ArithmeticTensorPricesPartII §8.1. 1.4 uses ArithmeticTensorPricesPartII §8.1 and Mathlib.

## Layer 2: Port maps

The maps of the argument are port maps: an involution of the darts V × {0, 1, 2, 3} of a finite set V, a dart it fixes being a stub. Their vocabulary is that of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2, except flows, disks and open lifts along an arbitrary list of darts, which 2.1 defines, and cuts for names that need not be distinct and for every block size, which 2.3 defines. A port map is connected when any two of its vertices are joined by a chain of vertices, each holding a dart whose partner lies at the next; so the empty map is connected (OAI26lib, D/Map.lean, Map.Preconn). For U ⊆ V the induced map on U keeps the partners lying in U and makes stubs of the darts whose partner leaves U; a map π : V → I is a partition into connected blocks when every fibre induces a connected map; for a finite set s of blocks, an arc is an ordered pair of distinct blocks of s such that some dart lies in the first and its partner in the second. This layer defines flows, disks and open lifts along any list of darts, proves the facts of the area identity used as degenerate cases below, compares port maps with combinatorial maps and sparse partitions with minors, and defines cuts.

### 2.1 Flows and the area identity

Let G be a port map on a finite set V and b a list of darts of G, in which a dart may occur more than once and need not be a stub. For A = ℚ or A = ℚ², define a *flow exposed on b with values in A*: a function u from the darts to A with Σ_i u(v, i) = 0 at every vertex v and u(d′) = −u(d) for every dart d that does not occur in b, d′ being the partner of d (so u vanishes at the stubs that do not occur in b). For a flow u with values in ℚ², its *total area* is Σ_(v∈V) area(u(v, 0), u(v, 1), u(v, 2), u(v, 3)), and u(b) is the list of its values along b. G is a *disk along b* when every flow u exposed on b with values in ℚ² has total area area(u(b)); "disk" names this identity, and no surface is defined. G *lifts openly along b* when every list l of vectors in ℚ², of the length of b and with sum 0, is u(b) for some flow u exposed on b with values in ℚ² whose total area is area(l). When b is a list of distinct stubs, the flows with values in ℚ² exposed on b, the disks along b and the open lifts along b are those of ArithmeticTensorPricesPartII §8.1 (its area identity) and of PlanarPricesInPositiveCharacteristic §2.2, whose areas are half of those here (Conventions, "Areas").

Define, for b ∈ ℕ, a *panel with b terminals*: a port map G on a finite set V with a map terminal : V → {none, 0, …, b − 1} such that G is connected, each i < b is the terminal of exactly one vertex r_i, the dart (r_i, 0) is a stub, and G is a disk along the list (r_0, 0), …, (r_(b−1), 0). For b ≥ 1 these are the panels of PlanarPricesInPositiveCharacteristic §2.2, which asks b ≥ 1; a panel with no terminal is a connected map that is a disk along the empty list. Kits (3.3) and panel certificates (4.1) have b ≥ 1.

Prove, for a port map G on a finite set V:

- (a) *Boundary sums.* If b is a list of distinct stubs and u is a flow exposed on b, with values in ℚ or ℚ², then Σ_(d∈b) u(d) = 0, so, for values in ℚ², area(u(b)) is twice the signed area of a closed polygon.
- (b) *One vertex.* A single vertex whose four darts are stubs is a disk along its four darts in port order: a flow exposed on them is any four vectors with sum 0, and both sides of the identity are their area. It is not a disk along every order of them.
- (c) *The empty map.* The map on the empty set is connected, a disk along the empty list and k-sparse for every k.
- (d) *Coordinates.* For every list b of darts, the flows exposed on b with values in ℚ, and those with values in ℚ², form ℚ-vector spaces, and a function u from the darts to ℚ² is a flow exposed on b exactly when both of its coordinates are flows exposed on b with values in ℚ. In particular the first coordinates of the flows exposed on the empty list with values in ℚ², on which limitation by k is tested (PlanarPricesInPositiveCharacteristic §2.2), are exactly the flows exposed on the empty list with values in ℚ.

Locator: OAI26lib, D/Map.lean (Map, Env, Map.env, Map.Preconn, Map.induce, Map.Part), D/Disk.lean (wedge, area, totalArea, Flow, Disk, OpenLift, Limited, Panel) and D/SeparatorSpec.lean (Map.arcs, Map.Sparse, Map.cross). Lean: `PortMap` with `PortMap.Connected`; flows with values in ℚ² as `PortMap.IsFlow`, with `wedge`, `area` and `totalArea`; disks as `PortMap.IsDisk`.

*Needs:* ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: (a) Sum u over all darts: the sum at each vertex is 0. A stub outside b satisfies u(d) = −u(d), so u(d) = 0; the other darts outside b come in pairs d, d′ with u(d′) = −u(d), since a dart of b is a stub and is paired with no other dart. What is left is Σ_(d∈b) u(d). (b) The four darts are exposed, so the only condition is the vertex sum; the total area is area(u(v, 0), …, u(v, 3)), which is the right side. (c) The empty map has no pair of vertices to join, no flow condition and no dart, so every partition has no arc. (d) Both conditions on a flow are linear and are read coordinate by coordinate; a flow u with values in ℚ is the first coordinate of the flow (u, 0) with values in ℚ².

Route detail: in full.

**Checks.**

- *Port order matters.* At the vertex of (b) take u(v, 0), …, u(v, 3) = (1, 0), (0, 1), (−1, 0), (0, −1): the area in port order is 2. In the order of the ports 0, 2, 1, 3 the list is (1, 0), (−1, 0), (0, 1), (0, −1), whose area is 0 + 1 − 1 − 1 + 1 + 0 = 0. So the vertex is not a disk along the ports 0, 2, 1, 3.
- *Reversal.* The unit square traversed backwards, (0, −1), (−1, 0), (0, 1), (1, 0), has area −2.
- *A panel without terminals.* One vertex with four stubs, b = 0 and no terminal: a flow exposed on the empty list has u(d) = −u(d) at each of the four stubs, so it vanishes, and the total area and the area of the empty list are both 0; the map is connected, so it is a panel with 0 terminals. The definition of PlanarPricesInPositiveCharacteristic §2.2, with b ≥ 1, has no such panel; the Check of (PC) in 4.1 uses this one.
- *A list of darts that are not stubs.* One vertex v with the ports 0 and 1 paired and the ports 2 and 3 stubs, and b = ((v, 0), (v, 1)). The stubs vanish and the vertex sum gives the flows (a, −a, 0, 0), with a in ℚ or in ℚ². For values in ℚ², the total area area(a, −a, 0, 0) = wedge(a, −a) = 0 equals area(u(b)) = area(a, −a) = 0, so the map is a disk along b; every list (x, −x) with sum 0 is u(b) for the flow (x, −x, 0, 0), of total area 0 = area(x, −x), so it lifts openly along b. A definition of flows along distinct stubs only does not apply to this list.
- *A repeated dart: a disk that does not lift openly.* One vertex v with four stubs and b = ((v, 0), (v, 0)). The three stubs that do not occur in b vanish and the vertex sum forces u(v, 0) = 0, so the only flow is 0, and the map is a disk along b, both sides being 0. It does not lift openly along b: the list ((1, 0), (−1, 0)) has sum 0, but u(b) = (u(v, 0), u(v, 0)) has two equal entries.
- *Both hypotheses of (a) are needed.* With the ports 0 and 1 paired, the ports 2 and 3 stubs and b = ((v, 0)), a dart that is not a stub, the flows are (a, −a, 0, 0), since the condition at (v, 1) gives u(v, 0) = −u(v, 1), and the sum along b is a, which is not 0 for a ≠ 0. With four stubs and b = ((v, 0), (v, 0), (v, 1)), stubs that are not distinct, the flows are again (a, −a, 0, 0), and the sum along b is a + a − a = a.

### 2.2 Combinatorial maps and minors

Prove:

- (a) *Combinatorial maps.* Let G be a port map without stubs on a finite nonempty set V. Its involution α and the port successor σ(v, i) = (v, i + 1 mod 4) form a combinatorial map in the sense of PlanarMaps §1.1 on the darts V × {0, 1, 2, 3}, whose vertices are the sets {v} × {0, 1, 2, 3}, each of degree 4, and whose edges are the pairs {d, α(d)}. G is connected if and only if this combinatorial map is connected in the sense of PlanarMaps §1.2. Stubs have no counterpart there.
- (b) *Minors.* Let G be a port map on a finite set V, π : V → I a partition into connected blocks and s a finite set of blocks. If (w, w′) is an arc, so is (w′, w). The simple graph H on the nonempty blocks of s, with w adjacent to w′ when (w, w′) is an arc, is a minor of the simple graph of G (v adjacent to v′ when v ≠ v′ and some dart at v has its partner at v′) in the sense of LaplacianSpectraAndSpanningTrees §11.3, with the blocks as branch sets. If G is k-sparse, H has at most 100·(#s + k) edges.

Locator: none in the sources; written here. The objects are those of OAI26lib, D/Map.lean (Map, Map.Adj, Map.Part) and D/SeparatorSpec.lean (Map.arcs, Map.Sparse).

*Needs:* 2.1; PlanarMaps §§1.1 and 1.2; LaplacianSpectraAndSpanningTrees §11.3; PlanarPricesInPositiveCharacteristic §2.2.

Route: (a) α is a fixed-point-free involution because G has no stubs, and the cycles of σ are the sets {v} × {0, 1, 2, 3}. The group generated by σ and α is transitive on the darts if and only if any two vertices are joined by a chain of partners, that is, if and only if G is connected; V nonempty gives the dart that connectedness of a combinatorial map asks for. (b) The partner of a dart lying in w with its partner in w′ is a dart lying in w′ with its partner in w. Reachability in the induced map on a block is reachability in the induced simple graph, since a dart whose partner is at its own vertex joins nothing new; so a nonempty block is a nonempty connected branch set, the blocks are disjoint, and an arc gives an edge of G between distinct vertices of the two blocks. The edges of H are the arcs up to order, so there are half as many, at most 200·(#s + k)/2.

Route detail: in full.

**Checks.**

- *The empty map.* It is connected as a port map, but its combinatorial map, with no dart, is not connected in the sense of PlanarMaps §1.2; hence V nonempty in (a).
- *Two one-vertex maps.* With the ports 0, 1 paired and 2, 3 paired, α = (0 1)(2 3) and σ = (0 1 2 3) on the darts 0, …, 3 of the vertex: the faces of σα are {0, 2}, {1} and {3}, so V − E + F = 1 − 2 + 3 = 2, the planar figure eight of PlanarMaps §1.1. With 0, 2 paired and 1, 3 paired, α = (0 2)(1 3) and σα = (0 3 2 1) has one face: 1 − 2 + 1 = 0, a torus. The first is limited by 0 and the second is not limited by 1 (PlanarPricesInPositiveCharacteristic §2.2, Checks).
- *Branch sets.* On the path u – v – w (the port 0 of u paired with the port 0 of v, the port 1 of v with the port 0 of w, every other dart a stub), the blocks {u, v} and {w} give two arcs and one edge of H; the blocks {u, w} and {v} are not a partition into connected blocks, since the map induced on {u, w} has no dart joining u to w.

### 2.3 Cuts

Let G be a port map on a finite set V, let ν and κ be maps from V to a set I, the *names* and the *keys* of the vertices, and let a, K ∈ ℕ. The blocks of κ are its fibres. Define: κ is a *cut of shrink a and block size K for ν* when

- κ is a partition into connected blocks;
- every block contains a vertex whose name is the key of the block: for every vertex v there is a vertex w with κ(w) = κ(v) and ν(w) = κ(v);
- every block has at most K vertices;
- for every k ∈ ℕ, if G is k-sparse then a·c(κ) ≤ #V + K·k, where the cut size c(κ) is the number of darts whose partner lies in another block.

Neither ν nor κ is asked to be injective, and K = 0 is allowed. When the names are distinct and K ≥ 1, the cuts of shrink a and block size K for ν are exactly the cuts with shrink a and size K of PlanarPricesInPositiveCharacteristic §2.2, which asks for both conditions; the separator schemes of (CS) and (MS) in 4.1 give cuts for distinct names and K ≥ 1 only, where the two definitions agree. This definition belongs in PlanarPricesInPositiveCharacteristic, Layer 2, beside the cuts of its §2.2.

Locator: OAI26lib, D/SeparatorSpec.lean (Cut, with Map.Sparse and Map.cross), on the partitions of D/Map.lean (Map.Part).

*Needs:* ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: for distinct names and K ≥ 1 the four conditions are, one by one, those of the cuts of PlanarPricesInPositiveCharacteristic §2.2: a connected partition by keys, a vertex of each part named by its key, at most K vertices in each part, and the bound for every k up to which the map is sparse, its crossing number being the cut size.

Route detail: in full.

**Checks.**

- *Repeated names.* On two vertices u and v, the port 0 of u paired with the port 0 of v and every other dart a stub, take ν(u) = ν(v) = 0, κ(u) = κ(v) = 0, a = 1 and K = 2. The one nonempty block {u, v} is connected, contains u, whose name 0 is its key, and has 2 ≤ K vertices; no dart has its partner in another block, so the last condition reads 0 ≤ 2 + 2k. So κ is a cut for ν, with names that are not distinct, and PlanarPricesInPositiveCharacteristic §2.2 has no such cut.
- *Block size 0.* On the empty map the empty function is a cut of every shrink a and of block size 0: no vertex or dart can fail a condition, and the last reads 0 ≤ 0 + 0·k. On a nonempty map there is no cut of block size 0, since the block of a vertex contains it.
- *The leader lies in its own block.* On three vertices u, v and w, the port 0 of u paired with the port 0 of v and every other dart a stub, take the names ν(u), ν(v), ν(w) = 0, 1, 2 and K = 2. The keys 2, 2, 0 are not a cut, although every key is the name of some vertex: the block {u, v} of key 2 contains no vertex named 2. The keys 0, 0, 2 are a cut of every shrink a: the blocks {u, v} and {w} are connected, contain u, named 0, and w, named 2, have at most 2 vertices, and no dart crosses between them.

### Examples

The vertex with four stubs in two orders of its ports, and as a panel with no terminal; flows along two paired darts and along a repeated dart; the figure eight and the one-vertex torus; the path on three vertices with two partitions; a cut of one block whose two vertices share a name; the empty cut of block size 0; keys naming a vertex of another block.

### Dependencies

2.1 uses ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. 2.2 uses 2.1, PlanarMaps §§1.1 and 1.2, LaplacianSpectraAndSpanningTrees §11.3 and PlanarPricesInPositiveCharacteristic §2.2. 2.3 uses ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 3: Values in a reading

Fix a scale (1.3) and a reading φ (1.1). Every object of this layer is one of ArithmeticTensorPricesPartII §8.1, one of them on a wider carrier (local rules with integer weights, 3.2; kits and cost gates over any set Δ, 3.3 and 3.4; slabs with such rules, 3.4), or a format built from them; what is defined here is its value in φ, once for both readings.

### 3.1 Soups and hosts

For a soup of ArithmeticTensorPricesPartII §8.1 and a finite multiset μ of its rows, write e(μ) = Σ_(r∈μ) e(r). Define:

- the *value* S_φ(x) = Σ_μ ω_φ(e(μ))·Π_(r∈μ) weight(r), over the multisets μ valid at the input x;
- the *signed counts* c_i(x), for i ∈ {0, …, D}: the sum of Π_(r∈μ) weight(r) over the multisets μ valid at x with e(μ) = −i;
- for a host F, the *pin counts* C_i(x) = Σ_c Π_p F(p, x(p), i, c_p), over the wirings c, and the *value* F_φ(x) = Σ_(i=0)^D ω_φ(−i)·C_i(x).

Prove:

- (a) *Regrouping by pins.* S_φ(x) = Σ_(i=0)^D ω_φ(−i)·c_i(x). Hence, if a host F and a soup have C_i(x) = [i = 0] + c_i(x) for every i at an input x, then F_φ(x) = 1 + S_φ(x), in both readings at once.
- (b) *The two instances.* In the dyadic reading S_φ and F_φ are the values of soups and hosts of ArithmeticTensorPricesPartII §8.1. Modulo m, F_φ(x) = C_0(x) and S_φ(x) = c_0(x), the signed count of the valid multisets of exponent sum 0: these are the values of PlanarPricesInPositiveCharacteristic §2.1(i) and (ii), and they are integers, as the API of that section states.

Comparison. The soups of OAI26lib have a nonempty set of coordinates; those of ArithmeticTensorPricesPartII §8.1 need not. A soup without coordinates has the same valid multisets, values, group sparsity, smallness and fastness as the soup with one added coordinate of threshold 0 and no charge (presented by the empty word, its threshold a constant and its charges emitted with no slots), so no statement of Layer 4 depends on the difference.

Locator: OAI26lib, D/Soup.lean (Soup, Soup.Valid, Soup.val, Soup.pinCounts, Soup.val_by_pin, Scale.Paired, Host, Host.pinCounts, Host.val, Host.val_eq_one_add). Lean, restating the soups and hosts of ArithmeticTensorPricesPartII §8.1: `Soup` with `Soup.exponentSum` (the sum e(μ)) and `Soup.Valid`, and `Host` with the cable contents `Scale.Cables` and the wirings `Scale.IsWiring`. The values and pin counts of this section are `Soup.value`, `Host.pinCount` and `Host.value`; the signed counts and (a), a regrouping of a finite sum, are not stated there.

*Needs:* 1.1, 1.3, 1.4; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1; Mathlib `Multiset`, `finsum`.

Route: (a) A valid multiset has −D ≤ e(μ) ≤ 0, so its exponent sum is −i for exactly one i ∈ {0, …, D}; regroup the finite sum by i. For the second claim, F_φ(x) = Σ_i ω_φ(−i)·([i = 0] + c_i(x)) = ω_φ(0) + S_φ(x), and ω_φ(0) = 1 (1.1). (b) Substitute ω_φ(e) = 2^e, resp. [e = 0].

Route detail: in full.

**Checks.**

- *Modulo 2 is not dyadic.* A host whose pin counts at an input are C_0 = 0 and C_1 = 1, every other pin 0, has F_φ = 2^(−1)·1 = 1/2 in the dyadic reading and F_φ = 0 modulo 2. Summing all pins with weight 1 would give 1.
- *The empty multiset.* It is valid at x exactly when Σ_p q′(p, x(p), c) ≤ θ(c) at every coordinate c, and it then contributes ω_φ(0)·1 = 1 in both readings.
- *Finiteness.* A valid multiset has at most cap elements, so there are at most (#rows + 1)^cap of them and the sums are finite.
- *Wirings.* The cable contents c_p(j, ·) and c_p′(j, ·) of neighbours across j determine each other, read in opposite orders; a wiring is the choice of the n bits of each of the N·L/2 cables of the hypercube, so there are 2^(n·N·L/2) wirings.

### 3.2 The patch rule in a reading

Define a *local rule*: a finite set of states, for every state and port a message, a pair of natural numbers, and for every state an integer weight. It is *small at width w* when it has at most 2^w states, both numbers of every message are below 2^w and every weight lies in {−1, 0, 1}. For a port map G on a finite set V with a local rule at each vertex, distinct stubs leg_1, …, leg_s (the legs) and x ∈ (ℕ²)^s, the *partition function* Z(x) is the sum of the products of the weights over the choices of a state at every vertex such that the message at the partner of every dart other than a leg is the swap of the message at that dart (so at a stub other than a leg the two numbers agree) and the message at leg_i is x_i; with no legs it is the *closed partition function*. A *patch* is such a map with rules and legs; a *piece for s legs* is a connected patch on at most 3s vertices with s distinct stubs as legs, which is a disk along (leg_1, …, leg_s), together with an integer exponent. The local rules of ArithmeticTensorPricesPartII §8.1 are the local rules here whose weights lie in {−1, 0, 1}, with the same smallness, partition functions and patches; the pieces of PlanarPricesInPositiveCharacteristic §2.3 are the pieces here with such rules. The bounds on the exponents and widths of the pieces are those of the patch rule of ArithmeticTensorPricesPartII §8.1.

Define the *patch rule in reading φ*, PR_φ: for every K ∈ ℕ there is M > 0 such that for all L, H > 2M (here L and H are bounds on the exponents, not the processor length L of 1.3) and all large w, every patch with at most K vertices, rules small at width w and s > 0 distinct stubs as legs has at most 2^(2w) pieces P_j for s legs, with −Lw ≤ e_j ≤ (H + M)w, rules small at width 1000(K + 1)w, and rules small at width 1000w when (−L + M)w < e_j < Hw, such that at every x ∈ (ℕ²)^s the partition function Z(x) of the patch expands as (e_j, Z_j(x))_j in reading φ, Z_j being the partition function of P_j.

Prove: in the dyadic reading PR_φ is the patch rule of ArithmeticTensorPricesPartII §8.1, and modulo m it is the patch rule at m of PlanarPricesInPositiveCharacteristic §2.1(v).

Comparison. ArithmeticTensorPricesPartII §8.1 puts the bound on the weights, in {−1, 0, 1}, into its local rules, where this section, like OAI26lib, puts it into smallness. A rule small at some width is a rule of ArithmeticTensorPricesPartII §8.1, and in the patch rule, its pieces and the compression property every rule is small, so those statements are the same over either carrier.

Locator: OAI26lib, D/PatchLocal.lean (LocalRule, LocalRule.Small, Map.Matched, Map.partition) and D/PatchSpec.lean (Patch.Piece, Patch.Piece.Bounds, Patch.CanExpand, PatchRule). Lean: `LocalRule` with `LocalRule.Small`, `PortMap.partitionFunction`, `Piece` with `Piece.value`, and `PatchRule`.

*Needs:* 1.1, 2.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.1 and 2.3; Mathlib `Filter.atTop`, `finsum`, `finprod`.

Route detail: in full; the instances are the substitutions of 1.1.

**Checks.**

- *Every value of the legs.* Z(x) is defined at every x ∈ (ℕ²)^s, also where a number of some x_i is at least 2^w; there Z(x) = 0, as no state of a rule small at width w carries it, and the expansion is asked there too, of pieces whose rules may be wider. Where the rule is derived, in PlanarPricesInPositiveCharacteristic §3.2 from an exact resolution and in ArithmeticTensorPricesPartII §8.1(b) from the crossing rule, the pieces are masked along their legs at width w (PlanarPricesInPositiveCharacteristic §2.3(f)), so that their partition functions vanish at these values too and the expansion holds there.
- *The window modulo m.* Modulo m every e_j is 0, and for w ≥ 1, (−L + M)w < 0 < Hw since L > 2M > M and H > 2M > 0: the pieces modulo m have rules small at width 1000w. At w = 0 the window is empty, but then both widths are 0.
- *Why s > 0.* A patch of one vertex, four stubs and one state of weight −1 with the message (0, 0) at every port has closed partition function −1. Pieces for 0 legs have no vertex and partition function 1, so −1 = Σ_j 2^(e_j)·1 is impossible: in the dyadic reading the rule with s = 0 allowed would be false. Modulo m the clause s > 0 is inherited, not forced: the empty map (2.1(c)) with exponent 0 is a piece for 0 legs, and a closed partition function Z is congruent to the sum of r such pieces, r < m being the least nonnegative residue of Z, with r ≤ 2^(2w) for all large w; for this patch r = m − 1.
- *A rule that is not small.* One vertex with four stubs and one state of weight 2, with the message (0, 0) at every port, is a patch of local rules here, with closed partition function 2. Its rule is small at no width, as 2 ∉ {−1, 0, 1}, and it is not a rule of ArithmeticTensorPricesPartII §8.1, whose rules have weights in {−1, 0, 1}; the patch rule does not see it.

### 3.3 Sockets and decks

A *socket* over a set of keys is an ordered pair of keys; its *reverse* swaps them. For records carrying a socket at each of the four ports, a finite multiset of records is *balanced* when the multiset of all their sockets is unchanged by reversing every socket; this is the balance of the configurations of ArithmeticTensorPricesPartII §8.1. Records r_v placed at the vertices v of a finite set V are *realised* by a port map G on V when the socket at the partner of every dart is the reverse of the socket at the dart; so a stub carries a socket of two equal keys.

Define a *kit* on b ≥ 1 terminals over a set Δ, finite or not: a set of keys and a finite set of records, each record carrying no terminal or a terminal in {0, …, b − 1}, a bit, a weight in {−1, 0, 1}, charges χ(r, δ) ∈ ℤ for δ ∈ Δ and a socket at each port, subject to the *assembly condition*: whenever at least one record, and at most one record at terminal 0, are placed at the vertices of a finite set and realised by a port map G, distinct darts carry distinct sockets and G is a panel (2.1) for the terminals of the records. The kits of ArithmeticTensorPricesPartII §8.1 are the kits over a finite Δ. The kits of OAI26lib carry one more datum: a natural number at each record, its *heat*, on which no statement of this roadmap depends. A *kit with heat* is a kit together with a function from its records to ℕ, which every definition below forgets.

A *deck* on b ≥ 1 terminals over a set Δ has the data of a kit with heat except the weights (records with terminals, bits, charges, heat and sockets, with the assembly condition) and a local rule (3.2) at each record, with weights in {−1, 0, 1}. Its *full kit* has as records the pairs (r, y) of a record r and a state y of its rule, with the terminal, bit, charges and heat of r, the weight of y, and at the port i the socket ((k, h), (k′, h′)) made of the socket (k, k′) of r at i and the message (h, h′) of y at i.

Prove:

- (a) *Balance and realisation.* (i) The multiset of the records r_v is balanced if and only if some port map on V realises them. (ii) If distinct darts carry distinct sockets, at most one port map realises them.
- (b) *Full kits.* The full kit of a deck satisfies the assembly condition, so it is a kit.

Locator: OAI26lib, D/GrammarSocket.lean (Socket, InBal, sockets, Bal, Map.Match, Multiset.tab_involutive, inBal_tab, bal_tab, Map.Match.unique), D/GrammarKnit.lean (Knit, Knit.heat, Kit) and D/GrammarProject.lean (Deck, Deck.full). Lean: `sockets`, `Balanced` and `PortMap.Realises`; (a)(i) is `balanced_iff_exists_realises`, and (a)(ii), which follows at once from the distinctness of the sockets, is not stated there.

*Needs:* 2.1, 3.2; ArithmeticTensorPricesPartII §8.1; Mathlib `Multiset`.

Route: (a)(i) A realising involution pairs every socket with its reverse, so the multiset of sockets is unchanged by reversal. Conversely, invariance says that for every socket κ the darts carrying κ and those carrying its reverse are equinumerous; number each of these sets of darts and match the j-th dart carrying κ with the j-th dart carrying its reverse. This is an involution, fixing exactly the darts whose socket is its own reverse when κ is, and it realises the sockets. (ii) The partner of a dart d is then the only dart carrying the reverse of the socket at d. (b) A map realising the paired sockets of full-kit records realises the sockets of the underlying records, since the reverse of ((k, h), (k′, h′)) is ((k′, h′), (k, h)); so the deck's assembly condition gives a panel and distinct sockets of records at distinct darts, hence distinct paired sockets.

Route detail: in full.

**Checks.**

- *Two realisations.* One record with sockets (a, b), (b, a), (c, c), (c, c) at the ports 0, 1, 2, 3 is balanced; it is realised by pairing the ports 0 and 1 and leaving 2 and 3 as stubs, and also by pairing 0 with 1 and 2 with 3. Two darts carry (c, c), so (ii) does not apply.
- *One realisation.* With sockets (a, b), (b, a), (c, c), (d, d), a ≠ b and c ≠ d, the four sockets are distinct: the first two are off the diagonal and reverses of each other, the last two on it. A realisation pairs the dart carrying (a, b) with the only dart carrying (b, a), and the darts carrying (c, c) and (d, d) with themselves: the only realisation pairs 0 with 1 and fixes 2 and 3.
- *Coincident keys.* Without a ≠ b uniqueness fails: at a = b = c = 0 and d = 1 the sockets are (0, 0), (0, 0), (0, 0), (1, 1), with c ≠ d, and the involutions realising them are the identity and the three transpositions of two of the ports 0, 1, 2, each fixing 3, four in all.
- *Unbalanced.* A socket (a, b) with a ≠ b and no dart carrying (b, a) is not realised by any map: the partner of its dart would carry (b, a), and the dart cannot be a stub.
- *Messages.* Across a pair of darts realised in the full kit, the deck sockets are reverses and the messages are swaps, which is the matching condition of a partition function (ArithmeticTensorPricesPartII §8.1).

### 3.4 Bundle values and compression

For a kit on b ≥ 1 terminals over a set Δ (3.3), its configurations at x ∈ {0, 1}^b (balanced finite multisets of records with exactly one record at the terminal 0 and the bit x_i at every record at the terminal i), their costs in ℤ^Δ and weights, and cost gates on Δ (slopes g and limits l in ℤ^Δ and a coordinate τ ∈ Δ, accepting (j, c) ∈ ℤ × ℤ^Δ when c(δ) + g(δ)·j ≤ l(δ) for every δ, with exponent j + c(τ) at (j, c)) are those of ArithmeticTensorPricesPartII §8.1, read with Δ any set. A *slab* with b terminals is a panel with b terminals (2.1) with a local rule (3.2) at each vertex and a bit for every state at every vertex; its value S(x) at x ∈ {0, 1}^b is the closed partition function over the choices in which every terminal vertex r_i is in a state with bit x_i. A slab is within size n′ and width w when it has at most n′ vertices and all its rules are small at width w; its rules then have weights in {−1, 0, 1}, and it is a slab of ArithmeticTensorPricesPartII §8.1.

Define:

- the *coefficient* κ_φ(j, c) of a cost gate: ω_φ(j + c(τ)) if the gate accepts (j, c), and 0 otherwise;
- for kits K_1, …, K_r over Δ, bits x_i for their terminals and j ∈ ℤ, the *bundle value* Σ κ_φ(j, Σ_i cost(c_i))·Π_i weight(c_i), over the tuples of configurations c_i of K_i at x_i;
- for z, t ∈ ℕ, a *compression* in reading φ of a family (S_a)_(a∈A) of slabs, S_a with b_a terminals: a finite set Δ with #Δ ≤ B(1), a cost gate on Δ with |g(δ)| ≤ 1 and |l(δ)| ≤ D, and for every a a kit K_a on b_a terminals over Δ with at most 2^(B(t+100)) records, a finite set of at most 2^(B(t+100)) keys and charges of absolute value at most 2^(B(1)), such that for every finite family a_1, …, a_r of indices (repetitions allowed) with Σ_i b_(a_i) ≤ N·B(z), all bits x_i ∈ {0, 1}^(b_(a_i)) and every integer j ≤ 0: ω_φ(j)·Π_i S_(a_i)(x_i) is err(N·B(z)·B(1))-near in φ the bundle value of K_(a_1), …, K_(a_r) at (x_i) and j; and every tuple of configurations of these kits at the x_i whose total cost the gate accepts with j has at most N·B(z)·B(1) records in all and exponent in [−D, 0];
- the *compression property* CP_φ: for all p, z, t ∈ ℕ with t ≥ 100 there is T₀ such that at every scale with T ≥ T₀ every family of slabs (indexed by any set), each with at least one terminal, within size B(p) and width B(t), has a compression in reading φ.

Prove: the sum defining a bundle value is finite, since a configuration of a kit has no repeated record, so that a kit with k records has at most 2^k configurations at each x. In the dyadic reading the bundle value of kits over a finite Δ, compressions and CP_φ are those of ArithmeticTensorPricesPartII §8.1; modulo m, κ_φ(j, c) is 1 on the accepted (j, c) of exponent 0 and 0 elsewhere, the left side of the nearness is Π_i S_(a_i)(x_i) at j = 0 and 0 at j < 0, and these are the bundle value and the compression property at m of PlanarPricesInPositiveCharacteristic §2.1(iii).

Comparison. ArithmeticTensorPricesPartII §8.1 writes its kits without heat (3.3) and over a finite Δ, and its slabs with rules of weights in {−1, 0, 1}; a compression of OAI26lib has kits with heat over a finite Δ. A compression has a finite Δ here too, and the slabs of CP_φ are within width B(t), so their rules have weights in {−1, 0, 1}; forgetting the heat, or giving every record heat 0, passes between kits with and without heat. So CP_φ is the same over the carriers of ArithmeticTensorPricesPartII §8.1.

Locator: OAI26lib, D/GrammarKnit.lean (Kit, Knit.Valid, Knit.Valid.nodup, Knit.Cfg, Knit.cost, Kit.weight, CostGate, CostGate.Accept, CostGate.exponent, bundleValue), D/GrammarProject.lean (CostGate.coeff) and D/GrammarSpec.lean (Slab, Slab.Small, Slab.value, Grammar.Tiny, Grammar.Compression, HasCompression).

*Needs:* 1.1, 1.2, 1.3, 2.1, 3.2, 3.3; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1.

Route: place the records of a configuration at the vertices of a finite set V, one vertex for each element counted with multiplicity. The configuration is balanced, so some port map realises them (3.3(a)(i)); V is nonempty and exactly one record is at terminal 0, so the assembly condition makes the sockets at distinct darts distinct. Two vertices carrying the same record would carry the same socket at port 0, so the configuration is a set of records. The instances are the substitutions of 1.1 and 1.2.

Route detail: in full.

**Checks.**

- *The empty family.* With r = 0 and j = 0 the left side is ω_φ(0)·1 = 1, and the bundle value is κ_φ(0, 0), which is 1 if the gate accepts (0, 0) and 0 otherwise. As 1 is not err(N·B(z)·B(1))-near 0 (1.2(b)(iv)), the gate of every compression accepts (0, 0): every limit l(δ) is at least 0, in both readings.
- *Coefficients.* For a gate accepting at c(τ) = 1: at j = −1, κ_φ = 2^0 = 1 in the dyadic reading and [0 = 0] = 1 modulo 2; at j = −2, κ_φ = 1/2 in the dyadic reading and 0 modulo 2.
- *A one-vertex slab.* One vertex with four stubs and the terminal 0 is a panel with one terminal (2.1; its flows exposed on the dart at port 0 vanish, so both sides of the area identity are 0). With two states of weights 1 and −1, bits 0 and 1, and the message (0, 0) at every port, its value is 1 at x = 0 and −1 at x = 1.
- *An infinite Δ.* With Δ = ℕ, b = 1, no key and no record, the assembly condition is vacuous, as no record can be placed: this is a kit over ℕ. It has no configuration at either bit, none having a record at terminal 0, so its bundle value is 0 for every gate on ℕ (for instance τ = 0 with g = l = 0) and every j. Only a compression asks Δ finite.

### 3.5 Looms

Define a *loom*: a finite set R of vertex labels with a test on environments of labellings by R (PlanarPricesInPositiveCharacteristic §2.2), and for each label a mark bit, a processor with a bit (p, β), an exponent, a weight in {−1, 0, 1} and charges in ℤ^Δ for a finite set Δ. A labelling of a port map by R is *woven* when the test holds at every vertex; a finite multiset of labels is *weavable* when it is the multiset of labels of a woven labelling of some port map on some finite set. A multiset μ of labels is *valid* at an input x when it is weavable; the pairs (p, β) of its marked labels form, as a multiset, exactly {(p, x(p)) : p a processor}; its total charge is at most 0 at every δ; #μ ≤ N·B(peak + 10^20); and −D ≤ Σ_μ exponent ≤ 0. The *value* of the loom at x is Σ ω_φ(Σ_μ exponent)·Π_μ weight, over the multisets μ valid at x.

Prove: the valid multisets at x are finitely many, so the value is a finite sum; every valid multiset has exactly N marked labels; a multiset is valid at no more than one input.

Locator: OAI26lib, D/PhaseALoom.lean (Loom, Loom.Woven, Loom.Weavable, Loom.Inputs, Loom.Checks, Loom.Valid, Loom.val). The regularity of looms and their passage to soups are planned for Part IX of this roadmap.

*Needs:* 1.1, 1.3; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2; Mathlib `Multiset`, `finsum`.

Route: the size bound gives at most (#R + 1)^(N·B(peak + 10^20)) multisets; the marked pairs list each of the N processors once; and two inputs differ at some p, where the marked label for p carries x(p).

Route detail: in full.

**Checks.**

- *No marks.* A loom none of whose labels is marked has no valid multiset, since N ≥ 1 processors must be listed, and its value is 0 at every input.
- *The empty multiset.* It is weavable, as the labelling of the map on the empty set, but valid at no input.

### Examples

Host values with pin counts (0, 1) in the two readings at modulus 2; the empty multiset of a soup; the number of wirings; the patch of value −1 without legs and the rule of weight 2; the record with two realisations, the record with one and the coincident keys with four; the gate coefficients at j = −1 and −2; the one-vertex slab; the kit over ℕ without records; the loom without marks.

### Dependencies

3.1 uses 1.1, 1.3, 1.4, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.1 and Mathlib. 3.2 uses 1.1, 2.1, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §§2.1 and 2.3 and Mathlib. 3.3 uses 2.1, 3.2, ArithmeticTensorPricesPartII §8.1 and Mathlib. 3.4 uses 1.1, 1.2, 1.3, 2.1, 3.2, 3.3, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.1. 3.5 uses 1.1, 1.3, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.2 and Mathlib.

## Layer 4: The named statements

This layer names the seven classes on maps and certificates and the four inputs of the argument as propositions, each with its exact statement, its instances in the suppliers, and the later part of this roadmap planned to write its route.

### 4.1 The seven classes

The seven classes are the statements (a)–(g) of PlanarPricesInPositiveCharacteristic §2.2, for the maps of ArithmeticTensorPricesPartII §8.1; none of them involves a reading. The separator schemes of (CS) and (MS) work on maps with distinct names and have block size K ≥ 1, so the cuts they give are the cuts of 2.3 for such names.

- (OL) *Open lifts*, PlanarPricesInPositiveCharacteristic §2.2(a): every connected port map on a finite set has, for every set S of its stubs, an enumeration of S without repetition along which it lifts openly. Its route is planned for Part II of this roadmap.
- (SR) *Sparse minors*, PlanarPricesInPositiveCharacteristic §2.2(b): every port map on a finite set that is limited by k is k-sparse. Part II.
- (NS) *Names and sums*, PlanarPricesInPositiveCharacteristic §2.2(c): name schemes for every M and sum schemes for all M and B. Part III.
- (PC) *Panel certificates*, PlanarPricesInPositiveCharacteristic §2.2(d): a panel certificate for all M and b ≥ 1. Part III, given (NS).
- (CS) *Bounded-scale separators*, PlanarPricesInPositiveCharacteristic §2.2(e): for every a there are K > 0 and e such that for every M some separator scheme for (M, a, K) has at most (M + 2)^e letters. Part III; the library's term has K = 1025^(32768a)·(8a + 1), exponential in a, although the header of D/SeparatorSpec.lean calls K polynomial.
- (GA) *Graded arithmetic*, PlanarPricesInPositiveCharacteristic §2.2(f), for every budget (a width w and fuels f(0), f(1), … with f(n) ≥ 4096 and f(n)^32 ≤ f(n + 1)) and every set of input bits. In the words of OAI26lib (D/SeparatorGraded.lean: Recognize, Access, Query), at grade n a presentation is *recognised* when it is fast with width w and cost f(n), a function is *accessible* when the presentation of its target has length at most f(n) and it is easy with width w and cost f(n), a predicate is a *query* when it is derivable with width w and cost f(n), and amounts are those of PlanarPricesInPositiveCharacteristic §2.2. Part IX.
- (MS) *Mesoscopic separators*, PlanarPricesInPositiveCharacteristic §2.2(g): at every scale a separator scheme for (M, a, K) = (2^(B(10^20)), B(2·10^900), B(10^950)) whose alphabet has a presentation fast with width B(1000) and cost B(10^100), whose key is easy and whose test is derivable with that width and cost. Part IX, given (GA).

Locator: OAI26lib, D/DiskSpec.lean (HasOpenLift, SparseGenus, PanelCert, HasPanelCert), D/SeparatorSpec.lean (Cut, SepScheme, HasSeparator, NameScheme, SumScheme, HasNames), D/SeparatorGraded.lean (budgets, grades, Numeric) and D/MesoSpec.lean (HasMeso); the library proves them in D/DiskRouting.lean, D/SeparatorTree.lean, D/DiskPanel.lean (taking (NS)), D/SeparatorConstruction.lean, D/SeparatorNumeric.lean and D/SeparatorMeso.lean (taking (GA)).

*Needs:* 1.4, 2.1, 2.3; PlanarPricesInPositiveCharacteristic §2.2; ArithmeticTensorPricesPartII §8.1.

Route detail: named statements; their statements are those of the cited section.

**Checks.**

- *b ≥ 1 in (PC).* With no terminal the last clause of a panel certificate would forbid every passing labelling on a nonempty map, against its first clause on a nonempty panel with no terminal, such as the vertex with four stubs (2.1, Checks).
- *The budget of (MS).* At a scale, f(n) = B(10^24·32^n) with w = B(1000) is a budget: f(n) = 2^(10^24·32^n·T) ≥ 4096, and f(n)^32 = 2^(10^24·32^(n+1)·T) = f(n + 1).

### 4.2 The host diagonal and the two phases

Define, for a reading φ:

- *Phase A*, PA_φ: there is T₀ such that at every scale with T ≥ T₀ every fast host F has a soup A, small and fast of type A, with F_φ(x) 1/4-near A_φ(x) in φ at every input x;
- *Phase B*, PB_φ: there is T₀ such that at every scale with T ≥ T₀ every soup A, small and fast of type A, has a soup B, small and fast of type B, with A_φ(x) 1/4-near B_φ(x) in φ at every input x;
- *the host diagonal*, HD_φ: at every scale some fast host F has, for every soup S small and fast of type B, an input x with F_φ(x) = 1 + S_φ(x).

Prove:

- (a) *Instances.* In the dyadic reading PA_φ and PB_φ are the conclusions of ArithmeticTensorPricesPartII §8.1(d) and (e), and HD_φ is ArithmeticTensorPricesPartII §8.1(a); modulo m they are the conclusions of PlanarPricesInPositiveCharacteristic §2.4 (d_m) and (e_m), and (a_m).
- (b) *The pin form of the diagonal.* If at every scale some fast host F has, for every soup S small and fast of type B, an input x at which C_i(x) = [i = 0] + c_i(x) for every i ∈ {0, …, D}, then HD_φ holds in every reading, with the same host.

Locator: OAI26lib, D/Final.lean (PhaseA), D/SoupFast.lean (PhaseB) and D/Host.lean (Host.Fast, HostDiagonal). Lean: `PhaseA`, `PhaseB` and `HostDiagonal`, with the smallness and fastness of ArithmeticTensorPricesPartII §8.1 restated as `Soup.groupSparsity`, `Soup.SmallA`, `Soup.SmallB`, `Soup.Fast`, `Soup.FastA`, `Soup.FastB` and `Host.Fast`, the bits of a processor with its bit as `Scale.inputBits` and the bits of the argument of a host as `Scale.argumentBits`.

*Needs:* 1.2, 1.4, 3.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.4.

Route: (a) by 1.2 and 3.1(b). (b) by 3.1(a) at the input x, the pin counts and signed counts not depending on φ.

Route detail: in full.

**Checks.**

- *Types A and B.* A soup fast of type A is fast of type B, by the monotonicity of 1.4, since B(1000) ≤ B(30000) and B(10^200) ≤ B(10^600). A soup small of type A need not be small of type B: the caps N·B(peak + 10^20) and N·B(peak − gap/10) differ by the factor B(10^20 + gap/10) = B(10^20 + 10^899). Phase B is the passage from the first cap to the second.
- *Quantifiers.* In HD_φ the host is chosen at the scale before the soup, with no threshold on T; in PA_φ and PB_φ the threshold comes first.

### 4.3 The four inputs

The four inputs are the following named statements, for a reading φ.

- (I1_φ) HD_φ. Its route, comparing the pin counts of a host whose table does not depend on φ with those of the soup (4.2(b)), is planned for Part V of this roadmap.
- (I2_φ) Given (PC), (OL), (SR) and (CS): PR_φ implies CP_φ. CP_φ asks for some T₀, and the library's term gives one only beyond a threshold that depends on p, z, t and on the constants of (CS) and of PR_φ and is not made explicit. Part VIII.
- (I3_φ) Given (SR) and (MS): CP_φ implies PA_φ. Part IX.
- (I4_φ) CP_φ implies PB_φ. Part X.

Prove the relations with the suppliers:

- (a) ArithmeticTensorPricesPartII §8.1(a), (c), (d) and (e) give (I1_φ)–(I4_φ) in the dyadic reading, and PlanarPricesInPositiveCharacteristic §2.4 gives them modulo every m ≥ 2: those inputs are these statements without the class hypotheses.
- (b) Conversely, with the classes (PlanarPricesInPositiveCharacteristic §2.2), (I1_φ)–(I4_φ) give ArithmeticTensorPricesPartII §8.1(a), (c), (d) and (e) in the dyadic reading and PlanarPricesInPositiveCharacteristic §2.4 modulo m.

Locator: OAI26lib, D/Host.lean (HostDiagonal), D/GrammarSpec.lean (PatchImpliesCompression), D/Final.lean (CompressionImpliesPhaseA, CompressionImpliesPhaseB) and D/SoupFast.lean (PhaseB); the library proves each input once for both readings in D/HostSimulate.lean (Host.stepFlavor), D/GrammarStep.lean (PatchImpliesCompression.stepFlavor), D/PhaseA.lean (CompressionImpliesPhaseA.stepFlavor) and D/PhaseBOutput.lean (Recut.stepFlavor), with the classes as instance arguments.

*Needs:* 3.2, 3.4, 4.1, 4.2; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.2 and 2.4.

Route: (a) a statement without hypotheses implies the same statement with hypotheses, through the instances of 3.2, 3.4 and 4.2(a). (b) discharge the hypotheses by the cited classes.

Route detail: in full; the inputs themselves are named statements.

**Checks.**

- *Which classes enter where.* (SR) enters both (I2_φ) and (I3_φ); (NS) and (GA) enter no input directly, only through the routes of (PC) and (MS); (I1_φ) and (I4_φ) take no class.

### Examples

The budget f(n) = B(10^24·32^n); the caps of types A and B; the classes taken by each input.

### Dependencies

4.1 uses 1.4, 2.1, 2.3, PlanarPricesInPositiveCharacteristic §2.2 and ArithmeticTensorPricesPartII §8.1. 4.2 uses 1.2, 1.4, 3.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.4. 4.3 uses 3.2, 3.4, 4.1, 4.2, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.2 and 2.4.

## Layer 5: The failure of the patch rule

### 5.1 The diagonal

Prove, for every reading φ:

- (a) *The diagonal.* HD_φ, PA_φ and PB_φ do not all hold.
- (b) *The conditional failure.* Given (I1_φ)–(I4_φ) and (OL), (SR), (PC), (CS) and (MS), the patch rule fails in reading φ.

Locator: OAI26lib, D/Final.lean (diagonal_impossible) and FF/NoPatch.lean (no_patch). Lean: (a) is `not_hostDiagonal_and_phaseA_and_phaseB`.

*Needs:* 1.2, 1.3, 3.2, 3.4, 4.1, 4.2, 4.3.

Route: (a) Let T_A and T_B be the thresholds of PA_φ and PB_φ. By 1.3 take a scale with T ≥ max(T_A, T_B). There HD_φ gives a fast host F; PA_φ gives a soup A, small and fast of type A, with F_φ(x) 1/4-near A_φ(x) at every x; PB_φ applied to A gives a soup B, small and fast of type B, with A_φ(x) 1/4-near B_φ(x) at every x; and HD_φ, applied to B with the host F fixed before it, gives an input x with F_φ(x) = 1 + B_φ(x). By 1.2(b)(i) F_φ(x) is 1/2-near B_φ(x), and 1.2(b)(iv) gives 1/2 ≥ 1, a contradiction. (b) Suppose PR_φ. By (I2_φ) and the classes CP_φ holds; by (I3_φ) and (I4_φ) PA_φ and PB_φ hold; with (I1_φ) this contradicts (a).

Route detail: in full, given the named statements.

**Checks.**

- *The budget.* 1/4 + 1/4 = 1/2 < 1; at modulus 2 and z = 1, |1 − 2| = 1 > 1/2.
- *The order of quantifiers.* B is produced from A after F is fixed, and F is the host of HD_φ at the chosen scale; a host diagonal in which the host could depend on the soup would not close the argument, as A depends on F.
- *The two instances.* In the dyadic reading the route of (a) is the second and third steps of the route of ArithmeticTensorPricesPartII §8.1; modulo m it is the second and third steps of the route of PlanarPricesInPositiveCharacteristic §2.5. The first step of the latter, from the patch rule at m to compression by (c_m), belongs to (b).

### 5.2 The patch rule fails in every reading

Prove: for every reading φ, PR_φ fails. In the dyadic reading, ArithmeticTensorPricesPartII §8.1(a), (c), (d) and (e) give HD_φ, PR_φ ⇒ CP_φ, CP_φ ⇒ PA_φ and CP_φ ⇒ PB_φ (4.3(a)), and 5.1(a) excludes PR_φ. Modulo m this is PlanarPricesInPositiveCharacteristic §2.5, through the instance of 3.2. The statement holds as far as the named statements of Layer 4 do: their instances are the inputs of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.4, stated there with locators and outlines, and Parts II, III, V and VIII–X of this roadmap are planned to write their routes.

In the dyadic reading this failure, together with ArithmeticTensorPricesPartII §8.1(b) (the two-error crossing rule with integer errors implies the patch rule; its route is planned for Part VI of this roadmap) and the first step of the route of ArithmeticTensorPricesPartII §8.1, gives the failure of the two-error crossing rule. That is the statement of ArithmeticTensorPricesPartII §8.1 and is not restated here.

Locator: OAI26lib, FF/NoPatch.lean (no_patch, for a reading given as a parameter, with the seven classes and the four inputs supplied); the dyadic crossing form: D/PatchCrossing.lean (CrossingRule), D/PatchSpec.lean (CrossingImpliesPatch) and D/Final.lean (NoCrossing.assemblyStep), assembled in lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean. Lean: `not_patchRule`.

*Needs:* 3.2, 3.4, 4.2, 4.3, 5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.5.

Route detail: in full, given the cited inputs.

**Checks.**

- *Modulo 2 and dyadic are both covered.* At modulus 2 the two readings give two different patch rules (1.1, 3.2), and both fail: the dyadic one through ArithmeticTensorPricesPartII §8.1, the one modulo 2 through PlanarPricesInPositiveCharacteristic §2.5.

### Examples

1/4 + 1/4 < 1; the final inequality |1 − μ_φ·z| ≥ 1 at μ_φ = 2 and z = 1.

### Dependencies

5.1 uses 1.2, 1.3, 3.2, 3.4, 4.1, 4.2 and 4.3. 5.2 uses 3.2, 3.4, 4.2, 4.3, 5.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.5.

## Downstream consumers

- *The later parts of this roadmap*, planned as roadmaps of their own (Conventions), cite this part by section: Part II (open lifts and sparse minors, 4.1), Part III (names, sums, panel certificates and bounded-scale separators, 4.1), Part IV (the calculus of the bit language of 1.4 and of slabs), Part V (the host diagonal, 4.2 and 4.3), Part VI (the step from the crossing rule to the patch rule, 3.2 and 5.2), Part VII (grammars, 3.3 and 3.4), Part VIII ((I2_φ), 4.3), Part IX ((GA), (MS), (I3_φ), and the regularity of looms of 3.5) and Part X ((I4_φ), 4.3, and 5.2).
- *ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.2 and 2.4* state the inputs and the classes with locators and outlines; 4.3(b) says how the routes of the later parts prove them.
- *The end goals* of the Summary are reached modulo a prime through PlanarPricesInPositiveCharacteristic, which derives from the failure modulo m the absence of exact resolutions modulo m and from that its planar forms in characteristic p, among them the planar input of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields (PlanarPricesInPositiveCharacteristic also records a second route to these forms, which does not use the reading modulo m and rests instead on ArithmeticTensorPricesPartII §8.1, the diagonal argument in the dyadic reading with its inputs); and in the dyadic reading through ArithmeticTensorProductFormula.

## Scope and ownership

This roadmap owns:

- the readings, their exponent weights, moduli and expansions, and the list of places where they act (1.1);
- nearness in every reading, its calculus and its comparison with the norm of Mathlib's circle group (1.2);
- the existence of arbitrarily large scales (1.3), which ArithmeticTensorPricesPartII uses inside its route;
- easy functions, emissions and the standard presentations, with their monotonicity (1.4);
- flows with values in ℚ or ℚ² exposed on any list of darts, disks and open lifts along any list, and panels with any number of terminals, 0 included (2.1); cuts for names and keys that need not be injective and for every block size, 0 included (2.3); the degenerate cases of the area identity and the comparisons of port maps with combinatorial maps and of sparse partitions with minors (Layer 2);
- the values of soups and hosts in a reading and their regrouping by pins (3.1); local rules with integer weights, their partition functions, patches and pieces, and the patch rule in a reading (3.2); sockets, balance and realisation, kits over any set Δ, the heat, decks and their full kits (3.3); slabs with such rules, coefficients of cost gates, bundle values, compressions and the compression property in a reading (3.4); looms (3.5);
- phase A, phase B and the host diagonal in a reading, with the pin form of the diagonal (4.2); the four inputs as named statements with the class hypotheses of the library's terms, and their relations with the suppliers (4.3);
- the diagonal and the conditional failure in every reading, and the failure of the patch rule for a reading given as a parameter, with its dyadic instance (Layer 5); its instance modulo m is PlanarPricesInPositiveCharacteristic §2.5, which 5.2 cites.

Stated by other roadmaps and not restated here:

- ArithmeticTensorPricesPartII §8.1: scales, derivability, presentations and their fastness, hosts, wirings, fast hosts, soups, validity, group sparsity, smallness and fastness of types A and B, maps, connectedness and the area identity along distinct stubs, local rules with weights in {−1, 0, 1} and their smallness, partition functions and patches, the bounds of the patch rule, kits over a finite Δ, configurations, cost gates, slabs and compressions, all in the dyadic reading (3.2–3.4 widen the carriers of the rules, kits and slabs); its inputs (a)–(e), among them (b), from the crossing rule with integer errors to the patch rule; the first step of its route; and its statement, the failure of the two-error crossing rule.
- PlanarPricesInPositiveCharacteristic §2.1: the reading modulo m, whose five changes are the instances of 1.2, 3.1, 3.2 and 3.4, and its API, whose integrality of values and composition of nearness modulo m are the instances of 3.1(b) and 1.2(b)(i); §2.2: environments and tests, flows exposed on a list of distinct stubs and open lifts along such a list (the instances of 2.1), limited maps, partitions into connected blocks, arcs, k-sparseness, the crossing number, panels with b ≥ 1 terminals (and that a panel is limited by 0), cuts for distinct names and block size K ≥ 1 (the instances of 2.3), amounts, and the seven classes; §2.3: pieces; §2.4: the inputs modulo m; §2.5: the failure of the patch rule modulo every m ≥ 2, cited by 5.2 as its instance modulo m; Layer 3: exact resolutions of the crossing modulo m, which take the place of the crossing rule modulo m.
- PlanarMaps §§1.1–1.2 (combinatorial maps and their connectedness) and LaplacianSpectraAndSpanningTrees §11.3 (minors) are used for comparison only (2.2).
- The routes of the classes and the inputs, the step from the crossing rule to the patch rule, the calculus of the bit language, grammars, and the regularity of looms are planned for the later parts of this roadmap (Downstream consumers).

The manuscript OAI26 gives a diagonal argument of another kind in its §16 (p. 77). Supposing that the spectral flats over a finite field have bounded dimension, it compares two tensors with one set of external legs: that of an exact network made of many copies of one weighted run of a universal machine, attached to the legs as a controller program a prescribes, and that of a network in which groups of these copies are replaced by a smaller approximating network; a is selected only after that network is fixed, and the comparison gives Z(a) = Ẑ(a) + I, the first tensor exceeding the second by the identity on the legs. No statement here rests on it. The docstrings of the folder D name two further write-ups of the same collection, "Exponential approximate stabilizer rank and Pauli tests for product states" and "Robust Euclidean tensor costs and coefficient lower bounds for arithmetic circuits", as the models of the patch rule, the compression and the separator; neither is listed among the repository's manuscripts, and neither is cited.

## Exact supplier contracts

### From Mathlib

- `ZMod` (`Mathlib/Data/ZMod/Defs.lean`): congruences of expansions modulo m (1.1).
- `AddCircle` (`Mathlib/Topology/Instances/AddCircle/Defs.lean`) with its normed group structure and `AddCircle.norm_eq` (`Mathlib/Analysis/Normed/Group/AddCircle.lean`), `round_le` (`Mathlib/Algebra/Order/Round.lean`) and `norm_add_le` (`Mathlib/Analysis/Normed/Group/Basic.lean`): the circle comparison and the triangle inequality of nearness (1.2). `AddCircle.norm_eq` gives the norm of the class of x as |x − round(x/p)·p|.
- `Nat.clog` (`Mathlib/Data/Nat/Log.lean`) and `Int.testBit` (Batteries, `Batteries/Data/Int.lean`, imported by Mathlib): binary presentations and two's complement digits (1.4).
- `Multiset`, `finsum` and `finprod`: multisets of rows, records and labels, and the finite sums and products of values (Layer 3).
- `LinearMap` over ℚ: limited maps, through PlanarPricesInPositiveCharacteristic §2.2.
- `Filter.atTop`: "for all large w" in the patch rule (3.2).
- `Function.Involutive` and `Relation.ReflTransGen`: the involution of a port map and connectedness (Layer 2); `Fin.rev`: the two ends of a cable read in opposite orders (3.1); `Pi.single`: the slots of an emission (1.4).

### From Tau Ceti

- Nothing at the pin: Tau Ceti has no port maps, soups, derivations or patch rule. Connectedness of combinatorial maps in PlanarMaps §1.2 is that of `TauCeti.PermutationTriple.IsConnected` (`TauCeti/Combinatorics/PermutationTriple/Basic.lean`), which asks for at least one dart (2.2).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: every definition listed under Conventions, "Inherited objects", in the dyadic reading, assumed as stated there, its local rules, kits and slabs being the instances of 3.2–3.4 with weights in {−1, 0, 1} and finite Δ; its ε-nearness modulo 2, of which 1.2 is the dyadic instance; the inputs (a), (c), (d) and (e), assumed as theorems (4.2, 4.3, 5.2); the input (b) and the first step of the route, for the crossing form in 5.2.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.1: the five changes (i)–(v) of the reading modulo m, which 1.2, 3.1, 3.2 and 3.4 reproduce as instances, and its API, of which 3.1(b) and 1.2(b)(i) are the instances; §2.2: the vocabulary of port maps (Layer 2, 3.5), its flows and open lifts along distinct stubs being the instances of 2.1, its panels with b ≥ 1 terminals (2.1), its cuts, which are those of 2.3 for distinct names and K ≥ 1 (2.3, 4.1), and the classes (a)–(g) (4.1); §2.3: pieces with small rules (3.2); §2.4: the inputs (a_m), (c_m), (d_m) and (e_m) (4.2, 4.3); §2.5: the failure of the patch rule modulo every m ≥ 2 (5.2).

### From TauCetiRoadmap.PlanarMaps

- §1.1: combinatorial maps with fields σ and α on a finite dart type; §1.2: their connectedness (2.2).

### From TauCetiRoadmap.LaplacianSpectraAndSpanningTrees

- §11.3: minor models of simple graphs, with connected, pairwise disjoint branch sets (2.2).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Modules of the folders D and FF named per section.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, November 24, 2026 edition. §16, "A diagonal argument on the external wires" (p. 77). Unrefereed; cited only to record that its diagonal argument is not the one of this roadmap.
