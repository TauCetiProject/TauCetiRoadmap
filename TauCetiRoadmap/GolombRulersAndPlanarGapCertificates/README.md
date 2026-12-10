# Roadmap: Golomb rulers and planar gap certificates

**Summary.** This roadmap builds finite positional machinery for ordered Golomb rulers and for
arbitrary cyclic planar difference sets. On the line it defines normalized ordered rulers and
least diameter, sets out exact sliding-window occupancy and lag data, and proves the rational
identity `k² − N = BOUND − EDGE − LAG − INTERIOR`. The windows contain `u` consecutive integer
sites and extend past both ends of the ruler; they are not cyclic windows. On the circle it
defines planar difference sets directly by unique directed differences, with no Singer
construction or classification assumption, and develops oriented gaps, cuts and contiguous
suppliers. Every prime divisor `p` of the order is a Hall multiplier. The same explicit translate
`D − c`, where `c = −q ∑D`, is fixed by all these multipliers. Cutting at an oriented gap `g`
gives an integer Golomb ruler of diameter `v − g`, realizes every integer distance below `g`, and
omits `g` itself.

Later layers treat two independent strengthenings. One divides gaps in a multiplier-invariant
set, decomposes positive integers into prime-root chains, and turns a signed integer score into
an exact cap certificate, including the binary constant `295507/2177280` and a fully quantified
even-order floor. Its proof of gap division does not invoke the Hall theorem. The other keeps
positional exact-once suppliers in labelled runs and rotation-anchored cyclic words, combines
two windows in a piecewise envelope, and derives rank constraints without equating an inventory
relaxation with a planar circle.

The principal Tau Ceti supplier is **SidonSetsAndLinearEquations**: its finite-set Sidon API,
unique-difference counting argument and `sidonNumber_isEquivalent` are used, rather than
restated. Mathlib supplies finite-set and ordered-list combinatorics, `ZMod`, exact rational
arithmetic and asymptotic equivalence. Layer 1 is the linear foundation. Layer 2 is the general
cyclic foundation. Layer 3 proves invariant gap-division scores independently of Hall
multipliers, and Layer 4 joins exact-once covers to sound inventory deductions. Finite censuses
and inventory values are checks within their stated scopes, not a solution of Erdős #30 or an
improvement of its exponent.

**Implementation order.** Prove in the order the sections appear. Each section's `*Needs:*` line
names what it takes from earlier ones, and no target needs a result proved later.

1. §1.1 needs only `SidonSetsAndLinearEquations` and Mathlib: ordered rulers, `marks`, the Sidon
   bridge, `leastRulerDiameter`. Everything after this uses those four names.
2. §1.2–§1.3 need §1.1: the window and lag definitions, the two occupancy moments, then the ledger
   identity. `windowVariance_split` is the only substantive step; the ledger is its substitution.
3. §2.1–§2.2 need the `ZMod` API only, and are independent of Layer 1: planarity, oriented gaps,
   `nextMark`, block sums, cuts, and the subgap/mex statements.
4. §2.3 needs §2.1 and Hall–Ryser Theorem 3.1. This is the only section where the multiplier
   theorem is invoked; the centre `c = −q ∑D` is computed, not assumed.
5. §3.1 needs §2.1 only: gap division under an assumed invariance, with no Hall step and no
   planarity.
6. §3.2–§3.3 need §3.1 and Mathlib's `ordCompl`: root chains, the score maximum, the coefficient
   system and the `q = 32768` certificate. §3.4–§3.5 then instantiate §3.3's comparison.
7. §4.1 needs §1.1 for runs; §4.2 needs §2.1 for the cyclic word. §4.2's transfer uses planarity
   and nothing from Layer 3.
8. §4.3 needs §4.1 and §4.2: `CoverBound`, the rank transfer, the halving inventory, and the
   inventory exclusion. The finite searches enter as hypotheses, so no target waits on one.
9. §4.4 needs §4.2; §4.5 needs §4.1 and §4.3; §4.6 needs §4.3.

Two consequences worth checking cheaply: `primeRoot` is used only in Layer 3, and a multiplier is
invoked only in §2.3 — elsewhere invariance is an assumption, never a conclusion.

## Conventions

- **Sets and order.** A finite set is a `Finset`. An ordered ruler with `n` gaps has `n + 1`
  strictly increasing integer marks `a : Fin (n+1) → ℤ`; normalized rulers have `a 0 = 0`. Its
  positive differences `a j − a i`, for `i < j`, are pairwise distinct, and its diameter is
  `a n − a 0`. The underlying `Finset` is a `Finset.IsSidon`; sorting gives the converse.
  `leastRulerDiameter n` is the least diameter over normalized `n`-gap rulers. Thus its mark count
  is `n+1`: elsewhere `k` may continue to denote a mark count without changing this indexing.
- **Sites and diameter.** In Layer 1, `A ⊆ {0, …, N − 1}` is finite, `N` counts sites and
  `k = |A|`. A normalized ruler of diameter `D` occupies `D + 1` sites ending at its last mark,
  but `N` in the ledger need not be its diameter plus one. Counts are naturals; signed window
  endpoints and marks are integers; ledger values are rationals. Natural subtraction is not used
  where truncated subtraction could change a statement.
- **Linear windows.** For `1 ≤ u ≤ N`, the window at `t : ℤ` is the `u`-site set
  `Icc t (t + (u : ℤ) − 1)`. Starts range over `Icc (−((u : ℤ) − 1)) ((N : ℤ) − 1)`, so there
  are `T = N + u − 1` starts. Interior starts are `0, …, N − u`; edge starts are the other
  `2(u − 1)`. Occupancy is `a_t = |A ∩ Icc t (t + (u : ℤ) − 1)|`, and the global mean is
  `ku/T` throughout. There is no reduction of marks or starts modulo `N`.
- **Planar order.** In Layers 2–4, `q ≥ 2`, `v = q² + q + 1`, `k = q + 1`, and
  `D : Finset (ZMod v)`. Planarity means `|D| = k` and every nonzero residue has exactly one
  ordered representation `d₁ − d₂` with `d₁,d₂ ∈ D`. This includes every cyclic planar
  difference set, not only a Singer representative. Translations and unit dilations preserve the
  class.
- **Orientation.** Display the standard representatives increasingly as `c₀ < ⋯ < c_{k−1}`. The
  successor of `c_i` is cyclic, and `g_i` is the positive natural representative of
  `c_(i+1) − c_i`, with the last successor `c₀`. Thus `g_i > 0`, `∑g_i = v`, and a fixed-width
  forward span keeps its starting mark and orientation. A cut at `g_i` starts at `c_(i+1)` and
  unwraps in that direction; it is not a search over arbitrary infixes.
- **Exact once.** A directed difference has a supplier pair; a contiguous supplier is a cyclically
  ordered block carrying that pair. Exact-once covers in Layer 4 retain the block and its anchor.
  Leech–Golay difference bases only require every distance to occur at least once, and are not
  models of the exact-once multi-run covers used here.
- **Examples versus conclusions.** The all-planar census values `76/185/245/464` at
  `q = 32/64/81/128` and the prime-chain floor `G ≥ 52457` at `q = 32768` are finite calibration
  examples with their hypotheses intact. The relaxed labelled staircase allows several runs and
  repetitions above its cutoff, has 12 gaps through `L = 60`, and requires 13 at `L = 61`.
  Here `L_max(n)` is the greatest `L` for which one normalized `n`-mark Golomb ruler supplies each
  distance `1,…,L` exactly once. Specializing the relaxed data to one run proves `L_max(13) = 60`:
  the 13-mark witness covers through 60, while a cover through 61 would give one of the excluded
  12-gap relaxed covers. This is not the least diameter of a 13-mark Golomb ruler. The separate
  `N = 611` example is the exact window comparison `81·611³ < (8·131²−8·131+2)²`, not an
  inventory cap; every inventory cap remains a relaxation value, not a planar minimum.

## Layer 1: Ordered rulers and the exact linear window ledger

### 1.1 Ordered rulers, least diameter, and the Sidon bridge

Define `OrderedRuler`, `IsGolomb`, `diameter` and `leastRulerDiameter` as in the Conventions. Prove
`isSidon_marks_of_isGolomb` and `exists_orderedRuler_isGolomb`: normalization and sorting identify
ordered rulers with finite `Finset.IsSidon` sets of integers. Prove
`leastRulerDiameter_spec`: rulers exist in every finite size and the least diameter is attained.
Prove `leastRulerDiameter_le` for every normalized ruler, and
`card_distance_image_of_isGolomb`: an `n`-gap ruler has exactly `choose (n+1) 2` positive
distances. Also prove `isGolomb_translate`: integer translation preserves Golombness and diameter.

For every `N > 0` and `n`, prove `sidonNumber_leastRulerDiameter_bridge`:
`n + 1 ≤ TauCeti.sidonNumber N ↔ leastRulerDiameter n ≤ N − 1`. The direction from a ruler to a
finite set uses translation by one site; the converse normalizes and sorts an `(n+1)`-element
subset. Derive `leastRulerDiameter_isEquivalent_sq`: `leastRulerDiameter n` is asymptotic to `n²`,
using `TauCeti.sidonNumber_isEquivalent` and the bridge just proved. This is a consequence of the
existing asymptotic, not another proof of it or an `O_ε(n^{1+ε})` deficit theorem.

The diameter convention agrees with the least ruler length in OEIS A003022 and with the interface
in formal-conjectures PR #7203: its mark index `n+1` corresponds to that source's `n` marks. That
pull request also supplies a useful exact-cardinality characterization and small
witness/exclusion checks; this roadmap specifies its ordered-ruler interface independently rather
than copying its Apache-2.0 code.

*Needs:* SidonSetsAndLinearEquations §§1.1, 2.4; Mathlib `Finset.sort`, `Nat.sInf`,
`Asymptotics.IsEquivalent`.

**Checks.**
- `leastRulerDiameter 0 = 0`, `leastRulerDiameter 1 = 1`, `leastRulerDiameter 2 = 3`, and
  `leastRulerDiameter 3 = 6`, the last witnessed by `{0,1,4,6}` with exclusion below 6. Also
  `leastRulerDiameter 4 = 11`, witnessed by `{0,1,4,9,11}` with exclusion below 11.
- The equivalence at `N = 7` distinguishes sites from diameter: a three-gap, four-mark ruler has
  diameter 6 and occupies 7 sites. PR #7203 leaves the exact 29-mark value open; no 29-mark value
  is assigned here.
- Sorting `{0,2,3}` is not a Golomb ruler because distance 1 occurs twice, although the set is
  normalized and has the right number of marks.

### 1.2 Windows, starts, and the two occupancy moments

Define `linearWindow`, `windowStarts`, `interiorStarts`, `edgeStarts`, `windowCount`, `shortLags`,
`lagCount`, `windowMean`, `usedLagWeight`, `shortLagDeficit`, `windowVarianceOn`, and
`windowVariance` literally as follows. For `1 ≤ d < u`, let
`r_A(d) = #{x ∈ A : x + d ∈ A}` and put
`P_A(u) = ∑_{d=1}^{u−1} (u−d) r_A(d)` and
`Δ_A(u) = ∑_{d=1}^{u−1} (u−d) (1−r_A(d))`, with rational casts outside the finite sums.

Prove the cardinality formulas `|windowStarts| = T`, `|interiorStarts| = N − u + 1`, and
`|edgeStarts| = 2(u−1)`. For every mark `x ∈ A`, exactly `u` starts cover it; for every pair
`x,y ∈ A`, exactly `(u − |y−x|)₊` starts cover both. Hence prove the exact moment identities
`∑_t a_t = ku` and `∑_t a_t² = ku + 2P_A(u)`. If `V` is the sum of `(a_t − ku/T)²` over all starts,
also prove `V = ku + 2P_A(u) − (ku)²/T`. All sums are over the displayed linear starts, without a
cyclic identification of the two ends.

*Needs:* Mathlib `Finset.Icc`, `Int.card_Icc`, finite-sum interchange, `Int.natAbs`.

**Checks.**
- For `A = {0,1,4}`, `N = 5`, `u = 2`, the starts are `−1,0,1,2,3,4`, the occupancy vector is
  `(1,2,1,0,1,1)`, the mean is 1, and `P_A(2) = 1`. Thus the moments are `6 = ku` and
  `8 = ku + 2P`; `V = 2` as well.
- At `t = 4` the window is `{4,5}`; `0` is not wrapped into it. At `N = u = 1` there is exactly one
  start and one site, and the formulas hold for both possible subsets of `{0}`.

### 1.3 The four-term exact ledger

Split `V = V_edge + V_int` according to the edge and interior starts, and set

```
BOUND    = (u−1)²/u − N/u + kT/u,
EDGE     = T V_edge/u²,
LAG      = 2T Δ_A(u)/u²,
INTERIOR = T V_int/u².
```

The identity `P_A(u) + Δ_A(u) = u(u−1)/2` is `∑_{d<u}(u−d)(r_A(d) + 1 − r_A(d))` and holds
for **every** finite `A`; so does `window_ledger_identity`, for every `1 ≤ u ≤ N`:
`k² − N = BOUND − EDGE − LAG − INTERIOR` over `ℚ`. Sidonness enters only at `LAG ≥ 0`, where it
supplies `r_A(d) ≤ 1`. Neither `usedLagWeight_add_shortLagDeficit` nor `window_ledger_identity`
carries an `IsSidon` hypothesis; adding one would state less than the arithmetic gives. The route is substitution of the two moments,
the edge/interior variance split and the lag identity; clearing denominators is exact rational
algebra.

Prove nonnegativity of `EDGE`, `LAG` and `INTERIOR`, and the equivalent slack identity
`BOUND − (k² − N) = EDGE + LAG + INTERIOR`. Derive only its immediate bound
`k² ≤ T(k+u−1)/u`; do not turn the exact identity into an asymptotic improvement by assertion.
The statement and proof architecture follow Jeromie Beasley's window-ledger programme and the
Open Math coordinator lane's `Foundation.lean`/`TheoremA.lean`, freshly interfaced to
`Finset.IsSidon` here.

*Needs:* §1.2; SidonSetsAndLinearEquations §1.1; Mathlib exact division in `ℚ`, `sq_nonneg`.

**Checks.**
- With the data of §1.2, `T = 6`, `V_edge = 0`, `V_int = 2`, `Δ_A(2) = 0`, and
  `BOUND = 7`, so `INTERIOR = 3` and `4 = 9−5 = 7−0−0−3`. The separate variance formula gives
  `2 = 6 + 2 − 6²/6`.
- The binding case `Δ_A(u) = 0` removes only the `LAG` term; it does not imply `EDGE = 0` or
  `INTERIOR = 0`. In particular a zero-lag check must not silently replace the four-term identity
  by the coarse Erdős–Turán inequality.

## Layer 2: Planar difference sets, oriented cuts, and Hall multipliers

### 2.1 General planar sets and oriented gap words

Define `IsCyclicPlanar q D` by unique directed differences. Prove
`isCyclicPlanar_iff`: it is equivalent to `|D| = q+1` together with `D.IsSidon`, using
`Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq` for the counting direction. Prove
invariance under translation and dilation by a unit. Singer's existence theorem and every claim
classifying planar sets remain outside this section.

Define the sorted representatives, cyclic successor, `nextMark`, `largestGap`, and fixed-width
`orientedBlockSum`. For `q ≥ 2`, prove positivity, `∑_i g_i = v`, and the gap-length
injectivity `card_gapInventory_of_isCyclicPlanar`: equality
`g_i = g_j` supplies the same nonzero directed difference twice, so `i = j`. Consequently the
largest gap has a unique oriented index. For each `1 ≤ w < k`, prove that the `k` width-`w`
forward spans are positive and pairwise distinct, and that their sum is `wv`. For any nonempty
family of `n` distinct positive naturals, also prove the elementary envelope
`∑x + n(n−1)/2 ≤ n max x`; applied to a
fixed width it yields a rational lower bound on the largest forward span.

The ordered-gap and triangular/block-envelope targets overlap mathematically with the pinned
`d0d1/singer-theorem-lean` modules `GapDistinctness.lean`, `GapBound.lean` and `SidonGap.lean`.
That repository is GPL-3.0-only. These are fresh Tau Ceti specifications, with attribution, not
copies or ports of its definitions or proofs.

*Needs:* SidonSetsAndLinearEquations §§1.1, 1.3; Mathlib `Finset.sort`, `ZMod.val`, `Fin.rotate`,
`Finset.max'`.

**Checks.**
- For the Fano set `D = {0,1,3} ⊆ ℤ/7`, the oriented gaps are `(1,2,4)`, their sum is 7, and the
  width-two forward spans are `(3,6,5)`, whose sum is 14. The maximum gap 4 occurs exactly once.
- `{0,1,2} ⊆ ℤ/7` is not planar: difference 1 has more than one ordered supplier. A proposed gap
  definition returning natural zero at the wrap must fail the positivity check.

#### The four exact all-planar minima

For `q = 32, 64, 81, 128` the target `planar_census_examples_scoped` quantifies over **every**
cyclic planar set of that order, not over one Singer orbit. It asserts the lower bounds
76, 185, 245, 464 and an attained equality at each order. The universal quantifier is justified by
a completeness argument that needs no classification of cyclic planes:

1. **A unit mark is forced.** Write `v = q²+q+1`. If no mark of `D` were a unit modulo `v`, each
   mark would be divisible by some prime `ℓ ∣ v`. The directed differences of marked multiples of
   `ℓ` are distinct nonzero elements of the subgroup of order `v/ℓ`, so `h_ℓ(h_ℓ−1) ≤ v/ℓ − 1`
   for the number `h_ℓ` of marked multiples. The bounds sum below `q+1`:

   | q | primes and largest allowed h_ℓ | sum | q+1 |
   |---|---|---|---|
   | 32 | 7: 12, 151: 3 | 15 | 33 |
   | 64 | 3: 37, 19: 15, 73: 8 | 60 | 65 |
   | 81 | 7: 31, 13: 23, 73: 10 | 64 | 82 |
   | 128 | 7: 49, 337: 7 | 56 | 129 |

   so some mark of `D` is a unit.
2. **Hall centring reduces the set to a multiplier orbit.** With `p = 2` for `q = 32, 64, 128` and
   `p = 3` for `q = 81`, Hall–Ryser gives `pD = D + b`. The centre `c = −q∑D` is well defined
   because `−(q+1)q ≡ 1 (mod v)`; summing `pD = D + b` gives `b = (p−1)c`; hence the zero-sum
   translate `E = D − c` is exactly `p`-invariant. Translation leaves the gap multiset unchanged.
3. **The forced unit normalises the orbit union.** If `a ∈ E` is a unit then `a⁻¹E` is again
   zero-sum and `p`-invariant and contains 1, so it is a union of `p`-orbits including the orbit of
   1; conversely every centred planar set is a unit dilate of such a normalised set.
4. **Enumeration is therefore exhaustive.** Listing every admissible orbit union and then every
   unit dilate of each normalised completion covers every cyclic planar set up to translation.
   Admissibility is exact, not approximate: `v` is odd, so a `k`-mark set is planar exactly when
   its `C(k,2) = (v−1)/2` folded distances `min(|x−y|, v−|x−y|)` are distinct.

The censuses hold 60, 144, 432 and 672 distinct centred planar sets with two minimisers each. At
`q = 32, 64, 128` the census is set-for-set equal to the centred unit dilates of the Singer set — a
finite proof that at those orders every cyclic planar set is a translate of a unit dilate of
Singer's — and at `q = 81` it reproduces the value 245 rather than the earlier sampled 272. Replay:
`replay/atlas-cyclic-planar-multiplier-dot/` of the source repository. In Lean this obligation is a
certified exhaustive check rather than a citation: the target records the statement, and
discharging it requires the enumeration as a certificate.

### 2.2 Oriented cuts, exact subgaps, and normalized rulers

Define `cutAtGap D i` by starting at the successor of mark `i` and unwrapping in the forward
orientation, on the representative `cutAt D x d` of a marked gap `(x, x+d)`. Prove
`cutAt_diameter_sites`: it has `k` marks, begins at 0, and has diameter `v − g_i`; and prove that
its successive linear gaps are the other cyclic gaps in their original order.

Prove the exact subgap statements `mex_differences_cutAtGap` and `cutGap_not_mem_differences`:
every integer `1 ≤ t < g_i` occurs as a positive difference of the cut ruler, but `g_i` does not. For existence, take the unique directed supplier modulo `v` and use
`0 ≤ a_m ≤ v−g_i`; for omission, compare a putative supplier with the pair forming the cut gap and
use directed uniqueness. Conclude `mex_differences_cutAtGap`: the least missing positive distance
is exactly `g_i`. No restriction to the maximum gap and no assertion about arbitrary integer
infixes is needed.

These cut/subgap targets are also formalized in Lucas Lu's RealGolomb preprint and companion
software (Theorem 3.3 and the declarations `subCutGap_mem_intDiffSet`,
`cutGap_not_mem_intDiffSet`). Cite that work and its CC BY 4.0/Apache-2.0 notices; do not present
the mathematical overlap as new priority or copy its implementation without the applicable
notice.

*Needs:* §§1.1, 2.1; Mathlib modular representatives, `Finset.image`, ordered-list rotation.

**Checks.**
- In the Fano example, cutting at `g = 4` gives `{0,1,3}` of diameter `3 = 7−4`. Its positive
  differences are `{1,2,3}`, so every `t < 4` occurs and 4 is missing; `mex = 4`.
- Cutting at the nonmaximum gap `g = 1` gives `{0,2,6}` of diameter `6 = 7−1`; its positive
  differences are `{2,4,6}`, so the stated omission holds away from the maximum gap as well.

### 2.3 Hall multipliers and one common zero-sum center

Let `D` be planar of order `q` and let `p` be any prime with `p ∣ q`. Prove
`exists_translate_dilate_prime_of_dvd`: multiplication by `p` is an automorphism of `ZMod v` and
there is `b : ZMod v` such that `pD = D + b`. This is the planar case `λ = 1` of Hall–Ryser, Theorem 3.1.

Use the following group-ring route, with `D` also denoting its coefficient-one sum and `*` denoting
reflection. From `DD* = q·1 + J` and `pD ≡ D^p (mod p)`, the coefficients of `C = (pD)D*` are
`1+p b_x` with `b_x ≥ 0` and `∑b_x = q/p`. Comparing identity coefficients in
`CC* = (q·1+J)²` gives `∑b_x² = (∑b_x)²`. Nonnegative cross terms force one nonzero `b_x`; at
that shift the coefficient of `C` is `k`, proving `pD = D+b`.

Define the common center by the literal formula `c(D) = −q ∑_{x∈D}x`, and the centered set by
`D − c(D) = {x−c(D) : x∈D}`. In `ZMod v`, prove `(q+1)(−q) = 1`, so
`c(D) = (q+1)^{-1}∑D`; hence `∑(D−c(D)) = 0`. Prove that the zero-sum translate is unique. For
every Hall shift as above, prove `b = (p−1)c(D)` and therefore `p(D−c(D)) = D−c(D)`. The center is
the same for every prime divisor of `q`; no separate recentering is allowed. This formula is the
zero-sum normalization in Corey Jones, Example 2.7, simplified using `q(q+1) = v−1`.

Translation preserves oriented gaps, so the translate and dilate operations of §2.1 apply to the
centered set. Later prime-root gap division must instead be proved from the invariance hypothesis
itself and must not cite `exists_translate_dilate_prime_of_dvd` or this section. Hall–Ryser Theorem 3.1 and
Jones Example 2.7 are proof sources, not admitted axioms.

*Needs:* §2.1; Mathlib `ZMod`, finite group rings over `ℤ` and `ZMod p`, `Finset.sum`,
`Nat.Prime`.

**Checks.**
- For `D = {0,1,3} ⊆ ℤ/7`, `c(D) = 6`, `2D = D+6`, and `D−6 = {1,2,4}` has sum 0 and is fixed by
  doubling. This also checks `(p−1)c(D) = 6`.
- For Jones's order-four example `D = {0,1,4,14,16} ⊆ ℤ/21`,
  `c(D) = −4·35 = 7` modulo 21. Then `D−7 = {7,9,14,15,18}` has sum 0 and is fixed by doubling.
  A center computed afresh for each prime, rather than once from `D`, fails the common-center
  interface.

## Layer 3: Invariant gap division and exact score certificates

### 3.1 Gap division for an invariant set, without a multiplier hypothesis

Work on the oriented cyclic clock of §2.1 and its cuts from §2.2. Let $D$ be a finite subset of $\mathbb Z/v\mathbb Z$, let $p$ be a unit modulo $v$, and assume only $pD=D$. Define **gap division** as the following statement: if $g$ is a natural number with $pg<v$ and $pg$ is a clockwise gap of $D$, then $g$ is also a clockwise gap. Prove this by pulling back the two endpoints and every mark of the empty open arc through multiplication by $p^{-1}$. This statement does not use planarity, Hall's theorem, a Singer construction, or a common center. Prove separately that translation and unit dilation preserve the oriented gap cycle, so gap division may be transferred to any equivalent presentation of $D$.

For an invariant **inventory** $A\subset\{1,\dots,v-1\}$, define division closure by $pg\in A\Rightarrow g\in A$ whenever $pg\in A$. Prove that the oriented gaps of a $p$-invariant set form a division-closed inventory. In particular, if $2D=D$, then every even gap $2h$ forces a gap $h$; iterating gives the odd part of every gap. Do not assume that every divisor of a gap is a gap, and do not infer an order on the cycle from the inventory statement.

*Needs:* §§2.1–2.2; Mathlib `ZMod`, `Finset`, `Function.Injective`.

**Checks.**
- On the Fano plane $D=\{0,1,3\}\subset\mathbb Z/7\mathbb Z$, the doubled centered translate has the same gaps $1,2,4$; the even gaps $2$ and $4$ force $1$ and $2$, respectively.
- Division closure does not say that the gap $4$ has a gap of length $3$ as a divisor.
- A set with no invariance hypothesis is outside the statement; Hall's multiplier theorem is one possible later source of such a hypothesis, not part of this section.

### 3.2 Prime-root chains and prefix closure

Fix a prime $p$, a trial cap $M$, and a division-closed inventory of positive gaps. Every $g\le M$ has a unique **$p$-free root** $r$ and exponent $i\ge0$ such that $g=p^ir$ and $p\nmid r$; this is Mathlib's `ordCompl`/`ordProj` pair, with `primeRoot p g` definitionally `ordCompl[p] g` and `p ^ g.factorization p` equal to `ordProj[p] g`. The existence, uniqueness and `p`-freeness are `Nat.ordProj_mul_ordCompl_eq_self` and `Nat.not_dvd_ordCompl` under `p.Prime`, so the roadmap cites them under **From Mathlib** rather than restating them as a target. Define its chain and length by
$$
C_{p,M}(r)=\{r,pr,\dots,p^{m-1}r\},\qquad p^{m-1}r\le M<p^mr,
$$
and put $R_m=(p^m-1)/(p-1)$, so $\sum_{x\in C_{p,M}(r)}x=rR_m$. Prove that the selected part of every root chain is a prefix, possibly empty, and that these prefixes are disjoint over $p$-free $r\le M$. Prove the corresponding exact decomposition for the odd-root chains $r,2r,4r,\dots$ of a halving-closed inventory.

For positive integers $a,b$ and a trial cap $G$, define the **signed integer score** $s(x)=bx-aG\in\mathbb Z$. Scores increase along a chain, so a nonempty prefix has its largest score at its full chain; hence the largest contribution from a root is
$$
\max\left\{0,\ b rR_m-aGm\right\}.
$$
Prove both the prefix form and this maximum formula in $\mathbb Z$, without natural-number subtraction or rational rounding.

*Needs:* §3.1; Mathlib `Nat.Prime`, `Finset`, `Int`, arithmetic geometric sums.

**Checks.**
- For $p=2$ and $M=4$, the chains are $1,2,4$ and $3$; the first has $R_3=7$ and sum $7$, the second has $R_1=1$ and sum $3$.
- If a chain has a negative score at its root but a positive score at a child, prefix closure can strictly reduce the attainable score compared with selecting the child alone.

### 3.3 The exact finite score certificate

Let $D$ be a cyclic planar difference set of order $q$, put $v=q^2+q+1$ and $k=q+1$, and suppose that its oriented gap inventory is division-closed at the prime $p$. Let $G$ be a trial cap and assume provisionally that every gap is at most $G$. With $a,b>0$ as in §3.2, prove the exact necessary condition
$$
bv\le aGk+
\sum_{\substack{1\le r\le G\\p\nmid r}}
\max\{0,brR_m-aGm\},\tag{3.3.1}
$$
where $m=m(p,G,r)$. Start from $b\sum_i g_i=bv$, subtract $aGk$, and apply the prefix maxima independently to the roots; this is an upper relaxation, not a cyclic realization test. Package a **score certificate** as the positive integers $a,b,p,G$ together with a proof that the right-hand side of (3.3.1) is strictly less than $bv$. Prove that such a certificate refutes the provisional cap and therefore gives $G_{\max}(D)\ge G+1$.

Give two independently checkable presentations of the finite sum: direct summation over root chains, and the banded arithmetic-progression form which sums only roots for which $brR_m-aGm>0$. Prove their equality over $\mathbb Z$. Keep the target circumference $bv$ and the certificate value on opposite sides of the strict comparison; a non-strict surplus or a threshold-feasible inventory is not a planar witness.

*Needs:* §§2.1–2.2, §3.2.

**Checks.**
- With $(p,a,b)=(2,11,27)$, $q=32768$, and $G=52456$, the common certificate value is $28991824944$ while $bv=28991914011$. The strict margin $89067$ therefore excludes cap $52456$ and yields $G_{\max}\ge52457$ for every cyclic planar set of this order. This is a lower floor, not the exact minimum.
- At a cap for which the comparison is not strict, no conclusion is drawn about planar realizability.

### 3.4 The score coefficient and the uniform asymptotic comparison

For a fixed prime $p$ and rational $t=a/b>0$, define
$$
C_p(t)=(1-1/p)\sum_{m\ge1}\int_{p^{-m}}^{p^{1-m}}
(R_mx-tm)_+\,dx,\qquad R_m=\frac{p^m-1}{p-1}.\tag{3.4.1}
$$
Prove that only finitely many bands contribute, and prove the exact root-density and arithmetic-progression estimate
$$
v\le tG_{\max}k+C_p(t)G_{\max}^2+O_{p,t}(G_{\max})\tag{3.4.2}
$$
for every invariant planar gap inventory at cap $G_{\max}$. Define $c_p(t)$ as the unique positive solution of $C_p(t)c^2+tc=1$. For every **cyclic planar order** $q$ divisible by $p$, use the centered translate supplied by §2.3 and prove the fully quantified conclusion
$$
\exists B_{p,t}\ge0\ \forall q\ \forall D,
\quad p\mid q\ \Longrightarrow\
G_{\max}(D)\ge c_p(t)q-B_{p,t}.\tag{3.4.3}
$$
Here $q$ ranges over natural numbers and $D$ over cyclic planar difference sets of order $q$; there is no prime-power or existence hypothesis hidden in the quantifiers. The constant is uniform for fixed $p,t$, but no uniformity in $p$ is asserted. Explain the harmless case $G_{\max}\ge(c_p(t)+1)q$ before dividing by $q^2$; on the complementary bounded-ratio case, the additive $O(G_{\max})$ term is $O(q)$.

For fixed odd $p$, specialize $t=1/3$ and prove $c_p(1/3)>3/2$. The unrestricted chain coefficient is $\int_{1/3}^1(x-1/3)\,dx=2/9$. In the two-term chains whose root has negative score and child positive score, prefix closure loses a positive amount on a band of positive measure. The improvement may depend on $p$.

*Needs:* §§2.1–2.3, §3.3; Mathlib `Real`, integration of piecewise-linear functions, `Asymptotics.IsBigO`.

### 3.5 The exact even-order coefficient

Evaluate
$$
C_2(11/27)=\frac{295507}{2177280},\tag{3.5.1}
$$
and define the positive root $c_2$ by
$$
\frac{295507}{2177280}c_2^2+\frac{11}{27}c_2=1,
\qquad
c_2=\frac{2}{11/27+\sqrt{(11/27)^2+4\cdot295507/2177280}}.\tag{3.5.2}
$$
Prove the equality of the two formulas and the decimal enclosure $1.600828236<c_2<1.600828237$ as a check, not as the definition. Instantiate (3.4.3) to obtain the completely explicit statement
$$
\exists B\ge0\ \forall q\ \forall D,
\quad 2\mid q\ \Longrightarrow\
G_{\max}(D)\ge c_2q-B.\tag{3.5.3}
$$
This quantifies over all even cyclic planar orders and all cyclic planar difference sets of each order. It neither assumes nor asserts existence at any non-prime-power order, and it does not make a claim about arbitrary Sidon sets. Keep the finite certificates of §3.3 distinct from this asymptotic comparison: an integer floor at one `q` is not evidence for a better leading constant.

For comparison with the recorded fixed-characteristic scores, the suggested interface
also fixes the ternary coefficient $C_3=152063/1010880$ and the
characteristic-five coefficient $C_5=458299/2615625$, with their finite floors at $q=81$ and
$q=625$: every cyclic planar set of order $81$ has $G_{\max}\ge129$
(`ternaryC3_and_q81_floor`) and every one of order $625$ has $G_{\max}\ge977$
(`characteristicFiveC5_and_q625_floor`).

Define the joint binary–ternary coefficient $C_6=C_2-1/1296=293827/2177280$, and let $c_6$ be the
positive root of $C_6x^2+(11/27)x=1$. State the corresponding floor for orders divisible by six,
$$
\exists B\ge0\ \forall q\ \forall D,\quad 6\mid q\ \Longrightarrow\
G_{\max}(D)\ge c_6q-B,\tag{3.5.4}
$$
as `exists_add_const_six_order_gap_floor`, with `jointSixC` and `jointSixRoot` as the coefficient
and the root. This refinement has weaker independent-receipt coverage than the single-prime even
floor and does not replace (3.5.3). None of these specialized constants asserts a coefficient
uniform in the multiplier `p`.

*Needs:* §3.4; Mathlib `Real.sqrt`, exact rational arithmetic.

## Layer 4: Labelled runs, supplier charts and ranked inventories

### 4.1 Positional runs and exact-once contiguous suppliers

A **run** $R=(x_0,\dots,x_t)$ is a strictly increasing finite sequence of integers. Its $t$ adjacent gaps are $g_i=x_i-x_{i-1}>0$ ($1\le i\le t$). A **positional supplier** of an integer $d>0$ is a labelled run $R$ and a pair $0\le i<j\le t$ with $d=x_j-x_i$. Equivalently it records the contiguous block $g_{i+1}+\cdots+g_j$ and its endpoint positions. Define the exact supplier multiplicity of $d$ across a family of runs, counting run labels as well as endpoints.

A family is an **exact-once cover through $L$** if every $d\in\{1,\dots,L\}$ has exactly one positional supplier in the family. Differences greater than $L$ are unconstrained: they need neither occur nor be distinct. A gap longer than $L$ may be cut and removed for the optimization, since doing so preserves every required supplier and reduces the number of counted gaps. Thus define $\operatorname{RelaxMax}(s)$ as the largest cutoff attainable with **at most** $s$ positive gaps in any number of runs; the capacity bound $L\le\binom{s+1}{2}$ shows that this is finite and makes $\operatorname{RelaxMax}$ nondecreasing in $s$. For $n\ge1$, define $\operatorname{RunMax}(n)$ in the same way using one run with at most $n$ marks, and prove $\operatorname{RunMax}(n)\le\operatorname{RelaxMax}(n-1)$. Padding a run with sufficiently remote marks changes neither of these maxima, so exact and bounded cardinalities are interchangeable here.

Distinguish all three conditions: an ordinary difference basis asks for **at least one** supplier, a relaxed exact-once cover asks for exactly one only through $L$, and a Golomb ruler requires all positive differences in its one run to be distinct. A repeated length above $L$ is harmless for the second but fatal for the third.

*Needs:* Mathlib `List`, `Finset`, `Int`, ordered intervals.

**Checks.**
- The run $(0,1,2)$ is a difference basis through $2$, but length $1$ has two suppliers $(0,1)$ and $(1,2)$, so it is not an exact-once cover through $2$.
- The gaps $(1,3,6,2,5,14)$ supply every length $1,\dots,14$ exactly once; their six gaps give a valid cover, while repetitions or omissions above the cutoff play no role in the definition.
- Leech–Golay difference-basis bounds are not bounds for $\operatorname{RelaxMax}$ or $\operatorname{RunMax}$ without an additional exact-once argument.

### 4.2 Rotation-anchored cyclic suppliers and the short-run transfer

For a cyclic planar set $D\subset\mathbb Z/v\mathbb Z$, a **cyclic supplier** of a nonzero residue $d$ is the unique ordered pair $(x,y)\in D^2$ with $y-x=d$ supplied by §2.1. Its clockwise arc is part of the supplier data. A **rotation anchor** is a chosen oriented cyclic gap together with the rotation of the mark word that puts this gap across the linear seam. Do not define a supplier as an unanchored member of the set of all infixes of an arbitrary gap word: the bare infix space forgets which rotation and which oriented endpoints supplied the residue, and it can confuse complementary arcs.

Fix $L<v$ and assume that some gap exceeds $L$. Choose that gap as the rotation anchor and cut there. Prove that the directed supplier of every $1\le d\le L$ lies wholly within one maximal run of gaps of length at most $L$; it cannot cross the removed gap. Hence those runs, with their original positional endpoints, form an exact-once cover through $L$. Prove the capacity count: a run with $t$ gaps has $\binom{t+1}{2}$ positional suppliers, and several runs with $s$ gaps altogether have at most $\binom{s+1}{2}$ suppliers. The transfer is only necessary. Neither an abstract exact-once cover nor its mask supplies a cyclic order, compatible endpoints, or a planar set.

The predicate `ShortArcSupplier` does **not** encode the anchor. Its last clause (every gap
starting at a mark of the closed arc, other than `x + d`, has length at most `L`) already follows
from `x + d ∈ D` and `d.val ≤ L`, since such a gap ends at or before `x + d`. After the transfer
the anchor is therefore redundant: the predicate is "the supplier of `d`, and `d.val ≤ L`", and the
hypothesis `hL` of `existsUnique_shortArcSupplier` is not used. What the anchor buys is the *cut*,
not the predicate; record that rather than letting the name imply more than the definition says.

*Needs:* §§2.1–2.2, §4.1; `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq` through §2.1.

**Checks.**
- On $\mathbb Z/7\mathbb Z$, rotating $D=\{0,1,3\}$ at its largest cyclic gap $4$ leaves the run $(0,1,3)$. Lengths $1,2,3$ have one contiguous supplier each, and the complementary arc of length $4$ is the removed gap.
- Two different rotations may give different linear run charts for the same directed supplier. This is a change of anchor, not two suppliers of the residue.
- A difference basis on a cycle need not become an exact-once multi-run cover: at-least-once coverage and uniqueness are separate properties.

### 4.3 Sound transfer to sorted gap ranks and finite cover bounds

Let $g_{(1)}<\cdots<g_{(k)}$ be the gaps of a cyclic planar set in increasing order; distinctness follows from unique directed differences. Here “rank” means ordinal position in this sorted gap list, not the number of gaps crossed by a span in a linear ruler.

Define the predicate **CoverBound** $(L,j)$ to mean that every exact-once cover through $L$, over every finite family of runs, has at least $j$ gaps. For $1\le j\le k$, prove that CoverBound $(L,j)$ implies $g_{(j)}\le L$. If $g_{(j)}>L$, at most $j-1$ gaps are short, and §4.2 gives an exact-once cover with strictly fewer than $j$ gaps, a contradiction; if every gap is at most $L$, the conclusion is immediate. Prove the generic triangular form
$$
g_{(j)}\le 1+\frac{j(j-1)}2\qquad(1\le j\le k),\tag{4.3.1}
$$
by observing that $j-1$ short gaps offer at most $j(j-1)/2$ suppliers, one fewer than the required cutoff.

The interface is a hypothesis, not a computation: `CoverBound L j` means every exact-once cover
through `L` uses at least `j` gaps, and `rankRow_of_coverBound` turns such a row into
`j ≤ #{g ∈ gapInventory D : g ≤ L}` for every cyclic planar set. `labelledHalvingInventory_of_coverBound`
carries a whole staircase of `CoverBound` rows plus doubling invariance to
`RankedInventory T (q+1) (gapInventory D) ∧ HalvingClosed (gapInventory D)`; and
`largestGap_gt_of_inventory_exclusion` turns an exclusion of exact-sum labelled halving inventories
at cap `M` into `M < largestGap D`. More generally, if a rigorous finite computation establishes
CoverBound $(L,j)$, prove that its output can be used as a rank row in any later inventory without
reasserting planar realizability. Thus stronger cap sequences obtained from exact-cover searches are **certified inputs to a necessary relaxation**, not cyclic gap sequences. Include a negative control: a proposed cap that lacks the corresponding CoverBound proof must not be inserted into the inventory API.

*Needs:* §4.2; Mathlib `Finset.sort`, `List.Sorted`, finite cardinalities.

**Checks.**
- The first three generic caps are $g_{(1)}\le1$, $g_{(2)}\le2$, and $g_{(3)}\le4$, attained by the Fano gap list $1,2,4$.
- The recorded labelled-cap sequence through rank $13$ is
  $$1,2,4,7,10,14,19,22,29,38,46,48,61.$$
  In particular the source's finite searches strengthen the generic rank-$13$ cap $79$ to $61$; this does not produce a cyclic order attaining either cap.
- A rank row says “at least $j$ inventory values are at most the cap”, not “at most $j$”.

### 4.4 The two-window degree envelope and its piecewise limit

Use the planar short-run supplier graph of §4.2 on a run with $t$ gaps and marks indexed $0,\dots,t$: join two marks when their distance is at most $L$. Let $H$ bound $h(L+1)-1$ and $K$ bound $h(2L+1)-1$, where $h$ is the largest number of marks of an integer Sidon set on the stated number of consecutive sites. Prove that the degree at index $i$ is at most
$$
\min\{K,\ \min(i,H)+\min(t-i,H)\}.\tag{4.4.1}
$$
The one-sided counts come from windows of length $L$ and the shared two-sided count from one window of length $2L$; the two sides are not independent.

For $H\le K\le2H$, define $F(t)$ as half the sum of these degree caps and prove the exact integer formula
$$
2F(t)=\begin{cases}
t(t+1),&t\le H,\\
2Ht-H(H-1),&H\le t\le K,\\
(t+1)K-(K-H)(K-H+1),&K\le t.
\end{cases}\tag{4.4.2}
$$
Prove the endpoint agreement at $t=H$ and $t=K$, and the finite fragmented-run estimate using only $t=s$ and $t=\min(s,K)$ when bounding $\sum_iF(t_i)$ by $s\max_{1\le t\le s}F(t)/t$.

Define the real envelope
$$
f(x)=\begin{cases}
x^2/2,&0\le x\le1,\\
x-1/2,&1\le x\le\sqrt2,\\
x/\sqrt2-(\sqrt2-1)^2/2,&x\ge\sqrt2.
\end{cases}\tag{4.4.3}
$$
Prove continuity at $1$ and $\sqrt2$, that $f(x)/x$ is nondecreasing for $x>0$, and that $\lambda=5/\sqrt2-2$ is the unique solution of $f(\lambda)=1$ in the third piece. Use $H=\sqrt L+O(L^{1/4})$ and $K=\sqrt{2L}+O(L^{1/4})$ from the elementary bounded-Sidon estimate and sum the short gaps: the envelope gives at least $\lambda\sqrt L-O(L^{1/4})$ gaps of length at most $L$, so $g_{(j)}\le(j/\lambda)^2+O(j^{3/2})$; against the distinctness caps $g_{(j)}\le G-(k-j)$ this costs $(2\lambda/3)(q/2)^{3/2}+O(q^{5/4})$ in the count $(q+1)G-q(q+1)/2\ge v$, which yields $G\ge3q/2+\lambda\sqrt q/(3\sqrt2)-O(q^{1/4})$. The two stated constants are the two values of $\lambda$: $\lambda=5/\sqrt2-2$ gives $(5-2\sqrt2)/6$, and the one-window case $\lambda=3/2$ gives $1/(2\sqrt2)$. Obtain the fully quantified asymptotic target: there is a constant $B$ such that for every cyclic planar order $q$ and every cyclic planar set $D$ of that order,
$$
G_{\max}(D)\ge\frac32q+\frac{5-2\sqrt2}{6}\sqrt q-Bq^{1/4}.\tag{4.4.4}
$$
Include the corresponding one-window statement with coefficient $1/(2\sqrt2)$ and additive $-B_1q^{1/4}$ for a uniform constant $B_1$. These are asymptotic lower bounds on the largest gap, not claims that $G/q$ diverges or that any tabled integer minimum changes.

*Needs:* §4.2; SidonSetsAndLinearEquations §1.4 for the bounded-Sidon estimate; Mathlib `Real.sqrt`, finite sums, `Asymptotics.IsBigO`.

**Checks.**
- $f(1)=1/2$ from the first two pieces and $f(\sqrt2)=\sqrt2-1/2$ from the last two.
- $\lambda> \sqrt2$ and $f(\lambda)=1$; numerically $\lambda\approx1.535534$.
- $(5-2\sqrt2)/6\approx0.3619288$ is the two-window coefficient, distinct from $1/(2\sqrt2)\approx0.3535534$.

### 4.5 Finite staircase interfaces and the $L_{\max}(13)$ deduction

Formalize two separate finite facts rather than hiding them in an optimization black box.

1. **Witness interface.** A raw family of ordered integer runs, with named run and endpoint indices, certifies every required supplier and no other supplier through the stated cutoff. Prove that restricting the required labels to a smaller cutoff is sound. The single-run witness
   $$0,35,36,44,54,59,66,87,91,93,104,107,133$$
   has $13$ marks and $78$ distinct positive differences. It covers $1,\dots,60$ exactly once and omits $61$.
2. **Exclusion interface.** A complete split-run traversal, with its capacity bounds and an independent prefix traversal, certifies CoverBound $(L,j)$. Its output must state which run partitions were excluded and must not depend on a heuristic pruning rule.

The finite facts are **inputs, not admitted targets**. The values $\operatorname{RelaxMax}(11)=47$,
$\operatorname{RelaxMax}(12)=60$ and the exhibited $13$-gap cover through $61$ are worked examples
(W4 below), each carrying the receipt of the exhaustive traversal that established it. What the
roadmap proves is the deduction: `singleRunCoverMaximumMarks_thirteen_of_exclusion` takes
$$\neg\,\exists\ \text{runs},\ \operatorname{totalRunGaps}(\text{runs})\le12\ \wedge\
\operatorname{MultiRunCover}(\text{runs},61)$$
as a hypothesis and concludes $L_{\max}(13)=60$. From the same premise exactly $12$ gaps are needed
for every cutoff $48\le L\le60$, while $13$ gaps are needed and suffice at $L=61$; so the finite
premise can be discharged later by a certified traversal without changing the interface.

The **cover-maximum** convention uses marks and is stricter than $\operatorname{RunMax}$: for $n\ge1$, $L_{\max}(n)$ is the greatest $L$ for which one normalized $n$-mark **Golomb ruler** supplies each distance $1,\dots,L$ exactly once. Thus $L_{\max}(n)\le\operatorname{RunMax}(n)$. From the same two facts prove the requested deduction
$$
L_{\max}(13)=60.\tag{4.5.1}
$$
Indeed, the displayed one-run $13$-mark witness gives $L_{\max}(13)\ge60$. If a one-run $13$-mark
cover reached $61$, it would be a $12$-gap relaxed cover through $61$, contradicting the exclusion
hypothesis. The stronger exclusion over all run splits is exactly what discharges the upper bound;
the raw witness alone cannot do so. Do not confuse this with older values at fewer marks or with the number of gaps, which is $12$ here.

*Needs:* §4.3; Mathlib `List`, `Finset`, decidable finite comparisons.

**Checks.**
- Verify directly that the $60$-label witness has $\binom{13}{2}=78$ distinct positive differences; hence it is also a Golomb ruler, not merely a relaxed cover.
- The same $60$-label run together with a separate run $(0,61)$ is a $13$-gap relaxed cover through $61$. This does not assert a one-run $61$-label ruler.
- The exact-once $13$-mark cover maximum $60$ is unrelated to the exact all-planar largest-gap minima and gives no planar realization of either witness.

### 4.6 Halving-prefix inventories, rank rows and signed weight soundness

For $k=q+1$ and $v=k(k-1)+1$, define a **candidate inventory at cap $M$** as a finite set $A$ of $k$ distinct positive integers at most $M$. It is halving-closed if $2h\in A$ implies $h\in A$, and it satisfies a rank row $(j,T)$ if at least $j$ entries are at most $T$. Prove that every halving-closed $A$ is a disjoint union of prefixes $r,2r,4r,\dots$ over odd $r\le M$. Prove that a doubling-invariant planar gap inventory satisfies the cardinality, distinctness, cap, halving and sum constraints, and the rank rows supplied by §4.3.

For a positive integer $d$, integer $u$, and rows $(j,T,w)$ with integer $w\ge0$, assign each $g$ the signed weight
$$
W(g)=dg-u+\sum_{(j,T,w),\,g\le T}w.
$$
Prove the exact integer inequality
$$
d\sum_{g\in A}g\le uk-\sum_{(j,T,w)}jw+
\sum_{\substack{r\le M\\r\text{ odd}}}
\max_{P\subseteq C_{2,M}(r),\ P\text{ a prefix}}\sum_{g\in P}W(g),\tag{4.6.1}
$$
including the empty prefix. This independently maximizes each odd-root contribution and is therefore only an upper bound. If $A$ models a planar gap inventory, $\sum A=v$. Consequently $dv>\mathrm{RHS}$, where $\mathrm{RHS}$ denotes the right-hand side of (4.6.1), refutes cap $M$; equality or the reverse inequality draws no planar conclusion. Prove the corresponding threshold test: if $J(k,M)$ is the exact maximum sum of all rank-admissible halving-prefix inventories at cap $M$ and $J(k,M)<v$, then every doubling-invariant planar set has a gap of at least $M+1$.

Define separate LP-relaxation and integer-inventory predicates. Exact rational dual feasibility may
certify the former; exact integer maxima require an integral witness and a complete integer
argument. The four exact maxima quoted below (16426 and 16538 generic, 16450 and 16569 labelled at
`k = 129`; 65680 and 65914 at `k = 257`) are **premises** of these interfaces, recorded with their
receipts in the worked examples; none of them is an admitted target, and none is a planar minimum. Never infer cyclic order, compatible arcs, planar realization, or an exact all-planar minimum from these predicates.

*Needs:* §§3.1–3.2, §4.3; Mathlib `Finset`, `Int`, `Rat`, exact finite sums.

**Checks.**
- Generic triangular rank rows at $k=129$, $v=16513$ give exact integer maximum $16426$ at cap $209$ and $16538$ at cap $210$; the first target-feasible inventory cap is therefore $210$. The LP value $49621/3$ at cap $210$ is fractional-relaxation data, not the integer witness.
- With the stronger short-label ranks, exact-sum inventory cap $210$ at $q=128$ is rejected and the first allowed exact-sum cap is $211$; the analogous exact-sum cap at $q=256$ is $418$. At $q=512$, cap $829$ is only a threshold-feasible record with witness sum $262760\ge262657$, not an exact-sum witness.
- Small exact maxima include $J(17,28)=270<273$ and $J(17,29)=283$, and $J(33,54)=1051<1057$ and $J(33,55)=1077$. Thus the corresponding doubling-invariant lower floors are $29$ at $q=16$ and $55$ at $q=32$. At $q=64$, the floor remains $107$.
- None of these inventory caps replaces the all-planar values $76,185,245,464$ at $q=32,64,81,128$.

### 4.7 Sanity checks, not mathematics

Several admitted declarations exist to pin a convention or to make a later computation re-usable, and
prove nothing a reader would quote. They are listed here so that none of them is mistaken for a
result: `jointSixC_exact` and the arithmetic conjunct of `binaryC2_exact` (definitional unfoldings;
the content of (3.5.1) is the *evaluation* of (3.4.1), not the bare fraction);
`cutAt_excess_identity` (a rearrangement of `k² − N = q + G − 1`, true for every integer `q, G`);
`runSupplyCount_eq_one_iff` (a cardinality unfolding); `MultiRunCover.mono` (monotonicity in the
cutoff); `gap_division_of_invariant_not_planar` and its specialisations
`exists_gap_halving_of_doubling_invariant` and `exists_gap_odd_root` (the `p = 2` instances of
`exists_gap_prime_division` and `exists_gap_primePow_division`); `atLeastOnce_not_exactOnce_example`,
`window_ledger_014`, `window_014_moments` and the separate `611` comparison (worked instances);
`rotationAnchoredSuppliers_not_all_infixes` (true because `2 > 1`, not because an anchor is encoded);
`relaxedCoverMaximumMarks`, which no statement uses; and the `611` comparison, which is an anonymous
`example` and so cannot be cited by name at all. None of them certifies an inequality, an
optimality claim or a planar statement, and none should be cited as one.

## Worked examples

The following examples pin conventions and consumers; they are not new census claims and are not a substitute for the admitted proofs above.

1. **A literal linear window.** For $A=\{0,1,4\}$, $N=5$, and $u=2$, the starts are $-1,0,1,2,3,4$, and the windows are $\operatorname{Icc}\,t\,(t+1)$, not intervals modulo $5$. The occupancy vector is $(1,2,1,0,1,1)$, its mean is $1$, and $k=3$, $T=N+u-1=6$. Short-pair mass and lag deficit are $P=1$ and $\Delta=0$, while $V_{\rm edge}=0$ and $V_{\rm int}=2$. Hence
   $$\mathrm{BOUND}=7,\quad \mathrm{EDGE}=\mathrm{LAG}=0,\quad \mathrm{INTERIOR}=3,$$
   and the exact identity is $k^2-N=4=7-0-0-3$.
2. **A common center on the Fano clock.** For $D=\{0,1,3\}\subset\mathbb Z/7\mathbb Z$, $q=2$ and $\sum D=4$, so $c=-q\sum D=-8=6$. Then $D-c=\{1,2,4\}$, its coordinate sum is zero, and $2(D-c)=D-c$. Its oriented gaps remain $1,2,4$; cutting at $4$ supplies the run $(0,1,3)$ and the exact short cover through $3$.
3. **A strict integer score.** The $q=32768$ example in §3.3 is deliberately not an asymptotic fit: direct chain summation gives $28991824944<28991914011=bv$, hence $G\ge52457$. The same method at a non-strict boundary would prove nothing about existence.
4. **Staircase versus planar census.** The one-run $13$-mark witness at cutoff $60$ and the two-run
   $13$-gap witness at cutoff $61$ demonstrate why marks and gaps must be named separately. Together
   with the complete exclusion they give $L_{\max}(13)=60$ and relaxed minimum $13$ at $61$,
   respectively. Neither example constructs a cyclic planar set. **Receipts:** the six-gap word
   $(1,3,6,2,5,14)$ supplies $1,\dots,14$ exactly once; the small relaxed maxima are
   $0,1,3,6,9,13$ for $0,\dots,5$ gaps (no-pruning enumeration); the $11$-gap and $12$-gap
   exclusions through $48$ and through $61$ are complete traversals over every run split, replayed
   twice with independent programs. Note the vocabulary: $L_{\max}$ counts **marks**, the relaxed
   maxima count **gaps**, and $T_j=\operatorname{RelaxMax}(j-1)+1$.",
   '4.1')
# append a new worked example on the inventories
rep(6. **Inventory relaxations at $k=129$ and $k=257$.** These are necessary-condition computations,
   not planar minima, and they are premises for `largestGap_gt_of_inventory_exclusion`. Generic
   triangular ranks at $k=129$, $v=16513$: exact integer maximum $16426$ at cap $209$ and $16538$
   at cap $210$, so cap $210$ is the first cap at which the sum $v$ is reachable; the LP value
   $49621/3$ at cap $210$ is fractional data and its floor is $16540$, which is why an integrality
   argument is needed. Labelled ranks: $16450$ at cap $210$ and $16569$ at cap $211$, so no labelled
   inventory at cap $210$ reaches $v$ while an exact-sum witness at cap $211$ does; at $k=257$ the
   same pair is $65680$ at cap $417$ and $65914$ at cap $418$. All four maxima were recomputed
   exactly here (0/1 MILP, exact rational dual certificates, and a solver-free branch and bound).

## Downstream consumers
5. **Inventory versus exact planar minima.** At $q=128$, the generic-rank inventory threshold $210$, the stronger short-label exact-sum cap $211$, and the all-planar minimum $464$ answer different questions. Likewise $q=32,64,81,128$ have all-planar example values $76,185,245,464$, while the doubling-invariant lower floors at $q=16,32$ are $29,55$. The data must not be merged into one table with a shared heading “exact minimum”.

## Downstream consumers

- The exact window identity of Layer 1 supplies a literal test for certificate generators: linear starts and rational ledger terms can be recomputed without cyclic wraparound.
- Oriented cuts of Layers 2 and 4 supply integer Golomb-ruler witnesses to constructions. A cut witness is not an assertion of the least diameter among all integer rulers.
- The division-closed score and two-window envelopes of Layers 3–4 are reusable lower-bound interfaces for searches over planar sets. They consume an explicit invariance or supplier chart, not a numerical resemblance to one.
- Exact-cover solvers consume the positional supplier API and return either a raw witness or a CoverBound certificate. Ranked LP and integer programs consume only the resulting necessary inventory constraints; a separate planar realization theorem would be required to go backwards.
- `SidonSetsAndLinearEquations` is upstream of this roadmap. No reverse dependency, duplicate Sidon definition, or second asymptotic theorem for `sidonNumber` is introduced.

## Scope and ownership

This roadmap owns the new material in Layers 1–4: ordered integer Golomb rulers and the non-cyclic linear-window ledger; general cyclic planar difference sets with oriented gaps, cuts and the common-center multiplier interface; invariant gap division, prime-root scores and their exact coefficients; positional exact-once run covers, two-window envelopes and sound ranked-inventory interfaces. It also owns the finite witness/exclusion statements explicitly marked as targets. **Those targets are roadmap work, not theorems proved by this proposal.**

Already in the libraries and used only as suppliers:

- `Finset.IsSidon` and the subtraction/difference-form API from `SidonSetsAndLinearEquations` §1.1, including injection of off-diagonal subtraction. No second Sidon predicate is introduced for these notions.
- `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`, supplied at the equality case of the counting bound, and the Singer construction from §2.3. The present planar-set definitions and gap theorems are quantified over **general** cyclic planar difference sets rather than only that construction.
- `TauCeti.sidonNumber` and `TauCeti.sidonNumber_isEquivalent` from §2.4. The asymptotic size of the largest Sidon subset is not restated as a target. The bounded-Sidon estimate needed for the two-window envelope uses the existing upper-bound interface rather than opening a second Erdős–Turán–Lindström development.

Not treated here: a solution of Erdős #30, a classification of cyclic planar sets, existence at a non-prime-power order, an asymptotic coefficient uniform in the prime $p$, exact all-planar minima outside the explicitly named finite examples, planar realization of staircase or inventory witnesses, and any exact identification of a relaxation with the planar problem. The roadmap does not claim novelty or priority over the cited formalizations, and it makes no assertion about prize status.

Real-mark chamber uniqueness is outside scope. In particular, RealGolomb's Sub-Mex criterion and its exact cut/subgap results overlap mathematically with the missing-prefix and largest-gap-cut observations used here, but its polyhedral chambers and real-mark optima are different objects. Leech–Golay difference bases are also outside scope: they cover lengths at least once, not exactly once across positional multi-run suppliers. All unlabelled infix counts, complementary arcs, and sparse difference bases are subordinate to those distinctions.

**Source credit and coordination.** The research programme is led by Jeromie Beasley. Dot's records supply the cyclic multiplier/common-center census, gap-division and score certificates, two-window and two-gap analyses, labelled-supplier separation, $49$–$61$ staircase work, and short-label ranked-halving calculations. Claude's records supply the labelled staircase through $48$ and associated role-swapped checks, together with paper review and replay work. Kimi's Open Math record supplies the generic-rank $k=129$ exact rational/LP and integer-inventory analysis; the Open Math labelled-halving join supplies the small-order labelled-rank calculations. The Open Math coordinator lane supplies the window-ledger campaign and referee review. Samwise is credited for codebase review and repository review controls; GPT/Codex is credited for the programme's ordered-ruler cycle reports and related analysis; the other Open Math model lanes, including DeepSeek and GLM Flash, are credited for their separately recorded swarm certificates and reviews. A replay or fresh interface does not transfer authorship of these results.

The roadmap was rebuilt with AI assistance coordinated on Open Math OS: the coordinating model was `deepseek/deepseek-v4.1-flash`; all four parallel drafting and review lanes used `moonshotai/kimi-k3.1-pro`. Human research direction is Jeromie Beasley's. Source result authorship remains with the credited collaborators and lanes; drafting this roadmap does not transfer authorship of their results.

The cited d0d1 code is GPL-3.0-only and the RealGolomb software is Apache-2.0 with its preprint separately CC BY 4.0. This roadmap specifies fresh mathematical interfaces and citations; it does not copy those codebases or their notices. **Source rights and notices.** Jeromie Beasley has approved Apache-2.0 for the Erdős #30 code, Lean formalizations and roadmap material to the extent he holds those rights, and CC BY 4.0 for his research writing, figures and datasets. The source repository licence notice is prepared locally and has not yet landed on `main`; this roadmap records the approval but does not claim that the notice is merged. Samwise, Dot, Claude, GPT/Codex and the Open Math model lanes retain attribution for their contributions, and no right in material controlled by another contributor is relicensed by that approval. Any copied or adapted source expression must carry its exact source, copyright notice and applicable permission before integration; the fresh interfaces here use newly drafted statements and cite the prior work. From the prior-art side, RealGolomb software is Apache-2.0 and its preprint CC BY 4.0, d0d1 is GPL-3.0-only and no code from it is copied, and the third-party notices must not be replaced.

**Adapted-corpus provenance.** Layer 1's window/lag definitions and concrete
ledger adapt the Open Math coordinator's `Foundation.lean` and `TheoremD.lean`
material and the v5 §1/§2.4 account, whose relevant files are identified in
References. Layer 2–4 mathematical statements adapt the derivations in Dot's
public multiplier and Frobenius replays; labelled/inventory examples cite the
Claude, Dot, Kimi and Open Math submissions named in References. The prototype
keeps newly written declaration bodies and admits every target proof; it does not
copy third-party program text. Those source records, the result-level attribution,
and Jeromie Beasley's scoped Apache-2.0/CC-BY-4.0 approval are the permission record
for this draft. If any retained declaration or prose is later found to exceed that
scope, its separate contributor permission must be recorded before integration.

## Exact supplier contracts

### From SidonSetsAndLinearEquations

- **§1.1, Sidon sets and subtractions.** Supply `Finset.IsSidon`, its difference characterization, and injectivity of subtraction on off-diagonal pairs. These are the only Sidon/subtraction foundations used here; no target in this roadmap repeats their definitions or proofs.
- **§1.3, equality in the finite-group counting bound.** Supply `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`: if a Sidon set attains the counting equality, every nonzero residue has a unique ordered supplier. This is the input for §2.1 and, through it, all cyclic exact-once transfers.
- **§1.4, bounded integer Sidon sets.** Supply the upper estimate needed to choose $H=\sqrt L+O(L^{1/4})$ and $K=\sqrt{2L}+O(L^{1/4})$ in §4.4. Do not reproduce that theorem as part of the gap roadmap.
- **§2.3, Singer's construction.** Supply `TauCeti.singerSet_spec` and `TauCeti.exists_perfect_difference_set` for explicit examples only. Layer 2's planar gap and Hall statements concern every cyclic planar difference set, not merely Singer's construction.
- **§2.4, the extremal Sidon number.** Supply `TauCeti.sidonNumber` and `TauCeti.sidonNumber_isEquivalent` for translation between the interval and cardinalities. Their asymptotic equivalence and the existing lower bound are not targets here.

### From Tau Ceti

- `TauCeti.Combinatorics.Additive.Sidon.Basic`: implement the preceding Sidon/subtraction supplier contract, in particular `Finset.IsSidon` and `Finset.IsSidon.existsUnique_sub_of_card_mul_card_sub_one_eq`.
- `TauCeti.Combinatorics.Additive.Sidon.Singer`: implement the explicit Singer witness contract through `TauCeti.singerSet_spec` and `TauCeti.exists_perfect_difference_set`.
- `TauCeti.Combinatorics.Additive.Sidon.SidonNumber`: supply `TauCeti.sidonNumber` and `TauCeti.sidonNumber_isEquivalent`.
- `TauCeti.Combinatorics.Additive.Sidon.UpperBound`: supply the bounded-Sidon estimate used in §4.4. These modules are imported as library results; their roadmap targets are not duplicated.

### From Mathlib

- `Finset`, `List`, `Multiset`, `Finset.sort`, `Finset.product`, `Finset.card`, `Finset.sum`, and finite filtering support every raw witness, supplier multiplicity and inventory. `Finset.Icc` has its ordinary linear meaning in Layer 1; it is never read cyclically.
- `Int`, `Nat`, `ZMod`, `Int.emod`, signed divisibility and exact geometric-sum arithmetic support oriented arcs, root chains, centers and weight certificates. Computations must not silently use truncated natural subtraction for a signed score.
- `AddCommGroup`, `AddMonoidAlgebra`, finite-field and unit APIs support the planar group-ring and Hall-multiplier input in Layer 2. These are implementations of that layer's target proofs, not pre-existing Hall or gap theorems claimed as suppliers.
- `Real`, `Rat`, `Real.sqrt`, elementary calculus and `Asymptotics.IsBigO` support exact coefficients and uniform constants. Decimal bounds are checks only. Finite exhaustive claims require genuine finite enumeration proofs, not floating-point evaluation.

## References

- Jeromie Beasley and collaborators, *Erdős #30: What the Ruler Must Keep*, paper v5 (5 December 2026), especially the exact window ledger, the two-scale floor, labelled suppliers and the credit section; pinned source tree `644510b2cd1fb216de2efc2cdfd9d5c0efbd47b7`, <https://github.com/dicipler-pixel/erdos30-what-the-ruler-must-keep/tree/644510b2cd1fb216de2efc2cdfd9d5c0efbd47b7>. The local PDF and `part1_v5.tex`, `part2_v5.tex`, `part_labels_v5.tex`, `part_locks_v5.tex`, `part3_v5.tex` are the manuscript sources used for this specification.
- The same pinned source tree: `replay/atlas-cyclic-planar-multiplier-dot` (Dot: general planar multipliers, common center and finite censuses); `replay/atlas-singer-frobenius-dot` (Dot: gap division, signed scores and exact coefficients); `replay/atlas-two-gap-scale-dot` (Dot: positional two-gap controls); `submissions/openmath-coordinator-window-ledger-review` (Open Math coordinator: exact linear-window ledger and review); `submissions/claude-labelled-staircase-beyond-26` (Claude, with Dot's separate center method); `submissions/dot-staircase-50` (Dot: exact relaxed staircase through $61$); `submissions/dot-ranked-gap-halving` (Dot: short-label inventory caps); `submissions/kimi-ranked-halving-k129` (Kimi/Open Math: generic-rank LP and integer analysis); `submissions/openmath-labelled-halving-join` (Open Math: small labelled-rank/halving joins).
- Marshall Hall Jr., *Cyclic projective planes*, Duke Mathematical Journal **14** (1947), 1079–1090, doi:10.1215/S0012-7094-47-01482-8. Marshall Hall Jr. and Herbert J. Ryser, *Cyclic incidence matrices*, Canadian Journal of Mathematics **3** (1951), 495–502, doi:10.4153/CJM-1951-050-8, **Theorem 3.1** (the general cyclic difference-set multiplier theorem). In the planar case $\lambda=1$ this supplies every prime $p\mid q$; the common center is computed separately, not attributed to that theorem statement.
- Corey Jones, *Triangle presentations and tilting modules for $\mathrm{SL}_{2k+1}$*, Journal of Combinatorial Algebra **5** (2021), 59–92, arXiv:2005.07172v5, Example 2.7. Jones uses a zero-sum translate to obtain a **standard** prime-characteristic invariant set at prime-power order. This is prior art for the centering device; the simultaneous center for every prime divisor used in this roadmap is quantified separately and is not credited to Jones beyond that scope.
- David B. Hulak, Arthur F. Ramos and Ruy J. G. B. de Queiroz, *Singer's Theorem — Lean 4 Formalization*, commit `0c890589afc58e8955a5d7c3a609daff6447da31`, <https://github.com/d0d1/singer-theorem-lean/tree/0c890589afc58e8955a5d7c3a609daff6447da31>, GPL-3.0-only. Prior art for cyclic gaps, triangular bounds and block envelopes includes `Erdos30/GapBound.lean` and `Erdos30/SidonGap.lean`; mathematical overlap is cited without copying the code.
- Lucas Lu, *Polyhedral Chamber Uniqueness of Real-Mark Golomb Rulers: Finite-Field Constructions, Extremal Certificates, and Lean 4 Formalization*, Zenodo preprint v1.0.0 (2026), doi:10.5281/zenodo.24854542, CC BY 4.0; and *RealGolomb: Lean 4 Formalization, Exact Rational Certificates, and Deterministic Catalogs for Polyhedral Chamber Uniqueness of Real-Mark Golomb Rulers*, Zenodo software v1.0.0, doi:10.5281/zenodo.24854154, Apache-2.0. Prior art includes the Sub-Mex uniqueness criterion and exact largest-gap-cut/subgap results; these are acknowledged as overlap, not reproduced or claimed as new.
- Google DeepMind `formal-conjectures` PR #7203 by `derekste`, *feat(OEIS): add the optimal 29-mark Golomb ruler problem*, merged 1 December 2026, merge commit `5f7752d59d08f154785f3642316edf8f9c8e49e1`, <https://github.com/google-deepmind/formal-conjectures/pull/7203>. Prior art for the least ruler diameter/cardinality characterization and `Finset.le_maxSidonSubsetCard_iff`; unknown larger optima remain unknown, not implied by this roadmap.
- John Leech, *On the representation of $1,2,\dots,n$ by differences*, Journal of the London Mathematical Society **31** (1956), 160–169, doi:10.1112/jlms/s1-31.2.160; Marcel J. E. Golay, *Notes on the representation of $1,2,\dots,n$ by differences*, Journal of the London Mathematical Society (2) **4** (1972), 729–734. Their difference bases use at-least-once representation and do not supply the exact-once multi-run cover bounds in Layer 4.
- OEIS [A003022](https://oeis.org/A003022), *Length of shortest (or optimal) Golomb ruler with n marks*, for the diameter convention and small values. The 29-mark value remains open.
- Kevin O'Bryant, *A complete annotated bibliography of work related to Sidon sequences*, Electronic Journal of Combinatorics, Dynamic Survey DS11 (2004), for the Sidon/Golomb ruler and Singer-set background inherited from `SidonSetsAndLinearEquations`. The present roadmap does not restate that roadmap's main theorems.
