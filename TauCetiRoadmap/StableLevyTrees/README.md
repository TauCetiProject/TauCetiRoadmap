# Roadmap: stable Lévy trees and scaling limits of conditioned Bienaymé–Galton–Watson trees

**Summary.** This roadmap builds the stable Lévy tree of index `α ∈ (1, 2)`, decomposes it along
the ancestral line of a typical point, computes its dimension, and proves that large
Bienaymé–Galton–Watson (BGW) trees whose offspring law lies in its domain of attraction,
conditioned on their number of vertices, converge to it. Let `X` be the spectrally positive
`α`-stable Lévy process with `E e^{−λX_t} = e^{tλ^α}`, `N` the Itô measure of its excursions above
the running infimum and `N^{(1)}` the law of the excursion of lifetime one. The stable tree `T_α` is
the real tree coded by the excursion height `H^exc` on `[0, 1]`, rooted at the class of `0`, with
the image of Lebesgue measure as its mass measure.

Headline theorems:

- **The tree along an ancestral line.** Under `N`, for a time `s` sampled from the local time at
  level `a > 0`, the subtrees grafted on the ancestral line of `p(s)` are coded by the excursions of
  the height paths before and after `s` above their running minima, and the line itself carries no
  mass. With `h` the excursion height under `N`, §1.4 states the Poisson law, of intensity
  `μ(dt) ⊗ N(h ∈ ·)`, of the grafts of the killed height `H^μ` started from a finite `μ`
  carried by some `[0, A]` and charging every open subinterval of `[0, A]`, and the Laplace
  functional of the sum of the two graft measures, averaged over the marks:
  `exp(−α ∫_0^a (N(1 − e^{−Φ(t, h)}))^{α−1} dt)` for Borel `Φ ≥ 0`. With StableHeightProcess §4.5,
  the first gives the law of the ordered pair as a mixture: draw `(μ, ν)` from the law `M_a` of
  `(dU¹, dU²)` on `[0, a]`, `(U¹, U²)` the subordinator of exponent `(u^α − v^α)/(u − v)`; given this
  auxiliary pair, the grafts before and after `s` are independent Poisson measures of intensities
  `μ(dt) ⊗ N(h ∈ ·)` and `ν(dt) ⊗ N(h ∈ ·)`. The auxiliary pair is not the pair of measures
  `(η_s, ρ_s)` at the mark (in Duquesne and Le Gall's conditional form the past goes with `η_s` and
  the future with `ρ_s`).
- **The dimension of `T_α`.** Almost surely the Hausdorff dimension and the lower and upper
  box-counting dimensions of `T_α` equal `α/(α − 1)`; this is `3` at `α = 3/2`.
- **The forest invariance principle.** Let `ν` be a critical offspring law whose Łukasiewicz walk
  `Sₙ` (steps `ξ − 1`) satisfies `Sₙ/Bₙ → X₁` in distribution for a positive norming `Bₙ`, which is
  then `n^{1/α}L(n)` with `L` slowly varying. A BGW tree reaches generation `kₙ ∼ δn/Bₙ` with
  probability `∼ ((α − 1)δ)^{−1/(α−1)}/Bₙ`. For a sequence of independent BGW trees, the walk
  divided by `Bₙ`, and the height and contour processes multiplied by `Bₙ/n`, run at speeds `n`,
  `n` and `2n`, converge jointly in distribution to `(X, H, H)`.
- **Duquesne's theorem.** Let `d` be the span of `ν`. Along the sizes `n ≡ 1 (mod d)`,
  `n Bₙ P(|T| = n) → d p₁(0)`, and under `P(· | |T| = n)` the Łukasiewicz path divided by `Bₙ`
  (Skorokhod topology), the height and the contour function multiplied by `Bₙ/n` (uniformly)
  converge jointly to `(X^exc, H^exc, H^exc)`. The tree with edge length `Bₙ/n`, rooted, with the
  uniform measure on its vertices, converges in distribution to `T_α` in the rooted
  Gromov–Hausdorff–Prokhorov space.

Layer 1 is the tree, Layer 2 the forest, Layer 3 conditions on the size before time `an`, `a < 1`,
and Layer 4 reaches the whole interval.

Neighbouring roadmaps: StableHeightProcess builds the height process `H`, the excursion heights,
the level local times and the law of the two height paths at a mark, which Layer 1 codes into
trees; StableSupremumLadder builds the local time at the supremum and the record-jump
approximation behind Layer 2; ContinuumRandomTrees supplies the coding of trees and treats the
finite-variance case, met here only in Checks; SpectrallyPositiveLevyProcesses supplies the stable
process, its excursion measure and the normalized excursion; StableLocalLimitTheorems supplies the
lattice local limit theorems behind Layer 3; BienaymeGaltonWatsonTrees supplies plane trees, their
codings and the size-conditioned law.

## How to read the build

Each target ends with a *Needs:* line; every claim has a locator or a route marked as proved here.
Sections are cited as `§k.n`, layers as `Layer k`, other roadmaps' sections with their folder name.
`Suggested.lean` states every headline and declares every Lean name given here as this roadmap's.
Sources: `DLG` in the authors' revised version (printed theorem and equation numbers, revised
pages); `DLG05`, `DLG06` by arXiv pages; `K`, `D03` by journal pages.

## Conventions

- **The index and the process.** Throughout, `1 < α < 2`; `α = 2` appears in Checks only. The
  process is SpectrallyPositiveLevyProcesses' coordinate process `coord` on SkorokhodSpace's
  `Cadlag ℝ = D([0, ∞); ℝ)` under a law `Q` with `IsStableSpectrallyPositive α coord Q`
  (SpectrallyPositiveLevyProcesses §1.4): `E e^{−λX_t} = e^{tλ^α}`. `Q` is a probability measure
  (the predicate implies it); no statement takes that as a hypothesis. `p_t` is the density of
  `X_t` (`stableDensity`), with `p₁(0) = 1/(αΓ(1 − 1/α))`, `0.248855` at `α = 3/2`;
  `q_t(x) = x p_t(−x)/t` is Kendall's density of the first passage below `−x`
  (`firstPassageDensity`); `I_t = inf_{[0,t]} X`; the Lévy measure is `π(dr) = r^{−1−α}/Γ(−α) dr`.
- **Local time and excursions.** The local time of `X − I` at `0` is `−I`, with no constant
  (SpectrallyPositiveLevyProcesses §3.3; DLG, p. 21; K, p. 546; D03, p. 1004), and `N` is its
  excursion measure (`IsExcursionMeasure Q N`, written `n` there): `N(1 − e^{−qζ}) = q^{1/α}`,
  `N(ζ > t) = t^{−1/α}/Γ(1 − 1/α)`, and the lifetime `ζ` has density
  `a^{−1−1/α}/(αΓ(1 − 1/α)) = p_a(0)/a` (`lifetimeDensity`, SpectrallyPositiveLevyProcesses §5.1).
  `N` disintegrates into laws `N^{(a)} = scale α a (N^{(1)})` carried by `{ζ = a}`
  (`IsLifetimeDisintegration`, SpectrallyPositiveLevyProcesses §5.2; `Nlife` in
  StableHeightProcess's Lean), with `scale α c ω = c^{1/α} ω(·/c)`; `e = N^{(1)}`
  (`IsNormalizedExcursionLaw α N e`); `N(· | ζ > 1)` is Mathlib's `ProbabilityTheory.cond`.
- **Heights and local times** are cited and never restated. StableSupremumLadder's: the local time
  `L` of `S − X` at `0` (`IsSupLocalTime`, StableSupremumLadder §3.2), normalized by its occupation
  approximation, equivalently by the ladder-height exponent `λ^{α−1}`, with its `N*` and record
  jumps; a bare `IsSupLocalTime Q L` need not be Borel, so items needing a Markov local time use
  the Borel witness of `exists_isSupLocalTime` (`IsSupLocalTime.isSupMarkovLocalTime`,
  `IsSupLocalTime.ae_eq`). StableHeightProcess's: `IsHeightProcess Q H` (StableHeightProcess §1.6);
  `IsExcursionHeight N h` (StableHeightProcess §2.1), the approximation on `{t < ζ}`, `h = 0` from
  `ζ` on; `IsExcursionHeight e hexc`, written `H^exc`; `h_a = excursionHeightAt α hexc a` and
  `heightScale α c g = c^{1−1/α} g(·/c)` (StableHeightProcess §§1.7, 2.3); the level local times
  `Λ(ω, a)` of `h`, measures on time with `Λ^a_s = Λ(ω, a)[0, s]` (`IsLevelLocalTime`,
  StableHeightProcess §3.2, under `N(· ; ζ > δ)` for every `δ > 0`), determined `N`-almost
  everywhere at each level `a ≥ 0` (`IsLevelLocalTime.ae_eq`; negative levels are unconstrained).
  Borel versions of `L`, `H`, `h`, `hexc` exist, and any two versions agree almost everywhere.
- **The case `α = 2` (Checks only).** `ψ(λ) = λ²` gives `X = √2 B` with `B` standard Brownian motion
  (K, p. 546). D03, p. 1002, writes `X = B/√2`, whose exponent is `λ²/4`, although it fixes
  `ψ(λ) = λ^α` there and in (H), p. 1005. Then `H = X − I` (DLG, (1.7), `β = 1`), `H^exc = √2 e`
  with `e` the normalized Brownian excursion, and `T₂` is ContinuumRandomTrees' `crtClass e = T_{2e}`
  with distances multiplied by `2^{−1/2}`.
- **Trees** are ContinuumRandomTrees' (ContinuumRandomTrees §§2.1–3.2): `CodedTree g` for
  `g ∈ C([0, 1], ℝ)`, rooted at the class of `0`, with
  `codingDist g s u = g(s) + g(u) − 2 min_{[s∧u, s∨u]} g` and the image of Lebesgue measure;
  `codedTreeClass g` and `scaledTreeClass t a` in GromovHausdorffProkhorov's `RootedGHPSpace`.
  `toUnit g` restricts `g ∈ C(ℝ≥0, ℝ)` to `[0, 1]`. Under `N` the tree of `ω` carries the **raw**
  mass measure, the image of Lebesgue measure on `[0, ζ]`.
- **Offspring laws.** `ν : Measure ℕ` is a probability measure, critical (`offspringMean ν = 1`,
  PopulationDynamics §1.1), with span `d = offspringSpan ν` (BienaymeGaltonWatsonTrees §4.2) and
  generating function `g = pgf id ν` (Tau Ceti's `pgf`). Under `Measure.infinitePi (fun _ ↦ ν)` the
  offspring numbers `ξ₀, ξ₁, …` are independent; `S_k = Σ_{i<k} (ξᵢ − 1)` (`forestWalk`) is the
  Łukasiewicz walk of the forest of independent BGW trees they code (BienaymeGaltonWatsonTrees
  §3.4). The **hypothesis** is that a norming `Bₙ > 0` gives `E F(Sₙ/Bₙ) → E F(X₁)` for bounded
  continuous `F` (K, (0), pp. 538–539). This is StableLocalLimitTheorems' hypothesis with `a = B`,
  `b = 0`, on `Ω = ℕ → ℕ` under `infinitePi ν` with the independent coordinates `ξᵢ − 1`, as
  Mathlib's `TendstoInDistribution` tests bounded continuous functions; SkorokhodSpace §4.5's form,
  on `Measure.pi` over `n` coordinates, is its image (Mathlib's `Measure.infinitePi_map_restrict`).
  Then `Bₙ = n^{1/α}L(n)`, `L` slowly varying (StableLocalLimitTheorems §1.3), and the **tail of
  the steps** is `n P(ξ − 1 > yBₙ) → π(y, ∞) = y^{−α}/(αΓ(−α))` for `y > 0`, by the
  Doeblin–Gnedenko criterion (InfinitelyDivisibleLawsAndTriangularArrays §5.3,
  `tendstoInDistribution_iff_levyTriplet`) for the rows `(ξᵢ − 1)/Bₙ`, `i < n`. The hypothesis
  excludes `ν = δ₁` and implies criticality, which the discrete statements keep as K's hypothesis
  (i), p. 540; the continuous statements take no hypothesis on `ν`.
- **Span and admissible sizes.** The step law of `ξ − 1` has maximal span `d` on the coset `−1 + dℤ`
  (StableLocalLimitTheorems §1.1, `HasMaximalSpan` with `c = −1`): it is carried by `−1 + dℤ` and
  by no `b + hℤ` with `h > d` (BienaymeGaltonWatsonTrees §4.5, route, as StableLocalLimitTheorems
  §4.3 does). `P(|T| = n) > 0` forces `n ≡ 1 (mod d)` and holds for every large such `n`
  (BienaymeGaltonWatsonTrees §4.2); exact-size statements run along `n = d i + 1`.
- **Paths and clocks.** Walks are step paths in the J1 topology (SkorokhodSpace's `Cadlag`, and
  `CadlagUnit.unitStepPath` on `[0, 1]`); forest heights are `H_{⌊nt⌋}` (DLG, Corollary 2.5.1). The
  height of one tree is ContinuumRandomTrees' `interpolate` of `H₀, …, H_{n−1}, Hₙ = 0`. The contour
  of a forest runs on DLG's padded clock (§2.1); that of one tree is BienaymeGaltonWatsonTrees'
  `contourFunction`, at speed `2(n − 1)`, compared with K's `2n` in §4.2.
- **Convergence in distribution** is convergence of `∫ F` for every bounded continuous real `F`, as
  in BienaymeGaltonWatsonTrees and ContinuumRandomTrees; it covers the size-conditioned law, which
  is the zero measure at sizes of probability `0`.
- **Junk values.** Real division by `0` is `0`; an infimum over an empty set is `0`;
  `Cadlag.ofFun` returns a constant path on non-càdlàg input; `excursionAbove` returns the zero path
  when the excursion is not continuous (§1.3). The statements use none of these on the inputs their
  hypotheses allow. `expNeg ∞ = 0` (SpatialPointProcessFoundations §5.2) is the intended value of
  `e^{−∞}` in §1.4.

## Layer 1: the stable tree and its dimension

Throughout, `h` is a Borel excursion height under `N` and `hexc` one under `e`
(StableHeightProcess §§2.1, 2.3); `h(ω)` vanishes from `ζ` on (`IsExcursionHeight`), and by
StableHeightProcess §2.4 (`IsExcursionHeight.ae_shape_of_excursionMeasure`) `N`-almost every
`h(ω)` vanishes at `0`, is positive on `(0, ζ)` and is Hölder with every exponent below `1 − 1/α`.

### 1.1 The stable tree `T_α`

Define `toUnit g` and `stableTreeClass hexc ω = codedTreeClass (toUnit (hexc ω))`: `T_α` is the tree
coded by `H^exc` on `[0, 1]` (ContinuumRandomTrees §2.1), rooted at the class of `0`, with the image
of Lebesgue measure as mass measure; its law is the image of `e`. (DLG05, Definition 4.1, p. 18,
and p. 26, the mass measure; D03, p. 1008.) By StableHeightProcess §2.4
(`IsExcursionHeight.ae_shape`), `H^exc ≥ 0` vanishes at `0` and `1`, so ContinuumRandomTrees §2.2
applies: `T_α` is a compact real tree in which the point coded by `s` is at distance `H^exc_s` from
the root (`ae_isRealTree_stableTree`, a check proved in `Suggested.lean`). For a Borel `hexc`,
`stableTreeClass hexc` is Borel (ContinuumRandomTrees §2.4, `measurable_codedTreeClass`), and
another version agrees with it `e`-almost surely (StableHeightProcess §2.1).

**Every lifetime.** Define `unitTime a g = (s ↦ g(as))` on `[0, 1]`. The tree coded by `h_a ω` on
`[0, a]` has raw mass `a`, and its class in `RootedGHPSpace` (probability measures) is
`codedTreeClass (unitTime a (h_a ω)) = RootedGHPSpace.scale (a^{1−1/α}) (stableTreeClass hexc (scale α a⁻¹ ω))`
for every `a > 0` and every path (`codedTreeClass_unitTime_excursionHeightAt`, a check proved in
`Suggested.lean` from ContinuumRandomTrees' `codedTreeClass_smul`). So under `N^{(a)}` the tree is
`T_α` with distances multiplied by `a^{1−1/α}`, at every `a`, and for almost every `a` the tree
coded by `h` is the same (StableHeightProcess §2.3, `IsExcursionHeight.ae_ae_eq_excursionHeightAt`).

**Checks.**

- `α = 2`: `stableTreeClass` is `codedTreeClass (√2 e) = RootedGHPSpace.scale (2^{−1/2}) (crtClass e)`
  (ContinuumRandomTrees §2.4). The root-to-sample distance has mean
  `√2 ∫_0^1 E e_t dt = √2 · √(π/8) ≈ 0.8862`; in Aldous's `T_{2e}` it is `√(π/2) ≈ 1.2533`, the mean
  of the Rayleigh law.
- Negative control: coding by `H^exc` on `[0, 2]`, with `0` after `1`, gives the same metric space
  with mass `½` on it and an atom `½` at the root.
- `a = 8`, `α = 3/2`: `unitTime 8 (h_8 ω) = 2 · toUnit (hexc (scale α ⅛ ω))`; distances double and
  the raw mass is `8 = 2^{α/(α−1)}`, the exponent of §1.6.

*Needs:* StableHeightProcess §2.1 (`IsExcursionHeight`), §2.3 (`excursionHeightAt`,
`IsExcursionHeight.ae_ae_eq_excursionHeightAt`), §2.4 (`IsExcursionHeight.ae_shape`);
ContinuumRandomTrees §2.1 (`CodedTree`, `CodedTree.proj`, `CodedTree.root`, `CodedTree.mass`,
`codedTreeClass`), §2.2 (`isRealTree_codedTree`, `dist_root_codedTreeProj`), §2.4
(`measurable_codedTreeClass`, `codedTreeClass_smul`); SpectrallyPositiveLevyProcesses §5.1, §5.2;
GromovHausdorffProkhorov §5.3 (`RootedGHPSpace`), §5.4 (`RootedGHPSpace.scale`).

### 1.2 Level occupation measures

Define `excursionCoding h ω = unitTime ζ (h ω)`; `IsLevelOccupation g c L` for
`L : ℝ → Measure [0, 1]`: each `L(a)` is carried by `{g = a}`, `a ↦ L(a)(A)` is measurable and
`c Leb(A) = ∫ L(a)(A) da` for Borel `A`; and `unitLevelMeasure Λ ω a`, the image of `Λ(ω, a)` under
`s ↦ s/ζ`. Prove:

- `exists_isLevelOccupation`: there are level local times `Λ` of `h` under `N`
  (StableHeightProcess's `IsLevelLocalTime` under `N(· ; ζ > δ)`, every `δ > 0`), finite at every
  level `N`-almost everywhere, whose transport `L^a_ω = unitLevelMeasure Λ ω a` is jointly
  measurable with `IsLevelOccupation (excursionCoding h ω) ζ L_ω` `N`-almost everywhere;
- `IsLevelOccupation.ae_eq`, **uniqueness at almost every level**: for `c < ∞`, two families with
  `IsLevelOccupation g c` agree at almost every level.

On the tree, `ℓ^a = p_*L^a` is carried by the level `a` and `m = ∫ ℓ^a da`. (DLG05, Theorem 4.2,
p. 21, and its proof, p. 22, `ℓ^a` as the image of `dΛ^a_s`, and (29), p. 26; DLG, Proposition 1.3.3
and (1.25), p. 36.)
Routes (proved here):

1. *Transport.* Take `Λ` from StableHeightProcess §3.3 (`IsExcursionHeight.exists_isLevelLocalTime`):
   jointly measurable and, `N`-almost everywhere, finite at every level, without atoms and carried
   by `{h = a}` (so `0` at negative levels). The change of time `s = ζu` carries this to `L^a`,
   jointly measurable as the integral of `1_A(s/ζ)` against the measurable family `Λ`.
2. *Occupation on every interval.* That item gives `∫ Λ(ω, a)(ℝ≥0) da = ζ`. For fixed `s`,
   `∫_0^∞ levelApprox ε a (h ω) s da = ε^{−1}∫_0^s (h(r) ∧ ε) dr → s ∧ ζ`, as `h > 0` on `(0, ζ)`
   (StableHeightProcess §2.4). The error tends to `0` in `L¹(N(· ; ζ > δ))` at each `a`
   (`IsLevelLocalTime`), so its minimum with `1` does in `L¹(N(· ; ζ > δ) ⊗ da)` on `[0, A]` by
   bounded convergence (`N(ζ > δ) < ∞`); along a subsequence the approximation converges
   `N(· ; ζ > δ) ⊗ da`-almost everywhere, so Fatou's lemma gives
   `∫ Λ(ω, a)[0, s] da ≤ s ∧ ζ` and `∫ Λ(ω, a)(s, ∞) da ≤ ζ − s ∧ ζ`; these add up to `ζ`, so both
   are equalities. Rational `s` and a π–λ argument give `ζ Leb(A) = ∫ L^a(A) da` for Borel `A`.
3. *Uniqueness.* As `L^a` is carried by `{g = a}`, `∫_B L^a(A) da = c Leb(A ∩ g^{−1}B)` for Borel
   `A, B`, which determines `a ↦ L^a(A)` almost everywhere (Mathlib's
   `ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite`). As `c < ∞`, `L^a` is finite for almost every
   `a`, so a countable π-system of sets `A` determines it (`ext_of_generate_finite`).

**Checks.**

- `A = [0, 1]`: `ζ = ∫ L^a([0, 1]) da = ∫_0^∞ Λ^a_ζ da`; with `N(Λ^a_ζ) = 1` (StableHeightProcess
  §3.3, Check) this is `N(ζ) = ∞`. Negative control: with `c = 1` in place of `ζ` the identity
  fails at every `ζ ≠ 1`, since the transport keeps the masses.
- Negative control for the uniqueness: for `g(s) = s` and `c = 1` the family is `L^a = δ_a`;
  `L^a = Leb` for `a ∈ [0, 1]` (`0` elsewhere) satisfies the occupation identity too, but is not
  carried by the levels, and that clause is what step 3 uses.

*Needs:* §1.1; StableHeightProcess §2.4 (`IsExcursionHeight.ae_shape_of_excursionMeasure`), §3.2
(`IsLevelLocalTime`, `levelApprox`), §3.3 (`IsExcursionHeight.exists_isLevelLocalTime`);
SpectrallyPositiveLevyProcesses §4.1 (`lifetime`);
Mathlib `ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite`, `ext_of_generate_finite`.

### 1.3 The subtrees grafted on an ancestral line

For a continuous height `g` define `branchHeight g s u = inf_{[s∧u, s∨u]} g`, the height of the
branch point of `p(s)` and `p(u)`. For a path `k : ℝ≥0 → ℝ` define `runMin k t = inf_{[0,t]} k`,
its excursion intervals `(a, b)` above it (`IsExcursionInterval`: `k = runMin k` at `a` and `b`,
`k > runMin k` between), the excursion `excursionAbove k a b = (v ↦ k((a + v) ∧ b) − k(a))` in
`C(ℝ≥0, ℝ)` (the zero path if it is not continuous, which never happens for a continuous `k`), and
DLG05's point measure `graftPointMeasure k = Σ δ_{(k(a), excursionAbove k a b)}` on
`ℝ × C(ℝ≥0, ℝ)` (DLG05, p. 28, `P^h`). That space is Borel with measurable singletons, so
`∫ F dP^k` is the sum of `F` over the atoms for every `F ≥ 0`. At a mark `s`, with
StableHeightProcess's past and future paths `r ↦ g(s − r)` and `r ↦ g(s + r)` (StableHeightProcess,
Conventions), define `markedGrafts g s = P^{g(s−·)} + P^{g(s+·)}`. Its atoms `(t, k)` are **path
marks**; by (e) below each codes a subtree of `T_g` grafted on `[[ρ, p(s)]]` at height `t`.
DLG05's (31), p. 28, is read here on codings: its point measure `M_{p(s)}` of **tree marks** is the
image of these path marks, and every target, here and in §1.4, is on path marks, with intensities
written through `N.map h`; tree marks appear in a remark only. Prove:

- `lintegral_branchHeight_eq` (the identification, proved here): for `g` continuous, `g ≥ 0`,
  `g(0) = 0`, `g = 0` on `[ζ, ∞)`, `s ≤ ζ`, measurable `G ≥ 0` on `ℝ²` and `m(u) = branchHeight g s u`,
  `∫_0^ζ G(m(u), g(u) − m(u)) du = ∫_{spine} G(g(u), 0) du + ∫ M(dt dk) ∫_{k>0} G(t, k(v)) dv`,
  with `spine = {u ∈ (0, ζ) | g(u) = m(u)}` and `M = markedGrafts g s`;
- `lintegral_volume_spine_eq_zero`, **zero spine mass**: for `a > 0`, the spine of `p(s)` is
  Lebesgue-null for `N(dω) Λ^a_ω(ds)`-almost every `(ω, s)`.

As `d(ρ, p(u)) = m(u) + (g(u) − m(u))` and `d(p(s), p(u)) = (g(s) − m(u)) + (g(u) − m(u))` in
`T_g` (ContinuumRandomTrees §§2.1–2.2), the first item is the raw mass seen through the distances
to the root and to `p(s)`. (DLG05, (31), p. 28; DLG05, proof of Theorem 5.5, p. 38, for zero mass
on the line, through Theorem 4.6 (i), p. 29.)

*The marked paths* (proved here; used in §§1.3–1.5). StableHeightProcess §4.5
(`IsExcursionHeight.lintegral_levelLocalTime_height_pair`) gives the past and future paths at a mark
of `Λ^a` the **mixture** law `∫ M_a(dμ dν) Q_μ ⊗ Q_ν` (past with `μ`, future with `ν`; `M_a` is
symmetric), with `M_a` the pair law of StableHeightProcess §1.5 and `Q_μ` the law of the killed
height `H^μ = killedHeight H μ` (StableHeightProcess §3.4): `H(k_{−I}μ) + H` up to the first passage
`T_{μ(ℝ)}` below `−μ(ℝ)`, `0` after. It does not identify `(μ, ν)` with the measures at the mark.

- (a) *Continuity.* For `M_a`-almost every `(μ, ν)`, `μ` is finite, carried by `[0, a]` and
  charges every `(c, d) ⊆ [0, a]`: the Laplace clause of `IsAncestralPairLaw` with
  `f = λ1_{[0,a]ᶜ}`, `g = 0` gives `∫ e^{−λμ([0,a]ᶜ)} dM_a = 1 = M_a(1)`
  (`ancestralExponent α 0 0 = 0`), and with `f = λ1_{(c,d)}` it gives `e^{−(d−c)λ^{α−1}} → 0`
  (rational `c, d` suffice); likewise for `ν`. These are the hypotheses of §1.4's Poisson item
  with `A = a`; `u ↦ H(k_uμ)` is continuous, and `H^μ` is almost surely continuous and vanishes at
  `T_{μ(ℝ)}`, where `X = I` (DLG05, p. 16, defines `Q_μ` for such `μ`).
- (b) *Running minimum.* Before `T_{μ(ℝ)}`, `H^μ` equals its running minimum exactly when `H = 0`:
  while `H > 0`, `I` is constant and `H^μ` exceeds its value at the last zero of `H`. The excursion
  intervals of `H^μ` above its running minimum are therefore those of `X − I` before `T_{μ(ℝ)}`, and
  on the one at local time `u`, `H^μ = H(k_uμ) + h(e_u)` (StableHeightProcess §2.2,
  `IsHeightProcess.ae_eq_excursionHeight`).
- (c) *Null zero set.* `{H = 0} = {X = I}` (StableHeightProcess §1.9) is Lebesgue-null: the first
  passage `T_r` below `−r` is `Leb{t ≤ T_r | X_t = I_t}` plus the lifetimes `Σζ` of the excursions
  of `X − I` before local time `r`, and both have Laplace transform `e^{−rq^{1/α}}`
  (SpectrallyPositiveLevyProcesses §2.2, `IsSpectrallyPositive.lintegral_exp_firstPassageBelow`;
  SpectrallyPositiveLevyProcesses §4.2 with SpatialPointProcessFoundations §5.2 and
  `N(1 − e^{−qζ}) = q^{1/α}`), so `Σζ = T_r`.
- (d) *Measurability.* StableHeightProcess §4.5 takes `F` measurable for the product σ-algebra on
  `(ℝ≥0 → ℝ)²`; a Borel `F` on `C(ℝ≥0, ℝ)²` extends to such a function, as the Borel σ-algebra of
  `C(ℝ≥0, ℝ)` is the trace of the product one (Mathlib's `MeasurableEquiv.continuousMapToFun`), and
  by (a) both sides read the extension on continuous paths only.
- (e) *Path marks and tree marks.* An atom `(t, k)` comes from an excursion interval `(a, b)` of
  the future path (or the past one), that is from the times `J = [s + a, s + b]` (or
  `[s − b, s − a]`), and `k` vanishes from `ζ_k = b − a` on. For `u, u' ∈ J`, `branchHeight g u u'`
  is `t` plus the minimum of `k` between the matching (for the past, reversed) times, so `p(J)` is
  isometric to the tree coded by `k` on `[0, ζ_k]`, rooted at `p` of the ends of `J`, the point of
  `[[ρ, p(s)]]` at height `t`. Inside `J`, `g(u) > t = branchHeight g s u`, so `p(u)` is off the
  line, and points of two intervals branch at height at most the lower of their attachment heights:
  distinct grafts are distinct components of `T_g ∖ [[ρ, p(s)]]`. The graft's mass is the
  **intrinsic** image of Lebesgue measure on `J`; it is the raw mass of `T_g` restricted to the open
  component `p(J°)` (whose preimage is `J°`), not in general to the closed `p(J)`: for the
  interpolation through `(0, 0), (1, 1), (2, 1), (3, 2), (4, 1), (5, 0)` marked at `s = 1`,
  `J = [2, 4]` has mass `2`, but its attachment point also receives `[1, 2]`, so `p(J)` has raw
  mass `3`. In the stable case the closed component works too: by §1.2 every level fibre `{h = t}`
  is Lebesgue-null on the good path set. `ζ_k = sup{v | k(v) > 0}`, defined in `[0, ∞]`
  (`{ζ_k > c}` is a union over rational `v > c` of `{k(v) > 0}`), is Borel in `k`; `N`-almost
  everywhere `ζ_{h(ω)}` is the lifetime (StableHeightProcess §2.4). *Remark (no target).* The tree
  mark `(t, codedTreeClass (unitTime ζ_k k))` on `{ζ_k < ∞}` is a Borel image of the path mark
  (`unitTime` is continuous in `(ζ, k)`; ContinuumRandomTrees §2.4, `measurable_codedTreeClass`),
  and DLG05's `M_{p(s)}`, with unmeasured rooted trees, is the image of `markedGrafts` under it
  composed with the map that forgets the measure and keeps the root.

Routes:

1. *Identification.* `{u ∈ (0, ζ) | g(u) > m(u)} \ {s}` is the disjoint union of the excursion
   intervals of the future path shifted by `s` and of the past path reflected about `s`: `m(u)` is
   the running minimum of the future path at `u − s` (`u > s`) or of the past path at `s − u`
   (`u < s`). Inside an interval the running minimum is constant, equal to `k(a)`, so
   `(m(u), g(u) − m(u)) = (k(a), excursionAbove k a b (v))` with `v` the shifted time; translation
   preserves Lebesgue measure. The intervals are bounded, as both paths are at their running
   minimum `0` beyond `ζ − s`, resp. `s`.
2. *Zero spine mass.* Apply StableHeightProcess §4.5 through (d) to the Borel functional
   `F(k, k') = Leb{v > 0 | k(v) = runMin k v > 0} + (the same for k')`, the spine length read on the
   two paths, Borel as `(k, v) ↦ k(v) − runMin k v` is continuous. On the right, by (b) and (c),
   `Q_μ ⊗ Q_ν(F) = 0` for `M_a`-almost every `(μ, ν)`.

**Checks.**

- `g` piecewise linear through `(0, 0), (1, 2), (2, 1), (3, 2), (4, 0)`, `ζ = 4`, `s = 3`: the
  future path decreases; the past path `v ↦ g(3 − v)` has one excursion above its running minimum
  `1`, on `(1, 5/2)`. So `markedGrafts g 3` is one atom at height `1`, of length `3/2`, the spine is
  `(0, ½] ∪ [2, 4)`, of length `5/2`, and with `G = 1` both sides are `4 = 5/2 + 3/2`. Negative
  control: here the line carries raw mass `5/2`; zero spine mass is a property of the stable law,
  not of codings.
- Negative control for the graft space: on `ℝ × (ℝ≥0 → ℝ)` with the product σ-algebra, a
  measurable `φ ≤ F` reads countably many coordinates, and replacing `k` by `0` off them makes
  `{k > 0}` null; so the graft term would be the lower integral `0` and the right side `5/2 ≠ 4`.

*Needs:* StableHeightProcess §1.5 (`IsAncestralPairLaw`), §1.9 (`IsHeightProcess.ae_eq_zero_iff`),
§2.2, §3.2, §3.4 (`killedHeight`), §4.5 (`IsExcursionHeight.lintegral_levelLocalTime_height_pair`);
ContinuumRandomTrees §§2.1–2.2, §2.4 (`measurable_codedTreeClass`); SpectrallyPositiveLevyProcesses
§2.2, §4.2; SpatialPointProcessFoundations §5.2; Mathlib `Measure.sum`,
`MeasurableEquiv.continuousMapToFun`, `ContinuousMap.measurableSpace`.

### 1.4 The Poisson law of the grafts and the Laplace functional

Prove:

- `exists_isPoissonRandomMeasure_graftPointMeasure_killedHeight`, **the Poisson law of the grafts
  of a killed height**: for a Borel `H` with `IsHeightProcess Q H` and a finite measure `μ` carried
  by some `[0, A]` and charging every open subinterval of `[0, A]` (`A = 0` allows `cδ_0` and `0`),
  the grafts `graftPointMeasure (killedHeight H μ x)` of `H^μ` (StableHeightProcess §3.4) agree for
  `Q`-almost every `x` with a Poisson random measure (SpatialPointProcessFoundations §5.1,
  `IsPoissonRandomMeasure`, which asks for measurability on every path) of intensity
  `μ(dt) ⊗ (law of h under N)` on `ℝ × C(ℝ≥0, ℝ)`;
- `lintegral_expNeg_markedGrafts`, **the Laplace functional along the line**, averaged over the
  marks: for `a > 0` and Borel `Φ ≥ 0` on `ℝ × C(ℝ≥0, ℝ)`, with `e^{−∞} = 0` (`expNeg`),
  `N(∫ Λ^a(ds) e^{−⟨markedGrafts h s, Φ⟩}) = exp(−α ∫_0^a (N(1 − e^{−Φ(t, h)}))^{α−1} dt)`.

(DLG, proof of Lemma 4.2.4, p. 102, its first step, without spatial motion; DLG05, Theorem 4.5,
p. 28, and its proof, pp. 28–29, with `ψ'(u) = αu^{α−1}` and `e^{−aψ'(0)} = 1`, `ψ'(0)` being
DLG's drift coefficient, `0` here; DLG06, Theorem 4.2, p. 16.)

**The mixture form** (a consequence of the first item, not a target). Give the point measures on
`ℝ × C(ℝ≥0, ℝ)` the σ-algebra generated by the maps `P ↦ P(B)`, `B` Borel. Route 2 below, with
`Φ = 1_B`, makes `k ↦ P^k(B)` Borel on `C(ℝ≥0, ℝ)` for every Borel `B`, that is `k ↦ P^k`
measurable. For measurable `G ≥ 0` on pairs of point measures (product σ-algebra), §1.3 (d)
applies StableHeightProcess §4.5 to the Borel `F(k, k') = G(P^k, P^{k'})`. For `M_a`-almost every
`(μ, ν)` both measures satisfy the hypotheses of the first item with `A = a` (§1.3 (a)), so under
`Q_μ ⊗ Q_ν` the pair `(P^k, P^{k'})` has the product of the Poisson laws of intensities
`μ(dt) ⊗ N(h ∈ ·)` and `ν(dt) ⊗ N(h ∈ ·)`. Averaged against `M_a`, this product is the law of the
ordered pair (grafts before `s`, grafts after `s`) under `N(dω) Λ^a_ω(ds)`: draw `(μ, ν)` from
`M_a`; given this auxiliary pair, the two graft measures are independent Poisson measures of these
intensities. It is not a Poisson law given the actual measures at the mark: in DLG05's conditional
form the future goes with `ρ_s` ((17), p. 17) and the past with `η_s` (through the time reversal
(iii), p. 17), and Corollary 3.5, p. 18, averages over them; that form is not used here. For the
sum, DLG05, pp. 29–30, reads its Theorem 4.5 with tree marks as a Poisson measure of intensity
`1_{[0,a]}(t) dU_t Θ(dT)` given an auxiliary subordinator `U` of exponent `ψ'`; read on codings,
its marks are the path marks of §1.3 (e). The intensity `μ ⊗ N.map h` is σ-finite, as
`Measure.prod` needs, although a measurable image of a σ-finite measure need not be:
the windows `{ζ_k > 1/j}` (`ζ_k` Borel, §1.3 (e)) have finite mass `N(ζ > 1/j)`, as `ζ_{h(ω)} = ζ`
`N`-almost everywhere (StableHeightProcess §2.4), and exhaust `N.map h` up to a null set. Routes:

1. *The Poisson law* (DLG's proof). The excursions of `X − I`, indexed by `u = −I`, form a Poisson
   measure of intensity `du ⊗ N` (SpectrallyPositiveLevyProcesses §4.2, field
   `isPoissonRandomMeasure` of `IsExcursionMeasure`). Restrict it to `0 < u < μ(ℝ)` **before**
   mapping; no excursion is lost at the killing index, as the singleton `{u = μ(ℝ)}` has intensity
   `0` even when `μ` has atoms (the local-time coordinate `u` is diffuse, not the height `H(k_uμ)`).
   Its image `P` under the Borel map `(u, ω) ↦ (H(k_uμ), h(ω))` is a Poisson random measure
   (SpatialPointProcessFoundations §6.1, `IsPoissonRandomMeasure.map`), measurable on every path,
   and `k_uμ[0, r] = μ[0, r] ∧ (μ(ℝ) − u)` gives `Leb{u | H(k_uμ) ≤ r} = μ[0, r]`. Full interval
   support makes `u ↦ H(k_uμ)` continuous, so `H^μ` is almost surely continuous (§1.3 (a)), and by
   §1.3 (b) its grafts are the pairs `(H(k_uμ), h(e_u))`, `u < μ(ℝ)`: `P = graftPointMeasure (H^μ)`
   almost surely. (For `μ = δ_1`, `H^μ` jumps from `1` to `0` at `T_1`; the identification then
   needs the raw killed path, which the statement avoids.)
2. *Laplace functional* (DLG05's proof). The map `k ↦ ⟨P^k, Φ⟩` is Borel on `C(ℝ≥0, ℝ)` (list the
   excursion intervals by the rationals they contain; their endpoints are Borel in `k`), so §1.3 (d)
   applies StableHeightProcess §4.5 to `F(k, k') = e^{−⟨P^k + P^{k'}, Φ⟩}`, giving
   `∫ M_a(dμ dν) Q_μ(e^{−⟨P, Φ⟩}) Q_ν(e^{−⟨P, Φ⟩})`. For `M_a`-almost every pair the first item
   applies (§1.3 (a)), and with the Poisson Laplace functional (SpatialPointProcessFoundations
   §5.2, `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`) it gives
   `Q_μ(e^{−⟨P, Φ⟩}) = exp(−∫ μ(dt) w(t))`, `w(t) = N(1 − e^{−Φ(t, h)})`. The Laplace clause of
   `IsAncestralPairLaw` (StableHeightProcess §1.5) with `f = g = w ∧ n`, `n → ∞`, and
   `ancestralExponent α u u = αu^{α−1}` give the right side.

**Checks.**

- `Φ = 0`: both sides are `N(Λ^a_ζ) = 1` (StableHeightProcess §3.3). `Φ = λ > 0` constant:
  `w = ∞` and both sides are `0`: infinitely many grafts.
- `α = 2` (comparison): `ancestralExponent 2 u v = u + v`, so `μ = ν` is Lebesgue measure on
  `[0, a]`: grafts of intensity `2 dt Θ(dT)`, Bismut's decomposition (StableHeightProcess §4.4).
- Negative control: without the map `u ↦ H(k_uμ)`, the intensity would carry Lebesgue measure on
  `[0, μ(ℝ)]`, in local time, in place of `μ`, in height.
- Negative control for the mixture: replacing `(ρ_s, η_s)` by an independent pair of law `M_a`
  changes no test of StableHeightProcess §4.5, so no conditional statement follows from it.

*Needs:* §1.3; StableHeightProcess §1.5 (`IsAncestralPairLaw`, `ancestralExponent`), §1.6
(`IsHeightProcess`), §2.2 (`IsHeightProcess.ae_eq_excursionHeight`), §2.4, §3.2, §3.3, §3.4, §4.5;
SpectrallyPositiveLevyProcesses §4.2; SpatialPointProcessFoundations §5.1, §5.2 (`expNeg`,
`IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`), §6.1 (`IsPoissonRandomMeasure.map`).

### 1.5 Ball masses

Write `D = α/(α − 1)` and `ballMass h ω s r = m(B̄(p(s), r)) = ζ Leb{u ∈ [0, 1] | d(s, u) ≤ r}`, the
raw mass of a closed ball in the tree of `excursionCoding h ω`. `Θ_α`, the image of `N`, is DLG06's
stable tree law (DLG06, §4: `ψ(u) = u^α` and DLG05's excursion measure for the local time `−I`,
DLG05, p. 13). Prove the stable inputs of DLG06's ball estimate:

1. **The root-ball equation** (`rootBallExponent`, `rootBallExponent_add_integral`): with
   `v_r(λ) = N(1 − exp(−λ m(B̄(ρ, r))))`, `v_r(λ) + ∫_0^r v_s(λ)^α ds = λr` for `λ > 0`, `r ≥ 0`;
   equivalently `∫_0^{v_r(λ)} dy/(λ − y^α) = r`. (DLG06, (21), p. 15.)
2. **The pointed Laplace formula** (`lintegral_exp_ballMass`): for every jointly measurable `L`
   with `IsLevelOccupation` `N`-almost everywhere (§1.2), almost every level `a`, `0 < ε ≤ a` and
   `λ ≥ 0`, under `N(dω) L^a_ω(ds)`,
   `∫ exp(−λ m(B̄(p(s), ε))) = exp(−α ∫_0^ε v_r(λ)^{α−1} dr)`. (DLG06, (23)–(24), pp. 16–17.)
3. **The closed-ball tail** (`exists_ballMass_tail_le`): there is `C` such that for almost every
   `a`, `0 < r ≤ a` and `y > 0`, `N(dω) L^a_ω(ds)` gives measure at most `C y^{−(α−1)}` to
   `{m(B̄(p(s), r)) ≥ y r^D}`. (DLG06, (25)–(27), pp. 17–18.)

Routes:

1. *Root ball, along the spine.* Take `Λ` from `exists_isLevelOccupation`. With `Z_b = Λ^b_ζ`,
   finite at every level, `M_r = m(B̄(ρ, r)) = ∫_0^r Z_b db` (§1.2); for each `ω`, `1 − e^{−λM_r}`
   has derivative `λZ_r e^{−λM_r}` at almost every `r`, so `v_r(λ) = λ ∫_0^r N(Z_b e^{−λM_b}) db`,
   finite as `N(Z_b) = 1`. At a mark at level `b`, §1.3 with `G(t, y) = 1{t + y ≤ b}` and zero
   spine mass give `λM_b = ⟨markedGrafts h s, Φ_b⟩` with `Φ_b(t, k) = λ Leb{v | 0 < k(v) ≤ b − t}`,
   each graft's root ball of radius `b − t`; `Φ_b` is Borel on `ℝ × C(ℝ≥0, ℝ)`, as
   `(k, v) ↦ k(v)` is continuous. §1.4 gives `N(Z_b e^{−λM_b}) = exp(−α ∫_0^b v_{b−t}(λ)^{α−1} dt)`.
   So `v' = λ exp(−α ∫_0^r v^{α−1})`, first at almost every `r`, then at every `r` as the right
   side is continuous; `(v' + v^α)' = 0`, `v'(0) = λ`: `v' + v^α = λ`. (DLG06,
   pp. 14–15, uses instead the Markov property of `⟨ℓ^b, 1⟩` under `N`: StableHeightProcess §3.6,
   `IsLevelLocalTime.rayKnight_excursion`, built on the level cut of StableHeightProcess §3.1 and
   on (1.30)–(1.31), StableHeightProcess §3.4.)
2. *Pointed balls.* At a mark at level `a`, §1.3 with `G(t, y) = 1{(a − t) + y ≤ ε}` and zero spine
   mass decompose `B̄(p(s), ε)`: the graft at height `t ≥ a − ε` contributes its closed root ball of
   radius `ε − (a − t)`, through the Borel `Φ(t, k) = λ Leb{v | 0 < k(v) ≤ ε − (a − t)}`. §1.4 gives
   `exp(−α ∫_{a−ε}^a v_{ε−(a−t)}(λ)^{α−1} dt)`; put `r = ε − (a − t)`. Any `L` is the transport of
   `Λ^a` at almost every `a`, `N`-almost everywhere (`IsLevelOccupation.ae_eq`, `ζ < ∞`), hence, by
   Fubini and joint measurability, for almost every `a` and `N`-almost every `ω`.
3. *Tail.* Item 1 is invariant under `v_{εr}(λ) = ε^{−1/(α−1)} v_r(ε^D λ)` (DLG06, (25)), so the law
   `μ` of `r^{−D} m(B̄(σ, r))` under `Θ_α(dT) ℓ^a(dσ)` does not depend on `0 < r ≤ a`; `λ = 0` in
   item 2 makes it a probability; `λr − r(λr)^α ≤ v_r(λ) ≤ λr` (item 1) gives
   `∫ e^{−λx} μ(dx) = 1 − λ^{α−1} + o(λ^{α−1})`, and `1 − E e^{−λY} ≥ (1 − e^{−1}) P(Y ≥ 1/λ)` gives
   the tail.

**Checks.**

- Item 1 at `α = 2`: `v' = λ − v²`, `v_0 = 0`, gives `v_r(λ) = √λ tanh(r√λ)`.
- `r → ∞`: `v_r(λ)` tends to the root `λ^{1/α}` of `λ − v^α`, and `m(B̄(ρ, r)) ↑ ζ`, so the limit is
  `N(1 − e^{−λζ}) = λ^{1/α}`, SpectrallyPositiveLevyProcesses' normalization.
- `D` is the mass-to-distance exponent: under `N^{(a)}`, distances scale by `a^{1−1/α}` and raw mass by
  `a = (a^{1−1/α})^D` (§1.1; DLG06, (19), p. 13). At `α = 3/2`, `s = 2`: `D = 3`, and the dyadic
  bound of §1.6 is `C 2^{−n/2}`.

*Needs:* §§1.2–1.4; StableHeightProcess §3.2, §3.3; ContinuumRandomTrees §2.1 (`codingDist`);
SpectrallyPositiveLevyProcesses §4.1, §4.3; Mathlib `intervalIntegral`.

### 1.6 The mass of small balls

Prove `ae_mass_closedBall_le`: `e`-almost surely, for every `s < α/(α − 1)` and almost every point
`y` of `T_α` for its mass measure `μ`, there are `C` and `r₀ > 0` with `μ(B̄(y, r)) ≤ C r^s` for
`0 < r ≤ r₀`. (DLG06, Proposition 5.1 and its proof, pp. 16–18; DLG05, Theorem 5.5 and its proof,
(45), p. 38, for open balls.) Route (proved here):

1. *Dyadic exceptional probabilities.* For `0 ≤ s < D`, `r = 2^{−n} ≤ a`, `y = 2^{n(D−s)}`, §1.5,
   item 3, gives `N L^a(m(B̄(p(s), 2^{−n})) ≥ 2^{−ns}) ≤ C 2^{−n(D−s)(α−1)}`, summable.
2. *Borel–Cantelli and Fubini in the level.* For almost every `a`, `N`-almost every `ω` and
   `L^a_ω`-almost every `s`, `m(B̄(p(s), 2^{−n})) < 2^{−ns}` for large `n`; the exceptional levels
   may depend on the tree, so integrate in `a`: `ζ Leb(bad) = ∫ L^a(bad) da = 0` (§1.2). Between
   dyadic radii the bound costs a factor `2^s`; take `s_k ↑ D`.
3. *Transfer to the unit law: disintegration, then scaling.* The excursions failing the property
   form a Borel set (rational `s`, `C`, `r₀` and `r`, as `r ↦ m(B̄(·, r))` is right-continuous),
   `N`-null by step 2, hence `N^{(a)}`-null for almost every `a` (SpectrallyPositiveLevyProcesses
   §5.2), where `h = h_a` almost surely (StableHeightProcess §2.3). At one such `a`, §1.1 makes the
   tree of `h_a` the tree `T_α` of `scale α a⁻¹ ω`, with distances multiplied by `a^{1−1/α}` and
   mass by `a`, and `N^{(a)}` is the image of `e` under `scale α a`; the property is invariant under
   multiplying distances and mass by constants.
4. *Exponents `s ≤ 0`:* `μ(B̄(y, r)) ≤ 1 ≤ r^s` for `r ≤ 1`.

**Checks.**

- `α = 2`: `s < 2`, the dimension of the Brownian tree. Negative control: the bound cannot hold with
  `s > α/(α − 1)` on a set of positive mass, by FractalGeometry §3.1 and the upper bound of §1.7.

*Needs:* §§1.1, 1.2, 1.5; StableHeightProcess §2.3; SpectrallyPositiveLevyProcesses §5.2.

### 1.7 The dimension of `T_α`

Prove `ae_dimH_stableTree`: `e`-almost surely the Hausdorff dimension (Mathlib's `dimH`) and the
lower and upper box-counting dimensions (FractalGeometry's `lowerBoxDim`, `upperBoxDim`) of `T_α`
equal `α/(α − 1)`. (DLG05, §1, p. 5, and Theorem 5.5, p. 35: Hausdorff dimension `η/(η − 1)`,
`η = α` for `ψ(u) = u^α`; Corollary 5.3, p. 33, with Proposition 5.2, p. 32, for box counting.)
Route:

1. *Upper bound.* By StableHeightProcess §2.4, `H^exc` is Hölder with every `γ < 1 − 1/α`, so the
   projection `[0, 1] → T_α` is `γ`-Hölder (`d(p(s), p(t)) ≤ 2C|s − t|^γ`) and onto;
   FractalGeometry §2.4 (`upperBoxDim_image_le`) bounds the upper box-counting dimension by
   `1/γ`, the dimension `1` of `[0, 1]` (FractalGeometry §2.1, Checks) divided by `γ`.
2. *Lower bound.* For `0 ≤ s < α/(α − 1)` let `E_k = {y | μ(B̄(y, r)) ≤ k r^s for 0 < r ≤ 1/k}`.
   Each `E_k` is Borel: `y ↦ μ(B̄(y, r))` is upper semicontinuous and `r ↦ μ(B̄(y, r))`
   right-continuous (continuity from above), so rational `r < 1/k` and `r = 1/k` suffice. They
   increase to a set of full mass (§1.6), so `μ(E_k) > 0` for some `k`. FractalGeometry §3.1
   (`measure_le_mul_hausdorffMeasure`, `s ≥ 0`, `C = k`, `ε = 1/k`) asks the ball bound only at
   centres in `E_k`: each covering set meeting `E_k` lies in the closed ball of radius its diameter
   around a point of `E_k` (a singleton has mass `0` there when `s > 0`). So
   `μH[s](E_k) ≥ μ(E_k)/k > 0` and `dimH T_α ≥ s`.
3. *Comparison.* `dimH ≤ lowerBoxDim ≤ upperBoxDim` (FractalGeometry §2.2, `dimH_le_lowerBoxDim`,
   and §2.1).

The packing dimension has the same value (DLG05, Theorem 5.5); FractalGeometry treats no packing
dimension, and this roadmap states none.

**Checks.**

- `α = 3/2`: `3`; `α → 1+`: `→ ∞`; `α = 2`: `2`, the dimension of Aldous's tree. Negative control:
  the exponent `1/α` of `X` in place of `1 − 1/α` would give the upper bound `α`, `3/2 < 3`.

*Needs:* §1.1, §1.6; StableHeightProcess §2.4; FractalGeometry §2.1 (`upperBoxDim`, `lowerBoxDim`),
§2.2 (`dimH_le_lowerBoxDim`), §2.4 (`upperBoxDim_image_le`), §3.1
(`measure_le_mul_hausdorffMeasure`); Mathlib `dimH`, `HolderOnWith`.

### Examples

- At `α = 3/2`, `T_α` has dimension `3` while the path `X^exc` coding it jumps; at `α = 2` §1.4 is
  Bismut's decomposition and the dimension is `2`.

### Dependencies

Layer 1 uses StableHeightProcess §§1.5, 1.6, 1.9, 2.1–2.4, 3.2–3.4, 4.5 (§§3.1, 3.6 in a
comparison, §4.4 in a Check), SpectrallyPositiveLevyProcesses §§2.2, 4.1–4.3, 5.1–5.2,
SpatialPointProcessFoundations §§5.1–5.2, 6.1, ContinuumRandomTrees §§2.1, 2.2, 2.4,
GromovHausdorffProkhorov §§5.3–5.4 and FractalGeometry §§2.1, 2.2, 2.4, 3.1. Inside it, §1.2 uses
§1.1, §1.4 uses §1.3 (not conversely), §1.5 uses §§1.2–1.4, §1.6 uses §§1.1, 1.2, 1.5, and
§1.7 uses §§1.1, 1.6.

## Layer 2: the forest invariance principle

### 2.1 The forest walk, height and padded contour

For an offspring sequence `x : ℕ → ℕ` define `forestWalk x k`, BienaymeGaltonWatsonTrees'
`lukasiewiczPath` of the first `k` letters at `k`, so that `forestWalk x k = Σ_{i<k} (x_i − 1)`
(`forestWalk_eq_sum`, a check proved in `Suggested.lean`); `forestHeight x k`, ContinuumRandomTrees'
`walkHeight` of the first `k` letters (the number of `j < k` at which the walk is at its minimum
over `[j, k]`; DLG, (2.4); D03, (2), p. 1000); `firstVisit x k = K_k = 2k − H_k`; and the **padded
contour** `forestContourSeq x u`: with `k` the largest index with `K_k ≤ u`,
`C_u = (H_k − (u − K_k))⁺`, interpolated by `forestContour` (DLG, §2.4, p. 58).

This is DLG's clock for a sequence of trees (DLG, §0.2, p. 7): each tree's contour, of duration
`2(k − 1)` for `k` vertices, is followed by two units at `0`, so a tree takes `2k` ticks.
BienaymeGaltonWatsonTrees' `PlaneForest.contour` concatenates the `2k − 1` values of each contour,
one tick fewer per tree. Define `paddedForestContour f`, each tree's contour followed by one `0`,
which recovers DLG's clock. Prove `forestContourSeq_eq_paddedForestContour`: if the first `|f|`
letters of `x` are the depth-first degrees of `f`, then `forestContourSeq x u` is the `u`-th term
of `paddedForestContour f` for `u < 2|f|`, whatever letters follow. (Proved here, by induction on
the vertices, as DLG, §2.4, with BienaymeGaltonWatsonTrees §2.2, `PlaneForest.heights_getD_eq`;
`K` increases strictly as `K_{k+1} − K_k = 2 − (H_{k+1} − H_k) ≥ 1`, and `K_{|f|} = 2|f|`.)

**Checks.**

- `paddedForestContour_example` and `PlaneForest.contour_example` (proved by `decide`): the forest
  `node [leaf], leaf` has padded contour `0, 1, 0, 0, 0, 0`, its second tree starting at tick `4`;
  BienaymeGaltonWatsonTrees' concatenation is `0, 1, 0, 0`, starting it at tick `3` (`H = 0, 1, 0`,
  `K = 0, 1, 4`). About `Bₙ` trees end before time `n`, a shift `Bₙ/n → 0` after rescaling, so both
  clocks have the same limit in §2.4. Padding fixes the **clock**, not the decoding: in either
  list each boundary is a `0, 0` transition, which never occurs inside one tree's contour, so even
  consecutive leaves are decodable. Negative control: concatenating the continuous contours on
  `[0, ζ(T)]` with common endpoints identified loses the sequence (a leaf has `ζ = 0`; DLG, p. 7).

*Needs:* BienaymeGaltonWatsonTrees §1.1 (`PlaneTree`, `PlaneForest`), §2.1 (`lukasiewiczPath`,
`PlaneForest.degrees`), §2.2 (`PlaneForest.heights_getD_eq`), §2.3 (`PlaneTree.contour`,
`PlaneForest.contour`); ContinuumRandomTrees §5.3 (`walkHeight`).

### 2.2 Extinction at the time scale `n/Bₙ`

Let `s_k = 1 − g^{∘k}(0)`, the probability that a BGW tree has a vertex in generation `k`
(PopulationDynamics §1.2, `IsGaltonWatson.pgf_eq_iterate`; BienaymeGaltonWatsonTrees §3.3). Prove
`tendsto_mul_one_sub_pgf_iterate`: if `kₙBₙ/n → δ > 0`, then `Bₙ s_{kₙ} → v(δ) = ((α − 1)δ)^{−1/(α−1)}`.
A forest of `⌊xBₙ⌋` independent trees is then extinct by generation `kₙ` with probability
`(1 − s_{kₙ})^{⌊xBₙ⌋} → e^{−xv(δ)} > 0`, DLG's condition (2.28) at these scales. (DLG, Theorem 2.3.2,
p. 53, proves (2.28) for a fixed offspring law through the convergence (2.1) of rescaled branching
processes to a continuous-state branching process and a theorem of Slack, proof p. 57; this item
replaces that route by an estimate on `g`.) Route (proved here):

1. *Recurrence.* `s_{k+1} = 1 − g(1 − s_k)`, so `s_k − s_{k+1} = D(s_k)` with
   `D(u) = g(1 − u) − (1 − u)`; by criticality and convexity `D ≥ 0` is nondecreasing, `D > 0` on
   `(0, 1]` as `ν ≠ δ₁`, and `s_k ↓ 0` (PopulationDynamics §1.4).
2. *The generating function at the scale `Bₙ`.* `n D(y/Bₙ) → y^α` for `y > 0`, uniformly on
   compacts. Write `R = (ξ − 1)/Bₙ`, `φ_y(r) = e^{−yr} − 1 + yr` and `u = y/Bₙ`. As `ER = 0`,
   `E e^{−uξ} = e^{−u}(1 + Eφ_y(R))`; with `|E(1 − u)^ξ − E e^{−uξ}| ≤ u²Eξ` and
   `e^{−u} − 1 + u = O(u²)` this gives `nD(y/Bₙ) = e^{−u} nEφ_y(R) + O(nu²)`, and `nu² → 0` as
   `α < 2`. The Doeblin–Gnedenko criterion (InfinitelyDivisibleLawsAndTriangularArrays §5.3) for the
   rows `(ξᵢ − 1)/Bₙ` gives the tail of the steps (Conventions); the truncated second moments at a
   fixed cutoff `c > 0`, `nE[R²; R ≤ c] → ∫_0^c r²π(dr) = c^{2−α}/((2 − α)Γ(−α))`, not `0` (only
   their limit as `c ↓ 0`, the Gaussian part, vanishes); and the truncated means,
   `nE[R; R ≤ 1] → −∫_1^∞ rπ(dr)` as `X₁` is centred. As `R ≥ −1/Bₙ`, work on `[−1, c]`
   eventually: there `φ_y(r)/r²`, extended **by `y²/2` at `0`** (not Lean's quotient `0/0 = 0`), is
   bounded and continuous, and `nr²P(R ∈ dr)` converges weakly to `r²π(dr)`; on `{R > c}`, `φ_y(r) − yr` is
   bounded and continuous, and `nE[R; R > c] = −nE[R; R ≤ c] → ∫_c^∞ rπ(dr)` by centring. So
   `nEφ_y(R) → ∫ φ_y dπ = y^α` (SpectrallyPositiveLevyProcesses §1.4), uniformly on compacts since
   both sides are nondecreasing in `y` and the limit is continuous.
3. *Comparison with `∫ du/D(u)`.* `D` is regularly varying at `0` with index `α`: for small `x` let
   `n` be the first index with `Bₙ ≥ 1/x`; `B_{n−1} < 1/x` and `Bₙ/B_{n−1} → 1` give `xBₙ → 1`,
   and step 2, uniform on compacts, gives `D(λx)/D(x) → λ^α`. Both ratio limits, `Bₙ/B_{n−1} → 1`
   (`L` slowly varying) and `D(s_k)/D(s_{k+1}) → 1` below, take ratios at arguments tending to `1`,
   so they need the uniform convergence theorem (InfinitelyDivisibleLawsAndTriangularArrays §6.1,
   `IsRegularlyVarying.tendstoUniformlyOn`, for the measurable `t ↦ D(1/t)` and `L`). Let
   `G(x) = ∫_x^1 du/D(u)`. As `D` is nondecreasing, `1 ≤ G(s_{k+1}) − G(s_k) ≤ D(s_k)/D(s_{k+1}) → 1`
   (`s_{k+1}/s_k → 1`), so `G(s_k) ∼ k`. With `U(t) = 1/(t²D(1/t))` for `t ≥ 1` and `0` below,
   `G(x) = ∫_0^{1/x} U`, and `U` is regularly varying with index `α − 2 ≥ −1`; Karamata's theorem (InfinitelyDivisibleLawsAndTriangularArrays §6.2, `IsRegularlyVarying.integral`) gives
   `G(x) ∼ x/((α − 1)D(x))` as `x ↓ 0`, so by step 2 `G(y/Bₙ) ∼ (n/Bₙ) y^{1−α}/(α − 1)`. With
   `kₙ ∼ δn/Bₙ` and `G` decreasing, `Bₙ s_{kₙ} → y` with `y^{1−α}/(α − 1) = δ`.

**Checks.**

- `v(δ)` is StableHeightProcess §3.6's `N(sup h > δ)`, the limit of `csbpExponent α δ λ` as
  `λ → ∞` (its Check); at `α = 3/2`, `δ = 2`, `v = 1`.
- `α = 2` at finite variance `σ²` (outside the statement): `D(u) ∼ σ²u²/2`, `Bₙ = σ(n/2)^{1/2}`,
  `nD(y/Bₙ) → y²`, and Kolmogorov's estimate `k s_k → 2/σ²` (KestenStigumAndCriticalBranching §4.1,
  `IsGaltonWatson.tendsto_mul_measure_pos`) gives `Bₙ s_{kₙ} → 1/δ = v(δ)`.
- Negative control for the scale: generations `⌊δBₙ⌋`, the walk's scale, give `Bₙ s_{kₙ} → 0`.

*Needs:* PopulationDynamics §1.2 (`IsGaltonWatson.pgf_eq_iterate`), §1.4; BienaymeGaltonWatsonTrees
§3.3 (`isGaltonWatson_generationSize`); InfinitelyDivisibleLawsAndTriangularArrays §5.3
(`tendstoInDistribution_iff_levyTriplet`), §6.1 (`IsRegularlyVarying.tendstoUniformlyOn`), §6.2
(`IsRegularlyVarying.integral`); SpectrallyPositiveLevyProcesses §1.4; StableLocalLimitTheorems
§1.3; Tau Ceti `pgf`.

### 2.3 Coupled weak records

Define `recordCount w k`, the number of weak record times `1 ≤ j ≤ k` (`w_j = max_{l≤j} w_l`).
Prove `tendstoInMeasure_recordCount`: on a probability space carrying offspring sequences of law
`infinitePi ν` and a path `Y` of law `Q` with `S^{(n)}_{⌊n·⌋}/Bₙ → Y` almost surely in J1,
`(Bₙ/n) recordCount(S^{(n)}, ⌊nt⌋) → L(Y)_t` in probability for every `t`, `L` the local time at the
supremum (StableSupremumLadder §3.2). (DLG, (2.7), p. 47, and its proof, pp. 47–49, at index `p`
with `pγ_p` steps; it uses neither integrality nor monotonicity of `γ_p`: read `p = Bₙ`,
`pγ_p = n`.) Route:

1. *Discrete record law* (DLG, (2.8), p. 47): for `τ₁ = inf{j ≥ 1 | S_j ≥ 0}`,
   `P(τ₁ < ∞, S_{τ₁} = j) = P(ξ − 1 ≥ j)` for `j ≥ 0`, and successive record increments are
   independent with this law. Proved here: by time reversal, the expected number of visits to
   `−y ≤ 0` before `τ₁` is the probability that the walk reaches `−y` at a strict new minimum, `1`
   since the steps down are `−1` and the critical walk reaches every lower level; sum over the
   position before `τ₁`. `Σ_{j≥0} P(ξ − 1 ≥ j) = 1 + E(ξ − 1) = 1` (DLG, (2.12), p. 48).
2. *Large records* (DLG, (2.9)): for `0 < δ < u`, the records before `⌊nt⌋` with increment in
   `(Bₙδ, Bₙu]` converge almost surely in number to the jumps of the supremum of `Y` before `t` with
   size in `(δ, u]` (the running supremum is J1-continuous, SkorokhodSpace §3.1,
   `Cadlag.continuous_runningSup`, its jumps matched through the time changes of SkorokhodSpace
   §1.2, `t` almost surely a continuity time); almost surely no jump has size `δ` or `u`, by the
   terminal-jump law (StableSupremumLadder §4.1, `IsSupExcursionMeasure.lintegral_terminalJump`).
   Its `N*` comes from the Borel witness `L̂` of `exists_isSupLocalTime` (StableSupremumLadder
   §3.2), a Markov local time (`IsSupLocalTime.isSupMarkovLocalTime`), so StableSupremumLadder
   §2.3 (`IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`) applies; a Borel `L` alone would
   not do, as changing it on a null path can break monotonicity. `L̂ = L` almost surely
   (`IsSupLocalTime.ae_eq`), so the statement does not depend on the choice.
3. *Normalization* (DLG, (2.11), p. 48): `(n/Bₙ) κₙ(δ, u) → recordWeight α δ u`, where
   `κₙ(δ, u) = Σ_{Bₙδ<j≤Bₙu} P(ξ − 1 ≥ j)`, a Riemann sum to which the tail of the steps
   (Conventions, uniform on `[δ, u]` by monotonicity) and step 1 apply.
4. *All records against large ones* (DLG, (2.13), p. 48, in record index). Count records by their
   rank `m`: by step 1 their increments are independent with law `P(ξ − 1 ≥ ·)`, and there are
   infinitely many (the centred walk oscillates), so with `l_m` the number of large ones (increment
   in `(Bₙδ, Bₙu]`) among the first `m`, `M_m = l_m − κₙm` is a martingale in `m`,
   `κₙ = κₙ(δ, u)`. Doob's `L²` inequality up to the **deterministic** rank `m_n = ⌈An/Bₙ⌉ + 1`
   gives `E max_{m ≤ m_n} ((Bₙ/n)(m − l_m/κₙ))² ≤ 4m_n(Bₙ/n)²/κₙ ≤ 8(A + 1)/((n/Bₙ)κₙ)`, which
   tends to `8(A + 1)/recordWeight α δ u` (step 3). The maximum covers the random rank
   `m = recordCount(S, ⌊nt⌋)` on `{m ≤ m_n}`, although `m` depends on the increments (waiting
   times depend on sizes, so no conditioning on `m` is used). On `{m > m_n}` the large count by
   `⌊nt⌋` is at least `l_{m_n}`, of mean `κₙm_n` but variance of the same order, not `o(1)`. So
   bound `P(m > m_n)` at **one fixed band** `(δ₀, u₀]`, of weight `w₀ > 0`: Chebyshev gives
   `P(l_{m_n} < κₙm_n/2) ≤ 4/(m_nκₙ)`, and the fixed-band count by `⌊nt⌋` exceeds
   `κₙm_n/2 ≈ Aw₀/2` with probability small for large `A` by step 2 (finitely many jumps before `t`).
5. *Limit* (DLG, (2.10), (2.14)–(2.17)): StableSupremumLadder §4.2
   (`IsSupLocalTime.tendsto_recordJumpCount`) sends the normalized jump counts to `L_t` as `δ ↓ 0`.
   The cutoffs go in this order: the fixed band of step 4 first, then `A` large (uniformly in
   `δ`), **then** `δ ↓ 0` in Doob's bound `8(A + 1)/recordWeight α δ u`.

**Checks.**

- DLG's (2.8) for the geometric law `P(ξ = k) = 2^{−k−1}`: `P(ξ − 1 ≥ j) = 2^{−j−1}`, of total mass `1`
  and mean `1`.
- Negative control for the direction of time: for the offspring sequence `2, 1, 0`
  (`S = 0, 1, 1, 0`) the walk has the weak records `1, 2` before time `3`, while `H_3 = 1`: the
  height counts the records of the walk reversed at `3`, `0, −1, −1, 0`, which has one (DLG,
  p. 47). The two counts have the same law, not the same value.

*Needs:* §2.1; StableSupremumLadder §2.3 (`IsSupExcursionMeasure`,
`IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`), §3.2 (`IsSupLocalTime`,
`exists_isSupLocalTime`, `IsSupLocalTime.ae_eq`, `IsSupLocalTime.isSupMarkovLocalTime`), §4.1
(`IsSupExcursionMeasure.lintegral_terminalJump`), §4.2 (`recordWeight`,
`IsSupLocalTime.tendsto_recordJumpCount`); InfinitelyDivisibleLawsAndTriangularArrays §5.3;
SkorokhodSpace §1.2 (`Cadlag.tendsto_iff_exists_orderIso`), §3.1 (`Cadlag.continuous_runningSup`);
Mathlib `TendstoInMeasure`.

### 2.4 The forest invariance principle

Prove `tendsto_forest_walk_height_contour`: for every `IsHeightProcess Q H`, under
`Measure.infinitePi (fun _ ↦ ν)`,

`(S_{⌊nt⌋}/Bₙ, (Bₙ/n) H_{⌊nt⌋}, (Bₙ/n) C_{2nt})_{t ≥ 0} → (X_t, H_t, H_t)_{t ≥ 0}`

in distribution in `D(ℝ≥0, ℝ³)` (`Cadlag (ℝ × ℝ × ℝ)`), with `C` the padded contour of §2.1. The
height is not a continuous functional of the walk in the Skorokhod topology; its tightness is the
content of the theorem. (DLG, Theorems 2.2.1, 2.3.1, 2.4.1 and Corollary 2.5.1, indexed by the space
scale `p` with time scale `pγ_p`; D03, (H), p. 1005, (10), p. 1006, and Lemma 4.4, p. 1019, for an
increasing norming.) Route:

1. *The walk.* SkorokhodSpace §4.5 (`tendstoInDistribution_stepPath_of_domainOfAttraction`, with
   `a = B`, `b = 0`) and SkorokhodSpace §4.4 give `S_{⌊n·⌋}/Bₙ → X` in `D`.
2. *The height at fixed times, on one space* (DLG, Theorem 2.2.1 and its proof, pp. 46–49). By
   Skorokhod's representation (SkorokhodSpace §2.2) the step paths `xₙ` converge almost surely to
   `Y`; each determines its offspring sequence measurably (`ξᵢ = 1 + Bₙ(xₙ((i + 1)/n) − xₙ(i/n))`,
   evaluations being Borel), of law `infinitePi ν` as §2.3 asks. Fix `t`, almost surely not a jump
   time of `Y`, `m = ⌊nt⌋`, `tₙ = m/n`, and let `zₙ → Z` be the walks of an independent copy of the
   **whole coupled sequence** (on the product space; separately sampled continuations need not
   converge almost surely). The walk reversed at `m` and continued by the copy has step path
   `Y'ₙ = Cadlag.concat tₙ rₙ (xₙ(tₙ) + zₙ)`, and its weak records before `m` number `H_m` (DLG,
   p. 47); put `Y' = Cadlag.concat t (reverseAt t Y) (Y_t + Z)`.
   - *Index.* `reverseAt` uses left limits: `reverseAt tₙ xₙ` at `s` is `(S_m − S_{m−⌊ns⌋−1})/Bₙ`,
     one index ahead of the reversed walk. So `rₙ` is `reverseAt tₙ xₙ` composed with the clock
     `(s − 1/n)⁺`, up to `|S_m − S_{m−1}|/Bₙ → 0` on `[0, 1/n)`: a delay by `1/n`, which changes no
     J1 limit continuous at `0` (SkorokhodSpace §3.3, `Cadlag.continuousWithinAt_comp`).
   - *Continuity at the moving time* (proved here). As `Y` is continuous at `t`, the time changes
     `λₙ` of `xₙ → Y` (SkorokhodSpace §1.2, `Cadlag.tendsto_iff_exists_orderIso`) can be taken with
     `λₙ(t) = tₙ` (as in SkorokhodSpace §1.5's route). Then `νₙ(s) = tₙ − λₙ(t − s)` on `[0, t]`,
     `s − t + tₙ` after, is a time change tending to the identity; as it commutes with left limits,
     `reverseAt tₙ xₙ ∘ νₙ` is within `2 sup_{u≤t} |xₙ(λₙu) − Y(u)|` of `reverseAt t Y`, and
     `Y'ₙ ∘ νₙ` is a concatenation at the **fixed** time `t`. `reverseAt t Y` is continuous at `0`
     and `t` (`Y_0 = 0`), so the Index and `Cadlag.continuousAt_concat` (SkorokhodSpace §1.5) give
     `Y'ₙ → Y'` almost surely.
   - *Law.* `reverseAt t Y` has the law of `Y` stopped at `t` (StableSupremumLadder §1.1,
     `map_reverseAt`), so `Y'` has law `Q` by the Markov property at the fixed time `t`
     (LevyProcesses §5.1, `IsLevyProcessInLaw.strongMarkov`, with `Cadlag.concat_stop_shift`).
   - *Limit.* §2.3 gives `(Bₙ/n) H_{⌊nt⌋} → L(Y')_t` in probability. With `G` a Borel prefix
     functional of `L` at `t` (StableSupremumLadder §3.2, `IsSupLocalTime.exists_measurable_stop`),
     `L(Y')_t = G(Cadlag.stop t Y') = G(reverseAt t Y)` almost surely, as `Y'` stopped at `t` is
     `reverseAt t Y`; and `G(reverseAt t Y) = H_t(Y)` almost surely (StableHeightProcess §1.2,
     `tendstoInMeasure_heightApprox` with this `G`): the height process of the limit walk itself
     (not `L(reverseAt t Y)_t`: frozen paths are `Q`-null).
3. *Tightness of the height* (DLG, proof of Theorem 2.3.1, pp. 53–57; its lemmas are stated here
   and proved from the walk and the forest). Write `Hⁿ_t = (Bₙ/n)H_{⌊nt⌋}`. By SkorokhodSpace §2.5,
   with (i) replaced by tightness at the times of step 2, it suffices that for `T, δ > 0`,
   `lim_m limsup_n P(Ω_{m,n}) = 0`, where on `Ω_{m,n}` some `t ∈ I_i = [(i − 1)2^{−m}T, i2^{−m}T]`,
   `i ≤ 2^m`, has `|Hⁿ_t − Hⁿ_{(i−1)2^{−m}T}| > δ` (off it, `w'(Hⁿ, 2^{−m}T, T) ≤ 2δ`). The
   dyadic increments are handled by step 2 and the continuity of `H` (StableHeightProcess §1.6);
   for the rest (DLG, (2.30)–(2.32)):
   - (a) *Upward steps are at most one generation:* `H_{k+1} ≤ H_k + 1`, as each `j < k` counted by
     `H_{k+1}` is counted by `H_k`. Let `τ_0 = 0` and
     `τ_{j+1} = inf{t ≥ τ_j | Hⁿ_t > inf_{[τ_j, t]} Hⁿ + δ/5}`. If `Hⁿ` exceeds its value at the
     start of `I_i` by `4δ/5`, or falls `4δ/5` below its value at the end, it rises by `4δ/5`
     above an earlier value inside `I_i`; once `Bₙ/n < δ/5`, this puts two consecutive times
     `τ_j, τ_{j+1}` in `I_i`. So the rest of `Ω_{m,n}` lies in
     `{∃ j, τ_j < T, τ_{j+1} − τ_j < 2^{−m}T}`.
   - (b) *Regeneration* (DLG, Lemma 2.3.5). For a stopping time `σ` of the walk,
     `(H_{σ+k} − min_{σ≤i≤σ+k} H_i)_{k≥0}` is independent of the walk up to `σ` and has the law of
     `(H_k)_k`: the minimum counts the `j < σ` with `S_j = min_{[j,σ+k]} S`, so the difference is the
     height process of the walk restarted at `σ`. The `nτ_j` are stopping times, so
     `F(x) = sup_j P(τ_j < T, τ_{j+1} − τ_j < x) ≤ P(τ_1 < x)`.
   - (c) *A union bound* (DLG, Lemma 2.3.3). For every integer `L ≥ 1`,
     `P(∃ j, τ_j < T, τ_{j+1} − τ_j < x) ≤ LF(x) + Le^T ∫_0^∞ e^{−Ly}F(y) dy`: bound the `j < L`
     one by one, and `P(τ_L < T) ≤ e^T E[1{τ_L < T} e^{−Σ_{j<L}(τ_{j+1} − τ_j)}]` by Hölder's
     inequality and `E[1{τ_j < T} e^{−L(τ_{j+1} − τ_j)}] ≤ ∫_0^∞ Le^{−Ly}F(y) dy`.
   - (d) *The first time* (DLG, Lemma 2.3.4).
     `P(τ_1 ≤ x) ≤ P(sup_{s ≤ Tⁿ_η} Hⁿ_s > δ/5) + P(Tⁿ_η ≤ x)`, `Tⁿ_η` the rescaled **hit** of
     `−p`, `p = ⌊ηBₙ⌋` (not the strict passage below `−p`, which is the hit of `−(p + 1)`, after
     `p + 1` trees). By then the forest has explored exactly `p` independent trees and the next
     root has height `0` (BienaymeGaltonWatsonTrees §§3.3–3.4), so the first term is
     `1 − (1 − s_k)^p`, `k = ⌊δn/(5Bₙ)⌋ + 1`, which tends to `1 − e^{−ηv(δ/5)}` by §2.2 and vanishes
     as `η ↓ 0`. The second is `P(−Iⁿ_x ≥ p/Bₙ)`, `Iⁿ` the running infimum of the rescaled walk; by
     step 1 and the portmanteau theorem its `limsup_n` is at most `P(−I_x ≥ η)`, which vanishes as
     `x ↓ 0`. So `lim_{x↓0} limsup_n F(x) = 0`, and (c) with `x ↓ 0`, then `L → ∞`,
     concludes.
4. *The contour* (DLG, Theorem 2.4.1): `sup_{[K_k, K_{k+1}]} |C − H_k| ≤ |H_{k+1} − H_k| + 1` and
   `|f(t) − t/2| ≤ max H/2 + 1` for the inverse clock `f` (DLG, (2.34)–(2.35)).
5. *Joint law* (DLG, Corollary 2.5.1). Componentwise tightness is not enough, as J1 on
   `D(ℝ≥0, ℝ³)` is finer than on `D(ℝ)³`. Step 3 bounds the ordinary oscillation of `Hⁿ`, so `Hⁿ`
   and, by step 4, `Cⁿ` are C-tight. On a Skorokhod representation of a limit point, `Hⁿ` and `Cⁿ`
   converge locally uniformly, their limits being continuous (SkorokhodSpace §1.2), hence also
   after composition with the walk's time changes `λₙ` (`Cadlag.tendsto_iff_exists_orderIso`), so
   the triple converges under one common time change. The same argument gives the pairs (walk,
   height) of §§3.2 and 3.5 in `Cadlag (ℝ × ℝ)`. At a limit point `(X, H*, H**)`, on the
   representation of step 2,
   `H*_t = H_t(X)` at each fixed `t`, so `H* = H(X)` by continuity, and `C − H → 0` (proof of
   Theorem 2.4.1) gives `H** = H*`.
6. *Indices.* DLG index by a space scale `p` with time scale `pγ_p`, `γ_p` nondecreasing integers
   (Theorem 2.1.1, p. 46, and (2.2)). Steps 1–5 run at index `n` with the norming `Bₙ` directly:
   §§2.2–2.3 hold for every positive norming with `Sₙ/Bₙ → X₁`, and steps 2–4 use neither
   integrality nor monotonicity.

**Checks.**

- `α = 2` at finite variance `σ²` (outside the statement): `Bₙ = σ(n/2)^{1/2}`, `Sₙ/Bₙ → N(0, 2)`,
  and `(Bₙ/n)H → √2(B − I^B) = X − I`, ContinuumRandomTrees §5.3's limit `(2/σ)(B − I^B)` of `H/√n`
  times `σ/√2`.
- With the clock `nt` in place of `2nt` the contour's limit would be `H_{t/2}` (DLG, (2.36)).

*Needs:* §§2.1–2.3; StableSupremumLadder §1.1 (`reverseAt`, `map_reverseAt`), §3.2
(`IsSupLocalTime.exists_measurable_stop`); StableHeightProcess §1.2
(`tendstoInMeasure_heightApprox`), §1.6 (`IsHeightProcess`); ContinuumRandomTrees §5.3
(`walkHeight`); SkorokhodSpace §1.2 (`Cadlag.tendsto_iff_exists_orderIso`), §1.5 (`Cadlag.concat`,
`Cadlag.concat_stop_shift`, `Cadlag.continuousAt_concat`), §2.2, §2.5, §3.3
(`Cadlag.continuousWithinAt_comp`), §4.4 (`existsUnique_levyLaw`), §4.5
(`tendstoInDistribution_stepPath_of_domainOfAttraction`); LevyProcesses §5.1
(`IsLevyProcessInLaw.strongMarkov`, at a fixed time); SpectrallyPositiveLevyProcesses §1.4;
BienaymeGaltonWatsonTrees §3.3 (`isGaltonWatson_generationSize`), §3.4 (`bgwLaw_degrees_eq`).

### Examples

- Geometric offspring of parameter `½` (`σ² = 2`, `Bₙ = √n`, outside the statement): the forest's
  height and contour divided by `√n` converge to `√2(B − I^B)`, and `Bₙ s_{kₙ} → 1/δ`.

### Dependencies

Layer 2 uses StableSupremumLadder §§1.1, 2.3, 3.2, 4.1, 4.2, StableHeightProcess §§1.2, 1.6 (and
§3.6 in a Check), SkorokhodSpace §§1.2, 1.5, 2.2, 2.5, 3.1, 3.3, 4.4, 4.5, LevyProcesses §5.1,
SpectrallyPositiveLevyProcesses §1.4, StableLocalLimitTheorems §1.3,
InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 6.1, 6.2, PopulationDynamics §§1.2, 1.4,
BienaymeGaltonWatsonTrees §§1.1, 2.1–2.3, 3.3–3.4 and ContinuumRandomTrees §5.3 (and
KestenStigumAndCriticalBranching §4.1 in a Check). Inside it, §2.4 uses §§2.1–2.3.

## Layer 3: conditioning on the size

Notation: `ζ_j` is the first time the forest walk hits `−j`; `φ_r(j) = P(ζ_j = r)` (`forestHit`) and
`φ*_r(j) = P(ζ_j ≥ r)` (`forestSurvival`). The first tree is `|T| = ζ₁` (BienaymeGaltonWatsonTrees
§3.4, `bgwLaw_degrees_eq`), and by the hitting-time identity (BienaymeGaltonWatsonTrees §3.5,
`natCast_mul_bgwForestLaw`) `r φ_r(j) = j P(S_r = −j)`.

### 3.1 Size asymptotics and forest survival

Prove:

- `tendsto_forestHit_one`: along `n = d i + 1`, `n Bₙ P(|T| = n) → d p₁(0)`; and
  `Bₙ P(|T| ≥ n) → α p₁(0)` along all `n`, with no factor `d` (K, Lemma 1, p. 544, for `d = 1`);
- `tendsto_forestSurvival_uniform`: `φ*_n(j) − ∫_1^∞ q_s(j/Bₙ) ds → 0` uniformly over
  `1 ≤ j ≤ A Bₙ` (K, Lemma 3 (ii), p. 550, proof pp. 555–557, for `d = 1`).

StableLocalLimitTheorems states the first limit only in prose (StableLocalLimitTheorems §§4.2–4.3,
`k = 1`, with `g(0) = p₁(0)` here) and not the second; §§3.2 and 3.4 cite both by name. Route:

1. *The point asymptotic.* `n P(|T| = n) = P(Sₙ = −1)`, and StableLocalLimitTheorems §2.1
   (`localLimit_stable_lattice` on the coset `−1 + dℤ`) gives `(Bₙ/d) P(Sₙ = −1) → g(0)` along
   `n ≡ 1 (mod d)`, and `g = charFunDensity (Q.map (coord 1)) = stablePDFReal α 1 s_α m_α = p₁`, the density of the
   limit law (not of the offspring law `ν`), by
   StableLocalLimitTheorems §1.2 and SpectrallyPositiveLevyProcesses §1.4
   (`isStableSpectrallyPositive_iff`, `IsStableSpectrallyPositive.map_eq_withDensity`); positivity
   is BienaymeGaltonWatsonTrees §4.2 (`bgwLaw_vertexCount_ne_zero`).
2. *The one-tree tail, summed separately.* `P(|T| = k) = (d p₁(0) + o(1))/(k B_k)` on the class
   `k ≡ 1 (mod d)` and `0` off it. `Bₙ Σ_{k≥n, k≡1 (mod d)} 1/(kB_k)` is a Riemann sum, at spacing
   `d/n`, for `d^{−1}∫_1^∞ s^{−1−1/α} ds = α/d`: its terms `(n/k)(Bₙ/B_k)` tend to `s^{−1−1/α}` at
   `k ∼ ns`, and Potter's bound (StableLocalLimitTheorems §1.4, `potter_bound`, for `B` of index
   `1/α`, `ε < 1/α`) dominates them by `C s^{−1−1/α+ε}`, so dominated convergence applies. This is
   the tail half of Karamata's theorem, index `−1 − 1/α < −1`, which
   InfinitelyDivisibleLawsAndTriangularArrays §6.2 does not cover. So `Bₙ P(|T| ≥ n) → α p₁(0)`.
3. *The uniform forest tail.* `φ*_n(j) = Σ_{k≥n} φ_k(j)`. `φ_k(j)` vanishes unless `k ≡ j (mod d)`,
   and there `k φ_k(j) = d q₁(j/B_k) + o(j/B_k)` uniformly in `j ≥ 1` (StableLocalLimitTheorems
   §4.2, `localLimit_firstHit`, error `ε j`). The errors sum to `o(j/Bₙ)`, which is `o(1)` uniformly
   over `j ≤ ABₙ` by step 2; an additive `o(1/k)` would not be summable. In the main terms `d`
   cancels against the density `1/d` of the `k ≡ j`, and the sum is a Riemann sum for
   `∫_1^∞ q_s(j/Bₙ) ds` (`k = ns`, `q₁(j s^{−1/α}/Bₙ) = s q_s(j/Bₙ)`), dominated through Potter's
   bounds, as in K, pp. 555–557.

**Checks.**

- `α = 2` at finite variance (outside the statement): `n^{3/2}P(|T| = n) → d/(σ√(2π))`,
  BienaymeGaltonWatsonTrees §4.5. `α p₁(0) = 1/Γ(1 − 1/α) = N(ζ > 1)`: `0.37328` at `α = 3/2`.
- Negative control for `d`: for the law of span `2` of Layer 3, Examples, at `α = 3/2`,
  `n Bₙ P(|T| = n) → 0.4977` along odd `n`, while `Bₙ P(|T| ≥ n) → 0.3733`; a factor `d` in the tail
  would give `0.7466`.
- Negative control for step 2: at `j = 1` the uniform statement says only
  `φ*_n(1) = ∫_1^∞ q_s(1/Bₙ) ds + o(1)`, both of order `1/Bₙ`; the tail limit is summed from step 1.

*Needs:* StableLocalLimitTheorems §1.1 (`HasMaximalSpan`), §1.2 (`exists_eq_stableMeasure`), §1.3
(`exists_isSlowlyVarying_norming`), §1.4 (`potter_bound`), §2.1 (`localLimit_stable_lattice`), §4.2
(`localLimit_firstHit`), §4.3; SpectrallyPositiveLevyProcesses §1.4 (`stableDensity`,
`stableDensity_one_zero`, `isStableSpectrallyPositive_iff`, `IsStableSpectrallyPositive.map_eq_withDensity`),
§5.3 (`firstPassageDensity`); BienaymeGaltonWatsonTrees §§3.4, 3.5, 4.2, 4.5.

### 3.2 The tree with at least `n` vertices

Prove `tendsto_cond_forestSurvival`: under `P(· | ζ₁ ≥ n)`, `(S_{⌊nt⌋}/Bₙ, (Bₙ/n) H_{⌊nt⌋})_{t ≤ 1}`
(`walkHeightPath`, stopped at `1`) converges in distribution to `(X_t, h_t)_{t ≤ 1}` under
`N(· | ζ > 1)` (`pairPath`). (DLG, remark after Proposition 2.5.2, p. 62, which leaves it to the
reader; K, Theorem 2, p. 549.) Route (proved here, after DLG's proof of Proposition 2.5.2,
pp. 61–62):

1. *The support of `d(−I)`* (DLG, p. 62, recalls it). Almost surely `supp d(−I) = {X = I}`,
   which is `{H = 0}` (StableHeightProcess §1.9). `I` is continuous (SpectrallyPositiveLevyProcesses
   §3.1) and decreases on `[s, t]` only if `X − I` vanishes there (SpectrallyPositiveLevyProcesses
   §3.3, `IsSpectrallyPositive.runningInf_isLocalTime`), so it is constant on every open interval
   without zeros. Conversely (proved here), for rational `r ≥ 0` let `D_r = inf{t ≥ r | X_t < I_r}`,
   after which `I` decreases at once. Given the path up to `r`, `restart r X` has law `Q`
   (LevyProcesses §5.1), and a zero of `X − I` in `(r, D_r)` would be a hit of the independent level
   `−(X_r − I_r)` before the strict passage below it, a jump of the first-passage subordinator at
   that level, of probability `0` (SpectrallyPositiveLevyProcesses §2.2,
   `IsSpectrallyPositive.isLevyProcess_firstPassageBelow`; at level `0`, `T_0 = 0`, §2.4 there).
   So a zero `t > 0` has `D_r ∈ [r, t]` for rational `r < t`; and `t = 0` is `T_0 = 0`.
2. *Selection on one space.* By Skorokhod's representation (SkorokhodSpace §2.2) and §2.4,
   `(S_{⌊n·⌋}/Bₙ, Hⁿ) → (Y, H(Y))` almost surely, `Hⁿ_t = (Bₙ/n)H_{⌊nt⌋}`, and as `H(Y)`, `I(Y)`
   are continuous, `Hⁿ → H` and the running infima `Iⁿ` of the rescaled walk tend to `I` uniformly
   on compacts. Vertex `k` is a root iff `H_k = 0`; `Iⁿ` is constant on each tree and drops at its
   root. Let `(G, D)` be the first excursion interval of `Y − I` longer than `1` (none has length
   exactly `1`: `ζ` has a density, SpectrallyPositiveLevyProcesses §5.1). Fix a path and `K > D`.
   - *One tree covers the middle.* For `[a, b] ⊂ (G, D)`, `min_{[a,b]} H > 0`, so for large `n` no
     root lies in `n[a, b]`, and one tree `[g_n, d_n)` covers it; with `b − a > 1`, `d_n − g_n ≥ n`.
   - *Pinned ends.* `G` and `D` are zeros, hence in the support (step 1), and `I` is constant on
     `[G, D]`, so `I_s > I_G` for `s < G` and `I_s < I_D` for `s > D`. Hence for rational `s < G`,
     `Iⁿ_s > Iⁿ_a`, that is `ns < g_n`, for large `n`; with `g_n ≤ na`, `g_n/n → G`. Likewise
     `d_n/n → D`.
   - *First qualifying tree.* If along a subsequence an earlier tree, inside `[0, K]`, had `≥ n`
     vertices, a limit point of its rescaled interval would be an interval of length `≥ 1` in
     `[0, G]` on which `I` is constant, hence (step 1) inside an excursion before `G` of length
     `≥ 1`, which the choice of `G` and the density of `ζ` exclude.

   So the first tree with at least `n` vertices, of law `P(T ∈ · | |T| ≥ n)` (BienaymeGaltonWatsonTrees
   §3.4), has walk and height converging on `[0, 1]` to the excursion `e` on `(G, D)` with its
   height `h(e)` (StableHeightProcess §2.2), of law `N(· | ζ > 1)` (SpectrallyPositiveLevyProcesses
   §4.2). Use the **recentered** shift `S_{g_n+⌊nt⌋} − S_{g_n}` (the uncentered one starts at
   `I_G`, not `0`). Shifting at the moving time `g_n/n → G` is SkorokhodSpace §3.3
   (`Cadlag.continuousWithinAt_comp`, second case, with the continuous strictly increasing clocks
   `t ↦ g_n/n + t → G + t`), as `Y` does not jump at `G` (`IsExcursionMeasure.ae_apply_zero`,
   SpectrallyPositiveLevyProcesses §4.3); it also gives the recentring `S_{g_n}/Bₙ → Y_G` at `t = 0`.
   Stopping at the fixed time `1` is SkorokhodSpace §1.5, as `e` almost surely does not jump at age
   `1`. The latter is the Markov property under `N` at an earlier age
   `t₀ ∈ (0, 1)` (SpectrallyPositiveLevyProcesses §4.4, `IsExcursionMeasure.lintegral_stop_mul_shift`):
   after `t₀` the path is `killedFrom` a path of law `Q`, which does not jump at the fixed time
   `1 − t₀`; the lifetime density says nothing about jumps. A continuous limiting height alone would not prevent two discrete trees from
   merging at a zero.

**Checks.**

- `P(ζ₁ = n) = o(P(ζ₁ ≥ n))` by §3.1, so conditioning on `ζ₁ > n` gives the same limit. The limit is
  not `N^{(1)}`: under `N(· | ζ > 1)`, `P(ζ > 2) = 2^{−1/α}`, `0.630` at `α = 3/2`.
- Negative control for step 1: `x(s) = −s` on `[0, 1]`, `−1` on `[1, 2]`, then `1 − s`, has
  `{x = I} = [0, ∞)` while `I` is flat on `[1, 2]`: the inclusion of the zeros in the support is a
  property of the stable law, not of paths.

*Needs:* §2.4, §3.1; StableHeightProcess §1.9 (`IsHeightProcess.ae_eq_zero_iff`), §2.1, §2.2
(`IsHeightProcess.ae_eq_excursionHeight`); SpectrallyPositiveLevyProcesses §2.2
(`IsSpectrallyPositive.isLevyProcess_firstPassageBelow`), §2.4 (`IsSpectrallyPositive.regular`),
§3.1 (`IsSpectrallyPositive.ae_continuous_runningInf`), §3.3
(`IsSpectrallyPositive.runningInf_isLocalTime`), §4.2, §4.3 (`IsExcursionMeasure.ae_apply_zero`),
§4.4 (`IsExcursionMeasure.lintegral_stop_mul_shift`), §5.1; LevyProcesses §5.1;
BienaymeGaltonWatsonTrees §3.4; SkorokhodSpace §1.5 (`Cadlag.stop`, `Cadlag.continuousAt_concat`),
§2.2, §3.3 (`Cadlag.comp`, `Cadlag.continuousWithinAt_comp`); Mathlib `ProbabilityTheory.cond`.

### 3.3 Absolute continuity of the excursion on prefixes

Define `prefixWeight α a x = Γ_a(x) = α q_{1−a}(x) / ∫_{1−a}^∞ q_s(x) ds`. Prove
`lintegral_stop_prefixWeight`: for `0 < a < 1` and measurable `G ≥ 0` on `Cadlag (ℝ × ℝ)`,

`∫ G((X, H^exc) stopped at a) dN^{(1)} = ∫ G((X, h) stopped at a) Γ_a(X_a) dN(· | ζ > 1)`.

(K, Proposition 6, pp. 548–549, with the factor `α` printed in both the published and the arXiv
versions.) SpectrallyPositiveLevyProcesses §5.3 states the identity for functionals of `X` alone,
with this weight in prose; `prefixWeight` is its Lean spelling, and this item adds the height. It
takes none of the discrete hypotheses. Route (proved here):

1. *The height as a prefix functional.* Fix `0 < s ≤ a`. `IsExcursionHeight N h` gives
   `heightApprox ε ω s → h ω s` in measure for `N(· ; ζ > s)`, a finite measure
   (SpectrallyPositiveLevyProcesses §5.1, `IsExcursionMeasure.measure_lt_lifetime`), so along a
   sequence `ε_k` the convergence holds `N`-almost everywhere on `{ζ > s}`. `heightApprox ε ω s`
   is a Borel function of `ω` stopped at `s` (StableHeightProcess §1.1, `heightApprox_stop`), so
   `G_s = limsup_k heightApprox ε_k · s` is Borel and `h ω s = G_s(Cadlag.stop s ω)` `N`-almost
   everywhere on `{ζ > s}`. The event that `heightApprox ε_k · s` has a finite limit (not the event
   that the limit is `h ω s`) is a set of paths stopped at `s`, and on those
   `N^{(1)}` has a density against `N(· ; ζ > s)` (SpectrallyPositiveLevyProcesses §5.3,
   `IsNormalizedExcursionLaw.lintegral_stop`); so the convergence holds `N^{(1)}`-almost surely,
   and `IsExcursionHeight e hexc` gives `H^exc_s = G_s(Cadlag.stop s ω)` `N^{(1)}`-almost surely.
   Over rational `s ≤ a` and `s = a`, and by continuity, `(h_s)_{s ≤ a}` under `N(· ; ζ > a)` and
   `(H^exc_s)_{s ≤ a}` under `N^{(1)}` are the same Borel function of `X` stopped at `a`.
2. *Transfer.* So SpectrallyPositiveLevyProcesses §5.3 applies, with
   `N(· | ζ > 1) = Γ(1 − 1/α) N(· ; ζ > 1)`, the Markov property under `N`
   (SpectrallyPositiveLevyProcesses §4.4) and Kendall's identity (SpectrallyPositiveLevyProcesses
   §2.3): `N(F; ζ > 1) = N(F ∫_{1−a}^∞ q_s(X_a) ds; ζ > a)` (K, (8)–(11)).

**Checks.**

- `G = 1`: `N(Γ_a(X_a) | ζ > 1) = Γ(1 − 1/α) α p₁(0) = 1`; without the factor `α` the total mass
  would be `1/α`, `2/3` at `α = 3/2`.
- Scaling: `q_1(x c^{−1/α}) = c q_c(x)` and `∫_1^∞ q_s(x c^{−1/α}) ds = ∫_c^∞ q_u(x) du`; with
  `c = 1 − a` this is how the discrete ratio of §3.4 becomes `Γ_a`.

*Needs:* StableHeightProcess §1.1 (`heightApprox`, `heightApprox_stop`), §2.1
(`IsExcursionHeight`), §2.3; SpectrallyPositiveLevyProcesses §2.3, §4.4, §5.1
(`IsExcursionMeasure.measure_lt_lifetime`), §5.3 (`firstPassageDensity`,
`IsNormalizedExcursionLaw.lintegral_stop`).

### 3.4 The periodic prefix estimate

Define `prefixRatio ν n m j = R_n(m, j) = (φ_{n−m}(j)/φ_n(1)) / (φ*_{n−m}(j)/φ*_n(1))`. By the Markov
property at time `m` (K, Lemma 2, p. 545), for `0 ≤ m < n` with `P(ζ₁ = n) > 0` and nonnegative `f`,
`E[f(S₀, …, S_m) | ζ₁ = n] = E[f(S₀, …, S_m) R_n(m, S_m + 1) | ζ₁ ≥ n]`. After `m` vertices,
`j = S_m + 1` roots are pending and the remaining forest has size `n − m`, which has positive
probability only if `n − m ≡ j (mod d)`; call such `(m, j)` **accessible**. Prove
`tendsto_prefixRatio`: for `0 < a < 1` and `A ≥ 1`, along `n = d i + 1`, with `m = ⌊an⌋`,
`R_n(m, j) − Γ_a(j/Bₙ) → 0` uniformly over the accessible `j` with `Bₙ/A ≤ j ≤ A Bₙ`.

(K, (12) and (15), pp. 550–551, for `d = 1`.) Route (proved here, after K): by
StableLocalLimitTheorems §4.2 on the right coset, `(n − m) φ_{n−m}(j) = d q₁(j/B_{n−m}) + o(1)`
uniformly over accessible `j` in the window; by §3.1, `n Bₙ φ_n(1) → d p₁(0)`,
`Bₙ φ*_n(1) → α p₁(0)` and `φ*_{n−m}(j) = ∫_1^∞ q_s(j/B_{n−m}) ds + o(1)`. These errors are additive;
on the window the tail integral is bounded below and `q₁` and it are bounded (K, (13)–(15)), so they
can be divided. The factor `d` appears in the two point probabilities and in neither tail, so it
cancels; with `B_{n−m}/Bₙ → (1 − a)^{1/α}` and the scaling Check of §3.3, the limit is `Γ_a(j/Bₙ)`,
uniformly by continuity. For admissible `n` every prefix is accessible (`S_m ∈ −m + dℤ` gives
`j ≡ 1 − m ≡ n − m`), but admissibility of `n` alone does not give the estimate, which concerns the
forest of `j` trees and its own coset condition, uniformly in `j`.

**Checks.**

- Negative control: off the coset `R_n(m, j) = 0 < Γ_a`; the aperiodic estimate without `d` would
  give `Γ_a/d` on the coset. With `f = 1`, `E[R_n(m, S_m + 1) | ζ₁ ≥ n] = 1`, as `G = 1` in §3.3.
- Below the window, for accessible `1 ≤ j = o(Bₙ)` and `r = n − m`, `φ_r(j) ∼ d j p₁(0)/(rB_r)` and
  `φ*_r(j) ∼ α j p₁(0)/B_r`, so `R_n(m, j) → 1/(1 − a)`, which is also `Γ_a(0+)`; `2` at `a = ½`. The
  window is there for the additive errors, not because the weight blows up.

*Needs:* §3.1, §3.3; StableLocalLimitTheorems §1.3, §4.2; BienaymeGaltonWatsonTrees §3.5.

### 3.5 The exact size on prefixes

Prove `tendsto_cond_forestHit_stop`: for `0 < a < 1`, along `n = d i + 1`, under `P(· | ζ₁ = n)`,
`(S_{⌊nt⌋}/Bₙ, (Bₙ/n) H_{⌊nt⌋})_{t ≤ a}` converges in distribution to `(X^exc_t, H^exc_t)_{t ≤ a}`
under `N^{(1)}`. (K, Lemma 4, p. 550, proof pp. 550–553, for the height alone and `d = 1`; this item
keeps the walk, which K's proof carries along.) Route:

1. *Truncated convergence.* Apply §3.4's identity to a bounded continuous `F` of the pair on
   `[0, a]` times the indicator of `S_m + 1 ∈ [Bₙ/A, A Bₙ]` (the height on `[0, a]` is a function of
   the walk up to `m`, BienaymeGaltonWatsonTrees §2.2); replace `R_n` by `Γ_a(S_m/Bₙ)` (§3.4; K,
   (16)); by §3.2 and §3.3 the limit is `N^{(1)}(F; X_a ∈ [1/A, A])` (K, (17)).
2. *Enlarging the window.* With `F = 1`, the exact-size probability of the window tends to
   `N^{(1)}(X_a ∈ [1/A, A]) → 1` as `A → ∞`, since `X^exc_a > 0` (SpectrallyPositiveLevyProcesses
   §5.4); step 1 for general `F` concludes (K, after (17)).

**Checks.**

- As `a ↑ 1` the limit at `a` tends to `X^exc_1 = 0`; the statement is for fixed `a < 1`, and §4.2
  reaches the endpoint. Step 2 removes the window of step 1 without presupposing convergence.

*Needs:* §§3.2–3.4; StableHeightProcess §2.3; SpectrallyPositiveLevyProcesses §5.4;
BienaymeGaltonWatsonTrees §2.2.

### Examples

- For `d = 1`, §3.4 is K, (12), and §3.5 is K, Lemma 4. A stable law of span `2`:
  `ν{2k} = k^{−1−α}/(2Z(α))` for `k ≥ 1`, `ν{0} = 1 − Z(1 + α)/(2Z(α))`, `Z` Riemann's zeta
  function; its mean is `Σ_k k^{−α}/Z(α) = 1` and its tail regularly varying of
  index `−α`, K's form of the hypothesis (K, (ii), p. 540). K, Theorem 1 (i), p. 544, gives a norming
  with `Sₙ/Bₙ → X₁` for centred steps in `{−1, 0, 1, …}`: K assumes aperiodicity, but part (i) is the
  theorem it cites (Feller, vol. II, §XVII.5, Theorem 3 (ii), p. 580), with no lattice condition;
  InfinitelyDivisibleLawsAndTriangularArrays §7.4 (`exists_isInDomainOfAttraction_iff`) states the
  tail criterion. At `α = 3/2`, `ν{0} = 1 − 1.34149/5.22476 ≈ 0.7432`.

### Dependencies

Layer 3 uses Layer 2, StableHeightProcess §§1.1, 1.9, 2.1–2.3, StableLocalLimitTheorems §§1.1–1.4,
2.1, 4.2, 4.3, SpectrallyPositiveLevyProcesses §§1.4, 2.2–2.4, 3.1, 3.3, 4.2–4.4, 5.1, 5.3,
5.4, LevyProcesses §5.1, SkorokhodSpace §§1.5, 2.2, 3.3 and BienaymeGaltonWatsonTrees §§2.2, 3.4,
3.5, 4.2, 4.5; its Examples cite InfinitelyDivisibleLawsAndTriangularArrays §7.4. Inside it, §3.2 uses §3.1,
§3.4 uses §§3.1, 3.3, and §3.5 uses §§3.2–3.4.

## Layer 4: Duquesne's theorem and the rooted Gromov–Hausdorff–Prokhorov limit

### 4.1 The Łukasiewicz bridge

Prove `tendsto_lukasiewiczBridge`: along `n = d i + 1`, under `n` independent offspring numbers
conditioned on `ξ₁ + ⋯ + ξₙ = n − 1` (Mathlib's `Measure.pi` and `ProbabilityTheory.cond`), the step
path `t ↦ S_{⌊nt⌋}/Bₙ` on `[0, 1]` (`CadlagUnit.unitStepPath`) converges in distribution in
`D([0, 1])` to every law `Br` with `IsStableBridgeLaw α Q Br` (SpectrallyPositiveLevyProcesses
§6.1). (D03, Lemmas 4.5–4.6, pp. 1020–1022, aperiodic.) Route:

1. *Prefixes* (D03, Lemma 4.5, (35), pp. 1020–1021): for `t < 1` the conditioned path on `[0, t]`
   has density `P(S_{n−⌊nt⌋} = −1 − S_{⌊nt⌋}) / P(Sₙ = −1)` against the free walk; every prefix is
   accessible, since `S_{⌊nt⌋} ∈ −⌊nt⌋ + dℤ` and `n ≡ 1`. As a function of `y = S_{⌊nt⌋}/Bₙ` this
   density converges to `p_{1−t}(−y)/p₁(0)` uniformly over the lattice points
   (StableLocalLimitTheorems §2.1 at times `n − ⌊nt⌋` and `n`, the factors `d` cancelling,
   `p_s(x) = s^{−1/α}p₁(xs^{−1/α})`, uniform continuity of `p₁`); on the convergent walk
   (SkorokhodSpace §4.5) this is the prefix density of `IsStableBridgeLaw`.
2. *The endpoint* (D03, (36)–(37), p. 1021): by exchangeability of the increments,
   `sup_{⌊n(1−δ)⌋ ≤ k ≤ n} |S_k − Sₙ|` has the law of `sup_{k ≤ ⌈nδ⌉} |S_k|`, a supremum over
   `[0, δ + 1/n]` on the rescaled clock, as in D03, (37); step 1 on `[0, 2δ]` controls it for
   `n ≥ 1/δ`. This gives tightness, and the limit is unique (`existsUnique_isStableBridgeLaw`).

**Checks.**

- `ν` carried by `2ℕ` (`d = 2`): the conditioning has positive probability only for odd `n`. At
  `t = 1` the path is `−1/Bₙ → 0`, the bridge's endpoint.

*Needs:* StableLocalLimitTheorems §2.1; SpectrallyPositiveLevyProcesses §6.1
(`IsStableBridgeLaw`, `existsUnique_isStableBridgeLaw`); SkorokhodSpace §1.3, §2.5, §3.4
(`CadlagUnit.unitStepPath`), §4.5; BienaymeGaltonWatsonTrees §2.1 (`lukasiewiczPath`).

### 4.2 Duquesne's theorem, with the walk

Prove `tendsto_sizeConditioned_walk_height_contour`: along `n = d i + 1`, under
`sizeConditionedLaw ν n`, the step Łukasiewicz path divided by `Bₙ`, the interpolated height
(`interpolate`, `Hₙ = 0`) and `contourFunction`, both times `Bₙ/n`, converge jointly in
distribution in `D([0, 1]) × C([0, 1])²` to `(X^exc, H^exc, H^exc)` under `N^{(1)}`, `X^exc` read on
`[0, 1]` (`Cadlag.restrictUnit 1`); and `tendsto_sizeConditioned_height_div`: `max H/Bₙ → 0` in
probability. (D03, Theorem 3.1, p. 1006, height and contour, aperiodic; K, Theorem 3, p. 553, by the
route below; D03, (13), p. 1012, (30), p. 1019, and Proposition 4.3, p. 1018, for the walk, which K,
p. 538, credits to D03.) Route:

1. *The walk* (D03, (13), (30)): by BienaymeGaltonWatsonTrees §4.2 (`sizeConditionedLaw_degrees_eq`)
   the word of the tree is the conditioned word of §4.1 rotated at the Vervaat index, whose step path
   is the Vervaat transform of the bridge path (SkorokhodSpace §3.4, `vervaat_unitStepPath`).
   SpectrallyPositiveLevyProcesses §6.2 (`IsStableBridgeLaw.ae_existsUnique_min`) gives the
   hypotheses of `CadlagUnit.continuousAt_vervaat` almost surely, so the mapping theorem
   (SkorokhodSpace §2.1, `tendsto_map_of_ae_continuousAt`) and Vervaat's theorem
   (SpectrallyPositiveLevyProcesses §6.3, `IsStableBridgeLaw.map_vervaat`) give `W/Bₙ → X^exc`.
2. *The height on `[0, a]`* is §3.5.
3. *Contour against height on `[0, a]`* (K, (18)–(20), pp. 553–554). Let `C_u`, `0 ≤ u ≤ 2n`, be the
   raw contour interpolated linearly and padded with `0` on `[2(n − 1), 2n]`, `b_i = 2i − H_i` the
   first visit of vertex `i`, `H_{nt}` the height interpolated at speed `n`, `a < a′ < 1`,
   `m = ⌊a′n⌋` and `M_n = max_{j ≤ m} H_j`. By §3.5 at `a′`, `(Bₙ/n)M_n` is tight, so `M_n/n → 0` in
   probability and `b_m ≥ 2a′n − 2 − M_n > 2an` with probability tending to one.
   - *Inverse clock.* `b_0 = 0` and `b_{j+1} − b_j = 2 − (H_{j+1} − H_j) ≥ 1`. On `{b_m > 2an}` every
     `t ≤ a` has a unique `i < m` with `b_i ≤ 2nt < b_{i+1}`, and `2i − H_i ≤ 2nt < 2i + 2 − H_{i+1}`
     gives `|i − nt| ≤ M_n/2 + 1`.
   - *Comparison.* As `i + 1 ≤ m < n`, `PlaneTree.abs_contour_sub_heights_le`
     (BienaymeGaltonWatsonTrees §2.3) gives `|C_k − H_i| ≤ |H_{i+1} − H_i| + 1` at the two integers
     `k` around `2nt`, which lie in `[b_i, b_{i+1}]`. The times `t`, `i/n`, `(i + 1)/n` lie in
     `[0, m/n]`, within `(M_n + 2)/n` of each other; with `ω_m` the modulus of continuity on
     `[0, m/n]`, `max_{t ≤ a} (Bₙ/n)|C_{2nt} − H_{nt}| ≤ Bₙ/n + 2ω_m((Bₙ/n)H, (M_n + 2)/n)`.
   - *Limit.* By §3.5 at `a′` the rescaled height tends in law to the continuous `H^exc` on `[0, a′]`,
     so its modulus at scales tending to `0` in probability, and the bound, tend to `0` (K, (20)).
4. *Whole interval* (K, (21)–(22), p. 554). Write `𝒞 = contourFunction t`, `𝒞(s) = C_{2(n−1)s}`.
   - *Contour.* The mirror tree has as many vertices and the reversed contour
     (`PlaneTree.mirror_spec`), and `sizeConditionedLaw ν n`, a simply generated law, is
     mirror-invariant (BienaymeGaltonWatsonTrees §4.1, `map_mirror_simplyGeneratedLaw`). By steps
     2, 3 and 6, `(Bₙ/n)𝒞` converges in law on `[0, a]` for every `a < 1`, by mirroring also on
     `[1 − a, 1]`, and with `a > ½` it is tight in `C([0, 1])`.
   - *Height.* For `i < n`, `H_i = 𝒞(b_i/(2(n − 1)))` (`PlaneTree.contour_spec`), and
     `|b_i/(2(n − 1)) − i/n| = |i/(n(n − 1)) − H_i/(2(n − 1))| ≤ δ_n = (max H + 2)/(2(n − 1))`. On
     `[i/n, (i + 1)/n]` the interpolated height is a convex combination of `H_i` and `H_{i+1}`
     (`Hₙ = 0 = 𝒞(1)`), so `max_{[0, 1]} (Bₙ/n)|H − 𝒞| ≤ ω((Bₙ/n)𝒞, δ_n + 1/n)`, with `ω` the
     modulus on `[0, 1]`. As `max H = max 𝒞` (`PlaneTree.foldr_max_contour`) and `(Bₙ/n) max 𝒞` is
     tight, `δ_n → 0` in probability, and the tightness of `(Bₙ/n)𝒞` makes the bound tend to `0`.
5. *Joint limit.* At a limit point `(W', H', C')`, `C' = H'` by steps 3–4. For `a < 1`, restriction
   to `[0, a]` is continuous at paths without a jump at `a`, and `X^exc` has no fixed jump (its law
   on `[0, a]` has a density against `N`, SpectrallyPositiveLevyProcesses §5.3), so `(W', H')` on
   `[0, a]` has the law of `(X^exc, H^exc)` there by §3.5. `W'` and `H'` vanish continuously at `1`
   (step 1; SpectrallyPositiveLevyProcesses §5.4; StableHeightProcess §2.4), and these laws
   determine the joint law on `[0, 1]`.
6. *The clocks.* K's contour `C_{2nt}`, padded with `0` on `[2(n − 1), 2n]`, and `contourFunction`,
   `C_{2(n−1)t}`, differ by at most `2` in sup norm (`C` is `1`-Lipschitz and the raw times differ by
   at most `2`); multiplied by `Bₙ/n → 0` they have the same limit.
7. *The height at the walk's scale.* `max H/Bₙ = (n/Bₙ²)(Bₙ/n) max H`; the second factor is tight,
   and `n/Bₙ² = n^{1−2/α}L(n)^{−2} → 0` as `α < 2` (StableLocalLimitTheorems §1.3).

**Checks.**

- `node [leaf]` (`n = 2`): at `t = ¼`, `C_{2(n−1)t} = ½` and `C_{2nt} = 1`; at `t = ½`, `1` and `0`.
- `α = 2`, geometric offspring of parameter `½` (outside the statement): `Bₙ = √n`, and
  `(√2 e, √2 e, √2 e)` is ContinuumRandomTrees §5.3's `(e, (2/σ)e, (2/σ)e)` at `σ² = 2`, with the
  walk multiplied by `σ`. Negative control for step 7: there `n/Bₙ² = 1` and `max H/Bₙ → √2 max e`.

*Needs:* §3.5, §4.1; StableHeightProcess §2.4; SpectrallyPositiveLevyProcesses §§5.3–5.4, 6.2, 6.3;
SkorokhodSpace §1.3 (`Cadlag.restrictUnit`), §2.1, §2.5, §3.4; StableLocalLimitTheorems §1.3;
BienaymeGaltonWatsonTrees §2.3 (`PlaneTree.contourFunction`, `PlaneTree.contour_spec`,
`PlaneTree.abs_contour_sub_heights_le`, `PlaneTree.foldr_max_contour`, `PlaneTree.mirror_spec`),
§2.5 (`vervaatIndex`), §4.1 (`map_mirror_simplyGeneratedLaw`), §4.2 (`sizeConditionedLaw`,
`sizeConditionedLaw_degrees_eq`); ContinuumRandomTrees §4.1 (`interpolate`); SkorokhodSpace §2.2.

### 4.3 The rooted Gromov–Hausdorff–Prokhorov limit

Prove `tendsto_scaledTreeClass_sizeConditionedLaw`: along `n = d i + 1`, under
`sizeConditionedLaw ν n`, the tree with edge length `Bₙ/n`, rooted, with the uniform measure on its
vertices (ContinuumRandomTrees' `scaledTreeClass t (Bₙ/n)`), converges in distribution in
`RootedGHPSpace` to `T_α` (`stableTreeClass`). (K, Remark 2, p. 555, for the Gromov–Hausdorff
distance.) Route (proved here; ContinuumRandomTrees §5.4 argues in the same way at finite
variance): ContinuumRandomTrees §3.2 (`dist_scaledTreeClass_codedTreeClass_le`, `a = Bₙ/n`) puts
`scaledTreeClass t (Bₙ/n)` within `2Bₙ/n + 1/n → 0` of `codedTreeClass ((Bₙ/n) • contourFunction t)`,
uniformly in `t`; that class converges to `codedTreeClass (toUnit H^exc)` by §4.2 and the
continuity of `codedTreeClass` (ContinuumRandomTrees §2.4, `lipschitzWith_codedTreeClass`);
Slutsky's lemma (MathematicalStatisticsAsymptotic §2.2) concludes. The measures come from the Prokhorov term
`a + 1/n` of ContinuumRandomTrees §3.2: `a` couples the mass measure of the coded tree with the
uniform measure on the non-root vertices, `1/n` replaces it by the uniform measure on all vertices.

**Checks.**

- `α = 3/2`, `Bₙ = n^{2/3}`: the error `2n^{−1/3} + 1/n` is `0.2 + 10^{−3}` at `n = 1000`.
- `α = 2` at finite variance (outside the statement): edge length `σ(2n)^{−1/2}` and limit
  `T_{√2 e}`, ContinuumRandomTrees §5.4's `T_{(2/σ)e}` for edge length `n^{−1/2}` times `σ/√2`.

*Needs:* §1.1, §4.2; ContinuumRandomTrees §2.4, §3.1 (`scaledTreeClass`), §3.2
(`dist_scaledTreeClass_codedTreeClass_le`); GromovHausdorffProkhorov §5.3, §7.1;
MathematicalStatisticsAsymptotic §2.2.

### Examples

- For the law of span `2` of Layer 3, Examples, §§4.2–4.3 hold along `n = 2i + 1`, with any norming
  such that `Sₙ/Bₙ → X₁`. The tree with `n` vertices has height of order `n/Bₙ`, `n^{1/3}` at
  `α = 3/2` up to the slowly varying factor, and largest degree of order `Bₙ`.

### Dependencies

Layer 4 uses Layers 1 and 3; StableHeightProcess §2.4; SpectrallyPositiveLevyProcesses §§5.3–5.4,
6.1–6.3; StableLocalLimitTheorems §§1.3, 2.1; SkorokhodSpace §§1.3, 2.1, 2.2, 2.5, 3.4, 4.5;
BienaymeGaltonWatsonTrees §§2.1, 2.3, 2.5, 4.1, 4.2; ContinuumRandomTrees §§2.4, 3.1, 3.2, 4.1 (and
§§5.3–5.4 in Checks); GromovHausdorffProkhorov §§5.3, 7.1; MathematicalStatisticsAsymptotic §2.2.
Inside it, §4.2 uses §4.1 and §4.3 uses §4.2.

## Downstream consumers

- A looptree invariance principle for size-conditioned trees needs the convergence in law of the
  exact-size Łukasiewicz path divided by `Bₙ` to `X^exc` (the first component of §4.2) and
  `max H/Bₙ → 0` in probability (`tendsto_sizeConditioned_height_div`), joined by Slutsky's lemma;
  the height–contour part of §4.2 alone says nothing on the jumps of the walk.
- Addario-Berry, Donderwinkel and Kortchemski, *Critical trees are neither too short nor too fat*
  (arXiv:2311.06163), use the height divided by `n/Bₙ`, which tends in law to `sup H^exc` by §4.2.
- Kortchemski and Vetter, *Rare subtree patterns in size-conditioned Bienaymé trees*
  (arXiv:2607.22291), use the discrete local estimates of §3.1 and §3.4.
- Roadmaps on Lévy trees beyond the stable case, on stable maps and on BGW trees conditioned on other
  quantities build on Layer 1 and on the conditioning method of Layer 3.

## Scope and ownership

This roadmap starts from StableSupremumLadder's and StableHeightProcess's paths and their laws and
from ContinuumRandomTrees' coding, and owns every item of Layers 1–4: the stable tree, its level
occupation measures, the grafts on an ancestral line, read on codings, with their Poisson law in
mixture form, ball masses and dimension (Layer 1); the forest walk, height and padded contour, the
extinction and weak-record estimates and the forest invariance principle (Layer 2); the size
asymptotics, the inclusion of the zeros of `X − I` in the support of `d(−I)`, the selection of the
first large excursion, the prefix estimates and the exact size on prefixes (Layer 3); the
Łukasiewicz bridge, Duquesne's theorem with the walk and the rooted Gromov–Hausdorff–Prokhorov
limit (Layer 4). Its definitions are its own, with two qualifications: `forestWalk` is
BienaymeGaltonWatsonTrees' `lukasiewiczPath` read on an infinite sequence, and `prefixWeight` is the
Lean spelling of a weight that SpectrallyPositiveLevyProcesses §5.3 states in prose.

Stated elsewhere and used here:

- StableSupremumLadder: time reversal, the local time at the supremum, `N*`, the terminal jump and
  the record-jump approximation. StableHeightProcess: the height process, the excursion heights,
  the level local times, Ray–Knight, `M_a`, the killed heights and the mixture law at a mark; it
  stops at the marked paths, and the trees they code and every discrete statement are here.
- SpectrallyPositiveLevyProcesses: the stable process, first passage, `−I`, `N`, the lifetime
  disintegration, the normalized excursion with its prefix density (§3.3 here adds the height),
  the bridge and Vervaat's theorem. StableLocalLimitTheorems: span, norming, Potter's bounds and the
  local limit theorems. ContinuumRandomTrees: coded and rescaled trees, `α = 2`.
  BienaymeGaltonWatsonTrees: plane forests, codings, BGW and size-conditioned laws, Dwass's formula
  (`paddedForestContour` is another clock on its forests). SkorokhodSpace: `D`, J1, tightness,
  Vervaat on `D([0, 1])`, the walk's limit.
- The other suppliers of the contracts below for what is cited there; Karamata's theorem for
  indices `≥ −1` only (§3.1 derives the tail half); BranchingProcessesAndRandomGraphs' hitting-time
  theorem through BienaymeGaltonWatsonTrees §3.5.

Not treated here: the local time at the supremum (StableSupremumLadder); the exploration process,
the height process, its local times and Ray–Knight theorems (StableHeightProcess); the
conditional law of the grafts given `(ρ_s, η_s)` at a mark, which is not used here;
convergence of rescaled BGW processes to continuous-state branching processes, which §2.2 avoids;
looptrees; general `ψ`-Lévy trees; dimensions of level sets, exact Hausdorff gauge functions and
packing measures; stable maps; conditioning on the number of leaves, on the height or on other
functionals; offspring laws outside a stable domain of attraction, `α = 2` as a theorem, and
non-critical laws.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.TendstoInMeasure`, `Measure.infinitePi`, `Measure.pi`, `Measure.real`,
  `ProbabilityTheory.cond`, `Measure.restrict`, `Measure.map`, `Measure.sum`, `Measure.dirac`,
  `Measure.prod`, `MeasurableSpace.pi`, `volume` on `ℝ` and `unitInterval`, `intervalIntegral`,
  `ContinuousMap.measurableSpace`, `MeasurableEquiv.continuousMapToFun`,
  `ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite`, `ext_of_generate_finite`,
  `BoundedContinuousFunction`, `HolderOnWith`, `dimH`, `Measure.hausdorffMeasure`,
  `Metric.closedBall`, `Set.projIcc`, `Nat.findGreatest`, `List.flatten`.

### From TauCeti

- `TauCeti.Probability.pgf` (§2.2).

### From TauCetiRoadmap.StableSupremumLadder

- §1.1 `reverseAt`, `map_reverseAt`; §2.3 `IsSupExcursionMeasure`,
  `IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure` (for the Borel witness below, a Markov
  local time); §3.2 `IsSupLocalTime`, `exists_isSupLocalTime` (Borel, `0` at `0`, nondecreasing on
  every path), `IsSupLocalTime.exists_measurable_stop`, `IsSupLocalTime.ae_eq`,
  `IsSupLocalTime.isSupMarkovLocalTime`; §4.1 `IsSupExcursionMeasure.lintegral_terminalJump`; §4.2
  `recordWeight`, `IsSupLocalTime.tendsto_recordJumpCount`.

### From TauCetiRoadmap.StableHeightProcess

- §1.1 `heightApprox` (Borel), `heightApprox_stop`; §1.2 `tendstoInMeasure_heightApprox` (with a
  prefix functional `G` of `L`); §1.5 `ancestralExponent`, `IsAncestralPairLaw`; §1.6
  `IsHeightProcess`; §1.7 `heightScale`; §1.9 `IsHeightProcess.ae_eq_zero_iff`.
- §2.1 `IsExcursionHeight`; §2.2 `IsHeightProcess.ae_eq_excursionHeight`; §2.3 `excursionHeightAt`,
  `IsExcursionHeight.ae_ae_eq_excursionHeightAt`; §2.4 `IsExcursionHeight.ae_shape_of_excursionMeasure`
  (under `N`), `IsExcursionHeight.ae_shape` (under `e`).
- §3.2 `IsLevelLocalTime`, `IsLevelLocalTime.ae_eq` (at levels `a ≥ 0`), `levelApprox`; §3.3
  `IsExcursionHeight.exists_isLevelLocalTime`; §3.4 `killedHeight` (no continuity for every `μ`:
  §1.3 (a) proves it for `M_a`-almost every `μ`); §3.6 `csbpExponent`,
  `IsLevelLocalTime.rayKnight_excursion` (a Check; with §3.1, a comparison of routes in §1.5);
  §4.4 (a Check); §4.5 `IsExcursionHeight.lintegral_levelLocalTime_height_pair`, the **mixture**
  law at a mark, past with the first measure of `M_a` and future with the second; no conditional
  law given `(ρ_s, η_s)` is used.

### From TauCetiRoadmap.SpectrallyPositiveLevyProcesses

- §1.4 `IsStableSpectrallyPositive`, `coord`, `stableDensity`, `stableDensity_one_zero`,
  `isStableSpectrallyPositive_iff`, `IsStableSpectrallyPositive.map_eq_withDensity`; §2.1
  `runningInf`, `firstPassageBelow`; §2.2 `IsSpectrallyPositive.lintegral_exp_firstPassageBelow`,
  `IsSpectrallyPositive.isLevyProcess_firstPassageBelow`; §2.3 Kendall's identity; §2.4
  `IsSpectrallyPositive.regular`; §3.1 `IsSpectrallyPositive.ae_continuous_runningInf`; §3.3
  `IsSpectrallyPositive.runningInf_isLocalTime`.
- §4.1 `lifetime`; §4.2 `IsExcursionMeasure` (field `isPoissonRandomMeasure`); §4.3
  `IsExcursionMeasure.lintegral_one_sub_exp_lifetime`, `IsExcursionMeasure.ae_apply_zero`; §4.4 the
  Markov property under `N` (`IsExcursionMeasure.lintegral_stop_mul_shift`).
- §5.1 `scale`, `IsExcursionMeasure.measure_lt_lifetime`; §5.2 `lifetimeDensity`,
  `IsLifetimeDisintegration`, `IsNormalizedExcursionLaw`; §5.3 `firstPassageDensity`,
  `IsNormalizedExcursionLaw.lintegral_stop`; §5.4 `IsNormalizedExcursionLaw.ae_shape`.
- §6.1 `IsStableBridgeLaw`, `existsUnique_isStableBridgeLaw`; §6.2
  `IsStableBridgeLaw.ae_existsUnique_min`; §6.3 `IsStableBridgeLaw.map_vervaat`.

Normalizations used exactly as there: local time `−I`; `N(1 − e^{−qζ}) = q^{1/α}`;
`1/p₁(0) = αΓ(1 − 1/α)`; prefix density `q_{1−t}(ω(t))/p₁(0)`; `X = √2 B` at `α = 2`.

### From TauCetiRoadmap.StableLocalLimitTheorems

- §1.1 `HasMaximalSpan` (`c = −1`); §1.2 `exists_eq_stableMeasure` (`charFunDensity (Q.map (coord 1))`,
  the density of the limit law, is `stablePDFReal α 1 s_α m_α`, which is `stableDensity α 1` by SpectrallyPositiveLevyProcesses
  §1.4); §1.3 `exists_isSlowlyVarying_norming`; §1.4 `potter_bound`; §2.1
  `localLimit_stable_lattice` (`b = 0`); §4.2 `localLimit_firstHit`; §4.3 (its example).

### From TauCetiRoadmap.ContinuumRandomTrees

- §2.1 `codingDist`, `CodedTree`, `CodedTree.proj`, `CodedTree.root`, `CodedTree.mass`,
  `codedTreeClass`; §2.2 `IsRealTree`, `isRealTree_codedTree`, `dist_root_codedTreeProj`; §2.4
  `lipschitzWith_codedTreeClass`, `measurable_codedTreeClass`, `codedTreeClass_smul`; §3.1
  `scaledTreeClass`; §3.2 `dist_scaledTreeClass_codedTreeClass_le`; §4.1 `interpolate`; §4.4
  `crtClass` (Checks); §5.3 `walkHeight`; §§5.3–5.4 (Checks).

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

- §1.1 `PlaneTree`, `PlaneForest`, `PlaneForest.size`, `PlaneTree.height`; §2.1 `lukasiewiczPath`,
  `PlaneForest.degrees`; §2.2 `PlaneTree.heights`, `PlaneForest.heights_getD_eq`; §2.3
  `PlaneTree.contour`, `PlaneForest.contour`, `PlaneTree.contourFunction`, `PlaneTree.contour_spec`,
  `PlaneTree.abs_contour_sub_heights_le`, `PlaneTree.foldr_max_contour`, `PlaneTree.mirror_spec`;
  §2.5 `vervaatIndex`; §3.3 `isGaltonWatson_generationSize`; §3.4 `bgwLaw_degrees_eq`; §3.5
  `natCast_mul_bgwLaw_vertexCount`, `natCast_mul_bgwForestLaw`; §4.1 `map_mirror_simplyGeneratedLaw`;
  §4.2 `sizeConditionedLaw`, `offspringSpan`, `bgwLaw_vertexCount_ne_zero`,
  `sizeConditionedLaw_degrees_eq`; §4.5 (the span of the steps, Conventions; Checks).

### From TauCetiRoadmap.SkorokhodSpace

- §1.1 `Cadlag`, `Cadlag.ofFun`; §1.2 the J1 topology, `Cadlag.tendsto_iff_exists_orderIso`; §1.3
  `CadlagUnit`, `Cadlag.restrictUnit`; §1.5 `Cadlag.stop`, `Cadlag.concat`, `Cadlag.concat_stop_shift`,
  `Cadlag.continuousAt_concat`; §2.1 `tendsto_map_of_ae_continuousAt`; §2.2 Skorokhod's
  representation; §2.5 tightness; §3.1 `Cadlag.continuous_runningSup`; §3.3 `Cadlag.comp`,
  `Cadlag.continuousWithinAt_comp`; §3.4 `CadlagUnit.vervaat`, `CadlagUnit.continuousAt_vervaat`,
  `CadlagUnit.unitStepPath`, `CadlagUnit.vervaat_unitStepPath`; §4.4 `existsUnique_levyLaw`; §4.5
  `tendstoInDistribution_stepPath_of_domainOfAttraction`.

### From other roadmaps

- SpatialPointProcessFoundations §5.1 `IsPoissonRandomMeasure`; §5.2 `expNeg`,
  `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`; §6.1 `IsPoissonRandomMeasure.map`.
- FractalGeometry §2.1 `upperBoxDim`, `lowerBoxDim`; §2.2 `dimH_le_lowerBoxDim`; §2.4
  `upperBoxDim_image_le`; §3.1 `measure_le_mul_hausdorffMeasure`.
- GromovHausdorffProkhorov §5.3 `RootedGHPSpace`, `toRootedGHPSpace`; §5.4 `RootedGHPSpace.scale`;
  §7.1 the Borel structure of `RootedGHPSpace`.
- InfinitelyDivisibleLawsAndTriangularArrays §5.3 `tendstoInDistribution_iff_levyTriplet`
  (Conventions, §2.2); §6.1 `IsRegularlyVarying`, `IsRegularlyVarying.tendstoUniformlyOn` (§2.2);
  §6.2 `IsRegularlyVarying.integral` (§2.2, index `α − 2 ≥ −1`); §7.4
  `exists_isInDomainOfAttraction_iff` (Layer 3, Examples).
- PopulationDynamics §1.1 `offspringMean`; §1.2 `IsGaltonWatson.pgf_eq_iterate`; §1.4 extinction at
  criticality.
- KestenStigumAndCriticalBranching §4.1 `IsGaltonWatson.tendsto_mul_measure_pos` (a Check of §2.2).
- MathematicalStatisticsAsymptotic §2.2 Slutsky's lemma and the continuous mapping theorem.
- LevyProcesses §5.1 `IsLevyProcessInLaw.strongMarkov` (at a fixed time, §§2.4, 3.2).

## Prior work

Provenance only; the items above are specified independently of it. The author's Lean library
random-trees-lean (GitHub `igor-kortchemski/random-trees-lean`, tag `v1.0.1`, Apache-2.0) proves
versions of several targets on its own carriers (`PMF ℕ` offspring laws, `D 1 ℝ` paths, `θ` for
`α`); its height-process results are in StableHeightProcess's Prior work. In `BGW.StableTrees`:
§2.2, `Survival.tendsto_realGF_expansion`, `Survival.tendsto_survivalProb_scaled`,
`Survival.tendsto_extinction_pow`; §2.4, `ForestTriple.tendsto_forestTripleLaw` and, for an
arbitrary norming, `ForestTriple.tendsto_forestTripleLaw_of_attracted`; §§3.1, 3.4,
`forestLocalLimit_uniform` and the periodic prefix estimate `exactPrefixWeight_uniform`; §3.2,
`TailPair.tendsto_tailPairLaw`; §4.2 (height and contour), `ExactContour.tendsto_exactContourLaw`
and `ExactContour.tendsto_exactHeightContourLaw_of_attracted`; §1.1 at `α = 2`,
`BrownianIdentification.stableTreeLaw_two`. For §1.7, general tools only:
`BGW.ContinuumTrees.Coding.dimH_univ_le_of_holder` and
`BGW.Geometry.Dimension.le_dimH_of_ae_small_closedBall_mass_bound`; the library has no dimension
theorem for `T_α` and no ancestral-line decomposition. Its `CLASSICAL_THEORY_COVERAGE.md` (rows
C26–C36) and `docs/RESULT_INDEX.md` list them. Four short names of `Suggested.lean` also occur in
the library: `forestHeight`, `forestHit` (a set there), `forestContour` (built by decoding the
trees) and `recordCount` (on step sequences, `BGW/LocallyFinite/NongenericHeightAuxRenewal.lean`).
Two theorem names are also declared, for the finite-variance case, in ContinuumRandomTrees'
`Suggested.lean`, in its own namespace: `tendsto_lukasiewiczBridge` and
`tendsto_scaledTreeClass_sizeConditionedLaw`.

## References

- [DLG] T. Duquesne and J.-F. Le Gall, *Random trees, Lévy processes and spatial branching
  processes*, Astérisque 281, Société Mathématique de France, Paris, 2002; revised version from
  J.-F. Le Gall's page, https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf.
  Cited: §0.2, p. 7; p. 21; (1.7); Proposition 1.3.3 and (1.25), p. 36; Theorem 2.1.1, p. 46, and
  (2.2); (2.4); Theorem 2.2.1 and its proof, pp. 46–49, with (2.6)–(2.17); Theorem 2.3.1 with
  (2.28), p. 52, and its proof with (2.30)–(2.32) and Lemmas 2.3.3–2.3.5, pp. 53–57; Theorem 2.3.2,
  p. 53, and its proof, p. 57; §2.4, p. 58, Theorem 2.4.1 and (2.34)–(2.36); Corollary 2.5.1;
  Proposition 2.5.2, its proof, the support of `dI` and the remark after it, pp. 61–62; proof of
  Lemma 4.2.4, p. 102.
- [DLG05] T. Duquesne and J.-F. Le Gall, *Probabilistic and fractal aspects of Lévy trees*, Probab.
  Theory Related Fields 131 (2005), 553–603; https://arxiv.org/abs/math/0501079v1. Cited: §1, p. 5;
  p. 13; p. 16; (17) and (iii), p. 17; Corollary 3.5, p. 18; Definition 4.1, p. 18; Theorem 4.2,
  p. 21, and its proof, p. 22; (29), p. 26; §4.3 with `M_σ`, Theorem 4.5, (31) and its proof,
  pp. 28–29; Theorem 4.6 (i), p. 29; the mixture reading of Theorem 4.5, pp. 29–30;
  Proposition 5.2, p. 32; Corollary 5.3, p. 33; Theorem 5.5, p. 35, and its proof, pp. 37–38, (45).
- [DLG06] T. Duquesne and J.-F. Le Gall, *The Hausdorff measure of stable trees*, ALEA Lat. Am. J.
  Probab. Math. Stat. 1 (2006), 393–415; https://arxiv.org/abs/math/0509690. Cited: (19), p. 13;
  (20)–(21), pp. 14–15; Theorem 4.2, p. 16; Proposition 5.1 and its proof, (23)–(27), pp. 16–18.
- [K] I. Kortchemski, *A simple proof of Duquesne's theorem on contour processes of conditioned
  Galton–Watson trees*, in Séminaire de Probabilités XLV, Lecture Notes in Math. 2078, Springer,
  2013, 537–558; https://arxiv.org/abs/1109.4138. Cited: pp. 538–540, hypotheses (i)–(iii), p. 540,
  Theorem 1 (i) and Lemma 1, p. 544, Lemma 2, p. 545, p. 546, Proposition 6 and (8)–(11),
  pp. 548–549, Theorem 2, p. 549, Lemmas 3–4 and (12)–(17), pp. 550–553, Theorem 3 and (18)–(22),
  pp. 553–555, Remark 2, p. 555, §3.3, pp. 555–557.
- [D03] T. Duquesne, *A limit theorem for the contour process of conditioned Galton–Watson trees*,
  Ann. Probab. 31 (2003), no. 2, 996–1027; https://doi.org/10.1214/aop/1048516543. Cited: (2),
  p. 1000; p. 1002; p. 1004; (H), p. 1005; Theorem 3.1 and (10), p. 1006; p. 1008; (13), p. 1012;
  Proposition 4.3, p. 1018; (30), p. 1019; Lemmas 4.4–4.6 and (35)–(37), pp. 1019–1022.
- Feller, *An introduction to probability theory and its applications*, vol. II, 2nd ed., Wiley,
  1971: §XVII.5, Theorem 3, p. 580 (also cited by K, p. 544).
