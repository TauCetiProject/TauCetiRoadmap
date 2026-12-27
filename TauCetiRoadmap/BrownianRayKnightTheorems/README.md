# Roadmap: Ray–Knight theorems for Brownian local time

**Summary.** Let `B` be a standard Brownian motion on the line started at `0`, and let `L_t^a`
be its local time: the jointly continuous density, in the level `a`, of the time spent by `B`
up to `t`, so that `∫_0^t f(B_s) ds = ∫ f(a) L_t^a da`. The Ray–Knight theorems say that the
local times at certain random times, read as functions of the level, are squared Bessel
processes. A squared Bessel process of dimension `δ ≥ 0` from `x ≥ 0` is a nonnegative
continuous process whose Laplace transitions are
`E[e^{−λZ_{h+k}} | Z_c, c ≤ h] = (1 + 2λk)^{−δ/2} exp(−λZ_h/(1 + 2λk))`; for an integer `d`,
the squared norm of a `d`-dimensional Brownian motion is one.

The headline theorems are:

- *First Ray–Knight theorem.* If `T` is the first time `B` hits `−a`, then `h ↦ L_T^{h−a}`,
  `0 ≤ h ≤ a`, is a squared Bessel process of dimension `2` from `0`.
- *Ray's theorem.* At the first hitting time `T_a` of `a`, almost surely `L_{T_a}^x > 0` for
  every `0 ≤ x < a`.
- *Second Ray–Knight theorem.* If `r ≥ 0` and `τ` is the first time `L^0` exceeds `r`, then
  `h ↦ L_τ^{−h}` and `h ↦ L_τ^{h}` are squared Bessel processes of dimension `0` from `r`, and
  they are independent.

Squared Bessel laws are stated through their Laplace transitions, so no stochastic differential
equation enters these statements. One target links the law to the equation
`dZ = 2√Z dβ + δ dt`: it restates, in this law-level shape, results proved in a public Lean
library (see Scope). All other targets are new; the uniqueness
statement of Layer 1 extends one proved in the same library from start `0` to every start.

The roadmap builds on StochasticCalculus, which supplies Brownian local time with its occupation
and Tanaka formulas, the Itô formula, brackets, optional sampling and the
Dambis–Dubins–Schwarz theorem, and on the Brownian motion and Itô integral of the pinned Tau
Ceti. StableHeightProcess proves the Ray–Knight theorem for the height process of a stable
process of index `1 < α < 2`; the two roadmaps use nothing from each other.

Layer 1 defines the squared Bessel law and proves its uniqueness, a martingale-problem
characterization, the link with the equation, the squared norms of Brownian motion and
additivity. Layer 2 splits a Brownian path at a level into the pieces above and below it, proves
the two glued pieces independent, and proves that stochastic integrals below the level are
orthogonal to the piece above it. Layer 3 derives the Ray–Knight theorems from Tanaka's formula,
Layer 2 and the martingale problem, and Ray's theorem from the first of them, the uniqueness of
the law and planar Brownian motion.

## Conventions

- `(Ω, P)` is a probability space. `B` is a standard real Brownian motion: Mathlib's
  `IsBrownianReal B P`, so `B_0 = 0` almost surely and almost every path is continuous. Where a
  filtration is named, `B` is a Brownian motion relative to it (Tau Ceti's
  `IsFilteredPreBrownianReal` with almost surely continuous paths).
- Time and level variables run over `ℝ≥0` (time `t, s, u`, level offsets `h, y`); real levels
  of `B` are `a, x, z ∈ ℝ`. Lebesgue measure on `(0, t]` is Tau Ceti's `timeMeasure t`.
- **Local time.** `L : ℝ≥0 → ℝ → Ω → ℝ` is a Brownian local time of `B` (`IsBrownianLocalTime`)
  when almost surely `(t, a) ↦ L_t^a` is continuous, each `t ↦ L_t^a` is nondecreasing with
  `L_0^a = 0`, and `∫_(0,t] f(B_s) ds = ∫ f(a) L_t^a da` for every measurable `f ≥ 0`. This is
  the normalization of StochasticCalculus §6.6: the occupation density with respect to Lebesgue
  measure (not half of it), and Tanaka's formula `|B_t − a| = |a| + ∫_0^t sgn(B_s − a) dB_s + L_t^a`
  with `sgn 0 = 0`. With it, `(B_t − x)⁺ = (−x)⁺ + ∫_0^t 1{B > x} dB + ½L_t^x` and
  `(B_t − x)⁻ = (−x)⁻ − ∫_0^t 1{B ≤ x} dB + ½L_t^x`. Two Brownian local times of the same `B` are
  indistinguishable, since a continuous density of a measure is unique.
- **Random times.** `T = inf{t : B_t = −a}`, `T_a = inf{t : B_t = a}` and
  `τ = τ_r = inf{t : L_t^0 > r}` are infima over `ℝ≥0`; on the null set where the set is empty
  the infimum is `0`. For an arbitrary `L` with `IsBrownianLocalTime`, `τ` need not be a
  stopping time, nor even measurable: the predicate constrains `L` only almost surely, and on a
  null set carrying events that are not measurable `L` may split them. The statements are not
  affected (they depend only on the indistinguishability classes of `B` and `L`); the routes use
  the adapted versions below.
- **Adapted versions.** Let `B̃` be a version of `B` that is continuous for every `ω`,
  measurable at each time and indistinguishable from `B` (route of §2.1), and `𝒢` the null
  augmentation of its natural filtration (StochasticCalculus §0.3); `B̃` is a Brownian motion
  relative to `𝒢` (StochasticCalculus §1.3, natural-filtration and augmentation adapters). Take
  the continuous density `L*` of StochasticCalculus §6.6 for `B̃` and a measurable null set `N`
  outside which `L*` has the properties of `IsBrownianLocalTime` and
  `L*_t^z = lim_n (n/2) Leb{s ∈ (0, t] : |B̃_s − z| < 1/n}` for all `t` and `z` (occupation
  formula for the indicator of `(z − 1/n, z + 1/n)`, and continuity in the level). Put `L̃ = L*`
  off `N` and `L̃ = 0` on `N`. Every path of `L̃` is continuous, and `L̃_t^z` is
  `𝒢_t`-measurable: off `N` it is the upper limit of functionals of `B̃` on `[0, t]`, and
  `N ∈ 𝒢_0`. Off a null set `L` and `L̃` are continuous densities of the same occupation
  measures, so they are indistinguishable (uniqueness of a continuous density), and the random
  times built from `B̃, L̃` agree with `T, T_a, τ` off a null set. Conclusions proved for `B̃, L̃`
  transfer back by indistinguishability.
- **Squared Bessel law.** `IsBESQLaw P δ x T Z` (§1.1) for a horizon `T ∈ [0, ∞]`. The factor
  `(1 + 2λk)^{−δ/2}` is a real power of a number `≥ 1`. Its conditioning is on the process's own
  past `(Z_c)_{c ≤ h}`, through measurable functionals `G ≥ 0` of the restricted path and lower
  integrals, so the Laplace identity holds or fails for all modifications of `Z` together (a
  measurable functional of a path depends on countably many coordinates); the predicate as a
  whole, which also asks for almost surely continuous paths, is shared by indistinguishable
  processes.
- **Independence** of two path-valued random variables is stated as the factorization
  `∫⁻ G(X)G′(Y) dP = ∫⁻ G(X) dP · ∫⁻ G′(Y) dP` for measurable `G, G′ ≥ 0`, which does not depend
  on versions.
- **Glued paths** (§2.1). For a level `x`, `A_t^{+,x}` and `A_t^{−,x}` are the Lebesgue times in
  `(0, t]` spent by `B` above `x` and at or below `x`; `α_u^{±,x} = inf{t : A_t^{±,x} > u}`, and
  `X_u^{±,x} = B_{α_u^{±,x}}` (with `B_0` where no such `t` exists). For every `u` and every `x`,
  `X_u^{+,x} ≥ x ≥ X_u^{−,x}` almost surely.
- `Real.sqrt` is `0` on negative reals, so `2√z` in §1.3 is `2√(z⁺)`.

## Layer 1: Squared Bessel laws

### 1.1 The squared Bessel law and its uniqueness

Define `IsBESQLaw P δ x T Z` for `δ, x ∈ ℝ`, a horizon `T ∈ [0, ∞]` and `Z : ℝ≥0 → Ω → ℝ`: each
`Z_h` with `h ≤ T` is a.e. measurable, almost every path is continuous on `[0, T]`, `Z_h ≥ 0`
almost surely for `h ≤ T`, `Z_0 = x` almost surely, and for `a ≤ b ≤ T`, `λ > 0` and every
measurable `G ≥ 0` of the path on `[0, a]`,
`E[G e^{−λZ_b}] = (1 + 2λ(b − a))^{−δ/2} E[G exp(−λZ_a/(1 + 2λ(b − a)))]`.

Prove `IsBESQLaw.map_eq`: if `Z` on `(Ω, P)` and `Z′` on `(Ω′, P′)`, both probability spaces,
satisfy `IsBESQLaw` with the same `δ, x, T`, then for every finite family of levels
`t_1, …, t_n ≤ T` the vectors `(Z_{t_i})_i` and `(Z′_{t_i})_i` have the same law. (Proved here.)

*Needs:* Tau Ceti `TauCeti.Probability.identDistrib_iff_forall_lintegral_exp_sum_eq`.

**Checks.**

- The constant process `Z ≡ 0` satisfies `IsBESQLaw P 0 0 T` for every `T`: both sides of the
  identity are `E[G]`. It fails `IsBESQLaw P δ 0 T` for `δ > 0` and `T > 0`: with `G = 1`,
  `a = 0`, `b > 0`, the left side is `1` and the right side `(1 + 2λb)^{−δ/2} < 1`.
- Normalization. With `W` a standard Brownian motion, `E e^{−λW_h²} = (1 + 2λh)^{−1/2}` (§1.4,
  `d = 1`): the factor `2` in `1 + 2λh` belongs to the generator `2z f″ + δ f′`; a predicate
  written with `1 + λh` would make `W²` fail it.
- Moments. Differentiating the one-level transform `(1 + 2λh)^{−δ/2} exp(−λx/(1 + 2λh))` at
  `λ = 0` gives mean `x + δh` and variance `2h(δh + 2x)`.

Route. Fix levels; by relabelling it suffices to take `t_1 < ⋯ < t_n ≤ T`. For `k_1, …, k_n` in
`ℕ` set `m(k) = E exp(−Σ_i k_i Z_{t_i})`. Induction on `n` shows that `m(k)` is the same
explicit number for every process satisfying the predicate: if `k_n = 0` drop `t_n`; otherwise
apply the identity with `a = t_{n−1}` (or `a = 0` when `n = 1`), `b = t_n`, `λ = k_n` and
`G = exp(−Σ_{i<n} k_i Z_{t_i})`, a measurable functional of the path on `[0, a]`. The right side
is the factor times `E exp(−Σ_{i<n−1} k_i Z_{t_i} − μZ_{t_{n−1}})` with
`μ = k_{n−1} + λ/(1 + 2λ(t_n − t_{n−1}))`, a Laplace value at `n − 1` levels with a nonnegative
real exponent at `t_{n−1}`; the induction is
run for real exponents `≥ 0` at the last level and integer exponents before it, and at `n = 0` the
value is `exp(−μx)` because `Z_0 = x` almost surely. The vectors `(ENNReal.ofReal Z_{t_i})_i` and
`(ENNReal.ofReal Z′_{t_i})_i` are a.e. measurable with values in `[0, ∞]^n`, and, as `Z_{t_i} ≥ 0`
almost surely, their Laplace transforms at every `k ∈ ℕ^n` are the numbers `m(k)`; by the cited
Tau Ceti theorem they are identically distributed. Applying `ENNReal.toReal` in each coordinate
gives back `(Z_{t_i})_i` and `(Z′_{t_i})_i` almost surely, so their laws are equal.

### 1.2 The martingale problem

Let `Z` be a.s. continuous on `[0, T]`, with `Z_h ≥ 0` almost surely and square integrable for
`h ≤ T`, and `Z_0 = x` almost surely. Suppose that for `a ≤ b ≤ T` and every bounded measurable
functional `G` of the path on `[0, a]`,
`E[(Z_b − Z_a − δ(b − a))G] = 0` and
`E[((Z_b − x − δb)² − (Z_a − x − δa)² − 4∫_a^b Z_s ds)G] = 0`.
Then `IsBESQLaw P δ x T Z` (`isBESQLaw_of_martingaleProblem`; Proved here). No sign condition on
`δ` or `x` is needed: the hypotheses force `x ≥ 0`.

*Needs:* §1.1; StochasticCalculus §0.3, §2.2, §2.4, §4.1, §5.1.

**Checks.**

- `Z ≡ 0` with `δ = x = 0` satisfies the hypotheses; the conclusion is the first Check of §1.1.
- Negative control (the bracket identity). For a horizon `T > 0`, `Z_h = x + δh` with `x > 0`,
  `δ ≥ 0` satisfies every hypothesis except the second identity (with `G = 1`, `a = 0`,
  `0 < b ≤ T` its left side is `−4(xb + δb²/2) ≠ 0`), and it is not a squared Bessel law on
  `[0, T]`: its Laplace value at `b` is `e^{−λ(x+δb)}`, while §1.1's moments give variance
  `2b(δb + 2x) > 0`. At `T = 0` only `a = b = 0` is tested, and the constant `x` satisfies both
  the hypotheses and `IsBESQLaw P δ x 0`.

Route. First replace `Z` by a process indistinguishable from it that is continuous on `[0, T]`
for every `ω` and measurable at each level (possible since each `Z_h` is a.e. measurable and almost
every path is continuous); `IsBESQLaw` and the hypotheses are unchanged. Let `𝒢` be the null
augmentation of the natural filtration of `Z` (StochasticCalculus §0.3). The hypotheses, with `G`
ranging over indicators of past events, say that `N_h = Z_h − x − δh` and `N_h² − 4∫_0^h Z_s ds` are
`𝒢`-martingales on `[0, T]` (`∫_0^h Z ds` is integrable since `E Z_s = x + δs`, the first identity
with `G = 1`). So `N` is a continuous martingale with bracket `4∫_0^h Z_s ds` (StochasticCalculus
§4.1, uniqueness of the bracket; §2.4 for the continuous version). Fix `a < b ≤ T` and `λ > 0`, and
put `φ(s) = λ/(1 + 2λ(b − s))` on `[a, b]`, so `φ′ = 2φ²`. Itô's formula (StochasticCalculus §5.1,
`C²` in the martingale `N` and `C¹` in time) for `F(s, n) = exp(−φ(s)(x + δs + n) + δ∫_a^s φ)` gives
`dF = F · (−φ′Z − φδ + ½φ² · 4Z + δφ) ds − Fφ dN = −Fφ dN`, since `φ′ = 2φ²`. As `Z ≥ 0`,
`0 ≤ F ≤ exp(δ∫_a^b φ)` when `δ ≥ 0` and `0 ≤ F ≤ 1` when `δ < 0`, so the local martingale
`F(s, N_s)` is bounded, hence a martingale on `[a, b]` (StochasticCalculus §2.4). With
`∫_a^b φ = ½log(1 + 2λ(b − a))` this is `E[e^{−λZ_b} | 𝒢_a] = (1 + 2λ(b − a))^{−δ/2} exp(−φ(a)Z_a)`;
multiplying by `G` and integrating (monotone convergence for unbounded `G ≥ 0`) gives the identity
of §1.1. For `a = b` the identity is trivial.

### 1.3 Solutions of the squared Bessel equation

Let `β` be a Brownian motion relative to a filtration `F`, `δ ≥ 0` and `x ≥ 0`, and let `Z` be
continuous and adapted with `Z_t = x + δt + ∫_0^t 2√(Z_s) dβ_s` for all `t` almost surely, the
integral being Tau Ceti's Itô integral of an integrand equal to `2√Z` almost everywhere on each
`(0, T] × Ω`. Then `IsBESQLaw P δ x ∞ Z` (`isBESQLaw_of_sde`). This target is upstreamed: its
content (nonnegativity of solutions and the Laplace transition) is proved in PaperLib for the
Feller equation `dX = c dt + √(2aX⁺) dW`, of which this is the case `a = 2`, `c = δ` (Scope),
for square-integrable solutions; this target does not assume square integrability, and the route
below derives the moments from its hypotheses.

*Needs:* §1.2; StochasticCalculus §2.2, §3.2, §3.4, §4.1, §5.1.

**Checks.**

- Negative control (`δ ≥ 0`). With `δ < 0` and `x = 0`, `Z_t = δt` is a solution (its integrand
  `2√(δt)` is `0`), and `Z_1 = δ < 0`.
- Negative control (`x ≥ 0`). With `δ = 0` and `x < 0`, `Z ≡ x` is a solution, and it is
  negative.

Route. *Nonnegativity.* Let `f(z) = (z⁻)³`, a `C²` function with `f′(z) = −3(z⁻)²` and
`f″(z) = 6z⁻`. By Itô's formula (StochasticCalculus §5.1) for the continuous semimartingale `Z` with
bracket `∫ 4Z⁺ ds` (StochasticCalculus §4.1),
`f(Z_t) = ∫_0^t f′(Z)·2√(Z⁺) dβ + ∫_0^t f′(Z)δ ds + ½∫_0^t f″(Z)·4Z⁺ ds`. The products `f′(z)√(z⁺)`
and `f″(z)z⁺` vanish for every real `z`, so `f(Z_t) = −3δ∫_0^t (Z_s⁻)² ds ≤ 0`; hence `Z_t⁻ = 0` for
all `t` almost surely. *Moments.* For `τ_n = inf{t : Z_t ≥ n}`,
`E Z_{t∧τ_n} = x + δE(t∧τ_n) ≤ x + δt` (StochasticCalculus §§3.2, 3.4, the stopped integral of a
bounded integrand is a martingale), so by Fatou `E Z_t ≤ x + δt`. Then `E∫_0^t 4Z ds < ∞`, so
`N = Z − x − δt` is a square-integrable martingale with bracket `4∫_0^t Z ds` (StochasticCalculus
§3.2 isometry, §4.1) and `N² − 4∫Z` is a martingale (Doob's `L²` inequality, StochasticCalculus
§2.2, dominates the stopped processes). Both martingale identities of §1.2 hold relative to `F`,
hence relative to the smaller past of `Z`, and `Z_t ∈ L²` since `E N_t² = 4∫_0^t E Z_s ds`. §1.2
gives the conclusion.

### 1.4 Squared norms of Brownian motion

For `d ∈ ℕ`, a `d`-dimensional Brownian motion `W = (W_1, …, W_d)` (Tau Ceti's
`IsBrownianVector`) and `x ∈ ℝ^d`, `Z_h = Σ_i (x_i + W_i(h))²` satisfies
`IsBESQLaw P d |x|² ∞ Z` (`isBESQLaw_sum_sq`; Mörters–Peres, Lemma 12.16 and the transition used
in Lemma 6.35, for `d = 2`; Proved here for every `d`).

*Needs:* §1.1; Mathlib `ProbabilityTheory.gaussianReal`; Tau Ceti
`TauCeti.Probability.IsBrownianVector`.

**Checks.**

- `d = 1`, `x = 0`: `E e^{−λW_h²} = (1 + 2λh)^{−1/2}`, the identity of §1.1 at `a = 0`.
- `d = 2`, `x = 0`, `h > 0`: `|W_h|²` is exponential with mean `2h`, since `(1 + 2λh)^{−1}` is
  the Laplace transform of that law (at `h = 0` it is the point mass at `0`).
- `d = 0`: `Z ≡ 0`, the first Check of §1.1.

Route. Continuity, nonnegativity and `Z_0 = |x|²` are immediate. Fix `a ≤ b` and put
`k = b − a`. The increments `W_i(b) − W_i(a)` are independent centered Gaussians of variance `k`
and, jointly, independent of `(W_i(c))_{i, c ≤ a}` (independent coordinates, and independent
increments of each coordinate). A functional `G` of `(Z_c)_{c ≤ a}` is a functional of
`(W_i(c))_{i, c≤a}`, so conditioning on that σ-algebra and using, for `y ∈ ℝ` and a standard
Gaussian `ξ`, the completed square `E exp(−λ(y + √k ξ)²) = (1 + 2λk)^{−1/2} exp(−λy²/(1 + 2λk))`
in each coordinate, with `y = x_i + W_i(a)`, gives the identity of §1.1 with `δ = d`.

### 1.5 Additivity

If `Z` and `Z′` on the same probability space satisfy `IsBESQLaw P δ x T Z` and
`IsBESQLaw P δ′ x′ T Z′`, and their paths on `[0, T]` are independent, then
`IsBESQLaw P (δ + δ′) (x + x′) T (Z + Z′)` (`IsBESQLaw.add`; Shiga and Watanabe; Zeitouni,
Lemma 4.1; Proved here).

*Needs:* §1.1.

**Checks.**

- Negative control (independence). For `Z = Z′ = W²`, `W` a standard Brownian motion, each is
  `IsBESQLaw P 1 0 ∞` (§1.4), but `E e^{−λ·2W_h²} = (1 + 4λh)^{−1/2}`, which differs from the
  dimension-2 value `(1 + 2λh)^{−1}` (at `λh = 1`: `5^{−1/2}` against `1/3`).
- Consistency with §1.4: `Σ_i (x_i + W_i)²` is a sum of `d` independent processes of dimension
  `1`, and the dimensions and starting points add.

Route. Continuity, nonnegativity, measurability and the starting value pass to the sum. A
measurable `G ≥ 0` of the path of `Z + Z′` on `[0, a]` is a measurable functional of the pair of
paths. For `G = G_1(Z|_{[0,a]})G_2(Z′|_{[0,a]})`, independence factors
`E[G_1G_2 e^{−λ(Z_b+Z′_b)}]`, the identities for `Z` and `Z′` apply to each factor, the factors
`(1 + 2λk)^{−δ/2}(1 + 2λk)^{−δ′/2} = (1 + 2λk)^{−(δ+δ′)/2}` combine, and independence recombines
the two expectations. For fixed `λ`, `a`, `b`, both sides of the identity, as functions of an
event `E` of the product σ-algebra of the two paths on `[0, a]` with `G = 1_E`, are finite
measures that agree on product events, a π-system generating that σ-algebra; so they agree, and
monotone convergence passes to every measurable `G ≥ 0`.

### Dependencies

§1.1 uses Tau Ceti's finite-dimensional Laplace determinacy; §1.2 uses §1.1 and
StochasticCalculus §§0.3, 2.2, 2.4, 4.1, 5.1; §1.3 uses §1.2 and StochasticCalculus §§2.2, 3.2,
3.4, 4.1, 5.1; §1.4 uses §1.1, Mathlib's Gaussian laws and Tau Ceti's Brownian vectors; §1.5 uses
§1.1.

## Layer 2: Brownian motion above and below a level

### 2.1 The two halves of the path are independent

For a Brownian motion `B` from `0` and a level `x ∈ ℝ`, the glued paths `X^{+,x}` and `X^{−,x}`
(Conventions; `gluedAbove`, `gluedBelow`, built on the clocks `clockAbove`, `clockBelow`) are
independent (`lintegral_gluedAbove_mul_gluedBelow`; Aïdékon–Hu–Shi, Proposition 2.3 and
Corollary 2.4 at `μ = 1`, for `x ≤ 0`, where their process `|B| − L` is a Brownian motion; the
route below covers every level, and the measurability step and the independence computation are
written out here).

API, each fact almost surely and for every `u ≥ 0`, with `M^{+}_t = ∫_0^t 1{B > x} dB` and
`M^{−}_t = ∫_0^t 1{B ≤ x} dB`:

- `A_t^{±,x} → ∞` as `t → ∞`, and there are independent standard Brownian motions `γ^±` with
  `M_t^{±} = γ^±(A_t^{±,x})` for all `t`.
- Skorokhod form above: with `y = (−x)⁺ + γ^+`,
  `X_u^{+,x} = x + y_u + sup_{v≤u} (−y_v)⁺`, and `½L^x_{α_u^{+,x}} = sup_{v≤u}(−y_v)⁺`.
- Skorokhod form below: with `y = (−x)⁻ − γ^−`, `X_u^{−,x} = x − y_u − sup_{v≤u}(−y_v)⁺`, and
  `½L^x_{α_u^{−,x}} = sup_{v≤u}(−y_v)⁺`.
- Local times are read from the glued paths: for `z > x`, `L^z_{α_u^{+,x}}` is the occupation
  density at `z` of `X^{+,x}` on `[0, u]`, `lim_{ε→0} (2ε)⁻¹ Leb{v ≤ u : |X_v^{+,x} − z| < ε}`,
  and `L^x_{α_u^{+,x}}` is its limit as `z ↓ x`; symmetrically below, with `z < x` and `z ↑ x`.

*Needs:* StochasticCalculus §2.4, §3.2, §4.1, §4.3, §5.1, §6.1, §6.2, §6.6, §7.2.

**Checks.**

- Negative control (the time change). Before gluing, the two clocks are not independent:
  `A_1^{+,0} + A_1^{−,0} = 1`, and `A_1^{+,0}` is not almost surely constant. Indeed
  `E A_1^{+,0} = ½` by symmetry, while `E(A_1^{+,0})² = ∫∫ P(B_s > 0, B_t > 0) ds dt` over
  `[0,1]²`, and `P(B_s > 0, B_t > 0) = ¼ + (2π)⁻¹ arcsin √(s/t) > ¼` for `0 < s < t`, so the
  variance is positive; a non-constant variable is not independent of `1` minus itself.
- At `x = 0` both glued paths start at `0`: `X^{+,0}` is a reflected Brownian motion above `0`
  and `X^{−,0}` one below `0`, by the Skorokhod forms with `y = ±γ^±`.

Route. *Clocks.* By the strong Markov property (StochasticCalculus §6.1) and the a.s. finiteness of
hitting times (§6.2), `B` alternately visits `x + 1` and `x − 1` infinitely often; the times spent
above `x` (respectively below `x`) on the successive passages from `x + 1` to `x` (from `x − 1` to
`x`) are independent, identically distributed and positive, so `A^{±,x}_∞ = ∞`. *Brownian motions.*
`M^±` are continuous martingales with brackets `A^{±,x}` (Itô integrals of bounded integrands,
StochasticCalculus §3.2 and §4.1; the integrands are taken predictable, equal to the indicators
`dt × P`-almost everywhere), so the Dambis–Dubins–Schwarz theorem (§7.2) gives Brownian motions
`γ^±` with `M^± = γ^±(A^{±,x})`. *Independence of `γ^+` and `γ^−`.* Let `0 = t_0 < ⋯ < t_m`,
`0 = s_0 < ⋯ < s_n`, `λ_j, μ_k ∈ ℝ`, `f = Σ_j λ_j 1_{(t_{j−1}, t_j]}`,
`g = Σ_k μ_k 1_{(s_{k−1}, s_k]}`. With `ρ_c^± = inf{t : A_t^{±,x} ≥ c}` (stopping times: hitting
times of closed sets by continuous adapted processes, after null augmentation),
`1{c < A_s^{+,x} ≤ d}` and `1_{(ρ_c^+, ρ_d^+]}(s)` differ only at times where `A^{+,x}` is flat,
where `1{B_s > x} = 0` for almost every `s`; so
`∫ 1{c < A^{+,x} ≤ d} dM^+ = M^+_{ρ_d^+} − M^+_{ρ_c^+} = γ^+(d) − γ^+(c)`, and
`∫_0^∞ f(A^{+,x}_s) dM^+_s = Σ_j λ_j(γ^+(t_j) − γ^+(t_{j−1}))`; likewise below. Put
`Y_t = ∫_0^t f(A^{+,x}) dM^+ + ∫_0^t g(A^{−,x}) dM^−` and
`E_t = exp(iY_t + ½∫_0^t f(A_s^{+,x})² dA_s^{+,x} + ½∫_0^t g(A_s^{−,x})² dA_s^{−,x})`. The brackets
of the two integrals are `∫ f(A^{+,x})² dA^{+,x}` and `∫ g(A^{−,x})² dA^{−,x}`, and their
covariation is `∫ f g 1{B > x}1{B ≤ x} ds = 0` (StochasticCalculus §4.3). Itô's formula
(StochasticCalculus §5.1, real and imaginary parts) gives `dE = iE dY`, so `E` is a continuous local
martingale; it is bounded by `exp(½Σ_j λ_j²(t_j − t_{j−1}) + ½Σ_k μ_k²(s_k − s_{k−1}))`, hence a
bounded martingale, and it is constant after `max(ρ^+_{t_m}, ρ^−_{s_n}) < ∞`. Therefore
`E[E_∞] = 1`, which reads
`E exp(iΣ_j λ_j Δγ^+_j + iΣ_k μ_k Δγ^−_k) = exp(−½Σ_j λ_j²Δt_j − ½Σ_k μ_k²Δs_k)`: the increments of
`γ^+` and `γ^−` are jointly Gaussian and independent (Mathlib's characteristic-function uniqueness),
so `γ^+` and `γ^−` are independent (π–λ over finite-dimensional cylinders). *Skorokhod forms.*
Tanaka's formula (StochasticCalculus §6.6, positive part) at `t = α_u^{+,x}`, where `B ≥ x` and
`A^{+,x}_t = u`, gives `X_u^{+,x} − x = (−x)⁺ + γ^+_u + ½L^x_{α_u^{+,x}}`. The last term is
continuous and nondecreasing in `u` (the jumps of `α^{+,x}` span intervals where `B ≤ x`, on which
`L^x` is constant: the occupation density above `x` does not change there, and `L^x` is its limit by
continuity in the level) and grows only when `X^{+,x} = x` (on a time interval where `B ≠ x` the
occupation formula and continuity of `L` in the level keep `L^x` constant). Skorokhod's lemma
(StochasticCalculus §6.6, one-sided reflection map) identifies it. The same with the negative part
gives the form below. *Local times.* For `f ≥ 0` vanishing on `(−∞, x]`,
`∫_0^{α_u^{+,x}} f(B_s) ds = ∫_0^u f(X_v^{+,x}) dv` (change of variables along the clock), so by the
occupation formula and continuity of `L` in the level the density of the right side at `z > x` is
`L^z_{α_u^{+,x}}`. *Conclusion.* By the Skorokhod forms, `X^{+,x}` is almost surely a measurable
functional of `γ^+` and `X^{−,x}` of `γ^−`; independence of `γ^+` and `γ^−` gives the factorization.
Modifying `B` on a null set changes neither side, since `B` is indistinguishable from a version with
continuous paths and measurable coordinates.

### 2.2 Integrals below a level are orthogonal to the path above it

Let `B` be a Brownian motion relative to `F` with a.s. continuous paths, `x′ < x`, `N` the Itô
integral of (an integrand equal almost everywhere to) `1{x′ < B ≤ x}`, and `S` an a.s. finite
stopping time with `E ∫_0^S 1{x′ < B_s ≤ x} ds < ∞`. Then `N_S ∈ L²`, and for every bounded
measurable functional `G` of the glued path `X^{+,x}`,
`E[N_S G(X^{+,x})] = 0` and `E[(N_S² − ∫_0^S 1{x′ < B_s ≤ x} ds) G(X^{+,x})] = 0`
(`integral_stopped_mul_gluedAbove_eq_zero`). This replaces the martingale-measure step of
Aïdékon–Hu–Shi, §3; the argument below is written out here.

*Needs:* §2.1; StochasticCalculus §2.2, §2.4, §3.2, §3.4, §4.1, §4.3, §5.1.

**Checks.**

- `G = 1`: the identities are `E N_S = 0` and `E N_S² = E∫_0^S 1{x′ < B ≤ x} ds`, the optional
  sampling and isometry of the stopped integral.
- With `x′ < x ≤ 0` and `S = τ_r` the second identity at `G = 1` gives
  `E N_{τ_r}² = ∫_{x′}^{x} E L^z_{τ_r} dz = r(x − x′)`, in agreement with the mean `r` of §3.3.

Route. *Integrability.* `N^S` is a martingale with `E N_{t∧S}² = E∫_0^{t∧S} 1{x′ < B ≤ x} ds`
(StochasticCalculus §§3.2, 3.4, isometry for the stopped integrand), bounded in `L²`, so `N_S ∈ L²`
and `E sup_t N_{t∧S}² < ∞` (Doob, StochasticCalculus §2.2). Since the elementary integrals vanish at
time `0`, `N_0 = 0`. *Reduction.* By §2.1, `G(X^{+,x}) = g(γ^+)` almost surely for a bounded
measurable `g` on path space. The set functions `E ↦ E[N_S 1{γ^+ ∈ E}]` and
`E ↦ E[(N_S² − ∫_0^S ⋯) 1{γ^+ ∈ E}]` are finite signed measures on path space; a finite signed
measure on `ℝ^m` whose Fourier transform vanishes is zero (Mathlib's characteristic-function
uniqueness, applied to its positive and negative parts), so by π–λ it suffices to treat
`g(γ^+) = exp(iΣ_j λ_j(γ^+(t_j) − γ^+(t_{j−1})))`. *Exponential martingale.* With `f` as in §2.1,
`Σ_j λ_j Δγ^+_j = ∫_0^∞ f(A^{+,x}_s) dM^+_s` (route of §2.1), and
`E_t = exp(i∫_0^t f(A^{+,x}) dM^+ + ½∫_0^t f(A^{+,x})² dA^{+,x})` is a martingale bounded by
`c = exp(½Σ_j λ_j²(t_j − t_{j−1}))` with `E_∞ = c · g(γ^+)` (route of §2.1 with `g = 0`).
*Orthogonality.* The covariation of `N` and `E` is `∫ iE f(A^{+,x}) 1{B > x} 1{x′ < B ≤ x} ds = 0`
(StochasticCalculus §4.3), so by the product rule `N^S E` is a continuous local martingale,
dominated by `c · sup_t |N_{t∧S}| ∈ L¹`, hence a uniformly integrable martingale, and
`E[N_S E_∞] = E[N_0 E_0] = 0`. Likewise `Q_t = N_{t∧S}² − ∫_0^{t∧S} 1{x′ < B ≤ x} ds` is a local
martingale (StochasticCalculus §4.1), its covariation with `E` is `2∫ N d⟨N, E⟩ = 0`, and `QE` is
dominated by `c(sup_t N_{t∧S}² + ∫_0^S 1{x′ < B ≤ x} ds) ∈ L¹`, so `E[Q_∞ E_∞] = 0`. Dividing by `c`
gives both identities.

### Dependencies

§2.1 uses StochasticCalculus §§2.4, 3.2, 4.1, 4.3, 5.1, 6.1, 6.2, 6.6, 7.2; §2.2 uses §2.1 and
StochasticCalculus §§2.2, 2.4, 3.2, 3.4, 4.1, 4.3, 5.1.

## Layer 3: The Ray–Knight theorems

### 3.1 The first Ray–Knight theorem

Let `L` be a Brownian local time of `B` (`IsBrownianLocalTime`), `a ∈ ℝ` and
`T = inf{t : B_t = −a}`. Then `h ↦ L_T^{h−a}` satisfies `IsBESQLaw P 2 0 a`
(`rayKnight_first`; Mörters–Peres, Theorem 6.28, for `a + B` started at `a` and stopped at `0`;
Aïdékon–Hu–Shi, Theorem 1.1(ii) at `μ = 1`). For `a ≤ 0` the horizon is `0` and the statement
reduces to `L_T^{−a} = 0`.

*Needs:* §§1.2, 2.1, 2.2; StochasticCalculus §0.3, §0.4, §1.3, §3.2, §3.4, §6.2, §6.6.

**Checks.**

- Mean. `E L_T^{h−a} = 2h` for `0 ≤ h ≤ a`, the mean `x + δh` of §1.1 at `δ = 2`, `x = 0`; it
  agrees with the Green function `2 min(a, h)` of Brownian motion from `a` killed at `0`.
- Variance. `Var L_T^{h−a} = 4h²`: §1.1 gives `2h(2h + 0)`, and Kac's moment formula gives
  `2G(a, h)G(h, h) − (2h)² = 2(2h)(2h) − 4h²`.
- `h = a > 0`: `L_T^0` is exponential with mean `2a` (§1.4, `d = 2`).
- `h = 0`: `L_T^{−a} = 0`. For `a ≥ 0`, `B ≥ −a` on `[0, T]`, so the occupation density vanishes
  below `−a` and, by continuity in the level, at `−a`; for `a < 0`, `B ≤ −a` on `[0, T]` and the
  same holds from above.

Route. Replace `B` and `L` by the adapted versions `B̃` and `L̃` of the Conventions, with the
filtration `𝒢` (StochasticCalculus §0.3); the conclusion transfers back. Assume `a > 0` (for
`a ≤ 0`, `L_T^{−a} = 0` by the last Check, and the predicate at horizon `0` reduces to this).
`T` is the hitting time of the closed set `{−a}` by the continuous adapted process `B̃`, a
stopping time (StochasticCalculus §0.4), finite almost surely (§6.2). Write
`Z_h = L_T^{h−a}` and `x_h = h − a ∈ [−a, 0]`.
*Mean.* For `−a ≤ z ≤ 0`, the negative-part Tanaka formula (§6.6) at `T ∧ n` gives
`½E L^z_{T∧n} = E(B_{T∧n} − z)⁻`; as `0 ≤ (B_{T∧n} − z)⁻ ≤ z + a`, dominated and monotone
convergence give `E L_T^z = 2(z + a)`.
*Tanaka at `T`.* `E∫_0^T 1{B ≤ x_h} ds = ∫_{−a}^{x_h} E L_T^z dz = h² < ∞` (occupation formula),
so `∫_0^{T∧n} 1{B ≤ x_h} dB` converges in `L²` and Tanaka's formula at `T`, where
`(B_T − x_h)⁻ = h` and `(−x_h)⁻ = 0`, gives `Z_h = 2h + 2∫_0^T 1{B ≤ x_h} dB`. In particular
`Z_h ∈ L²`, and for `h ≤ h′ ≤ a`, `Z_{h′} − Z_h − 2(h′ − h) = 2∫_0^T 1{x_h < B ≤ x_{h′}} dB`.
*The past is read below `x_h`.* For `y ≤ h`, `Z_y = L_T^{x_y}` with `x_y ≤ x_h`. Since `B_T = −a`,
`α^{−,x_h}` maps `A_T^{−,x_h}` back to `T`, and `A_T^{−,x_h} = inf{u : X_u^{−,x_h} = −a}` (before
`T`, `B` hits `−a` only while at or below `x_h`). By the last API fact of §2.1, every `Z_y`,
`y ≤ h`, is almost surely a measurable functional of `X^{−,x_h}`.
*Orthogonality.* Apply §2.2 to the Brownian motion `−B` with levels `−x_{h′} < −x_h` and
`S = T`: the integrands `1{−x_{h′} < −B ≤ −x_h}` and `1{x_h < B ≤ x_{h′}}` differ only when `B`
is at one of two levels, a Lebesgue-null set of times (occupation formula), and the path of `−B`
glued above `−x_h` is `−X^{−,x_h}` almost surely, for the same reason. The energy is
`∫_{x_h}^{x_{h′}} E L_T^z dz < ∞`. With
`∫_0^T 1{x_h < B ≤ x_{h′}} ds = ∫_h^{h′} Z_y dy` (occupation formula), §2.2 gives, for every
bounded measurable `G` of `(Z_y)_{y≤h}`, `E[(Z_{h′} − Z_h − 2(h′ − h))G] = 0` and
`E[((Z_{h′} − Z_h − 2(h′ − h))² − 4∫_h^{h′} Z_y dy)G] = 0`. The first identity also holds with
`G` replaced by `(Z_h − 2h)G`: it holds for the bounded functionals `(min(Z_h, n) − 2h)G`, and
dominated convergence applies since `Z_h` and `Z_{h′} − Z_h` are in `L²`. Adding twice that
identity to the second gives the second identity of §1.2 with `δ = 2`, `x = 0`.
*Conclusion.* `Z` is continuous (joint continuity of `L`), nonnegative, `Z_0 = 0` (Checks), and
§1.2 with horizon `a` gives the theorem.

### 3.2 Ray's theorem

For a Brownian motion `B` with local time `L`, `a ∈ ℝ` and `T_a = inf{t : B_t = a}`, almost
surely `L^x_{T_a} > 0` for every `0 ≤ x < a` (`rayKnight_ray`; Mörters–Peres, Theorem 6.38).

*Needs:* §§1.1, 1.4, 3.1; StochasticCalculus §1.2, §6.4.

**Checks.**

- The level `a` itself is excluded: `L^a_{T_a} = 0`. For `a ≥ 0`, `B ≤ a` on `[0, T_a]`, so the
  occupation density vanishes above `a` and, by continuity in the level, at `a`; for `a < 0`,
  `B ≥ a` there and the same holds from below.
- For `a ≤ 0` the statement is empty.

Route. Let `a > 0`. The process `−B` is a Brownian motion with local time `(t, z) ↦ L_t^{−z}`
(occupation formula with `f(−·)`), and its first hitting time of `−a` is `T_a`. By §3.1 for
`−B`, `Z_y = L^{a−y}_{T_a}` satisfies `IsBESQLaw P 2 0 a`. On a probability space carrying a
planar Brownian motion `W` (a product of two copies of Wiener measure, StochasticCalculus §1.2),
`|W|²` satisfies `IsBESQLaw 2 0 ∞` (§1.4). By §1.1 the two processes have the same
finite-dimensional laws on `[0, a]`; both are almost surely continuous there, so the event
`{∃ y ∈ (0, a] : Z_y = 0} = ⋃_k {inf_{y ∈ [1/k, a] ∩ ℚ} Z_y = 0}`, the union over the positive
integers `k` with `1/k < a` (so that each window is a nondegenerate interval and its rational
points are dense in it), has the same probability for both. For `|W|²` it is `0`: planar
Brownian motion from `0` does not return to `0` at a positive time (StochasticCalculus §6.4,
`d = 2`; the coordinate predicates of Tau Ceti and of
StochasticCalculus agree, both asking for independent coordinates satisfying `IsBrownianReal`).
So almost surely `L^x_{T_a} = Z_{a−x} > 0` for `0 ≤ x < a`.

### 3.3 The second Ray–Knight theorem

For a Brownian motion `B` with local time `L`, `r ≥ 0` and `τ = inf{t : L_t^0 > r}`, both
`h ↦ L_τ^{−h}` and `h ↦ L_τ^{h}` satisfy `IsBESQLaw P 0 r ∞` (`rayKnight_second`;
Aïdékon–Hu–Shi, Theorem 1.1(i) at `μ = 1`; Mörters–Peres state it in the notes to Chapter 6).

*Needs:* §§1.2, 2.1, 2.2; StochasticCalculus §0.3, §0.4, §1.3, §3.2, §3.4, §6.1, §6.6.

**Checks.**

- `r = 0`: `τ = 0` almost surely (route, `L_t^0 > 0` for `t > 0`), and both processes are `0`,
  the squared Bessel law of dimension `0` from `0`.
- Mean and variance. `E L_τ^{−h} = r` and `Var L_τ^{−h} = 4rh` (§1.1 at `δ = 0`).
- Absorption. Letting `λ → ∞` in `exp(−λr/(1 + 2λh))` gives `P(L_τ^{−h} = 0) = e^{−r/(2h)}`
  for `h > 0`; as `L_τ^{−h} = 0` exactly when `B` stays above `−h` up to `τ`,
  `P(inf_{s≤τ} B_s > −h) = e^{−r/(2h)}`, the rate `1/(2h)` of excursions below `0` reaching
  `−h` per unit of local time in this normalization.
- Negative control (`r ≥ 0`). For `r < 0`, `τ = 0` and both processes are `0`, which does not
  start at `r`.

Route. *Versions.* Replace `B` and `L` by the adapted versions `B̃` and `L̃` of the Conventions;
the conclusion transfers back. The filtration `𝒢` is right-continuous (StochasticCalculus §6.1),
so the first entry times `ρ = inf{t : L̃_t^0 > 0}` and `τ` of the continuous adapted process
`L̃^0` into the open sets `(0, ∞)` and `(r, ∞)` are stopping times (StochasticCalculus §0.4).
*The random time.* `L_t^0 > 0` for every `t > 0` almost surely: Tanaka's formula
makes `|B_{t∧ρ}| = ∫_0^{t∧ρ} sgn(B) dB` a nonnegative continuous local martingale from `0`,
hence `0`, so `B = 0` on `[0, ρ]` and `ρ = 0`. By Brownian
scaling (Mathlib's `IsBrownianReal.smul` and the occupation formula, `L^0_c` has the law of
`√c L^0_1`), `P(sup_t L_t^0 ≤ r) ≤ P(L^0_1 ≤ r/√c) → P(L^0_1 = 0) = 0`, so `τ < ∞`
almost surely. `L^0` grows only when
`B = 0` (on an interval where `B ≠ 0`, the occupation formula and continuity of `L` in the level
keep `L^0` constant), so `B_τ = 0` and `L^0_τ = r`.
*Mean bound.* For every `z`, `E L^z_{τ∧n} = E|B_{τ∧n} − z| − |z| ≤ E|B_{τ∧n}| = E L^0_{τ∧n} ≤ r`
(Tanaka at the bounded stopping time `τ ∧ n`), so `E L_τ^z ≤ r` by monotone convergence.
*Tanaka at `τ`.* Write `Z_h = L_τ^{−h}`. For `−h′ ≤ −h ≤ 0`, the negative-part Tanaka formula
at levels `−h` and `−h′` and the bounded time `τ ∧ n` gives
`½(L^{−h′}_{τ∧n} − L^{−h}_{τ∧n}) = (B_{τ∧n} + h′)⁻ − (B_{τ∧n} + h)⁻ − ∫_0^{τ∧n} 1{−h′ < B ≤ −h} dB`.
As `n → ∞`, `B_{τ∧n} → B_τ = 0`, the local times converge, and the integrals converge in `L²`,
their energy being at most `∫_{−h′}^{−h} E L_τ^z dz ≤ r(h′ − h)` (occupation formula and the mean
bound). So `Z_{h′} − Z_h = −2∫_0^τ 1{−h′ < B ≤ −h} dB`, and with `Z_0 = r`, `Z_h ∈ L²`.
*The past is read above `−h`.* For `y ≤ h`, `Z_y = L_τ^{−y}` with `−y ≥ −h`. For `h > 0`, as in
Aïdékon–Hu–Shi, §4, `A_τ^{+,−h} = inf{u : L^0_{α_u^{+,−h}} > r}` and `α^{+,−h}` maps it back to
`τ` (`B_τ = 0 > −h`); by the last API fact of §2.1 each `Z_y`, `y ≤ h`, is almost surely a
measurable functional of `X^{+,−h}`. For `h = 0` the past is the constant `Z_0 = r`.
*Orthogonality.* §2.2 with `x = −h`, `x′ = −h′` and `S = τ` (energy at most `r(h′ − h)`),
together with `∫_0^τ 1{−h′ < B ≤ −h} ds = ∫_h^{h′} Z_y dy`, gives both identities of §1.2 with
`δ = 0`, `x = r`, as in §3.1 (with the same truncation of `Z_h`).
*Conclusion.* `Z` is continuous and nonnegative with `Z_0 = r`, and §1.2 with horizon `∞` gives
the first statement. The second is the first for `−B`, whose local time is `(t, z) ↦ L_t^{−z}`
and whose `τ` is the same.

### 3.4 The two sides are independent

In the setting of §3.3, `h ↦ L_τ^{−h}` and `h ↦ L_τ^{h}` are independent
(`rayKnight_second_indep`; Aïdékon–Hu–Shi, Corollary 2.4 at `μ = 1`, which is §2.1 at `x = 0`).

A corollary outside the target, not used by any section: with §3.3 and §1.5, the sum
`h ↦ L_τ^{h} + L_τ^{−h}`, the occupation density of `|B|` at level `h > 0` up to `τ`, has the
squared Bessel law of dimension `0` from `2r`.

*Needs:* §§2.1, 3.3; StochasticCalculus §6.6.

**Checks.**

- `r = 0`: both processes are `0` and the factorization is trivial.
- Covariance. Independence gives `E[L_τ^{h}L_τ^{−h}] = r²`, so the sum has variance
  `2 · 4rh = 4(2r)h`, the variance of the squared Bessel law of dimension `0` from `2r`.

Route. Work with a version of `B` with continuous paths and measurable coordinates, as in §2.1
(the factorization is unchanged by indistinguishable replacements). Let `r > 0`. For a level
`z > 0`, `L_τ^z = L^z_{α^{+,0}_σ}` with
`σ = A_τ^{+,0} = inf{u : L^0_{α_u^{+,0}} > r}`, and `L^0_{α_u^{+,0}}` is the limit as `z ↓ 0` of
the occupation densities of `X^{+,0}` (last API fact of §2.1); so `h ↦ L_τ^h` is almost surely a
measurable functional of `X^{+,0}`. The same argument below `0`, with
`inf{u : L^0_{α_u^{−,0}} > r}`, makes `h ↦ L_τ^{−h}` a measurable functional of `X^{−,0}`.
§2.1 at `x = 0` gives the
factorization.

### Dependencies

§3.1 uses §§1.2, 2.1, 2.2 and StochasticCalculus §§0.3, 0.4, 1.3, 3.2, 3.4, 6.2, 6.6; §3.2
uses §§1.1, 1.4, 3.1 and StochasticCalculus §§1.2, 6.4; §3.3 uses §§1.2, 2.1, 2.2 and
StochasticCalculus §§0.3, 0.4, 1.3, 3.2, 3.4, 6.1, 6.6; §3.4 uses §§2.1, 3.3 and
StochasticCalculus §6.6.

## Scope and ownership

Owned here: the squared Bessel law predicate and the targets of Layers 1–3. The statements are
for standard Brownian motion from `0`; other starting points are translations of the level.

Not treated here: existence and pathwise uniqueness for the squared Bessel equation (proved in
PaperLib, below; no target here needs them), hitting of `0` by squared Bessel processes,
squared Bessel bridges, Ray–Knight theorems for diffusions other than Brownian motion, and the
downcrossing representation of local time (Mörters–Peres, Theorems 6.1 and 6.19, whose route to
the first theorem is an alternative to §3.1). Brownian local time itself, its Tanaka formula and
the Skorokhod reflection maps are StochasticCalculus §6.6; local times of general
semimartingales are not used.

Relation to StableHeightProcess. StableHeightProcess §3.6 proves the Ray–Knight theorem for the
height process of the spectrally positive `α`-stable process, `1 < α < 2`, and leaves `α = 2`
to its Checks. This roadmap is the Brownian counterpart; neither roadmap uses the other. The
corollary of §3.4 recovers the `α = 2` Check of StableHeightProcess §3.6, where `X = √2 B`,
`u_b(λ) = λ/(1 + bλ)`, and the local times `Z_a` of the height `X − I` at the first passage
`T_r` of `X` below `−r` have the transitions
`E[e^{−λZ_b} | Z_c, c ≤ a] = exp(−λZ_a/(1 + λ(b − a)))`.
For a standard Brownian motion `β`, Tanaka's formula and Skorokhod's lemma write
`(|β|, L^0(β))` as `(W − I^W, −I^W)` for the Brownian motion `W = ∫ sgn(β) dβ`, the same
functional of `W` as `(B − I^B, −I^B)` of `B`. So the height `√2(B − I^B)` has the law of `√2|β|`,
`T_r` corresponds to `τ_{r/√2}` of `β`, and `Z_a` has the law of `2^{−1/2}S_{a/√2}`, where
`S_h = L^h_τ + L^{−h}_τ` is the sum of §3.4 at `r/√2`, of dimension `0` from `√2 r`; the
transition of `S` over `(b − a)/√2` at `λ/√2` is the one displayed.

No consumer of this roadmap is recorded.

Prior formalization. google-deepmind/formal-papers (Apache 2.0), directory
`PaperLib/Probability/Diffusion/SquaredBesselCIR/`, proves, for
`dX = (bX + c) dt + √(2a max(X, 0)) dW`: strong existence
(`ProbabilityTheory.exists_isFellerBranchingSDE`), Yamada–Watanabe pathwise uniqueness
(`ProbabilityTheory.indistinguishable_of_isFellerBranchingSDE`), nonnegativity for `a ≥ 0`, `c ≥ 0`
and `X₀ ≥ 0` almost surely (`ProbabilityTheory.IsFellerBranchingSDE.ae_nonneg`; its solutions,
`IsFellerBranchingSDE`, are square-integrable Itô processes); for nonnegative
continuous square-integrable Itô solutions with `b = 0` and `a, c ≥ 0`, the identity
`∫_A e^{−λX_u} dP = Φ ∫_A e^{−ψX_s} dP` for `s ≤ u`, `λ > 0` and every event `A` of the filtration
at `s` (`ProbabilityTheory.setIntegral_fellerLaplace_eq_of_isL2ItoProcess`; at `a = 2`, `c = δ`,
`Φ = (1 + 2λ(u − s))^{−δ/2}` and `ψ = λ/(1 + 2λ(u − s))`, the conditional Laplace transform of §1.1)
and its finite-dimensional form (`ProbabilityTheory.fellerExpIdentity_of_isL2ItoProcess`); and
path-law uniqueness from that identity for laws on Skorokhod space started at `0`
(`ProbabilityTheory.measure_eq_of_feller_exp_martingale`). §1.3 restates the nonnegativity and the
transition identity at `a = 2`, `b = 0`, `c = δ` in this roadmap's law-level shape, with the initial
condition `x ≥ 0` and without assuming square integrability (its route derives the moments from its
own hypotheses), and §1.1 proves uniqueness for every starting point and horizon; neither imports
PaperLib, which is not a dependency of Tau Ceti. Public Lean libraries also contain discrete
Ray–Knight identities: an isomorphism theorem for random walks on finite graphs
(nitromannitol/Lattice-Probability, leobon12/lean-formalizations, `P2RayKnight.lean`) and a
two-state chain statement (google-deepmind/formal-papers-2022, `identDistrib_twoState_rayKnight`).
They are different statements and nothing here uses them. No public Lean library known to us has
Brownian local time or a Brownian Ray–Knight theorem.

## Exact supplier contracts

### From Mathlib

- `IsBrownianReal` (`Mathlib/Probability/BrownianMotion/Basic.lean`): Gaussian
  finite-dimensional laws, `B_0 = 0` and a.s. continuous paths; `IsBrownianReal.smul` (Brownian
  scaling, §3.3) and `IsBrownianReal.neg` (§§3.2, 3.3).
- `MeasureTheory.Measure.ext_of_charFun`
  (`Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`): finite measures on a
  finite-dimensional space with equal characteristic functions are equal (§§2.1, 2.2).
- `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`):
  the Gaussian laws of the increments (§1.4).
- `MeasureTheory.lintegral_congr_ae`: lower integrals of a.e. equal functions agree, with no
  measurability hypothesis (version independence of the statements).

### From Tau Ceti

- `TauCeti.Probability.timeMeasure` (`TauCeti/Probability/Process/TimeMeasure.lean`): Lebesgue
  measure on `(0, T]` in `ℝ≥0`.
- `TauCeti.Probability.IsFilteredPreBrownianReal`
  (`TauCeti/Probability/BrownianMotion/Filtered.lean`): Brownian laws, adaptation and
  independence of increments from the past (§§1.3, 2.2).
- `TauCeti.Probability.IsItoIntegral`
  (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`): the Itô integral of a
  predictable integrand, with a.s. continuous paths (§§1.3, 2.2).
- `TauCeti.Probability.IsBrownianVector` (`TauCeti/Probability/BrownianMotion/Vector/Basic.lean`):
  independent coordinates satisfying `IsPreBrownianReal`, with a.s. continuous paths (§1.4).
- `TauCeti.Probability.identDistrib_iff_forall_lintegral_exp_sum_eq`
  (`TauCeti/Probability/Moments/LaplaceDeterminacy/Multivariate.lean`): two a.e. measurable
  random vectors in `[0, ∞]^ι`, `ι` finite, on finite measure spaces, are identically distributed
  exactly when their Laplace transforms agree at every vector of nonnegative integers (§1.1).

### From TauCetiRoadmap.StochasticCalculus

- §0.3: `ambientNullAugmentation`, the null augmentation of a filtration (§§1.2, 3.1, 3.3, and
  the adapted versions of the Conventions).
- §0.4: hitting times of closed sets by everywhere-continuous adapted processes are stopping
  times, and first entry times into open sets are stopping times for a right-continuous
  filtration (§§3.1, 3.3).
- §1.2: `exists_wienerMeasure`, Wiener measure (a planar Brownian motion as a product, §3.2).
- §1.3: natural-filtration and null-augmentation adapters for filtered Brownian motion
  (the adapted versions of the Conventions; §§3.1, 3.3).
- §6.1: `brownian_strongMarkov` (§2.1) and `brownian_natural_augmentation_isRightContinuous`,
  right continuity of the null-augmented natural filtration (§3.3).
- §2.2: Doob's `L²` maximal inequality; §2.4: continuous versions of local martingales, and the
  martingale property of bounded and of dominated local martingales (through Tau Ceti's
  `TauCeti.Probability.Martingale.Local.Dominated`).
- §3.2: `itoIntegral_isometry` and `itoIntegral_localMartingale`, the martingale property and
  isometry of Itô integrals; §3.4: localization and stopping of integrands and integrals.
- §4.1: `IsQuadraticVariation`, existence and uniqueness of the bracket of a continuous local
  martingale, brackets of Itô integrals; §4.3: covariation, the product rule and
  `[∫H dM, ∫K dN] = ∫HK d[M, N]`.
- §5.1: Itô's formula for `C²` functions of continuous local martingales and `C¹` functions of
  continuous adapted processes of finite variation, with complex real/imaginary formulations.
- §6.2: `brownian_hitting_laplace`, every level is hit in finite time almost surely.
- §6.4: `brownian_point_polar`, points are polar for Brownian motion in dimension `d ≥ 2`.
- §6.6: `exists_brownian_localTime` (the adapted versions of the Conventions), a jointly
  continuous local time with occupation density with respect to Lebesgue measure and Tanaka's
  formula with `sgn 0 = 0`; the positive-part formula with correction `½L`; the one-sided
  Skorokhod reflection map.
- §7.2: `dambisDubinsSchwarz`, a centered continuous local martingale with bracket tending to
  infinity is a Brownian motion run at its bracket, for all times almost surely.

## References

- Peter Mörters and Yuval Peres, *Brownian Motion*, Cambridge University Press, 2010; author
  copy https://www.mi.uni-koeln.de/~moerters/book/book.pdf — Theorem 6.28 (statement of the first
  Ray–Knight theorem), Theorem 6.38 (Ray's theorem), Theorems 6.1 and 6.19 (downcrossings and
  Trotter's theorem), Lemmas 6.35 and 12.16, Chapter 6 notes.
- Elie Aïdékon, Yueyun Hu and Zhan Shi, *An infinite-dimensional representation of the
  Ray–Knight theorems*, arXiv:2012.01761v1 — Theorem 1.1, Proposition 2.3, Corollary 2.4, §4.
- Ofer Zeitouni, *Lecture 2: Brownian local time and Ray–Knight theorems*, lecture notes,
  https://cims.nyu.edu/~zeitouni/lecture2.pdf — §4, Lemmas 4.1 and 4.2 (additivity; Lemma 4.2
  as printed gives the sum the dimension `δ′`, which should read `δ + δ′`).
- Tokuzo Shiga and Shinzo Watanabe, *Bessel diffusions as a one-parameter family of diffusion
  processes*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 27 (1973), 37–46 (additivity; cited
  through Zeitouni).
