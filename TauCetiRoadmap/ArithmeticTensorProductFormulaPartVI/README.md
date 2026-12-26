# Roadmap: arithmetic tensor product formula, part VI

**Summary.** The ten-part family this roadmap belongs to serves three end goals, each stated given named inputs: for elliptic curves over ℚ, that every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and that the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); and finiteness of Ш for abelian varieties over number fields (TateShafarevichFiniteness). This part serves them through ArithmeticTensorProductFormulaPartVII, whose layer-by-layer compression of networks (the *press*) is to prove one input of the induction on the dimension in ArithmeticTensorProductFormulaPartIX; that induction gives flats over ℚ in every dimension, from which ArithmeticTensorProductFormulaPartIII derives the arithmetic statements. This roadmap holds the geometric half of the press, which uses no circuit and no arithmetic.

A *fabric* is a finite port graph on positions (base, lane), the lanes a finite abelian group acting by translation, with natural widths on the cable ends; its *potential* a·W + b·V weighs the total width W against the spread V of the loads. A *move* regroups a fabric whose lanes carry k pack bits, by a pattern read off a bounded neighbourhood of each base, and pays for each box by *quotes*: cost bounds valid against every member, within given caps, of a class 𝒞 of pseudometrics (ArithmeticTensorPricesPartII) on the sites of a small market. The family's case is 𝒞_ℚ, the wire pseudometrics of dual-test prices over ℚ. No statement assumes that a flat exists or fails.

The headline theorems:

- *Certificates.* A move whose pattern has, on every good fabric, a bill with refresh flag r ∈ {0, 1} and surcharge G is sound for a cost from the weight (a, b) to the weight (a′, b′) with factor ρ once a′(0.99999 + 1601r + 2·10⁻⁶) + 32b′αr ≤ ρa and a′Gδ(k) + b′α(2rδ(k) + 3(1 − r)) ≤ ρb. Here k is its pack size, δ(k) = (72(k + 1)/2^k)^(1/2), and α = (1 + 2A)·#S·(#C)^(1/2) for the value A of the cost at its market, with S the sites and C the nodes per cell.
- *The waist.* If d ≤ 1 is a member of a class on a nonempty finite set and d(a, b) ≥ 0.999, d(a, c) ≤ 1/2 and d(b, c) ≤ 1/2, then d(c, y) ≤ 0.99 for every point y.
- *Strategies from meshes.* Let 𝒞 be a class and fix a cost. If some 𝒞-mesh on M ≥ 2 points with d directions has max(2, d)^(20·4^m) ≤ M for some m with 1.000001^m > 10⁴, in particular if 𝒞 has meshes on at least max(2, d)^r points for every r ≥ 1, there is a strategy: m shrinking moves and one move refreshing from the mesh, sound with factors 1 and 1/4.
- *Mixers.* Let n = h + k. Some N = (n + l + 1)·2^k additive bijections (𝔽₂^h × 𝔽₂^l) × 𝔽₂^k → 𝔽₂^n × 𝔽₂^l fixing the low part form a deck: a fabric on the lanes 𝔽₂^n × 𝔽₂^l, repacked along any such bijection whose total bank is at most that of every member, is mixed (loss ≤ 8(k + 1)·energy).

ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII supply the classes of pseudometrics, the class 𝒞_ℚ and the CN inequality behind the waist; BooleanFunctionAnalysis and FourierDeligneTransform the Walsh calculus of the mixers; RegretMinimizationAndEquilibria, through multiplicative weights against best responses, the short deck.

## How to read the build

Layer 1 sets up packets, fabrics, the potential and mixedness; Layer 2 Walsh sums, mixers, the short deck and the mixed repacking; Layer 3 markets, patterns, quotes, sound moves and strategies; Layer 4 bills, which certify soundness; Layers 5 and 6 the moves that shrink by a midpoint discount and refresh from a mesh; Layer 7 strategies from meshes; Layer 8 the comparison with the manuscripts. Each layer ends with its examples and the dependencies of its sections.

## Conventions

- **Sources and status.**
  - OAI26lib is the collection's Lean library, read as text at commit 25d68c0. Locators are paths under lean/OAI/NumberTheory/HeckeWeil/Flats with declaration names: Pr is its folder Press, G is Press/Geo and Euc is Flats/Euc; TS is lean/OAI/NumberTheory/Transcendence/Schanuel. "Proved in OAI26lib" means a closed term there. Its identifiers appear only in locators, unbackticked; the declarations of `Suggested.lean` have names of this roadmap's own, and five of them, `LaneFabric.vol`, `LaneFabric.rate`, `LaneFabric.energy`, `LaneFabric.loss` and `LaneMixer.bank`, end in the word OAI26lib uses for the same quantity.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections.
  - *T2*, as a cited roadmap of the family uses it for one of its sections: the statement is exact and the route is that of its formal source, with the main steps named in order and what each takes; the detailed proof is the source's, at the files named there.
  - ATG and OAI26 are unrefereed manuscripts, cited by printed numbers in Layer 8 only; no statement rests on them.
- **Bits and packets.** 𝔽₂ = ZMod 2, and 𝔽₂^k is the group of functions Fin k → 𝔽₂, with coordinates 0, …, k − 1 and unit vectors e_j. The maps τ_u, the heads H_u and the packets P_u(r) are defined in 1.1.
- **Counting.** #X is the number of elements; empty sums are 0; for naturals a and b, ⌊a/b⌋ is their quotient rounded down, with ⌊a/0⌋ = 0, and a quotient written without these brackets is a quotient of real numbers; [P] is 1 if P holds and 0 otherwise.
- **Pseudometric families and classes.**
  - A *pseudometric family* 𝒞 assigns to each nonempty finite set S a set 𝒞(S) of pseudometrics on S, its *members* on S. A *class* is a pseudometric family with the four properties of ArithmeticTensorPricesPartII §6.2: closed in each ℝ^(S×S), stable under pull-back along maps of finite sets and under positive multiples, allowing a point to be inserted at every fraction of a segment, and with members satisfying the two laws of ArithmeticTensorPricesPartII §6.1, Busemann convexity and the crossing inequality. `Suggested.lean` restates these as `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsPseudometricClass`.
  - For a field K, 𝒞_K(S) is the set of wire pseudometrics d_p of the dual-test prices p over K on the set S of sites (ArithmeticTensorPricesPartII §8.4). Its members are pseudometrics (PlanarPricesInPositiveCharacteristic §1.2(a)), and 𝒞_K is a class: it is closed, by the compactness of ArithmeticTensorPricesPartII §8.4(c); stable under pull-backs and positive multiples, by the API of PlanarPricesInPositiveCharacteristic §1.2; it allows insertion at every fraction, by the extension of ArithmeticTensorPricesPartII §8.4(c) with the triangle inequality; and its members satisfy the two laws of ArithmeticTensorPricesPartII §6.1, by ArithmeticTensorPricesPartII §8.4(a). Step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2 assembles these for every field K, and step 5 of the route of ArithmeticTensorPricesPartII §8.4 does the same for ℚ.
  - A *price* on a finite set S is a dual-test price over ℚ on S. The family's statements about prices are those for 𝒞 = 𝒞_ℚ. Sections 3.5, 5.2, 5.3, 5.5, 6.1, 6.5, 7.1 and 7.4 write that case out beside the general form; elsewhere it is read off by putting 𝒞 = 𝒞_ℚ. A quote against prices depends on a price only through its wire pseudometric.
- **The law class of OAI26lib.** OAI26lib states shrinking and the strategies with its class of laws of dual-test prices as a hypothesis (TS/TensorPrice/Basic.lean, Laws). That class also contains the planar statement ArithmeticTensorPricesPartII §8.4(d), and OAI26lib installs it by a closed term (lean/OAI/NumberTheory/HeckeWeil/T/Exact/Laws.lean, Laws.hwAssembled, used in the file Proof.lean of the folder Flats). The press uses three of its fields, wire laws, compactness and insertion, which are ArithmeticTensorPricesPartII §8.4(a) and (c); here they enter only through the class properties of 𝒞_ℚ.
- **Flats.** A flat over ℚ in dimension n is a dual-test price over ℚ on ℝ^n whose wire pseudometric is the Euclidean distance (Euc/Frame.lean, Flat). No statement of this roadmap has a flat, or the absence of one, among its hypotheses. OAI26lib's strategy class (3.8(f)) does, and 7.4 says what this roadmap proves about its conclusion.
- **Lean.** Backticked names are Mathlib's, Tau Ceti's, or declarations of this roadmap's `Suggested.lean`, which states the short deck (2.5), the mixed repacking (2.7) and the waist (5.2) with the definitions they need. There 𝔽₂^k is `Fin k → ZMod 2`; a port of D is `Sum.inl d` for (d, out) or `Sum.inr d` for (d, in); a role is a port or `none` for ∗; a pseudometric family is a set `C I` of real functions of pairs on each nonempty finite type `I`.
- **Clause labels.** A section keeps the clause labels ((e), (iii), (j)) by which the later parts of the family cite it, as 5.2(e), 6.3(iii) or 5.5(j); the table under Downstream consumers matches the family's other numbering of this part with these sections.

## Layer 1: packets and lane fabrics

This layer defines the dyadic packets of the pack bits, fabrics on lane groups with their potential, the packet errors that measure how unevenly a fabric loads its packets, and repacking along an additive change of lanes.

### 1.1 Packets of 𝔽₂^k

For u ≤ k let τ_u : 𝔽₂^k → 𝔽₂^k set the coordinates of index below u to 0 (`dyadicHead`). The *heads of level u* are H_u = {r : τ_u(r) = r}, the vectors whose coordinates below u vanish (`dyadicHeads`), and the *packet of level u with head r* is P_u(r) = {x : τ_u(x) = r} (`dyadicPacket`).

Prove:

- (iii) For u ≤ k and r ∈ H_u: #P_u(r) = 2^u and #H_u·2^u = 2^k; the packets P_u(r), r ∈ H_u, partition 𝔽₂^k; P_u(0) is a subgroup and P_u(r) = r + P_u(0); and for u < k, P_(u+1)(0) is the disjoint union of P_u(0) and e_u + P_u(0).

Route. τ_u is additive and idempotent, so P_u(0) is its kernel and P_u(r) = r + P_u(0) for r in its image H_u. A vector of P_(u+1)(0) lies in P_u(0) or in e_u + P_u(0) according to its coordinate u, so induction on u gives #P_u(0) = 2^u, and the partition gives #H_u = 2^(k−u).

API, proved here:

- τ_u is additive, τ_0 is the identity, τ_u = 0 for u ≥ k, and τ_v∘τ_u = τ_(max(u, v)).
- For every function f on 𝔽₂^k: the sum over r ∈ H_u of the sums over P_u(r) is the sum over 𝔽₂^k, and the sum of f over P_u(τ_u(x)) is the sum of z ↦ f(z + x) over P_u(0).
- P_0(x) = {x}, and P_u(r) is empty when r ∉ H_u.

**Checks.**

- *Which bits vary.* For k = 2, writing x = (x_0, x_1): H_1 = {(0, 0), (0, 1)} and P_1((0, 1)) = {(0, 1), (1, 1)}, so P_1(0) = {0, e_0} and P_1(0) = P_0(0) ⊔ (e_0 + P_0(0)). With the coordinates of index at least u cleared instead, P_1(0) would be {0, e_1}, and the recursion through e_u would fail.
- *k = 0.* 𝔽₂^0 has one vector, H_0 = P_0(0) = {0}, and #H_0·2^0 = 1 = 2^0.

*Needs:* Mathlib `ZMod.card`, `Fintype.card_fun`.

Locators: Pr/Lane.lean (top, heads, packet, card_packet, card_heads, sum_packet_succ), proved in OAI26lib.

*Status:* T1.

### 1.2 Frames and fabrics

Let D (directions) and B (bases) be finite sets and X a finite abelian group (lanes); the positions are B × X. A *port* is (d, out) or (d, in) with d ∈ D, and rev exchanges out and in. A *frame* (`PortFrame`) assigns to each base b and port p a base b′ and a lane x′, and moves the positions by send_p(b, x) = (b′, x′ + x); it is *good* if send_(rev p)∘send_p is the identity for every port p. The walk along a list of ports applies the send maps in order. A *fabric* (`LaneFabric`) is a frame with a width w(z, p) ∈ ℕ at each position z and port p; it is *good* if its frame is good and w(z, p) = w(send_p(z), rev p) for all z and p.

API, proved here:

- On a good frame every send_p is a bijection of the positions with inverse send_(rev p). For each port p the map ν(·, p) sending b to the base of send_p(b, 0) is a bijection of B, with inverse ν(·, rev p).
- send_p commutes with translations of the lanes: send_p(b, x + y) = send_p(b, x) + (0, y).
- Walks concatenate, and on a good frame the walk along the reversed list of reversed ports undoes a walk.

**Checks.**

- *Goodness of a frame.* One base, D = {d}, X = ℤ/3. The frame with lane 1 at (d, out) and lane 2 at (d, in) is good, since x + 1 + 2 = x. With lane 1 at both ports, send_(d, in)∘send_(d, out) adds 2 and the frame is not good.
- *Goodness of a fabric.* On that good frame, widths 1 at (d, out) and 0 at (d, in) do not form a good fabric: the in-width at the far end of each cable would have to be 1.

*Needs:* Mathlib `AddCommGroup`, `Fintype`.

Locators: Pr/Net.lean (Port, rev, Frame, Fabric, send, Good, walk), proved in OAI26lib.

*Status:* definitions; T1 for the API.

### 1.3 The potential

For a fabric put load(z) = Σ_p w(z, p); W = Σ_z Σ_d w(z, (d, out)); total(b, p) = Σ_x w((b, x), p) and mean(b, p) = total(b, p)/#X. A base b is *live* if Σ_p total(b, p) > 0; n = #(live bases)·#X; level = ⌊Σ_b Σ_p total(b, p)/n⌋ + 1, a natural number, equal to 1 when n = 0; energy = Σ_z load(z)² (`LaneFabric.energy`); V = (n·energy)^(1/2). A *weight* is a pair (a, b) of reals with a ≥ 1 and b ≥ 0, and the *potential* at it is a·W + b·V. The *roles* are the ports and a symbol ∗; vol(z, ∗) = load(z) and vol(z, p) = w(z, p) (`LaneFabric.vol`); rate(b, ∗) = Σ_p mean(b, p) and rate(b, p) = mean(b, p), so that every rate is the mean over the lanes of the volume of its role (`LaneFabric.rate`).

Prove:

- (i) On a good fabric Σ_z load(z) = 2W.
- (ii) W is at most the potential at every weight, and n ≤ #(B × X).

Route. (i) Each in-width at z is the out-width at the far end of its cable, and send_(d, in) is a bijection of the positions, so Σ_z w(z, (d, in)) = Σ_z w(z, (d, out)). (ii) a ≥ 1, W ≥ 0 and b·V ≥ 0; at most #B bases are live.

API, proved here:

- On a good fabric, total(ν(b, p), rev p) = total(b, p), hence rate(ν(b, p), rev p) = rate(b, p).
- Σ_ρ rate(b, ρ) = 2·rate(b, ∗), the sum over the 2·#D + 1 roles.
- On a good fabric n·level ≤ 2W + n, and Σ_b rate(b, ∗) ≤ level·#(live bases), with equality only when every base is dead; rates vanish at dead bases.

**Checks.**

- *A two-lane loop.* One base, D = {d}, X = ℤ/2, lane 1 at both ports (a good frame), and width 1 at every position and port. Then load = 2 at both positions, W = 2 and Σ load = 4 = 2W; n = 2, level = ⌊4/2⌋ + 1 = 3, energy = 8, V = 4, and the potential at (1, 1) is 6. A W counting both ports would be 4 and break (i).
- *The empty fabric.* All widths 0: n = 0, level = ⌊0/0⌋ + 1 = 1, V = 0, and every potential is 0.

*Needs:* §1.2; Mathlib `Real.sqrt`.

Locators: Pr/Net.lean (load, W, total, mean, live, n, level, energy, V, potential, vol, rate); Pr/Facts.lean, proved in OAI26lib.

*Status:* definitions; T1.

### 1.4 Packet errors and mixed fabrics

Let the lanes be X = Y × 𝔽₂^k with Y a finite abelian group; the last k coordinates are the pack bits, and the positions are (b, y, i). For a base b, role ρ, u ≤ k, y ∈ Y and r ∈ H_u, the *packet error* is Δ(b, ρ, u, y, r) = Σ_(i∈P_u(r)) (vol((b, y, i), ρ) − rate(b, ρ)) (`LaneFabric.packetError`). The *loss* (`LaneFabric.loss`) is the sum of Δ² over the bases, roles, u = 0, …, k, y ∈ Y and r ∈ H_u. The fabric is *mixed* (`LaneFabric.IsMixed`) if loss ≤ 8(k + 1)·energy.

API, proved here:

- For each b, ρ and u, the packet errors summed over y ∈ Y and r ∈ H_u vanish, since the rate is the mean over the lanes.
- At level u the sum of the squared errors over y and r is at most 2^u·Σ_x vol((b, x), ρ)², so loss ≤ 2^(k+1)·Σ_b Σ_ρ Σ_x vol((b, x), ρ)².

**Checks.**

- *Lane-independent widths.* A fabric whose widths do not depend on the lane has loss 0 and is mixed.
- *An unmixed fabric.* Y = 0, one base, D = {d}, lane 0 at both ports (a good frame), and width 1 at both ports at the 2^(k−1) slots with last pack coordinate 0, width 0 elsewhere. Then energy = 2^(k+1), rate(b, ∗) = 1 and the two port rates are 1/2. At each level u < k every packet lies in one half, so the squared errors of ∗ sum to 2^(k+u) and those of each port to 2^(k+u−2); level k contributes 0. Hence loss = (3/2)·2^k·(2^k − 1). For k = 6 this is 6048 ≤ 8·7·128 = 7168, so the fabric is mixed; for k = 7 it is 24384 > 8·8·256 = 16384, so the fabric is not mixed. The mixed repacking (2.7) repairs it.

*Needs:* §§1.1, 1.3.

Locators: Pr/Net.lean (err, loss, Mixed), proved in OAI26lib.

*Status:* definitions; T1 for the API.

### 1.5 Repacking along an additive bijection

For an additive bijection σ : X′ → X of finite abelian groups and a fabric f on lanes X, the fabric *f repacked by σ* (`LaneFabric.repack`) has lanes X′. Its frame assigns to (b, p) the base b′ and the lane σ⁻¹(x′) when the frame of f assigns b′ and x′, and its widths are w′((b, x), p) = w((b, σ(x)), p).

Prove:

- (iv) Repacking keeps goodness, the totals, means and rates, W, the energy, the number n of live positions, the level, V and every potential.

Route. σ is additive and bijective, so the send maps of the repacked fabric are those of f conjugated by the identity of B times σ, and every sum over positions is reindexed by σ.

API, proved here: repacking along the identity is the identity, and repacking along σ and then along σ′ is repacking along σ∘σ′.

**Checks.**

- *Additivity is used.* On X = X′ = ℤ/4, the bijection exchanging 1 and 2 conjugates the translation x ↦ x + 1 into the map 0 ↦ 2, 1 ↦ 3, 2 ↦ 1, 3 ↦ 0, which is not a translation, so no frame on X′ realises it.

*Needs:* §§1.2, 1.3; Mathlib `AddEquiv`.

Locators: Pr/Pack.lean, proved in OAI26lib.

*Status:* T1.

### Examples

The loop on ℤ/2 of 1.3; the half-loaded pack of 1.4 at k = 6 and k = 7; repacking by a permutation of the pack coordinates.

### Dependencies

1.1 needs Mathlib only. 1.2 needs Mathlib only. 1.3 needs 1.2. 1.4 needs 1.1 and 1.3. 1.5 needs 1.2 and 1.3.

## Layer 2: Walsh sums and linear mixers

This layer computes packet sums on 𝔽₂^n × 𝔽₂^l by the Walsh transform, finds a short deck of linear changes of coordinates (mixers) that spread every function evenly over the packets, and deduces that repacking a fabric by the best mixer of the deck makes it mixed.

### 2.1 Characters of 𝔽₂^h × 𝔽₂^l

On Γ = 𝔽₂^h × 𝔽₂^l the *character* of x is χ_x(y) = (−1)^(x·y), the dot product taken on both factors (`laneCharacter`), and the unnormalised transform of f : Γ → ℝ is f̂(x) = Σ_y χ_x(y)·f(y). Through the bijection of Γ with the functions Fin h ⊕ Fin l → 𝔽₂ (Mathlib `Equiv.sumArrowEquivProdArrow`), χ_x is Tau Ceti's `TauCeti.walsh` at the support of x, and f̂(x) is 2^(h+l) times `TauCeti.walshCoeff` of f at that support.

Prove:

- (i) χ_x(y + z) = χ_x(y)·χ_x(z) and χ_x(y) = χ_y(x); Σ_y χ_x(y) = 0 for x ≠ 0; Σ_w χ_w(x)·χ_w(y) = #Γ·[x = y]; Σ_w χ_w(x)·f̂(w) = #Γ·f(x); #Γ·Σ_x f(x)·f(a + x) = Σ_w χ_w(a)·f̂(w)²; Σ_w f̂(w)² = #Γ·Σ_x f(x)²; f̂(0) = Σ_x f(x).
- (ii) If s is a finite subset of an abelian group with s + y = s for every y ∈ s, and c is a real function on the group with c(x + y) = c(x)·c(y), then Σ_(x∈s) c(x) ≥ 0; it is #s or 0.

Route. (i) is BooleanFunctionAnalysis §§1.1–1.4 with ι = Fin h ⊕ Fin l: multiplicativity, symmetry and orthogonality from §1.1, inversion from §1.2 (`TauCeti.sum_walshCoeff_mul_walsh`), the correlation identity from §1.4 for f with itself, expanded by §1.2, and its value at a = 0, Plancherel, from §1.3 (`TauCeti.expect_mul_eq_sum_walshCoeff`); f̂(0) = Σ f by definition. (ii) A nonempty such s contains, with y, every multiple of y; being finite it contains 0 and −y, so it is a finite subgroup. If σ = Σ_s c ≠ 0, translating by y ∈ s gives σ·c(y) = σ, so c = 1 on s and σ = #s. For characters this is Mathlib's `AddChar.sum_eq_ite`.

**Checks.**

- *One bit.* h = 1, l = 0, f = (3, 1) at (0, 1): f̂(0) = 4 and f̂(1) = 2. Plancherel reads 16 + 4 = 20 = 2·(9 + 1), and the correlation at a = 1 reads 2·(3·1 + 1·3) = 12 = 16 − 4. With the averaged coefficients of `TauCeti.walshCoeff` in place of f̂ (2 and 1), the left side of Plancherel would be 5, not 20.
- *(ii) needs closure.* s = {1} in ℤ/2 and c = χ_1 give the sum −1. In ℤ the only nonempty such s is {0}, where the sum is c(0) ∈ {0, 1}, as c(0) = c(0)².

*Needs:* BooleanFunctionAnalysis §§1.1–1.4; Tau Ceti `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff`; Mathlib `Equiv.sumArrowEquivProdArrow`.

Locators: Pr/Walsh.lean (ch_vanish; delta; inversion; corr; energy; ch_positive), proved in OAI26lib.

*Status:* T1.

### 2.2 Sums over a subgroup and over its cosets

Let H be a subgroup of Γ, that is a subspace over 𝔽₂ (Mathlib `AddSubgroup.toZModSubmodule`), and H^⊥ the set of the w with χ_w = 1 on H.

Prove:

- (a) Σ_(h∈H) χ_w(h) is #H if w ∈ H^⊥ and 0 otherwise.
- (b) For f : Γ → ℝ let g(x) = Σ_(h∈H) f(x + h). Then ĝ = #H·f̂ on H^⊥ and ĝ = 0 elsewhere.
- (c) #Γ·Σ_K (Σ_(x∈K) f(x))² = #H·Σ_(w∈H^⊥) f̂(w)², the outer sum over the cosets K of H.

Route. (a) is Tau Ceti `Submodule.sum_addChar_dotProduct` at R = 𝔽₂ and ι = Fin h ⊕ Fin l, for the code H and the character of 𝔽₂ with value −1 at 1, which is primitive; H^⊥ is the Euclidean dual of H. It is also FourierDeligneTransform §0.2, the transform of the indicator of a subspace, at k = 𝔽₂, Λ = ℝ and that character, which is nondegenerate because −2 is a unit of ℝ; Γ is its own dual through the dot product. (b) g is #Γ times the normalised convolution (BooleanFunctionAnalysis §1.4) of f with the indicator of H, whose coefficient at the support of w is Σ_(h∈H) χ_w(h)/#Γ, and (a) applies. (c) g is constant on each coset, with value its coset sum, so Σ_x g(x)² = #H·Σ_K (Σ_(x∈K) f(x))²; combine with the identity Σ_w ĝ(w)² = #Γ·Σ_x g(x)² of 2.1(i) and with (b).

**Checks.**

- *Extreme subgroups.* For H = 0, (c) is the identity Σ_w f̂(w)² = #Γ·Σ_x f(x)²; for H = Γ it reads (Σ f)² = f̂(0)².
- *H^⊥, not H.* Γ = 𝔽₂², H = {(0, 0), (1, 0)}, so H^⊥ = {(0, 0), (0, 1)}, and f the indicator of H. The coset sums are 2 and 0, so the left side of (c) is 4·4 = 16; f̂(w) = 1 + (−1)^(w_0) gives f̂ = 2 at (0, 0) and (0, 1), and the right side is 2·(4 + 4) = 16. Summing over H instead of H^⊥ would give 2·(4 + 0) = 8.

*Needs:* §2.1; BooleanFunctionAnalysis §1.4; FourierDeligneTransform §0.2; Tau Ceti `Submodule.sum_addChar_dotProduct`; Mathlib `AddSubgroup.toZModSubmodule`.

Locators: deduced here. OAI26lib has (a) as the penalty of a mixer (Pr/Greedy.lean, loss) and reaches 2.6(i) through the correlation identity instead of (c) (Pr/Discrepancy.lean, mass_corr, dispersion_eq).

*Status:* T1.

### 2.3 Mixers and their penalties

A *mixer of type (n, h, k, l)* (`LaneMixer`) is an additive bijection μ : (𝔽₂^h × 𝔽₂^l) × 𝔽₂^k → 𝔽₂^n × 𝔽₂^l with μ((0, s), 0) = (0, s) for every s ∈ 𝔽₂^l. For a character w of 𝔽₂^n × 𝔽₂^l and u ≤ k, the *penalty of level u* is ℓ_u(μ, w) = Σ_(i∈P_u(0)) χ_w(μ((0, 0), i)), and the *penalty* of μ at w is L(μ, w) = Σ_(u=0,…,k) ℓ_u(μ, w) (`LaneMixer.penalty`).

Prove:

- A mixer of type (n, h, k, l) exists exactly when n = h + k.
- ℓ_u(μ, w) is 2^u if χ_w is 1 on μ({0} × P_u(0)) and 0 otherwise.
- (i) 0 ≤ ℓ_u ≤ 2^u and 0 ≤ L ≤ (k + 1)·2^k; L(μ, 0) = 2^(k+1) − 1 for every mixer.

Route. The two groups have 2^(h+l+k) and 2^(n+l) elements, and for n = h + k regrouping the coordinates gives a mixer. ℓ_u is the sum of the character χ_w∘μ over the subgroup {0} × P_u(0), which is 2^u or 0 by 2.1(ii) or 2.2(a); the bounds follow, with Σ_(u≤k) 2^u = 2^(k+1) − 1 ≤ (k + 1)·2^k.

**Checks.**

- *One pack bit.* n = k = 1, h = l = 0: the only mixer is the identity of 𝔽₂. At w = 1, ℓ_0 = 1 and ℓ_1 = 1 + (−1) = 0, so L = 1; at w = 0, L = 1 + 2 = 3 = 2² − 1. A penalty summing over all of 𝔽₂^k instead of P_u(0) would not depend on u.

*Needs:* §§1.1, 2.1, 2.2; Mathlib `AddEquiv`, `Equiv.sumArrowEquivProdArrow`.

Locators: Pr/Lane.lean (Mix, Mix.nonempty); Pr/Greedy.lean (loss; total), proved in OAI26lib.

*Status:* definitions; T1.

### 2.4 The greedy mixer

Prove:

- (ii) Let n = h + k. For every p ≥ 0 on the nonzero characters of 𝔽₂^n × 𝔽₂^l, some mixer μ has Σ_(w≠0) p(w)·L(μ, w) ≤ (k + 1)·Σ_(w≠0) p(w).

Route. By induction on j ≤ k some mixer has Σ_w p(w)·ℓ_u(μ, w) ≤ Σ_w p(w) for every u ≤ j; at j = 0 this holds with equality, as ℓ_0 = χ_w(0) = 1. For the step from j to j + 1, take b in the domain whose pack coordinate j is 1 and compose μ with the shear x ↦ x + [x_j = 1]·(e_j + b), x_j being the pack coordinate j and e_j the unit vector of the pack. The shear is an additive involution fixing every ((0, s), 0) and every point of P_j(0), so the new mixer μ′ has the same penalties at the levels up to j. Since P_(j+1)(0) = P_j(0) ⊔ (e_j + P_j(0)) and μ′(e_j) = μ(b), ℓ_(j+1)(μ′, w) = ℓ_j(μ, w)·(1 + χ_w(μ(b))). For w ≠ 0 the sum of χ_w(μ(b)) over the b with b_j = 1 is at most 0: the sum over all b vanishes, and the sum over the subgroup b_j = 0 is at least 0 by 2.1(ii). So some such b has Σ_w p(w)·ℓ_j(μ, w)·χ_w(μ(b)) ≤ 0, and the weighted penalty of μ′ at level j + 1 is at most that of μ at level j. Sum over the k + 1 levels.

**Checks.**

- *Two pack bits.* k = 2, h = l = 0: the mixers are the six linear bijections of 𝔽₂². For a nonzero character w, ℓ_2 = 0 and ℓ_1 = 2·[χ_w(μ(e_0)) = 1]. Exactly one nonzero w is orthogonal to the nonzero vector μ(e_0), so for p = 1 on the three nonzero characters every mixer has Σ_w L(μ, w) = 3 + 2 = 5 ≤ 3·3 = 9. For p concentrated on one w, a mixer with χ_w(μ(e_0)) = −1 gives L = 1.

*Needs:* §§1.1, 2.1, 2.3.

Locators: Pr/Greedy.lean (greedy), proved in OAI26lib.

*Status:* T1.

### 2.5 A short deck of mixers

Prove:

- (iii) Let n = h + k and N = (n + l + 1)·2^k. There are mixers μ_1, …, μ_N with Σ_t L(μ_t, w) ≤ 4N(k + 1) for every w ≠ 0 (`exists_laneMixer_deck`).

A *deck* of type (n, h, k, l) is a fixed choice of such mixers (`IsMixerDeck`).

Route. Apply rows against best responses at ε = 1 (RegretMinimizationAndEquilibria §2.3, multiplicative weights against best responses). The rows are the mixers, the columns the nonzero characters, the payoff is L ∈ [0, R] with R = (k + 1)·2^k by 2.3(i), and v = k + 1 by 2.4, applied to the weights of a probability vector on the columns. There are at most 2^(n+l) ≤ e^(n+l) columns (Mathlib `Real.add_one_le_exp`), so N ≥ (R/v)·ln #columns; hence some N mixers have Σ_t L(μ_t, w) ≤ 3N·v ≤ 4N·v for every w ≠ 0. If n + l = 0 there is no nonzero character and any N mixers do. OAI26lib runs the same potential argument directly, with step 1/(2(k + 1)·2^k) and e^x ≤ 1 + 2x on [0, 1/2].

The additive regret bound of Hedge (RegretMinimizationAndEquilibria §1.2) is not used: it bounds the average penalty by v + R·(ln #columns/(2T))^(1/2), which is at most 3v only for T ≥ (R/v)²·ln #columns/8.

**Checks.**

- *The deck size is multiplicative.* For n = k = 10 and h = l = 0, N = 11·1024 = 11264, while the additive bound of Hedge, with R/v = 1024 and 1023 columns, needs T ≥ 1024²·ln 1023/8 ≈ 9.08·10⁵ rounds.
- *k = 0.* Every penalty of a nonzero character is ℓ_0 = 1, so Σ_t L(μ_t, w) = N ≤ 4N, and any N = n + l + 1 mixers form a deck.

*Needs:* §§2.3, 2.4; RegretMinimizationAndEquilibria §2.3; Mathlib `Real.add_one_le_exp`.

Locators: Pr/Deck.lean (rounds; short_deck), proved in OAI26lib.

*Status:* T1.

### 2.6 Dispersion

For a mixer μ of type (n, h, k, l) and f on Γ = 𝔽₂^n × 𝔽₂^l, the *packet sum* of (y, u, r), with y ∈ 𝔽₂^h × 𝔽₂^l, u ≤ k and r ∈ H_u, is Σ_(i∈P_u(r)) f(μ(y, i)). The *dispersion* of f is the sum of the squared packet sums over u, y and r. The *centre* of f is f minus its mean, and the *centred dispersion* of f is the dispersion of its centre. (It is not Tau Ceti's `TauCeti.variance`, the mean square deviation of a function on a cube.)

Prove: let n = h + k.

- (i) #Γ·dispersion(μ, f) = Σ_w L(μ, w)·f̂(w)².
- (ii) dispersion(μ, f) − dispersion(μ′, f) equals the same difference of centred dispersions, for all mixers μ and μ′.
- (iii) Let f_a be a finite family of functions on Γ and μ a mixer whose total centred dispersion Σ_a is at most that of every member of a deck. Then it is at most 4(k + 1)·Σ_a Σ_z f_a(z)².

Route. (i) For one y and level u, μ carries the packets onto cosets of μ({0} × P_u(0)), and each coset is reached once over all y and r. So the squared packet sums of level u run over these cosets, and 2.2(c) for H = μ({0} × P_u(0)), with ℓ_u(μ, w) = #H·[w ∈ H^⊥] (2.3), gives #Γ times their sum as Σ_w ℓ_u(μ, w)·f̂(w)²; sum over u. (ii) L(μ, 0) = 2^(k+1) − 1 for every mixer, and centring changes f̂ only at 0, where it makes it 0. (iii) For a centred f, f̂(0) = 0, so (i) and 2.5(iii) bound the sum over the deck of its centred dispersions by 4N(k + 1)·Σ_z (centre f)(z)² ≤ 4N(k + 1)·Σ_z f(z)²; a quantity at most every member's value is at most their mean.

**Checks.**

- *One pack bit.* n = k = 1, h = l = 0, μ the identity, f = (3, 1): the packets give 9 + 1 at level 0 and 16 at level 1, so the dispersion is 26 and #Γ·26 = 52 = 3·16 + 1·4, by L(μ, 0) = 3, L(μ, 1) = 1, f̂ = (4, 2). The centre (1, −1) has centred dispersion 2, and 26 − 2 = 24 = L(μ, 0)·f̂(0)²/#Γ.

*Needs:* §§1.1, 2.1, 2.2, 2.3, 2.5.

Locators: Pr/Discrepancy.lean (dispersion_eq; deck; best_variance); Pr/Score.lean (diff), proved in OAI26lib.

*Status:* T1.

### 2.7 Scores, banks and the mixed repacking

For the widths q of one pack (slots 𝔽₂^k, ports), score(q) = Σ_ρ Σ_(u≤k) Σ_(r∈H_u) (Σ_(i∈P_u(r)) q(i, ρ))², with q(i, ∗) the sum over the ports; it is a natural number (`packScore`). For a fabric on lanes Γ = 𝔽₂^n × 𝔽₂^l, a mixer μ and a base b, bank(μ, b) = Σ_y score of the pack i ↦ w((b, μ(y, i)), ·) (`LaneMixer.bank`).

Prove:

- (v) Let n = h + k, f a fabric on lanes Γ and μ a mixer, in the deck or not, with Σ_b bank(μ, b) ≤ Σ_b bank(μ_t, b) for every member μ_t of a deck. Then f repacked by μ, a fabric on lanes (𝔽₂^h × 𝔽₂^l) × 𝔽₂^k, is mixed (`isMixed_repack_of_bank_le`; there n = h + k is not a hypothesis, as a mixer exists only then).

Route. Σ_b bank(μ, b) is the sum over bases b and roles ρ of the dispersion of the stream x ↦ vol((b, x), ρ), so by 2.6(ii) comparing banks compares sums of centred dispersions. The rates of the repacked fabric are those of f (1.5(iv)), so its loss is the sum of the centred dispersions of the streams. Moreover Σ_ρ vol(z, ρ)² ≤ 2·load(z)². So 2.6(iii) and 1.5(iv) give loss ≤ 4(k + 1)·2·energy.

The protocol that ArithmeticTensorProductFormulaPartVII is to state applies (v) at each layer, where the bank of every member of the deck is reported and the fabric is repacked by the least (Pr/Protocol.lean).

**Checks.**

- *Repairing the unmixed fabric of 1.4.* At k = 7 (n = 7, h = l = 0), repack by the linear bijection that moves pack coordinate 6 to coordinate 0. The loaded slots become those with coordinate 0 equal to 0, so every packet of level u ≥ 1 is half loaded and has error 0. The level-0 errors are ±1 for ∗ and ±1/2 for each port, so the loss is 128 + 2·32 = 192 ≤ 16384: the repacked fabric is mixed, with the same energy 256.

*Needs:* §§1.1, 1.3, 1.4, 1.5, 2.3, 2.5, 2.6.

Locators: Pr/Score.lean (score; bank; mixed_pack); Pr/Pack.lean, proved in OAI26lib.

*Status:* T1.

### Examples

The penalties of the identity mixer on one pack bit; the six mixers of 𝔽₂²; the repair of the half-loaded pack by a permutation of coordinates.

### Dependencies

2.1 needs BooleanFunctionAnalysis §§1.1–1.4 and the Tau Ceti Walsh declarations. 2.2 needs 2.1, BooleanFunctionAnalysis §1.4, FourierDeligneTransform §0.2 and Tau Ceti `Submodule.sum_addChar_dotProduct`. 2.3 needs 1.1, 2.1 and 2.2. 2.4 needs 1.1, 2.1 and 2.3. 2.5 needs 2.3, 2.4 and RegretMinimizationAndEquilibria §2.3. 2.6 needs 1.1, 2.1, 2.2, 2.3 and 2.5. 2.7 needs 1.1, 1.3, 1.4, 1.5, 2.3, 2.5 and 2.6.

## Layer 3: patterns, quotes and sound moves

This layer defines the objects of one move: a market of sites and supplies, the shape of a move, the patterns that regroup old positions into boxes and new cells, stencils that read a pattern off a bounded neighbourhood, quotes against a pseudometric family, fees, outcomes, and what it means for a move to be sound and for a cycle of moves to be a strategy.

### 3.1 Markets and shapes

A *market* consists of finite sets S of sites, with #S ≥ 2, and A of supplies; for each supply a two ends e(a, 0), e(a, 1) ∈ S and a cost c(a) ∈ ℚ with c(a) > 0; and a rational ε > 0. It is required to be *connected*: a property of sites that holds at some site and passes from e(a, 0) to e(a, 1) for every supply a holds at every site. A *shape* is a market with four finite sets R, L, C and T (boxes per old base, new bases per old base, nodes per cell, tags). A *cost* is a map from markets to ℕ.

**Checks.**

- *Connectedness follows the supplies.* Two sites s, t with one supply from s to t do not form a connected market: the property "equals t" holds at t and passes along the supply vacuously. Adding a supply from t to s makes the market connected.

*Needs:* Mathlib `Fintype`.

Locators: Pr/Pattern.lean (Market, Shape), proved in OAI26lib.

*Status:* definitions.

### 3.2 Layouts, plans and patterns

Fix a shape, a pack size k, direction sets D (old) and D′ (new), a finite set B and a finite abelian group Y. The old positions are (b, y, i) with i ∈ 𝔽₂^k, the positions of a fabric with directions D, bases B and lanes Y × 𝔽₂^k. Boxes are ((b, θ), y) with θ ∈ R, at the box base (b, θ); cells are ((b, l), y) with l ∈ L, at the cell base (b, l); nodes are pairs (box, site).

- A *layout* at a box base is a set of active slots i ∈ 𝔽₂^k, a body site for each slot and an exit site for each slot and port.
- A *trace* is a pair: a direction of D′ along which it is emitted, or the mark "internal"; and a tag in T. *Routes* at a box base give a trace to each pair (slot, port), the old pins, and to each supply.
- A *plan* consists of a frame with directions D′, bases B × L and lanes Y; a pull map giving each cell base v and each c ∈ C a box base, a lane shift y₀ ∈ Y and a site, so that the cell (v, y) pulls the node ((box base, y₀ + y), site); and routes at every box base.
- A *pattern* is a layout at every box base, an owner map (b, i) ↦ θ ∈ R, and a plan for each of two modes m ∈ {0, 1}. The box of the old position (b, y, i) is ((b, owner(b, i)), y).

*Needs:* §§1.2, 3.1.

Locators: Pr/Pattern.lean (Layout, Trace, Routes, Plan, Pattern, pullNode, box), proved in OAI26lib.

*Status:* definitions.

### 3.3 Valid patterns

A pattern is *valid* on an old frame if:

- (partition) slot i is active at (b, θ) exactly when θ = owner(b, i);
- (frames) the frames of both plans are good;
- (pulls) both pull maps, from cells × C to nodes, are bijections;
- (hosting) for each mode some map h from nodes to cells satisfies the following, where the *address* of a pin is the pair (h(its box, its site), its trace):
  - h(pull(z, c)) = z for every cell z and c ∈ C;
  - the address of the in-pin (send_(d, out)(z), (d, in)) is the address of the out-pin (z, (d, out)) moved one step, in the new frame, along the out-port of the direction of its trace (not moved if the trace is internal), with the same trace;
  - the address of the end e(a, 1) of a supply at a box is the address of its end e(a, 0) moved in the same way along its trace;
  - the addresses of the old out-pins and of the pairs (box, supply), taken at their first ends, are pairwise distinct.

*Needs:* §§1.2, 3.1, 3.2.

Locators: Pr/Pattern.lean (shift, oldAt, supplyAt, Hosted, Valid), proved in OAI26lib.

*Status:* definitions.

### 3.4 Stencils and moves

- A *window* over a finite set H gives reals μ(h, p), pack shifts σ(h, p) ∈ 𝔽₂^k for h ∈ H and ports p, and a level.
- *Local data* are a layout for each θ ∈ R, an owner map on 𝔽₂^k, and for each mode a map (l, p′) ↦ (h, l′) for the new frame, a pull (l, c) ↦ (h, θ, site), and routes for each θ.
- A *stencil* is a finite set H, a walk (a list of ports) for each h ∈ H, and a rule from windows to local data.
- On a fabric f the walk of h from (b, 0) ends at a base b_h with lane (y_h, i_h). The window at b has μ(h, p) = mean(b_h, p), σ(h, p) the pack part of the lane that the frame assigns to (b_h, p), and the level of f.
- The pattern of the stencil on f applies the rule to the window at each base and reads an index h as the base b_h with lane shift y_h.
- A *move* from D to D′ at pack size k is a shape with a stencil.

*Needs:* §§1.2, 1.3, 3.2.

Locators: Pr/Stencil.lean (Window, Local, Stencil, loc, assemble, window, pattern); Pr/Technique.lean (Move), proved in OAI26lib.

*Status:* definitions.

### 3.5 Quotes against a pseudometric family

The *demand* of a box on the old fabric f is the width w((b, y, i), p) at each active slot i and port p, and 0 elsewhere; its *mass* is its sum and its *out-part* the part at out-ports. Let 𝒞 be a pseudometric family. For a layout and a demand q, a real x is a *𝒞-quote* if x ≥ 0 and every member d of 𝒞 on S with d(e(a, 0), e(a, 1)) ≤ c(a) for every supply a has

Σ_i Σ_p q(i, p)·d(body(i), exit(i, p)) ≤ x.

For 𝒞 = 𝒞_ℚ this is the family's quote: x ≥ 0, and every price p on S with d_p(e(a, 0), e(a, 1)) ≤ c(a) for every supply has Σ_i Σ_p q(i, p)·d_p(body(i), exit(i, p)) ≤ x. The two agree because 𝒞_ℚ(S) is the set of the wire pseudometrics of prices on S.

API, proved here:

- The 𝒞-quotes of a demand form a closed half-line [x₀, ∞) with x₀ ≥ 0. It is not empty: the market is connected, so every site is joined to every other by a chain of supplies, and the triangle inequality bounds the cost of the demand for every member within the caps. At the zero demand the quotes are all x ≥ 0.
- Quotes add: if x₁ and x₂ are quotes for q₁ and q₂ at one layout, x₁ + x₂ is a quote for q₁ + q₂.
- If 𝒞′(S) ⊆ 𝒞(S) for every S, every 𝒞-quote is a 𝒞′-quote.

**Checks.**

- *Caps bind.* Against all pseudometrics, with sites s and t, supplies from s to t and from t to s of cost 1, and demand 1 at one pin with body s and exit t, x is a quote exactly when x ≥ 1. With both costs 1/2, exactly when x ≥ 1/2.

*Needs:* §§3.1, 3.2; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2.

Locators: Pr/Fee.lean (Pattern.ask, mass); Pr/Technique.lean (Quote, for prices), proved in OAI26lib.

*Status:* definitions; T1 for the API.

### 3.6 Fees and fairness

A *fee* is a width φ(a) ∈ ℕ for each supply and a counter κ ∈ ℕ. It is *fair* for 𝒞 with constants A, B ∈ ℕ, for a layout and a demand, if Σ_a φ(a) ≤ A·mass and every 𝒞-quote x has Σ_a φ(a)·c(a) ≤ x + ε·mass + A·κ + B. Fees abstract the widths and the price clause of the wire templates that ArithmeticTensorProductFormulaPartIV is to state; in OAI26lib the counter of the fee of a stamp ticket is the sum of its two error counters (Pr/Sale.lean, fee).

API, proved here: if 𝒞′(S) ⊆ 𝒞(S) for every S, a fee fair for 𝒞′ is fair for 𝒞.

**Checks.**

- *Zero demand.* At the zero demand a fee is fair exactly when every width φ(a) is 0, whatever its counter.

*Needs:* §§3.1, 3.5.

Locators: Pr/Fee.lean (Fee); Pr/Technique.lean (Fair); Pr/Sale.lean (fee), proved in OAI26lib.

*Status:* definitions.

### 3.7 Kept widths, the best mode and outcomes

Fix a pattern, fees at all boxes and a mode m. The *kept width* kept_m of a box is the demand at the out-pins whose trace is emitted plus the widths of the emitted supplies, and kept_m is its sum over the boxes. The *best mode* is 1 if kept_1 < kept_0, and 0 otherwise. The *pile* of a box is its mass plus 2·Σ_a φ(a). A fabric f′ with directions D′, bases B × L and lanes Y is an *outcome* if load′(z) ≤ Σ_(c∈C) pile(the box of pull(z, c) in the best mode) for every cell z, and W′ ≤ kept_m for both modes.

**Checks.**

- *Both modes bound W′, the smaller one sets the piles.* With kept_0 = 3 and kept_1 = 5 an outcome needs W′ ≤ 3, and its cell loads are bounded by the piles in mode 0, the mode of the smaller kept width. Reading the bound on W′ for one mode only would allow W′ = 5, and taking the mode of the larger kept width would bound the loads by the piles of mode 1.

*Needs:* §§1.3, 3.2, 3.6.

Locators: Pr/Fee.lean (Routes.kept, kept, best, pile, Outcome), proved in OAI26lib.

*Status:* definitions.

### 3.8 Sound moves and strategies

- (d) A move is *sound* for 𝒞, a cost const, weights before and after and a factor if:
  - (valid) its pattern is valid on every good fabric, for every finite B and finite abelian Y;
  - (bound) some C ∈ ℕ has the following property for all such B and Y: for every good mixed fabric f, every choice of fees fair for 𝒞 at every box with the constants const(market) and tax ∈ ℕ, and every outcome f′, potential_after(f′) ≤ factor·potential_before(f) + C·Σ_boxes κ + C·(tax + 1)·#(B × Y × 𝔽₂^k).
- (e) A *strategy* for 𝒞 and const is a pack size k, an index last, direction sets D_0, …, D_last with #D_0 ≥ 6, weights w_0, …, w_last, and for each phase i a move from D_i to D_(i+1) at pack size k that is sound for 𝒞, const, w_i, w_(i+1) and the factor 1, except the factor 1/4 at i = last; indices are read modulo last + 1.
- (f) OAI26lib's *strategy class* asks, for every n > 0 such that there is no flat over ℚ in dimension n and for every cost, a strategy for 𝒞_ℚ and that cost. 7.4 proves its conclusion from meshes.

API, proved here:

- If 𝒞′(S) ⊆ 𝒞(S) for every S, a move sound for 𝒞 is sound for 𝒞′, and a strategy for 𝒞 is a strategy for 𝒞′.
- Soundness with a factor implies soundness with every larger factor, as potentials are nonnegative.

*Needs:* §§1.3, 1.4, 3.3, 3.4, 3.6, 3.7.

Locators: Pr/Technique.lean (Sound; ratio, nextPhase, Strategy; the strategy class Technique), proved in OAI26lib.

*Status:* definitions; T1 for the API.

### Examples

The two-site market with supplies both ways; the quote of one pin under caps 1 and 1/2.

### Dependencies

3.1 needs Mathlib only. 3.2 needs 1.2 and 3.1. 3.3 needs 1.2, 3.1 and 3.2. 3.4 needs 1.2, 1.3 and 3.2. 3.5 needs 3.1, 3.2, ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2, the last two for the family's case only. 3.6 needs 3.1 and 3.5. 3.7 needs 1.3, 3.2 and 3.6. 3.8 needs 1.3, 1.4, 3.3, 3.4, 3.6 and 3.7.

## Layer 4: bills, which certify soundness

A bill is a short list of local inequalities about one pattern on one fabric. This layer shows that a bill bounds the potential of every outcome, and hence that a move whose pattern has a bill on every good fabric is sound once its rates are below the weight before.

### 4.1 Bills

Let f be a fabric on lanes Y × 𝔽₂^k and p a pattern. Put q₀ = 99999/100000, ε₀ = 10⁻⁶ and Ξ = 2^k·level, and

power(b, y, i) = load(b, y, i)² + Σ_ρ Σ_(u ≤ k, i ∈ H_u) Δ(b, ρ, u, y, i)².

For a box z = ((b, θ), y) the *slots* are the active slots of its base, and drift(z) = (Σ_(slots i) power(b, y, i))^(1/2); z is *busy* if b is live and z has a slot; N is the number of busy boxes; mass(z) is the mass of its demand and out(z) its out-part. For a pseudometric family 𝒞, a *bill* with refresh r and surcharge G is the conjunction of:

- (1) r ∈ {0, 1}; (2) G ≥ 0; (3) the market's ε is ε₀; (4) p is valid on the frame of f;
- (5) N·2^k ≤ 8n;
- (6) every busy box has the 𝒞-quote q₀·out + G·drift + 100·r·Ξ;
- (7) if r = 1, every busy box has mass ≤ Ξ + drift;
- (8) if r = 0, no old out-pin is emitted, in either mode;
- (9) at every box base, [a emitted in mode 0] + [a emitted in mode 1] ≤ 2c(a) for every supply a.

Put δ(k) = (72(k + 1)/2^k)^(1/2) and α(shape, A) = (1 + 2A)·#S·(#C)^(1/2). For a weight (a, b) the *rates* are

c_W = a·(q₀ + 1601r + 2ε₀) + 32·b·α·r, c_V(δ) = a·G·δ + b·α·(2rδ + 3(1 − r)), c_n = 800·a·r + 16·b·α·r.

Prove (the packet estimate): for every box z, busy or not, every active slot i ∈ H_u (u ≤ k) and every role ρ, |Σ_(j∈P_u(i)) vol((b, y, j), ρ) − 2^u·rate(b, ρ)| ≤ drift(z), and load(b, y, i) ≤ drift(z).

Route. Δ(b, ρ, u, y, i)² and load(b, y, i)² are terms of power(b, y, i) ≤ drift(z)².

**Checks.**

- *δ(k).* δ(0) = 72^(1/2) ≈ 8.485, δ(10) = (792/1024)^(1/2) ≈ 0.8795 and δ(20) = (1512/1048576)^(1/2) ≈ 0.0380; δ(k) → 0.
- *α.* For #S = 4, #C = 1 and A = 2, α = 5·4·1 = 20.

*Needs:* §§1.1, 1.3, 1.4, 3.1, 3.3, 3.5, 3.7.

Locators: G/Bill.lean (rate, xscale, power, drift, Busy, N, wt, ow, Bill; drift_load, packet_vol), proved in OAI26lib.

*Status:* definitions; T1.

### 4.2 The potential of an outcome

Prove:

- (i) Let f be good and mixed, p have a bill (r, G) for 𝒞, all fees be fair for 𝒞 with constants A and tax, and f′ be an outcome. Then for every weight (a, b), with α = α(shape, A),

  potential(f′) ≤ c_W·W + c_V(δ(k))·V + a·A·Σ_boxes κ + c_n·n + a·#boxes·tax.

Route.

1. *Sums over boxes.* By (partition), sums over (box, slot) are sums over positions: Σ mass = 2W, Σ out = W, Σ drift² = energy + loss ≤ 9(k + 1)·energy (mixedness, its only use), and n·level ≤ 2W + n.
2. *Busy boxes.* With (5), N·Ξ ≤ 8(2W + n) and N·Σ drift² ≤ (δ(k)·V)².
3. *Masses.* (N·Σ mass²)^(1/2) ≤ r·(16(2W + n) + 2δV) + (1 − r)·3V. For r = 0, Cauchy–Schwarz over at most 2^k slots gives Σ mass² ≤ 2^k·energy, and (5) gives N·Σ mass² ≤ 8V² ≤ (3V)². For r = 1, (7) gives mass² ≤ 2Ξ² + 2drift² on busy boxes, mass = 0 on the others, and step 2 applies.
4. *V′.* Every cell at a live base of f′ pulls, in the best mode, a node of a busy box: by the outcome bound, pile ≤ (1 + 2A)·mass by fairness, and mass = 0 off the busy boxes. The pulls are bijective, so n′ ≤ #S·N and energy′ ≤ #C·#S·(1 + 2A)²·Σ mass², by Cauchy–Schwarz over the #C pulls of a cell (Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`). Hence V′ ≤ α times the bound of step 3.
5. *Kept widths.* For each box and mode m, kept_m ≤ r·out + Σ_a φ(a)·[a emitted in mode m], by (8) if r = 0. Every box has the quote q₀·out + G·o·drift + 100r·o·Ξ with o = [busy], since an idle box demands nothing. With (9) and fairness, kept_0 + kept_1 ≤ 2((q₀ + r)·out + G·o·drift + 100r·o·Ξ + ε₀·mass + A·κ + tax).
6. *W′.* The outcome gives 2W′ ≤ kept_0 + kept_1. Summing step 5 with Σ o·drift ≤ (N·Σ drift²)^(1/2) ≤ δV gives W′ ≤ (q₀ + r)W + G·δV + 800r(2W + n) + 2ε₀W + A·Σκ + #boxes·tax.
7. (i) is a times step 6 plus b times step 4.

**Checks.**

- *The shrink rates.* At r = 0 the rates are c_W = a·0.999992 and c_V(δ) = a·G·δ + 3bα, and c_n = 0.

*Needs:* §§1.3, 1.4, 3.6, 3.7, 4.1; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

Locators: G/Energy.lean; G/Bill.lean; G/Rates.lean (weighted), proved in OAI26lib.

*Status:* T1.

### 4.3 Quality, series and soundness

A move has *quality* (𝒞, cost, r, G, C) if α(shape, cost(market)) = C and its pattern has a bill for 𝒞 with r and G on every good fabric, for every finite B and finite abelian Y. A *series* (𝒞, cost, r, D, D′) is a pair of reals G and α ≥ 0 such that, for all large k, some move from D to D′ at pack size k has quality (𝒞, cost, r, G, α).

Prove:

- (ii) A move of quality (𝒞, cost, r, G, C) with c_W(after) ≤ factor·a_before and c_V(δ(k), after) ≤ factor·b_before, the rates taken at α = C, is sound for 𝒞, cost, before, after and factor.
- (iii) For a series with c_W(after) ≤ factor·a_before and b_after·α·3(1 − r) < factor·b_before, for all large k some move at pack size k is sound for 𝒞, cost, before, after and factor.

Route. (ii) Take C′ ∈ ℕ at least a_after·cost(market), c_n and a_after·#R (Mathlib `exists_nat_ge`); then n ≤ #(B × Y × 𝔽₂^k) and #boxes ≤ #R·#(B × Y × 𝔽₂^k) turn 4.2(i) into the bound of soundness, and validity is field (4) of the bill. (iii) δ(k) → 0 as k/2^k → 0 (Mathlib `tendsto_pow_const_div_const_pow_of_one_lt`), and c_V is continuous in δ with value b·α·3(1 − r) at δ = 0; so the inequality on c_V holds for all large k, and (ii) applies to the moves of the series.

**Checks.**

- *The refresh rates.* At r = 1, c_W = a·1601.999992 + 32bα does not depend on k, and c_V(δ) = (aG + 2bα)·δ tends to 0, so the strict inequality of (iii) only asks factor·b_before > 0.

*Needs:* §§3.8, 4.1, 4.2; Mathlib `exists_nat_ge`, `tendsto_pow_const_div_const_pow_of_one_lt`.

Locators: G/Rates.lean (Quality; Quality.sound; Series; Series.eventually_sound), proved in OAI26lib.

*Status:* definitions; T1.

### Examples

The rates of a shrinking move (r = 0) and of a refreshing move (r = 1).

### Dependencies

4.1 needs 1.1, 1.3, 1.4, 3.1, 3.3, 3.5 and 3.7. 4.2 needs 1.3, 1.4, 3.6, 3.7 and 4.1. 4.3 needs 3.8, 4.1 and 4.2.

## Layer 5: shrinking by a midpoint discount

The shrinking move merges the 2^k slots of a pack into one cell, moving labelled bodies one step. In a member of a class within the caps of its market, a body halfway between two far sites is close to every site; this *waist* gives every pin a discount, and the move lowers W by the factor q₀ + 2ε₀ at a bounded cost in V.

### 5.1 The market of a direction set, and fair motions

- (a) Let D be finite and nonempty. The sites are Σ_D = (D ∪ {∗})²: (∗, x) is a *body* with motion label x, (d, y) with d ∈ D is an *exit* along d whose far body has label y, and o = (∗, ∗) is the *centre*. The *placement walk* of (s₁, s₂) in mode m is the out-port of s₁ (if s₁ ∈ D), followed, in mode 1 only, by the out-port of s₂ (if s₂ ∈ D). Edges are ordered pairs of sites. The market 𝔐_D has the sites Σ_D, a supply from e₁ to e₂ for every edge e, of cost cap(e) = 1/2 if e₁ and e₂ have the same placement walk in some mode and 1 otherwise, and ε = ε₀. The shape at pack size k has R and L one point, C = Σ_D and T = (Σ_D × 𝔽₂^k) ⊔ edges; the new directions are the (#D + 1)⁴ edges.
- (b) A *fair motion* on a finite set s for μ : D → [0, ∞) is a map m : s → D ∪ {∗} with (few) #{i : m(i) ≠ ∗} ≤ #s/4 and (enough) (#s/8)·Σ_d μ_d·w(d) ≤ (Σ_d μ_d)·Σ_(i∈s) w(m(i)) for every w ≥ 0 on D ∪ {∗} with w(∗) = 0.

Prove:

- (d) If 8·#D ≤ #s and μ ≥ 0, a fair motion exists.

Route. If Σμ = 0, take m = ∗. Otherwise give d exactly ⌈(#s/8)·μ_d/Σμ⌉ elements of s (Mathlib `Nat.ceil`); they are at most #s/8 + #D ≤ #s/4.

**Checks.**

- *Caps.* o and (∗, e) share the empty walk in mode 0, and (e, ∗) and (∗, e) share the walk along (e, out) in mode 1, so both pairs have cap 1/2; o and (e, ∗) never share a walk, so their cap is 1. Every ordered pair of sites is a supply, so 𝔐_D is connected, with (#D + 1)² ≥ 4 sites.
- *A fair motion.* #s = 16, D = {1, 2}, μ = (3, 1): the route labels ⌈2·3/4⌉ = 2 slots with 1 and ⌈2·1/4⌉ = 1 slot with 2, three slots in all, at most 4; (enough) reads 6w(1) + 2w(2) ≤ 8w(1) + 4w(2). Labelling four slots with 1 only fails (enough) at w = [· = 2]: 2 > 0.

*Needs:* §§3.1, 4.1; Mathlib `Nat.ceil`.

Locators: G/Shrink.lean (sites, placement walks, cap, the market and the shape); G/Motion.lean (FairMotion; exists_motion), proved in OAI26lib.

*Status:* definitions; T1.

### 5.2 The waist

Prove:

- (e) Let 𝒞 be a class and d a member of 𝒞 on a nonempty finite set S with d ≤ 1, and let a, b, c ∈ S with d(a, b) ≥ 999/1000, d(a, c) ≤ 1/2 and d(b, c) ≤ 1/2. Then d(c, y) ≤ 99/100 for every y ∈ S (`dist_le_of_far_pair`, with the class as `IsPseudometricClass`).
- (e′) In particular, for every price p on a finite S with d_p ≤ 1 and a, b, c ∈ S with d_p(a, b) ≥ 999/1000, d_p(a, c) ≤ 1/2 and d_p(b, c) ≤ 1/2, d_p(c, y) ≤ 99/100 for every y. This is (e) for 𝒞_ℚ, a class by step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2.

Route. Insert a point m at fraction 1/2 between a and b, a member on S ⊔ {m} restricting to d (the insertion property of ArithmeticTensorPricesPartII §6.2; for prices, ArithmeticTensorPricesPartII §8.4(c) on S ⊔ {m}, the two fractions following from its bound and the triangle inequality). The CN inequality for classes (ArithmeticTensorProductFormulaPartII §4.5, the inequality of CATZeroSpaces §1.1) at t = 1/2 gives 4d(m, z)² + d(a, b)² ≤ 2(d(a, z)² + d(b, z)²) for every z. At z = c it gives 4d(m, c)² ≤ 1 − 0.998001, so d(m, c) ≤ 1/20; at z = y it gives 4d(m, y)² ≤ 4 − 0.998001, so d(m, y) ≤ 9/10. The triangle inequality gives d(c, y) ≤ 1/20 + 9/10 ≤ 99/100.

**Checks.**

- *The Euclidean lens.* In the plane, a = (0, 0), b = (0.999, 0) and c their midpoint: the points within distance 1 of a and of b lie within (1 − 0.4995²)^(1/2) ≈ 0.8663 of c, below 99/100.
- *ℓ∞ is excluded.* With the ℓ∞ distance, a = (0, 0), b = (1, 0), c = (1/2, 1/2) and y = (1/2, −1/2) have all distances at most 1, d(a, b) = 1 and d(a, c) = d(b, c) = 1/2, but d(c, y) = 1 > 99/100. So the ℓ∞ distance on these four points is a member of no class, as the CN inequality already shows there (ArithmeticTensorProductFormulaPartII §4.5).
- *The arithmetic.* (1 − 0.998001)/4 = 0.00049975 ≤ (1/20)² = 0.0025 and (4 − 0.998001)/4 = 0.75049975 ≤ (9/10)² = 0.81.

*Needs:* ArithmeticTensorPricesPartII §§6.2, 8.4; ArithmeticTensorProductFormulaPartII §4.5; CATZeroSpaces §1.1; PlanarPricesInPositiveCharacteristic §§1.2, 4.2.

Locators: G/Discount.lean (waist, for prices); Euc/Tools.lean (d_mid, the CN inequality at a midpoint); TS/Cube/Geodesic.lean (insertion, addSite), proved in OAI26lib.

*Status:* T1.

### 5.3 Cost tables

A *cost table* consists of numbers c(d, x, y) ∈ [0, 1] (d ∈ D; x, y ∈ D ∪ {∗}) and w ≥ 0 on D ∪ {∗} with w(∗) = 0, such that c(d, x, y) + w(x) ≤ 1 and c(d, ∗, ∗) ≤ 1 − 8(1 − q₀) + w(d).

Prove:

- (f) Let 𝒞 be a class. Every member d of 𝒞 on Σ_D with d(e₁, e₂) ≤ cap(e) for all edges has a cost table with c(d′, x, y) = d((∗, x), (d′, y)). In particular every price on Σ_D within the caps has one.
- (g) For a cost table, d ∈ D and x, y : s → D ∪ {∗} each with at most #s/4 values other than ∗: Σ_(i∈s) (c(d, x_i, y_i) − q₀) ≤ (#s/8)·w(d) − Σ_i w(x_i). If moreover x is a fair motion for μ ≥ 0, each y_d has at most #s/4 values other than ∗, and |W(d, i) − μ_d| ≤ δ on s, then Σ_d Σ_(i∈s) W(d, i)·(c(d, x_i, y_(d, i)) − q₀) ≤ #D·#s·δ.

Route. (f) Call d′ *far* if d(o, (d′, ∗)) ≥ 999/1000, and put w(d′) = 1/100 if d′ is far and 0 otherwise. For a far label e, (∗, e) has the placement walk of o in mode 0 and that of (e, ∗) in mode 1, so 5.2(e) with a = o, b = (e, ∗) and c = (∗, e) gives c(d′, e, y) ≤ 99/100; otherwise c ≤ 1 = 1 − w(x). If d′ is not far, c(d′, ∗, ∗) < 999/1000 ≤ 1 − 8·10⁻⁵; if d′ is far, c(d′, ∗, ∗) ≤ 1 ≤ 1 − 8·10⁻⁵ + 1/100. (g) Pointwise, c − q₀ ≤ 1 − q₀ − (1 − [x_i ≠ ∗] − [y_i ≠ ∗])·ϱ − w(x_i) with ϱ = 1 − c(d, ∗, ∗) ≥ 0. Summed, the weight of ϱ is at least #s/2, and the bound on c(d, ∗, ∗) gives (#s/8)·ϱ ≥ #s·(1 − q₀) − (#s/8)·w(d). For the second claim, replace W(d, i) by μ_d at cost δ per term (|c − q₀| ≤ 1), apply the first claim with the factor μ_d, and then (enough).

**Checks.**

- *The constants.* 8(1 − q₀) = 8·10⁻⁵, so the stationary bound reads c(d, ∗, ∗) ≤ 0.99992 + w(d). A direction that is not far has c(d, ∗, ∗) < 0.999 < 0.99992, and at a far label 99/100 + 1/100 = 1.

*Needs:* §§5.1, 5.2.

Locators: G/Motion.lean (Cost; Cost.segment; match_price); G/Discount.lean (discount), proved in OAI26lib.

*Status:* T1.

### 5.4 The shrink stencil

- (c) *The stencil at level u ≤ k.* Its walks, indexed by a mode and an edge e, undo the placement walk of e₁ and then follow that of e₂. The window gives the means at the base and at the far base along each out-direction d, and the pack shift σ_d of the arc along d. The labels at a base b are λ_b(i) = φ_b(τ_u(i)), where φ_b : H_u → D ∪ {∗} is chosen as a function of the forecasts d ↦ 2^u·mean(b, (d, out)) alone, a fair motion for them whenever one exists (5.1(d)). Two bases with the same forecasts get the same map, so the window determines the labels at the base and at the far bases.
  - *Layout:* every slot is active; the body of slot i is (∗, λ_b(i)), the exit of (i, (d, in)) is the body, and the exit of (i, (d, out)) is (d, λ_(b_d)(σ_d + i)), b_d being the far base along d.
  - *Plan in mode m:* the node (box, s) lies at the cell reached from the box by the placement walk of s, and each cell pulls the nodes that lie there. The new direction e leads from the cell of (box, e₁) to the cell of (box, e₂). Every old pin is internal, tagged by the exit site and slot of its out-end; a supply e is internal if e₁ and e₂ have the same placement walk in mode m, and otherwise emitted along e, tagged e.

Prove:

- (h) Let 𝒞 be a class. If u ≤ k and 8·#D ≤ #H_u, every box has the 𝒞-quote q₀·out + #D·#H_u·drift for the pattern of the stencil at level u on every fabric.
- (i) On a good fabric that pattern is valid.

Route. (h) For a member q within the caps, 5.3(f) gives a cost table. An in-pin costs q(s, s) = 0. The out-pin (i, d) costs c(d, λ_b(i), λ_(b_d)(σ_d + i)), constant on packets of level u since τ_u(σ_d + i) = τ_u(σ_d) + τ_u(i). Translation by τ_u(σ_d) permutes H_u, so the labels there still move at most #H_u/4 slots. Packet widths are within drift of the forecasts (the packet estimate of 4.1), so 5.3(g) with s = H_u and δ = drift applies. (i) Placement walks undo on a good frame, so placing and pulling are inverse bijections and the new frames are good. Both ends of an old cable along d lie in one cell in each mode, with equal tags: the exit (d, y) walks along d and then along the placement walk of (∗, y), where the far body lies. A supply's ends are joined by its edge or lie in one cell, and the cell and the tag give back the source by undoing the walk.

**Checks.**

- *One direction.* For #D = 1 and #H_u = 8, a fair motion for a positive forecast labels ⌈8/8⌉ = 1 head out of 8, at most 2.

*Needs:* §§1.1, 1.3, 3.3, 3.4, 3.5, 4.1, 5.1, 5.3.

Locators: G/Shrink.lean; G/ShrinkRoutes.lean; G/ShrinkMove.lean (quoted), proved in OAI26lib.

*Status:* definitions; T1.

### 5.5 The shrink series

Prove:

- (j) For every class 𝒞, every finite nonempty D and every cost there is a series (𝒞, cost, 0, D, edges of D): with 8·#D < 2^b, G = #D·2^b and α = (#D + 1)³·(1 + 2·cost(𝔐_D)), for every k ≥ b the move made of the shape at pack size k and the stencil at level k − b has a bill for 𝒞 with r = 0 and surcharge G on every good fabric. In particular this holds for 𝒞_ℚ. No hypothesis on flats.

Through 4.2 with r = 0 such a move gives W′ ≤ (q₀ + 2ε₀)·W + G·δ(k)·V + fees and V′ ≤ 3αV.

Route. u = k − b gives #H_u = 2^b. The fields of the bill: (4) is 5.4(i); (5) holds with N·2^k = n, every slot being active and R one point; (6) is 5.4(h); (7) is vacuous; (8) holds since every old pin is internal; (9) holds since an edge of cap 1/2 is emitted in at most one mode. For α, #C = #S = (#D + 1)².

**Checks.**

- *Sizes.* For #D = 1, b = 4 (8 < 16), G = 16, there are 16 new directions and α = 8·(1 + 2·cost(𝔐_D)). For #D = 6, b = 6 (48 < 64), G = 384, there are 7⁴ = 2401 new directions and α = 343·(1 + 2·cost(𝔐_D)).

*Needs:* §§4.1, 4.2, 4.3, 5.1, 5.3, 5.4.

Locators: G/ShrinkMove.lean (quoted; exists_series), proved in OAI26lib.

*Status:* T1.

### Examples

The caps of 𝔐_D at the centre and at a labelled body; the waist in the Euclidean plane and its failure for ℓ∞.

### Dependencies

5.1 needs 3.1 and 4.1. 5.2 needs ArithmeticTensorPricesPartII §§6.2 and 8.4, ArithmeticTensorProductFormulaPartII §4.5, CATZeroSpaces §1.1, and PlanarPricesInPositiveCharacteristic §§1.2 and 4.2 for the family's case. 5.3 needs 5.1 and 5.2. 5.4 needs 1.1, 1.3, 3.3, 3.4, 3.5, 4.1, 5.1 and 5.3. 5.5 needs 4.1, 4.2, 4.3, 5.1, 5.3 and 5.4.

## Layer 6: meshes and refreshing

The refreshing move spreads each pack over the points of a mesh, a small set with involutive steps on which every member of the family within unit steps has a point at mean distance at most 3. It multiplies W by about 1602 but rebuilds V from W and n, which is what the cycle of a strategy needs after its shrinking phases.

### 6.1 Meshes and batches

- (a) Let 𝒞 be a pseudometric family. A *𝒞-mesh* on a nonempty finite set P of M points with d directions consists of involutions step_1, …, step_d of P that are *connected* (a property that holds at some point and passes along every step holds at every point), with the *centre property*: every member p of 𝒞 on P with p(x, step_j x) ≤ 1 for all j and x has a point y with (1/M)·Σ_x p(y, x) ≤ 3. A *batch* is a 𝒞-mesh with M ≥ 2; it has *room* for a finite set D if 16(2·#D + 1)² ≤ M. Its market has the M points as sites, a supply (j, x) from x to step_j(x) of cost 1 for every j and x, and ε = ε₀. Its shape at pack size k has R = 𝔽₂^k (a box per subpack head), L = 𝔽₂^k × P (a cell per subpack head and point), C one point and T = (D × 𝔽₂^k) ⊔ supplies; the new directions are six copies of a connector and the d mesh directions.

For 𝒞 = 𝒞_ℚ these are the meshes for the wire pseudometrics of prices.

API, proved here:

- The market of a batch is a market: M ≥ 2, and it is connected because the steps are connected involutions, so every supply has a reverse.
- If 𝒞′(S) ⊆ 𝒞(S) for every S, every 𝒞-mesh is a 𝒞′-mesh.

**Checks.**

- *Translation meshes.* For e ≥ 1 the translations of 𝔽₂^e by its M − 1 nonzero vectors, M = 2^e, form a 𝒞-mesh for every pseudometric family 𝒞, with d = M − 1: any two distinct points are one step apart, so when every step has length at most 1 every point has mean distance at most (M − 1)/M < 3. Hence batches with room for D exist for every finite D, and the refresh series 6.5 is not empty. These meshes have max(2, d)^r > M for every r ≥ 2: for M = 2, 2^r > 2, and for M ≥ 4, (M − 1)² > M.
- *A path is not a mesh.* On {0, …, 24}, let step_1 exchange 2i and 2i + 1 and step_2 exchange 2i + 1 and 2i + 2, fixing the points without a partner. The steps are connected involutions, but the path distance, a pseudometric with all steps of length at most 1, has mean distance at least 156/25 = 6.24 from every point, so the centre property fails for the family of all pseudometrics.

*Needs:* §§3.1, 4.1; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2.

Locators: Euc/Mesh.lean (Mesh, for prices); G/Bundle.lean (Batch; Room), proved in OAI26lib.

*Status:* definitions; T1 for the API.

### 6.2 Diffusion, cuts and spans

- (b) Fix a good fabric on lanes Y × 𝔽₂^k. The roles are the ports and ∗, g = 2·#D + 1 of them. Put π(b, ρ) = rate(b, ρ)/level; ν(b, ∗) = b, and ν(b, p) is the far base along p. *Diffusion:* P_0(b) = s(b) = min(2^k, π(b, ∗)) and P_(j+1)(b) = s(b) + (1/(2g))·Σ_ρ P_j(ν(b, ρ)). For x ≥ 0, cut(x) is the largest t ≤ k with 2^t·x ≤ 2^k, or 0 if there is none (Mathlib `Nat.findGreatest`); span(b) = cut(P_k(b)).

Prove:

- (i) P_(j+1) − P_j ≤ 2^k/2^(j+1); P_k(ν(b, ρ)) ≤ 2g·(P_k(b) + 1); Σ_b P_j(b) ≤ 2·#(live bases).
- (ii) If span(b) ≠ 0 then 2^span(b)·π(b, ∗) ≤ 2^k; 2^span(b) ≤ 8g·2^span(ν(b, ρ)); Σ_(b live) #H_span(b) ≤ 8·#(live bases).

Route. (i) Seeds are at most 2^k, and the average over the g roles halves differences. One term of the average, with the first bound at j = k, gives the second bound. Each role permutes the bases of a good fabric, and Σ_b s(b) ≤ Σ_b π(b, ∗) ≤ #(live bases), since the level exceeds the mean load of a live position (1.3). (ii) If s(b) = 2^k, then 2^span·2^k ≤ 2^k forces span = 0; otherwise s(b) = π(b, ∗) ≤ P_k(b). If span(b) > span(b′) with b′ = ν(b, ρ), then span(b′) < k, and maximality gives 2^k ≤ 2·2^span(b′)·P_k(b′) ≤ 4g·2^span(b′)·(P_k(b) + 1), while 2^span(b)·(P_k(b) + 1) ≤ 2·2^k. For the count, #H_span = 2^k/2^span ≤ 1 + 2P_k(b) by maximality, and then (i).

**Checks.**

- *cut.* For k = 3: cut(0) = 3, cut(1) = 3, cut(3) = 1 (2·3 ≤ 8 < 4·3) and cut(9) = 0 (no t). Taking the least admissible t instead would always give 0.
- *A single base.* If every role returns to b, P_(j+1) = s + P_j/2, so P_j = 2s·(1 − 2^(−(j+1))), and the differences are s/2^(j+1) ≤ 2^k/2^(j+1).

*Needs:* §§1.2, 1.3; Mathlib `Nat.findGreatest`.

Locators: G/Diffuse.lean (tail; nearby; total_P; cut; span; span_ratio; span_count), proved in OAI26lib.

*Status:* definitions; T1.

### 6.3 Schedules, bundles and reservations

- (c) Fix a batch with M points. The *schedule* at b is t = span(b) together with, for each role ρ, u_ρ = min(span(b), span(ν(b, ρ)), cut(M·π(b, ρ)/16)). In a subpack P_t(l), l ∈ H_t, the *bundles of role ρ* are the packets of level u_ρ; the *reservations* of the subpack are the pairs (ρ, bundle head). An *encoder*, chosen as a function of the schedule (t, u) and of l alone, maps the reservations to mesh points, injectively when they are at most M.

Prove:

- (iii) u_(rev ρ) at ν(b, ρ) equals u_ρ at b (with rev ∗ = ∗). If u_ρ ≠ 0 then 2^(u_ρ)·π(b, ρ) ≤ 16·2^k/M. Moreover 2^span(b)/2^(u_ρ) ≤ 8g + π(b, ρ)·M·2^span(b)/(8·2^k). With room every subpack has at most M reservations.

Route. On a good fabric π(ν(b, ρ), rev ρ) = π(b, ρ) and ν(ν(b, ρ), rev ρ) = b (1.2, 1.3). The bound for u_ρ ≠ 0 is the cut. For the ratio, either u_ρ is one of the spans and 6.2(ii) applies, or u_ρ = cut(M·π/16) < span(b) ≤ k and maximality applies. Summing over the g roles with Σ_ρ π(b, ρ) = 2·π(b, ∗) and 6.2(ii) gives at most 8g² + M/4 ≤ M reservations, and at most g if span(b) = 0.

**Checks.**

- *Room.* With room, 8g² ≤ M/2, so 8g² + M/4 ≤ 3M/4 ≤ M; and g ≤ 16g² ≤ M covers a subpack of one slot.

*Needs:* §§1.2, 1.3, 6.1, 6.2.

Locators: G/Bundle.lean (encoder; spot; schedule; schedule_ok); G/Probe.lean, proved in OAI26lib.

*Status:* definitions; T1.

### 6.4 The refresh pattern

- (d) The pattern is the same in both modes.
  - The box (b, l) owns the slots of P_t(l). The body of slot i lies at the point of its bundle of role ∗, and the exit of (i, p) at the point of its bundle of role p, for in- and out-ports.
  - Mesh direction j sends the cell (l, x) to (l, step_j x) at the same base.
  - Every connector copy sends the cell of the bundle of an exit (p, i) to the cell of the bundle of (rev p, σ_p + i) at the far base along p, σ_p being the pack shift of the arc; when several exits lie at one cell one of them is chosen, and with room on a good fabric the target does not depend on the choice, by 6.3(iii). The connector fixes the cells that hold no exit bundle.
  - Every old cable is emitted along the first connector copy, tagged by its direction and the slot of its out-end; every supply (j, x) is emitted along mesh direction j, tagged by the supply. The cell (l, x) pulls the node x of the box l at the same base and lane.
  - The stencil reads walks of length at most k + 2, enough to compute the schedules at a base and at its neighbours.

Prove: let f be a good fabric and 𝒞 a pseudometric family.

- (iv) With room the pattern is valid.
- (v) A busy box z = ((b, l), y) has mass(z) ≤ Ξ + drift(z). With room, every ψ ≥ 0 on the mesh points has Σ_(i∈P_t(l)) Σ_ρ vol((b, y, i), ρ)·ψ(the point of the bundle of (ρ, i)) ≤ (16·2^k·level/M + drift(z))·Σ_x ψ(x).
- (vi) For a 𝒞-mesh with room, every busy box has the 𝒞-quote q₀·out + 3M·drift + 100·Ξ.

Route. (iv) By 6.3(iii) the connector pairs the bundles at the two ends of every arc, the pack shift carrying packets of level u to packets of level u, and it is an involution. Mesh steps are involutions and the pulls are bijections. Old cables reach the partner cell with their tag, supplies follow their mesh direction, and tags decode. (v) A packet of level u in the box with 2^u·π(b, ρ) ≤ c when u ≠ 0 has volume at most c·level + drift (the packet estimate of 4.1); a single slot has load ≤ drift. For the mass, take the subpack with c = 2^k, by 6.2(ii). For the sum, every bundle has volume at most (16·2^k/M)·level + drift by 6.3(iii), and distinct bundles have distinct points because the encoder is injective. (vi) For a member q with mesh steps of length at most 1, the centre property gives a point c with Σ_x q(c, x) ≤ 3M, and q(body, exit) ≤ q(c, body) + q(c, exit). (v) with ψ = q(c, ·) bounds the cost of the demand by 3M·drift + 48·Ξ. The centre property is used here and nowhere else.

**Checks.**

- *The constant 100.* (16·Ξ/M + drift)·3M = 48·Ξ + 3M·drift, below the quote of (vi) with room to spare.

*Needs:* §§1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.2, 6.3.

Locators: G/Refresh.lean; G/RefreshRoutes.lean; G/RefreshMove.lean (cap; hub; quoted), proved in OAI26lib.

*Status:* definitions; T1.

### 6.5 The refresh series

Prove:

- (vii) For a pseudometric family 𝒞, a batch (a 𝒞-mesh) with room for D and every cost there is a series (𝒞, cost, 1, D, the new directions of 6.1) with G = 3M and α = M·(1 + 2·cost(market)): for every k the refresh move has a bill for 𝒞 with r = 1 and surcharge 3M on every good fabric. The mesh is data; there is no hypothesis on flats. For 𝒞 = 𝒞_ℚ this is the family's refresh series.

Through 4.2 with r = 1 such a move gives W′ ≤ (q₀ + 1601 + 2ε₀)·W + 3M·δ(k)·V + 800·n + fees and V′ ≤ α·(16(2W + n) + 2δ(k)V): it rebuilds V from W and n.

Route. The fields of the bill: (4) is 6.4(iv); (5) follows from 6.2(ii), the busy boxes being the pairs (live base, subpack head); (6) is 6.4(vi); (7) is 6.4(v); (8) is vacuous; (9) is 1 + 1 ≤ 2·1. For α, #C = 1 and #S = M.

**Checks.**

- *A smallest batch.* The translation mesh of 𝔽₂^e has room for D exactly when 16(2·#D + 1)² ≤ 2^e; for #D = 6 this asks 2^e ≥ 2704, so e = 12 suffices and e = 11 does not.

*Needs:* §§4.1, 4.2, 4.3, 6.1, 6.2, 6.3, 6.4.

Locators: G/RefreshMove.lean (billing; exists_series), proved in OAI26lib.

*Status:* T1.

### Examples

The translation meshes of 𝔽₂^e; the path that is not a mesh; cuts and spans at k = 3.

### Dependencies

6.1 needs 3.1 and 4.1, and ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2 for the family's case. 6.2 needs 1.2 and 1.3. 6.3 needs 1.2, 1.3, 6.1 and 6.2. 6.4 needs 1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.2 and 6.3. 6.5 needs 4.1, 4.2, 4.3, 6.1, 6.2, 6.3 and 6.4.

## Layer 7: strategies from meshes

A strategy is a cycle of shrinking phases followed by one refreshing phase. This layer chooses the direction sets and the phase weights so that every phase is sound, given one large enough mesh, and states the hypothesis on meshes under which every cost has a strategy.

### 7.1 The mesh hypothesis

For a pseudometric family 𝒞, *(M_𝒞)* is the statement: for every r ≥ 1 there is a 𝒞-mesh (6.1) whose number of points is at least max(2, d)^r, d its number of directions. The family's hypothesis *(M)* is (M_𝒞) for 𝒞 = 𝒞_ℚ.

The meshes of the first Check of 6.1 do not give (M_𝒞) for any r ≥ 2. The zero pseudometrics on all nonempty finite sets form a class as in ArithmeticTensorPricesPartII §6.2: it is closed and stable under pull-backs and multiples, a point is inserted at distance 0 from everything, and both laws hold with all terms 0. This class satisfies (M_𝒞): for every r ≥ 1, the path on 2^r points with the two involutions of the second Check of 6.1 is a mesh for it with d = 2, since every member vanishes, and max(2, 2)^r = 2^r.

*Needs:* §6.1; ArithmeticTensorPricesPartII §6.2.

Locators: Euc/Mesh.lean (Mesh; the mesh class MeshAPI), for prices.

*Status:* definitions.

Remark (how OAI26lib uses the hypothesis). OAI26lib's instance of the feedback class (Pr/Result.lean) takes the strategy class (3.8(f)), the stamp class and the deployment class, which ArithmeticTensorProductFormulaPartIV is to state, and k with no flat over ℚ in dimension k + 1; it does not use 1 ≤ k. Its first step takes, for the rates that the stamp class gives at each market, a strategy from the strategy class (Pr/Tune.lean). That is the only use of the failure of a flat. In the folder Pr the hypothesis occurs only in the statements of the feedback class and of the strategy class, in the instance of the strategy class with its lemma on batches (7.4), and in the three declarations that pass it down to that step (the instance in Pr/Result.lean, compressed in Pr/Iteration.lean and armed in Pr/Tune.lean); every other declaration takes a strategy with its soundness as data. Under (M), 7.4 gives that strategy. The later steps choose the parameters (Pr/Tune.lean), run 501·S cycles down to the target E/r^4000 (Pr/Iteration.lean; Pr/Compressed.lean, target) and make a last pass (Pr/Finale.lean). ArithmeticTensorProductFormulaPartVII is to state and prove the conclusion: under (M), the stamp class and the deployment class, the feedback property holds at all large scales of every dimension.

### 7.2 Direction sets, sizes and room

For a batch with d directions let D_0 be the new directions of 6.1, so #D_0 = 6 + d, and D_(i+1) the edges of D_i (5.1), so #D_(i+1) = (#D_i + 1)⁴; put size_i = 16(#D_i + 1).

Prove:

- (i) size_i ≤ max(2, d)^(10·4^i).
- (ii) If max(2, d)^(20·4^i) ≤ M, the batch has room for D_i.

Route. (i) size_0 = 16(7 + d) ≤ 2^9·max(2, d) ≤ max(2, d)^10, and size_(i+1) = 16((#D_i + 1)⁴ + 1) ≤ size_i⁴. (ii) 16(2·#D_i + 1)² ≤ size_i² ≤ max(2, d)^(20·4^i) ≤ M.

**Checks.**

- *d = 2.* #D_0 = 8 and size_0 = 144 ≤ 2^10 = 1024; #D_1 = 9⁴ = 6561 and size_1 = 104992 ≤ 144⁴ = 429981696 ≤ 2^40.

*Needs:* §§5.1, 6.1.

Locators: G/Strategy.lean (dirs; size_le; batch_exists), proved in OAI26lib.

*Status:* definitions; T1.

### 7.3 Phase weights and sound phases

Put rise = 1.000001. Given shrink series D_i → D_(i+1) with amplifications α_i and a refresh series D_last → D_0 with amplification α_R, put β_0 = 1/(α_R + 1), β_(i+1) = β_i/(3·α_i + 1) and w_i = (rise^i, β_i).

Prove:

- (iii) Let 𝒞 be a class, rise^last ≥ 10⁴, and let the batch, a 𝒞-mesh, have room for D_last. Take the series of 5.5(j) and 6.5(vii) for a cost. For every phase i ≤ last, for all large k some move from D_i to D_(i+1) (with D_(last+1) = D_0) at pack size k is sound for 𝒞, the cost, w_i and w_(i+1) (with w_(last+1) = w_0), with the factor 1 for i < last and 1/4 at i = last.

Route. Apply 4.3(iii). A shrink phase (r = 0): c_W(w_(i+1)) = rise^(i+1)·(q₀ + 2ε₀) ≤ rise^i, as 1.000001·0.999992 < 1, and β_(i+1)·α_i·3 < β_i. The refresh phase (r = 1, factor 1/4): c_W(w_0) = q₀ + 1601 + 2ε₀ + 32·β_0·α_R ≤ 1634 ≤ 10⁴/4 ≤ rise^last/4, and β_0·α_R·3·0 = 0 < β_last/4.

**Checks.**

- *The rise.* 1.000001·0.999992 = 0.999992999992 < 1, while rise = 1.00001 would give 1.00000199992 > 1: the rise must stay below 1/0.999992 ≈ 1.000008. And q₀ + 1601 + 2ε₀ + 32 = 1633.999992 ≤ 2500 = 10⁴/4.

*Needs:* §§4.3, 5.5, 6.5, 7.2.

Locators: G/Strategy.lean (weight; step), proved in OAI26lib.

*Status:* definitions; T1.

### 7.4 Strategies from meshes

Prove:

- (iv) Let 𝒞 be a class. If for some last with rise^last > 10⁴ there is a batch with max(2, d)^(20·4^last) ≤ M, in particular under (M_𝒞), then for every cost there is a strategy for 𝒞 and that cost.
- (iv′) In particular, under (M) every cost has a strategy for 𝒞_ℚ, which is the conclusion of OAI26lib's strategy class (3.8(f)).

The choices are made in this order, as in OAI26lib (G/Strategy.lean, the instance of the strategy class): the length last; the mesh; the series, with fixed amplifications; the weights; and finally one pack size k that is large for all last + 1 phases.

Route. Since rise > 1, some last has rise^last > 10⁴; under (M_𝒞), take r = 20·4^last, which gives a mesh with M ≥ max(2, d)^r ≥ 2, a batch. 7.2(ii) gives room for D_last; 5.5(j) and 6.5(vii) give the series; 7.3(iii) for the last + 1 phases gives eventual soundness of each, and one k serves all of them (Mathlib `Filter.eventually_all`); #D_0 = 6 + d ≥ 6.

**Checks.**

- *How long the cycle is.* rise^last > 10⁴ asks last > ln(10⁴)/ln(1.000001) ≈ 9.21·10⁶.
- *An instance.* The class of zero pseudometrics satisfies (M_𝒞) (7.1), so (iv) gives it a strategy for every cost; against that class every x ≥ 0 is a quote.

Remark (on the hypothesis (M)). The meshes of the first Check of 6.1 do not give (M). OAI26lib constructs meshes for prices only in its instance of the mesh class (Euc/MeshProof.lean, transport and the instance of the mesh class), under the failure of a flat. ArithmeticTensorProductFormulaPartV, the family's part on classes that exclude a cube, is to define when a class excludes the n-cube (the distance |s Δ t|^(1/2) on the subsets of {1, …, n} is not one of its members), to build 𝒞-meshes for every class that excludes a cube, and to show that 𝒞_ℚ excludes the n-cube exactly when there is no flat over ℚ in dimension n; the conclusion of the family's induction is that every ℝ^n carries one. So (M) is supplied only inside the proof by contradiction of that conclusion, where (iv′) and the instance of the feedback class are used. This roadmap does not say whether (M) holds. Statements (i)–(iii) of this layer and Layers 1–6 use no such hypothesis. OAI26lib's instance of the strategy class (G/Strategy.lean) is (iv′) with the batch that the mesh class gives at r = 20·4^last (G/Strategy.lean, batch_exists); it is the only occurrence of a flat in the press outside the statements of the classes and the steps listed in the Remark of 7.1.

*Needs:* §§3.8, 5.5, 6.1, 6.5, 7.1, 7.2, 7.3; Mathlib `Filter.eventually_all`.

Locators: G/Strategy.lean (the instance of the strategy class), proved in OAI26lib.

*Status:* T1.

### Examples

The direction sets of a batch with d = 2; the rise and the refresh rate.

### Dependencies

7.1 needs 6.1 and ArithmeticTensorPricesPartII §6.2. 7.2 needs 5.1 and 6.1. 7.3 needs 4.3, 5.5, 6.5 and 7.2. 7.4 needs 3.8, 5.5, 6.1, 6.5, 7.1, 7.2 and 7.3.

## Layer 8: what the manuscripts state

This layer compares the press of Layers 1–7 with the compression lemma of the manuscripts. No statement of the roadmap rests on it.

### 8.1 The compression lemma of ATG

ATG states, as its Lemma 10.1 (compression to prescribed precision, in Section 10.1, p. 39), under the assumption of a modular k-flat and no modular (k + 1)-flat: a replicated network cut into graph blocks, inside an exterior signed sum, can be replaced by networks of tasks with the same open bits over valid settings. Each entry changes by a multiple of 2^z plus at most 2^(−z), the total internal message length is about X* after N rounds that halve the load, and the work and the checks are bounded. Its Section 10.3 (p. 41) lowers the energy uniformly by a six-point substitution and restores the degree with port graphs, using cube exclusion (p. 42); its Section 10.4 (p. 44) groups lanes by smoothed loads and takes common coordinates from a random list of linear maps. It uses the lemma in Section 11 (Lemma 11.1, p. 51) and in Section 15.3 (p. 71), and cites for it OAI26: Section 11 (port graphs from cube exclusion; Definition 11.1, p. 54, and Proposition 11.2, p. 55), Theorem 12.1 (p. 59) with Lemma 12.2 (six-party energy saving, p. 61), and Theorem 13.1 (iterated compression) with Lemmas 13.2 (p. 63) and 13.3 (p. 68).

*Needs:* §§4.2, 5.5, 6.5.

*Status:* the manuscripts state.

### 8.2 Differences from the manuscripts

One line each, this roadmap first and ATG Sections 10.3–10.4 second:

1. A potential a·W + b·V with phase weights; ATG uses the energy Y² = nd·Σ w².
2. Shrinking by a midpoint discount in first powers (5.2), with discount factor q₀ = 0.99999; ATG uses a six-point motif in squared distances with J = 31/16 (OAI26 Lemma 12.2).
3. A shrinking move lowers W by the factor q₀ + 2ε₀ and may raise V by 3α, the weights paying for it; ATG lowers the energy by a factor ρ < 1.
4. No body moves in mode 0 and labelled bodies move in mode 1; in ATG thin positions move to A or to B.
5. 2^k positions merge into one cell, with labels from fair motions on 2^b packets; ATG uses the slot assignment of OAI26 Lemma 13.2.
6. #D becomes (#D + 1)⁴; in ATG the degree becomes a large power of two.
7. Neither a flat nor its failure enters shrinking or refreshing; the failure enters only through the meshes of Layer 7. ATG Lemma 10.1 assumes both a flat and the failure of the next one.
8. A mesh with a first-power centre bound and d directions with d^r ≤ M; ATG uses port graphs of fixed degree with a Poincaré inequality in squared distances.
9. Ports become new bases, a cell per subpack head and point; ATG splits log D₀ lane bits off as a port number.
10. Smoothing by a damped sum over walks of length at most k with seeds capped at 2^k; ATG takes a maximum over the component with rate 4d₀.
11. Subpacks and bundles live inside the refreshing move; ATG groups in the repacking.
12. Refreshing multiplies W by about 1602 and rebuilds V, paid for by a_last ≥ 10⁴; ATG pays the factor d₀ + 2J′_f on the energy.
13. No exceptional bases: singleton bundles and forecast errors are paid for by the drift; ATG cuts out and sets aside their fields.
14. A deterministic deck from greedy choices and multiplicative weights; ATG uses a random list and a union bound.
15. All levels u ≤ k at once, with one statistic (mixedness); ATG uses one grouping level and two statistics.
16. The least integer score; ATG chooses by Markov's inequality.
17. Any additive bijection fixing the low part, in every layer; ATG uses an affine map of the high part with a shear of the low part, once per round.

The further differences of the press (one use of the lemma, tasks as branching programs, errors per layer) are left to ArithmeticTensorProductFormulaPartVII, which is to state them.

*Needs:* §§1.3, 2.5, 2.7, 5.2, 5.5, 6.1, 6.5, 7.4.

*Status:* the manuscripts state; the comparisons are written here from those texts and from OAI26lib.

### Examples

The two-lane loop of 1.3 under both measures of item 1 of 8.2: its potential at the weight (1, 1) is W + V = 2 + 4 = 6, and the formula Y² = nd·Σ w² of ATG Section 10.3 (p. 41), with n = 2 positions, d = 1 and two arcs of width 1, gives 2·1·2 = 4. The loop is no network of ATG, whose arcs join distinct bases; only the formula is evaluated.

### Dependencies

8.1 compares with 4.2, 5.5 and 6.5. 8.2 compares with 1.3, 2.5, 2.7, 5.2, 5.5, 6.1, 6.5 and 7.4.

## Downstream consumers

- **ArithmeticTensorProductFormulaPartVII** is to build the protocol layers of the press, their iteration, the last pass and the instance of the feedback class on: fabrics, potentials and good fabrics (Layer 1); markets, shapes, layouts, patterns and validity, stencils, moves, quotes, fees, kept widths, the best mode, piles, outcomes, soundness, strategies and the strategy class (Layer 3); the mesh hypothesis (7.1) and strategies from meshes (7.4); the short deck (2.5), banks and the mixed repacking (1.5, 2.7); and the differences of 8.2, which it continues.
- **ArithmeticTensorProductFormulaPartIX** is to name the Remark of 7.1 as the account of how the press uses the failure of a flat.

The other parts of the family number the statements of this part as in the left column. Cited on a *Needs:* line, each is the section in the right column, with its clause label where one clause is meant (5.2(e), 6.3(iii), 5.5(j)); the left column holds no id of this roadmap:

| Label | Here |
| --- | --- |
| §1, the hypothesis (M) | 7.1 |
| §2(a), §2(b), §2(c); §2(i), (ii), (iii) | 1.2, 1.3, 1.4; 1.3(i), 1.3(ii), 1.1(iii) |
| §3(a), §3(b), §3(c), §3(d) | 3.1, 3.2, 3.3, 3.4 |
| §4(a), §4(b), §4(c); §4(d), (e), (f) | 3.5, 3.6, 3.7; 3.8(d), (e), (f) |
| §5, §5(i), (ii), (iii) | 4.1, 4.2(i), 4.3(ii), 4.3(iii) |
| §6(a), (b), (d); (e); (f), (g); (c), (h), (i); (j) | 5.1; 5.2; 5.3; 5.4; 5.5 |
| §7(a); (b), (i), (ii); (c), (iii); (d), (iv)–(vi); (vii) | 6.1; 6.2; 6.3; 6.4; 6.5 |
| §8, §8(i), (ii); (iii); (iv) | 7.2; 7.3; 7.4 |
| §9, §9(i), (ii); the sums over a subgroup | 2.1; 2.2 |
| §10, §10(i); (ii); (iii) | 2.3; 2.4; 2.5 |
| §11, §11(i)–(iii); (iv); (v) | 2.6; 1.5; 2.7 |
| §12(a); (b) | 8.1; 8.2 |

## Scope and ownership

This roadmap owns, for a pseudometric family or a class 𝒞, with 𝒞_ℚ as the family's case:

- packets of 𝔽₂^k; frames, fabrics, goodness, the potential and its quantities, roles, volumes and rates, packet errors, loss and mixedness; repacking along an additive bijection (Layer 1);
- the Walsh identities on 𝔽₂^h × 𝔽₂^l in terms of Tau Ceti's Walsh characters, the sums over a subgroup and its cosets, mixers and their penalties, the greedy mixer, the short deck, dispersion and centred dispersion, scores, banks and the mixed repacking (Layer 2);
- markets, shapes, layouts, traces, routes, plans, patterns and validity, windows, stencils and moves; quotes against a pseudometric family, fees and fairness, kept widths, the best mode, piles and outcomes; sound moves and strategies (Layer 3);
- bills, the rates, quality and series, and the soundness they give (Layer 4);
- the market of a direction set, fair motions, the waist for every class, cost tables, the shrink stencil and the shrink series (Layer 5);
- 𝒞-meshes and batches, diffusion, cuts and spans, schedules, bundles and encoders, the refresh pattern and the refresh series (Layer 6);
- the mesh hypothesis, direction sets, sizes, phase weights and strategies from meshes for every class (Layer 7);
- the comparison with ATG and OAI26 (Layer 8).

𝒞-meshes are defined here, in 6.1, for every pseudometric family. ArithmeticTensorProductFormulaPartV, the family's part on classes that exclude a cube, is to define that notion and to construct 𝒞-meshes for such classes; this roadmap uses only the definition of a mesh.

Left to other roadmaps, and stated there:

- classes of pseudometrics and the tensor-free metric theorem: ArithmeticTensorPricesPartII §6.2; dual-test prices, their wire pseudometric, laws, compactness and insertion: ArithmeticTensorPricesPartII §8.4;
- the wire pseudometrics of dual-test prices as a pseudometric and their pull-backs: PlanarPricesInPositiveCharacteristic §1.2; the class 𝒞_K: step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2;
- the CN inequality for classes: ArithmeticTensorProductFormulaPartIII §6.1(a) states and proves it, and ArithmeticTensorProductFormulaPartII §4.5 cites it as its clause (f), the label under which the family uses it;
- the CN characterisation of CAT(0) spaces: CATZeroSpaces §1.1;
- the Walsh expansion, Plancherel and convolution: BooleanFunctionAnalysis §§1.1–1.4, with Tau Ceti `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh` and `TauCeti.expect_mul_eq_sum_walshCoeff` already in the library; the finite Fourier transform over a finite field: FourierDeligneTransform §0.2, with the orthogonality of a code and its dual already in Tau Ceti as `Submodule.sum_addChar_dotProduct`;
- Hedge: RegretMinimizationAndEquilibria §1.2; multiplicative weights against best responses, the multiplicative bound of Hedge and the rows it gives against best responses: RegretMinimizationAndEquilibria §2.3.

Left to later parts of the family, which are to state them:

- scales, the feedback property, the classes of the induction, deployment, and the markets, requests and quotes of wire templates (whose markets with no marked wire are the markets of 3.1, and whose quote for one demand wire per pin is the quote of 3.5 for 𝒞_ℚ): ArithmeticTensorProductFormulaPartIV;
- the conclusion of the press under (M), the stamp class and the deployment class, with the parameters, the iteration and the last pass: ArithmeticTensorProductFormulaPartVII.

## Exact supplier contracts

### From Mathlib

- `ZMod.card`, `Fintype.card_fun`, `Fintype`, `AddCommGroup`: packets and the cardinality of 𝔽₂^k (1.1, 1.2).
- `Real.sqrt`: V and drift (1.3, 4.1).
- `AddEquiv`, `Equiv.sumArrowEquivProdArrow`: repacking and mixers (1.5, 2.1, 2.3).
- `AddSubgroup.toZModSubmodule`: subgroups of 𝔽₂-vector spaces as subspaces (2.2).
- `AddChar.sum_eq_ite`: the character case of 2.1(ii), named in its route.
- `Real.add_one_le_exp`: the count of columns in 2.5.
- `Finset.sum_mul_sq_le_sq_mul_sq`: Cauchy–Schwarz for finite sums (4.2).
- `exists_nat_ge`, `tendsto_pow_const_div_const_pow_of_one_lt`: the constant and the limit of 4.3.
- `Nat.ceil`: fair motions (5.1). `Nat.findGreatest`: cuts (6.2). `Filter.eventually_all`: one pack size for all phases (7.4).

### From Tau Ceti

- `TauCeti.walsh`, `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff` (Analysis/Fourier/BooleanCube/Walsh.lean and Plancherel.lean): χ_x is `TauCeti.walsh` at the support of x and f̂ is 2^(h+l) times `TauCeti.walshCoeff` (2.1).
- `Submodule.sum_addChar_dotProduct` (InformationTheory/Coding/CharacterSum.lean): the character sum over a code at R = 𝔽₂ with the primitive character of value −1 at 1 (2.2(a)).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §6.2: the definition of a class of pseudometrics (closed, stable under pull-back and positive multiples, insertion at every fraction of a segment, the two laws of §6.1), used in the Conventions, 5.2, 5.3, 5.5 and Layer 7.
- §8.4: dual-test prices over a field, their wire pseudometric d_p, (a) the laws and (c) compactness and insertion; used for the family's case in 3.5, 5.2 and 6.1.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §1.2: d_p is a pseudometric, and pull-backs and positive multiples of dual-test prices are dual-test prices (its API); used for the family's case in the Conventions, 3.5, 5.2 and 6.1.
- §4.2, route step 1: the wire pseudometrics of dual-test prices over a field K on nonempty finite sets form a class as in ArithmeticTensorPricesPartII §6.2; used in 5.2 for 𝒞_ℚ.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §4.5, its clause (f): for a class 𝒞 as in ArithmeticTensorPricesPartII §6.2, a member d on I and o at fraction t between x and y, d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for every z ∈ I; used at t = 1/2 in 5.2. ArithmeticTensorProductFormulaPartII §4.5 cites it from ArithmeticTensorProductFormulaPartIII §6.1(a), which states and proves it (status T2 there).

### From TauCetiRoadmap.CATZeroSpaces

- §1.1: the CN inequality at a midpoint and its characterisation of CAT(0) spaces, the form in which ArithmeticTensorProductFormulaPartII §4.5 states the inequality for classes (5.2).

### From TauCetiRoadmap.BooleanFunctionAnalysis

- §§1.1–1.4: Walsh characters, coefficients and the expansion, Plancherel, and the normalised convolution with its coefficients (2.1, 2.2).

### From TauCetiRoadmap.FourierDeligneTransform

- §0.2: the finite Fourier transform on a finite-dimensional vector space over a finite field with a nondegenerate character, and its API: the transform of the indicator of a subspace U is #U times the indicator of U^⊥ (2.2(a)).

### From TauCetiRoadmap.RegretMinimizationAndEquilibria

- §1.2: Hedge with its additive regret bound, for the comparison in 2.5.
- §2.3, multiplicative weights against best responses, in its Layer 2 (two-player zero-sum matrix games): for a matrix with entries in [0, R], R > 0, a nonempty finite set of columns and 0 < ε ≤ 1, if every probability vector q on the columns has a row of mean payoff at most v > 0 against q, then every natural number N with R·ln #columns ≤ ε²·v·N has rows i_1, …, i_N whose sum in every column is at most (1 + 2ε)·v·N. Used in 2.5 at ε = 1, where it gives column averages at most 3v once N ≥ max(1, (R/v)·ln #columns); the route there is the multiplicative bound of Hedge of the same section.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0, 2026 (Apache-2.0; machine-written, unrefereed). Files under HeckeWeil/Flats/Press (Net, Facts, Lane, Pattern, Stencil, Fee, Technique, Pack, Walsh, Greedy, Deck, Discrepancy, Score, and Geo: Bill, Energy, Rates, Motion, Shrink, ShrinkRoutes, ShrinkMove, Discount, Bundle, Probe, Diffuse, Refresh, RefreshRoutes, RefreshMove, Strategy; for 7.1, FeedbackAPI, Result, Tune, Iteration, Compressed, Finale; for 2.7, Protocol; for 3.6, Sale), HeckeWeil/Flats/Euc (Frame, Mesh, MeshProof, Tools), HeckeWeil/Flats/Proof.lean, HeckeWeil/T/Exact/Laws.lean and Transcendence/Schanuel (TensorPrice/Basic.lean, Cube/Geodesic.lean).
- [ATG] OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition, repository openai/math (unrefereed). Lemma 10.1 and Section 10.1 (pp. 38–39), Sections 10.3 (pp. 41–42) and 10.4 (p. 44), Section 11 with Lemma 11.1 (pp. 50–51), Section 15.3 (p. 71).
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, OpenAI Math Release preprint, November 24, 2026 edition, repository openai/math (unrefereed). Section 11 with Definition 11.1 (p. 54) and Proposition 11.2 (p. 55), Theorem 12.1 (p. 59), Lemma 12.2 (p. 61), Theorem 13.1 and Lemma 13.2 (p. 63), Lemma 13.3 (p. 68).
