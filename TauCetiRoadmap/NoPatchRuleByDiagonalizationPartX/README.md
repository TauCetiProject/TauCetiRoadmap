# Roadmap: no patch rule by diagonalization, part X: phase B and the final statements

**Summary.** The end goals this roadmap serves are, given named inputs, the two statements of DivisorClassesOnSurfacesOverFiniteFields (for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds) and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule proved by the diagonal argument of NoPatchRuleByDiagonalization, modulo a prime through PlanarPricesInPositiveCharacteristic and dyadically through ArithmeticTensorProductFormula; this tenth and last part proves phase B, the fourth input of that argument, in every reading, and closes the argument.

A soup sums, over its valid multisets of rows, the products of their weights times 2^e (dyadic reading) or [e = 0] (modulo m ≥ 2), e the exponent sum; phase B passes from a soup small and fast of type A to one small and fast of type B, of much smaller cap, within 1/4. A nonempty group of rows of one key is described by the sorted list of the nonzero entries of its net charge, a *job*; the value becomes a sum over *profiles*, sets of jobs with distinct keys, of products of factors; one slab per job length computes the factors, the compression property replaces each product by a bundle value of kits, and the records of these kits, decorated with the packets of their job and checked worker by worker, are the rows of the new soup.

The headline theorems, for a reading φ:

- *Phase B from one clause of compression.* If at every scale with T ≥ T₀ every family of slabs, each with at least one terminal, at most 2^(10^1400·T) vertices and rules small at width 2^(10000·T), has a compression in φ with parameters z = 10^1000 − 5·10^899 and t = 10000, then at every such scale every soup A small and fast of type A has a soup B small and fast of type B with A_φ(x) 1/4-near B_φ(x) at every input x. So the compression property implies phase B.
- *Exact factorisation.* For such an A with its fast data fixed, A_φ(x) = Σ_J ω_φ(temperature(J))·Π_(j∈J) factor(j), over the at most 2^Ω profiles J allowed at x, Ω = N·2^(T·(10^1000 − 5·10^899)).
- *The patch rule fails* in every reading, dyadic or modulo every m ≥ 2, with no hypothesis. This is the closing theorem of NoPatchRuleByDiagonalization, and this part closes its argument: each class and each input of the diagonal argument is proved by the part named for it.
- *The crossing rule fails*, and hence so does the two-error crossing rule of ArithmeticTensorPrices. The failure of the two-error rule is a theorem of ArithmeticTensorPricesPartII, which this part closes with every input proved.

NoPatchRuleByDiagonalization supplies readings, soups, kits, slabs, compressions, the named statements and the diagonal; NoPatchRuleByDiagonalizationPartIV the calculus of the bit language and the slab theorem; NoPatchRuleByDiagonalizationPartV tapes, faithful emissions and capsules; NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartIX configurations of kits and socket charges. Its other parts prove the classes, the other inputs and the step from the crossing rule.

Below, Layer 1 holds profiles and the factorisation; Layer 2 slabs and the compressed stage; Layer 3 the output soup and phase B; Layer 4 the final statements.

## Conventions

- **Readings and nearness.** A reading φ, its exponent weight ω_φ and its modulus μ_φ are those of NoPatchRuleByDiagonalization §1.1; ε-nearness in φ, err(n) = 2^(−n) and the calculus (b)(i)–(iv) of nearness are those of its §1.2. Witness: ω_φ(−1) is 1/2 in the dyadic reading and 0 modulo 2, while μ_φ = 2 in both. Every statement of Layers 1–3 is one statement for both readings, and the reading enters only through ω_φ in the values and through nearness.
- **Scales and constants.** Scales, B(i) = 2^(iT), L, N = 2^L and D = N², processors and inputs are those of NoPatchRuleByDiagonalization §1.3; peak = 10^1000 and gap = 10^900. In Layers 1–3 a scale and a reading are fixed, with the constants b₀ = B(10^950) (the rows of a group), P = B(10^960) (the packets of a job), a₀ = B(10^220) (the size of an amount), Q = 3·N·B(peak − gap) (the *quota*), t₀ = B(10^230) (the bits of a slot), z₀ = peak − gap/2 = 10^1000 − 5·10^899 and the *terminal budget* Ω = N·B(z₀). Witness: Ω·B(1) = N·B(z₀ + 1) ≤ N·B(peak − gap/10), since z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899.
- **Soups.** Soups at a scale, with rows r, coordinates c, keys, charges q(r, c), exterior charges q′(p, β, c) of a processor p with a bit β, thresholds θ(c) ∈ {0, 1}, exponents e(r), weights in {−1, 0, 1} and a cap, validity at an input x, the group of a multiset at a key (its rows with that key), group sparsity, smallness and fastness of types A and B, are those of ArithmeticTensorPricesPartII §8.1, as NoPatchRuleByDiagonalization inherits them (its Conventions); the value S_φ(x) in a reading is that of NoPatchRuleByDiagonalization §3.1. For a finite multiset μ of rows, #μ is its size, q(μ, ·) = Σ_(r∈μ) q(r, ·) and e(μ) = Σ_(r∈μ) e(r). Phase B, PB_φ, and the input (I4_φ) are those of NoPatchRuleByDiagonalization §§4.2 and 4.3.
- **The bit language.** Derivability with width w and cost k, presentations, their lengths and fastness, easy maps and emissions are those of NoPatchRuleByDiagonalization §1.4; their calculus is that of NoPatchRuleByDiagonalizationPartIV, whose constructions of presentations (products, families, options, sums, binary numerals, signed integers) are those of its §2.1. The order ≺ of a presented set is the order of the numbers of its codes (NoPatchRuleByDiagonalizationPartIV §3.5). Padding a code with zeros to a longer word is that of NoPatchRuleByDiagonalizationPartIV §7.4.
- **Vectors.** For a vector v ∈ ℤ^C and c ∈ C, v(c) is its entry and e_c the unit vector at c; the *load* of a finitely supported v is the number of c with v(c) ≠ 0, which for finite C is the load of NoPatchRuleByDiagonalizationPartIV §4.6. [S] is 1 if the statement S holds and 0 otherwise.
- **Kits and compressions.** Sockets, balance, kits on b ≥ 1 terminals over a set Δ and their assembly condition are those of NoPatchRuleByDiagonalization §3.3; configurations at x ∈ {0, 1}^b, their costs in ℤ^Δ and weights, cost gates Γ = (g, l, τ) with acceptance of (j, c) ∈ ℤ × ℤ^Δ and exponent j + c(τ), the coefficient κ_φ, bundle values, slabs within a size and a width with their values, compressions with parameters (z, t) and the compression property CP_φ are those of its §3.4. The *roots* of a multiset of records are its records at the terminal 0, counted with multiplicity (NoPatchRuleByDiagonalizationPartVII, Conventions).
- **Tapes and capsules.** Tapes, their contents and ascending tapes, faithful emissions, aggregates and the re-indexing of sums over valid multisets are those of NoPatchRuleByDiagonalizationPartV §§6.1 and 6.2; capsules and the volume of a finite set of capsules are those of its §6.3.
- **Homonyms.** In this part a *stage* is the stage of a starter (2.2), not a stage of the compression schedule of NoPatchRuleByDiagonalizationPartVIII; a *tile* is a pair (n, ρ) of an index and a record (3.1), not a tile of the reset of NoPatchRuleByDiagonalizationPartVIII; a *colour* is a pair (n, κ) of an index and a key (3.1); a *packet* is a pair of a public coordinate and an amount (1.3), not a packet of a host of NoPatchRuleByDiagonalizationPartV; the *quota* is the constant Q, not the quota of a stage of the schedule of NoPatchRuleByDiagonalizationPartVIII; the *volume* of a set of jobs is that of capsules (NoPatchRuleByDiagonalizationPartV §6.3), and Ω is called the terminal budget.
- **General forms.** The clauses 1.1(d), 1.3(f), 2.2(e) and 3.4(b) state the general forms of 1.1(c), 1.3(d), 2.2(a) and 3.4(a): every linear order in place of a finite one, any injective numberings in place of those of the codes, one clause of the compression property in place of all of it.
- **Routes.** "Route detail: in full" says that the route written in the section is complete from Mathlib, the cited roadmaps and earlier sections. "An outline" says that the statement is exact and that the route names the steps of the formal library in order: the cost clauses of 2.1 and 3.3 are outlines, each composing the rules of NoPatchRuleByDiagonalizationPartIV (and, in 3.3, the emission of socket charges of NoPatchRuleByDiagonalizationPartIX §4.2) and closing with budget inequalities between expressions in T, the B(i) and N, which NoPatchRuleByDiagonalizationPartIV §8.2 reduces to comparisons of grades. Every inequality of Layers 1–3 holds at every scale; no largeness of T is used there.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal and FF its folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices; the declarations of phase B are in the namespace Recut of D. The library is machine-written and unrefereed, read as text and cited by file and declaration; a Locator line names the declarations that state and prove the section there, one declaration for both readings. Nothing here rests on a step that is not written here or in a cited section, outside the outlines named above.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib, in the namespace of this roadmap and with the reading as a parameter, the exact factorisation in the form 1.3(f) (`value_eq_sum_profiles`), phase B from one clause (3.4(b), `phaseB_of_compressionClause`) and the input (I4_φ) (3.4(a), `phaseB_of_compressionProperty`, derived there from the previous statement). The factorisation is stated with the packets, jobs, profiles, executions and factors of 1.3 as simple definitions, finite sums over finite sets, the two orders being given by injective numberings (1.3(f)). Each section below names its declarations in a sentence "Lean: …". A roadmap file imports no other, so the objects of NoPatchRuleByDiagonalization that these statements use are restated there as that roadmap defines them: readings, nearness and err(n) as `Reading`, `Reading.weight`, `Reading.modulus`, `Reading.Near` and `err` (its §§1.1 and 1.2); scales as `Scale`, with `Scale.B`, `Scale.L`, `Scale.N`, `Scale.D`, `Scale.Processor` and `Scale.Input` (its §1.3) and `Scale.inputBits` (its §4.2), and the constants b₀, P, a₀ and Q of the convention on scales above as `Scale.block`, `Scale.packetLimit`, `Scale.amountSize` and `Scale.quota`; the bit language as `Derivable`, `IntDerivable` and `Presentation`, with `Presentation.bitSet`, `Presentation.Fast`, `Presentation.Easy` and `Presentation.Emits` (its §1.4); soups as `Soup`, with `Soup.exponentSum`, `Soup.Valid`, `Soup.value`, `Soup.groupSparsity`, `Soup.SmallA`, `Soup.SmallB`, `Soup.Fast`, `Soup.FastA` and `Soup.FastB` (its §3.1, as ArithmeticTensorPricesPartII §8.1 defines them), and PB_φ as `PhaseB` (its §4.2). For the compression property it restates port maps, flows, disks and panels as `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `PortMap.IsDisk` and `PortMap.IsPanel`, with `wedge`, `area` and `totalArea` (its §2.1); local rules as `LocalRule` and `LocalRule.Small` (its §3.2); sockets, balance, realisation, the root mark and the assembly condition as `sockets`, `Balanced`, `PortMap.Realises`, `IsRootMark` and `Assembles` (its §3.3); kits as `Kit`, with `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost` and `Kit.weightOf`, configurations as `IsConfiguration`, cost gates as `CostGate`, with `CostGate.Accepts` and `CostGate.coeff`, bundle values as `bundleValue`, slabs as `Slab`, with `Slab.value` and `Slab.Within`, compressions as `HasCompression` and CP_φ as `CompressionProperty` (its §3.4). Kits are written there without heat, which no definition of a compression reads (NoPatchRuleByDiagonalization §3.3). The failures that Layer 4 closes are not restated there: the failure of the patch rule in every reading is the statement of NoPatchRuleByDiagonalization §5.2 (`not_patchRule` in that roadmap's Lean file) and the failure of the two-error crossing rule that of ArithmeticTensorPricesPartII §8.1 (`not_crossingRule` in that roadmap's Lean file), while the failure of the crossing rule CR on labels, the first statement of 4.2, is equivalent to the latter by NoPatchRuleByDiagonalizationPartVI §1.1(a); the module docstring names the three and says how 4.1 and 4.2 close them. Sorted packet lists (1.1), the lemma on public sums (1.2), the clauses (a)–(c) and (e) of 1.3 (its (d) is stated in the form (f)), the sections 2.1, 3.1, 3.2 and 3.3, and the clauses (a)–(e) of 2.2 stay targets of this README only: they are the steps to the statements above. No datum is left as `sorry`.

## Layer 1: Profiles

This layer describes a valid multiset of a soup small and fast of type A by its groups, each group by the sorted list of its net public charges, and factors the value of the soup over the profiles of these lists.

### 1.1 Sorted packet lists

Let C be a linearly ordered set and b ∈ ℕ. Define a *packet list* of length n over C with bound b: a sequence (c_0, a_0), …, (c_(n−1), a_(n−1)) with c_i ∈ C and a_i ∈ ℤ, |a_i| ≤ 2^b. Its *summary* is the finitely supported vector Σ_i a_i·e_(c_i) on C. It is *sorted* when every a_i ≠ 0 and c_0 < c_1 < ⋯ < c_(n−1).

Prove:

- (a) If a packet list is sorted, its summary has the entry a_i at c_i, vanishes off {c_0, …, c_(n−1)} and has load n.
- (b) Two sorted lists of the same length with the same summary are equal. By (a), two sorted lists with the same summary have the same length, so they are equal.
- (c) If C is finite and q ∈ ℤ^C has load n and |q(c)| ≤ 2^b for every c, some sorted list of length n has summary q.
- (d) *Every linear order.* If q : C → ℤ has a finite support of n elements and |q(c)| ≤ 2^b for every c, some sorted list of length n has summary q. (c) is the case of a finite C, where the support has load(q) elements.

Locator: OAI26lib, D/PhaseBProfile.lean, namespace Recut (Sparse.summary, Sparse.Sorted, Sparse.Sorted.read, Sparse.Sorted.load_eq, Sparse.Sorted.unique, Sparse.exists_sorted, the last for a finite C); (d) is written here.

*Needs:* NoPatchRuleByDiagonalizationPartIV §4.6; Mathlib `Fintype.orderIsoFinOfCardEq`, `StrictMono.orderIsoOfSurjective`, `Finset.sort`, `Finset.sortedLT_sort`.

Route: (a) The c_i are distinct, so the summary is a_i at c_i and 0 elsewhere, and i ↦ c_i is a strictly increasing bijection of {0, …, n − 1} onto the support. (b) Both lists give strictly increasing bijections of {0, …, n − 1} onto the support of the common summary, order isomorphisms by `StrictMono.orderIsoOfSurjective`; an order isomorphism between finite linear orders is unique, so the coordinates agree, and the amounts are the entries there by (a). (c) Enumerate the support increasingly (`Fintype.orderIsoFinOfCardEq`) and take a_i = q(c_i). (d) The same, the support being listed increasingly by `Finset.sort`, which is strictly increasing (`Finset.sortedLT_sort`).

Route detail: in full.

**Checks.**

- *The empty list.* At n = 0 the empty list is sorted, with summary 0 and load 0.
- *Every small vector once.* For C = {0, 1, 2} and b = 0 there are 1, 6, 12 and 8 sorted lists of lengths 0, 1, 2 and 3, and their 27 summaries are the 27 vectors of {−1, 0, 1}^C, each once; for b = 1 there are 1 + 12 + 48 + 64 = 125 = 5³ (computed).
- *Nonzero amounts.* If zero amounts were allowed, the list ((c, 0)) and the empty list would have the same summary 0 and different lengths, against (a) and (b).
- *A strict order.* If c_0 ≤ c_1 were allowed, ((c, 1), (c, 1)) would have summary 2·e_c, whose entry at c_0 is 2 ≠ a_0 = 1, against (a).

### 1.2 Starters and public sums

Define a *starter*: a soup A small of type A together with fast data for it with width B(1000) and cost B(10^200), that is presentations of its rows, keys and coordinates fast with that width and cost and the derivations and emissions that fastness asks for (ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalization §1.4). So A is fast of type A, and a soup small and fast of type A with a choice of its fast data is a starter.

The *public coordinates* of A are its coordinates and three more, count, exp and negexp. The *public row* of a row r is q(r, ·) on the coordinates, 1 at count, e(r) at exp and −e(r) at negexp; the *public sum* π(μ) of a finite multiset μ of rows is the sum of the public rows of its members, so π(μ) is q(μ, ·) on the coordinates, #μ at count, e(μ) at exp and −e(μ) at negexp. The *exterior public charge* of (p, β) is q′(p, β, ·) on the coordinates and, when p is the all-zero processor, −cap at count, 0 at exp and −D at negexp, these three being 0 for every other p. The *public threshold* is θ on the coordinates and 0 at count, exp and negexp. A vector v on the public coordinates is *admitted* at an input x when v(a) + Σ_p (exterior public charge of (p, x(p)))(a) is at most the public threshold at a, for every public coordinate a.

Prove:

- (a) v is admitted at x if and only if v(c) + Σ_p q′(p, x(p), c) ≤ θ(c) for every coordinate c, v(count) ≤ cap, v(negexp) ≤ D and v(exp) ≤ 0. Hence a finite multiset μ of rows is valid at x if and only if π(μ) is admitted at x.
- (b) load π(μ) ≤ load q(μ, ·) + 3.
- (c) If μ ≠ 0 and #μ ≤ b₀, then 1 ≤ load π(μ) ≤ P and every entry of π(μ) has absolute value at most 2^(a₀).
- (d) If μ is valid at some input, the sum over the keys k of load π(group of μ at k) is at most Q.

Locator: OAI26lib, D/PhaseBProfile.lean, namespace Recut (Starter, Starter.publicRow, Starter.offsets, Starter.publicExt, Starter.publicThreshold, Starter.Admits, Starter.publicSum_eq, Starter.admits_iff, Starter.valid_iff, Starter.load_publicSum, Starter.public_bounds, Starter.grouped_bound), on D/Soup.lean (Soup.group, Soup.sparsity, Soup.SmallA). Lean: the public coordinates as `Soup.PublicCoord`, with the three added coordinates `Extra`, and `Soup.publicRow`, `Soup.publicSum`, `Soup.publicExt`, `Soup.publicThreshold` and `Soup.Admits`; (a)–(d) are not stated there.

*Needs:* ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalization §§1.3 and 1.4; NoPatchRuleByDiagonalizationPartIV §4.6.

Route: (a) The three offsets are supplied by one processor, so the exterior sums at count, exp and negexp are −cap, 0 and −D; the four clauses are those of validity (ArithmeticTensorPricesPartII §8.1), the lower bound −D ≤ e(μ) being −e(μ) ≤ D. (b) Loads add on a disjoint union of coordinates, and three coordinates carry a load of at most 3 (NoPatchRuleByDiagonalizationPartIV §4.6). (c) The entry at count is #μ ≥ 1. By NoPatchRuleByDiagonalizationPartIV §4.6 with k = B(10^200), load q(μ, ·) ≤ #μ·k, |q(μ, c)| ≤ #μ·k·2^k and |e(μ)| ≤ #μ·2^k; with #μ ≤ b₀ these give the bounds by the inequalities of the first Check. (d) An empty group has load 0; for a nonempty one, (b) gives load π ≤ load q(group, ·) + 3 ≤ 3·(1 + load q(group, ·)). Summed over the keys this is at most 3 times the group sparsity of μ, which smallness of type A bounds by N·B(peak − gap), and 3·N·B(peak − gap) = Q.

Route detail: in full.

**Checks.**

- *Exponents.* b₀·B(10^200) + 3 = B(10^950 + 10^200) + 3 < B(10^960) = P; and log₂(b₀·k·2^k) = 10^950·T + 10^200·T + B(10^200) ≤ 3·B(10^200) < B(10^220) = a₀ for k = B(10^200), so #μ, |q(μ, c)| and |e(μ)| are at most 2^(a₀) (computed in exponents of 2).
- *The sign at negexp.* If negexp carried e(μ) instead of −e(μ), its clause would read e(μ) ≤ D, which every multiset with e(μ) ≤ 0 meets, and the lower bound −D ≤ e(μ) of validity would be lost: a multiset with e(μ) = −D − 1 and the other clauses met is not valid, but its sum with that sign would be admitted.
- *One processor supplies the offsets.* If every processor supplied −cap and −D, the clauses would read #μ ≤ N·cap and −e(μ) ≤ N·D, and (a) would fail for every multiset with cap < #μ ≤ N·cap that meets the other clauses.
- *Load (b).* Two rows with charge 1 at a coordinate c and exponent −1: π = 2 at c, 2 at count, −2 at exp and 2 at negexp, load 4 = 1 + 3. Two rows with charges 1 and −1 at c and exponent 0: π is 2 at count and 0 elsewhere, load 1 < 0 + 3.
- *Nonzero in (c).* π(0) = 0 has load 0.

### 1.3 Jobs, profiles and the factorisation of the value

Let A be a starter. Define:

- a *packet*: a pair (a, z) of a public coordinate a and an integer z with |z| ≤ 2^(a₀);
- a *job* j: a capsule (NoPatchRuleByDiagonalizationPartV §6.3) over the keys of A and the packets with bound P, that is a key k(j), an index n(j) < P and a list (u_0, …, u_(n(j))) of n(j) + 1 packets; its *length* is n(j) + 1, its *packet list* is (u_i) read as a packet list over the public coordinates with bound a₀ (1.1), and summary(j) is the summary of that list; the *volume* of a finite set of jobs is the sum of their lengths;
- a *profile*: a finite set J of jobs, with net(J) = Σ_(j∈J) summary(j) and temperature(J) = net(J)(exp); J is *allowed* at x when the keys of its jobs are distinct, its volume is at most Q and net(J) is admitted at x (1.2); then temperature(J) ≤ 0, by 1.2(a);
- the *orders*: the public coordinates are ordered by ≺ of their presentation, the sum (NoPatchRuleByDiagonalizationPartIV §2.1) of A's coordinate presentation and the presentation of {count, exp, negexp} as the option of a bit (count the added element, exp and negexp the bits 1 and 0); rows with an added element none are ordered by ≺ of the option of A's row presentation (NoPatchRuleByDiagonalizationPartIV §3.5);
- the *packet presentation*: the product (NoPatchRuleByDiagonalizationPartIV §2.1) of the presentation of the public coordinates just described and the signed presentation of the amounts {z ∈ ℤ : |z| ≤ 2^(a₀)} by a₀ + 2 two's-complement digits (NoPatchRuleByDiagonalizationPartIV §2.1); it is injective, of length at most (B(10^200) + 4) + (a₀ + 2) (step 5 of the route), and fast with width B(1000) and cost B(10^225), the presentation of the public coordinates being fast with width B(1000) and cost B(10^210) (step 7 of the route);
- an *execution* of a job j: a tape v : {0, …, b₀ − 1} → rows ∪ {none} (NoPatchRuleByDiagonalizationPartV §6.1) such that the packet list of j is sorted, v is ascending, every row of contents(v) has key k(j), and π(contents(v)) = summary(j); then emit(j, v) = contents(v);
- the *factor* of j: factor(j) = Σ over the executions v of j of Π_(r∈contents(v)) weight(r).

Prove:

- (a) emit is faithful (NoPatchRuleByDiagonalizationPartV §6.2) for the key of a job and the key of a row.
- (b) If μ is valid at x and its group g at a key k is nonempty, then g = emit(j, v) for a job j with key k and an execution v of j.
- (c) For a profile J with distinct keys and executions v_j of its jobs, the aggregate Σ_(j∈J) emit(j, v_j) is valid at x if and only if J is allowed at x.
- (d) A_φ(x) = Σ over the profiles J allowed at x of ω_φ(temperature(J))·Π_(j∈J) factor(j).
- (e) At most 2^Ω profiles are allowed at x.
- (f) *Every order.* Let A be a soup small and fast of type A, with no choice of its fast data. Take any injective numbering of the public coordinates by natural numbers and any injective numbering of the rows with none added, order each set by the numbers, and define sorted lists, ascending tapes, executions and factors with these two orders. Then (a)–(e) hold. The orders above are of this kind, the number of a code being an injection (NoPatchRuleByDiagonalizationPartIV §3.5), so (d) is the case of (f) in which the numberings are those of the codes of A's fast data.

Locator: OAI26lib, D/PhaseBProfile.lean, namespace Recut (Starter.Packet, Starter.Job, Starter.Profile, Starter.summary, Starter.net, Starter.temperature, Starter.Allowed, Starter.temperature_le, Starter.publicCodec, Starter.packetCodec, Starter.Sorted, Starter.Ordered, Starter.Pure, Starter.Pass, Starter.emit, Starter.sorted_load, Starter.load_emit, Starter.sorted_unique, Starter.emit_ne, Starter.faithful, Starter.localize, Starter.public_aggregate, Starter.aggregate_valid, Starter.factor, Starter.exponent_aggregate, Starter.weights_sum, Starter.val_eq, Starter.public_fast, Starter.packet_fast, Starter.profile_card), with D/Jobs.lean (contents_inj, exists_contents_eq, Jobs.Faithful.tally_prod, Capsule.profile_bound); (f) is written here. Lean: packets as `Soup.Packet`, jobs as `Soup.Job`, with `Soup.Job.summary` and `Soup.Job.Sorted`, the net charge, temperature and volume of a profile as `Soup.net`, `Soup.temperature` and `Soup.volume`, allowed profiles as `Soup.Allowed`, the contents of a tape as `Soup.contents`, executions as `Soup.IsExecution` and factors as `Soup.factor`, all for the numberings of (f); (d) in the form (f) is `value_eq_sum_profiles`.

*Needs:* 1.1, 1.2; NoPatchRuleByDiagonalization §§1.1 and 3.1; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalizationPartIV §§1.1, 2.1, 2.2, 3.4 and 3.5; NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 and 6.3.

Route:

1. (a) The rows of emit(j, v) have key k(j), and load π(emit(j, v)) = load summary(j) = n(j) + 1 ≥ 1 (1.1(a)), so emit(j, v) ≠ 0. If emit(i, v) = emit(j, w), the keys agree (those of the rows) and the summaries agree (π of one multiset), so the lengths agree (1.1(a)) and i = j by 1.1(b); for a fixed j, ascending tapes with equal contents are equal (NoPatchRuleByDiagonalizationPartV §6.1).
2. (b) g has at most b₀ rows (smallness of type A); by 1.2(c), n = load π(g) − 1 satisfies n < P and every entry of π(g) is at most 2^(a₀) in absolute value. 1.1(c), over the finite set of public coordinates, gives a sorted list of n + 1 packets with summary π(g), and NoPatchRuleByDiagonalizationPartV §6.1 an ascending tape with contents g; for the job j of key k, index n and that list, the tape is an execution.
3. (c) π of the aggregate is net(J), so its validity is the admission of net(J) (1.2(a)). If the aggregate μ is valid, its group at k(j) is emit(j, v_j) (NoPatchRuleByDiagonalizationPartV §6.2(i)), so volume(J) = Σ_j load π(group of μ at k(j)) ≤ Q by 1.2(d), the keys being distinct.
4. (d) NoPatchRuleByDiagonalizationPartV §6.2(iv), with the jobs and the rows keyed as in (a), valid = valid at x, outer = allowed at x, the factor of a profile J equal to ω_φ(temperature(J)) and weight(j, v) = Π weights of emit(j, v). Its hypotheses are (b), the distinct keys of an allowed profile, (c), and the identity term(aggregate) = ω_φ(temperature(J))·Π_j Π weights(emit(j, v_j)), which holds as e(aggregate) = π(aggregate)(exp) = temperature(J). The jobs are finitely many, and so are the executions of each.
5. (e) NoPatchRuleByDiagonalizationPartV §6.3 with t = Q and e = P: an allowed profile has distinct keys and volume at most Q. The presentation of keys is fast at cost B(10^200), so of length at most B(10^200), and that of packets has length at most (B(10^200) + 4) + (a₀ + 2) ≤ B(10^225) (NoPatchRuleByDiagonalizationPartIV §2.1); presentations being injective, there are at most 2^(B(10^200)) keys and 2^(B(10^225)) packets, and (2^(B(10^200))·P·2^(B(10^225)) + 1)^Q ≤ 2^Ω by the last Check.
6. (f) The routes of (a)–(e) use of the two orders only that they are linear: 1.1 holds for every linear order, NoPatchRuleByDiagonalizationPartV §6.1 for every linear order of the rows with none added, and (c) and (e) do not involve the orders. The count of (e) uses presentations of the keys and the coordinates fast at cost B(10^200), which fastness of type A provides.
7. *Fastness of the packet presentation.* A's coordinate presentation is fast with width B(1000) and cost B(10^200), A being a starter; {0, 1} by one bit is fast at cost 1, so its option at 3·1 + 1 = 4, and the sum, the presentation of the public coordinates, at 3·(B(10^200) + 4) + 5 ≤ B(10^210) (NoPatchRuleByDiagonalizationPartIV §2.2). The signed presentation of the amounts is fast at 7a₀ + 37 (NoPatchRuleByDiagonalizationPartIV §3.4), so the product is fast at B(10^210) + 7·B(10^220) + 38 ≤ B(10^225) (NoPatchRuleByDiagonalizationPartIV §2.2). Every width is B(1000), and a cost is raised to a larger one by weakening (NoPatchRuleByDiagonalizationPartIV §1.1(b)).

Route detail: in full.

**Checks.**

- *The empty profile.* It is allowed at x if and only if the empty multiset is valid at x, and it contributes ω_φ(0)·1 = 1, the term of the empty multiset.
- *Zero factors.* A job whose packet list has an amount 0 has no execution, so its factor is 0, and so is the factor of a job whose summary is π of no group of rows of its key; an allowed profile containing it contributes 0.
- *Sorting makes emit faithful.* Without the clause "the packet list of j is sorted", the jobs of one key with packet lists ((a, 1), (a′, 1)) and ((a′, 1), (a, 1)), a ≺ a′, would have the same executions, so emit would not separate them and (d) would count a group twice.
- *A computed instance.* Take the soup with one coordinate c of threshold 1, two keys k and k′, two processors p₀ (the all-zero one) and p₁ with exterior charges q′(p₀, β, c) = β and q′(p₁, β, c) = 2β, cap 3, D = 2, and five rows, written (key, charge at c, exponent, weight): (k, −1, 1, 1), (k, 1, 0, −1), (k, 0, −1, 1), (k′, 1, −1, −1) and (k′, −1, 0, −1); put b₀ = 3, a₀ = 2, P = 4 and Q = 8, the largest grouped load of a valid multiset (the first and fourth rows together, valid at x(p₀) = x(p₁) = 0, have grouped load 4 + 4). At the inputs (x(p₀), x(p₁)) = (0, 0), (0, 1), (1, 0) and (1, 1) both sides of (d) are −5/2, −5/4, 1/4 and −1/2 in the dyadic reading and −2, −1, −1 and −1 modulo 3. With Q = 7 the right side loses the profiles of volume 8 and reads −2 and 5/4 at (0, 0) and (1, 0) in the dyadic reading (−1 and 0 modulo 3), the other two values unchanged; with the offsets of 1.2 supplied by both processors it reads −47/8, −69/16, −1 and −3/2 in the dyadic reading (computed).
- *(e) in exponents.* Q·(B(10^200) + B(10^225) + 10^960·T + 1) ≤ 3N·B(peak − gap + 10^226) < N·B(z₀) = Ω, since gap/2 − 10^226 ≥ 1 and B(1) > 3.
- *Injective numberings in (f).* With the constants b₀, a₀, P and Q of the computed instance: (i) take one coordinate c of threshold 1, no exterior charge, cap 1 and one row of key k with charge 1 at c, exponent 0 and weight 1. At every input the valid multisets are the empty one and the row alone, so A_φ(x) = 2 in both readings. If c and count had the same number, no sorted list could carry both, the group of the row (public sum 1 at c and at count, 0 at exp and negexp) would be π of no execution, and the right side of (d) would be 1. (ii) Take instead two rows r ≠ r′ of key k with charge 0, exponent 0 and weight 1, and cap 2: the six multisets of at most two rows are valid, so A_φ(x) = 6, and the right side is 1 + 2 + 3, the factors of the jobs with the one packet (count, 1) and (count, 2). If r and r′ had the same number, the second job would have two ascending tapes with contents {r, r′}, its factor would be 4, and the right side would be 7 (computed).

### Examples

Sorted lists over three coordinates with amounts ±1 and ±2; the public sum of two rows with load 4 and the cancelling pair with load 1; the jobs whose lists differ by the order of two packets; the computed instance of the factorisation with its two failures; the two soups on which numberings that are not injective break the factorisation.

### Dependencies

1.1 uses NoPatchRuleByDiagonalizationPartIV §4.6 and Mathlib. 1.2 uses ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalization §§1.3 and 1.4 and NoPatchRuleByDiagonalizationPartIV §4.6. 1.3 uses 1.1, 1.2, NoPatchRuleByDiagonalization §§1.1 and 3.1, ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalizationPartIV §§1.1, 2.1, 2.2, 3.4 and 3.5 and NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 and 6.3.

## Layer 2: Slabs and the compressed stage

This layer computes each factor as the value of one slab, the same slab for all the jobs of one length, and replaces each product of factors by a bundle value of the kits of a compression.

### 2.1 One slab per job length

Let A be a starter. For n < P put terminals(n) = (n + 1)·t₀ and fix a bijection of the pairs (i, b) with i ≤ n and b < t₀ onto {0, …, terminals(n) − 1}; the *terminal* (i, b) is the image of (i, b), its *slot* is i and its *position* b. The *word* word(k, u) of a key k and a packet u is the code of (k, u) in the product of A's key presentation and the packet presentation of 1.3, of length at most t₀, padded with zeros to t₀ bits (NoPatchRuleByDiagonalizationPartIV §7.4). The *bits* of a job j are bits(j) ∈ {0, 1}^terminals(n(j)), with the entry word(k(j), u_i)_b at the terminal (i, b). For a fixed n, bits(j) determines k(j) and the packets of j, padding being injective.

Prove:

- (a) There are slabs S_n (n < P), S_n with terminals(n) terminals, within size B(10^1400) and width B(10000) (NoPatchRuleByDiagonalization §3.4), such that S_(n(j))(bits(j)) = factor(j) for every job j.
- (b) For every profile J allowed at some input, Σ_(j∈J) terminals(n(j)) ≤ Ω.

Locator: OAI26lib, D/PhaseBProfile.lean, namespace Recut (tape, recutIndex, volume, terminals, terminal, Starter.sum_terminals, Starter.pair_fast, Starter.word, Starter.word_easy, Starter.bits, Starter.bits_terminal, Starter.bits_inj) and D/PhaseBSlabs.lean, namespace Recut (Starter.Field, Starter.Guess, Starter.codec, Starter.job, Starter.lab, Starter.wt, Starter.codec_fast, Starter.lab_easy, Starter.test_sorted, Starter.test_ordered, Starter.test_pure, Starter.emissions_row, Starter.emissions_guessed, Starter.posting, Starter.emissions_summary, Starter.test_pass, Starter.wt_easy, Starter.wt_bound, Starter.sum_mask, Starter.compiled_sum, Starter.slabs).

*Needs:* 1.1, 1.2, 1.3; NoPatchRuleByDiagonalization §§1.4 and 3.4; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 2.1, 2.2, 2.3, 3.3, 3.5, 4.2, 4.3, 4.5, 6.4, 7.4 and 8.2.

Route: (a) Fix n. A *guess* is a triple g of a key, a list of n + 1 packets and a tape v; lab(g) is the bits of the job of g (its key, the index n and its packets), and wt(g) is Π_(r∈contents(v)) weight(r) if v is an execution of that job and 0 otherwise, so |wt(g)| ≤ 1. By the cost clauses below, the guesses have a presentation fast with width B(1000) and cost B(10^1100), from whose bits lab is easy at cost 0 and wt derivable at cost B(10^1100). The slab theorem (NoPatchRuleByDiagonalizationPartIV §6.4) gives a slab with terminals(n) terminals, within size (terminals(n) + B(10^1100) + 6)^4 ≤ B(10^1400) and width B(1000) + 10 ≤ B(10000), whose value at x is the sum of wt(g) over the guesses g with lab(g) = x. At x = bits(j) with n(j) = n, lab(g) = bits(j) exactly when g carries the key and the packets of j, so the value is Σ_v [v an execution of j]·Π weights = factor(j). (b) The sum is volume(J)·t₀ ≤ Q·t₀ ≤ Ω (Checks).

*Cost clauses*, in the order of the formal library. The presentation of the guesses is the product of the key presentation, the family of n + 1 packet presentations and the family of b₀ options of the row presentation (NoPatchRuleByDiagonalizationPartIV §2.1), fast with width B(1000) and cost B(10^1100) by the rules for products, families and options (NoPatchRuleByDiagonalizationPartIV §2.2), from keys and rows at B(10^200) and packets at B(10^225) (1.3); its components are easy at cost 0 (NoPatchRuleByDiagonalizationPartIV §2.3). From its bits: "the packet list is sorted" (every amount differs from 0, and for i < i′ the coordinates are in ≺-order; NoPatchRuleByDiagonalizationPartIV §§1.4 and 3.5), "v is ascending" and "every row present has the guessed key" each cost B(10^980); the vector π(contents(v)) − summary is emitted at cost B(10^990), from the public rows of the b₀ entries (each the row's charges joined with the dense vector (1, e, −e)) and the single entries of the packets (NoPatchRuleByDiagonalizationPartIV §§4.2 and 4.3), and its vanishing is a test (NoPatchRuleByDiagonalizationPartIV §4.5); the three tests joined (NoPatchRuleByDiagonalizationPartIV §1.3), "v is an execution" costs B(10^1000). wt is a selector on that test between the product of b₀ weights in {−1, 0, 1} (NoPatchRuleByDiagonalizationPartIV §3.3) and 0, at cost B(10^1100). lab is easy at cost 0, its bits being padded code bits of the key and the packets (NoPatchRuleByDiagonalizationPartIV §7.4). Each cost is closed by a budget inequality in T, the B(i) and N (NoPatchRuleByDiagonalizationPartIV §8.2).

Route detail: (a) in full given the cost clauses, which are an outline; (b) in full.

**Checks.**

- *Exponents.* terminals(n) ≤ P·t₀ = B(10^960 + 10^230) ≤ B(10^1100); (3·B(10^1100))^4 = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); Q·t₀ = 3N·B(peak − gap + 10^230) < N·B(z₀) = Ω, since gap/2 − 10^230 ≥ 1 and B(1) > 3; the word fits, B(10^200) + B(10^225) ≤ B(10^230) = t₀ (computed in exponents of 2).
- *Every slab has a terminal.* At n = 0 a job has one slot and terminals(0) = t₀ ≥ 1, so every S_n has at least one terminal, as the compression property asks.
- *The key in every slot.* The bits of a job at the slot i are the t₀ bits of word(k(j), u_i): the key is repeated in each of the n(j) + 1 slots, and the slot 0 alone determines it.

### 2.2 The compressed stage

For p, z, t ∈ ℕ write CP_φ(p, z, t) for the clause of the compression property at one triple: there is T₀ such that at every scale with T ≥ T₀ every family of slabs (indexed by any set), each with at least one terminal, within size B(p) and width B(t), has a compression in reading φ with parameters z and t (NoPatchRuleByDiagonalization §3.4). CP_φ holds exactly when CP_φ(p, z, t) holds for all p, z and t ≥ 100.

Let A be a starter. Define a *stage* of A: a family of slabs S_n (n < P), S_n with terminals(n) terminals, such that S_(n(j))(bits(j)) = factor(j) for every job j, no bound on size or width being part of a stage, together with a compression of (S_n)_(n<P) in reading φ with parameters z₀ and t = 10000. That is a finite set Δ with #Δ ≤ B(1), a cost gate Γ = (g, l, τ) with |g| ≤ 1 and |l| ≤ D, and kits K_n on terminals(n) terminals over Δ, each with at most 2^(B(10100)) records, at most 2^(B(10100)) keys and charges of absolute value at most 2^(B(1)), with the nearness and the bounds of NoPatchRuleByDiagonalization §3.4. For a profile J, bundle(J) is the bundle value of the kits K_(n(j)), j ∈ J, at the bits bits(j) and the integer temperature(J); value(x) = Σ over the profiles J allowed at x of bundle(J). A *choice* for J is a family c = (c_j)_(j∈J) of configurations c_j of K_(n(j)) at bits(j); its cost is cost(c) = Σ_j cost(c_j) ∈ ℤ^Δ; c is *accepted* when Γ accepts (temperature(J), cost(c)); its *term* is ω_φ(temperature(J) + cost(c)(τ))·Π_j weight(c_j).

Prove:

- (a) Given CP_φ, there is T₀ such that at every scale with T ≥ T₀ every starter has a stage. The proof supplies T₀: every threshold that CP_φ gives at (p, z, t) = (10^1400, z₀, 10000) serves.
- (b) If J is allowed at x, then ω_φ(temperature(J))·Π_(j∈J) factor(j) is err(Ω·B(1))-near bundle(J).
- (c) A_φ(x) is 1/4-near value(x) at every input x.
- (d) bundle(J) is the sum of the terms of the accepted choices for J; and if J is allowed at some input and a choice c is accepted, then Σ_j #c_j ≤ Ω·B(1) and −D ≤ temperature(J) + cost(c)(τ) ≤ 0.
- (e) *One clause suffices.* If CP_φ(10^1400, z₀, 10000) holds with threshold T₀, then at every scale with T ≥ T₀ every starter has a stage. (a) follows, as CP_φ gives that clause, 10000 being at least 100.

Locator: OAI26lib, D/PhaseBSlabs.lean, namespace Recut (Stage, Stage.obtain_stage, Stage.kit, Stage.gate, Stage.bundle, Stage.value, Stage.bundle_near, Stage.value_near, Stage.State, Stage.cost, Stage.Accept, Stage.exponent, Stage.term, Stage.bounds, Stage.bundle_eq); the proof of Stage.obtain_stage uses the compression property at this one triple, which (e) records. Lean: the clause CP_φ(p, z, t) with a threshold T₀ as `CompressionClause`, and CP_φ as `CompressionProperty`; (a)–(e) are not stated there.

*Needs:* 1.3, 2.1; NoPatchRuleByDiagonalization §§1.2 and 3.4.

Route: (e), and so (a): each S_n of 2.1(a) has terminals(n) ≥ 1 terminals and is within size B(10^1400) and width B(10000), so at a scale with T ≥ T₀ the clause gives a compression of (S_n)_(n<P) with parameters z₀ and 10000. (b) The nearness of the compression at the list (n(j))_(j∈J), whose terminals total at most Ω = N·B(z₀) (2.1(b)), at the bits bits(j) and the integer temperature(J) ≤ 0 (1.3), with S_(n(j))(bits(j)) = factor(j). (c) By 1.3(d) and (b), and NoPatchRuleByDiagonalization §1.2(b)(ii) over at most 2^Ω profiles (1.3(e)), as Ω + 2 ≤ Ω·B(1): the two sums are err(2)-near, and err(2) = 1/4. (d) The definition of bundle values (NoPatchRuleByDiagonalization §3.4: κ_φ(j, c) is ω_φ(j + c(τ)) on the accepted (j, c) and 0 elsewhere), and the bounds of the compression at the same list.

Route detail: in full.

**Checks.**

- *The empty profile.* bundle(∅) = κ_φ(0, 0) = 1, because the gate of every compression accepts (0, 0) (NoPatchRuleByDiagonalization §3.4, Checks); the left side of (b) is ω_φ(0)·1 = 1.
- *Modulo m.* ω_φ(e) = [e = 0], so only the profiles of temperature 0 contribute to A_φ(x), and an accepted choice contributes only at total exponent temperature(J) + cost(c)(τ) = 0.
- *Where the reading enters.* Only (b) and (c) use the nearness of the compression; (d) is an identity of finite sums in which the reading enters through ω_φ alone.

### Examples

The slabs for jobs of one slot; the empty profile and its bundle value 1; profiles of nonzero temperature modulo m.

### Dependencies

2.1 uses 1.1, 1.2, 1.3, NoPatchRuleByDiagonalization §§1.4 and 3.4 and NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 2.1, 2.2, 2.3, 3.3, 3.5, 4.2, 4.3, 4.5, 6.4, 7.4 and 8.2. 2.2 uses 1.3, 2.1 and NoPatchRuleByDiagonalization §§1.2 and 3.4.

## Layer 3: The output soup and phase B

This layer turns the configurations of the kits of a stage into rows decorated with the packets of their job, checks each worker by additive charges that decode every valid multiset uniquely, and assembles these rows into a soup small and fast of type B whose value is exactly the compressed value.

### 3.1 Decorated records and their decoding

Fix a stage of a starter A. Define:

- a *worker*: a pair w = (k, n) of a key k of A and an index n < P; the worker of a job j is (k(j), n(j));
- a *tile*: a pair t = (n, ρ) of an index n < P and a record ρ of K_n; its bit, weight, charges and sockets are those of ρ in K_n; if ρ carries a terminal, written as the terminal (i, b) of 2.1, the slot of t is i and its position b; t is an *anchor* when it carries a terminal of position 0;
- a *colour*: a pair (n, κ) of an index n < P and a key κ of K_n; the socket of the tile (n, ρ) at a port is ((n, κ), (n, κ′)), (κ, κ′) being the socket of ρ there;
- the *blank packet* (exp, 0);
- a *row*: a triple r = (k, t, u) of a key k of A, a tile t and a packet u, with u blank unless t is an anchor; its worker is (k, n) for t = (n, ρ);
- the *decoration* of a record ρ of K_(n(j)) by a job j: the row (k(j), (n(j), ρ), u), with u the packet of j at the slot of ρ if (n(j), ρ) is an anchor and u blank otherwise; for a configuration c of K_(n(j)) at bits(j), emit(j, c) is the multiset of the decorations of its records.

*The checks of a multiset m of rows.* Token coordinates are the triples (a, b, z) with a < P, b < t₀ and z a bit. A row r = (k, t, u) whose tile carries a terminal of slot i has *token charge* [position of t = b]·[bit of t = z] − [t an anchor]·[word(k, u)_b = z] at (i, b, z), and 0 at the other token coordinates; a row whose tile carries no terminal has token charge 0. Socket coordinates are the ordered pairs of colours; the *socket charge* of r at a pair is the number of ports of its tile carrying that pair minus the number carrying its reverse. m is *good* when its total socket charge and its total token charge are at most 0 at every coordinate. roots(m) is the number of rows of m whose tile is at the terminal 0 of its kit.

The lemma on socket charges is NoPatchRuleByDiagonalizationPartIX §4.1: for records with sockets over any set of keys, a finite multiset of records is balanced if and only if its total socket charge is at most 0 at every socket. It is cited here, with the route and the status of that section.

Prove:

- (a) emit is faithful (NoPatchRuleByDiagonalizationPartV §6.2) for the worker of a job and the worker of a row.
- (b) Let j be a job and c a configuration of K_(n(j)) at some x. The decorations of the records of c by j have total token charge at most 0 everywhere if and only if x = bits(j).
- (c) Every emit(j, c) is good and has exactly one root; and for every function h from packets to an additive commutative monoid, the sum of h(u) over the rows (k, t, u) of emit(j, c) with t an anchor is Σ_(i≤n(j)) h(u_i).
- (d) *Decoding.* If m ≠ 0 is a multiset of rows all of one worker w, roots(m) ≤ 1 and m is good, then m = emit(j, c) for a job j with worker w and a configuration c of K_(n(j)) at bits(j).

Locator: OAI26lib, D/PhaseBRows.lean, namespace Recut (first, Starter.Worker, Starter.worker, Starter.blank, Stage.Tile, Stage.Color, Stage.slot, Stage.position, Stage.Anchor, Stage.Row, Stage.decorate, Stage.emit, Stage.emit_ne, Stage.faithful, Stage.position_sum, Stage.anchor_sum, Stage.Token, Stage.address, Stage.token, Stage.TokensPass, Stage.tokens_iff, Stage.tint, Stage.socket, Stage.roots, Stage.Balanced, Stage.bal_iff, Stage.balanced_emit, Stage.roots_emit, Stage.Good, Stage.good_iff, Stage.good_emit, Stage.decode); the lemma on socket charges is D/SocketCharge.lean (socketCharge_le_iff), and a configuration at exactly one input D/GrammarKnit.lean (Knit.existsUnique_valid).

*Needs:* 1.3, 2.1, 2.2; NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4; NoPatchRuleByDiagonalizationPartV §6.2; NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3; NoPatchRuleByDiagonalizationPartIX 4.1.

Route:

1. *Position sums.* In a configuration of K_n at x each terminal (i, b) is carried by exactly one record, whose bit is x at (i, b): every realisation of the configuration is a panel (NoPatchRuleByDiagonalizationPartVII §1.1), which carries each terminal at exactly one vertex (NoPatchRuleByDiagonalization §2.1), and a configuration gives its records at a terminal the bit of x there (NoPatchRuleByDiagonalization §3.4). So for a function h of a slot and a bit, the sum over the records at position b of h(slot, bit) is Σ_(i≤n) h(i, x at (i, b)).
2. (b) The total token charge at (i, b, z), i ≤ n(j), is [x at (i, b) = z] − [bits(j) at (i, b) = z]: the record at the terminal (i, b) gives the first term, and the anchor of slot i, which carries u_i, the second, word(k(j), u_i)_b being the entry of bits(j) at (i, b). At an a < P that is not a slot of j the total is 0. It is at most 0 for both values of z exactly when the two bits agree.
3. (c) The configuration is balanced, and the colours tint its sockets injectively and compatibly with reversal, so the decorations are balanced and, by the lemma on socket charges, their total socket charge is at most 0 at every pair of colours; the token charges by (b) at x = bits(j); one root, that of the configuration (NoPatchRuleByDiagonalization §3.4); the anchor sum is the position sum at b = 0.
4. (a) A row of emit(j, c) has worker (k(j), n(j)); emit(j, c) ≠ 0, as it has a root. If emit(i, c) = emit(j, c′), the workers agree, the tiles give c = c′ as multisets of records, and NoPatchRuleByDiagonalizationPartVII §1.3 (a nonzero balanced multiset with at most one root is a configuration at exactly one x) gives bits(i) = bits(j), so the packets agree (2.1) and i = j; for a fixed j, decoration is injective.
5. (d) All tiles have the index n of w, and the multiset of their records is balanced (the lemma on socket charges for the rows, then the injective tint), nonzero and with at most one root, hence a configuration of K_n at exactly one x (NoPatchRuleByDiagonalizationPartVII §1.3). The anchor of slot i is carried by exactly one record (step 1); let u_i be the packet of its row and j the job (k, n, (u_i)_(i≤n)). The rows that are not anchors carry the blank packet, so m is the multiset of the decorations by j, and (b) gives x = bits(j).

Route detail: in full, given the lemma on socket charges, whose route and status are those of NoPatchRuleByDiagonalizationPartIX §4.1.

**Checks.**

- *Anchors.* A configuration has a record at every terminal, hence n(j) + 1 anchors, one in each slot.
- *The address separates slots.* For n = 1 and t₀ = 2 let bits(j) be 1, 0 in slot 0 and 0, 1 in slot 1, and let x be 0, 0 in slot 0 and 1, 1 in slot 1, the bits at position 0 swapped between the slots. The total token charge at (0, 0, 0) is 1 > 0. If the token coordinates forgot the slot a, the totals at (b, z) would be 0 for all b and z and this x would pass. Over all 16 inputs x at n = 1, t₀ = 2 only x = bits(j) passes (computed).
- *Two roots.* A one-record kit has the balanced multiset {r, r} with two roots, which is a configuration at no x (NoPatchRuleByDiagonalizationPartVII §1.1, Checks); (d) asks roots(m) ≤ 1, which the key coordinates of 3.2 enforce.
- *Socket charges.* On 3,000 random multisets of at most 10 sockets over three keys, balance holds exactly when every total socket charge is at most 0 (computed); a socket (κ, κ) has charge 0 everywhere.

### 3.2 The output soup

Let E be a stage of a starter A. Define the *output soup* O:

- its rows are the rows of 3.1, and the key of a row is its first entry, a key of A;
- its coordinates are the public coordinates of A, the set Δ ∪ {∗}, the keys of A, and the pairs (w, s) of a worker w and a socket or token coordinate s;
- for a row r = (k, t, u), post(r) is the vector with u's amount at u's public coordinate if t is an anchor, and 0 otherwise;
- the charges of r are post(r) on the public coordinates, [t an anchor] at ∗, χ(t, δ) + g(δ)·post(r)(exp) at δ ∈ Δ, [k′ = k]·[t at the terminal 0] at the key k′, and at (w, s) the socket or token charge of r at s if w is the worker of r, and 0 otherwise;
- the exterior charges of (p, β) are the exterior public charge of 1.2 on the public coordinates, −Q at ∗ and −l(δ) at δ when p is the all-zero processor (0 there for every other p), and 0 at the keys and the pairs (w, s);
- the thresholds are the public threshold on the public coordinates, 0 on Δ ∪ {∗}, 1 at the keys and 0 at the pairs (w, s);
- the exponent of r is χ(t, τ) + post(r)(exp), its weight is that of t, and the cap is Ω·B(1).

Prove:

- (a) O is small of type B.
- (b) A multiset m of rows satisfies the charge conditions of O at x if and only if Σ_(r∈m) post(r) is admitted at x (1.2), m has at most Q anchors, Σ_(r∈m) (χ(t, δ) + g(δ)·post(r)(exp)) ≤ l(δ) for every δ ∈ Δ, at most one row of each key has its tile at the terminal 0, and the rows of each worker form a good multiset.
- (c) For a profile J whose jobs have distinct workers and a choice c for J, the aggregate Σ_(j∈J) emit(j, c_j) is valid at x for O if and only if J is allowed at x and c is accepted.
- (d) If m is valid at x for O, then for every worker w with rows in m, those rows form emit(j, c) for a job j with worker w and a configuration c of K_(n(j)) at bits(j).
- (e) O_φ(x) = value(x) at every input x.

Locator: OAI26lib, D/PhaseBOutput.lean, namespace Recut (Stage.post, Stage.unitCharge, Stage.fee, Stage.score, Stage.mix, Stage.total_post, Stage.total_unit, Stage.total_fee, Stage.total_blend, Stage.Small, Stage.Coord, Stage.tax, Stage.offset, Stage.perKey, Stage.perWorker, Stage.output, Stage.small, Stage.ChargesOK, Stage.charges_iff, Stage.total_worker, Stage.localize, Stage.worker_checks, Stage.key_checks, Stage.tax_checks, Stage.aggregate_charges, Stage.aggregate_size, Stage.aggregate_exponent, Stage.aggregate_valid, Stage.aggregate_term, Stage.value_eq).

*Needs:* 1.2, 1.3, 2.2, 3.1; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalization §§3.1 and 3.4; NoPatchRuleByDiagonalizationPartV §6.2.

Route:

1. (a) Ω·B(1) = N·B(z₀ + 1) ≤ N·B(peak − gap/10) (Conventions). O is a soup of ArithmeticTensorPricesPartII §8.1: its rows, coordinates and keys are finite, the kits of a compression having finitely many records and keys; its thresholds are 0 or 1; its weights lie in {−1, 0, 1}.
2. (b) The four blocks of coordinates, read one at a time, the offsets being supplied once.
3. (c) On the aggregate, the posts sum to net(J) (the anchor sums of 3.1(c)); the anchors number volume(J); the coordinate δ totals cost(c)(δ) + g(δ)·temperature(J); the key k carries #{j ∈ J : k(j) = k} roots, one for each emission (3.1(c)); the rows of the worker of a job j form emit(j, c_j) (NoPatchRuleByDiagonalizationPartV §6.2(i)), good by 3.1(c), and a worker of no job has none. So by (b) the charge conditions say that net(J) is admitted, volume(J) ≤ Q, c is accepted and the keys are distinct: J is allowed and c accepted. Then size and exponent: #aggregate = Σ_j #c_j ≤ Ω·B(1) = cap, and the exponent of the aggregate is temperature(J) + cost(c)(τ) ∈ [−D, 0] (2.2(d)).
4. (d) The key condition bounds by 1 the roots among the rows of w, which all have w's key; the worker condition makes them good; 3.1(d).
5. (e) NoPatchRuleByDiagonalizationPartV §6.2(iii) with the jobs and rows keyed by workers, valid = valid at x for O, outer = allowed at x (distinct keys give distinct workers), inner = accepted, and f the term of O. The term of the aggregate is the term of c, its exponent being as in (c) and its weight Π_j weight(c_j); so O_φ(x) = Σ_(J allowed) Σ_(c accepted) term(c) = Σ_J bundle(J) (2.2(d)) = value(x).

Route detail: in full.

**Checks.**

- *The empty multiset.* It is valid for O at x if and only if the empty multiset of A is valid at x and Γ accepts (0, 0), as the offsets −Q and −l(δ) meet the thresholds 0 exactly when every l(δ) ≥ 0: it is the aggregate of the empty profile, as in (c). The gate of a compression accepts (0, 0) (NoPatchRuleByDiagonalization §3.4, Checks), so the empty multiset is valid for O exactly when it is valid for A.
- *Distinct workers, repeated keys.* Two jobs of one key and different lengths have distinct workers. The aggregate of their emissions has two roots at that key and fails the key condition, and the profile is not allowed, as (c) says; without the key coordinates the aggregate would be valid for a profile that is not allowed.
- *The cap.* z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899 = peak − gap/10, so Ω·B(1) ≤ N·B(peak − gap/10) (computed).

### 3.3 The output soup is fast

Prove: O is fast with width B(30000) and cost B(10^600) (ArithmeticTensorPricesPartII §8.1), so it is fast of type B.

Locator: OAI26lib, D/PhaseBOutput.lean, namespace Recut (Stage.w, Stage.budget, Stage.rawCodec, Stage.rowCodec, Stage.workerCodec, Stage.localCodec, Stage.coordCodec, Stage.tile_fast, Stage.coord_fast, Stage.threshold_easy, Stage.row_fast, Stage.key_easy, Stage.packet_easy, Stage.tile_easy, Stage.anchor_easy, Stage.post_emits, Stage.mix_fast, Stage.tax_emits, Stage.key_emits, Stage.ballot_emits, Stage.token_emits, Stage.check_emits, Stage.worker_emits, Stage.charge_emits, Stage.once_emits, Stage.ext_emits, Stage.fast) and D/SocketCharge.lean (emits_socketCharge).

*Needs:* 1.2, 1.3, 2.1, 2.2, 3.1, 3.2; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalization §§1.4 and 3.4; NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2; NoPatchRuleByDiagonalizationPartIX 4.2.

Route (an outline, in the order of the formal library, with w = B(30000)):

1. *Presentations.* Rows are presented by the product of key, tile and packet presentations, restricted to "if the tile is not an anchor, the packet is blank"; Δ ∪ {∗}, tiles, colours, indices and queries (position, bit) by binary numbering through a bijection (NoPatchRuleByDiagonalizationPartIV §2.1); workers, socket pairs and tokens by the products key × index, colour × colour and index × query; coordinates by the sum of four presentations: A's public one, that of Δ ∪ {∗}, A's key presentation, and the product of the worker presentation with the sum of socket pairs and tokens. Tiles number at most P·2^(B(10100)) ≤ 2^(B(20000)), by the record bound of the compression, and so do colours, indices (P), queries (2t₀ ≤ B(10^240)) and Δ ∪ {∗} (B(1) + 1 ≤ B(2)); each such presentation is fast with width w and cost B(21000) (NoPatchRuleByDiagonalizationPartIV §3.4) and has length at most w, so every function of a tile is derivable in one step (NoPatchRuleByDiagonalizationPartIV §1.8).
2. *Coordinates and threshold.* The coordinates are fast at B(10^600) (NoPatchRuleByDiagonalizationPartIV §2.2, A's presentations, the public one fast at B(10^210) by 1.3, widened from width B(1000), NoPatchRuleByDiagonalizationPartIV §4.6); the threshold is derivable at that cost from A's threshold and constants.
3. *Rows.* Rows are fast at B(10^600): the product of the key, tile and packet (B(10^225), 1.3) presentations, and the restricting test, one step on the tile and an equality with the constant blank packet. The key, the tile and the packet are easy at cost 0 from the row (NoPatchRuleByDiagonalizationPartIV §2.3).
4. *Posts and Δ-charges.* post is emitted at B(10^250), a selector on "anchor" between the single entry of the packet and 0 (NoPatchRuleByDiagonalizationPartIV §§4.2 and 4.3). For |a| ≤ 1 and δ ∈ Δ, χ(t, δ) + a·post(r)(exp) is derivable at B(10^300) and at most 2^(B(10^270)) in absolute value: χ in one step with |χ| ≤ 2^(B(1)), post read at the constant coordinate exp (NoPatchRuleByDiagonalizationPartIV §4.5) and at most 2^(B(10^260)), then a product and a sum (NoPatchRuleByDiagonalizationPartIV §3.3).
5. *The charge blocks.* The Δ ∪ {∗} block is emitted densely at B(10^300) (NoPatchRuleByDiagonalizationPartIV §4.2: at most B(2) coordinates); the key block as one entry at the row's key, of amount [t at the terminal 0], at cost 1; the token charges densely over the queries, each amount a function of the tile and of one bit of word(k, u), which is easy from the row (NoPatchRuleByDiagonalizationPartIV §7.4), then placed at the slot's address (NoPatchRuleByDiagonalizationPartIV §4.2, transport), at B(10^250); the socket charges at cost 8, by the emission of socket charges of NoPatchRuleByDiagonalizationPartIX §4.2 (with k = 1: two point charges at each of the four ports), the socket at each port being one step on the tile; both placed at the row's worker at B(10^260); the four blocks joined at B(10^600).
6. *Exterior charges.* A's exterior emissions, widened, and the offsets −cap, 0, −D, −Q and −l(δ), dense vectors with entries at most 2^(B(10^200)) in absolute value (cap ≤ N·B(peak + 10^20) and |l| ≤ D), placed by a selector on "p is the all-zero processor" at B(10^220); joined at B(10^600).
7. *The fast data.* The key presentation is A's, widened, and the key is easy from the row (step 3); the weight is one step on the tile; the exponent χ(t, τ) + post(r)(exp) is as in step 4 with a = 1, at most 2^(B(10^270)) ≤ 2^(B(10^600)) in absolute value.

Each cost is closed by a budget inequality in T, the B(i) and N (NoPatchRuleByDiagonalizationPartIV §8.2).

Route detail: an outline.

**Checks.**

- *Exponents.* log₂ of P·2^(B(10100)) is 10^960·T + B(10100) < B(20000); 3·(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); cap ≤ N·B(peak + 10^20) ≤ 2^(B(10^200)) and D = 2^(2·B(10^6)) ≤ 2^(B(10^200)); the widths B(1000) ≤ B(30000) (computed in exponents of 2).
- *Type A is type B.* The fast data of A, of width B(1000) and cost B(10^200), are fast data of width B(30000) and cost B(10^600) (NoPatchRuleByDiagonalizationPartIV §4.6), which is why A's presentations can be reused for the public and key blocks of O.

### 3.4 Phase B

Prove:

- (a) *The input (I4_φ)* of NoPatchRuleByDiagonalization §4.3: in every reading φ, CP_φ implies PB_φ (NoPatchRuleByDiagonalization §4.2). The proof supplies the threshold of PB_φ: every threshold that CP_φ gives at (p, z, t) = (10^1400, z₀, 10000) serves.
- (b) *From one clause.* In every reading φ, if CP_φ(10^1400, z₀, 10000) holds with threshold T₀ (2.2), then PB_φ holds with the threshold T₀. (a) follows.

Locator: OAI26lib, D/PhaseBOutput.lean (Recut.stepFlavor, one declaration for both readings; Recut.assemblyStep, the same statement at the default instance of the reading, which is dyadic, D/Flavor.lean), D/SoupFast.lean (PhaseB) and D/Final.lean (CompressionImpliesPhaseB, the implication as a statement); (b) is written here, from the proof of Recut.stepFlavor, which uses the compression property at the one triple only. Lean: (b) is `phaseB_of_compressionClause` and (a) is `phaseB_of_compressionProperty`, with PB_φ as `PhaseB`.

*Needs:* 1.2, 2.2, 3.2, 3.3; NoPatchRuleByDiagonalization §§1.2, 3.1, 3.4, 4.2 and 4.3.

Route: Let T₀ be a threshold of CP_φ(10^1400, z₀, 10000) and take a scale with T ≥ T₀. Let A be a soup small and fast of type A and choose fast data for it, a starter (1.2). 2.2(e) gives a stage, and the output soup O of 3.2 is small of type B (3.2(a)) and fast of type B (3.3). At every input x, O_φ(x) = value(x) (3.2(e)) and A_φ(x) is 1/4-near value(x) (2.2(c)), so A_φ(x) is 1/4-near O_φ(x). This is (b), and (a) follows, CP_φ giving the clause since 10000 ≥ 100.

Route detail: in full, given the cost clauses of 2.1 and 3.3, which are outlines.

Comparison. In the dyadic reading PB_φ is the conclusion of ArithmeticTensorPricesPartII §8.1(e), and modulo m that of PlanarPricesInPositiveCharacteristic §2.4 (e_m) (NoPatchRuleByDiagonalization §4.2(a)). ArithmeticTensorPricesPartII §8.1(e) states the implication from the compression property with a locator, and PlanarPricesInPositiveCharacteristic §2.4 with an outline that names the formal library's step and stops there; (a) is its route in both readings (NoPatchRuleByDiagonalization §4.3(a) and (b)). No step of the route uses a property of ω_φ: 1.3(d) and 3.2(e) re-index finite sums, the construction of O from a stage does not involve the reading, and the reading enters the existence of a stage, through the compression, and the nearness. The same route proves phase B for any exponent weight ω : ℤ → ℝ and any modulus μ > 0, with the compression property read for them; NoPatchRuleByDiagonalization §1.1 has exactly two kinds of reading, and this part states phase B for them.

**Checks.**

- *Thresholds.* The formal statements of (a) and of 2.2(a) assert some threshold only; that every threshold of the clause serves is read from their proofs, which return it. No largeness beyond T₀ is used: every inequality of Layers 1–3 holds at every scale.
- *The caps.* Phase B passes from the cap N·B(peak + 10^20) of type A to Ω·B(1) = N·B(z₀ + 1) ≤ N·B(peak − gap/10) of type B, a factor B(10^20 + 5·10^899 − 1) smaller (computed).
- *Two readings, one route.* At modulus 2 the dyadic phase B and phase B modulo 2 are different statements, as their values differ (NoPatchRuleByDiagonalization §3.1, Checks); (a) gives both from the corresponding compression properties, by the same construction of O.

### Examples

The worker with two slots and swapped bits; the empty multiset of the output soup; two jobs of one key; the caps of types A and B.

### Dependencies

3.1 uses 1.3, 2.1, 2.2, NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4, NoPatchRuleByDiagonalizationPartV §6.2, NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3 and NoPatchRuleByDiagonalizationPartIX 4.1. 3.2 uses 1.2, 1.3, 2.2, 3.1, ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalization §§3.1 and 3.4 and NoPatchRuleByDiagonalizationPartV §6.2. 3.3 uses 1.2, 1.3, 2.1, 2.2, 3.1, 3.2, ArithmeticTensorPricesPartII §8.1, NoPatchRuleByDiagonalization §§1.4 and 3.4, NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2 and NoPatchRuleByDiagonalizationPartIX 4.2. 3.4 uses 1.2, 2.2, 3.2, 3.3 and NoPatchRuleByDiagonalization §§1.2, 3.1, 3.4, 4.2 and 4.3.

## Layer 4: The final statements

This layer closes the diagonal argument: every named statement of NoPatchRuleByDiagonalization Layer 4 is proved by the part that owns it, so that the failure of the patch rule holds in every reading with no hypothesis, and, with the step from the crossing rule to the patch rule, the crossing rule fails.

### 4.1 The patch rule fails in every reading

Prove:

- (a) *The named statements hold.* Each of the eleven named statements of NoPatchRuleByDiagonalization §§4.1 and 4.3, the four inputs in every reading φ, is proved in the section named here:

  | Named statement | Proved in | Locator in OAI26lib |
  | --- | --- | --- |
  | (OL) | NoPatchRuleByDiagonalizationPartII §3.2(b) | D/DiskRouting.lean (HasOpenLift.assemblyStep) |
  | (SR) | NoPatchRuleByDiagonalizationPartII §4.3 | D/DiskRouting.lean (SparseGenus.assemblyStep) |
  | (NS) | NoPatchRuleByDiagonalizationPartIII §2.4 | D/SeparatorTree.lean (HasNames.assemblyStep) |
  | (PC), given (NS) | NoPatchRuleByDiagonalizationPartIII §3.4 | D/DiskPanel.lean (HasPanelCert.assemblyStep) |
  | (CS) | NoPatchRuleByDiagonalizationPartIII §7.4 | D/SeparatorConstruction.lean (HasSeparator.assemblyStep) |
  | (GA) | NoPatchRuleByDiagonalizationPartIX §1.3 | D/SeparatorNumeric.lean (Graded.Numeric.assemblyStep) |
  | (MS), given (GA) | NoPatchRuleByDiagonalizationPartIX §3.3 | D/SeparatorMeso.lean (HasMeso.assemblyStep) |
  | (I1_φ), that is HD_φ | NoPatchRuleByDiagonalizationPartV §8.1 | D/HostSimulate.lean (Host.stepFlavor) |
  | (I2_φ), given (PC), (OL), (SR) and (CS) | NoPatchRuleByDiagonalizationPartVIII §13.1 | D/GrammarStep.lean (PatchImpliesCompression.stepFlavor) |
  | (I3_φ), given (SR) and (MS) | NoPatchRuleByDiagonalizationPartIX §11.1 | D/PhaseA.lean (CompressionImpliesPhaseA.stepFlavor) |
  | (I4_φ) | 3.4(a) | D/PhaseBOutput.lean (Recut.stepFlavor) |

- (b) *The failure.* Hence, for every reading φ, dyadic or modulo an integer m ≥ 2, the patch rule PR_φ (NoPatchRuleByDiagonalization §3.2) fails. This is the statement of NoPatchRuleByDiagonalization §5.2, which is not restated here as a statement of this part: (b) is its route with every named statement it uses proved, so that it holds with no hypothesis.

Locator: OAI26lib, FF/NoPatch.lean (no_patch: the reading is a parameter, the seven class terms are supplied first and then the four inputs) with D/Final.lean (diagonal_impossible).

*Needs:* 3.4; NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, 3.2, 4.1, 4.2, 4.3, 5.1 and 5.2; NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3; NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4; NoPatchRuleByDiagonalizationPartV §8.1; NoPatchRuleByDiagonalizationPartVIII §13.1; NoPatchRuleByDiagonalizationPartIX 1.3; NoPatchRuleByDiagonalizationPartIX 3.3; NoPatchRuleByDiagonalizationPartIX 11.1.

Route: (a) The table: each input is one statement for both readings, and the seven class statements do not involve the reading; (NS) enters only through (PC), and (GA) only through (MS). (b) NoPatchRuleByDiagonalization §5.1(b), with its named statements supplied by (a). In words: suppose PR_φ. (I2_φ) gives CP_φ, and (I3_φ) and (I4_φ) give PA_φ and PB_φ, with thresholds T_A and T_B. At a scale with T ≥ max(T_A, T_B) (NoPatchRuleByDiagonalization §1.3), the host F of (I1_φ), fixed before any soup, is 1/4-near a soup A small and fast of type A, which is 1/4-near a soup B small and fast of type B, at every input, and some input x has F_φ(x) = 1 + B_φ(x). Then 1/2 ≥ 1 by NoPatchRuleByDiagonalization §1.2(b)(i) and (iv), a contradiction.

Route detail: the assembly is in full, given the named statements, which the sections of the table prove: those of NoPatchRuleByDiagonalizationPartII and NoPatchRuleByDiagonalizationPartIII, and the classes (GA) and (MS) of NoPatchRuleByDiagonalizationPartIX §§1.3 and 3.3, in full; NoPatchRuleByDiagonalizationPartV §8.1 in full given its cost clauses, which are outlines, and the calculus of NoPatchRuleByDiagonalizationPartIV; NoPatchRuleByDiagonalizationPartVIII §13.1 in full given the calculus of records of NoPatchRuleByDiagonalizationPartVII; the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1 in full given the cost clauses of its §§9.3 and 10.1, which are outlines; 3.4 here in full given the cost clauses of 2.1 and 3.3. The statement holds as far as these do.

Comparison. Modulo m the statement is PlanarPricesInPositiveCharacteristic §2.5, whose route from the inputs (a_m), (c_m), (d_m) and (e_m) of PlanarPricesInPositiveCharacteristic §2.4, stated there with outlines that name the formal library's steps, is the route above at m: (a_m) is NoPatchRuleByDiagonalizationPartV §8.1, (c_m) is NoPatchRuleByDiagonalizationPartVIII §13.1 with (PC), (OL), (SR) and (CS) supplied, (d_m) is the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1 with (SR) and (MS) supplied, and (e_m) is 3.4(a), each at the reading modulo m. PlanarPricesInPositiveCharacteristic §3.3 (no exact resolution of the crossing modulo any m ≥ 2) rests on that failure through its §3.2, as the formal library does: FF/Exact.lean (impossible) applies no_patch at the reading modulo m. In the dyadic reading, 4.2 gives the statement of ArithmeticTensorPricesPartII §8.1.

**Checks.**

- *No hypothesis left.* With the table, (b) takes no class and no input as a hypothesis; m = 1 is not a reading, and at modulus 1 the final inequality fails (NoPatchRuleByDiagonalization §1.2, Checks).
- *Which classes enter where.* (SR) serves (I2_φ) and (I3_φ); (NS) enters only through (PC), and (GA) only through (MS); (I1_φ) and (I4_φ) take no class.
- *Thresholds.* The thresholds of PA_φ and PB_φ are not explicit: both are those of CP_φ, which NoPatchRuleByDiagonalizationPartVIII §12.1 does not make explicit (for (I4_φ), 3.4). The statement and the route of 4.1 use only that the thresholds exist, so this Check alone cites that section.
- *Modulo 2 and dyadic.* At modulus 2 the two readings give two different patch rules (NoPatchRuleByDiagonalization §§1.1 and 3.2), and (b) excludes both.

### 4.2 The crossing rule fails

Prove: the crossing rule CR of NoPatchRuleByDiagonalizationPartVI §1.1, with integer errors, fails. Hence, by NoPatchRuleByDiagonalizationPartVI §1.1(a), the two-error crossing rule of ArithmeticTensorPrices §5.1 fails: this is the statement of ArithmeticTensorPricesPartII §8.1, which is not restated here as a statement of this part; here it holds with every input proved.

Locator: OAI26lib, D/Final.lean (NoCrossing.assemblyStep), D/PatchCrossing.lean (CrossingRule and, as a class, its negation NoCrossing) and D/PatchSpec.lean (CrossingImpliesPatch, read in the dyadic reading); the dyadic forms of the inputs Host.assemblyStep (D/HostSimulate.lean), CrossingImpliesPatch.assemblyStep (D/PatchFinish.lean), PatchImpliesCompression.assemblyStep (D/GrammarStep.lean), CompressionImpliesPhaseA.assemblyStep (D/PhaseA.lean) and Recut.assemblyStep (D/PhaseBOutput.lean); the closed statement in lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/TensorHeight.lean (noCrossing, private to its file) and lean/OAI/NumberTheory/Transcendence/PadicLogarithms/Theorems.lean (NoCrossing.assembled); the same assembly is a step of lean/OAI/NumberTheory/HeckeWeil/T/Exact/Laws.lean (hwAssembled).

*Needs:* 4.1; NoPatchRuleByDiagonalizationPartVI §§1.1 and 5.4; ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1.

Route: By NoPatchRuleByDiagonalizationPartVI §5.4(b), CR implies the patch rule in the dyadic reading, which fails by 4.1(b). The formal library closes this at the default instance of the reading, which is dyadic: one step takes the host diagonal and the four implications CR ⇒ PR_φ, PR_φ ⇒ CP_φ, CP_φ ⇒ PA_φ and CP_φ ⇒ PB_φ at φ dyadic to the failure of CR, and it is applied with the dyadic forms of the four input terms of 4.1, the term of NoPatchRuleByDiagonalizationPartVI §5.4(b) and the seven class terms supplied. The corollary is NoPatchRuleByDiagonalizationPartVI §1.1(a).

Route detail: in full, given 4.1 and NoPatchRuleByDiagonalizationPartVI §5.4(b).

Comparison. The route of ArithmeticTensorPricesPartII §8.1 passes from the two-error crossing rule with Gaussian-integer errors to CR by real parts (its step 1; NoPatchRuleByDiagonalizationPartVI §1.1, Comparison), and its inputs (a), (c), (d) and (e) are NoPatchRuleByDiagonalizationPartV §8.1, NoPatchRuleByDiagonalizationPartVIII §13.1, the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1, and 3.4(a) of this part, in the dyadic reading, with the classes supplied as in 4.1 (NoPatchRuleByDiagonalization §4.3(b)), and its input (b) is NoPatchRuleByDiagonalizationPartVI §5.4(b). So the statement of ArithmeticTensorPricesPartII §8.1 holds with every input routed through this roadmap and its sibling parts, by that route as well as by the corollary above.

**Checks.**

- *No reading.* CR has no reading parameter (NoPatchRuleByDiagonalizationPartVI §1.1); modulo m its place is taken by the exact resolutions of PlanarPricesInPositiveCharacteristic Layer 3, none of which exists by PlanarPricesInPositiveCharacteristic §3.3.
- *Where the failure lies.* The clause D = 1 of CR holds with C = 1, and at precision A = 0 the empty family of terms works (NoPatchRuleByDiagonalizationPartVI §1.1, Checks); so the failure is at some D ≥ 2 and some A ≥ 1.

### Examples

The table of the eleven named statements; the dyadic and the modulo 2 patch rules; the clause D = 1 of the crossing rule.

### Dependencies

4.1 uses 3.4, NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, 3.2, 4.1, 4.2, 4.3, 5.1 and 5.2, NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3, NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4, NoPatchRuleByDiagonalizationPartV §8.1, NoPatchRuleByDiagonalizationPartVIII §13.1, NoPatchRuleByDiagonalizationPartIX 1.3, NoPatchRuleByDiagonalizationPartIX 3.3 and NoPatchRuleByDiagonalizationPartIX 11.1. 4.2 uses 4.1, NoPatchRuleByDiagonalizationPartVI §§1.1 and 5.4, ArithmeticTensorPrices §5.1 and ArithmeticTensorPricesPartII §8.1.

## Downstream consumers

- *NoPatchRuleByDiagonalization*, which this part continues: its named input (I4_φ) of §4.3 is proved by 3.4(a), and its §5.2, the failure of the patch rule in every reading, is closed by 4.1. That roadmap names this part in its own Downstream consumers.
- *ArithmeticTensorPricesPartII §8.1*: its input (e) is 3.4(a) in the dyadic reading, and its statement, the failure of the two-error crossing rule, is closed by 4.2. *PlanarPricesInPositiveCharacteristic §2.4 (e_m)* is 3.4(a) modulo m, and its §2.5 is closed by 4.1, which through its §3.2 also carries its §3.3. The relations are the Comparisons of 3.4, 4.1 and 4.2.
- *The end goals* of the Summary are reached through these: modulo a prime through PlanarPricesInPositiveCharacteristic, to DivisorClassesOnSurfacesOverFiniteFields, and dyadically through ArithmeticTensorPricesPartII §8.1 and ArithmeticTensorProductFormula, to ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:

- sorted packet lists over a linear order, their summaries, uniqueness and existence, for finite supports (1.1);
- starters, public coordinates, public rows and sums, exterior public charges and thresholds, admission, and the lemma on public sums: validity as admission, loads and entry bounds, and the bound Q on the grouped loads (1.2);
- packets, jobs, profiles, net charges and temperatures, allowed profiles, the orders of public coordinates and rows, executions of a job and their emissions, factors, the factorisation of A_φ(x) over allowed profiles, also for any injective numberings of the public coordinates and of the rows, and the count of allowed profiles (1.3);
- the terminals of a job length, the words of a key and a packet, the bits of a job, the slabs S_n with S_(n(j))(bits(j)) = factor(j), and the terminal bound of allowed profiles (2.1);
- the clause CP_φ(p, z, t), stages of a starter, bundle values of profiles, the compressed value, its 1/4-nearness to A_φ(x), and the bundle value as a sum over accepted choices (2.2);
- workers, tiles, colours, anchors, decorated rows, token and socket charges per worker, goodness, roots, and the decoding theorem (3.1);
- the output soup, its smallness of type B, its charge conditions, the validity of aggregates and the identity O_φ(x) = value(x) (3.2), and its fastness of type B (3.3);
- phase B from one clause of the compression property, and the input (I4_φ) of NoPatchRuleByDiagonalization §4.3 in every reading, with its route (3.4); ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m) state its instances in the dyadic reading and modulo m with locators only, and 3.4(a) differs from them in being one statement for both readings, proved here;
- the closure of the diagonal argument: the discharge of the eleven named statements by the parts that prove them, and the assembly that gives the failure of the patch rule in every reading with no hypothesis (4.1), and the failure of the crossing rule (4.2).

Stated by other roadmaps and cited here:

- NoPatchRuleByDiagonalization §§1.1–1.4 (readings, nearness, scales, the bit language), §2.1 (panels), §§3.1–3.4 (values, the patch rule, sockets and kits, bundle values, slabs, compressions and the compression property), §§4.1–4.3 (the classes, PA_φ, PB_φ, HD_φ and the four inputs), §5.1 (the diagonal and the conditional failure) and §5.2 (the failure of the patch rule in every reading, the statement that 4.1 closes).
- ArithmeticTensorPricesPartII §8.1: soups, validity, group sparsity, smallness and fastness of types A and B; its inputs (a)–(e), the first step of its route, and its statement, the failure of the two-error crossing rule, which 4.2 closes. ArithmeticTensorPrices §5.1: the two-error crossing rule.
- NoPatchRuleByDiagonalizationPartIV §§1.1, 1.3, 1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.1–4.3, 4.5, 4.6, 6.4, 7.4 and 8.2: the calculus of the bit language, loads, the slab theorem, padding and grade arithmetic.
- NoPatchRuleByDiagonalizationPartV §§6.1–6.3: tapes, faithful emissions, aggregates, the re-indexing of sums and the count of capsules; §8.1: the host diagonal.
- NoPatchRuleByDiagonalizationPartVI §1.1: the crossing rule with integer errors and its comparison with that of ArithmeticTensorPrices; §5.4(b): the step from it to the patch rule in the dyadic reading.
- NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3: the realisations of a configuration are panels, and a nonzero balanced multiset with at most one root is a configuration at exactly one input.
- NoPatchRuleByDiagonalizationPartIX §§4.1 and 4.2: the lemma on socket charges and their emission; §§1.3 and 3.3: the classes (GA) and (MS); §11.1: the input (I3_φ).
- NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3, NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 and NoPatchRuleByDiagonalizationPartVIII §13.1: the classes (OL), (SR), (NS), (PC) and (CS) and the input (I2_φ), with the threshold of the compression property in NoPatchRuleByDiagonalizationPartVIII §12.1.
- PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2 and 3.3: the inputs and the failure modulo m and the absence of exact resolutions modulo m, compared in 3.4 and 4.1.

Not in this part: the routes of the classes and of the inputs other than (I4_φ) (the parts named in 4.1); the step from the crossing rule to the patch rule (NoPatchRuleByDiagonalizationPartVI); the residue counterpart of that step (PlanarPricesInPositiveCharacteristic §3.2). The header of D/PhaseBProfile.lean compares the step with a write-up of the same collection on stabilizer rank, recorded in the last paragraph of the Scope and ownership of NoPatchRuleByDiagonalization; it is not cited.

## Exact supplier contracts

### From Mathlib

- `Fintype.orderIsoFinOfCardEq` and `Finset.sort` with `Finset.sortedLT_sort` (`Mathlib/Data/Finset/Sort.lean`): increasing enumerations of a finite linear order and of a finite subset of a linear order (1.1).
- `StrictMono.orderIsoOfSurjective` (`Mathlib/Order/Hom/Set.lean`): a strictly increasing surjection is an order isomorphism (1.1).
- `Multiset` and `finsum`: multisets of rows and records and the finite sums of values (Layers 1–3).
- `Multiset.filterMap` (`Mathlib/Data/Multiset/Filter.lean`), `Pi.single`, `StrictMono` and `Monotone`: the contents of a tape, the summary of a packet list, sorted lists and ascending tapes, as `Suggested.lean` writes them (1.3).

### From Tau Ceti

- Nothing: this roadmap uses no declaration of Tau Ceti.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §§1.1 and 1.2: readings, ω_φ, μ_φ, nearness, err(n) and the calculus (b)(i)–(iv), assumed as stated there (Layers 2–4).
- §1.3: scales and the existence of arbitrarily large ones (1.2, 4.1); §1.4: derivability, presentations, fastness, easy maps and emissions (1.2, 2.1, 3.3).
- §2.1: a panel carries each terminal at exactly one vertex (3.1).
- §3.1: the values of soups (1.3, 3.2, 3.4); §3.2: the patch rule PR_φ (4.1); §3.3: sockets, balance, kits and their assembly condition (3.1); §3.4: configurations, costs, weights, cost gates, κ_φ, bundle values, slabs within a size and a width, compressions and CP_φ, with the Check that the gate of a compression accepts (0, 0) (2.1, 2.2, 3.1, 3.2, 3.3, 3.4).
- §§4.1–4.3: the seven classes, PA_φ, PB_φ, HD_φ and the four inputs as named statements (3.4, 4.1); §5.1: the diagonal and the conditional failure (4.1); §5.2: the failure of the patch rule in every reading, the statement that 4.1 closes.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: soups, their validity, groups and group sparsity, smallness and fastness of types A and B (Layers 1 and 3), assumed as stated there; its inputs (a)–(e), the first step of its route and its statement, the failure of the two-error crossing rule (4.2).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §5.1: square terms, terms of height C and the two-error crossing rule, for the corollary of 4.2.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV

- §1.1(b): weakening, which raises the cost of a fast presentation (1.3); §§1.3, 1.4 and 1.8: connectives and selectors, quantifiers over finite sets, presented values and lookup (2.1, 3.3); §§2.1–2.3: constructions of presentations, their fastness and the easy maps into them (1.3, 2.1, 3.3); §§3.3–3.5: bounded arithmetic, recognition of numerals and signed integers, and the order ≺ of codes (1.3, 2.1, 3.3); §§4.1–4.3, 4.5 and 4.6: emissions, their formation, case analysis and reading, fast soups and loads (1.1, 1.2, 2.1, 3.3); §6.4: the slab theorem (2.1); §7.4: images and padding (2.1, 3.3); §8.2: grade arithmetic, which closes the budget inequalities of the outlines (2.1, 3.3).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartV

- §6.1: ascending tapes are determined by their contents, and every multiset of at most #I elements is the contents of one (1.3); §6.2: faithful emissions, (i) the reading of an aggregate, (iii) and (iv) the re-indexing of sums over valid multisets (1.3, 3.1, 3.2); §6.3: the count of sets of capsules with distinct keys and bounded volume (1.3); §8.1: the host diagonal in every reading, (I1_φ) (4.1).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVI

- §1.1: the crossing rule CR with integer errors and (a), its equivalence with the rule of ArithmeticTensorPrices §5.1; §5.4(b): CR implies the patch rule in the dyadic reading (4.2).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII

- §1.1: every realisation of a configuration is a panel with distinct sockets at distinct darts; §1.3: a nonzero balanced multiset of records with at most one root is a configuration at exactly one input (3.1).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII

- §13.1: given (PC), (OL), (SR) and (CS), PR_φ implies CP_φ in every reading, (I2_φ) (4.1); §12.1: the threshold of that implication, which is not explicit (4.1, Checks).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §3.2(b): the class (OL); §4.3: the class (SR) (4.1).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII

- §2.4: the class (NS); §3.4: the class (PC); §7.4: the class (CS) (4.1).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX

- §4.1: the lemma on socket charges, that a finite multiset of records with sockets over any set of keys is balanced if and only if its total socket charge is at most 0 at every socket (3.1); §4.2: over a finite presented set of keys, the emission of socket charges at cost 8k from sockets easy at cost k ≥ 1 into the product presentation of pairs of keys (3.3). §1.3: the class (GA); §3.3: the class (MS), given (GA); §11.1: given (SR) and (MS), CP_φ implies PA_φ in every reading, (I3_φ) (4.1).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §§2.4, 2.5, 3.2 and 3.3: the inputs at m, the failure of the patch rule at every m ≥ 2, the residue step and the absence of exact resolutions modulo m, used for comparison only (3.4, 4.1, 4.2).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folders D and FF, and the three files of 4.2, named per section.
