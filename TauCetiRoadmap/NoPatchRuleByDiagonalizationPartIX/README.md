# Roadmap: no patch rule by diagonalization, part IX: phase A and the mesoscopic separator

**Summary.** The end goals this roadmap serves are statements made given named inputs: for smooth projective schemes of dimension at most 2 over finite fields, the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1), and for abelian varieties over global function fields Ш is finite and the rank and leading-coefficient formula holds (DivisorClassesOnSurfacesOverFiniteFields); and the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule, which NoPatchRuleByDiagonalization proves given named classes and inputs and NoPatchRuleByDiagonalizationPartX assembles: modulo a prime through PlanarPricesInPositiveCharacteristic for the first two, and in the dyadic reading through ArithmeticTensorProductFormula for the others. This ninth part proves one of those inputs, that compression implies phase A, and closes two of the classes involved: graded arithmetic and, given it, the mesoscopic separator.

Fix a scale (the cube {0, 1}^L of N = 2^L processors, B(i) = 2^(iT)) and a reading φ, dyadic or modulo an integer m ≥ 2; every statement holds in both readings at once. *Phase A* says that at every scale beyond some threshold on T, every fast host on the cube is 1/4-near in φ to a soup small and fast of type A. A fast host is read as one slab; a compression replaces the slab by a kit, and one copy of it at every processor, wired across the cables, is a *loom*: its value at an input adds one weighted term for each multiset of labels that meets the loom's checks there and labels some port map with the loom's local test holding at every vertex. Its valid multisets weave in exactly one way, and a certified separator turns it into a soup with the same value.

The headline theorems:

- *Phase A.* Given the class (SR) of sparse minors, CP_φ implies PA_φ in every reading; the form given also the class (MS) of mesoscopic separators is the input (I3_φ) of NoPatchRuleByDiagonalization.
- *Graded arithmetic.* If f(n) ≥ 4096 and f(n)³ ≤ f(n + 1) for every n, and x, y are natural-valued functions at most 2^(f(n)) whose binary digits are derivable with width w and cost f(n), then the binary digits of x + y and of c·x for c ≤ 2^(f(0)), and the comparisons x < y, x ≤ y and x = y, are derivable with width w and cost f(n + 1).
- *The mesoscopic separator.* At every scale the certified separator with Q = B(10^902) and depth 10^905·T is a separator scheme for names below 2^(B(10^20)), shrink B(2·10^900) and block size B(10^950), whose labels, key and test cost B(10^100) at width B(1000).
- *The soup of a cut.* For a regular loom (each valid multiset weaves injectively on exactly one map, connected and (N·L)-sparse), a separator scheme for (M, a, K) and an injection of the labels into {0, …, M − 1}, the soup of environments of (label, letter) pairs passing both tests has the loom's value at every input in every reading, and at most K rows with any one key in each valid multiset.

NoPatchRuleByDiagonalization supplies the formats and names the classes and inputs; NoPatchRuleByDiagonalizationPartIV the costs of derivations, the slab theorem and the order of monomials; NoPatchRuleByDiagonalizationPartIII the tests of radius one and the certified separator; NoPatchRuleByDiagonalizationPartII cable assemblies over the cube; NoPatchRuleByDiagonalizationPartX takes (GA), (MS), (I3_φ) and socket charges from here.

## How to read the build

Layer 0 states the inequalities between scale quantities that the routes close with. Layer 1 holds budgets of fuel, the rules by which grades rise along a derivation, and the class (GA). Layer 2 presents the labels of the certified separator by bits and computes the grade of each of its tests; Layer 3 instantiates it at constants that grow with the scale and closes (MS). Layer 4 turns the balance of sockets into linear inequalities. Layer 5 defines regular looms and carries a regular loom to the soup of a cut. Layer 6 builds the loom of a bus on the cube and computes its value; Layer 7 proves that its valid multisets weave in exactly one way. Layer 8 writes a fast host as one slab and compares it with the loom of a compression. Layers 9 and 10 bound the costs of that loom and of its soup. Layer 11 assembles phase A.

## Conventions

- **Readings and nearness.** A reading φ, its exponent weight ω_φ, its modulus μ_φ, ε-nearness in φ, err(n) = 2^(−n) and the calculus of nearness are those of NoPatchRuleByDiagonalization §§1.1–1.2. Witness: ω_φ(−1) is 1/2 in the dyadic reading and 0 modulo 2, while μ_φ = 2 in both. Lean: `Reading`, with `Reading.weight`, `Reading.modulus` and `Reading.Near`, and `err`.
- **Scales.** Scales are those of NoPatchRuleByDiagonalization §1.3: T > 10^5000, B(i) = 2^(iT), L = B(10^6), N = 2^L, n = B(peak), D = N², with peak = 10^1000 and gap = 10^900. Processors are the words p ∈ P = {0, 1}^L, ν(p, j) is the neighbour of p across j < L, and o = (0, …, 0) is the origin; an input is x : P → {0, 1}; a pin is i ∈ {0, …, D}; cable contents are c ∈ {0, 1}^(L×n), and wirings are those of NoPatchRuleByDiagonalization §3.1. Divisions of natural numbers are floors: 3·gap/2 = 15·10^899 and gap/2 = 5·10^899 exactly. Witness: ⌈log₂(D + 1)⌉ = 2L + 1, since 2^(2L) < D + 1 ≤ 2^(2L+1). Lean: `Scale`, with `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input`, `Scale.neighbour`, `Scale.Cables` and `Scale.IsWiring`; the bits of a processor with its bit and of the argument of a host are `Scale.inputBits` and `Scale.argumentBits`.
- **Constants.** The mesoscopic constants of NoPatchRuleByDiagonalization §4.1 are M° = 2^(B(10^20)) names, the shrink a° = B(2·gap), the block size K° = B(10^950), the width w° = B(1000) and the cost k° = B(10^100); further k_L = B(10^20), Q° = B(10^902), b° = 10^905·T and t° = 4096·b°. In Layer 0, Q₉ = B(10^9), R₁₀ = B(10^10) and Z₁₂ = B(10^12).
- **The bit language.** Derivability with width w and cost k from a set A of bits on a set Σ, two's-complement digits, presentations with their length and code bits, fastness, easy maps and emissions are those of NoPatchRuleByDiagonalization §1.4; their calculus with costs is NoPatchRuleByDiagonalizationPartIV Layers 1–4. Every cost is an upper bound. {0, …, m − 1} = [m] is presented by its ⌈log₂ m⌉ binary digits (Mathlib `Nat.clog`), products and finite families by juxtaposition, and a finite set through a fixed bijection with [#Y] (NoPatchRuleByDiagonalizationPartIV §2.1); the *number* of a code is that of NoPatchRuleByDiagonalizationPartIV §3.5. The load of a vector is the number of its nonzero coordinates. Lean: `Derivable` and `IntDerivable` (each two's-complement digit by its own derivation); `Presentation`, with `Presentation.bitSet` (the presentation bits), `Presentation.Fast`, `Presentation.Easy` and `Presentation.Emits`; the binary presentation of [k] is `Presentation.fin`, juxtaposition of two presentations `Presentation.prod` and of the copies of one over a finite index set `Presentation.pi`.
- **Grades.** A *budget* (w, f) is a width w with fuels f(0), f(1), … satisfying f(n) ≥ 4096 and f(n)^32 ≤ f(n + 1) (NoPatchRuleByDiagonalization §4.1, PlanarPricesInPositiveCharacteristic §2.2(f)); a *cubic budget* asks f(n) ≥ 4096 and f(n)³ ≤ f(n + 1). Every budget is cubic. The *grade* n of a budget is the index of the fuel f(n). NoPatchRuleByDiagonalizationPartIV Layer 8 calls a monomial e·T^t·B^b·N^n a grade; that notion enters only the routes of Layer 0, where it is called a monomial. Lean: the conditions on the fuels are `IsBudget` and `IsCubicBudget`; the width is a separate natural number.
- **Maps and certificates.** Port maps on finite sets, their darts V × {0, 1, 2, 3}, partners (the involution flip), stubs, connectedness and induced maps are those of the opening of NoPatchRuleByDiagonalization Layer 2; environments and tests, partitions into connected blocks, k-sparseness and the cut size cross(κ) (the number of darts whose partner lies in another block of κ) are those of PlanarPricesInPositiveCharacteristic §2.2; cuts of shrink a and block size K for given names are those of NoPatchRuleByDiagonalization §2.3. A *separator scheme for (M, a, K)* is a finite alphabet Λ, a test on environments of pairs (name in [M], letter) and a key in [M] for each letter, such that on every port map on a finite set with injective names exactly one labelling by Λ passes, and the keys of every passing labelling form a cut of shrink a and block size K for the names (PlanarPricesInPositiveCharacteristic §2.2(e)). The word "loom" always means a loom of NoPatchRuleByDiagonalization §3.5; the grid realisations of NoPatchRuleByDiagonalizationPartIV, which the formal library also calls looms, play no role here. Lean: `PortMap`, with `PortMap.Connected`; flows as `PortMap.IsFlow`, with `wedge`, `area` and `totalArea`; `PortMap.IsDisk` and `PortMap.IsPanel`, the terminal 0 being `IsRootMark`; `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo` (k-sparseness) and `PortMap.IsCut`; environments and passing labellings as `PortMap.env` and `PortMap.Passes`; `SeparatorScheme`.
- **Values.** Soups, their validity, values S_φ and group sparsity, smallness and fastness of types A and B, hosts, wirings, pin counts, values F_φ and fast hosts are those of ArithmeticTensorPricesPartII §8.1 with the values of NoPatchRuleByDiagonalization §3.1. Sockets, their reverses, balance and realisation are those of NoPatchRuleByDiagonalization §3.3; kits on b ≥ 1 terminals over a set Δ, configurations at x ∈ {0, 1}^b with their costs and weights, cost gates Γ = (g, l, τ) with acceptance and the coefficient κ_φ, bundle values BV_Γ, slabs within a size and a width, compressions at (z, t) and the compression property CP_φ are those of its §§3.3–3.4; looms, woven labellings, weavable and valid multisets and loom values ℒ_φ(x) are those of its §3.5; PA_φ and (I3_φ) are those of its §§4.2–4.3. Lean: `Soup`, with `Soup.exponentSum`, `Soup.Valid`, `Soup.value`, `Soup.groupSparsity`, `Soup.SmallA`, `Soup.Fast` and `Soup.FastA`; `Host`, with `Host.pinCount`, `Host.value` and `Host.Fast`; `sockets`, `Balanced` and `PortMap.Realises`; the assembly condition and configurations as `Assembles` and `IsConfiguration`; local rules as `LocalRule`, with `LocalRule.Small`; kits as `Kit`, with `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost` and `Kit.weightOf`; `CostGate`, with `CostGate.Accepts` and the coefficient `CostGate.coeff`; `bundleValue`; `Slab`, with `Slab.value` and `Slab.Within`; `HasCompression` and `CompressionProperty`; looms as `Loom`, with `Loom.Weavable`, `Loom.exponentSum`, `Loom.Valid` and `Loom.value`; phase A as `PhaseA`. A kit there has no heat, which every definition of a compression forgets (NoPatchRuleByDiagonalization §3.3).
- **Multisets.** ⟦f⟧ is the multiset of the values of a function f on a finite set, and #X the number of elements of X; the facts (M1)–(M5) on such multisets are those of NoPatchRuleByDiagonalizationPartVII §0.1. [P] is 1 if P holds and 0 otherwise.
- **Classes.** (SR), (GA) and (MS) are the named statements of NoPatchRuleByDiagonalization §4.1, which are PlanarPricesInPositiveCharacteristic §2.2(b), (f) and (g). A statement "given (X)" takes the class as a hypothesis and holds as far as the class does. (GA) is proved in 1.3 and (MS), given (GA), in 3.3; the route of (SR) is NoPatchRuleByDiagonalizationPartII §4.3. Lean: `SparseMinorClass`, `GAClass` (1.1) and `MSClass` (3.3).
- **Numbering.** Section N.m of Layer N, for N = 1, …, 11, holds the statement that the other parts of this roadmap cite as Part IX §N(x), x being the m-th letter: §1(c) is 1.3, §3(c) is 3.3, §4(a) and §4(b) are 4.1 and 4.2. Four places differ: the theorem of §7 is 7.3; §10 is 10.1 and §11 is 11.1; 11.2 has no lettered form; and the budget inequalities of §§3, 5 and 8–10 form Layer 0, which their routes need first.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, and D is its folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal. It is machine-written and unrefereed, read as text and cited by file and declaration. "Proved in OAI26lib at …" says that the statement of the section has a declaration with a closed term there, one declaration for both readings, at the declarations named; where the library states the statement for budgets, the forms for cubic budgets rest on the routes written here. "Defined in OAI26lib at …", under a section that holds definitions only, names the library's declarations of them. Nothing here rests on a step that is not written here or in a cited section.
- **Routes.** "Route detail: in full" says that the route written in the section is complete from Mathlib, the cited sections and earlier sections. "Route detail: an outline" says that the statement is exact and the route names the steps of the formal library in order, each a rule of NoPatchRuleByDiagonalizationPartIV with its cost, closing with inequalities of Layer 0 named in it: the cost clauses of 9.3 and 10.1 are outlines, and every other route is in full.
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib, in the namespace of this roadmap and with the reading as a parameter, the headline theorems: graded arithmetic at every cubic budget (1.3), the class (MS) given (GA) (3.3), the value and the smallness of the soup of a cut (5.4(ii) and (iii)), and phase A given (SR) and (MS) (11.1), each section naming its declaration in a sentence "Lean: …". The class (GA) itself (1.3) and phase A given (SR) alone (11.2) follow from these in one step and are stated in this README only. The other targets are steps of the routes to these and are stated in this README only, with the API, the Checks and the budget inequalities of Layer 0. A roadmap file imports no other, so the objects of the cited roadmaps that these statements use are restated there as simple definitions, named in the bullets above; no datum is left as `sorry`, and the constants stay symbolic.

## Layer 0: Budget inequalities at a scale

Every cost route below closes with an inequality between natural numbers built from the scale. This layer states the 46 such inequalities in the forms the routes use. Each section is a theorem: the inequalities it lists hold at every scale. Fourteen of them are written in the formal library (M1–M8, A1 and A2, and F1, F2, W1 and W2 inside the cost proofs); the other 32 are goals that the library's proofs close without printing them, and their forms here are reconstructions from the steps they close.

Route, common to the five sections: replace the left side by an upper bound that is one monomial, and compare exponents. For natural numbers x ≤ y, B(x) ≤ B(y), and 2^u ≤ 2^v when u ≤ v; each remaining comparison is one between monomials e·T^t·B(b)·N^n at a scale, which the order of monomials decides (NoPatchRuleByDiagonalizationPartIV §8.1(b), with every coefficient e ≤ 10^5000 where that section asks it). The scale facts used are T > 10^5000, B(1) = 2^T ≥ T² ≥ 2T and L, N, n ≥ 1.

### 0.1 Budgets of the mesoscopic separator

Prove, at every scale:

- (M1) 4096 ≤ B(10^24).
- (M2) 2·B(2·gap) ≤ B(10^902).
- (M3) 4·B(10^902) ≤ 2^(10^905·T).
- (M4) 1025^(4096·10^905·T)·(4·B(10^902) + 1) ≤ B(10^950).
- (M5) B(10^24·32^34) ≤ B(10^100).
- (M6) 4·2^(B(10^20)) + 1 ≤ 2^(B(10^24)).
- (M7) 1024·B(10^902) ≤ 2^(B(10^24)).
- (M8) 4096·10^905·T + 1 ≤ B(10^24).

Written in OAI26lib at D/SeparatorMeso.lean (budget, meso), with the constants of D/MesoSpec.lean (Scale.mesoNames, mesoShrink, mesoSize, mesoBudget, mesoWidth).

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route: (M1) 4096 = 2^12 ≤ 2^(10^24·T). (M2) 1 + 2·10^900·T ≤ 10^902·T. (M3) 2 + 10^902·T ≤ 10^905·T. (M4) 1025 < 2^11 and 4·2^y + 1 ≤ 2^(y+3), so it suffices that (45056·10^905 + 10^902)·T + 3 ≤ 10^950·T. (M5) 10^24·32^34 ≤ 10^100. (M6) the left side is at most 2^(B(10^20) + 3), and B(10^20) + 3 ≤ B(10^24). (M7) 10 + 10^902·T ≤ T² ≤ 2^T ≤ B(10^24), as 10^902 + 10 ≤ T. (M8) 4096·10^905 + 1 ≤ T, then as in (M7).

Route detail: in full.

**Checks.**

- *The room in (M5).* 32^34 = 2^170 ≈ 1.4966·10^51, so 10^24·32^34 ≈ 1.4966·10^75. Every grade up to 50 would fit: 10^24·32^50 ≈ 1.809·10^99 ≤ 10^100, while 10^24·32^51 ≈ 5.79·10^100 does not (computed).
- *The room in (M4).* The coefficients compared differ by the factor 10^950/(45056·10^905 + 10^902) ≈ 2.22·10^40 (computed).

### 0.2 Budgets of the soup of a cut

Prove, at every scale:

- (L1) For every natural number v ≤ N·B(peak + 10^20): v + B(10^950)·N·L ≤ B(2·gap)·N·B(peak − 3·gap/2), and the right side is N·B(peak + gap/2).
- (L2) For all natural numbers c ≤ N·B(peak − 3·gap/2) and d ≤ B(1): (c + 1)(1 + d) + 2N + 2c ≤ N·B(peak − gap).

These are the goals that the bounds on the cut size and on the group sparsity in D/PhaseALoom.lean (sparse_result) leave implicit.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route: (L1) B(10^950)·N·L = N·B(10^950 + 10^6), and 10^950 + 10^6 ≤ peak + 10^20, so the left side is at most 2N·B(peak + 10^20) = N·2^(1 + (peak + 10^20)·T); and 1 + (peak + 10^20)·T ≤ (peak + gap/2)·T. The right side: 2·gap + peak − 3·gap/2 = peak + gap/2. (L2) Put C = N·B(peak − 3·gap/2), so C ≥ N ≥ 1. Then (c + 1)(1 + d) ≤ 2C·2B(1) and 2N + 2c ≤ 4C ≤ 4C·B(1), so the left side is at most 8C·B(1) = N·2^(3 + (peak − 3·gap/2 + 1)·T), and 3 ≤ (gap/2 − 1)·T.

Route detail: in full.

### 0.3 Budgets of the host

Put z = peak + 10^10. Prove, at every scale:

- (A1) 3L + 2 + L·n ≤ B(z).
- (A2) (D + 1)·2^(n·L·N) ≤ 2^(N·B(z)).
- (A3) N·B(z)·B(1) ≤ N·B(peak + 10^20).
- (A4) N·B(z) + 2 ≤ N·B(z)·B(1).
- (A5) B(peak + 10^9) ≤ B(10^1200).
- (A6) For every natural number A ≤ B(z): (A + B(10^1200) + 6)⁴ ≤ B(10^1300); and B(50) + 10 ≤ B(100).

(A1) and (A2) are written in OAI26lib at D/PhaseA.lean (arity_bound, calls); (A3)–(A6) are goals that D/PhaseA.lean (bounded, near, host_slab) leaves implicit, (A6) being two of them.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route: (A1) L·n = B(peak + 10^6), and the left side is at most 2·B(peak + 10^6). (A2) D + 1 ≤ 2^(2L+1), and 2L + 1 + N·B(peak + 10^6) ≤ N·B(z). (A3) peak + 10^10 + 1 ≤ peak + 10^20. (A4) N·B(z) ≥ 2 and B(1) ≥ 2. (A5) peak + 10^9 ≤ 10^1200. (A6) A ≤ B(z) ≤ B(10^1200) and 6 ≤ B(10^1200), so the base is at most 3·B(10^1200) and its fourth power at most 81·B(4·10^1200) ≤ B(10^1300); B(50) + 10 ≤ 2·B(50) ≤ B(100).

Route detail: in full.

### 0.4 Budgets of the loom of a small bus

Prove, at every scale, with Q₉ = B(10^9), R₁₀ = B(10^10), Z₁₂ = B(10^12), k_L = B(10^20) and w° = B(1000):

- written in the library (D/PhaseALoomHost.lean, link and fast): (F1) 2·(B(200) + 2) ≤ w°, and (F2) 2^(Q₉) ≤ 2^(k_L);
- side conditions: (S1) B(200) ≤ w°; (S2) D ≤ 2^(Q₉), which closes two goals, for a pin and for a slope times a pin; (S3) 2D ≤ 2^(Q₉); (S4) D + 2^(B(1)) ≤ 2^(Q₉); (S5) 2D + 2^(B(1)) ≤ 2^(Q₉);
- costs: (C1) 5(3L + 2) ≤ Q₉; (C2) 7L² + 12L + 7 ≤ R₁₀; (C3) Q₉ + 4(R₁₀ + 1) + 1 ≤ k_L; (C4) 2L + 2 ≤ Q₉; (C5) 3(Q₉ + 2) ≤ R₁₀; (C6) (Q₉ + 2)((Q₉ + 2)(R₁₀ + 3(Q₉ + 2)) + 3) ≤ Z₁₂; (C7) Q₉ + B(200) + 2 ≤ k_L; (C8) 1 ≤ k_L; (C9) (Q₉ + 2)(Q₉ + R₁₀ + 4) ≤ k_L; (C10) (Q₉ + 2)(Q₉ + Z₁₂ + 4) ≤ k_L.

With (S2) counted twice these are the eighteen goals of D/PhaseALoomHost.lean (narrow, preamble, link, test, exp_bound, charge_bound, fast): two written, six side conditions and ten costs, the costs reconstructed from the cost formulas of the rules that 9.3 names.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route: (S1), (F1): 2·B(200) + 4 ≤ B(201) ≤ B(1000). (S2)–(S5): each of D, 2D, D + 2^(B(1)) and 2D + 2^(B(1)) is at most 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), since D = 2^(2L) and 2^(B(1)) ≤ 2^(2L), as B(1) ≤ 2L; and 2L + 2 ≤ B(10^9). (F2): B(10^9) ≤ B(10^20). The costs: every left side is at most four times its leading monomial (15L, 7L², 4R₁₀, 2L, 3Q₉, Q₉²R₁₀, Q₉, 1, Q₉R₁₀ and Q₉Z₁₂ in turn), so (C6) is at most 4·Q₉²·R₁₀ = 2^(2 + (2·10^9 + 10^10)·T) and (C10) at most 4·Q₉·Z₁₂ = 2^(2 + (10^9 + 10^12)·T); each is below its right side by the order of monomials.

Route detail: in full.

**Checks.**

- *Least room.* The smallest margin is that of (S1) and (F1), a factor of about B(800): the bits of a record number against the width.

### 0.5 Budgets of the soup of a fast loom

Prove, at every scale, with k_L = B(10^20), k° = B(10^100) and w° = B(1000):

- written in the library (D/PhaseASpeed.lean, tiny_fast and fastA): (W1) B(1) ≤ w°, and (W2) k_L ≤ B(10^200);
- costs: (D1) 6k_L + 6k° + 31 ≤ B(10^200); (D2) 3(B(10^20) + 3) ≤ B(10^200); (D3) L + 4 ≤ k_L; (D4) B(1) + 1 ≤ k_L; (D5) 30k_L + 18k° + 119 ≤ B(10^200); (D6) k° ≤ B(10^200); (D8) 3k_L + 10 ≤ B(10^200); (D9) 2k_L + 2 ≤ B(10^200);
- the side condition (D7) B(1) ≤ k_L.

These are the eleven goals of D/PhaseASpeed.lean (row_fast, tiny_fast, fastA): two written, eight costs and one side condition, reconstructed from the cost formulas that 10.1 names.

*Needs:* NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1.

Route: the left sides of (D1), (D2), (D5), (D6), (D8) and (D9) are at most 64·B(10^100) = 2^(6 + 10^100·T) ≤ B(10^200); those of (D3), (D4) and (D7) are at most 2·B(10^6), below B(10^20); (W1) and (W2) compare B(1) with B(1000) and B(10^20) with B(10^200).

Route detail: in full.

**Checks.**

- *Least room.* The smallest margin is that of (W1), the factor B(999).

### Examples

The room of fifty grades in (M5); the factor 2.22·10^40 in (M4); the margins B(800) and B(999).

### Dependencies

Every section of this layer uses NoPatchRuleByDiagonalization §1.3 and NoPatchRuleByDiagonalizationPartIV §8.1 and nothing else.

## Layer 1: Graded arithmetic

A budget measures derivations coarsely: a fact at grade n costs at most f(n), one connective costs one grade, and the costs are checked at the leaves only. This layer proves the growth of the fuels, the rules by which grades rise, and the class (GA), for every cubic budget.

### 1.1 Budgets and the growth of their fuels

Fix a width w, fuels f(0), f(1), …, a set Σ and a set A of bits on Σ. At grade n:

- a presentation c is *recognised* when it is fast with width w and cost f(n);
- a map g : Σ → Y, Y presented by c, is *accessible* when len c ≤ f(n) and g is easy with width w and cost f(n) from A;
- a predicate on Σ is a *query* when it is derivable with width w and cost f(n) from A;
- an *amount* is x : Σ → ℕ with x ≤ 2^(f(n)) whose binary digits are derivable with width w and cost f(n) from A (PlanarPricesInPositiveCharacteristic §2.2).

These are the words of NoPatchRuleByDiagonalization §4.1. In them, say that *(GA) holds at* (w, f) when, for every set Σ and every set A of bits on Σ:

- (1) for k ≤ 2^(f(0)), the binary presentation of [k] is recognised at grade 1;
- (2) the value of a map into [k] accessible at grade n is an amount at grade n;
- (3) the sum of two amounts at grade n and the product of an amount at grade n by a constant k ≤ 2^(f(0)) are amounts at grade n + 1;
- (4) for amounts x and y at grade n, x < y, x ≤ y and x = y are queries at grade n + 1.

The class (GA) of NoPatchRuleByDiagonalization §4.1 is: (GA) holds at every budget. Lean: an amount with width w and cost k from A is `IsAmount` (at grade n the cost is f(n)); (GA) at (w, f) is `GradedArithmeticAt`, and the class (GA) is `GAClass`.

Prove, for every cubic budget (w, f) and all n, m and l:

- f(n)^j ≤ f(n + 1) for j ≤ 3, and for j ≤ 32 when (w, f) is a budget;
- 4096·f(n) ≤ f(n + 1); in particular f(n) < f(n + 1), so f is increasing;
- f(n) + f(m) + 1 ≤ f(max(n, m) + 1), and f(n) + f(m) + f(l) + 1 ≤ f(max(n, m, l) + 1);
- if k ≤ f(n) and l′ ≤ f(n)², then k·l′ ≤ f(n + 1);
- if k ≤ f(0), then k·(f(n) + 1) ≤ f(n + 1).

API, at a cubic budget: a query stays a query at the same grade when the predicate is replaced by an equivalent one; an amount at grade n is bounded by 2^(f(n)), and its two's-complement digits from the position f(n) + 1 on are 0.

Proved in OAI26lib at D/SeparatorGraded.lean (Graded.Budget, Source, Recognize, Access, Query, Amount, Budget.pow', jump, mono, base, left, right, add_two, add_three, square, repeat_cost, repeats), for budgets. The class (GA) is the class Graded.Numeric there, whose clauses range over every budget; (GA) at one budget is defined here.

*Needs:* NoPatchRuleByDiagonalization §§1.4 and 4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: as f(n) ≥ 1, f(n)^j ≤ f(n)³ ≤ f(n + 1), and for a budget f(n)^j ≤ f(n)^32 ≤ f(n + 1). As f(n) ≥ 4096, 4096·f(n) ≤ f(n)² ≤ f(n + 1), and f(n) < 4096·f(n). For the sums, with F = f(max(n, m, l)) ≥ each term: 3F + 1 ≤ 4096·F ≤ f(max + 1). k·l′ ≤ f(n)·f(n)² ≤ f(n + 1). For k ≤ f(0) ≤ f(n): k·(f(n) + 1) ≤ f(n)·f(n)², as f(n) + 1 ≤ f(n)².

Route detail: in full.

**Checks.**

- *Cubic is wider.* f(n) = 4096^(3^n) is a cubic budget, with f(n)³ = f(n + 1), and not a budget: f(0)^32 = 2^384 > 2^36 = f(1).
- *The floor 4096 is needed.* f(n) = 2^(3^n) has f(n)³ = f(n + 1), but 4096·f(0) = 8192 > 8 = f(1): the jump fails without f(0) ≥ 4096.

### 1.2 Rules of grades

Fix a cubic budget (w, f) and input bits A on Σ. Prove that what holds at grade n holds at every higher grade, and:

- *Queries.* A constant is a query at grade 0; if P is a query at n, ¬P is one at n + 1; if P and Q are queries at n and m, P ∧ Q, P ∨ Q and P → Q are queries at max(n, m) + 1; if each R_i, i in a finite set I with #I ≤ f(0), is a query at n, ∀i R_i and ∃i R_i are queries at n + 1.
- *Accessible maps.* If g and g′ are accessible at n and m, the pair (g, g′), presented by the product, is accessible at max(n, m) + 1; a component of an accessible pair and an entry of an accessible family over a finite set are accessible at the same grade; if g and g′ are accessible into one presented set at n and m, g = g′ is a query at max(n, m) + 1, and g = y₀ is a query at n + 1 for a fixed y₀; the selector "g if P, else g′", with P a query at l, is accessible at max(n, m, l) + 1.
- *Recognition.* If c and d are recognised at n and m, their product is recognised at max(n, m) + 1; a family of copies of c over a finite set I with #I ≤ f(0) is recognised at n + 1.
- *Amounts.* A constant k ≤ 2^(f(0)), in particular any k ≤ 4096, is an amount at grade 0; the selector of two amounts on a query is an amount at the maximum of the three grades + 1.
- *Given (GA) at (w, f)* (1.1): the value of a map into [k] accessible at n is an amount at n; if x and y are amounts at n and m, x + y is an amount at max(n, m) + 1 and x < y, x ≤ y, x = y are queries at max(n, m) + 1; if x is an amount at n and k ≤ 2^(f(0)), k·x is an amount at n + 1.

For the budgets of NoPatchRuleByDiagonalization §4.1, which are cubic, these are the rules of the library.

Proved in OAI26lib at D/SeparatorGraded.lean (Recognize.mono, Recognize.prod, Recognize.array, Query.const, Query.mono, Query.congr, Query.not, Query.and, Query.or, Query.imp, Query.all, Query.ex, Access.mono, Access.prod, Access.fst, Access.snd, Access.get, Access.eq, Access.eq_const, Access.ite, Amount.const, Amount.tiny, Amount.mono, Amount.ite, Access.val, Amount.scale, Amount.add, Amount.lt, Amount.le, Amount.eq), for budgets.

*Needs:* 1.1; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2 and 2.3; NoPatchRuleByDiagonalization §1.4.

Route: each rule is a rule of NoPatchRuleByDiagonalizationPartIV with its cost, bounded by 1.1, with f = f(n) and n′ = max(n, m): ∧, ∨ and → cost k + l + 1 ≤ f(n′) + f(n′) + 1 (NoPatchRuleByDiagonalizationPartIV §1.3(iii)); ¬ costs k + 1 (NoPatchRuleByDiagonalizationPartIV §1.3(ii)); ∀ and ∃ cost #I·(k + 1) ≤ f(0)·(f(n) + 1) (NoPatchRuleByDiagonalizationPartIV §1.4); the selector costs k + l + m + 1 (NoPatchRuleByDiagonalizationPartIV §1.3(iv)); g = g′ costs len c·(k + l + 2) ≤ f(n′)·(2f(n′) + 2) ≤ f(n′ + 1) and g = y₀ costs len c·(k + 2) (NoPatchRuleByDiagonalizationPartIV §1.8(a)); a product of presentations costs k + l + 1 and a family #I·(k + 1) (NoPatchRuleByDiagonalizationPartIV §2.2); a pair of easy maps is easy at the larger cost and has the summed length (NoPatchRuleByDiagonalizationPartIV §2.3); a constant amount has constant digits, of cost 0. The rules given (GA) are its clauses, at the larger grade by monotonicity.

Route detail: in full.

### 1.3 The class (GA)

With (GA) at a width and fuels defined in 1.1 (its four clauses (1)–(4)), prove: (GA) holds at every cubic budget. In particular the class (GA) holds: (GA) holds at every budget, every budget being cubic.

Proved in OAI26lib at D/SeparatorNumeric.lean (Graded.cost, Graded.Numeric.assemblyStep) for the class Graded.Numeric of D/SeparatorGraded.lean, at budgets. Lean: `gradedArithmeticAt_of_isCubicBudget` (every cubic budget); the class (GA), `GAClass`, follows from it in one step, every budget being cubic, and is stated in this README only.

*Needs:* 1.1; NoPatchRuleByDiagonalizationPartIV §§3.3 and 3.4; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: let f = f(n). (1) For k ≤ 2^(f(0)), ⌈log₂ k⌉ ≤ f(0), and the binary presentation of [k] is fast at every width with cost 3(⌈log₂ k⌉ + 3) ≤ 4096·f(0) ≤ f(1) (NoPatchRuleByDiagonalizationPartIV §3.4). (2) An accessible map into [k] has ⌈log₂ k⌉ ≤ f, so its value is below k ≤ 2^f, and the value of a map easy into [k] costs what the map costs (NoPatchRuleByDiagonalizationPartIV §3.4). (3) x + y ≤ 2^(f+1) costs (f + 3)(2f + 2), and k·x ≤ 2^(2f) costs (2f + 2)(f + 3(2f + 2)) (NoPatchRuleByDiagonalizationPartIV §3.3 for natural-valued functions, with n = f + 1 and n = 2f); f + 1 and 2f are at most f(n + 1), which bounds the new amounts. (4) x < y, x ≤ y and x = y cost (f + 3)(2f + 3), one more, and (f + 2)(2f + 2) (NoPatchRuleByDiagonalizationPartIV §3.3 with n = f). Each of these costs is a product of two factors at most 32f, and (32f)² = 1024·f² < f³ ≤ f(n + 1), as f > 1024.

Route detail: in full.

**Checks.**

- *The exponent 32 is more than the route needs.* At f = 4096 the costs are 33,587,206 (sum), 234,987,532 (scaling), 33,591,305 and 33,591,306 (< and ≤) and 33,579,012 (=), all below 1024·f² = 17,179,869,184 < f³ = 68,719,476,736 (computed); every cost of the route is below f(n)⁴, and even below f(n)³.

### Examples

The cubic budget 4096^(3^n), which is not a budget; the sequence 2^(3^n), which fails the jump; the costs of graded arithmetic at f = 4096.

### Dependencies

1.1 uses NoPatchRuleByDiagonalization §§1.4 and 4.1 and PlanarPricesInPositiveCharacteristic §2.2. 1.2 uses 1.1, NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2 and 2.3, and NoPatchRuleByDiagonalization §1.4. 1.3 uses 1.1, NoPatchRuleByDiagonalizationPartIV §§3.3 and 3.4, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 2: The separator tests in the bit language

The certified separator of NoPatchRuleByDiagonalizationPartIII is a test of radius one on labels that carry a list of keys and, for each round, a header and one row of a sum scheme per statistic. This layer presents these labels by bits and computes, connective by connective with the rules of 1.2, the grade at which each test of that roadmap is a query. No test is defined here: each is the one of the section cited.

### 2.1 Presentations of labels and environments

Fix M, t ∈ ℕ. Present, each by juxtaposition of its blocks (NoPatchRuleByDiagonalizationPartIV §2.1):

- ports by [4] and names by [M], in binary digits;
- a parent label (depth, port) ∈ [M] × [4] (NoPatchRuleByDiagonalizationPartIII §1.2);
- a sum row for (M, 4): a parent label, a subtree sum and a total, both sums in [4M + 1] (the rows of the sum scheme for (M, 4) of NoPatchRuleByDiagonalizationPartIII §2.2);
- a header (next key, volume, degree, 1024 targets) ∈ [M] × [M + 1] × [4M + 1] × [M]^1024 (NoPatchRuleByDiagonalizationPartIII §7.1);
- a round label: a header and one sum row for each of the 3074 statistics (NoPatchRuleByDiagonalizationPartIII §7.2);
- a round input (name, block name, round label) ∈ [M] × [M] × (round labels);
- a separator label for (M, t): t + 1 keys in [M] and t round labels (NoPatchRuleByDiagonalizationPartIII §7.3);
- an input (name, separator label).

The *environment presentation* of a presentation c of a set Y presents an environment over Y (PlanarPricesInPositiveCharacteristic §2.2) by the code of its own label followed, for each port, by the code of the partner's label and the two binary digits of the partner's port. A function e from Σ to environments is *informed at grade n* (of a cubic budget, with input bits A) when its own label, the label of the partner at each port and the port of the partner at each port are accessible at grade n.

Prove: the environment presentation has length len c + 4(len c + 2), and it is fast with width w and cost 5k + 24 when c is fast with width w and cost k. A map into environments is easy at cost k if and only if its own label and, at each port, the pair (partner's label, partner's port) are easy at cost k; in particular, from the bits of the environment presentation the own label and each partner's label and port are easy at cost 0.

Proved in OAI26lib at D/SeparatorFast.lean (Separator.Fast.port, Info, label, sumRow, header, round, roundInput, alphabet, input) and D/MesoSpec.lean (Codec.port, Codec.env, Codec.len_port, Codec.fast_port, Codec.easy_env_iff, Codec.Easy.self, Codec.Easy.nbr, Codec.Fast.env, Codec.len_env). Lean: the environment presentation is `Presentation.env`.

*Needs:* 1.1; NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2 and 2.3; NoPatchRuleByDiagonalization §1.4; PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3.

Route: the presentation of a port has 2 bits and is fast at 3 (NoPatchRuleByDiagonalizationPartIV §2.2, a presentation of length at most r); the product of c with it is fast at k + 4, the family of four such at 4(k + 5), and the product with c at 5k + 21 ≤ 5k + 24 (NoPatchRuleByDiagonalizationPartIV §2.2). The lengths add. Easiness into products and families is component by component (NoPatchRuleByDiagonalizationPartIV §2.3).

Route detail: in full.

**Checks.**

- *A length.* For c of length 3 the environment presentation has length 3 + 4·5 = 23.
- *Statistics.* The volume, the degree and three statistics for each of 1024 trials make 2 + 3·1024 = 3074 sum rows in a round label.

### 2.2 The grades of the separator tests

Let (w, f) be a cubic budget, A input bits on Σ and M, Q, t ∈ ℕ; *room* is the condition 1024·Q ≤ 2^(f(0)). Prove:

- (i) If 4M + 1 ≤ 2^(f(0)) and t + 1 ≤ f(0), the presentation of the separator labels for (M, t) is recognised at grade 8.
- (ii) The parent test (NoPatchRuleByDiagonalizationPartIII §1.2) at an environment of parent labels informed at 14, with a root bit that is a query at 14, is a query at 23.
- (iii) The sum check (NoPatchRuleByDiagonalizationPartIII §2.1) of the sum scheme for (M, 4) at an environment of sum rows informed at 14, with a root bit that is a query at 14 and a weight that is an amount at 24, is a query at 28.
- (iv) For an environment of pairs (block name, label) informed at 12, the masked environment (NoPatchRuleByDiagonalizationPartIII §6.1) is informed at 14.
- (v) Given room, the load Q·degree + volume of a header accessible at 12 is an amount at 14.
- (vi) Given room, for block names i, j and headers h, h′ accessible at 12 and a statistic s other than the volume, "the pair (i, h), (j, h′) counts for s" (NoPatchRuleByDiagonalizationPartIII §7.1) is a query at 19.
- (vii) Given room, the weight of a statistic (NoPatchRuleByDiagonalizationPartIII §7.1) at an environment of pairs (block name, header) informed at 12 is an amount at 24.
- (viii) For i, x accessible into [M] at 12, amounts d, β, μ at 12 and a trial k < 1024, Hit₁₀₂₄(i, k, d, x, β, μ) (NoPatchRuleByDiagonalizationPartIII §5.1) is a query at 18.
- (ix) Given room, the check of (i, h, z) (NoPatchRuleByDiagonalizationPartIII §7.1), for i and h accessible at 12 and every z(s) an amount at 12, is a query at 24.
- (x) Given room, the round test (NoPatchRuleByDiagonalizationPartIII §7.2) at an environment of round inputs informed at 11 is a query at 31.
- (xi) Given room and t ≤ f(0), the separator test for Q (NoPatchRuleByDiagonalizationPartIII §7.3) at an environment of inputs for (M, t) informed at 9 is a query at 34.

In particular, given (GA), (i)–(xi) hold at every budget of NoPatchRuleByDiagonalization §4.1, every budget being cubic; 1.3 supplies the hypothesis.

Proved in OAI26lib at D/SeparatorFast.lean (ports, trials, stats, four, recognize, add4, port_const, parentTest, sumTest, mask, load, counts, weight, hit, check, roundTest, test), for budgets given the class Graded.Numeric.

*Needs:* 1.2, 1.3, 2.1; NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3.

Route: each clause is its definition in the cited section built connective by connective with the rules of 1.2 and 1.3; f(0) ≥ 4096 bounds the 4 ports, the 1024 trials and the 3074 statistics over which ∀ and ∃ range, and room bounds the constants Q and 1024·Q of the amounts. The grades, computed by max and + 1:

- (ii) depth ≤ each partner's depth + 1 (the partner's depth + 1 at 15, the comparison at 16, ∀ ports 17); root ⇒ depth 0 and port 0 (17); "port = i ⇒ depth = depth_i + 1" for all i (18); the least such port (18); the non-root clause (20), with the root clause (21) and the first (22), raised to 23.
- (iii) read_i, the selector of the partner's subtree sum on "the partner's depth ≠ 0 and its port points here" (the condition at 17): 18; the sum of the four reads (21), plus the weight (25), equal to the subtree sum (26); root ⇒ total = subtree sum (16); the totals agree with every partner (16); with (ii): 28.
- (iv) at each port, the selector on "same block name" (13) between (partner's label, partner's port) and (own label, this port): 14.
- (v) Q·degree (13) plus the volume: 14.
- (vi) less_k: j < θ_k (13); mass_k: j = θ_k (13); eligible_k: j = θ_k, and load(h) < load(h′) or the loads are equal and j < i (17), and the next key of h′ is j: 19.
- (vii) the volume: the constant 1; another statistic: the sum over the four ports of the selector of 1 on "another block name, and the pair counts" (20, the selector 21, the sum 24).
- (viii) k·d (13); 1024·β ≤ k·d (14) and k·d < 1024·(β + μ) (15), together 16; d = 0 (13); (d = 0 ⇒ x = i) and (d ≠ 0 ⇒ the interval): 18.
- (ix) the 1024 Hits (19); ok_k: load(h) < 1024·Q·z(eligible_k) (15); the centre: no ok_k and next key = i (18); the first: some k with ok_k, next key = θ_k and k ≤ l for every l with ok_l (20); either (21); with the volume and degree equations: 24.
- (x) the headers and the rows of each statistic accessible at 12; equal headers across partners in one block (15); the root bit "name = block name" (12); for all statistics, (iii) on the masked rows (iv) with the weight (vii) (29); (ix) on the totals (24): 31.
- (xi) each round's round inputs informed at 11; for all i < t, (x) and "key i + 1 = next key of round label i" (33); key 0 = name (10): 34.
- (i) names, volumes, degrees, totals and ports recognised at grade 1 by (GA)(1); sum rows at 3, headers at 5, round labels at 6, labels at 8.

Route detail: in full.

**Checks.**

- *Slack.* The only slack is in (ii), where 22 is reached and 23 is stated; every other grade is reached exactly.

### Examples

The environment presentation of a code of length 3; the 3074 statistics; the ledger of grades of the eleven tests.

### Dependencies

2.1 uses 1.1, NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2 and 2.3, NoPatchRuleByDiagonalization §1.4, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3. 2.2 uses 1.2, 1.3, 2.1 and NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3.

## Layer 3: The mesoscopic separator

At grade 34 the separator test is a query, so a budget whose fuel at 34 stays below the cost k° makes the certified separator cheap. This layer states that lemma, the budget of the mesoscopic scale, and the class (MS).

### 3.1 The cheap separator

Let (w, f) be a cubic budget and M, Q, t ∈ ℕ with 4M + 1 ≤ 2^(f(0)), 1024·Q ≤ 2^(f(0)), t + 1 ≤ f(0) and k ≥ f(34). Prove: the presentation of the separator labels for (M, t) of 2.1 is fast with width w and cost k; the key κ_t (NoPatchRuleByDiagonalizationPartIII §7.3) is easy with width w and cost k from the bits of the label; and the separator test for Q is derivable with width w and cost k from the bits of the environment presentation of the inputs (name, label). In particular, given (GA), this holds at every budget; 1.3 supplies the hypothesis.

Proved in OAI26lib at D/SeparatorMeso.lean (Separator.Fast.cheap), for budgets given the class Graded.Numeric.

*Needs:* 1.1, 1.3, 2.1, 2.2; NoPatchRuleByDiagonalizationPartIII §7.3.

Route: by 2.2(i) the labels are recognised at grade 8, and f(8) ≤ f(34) ≤ k. The key is a block of code bits of the label, easy at cost 0. Take as input bits the bits of the environment presentation: the identity is easy at cost 0 (2.1), the names are recognised at grade 1 and the labels at 8, so the inputs (name, label) are recognised at 9 and the length bounds hold at f(9); the environment is informed at grade 9, and 2.2(xi) gives a query at grade 34.

Route detail: in full.

### 3.2 The mesoscopic budget

At a scale, let w° = B(1000) and f°(n) = B(10^24·32^n). Prove: (w°, f°) is a budget, with f°(n)^32 = f°(n + 1) and f°(0) = B(10^24).

Proved in OAI26lib at D/SeparatorMeso.lean (Separator.Fast.base, budget, fuel_low).

*Needs:* 0.1; NoPatchRuleByDiagonalization §§1.3 and 4.1.

Route: f°(n) ≥ B(10^24) ≥ 4096 by (M1), and f°(n)^32 = 2^(32·10^24·32^n·T) = f°(n + 1).

Route detail: in full.

**Checks.**

- *The witness of NoPatchRuleByDiagonalization §4.1.* f°(1) = B(32·10^24) = f°(0)^32 exactly, so the growth condition of a budget holds with equality.

### 3.3 The class (MS)

Prove: given (GA), (MS) holds. More precisely, at every scale, with Q° = B(10^902), b° = 10^905·T and t° = 4096·b°: the labels for (M°, t°), the test for Q° and the key of the certified separator of NoPatchRuleByDiagonalizationPartIII §7.3 form a separator scheme for (M°, a°, K°); the presentation of its labels of 2.1 is fast with width w° and cost k°; its key is easy from the bits of the label; and its test is derivable from the bits of the environment presentation of the inputs (name, label) of 2.1, that is, at the vertex and at the partner of each port the name in binary and the label, and the partner's port in two bits, with that width and cost. With 1.3, (MS) holds.

Proved in OAI26lib at D/SeparatorMeso.lean (Separator.Fast.Q, depth, meso, HasMeso.assemblyStep, the last taking the class Graded.Numeric), with D/MesoSpec.lean (MesoScheme, HasMeso) and D/SeparatorConstruction.lean (Separator.Label, Separator.Test, key, scheme). Lean: the class (MS) is `MSClass`, its environment presentation `Presentation.env` (2.1) of the product of the binary presentation of the names and the presentation of the letters; the theorem, given (GA), is `msClass_of_gaClass`.

*Needs:* 0.1, 1.3, 2.1, 3.1, 3.2; NoPatchRuleByDiagonalizationPartIII §7.3; NoPatchRuleByDiagonalization §4.1; PlanarPricesInPositiveCharacteristic §2.2.

Route: NoPatchRuleByDiagonalizationPartIII §7.3 makes the labels, test and key a separator scheme for (M°, a°, K°) when 2a° ≤ Q°, 4Q° ≤ 2^(b°) and 1025^(4096·b°)·(4Q° + 1) ≤ K°, which are (M2)–(M4). 3.1 at the budget of 3.2 asks 4M° + 1 ≤ 2^(f°(0)), 1024·Q° ≤ 2^(f°(0)), t° + 1 ≤ f°(0) and f°(34) ≤ k°, which are (M6), (M7), (M8) and (M5). The class (MS) of NoPatchRuleByDiagonalization §4.1 asks exactly these four properties of a separator scheme for these constants.

Route detail: in full.

**Checks.**

- *The block size.* K° = B(10^950) is far above the separator's own constant 1025^(4096·b°)·(4Q° + 1), which is about 2^(4.1·10^909·T): 4096·log₂ 1025 ≈ 40965.77 (computed). The labels carry t° + 1 keys and t° = 4096·10^905·T round labels, and the test reads them at cost f°(34) = B(10^24·32^34).

### Examples

The budget B(10^24·32^n) with equality in its growth; the certified separator at Q° = B(10^902) and depth 10^905·T, with its constant near 2^(4.1·10^909·T).

### Dependencies

3.1 uses 1.1, 1.3, 2.1, 2.2 and NoPatchRuleByDiagonalizationPartIII §7.3. 3.2 uses 0.1 and NoPatchRuleByDiagonalization §§1.3 and 4.1. 3.3 uses 0.1, 1.3, 2.1, 3.1, 3.2, NoPatchRuleByDiagonalizationPartIII §7.3, NoPatchRuleByDiagonalization §4.1 and PlanarPricesInPositiveCharacteristic §2.2.

## Layer 4: Socket charges

Records carrying sockets are balanced when reversing every socket leaves their multiset unchanged. A socket κ contributes the vector e_κ − e_κ̄; balance becomes a family of linear inequalities, which a soup can impose on its rows, and the total charge of a group of records sees only the sockets on darts that leave the group.

Throughout, X is a set of records, each record r carrying a socket s(r, j) ∈ Y × Y at each port j ∈ {0, 1, 2, 3} over a set Y of keys (NoPatchRuleByDiagonalization §3.3); κ̄ is the reverse of a socket κ, and e_κ the vector of ℤ^(Y×Y) with the single entry 1 at κ.

### 4.1 Balance as inequalities

Define the *pulse* of a socket κ as e_κ − e_κ̄, and the *socket charge* of a record r as χ_s(r) = Σ_j pulse(s(r, j)); both have finite support, and the pulse of a socket that is its own reverse is 0.

Prove: for every set Y and every finite multiset m of records, Σ_(r∈m) χ_s(r) ≤ 0 at every socket if and only if m is balanced.

API: pulse(κ̄) = −pulse(κ); at a socket κ, Σ_(r∈m) χ_s(r) is the number of sockets of m equal to κ minus the number equal to κ̄ (the sockets of m counted with multiplicity over the records and ports); the pulse of κ has load 2 if κ ≠ κ̄ and 0 otherwise.

Proved in OAI26lib at D/SocketCharge.lean (pulse, socketCharge, pulse_swap, sum_pulse, sum_socketCharge, socketCharge_le_iff), for every set of keys. Lean: the socket charge of a record read at one socket is `Loom.socketCharge`, which the soup of a cut (5.3) uses.

*Needs:* NoPatchRuleByDiagonalization §3.3; Mathlib `Multiset`, `Finsupp`.

Route: at κ the sum is the number of sockets of m equal to κ minus the number equal to κ̄; it is ≤ 0 at κ and at κ̄ if and only if the two numbers agree, and balance says that they agree for every κ.

Route detail: in full.

**Checks.**

- *A balanced record.* One record with the sockets (a, b), (b, a), (c, c), (c, c), a ≠ b, has socket charge 0 and is balanced.
- *An unbalanced one.* One record with (a, b), (a, b), (b, a), (c, c) has charge 2 − 1 = 1 > 0 at (a, b): it is not balanced, and the inequality fails exactly there.
- *All small multisets (computed).* Over three keys there are 9 sockets and 9⁴ = 6,561 records with four ports; among the 21,533,203 multisets of at most two records, the inequalities hold at every socket for exactly the 577,135 balanced ones. Of these, 453,879 are pairs of records neither of which is balanced alone, so the inequalities cannot be read record by record.

### 4.2 Emission of socket charges

Let Y be finite and presented by c, and Y × Y presented by the product presentation. Prove: if every s(·, j) is easy with width w and cost k ≥ 1 from a set A of bits into the product presentation, then χ_s is emitted with width w and cost 8k from A.

Proved in OAI26lib at D/SocketCharge.lean (emits_pulse, emits_socketCharge).

*Needs:* 4.1; NoPatchRuleByDiagonalizationPartIV §§2.3 and 4.2; NoPatchRuleByDiagonalization §1.4.

Route: a pulse is two single entries, the amount 1 at the easy destination κ and the amount −1 at the easy destination κ̄ (its components exchanged, at the same cost: NoPatchRuleByDiagonalizationPartIV §2.3), each at cost k as k ≥ 1, and their sum at cost k + k (NoPatchRuleByDiagonalizationPartIV §4.2); the four ports add, at 4·2k.

Route detail: in full.

**Checks.**

- *k ≥ 1 is needed.* A record with the constant socket (a, b), a ≠ b, at port 0 and stubs (c, c) elsewhere has its sockets easy at cost 0, and χ_s = e_(a,b) − e_(b,a) ≠ 0; at cost 8·0 = 0 only the zero vector is emitted (NoPatchRuleByDiagonalization §1.4: an emission at cost 0 has no slot), while k = 1 gives cost 8.

### 4.3 Sparsity across groups

Let G be a port map on a finite set V realising records f : V → X (NoPatchRuleByDiagonalization §3.3), and key : X → Z any map. Prove:

    Σ_z load( Σ_(v : key(f(v)) = z) χ_s(f(v)) ) ≤ 2·#{darts d : key(f(v(d))) ≠ key(f(v(flip d)))},

the sum over the keys z of the vertices (the other terms vanish). This holds for every set Y of keys; the library proves the case of finite Y and Z.

Proved in OAI26lib at D/SocketCharge.lean (load_pulse, sum_filter_post, socketCharge_sparse), for finite Y and Z.

*Needs:* 4.1; NoPatchRuleByDiagonalization §3.3; NoPatchRuleByDiagonalizationPartIV §4.6; NoPatchRuleByDiagonalizationPartVIII §0.1; Mathlib `Finsupp.support_add`.

Route: for a key z the sum is the sum, over the darts d at vertices of key z, of pulse(socket at d). If the partner of d has key z too, the socket at flip d is the reverse of the socket κ at d, so pulse(socket at flip d) = −pulse(κ), and these terms cancel in pairs; a stub's term is 0, its socket being its own reverse. What remains is the sum over the darts of key z whose partner has another key. Load is subadditive (NoPatchRuleByDiagonalizationPartIV §4.6, `Finsupp.support_add`), a pulse has load at most 2, and each crossing dart is counted for one key.

Route detail: in full.

**Checks.**

- *An edge.* Two vertices u, v labelled by distinct labels λ ≠ μ, with (u, 0) paired with (v, 0) and every other dart a stub, carrying the environment sockets ((λ, i), (partner's label, partner's port)) of NoPatchRuleByDiagonalizationPartVIII §0.1. With distinct keys, each group has one pulse of load 2 and two darts cross: 4 ≤ 4, an equality. With one key, the two pulses cancel: 0 ≤ 0.
- *All small maps (computed).* Take every port map on at most three vertices (10, 764 and 140,152 maps on one, two and three vertices), every labelling of its vertices by two labels, the records given by the environment sockets, and every map of the records that occur to three keys: 30,015,468 cases. The inequality holds in all of them, with equality in 22,473,516 (17,978,760 of them with a crossing dart) and strict inequality in 7,541,952. A strict case: u and v both labelled λ, (u, 3) paired with (v, 3), (v, 1) with (v, 2), the other darts stubs, and distinct keys; both crossing darts carry ((λ, 3), (λ, 3)), its own reverse, so the left side is 0 and the right side 4. The bound without the factor 2 fails in 20,997,816 of the cases, the edge above among them.

### Examples

The record with two equal stub sockets; the record with a repeated socket; a constant socket at cost 0; the edge between two keys.

### Dependencies

4.1 uses NoPatchRuleByDiagonalization §3.3 and Mathlib. 4.2 uses 4.1, NoPatchRuleByDiagonalizationPartIV §§2.3 and 4.2 and NoPatchRuleByDiagonalization §1.4. 4.3 uses 4.1, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalizationPartIV §4.6 and Mathlib, and its Checks use the environment sockets of NoPatchRuleByDiagonalizationPartVIII §0.1.

## Layer 5: Regular looms and the soup of a cut

The value of a loom at an input (NoPatchRuleByDiagonalization §3.5) adds one weighted term for each multiset of labels that passes the loom's checks there and labels some port map on which the loom's test holds at every vertex. When every valid multiset weaves in exactly one way, on a connected sparse map, a separator scheme can label that map, and the environments of (label, letter) pairs, charged so that a soup's validity forces balance of their sockets, form a soup with the loom's value. This layer defines regularity, proves the count of values of a connected partition, builds the soup of a cut, and proves its value and its smallness.

Fix a loom ℒ: labels R, a test on environments, marks, labels (p, β) ∈ P × {0, 1}, exponents, weights in {−1, 0, 1} and charges in ℤ^Δ, Δ finite.

### 5.1 Neat labellings and regular looms

Define: a labelling f : V → R of a port map G on a finite set V is *neat* when f is woven on G (the test holds at every vertex), f is injective, G is the only port map on V on which f is woven, G is connected and G is (N·L)-sparse. ℒ is *regular* when every multiset valid in ℒ at some input is ⟦f⟧ for a neat f on some port map. A multiset *passes the checks* at x when it satisfies all the clauses of validity at x except, possibly, weavability: its marked labels are exactly the (p, x(p)), each once, its total charge is at most 0 at every coordinate of Δ, it has at most N·B(peak + 10^20) elements, and its exponent sum lies in [−D, 0].

API: a valid multiset passes the checks, and a multiset that passes the checks and is weavable is valid; neatness is kept under renaming the vertices along a bijection.

Defined in OAI26lib at D/PhaseALoom.lean (Loom, Loom.Woven, Loom.Weavable, Loom.Inputs, Loom.Checks, Loom.Valid, Loom.Neat, Loom.Regular). Lean: `Loom.Neat` and `Loom.Regular`; passing the checks is the conjunction of the clauses of `Loom.Valid` other than `Loom.Weavable`.

*Needs:* NoPatchRuleByDiagonalization §3.5; PlanarPricesInPositiveCharacteristic §2.2.

Route detail: definitions; the API by unfolding them.

**Checks.**

- *Uniqueness of the map matters.* For the loom with one label whose test accepts every environment, the labelling of one vertex is woven on all ten port maps on one vertex, so it is not neat; regularity asks more than weavability.

### 5.2 Values of a connected partition

Prove: let G be a connected port map on a finite set V and κ : V → I. Then κ takes at most cross(κ)/2 + 1 values, and in particular at most cross(κ) + 1. If V is empty, κ takes no value.

Proved in OAI26lib at D/SeparatorSpec.lean (Map.cross, Map.card_range_le_cross_add_one), in the form cross(κ) + 1.

*Needs:* NoPatchRuleByDiagonalization Layer 2; PlanarPricesInPositiveCharacteristic §2.2; Mathlib `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`.

Route: if V is empty there is nothing to prove. Otherwise consider the simple graph on the nonempty set of values of κ in which two distinct values are adjacent when some dart leads from a vertex of the one to a vertex of the other. It is connected, because G is. A crossing dart d and its partner flip d ≠ d are both crossing darts, and an edge {α, β} of the graph is witnessed by such a pair, disjoint pairs for distinct edges; so the graph has at most cross(κ)/2 edges, and Mathlib's `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (a connected graph has at most one more vertex than edges) gives at most cross(κ)/2 + 1 values. The library maps the crossing darts and one base vertex onto the values, by induction along walks.

Route detail: in full.

**Checks.**

- *Exhaustive (computed).* On every connected port map with at most three vertices (10, 664 and 119,232 maps on one, two and three vertices, among 10, 764 and 140,152 port maps) and every κ into three values, κ takes at most cross(κ)/2 + 1 values, with equality in 914,214 of these cases.
- *Connectedness is needed.* Two vertices whose darts are all stubs, with κ = (0, 1): two values and cross(κ) = 0.

### 5.3 The soup of a cut

Let 𝒮 be a separator scheme for (M, a, K) with alphabet Λ (Conventions), and ν : R → [M] injective. Define:

- a *colour* is a pair (r, λ) ∈ R × Λ; a *row* is an environment of colours that is *good*: the test of ℒ holds at it with the letters forgotten, and the test of 𝒮 holds at it with each r replaced by ν(r);
- the *base* of a row is its own r, its *key* the key of its own letter, and its *socket* at the port j is ((own colour, j), (partner's colour, partner's port)), a socket over the keys colour × port;
- a *receipt* is (σ, p, β) ∈ {0, 1} × P × {0, 1}; ticket_y(p, β) puts y at (1, p, β) and −y at (0, p, β); the *money* of a label is ticket_1 of its (p, β) if the label is marked, and 0 otherwise;
- the *soup of the cut* S(𝒮, ν) has these rows, the keys [M], and as coordinates the receipts, Δ and the sockets, disjointly; the charges of a row are the money of its base on the receipts, the loom's charges of its base on Δ and its socket charge (4.1) on the sockets; a processor p with bit β has charge ticket_(−1)(p, β) on the receipts and 0 elsewhere; every threshold is 0; the exponent and the weight of a row are those of its base; the cap is N·B(peak + 10^20).

As R, Λ, P and Δ are finite, this is a soup of ArithmeticTensorPricesPartII §8.1. At (M, a, K) = (M°, a°, K°) and with the scheme of (MS), it is the soup of the library. Lean: `Loom.soupOfCut`, with the receipts `Loom.Receipt`, the tickets `Loom.ticket`, the money `Loom.money`, the good rows `Loom.IsGoodRow` and the socket charge read at one socket `Loom.socketCharge` (4.1).

Defined in OAI26lib at D/PhaseALoom.lean (Loom.CutParams, CutParams.Alphabet, Color, good, Row, base, key, sock, label, Receipt, ticket, money, CutParams.soup), at the mesoscopic constants.

*Needs:* 4.1, 5.1; NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5 and 4.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2.

Route detail: a definition.

### 5.4 Validity, value and smallness of the soup of a cut

In the setting of 5.3, prove:

- (i) A multiset of rows is valid in S(𝒮, ν) at x if and only if its multiset of bases passes the checks of ℒ at x and it is balanced.
- (ii) If ℒ is regular, taking bases is a bijection from the multisets valid in S(𝒮, ν) at x onto those valid in ℒ at x, which keeps exponent sums and products of weights; so S(𝒮, ν)_φ(x) = ℒ_φ(x) at every x, in every reading.
- (iii) If (M, a, K) = (M°, a°, K°), #Δ ≤ B(1) and ℒ is regular, every multiset valid in S(𝒮, ν) has group sparsity at most N·B(peak − gap) and at most K° = B(10^950) rows with any one key: S(𝒮, ν) is small of type A.
- (iv) More generally, if ℒ is regular, every multiset m valid in S(𝒮, ν) is ⟦r⟧ for rows r realised by a connected (N·L)-sparse port map G on a finite set V with #V ≤ N·B(peak + 10^20), whose keys form a cut of shrink a and block size K for injective names. So m has at most K rows with any one key, its cut size c = cross(key ∘ r) satisfies a·c ≤ #V + K·N·L, and its group sparsity is at most (c + 1)(1 + #Δ) + 2N + 2c.

Proved in OAI26lib at D/PhaseALoom.lean (sum_money, sum_ticket, money_le_iff, soup_charges, soup_exponent, soup_term, soup_valid_iff, Certified, of_match, flatten_valid, flatten, lift_neat, bijective_flatten, soup_val, sum_key_load_le, money_sparse, sparsity_le, sparse_result, smallA), at the mesoscopic constants. Lean: `Loom.value_soupOfCut` ((ii), the equality of values) and `Loom.smallA_soupOfCut` ((iii)).

*Needs:* 0.2, 4.1, 4.3, 5.1, 5.2, 5.3; NoPatchRuleByDiagonalization §§2.3, 3.1, 3.3 and 3.5; NoPatchRuleByDiagonalizationPartVIII §0.1; NoPatchRuleByDiagonalizationPartVII §0.1; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalizationPartIV §4.6.

Route:

- (i) At (1, p, β) the charges total the number of marked bases with label (p, β) minus [x(p) = β], and at (0, p, β) its negative: both are ≤ 0 if and only if the marked labels are exactly the (p, x(p)), each once. On Δ the clause is the loom's charge clause; on the sockets it is balance, by 4.1; the cap and the exponent clauses are those of ℒ.
- (ii) *Into.* By balance some port map H realises the sockets of an enumeration g of the rows (NoPatchRuleByDiagonalization §3.3(a)(i)); a map realises environment sockets if and only if every row is the environment, on that map, of the labelling by own colours (NoPatchRuleByDiagonalizationPartVIII §0.1); so the bases are woven on H, hence weavable, and with (i) they are valid. *Onto and injective.* Let ⟦f⟧ be valid in ℒ, with f neat on G. ν∘f is injective, so exactly one labelling c by Λ passes the test of 𝒮 on G; the rows r(v), the environment at v of (f, c), are good and realised by G, and ⟦r⟧ is valid by (i). If ⟦g⟧ is valid with bases ⟦f⟧, take g with base ∘ g = f ((M3) of NoPatchRuleByDiagonalizationPartVII §0.1); a map H realising the sockets of g makes f woven on H and the letters of g pass the test of 𝒮 on H; neatness gives H = G, and uniqueness of the labelling of 𝒮 gives the letters c, so g = r. Exponents and weights are read from the base, and the values are sums of equal terms over a bijection.
- (iv) Let m be valid. Its bases are valid in ℒ, so ⟦f⟧ for a neat f on G; by (ii) m = ⟦r⟧ with the rows r of (ii), which G realises, and 𝒮 makes the keys of r a cut of shrink a and block size K for the names ν∘f. So a key has at most K rows, and, G being (N·L)-sparse, a·c ≤ #V + K·N·L, with #V = #m at most the cap. For each key z present, 1 + load(group total of z) ≤ 1 + #Δ + load(money part) + load(socket part). By 5.2 at most c + 1 keys are present, G being connected; the sum over the keys of the loads of the money parts is at most the sum over the rows of the loads of their money, which is at most 2N, only the N marked rows carrying money, of load 2; and the sum of the loads of the socket parts is at most 2c by 4.3. Loads are subadditive (NoPatchRuleByDiagonalizationPartIV §4.6).
- (iii) In (iv), a° = B(2·gap) and #V ≤ N·B(peak + 10^20), so (L1) gives c ≤ N·B(peak − 3·gap/2), and (L2) with d = #Δ bounds the group sparsity by N·B(peak − gap); the cap N·B(peak + 10^20) is that of type A.

Route detail: in full.

**Checks.**

- *Receipts.* Two marked labels for one processor fail at a receipt, in each of the three cases: with both labels (p, x(p)) the charge at (1, p, x(p)) is 2 − 1 = 1 > 0; with the labels (p, 0) and (p, 1) the charge at (1, p, 1 − x(p)) is 1 − 0 = 1 > 0; with both labels (p, 1 − x(p)) the charge at (1, p, 1 − x(p)) is 2 − 0 = 2 > 0. So does the empty multiset, P being nonempty (the charge at (0, p, x(p)) is 0 + 1 > 0).
- *The cut size.* In (iii), c ≤ N·B(peak − 3·gap/2) and (c + 1)(1 + B(1)) + 2N + 2c ≤ 8·N·B(peak − 3·gap/2 + 1) = N·2^(3 + (peak − 15·10^899 + 1)·T), far below N·B(peak − 10^900): the margin is the factor 2^((5·10^899 − 1)·T − 3).

### Examples

The loom whose test accepts everything; the connected maps on at most three vertices and the disconnected pair; two marked labels at one receipt and the empty multiset.

### Dependencies

5.1 uses NoPatchRuleByDiagonalization §3.5 and PlanarPricesInPositiveCharacteristic §2.2. 5.2 uses NoPatchRuleByDiagonalization Layer 2, PlanarPricesInPositiveCharacteristic §2.2 and Mathlib. 5.3 uses 4.1, 5.1, NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5 and 4.1, ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2. 5.4 uses 0.2, 4.1, 4.3, 5.1, 5.2, 5.3, NoPatchRuleByDiagonalization §§2.3, 3.1, 3.3 and 3.5, NoPatchRuleByDiagonalizationPartVIII §0.1, NoPatchRuleByDiagonalizationPartVII §0.1, ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalizationPartIV §4.6.

## Layer 6: Buses and deals on the cube

One kit at every processor, its terminals fed by the bits of a header and of the processor's cable contents, and its cable terminals joined across the cables of the cube: the records of these copies, with their headers, are the labels of a loom. This layer defines queries and calls, buses and their looms, and deals, and computes the value of the loom of a bus.

Fix a scale and a reading φ.

### 6.1 Headers, queries and calls

A *header* h = (p, β, i) ∈ P × {0, 1} × {0, …, D} is presented by the L bits of p, the bit β and the ⌈log₂(D + 1)⌉ = 2L + 1 binary digits of i; its length is ℓ_h = 3L + 2. The *arity* is A = ℓ_h + L·n; the terminals a < ℓ_h are *early*, and ℓ_h + j·n + k is the *cable terminal* (j, k), for j < L and k < n. The *query* of an invocation (h, c), c ∈ {0, 1}^(L×n), is q(h, c) ∈ {0, 1}^A: the a-th presentation bit of h, in a fixed numbering, at the early terminal a, and c(j, k) at the cable terminal (j, k). A *call* is (i, c), i a pin and c a wiring; at an input x its query at p is q((p, x(p), i), c_p).

Prove: every terminal is early or a cable terminal, and not both; q is injective; at every x, distinct calls have distinct families of queries (p ↦ query at p).

Proved in OAI26lib at D/PhaseABus.lean (Scale.headerLen, arity, headerBit, early, cable, ask, ask_early, ask_cable, terminal_cases, ask_inj, Call, header, invoke, query, origin, query_inj, shift, shift_nonpos) and D/HostCodec.lean (Scale.pid_len, pin_len, header_len). The library proves the bounds: the pin takes at most 2L + 1 digits and ℓ_h ≤ 3L + 2; the equality ℓ_h = 3L + 2 is the witness ⌈log₂(D + 1)⌉ = 2L + 1 of the Conventions.

*Needs:* NoPatchRuleByDiagonalization §§1.3, 1.4 and 3.1; NoPatchRuleByDiagonalizationPartIV §2.1.

Route: the terminals split as [ℓ_h] ⊔ ([L] × [n]). q(h, c) determines the presentation bits of h, hence h, and the cable bits c. Two calls with the same queries at every p have the same wiring, read at every p, and the same pin, read at the header of the origin.

Route detail: in full.

**Checks.**

- *The pin is needed in the query.* A query made of the processor, its bit and the cable contents alone would give the calls (i, c) and (i′, c) with i ≠ i′ equal families of queries, so distinct calls would not be told apart and the regrouping of 6.5(iv) by calls would merge pins.
- *A length.* ⌈log₂(D + 1)⌉ = 2L + 1 because D + 1 = 2^(2L) + 1; with ⌊log₂(D + 1)⌋ = 2L digits the pin D = 2^(2L) would not be presented.

### 6.2 Buses

A *bus* is a finite set Δ, a kit 𝒦 on A terminals over Δ and a cost gate Γ = (g, l, τ) on Δ. Its *records* are the pairs (h, ρ) of a header and a record ρ of 𝒦; (h, ρ) is *marked* when ρ is at the terminal 0. For u : pins → ℤ (or ℤ^Δ), bonus_u(h, ρ) is u(i), i the pin of h, when (h, ρ) is marked and the processor of h is o, and 0 otherwise. For darts (ρ, j) and (ρ′, j′) of records of 𝒦:

- (ρ, j) is the *slot* (j₁, k) when ρ is at the cable terminal (j₁, k) and j = 0;
- (ρ′, j′) *fits* (ρ, j) when the socket of ρ′ at j′ is the reverse of that of ρ at j;
- the pair is *internal* when (ρ, j) is no slot and (ρ′, j′) fits (ρ, j);
- it is a *bridge across j₁* when (ρ, j) is the slot (j₁, k) and (ρ′, j′) the slot (j₁, n − 1 − k) for some k, ρ and ρ′ have the same bit, and the socket of ρ at j is its own reverse.

Darts ((h, ρ), j) and ((h′, ρ′), j′) are *linked* when the pair (ρ, j), (ρ′, j′) is internal and h′ = h, or it is a bridge across some j₁, the processor of h′ is ν(processor of h, j₁) and the pins of h and h′ agree. (h, ρ) satisfies the *preamble* when, whenever ρ is at an early terminal a, the bit of ρ is the a-th presentation bit of h.

Defined in OAI26lib at D/PhaseABus.lean (Bus, Bus.Record, root, marked, marked_iff, bonus, offset, Preamble, Slot, Fits, Internal, Bridge, forget, Linked).

*Needs:* 6.1; NoPatchRuleByDiagonalization §§3.3 and 3.4.

Route detail: definitions.

### 6.3 The loom of a bus

The *loom of the bus* has as labels its records; its test at an environment: the own record satisfies the preamble and, at every port j, the own dart (own record, j) is linked to the partner's dart; mark: marked; label: (p, β) of the header; charges at δ: χ(ρ, δ) + bonus_u(h, ρ) with u(i) = −g(δ)·i − l(δ); exponent: bonus_u(h, ρ) with u(i) = −i, plus χ(ρ, τ); weight: that of ρ. It is a loom of NoPatchRuleByDiagonalization §3.5: its labels are finitely many and its weights lie in {−1, 0, 1}.

Defined in OAI26lib at D/PhaseABus.lean (Bus.loom).

*Needs:* 6.2; NoPatchRuleByDiagonalization §3.5.

Route detail: a definition.

**Checks.**

- *One bonus.* The offset −g(δ)·i − l(δ) is carried by the marked record at the origin alone. Placed at every marked record it would enter N times, the total charge of a deal at δ would be cost(δ) − N·(g(δ)·i + l(δ)), and 6.5(i) would compare the cost with N·l(δ) + N·g(δ)·i instead of the limit l(δ) + g(δ)·i that the gate accepts (at g(δ) = 1, l(δ) = 0 and i = 2, the cost would be compared with 2N instead of 2).

### 6.4 Deals

A *deal* at x is a call (i, c) with a configuration t_p of 𝒦 at the query of the call at p, for every p. Its *records* are the multiset of the pairs ((p, x(p), i), ρ) with ρ ∈ t_p, over all p; its cost is Σ_p cost(t_p); it is *accepted* when Γ accepts (−i, cost), and its exponent is −i + cost(τ). The bus is *bounded* when every accepted deal at every x has at most N·B(peak + 10^20) records and exponent in [−D, 0]; it is *correct* when (neat) the records of every deal are ⟦f⟧ for a neat f (5.1) on some port map on a finite set, and (extract) every multiset valid in its loom at x is the records of a deal at x.

Defined in OAI26lib at D/PhaseABus.lean (Deal, records, cost, Accepted, exponent, Bounded, Correct).

*Needs:* 5.1, 6.1, 6.3; NoPatchRuleByDiagonalization §3.4.

Route detail: definitions.

### 6.5 The value of the loom of a bus

Let t be a deal at x with call (i, c). Prove:

- (i) The marked records of t carry the labels (p, x(p)), each once; the total charge of its records at δ is cost(δ) − g(δ)·i − l(δ), and their exponent sum is the exponent of t; so all charges are ≤ 0 if and only if t is accepted.
- (ii) For fixed x, t ↦ records(t) is injective.
- (iii) If the bus is bounded, records(t) passes the checks at x if and only if t is accepted.
- (iv) If the bus is bounded and correct, its loom is regular, records(t) is valid at x if and only if t is accepted, and the value of the loom at x is Σ over the calls (i, c) of BV_Γ(𝒦, …, 𝒦; (query at p)_(p∈P), −i), with N copies of 𝒦, one at each processor.

Proved in OAI26lib at D/PhaseABus.lean (records_rows, records_inj, card_marked, marks, sum_bonus, inputs, sum_cost, sum_exp, accepted_iff, checks_iff, regular, valid_iff, records_term, loom_val).

*Needs:* 5.1, 6.1, 6.3, 6.4; NoPatchRuleByDiagonalization §§3.4 and 3.5; NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3.

Route: (i) A configuration has exactly one record at the terminal 0, so each processor has one marked record, with the label (p, x(p)); the bonuses are carried by the marked record at o alone and sum to u(i). (ii) The records of t with processor p, with the headers forgotten, are t_p. A nonzero balanced multiset with one root is a configuration at exactly one bit vector (NoPatchRuleByDiagonalizationPartVII §1.3), so two deals with equal records have the same queries at every p, hence the same call by 6.1, and then equal configurations. (iii) (i) and boundedness. (iv) A valid multiset is the records of a deal (extract), and these are ⟦f⟧ for a neat f (neat): the loom is regular, and records of deals are weavable, so (iii) gives validity. By (ii)–(iv) the accepted deals correspond one to one to the valid multisets, and the term of records(t) is ω_φ(exponent)·Π_p weight(t_p); grouped by calls, these are the bundle values (NoPatchRuleByDiagonalization §3.4), with j = −i.

Route detail: in full.

**Checks.**

- *The sign of the offset.* With one coordinate δ, slope g(δ) = 1, limit l(δ) = 0 and pin i = 2, the gate accepts (j, c) = (−2, c) exactly when c(δ) − 2 ≤ 0, and the total charge of the records at δ is c(δ) + u(2) = c(δ) − 2: both say c(δ) ≤ 2. With the offset +g(δ)·i − l(δ) the charge would be c(δ) + 2, and only c(δ) ≤ −2 would pass.
- *Exponents.* A deal with pin i = 3 and cost c(τ) = 1 has exponent −3 + 1 = −2, and ω_φ(−2) = 1/4 in the dyadic reading and 0 modulo 2: its term enters the dyadic value only.

### Examples

The query without the pin; the single bonus; the offset at pin 2.

### Dependencies

6.1 uses NoPatchRuleByDiagonalization §§1.3, 1.4 and 3.1 and NoPatchRuleByDiagonalizationPartIV §2.1. 6.2 uses 6.1 and NoPatchRuleByDiagonalization §§3.3 and 3.4. 6.3 uses 6.2 and NoPatchRuleByDiagonalization §3.5. 6.4 uses 5.1, 6.1, 6.3 and NoPatchRuleByDiagonalization §3.4. 6.5 uses 5.1, 6.1, 6.3, 6.4, NoPatchRuleByDiagonalization §§3.4 and 3.5 and NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3.

## Layer 7: Weaving

A woven labelling by the records of a bus, whose marked labels list the inputs, falls apart at the processors into panels, one configuration of the kit each, joined along the cables; conversely the configurations of a deal, placed on panels and joined by the cable assembly of the cube, weave in exactly one way. The connectedness and the limitation of cable assemblies, with (SR), make that weaving neat.

Fix a bus (Δ, 𝒦, Γ).

### 7.1 Extraction

Let f : V → records be woven on G, V finite, and let its marked labels be the (p, x(p)), each once. For p ∈ P let V_p be the vertices whose header has processor p, and G_p the induced map. Prove:

- (i) G_p realises the sockets of the 𝒦-records of f on V_p: an internal link stays in V_p with equal headers; a bridge leaves to ν(p, j₁) ≠ p, so its dart is a stub of G_p, whose socket is its own reverse.
- (ii) Exactly one vertex of V_p is marked, and its header has the bit x(p); so the 𝒦-records on V_p have one root, and the assembly condition makes G_p a panel for their terminals.
- (iii) The headers agree across internal links and G_p is connected: they all equal (p, x(p), π_p), π_p being the pin at the root.
- (iv) Let c_p(j, k) be the bit of the vertex at the cable terminal (j, k) in V_p; its dart at port 0 is a slot, so its link is a bridge: c_p(j, k) = c_(ν(p,j))(j, n − 1 − k) and π_(ν(p,j)) = π_p. As n ≥ 1, π is constant (NoPatchRuleByDiagonalizationPartII §5.1(a)) and c is a wiring: (π_o, c) is a call.
- (v) The 𝒦-records on V_p form a configuration at its query at p: balanced by (i), one root by (ii), the bits at early terminals by the preamble and (iii), at cable terminals by the definition of c. So ⟦f⟧ is the records of a deal at x, and the bus satisfies (extract), a valid multiset being weavable.

Proved in OAI26lib at D/PhaseAWeave.lean (Bus.linked, Linked.slot, Snapshot, Local, inner, inner_flip, inner_match, rooted, roots, panel, pin, head_eq, line, pair, call, head_call, valid, deal, deal_records, extract).

*Needs:* 6.1, 6.2, 6.3, 6.4; NoPatchRuleByDiagonalization Layer 2; NoPatchRuleByDiagonalization §§3.3 and 3.4; NoPatchRuleByDiagonalizationPartII §5.1; PlanarPricesInPositiveCharacteristic §2.2; NoPatchRuleByDiagonalizationPartVII §0.1.

Route detail: in full, as written in (i)–(v); (ii) reads the marked vertices through (M2) of NoPatchRuleByDiagonalizationPartVII §0.1.

### 7.2 Runs

Let t be a deal with call (i, c). For each p enumerate t_p by an injective f_p : V_p → records of 𝒦 realised by a port map G_p, a panel with A terminals (NoPatchRuleByDiagonalizationPartVII §1.1). Let G be the cable assembly of the G_p (NoPatchRuleByDiagonalizationPartII §5.1, with a = ℓ_h) on V = ⊔_p V_p, and f(p, v) = ((p, x(p), i), f_p(v)). Prove:

- (i) ⟦f⟧ is the records of t, and f is injective.
- (ii) f is woven on G: the preamble holds by the bits of the configuration at early terminals; at the cable stub (p, j, k) the partner is (ν(p, j), j, n − 1 − k), and the pair is a bridge (bits c_p(j, k) = c_(ν(p,j))(j, n − 1 − k); a terminal dart of a panel is a stub of G_p, so its socket is its own reverse) with the right processor and pin; at every other dart the partner is that of G_p, and the pair is internal (a slot is the terminal dart of its cable terminal) with equal headers.
- (iii) G is the only map on V on which f is woven: if f is woven on H, an internal link from a dart of V_p lands in V_p on a dart whose socket is the reverse of the own one, and distinct darts of a configuration carry distinct sockets, so H agrees with G_p there; a bridge across j lands on the slot (j, n − 1 − k) of ν(p, j), the partner in G.
- (iv) Given (SR), f is neat on G: G is connected and limited by N·L (NoPatchRuleByDiagonalizationPartII §5.1(b)–(c)), hence (N·L)-sparse. So the bus satisfies (neat).

Proved in OAI26lib at D/PhaseAWeave.lean (Run, exists_run, f, tab_f, inj, panel, map, bit, preamble, plug, stub, slot, eq_stub, bit_stub, link_forward, link_back, woven, unique, neat), with D/DiskCable.lean (neighbor_const, joinCables, joinCables_preconn, joinCables_limited).

*Needs:* 5.1, 6.1, 6.2, 6.3, 6.4; NoPatchRuleByDiagonalization §§3.3, 3.4 and 4.1; NoPatchRuleByDiagonalizationPartII §5.1; NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.1.

Route detail: in full, as written in (i)–(iv); the enumerations exist by (M1) of NoPatchRuleByDiagonalizationPartVII §0.1 and the realising maps by NoPatchRuleByDiagonalization §3.3(a)(i).

**Checks.**

- *The reversal.* The bridge joins the slot k to the slot n − 1 − k, as the cable assembly joins the cable stub (p, j, k) to (ν(p, j), j, n − 1 − k), and a wiring reads each cable from opposite ends, c_p(j, k) = c_(ν(p,j))(j, n − 1 − k) (NoPatchRuleByDiagonalization §3.1). A bridge joining the slot k to the slot k would make 7.1(iv) extract cable contents with c_p(j, k) = c_(ν(p,j))(j, k), which for n ≥ 2 need not be wirings: the contents c_p(j, k) = [k = 0] at every p and j (at n = 2, c_p(j, 0) = 1 and c_p(j, 1) = 0) satisfy that constraint, while a wiring asks c_p(j, 0) = c_(ν(p,j))(j, n − 1), here 1 = 0. Contents constant in k satisfy both constraints.
- *n ≥ 1.* Every scale has n = B(peak) ≥ 1; with n = 0 there would be no slot, the pins of neighbours would not be compared, and 7.1(iv) would not make π constant.

### 7.3 Every bus is correct

Prove: given (SR), every bus is correct.

Proved in OAI26lib at D/PhaseAWeave.lean (Bus.correct), taking the class SparseGenus of D/DiskSpec.lean, which is (SR).

*Needs:* 7.1, 7.2; NoPatchRuleByDiagonalization §4.1.

Route: (extract) is 7.1, and (neat) is 7.2(iv), a deal having runs by 7.2.

Route detail: in full.

### Examples

The cable read from opposite ends at n = 2; the scale's n ≥ 1.

### Dependencies

7.1 uses 6.1–6.4, NoPatchRuleByDiagonalization Layer 2, NoPatchRuleByDiagonalization §§3.3 and 3.4, NoPatchRuleByDiagonalizationPartII §5.1, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartVII §0.1. 7.2 uses 5.1, 6.1–6.4, NoPatchRuleByDiagonalization §§3.3, 3.4 and 4.1, NoPatchRuleByDiagonalizationPartII §5.1 and NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.1. 7.3 uses 7.1, 7.2 and NoPatchRuleByDiagonalization §4.1.

## Layer 8: One compression of a fast host

A fast host is read as one slab; compressing that slab gives a bus whose loom is near the host. This layer proves the slab form of a host, the regrouping of the host's value by calls, and the error budget of one compression.

### 8.1 The host as a slab

Prove: at every scale, for every fast host F some slab S with A terminals, within size B(10^1300) and width B(100), has value S(q(u)) = F(u) at every invocation u = (h, c).

Proved in OAI26lib at D/PhaseA.lean (PhaseA.p, arity_pos, arity_bound, ask_easy, ask_sum, host_slab), with D/HostCodec.lean (Scale.fast_invocCodec).

*Needs:* 0.3, 6.1; NoPatchRuleByDiagonalizationPartIV §6.4; NoPatchRuleByDiagonalizationPartV §0.1; ArithmeticTensorPricesPartII §8.1; NoPatchRuleByDiagonalization §§1.4 and 3.4.

Route: invocations, presented by the bits of the header and then the L·n cable bits, form a presentation fast with every width and cost B(peak + 10^9) (NoPatchRuleByDiagonalizationPartV §0.1, the arguments of a host), hence with width B(50) and cost B(10^1200) by (A5). Each bit of q is a presentation bit, of cost 0; F is derivable with width B(50) and cost B(10^1200) from these bits, and |F| ≤ 1 (ArithmeticTensorPricesPartII §8.1, fast hosts). The slab theorem (NoPatchRuleByDiagonalizationPartIV §6.4) gives a slab with A terminals, within size (A + B(10^1200) + 6)⁴ ≤ B(10^1300) and width B(50) + 10 ≤ B(100) (A1, A6), whose value at y is the sum of F(u) over the u with q(u) = y, that is F(u) at y = q(u), q being injective (6.1).

Route detail: in full.

**Checks.**

- *At least one terminal.* A = 3L + 2 + L·n ≥ 1, as a compression property asks of its slabs.

### 8.2 The host regrouped by calls

Prove: let F be a host and S a slab with A terminals such that S(q(u)) = F(u) at every invocation u. Then F_φ(x) = Σ over the calls (i, c) of ω_φ(−i)·Π_p S(query of (i, c) at p), in every reading.

Proved in OAI26lib at D/PhaseA.lean (Works, sum_host).

*Needs:* 6.1; NoPatchRuleByDiagonalization §3.1.

Route: the definitions of F_φ and of the pin counts (NoPatchRuleByDiagonalization §3.1), with F(p, x(p), i, c_p) = S(q((p, x(p), i), c_p)).

Route detail: in full.

### 8.3 The loom of a compression

Prove: given (SR), let F and S be as in 8.2 (F need not be fast, and no bound on the size or the width of S is used), z = peak + 10^10, (Δ, Γ, 𝒦) a compression of the one-member family (S) at (z, 100) in reading φ (NoPatchRuleByDiagonalization §3.4), and 𝔅 the bus (Δ, 𝒦, Γ). Then 𝔅 is bounded, which does not use (SR), and F_φ(x) is 1/4-near the value of its loom at every x, in φ.

Proved in OAI26lib at D/PhaseA.lean (PhaseA.z, total, calls, Comp, bus, bounded, near).

*Needs:* 0.3, 6.5, 7.3, 8.2; NoPatchRuleByDiagonalization §§1.2 and 3.4.

Route: A ≤ B(z) (A1), so the N copies of S, one at each processor, have at most N·B(z) terminals in all. *Bounded.* An accepted deal is a tuple of configurations of these copies of 𝒦 accepted with j = −i ≤ 0, so by the compression it has at most N·B(z)·B(1) ≤ N·B(peak + 10^20) records (A3) and exponent in [−D, 0]. *Near.* By 7.3 the bus is correct, and 6.5(iv) writes the loom's value as the sum over the calls of the bundle values at j = −i; the compression makes each of them err(N·B(z)·B(1))-near ω_φ(−i)·Π_p S(query at p). There are at most (D + 1)·2^(n·L·N) ≤ 2^(N·B(z)) calls (A2), and N·B(z) + 2 ≤ N·B(z)·B(1) (A4), so NoPatchRuleByDiagonalization §1.2(b)(ii) makes the two sums err(2)-near, err(2) = 1/4, and 8.2 concludes.

Route detail: in full.

**Checks.**

- *The error budget.* With 2^(N·B(z)) calls, each err(N·B(z)·B(1))-near, the sum is err(N·B(z)·B(1) − N·B(z))-near, and N·B(z)·B(1) − N·B(z) ≥ 2 by (A4): 1/4 = err(2).

### Examples

The arity A ≥ 1; the error budget 1/4.

### Dependencies

8.1 uses 0.3, 6.1, NoPatchRuleByDiagonalizationPartIV §6.4, NoPatchRuleByDiagonalizationPartV §0.1, ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalization §§1.4 and 3.4. 8.2 uses 6.1 and NoPatchRuleByDiagonalization §3.1. 8.3 uses 0.3, 6.5, 7.3, 8.2 and NoPatchRuleByDiagonalization §§1.2 and 3.4.

## Layer 9: Fast looms from small buses

The bus of a compression is small: its kit has few records and small charges. Each function of a record of such a kit is one gate, so the loom of a small bus is fast at the loom budget k_L.

### 9.1 Small buses

A bus is *small* when #Δ ≤ B(1), 𝒦 has at most 2^(B(200)) records, |χ| ≤ 2^(B(1)), |g| ≤ 1 and |l| ≤ D. Prove: the bus of 8.3 is small.

Proved in OAI26lib at D/PhaseALoomHost.lean (Bus.Small) and D/PhaseA.lean (small).

*Needs:* 6.2, 8.3; NoPatchRuleByDiagonalization §3.4.

Route: these are the bounds of a compression with t = 100 (NoPatchRuleByDiagonalization §3.4): at most B(1) coordinates, slopes of absolute value at most 1 and limits at most D, at most 2^(B(t+100)) = 2^(B(200)) records and charges at most 2^(B(1)).

Route detail: in full.

### 9.2 Fast looms

A loom with a presentation c of its labels is *fast* when #Δ ≤ B(1) and, with width w° and cost k_L: c is fast; its test is derivable from the bits of the environment presentation of c (2.1); the mark, the weight, the exponent and each charge are derivable, and the label (p, β) is easy (by its L + 1 bits), from the bits of c; and exponents and charges have absolute value at most 2^(k_L).

Defined in OAI26lib at D/PhaseASpeed.lean (Scale.loomBudget, Loom.Fast).

*Needs:* 2.1; NoPatchRuleByDiagonalization §§1.4 and 3.5.

Route detail: a definition.

### 9.3 The loom of a small bus is fast

Prove: the loom of a small bus is fast, its labels presented by the header presentation followed by the ⌈log₂ #records⌉ bits of a fixed numbering of the records of 𝒦; its exponents and charges are at most 2^(B(10^9)) in absolute value.

Proved in OAI26lib at D/PhaseALoomHost.lean (Bus.recordCodec, Small.tile_len, narrow, preamble, link, test, pin_bound, step_bound, offset_bound, charge_tile, exp_bound, charge_bound, fast).

*Needs:* 0.4, 2.1, 6.1, 6.3, 9.1, 9.2; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3 and 3.4; NoPatchRuleByDiagonalizationPartV §0.1; NoPatchRuleByDiagonalization §1.4.

Route. *The bounds* (in full): |bonus_u| ≤ D for u(i) = −i and ≤ 2D for u(i) = −g(δ)·i − l(δ), and |χ| ≤ 2^(B(1)); so exponents are at most D + 2^(B(1)) and charges at most 2D + 2^(B(1)) in absolute value, at most 2^(B(10^9)) by (S4) and (S5). *The costs* (an outline, the library's steps in order; NoPatchRuleByDiagonalizationPartIV Layers 1–3 with their costs): record numbers have at most B(200) bits, within the width by (S1), so each function of a record of 𝒦 is one gate, of cost 1 (NoPatchRuleByDiagonalizationPartIV §1.8(b)). *Preamble:* for every early a, (record at a ⇒ bit = a-th header bit), cost 5·ℓ_h ≤ Q₉ (C1). *Link:* the internal and the bridge conditions are one gate each on two records with ports, of 2·B(200) + 4 ≤ w° bits (F1); the partner's processor against ν(own processor, j₁), easy at cost 1, equal pins, equal headers; ∃ over j₁ < L: at most 7L² + 12L + 7 ≤ R₁₀ (C2). *Test:* the preamble and the four links, within k_L (C3). *Exponent:* "marked and processor o" (2L + 2 ≤ Q₉, (C4)), −i by negation on Q₉ + 2 digits (3(Q₉ + 2) ≤ R₁₀, (C5), with (S2)), a selector, plus χ(·, τ): (Q₉ + 2)(Q₉ + R₁₀ + 4) ≤ k_L (C9), with (S4). *Charge:* the offset −g(δ)·i − l(δ) by a product and a difference with constants, within Z₁₂ (C6, with (S2) and (S3)), selected, plus χ(·, δ): (Q₉ + 2)(Q₉ + Z₁₂ + 4) ≤ k_L (C10), with (S5). *Mark and weight:* one gate each (C8). *Presentation:* headers fast at Q₉ (NoPatchRuleByDiagonalizationPartV §0.1), record numbers at B(200) + 1, the product at Q₉ + B(200) + 2 ≤ k_L (C7); exponents and charges at most 2^(Q₉) ≤ 2^(k_L) (F2).

Route detail: an outline for the costs; the bounds in full.

**Checks.**

- *The bound on exponents.* D + 2^(B(1)) ≤ 2^(2L) + 2^(2L) = 2^(2L+1), as B(1) = 2^T ≤ 2L = 2·B(10^6); and 2L + 2 ≤ B(10^9).

### Examples

The bound 2^(2L+1) on exponents; the link at cost 7L² + 12L + 7.

### Dependencies

9.1 uses 6.2, 8.3 and NoPatchRuleByDiagonalization §3.4. 9.2 uses 2.1 and NoPatchRuleByDiagonalization §§1.4 and 3.5. 9.3 uses 0.4, 2.1, 6.1, 6.3, 9.1, 9.2, NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3 and 3.4, NoPatchRuleByDiagonalizationPartV §0.1 and NoPatchRuleByDiagonalization §1.4.

## Layer 10: Fast soups from fast regular looms

### 10.1 The soup of a fast regular loom

Prove: given (MS), if a loom ℒ is regular and fast with a presentation c of its labels, some soup A, small and fast of type A, has A_φ(x) = ℒ_φ(x) at every x, in every reading.

Proved in OAI26lib at D/PhaseASpeed.lean (row_fast, ticket_easy, tiny_fast, fastA, Loom.exists_soup), taking the class HasMeso of D/MesoSpec.lean, which is (MS).

*Needs:* 0.5, 2.1, 4.2, 5.3, 5.4, 9.2; NoPatchRuleByDiagonalization §§3.1 and 4.1; NoPatchRuleByDiagonalizationPartIV §§1.5, 2.2, 2.3, 3.4, 3.5 and 4.2; ArithmeticTensorPricesPartII §8.1.

Route. *Value and smallness* (in full): len c ≤ k_L, so 2^(len c) ≤ M°, and the number of a code (NoPatchRuleByDiagonalizationPartIV §3.5) is an injection ν : R → [M°], easy at cost 0 together with the code. (MS) gives a scheme 𝒮; take A = S(𝒮, ν) of 5.3. Its value and its smallness are 5.4(ii) and (iii). *Fast of type A, width B(1000) and cost B(10^200)* (an outline, the library's steps in order): rows are presented by the environment presentation of colours (c followed by the presentation of the letters), restricted to the good ones: fast at 6·k_L + 6·k° + 31 ≤ B(10^200) (D1), the goodness test being the loom's test and the test of 𝒮 composed with maps easy at cost 0. Keys by binary digits, fast at 3(B(10^20) + 3) (D2). Coordinates: receipts at L + 4 ≤ k_L (D3), Δ by ⌈log₂ #Δ⌉ ≤ B(1) ≤ w° bits at B(1) + 1 ≤ k_L (W1, D4), and pairs of darts of colours, in all at most 30·k_L + 18·k° + 119 (D5). The key is that of 𝒮, of cost k° (D6); thresholds are constant; weight and exponent are read from the base, at cost k_L ≤ B(10^200) (W2). Charges: money by two single entries (2k_L + 2), the loom's charges by a dense emission (#Δ ≤ k_L, (D7)), socket charges by 4.2 at k = 1, cost 8, together 3k_L + 10 (D8); the charges of a processor 2k_L + 2 (D9).

Route detail: in full for the value and smallness; an outline for fastness.

### Examples

The numbering of the labels of a fast loom into [M°], room for 2^(k_L) = M° codes.

### Dependencies

10.1 uses 0.5, 2.1, 4.2, 5.3, 5.4, 9.2, NoPatchRuleByDiagonalization §§3.1 and 4.1, NoPatchRuleByDiagonalizationPartIV §§1.5, 2.2, 2.3, 3.4, 3.5 and 4.2, and ArithmeticTensorPricesPartII §8.1.

## Layer 11: Phase A

### 11.1 Compression implies phase A

Prove: given (SR) and (MS), in every reading φ, CP_φ implies PA_φ. This is (I3_φ) of NoPatchRuleByDiagonalization §4.3. ArithmeticTensorPricesPartII §8.1(d), in the dyadic reading, and PlanarPricesInPositiveCharacteristic §2.4 (d_m), modulo m, state the implication with locators only, without the class hypotheses (SR) and (MS); NoPatchRuleByDiagonalization §4.3(a)–(b) relates them.

Proved in OAI26lib at D/PhaseA.lean (PhaseA.final, CompressionImpliesPhaseA.stepFlavor, one declaration for both readings, taking (SR) and (MS) as instance hypotheses, and CompressionImpliesPhaseA.assemblyStep, the same statement at the default instance of the reading, which is dyadic), for the statement CompressionImpliesPhaseA of D/Final.lean. Lean: `phaseA_of_compressionProperty`.

*Needs:* 6.5, 7.3, 8.1, 8.3, 9.1, 9.3, 10.1; NoPatchRuleByDiagonalization §§3.4, 4.2 and 4.3.

Route: CP_φ at p = 10^1300, z = peak + 10^10 and t = 100 gives T₀. At a scale with T ≥ T₀ let F be a fast host. 8.1 gives a slab S with ℓ_h + L·n ≥ 1 terminals, within size B(p) and width B(t); CP_φ gives a compression of the family (S), whose bus 𝔅 is small (9.1) and bounded, with F_φ(x) 1/4-near the value of its loom at every x (8.3). The loom is regular (6.5(iv), 7.3) and fast (9.3); 10.1 gives a soup A, small and fast of type A, with A_φ(x) equal to that value: F_φ(x) is 1/4-near A_φ(x) at every x.

Route detail: in full, given the cost clauses of 9.3 and 10.1, which are outlines.

**Checks.**

- *Thresholds.* T₀ is that of CP_φ at (p, z, t); no other step asks T large.
- *Where the classes enter.* (SR) enters through 7.3 only, and (MS) through 10.1 only.

### 11.2 Phase A given sparse minors

Prove: given (SR), in every reading φ, CP_φ implies PA_φ.

Written here. The formal library states no declaration of this form; its final statement lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean (no_patch) supplies the three terms together: Graded.Numeric.assemblyStep, HasMeso.assemblyStep and CompressionImpliesPhaseA.stepFlavor.

*Needs:* 1.3, 3.3, 11.1.

Route: 1.3 gives (GA), 3.3 gives (MS) given (GA), and 11.1 concludes.

Route detail: in full, given the cost clauses of 9.3 and 10.1.

### Examples

The threshold of CP_φ at (10^1300, peak + 10^10, 100).

### Dependencies

11.1 uses 6.5, 7.3, 8.1, 8.3, 9.1, 9.3, 10.1 and NoPatchRuleByDiagonalization §§3.4, 4.2 and 4.3. 11.2 uses 1.3, 3.3 and 11.1.

## Downstream consumers

- *NoPatchRuleByDiagonalizationPartX*, planned as a roadmap of its own, takes the classes (GA) and (MS) (1.3 and 3.3) and the input (I3_φ) (11.1) to its final assembly, and socket charges (4.1, and 4.2 at k = 1) to the output soup of phase B.
- *The end goals* of the Summary, through the failure of the patch rule in every reading (NoPatchRuleByDiagonalization §5.2) as NoPatchRuleByDiagonalizationPartX assembles it.

## Scope and ownership

This roadmap owns:

- the budget inequalities of the mesoscopic separator, of the soup of a cut, of the host and of the costs of Layers 9–10, as exact statements at every scale (Layer 0);
- cubic budgets, the growth of the fuels of budgets and cubic budgets, (GA) at one width and fuels, the rules of grades for queries, accessible maps, recognition and amounts, and (GA) at every cubic budget, which closes the class (GA) (Layer 1); budgets and the words recognised, accessible, query and amount at a grade are those of NoPatchRuleByDiagonalization §4.1;
- the presentations by bits of parent labels, sum rows, headers, round labels, round inputs, separator labels and inputs, the environment presentation with its length and cost, informed environments, and the grades of the separator tests (Layer 2);
- the cheap separator lemma, the mesoscopic budget and the class (MS) given (GA) (Layer 3);
- pulses and socket charges, balance as linear inequalities, the emission of socket charges and their sparsity across groups, for every set of keys (Layer 4);
- neat labellings, regular looms, the count of values of a connected partition (sharp, cross(κ)/2 + 1), the soup of a cut for every separator scheme with its validity, the bijection of valid multisets and its smallness, of type A at the mesoscopic constants (Layer 5);
- headers, queries and calls on the cube; buses, their looms, deals, boundedness and correctness, and the value of the loom of a bus (Layer 6);
- extraction, runs and the correctness of every bus given (SR) (Layer 7);
- the host as one slab, its regrouping by calls and the 1/4-nearness of the host to the loom of a compression (Layer 8);
- small buses, fast looms and the cost of the loom of a small bus (Layer 9); fast soups from fast regular looms given (MS) (Layer 10);
- (I3_φ), given (SR) and (MS), and the form given (SR) alone (Layer 11).

Stated by other roadmaps and not restated here:

- NoPatchRuleByDiagonalization: readings, nearness and its calculus (§§1.1–1.2), scales (§1.3), the bit language (§1.4), port maps, their induced maps and cuts (Layer 2, §2.3), values of soups and hosts (§3.1), sockets, balance and realisation (§3.3), kits, configurations, cost gates, bundle values, slabs, compressions and CP_φ (§3.4), looms (§3.5), the classes (SR), (GA), (MS) as named statements (§4.1), PA_φ (§4.2) and (I3_φ) with its relations to the suppliers (§4.3).
- NoPatchRuleByDiagonalizationPartIV: the rules of derivation, presentations, arithmetic and emissions with their costs (Layers 1–4), the slab theorem (§6.4) and the order of monomials (§8.1).
- NoPatchRuleByDiagonalizationPartII: cable assemblies over the cube, their constancy, connectedness and limitation (§5.1); the route of (SR) (§4.3).
- NoPatchRuleByDiagonalizationPartV §0.1: the fastness of the presentations of pins, headers, cables and arguments of a host.
- NoPatchRuleByDiagonalizationPartVIII §0.1: environment sockets over any alphabet, which 5.4 reads on the colours and the Checks of 4.3 on labels.
- NoPatchRuleByDiagonalizationPartIII: parent labels and the parent test (§1.2), rows and the sum check (§2.1), the sum scheme (§2.2), Hit (§5.1), masked environments and systems in block totals (§§6.1–6.2), headers, statistics, counts, weights and the check (§7.1), round labels and the round test (§7.2), and the certified separator at every admissible (a, Q, b, K) (§7.3). This roadmap writes their costs in the bit language and their instance at the mesoscopic constants, and defines no test of its own.
- NoPatchRuleByDiagonalizationPartVII: the facts on multisets of values (§0.1) and configurations of kits (§§1.1 and 1.3).
- PlanarPricesInPositiveCharacteristic §2.2: environments, tests, partitions into connected blocks, k-sparseness, cuts and separator schemes, amounts and the classes (b), (f) and (g); §2.4: the input (d_m).
- ArithmeticTensorPricesPartII §8.1: soups, hosts, their smallness and fastness of types A and B, and the input (d).

Statements of the suppliers whose routes are written here. NoPatchRuleByDiagonalization names (GA), (MS) and (I3_φ) in its §§4.1 and 4.3 and assigns their routes to this part, and with them the regularity of looms and their passage to soups (its §3.5): 1.3, 3.3 and 11.1 write those routes, and Layer 5 the passage. PlanarPricesInPositiveCharacteristic §2.2(f) and (g) state (GA) and (MS) with route outlines; PlanarPricesInPositiveCharacteristic §2.4 (d_m), modulo m, and ArithmeticTensorPricesPartII §8.1(d), in the dyadic reading, state the implication proved here with locators and without the classes as hypotheses, and NoPatchRuleByDiagonalization §4.3(b) derives these two from (I3_φ) and the classes.

Not in this part: the supply of the classes and of the inputs to the final statement, and phase B with its use of socket charges (NoPatchRuleByDiagonalizationPartX); the routes of (SR) (NoPatchRuleByDiagonalizationPartII) and of the separator at general constants (NoPatchRuleByDiagonalizationPartIII). No explicit value of T₀ is stated: it is the threshold of CP_φ at (10^1300, peak + 10^10, 100).

## Exact supplier contracts

### From Mathlib

- `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`): a connected simple graph on a type V has Nat.card V ≤ Nat.card of its edge set + 1 (5.2).
- `Finsupp` and `Finsupp.support_add` (`Mathlib/Data/Finsupp/Defs.lean`, `Mathlib/Algebra/Group/Finsupp.lean`): socket charges over any set of keys, with load the size of the support, subadditive (Layer 4).
- `Multiset`, `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `finsum`: multisets of rows, records and labels and the finite sums of values (Layers 4–6, 8).
- `Nat.clog` (`Mathlib/Data/Nat/Log.lean`): binary presentations (Conventions, 2.1, 6.1); with `Nat.le_pow_clog` there and `Nat.testBit_eq_false_of_lt` (`Mathlib/Data/Nat/Bitwise.lean`), the injectivity of the binary presentation in the Lean file.
- `Nat.testBit` and `Int.testBit`: binary and two's-complement digits (Conventions, 1.1); `LinearMap`: the linear forms of a map limited by k (the class (SR)); `Real` and `finsum`: values in a reading (Conventions, 5.4, 11.1).

### From Tau Ceti

- Nothing at the pin: Tau Ceti has no derivations of bits by Boolean gates and no presentations of sets by codes of bits (the bit language of NoPatchRuleByDiagonalization §1.4; the `TauCeti.Propositional.Derivable` of Tau Ceti is derivability of clauses by resolution, another notion), and no soups, looms or port maps. The cube enters through NoPatchRuleByDiagonalizationPartII §5.1.

### From TauCetiRoadmap.NoPatchRuleByDiagonalization

- §1.1 and §1.2: readings, ω_φ, μ_φ, nearness and its calculus, in particular (b)(ii), the sum of at most 2^k terms each err(n)-near (8.3).
- §1.3: scales and the existence of large ones (Layer 0, 3.2, 6.1).
- §1.4: derivability, presentations, easy maps, emissions and their monotonicity (Layers 1, 2, 4, 6, 8 and 9).
- Layer 2 and §2.3: port maps, their connectedness and induced maps, and cuts of shrink a and block size K for given names (Layer 5; Layer 2 also in 7.1).
- §3.1: wirings, pin counts, and the values of soups and hosts in a reading (5.4, 6.1, 8.2, 10.1).
- §3.3: sockets, balance and realisation, with (a)(i) (Layers 4–7).
- §3.4: kits, configurations, costs, cost gates, κ_φ, bundle values, slabs, compressions and CP_φ (Layers 6–9, 11).
- §3.5: looms, woven labellings, weavable and valid multisets and loom values (Layers 5, 6, 9).
- §4.1: budgets and the classes (SR), (GA), (MS) as named statements (Layers 1, 3, 5, 7, 10); §4.2: PA_φ; §4.3: (I3_φ) and its relations (a)–(b) with the suppliers (Layer 11).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII

- §5.1: for a panel with a + L·n terminals at every processor, the cable assembly joining the cable stub (p, j, k) to (ν(p, j), j, n − 1 − k): (a) constancy of functions unchanged across every coordinate, (b) connectedness for n ≥ 1, (c) limitation by 2^L·L = N·L (7.1, 7.2). §4.3 is the route of (SR), named in the Conventions only.

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII

- §1.2 (parent labels for M and the parent test), §2.1 (rows and the sum check), §2.2 (the sum scheme for (M, B), here B = 4, with rows for (M, 4M, 4M + 1)), §5.1 (Hit_C at C = 1024), §6.1 (masked environments), §6.2 (systems in block totals and their test), §7.1 (headers (κ, vol, deg, θ) ∈ [M] × [M + 1] × [4M + 1] × [M]^1024, the 3074 statistics, counts, weights and the check), §7.2 (round labels, the round test and the merge key) and §7.3 (labels for (M, t), the test for Q and the key κ_t; and, for a, b, Q, K with 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K and t = 4096b, a separator scheme for (M, a, K)) (Layers 2–3).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV

- §§1.3, 1.4, 1.5 and 1.8: one gate and the connectives, quantifiers, composition with easy maps, presented values (1.2, 9.3, 10.1).
- §§2.1–2.3: presentations, their fastness and easy maps into them (Layers 1, 2, 4, 6, 9, 10).
- §§3.3–3.5: bounded arithmetic, recognition of numerals and numbers of codes (1.3, 9.3, 10.1).
- §§4.2 and 4.6: emissions (the zero vector at cost 0, single entries for k ≥ 1, dense emissions, sums) and loads (Layer 4, 5.4, 10.1).
- §6.4: the slab theorem (8.1). §8.1: the order of monomials at a scale (Layer 0).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartV

- §0.1: pins fast at B(10^8), headers at B(10^9), cable contents at B(peak + 10^8) and arguments of a host at B(peak + 10^9), at every width (8.1, 9.3).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII

- §0.1, the facts (M1)–(M5) on multisets of values, (M3) in particular (5.4, 6.5, 7.1, 7.2); §1.1, a configuration's realisations are panels with distinct sockets at distinct darts and its records are distinct (7.2); §1.3, a nonzero balanced multiset with at most one root is a configuration at exactly one input (6.5).

### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII

- §0.1: a port map realises the sockets ((c, i), (λ_i, p_i)) of a family of environments if and only if each is the environment of the labelling by centres (5.4, and the Checks of 4.3).

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §2.2: environments and tests, partitions into connected blocks, k-sparseness and the cut size, cuts and separator schemes (e), amounts, and the classes (b), (f) and (g) (Conventions, Layers 1–3, 5 and 7); §2.4: the input (d_m), compared in 11.1.

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §8.1: soups and their validity, group sparsity, smallness and fastness of types A and B; hosts and fast hosts (|F| ≤ 1, derivable with width B(50) and cost B(10^1200) from the bits of the argument) (5.3, 5.4, 8.1, 10.1); the input (d), compared in 11.1.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI (Lean 4 with Mathlib), commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Files of the folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal cited by declaration: SeparatorGraded, SeparatorNumeric, SeparatorFast, SeparatorMeso, MesoSpec, SeparatorConstruction, SeparatorSpec, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed, HostCodec, DiskCable, DiskSpec and Final; and lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean.
