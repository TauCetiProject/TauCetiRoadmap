# Roadmap: arithmetic tensor product formula, part VII

**Summary.** The family of ten parts that begins with ArithmeticTensorProductFormula serves three end goals, each stated given named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions), and the rank equals the order of the L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). This part serves them through ArithmeticTensorProductFormulaPartIX: the source collection's arithmetic statements, which enter its proof of order ≤ rank, need flats over ℚ in every dimension, and ArithmeticTensorProductFormulaPartIX obtains these by an induction on the dimension, one input of which is the *feedback class* proved here. The collection's formal proofs of all three goals also take the family's modular prices as a hypothesis. A flat over ℚ on ℝ^n is a dual-test price on ℝ^n whose wire pseudometric is the Euclidean distance, and the feedback class says: for k ≥ 1, if ℝ^(k+1) carries no flat over ℚ, then at all large scales of dimension k there are one taggable worker and one unlaning such that each prepared network has a plan whose value on that worker is (10·r·E)-close to the network's value, at every exterior. This part completes the *press*, whose geometric half is ArithmeticTensorProductFormulaPartVI.

The press expands a signed sum, layer by layer, into terms of small width that local jobs can verify. Its objects are *stages* (terms with public and private data, a validity predicate and a rational value at every exterior) and *drafts* (expansions of a term into children indexed by public seeds and by private secrets read from scratch, with jobs that test each child). A draft is *sound* on a range of slots when eleven clauses hold, among them that the audit of the jobs equals the validity of the child and that the children's values sum to the parent's within a fixed precision. Everything is stated at one scale c of ArithmeticTensorProductFormulaPartIV, whose numbers r, s, p, E, … fix all budgets.

Headline theorems:
- *Composition.* If a run reaches t from s on the first n slots, one advance on the next l > 0 slots reaches u from t, and n + l ≤ p, then a run reaches u from s on n + l slots.
- *One step of a strategy.* Let a move from directions D to D′ at pack size k be sound for weights a, b and a factor ρ ≥ 0, of size at most τ with 10⁶ ≤ τ ≤ M and 2^k ≤ τ, and let it fit the stamp offers at the scale. Then a stock of a format with directions D, n ≥ k high bits and τ^100·progress ≤ p, read at weight a and potential limit x with E/r^4000 ≤ x ≤ E·p, advances in three slots, from any slot n′ with n′ + 3 ≤ p, to a stock of a format with directions D′ and n − k high bits read at weight b and any limit y ≥ ρ·x + x/r⁶.
- *The press at one scale.* At every scale, a tuned strategy gives, for every prepared network, a run from the network to a stock at the potential limit E/r^4000; together with the deployment property of the scale, it gives the feedback property there.
- *The feedback class.* Given the strategy, stamp and deployment classes, for every k ≥ 1 such that ℝ^(k+1) carries no flat over ℚ, the feedback property holds at all large scales of dimension k. Under the mesh hypothesis (M), with the stamp and deployment classes, it holds at all large scales of every dimension.

ArithmeticTensorProductFormulaPartIV supplies the specification: scales, the two errors and balance certificates, circuits and their gate counts, processors, dictionaries, jobs, tasks, the deployment property and the stamp class. ArithmeticTensorProductFormulaPartVI supplies fabrics, potentials, patterns, stencils, sound moves, strategies, mixers and the meshes of the hypothesis (M). DecisionTreeComplexity supplies decision trees, among them trees with values in any set, with their costs, grafting and step-by-step runs. BooleanCircuitsAndBitArithmetic supplies signed binary digits.

## How to read the build

Layers 1–3 below build the protocol calculus and the jobs (protocols, query trees and validators, formats and stocks with the seed). Layers 4–8 build one layer of the press: stamps sold at every box, regrouping and signed digits, the auction and its cut, the survey that chooses a mixer, and verification by three reports. Layer 9 iterates the layers, Layer 10 turns a finished run into tasks, Layer 11 assembles the instance of the feedback class, and Layer 12 compares the construction with the manuscripts.

## Conventions

- **Family.** Parts II, …, X of this family are ArithmeticTensorProductFormulaPartII, …, ArithmeticTensorProductFormulaPartX. Parts IV, V, VI and IX keep, inside their sections, the clause labels of the statements they hold, and are cited here by section and clause: ArithmeticTensorProductFormulaPartIV §2.2(i) is clause (i) of its section 2.2. Parts V and IX are never needs of a section here: they are named in prose only, and a citation of one of their sections says beside its number what the cited statement is.
- **Statuses.** *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections. *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; the Locators line says how far the proofs beneath were read, and the detailed proof is the library's, at the files named. "Proved in the library" means that OAI26lib has a closed term for the statement. The forms under meshes (9.5, 11.2) and the per-scale forms (9.3, 10.5) are written here from the library's proofs and are not library declarations. Inequalities between the numbers of a scale are written out in the routes, with the relations of ArithmeticTensorProductFormulaPartIV §1.1 that they use.
- **Scales.** c is a scale (ArithmeticTensorProductFormulaPartIV §1.1) with free values k, M, R0, R, dS and the derived numbers S, dp, dJ, dH, dT, r0, r, s, p, J, H, T, h, P, E, q; among them r = 2^R, s = 2^S, p = 2^dp, H = 2^dH, T = 2^dT, E = T·P and q = H/p^20. k is the dimension of the scale. Large_k(Q), "Q holds at all large scales of dimension k", is ArithmeticTensorProductFormulaPartIV §1.2. x ≈_z y is the closeness of ArithmeticTensorProductFormulaPartIV §2.1, and Bal_(L,H,m)(f; lo, hi) the balance certificate of ArithmeticTensorProductFormulaPartIV §2.2.
- **Rates and the tax.** In balance certificates, stamps and protocols, L and H are the low and the high rate of ArithmeticTensorProductFormulaPartIV §2.2 (in 8.5 and Layer 9, L = r^10000 and H = r^30000), and tax is the additive constant of the stamp offers (the constant B of ArithmeticTensorProductFormulaPartIV §10.3). Elsewhere H is the scale's number 2^dH.
- **Prices and the family 𝒞_ℚ.** ArithmeticTensorProductFormulaPartVI states quotes, fair fees, sound moves, strategies and meshes for a pseudometric family 𝒞 (its §§3.5–3.8 and 6.1). Here they are always taken for 𝒞 = 𝒞_ℚ, the wire pseudometrics of the dual-test prices over ℚ (ArithmeticTensorPricesPartII §8.4), and (M) is its (M_𝒞) for that family (ArithmeticTensorProductFormulaPartVI §7.1). This is the family for which 4.3 and 8.5 fit together. The price clause of a stamp form holds for the quotes of ArithmeticTensorProductFormulaPartIV §10.1, which are quotes against dual-test prices over ℚ, so the fees of 4.3 are fair for 𝒞_ℚ, and the clause (bound) of a protocol (7.2) and the soundness and strategies of 8.5, 9.1–9.5 and Layer 11 quantify over fees fair for 𝒞_ℚ. A smaller family has more quotes and fewer fair fees, so its soundness is weaker and does not cover the fees of 4.3.
- **Arithmetic.** Division of natural numbers is the floor, and their difference is truncated at 0. ℤ(m) is the set of integers z with |z| ≤ m; {0,1}^n the words of n bits; #X the number of elements; [P] is 1 if P holds and 0 otherwise; 𝔽₂ = ℤ/2. For u ≤ k, the heads H_u and the packets P_u(r) of 𝔽₂^k are those of ArithmeticTensorProductFormulaPartVI §1.1: H_u is the set of vectors whose coordinates below u vanish, and P_u(r) the set of vectors that agree with r from coordinate u on. They enter here through the scores and banks of ArithmeticTensorProductFormulaPartVI §2.7, sums of squared packet sums over u ≤ k and r ∈ H_u (7.3–7.5).
- **Constants.** As in the library: aim = 64·r·E (the precision of one advance); qual(n) = 32·r·E − n (the precision of a run on n slots); charge = (E/H)·2^(10⁹·dp) (the gate, seed and test budget of one slot); rent = T²/p⁵ (the page budget of one slot); strip = T²/p^13 and fl(n) = n·strip (scratch depths); a word has p^128 bits; hi = 20·dp, bl = 2000·dp and lo = dH − hi − bl; rad = H⁸ (the bound of reported numbers); probe = p^256 (the query budget of a lap); cap = p^2040 (the capacity of a seller and the number of digit planes); target = E/r^4000 (the final potential limit). The pins of a lane split as hi + lo + bl = dH, and lo + bl = dH − 20·dp = log₂ q, so the low part and a block together index the q bits of a chunk. The counters of balance certificates and of tickets (ArithmeticTensorProductFormulaPartIV §§2.2 and 10.2) keep that roadmap's letters lo and hi in the notation Bal_(L,H,m)(f; lo, hi) and in 4.1, 6.1 and 8.1; everywhere else (3.1, 3.3, 3.5, Layer 7, 8.5 and Layer 9) lo and hi are the constants above.
- **Memory.** Pages, exteriors x, scratches u, exterior and scratch cells (a cell holds a chunk, a word of q bits) are those of ArithmeticTensorProductFormulaPartIV §6.1. The scratch cell (π, j) has depth j; a *scratch bit* is a scratch cell with a bit index below q, and vol is their number, so there are 2^vol scratches. Processors, dictionaries D, sizes σ, keys, jobs, the pages a job uses and its output are those of ArithmeticTensorProductFormulaPartIV §9.1; the *inbox* of a job is its input, a chunk for each size index below p^128.
- **Library locators.** OAI26lib is the collection's Lean library, read as text at commit 25d68c0 of the openai/math repository; locators are paths under lean/OAI/NumberTheory/HeckeWeil/Flats with declaration names, Pr = Press and G = Press/Geo. ATG and OAI26 are the manuscripts *Arithmetic tensor geometry* and *Euclidean geometry in the asymptotic spectrum of tensors*, cited by printed number and page.
- **Formal statements.** The file Suggested.lean states no declaration. Every headline theorem is about objects that neither pinned library has: the stages, drafts and runs of Layer 1 are built from the gate counts, processors, dictionaries, pages and scratches of ArithmeticTensorProductFormulaPartIV §§3.1, 6.1 and 9.1; the step of 8.5 from the fabrics, patterns, fees and sound moves of ArithmeticTensorProductFormulaPartVI Layers 1 and 3 and the stamp offers of ArithmeticTensorProductFormulaPartIV §10.3; and the feedback property, the classes and flats from ArithmeticTensorProductFormulaPartIV §§6.4, 8.1, 9.4 and 10.3, ArithmeticTensorProductFormulaPartVI §3.8 and the dual-test prices of ArithmeticTensorPricesPartII §8.4. Its module docstring names each headline with what it lacks.

## Layer 1: protocols, soundness, advances and runs

This layer defines the protocol calculus of the press at one scale: tapes that read private choices from scratch, slots of dictionary keys, stages and drafts with their eleven clauses of soundness, and the two predicates Advance and Run with their composition. Everything holds for arbitrary stages, not only for the stages of stocks built later.

### 1.1 Tapes

A *tape* reading a finite set X is a finite set I of distinct scratch bits together with a bijection from {0,1}^I onto X. At a scratch u it reads get(u) ∈ X, the image of the bits of u at I. Its *fee* is #I, so #X = 2^fee. The tape lies *before depth d* if all its bits have depth < d, and *after d* if all have depth ≥ d. A tape of X before d and a tape of Y after d have disjoint bits; together they form the *joined* tape of X × Y, which reads the pair of the two readings and whose fee is the sum of the fees.

(i) For every x ∈ X, exactly 2^(vol − fee) scratches u have get(u) = x. Equivalently, Σ_u [get(u) = x]·v = 2^(vol − fee)·v for every rational v.

(ii) A tape before depth d has fee at most (#pages)·d·q.

Route. (i) The bits of I are coordinates of the scratch, fixed by x through the bijection; the other vol − fee scratch bits are free. (ii) A scratch bit of depth below d is a page, a depth below d and a bit index below q, and distinct bits of the tape are distinct such triples.

*Needs:* ArithmeticTensorProductFormulaPartIV §6.1; Mathlib `Nat.card_fun`.

Locators: OAI26lib Pr/Tape.lean (Tape, Tape.get, Tape.fee, Tape.card, Tape.Before, Tape.After, Tape.fee_le, Tape.fiber, Tape.uniform, Tape.join, Tape.get_join, Tape.fee_join), read by statement; proved in the library.

*Status:* definitions; (i), (ii) T1.

**Checks.**
- *The empty tape.* With I = ∅ the tape reads a one-element set, its fee is 0, and all 2^vol scratches read the one element, as (i) says at fee 0.
- *Distinct bits.* If one scratch bit were used for both coordinates of X = {0,1}², only the words 00 and 11 would be read; the word 01 would be read by no scratch instead of the 2^(vol − 2) that (i) asks for. Distinctness of the bits is what makes the reading uniform.

### 1.2 Slots and reserved properties

Keys of dictionaries are words of p^512 bits. A fixed injection sends {0, …, p − 1} × {0,1}^(p^500) into the keys, and the *slot* of a key is its first coordinate when the key lies in the image, and 0 otherwise. A property 𝒫 of dictionaries is *reserved in the slots [l, h)* if l ≤ h and some dictionary D₀ is such that every dictionary that agrees with D₀ at every size and every key whose slot lies in [l, h) has 𝒫.

(i) Properties reserved in [l, m) and in [m, h) have their conjunction reserved in [l, h).

(ii) A reserved property holds for some dictionary.

(iii) *Dedicated keys.* Let A be finite with ⌈log₂ #A⌉ ≤ p^500, let n < p, and for each a ∈ A let 𝒫_a be a property of processors that some processor has. Then there are keys κ(a), a ∈ A, such that the property "D(σ, κ(a)) has 𝒫_a for every size σ and every a ∈ A" is reserved in [n, n + 1).

Route. (i) Take D₀ equal to the first witness at the keys of slot below m and to the second elsewhere; a dictionary that agrees with D₀ on the slots [l, h) agrees with the first witness on [l, m) and with the second on [m, h). (ii) D₀ agrees with itself. (iii) An injective code of A in {0,1}^(p^500) exists because #A ≤ 2^(p^500); send a to the key of (n, its code), which has slot n. Let D₀ give these keys, at every size, processors with the properties 𝒫_a (extension along the injective key map), and any processor elsewhere.

*Needs:* ArithmeticTensorProductFormulaPartIV §9.1; Mathlib `Function.extend`, `Function.Injective.extend_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.clog`.

Locators: OAI26lib Pr/Keys.lean (keyspace, slots, part, Reserved, Reserved.exists_dict, Reserved.and, dedicate), read in full; proved in the library.

*Status:* definitions; (i)–(iii) T1.

**Checks.**
- *Empty ranges.* Agreement on the keys of no slot is no constraint, so 𝒫 is reserved in [l, l) exactly when every dictionary has 𝒫. For l > h no property is reserved in [l, h), not even the property that always holds.
- *No keys to dedicate.* For A = ∅, ⌈log₂ 0⌉ = 0 (Mathlib's `Nat.clog 2 0 = 0`), and (iii) gives the empty family of keys and the property that always holds, reserved in [n, n + 1).

### 1.3 Stages, drafts, soundness, Advance and Run

A *stage* s consists of a set of public data with an encoding (ArithmeticTensorProductFormulaPartIV §3.1); a set of private data with a *view* view_s from scratches to private data; a predicate ok_s(a, b) on public data a and private data b; and a value val_s(a, b; x) ∈ ℚ at every exterior x.

A *draft* v from a stage s to a stage t consists of:
- finite sets of *seeds*, *secrets* and *test indices*;
- an encoding of the seeds on finitely many pins that is *ready*: the map that sends the pin bits w and two flags (P, Q) to (P and [w is a code], Q and [every bit of w is 0]) has Gates with 1024·width (ArithmeticTensorProductFormulaPartIV §3.3: validity of a code is tested in 1024·width gates, and a pair of ready encodings on finitely many pins is ready);
- a tape reading the secrets (1.1);
- a property *need* of dictionaries;
- a predicate valid(a, b, i, j) for a public datum a and a private datum b of s, a seed i and a secret j;
- maps info(a, i) to the public data of t and hide(b, j) to the private data of t;
- for each public datum a and seed i, jobs(a, i) = (a proposition, a family of jobs indexed by the test indices), depending on public data only.

The *audit* of a pair (Φ, (job_ι)_ι) at (D, x, u) is the product of the outputs of the jobs job_ι under the dictionary D at the exterior x and the scratch u if Φ holds, and 0 otherwise. The *pay* of the child (i, j) is pay(a, b, x, i, j) = val_t(info(a, i), hide(b, j); x) if valid(a, b, i, j), and 0 otherwise.

The draft is *sound on the slots [σ, σ + λ) at precision z* if:
1. the encoding of the seeds has width at most λ·charge;
2. there are at most λ·charge test indices;
3. the tape lies before depth fl(σ + λ),
4. and after depth fl(σ);
5. the need is reserved in [σ, σ + λ) (1.2);
6. the map (a, i) ↦ (info(a, i), jobs(a, i)) has Gates with λ·charge − 1 (ArithmeticTensorProductFormulaPartIV §3.1);
7. view_t(u) = hide(view_s(u), get(u)) for every scratch u;
8. ok_s(a, b) and valid(a, b, i, j) give ok_t(info(a, i), hide(b, j));
9. under the same two hypotheses, the jobs of jobs(a, i) together use every page at most λ·rent times;
10. if ok_s(a, view_s(u)) and D meets the need, the audit of jobs(a, i) at (D, x, u) is [valid(a, view_s(u), i, get(u))], for every seed i and exterior x;
11. if ok_s(a, b), then val_s(a, b; x) ≈_z Σ_i Σ_j pay(a, b, x, i, j) for every exterior x.

*Advance(s, t; σ, λ)*: some draft from s to t is sound on [σ, σ + λ) at precision aim. *Run(s, t; n)*: n > 0 and some draft from s to t is sound on [0, n) at precision qual(n).

(i) If n > 0, Advance(s, t; 0, n) gives Run(s, t; n).

Route. qual(n) = 32·r·E − n ≤ aim = 64·r·E, and closeness is monotone in its precision (ArithmeticTensorProductFormulaPartIV §2.1(i)), so clause 11 passes from aim to qual(n); the other clauses do not mention the precision.

*Needs:* §§1.1 and 1.2; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.1; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Stage.lean (charge, rent, floorAt, aim, quality, Stage, audit, yes, Draft, Draft.plan, Draft.pay, Draft.Sound, Advance, Run), read in full; Wire/Bus.lean (the class Ready of encodings); Pr/Run.lean (Advance.run); proved in the library.

*Status:* definitions; (i) T1.

**Checks.**
- *The identity draft.* From a stage s to itself take one seed (encoded on no pins), one secret (read by the empty tape), no test index, the need that every dictionary meets, valid always true, info and hide the identities, and jobs(a, i) = (true, the empty family). Every clause holds on every range [σ, σ + λ), λ = 0 included, at every precision: the map of clause 6 is a projection with constant parts, which costs no gate; the audit is the empty product 1, which is [true]; and clause 11 is the reflexivity of closeness. So Advance(s, s; σ, λ) holds for all σ, λ, and Run(s, s; n) for every n > 0. Run(s, s; 0) is false by definition, which is why (i) asks n > 0.

### 1.4 Composition of runs and advances

(i) If Run(s, t; n), Advance(t, u; n, l), l > 0 and n + l ≤ p, then Run(s, u; n + l).

Route. Let v be the draft of the run and w the draft of the advance. The composed draft from s to u has:
- the pairs of seeds, encoded as a pair of ready encodings (ready by 1.3), and the pairs of secrets;
- the disjoint union of the test indices;
- the joined tape (1.1), the first tape lying before fl(n) and the second after it;
- the conjunction of the two needs, which is reserved in [0, n + l) by 1.2(i);
- validity: v is valid at (a, b, i₁, j₁) and w is valid at (info_v(a, i₁), hide_v(b, j₁), i₂, j₂);
- the composed info and hide, and as jobs the conjunction of the two propositions with the concatenated families of jobs.

Clauses 1–5 and 7–9 add or compose. For clause 6 the two circuits compose; the conjunction of the propositions costs one gate and the concatenation none (ArithmeticTensorProductFormulaPartIV §3.3); as n, l > 0 and charge > 0, (n·charge − 1) + (l·charge − 1) + 1 = (n + l)·charge − 1. In clause 10 the audits multiply, and where the first validity fails both sides vanish.

Clause 11 is the precision count. For a valid child (i₁, j₁) of the first draft, clause 11 of w (applied at the valid child, by clause 8 of v) gives its value at precision aim as the sum of the pays of its children. Summing over the seeds and secrets of v costs ⌈log₂ #seeds⌉ + ⌈log₂ #secrets⌉ bits of precision (ArithmeticTensorProductFormulaPartIV §2.1(ii)). By hand, both are at most E:
- #seeds ≤ 2^width and the width is at most n·charge = n·(E/H)·2^(10⁹·dp) ≤ E, as n ≤ p = 2^dp and (10⁹ + 1)·dp ≤ dH;
- the fee of v's tape is at most (#pages)·fl(n)·q by 1.1(ii), with #pages = 2·k·(P/q/T) and fl(n) = n·T²/p^13, so at most 2·k·n·E/p^13 ≤ E, as k ≤ M ≤ p and n ≤ p.

Since aim − 2E = 64·r·E − 2E ≥ 32·r·E ≥ qual(n), the sum of v's pays is qual(n)-close to the sum of the composed pays. Clause 11 of v gives the parent's value qual(n)-close to the sum of v's pays. Transitivity (ArithmeticTensorProductFormulaPartIV §2.1(v)) gives precision qual(n + l) = 32·r·E − n − l, which is less than qual(n) because l > 0 and n + l ≤ p < 32·r·E.

*Needs:* §§1.1–1.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §6.1.

Locators: OAI26lib Pr/Run.lean (Draft.append, Draft.pay_next, Draft.next_near, Draft.append_sound, Run.trans), with Pr/Stage.lean (concat, concat_gates, serialTest, audit_serial, rent_serial), read in full; proved in the library.

*Status:* T1 given the cost rules of ArithmeticTensorProductFormulaPartIV §3.3.

**Checks.**
- *Why l > 0.* With l = 0 the gate budget of the advance is 0·charge − 1 = 0 (truncated), so the composed circuit may need (n·charge − 1) + 0 + 1 = n·charge gates, one more than the n·charge − 1 a run on n slots allows; and qual(n + 0) = qual(n) is not below qual(n), so transitivity gives only a precision below qual(n).
- *An invalid first child.* Where v rejects (i₁, j₁), its pay is 0, and every composed child (i₁, i₂), (j₁, j₂) is invalid and pays 0 too; so the sum over the second draft's choices is needed only at valid children, where clause 8 of v makes clause 11 of w applicable.

### Examples

The identity draft (1.3); the empty tape and dedicated keys for an empty family (1.1, 1.2).

### Dependencies

1.1 needs ArithmeticTensorProductFormulaPartIV §6.1. 1.2 needs ArithmeticTensorProductFormulaPartIV §9.1. 1.3 needs 1.1, 1.2 and ArithmeticTensorProductFormulaPartIV §2.1, ArithmeticTensorProductFormulaPartIV §3.1, ArithmeticTensorProductFormulaPartIV §3.3 and ArithmeticTensorProductFormulaPartIV §9.1. 1.4 needs 1.1–1.3 and ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §2.1, ArithmeticTensorProductFormulaPartIV §3.3 and ArithmeticTensorProductFormulaPartIV §6.1.

## Layer 2: query trees, processors and validators

The jobs of the press are processors of ArithmeticTensorProductFormulaPartIV §9.1 taken from a dictionary. This layer builds them from query trees: a decision tree on the bits of a job's inbox is run by a processor whose states code the subtrees it passes through, a scan adds up laps in a commutative monoid, and a validator checks local tests against a claimed report in one reserved slot.

### 2.1 Query trees and reading in a time bound

A *query tree* with values in a set α is a leaf carrying a ∈ α, or a node that queries bit j < q of the chunk with size index σ of the inbox and has two subtrees, one for each answer. Its value at an inbox y is the label of the leaf reached by following the queries, and time(y) is the number of queries on that path. A map f from inboxes to α is *read in* n, for a map n from inboxes to ℕ, if some query tree has value f(y) and time at most n(y) at every inbox y.

A query tree is a decision tree of DecisionTreeComplexity §1.5 over the variables (σ, j) of an inbox, with values in α; its value and time are the value and the cost there.

(i) Constants are read in 0 and a single bit in 1. Reading is monotone in n. If f is read in n and, for every a ∈ α, g_a is read in m_a, then y ↦ g_(f(y))(y) is read in y ↦ n(y) + m_(f(y))(y). Hence pairs (f, g) are read in n + m, and a family (f_i)_(i ∈ I) over a finite set I is read in Σ_i m_i when each f_i is read in m_i.

Route. Graft the trees of the g_a at the leaves of the tree of f: values and times compose by DecisionTreeComplexity §1.5(a). Pairs graft a tree of g at every leaf of a tree of f; families follow by induction on the finite set I.

*Needs:* DecisionTreeComplexity §1.5; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Tree.lean (Inbox, Tree, Tree.eval, Tree.time, Tree.bind, Tree.eval_bind, Tree.time_bind, Read, Read.const, Read.bit, Read.le, Read.bind, Read.map, Read.pair, Read.pi, Read.array), read in full; proved in the library.

*Status:* definitions; (i) T1.

**Checks.**
- *Parity needs both bits.* The sum modulo 2 of two bits of the inbox is read in 2 (query one bit, then the other on each branch). It is not read in 1: a tree of time at most 1 at every inbox is a leaf or one node with two leaves, so its value depends on at most one bit.

### 2.2 Processors from trees

(i) Fewer than 2^n subtrees of a query tree lie at depth below n (DecisionTreeComplexity §1.5(b)).

(ii) Let T be a query tree with values in {−1, 0, 1} and Q a set of at most 2^(p^4096) query trees. Some processor has output equal to the value of T at y, for every arity m and every inbox y such that the time of T at y is at most 8·m·q and T *stays in Q at y*: T and every subtree on the path of y belong to Q.

Route. Code Q injectively in the states {0,1}^(p^4096) of a processor. In the state of a subtree the processor queries the bit that this subtree queries and moves to the code of the subtree at the answer, as long as that subtree lies in Q; at a leaf it stays put, and the finish map reads the leaf's label. This is the run of a tree through a coded pool, DecisionTreeComplexity §1.5(c): after t steps from T, on an inbox at which T stays in Q, the processor is at the subtree at depth min(t, time(y)) on the path of y, so after 8·m·q ≥ time(y) steps it is at the leaf of y.

*Needs:* §2.1; DecisionTreeComplexity §1.5; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Scan.lean (Stays, Stays.mono, next, test, hull, card_hull, bind_stays, value, processor), read in full; proved in the library.

*Status:* (i), (ii) T1.

**Checks.**
- *Small depths.* At n = 0 no subtree lies at depth below 0, and 0 < 1; at n = 1 only the tree itself does, and 1 < 2; the tree that queries two different bits, one on each level, has 3 < 4 subtrees at depth below 2.
- *The pool holds the path.* With Q = {T} for a node T, the run leaves Q after one step at every inbox, so (ii) says nothing; the leaf reached must be in Q as well.

### 2.3 Scans

(i) Let I be a finite set and A a commutative monoid coded by a finite set C: a map code : A → C and a step map with step(code(a), v) = code(a + v) for all a, v ∈ A, and a finish map C → {−1, 0, 1}. For i ∈ I let f_i, a map from inboxes to A, be read in t_i. If (1 + #I·2^ℓ)·#C ≤ 2^(p^4096), some processor has output finish(code(Σ_i f_i(y))) at arity m at every inbox y with t_i(y) ≤ ℓ for every i and Σ_i t_i(y) ≤ 8·m·q.

Route. Induction on I, with a tree T_c for each state c ∈ C and a pool of trees. At the start T_c is the leaf finish(c), and the pool consists of these #C leaves. For a new lap i, the new T_c is the tree of f_i with the old T_(step(c, v)) grafted at its leaves of value v. By 2.1(i), the tree of the state code(a) has value finish(code(a + the sum of the laps treated)) and time the sum of their times. On an inbox at which the tree of every lap treated has time at most ℓ, the path in the new T_c passes through subtrees at depth below ℓ, fewer than 2^ℓ by 2.2(i), and then, by induction, stays in the old pool; adding these subtrees for every c enlarges the pool by at most #C·2^ℓ. After all laps the pool has at most (1 + #I·2^ℓ)·#C trees. Apply 2.2(ii) to the tree of the state code(0).

*Needs:* §§2.1 and 2.2.

Locators: OAI26lib Pr/Scan.lean (scan), read in full; proved in the library.

*Status:* T1.

**Checks.**
- *Parity.* Take A = C = 𝔽₂ with code the identity, step(c, v) = c + v, finish(c) = 1 − 2c, and as laps the single bits f_i, read in t_i = 1. With ℓ = 1 the bound reads (1 + 2·#I)·2 ≤ 2^(p^4096), and the processor outputs (−1) to the sum of the bits whenever #I ≤ 8·m·q; on the bits 1, 0, 1 the sum is 0 in 𝔽₂ and the output is 1.

### 2.4 Reports, marks and validators

A *report* on a finite set K gives each k ∈ K a natural number below rad. A *mark* is a pair (a proposition, statistics K → ℕ). A finite family of marks *claims* a report r if all its propositions hold and r(k) is the sum of the statistics at k, for every k.

A *validator* for parameters A, input names S and statistics K assigns the names to the input positions of a job (a bijection of S with the positions of a job of size #S − 1) and a key to each pair (parameter, report). Its job at a parameter a, a report r and a scratch cell for each name reads those cells. It *meets* a lap test, a map (a, i, chunks) ↦ mark with laps i in a finite set, on a dictionary D if, for all a, r, cells, exteriors x and scratches u, its job outputs [the marks of the laps i on the chunks read claim r].

(i) Suppose that every lap test is read in probe queries under every labelling of the names by size indices, that there are at most q/p^300 laps, that #K ≤ p^32, that A is finite with ⌈log₂ #A⌉ ≤ p^400, that S is nonempty with #S ≤ p^128, and that n < p. Then some validator has "it meets the test on D" reserved in [n, n + 1).

Route. 2.3 with the monoid of the statistics with one extra coordinate, coded by the sums clipped at rad (states: the maps from K ⊔ {failure} to {0, …, rad}), a lap contributing its statistics and 1 at the failure coordinate when its proposition fails, and the finish map [no failure and every reported value equals its clipped sum]. A report is below rad, so clipping changes no outcome that can pass. By hand: the laps take at most (q/p^300)·probe ≤ q ≤ 8·m·q queries at every arity m ≥ 1, and (1 + (q/p^300)·2^probe)·(rad + 1)^(#K + 1) ≤ 2^(p^4096), since log₂ q ≤ dH ≤ p, probe = p^256 and (#K + 1)·log₂(rad + 1) ≤ (p^32 + 1)·(8·dH + 1). Then 1.2(iii) on the finite set A × (reports), whose size has logarithm at most p^400 + #K·log₂ rad ≤ p^500, dedicates the keys in the slot n.

*Needs:* §§1.2, 2.1 and 2.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Check.lean (rad, Report, Mark, Claims, bitSign, Check.clip, Check.step, Check.finish, Check.finish_clip, probe, scan_check), Pr/Ports.lean (Ports, Ports.job, Ports.uses, Ports.input, Ports.full), Pr/Validator.lean (Validator, Validator.job, Validator.Need, Validator.build), Pr/File.lean (validators issued for families of bases); proved in the library. The proof of scan_check was read by statement.

*Status:* definitions; (i) T2.

**Checks.**
- *Claims.* Two laps with true propositions and statistics 3 and 3 at one k claim the report 6 and not the report 5; if one proposition is false they claim no report.
- *Clipping.* A family whose statistics sum to rad or more at some k claims no report, as every report is below rad; the clipped accumulator stops at rad, which equals no reported value, so its verdict agrees.

### Examples

Parity read in two queries and scanned in 𝔽₂ (2.1, 2.3); claims of a two-lap family (2.4).

### Dependencies

2.1 needs DecisionTreeComplexity §1.5 and ArithmeticTensorProductFormulaPartIV §9.1. 2.2 needs 2.1, DecisionTreeComplexity §1.5 and ArithmeticTensorProductFormulaPartIV §9.1. 2.3 needs 2.1 and 2.2. 2.4 needs 1.2, 2.1, 2.3, ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartIV §9.1.

## Layer 3: formats, stocks and the seed

The terms of the press are rows: signed sums over the assignments of cables on a frame of positions, one gate at each position. This layer defines formats, rows and their evaluation, the lines that feed exterior chunks into the sockets of a row, and stocks, which hold the gates of a row privately in scratch. It proves that terms with a far exponent are negligible and that every prepared network is the first stage of a run.

### 3.1 Formats

A *format* consists of a number n ≤ hi of high bits; a *progress* with 1 ≤ progress ≤ p; a finite set B of *bases*, encoded on finitely many pins, with #B ≤ progress·(E·s^400/H) and encoding width at most progress·h²; a set D of *directions* with #D ≤ M; and a set J of *socket names* with #J ≤ progress. Its lanes are X = 𝔽₂^n × 𝔽₂^lo, and its load cap is loadCap = progress·p^2001.

*Needs:* ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §3.1.

Locators: OAI26lib Pr/Format.lean (Format, Format.loadCap, Format.codeBits, Format.X), read in full.

*Status:* definition.

### 3.2 Gates, rows and their evaluation

A *gate* for directions D and sockets J has a width w(π) ∈ ℕ at each port π (the ports (d, out) and (d, in) of ArithmeticTensorProductFormulaPartVI §1.2) and a sign σ(e, y) ∈ ℤ for socket data e : J → ℕ and pin data y : ports → ℕ; it is *ternary* if |σ| ≤ 1 everywhere. For a finite set B of bases and a finite abelian group X of lanes, a *row* is a frame on B × X (ArithmeticTensorProductFormulaPartVI §1.2) with a gate at each position; its fabric carries the widths of the gates. The row of a stock (3.4) has the bases and the lanes of its format (3.1); packed rows (5.1) have other lanes.

A *cable* is a pair (z, d) of a position and a direction, of width w_z(d, out). An *assignment* gives each cable a natural number below 2^w, w its width. At the position z, the pin (d, out) reads the cable (z, d) and the pin (d, in) reads the cable (send_(d,in)(z), d). For socket data e (socket data at every position),

    eval(e) = Σ over assignments of Π_z σ_z(e(z), the pin data at z).

(i) If all gates are ternary, |eval(e)| ≤ 2^W, where W = Σ_z Σ_d w_z(d, out) (ArithmeticTensorProductFormulaPartVI §1.3).

Route. There are Π over cables of 2^width = 2^W assignments, and each product of ternary signs lies in {−1, 0, 1}.

*Needs:* §3.1; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3.

Locators: OAI26lib Pr/Row.lean (gates, rows, cables, assignments, eval and its bound), read by statement; proved in the library.

*Status:* definitions; (i) T1.

**Checks.**
- *One self-looped position.* Let one position z have one direction d with send_(d,out)(z) = z (a good frame) and width 1, so there are two assignments and both pins at z read the same cable. The sign [y_out = y_in] gives eval = 2 = 2^W; the sign (−1)^(y_out) gives eval = 1 − 1 = 0.

### 3.3 Lines, letters and socket data

*Lines* give each base b, high part v ∈ 𝔽₂^n and socket j either nothing or a pair (a, t) of an exterior cell a and a shift t ∈ 𝔽₂^lo; the line of the position (b, (v, s)) at j is then (a, t + s). The lines are *thin* if no pair is the line of two different pairs (position, socket).

Fix a bijection γ : 𝔽₂^lo × 𝔽₂^bl → {0, …, q − 1}; it exists because lo + bl = log₂ q (Conventions). The *letter* of an exterior x at (a, s) is the block of the 2^bl bits of the chunk x(a) at the indices γ(s, β), β ∈ 𝔽₂^bl, read as a number below 2^(2^bl) under a fixed bijection that sends the zero block to 0. The *socket data* of x give the position z at the socket j the letter of x at the line of (z, j), and 0 where there is none.

*Needs:* §3.1; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §6.1.

Locators: OAI26lib Pr/Line.lean (lines, thinness, letters), Pr/Block.lean (hi, block, lo, blockEquiv, the letters of a block), read by statement.

*Status:* definitions.

**Checks.**
- *The zero exterior.* At the exterior whose chunks are all zero every letter is 0, by the choice of the bijection on blocks; so the socket data are 0 at every position and socket, with lines or without.

### 3.4 Headers, stocks and their stages

A *header* consists of a frame (directions D, bases B, lanes X), lines and an exponent in ℤ(E·H^20). A *stock* of a format consists of distinct scratch cells, one per base, at depths in [start, start + strip); an injection of X × (the bits of a word) into the q bits of a chunk; a map from words to codes of progress·p^20 bits; and a decoding of codes into gates; the gate of a word is the decoding of its code. A *file* gives a word to each position; the stock reads it from the scratch by its tape, the cell of the base and the injection giving the bits of each word. The *row* of a header and a file has the frame of the header and the decoded gates.

For a weight (a, b) of ArithmeticTensorProductFormulaPartVI §1.3 and a natural number limit, the pair (header, file) is *valid* if the lines are thin, the fabric is good, the gates are ternary, every load is at most loadCap, and the potential a·W + b·V of the fabric (ArithmeticTensorProductFormulaPartVI §1.3) is at most limit. Its *value* at an exterior x is 2^exponent·eval(the socket data of x). The *stage of the stock at (weight, limit)* has headers as public data, files as private data (the view reads the file from the scratch), validity as ok, and this value.

(i) If (header, file) is valid at (weight, limit) and |exponent| ≥ aim + limit, then its value is aim-close to 0 at every exterior.

Route. |eval| ≤ 2^W by 3.2(i), and W is at most the potential (ArithmeticTensorProductFormulaPartVI §1.3(ii)), hence at most limit. So the value is 2^exponent times an integer coefficient of limit bits, and ArithmeticTensorProductFormulaPartIV §2.1(vi) applies with m = limit and n = aim.

*Needs:* §§1.1, 1.3, 3.1–3.3; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.1; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3.

Locators: OAI26lib Pr/Table.lean (word, strip, Offset, Placement), Pr/Stock.lean (Stock, Valid, value, stage, far), read in full; proved in the library.

*Status:* definitions; (i) T1.

**Checks.**
- *The bound aim + limit is sharp.* At limit 0 every valid row has W = 0 and eval ∈ {−1, 0, 1}. With eval = 1 and exponent −aim the value 2^(−aim) is aim-close to 0, but with exponent aim − 1 the value 2^(aim − 1) is not, since |2^(aim − 1) − 2^aim·d| ≥ 2^(aim − 1) > 2^(−aim) for every integer d.

### 3.5 The seed

Let υ₀ be the unlaning (ArithmeticTensorProductFormulaPartIV §6.3) that splits 𝔽₂^dH as (𝔽₂^hi × 𝔽₂^lo) × 𝔽₂^bl, takes the slice from the high part (there are H/q = 2^hi slices) and the bit of the chunk from the pair (low part, block) by γ. For a prepared network g, the *origin* stage has one public and one private datum, ok always, and the value g(υ₀, x) at x.

(i) Let g be a prepared network, D a set of directions with #D ≤ M into which the six prepared directions inject, (a, b) a weight with a, b ≤ M, and limit ≥ E·s^500. Some stock of the *initial format* (n = hi, progress 1, the rows of g as bases, directions D, one socket name) has Advance(origin, its stage at ((a, b), limit); 0, 1).

Route (the library's steps). The seed is the exponent j ∈ ℤ(E·s^400). The header has the frame of g: the 2^bl lanes of a block become one position, each cable carries a letter of 2^bl bits, and the block shifts of the arcs move into the gates. Its lines place the pinned exterior cells by their slices, and its exponent is j. The file codes, at each position, the sign table, the block shifts, the coordinate index and the flag of its row, together with the lane of the position; one validator job per base (2.4) checks it. The gate at a position is the product over its block of the prepared signs, and reindexing the assignments shows that the row has value coeff_g(υ₀, x, j) (ArithmeticTensorProductFormulaPartIV §6.3); so the children's values sum, over j with weight 2^j, to g(υ₀, x) exactly. Every load is 12·2^bl, which bounds the potential by E·s^500.

*Needs:* §§1.3, 3.1–3.4; for its route, §2.4; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.1; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3.

Locators: OAI26lib Pr/Block.lean (unlane, air), Pr/Seed.lean (eval), Pr/Start.lean (origin, start), read by statement; proved in the library.

*Status:* T2.

**Checks.**
- *The unlaning is a bijection.* hi + lo + bl = dH, and the slices number H/q = 2^(dH − log₂ q) = 2^hi, so 𝔽₂^hi indexes the slices and 𝔽₂^lo × 𝔽₂^bl the q bits of a chunk through γ.

### Examples

A self-looped position (3.2); the zero exterior (3.3); the sharp bound of far exponents (3.4).

### Dependencies

3.1 needs ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartIV §3.1. 3.2 needs 3.1 and ArithmeticTensorProductFormulaPartVI §1.2 and ArithmeticTensorProductFormulaPartVI §1.3. 3.3 needs 3.1, ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartIV §6.1. 3.4 needs 1.1, 1.3, 3.1–3.3, ArithmeticTensorProductFormulaPartIV §2.1 and ArithmeticTensorProductFormulaPartIV §3.1, and ArithmeticTensorProductFormulaPartVI §1.2 and ArithmeticTensorProductFormulaPartVI §1.3. 3.5 needs 1.3, 2.4, 3.1–3.4, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §2.1, ArithmeticTensorProductFormulaPartIV §3.1 and ArithmeticTensorProductFormulaPartIV §6.3, and ArithmeticTensorProductFormulaPartVI §1.2 and ArithmeticTensorProductFormulaPartVI §1.3.

## Layer 4: stamps in a layer

In one layer of the press every box of a pattern sells its tile: the tile's signed contribution is replaced by a sum over tickets of the stamp class, each carrying a sheet of local node tables and a balance certificate. This layer defines tiles, tickets, sheets and panels, and builds an honest seller from the stamp offers of ArithmeticTensorProductFormulaPartIV Layer 10.

### 4.1 Tiles, tickets, sheets and panels

Fix a shape of ArithmeticTensorProductFormulaPartVI §3.1 and a pack size k. A *tile* is a layout (ArithmeticTensorProductFormulaPartVI §3.2) with a gate (3.2) at each slot i ∈ 𝔽₂^k. Its *demand* is the gate width at the active slots and 0 elsewhere, its *mass* the sum of the demand, and its value tv(e, y), at socket data e and pin data y, is the product over the active slots of their signs.

A *ticket* is a key of the stamp class (ArithmeticTensorProductFormulaPartIV §10.2) for the market of the shape, with the bounds w and b both equal to a *capacity*, a natural number (in the press, the constant cap); its *fee* (ArithmeticTensorProductFormulaPartVI §3.6) has the supply widths ω_a of the key as widths and lo + hi as counter. A *sheet* is a fee together with an integer *node table* at each site, a function of the tile's socket data, pin data and supply data; its value is the sum, over the supply assignments (a number below 2^(ω_a) on each supply a), of the product of the node tables. The sheet is *OK* for the tile if every node table is at most 2^mass in absolute value and the node table at the site s depends only on the sockets of the active slots with body s, the pins of the pairs (active slot, port) with exit s, and the supplies with an end at s.

A *panel* gives a validity predicate on tickets and a sheet for each ticket; cash(e, y, z) = 2^exponent(z)·(the value of the sheet of z) if z is valid, and 0 otherwise. The panel is *good* for (N, L, H, tax) if:
- every valid ticket has a fee that is fair with constants (N, tax) (ArithmeticTensorProductFormulaPartVI §3.6) and an OK sheet;
- Σ_z cash(e, y, z) = tv(e, y) whenever every pin datum at an active slot is below 2^w, w its width;
- the family z ↦ cash(e, y, z) has Bal_(L,H,(N+1)·mass) with the counters lo and hi of the tickets.

A *seller* maps tiles to panels. It is *honest* for (N, L, H, tax) at a capacity if every ternary tile whose N·mass and tax·mass are at most the capacity gets a good panel.

*Needs:* §3.2; ArithmeticTensorProductFormulaPartIV §2.2; ArithmeticTensorProductFormulaPartIV §10.2; ArithmeticTensorProductFormulaPartVI §3.1; ArithmeticTensorProductFormulaPartVI §3.2; ArithmeticTensorProductFormulaPartVI §3.6.

Locators: OAI26lib Pr/Tile.lean (tiles, demand, mass, value), Pr/Sale.lean (Panel, Good), Pr/Offer.lean (Honest), read by statement.

*Status:* definitions.

**Checks.**
- *The empty tile.* A tile with no active slot has demand 0, mass 0 and value 1, the empty product. The panel with one valid ticket of exponent 0, widths 0 and counters 0, whose sheet has the constant node table 1, is good: the cash sums to 1; the one-term family 1 with counters 0 has Bal at mass 0 (both clauses of ArithmeticTensorProductFormulaPartIV §2.2 hold with equality of exponents); and the fee is fair, as Σ_a 0 ≤ N·0 and 0 ≤ x + 0 + N·0 + tax for every quote x ≥ 0.

### 4.2 Quotes of a tile

(i) For a tile's layout and demand, every quote x in the sense of ArithmeticTensorProductFormulaPartVI §3.5 is a quote (ArithmeticTensorProductFormulaPartIV §10.1) for the request with one demand wire per pair (slot, port), from the body of the slot to its exit, with the demand as widths and no marks.

Route. Both definitions ask x ≥ 0. Let a price p on the sites and a real y ≥ 0 satisfy the hypotheses of ArithmeticTensorProductFormulaPartIV §10.1(c). The market of a shape has only supplies of positive cost, so p is within the cost of every supply, which is the hypothesis of the tile's quote; the sum over the demand wires is the sum over the pairs (slot, port) of the tile's quote, and the request has mark allowance 0, so the right-hand side x + 0·y is x. The tile's quote then gives the inequality.

*Needs:* §4.1; ArithmeticTensorProductFormulaPartIV §10.1; ArithmeticTensorProductFormulaPartVI §3.1; ArithmeticTensorProductFormulaPartVI §3.5.

Locators: OAI26lib Pr/Sale.lean (the market of a shape read as a stamp market; quote), read by statement; proved in the library.

*Status:* T2.

### 4.3 Honest sellers from offers

(i) If Offers(market, 𝔽₂^k × ports, N, L, H, tax) holds (ArithmeticTensorProductFormulaPartIV §10.3), then for every set of socket names J and every capacity, in particular cap, there is a seller that is honest for (N, L, H, tax) at that capacity.

Route (the library's steps). Take a sound form F of the offers for the request of the tile (4.2), with the bounds w and b equal to the capacity, which N·mass and tax·mass do not exceed. The node table at a site s sums, over the copies at s of the cable data, the product of the old gates with body s, F's sign at s on the pins (the copies at the bodies, the data at the exits) and the supply load. Then each cash value is the sum over copies α of tv(α) times F's ticket (ArithmeticTensorProductFormulaPartIV §10.2) at the pins. The total follows from F's clause (total), since the indicator of the demand is 1 exactly at the true data. The balance follows from F's clause (balance) at N·mass, plus mass for the sum over the copies of a ternary tile (ArithmeticTensorProductFormulaPartIV §2.2(ii), (iv) and (v)). Fairness follows from F's clauses (widths) and (price) together with 4.2.

*Needs:* §§4.1 and 4.2; ArithmeticTensorProductFormulaPartIV §2.2; ArithmeticTensorProductFormulaPartIV §10.2; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.5; ArithmeticTensorProductFormulaPartVI §3.6.

Locators: OAI26lib Pr/Offer.lean (the node tables, the cash as a sum over copies, Honest, seller), read by statement; proved in the library.

*Status:* T2.

### Examples

The empty tile and its panel (4.1).

### Dependencies

4.1 needs 3.2, ArithmeticTensorProductFormulaPartIV §2.2 and ArithmeticTensorProductFormulaPartIV §10.2, and ArithmeticTensorProductFormulaPartVI §3.1, ArithmeticTensorProductFormulaPartVI §3.2 and ArithmeticTensorProductFormulaPartVI §3.6. 4.2 needs 4.1, ArithmeticTensorProductFormulaPartIV §10.1 and ArithmeticTensorProductFormulaPartVI §3.1 and ArithmeticTensorProductFormulaPartVI §3.5. 4.3 needs 4.1, 4.2, ArithmeticTensorProductFormulaPartIV §2.2, ArithmeticTensorProductFormulaPartIV §10.2 and ArithmeticTensorProductFormulaPartIV §10.3, and ArithmeticTensorProductFormulaPartVI §3.5 and ArithmeticTensorProductFormulaPartVI §3.6.

## Layer 5: regrouping and signed digits

After the tickets are fixed, the sheets of the boxes are regrouped along the plan of the pattern into the gates of a new row, the raw row, whose signs are then split into signed binary digits so that every new gate is ternary again.

### 5.1 Packed rows, exchanges and the raw row

A *packed row*, for a pack size k, a finite set B and a finite abelian group Y, is a row (3.2) with bases B and lanes Y × 𝔽₂^k; its positions (b, y, i) are the old positions of ArithmeticTensorProductFormulaPartVI §3.2. Everything in this layer and in Layer 6 is stated for every such B and Y.

An *exchange* is a good packed row together with a pattern valid on its frame (ArithmeticTensorProductFormulaPartVI §3.3) and a sheet at every box (in Layer 6, the sheets that the panels of the boxes give to a family z of tickets: the exchange of z). Its fees are those of its sheets, its *mode* is the best mode for these fees and its *plan* is the plan of that mode (ArithmeticTensorProductFormulaPartVI §§3.2 and 3.7).

A *node* is a box with its tile, sheet, routes and a site; a cell *pulls* its nodes by the pull map of the plan. The *gate of a cell* has, at each new port, the sum of the widths routed along that port (pins and supplies, by their traces); its sign is the sum, over the assignments of the internal bundle of the cell, of the product of the node tables of its nodes, each pin and supply being read from the bundle of its trace. The *raw row* has the frame of the plan and these gates. The *pile* of a cell is the sum over its nodes of mass + 2·Σ_a ω_a. The new socket (c, i, j) of a cell reads the old socket j at the slot i of the box pulled at c, if i is active there with body the pulled site, and reads 0 otherwise.

(i) The raw fabric is good, its W is the kept width of the mode, and it is an outcome for the fees (ArithmeticTensorProductFormulaPartVI §3.7).

(ii) If the sheets are OK (4.1), the raw row evaluated at the new socket data equals the sum, over the assignments of the old row, of the product over the boxes of the values of their sheets.

Route (the library's steps). (i) The widths agree across the new cables; W counts the emitted widths; the loads are bounded by the piles. (ii) Expand both sides into products over cells and over boxes, reindex the assignments along the routes, and use the locality of OK node tables.

*Needs:* §§3.2 and 4.1; ArithmeticTensorProductFormulaPartVI §3.2; ArithmeticTensorProductFormulaPartVI §3.3; ArithmeticTensorProductFormulaPartVI §3.7.

Locators: OAI26lib Pr/Tile.lean (packed rows), Pr/Cell.lean (cells, their gates, piles), Pr/Exchange.lean (the exchange, its widths, W and loads), Pr/Routes.lean, Pr/Transfer.lean (the value of the raw row), read by statement; proved in the library.

*Status:* definitions; (i), (ii) T2.

### 5.2 Signed digits of a row

(i) Every integer m₀ with |m₀| < 2^m is Σ_(i<m) 2^i·d_i with every d_i ∈ {−1, 0, 1}.

(ii) Fix, for every integer, a family of m digits in {−1, 0, 1} that is such an expansion whenever the integer is below 2^m in absolute value. The *digit gate* i < m of a gate keeps its widths and takes as sign, at each argument, the digit i of the sign's value. For ι, a choice of an index below m at every position, the *digit row* ι has these gates; it is ternary and has the same fabric. If every sign of the row is below 2^m in absolute value, then

    eval(e) = Σ_ι 2^(Σ_z ι(z))·eval_(digit row ι)(e).

Route. (i) BooleanCircuitsAndBitArithmetic §4.4(ii) with m − 1 in place of its m gives, for m ≥ 1, every integer of absolute value at most 2^m − 1 on the digits of index below m; for m = 0 the integer is 0 and the sum is empty. (ii) Write each sign as the sum of its digits and expand the product over the positions of these sums (Mathlib `Finset.prod_univ_sum`).

*Needs:* §3.2; BooleanCircuitsAndBitArithmetic §4.4; Mathlib `Finset.prod_univ_sum`.

Locators: OAI26lib Pr/Digit.lean (digits_exist, Gate.digit, Row.digit, Row.digit_small, Row.digits), read in full; proved in the library.

*Status:* (i), (ii) T1.

**Checks.**
- *Sharpness.* For m = 1 the representable integers are −1, 0, 1, and 2 is not a single digit: the bound |m₀| < 2^m cannot be relaxed to ≤.
- *Digits are a choice.* For m = 2, 1 = 1 + 2·0 = −1 + 2·1; the expansion in (ii) uses the fixed family, and any family gives the same eval.
- *m = 0.* Then every sign is 0. If the row has a position there is no choice ι and both sides are 0; if it has none, the one empty choice gives 2^0·eval on the right.

### 5.3 Digits of the raw row

(i) If the sheets are OK and 2·pile < m at every cell, the value in 5.1(ii) equals Σ_ι 2^(Σ ι)·(the digit raw row ι evaluated at the new socket data), the sum over ι : cells → {0, …, m − 1}. The signs of a cell are at most 2^(2·pile) in absolute value.

Route. The node tables of a cell are at most 2^mass each in absolute value, so their product is at most 2^(Σ mass); the internal bundle of the cell carries pins and supplies of total width at most pile, hence at most 2^pile assignments; so each sign of the cell is at most 2^(2·pile) < 2^m in absolute value, and 5.2(ii) applies to the raw row, with 5.1(ii).

*Needs:* §§5.1 and 5.2.

Locators: OAI26lib Pr/Cell.lean (the bound on the signs of a cell), Pr/Digit.lean (next), read by statement; proved in the library.

*Status:* T2.

### Examples

Signed digits for m ≤ 2 (5.2).

### Dependencies

5.1 needs 3.2, 4.1 and ArithmeticTensorProductFormulaPartVI §3.2, ArithmeticTensorProductFormulaPartVI §3.3 and ArithmeticTensorProductFormulaPartVI §3.7. 5.2 needs 3.2 and BooleanCircuitsAndBitArithmetic §4.4. 5.3 needs 5.1 and 5.2.

## Layer 6: the auction and its cut

### 6.1 The auction

Let a packed row be good, with a pattern valid on its frame, ternary gates, a seller honest for (N, L, H, tax) at a capacity (4.1; in the press, the constant cap, as in 7.2), and N·mass and tax·mass at most that capacity at every box. A family z of tickets at that capacity, one per box, is *accepted* if all its tickets are valid, and *wins at a budget* if it is accepted with Σ lo ≤ budget and Σ hi ≤ budget. Its *change* is the sum of the exponents of its tickets, and cash(z) is the sum, over the assignments of the row, of the product over the boxes of their cash. Put risk(N, W) = W + (N + 1)·2W.

(i) Σ_z cash(z) = eval(e) exactly, and the family z ↦ cash(z) has Bal_(L,H,risk(N,W)) with the counters Σ lo and Σ hi.

(ii) *The cut.* If moreover ζ and budget are natural numbers with ζ + risk(N, W) ≤ L·(budget + 1) and ζ + L·risk(N, W) ≤ H·(budget + 1), and 2·pile < m at every cell of the exchange of every accepted z (5.1), then eval(e) is ζ-close to

    Σ over winning z of Σ over ι : cells → {0, …, m − 1} of 2^(change(z) + Σ ι)·(the digit row ι of the exchange of z, at the new socket data).

Route (the library's steps). (i) The product of the tiles is the value of the row, by the partition of the slots among the boxes, and each tile is the sum of its cash by goodness of its panel. The balance is ArithmeticTensorProductFormulaPartIV §2.2(iii) over the boxes, with masses (N + 1)·mass summing to (N + 1)·Σ loads = (N + 1)·2W (ArithmeticTensorProductFormulaPartVI §1.3(i)), and ArithmeticTensorProductFormulaPartIV §2.2(v) over the 2^W assignments, which adds W. (ii) The cut is ArithmeticTensorProductFormulaPartIV §2.2(i) applied to (i); for accepted z, 5.1(ii) and 5.3 rewrite cash(z) as the inner sum.

*Needs:* §§3.2, 4.1, 5.1 and 5.3; ArithmeticTensorProductFormulaPartIV §2.2; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3; ArithmeticTensorProductFormulaPartVI §3.1; ArithmeticTensorProductFormulaPartVI §3.2; ArithmeticTensorProductFormulaPartVI §3.3; ArithmeticTensorProductFormulaPartVI §3.5; ArithmeticTensorProductFormulaPartVI §3.6; ArithmeticTensorProductFormulaPartVI §3.7.

Locators: OAI26lib Pr/Auction.lean (risk, panel, change, Wins, product, total, balance, rewrite, cut), read in full; proved in the library.

*Status:* T2 (the proofs of total, balance and cut were read).

**Checks.**
- *Risk.* risk(N, 0) = 0: a row without cables has one assignment and needs no mass; risk(0, 1) = 1 + 2 = 3.
- *Why the high clause.* With W = 1 and N = 0 (risk 3), L = 1 and ζ = 0, the first hypothesis asks budget ≥ 2 and the second asks H·(budget + 1) ≥ 3; a family that is accepted with Σ lo ≤ budget but Σ hi > budget is cut, and the high clause of the certificate is what bounds the error of cutting it.

### Examples

The risk of small rows (6.1).

### Dependencies

6.1 needs 3.2, 4.1, 5.1, 5.3, ArithmeticTensorProductFormulaPartIV §2.2 and ArithmeticTensorProductFormulaPartVI §1.2, ArithmeticTensorProductFormulaPartVI §1.3, ArithmeticTensorProductFormulaPartVI §3.1, ArithmeticTensorProductFormulaPartVI §3.2, ArithmeticTensorProductFormulaPartVI §3.3, ArithmeticTensorProductFormulaPartVI §3.5, ArithmeticTensorProductFormulaPartVI §3.6 and ArithmeticTensorProductFormulaPartVI §3.7.

## Layer 7: the turn, its protocol and the survey

A layer of the press is driven by a *turn*: a move of ArithmeticTensorProductFormulaPartVI with its size bounds, read against the current format. Before the pattern is applied, the row is repacked by the member of a short deck of mixers whose bank is least, so that the fabric becomes mixed; the bank of every member is reported, and checked, in a survey.

### 7.1 Turns and the next format

Fix a format f (3.1) with n high bits, bases B and directions D. A *turn* consists of:
- τ with 10⁶ ≤ τ ≤ M and τ^100·progress ≤ p;
- a shape (ArithmeticTensorProductFormulaPartVI §3.1) whose six sets S, A, R, L, C, T have at most τ elements each;
- new directions D′ with #D′ ≤ M;
- a pack size k with 2^k ≤ τ, and h with n = h + k;
- a stencil from D to D′ at pack size k (ArithmeticTensorProductFormulaPartVI §3.4) with at most τ walks, each of length at most τ.

Its *packed lanes* are Z = (𝔽₂^h × 𝔽₂^lo) × 𝔽₂^k. Its *mixers* are a deck μ_0, …, μ_(N₀−1) of mixers of type (n, h, k, lo), N₀ = (n + lo + 1)·2^k (ArithmeticTensorProductFormulaPartVI §§1.5 and 2.5–2.7), numbered from 0 here where ArithmeticTensorProductFormulaPartVI §2.5 numbers its deck from 1. The *next format* has h high bits, progress τ^100·progress, bases B × L, directions D′ and socket names C × 𝔽₂^k × J.

*Needs:* §3.1; ArithmeticTensorProductFormulaPartVI §1.5; ArithmeticTensorProductFormulaPartVI §2.3; ArithmeticTensorProductFormulaPartVI §2.5; ArithmeticTensorProductFormulaPartVI §2.6; ArithmeticTensorProductFormulaPartVI §2.7; ArithmeticTensorProductFormulaPartVI §3.1; ArithmeticTensorProductFormulaPartVI §3.4.

Locators: OAI26lib Pr/Format.lean (Turn, Turn.Y, Turn.Z, Turn.mix, Turn.next, Turn.progress_next), read in full.

*Status:* definitions.

### 7.2 Protocols of a turn

A *protocol* for a turn consists of weights *before* and *after*; natural numbers limit, next, budget, N, L, H and tax; and a seller honest for (N, L, H, tax) at capacity cap (4.1), such that:
- N ≤ τ, tax ≤ p, limit ≤ E·p and budget ≤ E·p;
- (low) goal + risk(N, limit) ≤ L·(budget + 1) and (high) goal + L·risk(N, limit) ≤ H·(budget + 1), where goal = aim + (aim + limit) and risk is that of 6.1;
- (valid) on every good fabric with bases B and lanes Z, the pattern of the stencil is valid;
- (bound) for every good mixed fabric φ on B × Z with potential_before(φ) ≤ limit, every choice of fees at the boxes that are fair with constants (N, tax) for that pattern (ArithmeticTensorProductFormulaPartVI §3.6) and have Σ counters ≤ 2·budget, and every outcome φ′ (ArithmeticTensorProductFormulaPartVI §3.7), potential_after(φ′) ≤ next.

*Needs:* §§4.1, 6.1 and 7.1; ArithmeticTensorProductFormulaPartVI §1.3; ArithmeticTensorProductFormulaPartVI §1.4; ArithmeticTensorProductFormulaPartVI §3.3; ArithmeticTensorProductFormulaPartVI §3.6; ArithmeticTensorProductFormulaPartVI §3.7.

Locators: OAI26lib Pr/Protocol.lean (cap, goal, Protocol), read in full.

*Status:* definition.

### 7.3 The survey, the vote and the design

Fix a turn and a protocol. For a header a and a file b valid at (before, limit) (3.4), with row ρ, the *summary* gives each old base β the total of the widths at each port over the lanes of β, and, for each t < N₀, the bank of μ_t at β (ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7), each reduced modulo rad, so that it is a report (2.4). By 7.4 these sums are already below rad, so the reduction changes none of them. For a report r of this shape, vote(r) is an index t whose bank, summed over the bases, is least (a fixed choice among the least).

The *design* is a public map from a packed frame and reported port totals to a pattern: it takes the level from the totals (clipped at rad), the windows from the walks of the stencil by batched lookups (ArithmeticTensorProductFormulaPartIV §4.2(iv)), the rule of the stencil tabulated on these short data, and the assembly of the local data into a pattern.

*Needs:* §§3.4, 7.1 and 7.2; ArithmeticTensorProductFormulaPartIV §4.2(iv); ArithmeticTensorProductFormulaPartVI §1.5; ArithmeticTensorProductFormulaPartVI §2.6; ArithmeticTensorProductFormulaPartVI §2.7; ArithmeticTensorProductFormulaPartVI §3.4.

Locators: OAI26lib Pr/Protocol.lean (Point, summary), Pr/Design.lean, Pr/Path.lean, Pr/Maps.lean, read by statement.

*Status:* definitions.

### 7.4 The voted repacking

(i) Let (a, b) be valid at (before, limit) with row ρ. The port totals and the banks are below rad, so the summary of 7.3 gives them unreduced. The row ρ repacked by μ_vote (ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7) is good and ternary, has loads at most loadCap, W ≤ limit and potential_before ≤ limit, and is mixed; its value at the socket data read through μ_vote is the value of ρ. The design applied to its frame and its true totals is the pattern of the stencil on it, and this pattern is valid.

Route. With loads ≤ loadCap, a port total is at most #X·loadCap, a score (ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7) at most (2·#D + 1)·(k + 1)·2^k·(2^k·loadCap)², and a bank, the sum of the scores of the packs over the 2^(h + lo) new lanes (ArithmeticTensorProductFormulaPartVI §2.7), at most 2^(h + lo) such scores. By hand the port totals and the banks are below rad = H⁸: #X ≤ 2^(hi + lo) ≤ H and loadCap ≤ p^2002 ≤ H give port totals below H²; #D ≤ M, k + 1 ≤ 2^k ≤ τ ≤ M ≤ p and loadCap ≤ p^2002 give a score at most 3·p^5·p^4004 < p^4010; and 2^(h + lo) ≤ 2^(hi + lo) = H/p^2000 (as 2^bl = p^2000) gives a bank at most H·p^2010 ≤ H², since 2010·dp = 2010·M·S ≤ 10·S² = dH. Repacking relabels the positions, with their gates, along an additive bijection of the lanes, so goodness, W and the potential are kept (ArithmeticTensorProductFormulaPartVI §1.5), and so are the loads and the signs; the value is the same sum over relabelled assignments. Mixedness is ArithmeticTensorProductFormulaPartVI §2.7 at the voted mixer, whose bank is no larger than that of any member of the deck. The design agrees with the stencil because the totals are true and the level is not clipped when the loads are at most loadCap; validity is the clause (valid) of the protocol.

*Needs:* §§3.2, 3.4 and 7.1–7.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartVI §1.2; ArithmeticTensorProductFormulaPartVI §1.3; ArithmeticTensorProductFormulaPartVI §1.4; ArithmeticTensorProductFormulaPartVI §1.5; ArithmeticTensorProductFormulaPartVI §2.6; ArithmeticTensorProductFormulaPartVI §2.7; ArithmeticTensorProductFormulaPartVI §3.4.

Locators: OAI26lib Pr/Pack.lean (repacking of rows), Pr/Protocol.lean (mixed, net_eq, valid), read in full; the correctness of the design (Pr/Design.lean) by statement; proved in the library.

*Status:* T1 given ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7 and the correctness of the design.

**Checks.**
- *rad.* With #X ≤ H and loadCap ≤ p^2002 a port total is below H·p^2002 ≤ H² < rad = H⁸, so no reported total is clipped. A bank is a sum of scores over at most 2^(h + lo) ≤ H/p^2000 new lanes, each score below p^4010, so it is below H·p^2010 ≤ H² < rad (p^2010 = 2^(2010·M·S) ≤ 2^(10·S²) = H, as S ≥ 201·M), and no reported bank is reduced either. A bound on one score alone would not do: the survey reports and the vote compares the banks, sums of 2^(h + lo) scores.

### 7.5 The survey jobs

(i) The survey jobs, one per old base, each reading the base's chunk of the file, come from a validator (2.4) whose need is reserved in one slot. On every dictionary that meets this need, at every exterior and every scratch from which the stock's tape reads the file b, the product of their outputs for a claimed summary r is [r is the true summary]. Together they use every page at most rent times.

Route. 2.4 with one lap for each new lane y ∈ 𝔽₂^h × 𝔽₂^lo: the lap reads, from the base's chunk, the words at the lanes μ_t(y, i) for every mixer μ_t of the deck and every i ∈ 𝔽₂^k, and records the port widths of the pack of μ_0 and the score of the pack of each μ_t. The claims at all bases together say that r is the true summary. By hand, the hypotheses of 2.4 hold: there are 2^(h + lo) ≤ 2^(hi + lo) = 2^(lo + 20·dp) ≤ 2^(lo + 1700·dp) = q/p^300 laps, as q = 2^(lo + bl) and bl = 2000·dp; a lap reads N₀·2^k words of p^128 bits, at most p^256 queries since N₀·2^k ≤ (dH + 1)·M² ≤ p³; and the statistics number at most 2·#D + N₀ ≤ p^32.

*Needs:* §§2.4, 3.4, 7.1 and 7.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartVI §1.5; ArithmeticTensorProductFormulaPartVI §2.6; ArithmeticTensorProductFormulaPartVI §2.7.

Locators: OAI26lib Pr/Survey.lean, Pr/File.lean (the claims at all bases), read by statement; proved in the library.

*Status:* T2.

### Examples

The bound of reported totals (7.4).

### Dependencies

7.1 needs 3.1 and ArithmeticTensorProductFormulaPartVI §1.5, ArithmeticTensorProductFormulaPartVI §2.3, ArithmeticTensorProductFormulaPartVI §2.5, ArithmeticTensorProductFormulaPartVI §2.6, ArithmeticTensorProductFormulaPartVI §2.7, ArithmeticTensorProductFormulaPartVI §3.1 and ArithmeticTensorProductFormulaPartVI §3.4. 7.2 needs 4.1, 6.1, 7.1 and ArithmeticTensorProductFormulaPartVI §1.3, ArithmeticTensorProductFormulaPartVI §1.4, ArithmeticTensorProductFormulaPartVI §3.3, ArithmeticTensorProductFormulaPartVI §3.6 and ArithmeticTensorProductFormulaPartVI §3.7. 7.3 needs 3.4, 7.1, 7.2, ArithmeticTensorProductFormulaPartIV §4.2(iv) and ArithmeticTensorProductFormulaPartVI §1.5, ArithmeticTensorProductFormulaPartVI §2.6, ArithmeticTensorProductFormulaPartVI §2.7 and ArithmeticTensorProductFormulaPartVI §3.4. 7.4 needs 3.2, 3.4, 7.1–7.3, ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartVI §1.2, ArithmeticTensorProductFormulaPartVI §1.3, ArithmeticTensorProductFormulaPartVI §1.4, ArithmeticTensorProductFormulaPartVI §1.5, ArithmeticTensorProductFormulaPartVI §2.6, ArithmeticTensorProductFormulaPartVI §2.7 and ArithmeticTensorProductFormulaPartVI §3.4. 7.5 needs 2.4, 3.4, 7.1, 7.3, ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartVI §1.5, ArithmeticTensorProductFormulaPartVI §2.6 and ArithmeticTensorProductFormulaPartVI §2.7.

## Layer 8: verification, one layer and one step

### 8.1 The draft of a layer

Fix a turn, a protocol and a stock s of the format f, and a slot n. The *seeds* of the layer are three reports:
- the *summary* of 7.3;
- the *invoice*, which gives each box base the sums over its lanes of lo, of hi, of the positive part and of the negative part of the ticket exponent, and, for each mode, the kept width;
- the *returns*, which give each cell base the sum of its digit indices.

Its *secrets* are two files:
- a *box file*, a word per box (the box's local pattern data, the codes of the old gates of its pack, and its ticket), placed at slot n;
- a *cell file*, a word per cell (the mode, the pulled sites with the pulled box words, and a digit index below cap: the digit gates of 5.2 are taken with m = cap), which is the file of a stock s′ of the next format placed at slot n + 1, whose decoding sends a cell word to the digit gate (5.2) of the gate of the cell (5.1).

The *filter* asks |exponent| ≤ aim + limit and that the totals of lo and of hi in the invoice be at most budget. The *jobs* are the survey jobs (7.5); one *cashier* job per box base, which checks that every box word is the canonical word of a valid ticket for its box and adds the six statistics; and one *builder* job per cell base, which checks every cell word against the pulled box words (located by batched lookups, ArithmeticTensorProductFormulaPartIV §4.2(iv)) and adds the digits. *info* gives the next header: the frame of the plan of the pattern in the mode that the invoice picks (mode 1 if its kept width is smaller), the lines forwarded through the pulls (thin again), and the exponent plus the sums of the ticket exponents and of the digit indices as the invoice and the returns report them (a fixed default if this leaves ℤ(E·H^20)); *hide* gives the cell file.

A *branch*, a choice of seeds and secrets, is *legal* for a valid input if the exponent lies in the window |exponent| ≤ aim + limit, the tickets read from the box file win at budget (6.1), and the branch is the canonical one of its tickets and digits.

*Needs:* §§1.3, 2.4, 3.4, 5.1, 5.2, 6.1 and 7.1–7.5; ArithmeticTensorProductFormulaPartIV §4.2(iv).

Locators: OAI26lib Pr/Cashier.lean, Pr/Builder.lean, Pr/Cache.lean (Memory, memory), Pr/Branch.lean (legal), Pr/Send.lean, Pr/Line.lean (forwarded lines), read by statement.

*Status:* definitions.

### 8.2 Correctness of the audit

(i) Let (a, b) be a valid input, D a dictionary meeting the needs of the three validators (reserved in the slots n, n + 1 and n + 2), and u a scratch at which the tape of s reads b. For every choice r of seeds and every exterior x, the audit of the jobs of (a, r) at (D, x, u) is [the branch formed by r and the box file and cell file read from u is legal].

Route. The survey forces the summary (7.5), hence the pattern; the cashier forces accepted tickets, the invoice and the box file; the builder forces the cell file and the returns.

*Needs:* §§2.4, 7.5 and 8.1.

Locators: OAI26lib Pr/Layer.lean (staff, correct), read in full; Pr/Cashier.lean, Pr/Builder.lean, Pr/Cache.lean, by statement; proved in the library.

*Status:* T2.

### 8.3 Children of legal branches

(i) The children of legal branches are valid at (after, next), and the sum of the children's values over the legal branches is aim-close to the value of the parent.

Route. A winning branch gives a valid child: its lines are thin; its raw fabric is good (5.1(i)); its digit gates are ternary (5.2); its loads are at most the next loadCap, through the piles; and potential_after ≤ next by the clause (bound) of the protocol, the fees being fair by honesty (4.1) and the counters at most 2·budget. The hypotheses of 6.1 hold for the repacked row at the capacity cap of the protocol's seller and with m = cap = p^2040: its loads are at most loadCap = progress·p^2001 ≤ p^2002 (7.4), so a box has mass at most 2^k·loadCap ≤ τ·p^2002 ≤ p^2003 (τ ≤ p, as τ^100 ≤ p by 7.1), and N·mass ≤ τ·p^2003 and tax·mass ≤ p·p^2003 are at most p^2004 ≤ cap; for accepted tickets the fees are fair, so Σ_a ω_a ≤ N·mass at each box (ArithmeticTensorProductFormulaPartVI §3.6), a box has pile at most (2N + 1)·mass ≤ 3τ²·loadCap, and a cell, which pulls one box for each of the at most τ elements of C, has pile at most 3τ³·loadCap ≤ τ^100·progress·p^2001, the next loadCap, whence 2·pile ≤ 2·p^2002 < cap. Outside the window the parent's term is aim-close to 0 (3.4(i)). Inside it, 6.1(ii) holds at precision goal = aim + (aim + limit) for the repacked row (7.4), whose W is at most limit, so that risk(N, W) ≤ risk(N, limit) and the clauses (low) and (high) of the protocol give its hypotheses; and multiplying by 2^exponent, with |exponent| ≤ aim + limit, costs at most aim + limit bits (ArithmeticTensorProductFormulaPartIV §2.1(iii)); the canonical branches are in bijection with the winning plays.

*Needs:* §§3.4, 4.1, 5.1, 5.2, 6.1, 7.1, 7.2, 7.4 and 8.1; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartVI §3.6.

Locators: OAI26lib Pr/Protocol.lean (near), Pr/Branch.lean (near_all), Pr/File.lean, read by statement; proved in the library.

*Status:* T2 (Pr/Protocol.lean read in full).

### 8.4 One layer

(i) If n + 3 ≤ p, some stock s′ of the next format has Advance(the stage of s at (before, limit), the stage of s′ at (after, next); n, 3).

Route (the library's steps). Allocate the files and the stock s′ (Pr/Cache.lean, memory), and the three validators (2.4) in the slots n, n + 1 and n + 2. The draft of 8.1 is sound on [n, n + 3) at precision aim:
- clauses 1 and 2 by the size bounds;
- clauses 3 and 4 by the joined tapes (1.1) of the box file at slot n and the cell file at slot n + 1;
- clause 5 by 1.2(i) for the three needs;
- clause 6: the public map has at most 3·charge − 1 gates;
- clause 7 by construction;
- clause 8 by 8.3;
- clause 9: each validator's jobs use each page at most rent times;
- clause 10 is 8.2;
- clause 11 is 8.3.

*Needs:* §§1.1–1.3, 2.4, 8.1–8.3; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Layer.lean (gates, draft, sound, layer), read in full; proved in the library.

*Status:* T2.

### 8.5 One step of a strategy

(i) Let a move from D to D′ at pack size k be sound for rates N(·), weights a, b and a factor ρ ≥ 0 (ArithmeticTensorProductFormulaPartVI §3.8), where D is the set of directions of f. Let 10⁶ ≤ τ ≤ M bound its size (the six sets of its shape, the rate at its market, the constant C of its soundness, #D′, and the number and the lengths of its walks), let 2^k ≤ τ, and let the move *fit*: some tax ≤ p has Offers(its market, 𝔽₂^k × ports, N(market), r^10000, r^30000, tax) (ArithmeticTensorProductFormulaPartIV §10.3). If τ^100·progress ≤ p, k ≤ n, n′ + 3 ≤ p, E/r^4000 ≤ x ≤ E·p and ρ·x + x/r⁶ ≤ y, then some format f′ and some stock s′ of f′ have directions D′, progress τ^100·progress, n − k high bits, and Advance(the stage of s at (a, x), the stage of s′ at (b, y); n′, 3).

Route. The turn takes the move's shape and stencil, the pack size k and h = n − k. The seller comes from the fitting offers (4.3), with N = N(market), L = r^10000, H = r^30000 and the tax. Put limit = x, next = y and budget = x/r⁹. By hand:
- (low): goal = 128·r·E + x, and x ≥ E/r^4000 gives E ≤ 2·r^4000·x, so goal ≤ r^4002·x; risk(N, x) ≤ (2τ + 3)·x as N ≤ τ; and L·(budget + 1) > r^10000·x/r⁹ = r^9991·x.
- (high): goal + L·risk(N, x) ≤ r^4002·x + r^10000·(2τ + 3)·x, while H·(budget + 1) > r^29991·x.
- (valid) is the clause (valid) of the move's soundness.
- (bound) is the soundness bound plus C·2·budget + C·(tax + 1)·#(B × Z) ≤ x/r⁶, as C ≤ τ, tax ≤ p and #(B × Z) ≤ progress·(E·s^400/H)·2^(hi + lo) = progress·(E·s^400/H)·H/p^2000.

Then 8.4 at the slot n′.

*Needs:* §§4.3, 7.1, 7.2 and 8.4; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.8.

Locators: OAI26lib Pr/Step.lean (step, with the fitting offers and the seller), read in full; proved in the library.

*Status:* T1 given 8.4.

**Checks.**
- *The smallest limit.* At x = E/r^4000 with r^4000 dividing E, goal = 128·r·E + x while r^4002·x = r²·E, which exceeds goal as soon as r² ≥ 128·r + 1, that is r ≥ 129; a scale has r = 2^R with R ≥ 10^18.
- *The bounds of the protocol.* limit = x ≤ E·p and budget = x/r⁹ ≤ x ≤ E·p, as 7.2 asks; and N = N(market) ≤ τ because the rate at the market is one of the quantities that τ bounds.

### Examples

The by-hand inequalities of one step at x = E/r^4000 (8.5).

### Dependencies

8.1 needs 1.3, 2.4, 3.4, 5.1, 5.2, 6.1, 7.1–7.5 and ArithmeticTensorProductFormulaPartIV §4.2(iv). 8.2 needs 2.4, 7.5 and 8.1. 8.3 needs 3.4, 4.1, 5.1, 5.2, 6.1, 7.1, 7.2, 7.4, 8.1, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §2.1 and ArithmeticTensorProductFormulaPartVI §3.6. 8.4 needs 1.1–1.3, 2.4, 8.1–8.3 and ArithmeticTensorProductFormulaPartIV §3.3 and ArithmeticTensorProductFormulaPartIV §9.1. 8.5 needs 4.3, 7.1, 7.2, 8.4, ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartIV §10.3, and ArithmeticTensorProductFormulaPartVI §3.8.

## Layer 9: parameters and the iteration

### 9.1 Rates, tuned strategies and the property Compressed

Let N be a map from markets to ℕ (the *rates*) and fix a strategy for N (ArithmeticTensorProductFormulaPartVI §3.8) with pack size k₀, phases 0, …, last, direction sets D_i, weights w_i = (a_i, b_i), and moves sound with the factors ρ_i = 1 for i < last and ρ_last = 1/4 (phase indices modulo last + 1). Its *complexity* Θ is the largest of the sizes of its moves (as in 8.5), #D_0, last + 1, ⌈a_0⌉, ⌈b_0⌉, 10⁶ and 2^(k₀).

- *Tuned(c, τ)*: Θ ≤ τ, τ⁸ ≤ M, and every move of the strategy fits at the scale c (8.5).
- *Armed(c)*: some rates, a strategy for them and some τ are tuned at c.

Put cycles = 501·S, steps = cycles·(last + 1), base(j) = target·2^j, drift(x) = x/r³ and bar(x, i) = x + i·drift(x). For a prepared network g (ArithmeticTensorProductFormulaPartIV §6.3):
- *Reached(l, i, x)*: some format f and stock s of f have directions D_i, progress (τ^100)^l, n + l·k₀ = hi, and Run(origin, the stage of s at (w_i, x); 1 + 3l).
- *Compressed(c)*: every prepared network g has a format, a stock s, a weight w and a number n with n + 2 ≤ p and Run(origin, the stage of s at (w, target); n).

*Needs:* §§1.3, 3.4, 3.5 and 8.5; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.8.

Locators: OAI26lib Pr/Tune.lean (low, high, size, complexity, Fits, Tuned, Armed), Pr/Iteration.lean (cycles, steps, base, drift, bar, At), Pr/Compressed.lean (target, Compressed), Pr/Technique.lean (ratio, nextPhase, Strategy), read in full.

*Status:* definitions.

**Checks.**
- *One phase.* For last = 0 the only phase is the last one, with factor 1/4, and steps = cycles.

### 9.2 The iteration

(i) Let Tuned(c, τ) hold, and let g be a prepared network.
- *First:* Reached(0, 0, base(cycles)).
- *Advance:* if Reached(l, i, bar(base(j), i)) with l < steps and j ≤ cycles, and ρ_i·bar(base(j), i) + bar(base(j), i)/r⁶ ≤ y, then Reached(l + 1, i + 1 mod (last + 1), y).
- *Cycle:* if l + last + 1 ≤ steps and j + 1 ≤ cycles, then Reached(l, 0, base(j + 1)) gives Reached(l + last + 1, 0, base(j)).
- *Finish:* Reached(steps, 0, target).

The parameters are chosen in this order: the rates N(m) at each market m, the constant of the stamp class there; a strategy for N; M ≥ Θ⁸; R0 and R freely; for each move, a tax given by the stamp class at L = r^10000 and H = r^30000; and dS at least every tax, so that tax ≤ dS ≤ p.

Route.
- *First.* 3.5 with the six prepared directions injected into D_0 (#D_0 ≥ 6), with #D_0 and the weights at most Θ ≤ M and the limit base(cycles) = target·s^501 ≥ E·s^500; then 1.3(i).
- *Advance.* 8.5 with x = bar(base(j), i), then 1.4. Its hypotheses hold by hand:
  - (τ^100)^(l+1) ≤ p, since 100·τ·steps ≤ dp, as steps ≤ 501·S·τ and 50100·τ² ≤ τ⁸ ≤ M;
  - (l + 1)·k₀ ≤ hi and 1 + 3l + 3 ≤ p;
  - target ≤ x ≤ E·p.
- *Cycle.* For i < last, ρ_i = 1 and bar(base(j + 1), i)/r⁶ ≤ drift(base(j + 1)), so y = bar(base(j + 1), i + 1) is allowed. At the last phase, with x = base(j + 1) = 2·base(j), bar(x, last)/4 + bar(x, last)/r⁶ ≤ base(j), as last·x/r³ + 4·bar(x, last)/r⁶ ≤ base(j) (last + 1 ≤ M < r).
- *Finish.* Induction over the cycles, from First.

*Needs:* §§1.3, 1.4, 3.5, 8.5 and 9.1; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §10.3.

Locators: OAI26lib Pr/Iteration.lean (Tuned.τ_le, Tuned.bounds, Tuned.last, Tuned.room, first, advance, cycle, finish), with the order of the parameters at the head of Pr/Tune.lean, read in full; proved in the library.

*Status:* T1 given 1.3, 1.4, 3.5 and 8.5.

**Checks.**
- *The first limit.* base(cycles) = target·2^(501·S) = target·s^501, and target·s ≥ (E/r^4000 − 1)·s ≥ 2E − s ≥ E, because s = 2^S ≥ 2·r^4000 = 2^(4000·R + 1) and s ≤ E; so the seed's limit is at least E·s^500, as 3.5 asks.
- *One phase.* For last = 0, Cycle reads: from x = base(j + 1) = 2·base(j), the step at factor 1/4 reaches any y ≥ x/4 + x/r⁶, and y = base(j) = x/2 qualifies.

### 9.3 The press at one scale: compression

(i) At every scale c, Armed(c) gives Compressed(c).

Route. Let Tuned(c, τ) hold. For every prepared network g, 9.2 (Finish) gives a format, a stock s and Run(origin, the stage of s at (w_0, target); 1 + 3·steps); and n = 1 + 3·steps satisfies n + 2 ≤ p, by hand, since steps ≤ 501·S·M.

*Needs:* §§9.1 and 9.2; ArithmeticTensorProductFormulaPartIV §1.1.

Locators: OAI26lib Pr/Iteration.lean (compressed: its argument at one scale, from the data of Armed).

*Status:* T1 given 9.2; written here, not a library declaration.

### 9.4 Compression at large scales: the library's form

(i) Assume the strategy class (ArithmeticTensorProductFormulaPartVI §3.8) and the stamp class (ArithmeticTensorProductFormulaPartIV §10.3). For every k such that ℝ^(k+1) carries no flat over ℚ, that is, no dual-test price over ℚ on ℝ^(k+1) (ArithmeticTensorPricesPartII §8.4) has the Euclidean distance as wire pseudometric (the failure of (F_(k+1)), ArithmeticTensorProductFormulaPartIII §2.1), Armed and Compressed hold at all large scales of dimension k.

Route. Large_k is four nested "eventually" (ArithmeticTensorProductFormulaPartIV §1.2). Take as rates the constants of the stamp class at each market, and a strategy for these rates from the strategy class at n = k + 1: this is the one use of the failure of a flat. Then take M ≥ Θ⁸, any R0 and R, and dS beyond the taxes, which depend on R through L = r^10000 and H = r^30000. At every such scale the strategy is tuned with τ = Θ, so Armed holds; Compressed follows by 9.3 and the monotonicity of Large_k (ArithmeticTensorProductFormulaPartIV §1.2(i)).

*Needs:* §§9.1–9.3; ArithmeticTensorProductFormulaPartIV §1.2; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.8; ArithmeticTensorPricesPartII §8.4; ArithmeticTensorProductFormulaPartIII §2.1.

Locators: OAI26lib Pr/Tune.lean (armed), Pr/Iteration.lean (compressed), Pr/Technique.lean (Technique, the strategy class), read in full; proved in the library.

*Status:* T1 given 9.2 and the classes.

### 9.5 Compression at large scales under meshes

(i) Assume that for every map N from markets to ℕ there is a strategy for N (ArithmeticTensorProductFormulaPartVI §3.8), in particular under the hypothesis (M) of ArithmeticTensorProductFormulaPartVI §7.1, by ArithmeticTensorProductFormulaPartVI §7.4; and assume the stamp class. Then Armed and Compressed hold at all large scales of every dimension.

Route. As in 9.4, with the strategy taken from the hypothesis instead of the strategy class.

*Needs:* §§9.1–9.3; ArithmeticTensorProductFormulaPartIV §1.2; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.8; ArithmeticTensorProductFormulaPartVI §7.1; ArithmeticTensorProductFormulaPartVI §7.4.

Locators: the route of OAI26lib Pr/Tune.lean (armed), with the strategy as data.

*Status:* T1 given 9.2; written here, not a library declaration.

### Examples

The first limit and the one-phase cycle (9.2).

### Dependencies

9.1 needs 1.3, 3.4, 3.5, 8.5, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §6.3 and ArithmeticTensorProductFormulaPartIV §10.3, and ArithmeticTensorProductFormulaPartVI §3.8. 9.2 needs 1.3, 1.4, 3.5, 8.5, 9.1 and ArithmeticTensorProductFormulaPartIV §1.1 and ArithmeticTensorProductFormulaPartIV §10.3. 9.3 needs 9.1, 9.2 and ArithmeticTensorProductFormulaPartIV §1.1. 9.4 needs 9.1–9.3, ArithmeticTensorProductFormulaPartIV §1.2 and ArithmeticTensorProductFormulaPartIV §10.3, ArithmeticTensorProductFormulaPartVI §3.8, ArithmeticTensorPricesPartII §8.4 and ArithmeticTensorProductFormulaPartIII §2.1. 9.5 needs 9.1–9.3, ArithmeticTensorProductFormulaPartIV §1.2 and ArithmeticTensorProductFormulaPartIV §10.3, and ArithmeticTensorProductFormulaPartVI §3.8, ArithmeticTensorProductFormulaPartVI §7.1 and ArithmeticTensorProductFormulaPartVI §7.4.

## Layer 10: the last pass and feedback at one scale

### 10.1 The indexed stage

*Index data* are a stock s, a weight w and a *placement*: one scratch cell per base, for an offset file. The *indexed stage* has as public data a header and a total for each arc (base, direction), below rad; as private data a file and an offset file; as ok: Valid at (w, target) (3.4) and *fit*, that is |exponent| < aim + target, the offset file canonical (at each base and lane, for each direction, the sum of the clipped cable widths of the lanes before it in a fixed order) and the totals canonical; and the value of s.

*Needs:* §3.4.

Locators: OAI26lib Pr/Index.lean (stage), Pr/Table.lean (Offset, Placement), read by statement.

*Status:* definition.

### 10.2 Indexing

(i) If n < p and the placement starts at fl(n), then Advance(the stage of s at (w, target), the indexed stage; n, 1).

Route (the library's steps). The seeds are the totals and the secret is the offset file. One validator job per base (2.4) checks every lane's offset word against its predecessor's and adds the widths. A family that satisfies this step relation is the prefix sum, so the claims hold exactly for the canonical files. Terms outside the window are discarded by 3.4(i).

*Needs:* §§1.3, 2.4, 3.4 and 10.1.

Locators: OAI26lib Pr/Index.lean (draft, advance), Pr/Prefix.lean, read by statement; proved in the library.

*Status:* T2.

### 10.3 The last pass: tasks from a run

The *payload tape* reads the contents of the cables of an indexed valid term: they lie at scratch depths ≥ fl(p), in chunks allocated per arc by the prefix sums of (its total)/q + 1, and inside these by the offsets; its fee is W ≤ target. The *evaluation job* of a base reads its row word, its offsets, its exterior chunks and the cable bits of its arcs, and outputs the product over its lanes of the signs of its gates (a scan as in 2.3).

(i) If Run(origin, indexed stage; n) with n < p, there are tasks t (ArithmeticTensorProductFormulaPartIV §9.1) with g(υ₀, x) (10·r·E)-close to t(x) at every exterior x.

Route. From the run's draft v, sound on [0, n) at qual(n):
- keys for the evaluation jobs, reserved in the slot n, and with v's need (1.2) one dictionary meeting both;
- for each seed of v an *order*: the exponent (v's tape fee) + (claimed total width) − vol + exponent, v's filter, and v's jobs followed by one evaluation job per base;
- the map from seeds to orders has (E/H)·2^(2·10⁹·dp) gates, and these orders become tasks, whose value is the sum over seeds and scratches of the orders' contributions;
- the quota holds where a contribution is nonzero: v's jobs use a page at most n·rent times, the evaluation jobs at most (T² − T²/r^1000) + T²/r^1500, and n·rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000;
- partitioning the scratches by v's tape and reading the payload (1.1(i)) turns the contributions into Σ_j pay;
- then v's clause 11, with 10·r·E ≤ qual(n).

*Needs:* §§1.1–1.3, 2.3, 3.4, 3.5, 10.1 and 10.2; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §2.1; ArithmeticTensorProductFormulaPartIV §3.3; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartIV §9.1.

Locators: OAI26lib Pr/Package.lean (payload), Pr/Ribbon.lean (the tape of a family of widths), Pr/Bench.lean, Pr/Assembly.lean (the gates of the evaluation jobs), Pr/Meter.lean (the evaluation job), Pr/Evaluate.lean (reserved keys), Pr/Order.lean (tasks), Pr/Finale.lean (order_gates, tasks), Pr/Finale.lean read in full, the others by statement; proved in the library.

*Status:* T2.

**Checks.**
- *The quota.* rent = T²/p⁵ and n < p give n·rent ≤ T²/p⁴, and r^1000·(p^(−4) + r^(−1500) + r^(−1100)) ≤ 1 because p = 2^(M·S) is far above r^1000 = 2^(1000·R).
- *The precision.* qual(n) = 32·r·E − n ≥ 31·r·E ≥ 10·r·E for n < p ≤ r·E.

### 10.4 Feedback at one scale

(i) Compressed(c) (9.1) and Deploy(c) (ArithmeticTensorProductFormulaPartIV §9.4) give Feedback(c) (ArithmeticTensorProductFormulaPartIV §6.4), with the worker of Deploy(c) and the unlaning υ₀ of 3.5.

Route. Compressed gives (f, s, w, n) with n + 2 ≤ p for each prepared network. A placement (10.1) of the bases B of f at start fl(n) exists: one scratch cell per base at depths in [fl(n), fl(n) + strip), injectively (Mathlib `Function.Embedding.nonempty_of_card_le`), which needs fl(n) + strip ≤ n_sc = T²/r^2000, the scratch depth of ArithmeticTensorProductFormulaPartIV §6.1, and #B ≤ #pages·strip. By hand: fl(n) + strip = (n + 1)·T²/p^13 ≤ T²/p^12 ≤ T²/r^2000, as n + 1 < p and 2000·R ≤ 12·M·S; and #B ≤ progress·(E·s^400/H) (3.1) ≤ p·s^400·E/H ≤ 2·k·p^7·E/H = #pages·strip, as #pages = 2·k·(P/q/T), E = T·P, q = H/p^20 and s^400 ≤ p, all powers of two. Then 10.2 and 1.4 give a run on n + 1 slots to the indexed stage; 10.3 gives tasks t; Deploy(c) gives one taggable worker and, for t, a plan with t(x) = plan(worker, x) exactly.

*Needs:* §§1.4, 3.1, 3.5, 9.1, 10.1, 10.2 and 10.3; ArithmeticTensorProductFormulaPartIV §1.1; ArithmeticTensorProductFormulaPartIV §6.1; ArithmeticTensorProductFormulaPartIV §6.2; ArithmeticTensorProductFormulaPartIV §6.3; ArithmeticTensorProductFormulaPartIV §6.4; ArithmeticTensorProductFormulaPartIV §9.4; Mathlib `Function.Embedding.nonempty_of_card_le`.

Locators: OAI26lib Pr/Finale.lean (feedback), Pr/Stock.lean (place), read in full; proved in the library.

*Status:* T1 given 10.2 and 10.3.

### 10.5 The press at one scale: feedback

(i) At every scale c, Armed(c) and Deploy(c) give Feedback(c). Hence, as Deploy(c) holds at every scale (ArithmeticTensorProductFormulaPartIV §9.4), Armed(c) gives Feedback(c).

Route. 9.3 and 10.4.

*Needs:* §§9.3 and 10.4; ArithmeticTensorProductFormulaPartIV §9.4.

Locators: the per-scale steps of OAI26lib Pr/Iteration.lean (compressed) and Pr/Finale.lean (feedback).

*Status:* T1 given 9.3 and 10.4; written here, not a library declaration.

### Examples

The quota and the precision of the last pass (10.3).

### Dependencies

10.1 needs 3.4. 10.2 needs 1.3, 2.4, 3.4 and 10.1. 10.3 needs 1.1–1.3, 2.3, 3.4, 3.5, 10.1, 10.2 and ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §2.1, ArithmeticTensorProductFormulaPartIV §3.3, ArithmeticTensorProductFormulaPartIV §6.3 and ArithmeticTensorProductFormulaPartIV §9.1. 10.4 needs 1.4, 3.1, 3.5, 9.1, 10.1, 10.2, 10.3, ArithmeticTensorProductFormulaPartIV §1.1, ArithmeticTensorProductFormulaPartIV §6.1, ArithmeticTensorProductFormulaPartIV §6.2, ArithmeticTensorProductFormulaPartIV §6.3, ArithmeticTensorProductFormulaPartIV §6.4 and ArithmeticTensorProductFormulaPartIV §9.4. 10.5 needs 9.3, 10.4 and ArithmeticTensorProductFormulaPartIV §9.4.

## Layer 11: the instance of the feedback class

### 11.1 The library's form

(i) Assume the strategy class (ArithmeticTensorProductFormulaPartVI §3.8), the stamp class (ArithmeticTensorProductFormulaPartIV §10.3) and the deployment class (ArithmeticTensorProductFormulaPartIV §9.4). For every k ≥ 1 such that ℝ^(k+1) carries no flat over ℚ (9.4), Feedback holds at all large scales of dimension k. This is the feedback class (ArithmeticTensorProductFormulaPartIV §8.1).

Route. 9.4 and Large_k(Deploy) combine (ArithmeticTensorProductFormulaPartIV §1.2(i)), and 10.4 at each scale gives Feedback.

*Needs:* §§9.4 and 10.4; ArithmeticTensorProductFormulaPartIV §1.2(i); ArithmeticTensorProductFormulaPartIV §8.1; ArithmeticTensorProductFormulaPartIV §9.4; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §3.8.

Locators: OAI26lib Pr/FeedbackAPI.lean (FeedbackAPI), Pr/Result.lean (its instance from the strategy, stamp and deployment classes), read in full; proved in the library.

*Status:* the route is T1 given 9.4, 10.4 and the classes; the whole is T2, as 3.5, Layers 4–8, 10.2–10.3 and ArithmeticTensorProductFormulaPartIV Layers 9 and 10 are.

**Checks.**
- *The bound k ≥ 1.* The library's instance does not use it; and at k = 0 the conclusion holds anyway, since no scale has dimension 0 (ArithmeticTensorProductFormulaPartIV §1.2, its Checks).

### 11.2 The form under meshes

(i) Assume (M) of ArithmeticTensorProductFormulaPartVI §7.1: for every r ≥ 1 there is a mesh for the wire pseudometrics of dual-test prices over ℚ, that is a 𝒞-mesh of ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞 = 𝒞_ℚ, whose number of points is at least max(2, d)^r, d its number of directions. Such a mesh consists of connected involutions of a nonempty finite set with a point at mean distance at most 3 from all points for every member whose steps have length at most 1. With its points numbered from 1 on, such a mesh is a mesh in the sense of ArithmeticTensorProductFormulaPartV, the family's part on classes of pseudometrics that exclude a cube, taken for that class. Assume the stamp class and the deployment class. Then for every k ≥ 0, Feedback holds at all large scales of dimension k.

Route. The same as 11.1 with 9.5 in place of 9.4, the strategies coming from ArithmeticTensorProductFormulaPartVI §7.4; for k = 0 no scale has dimension 0.

*Needs:* §§9.5 and 10.4; ArithmeticTensorProductFormulaPartIV §1.2(i); ArithmeticTensorProductFormulaPartIV §9.4; ArithmeticTensorProductFormulaPartIV §10.3; ArithmeticTensorProductFormulaPartVI §6.1; ArithmeticTensorProductFormulaPartVI §7.1; ArithmeticTensorProductFormulaPartVI §7.4.

Locators: the route of OAI26lib Pr/Result.lean, with the strategies of Pr/Geo/Strategy.lean taken from (M).

*Status:* the route is T1 given 9.5, 10.4 and the classes; written here, not a library declaration.

### 11.3 What each form gives

ArithmeticTensorProductFormulaPartIX §2.2(c) states that every ℝ^n carries a flat over ℚ (proved in the collection's Lean development, the class API of Spec.lean with its term api in Proof.lean; T2 there). Given that statement, the hypothesis of 11.1 fails for every k: 11.1 then holds vacuously, and its one use is as a step of the proof by contradiction of ArithmeticTensorProductFormulaPartIX §2.1(a), the induction step on the dimension (that part's §2.2, its Remark (i)).

11.2 has no flat among its hypotheses, and the stamp and deployment classes take no hypothesis on flats (ArithmeticTensorProductFormulaPartIV Layers 9 and 10; deployment holds at every scale): it is the form in which the press is stated without the failure of a flat. The meshes of ArithmeticTensorProductFormulaPartV give (M) only where a flat fails: ArithmeticTensorProductFormulaPartV §6.4(e) gives the meshes for a class of pseudometrics that excludes a cube, and by ArithmeticTensorProductFormulaPartV §§1.3(vi) and 2.3(e) the class of the wire pseudometrics of prices excludes the n-cube exactly when ℝ^n has no flat over ℚ; the library's mesh class (Euc/Mesh.lean, MeshAPI; its instance in Euc/MeshProof.lean) is that statement when some ℝ^n has no flat. So, given ArithmeticTensorProductFormulaPartIX §2.2(c), neither that class nor any class containing it excludes a cube, and ArithmeticTensorProductFormulaPartV §6.4(e) gives no mesh for it (ArithmeticTensorProductFormulaPartVI §7.4, its Remark on the hypothesis (M)). Whether (M) holds for the prices is not decided in this roadmap: 11.2 is not shown here to have a true hypothesis.

The term of 11.1 and its inputs, each where the library uses it:
- *The term:* Pr/Result.lean, an instance from the strategy, stamp and deployment classes; its bound 1 ≤ k is unused, and the failure of a flat goes to the compression of Pr/Iteration.lean.
- *The strategy class:* its instance is Pr/Geo/Strategy.lean (Technique), from the law class and the mesh class (ArithmeticTensorProductFormulaPartVI §7.4; meshes, ArithmeticTensorProductFormulaPartVI §6.1; the instance of the mesh class in Euc/MeshProof.lean). It is used in Pr/Tune.lean (armed) at n = k + 1, the one use of the failure of a flat, which reaches the meshes in the lemma on batches of Pr/Geo/Strategy.lean.
- *The stamp class:* ArithmeticTensorProductFormulaPartIV Layer 10, instance in Stamp.lean. It is used in Pr/Tune.lean (armed) for the rates and for the taxes at r^10000 and r^30000, and through the fitting offers in Pr/Step.lean (4.3).
- *The deployment class:* ArithmeticTensorProductFormulaPartIV Layer 9, instance in Deploy/Result.lean (deployAPI, at every scale). It is used in Pr/Result.lean and Pr/Finale.lean.
- *The law class* (Transcendence/Schanuel/TensorPrice/Basic.lean; its term T/Exact/Laws.lean, the subject of the class (L) of ArithmeticTensorProductFormulaPartIX §2.1): a hypothesis of the instances of the strategy and mesh classes, installed by its term inside the instance of the stamp class. The press uses wire laws, insertion and compactness (ArithmeticTensorPricesPartII §8.4(a) and (c); ArithmeticTensorProductFormulaPartVI Layers 5 and 6).
- *Circuits, sorting and tasks* (ArithmeticTensorProductFormulaPartIV Layers 3, 4 and 9): batched lookups in Pr/Maps.lean, Path, Design, Builder, Send and Assembly; prefix sums (Deploy/Scan.lean, used in Pr/Prefix.lean) and codes padded to a fixed number of bits, decoded in 2^24·(1 + bits) gates (Deploy/Code.lean, used in Pr/Order.lean). These two files are named, not stated, in ArithmeticTensorProductFormulaPartIV Layer 9, and are used here only inside the outlines of 10.2 and 10.3.

The hypothesis on flats occurs in the press outside its geometric half only in the statements of Pr/FeedbackAPI.lean, Pr/Technique.lean (the strategy class), Pr/Tune.lean (armed) and Pr/Iteration.lean (compressed), and is passed on in Pr/Result.lean, Pr/Iteration.lean and Pr/Tune.lean.

*Needs:* §§11.1 and 11.2.

*Status:* remark.

### Examples

The case k = 0 (11.1, 11.2).

### Dependencies

11.1 needs 9.4, 10.4, ArithmeticTensorProductFormulaPartIV §1.2(i), ArithmeticTensorProductFormulaPartIV §8.1, ArithmeticTensorProductFormulaPartIV §9.4 and ArithmeticTensorProductFormulaPartIV §10.3, and ArithmeticTensorProductFormulaPartVI §3.8. 11.2 needs 9.5, 10.4, ArithmeticTensorProductFormulaPartIV §1.2(i), ArithmeticTensorProductFormulaPartIV §9.4 and ArithmeticTensorProductFormulaPartIV §10.3, ArithmeticTensorProductFormulaPartVI §6.1, ArithmeticTensorProductFormulaPartVI §7.1 and ArithmeticTensorProductFormulaPartVI §7.4. 11.3 needs 11.1 and 11.2.

## Layer 12: what the manuscripts state

### 12.1 Compression in the manuscripts

- ATG Lemma 10.1 (Compression to prescribed precision, p. 39) assumes a modular k-flat and no modular (k + 1)-flat. It replaces a replicated network, cut into graph blocks inside an exterior signed sum, by networks of tasks over valid settings, with an error that is an integer multiple of 2^z plus a number of size at most 2^(−z), after N ≤ a·log h rounds that halve the load bound from X₀ = C_S·S to X*.
- ATG Section 9.2 and its Lemma 9.2 (Substitution at a prescribed exponent, p. 37) discard the terms outside an exponent window.
- ATG Section 10.6 (Dividing the computation into bounded tasks, p. 47) checks the announced reports by tasks.
- ATG Section 15.3 (Compressing the accelerated contraction, p. 71) applies Lemma 10.1 to one main graph and obtains its display (15.2) (p. 72): F(u) − Ẑ(u) lies in 2^(20E)·ℤ + [−2^(−19E), 2^(−19E)], with the manuscript's own E. Its Section 15.4 (p. 72) executes the plan on the original factors.
- OAI26 Lemma 13.3 (Compressor descriptors, pp. 68–69) builds the records of its Theorem 13.1 (Iterated compression, p. 63) by a nondeterministic random-access procedure.

Locators: ATG Section 9.1 (pp. 35–36), Section 9.2 and Lemma 9.2 (p. 37), Section 10.1 (p. 38), Lemma 10.1 (p. 39), Section 10.6 (p. 47), Section 10.7 (p. 50), Lemma 11.1 (p. 51), Section 15.3 (p. 71), display (15.2) and Section 15.4 (p. 72); OAI26 Theorem 13.1 (p. 63) and Lemma 13.3 (pp. 68–69).

*Needs:* nothing beyond the manuscripts.

*Status:* the manuscripts state.

### 12.2 How the press differs

The differences of shrink, refresh and the mixer are recorded in ArithmeticTensorProductFormulaPartVI Layer 8. The others:
1. *Parameters.* The press has one tower of parameters with a slow r in every error (ArithmeticTensorProductFormulaPartIV Layer 1); the manuscript has h, V = 2^h, T = 2^((log h)^4), H = h^K and P = V/h^A (ATG Section 9.1).
2. *Rounds.* The press runs one prepared network through 501·S cycles, from the limit target·2^(501·S) down to target, with three slots per layer (9.2); the manuscript has graph blocks with exterior linear maps and N ≤ a·log h rounds.
3. *Cut-offs.* The press has stamps with balance certificates and one cut per layer (6.1); the manuscript has wire templates with the cut-offs of its Lemma 9.2.
4. *Jobs.* Jobs are branching programs on bits, run from query trees, that verify the marks of local laps (Layer 2); there is no trace, no sorting of memory accesses, and no size bound on the dictionary. The manuscript's tasks are bounded-step random-access computations on words of O(log h) bits with a common dictionary of V^o(1) bits (ATG Section 10.1), whose runs it verifies by sorting records of memory accesses (ATG Sections 9.1 and 10.7).
5. *Verification.* The press has three reports (summary, invoice, returns), the audit clause and legality (8.1, 8.2); the manuscript has reports ξ, τ_i and the unique extension of each surviving assignment (ATG Section 10.6).
6. *Uses.* The counterpart of the compression lemma is used once, for feedback (Layer 10); the manuscript uses its Lemma 10.1 twice, in its Lemma 11.1 and in its Section 15.3.
7. *Precision.* The press has precision aim = 64·r·E per layer, qual(n) cumulatively and 10·r·E at the end (1.3, 10.3); the manuscript has 2^(±z) with h ≤ z ≤ c_z·X* and its display (15.2).
8. *Deployment.* Deployment turns tasks into one plan exactly (ArithmeticTensorProductFormulaPartIV Layer 9); the manuscript has a side computation checked by a trace and the balancing of its Section 15.4.
9. *Descriptors.* The press has public circuits with gate budgets and private files checked by jobs (Layers 3 and 8); OAI26 has a random-access procedure for descriptors (its Lemma 13.3).

*Needs:* §§1.3, 2.4, 6.1, 8.1, 8.2, 9.2 and 10.3.

Locators: as in 12.1.

*Status:* the comparisons are written here from the manuscripts and the library.

### Examples

None beyond the comparisons.

### Dependencies

12.1 needs nothing beyond the manuscripts. 12.2 needs 1.3, 2.4, 6.1, 8.1, 8.2, 9.2 and 10.3.

## Downstream consumers

- ArithmeticTensorProductFormulaPartIX consumes 11.1: its induction on the dimension (ArithmeticTensorProductFormulaPartIX §2.1) takes the feedback class there, and so do its flats over ℚ in every dimension and its arithmetic statements without hypothesis.
- Through ArithmeticTensorProductFormulaPartIX, the end goals of the family named in the Summary.

## Scope and ownership

This roadmap owns:
- the protocol calculus: tapes, slots and reserved properties, stages, drafts, the eleven clauses of soundness, Advance and Run, with Advance ⇒ Run and composition, for all stages at every scale (Layer 1);
- query trees on inboxes and reading in a time bound, processors from trees, scans, reports, marks, claims and validators (Layer 2);
- formats, gates, rows and their evaluation, lines, letters and socket data, headers, stocks, files, validity and the stage of a stock, the bound for far exponents, and the seed (Layer 3);
- tiles, tickets, sheets, panels and honest sellers from offers (Layer 4); packed rows, exchanges, cells, raw rows, piles and signed-digit rows (Layer 5); the auction and its cut (Layer 6);
- turns, protocols of a turn, the survey, the vote among mixers and the design (Layer 7); the draft of a layer with its three reports and two files, the one-layer theorem and one step of a strategy (Layer 8);
- rates, complexity, tuned and armed scales, the iteration and the property Compressed (Layer 9); the indexed stage, the last pass, tasks from a run and feedback at one scale (Layer 10);
- the instance of the feedback class in the library's form and under meshes, with the press at one scale (9.3, 10.5) (Layer 11); the comparison with the manuscripts (Layer 12).

The feedback class is stated in ArithmeticTensorProductFormulaPartIV §8.1, whose status names this roadmap as the place of its proof; 11.1 is that proof, the instance of the class. The press theorem under meshes, 11.2, has its one owner here. ArithmeticTensorProductFormulaPartVI owns the hypothesis (M) (its §7.1) and the strategies from meshes (its §7.4), and leaves the conclusion under (M) to this roadmap, which proves it in Layers 9–11 from those two sections.

Left to other roadmaps, by section, and not restated here:
- ArithmeticTensorProductFormulaPartIV Layers 1–4, 6 and 8–10: scales and largeness, closeness and balance certificates, encodings, Gates and the cost rules, sorting and batched lookup, pages, exteriors, scratches, workers, plans, prepared networks, unlanings and the property Feedback, the four classes of the induction, processors, dictionaries, jobs, tasks, the property Deploy and the deployment class, stamp markets, requests, quotes, keys, forms, Offers and the stamp class.
- ArithmeticTensorProductFormulaPartVI §§1.1–1.5, 2.3, 2.5–2.7, 3.1–3.8, 6.1, 7.1 and 7.4: packets and heads; meshes for a pseudometric family; the hypothesis (M); frames, fabrics and potentials; markets, shapes, layouts, patterns and their validity, stencils and moves; quotes, fees, kept widths, the best mode, piles, outcomes, soundness, strategies and the strategy class; strategies from meshes; the deck of mixers, banks and repacking.
- ArithmeticTensorProductFormulaPartV: classes of pseudometrics that exclude a cube, the meshes of such a class and their existence (its §§6.1 and 6.4(e)), and the exclusion of the n-cube by the class of prices exactly when ℝ^n has no flat over ℚ (its §§1.3(vi) and 2.3(e)), named in 11.2 and in the remark 11.3; 11.2 takes its meshes from ArithmeticTensorProductFormulaPartVI §6.1, which states the notion for every pseudometric family, and (M) from its §7.1. ArithmeticTensorProductFormulaPartIII §2.1: flats.
- ArithmeticTensorPricesPartII §8.4: dual-test prices, their wire pseudometric, laws, compactness and insertion.
- BooleanCircuitsAndBitArithmetic §4.4: signed digits.
- DecisionTreeComplexity §1.1: decision trees on n Boolean variables and their depth.
- Already in the libraries: finite sums and products, expansion of a product of sums, extension of functions along injections, choice, the ceiling logarithm and signs (From Mathlib, below); Boolean decision trees with their output and depth, and comparison trees with their value, cost and grafting laws (From Tau Ceti, below).

Decision trees with values in any set, their cost on an input, grafting, the count of subtrees at bounded depth and the run of a tree through a coded pool are general objects, and their owner is DecisionTreeComplexity, in its §1.5 (Exact supplier contracts, below), which serves every roadmap that runs query algorithms on bits; this roadmap uses them and does not restate them. The size of decision trees, which DecisionTreeComplexity leaves out, stays out: the count concerns the subtrees of one given tree and defines no measure of a function. A comparison tree of ComparisonSortingAndSelection is such a tree over the pairs (i, j) of items, run on the input whose bit at (i, j) says whether item i is smaller than item j; its value, its cost and its grafting are those of DecisionTreeComplexity §1.5 at that input, and the Tau Ceti declarations of comparison trees are the case of DecisionTreeComplexity §1.5(a) that the library has (From Tau Ceti, below). That roadmap's statements concern those inputs only, and none of them is restated here. On the variables Fin n × Fin n the correspondence is one to one on trees, and what differs is the inputs: an input of {0,1}^(Fin n × Fin n) that comes from no order of the items, such as one whose bits at (0, 1) and at (1, 0) are both 1 (n ≥ 2), is an input of the trees of DecisionTreeComplexity §1.5 and of no comparison tree; and a tree over other variables, such as the bits of an inbox, is no comparison tree.

## Exact supplier contracts

### From Mathlib

- `Finset.sum`, `Finset.prod` and `Finset.prod_univ_sum` (a product of sums is the sum over choices of products), for the evaluation of rows and their digits (3.2, 5.2).
- `Fintype.sum_prod_type` and `Fintype.prod_sum_type`, for the sums over pairs of seeds and secrets and the products over concatenated jobs (1.4).
- `Function.extend`, `Function.Injective.extend_apply` and `Function.Embedding.nonempty_of_card_le`, for the slots of keys and dedicated keys (1.2), and the last for the placement of 10.4.
- `Classical.choice`, for the fixed choices among least banks and of digit families (5.2, 7.3).
- `Nat.clog`, the ceiling logarithm, with `Nat.clog 2 0 = 0` (1.2, 1.4).
- `Nat.card_fun`, the number of functions between finite types (1.1).
- `SignType`, the outputs −1, 0, 1 of processors and gates (Layer 2).

### From Tau Ceti

- `TauCeti.DecisionTree`, `TauCeti.DecisionTree.eval` and `TauCeti.DecisionTree.depth` (TauCeti/Combinatorics/DecisionTree/Basic.lean): decision trees on the variables Fin n with outputs in Bool, their output and their depth. They are the case of DecisionTreeComplexity §1.5 with V = Fin n and α = Bool.
- `TauCeti.CompTree`, `TauCeti.CompTree.eval`, `TauCeti.CompTree.cost`, `TauCeti.CompTree.bind`, `TauCeti.CompTree.eval_bind` and `TauCeti.CompTree.cost_bind` (TauCeti/Combinatorics/ComparisonTree/Basic.lean): comparison trees on n items with values in α, which follow the left subtree of a node (i, j) when x i < x j and the right one otherwise, their value and cost at x : Fin n → β for a linear order β, and grafting at the leaves, which composes the values and adds the costs. Sending a node (i, j) with subtrees l, r to the node of DecisionTreeComplexity §1.5 that queries (i, j) with t₀ = r and t₁ = l makes such a tree the case V = Fin n × Fin n of DecisionTreeComplexity §1.5, run on the input (i, j) ↦ [x i < x j]; the two grafting laws are then DecisionTreeComplexity §1.5(a) at that input.

### From TauCetiRoadmap.DecisionTreeComplexity

- §1.1: decision trees on n Boolean variables and their depth.
- §1.5, *Decision trees with values in any set*, the last section of DecisionTreeComplexity Layer 1. For a set V of variables answered by bits and any set α: decision trees over V with values in α, and their value and cost (the number of nodes on the path of an input) at every input x ∈ {0,1}^V. Used: (a) grafting trees at the leaves of a tree composes the values and adds the costs, and finite families of trees combine into one tree whose cost is the sum (2.1); (b) fewer than 2^n subtrees of a tree lie at depth below n (2.2, 2.3); (c) the run of a tree on an input reaches the leaf of the input after cost(x) steps, and an iteration through a set Q of trees, by a map that fixes the leaves of Q and sends a node of Q to its subtree at the answer whenever that subtree lies in Q, agrees with the run at every input whose path stays in Q (2.2). The trees of §1.1 are its case V = Fin n and α = Bool.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV

- §§1.1 and 1.2 with 1.2(i): scales, their numbers and relations, and Large_k, which is closed under conjunction and monotone (1.4, 2.4, 3.1, 3.3, 3.5, 7.4, 7.5, 8.3, 8.5, Layer 9, 10.3, 10.4, Layer 11).
- §2.1 with (i)–(iii), (v) and (vi): closeness ≈_z, monotone in z, summation over a finite set at the cost ⌈log₂ #I⌉, shifts by 2^i at the cost |i|, transitivity at any precision below both, and far dyadic terms (1.3, 1.4, 3.4, 8.3, 10.3).
- §2.2 with (i)–(v): balance certificates, the cut, monotonicity and transfer, products, one-term families and sums (4.1, 4.3, 6.1).
- §§3.1 and 3.3: encodings, Gates, readiness of codes and the library's cost rules (1.3, 1.4, 3.1, 8.4).
- §4.2(iv): batched lookup (7.3, 8.1).
- §§6.1–6.4: pages, exteriors and scratches, taggable workers, plans, prepared networks and their values g(υ, x), unlanings, and the property Feedback (1.1, 3.5, 10.4).
- §8.1: the feedback class (F) (11.1).
- §§9.1 and 9.4: processors, dictionaries, jobs and their page uses, rosters and tasks, the property Deploy, which holds at every scale, and the deployment class (Layers 1, 2 and 10, 11.1).
- §§10.1–10.3: stamp markets, requests, quotes, keys and loads, forms and their soundness, Offers and the stamp class (4.1–4.3, 8.5, Layers 9 and 11).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI

- §1.1: packets P_u(r) and heads H_u of 𝔽₂^k (Conventions), which enter through the scores and banks of §2.7 (7.3–7.5).
- §§1.2–1.4 with 1.3(i) and 1.3(ii): frames, fabrics, good fabrics, loads, W, the potential of a weight and mixedness; Σ_z load = 2W on a good fabric, and W is at most the potential (3.2, 3.4, 6.1, 7.4).
- §1.5: repacking along an additive bijection, which keeps goodness, W, loads and potentials (7.4).
- §§2.3 and 2.5–2.7: mixers, the short deck, dispersion, scores, banks and the mixed repacking by a least bank (7.1, 7.3–7.5).
- §§3.1–3.8: markets and shapes, layouts, plans and patterns, validity, stencils and moves, quotes, fair fees, kept widths, the best mode, piles, outcomes, sound moves, strategies and the strategy class (4.1–4.3, 5.1, 7.1, 7.2, 8.5, 9.1, 9.4).
- §6.1: 𝒞-meshes, which at 𝒞 = 𝒞_ℚ are the meshes that the hypothesis (M) asks for (11.2).
- §7.1: the hypothesis (M), that is (M_𝒞) at 𝒞 = 𝒞_ℚ (9.5, 11.2); §7.4: strategies from meshes, under (M) (9.5, 11.2).
- The quotes, fees, soundness and strategies of §§3.5–3.8 are used at 𝒞 = 𝒞_ℚ throughout (Conventions).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §2.1: flats over ℚ and the hypotheses (F_d), whose failure at d = k + 1 is the hypothesis of 9.4 and 11.1.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.4: dual-test prices over ℚ and their wire pseudometric, in the definition of a flat (9.4); its laws (a) and its compactness and insertion (c) are what the press uses of them, through ArithmeticTensorProductFormulaPartVI.

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §4.4(ii): the signed-digit strings of length m + 1 represent exactly the integers z with |z| ≤ 2^(m+1) − 1, used for m ≥ 1 with m − 1 in place of its m, so that strings of length m represent exactly |z| ≤ 2^m − 1 (5.2).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory (Lean 4 with Mathlib), 2026; files under HeckeWeil/Flats/Press, with HeckeWeil/Flats/Wire/Bus.lean, Spec.lean, Proof.lean, Stamp.lean, Deploy/Result.lean, Deploy/Scan.lean, Deploy/Code.lean, Euc/Mesh.lean and Euc/MeshProof.lean, and Transcendence/Schanuel/TensorPrice/Basic.lean and HeckeWeil/T/Exact/Laws.lean. Machine-written and not refereed; read as text.
- [ATG] OpenAI, *Arithmetic tensor geometry*, preprint, December 11, 2026 edition, repository openai/math. Not peer reviewed.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, November 24, 2026 edition, repository openai/math. Not peer reviewed.
