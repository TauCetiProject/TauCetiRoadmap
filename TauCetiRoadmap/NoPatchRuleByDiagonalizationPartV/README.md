# Roadmap: no patch rule by diagonalization, Part V — sorting on the cube and the host diagonal

**Summary.** The end goals this roadmap serves are, given named inputs, the two statements of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields (for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds) and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule proved by the diagonal argument of NoPatchRuleByDiagonalization, modulo a prime through the planar input of PlanarPricesInPositiveCharacteristic and dyadically through ArithmeticTensorProductFormula; this part, the fifth of the ten parts of that roadmap, proves the first input of the argument, the host diagonal, in every reading at once.

The host diagonal says that at every scale one fast host on the hypercube {0, 1}^L of processors exceeds by exactly 1, at some input, every soup small and fast of type B, a soup being a signed sum, over the multisets of rows that respect a cap, a window for the exponent sum and a threshold at each coordinate, of the products of their weights, each product multiplied by 2^e in the dyadic reading and by [e = 0] in a reading modulo m, e being the exponent sum of the multiset. The host built here reads at each processor a guessed state and the states of its L neighbours, and accepts exactly the certified states; the certificates are traces of sorting and shifting networks on the hypercube, and exactly one trace passes the check from the neighbours.

The headline theorems:

- *Checks from the neighbours.* For every set α and every network on 2^(L+h) positions whose layers update each position from itself and its partner across one bit, a family of traces of blocks of 2^h values, one at each processor, passes the local check at every processor if and only if it is the true trace; for the bitonic sorter it passes the sorted check if and only if moreover the input is ascending.
- *Totals per address.* Let letters, each an address with an integer amount, be linearly ordered so that the letters of one address are consecutive, and let every address have a limit ℓ ≥ 0. Integers z_0, …, z_(2^b−1) on an ascending array of 2^b letters pass the scan (z_i is the amount of the i-th letter, plus z_(i−1) when i ≥ 1 and the (i − 1)-th letter has the same address; and the last z of every run of one address is at most the limit of that address) if and only if they are the running sums per address and the total at every address is at most its limit.
- *The pin form.* At every scale one fast host V has, for every soup S small and fast of type B, an input x at which its pin counts are C_i(x) = [i = 0] + c_i(x) for every pin i, c_i(x) being the signed count of the multisets valid at x of exponent sum −i.
- *The host diagonal.* Hence, for every reading φ, the host V and every soup S small and fast of type B have an input x with V_φ(x) = 1 + S_φ(x).

NoPatchRuleByDiagonalization supplies scales, the bit language, soups, hosts and the reduction of the host diagonal to pin counts; NoPatchRuleByDiagonalizationPartIV the calculus of costs, permissions at short addresses and the order of monomials; BooleanCircuitsAndBitArithmetic the bitonic sorting network, cell-by-cell checking and totals per key; NoPatchRuleByDiagonalizationPartII the constancy of a function on the hypercube that is unchanged across every coordinate.

## How to read the build

Layer 0 states the size budgets at a scale, which every cost clause below closes with. Layers 1–3 hold the sorting and checking on the hypercube: the bitonic list and its trace, networks laid out in blocks over the processors and checked from the neighbours (the sorter and the cyclic shift among them), and totals per address by sorting and one scan. Layer 4 builds packets, plans and the universal signed count, and Layer 5 the host and its pin counts. Layer 6 gives tapes, faithful emissions and capsules, Layer 7 the simulation of a soup by an input of permissions, and Layer 8 the host diagonal.

## Conventions

- **Scales.** A scale is that of NoPatchRuleByDiagonalization §1.3 (after ArithmeticTensorPricesPartII §8.1): natural numbers f, T with 10^5000 ≤ f < T and T^f < 2^T, B(i) = 2^(iT), L = B(10^6), N = 2^L, n = B(peak) and D = N², with peak = 10^1000 and gap = 10^900. Processors are the words p ∈ P = {0, 1}^L, ν(p, j) is the neighbour of p across j < L (p with the coordinate j changed), an input is x : P → {0, 1}, a pin is i ∈ {0, …, D}, a header is h = (p, β, i) ∈ P × {0, 1} × {0, …, D}, and cable contents are c ∈ {0, 1}^(L×n).
- **Notation.** Divisions of natural numbers are floors, so gap/30 = ⌊10^900/30⌋. For naturals a, b, a ⊕ b is the exclusive or of their binary digits. [P] is 1 if P holds and 0 otherwise; #X is the number of elements of X. The *site* of a word p ∈ {0, 1}^L is σ(p) = Σ_(j<L) p_j·2^j, so σ(ν(p, j)) = σ(p) ⊕ 2^j. Witness: for L = 2 and p = (p_0, p_1) = (1, 0), σ(p) = 1, and ν(p, 1) = (1, 1) has site 3 = 1 ⊕ 2. On positions {0, …, 2^b − 1}, i⁻ = i − 1 for i ≥ 1 and 0⁻ = 2^b − 1.
- **Constants.** span = B(10^610) (the bits of a label); ā = B(10^600) (the notes of a payload; the cost of soups fast of type B); k̄ = B(10^700) (the rows of a script; the cost of the test of legality); q̄ = B(30000) (the length of a row of a script; the width of soups fast of type B); ch = (peak − gap/20)·T and qh = (peak − gap/10)·T, so that 2^ch = B(peak − gap/20) and 2^qh = B(peak − gap/10). An *amount* is an integer z with |z| ≤ 2^span.
- **Presentations and numbers.** Derivability with width w and cost k, presentations, their lengths and fastness, easy maps and emissions are those of NoPatchRuleByDiagonalization §1.4. An integer of absolute value at most 2^m is presented by its m + 2 low two's-complement digits (NoPatchRuleByDiagonalizationPartIV §2.1): weights with m = 0, amounts with m = span, accumulators with m = L + ch + span. Every set built below from words, bits, such integers, processors, pins and numbers below a bound, by pairs, finite families, an added element "none" and disjoint unions, carries the presentation that NoPatchRuleByDiagonalizationPartIV §2.1 builds from those of its components, in the order written. The *number* of an element of a presented set is the natural number whose binary digits, in a fixed numbering of the coordinates, are its presentation bits (NoPatchRuleByDiagonalizationPartIV §3.5); distinct elements have distinct numbers. Witness: on span + 2 digits the amount 1 has number 1 and the amount −1 has number 2^(span+2) − 1, so numbers do not order amounts by value.
- **Generality.** Layer 1, 2.1–2.4, 3.1–3.3 and Layer 6 hold for all natural numbers L, h, ch and span (processors being then the words {0, 1}^L, with the same sites and neighbours), 2.1–2.2 for every set α of values, and 3.2(a) for every set of addresses with nonnegative limits; the scale's values are their instances in the later layers. The cost clauses 2.5 and 3.4 and everything in Layers 0, 4, 5, 7 and 8 are stated at a scale.
- **Costs.** Every cost is an upper bound; the value stated is the one the formal library proves, and a sharper bound may stand beside a stated one, never in its place. A cost clause that names no width holds at every width w, the same in its hypotheses and its conclusion. ck(ℓ, k, k′; h, d) = 2^h(ℓ(2k + 2) + 1) + d(2^h(ℓ(k + k′ + 2) + 1) + 1) + 1 is the cost of the check of a network (2.5) and tr(k; h, d) = (d + 1)(2^h(k + 1) + 1) the cost at which the traces of a network of depth d on blocks of 2^h values are fast when the values are fast with cost k (NoPatchRuleByDiagonalizationPartIV §2.2).
- **Routes.** "Route detail: in full" says that the route written in the section is complete from Mathlib, Tau Ceti, the cited sections and earlier sections. "Route detail: an outline" says that the statement is exact and that the route names the steps of the formal library in order: the cost clauses 2.5, 3.4, 4.5, 5.4 and 7.2 are outlines, each composing the rules of NoPatchRuleByDiagonalizationPartIV Layers 1–3 and NoPatchRuleByDiagonalizationPartIV §7.4 and closing with inequalities of Layer 0 named in it.
- **Numbering.** Section N.m holds the statements that the other parts of this roadmap cite as Part V §N(x), x being the m-th letter: §2(b) is 2.2 and §6(c) is 6.3. Four places differ: the budgets §9 are Layer 0 (0.1–0.5), which the cost clauses need first; §5(c)(i), the fastness of the host, is 5.4; 7.5, the pin form of the host diagonal, has no letter; and §8, which has no lettered parts, is 8.1.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Bat is its file lean/OAI/NumberTheory/Transcendence/Shared/Batcher.lean and D its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration. "Proved in OAI26lib at …" says that the statement of the section has a declaration with a closed term there, at the declarations named. For 2.2, 2.3(b), 3.1, 3.2(b) and 3.3 those declarations are the instances at a scale (L the scale's L, and in 3.1–3.3 also ch and span the scale's), and the statements for all L, h, ch and span of the Generality above rest on the routes written here, which use no scale. Nothing here rests on a step that is not written here or in a cited section.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and in the namespace of this roadmap, the headline theorems: the check from the neighbours 2.2 (`Network.check_iff`), the sorted check 2.3(b) (`checkSorted_iff`), the scan 3.2(a) (`scan_iff`), the pin form 7.5 (`exists_fast_host_pinCount`) and the host diagonal 8.1 with one host for every reading (`hostDiagonal`). The first three need only arrays on {0, …, 2^b − 1} and words in {0, 1}^L, with the definitions of 1.1 and Layer 2 named in their sections. The last two use the objects of NoPatchRuleByDiagonalization §§1.1, 1.3, 1.4 and 3.1 (readings and their exponent weights, scales, wirings, derivability, presentations with their fastness, easy maps and emissions, soups with their validity, values, smallness and fastness of type B, hosts with their pin counts, values and fastness), restated there as that roadmap restates them in its own Lean file, since a roadmap file imports no other; they remain that roadmap's. They are `Reading` with `Reading.weight`; `Scale` with `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input`, `Scale.Cables`, `Scale.IsWiring`, `Scale.inputBits` and `Scale.argumentBits`; `Derivable` and `IntDerivable`; `Presentation` with `Presentation.bitSet`, `Presentation.Fast`, `Presentation.Easy` and `Presentation.Emits`; `Soup` with `Soup.exponentSum`, `Soup.Valid`, `Soup.value`, `Soup.SmallB`, `Soup.Fast` and `Soup.FastB`; `Host` with `Host.pinCount`, `Host.value` and `Host.Fast`; and the signed counts of NoPatchRuleByDiagonalization §3.1, `Soup.signedCount`. The host V of 5.3 is not defined there: its table reads states through their presentations and the packing of 5.2, so the statements as they name V (5.3, 5.4, the host of 7.5 and the last clause of 8.1) are made in this README alone, and for 7.5 and 8.1 the Lean file states their consequence that some fast host, the same for every reading, has the property. No constant is evaluated there.

## Layer 0: Size budgets at a scale

Every cost clause below closes with an inequality between natural numbers built from the scale. This layer states them in the forms the cost clauses use: the lengths of presentations and the depths of networks are replaced by the bounds named with them. Each section is a theorem: the inequalities it lists hold at every scale. Six of the 48 are statements or steps written in the formal library (requests_le, width_le twice and reqs_card_le of D/HostPacket.lean, length_ok of D/HostVerify.lean, exists_session of D/HostSimulate.lean); the other 42 are goals that the library's proofs close without printing them, and their forms here are reconstructions from the cost formulas of the rules applied. Of these 42, 35 say that a cost reached is at most its budget, and 7 are conditions on sizes (the room in a block of letters, the span bits of a label, the bound 2^span of an amount).

Route, common to the five sections: substitute the named bounds. Each left side is then a polynomial in T and the B(i) with nonnegative integer coefficients of sum C below 10^2003 and of degree at most 2 in T, so it is at most C·T²·B(i₀), the value of the grade (0, i₀, 2, C), for its largest index i₀. As C ≤ 10^5000 and 2 < 10^5000, the order of monomials at a scale (NoPatchRuleByDiagonalizationPartIV §8.1(b), the case of equal powers of N and a smaller power of B) puts this value below B(j), the value of the grade (0, j, 0, 1), whenever i₀ < j. Four inequalities have a power of two of a large number on the right; they hold after taking log₂ of both sides, as polynomial inequalities of the same kind: 10^710·T + 1 < B(1), B(10^6) + 10^1001·T < B(10^610) and 2B(10^6) + 1 < B(10^610). In each of the other 44, i₀ is below the index j on the right by at least 30000.

### 0.1 Presentations of pins, headers, cables and arguments

Prove, at every scale:

- (⌈log₂(D + 1)⌉ + 3)·3 ≤ B(10^8), where ⌈log₂(D + 1)⌉ = 2L + 1: the pins are fast with cost B(10^8);
- L + B(10^8) + 3 ≤ B(10^9): the headers are fast with cost B(10^9);
- L(n + 1) ≤ B(peak + 10^8): the cable contents are fast with cost B(peak + 10^8);
- B(10^9) + B(peak + 10^8) + 1 ≤ B(peak + 10^9): the arguments (h, c) of a host are fast with cost B(peak + 10^9).

Locator: OAI26lib, D/HostCodec.lean (Scale.pin_len, Scale.header_len, Scale.cables_len, Scale.fast_pinCodec, Scale.fast_headerCodec, Scale.fast_cablesCodec, Scale.fast_invocCodec), the four steps closing the last four declarations.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route detail: in full, by the common route above; D + 1 = 2^(2L) + 1 lies in (2^(2L), 2^(2L+1)], so ⌈log₂(D + 1)⌉ = 2L + 1.

**Checks.**

- *The room for cables.* L·n = B(peak + 10^6), so the bound L·n ≤ B(peak) would be false; the index peak + 10^8 leaves room 10^8 − 10^6 above it (computed).

### 0.2 Letters, certificates and the cargo check

With d_S ≤ (L + ch)² and d_H = L + ch the depths of the sorter and of the shift on 2^(L+ch) positions, ℓ_a, ℓ_m ≤ B(10^612) the lengths of the presentations of addresses and of amounts, ℓ_l ≤ B(10^613) and ℓ_b ≤ B(10^614) those of letters and of pairs (letter, accumulator), and g = L + ch + span, prove at every scale:

- span + 2 ≤ B(10^611) (boxes);
- 3(B(10^611) + 3(15 + L) + 5) + 5 ≤ B(10^612) (addresses);
- 7·span + 37 ≤ B(10^612) (amounts);
- 2B(10^612) + 1 ≤ B(10^613) (letters);
- 7(L + ch + span) + 37 ≤ B(10^613) (accumulators);
- 2B(10^613) + 1 ≤ B(10^614) (pairs of a letter and an accumulator);
- tr(B(10^613); ch, d_S) + 2^ch(B(10^613) + 1) + tr(B(10^614); ch, d_H) + 2 ≤ B(peak − gap/30) (certificates), of leading term B(peak − gap/20 + 10^614 + 10^6);
- 9ℓ_a + 5ℓ_m + 33 ≤ B(10^615) (the comparison of two letters);
- 3(L + ch) + 4ℓ_a + 2 ≤ B(10^615) (a cut);
- (g + 3)((g + 3)(B(10^615) + 5) + 3) + B(10^615) + 6(g + 3) + 3 ≤ B(10^620) (one step of the scan);
- ck(ℓ_l, 1, B(10^615) + 7; ch, d_S) + ck(ℓ_b, 1, 3(L + ch) + 3; ch, d_H) + 2^ch(B(10^620) + 1) + 2 ≤ B(10^1020) (the cargo check), of leading term B(peak − gap/20 + 10^620).

Locator: OAI26lib, D/HostCargo.lean (fast_box, fast_addr, fast_amt, fast_letter, Cargo.fast_acc, Cargo.fast_bundle, Cargo.fast_cert, Cargo.test_letter_le, Cargo.test_step, Cargo.test), one step of each, two of Cargo.test_step.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route detail: in full, by the common route above.

**Checks.**

- *Certificates.* On the left, the sorter term (L + ch)²·2^ch·B(10^613) has index peak − gap/20 + 10^613 + 2·10^6, and the shift term (L + ch + 1)·2^ch·B(10^614) has index peak − gap/20 + 10^614 + 10^6, the larger of the two; the room below peak − gap/30 is gap/20 − gap/30 − 10^614 − 10^6, about 1.7·10^898 (computed).

### 0.3 Packets, plans and requests

With ℓ_D ≤ B(10^620) the length of the presentation of data and κ = (ℓ_D + k̄)² the number of requests of a packet (4.2), prove at every scale:

- span + 3(B(10^612) + 1) + ā(B(10^611) + B(10^612) + 2) + 40 ≤ B(10^615) (payloads);
- B(10^615) + B(10^700)(B(30000) + 1) + 1 ≤ B(10^710) (packets);
- 3B(10^9) + B(10^615) + 2 ≤ B(10^620) (data);
- κ = (ℓ_D + B(10^700))² ≤ B(10^710);
- κ ≤ 2^(B(1)), hence ⌈log₂ κ⌉ ≤ B(1), and ⌈log₂ κ⌉ + 2B(30000) ≤ L (the addresses of requests fit in a processor);
- (B(peak − gap/10) + 1)(B(10^710) + 1) ≤ B(peak − gap/15) (plans);
- (B(peak − gap/10) + 1)(ā + 3 + κ) + 1 ≤ B(peak − gap/20) (the letters of a header and a plan fit in a block);
- N(B(peak − gap/10) + 1)κ ≤ 2^span (the credit outweighs every request);
- 12(B(peak − gap/10) + 1) ≤ B(10^1020) (the weight of a plan).

Locator: OAI26lib, D/HostPacket.lean (fast_payload, fast_packet, fast_data, requests_le, width_le, fast_plan, allot, reqs_card_le, digits_weight).

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route detail: in full, by the common route above; the bounds κ ≤ 2^(B(1)) and N(…)κ ≤ 2^span hold after log₂, as 10^710·T + 1 < B(1) and B(10^6) + 10^1001·T < B(10^610).

### 0.4 States, sites and the host

With d_Q ≤ (L + qh)² the depth of the sorter on 2^(L+qh) packets, ℓ ≤ B(peak − gap/40) the length of the presentation of states and ℓ_p ≤ B(10^710) that of packets, prove at every scale:

- B(peak − gap/15) + tr(B(10^710); qh, d_Q) + B(peak − gap/30) + 2 ≤ B(peak − gap/40) (states);
- B(10^9) + (L + 1)(B(peak − gap/40) + 1) + 1 ≤ B(peak − gap/50) (sites);
- 2ℓ < n (two states fit a cable);
- ck(ℓ_p, 0, 3ℓ_p + 13; qh, d_Q) + 2^qh(2ℓ_p + 1) + B(10^1020) + 2 ≤ B(10^1030) (the site check);
- B(10^1030) + B(10^1020) + 1 ≤ B(10^1100) (the sign);
- 2Ln + 4L + B(peak − gap/50) + B(10^1100) + 2B(peak + 10^9) + 6 ≤ B(10^1200) (the host), where L·n, 2L + 1 and B(peak + 10^9) bound the lengths of the presentations of cable contents, of pins and of the argument of a host.

Locator: OAI26lib, D/HostVerify.lean (fast_state, fast_site, length_ok, test_pass, digits_sign, verifier_fast).

*Needs:* 0.1; NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route detail: in full, by the common route above.

**Checks.**

- *The ladder.* The sizes grow along ordinary seats B(peak − gap/10) < plans B(peak − gap/15) < letters per block B(peak − gap/20) < certificates B(peak − gap/30) < states B(peak − gap/40) < sites B(peak − gap/50) < n = B(peak), and two states fit a cable. The rooms of the five inequalities, the index on the right less the largest index on the left, are about 3.3·10^898 (plans), 5.0·10^898 (letters), 1.7·10^898 (certificates), 8.3·10^897 (states) and 5.0·10^897 (sites); the least is at the site, gap/40 − gap/50 − 10^6 = gap/200 − 10^6 (computed).
- *Degree and size.* After substitution, every left side of Layer 0 has degree at most 2 in T and coefficients summing to a number of at most 2002 digits; the largest coefficient is 15·(peak − gap/10)², at T²·B(peak − gap/10 + 10^710), from qh² in the site check of 0.4, and (peak − gap/20)², from ch², enters with coefficient at most 10, in the cargo check of 0.2 (computed for all 48, the four with a power of two on the right in their log₂ forms).

### 0.5 Simulation of a soup

With ℓ_D ≤ B(10^620) the length of the presentation of data, prove at every scale:

- ā ≤ span, used six times: for the boxes and the row labels padded to span bits, for the destinations and the amounts of notes, and, between exponents of 2, 2^ā ≤ 2^span for the amounts of notes and the exponents of rows;
- ā·(length of the presentation of coordinates) + ā ≤ B(10^610), that length being at most ā;
- N·B(peak − gap/10) ≤ 2^span (a cap of type B is an amount);
- D + 1 ≤ 2^span (a pin is an amount);
- ā ≤ B(10^620), used twice;
- (span + 2)(ā + 3) ≤ B(10^620);
- B(10^610) ≤ B(10^620);
- 2L + B(10^620) + 1 ≤ B(10^630);
- B(10^610) ≤ B(10^630);
- 2ℓ_D + ℓ_D(B(10^620) + 2) + ℓ_D(B(10^630) + 2) + ā + B(10^9) + 6 ≤ B(10^700) (the test of legality), of leading term B(10^630 + 10^620);
- 4 ≤ B(30000) (the rows of scripts are at least as long as the width).

Locator: OAI26lib, D/HostSimulate.lean (Sim.box, Sim.notes, Sim.easy_notes, Sim.exponent, Sim.row, Sim.cap, Sim.pin, Sim.easy_three, Sim.easy_row, Sim.easy_exterior, Sim.test_legal, Sim.exists_session).

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route detail: in full, by the common route above; the two bounds by 2^span hold after log₂, as B(10^6) + 10^1001·T < B(10^610) and 2B(10^6) + 1 < B(10^610).

**Checks.**

- *The least room.* 4 ≤ B(30000) has room exactly 30000 between the indices 0 and 30000, the least among the polynomial inequalities of Layer 0 (computed).

### Examples

The ladder of presentation costs from seats to sites; the cable contents at index peak + 10^8 rather than peak; the least room at the site and at 4 ≤ B(30000).

### Dependencies

0.1, 0.2, 0.3 and 0.5 use NoPatchRuleByDiagonalization §1.3 and NoPatchRuleByDiagonalizationPartIV §8.1; 0.4 uses 0.1 and the same. No other layer is used, and every cost clause below uses this layer.

## Layer 1: The bitonic list and its trace

Throughout, α is a linear order, b ∈ ℕ, and an array is x ∈ α^(2^b), indexed by the positions 0, …, 2^b − 1.

### 1.1 The bitonic list sorts

Define, for j < b and a ∈ ℕ, the *layer* (j, a): it sends x to x′ with x′_i = min(x_i, x_(i⊕2^j)) when bits j and a of i agree and x′_i = max(x_i, x_(i⊕2^j)) otherwise. Define the *bitonic list* Λ_b: for a = 1, …, b in turn, the layers (a − 1, a), (a − 2, a), …, (0, a); it has b(b + 1)/2 ≤ b² layers. The *trace* of x is x^(0) = x and x^(t+1) = the t-th layer of Λ_b applied to x^(t), for t < b(b + 1)/2.

A layer (j, a) with a ≠ j, in particular every layer of Λ_b, where j < a, acts as the composition, in any order, of the 2^(b−1) comparators joining i and i + 2^j for the i < 2^b whose bit j is 0, each putting the minimum on i when bit a of i is 0 and on i + 2^j otherwise: as a ≠ j, bit a is the same at i and i + 2^j, so exactly one of the two positions has bits j and a in agreement. Their wires are disjoint (Tau Ceti `TauCeti.ComparatorNetwork.apply_append` composes them). The layer (j, j) is no comparator: its two bits coincide, so every position takes the minimum of itself and its partner. So read, Λ_b is the directed form of the bitonic sorting network of BooleanCircuitsAndBitArithmetic §8.4 with its h equal to b and its m equal to a: in phase a the strides run a − 1, …, 0, and bit a is the same on the two wires of a comparator since a > j.

Prove: the last array of the trace of x is ascending, and it is x∘π for a permutation π of the positions; for every monotone f : α → α′ into a linear order, the last array of the trace of f∘x is f applied to the last array of the trace of x. This is Batcher's sorting of 2^b numbers by bitonic sorters in b(b + 1)/2 levels (Batcher, pp. 309–310), in the directed form of BooleanCircuitsAndBitArithmetic §8.4.

Proved in OAI26lib at Bat (Batcher.merge, Batcher.sort, Batcher.sort_map, Batcher.sort_perm, Batcher.sort_bits, Batcher.sort_monotone, Batcher.comparatorLayer_eq, Batcher.layers, Batcher.length_layers, Batcher.layers_fold), which proves the bound b² on the number of layers; the exact count b(b + 1)/2 is the depth that BooleanCircuitsAndBitArithmetic §8.4 states. Lean: the bitonic list is `bitonicList`, each layer a pair (j, a) with j < b.

*Needs:* BooleanCircuitsAndBitArithmetic §8.4; ComparisonSortingAndSelection §§4.1 and 4.2; Tau Ceti `TauCeti.ComparatorNetwork.apply_append`, `TauCeti.ComparatorNetwork.exists_perm_apply`, `TauCeti.ComparatorNetwork.apply_comp_of_monotone`.

Route: by the identification above, the last array of the trace is the output of the directed bitonic sorting network, which sorts every linear order (BooleanCircuitsAndBitArithmetic §8.4); it is a rearrangement of the input (ComparisonSortingAndSelection §4.1, Tau Ceti `TauCeti.ComparatorNetwork.exists_perm_apply`) and commutes with monotone maps (ComparisonSortingAndSelection §4.2, Tau Ceti `TauCeti.ComparatorNetwork.apply_comp_of_monotone`). The formal library proves the same facts directly: a recursive merge and sort with a direction bit; a Boolean array on 2^b wires whose k ones form a cyclic interval splits, under the comparison at distance 2^(b−1), into two such arrays with max(k − 2^(b−1), 0) ones (the minima) and min(k, 2^(b−1)) ones (the maxima); hence every Boolean array is sorted; threshold maps lift this to α; and the list of layers folds to the recursive sort. Route detail: in full.

**Checks.**

- *A computed trace.* Λ_2 = (0, 1), (1, 2), (0, 2), and the trace of (3, 1, 2, 0) is (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3).
- *Small sizes.* For b ≤ 4, Λ_b sorts every Boolean array (all 2^16 arrays at b = 4), and Λ_b has 0, 1, 3, 6, 10 layers; b = 0 has no layer, and the trace of x is (x) (computed).
- *The direction bit.* Putting the minimum on the smaller index in every layer, whatever bit a says, does not sort: with the strides of Λ_2 the trace of (3, 1, 2, 0) ends at (0, 2, 1, 3) (computed).
- *Layers as comparators.* For b ≤ 3 and values in {0, 1, 2}, each layer (j, a) with a ≠ j and a ≤ b + 1, every layer of Λ_b among them, equals the composition of its 2^(b−1) directed comparators on every array (computed).
- *A layer that is no comparator.* For b = 1 the layer (0, 0) sends (0, 1) to (0, 0), both positions taking the minimum, while the layer (0, 1) of Λ_1 sends it to (0, 1). For b ≤ 3, j < b, a ≤ b + 1 and values in {0, 1, 2}, the layer (j, a) keeps the multiset of values of every array exactly when a ≠ j (computed). The sorting theorem never meets this case: Λ_b has no layer with a = j.

### 1.2 Traces are determined by their steps

Prove: a sequence (w_t), t ≤ b(b + 1)/2, of arrays is the trace of x if and only if w_0 = x and w_(t+1) is the t-th layer of Λ_b applied to w_t for every t < b(b + 1)/2.

Proved in OAI26lib at Bat (Batcher.logbook, Batcher.logbook_succ, Batcher.eq_logbook_iff).

*Needs:* 1.1.

Route: induction on t. Route detail: in full.

### 1.3 Partners in aligned blocks

For natural numbers s, h, j and r < 2^h, with i = 2^h·s + r: i ⊕ 2^j = 2^h·s + (r ⊕ 2^j) if j < h, and i ⊕ 2^j = 2^h·(s ⊕ 2^(j−h)) + r if j ≥ h. This is the partner clause of BooleanCircuitsAndBitArithmetic §8.4 (its second clause, with its g equal to h), stated there for the indices of the network and used here for all natural numbers s.

Proved in OAI26lib at Bat (Batcher.partner, Batcher.partner_local, Batcher.partner_cross).

*Needs:* BooleanCircuitsAndBitArithmetic §8.4; Lean core `Nat.testBit_xor`, `Nat.testBit_two_pow_mul_add`.

Route: the binary digits of 2^h·s + r are those of r below h and those of s from h on (`Nat.testBit_two_pow_mul_add`); ⊕ 2^j changes the digit j alone (`Nat.testBit_xor`), which lies in r when j < h and is the digit j − h of s otherwise. Route detail: in full.

**Checks.**

- *Both cases.* For h = 2, s = 1 and r = 1 (i = 5): j = 0 gives 4 = 4·1 + 0, j = 2 gives 1 = 4·0 + 1, and j = 3 gives 13 = 4·3 + 1; the identity was computed for all h < 4, s < 9, r < 2^h and j < 6.
- *Not an addition.* The partner is not i + 2^j: at i = 5 and j = 0 that is 6, while 5 ⊕ 1 = 4.

### Examples

The trace of (3, 1, 2, 0) under Λ_2, and under the same strides directed upwards only; the sorting of all Boolean arrays for b ≤ 4; the layer (0, 0), which is no comparator; the partners of 5 at h = 2.

### Dependencies

1.1 uses BooleanCircuitsAndBitArithmetic §8.4, ComparisonSortingAndSelection §§4.1 and 4.2 and Tau Ceti. 1.2 uses 1.1. 1.3 uses BooleanCircuitsAndBitArithmetic §8.4 and Lean core.

## Layer 2: Networks on the hypercube, checked from the neighbours

A network updates every position from itself and one partner per layer. Laid out in blocks over the processors of the hypercube, each layer reads the partner inside the own block or in the block of one neighbour, so a family of guessed traces is checked processor by processor, and only the true trace passes.

### 2.1 Networks and their runs

Define a *network on 2^b positions over a set α*: a depth d ∈ ℕ and, for each layer t < d, a bit index j_t < b and an update u_t : {0, …, 2^b − 1} × α × α → α. Its *run* on X ∈ α^(2^b) is R_0 = X and R_(t+1)(i) = u_t(i, R_t(i), R_t(i ⊕ 2^(j_t))); its *output* is R_d.

- The run is determined by X and the network; a network of depth 0 has output X.
- The bitonic list Λ_b is a network (2.3), and so is the cyclic shift (2.4); a network is not a comparator network in general, since its update may be any map.

Proved in OAI26lib at D/HostNetwork.lean (Pos, Block, Net, Net.output); the formal library carries the run as a field with its two laws, which determine it. Lean: `Network`, with the run `Network.run`; the partner i ⊕ 2^j of a position is `flipBit`.

*Needs:* nothing beyond the libraries.

Route detail: a definition; the run by recursion on t.

### 2.2 Blocks on the hypercube and the check from the neighbours

Let L, h ∈ ℕ and b = L + h, with processors P = {0, 1}^L, sites σ and neighbours ν as in the Conventions. A family x = (x_p)_(p∈P) of *blocks* x_p ∈ α^(2^h) *flattens* to X(σ(p)·2^h + r) = x_p(r), through the bijection (p, r) ↦ σ(p)·2^h + r of P × {0, …, 2^h − 1} onto {0, …, 2^b − 1}. For a network of depth d on 2^b positions, the *true trace* of p is τ_p(t)(r) = R_t(σ(p)·2^h + r), for t ≤ d and r < 2^h. A *trace* is a map from {0, …, d} to α^(2^h). A *star* at p is a family (v_∘, v_0, …, v_(L−1)) of traces, v_∘ the own one and v_j the one read across j. The *check* at p of a block y and a star v: v_∘(0) = y, and for all t < d and r < 2^h, v_∘(t + 1)(r) = u_t(σ(p)·2^h + r, v_∘(t)(r), w), where w = v_∘(t)(r ⊕ 2^(j_t)) if j_t < h and w = v_(j_t − h)(t)(r) if j_t ≥ h.

Prove: for every family of traces (v_p)_(p∈P), the check at every p of x_p and the star (v_p, v_(ν(p,0)), …, v_(ν(p,L−1))) holds if and only if v_p = τ_p for every p.

Proved in OAI26lib at D/HostNetwork.lean (bitEquiv, site, site_testBit, site_neighbor, slot, slot_val, flatten, flatten_slot, partnerIndex, xorBit_slot, Net.trace, Net.Check, Net.trace_check, Net.check_iff), for α any type. Lean: the neighbour `neighbour`, the flattening bijection `slot` with `flatten`, the true traces `Network.trueTrace` and the check `Network.Check`; the statement is `Network.check_iff`.

*Needs:* 1.3, 2.1; BooleanCircuitsAndBitArithmetic §3.4; Mathlib `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`.

Route: σ is a bijection of P onto {0, …, 2^L − 1} (`finFunctionFinEquiv` with `finTwoEquiv`), and the flattening one of P × {0, …, 2^h − 1} onto {0, …, 2^b − 1} (`finProdFinEquiv`). σ(ν(p, j)) = σ(p) ⊕ 2^j, so by 1.3 the partner of σ(p)·2^h + r in layer t is σ(p)·2^h + (r ⊕ 2^(j_t)) when j_t < h and σ(ν(p, j_t − h))·2^h + r when j_t ≥ h: exactly the entry the check reads, and the true traces pass. Conversely, by induction on t, v_p(t) = τ_p(t) for all p: at t = 0 by the first clause, and at t + 1 because the check computes v_p(t + 1) from entries of the traces at t, which are true. This is the cell-by-cell checking of BooleanCircuitsAndBitArithmetic §3.4 read through the flattening, with its cells the 2^b positions, each with the two arguments i and i ⊕ 2^(j_t) at the time t and the rule u_t(i, ·, ·), and its number of steps the depth d; that section takes finite sets of values, its induction on the steps does not use this, and α is any set here. Route detail: in full.

**Checks.**

- *Exhaustive small cases.* For (L, h, d) = (1, 0, 1), (1, 0, 2), (1, 1, 1), (2, 0, 1) and (0, 1, 2) with α = {0, 1}, and (1, 0, 1) with α = {0, 1, 2}, random bit indices and random update tables, for every input exactly one family of traces passes the check at every processor, the true one (computed by enumerating all families).
- *The star is needed.* For L = 1, h = 0 and one layer with j_0 = 0 whose update returns the partner (the exchange of the two positions), the true traces are (x_0, x_1) at the processor 0 and (x_1, x_0) at the processor 1. Reading the cross partner from the own trace instead of the neighbour's would accept at the processor 0 only traces with v_∘(1) = v_∘(0), so the true trace would fail whenever x_0 ≠ x_1.
- *No neighbour.* For L = 0 there is one processor, every partner lies in its block, and the check is the run itself.

### 2.3 The sorter and the sorted check

Let α be a linear order. The *sorter* on 2^b positions is the network whose layer t is the t-th layer (j, a) of Λ_b: j_t = j, and u_t(i, own, partner) is min(own, partner) when bits j and a of i agree and max(own, partner) otherwise. The *sorted check* at p of (y, v) is the check of 2.2 together with v_∘(d) = y.

Prove:

- (a) The run of the sorter is the trace of 1.1; its output is ascending; it has at most b² layers; Σ_i f(R_d(i)) = Σ_i f(X(i)) for every map f from α to an additive commutative monoid; and R_d = X if and only if X is ascending.
- (b) The sorted check holds at every p, for x_p and the stars of (v_p), if and only if v_p = τ_p for every p and the flattened X is ascending.

Proved in OAI26lib at D/HostNetwork.lean (sorter, sorter_depth, sorter_monotone, sorter_sum, sorter_eq_iff, CheckSorted, checkSorted_iff). Lean: `sorter` and `CheckSorted`; (b) is `checkSorted_iff`.

*Needs:* 1.1, 1.2, 2.2; Mathlib `Equiv.sum_comp`, `List.Perm.eq_of_sortedLE`.

Route: (a) 1.2 identifies the run with the trace, and 1.1 gives an ascending rearrangement X∘π, so the sum is kept (`Equiv.sum_comp`); if X is ascending, R_d and X are ascending rearrangements of each other, hence equal (`List.Perm.eq_of_sortedLE`). (b) By 2.2 the checks hold everywhere exactly when every v_p is the true trace; then v_∘(d) = y at every p says R_d = X, which is (a)'s criterion for X ascending. Route detail: in full.

**Checks.**

- *Fixed points.* For b ≤ 3 and values in {0, 1, 2}, the output equals the input exactly for the ascending arrays, and the output always has the multiset of values of the input (computed).
- *The last clause is needed.* Without v_∘(d) = y, the true traces of every input pass, ascending or not: the check alone certifies the run, not the order of the input.

### 2.4 The cyclic shift

The *shift* on 2^b positions is the network of depth b with j_t = t and u_t(i, own, partner) = partner if bits 0, …, t − 1 of i are all 0, and own otherwise.

Prove: its output is R_b(i) = X(i − 1) for i ≥ 1 and R_b(0) = X(2^b − 1), that is, R_b(i) = X(i⁻).

Proved in OAI26lib at D/HostNetwork.lean (prev, shift, shift_depth, shift_output).

*Needs:* 2.1.

Route: by induction on t, R_t(i) = X(s_t(i)), where s_t(i) is i with the bit l flipped, for each l < t, exactly when bits 0, …, l − 1 of i are all 0. If bits 0, …, t − 1 of i are 0, then R_(t+1)(i) = R_t(i ⊕ 2^t) = X(s_t(i ⊕ 2^t)) and s_t(i ⊕ 2^t) = s_t(i) ⊕ 2^t = s_(t+1)(i), the flips below t depending only on the bits below t; otherwise R_(t+1)(i) = R_t(i) and s_(t+1)(i) = s_t(i). For i ≥ 1 these flips give i − 1, a borrow passing the bit l exactly when the bits below it are 0; for i = 0 every bit flips, giving 2^b − 1. Route detail: in full.

**Checks.**

- *Computed shifts.* For b ≤ 5 the shift moves every array by one position cyclically; at b = 2 it sends (10, 11, 12, 13) to (13, 10, 11, 12). For b = 0 the depth is 0 and the output X(0) = X(2^0 − 1) agrees.
- *One bit too many.* Testing bits 0, …, t instead of 0, …, t − 1 sends (10, 11, 12, 13) to (13, 11, 13, 13), not a rearrangement (computed).

### 2.5 Costs of the checks

At a scale, let A be a set of bits on a set Σ of situations, w a width, and p(·), y(·) and v(·) a processor, a block and a star depending on the situation, α carrying a presentation of length ℓ. Say that the update of a network is *quick at p(·) with cost k′* when, for every t and r, u_t(σ(p)·2^h + r, f, g) is easy with cost k′ whenever f and g are easy with cost k.

Prove:

- (a) If y(·) and every member of the star are easy with cost k from A and the update is quick at p(·) with cost k′, the check of 2.2 is derivable with width w and cost ck(ℓ, k, k′; h, d), and the sorted check of 2.3 costs 2^h(ℓ(2k + 2) + 1) + 1 more.
- (b) If p(·) is easy with cost k, the update of the sorter is quick with cost 4k + c + 3 when the comparison of two values easy with cost k is derivable with cost c, and the update of the shift is quick with cost (L + h)(k + 2) + 2k + 1.

Proved in OAI26lib at D/HostNetwork.lean (bit_slot, Net.testCost, Net.Quick, Net.test, sorter_quick, test_sorted, shift_quick, test_slot_zero).

*Needs:* 2.2, 2.3, 2.4; NoPatchRuleByDiagonalization §§1.3 and 1.4; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8.

Route, an outline of the library's steps: the equality of two values easy with costs k and l costs ℓ(k + l + 2) (NoPatchRuleByDiagonalizationPartIV §1.8); a conjunction of m tests of cost c costs m(c + 1) (NoPatchRuleByDiagonalizationPartIV §1.4); ∧ and ⟺ cost the sum of the two costs plus 1, a selector the sum of its three costs plus 1 (NoPatchRuleByDiagonalizationPartIV §1.3). The check is the conjunction of the 2^h equalities v_∘(0)(r) = y(r) and, for each of the d layers, of the 2^h equalities of v_∘(t + 1)(r) with the update, the two joined by one ∧; the sorted check adds the 2^h equalities v_∘(d)(r) = y(r). Bit l of the position σ(p)·2^h + r is a constant for l < h and for l ≥ L + h (as for l = a in the last phase of the sorter, where a = L + h) and bit l − h of p otherwise, so it costs at most k (NoPatchRuleByDiagonalizationPartIV §1.5). The sorter's update is "own if (bits j and a of the position agree ⟺ own ≤ partner), else partner": 2k + 1 for the agreement, c for the comparison, one ⟺ and one selector. The shift's is the selector on "bits 0, …, t − 1 of the position are 0", a conjunction of t ≤ L + h tests of cost k + 1. Route detail: an outline.

### Examples

The exhaustive small cases of the check and the exchange of two positions; the shift of (10, 11, 12, 13) and its variant testing one bit too many; the sorter's fixed points for b ≤ 3.

### Dependencies

2.1 uses no other section. 2.2 uses 1.3, 2.1, BooleanCircuitsAndBitArithmetic §3.4 and Mathlib. 2.3 uses 1.1, 1.2, 2.2 and Mathlib. 2.4 uses 2.1. 2.5 uses 2.2, 2.3, 2.4, NoPatchRuleByDiagonalization §§1.3 and 1.4 and NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8.

## Layer 3: Totals per address, by sorting and one scan

Additive conditions on a distributed family of letters are checked by sorting the letters by address, keeping the running sum of each run of one address in accumulators, and comparing each position with its predecessor, which the cyclic shift brings in.

### 3.1 Letters, cargo and fitting

Let L, ch, span ∈ ℕ. A *label* is a word of span bits; a *box* is (θ, label) with θ ∈ {0, 1}; an *address* is a box, one of three *specials* 0, 1, 2, or a processor in {0, 1}^L. The *limit* ℓ(d) of an address d is θ for a box (θ, label) and 0 otherwise. A *letter* is (address, amount); its *charge* at an address d is its amount if d is its address and 0 otherwise. Letters are ordered lexicographically by the number of their address and then the number of their amount, addresses being presented as the disjoint union of the boxes and of the disjoint union of {0, 1, 2} and the processors. A *cargo* is a family x = (x_p)_(p∈P) of blocks of 2^ch letters; it *fits* when Σ_p Σ_r charge(x_p(r), d) ≤ ℓ(d) for every address d.

- The order of letters is linear, and the letters with one address are consecutive in it: if l ≤ m ≤ n and l and n have the same address, so has m.
- Limits are 0 or 1; a letter's charge at its own address is its amount, and 0 at every other address.

Proved in OAI26lib at D/HostCargo.lean (span, ch, Label, Box, Addr, Amt, Letter, threshold, limit, limit_nonneg, charge, charge_self, charge_eq_zero, Fits, Letter.rank, Letter.addr_middle).

*Needs:* NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5.

Route: the numbers are injective (NoPatchRuleByDiagonalizationPartIV §3.5), so the lexicographic order is linear; if l ≤ m ≤ n, the number of the address of m lies between those of l and n, which are equal. Route detail: in full.

**Checks.**

- *Numbers are not values.* In this order (d, 1) precedes (d, −1), the amount −1 having the number 2^(span+2) − 1 on span + 2 digits; the scan uses only that the letters of one address are consecutive.

### 3.2 The scan

Let b ∈ ℕ, let A be a set of addresses with limits ℓ : A → ℤ, ℓ(d) ≥ 0 for every d, and let letters, each with an address in A and an integer amount, carry a linear order in which the letters with one address are consecutive: if l ≤ m ≤ n and l and n have the same address, so has m. The charge of a letter at an address d is its amount if d is its address and 0 otherwise. For an ascending array a of 2^b letters and integers z_0, …, z_(2^b−1), say that there is a *cut* at i when i = 0 or a_i and a_(i⁻) have different addresses. The *step* at i: z_i = amount(a_i) + (0 if there is a cut at i, z_(i⁻) otherwise), and, if there is a cut at i, z_(i⁻) ≤ ℓ(address of a_(i⁻)). For the letters of 3.1, with b = L + ch, an *accumulator* is an integer of absolute value at most 2^(b+span).

Prove:

- (a) the step holds at every i if and only if z_i = Σ_(j≤i) charge(a_j, address of a_i) for every i and Σ_i charge(a_i, d) ≤ ℓ(d) for every address d;
- (b) for the addresses, limits and letters of 3.1 with their order, b = L + ch and accumulators z_0, …, z_(2^b−1): the step holds at every i if and only if z_i = Σ_(j≤i) charge(a_j, address of a_i) for every i and Σ_i charge(a_i, d) ≤ ℓ(d) for every address d, and these running sums are accumulators.

(b) follows from (a), since the limits of 3.1 are 0 or 1 and its order keeps the letters of one address consecutive.

Proved in OAI26lib at D/HostCargo.lean (Cargo.Acc, Cargo.Cut, Cargo.Step, Cargo.running, Cargo.steps_iff), which states (b). Lean: (a) is `scan_iff`, with the step written out in its statement.

*Needs:* 3.1; BooleanCircuitsAndBitArithmetic §10.2.

Route: (a) is the totals per key of BooleanCircuitsAndBitArithmetic §10.2, with the addresses as keys, the amounts as its values z_j and ℓ as its limits. That section takes keys in a linear order, and the addresses carry none; but in an ascending array the positions of one address form an interval (if a_i and a_k have the same address and i ≤ j ≤ k, then a_i ≤ a_j ≤ a_k, so a_j has that address too), so the addresses that occur are linearly ordered by the positions of their runs, and the array of the addresses of a is sorted for that order. The first clause of the step is its recursion, a cut standing for "the previous key differs"; the positions i⁻ with a cut at i are exactly the last positions of the runs of equal addresses (i = 0 gives the last position of the array), so the bounds are its condition at the ends of the runs; an address that occurs nowhere has total 0 ≤ ℓ(d), which is where ℓ ≥ 0 enters. (b) is (a) for the letters of 3.1 (3.1 gives the order and the limits); the running sums are accumulators, as each is a sum of at most 2^b amounts, of absolute value at most 2^b·2^span. Route detail: in full.

**Checks.**

- *Random arrays.* On 1600 random ascending arrays of 1, 2, 4 and 8 letters over three addresses with limits 0, 1 and 0 and amounts in {−2, …, 2}, the steps hold for the running sums exactly when the totals fit, and fail for every other accumulator tried (computed).
- *The last run is checked at position 0.* For the array ((d, 0), (d′, 2)) with ℓ(d′) = 1, the only cut whose bound sees d′ is at position 0, where 0⁻ = 1 and z_1 = 2 > 1: the steps fail, and the cargo does not fit.
- *Ascending is needed.* For b = 2 and the unsorted array ((d, 1), (d′, 1), (d, 1), (d′, 0)) with ℓ(d) = ℓ(d′) = 1, every position is a cut, and the accumulators (1, 1, 1, 0) satisfy the step at every position, although the totals are 2 at d and 1 at d′, and 2 > ℓ(d) = 1 (computed).
- *One letter.* For b = 0, 0⁻ = 0 and the step says z_0 = amount(a_0) ≤ ℓ(address of a_0).
- *Near the running sums.* For 300 random ascending arrays of each of the lengths 1, 2 and 4 over three addresses with limits in {0, 1, 2} and amounts in {−2, …, 2}, and every tuple (z_i) with each z_i within 1 of its running sum, the step holds at every position exactly when the right side of (a) holds (55,800 pairs over two runs, computed).
- *Nonnegative limits are needed in (a).* For b = 0, the one letter (d, 0) with ℓ(d) = 0, z_0 = 0 and a second address d′ with ℓ(d′) = −1 that carries no letter, the step holds at position 0, while the total 0 at d′ exceeds its limit (computed).

### 3.3 Certificates and the cargo check

A *certificate* is a triple: a trace of the sorter on letters, a block of 2^ch accumulators, and a trace of the shift on pairs (letter, accumulator), both networks on 2^b positions, b = L + ch. The *cargo check* at p of a block y of letters and a star of certificates is the conjunction of: the check (2.2) of the sorter for y and the first components; with Y the block of the pairs (the r-th entry of the last array of the own sorter trace, the r-th own accumulator), the check of the shift for Y and the third components; and, at every r < 2^ch, the step (3.2) at the position σ(p)·2^ch + r between Y_r and the r-th entry of the last array of the own shift trace.

Prove: the cargo check holds at every p, for x_p and the stars of a family of certificates, if and only if the certificates are the canonical ones (the true sorter traces of x; the running sums of the sorted cargo, cut into blocks; the true shift traces of the resulting pairs) and x fits.

Proved in OAI26lib at D/HostCargo.lean (Cargo.Cert, Cargo.bundle, Cargo.Check, Cargo.sorted, Cargo.totals, Cargo.message, Cargo.cert, Cargo.fits_sorted, Cargo.flatten_message, Cargo.pass_iff, Cargo.check_iff).

*Needs:* 2.2, 2.3, 2.4, 3.1, 3.2.

Route: 2.2 forces the sorter traces; their last arrays form the sorted cargo, which is ascending (2.3); 2.2 forces the shift traces, whose last arrays hold at each position the pair of its predecessor (2.4); then 3.2 forces the accumulators and the bounds; the sorted cargo fits if and only if x does, since sorting keeps the totals (2.3(a) with f the charge at d). Route detail: in full.

**Checks.**

- *One letter.* For L = 0 and ch = 0 the networks have depth 0, the certificate is (y, (z_0), ((y_0, z_0))), and the cargo check says z_0 = amount(y_0) ≤ ℓ(address of y_0), which is fitting.

### 3.4 Costs of the cargo check

At a scale, with b = L + ch, prove: the presentation of certificates is fast with cost B(peak − gap/30); if the processor, the block and every member of the star are easy with cost 1 from A at width w, the cargo check is derivable with width w and cost B(10^1020).

Proved in OAI26lib at D/HostCargo.lean (fast_label, fast_box, fast_addr, fast_amt, fast_letter, Cargo.fast_acc, Cargo.fast_bundle, Cargo.sort_depth, Cargo.sh_depth, Cargo.fast_cert, bit_threshold, digits_limit, easy_letter_iff, Cargo.test_letter_le, Cargo.test_step, Cargo.test).

*Needs:* 0.2, 2.5, 3.3; NoPatchRuleByDiagonalization §1.4; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4 and 3.5; BooleanCircuitsAndBitArithmetic §4.2.

Route, an outline of the library's steps. Certificates: the product of the presentations of the sorter trace, of the block of accumulators and of the shift trace (NoPatchRuleByDiagonalizationPartIV §2.2), with amounts and accumulators fast as signed integers (NoPatchRuleByDiagonalizationPartIV §3.4) and the first inequalities of 0.2 up to the certificates. The check: (i) 2.5 for the sorter at k = 1, the comparison of two letters being "the numbers of the addresses are in strict order, or the addresses are equal and the numbers of the amounts are in order" (NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8 and 3.5); (ii) 2.5 for the shift on pairs at k = 1; (iii) the 2^ch steps, each made of the cut ("the position is 0, or the addresses differ"), a selector, one addition and one equality of bounded integers for the recurrence, on two's-complement digits (NoPatchRuleByDiagonalizationPartIV §3.3, BooleanCircuitsAndBitArithmetic §4.2), and one comparison with the limit, which is the threshold bit of the address; (i)–(iii) are joined by ∧ and by ∀ over the positions (NoPatchRuleByDiagonalizationPartIV §1.4), and the inequalities of 0.2 close the count. Route detail: an outline.

### Examples

The order of (d, 1) and (d, −1); random scans; the last run checked at position 0; an unsorted array that passes the steps without fitting; the cargo check of one letter.

### Dependencies

3.1 uses NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5. 3.2 uses 3.1 and BooleanCircuitsAndBitArithmetic §10.2. 3.3 uses 2.2, 2.3, 2.4, 3.1 and 3.2. 3.4 uses 0.2, 2.5, 3.3, NoPatchRuleByDiagonalization §1.4, NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4 and 3.5 and BooleanCircuitsAndBitArithmetic §4.2.

## Layer 4: Packets, plans and the universal count

At a scale, a plan at each processor carries packets, one exterior and 2^qh ordinary; the admissible families of plans are counted with signs. Admissibility, apart from the order of the packets, is a single cargo condition: the letters of the plans fit.

### 4.1 Payloads, data, scripts, packets and plans

Define:

- a *note* is (box, amount), and a *payload* is (a label, a weight in {−1, 0, 1}, three special amounts, ā notes); the *note amount* of a payload at a box β is the sum of the amounts of its notes with box β;
- a *datum* is (t, payload) with t either "none" or a header;
- a *script* is a k̄ × q̄ array of bits, read as k̄ words of q̄ bits;
- a *packet* is (payload, script); packets are ordered by their numbers;
- a *plan* has an exterior seat and 2^qh ordinary seats, each holding a packet.

For a family v = (v_p)_(p∈P) of plans, its *queue* is the array of its ordinary packets, flattened as in 2.2 with h = qh, and its *weight* is the product of the weights of all its packets.

- The weight of a plan, and of a family of plans, has absolute value at most 1.
- The presentations of payloads, packets, data and plans have lengths at most B(10^615), B(10^710), B(10^620) and B(peak − gap/15). In particular the length ℓ_D of the presentation of data satisfies the bound ℓ_D ≤ B(10^620) that 0.3 and 0.5 assume, and the length ℓ_p of that of packets the bound ℓ_p ≤ B(10^710) that 0.4 assumes.

Proved in OAI26lib at D/HostPacket.lean (Weight, arity, Notes, Payload, Data, testBudget, arityGate, Script, Packet, Seat, Plan, notesAmt, ordinary, queue, weight, weights, weight_abs). The library obtains the lengths from the fastness of 4.5 (fast_payload, fast_packet, fast_data, fast_plan), a presentation fast with cost k having length at most k (NoPatchRuleByDiagonalization §1.4); the count below uses no fastness.

*Needs:* 0.1, 0.2, 0.3, 2.2, 3.1; NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5.

Route detail: definitions; the weight bound because each factor lies in {−1, 0, 1}; the lengths by a count, in full. Lengths add over pairs and families, and an option has one bit more (NoPatchRuleByDiagonalizationPartIV §2.1). A payload has span + 2 + 3(span + 2) + ā((span + 1) + (span + 2)) bits (a label of span bits, a weight of 2 digits, three amounts, and ā notes, each a box and an amount); as span + 2 ≤ B(10^611) and span + 2 ≤ 7·span + 37 ≤ B(10^612) ("boxes" and "amounts" of 0.2), this is at most the left side of "payloads" of 0.3, so at most B(10^615). A header has L + 1 + (2L + 1) = 3L + 2 bits, at most B(10^9) by "pins" and "headers" of 0.1, so ℓ_D ≤ (1 + B(10^9)) + B(10^615), within the left side of "data" of 0.3. A packet adds a script of k̄·q̄ = B(10^700)·B(30000) bits to its payload, within "packets" of 0.3, and a plan holds 2^qh + 1 = B(peak − gap/10) + 1 packets, within "plans" of 0.3.

### 4.2 Requests and permissions

Let ℓ_D be the length of the presentation of data and κ = (ℓ_D + k̄)². The *m-th request* of a datum δ and a script y, m < κ, is the word Q_m(δ, y) ∈ {0, 1}^L of NoPatchRuleByDiagonalizationPartIV §7.3, for the presentation of data, k = k̄, q = q̄ and n = L, read as a processor: it carries at fixed coordinates the binary digits of m and the two columns of the m-th ordered pair of columns, a coordinate column of the datum holding that coordinate's bit repeated q̄ times and a row column holding a row of the script, and 0 elsewhere (ℓ_D ≤ B(10^620) by 4.1, so κ ≤ B(10^710) and ⌈log₂ κ⌉ + 2q̄ ≤ L by 0.3). A packet u is *allowed* by an input x under a tag t when x is 1 at every request of ((t, payload of u), script of u). At (x, i) the *header* of p is (p, x(p), i); the exterior seat of p has this header as its tag, and the ordinary seats have the tag "none". A family v of plans is *permitted* at (x, i) when every packet of it is allowed by x under its tag.

Proved in OAI26lib at D/HostPacket.lean (requests, requests_le, width_le, request, Allowed, header, tag, Permitted) and D/DSLLift.lean (JointPairs.count, JointPairs.count_eq, JointPairs.width, JointPairs.request).

*Needs:* 0.3, 4.1; NoPatchRuleByDiagonalizationPartIV §7.3.

Route detail: definitions; the requests are those of NoPatchRuleByDiagonalizationPartIV §7.3 with the parameters fixed, which 0.3 allows with the bound on ℓ_D of 4.1.

### 4.3 Admissibility and the universal count

Define: a family v of plans is *admissible* at (x, i) when it is permitted, its queue is ascending, Σ_p Σ_seats (note amount at β) ≤ θ at every box β = (θ, label), and Σ_p Σ_seats (special amount j) ≤ 0 for j = 0, 1, 2. The *universal count* score(x, i) is the sum of the weights of the families admissible at (x, i), a finite sum since there are finitely many families of plans.

Proved in OAI26lib at D/HostPacket.lean (Admissible, score).

*Needs:* 4.1, 4.2.

Route detail: definitions.

### 4.4 The cargo of a family of plans

Define:

- the *letters* of a packet u under a tag t: (β, z) for each note (β, z) of u, (special j, special amount j) for j < 3, and (the m-th request, 1) for each m < κ;
- the *credit* of a header (p, β, i): the letter (p, −2^span) if β = 1 and (p, 0) if β = 0;
- the letters of (h, plan): the credit of h and the letters of the packets of the plan under their tags (the exterior one tagged h), placed by a fixed injection into the 2^ch positions of a block (1 + (2^qh + 1)(ā + 3 + κ) ≤ 2^ch by 0.3, with ℓ_D ≤ B(10^620) by 4.1), the other positions holding (special 0, 0);
- the *cargo* of (x, i, v): at p, the letters of (header of p, v_p).

Prove: (i) v is permitted at (x, i) if and only if the total charge of its cargo at every processor q is at most 0; (ii) v is admissible at (x, i) if and only if its queue is ascending and its cargo fits (3.1).

Proved in OAI26lib at D/HostPacket.lean (post, give, raw, allot, letters, cargo, balance, sum_letters, balance_box, balance_special, balance_pid, Reqs, hits, reqs_card_le, permitted_iff, admissible_iff).

*Needs:* 0.3, 3.1, 4.1, 4.2, 4.3; Mathlib `Fintype.sum_of_injective`.

Route: the positions outside the injection carry charge 0 at every processor and box (`Fintype.sum_of_injective`). The total at a processor q is −2^span·x(q) plus the number of triples (p, seat, m) whose request is q, which is at most N(2^qh + 1)κ ≤ 2^span (0.3, with the bound on ℓ_D of 4.1): if x(q) = 1 the total is at most 0; if x(q) = 0 it is at most 0 exactly when no request is q. Hence (i). At a box β only notes post, and the total is the sum of the note amounts at β, with limit θ; at the special j it is the sum of the special amounts j, with limit 0: (ii). Route detail: in full.

Comparison. The lookups of input bits at the requests are checked here by totals per key (Layer 3, with a credit of 2^span at every bit 1), not by the forward fill of the batched lookup of BooleanCircuitsAndBitArithmetic §10.1 or the memory traces of BooleanCircuitsAndBitArithmetic §§10.3 and 10.4.

**Checks.**

- *The credit must outweigh the requests.* With a credit of −1 in place of −2^span, a processor with bit 1 at which two requests land would have total +1, and a permitted family would fail (i); the bound N(2^qh + 1)κ ≤ 2^span is what (i) uses.

### 4.5 Costs of packets and plans

At a scale, prove: the presentations of payloads, packets, data and plans are fast with costs B(10^615), B(10^710), B(10^620) and B(peak − gap/15); the weight of a plan that is easy with cost 0 is derivable with cost B(10^1020); the letters of (h, plan) are easy with cost k + 1 when h and the plan are easy with cost k.

Proved in OAI26lib at D/HostPacket.lean (fast_payload, fast_packet, fast_data, fast_plan, easy_payload_iff, easy_packet_iff, easy_post, easy_raw, easy_letters, easy_ordinary, digits_weight).

*Needs:* 0.1, 0.2, 0.3, 4.1, 4.4; NoPatchRuleByDiagonalization §1.4; NoPatchRuleByDiagonalizationPartIV §§1.3, 2.2, 2.3, 3.3, 3.4 and 7.3.

Route, an outline of the library's steps. The presentations: NoPatchRuleByDiagonalizationPartIV §2.2 for products, families and the added element, with the headers fast with cost B(10^9) (0.1), the boxes, the amounts and the weights fast with costs B(10^611), B(10^612) and 37 (NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4, with "boxes" and "amounts" of 0.2), and the inequalities of 0.3. The weight is a product of 2^qh + 1 integers in {−1, 0, 1} (NoPatchRuleByDiagonalizationPartIV §3.3), with the last inequality of 0.3. The letters: notes and special amounts are read from the bits of the plan (NoPatchRuleByDiagonalizationPartIV §2.3); a request is easy at the cost of its tag, payload and script (NoPatchRuleByDiagonalizationPartIV §7.3); the credit is a selector on the bit of the header, one step more (NoPatchRuleByDiagonalizationPartIV §1.3); the positions outside the injection hold a constant letter. Route detail: an outline.

### Examples

The credit against two requests at one processor.

### Dependencies

4.1 uses 0.1, 0.2, 0.3, 2.2, 3.1, NoPatchRuleByDiagonalization §1.3 and NoPatchRuleByDiagonalizationPartIV §§2.1 and 3.5. 4.2 uses 0.3, 4.1 and NoPatchRuleByDiagonalizationPartIV §7.3. 4.3 uses 4.1 and 4.2. 4.4 uses 0.3, 3.1, 4.1, 4.2, 4.3 and Mathlib. 4.5 uses 0.1, 0.2, 0.3, 4.1, 4.4, NoPatchRuleByDiagonalization §1.4 and NoPatchRuleByDiagonalizationPartIV §§1.3, 2.2, 2.3, 3.3, 3.4 and 7.3.

## Layer 5: The host

At a scale, the host reads at its processor a site: its header and the states at itself and its L neighbours, packed two by two onto its cables. Its pin counts are 1 at the pin 0 plus the universal count.

### 5.1 States, sites and signs

Define:

- a *state*: (a plan, a trace at one processor of the sorter on packets with b = L + qh, a certificate of 3.3);
- a *site*: a header h = (p, β, i) with a star z = (z_∘, z_0, …, z_(L−1)) of states;
- the *site check*: the sorted check (2.3) at p of the ordinary packets of the plan of z_∘ with the star of sorter traces, and the cargo check (3.3) at p of the letters of (h, plan of z_∘) with the star of certificates;
- sign(h, z): the weight of the plan of z_∘ if the site check holds, and 0 otherwise;
- for a family z = (z_p)_(p∈P) of states, the *star of z at p*: (z_p, z_(ν(p,0)), …, z_(ν(p,L−1))).

Prove: the site check holds at (header of p, star of z at p) for every p if and only if the plans v of z are admissible at (x, i) and every z_p is canonical for v, that is (v_p, the true sorter trace of the queue at p, the canonical certificate of the cargo of v at p). Hence Σ_z Π_p sign(header of p, star of z at p) = score(x, i).

Prove also: the presentation of states has length ℓ ≤ B(peak − gap/40), the bound that 0.4 assumes.

Proved in OAI26lib at D/HostVerify.lean (queueNet, State, Star, Site, Check, sign, sign_abs, stateTerm, Passed, certify, passed_iff, transport, state_count). The library obtains the length from the fastness of states (fast_state, used by length_ok), a presentation fast with cost k having length at most k (NoPatchRuleByDiagonalization §1.4); the count below uses no fastness.

*Needs:* 0.2, 0.4, 2.3, 2.4, 3.3, 4.1, 4.3, 4.4; NoPatchRuleByDiagonalizationPartIV §2.1; Mathlib `Fintype.sum_of_injective`.

Route: 2.3(b), 3.3 and 4.4(ii). In the sum, a family with nonzero product passes everywhere, so it is the canonical family of an admissible v and contributes the weight of v; v ↦ its canonical family is injective (`Fintype.sum_of_injective`). The length is a count: lengths add over pairs and families (NoPatchRuleByDiagonalizationPartIV §2.1). A plan has at most B(peak − gap/15) bits and a packet at most B(10^710) (4.1), so the trace, (d_Q + 1)·2^qh packets with d_Q ≤ (L + qh)² (2.3(a)), has at most tr(B(10^710); qh, d_Q) bits. In a certificate, an address has span + L + 7 bits and an amount span + 2, each at most B(10^612) by "boxes", "addresses" and "amounts" of 0.2; so a letter has ℓ_l ≤ 2B(10^612) + 1 ≤ B(10^613) bits, an accumulator g + 2 ≤ 7g + 37 ≤ B(10^613) and a pair (letter, accumulator) ℓ_b ≤ 2B(10^613) + 1 ≤ B(10^614) (0.2, g = L + ch + span). The certificate, of (d_S + 1)·2^ch·ℓ_l + 2^ch·(g + 2) + (d_H + 1)·2^ch·ℓ_b bits with d_S ≤ (L + ch)² and d_H = L + ch (2.3(a), 2.4), is then within the left side of "certificates" of 0.2, at most B(peak − gap/30), and the state within the left side of "states" of 0.4, at most B(peak − gap/40). Route detail: in full.

### 5.2 Cables and packing

Let ℓ be the length of the presentation of states, so ℓ ≤ B(peak − gap/40) (5.1) and 2ℓ < n (0.4). For states a and a′ define pair(a, a′) ∈ {0, 1}^n: at a slot k < ℓ the k-th presentation bit of a, at a slot k with n − 1 − k < ℓ the (n − 1 − k)-th presentation bit of a′, and 0 elsewhere. The *packing* of a star z is the cable contents c(j, ·) = pair(z_∘, z_j), j < L; the *hot* contents are all 1s.

Prove: pair(a, a′)(k) = pair(a′, a)(n − 1 − k) for every slot k, and slot ℓ holds 0; packing is injective and never hot.

Proved in OAI26lib at D/HostVerify.lean (pair, pair_rev, index, pair_index, pair_rev_index, middle, pair_middle, pack, hot, pack_ne_hot).

*Needs:* 0.4, 5.1.

Route: 2ℓ < n makes the two ranges of slots disjoint and leaves the slot ℓ outside both; reading the slots from the other end exchanges them. The bits of z_∘ are slots k < ℓ of cable 0, and those of z_j the reversed slots of cable j, so the star is read back from its packing; the slot ℓ of cable 0 is 0. Route detail: in full.

**Checks.**

- *Computed reversal.* For (ℓ, n) = (2, 5), (2, 6) and (3, 7), every pair of words of ℓ bits satisfies the reversal law, and slot ℓ is 0 (computed).
- *2ℓ < n is needed.* For ℓ = 2 and n = 4 the pair of two all-ones states is all ones, the hot contents; slot ℓ = 2 holds a bit of a′.

### 5.3 The host and its pin counts

Define the host V: V(p, β, i, c) = [i = 0] if c is hot, sign((p, β, i), z) if c is the packing of a star z, and 0 otherwise.

Prove: for every input x and pin i, the pin counts of V (NoPatchRuleByDiagonalization §3.1) are C_i(x) = [i = 0] + score(x, i).

Proved in OAI26lib at D/HostVerify.lean (encode, table, verifier, table_pack, table_hot, in_support, hotWire, wire, wire_ne, wire_injective, wire_cases, verifier_count) and D/DiskCable.lean (Scale.neighbor_induct).

*Needs:* 5.1, 5.2; NoPatchRuleByDiagonalization §§1.3 and 3.1; NoPatchRuleByDiagonalizationPartII §5.1; Mathlib `Fintype.sum_of_injective`.

Route: a wiring with nonzero product carries at each p hot contents or a packing. If p is hot and its neighbour p′ = ν(p, j) carried a packing, the cable j would read 1 at the slot n − 1 − ℓ from p and 0 at the slot ℓ from p′, against c_p(j, k) = c_(p′)(j, n − 1 − k). So the set of hot processors is closed under neighbours, and as ν(ν(p, j), j) = p, the function "p is hot" is unchanged across every coordinate; such a function on the processors is constant (NoPatchRuleByDiagonalizationPartII §5.1(a)), so either all processors are hot or none is. That constancy is the connectivity of the hypercube: p and ν(p, j) differ in exactly one coordinate, which is adjacency in Tau Ceti's `SimpleGraph.hypercube` L (`SimpleGraph.hammingGraph_adj`), and that graph is connected (`SimpleGraph.hammingGraph_connected`). If none is, p carries the packing of a star z^p, and the pairing condition gives z^p_j = z^(ν(p,j))_∘: the wiring is that of the family (z^p_∘), and each family of states gives one wiring. The all-hot wiring contributes Π_p [i = 0] = [i = 0], the others Σ_z Π_p sign = score(x, i) by 5.1 (`Fintype.sum_of_injective`). Route detail: in full.

**Checks.**

- *A toy host.* On the hypercube {0, 1}² with states in {0, 1} presented by one bit and n = 3, the four cables carry 12 bits, so there are 2^12 wirings. With every sign equal to 1, the sum of the products of V over all wirings is 17 = 1 + 16 at the pin 0 (the all-hot wiring and the 16 families of states) and 16 at every other pin. For random sign tables with values in {−2, …, 2} at the four processors the sum is again [i = 0] plus the sum over the 16 families of states of the products of the signs (computed for six tables).

### 5.4 The host is fast

At a scale, prove: |V| ≤ 1, and V is derivable with width B(50) and cost B(10^1200) from the bits of its argument (the L bits of p, the bit β, the binary digits of i and the L·n bits of c), so V is a fast host in the sense of ArithmeticTensorPricesPartII §8.1.

Proved in OAI26lib at D/HostVerify.lean (queue_depth, fast_state, fast_site, length_ok, test_pass, digits_sign, easy_encode, easy_decode, table_abs, verifier_fast) and D/HostCodec.lean (Scale.fast_invocCodec, Scale.pin_len, Scale.cables_len).

*Needs:* 0.1, 0.4, 2.5, 3.4, 4.5, 5.3; NoPatchRuleByDiagonalization §1.4; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 3.3, 3.4 and 7.4.

Route, an outline of the library's steps. |V| ≤ 1, a weight being a product of integers in {−1, 0, 1}. The site check is derivable from the presentation bits of the site with cost B(10^1030) (2.5, 3.4, 4.5 and the inequality of 0.4 for the site check), and sign with cost B(10^1100) (a selector, NoPatchRuleByDiagonalizationPartIV §1.3); states and sites are fast with costs B(peak − gap/40) and B(peak − gap/50) (NoPatchRuleByDiagonalizationPartIV §2.2 with the plans and packets of 4.5, the certificates of 3.4, the pins and headers of 0.1 by NoPatchRuleByDiagonalizationPartIV §3.4, and 0.4). The packing is easy with cost 0 from the bits of the site, and the site with cost 0 from the bits of its header and of its packing: the own state from the slots k < ℓ of cable 0, the neighbour across j from the reversed slots of cable j. The extension by 0 along an easy injection with an easy inverse (NoPatchRuleByDiagonalizationPartIV §7.4) gives V away from the hot contents; with the tests of hotness and of i = 0 (NoPatchRuleByDiagonalizationPartIV §§1.8 and 3.3) and the inequalities of 0.1 and 0.4, V is derivable with width B(50) and cost B(10^1200). Route detail: an outline.

### Examples

Packing with ℓ = 2 and n = 5 or 6, and the hot word at n = 2ℓ; the toy host on {0, 1}².

### Dependencies

5.1 uses 0.2, 0.4, 2.3, 2.4, 3.3, 4.1, 4.3, 4.4, NoPatchRuleByDiagonalizationPartIV §2.1 and Mathlib. 5.2 uses 0.4 and 5.1. 5.3 uses 5.1, 5.2, NoPatchRuleByDiagonalization §§1.3 and 3.1, NoPatchRuleByDiagonalizationPartII §5.1 and Mathlib. 5.4 uses 0.1, 0.4, 2.5, 3.4, 4.5, 5.3, NoPatchRuleByDiagonalization §1.4, ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 3.3, 3.4 and 7.4.

## Layer 6: Tapes, faithful emissions and capsules

Sums over multisets are re-indexed by sorted tapes, and by profiles of jobs whose emissions can be read back from their aggregate. Nothing here depends on a scale.

### 6.1 Tapes and their contents

For a finite linearly ordered set I and a set α, the *contents* of a *tape* a : I → α ∪ {none} is the multiset of its entries other than none.

Prove: for any linear order on α ∪ {none}, two ascending tapes with the same contents are equal, and every multiset m on α with #m ≤ #I is the contents of an ascending tape.

Proved in OAI26lib at D/Jobs.lean (contents, mem_contents, contents_equiv, card_contents_le, sum_eq_of_contents_eq, contents_inj, exists_contents_eq).

*Needs:* Mathlib `Multiset`, `Tuple.sort`, `Tuple.monotone_sort`, `List.Perm.eq_of_sortedLE`.

Route: read in the order of I, two ascending tapes with the same contents are sorted lists that are rearrangements of each other, both having #I − #m entries none: `List.Perm.eq_of_sortedLE`. Existence: write m and #I − #m entries none into a tape and sort it (`Tuple.sort`, `Tuple.monotone_sort`). The formal library proves the first clause by a count: if w_i > v_i, more entries of w than of v lie above v_i, though that number depends only on the contents. Route detail: in full.

**Checks.**

- *Counts.* For #I = 4 and #α = 2, there are 15 ascending tapes, with 15 distinct contents, and 15 multisets of at most 4 elements on α; for #I = 0 there is one tape, with the empty contents (computed).
- *Ascending is needed.* The tapes (a, none) and (none, a) have the same contents and differ.

### 6.2 Jobs, faithful emissions and aggregates

Let key : J → K and tag : Rows → K, and for each job j and state s ∈ St(j) let emit(j, s) be a finite multiset of rows. The emissions are *faithful* when every row of emit(j, s) has tag key(j), every emit(j, s) is nonempty, emit(j, s) = emit(j′, s′) implies j = j′, and each emit(j, ·) is injective. For a finite set p of jobs on which key is injective and states c = (c_j)_(j∈p), the *aggregate* is Σ_(j∈p) emit(j, c_j).

Prove, for faithful emissions:

- (i) the rows of the aggregate with tag key(j) form emit(j, c_j), so p and c are determined by the aggregate;
- (ii) if J is finite and, for every tag k, the rows of a multiset m with tag k are either none or emit(j, s) for some j with key(j) = k and some s, then m is such an aggregate;
- (iii) let J and every St(j) be finite, and let valid be a predicate on multisets of rows, outer one on finite sets of jobs and inner one on pairs (p, c), such that every valid m satisfies the hypothesis of (ii), outer(p) implies that key is injective on p, and, for every finite set p of jobs on which key is injective and every c, valid(aggregate(p, c)) ⟺ outer(p) ∧ inner(p, c). Then only finitely many multisets are valid, and Σ_(m valid) f(m) = Σ_(p: outer(p)) Σ_(c: inner(p, c)) f(aggregate(p, c)) for every map f into an additive commutative monoid;
- (iv) if moreover inner is always true and wt(aggregate(p, c)) = factor(p)·Π_(j∈p) weight(j, c_j) in a commutative semiring, then Σ_(m valid) wt(m) = Σ_(p: outer(p)) factor(p)·Π_(j∈p) Σ_(s∈St(j)) weight(j, s).

Proved in OAI26lib at D/Jobs.lean (Jobs.fiber, Jobs.fiber_sum_hit, Jobs.fiber_sum_miss, Jobs.Distinct, Jobs.Choices, Jobs.aggregate, Jobs.Faithful, Jobs.Faithful.read, Jobs.Faithful.read_miss, Jobs.Faithful.detects, Jobs.Faithful.profile_eq, Jobs.Faithful.choices_inj, Jobs.Faithful.realizes, Jobs.Faithful.tally, Jobs.Faithful.tally_prod), except the finiteness clause of (iii), which the library's statement, written with sums of finite support, does not make, and which follows from the bijection of the route.

*Needs:* Mathlib `Multiset`, `Fintype.sum_bijective`, `finsum`.

Route: (i) the rows with tag key(j) of a sum are the sums of those of its terms; then the separation and the injectivity. (ii) take for p the jobs whose key's rows in m are one of their emissions. (iii) by (i) and (ii), (p, c) ↦ aggregate(p, c) is a bijection from the finitely many pairs with outer and inner onto the valid multisets, so these are finitely many; reindex (`Fintype.sum_bijective`). (iv) (iii), and the product of sums expanded. Route detail: in full.

**Checks.**

- *A small instance.* For jobs 0, 1, 2 with keys 0, 1, 0, two states each and emit(j, s) = {(key j, j, s), (key j, j, x) with multiplicity s + 1}, the profiles with distinct keys and their states give 1 + 3·2 + 2·4 = 15 aggregates, all distinct (computed).
- *Nonempty emissions are needed.* If emit(j, s) were empty, the empty profile and the profile {j} in the state s would have the same aggregate 0, and (i) would fail.

### 6.3 Capsules

For finite sets K and Q and a bound e, a *capsule* is a key in K, an index l < e and a sequence of l + 1 elements of Q; the *volume* of a finite set of capsules is the sum of their lengths l + 1.

Prove: if every set of capsules with a property P has pairwise distinct keys and volume at most t, then at most (#K·e·#Q + 1)^t sets have P.

Proved in OAI26lib at D/Jobs.lean (Capsule, Capsule.length, Capsule.volume, Capsule.serialize, Capsule.serialize_card, Capsule.serialize_inj, Capsule.profile_bound) and D/Soup.lean (Multiset.encoderOfCardBound, Multiset.finite_of_cardBound, Multiset.card_of_cardBound).

*Needs:* 6.1, 6.2.

Route: a capsule emits the multiset of its triples (key, position, element), faithfully with one state; so by 6.2(i) a set of capsules with P is determined by a multiset of at most t elements of a set of #K·e·#Q elements, and a set of M elements has at most (M + 1)^t such multisets, each listed into a tape of t entries (6.1). Route detail: in full.

**Checks.**

- *Computed counts.* For (#K, e, #Q, t) = (2, 2, 2, 2) there are 17 sets of capsules with distinct keys and volume at most 2, against the bound 81; for (3, 2, 2, 3), 87 against 2197; for t = 0 the empty set alone, against 1; for (1, 1, 1, 1), 2 against 2, so the bound is attained (computed).

### Examples

The tapes of length 4 over two letters; the jobs 0, 1, 2 with shared key 0; the counts of capsules, attained at (1, 1, 1, 1).

### Dependencies

6.1 uses Mathlib. 6.2 uses Mathlib. 6.3 uses 6.1 and 6.2.

## Layer 7: The simulation of a soup

At a scale, let S be a soup (NoPatchRuleByDiagonalization §3.1, after ArithmeticTensorPricesPartII §8.1) that is small of type B (its cap is at most N·B(peak − gap/10)) and fast of type B (with width q̄ and cost ā). If S has no coordinate, replace it by the soup with one added coordinate of threshold 0 and no charge, which has the same valid multisets, smallness and fastness (NoPatchRuleByDiagonalization §3.1, its Comparison), hence the same signed counts, the rows, their weights and their exponents being unchanged; so S has a coordinate. Its row charges and its external charges are then emitted with exactly ā slots, numbered 0, …, ā − 1, each with a destination easy and an amount derivable with width q̄ and cost ā, the amounts of absolute value at most 2^ā (NoPatchRuleByDiagonalizationPartIV §4.1).

### 7.1 Legal data

Define:

- box(c) = (θ(c), the presentation of the coordinate c padded with zeros to span bits), an injective map;
- the notes of a row r: the ā pairs (box(destination), amount) of the slots of the emission of q(r, ·) at r; the notes of a processor with its bit (p, β), in the same way from q′(p, β, ·);
- the *blank* payload: (label 0, weight 1, specials (0, 0, 0), every note ((0, 0), 0));
- row(r) = (the presentation of r padded with zeros to span bits, weight(r), specials (1, e(r), −e(r)), the notes of r);
- exterior(p, β, i) = (label 0, weight 1, specials (−cap, i, −i) if p is the all-zero processor and (0, 0, 0) otherwise, the notes of (p, β));
- a datum (t, payload) is *legal* when t = none and the payload is the blank or row(r) for some row r, or t is a header h and the payload is exterior(h).

Prove: the note amount of row(r) at box(c) is q(r, c), that of exterior(p, β, i) is q′(p, β, c), and both are 0 at the boxes outside the image of box; all the specials above and the amounts of all the notes above are amounts; the map from rows ∪ {none} to payloads, sending none to the blank and r to row(r), is injective.

Proved in OAI26lib at D/HostSimulate.lean (Sim, Sim.box, Sim.box_injective, Sim.notes, Sim.notes_box, Sim.notes_outside, Sim.rowEm, Sim.extEm, Sim.blank, Sim.three, Sim.exponent, Sim.row, Sim.padded, Sim.row_ne, Sim.padded_injective, Sim.base, Sim.cap, Sim.pin, Sim.exterior, Sim.Legal) and D/SoupFast.lean (Soup.FastData, Codec.Emits.pad).

*Needs:* 0.5, 3.1, 4.1; NoPatchRuleByDiagonalization §§1.4 and 3.1; NoPatchRuleByDiagonalizationPartIV §§4.1 and 7.4; ArithmeticTensorPricesPartII §8.1.

Route: padding is injective (NoPatchRuleByDiagonalizationPartIV §7.4), the presentations of rows and coordinates having length at most ā ≤ span (0.5); box(c) = box(c′) forces c = c′, so the note amount at box(c) collects exactly the slots with destination c, which sum to q(r, c). The slot amounts and |e(r)| are at most 2^ā ≤ 2^span, and cap and D are at most 2^span (0.5). A row has special 0 equal to 1 and the blank 0, and distinct rows have distinct labels. Route detail: in full.

**Checks.**

- *Only one processor carries the cap and the pin.* The specials (−cap, i, −i) sit at the all-zero processor alone; carried by every processor, the totals of 7.4 would be #contents − N·cap and e + N·i, and the exponent would be tied to −N·i instead of −i.

### 7.2 The cost of legality

At a scale, prove: legality is derivable with width q̄ and cost k̄ from the presentation bits of data.

Proved in OAI26lib at D/HostSimulate.lean (Sim.easy_notes, Sim.easy_three, Sim.easy_row, Sim.easy_exterior, Sim.test_legal).

*Needs:* 0.1, 0.5, 4.1, 7.1; NoPatchRuleByDiagonalization §1.4; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 2.3, 3.3, 3.4 and 7.4.

Route, an outline of the library's steps, every cost at width q̄, the width at which the soup's data are given. "The datum is (none, blank)" is an equality with a constant (NoPatchRuleByDiagonalizationPartIV §1.8); "the datum is (none, row(r)) for some row r" and "the datum is (h, exterior(h)) for some header h" are tests of the image of a fast presentation (of the rows, cost ā; of the headers, cost B(10^9) by 0.1 with NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4) under an easy map with an easy inverse (NoPatchRuleByDiagonalizationPartIV §7.4). The map row is easy with cost B(10^620) from the bits of r: the label by padding; the weight and the exponent from the soup's data, the third special by one negation (NoPatchRuleByDiagonalizationPartIV §3.3); the box of a note from the threshold bit composed with its destination and from the padded destination, its amount from the emission (NoPatchRuleByDiagonalizationPartIV §2.3). The map exterior is easy with cost B(10^630) from the bits of h: the specials by a selector on "p is the all-zero processor" (NoPatchRuleByDiagonalizationPartIV §1.3), the notes by composition with (p, β). The row is read back from the label and the header from the tag, with cost 0. The three tests are joined by ∨, and the inequalities of 0.5, with ℓ_D ≤ B(10^620) (4.1), close the count. Route detail: an outline.

### 7.3 The session

At a scale, prove: there are an input x and scripts H(δ) for all data δ such that, for every tag t (none, or any header, with either bit) and every packet u, u is allowed by x under t if and only if (t, payload of u) is legal and the script of u is H(t, payload of u).

Proved in OAI26lib at D/HostSimulate.lean (Sim.Session, Sim.exists_session) and D/DSLLift.lean (JointPairs.realize).

*Needs:* 0.3, 0.5, 4.1, 4.2, 7.2; NoPatchRuleByDiagonalizationPartIV §7.3.

Route: apply the permissions at short addresses of NoPatchRuleByDiagonalizationPartIV §7.3 to the test of 7.2, with Y the data, k = k̄ ≥ 1, q = q̄ ≥ max(4, q̄) (0.5) and n = L ≥ ⌈log₂ κ⌉ + 2q̄ (0.3, with ℓ_D ≤ B(10^620) by 4.1). It gives a map {0, 1}^L → {0, 1}, which is an input x, and scripts H such that all requests of (δ, y) are allowed if and only if δ is legal and H(δ) = y. Legality is defined for every header, with either bit, before x is chosen, so the session serves the headers (p, x(p), i) of x itself. Route detail: in full, given 7.2.

**Checks.**

- *No circularity.* The input x depends on S, through its fast data and the test of legality, and on nothing of x itself: the exterior data of both bits at every processor are legal before x exists, and x then selects, at each p, the header with its own bit.

### 7.4 The count

Fix (x, H) as in 7.3 and a pin i. A *tape* is a : {0, …, 2^(L+qh) − 1} → rows ∪ {none}; padded(none) is the blank and padded(r) = row(r). The family plans(a) has at p the packet (exterior(p, x(p), i), H of that datum) at the exterior seat and (padded(a(σ(p)·2^qh + r)), H of that datum) at the ordinary seat r. Order rows ∪ {none} as their packets are ordered.

Prove: the families permitted at (x, i) are exactly the plans(a), each for exactly one tape a; the weight of plans(a) is the product of the weights of contents(a) (6.1); plans(a) is admissible if and only if a is ascending, contents(a) is valid at x (NoPatchRuleByDiagonalization §3.1) and its exponent sum is −i. Hence score(x, i) = c_i(x), the sum over the multisets valid at x of exponent sum −i of the products of their weights.

Proved in OAI26lib at D/HostSimulate.lean (Sim.Session.ord, Sim.Session.ext, Sim.Session.allowed_none, Sim.Session.allowed_some, Sim.Session.ord_injective, Sim.Session.Tape, Sim.Session.plans, Sim.Session.permitted_plans, Sim.Session.plans_surj, Sim.Session.queue_plans, Sim.Session.plans_injective, Sim.Session.prod_plans, Sim.Session.weights_plans, Sim.Session.box_plans, Sim.Session.box_outside, Sim.Session.tally, Sim.Session.tally_spec, Sim.Session.Pinned, Sim.Session.admissible_plans, Sim.Session.score_eq, Sim.Session.score_pinCounts).

*Needs:* 4.2, 4.3, 6.1, 7.1, 7.3; NoPatchRuleByDiagonalization §3.1; Mathlib `Fintype.sum_of_injective`.

Route: permitted: by 7.3 every packet is legal with its script, and padded is injective (7.1). The special totals over plans(a) are #contents(a) − cap, e(contents(a)) + i and −e(contents(a)) − i, since only the exterior packet of the all-zero processor carries −cap, i and −i, the blanks carry 0 and a row 1, e(r) and −e(r); all are at most 0 if and only if #contents(a) ≤ cap and e(contents(a)) = −i, which gives −D ≤ e ≤ 0 as i ≤ D. At box(c) the total is Σ_(r∈contents(a)) q(r, c) + Σ_p q′(p, x(p), c), with limit θ(c); at the other boxes it is 0, below the limit. The queue is the tape read through its packets, ascending if and only if a is. By 6.1, ascending tapes correspond to the multisets of at most 2^(L+qh) = N·B(peak − gap/10) rows, among them every valid multiset, since #m ≤ cap; reindex (`Fintype.sum_of_injective`). Route detail: in full.

**Checks.**

- *The specials.* For cap and i at most 3 and every multiset of at most 4 exponents in {−3, …, 0}, the three special totals are at most 0 exactly when #contents ≤ cap and the exponent sum is −i (computed).
- *Room on the tape.* A tape has 2^(L+qh) = N·B(peak − gap/10) entries, the cap allowed by smallness of type B, so every valid multiset is the contents of a tape.

### 7.5 The pin form of the host diagonal

At every scale, prove: the host V of 5.3 is fast, and every soup S small and fast of type B has an input x with C_i(x) = [i = 0] + c_i(x) for every pin i ∈ {0, …, D}. So V satisfies the hypothesis of the pin form of the host diagonal (NoPatchRuleByDiagonalization §4.2(b)).

Proved in OAI26lib at D/HostVerify.lean (verifier_fast, verifier_count) and D/HostSimulate.lean (Sim.Session.score_pinCounts), assembled in Sim.Session.diagonal. Lean: `exists_fast_host_pinCount` states that some fast host (`Host.Fast`) has, for every soup small and fast of type B (`Soup.SmallB`, `Soup.FastB`), an input at which its pin counts (`Host.pinCount`) are [i = 0] plus the signed counts (`Soup.signedCount`) at every pin; the host V is not defined there (Conventions).

*Needs:* 5.3, 5.4, 7.3, 7.4; NoPatchRuleByDiagonalization §§3.1 and 4.2.

Route: V is fast by 5.4. Given S, add a coordinate if it has none (NoPatchRuleByDiagonalization §3.1, its Comparison, which keeps the valid multisets, hence the signed counts), and take the input x of 7.3. By 5.3 and 7.4, C_i(x) = [i = 0] + score(x, i) = [i = 0] + c_i(x) at every pin i. Route detail: in full, given the outlines of 2.5, 3.4, 4.5, 5.4 and 7.2.

**Checks.**

- *The order of quantifiers.* V is chosen at the scale before S, with no threshold on T, and x depends on S (through its fast data and the permissions), not on the values of V.

### Examples

The specials at small caps and pins; one processor carrying the cap; the session choosing the header with the input's own bit.

### Dependencies

7.1 uses 0.5, 3.1, 4.1, NoPatchRuleByDiagonalization §§1.4 and 3.1, NoPatchRuleByDiagonalizationPartIV §§4.1 and 7.4 and ArithmeticTensorPricesPartII §8.1. 7.2 uses 0.1, 0.5, 4.1, 7.1, NoPatchRuleByDiagonalization §1.4 and NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 2.3, 3.3, 3.4 and 7.4. 7.3 uses 0.3, 0.5, 4.1, 4.2, 7.2 and NoPatchRuleByDiagonalizationPartIV §7.3. 7.4 uses 4.2, 4.3, 6.1, 7.1, 7.3, NoPatchRuleByDiagonalization §3.1 and Mathlib. 7.5 uses 5.3, 5.4, 7.3, 7.4 and NoPatchRuleByDiagonalization §§3.1 and 4.2.

## Layer 8: The host diagonal

### 8.1 The host diagonal in every reading

Prove: for every reading φ (NoPatchRuleByDiagonalization §1.1), the host diagonal HD_φ of NoPatchRuleByDiagonalization §4.2 holds: at every scale some fast host F has, for every soup S small and fast of type B, an input x with F_φ(x) = 1 + S_φ(x). Moreover F can be taken to be the host V of 5.3, the same for all φ.

Proved in OAI26lib at D/HostSimulate.lean (Sim.Session.diagonal, stepFlavor, assemblyStep), D/Host.lean (Host.Fast, HostDiagonal) and D/Soup.lean (Host.val_eq_one_add), once for both readings, the reading being a parameter. Lean: `hostDiagonal`, with one host for every reading and the values `Host.value` and `Soup.value`; HD_φ of NoPatchRuleByDiagonalization §4.2 is its instance at φ.

*Needs:* 7.5; NoPatchRuleByDiagonalization §§1.1, 3.1 and 4.2.

Route: by 7.5, V satisfies at every scale the hypothesis of NoPatchRuleByDiagonalization §4.2(b), which gives HD_φ in every reading with the same host; that is the regrouping of NoPatchRuleByDiagonalization §3.1(a) at the input x. Neither the table of V nor the pin counts involve φ, so one argument serves every reading. Route detail: in full, given the outlines of 2.5, 3.4, 4.5, 5.4 and 7.2 and the permissions of NoPatchRuleByDiagonalizationPartIV §7.3.

**Checks.**

- *The order of quantifiers.* The host comes first and the input after the soup, the order that the diagonal of NoPatchRuleByDiagonalization §5.1(a) uses: there the soup B is produced from a soup A that depends on the host F, so a host chosen after the soup would not close the argument.
- *Two readings at once.* At the input x of 7.5, the dyadic value V_φ(x) = Σ_i 2^(−i)·([i = 0] + c_i(x)) = 1 + S_φ(x) and the value modulo m, C_0(x) = 1 + c_0(x) = 1 + S_φ(x), come from the same pin counts.

### Examples

The two readings at the same input.

### Dependencies

8.1 uses 7.5 and NoPatchRuleByDiagonalization §§1.1, 3.1 and 4.2.

## Downstream consumers

- *NoPatchRuleByDiagonalizationPartIX*, planned as a roadmap of its own, is to take the budgets of the presentations of pins, headers, cables and arguments (0.1) for the fastness of the host of a loom.
- *NoPatchRuleByDiagonalizationPartX*, planned as a roadmap of its own, is to take tapes, faithful emissions, aggregates, the re-indexing of sums and capsules (6.1, 6.2(i), (iii), (iv), 6.3) in phase B, and the host diagonal (8.1) as the route of the input (a_m) in its account of the final statements.
- *NoPatchRuleByDiagonalization* names this part as the route of the input (I1_φ) of NoPatchRuleByDiagonalization §4.3, the host diagonal; ArithmeticTensorPricesPartII §8.1(a) and PlanarPricesInPositiveCharacteristic §2.4 (a_m) state the host diagonal with locators only, and 8.1 is its route in the dyadic reading and modulo m.
- *The end goals* of the Summary are reached through the failure of the patch rule of NoPatchRuleByDiagonalization §5.2, whose first input this part proves.

## Scope and ownership

This roadmap owns:

- the size budgets at a scale of the host and of the simulation (Layer 0);
- the bitonic list read as layers (j, a), its trace, the characterisation of traces and the partners in aligned blocks for all naturals (Layer 1);
- networks on 2^b positions given by bit indices and updates over any set, their runs, the flattening of blocks over the hypercube, the check at a processor from the star of its neighbours and its uniqueness theorem for every set of values (2.1–2.2), the sorter and the cyclic shift as such networks with the sorted check (2.3–2.4), and the costs of these checks in the bit language (2.5);
- labels, boxes, addresses, letters and their order, cargo and fitting, the scan with accumulators, certificates and the cargo check with its uniqueness theorem, and its cost (Layer 3);
- payloads, data, scripts, packets and plans, permission, admissibility and the universal count, the letters and cargo of a family of plans with the reduction of admissibility to a sorted queue and a fitting cargo, and the costs of their presentations (Layer 4);
- states, sites, the site check and signs, cables, packing and hotness, the host V, its pin counts and its fastness (Layer 5);
- tapes and their contents, jobs, faithful emissions, aggregates and the re-indexing of sums over valid multisets, capsules and their count (Layer 6);
- legal data of a soup small and fast of type B, the cost of legality, the session, the plans of a tape and the equality of the universal count with the signed counts, and the pin form of the host diagonal at every scale (Layer 7);
- the host diagonal in every reading with one host (Layer 8).

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization §1.1: readings; NoPatchRuleByDiagonalization §1.3: scales; NoPatchRuleByDiagonalization §1.4: derivability, presentations and fastness, easy maps and emissions; NoPatchRuleByDiagonalization §3.1: soups, their validity, values, signed counts, hosts, wirings, pin counts and values in a reading, the regrouping by pins, and the comparison of soups without coordinates; NoPatchRuleByDiagonalization §4.2: the host diagonal HD_φ and its pin form; ArithmeticTensorPricesPartII §8.1: hosts, fast hosts, soups, smallness and fastness of type B.
- NoPatchRuleByDiagonalizationPartIV Layers 1–3: the calculus of the bit language with its costs; NoPatchRuleByDiagonalizationPartIV §4.1: emissions with exactly k slots; NoPatchRuleByDiagonalizationPartIV §7.3: requests and permissions at short addresses; NoPatchRuleByDiagonalizationPartIV §7.4: image tests, extension by 0 and padding; NoPatchRuleByDiagonalizationPartIV §8.1: the order of monomials.
- ComparisonSortingAndSelection §§4.1–4.2: comparator networks, the permutation of a network's output and the commutation with monotone maps; BooleanCircuitsAndBitArithmetic §8.4: the bitonic sorting network, its depth and its partner coordinates; BooleanCircuitsAndBitArithmetic §3.4: cell-by-cell checking over finite sets; BooleanCircuitsAndBitArithmetic §4.2: two's complement; BooleanCircuitsAndBitArithmetic §10.2: totals per key. BooleanCircuitsAndBitArithmetic §§10.1, 10.3 and 10.4 are compared in 4.4 and not used.
- NoPatchRuleByDiagonalizationPartII §5.1(a): the constancy of a function on the processors {0, 1}^L that is unchanged across every coordinate (5.3).
- Tau Ceti: comparator networks (`TauCeti.ComparatorNetwork`) and the connectivity of the hypercube (`SimpleGraph.hammingGraph_connected`), from which NoPatchRuleByDiagonalizationPartII §5.1(a) derives that constancy.

The bitonic list is the directed form of BooleanCircuitsAndBitArithmetic §8.4; the mirror form stated there is another network and is not used here. Two statements kept here are variants of statements there: the check of 2.2 is the cell-by-cell checking of BooleanCircuitsAndBitArithmetic §3.4 laid out in blocks over the hypercube, read from the star of neighbours and taken over any set of values; the scan of 3.2 is the totals per key of BooleanCircuitsAndBitArithmetic §10.2 for keys (the addresses) that carry no order of their own, with the bound of each run tested at the position after its end, cyclically. NoPatchRuleByDiagonalization §1.4 places sorting with the calculus of the bit language of NoPatchRuleByDiagonalizationPartIV; the sorting of the diagonal argument, on the hypercube with its traces, is owned here (Layers 1–3), as the scope of NoPatchRuleByDiagonalizationPartIV says. Two write-ups that docstrings of the formal library name as models (a write-up on stabilizer rank, for the host, and one titled "VP and VNP differ over every field", for the sorting by phases) are not cited: no statement here needs them.

## Exact supplier contracts

### From Mathlib

- `Tuple.sort`, `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`) and `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`): sorting a tuple, and two sorted rearrangements are equal (2.3, 6.1).
- `Fintype.sum_of_injective` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`) and `Fintype.sum_bijective`, `Equiv.sum_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`): re-indexing finite sums (2.3, 4.4, 5.1, 5.3, 6.2, 7.4).
- `finFunctionFinEquiv` (`Mathlib/Algebra/BigOperators/Fin.lean`), `finTwoEquiv` (`Mathlib/Logic/Equiv/Defs.lean`) and `finProdFinEquiv` (`Mathlib/Logic/Equiv/Fin/Basic.lean`): sites and the flattening of blocks (2.2).
- `Multiset` and `finsum`: multisets of rows and sums of finite support (Layer 6).
- Lean core `Nat.testBit_xor` and `Nat.testBit_two_pow_mul_add`: the binary digits of partners (1.3).
- For `Suggested.lean`: `Nat.xor_lt_two_pow` (Lean core: the partner of a position below 2^b is below 2^b), `Nat.testBit` (the bits of a position in the sorter, and of a pin), `finCongr` and `Equiv.prodCongr` (the flattening bijection), `Fin.induction` (runs), `Int.testBit` (Batteries, imported through Mathlib: digits of integer-valued functions), `Nat.clog` (the number of digits of a pin), `Multiset`, `finsum` and `Finset.sum` (values, signed counts, pin counts and totals).

### From Tau Ceti

- `TauCeti.ComparatorNetwork`, with `TauCeti.ComparatorNetwork.apply_append`, `TauCeti.ComparatorNetwork.exists_perm_apply` and `TauCeti.ComparatorNetwork.apply_comp_of_monotone` (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`): a layer of Λ_b as a composition of comparators, the permutation of the output and the commutation with monotone maps (1.1).
- `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj` and `SimpleGraph.hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`): the hypercube on `Fin L → Bool`, adjacency as Hamming distance 1, and its connectivity, the route of NoPatchRuleByDiagonalizationPartII §5.1(a) recalled in 5.3.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.1: readings (8.1).
- §1.3: scales, with B(i), L, N, n, D, processors, inputs and neighbours (every layer at a scale).
- §1.4: derivability with width w and cost k, presentations, their length and fastness, easy maps and emissions (2.5, 3.4, 4.5, 5.4, 7.1, 7.2).
- §3.1: soups, their validity and signed counts c_i(x), hosts, wirings, pin counts C_i(x) and values in a reading, the regrouping by pins (its (a)), and its Comparison: a soup without coordinates has the same valid multisets, values, smallness and fastness as the soup with one added coordinate of threshold 0 and no charge, hence the same signed counts, the rows, their weights and their exponents being unchanged (Layer 7, 8.1).
- §4.2: the host diagonal HD_φ, and its pin form (b): if at every scale some fast host has, for every soup small and fast of type B, an input at which C_i(x) = [i = 0] + c_i(x) for every pin, then HD_φ holds in every reading with the same host (7.5, 8.1).
- Its definitions of §§1.1, 1.3, 1.4 and 3.1 that the statements 7.5 and 8.1 use are restated in `Suggested.lean`, as the Conventions say, with the same content as in its own Lean file; the signed counts of its §3.1, which its Lean file does not state, are restated there too.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §5.1(a): for every L ∈ ℕ, a function f on the processors {0, 1}^L with f(ν(p, i)) = f(p) for every p and every i < L is constant (5.3).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV

- §§1.3, 1.4, 1.5 and 1.8: one gate and the connectives at k + l + 1, ∀ and ∃ over a finite set at #I·(k + 1), composition with easy maps, equality of presented values at len c·(k + l + 2) (2.5, 3.4, 4.5, 5.4, 7.2).
- §§2.1–2.4: the presentations of words, bits, products, families, options, sums, numbers and signed integers, their fastness (product k + l + 1, family #I·(k + 1), option 3k + 1, sum 3(k + l) + 5), easy maps into them and the tests of codes (Conventions, 3.1, 3.4, 4.1, 4.5, 5.1, 5.4, 7.2).
- §§3.3–3.5: bounded arithmetic and comparison on two's-complement digits, the presentations of {0, …, m − 1} and of {z : |z| ≤ 2^n} fast at 3(⌈log₂ m⌉ + 3) and 7n + 37, and the numbers ν of a presentation with the code order at (len c + 3)(k + l + 3) (Conventions, 3.1, 3.4, 4.1, 4.5, 5.4, 7.2).
- §4.1: a vector emitted at cost k over a nonempty set of coordinates is emitted with exactly k slots (Layer 7).
- §7.3: for a predicate R of cost k ≥ 1 on a presented set, q ≥ max(4, w) and n ≥ ⌈log₂((len c + k)²)⌉ + 2q, a table P : {0, 1}^n → {0, 1} and helper scripts H with P(Q_m(x, y)) = 1 for every m exactly when R(x) and H(x) = y, the words Q_m being easy at the cost of x and y (4.2, 4.5, 7.3).
- §7.4: the test of the image of a fast presentation under an easy map with an easy inverse, the extension of a function by 0 off that image, and the injectivity and easiness of padding (5.4, 7.1, 7.2).
- §8.1: the order of monomials at a scale, with h = 10^5000 and B = B(1) (Layer 0).

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §3.4: an array on {0, …, T} × I with the start A₀ is the run of local rules if and only if every cell satisfies its local equation, for finite sets of values; its induction is the route of 2.2.
- §4.2: two's complement on n + 2 digits for |z| ≤ 2^n (3.4).
- §8.4: the directed bitonic sorting network on 2^h wires sorts every linear order, with depth h(h + 1)/2, and its partner clause on 2^g·σ + ρ (1.1, 1.3).
- §10.2: for keys in a linear order, sorted, the recurrence S_j = z_j + [j ≥ 1 and κ_(j−1) = κ_j]·S_(j−1) has the unique solution the running total per key, and a condition at the last position of every run of a key is the condition on the total of that key (3.2).

### From TauCetiRoadmap.ComparisonSortingAndSelection

- §4.1: comparator networks, their application, and the output of a network as a permutation of its input (1.1).
- §4.2: monotone maps commute with every network; a network that sorts `Bool` sorts every linear order (1.1).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: hosts, fast hosts (|F| ≤ 1 and derivable with width B(50) and cost B(10^1200) from the bits of the argument), soups, smallness of type B (cap at most N·B(10^1000 − 10^899)) and fastness of type B (width B(30000), cost B(10^600)) (5.4, Layer 7).

## References

- [Batcher] K. E. Batcher, *Sorting networks and their applications*, AFIPS Conference Proceedings 32 (1968 Spring Joint Computer Conference), pp. 307–314. Pages 309–310: the bitonic sorter and the sorting of 2^p numbers by bitonic sorters in p(p + 1)/2 levels (1.1).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files cited: lean/OAI/NumberTheory/Transcendence/Shared/Batcher.lean and, in the folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, HostNetwork.lean, HostCargo.lean, HostPacket.lean, HostVerify.lean, HostCodec.lean, Jobs.lean, Soup.lean, HostSimulate.lean, Host.lean, DSLLift.lean, SoupFast.lean and DiskCable.lean, by declaration.
