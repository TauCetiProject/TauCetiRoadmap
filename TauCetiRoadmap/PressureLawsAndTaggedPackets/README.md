# Roadmap: pressure laws and tagged packets

**Summary.** This roadmap builds the setting, the interfaces and the analytic half of a calculus of
pressure laws and tagged packets aimed at the zeros of Dedekind zeta functions; the calculus comes
from a machine-written, unrefereed manuscript and its formal library. The setting runs from
*scenes* and *frames*, cut into *cells* and measured by a Gaussian measure Λ, through signal models
over `ℂ_p`, two-sided ghost sequences and *worlds*, to *setups* of desks over a number field and
batches of tagged signals with their excess over a band. The interfaces (world rules and the tag
rule, pressure laws, harvest, rebates, Gaussian coupons, engines, caps, the coarse input,
calibration, destruction and packet estimates) are conditions on setups, stated here as
hypotheses; their instances are the subject of planned Parts II and III.

The headline theorems are these.

- *The completed zeta function as a measure.* For every number field `K` of degree `n`, the function
  `ξ_K(s) = pole_K + s(s − 1)(ray_K(s) + ray_K(1 − s))`, built from the image of the theta weight
  under the degree map, is entire and equals `2^(−n)` times the entire completion of the Dedekind
  zeta function. So "every zero of `ξ_K` lies on `Re s = 1/2`" is the extended Riemann hypothesis
  for `K`, and for `ℚ` the Riemann hypothesis.
- *An explicit formula for indicator weights.* For every `K` and `0 < x ≤ 1`, the sum over the zeros
  `ρ` of `(x^ρ + x^(1−ρ) − 1 − x)/(2ρ(1 − ρ))` is an elementary function of `x`, fixed by the
  signature and the discriminant, plus `Σ log N𝔭 · max(N𝔭^(−j) − x, 0)`. For totally complex `K` and
  a band `(a, b)` with `b ≤ 2a`, the four-corner kernel of the band is `2n` times an explicit target.
- *A zero criterion.* For every `K` and bands `A`, `B`, the zeros of `ξ_K` lie on `Re s = 1/2`
  exactly when the four-corner kernel `t ↦ kernel_K(A, B; 0, t)` grows more slowly than every
  exponential; an upper bound of that kind suffices alone, and a lower bound when `ξ_K` has no real
  zero. Hence a *shadow*, a uniform lower bound for the low diagonal plus the pair sums of kernels,
  places the zeros of `ξ_ℚ` and `ξ_K` on the line, and its height is nonnegative.
- *Destruction.* Under the world rules and the tag rule, a setup over a number field satisfying the
  pressure laws, harvest and rebates has caps at every Galois field and, for every Galois totally
  complex field, turns the coarse input into calibration and `abs(θ(e^x) − e^x) ≤ C e^(x/2)(1 + x)²`.

The roadmap rests on LFunctions (the completed Dedekind zeta function, theta inversion),
ZerosOfLFunctions (the entire completion, location and summability of zeros),
RiemannHypothesisStatementsAndConsequences (the extended Riemann hypothesis) and
RankAndOrderOfVanishing (the effective prime count). Tau Ceti's first Riesz explicit formula and its
one-sided Landau theorem carry the explicit formula and the zero criterion.

Below, Layer 1 builds the setting and Layer 2 states the interfaces and derives caps from the
pressure laws and rebates; Layer 3 builds `ξ_K` from the theta weight, relates it to the Dedekind
zeta function and proves the explicit formula; Layer 4 proves the zero criterion; Layer 5 treats the
merge inequality, shadows, calibration and destruction.

## Conventions

- **Fields.** `F`, `K`, `L` are number fields; wherever a setup quantifies over number fields, they
  are types in the lowest universe. `n_K = [K : ℚ]`, `r₁`, `r₂` the numbers of real and complex
  places, `d_K` the discriminant, `h_K`, `Reg_K`, `w_K` the class number, regulator and number of
  roots of unity;
  `wt_K = 1/n_K` and `R_K = log abs(d_K)/n_K` (the *root discriminant logarithm*).
- **Embeddings.** `Arch K` is the set of ring maps `K → ℂ` (embeddings, `n_K` of them, not places).
  For `σ ∈ Arch K` and `x ∈ K`, the *Hartley coordinate* is `har_σ(x) = Re σ(x) + Im σ(x)`. A
  *finite place* of `K` at `p` is a pair `v = (p, ι_v)` with `p` prime and `ι_v : K → ℂ_p` a ring
  map, `ℂ_p` Mathlib's `PadicComplex p`; distinct embeddings over the same prime ideal are distinct
  finite places.
- **Bands.** A band is a pair `(a, b)` with `0 < a < b` (the structure `Band`);
  `ℓ_b = log(b/a)` and `μ_b = 1/a − 1/b` are `Band.ell` and `Band.mu`, `c·b = (ca, cb)` for `c > 0`
  (for `c = e^i` this is `Band.shift`), and `b′` lies *inside* `b` when `a < a′` and `b′ < b`. The
  reference band `refBand` is `(1, 3/2)`.
- **Logarithmic counts.** `log#X` is the logarithm of the number of elements of a finite set `X`,
  and `rangeLog f = log#(range f)` for a map `f` with finite range.
- **Limits.** "For all large `x`" is Mathlib's filter `atTop`; "frequently" is its frequently.
- **Gamma factors.** `Γ_ℝ(s) = π^(−s/2) Γ(s/2)` and `Γ_ℂ(s) = 2(2π)^(−s) Γ(s)` (Mathlib
  `Complex.Gammaℝ`, `Complex.Gammaℂ`); `γ` is the Euler–Mascheroni constant (Mathlib
  `Real.eulerMascheroniConstant`). The witness is the residue of the completed Dedekind zeta
  function of `ℚ(i)` at `1`, `2^(r₁+r₂) h R/w = 1/2`, which equals `√4 · Γ_ℂ(1) · π/4` with
  `Γ_ℂ(1) = 1/π`.
- **Zeros with multiplicity.** A zero of an entire function `f` that is not identically zero is
  counted with the natural truncation of its analytic order (Mathlib `analyticOrderNatAt`). The
  *spectrum* of `K` (3.2) is the family of zeros of `ξ_K`, each repeated as often as its
  multiplicity; a sum "over the spectrum" counts each zero with its multiplicity.
- **The prime count.** `θ` is Mathlib's `Chebyshev.theta`; `P(σ)` is the statement of
  RankAndOrderOfVanishing §4.1: some `C > 0` has `abs(θ(y) − y) ≤ C y^σ (1 + log y)²` for every
  `y ≥ 1`. With `y = e^x`, `P(1/2)` reads `abs(θ(e^x) − e^x) ≤ C e^(x/2)(1 + x)²` for every `x ≥ 0`.
- **The Teichmüller parameter.** Every statement of Layers 1 and 2 involving the element `ξ` of
  1.4 holds for every Teichmüller lift `ϖ` of `p` (1.4), fixed once for each prime.
- **Sources.** The manuscript OAI26RHE and its formal library OAI26lib are cited by printed number
  and by path and declaration under `lean/OAI/NumberTheory/RankCircuits`; both are machine-written
  and unrefereed. Library declarations of OAI26lib are named in plain type, not as Lean names of
  this roadmap.

## Layer 1: frames, worlds, flows and desks

The geometric and arithmetic setting: momentum spaces and their cells, the measure Λ, signal models
over `ℂ_p`, rings of two-sided ghost sequences, worlds, tests and flows, setups of desks over a
number field, batches and their excess.

### 1.1 Scenes, frames and cells

A *scene* is a type `Y` with a point `0` and a scaling `t·y` by real numbers, together with a class
of *apartments*: maps `a : E → Y` from finite-dimensional real inner product spaces `E` with
`a(0) = 0` and `a(tv) = t·a(v)` for `t ≥ 0`, such that `a ∘ ι` is an apartment for every apartment
`a : E → Y` and every linear isometric embedding `ι : E′ → E`, and every point of `Y` lies on the
image of an apartment from a one-dimensional space. A *frame* `F` of the scene is an apartment
`a : E → Y`; its *momentum space* is `M_F = ℝ ⊕ E` with the orthogonal-sum inner product, `q₁` the
first (horizontal) coordinate, `site_F(q) = (q₁, a(q₂)) ∈ ℝ × Y`, and
`slab_F(b) = {q : a < q₁ < b}` for a band `b`. The *cells* of `M_F` form the smallest family that
contains `M_F` and `∅` and contains `U ∩ {⟨x, ·⟩ < c}` whenever it contains `U`, `x ≠ 0` and `c` is
real with `c ≠ 0` if `0 ∈ U`; that last set is the *cut* of `U` by `(x, c)`. A set is *horizontally
bounded* if it lies in some `{a < q₁ < b}`, and *positive* if moreover `a > 0`. (OAI26lib:
Scene.lean, Scene; Spectrum/Cell.lean, IsCell.)

- Every cell is open and convex; the intersection of two cells is a cell (cut the first by the
  half-spaces of the second in their order: a stage of the second that avoids `0` makes the
  intersection avoid `0`).
- `t·U` is a cell for every cell `U` and `t > 0`; `slab_F(b)` is a positive cell for every band.
- A cell that does not contain `0` lies in an open half-space `{⟨x, ·⟩ < c}` with `x ≠ 0` and
  `c < 0`, hence avoids a neighbourhood of `0`.

*Needs:* Mathlib `InnerProductSpace`, `FiniteDimensional`, `LinearIsometry`.

**Checks.**

- `{q₁ > 0}` is not a cell, while `{q₁ > a}` is for every `a > 0`: by the last bullet a cell
  avoiding `0` stays away from `0`. Allowing the cut with `c = 0` of a set containing `0` would admit
  `{q₁ > 0}`, on which Λ is infinite (1.2), and would break the cut law of 1.3 for the point model.

### 1.2 The measure Λ, masses and moments

For a finite-dimensional real inner product space `E`, let `Λ_E` be the image of the product of the
standard Gaussian measure `γ_E` with Lebesgue measure on `(0, ∞)` under `(g, r) ↦ (√(2π)/r)·g`,
restricted to `E ∖ {0}`. On a momentum space, `mass(U) = Λ(U)` and `moment(U) = ∫_U q₁ dΛ`.
(OAI26lib: Momentum/Defs.lean, Λ.)

- Λ is σ-finite, invariant under the linear isometries of `E`, and `Λ(t·U) = Λ(U)/t` for `t > 0`
  (substitute `r ↦ rt`); `moment(t·U) = moment(U)`.
- For a unit vector `x` and `c > 0`, `Λ({⟨x, ·⟩ > c}) = 1/c`: the integral over `r` of the
  indicator is `√(2π)⟨x, g⟩⁺/c`, and `∫ ⟨x, g⟩⁺ dγ_E = 1/√(2π)`.
- `mass(slab_F(b)) = μ_b` and `moment(slab_F(b)) = ℓ_b` for every band `b`. Every positive
  horizontally bounded set `U ⊆ {a < q₁ < b}` has `mass(U) ≤ μ_b` and `0 ≤ moment(U) ≤ ℓ_b`.

*Needs:* Mathlib `ProbabilityTheory.stdGaussian`, `MeasureTheory.Measure.map`,
`MeasureTheory.Measure.prod`, `MeasureTheory.Measure.restrict`.

**Checks.**

- For the band `(1, 2)`: `mass = 1/2` and `moment = log 2 ≈ 0.6931`. Without the factor `√(2π)` the
  mass of every slab would be `μ_b/√(2π)`, here `≈ 0.1995`.
- `Λ({q₁ > 0}) = ∞`: the masses `μ_(a, b) = 1/a − 1/b` of the slabs it contains are unbounded as
  `a → 0`.

### 1.3 Signal models, symbols and words

Fix a prime `p` and a scene. A *signal model* is a complete normed commutative `ℂ_p`-algebra `A`
with ultrametric norm, `‖1‖ ≤ 1` and `‖a^n‖ = ‖a‖^n` for `n ≥ 1`, together with `ℂ_p`-linear maps
`e_(F,U) : A → A` for frames `F` and sets `U ⊆ M_F`, each a contraction when `U` is a cell, such
that:

- `e_(F,M_F)` is the identity and `e_(F,∅) = 0`;
- (cut) for a cell `U` and a cut of it by `(x, c)`, `e_(F,U∩{⟨x,·⟩<c}) + e_(F,U∩{⟨−x,·⟩<−c}) = e_(F,U)`;
- (intersection) `e_(F,U) ∘ e_(F,V) = e_(F,U∩V)` for cells `U`, `V`;
- (unit) `e_(F,U)(1)` is `1` if `0 ∈ U` and `0` otherwise, for cells `U`;
- (products) if `e_(F,U)a = a`, `e_(F,V)b = b` and `U + V ⊆ W` for cells `U`, `V`, `W`, then
  `e_(F,W)(ab) = ab`;
- (tandem) if `U ⊆ M_F` and `V ⊆ M_G` arise from `M_F` and `M_G` by cuts by `x_i` and `y_i` with the
  same constants `c_i` and `site_F(x_i) = site_G(y_i)`, then `e_(F,U)a = a` implies `e_(G,V)a = a`.

A *symbol* on a type `α` is a `ℂ_p`-algebra map `val : (α → ℂ_p) → A` with `‖val f‖ ≤ c` whenever
`abs(f) ≤ c` pointwise, `c ≥ 0`. *Words* on `α` are built from leaves `f : α → ℂ_p` by sums,
products and cuts by a frame and a cell; evaluation sends a leaf to `val f` and the cut of a word by
`(F, U)` to `e_(F,U)` of its value. (OAI26lib: Spectrum/Action.lean, Action; Spectrum/Model.lean,
Model, Word and Model.Symbol. OAI26RHE 3.4.9, p. 185, is the manuscript's counterpart.)

- For cells, `e_(F,U)` is idempotent, the `e_(F,U)` commute, and `e_(F,U)e_(F,V) = 0` when
  `U ∩ V = ∅`.
- A symbol is a contraction for the sup norm, and for `f : α → β` a symbol val on `α` gives the
  symbol `φ ↦ val(φ ∘ f)` on `β`.

*Needs:* §1.1; Mathlib `PadicComplex`, `IsUltrametricDist`, `IsPowMul`, `NormedAlgebra`.

**Checks.**

- The *point model* `A = ℂ_p`, `e_(F,U) = id` if `0 ∈ U` and `0` otherwise, satisfies every law:
  for a cut of a cell containing `0` exactly one half contains `0` because `c ≠ 0`; in the products
  law `0 = 0 + 0 ∈ U + V`; a tandem cut contains `0` exactly when every `c_i > 0`. A cut with
  `c = 0` of `M_F` would give `0 + 0 ≠ id`.

### 1.4 Two-sided ghost sequences

For a signal model `A` and `x : ℤ → A` put `δx(j) = (x(j) − x(j − 1)^p)/p`. Let `W(A)` be the set of
`x` such that every iterate `δ^m x`, `m ≥ 0`, has all entries of norm at most `1`, with termwise
operations; `ghost_j(x) = x(j)`; `D` is `δ` on `W(A)`; and `A_inf = W(ℂ_p)`. A *Teichmüller*
element is an `x` with `δx = 0`, that is `x(j) = x(j − 1)^p` for every `j`; a *Teichmüller lift of
`p`* is a Teichmüller `ϖ ∈ A_inf` with `ghost_0(ϖ) = p`, and `ξ = p − ϖ`. *Depth*: `Deep_k(h, x)`
means `‖ghost_j(D^m x)‖ ≤ exp(−p^j h)` for every `m < k` and every `j ∈ ℤ` with `p^j h ≤ log p`.
For a cell `U` the *lifted projection* is `e^W_(F,U)(x)(j) = e_(F,p^j U)(x(j))`. A symbol lifts to
`wval : (α → A_inf) → W(A)`, `ghost_j(wval g) = val(ghost_j ∘ g)`. For a number field `K`, an
embedding `ι_v : K → ℂ_p` and `j ∈ ℤ`, `branch(v, j)` is the kernel of the ring map
`W(A) ⊗_ℤ 𝒪_K → A`, `x ⊗ c ↦ ghost_j(x)·ι_v(c)`, and for `f : α → 𝒪_K` with coordinates `f_i` in a
`ℤ`-basis `(b_i)` of `𝒪_K`, `signal(f) = Σ_i wval(f_i) ⊗ b_i`. (OAI26lib: WBase.lean, W, ghost, D,
IsTeich, Deep, Ainf; WAction.lean, wact, wval; WTag.lean, branch, signal; Over.lean.)

Neither the library nor this roadmap compares `W(A)` with Witt vectors of a tilt or `A_inf` with
Fontaine's ring; the manuscript's counterpart is the Witt algebra of 3.4.14 (OAI26RHE 3.4.9–3.4.17,
pp. 185–198).

- `W(A)` is a subring of `ℤ → A` and an `A_inf`-algebra termwise; `D` maps `W(A)` to itself.
- Teichmüller lifts of `p` exist: choose `p`-power roots `π_k` of `p` in `ℂ_p` with `π_(k+1)^p = π_k`
  and put `ϖ(−k) = π_k`, `ϖ(j) = p^(p^j)` for `j ≥ 0`. Two lifts differ only at negative indices.
- The lifted projections preserve `W(A)`, satisfy the laws of 1.3 over `A_inf`, and
  `ghost_j ∘ e^W_(F,U) = e_(F,p^j U) ∘ ghost_j`; if `e^W_(F,U)x = x` then `e^W_(F,U)(Dx) = Dx`.
- signal is a ring map, independent of the basis, and `signal(f)` maps to `val(ι_v ∘ f)` in
  `A` under the map defining `branch(v, 0)`.

*Needs:* §1.3; Mathlib `PadicComplex`, `IsAlgClosed`, `TensorProduct`, `NumberField.RingOfIntegers`.

**Checks.**

- For every Teichmüller lift `ϖ`, `ghost_0(ξ) = p − p = 0` and `ghost_1(ξ) = p − p^p ≠ 0`; a
  convention with `ghost_0(ϖ) = 1` would give `ghost_0(ξ) = p − 1 ≠ 0`, so `ξ` would not lie in the
  kernel of `ghost_0`.
- `Deep_k(h, 0)` holds for all `k` and `h`; `Deep_0(h, x)` holds for all `x`.

### 1.5 Worlds: hits, quietness, tags and carrying

A *world* `w` at `p` on a type `α` is a signal model with a symbol on `α`. For `g : α → A_inf`,
`proj_(F,U)(g) = e^W_(F,U)(wval g)`, and `N_w(v)` is the norm of the evaluation of a word `v`. A
*label* is `l = (F, U, k)` with `U` a positive cell and `k ∈ ℕ`. The predicates are:

- `Hit_w(l, h, d, g)`: for every cell `V ⊆ U` and real `c` with `c ≤ h + q₁ d` on `V`,
  `Deep_k(c, e^W_(F,V)(wval g))`;
- *forward*: `proj_(F,U) = 0` for every cell `U ⊆ {q₁ < a}` with `a < 0`;
- `QuietThrough(g, k)`: every positive cell `U` has some `h > 0` with `Deep_k(h, proj_(F,U)(g))`;
  and `Quiet(f)` for `f : α → X`: `QuietThrough(l ∘ f, k)` for every `l : X → A_inf` and `k`;
- `Tag_w(F, U, v, n, f)` for `f : α → 𝒪_K`: `(e^W_(F,U) ⊗ id)(signal f)` lies in `branch(v, 0)^n`;
- `Carries(w, f; w′, g)` for `f : α → X`, `g : β → X` and worlds `w` on `α`, `w′` on `β`: for every
  horizontally bounded cell `U` and every `l : X → A_inf`, `proj_(F,U)(l ∘ f) = 0` implies
  `proj′_(F,U)(l ∘ g) = 0`, and for every `n`, `ξ^n` dividing `proj_(F,U)(l ∘ f)` in `W(A)` implies
  `ξ^n` dividing `proj′_(F,U)(l ∘ g)`.

(OAI26lib: World.lean, Hit, Forward, QuietThrough, Quiet, Carries; WTag.lean, Tag; Place.lean.)

- Carries is reflexive and transitive.
- Hit is monotone: it passes to smaller `k` and to `(h′, d′)` with `h′ + q₁d′ ≤ h + q₁d` on `U`.
- `Tag_w(F, U, v, 0, f)` always holds, and Tag of order `n` implies order `n′ ≤ n`.

*Needs:* §1.4.

### 1.6 Reads, tests and recoverability

*Ports* are a family of labels, each with an abelian group of values. A *read* on a type `Ω` is a
depth `d ∈ ℝ` together with either an exact map `Ω → X` into some type or a probe label `l` with a
map `Ω → Val(l)`; a *test* is a finite multiset of reads. Reads are pulled back along maps, retimed
by `d ↦ φ(d)` and shifted by `d ↦ d + t`. A test `T` *determines* `f` at depth `d` if any two
points on which all exact reads of `T` at depths `≥ d` agree have the same image under `f`;
`Can(T, r)` is the least relation containing the reads that `T` determines at their own depth, the
probe `(d, l, g)` whenever `T` contains `(e, l, g)` with `e ≥ d`, and the difference of two probes
with the same depth and label; `S ≤ T` means `Can(T, r)` for every read `r` of `S`.
(OAI26lib: Flow/Test.lean, Ports, Read, Test, Determines, Can.)

- `T ≤ T` and `S ≤ S + T`; pulling back along a map preserves `≤`.
- An exact read at depth `d` determines its map at every depth `≤ d`.

*Needs:* Mathlib `Multiset`, `AddCommGroup`.

### 1.7 Flows, contexts, dominance and rebates

A *flow* consists of ports for each `v ∈ {none} ∪ V`, `V` a set of places with weights; desks, each
with a nonempty finite set of symbols, a height `ht ∈ ℝ` and costs. A *context* `c` is a finite
family of desks with `Ω ≃` the product of their symbol sets; `Q_c(v, s, t)` is its cost at `v` for
starts `s : I → ℝ` and a test `t`. Put `ent_c(f) = Q_c(none, 0, exact read of f at depth 1)`,
`reveals(s) = Σ_i` (exact read of the `i`-th coordinate at depth `s_i`), and `e(x)` the ent of the
identity of one desk `x`. `Dom(c, f; c′, g)` holds when `range f ⊆ range g` and, for every spectator
context `z` and map `h`, the ent of `(p ↦ h(f(p₁), p₂))` on `c × z` is at most that of
`(p ↦ h(g(p₁), p₂))` on `c′ × z`. A *request* is a finite set of places with depths `d_v ≥ 0`; its
*rebate* on `(c, f)` is `Σ_v weight_v·(d_v·ent_c(f) − Q_c(v, 0, exact read of f at depth d_v))`.
(OAI26lib: Flow/Raw.lean.)

*Needs:* §1.6.

### 1.8 The flow laws

A flow satisfies the *flow laws* when: weights and heights are nonnegative; `Q(v, s, 0) = 0`;
`t ≤ u + reveals(s)` implies `Q(v, s, t) ≤ Q(v, s, u)`; the cost of a product of contexts, with
starts `(s, s′)` and test `t ∘ pr₁ + t′ ∘ pr₂`, is `Q(v, s, t) + Q(v, s′, t′)`; costs are invariant
under reindexing contexts; for `s ≤ s′`,
`Q(v, s, t + reveals(s′)) = Q(v, s′, t) + Σ_i (s′_i − s_i)·e(desk_i)`; `x ↦ Q(v, s(x), t + u shifted
by x)` is convex on `ℝ` when each `s(x)_i` is `s(0)_i + x` or `s(0)_i`; for `d ≥ 0`,
`Q(v, 0, exact read of f at depth d) ≤ d·ent(f)`; and `ent(f) ≤ rangeLog f`. (OAI26lib:
Flow/Raw.lean, the flow laws.)

- Under the flow laws every cost is nonnegative (the empty test lies below every test), so
  `ent(f) ≥ 0`, and the rebate of every request is nonnegative.

*Needs:* §1.7; Mathlib `ConvexOn`.

### 1.9 Setups, desks and tags

A *setup* `P` over a number field `F` and a scene gives, for each type `α`, a type of desks on `α`,
the alphabet of each desk being finite and nonempty, with: a ticket price `liquid_x(t) ∈ ℝ` for
tickets `t` (an exact test on `α` for each `σ ∈ Arch F`) and the height `ht_x = liquid_x(0)`;
costs at none and at the finite places `v` of `F`, whose probe labels are the labels of 1.5 with
values in `A_inf`; a predicate "`x` has a certified ray at a site"; and a world `x_v` at `p` on `α`
for each finite place `v`. Its flow has the finite places of `F` with weight `wt_F`. For a desk `x`:
`H_x(f)` is the ent of `f`, `e_x = H_x(id)`, `Carries(x, f; y, g)` holds at every finite place, and
Dom is as in 1.7 on single desks. Further:

- the *simple tag* `Tag_x(b, f)`: `Tag_(x_v)(G, slab_G(j), ι_v, 1, f)` for every finite place `v`,
  frame `G` and band `j` inside `b`;
- `PowerTag(κ, b, m, x, f)` for a ring map `κ : K → F` and `f : α → 𝒪_K`:
  `Tag_(x_v)(G, slab_G(j), ι_v ∘ κ, m, f)` for every `v`, `G` and `j` inside `b`;
- `Vanish_x(f)`: `proj_(G,U)(g ∘ f) = 0` at every `v`, every positive cell `U` and every `g`.

(OAI26lib: DeskTheory/API.lean, Setup, Desk, Vanish; Sharp/Batch.lean, PowerTag; Config/Syntax.lean,
bands.)

- PowerTag of order `m` implies PowerTag of every order `m′ ≤ m` and of every band inside `b`.

*Needs:* §§1.5 and 1.8.

### 1.10 Batches and excess

A *batch* over `K` is a desk `x` on `α` with a finite nonempty set `I` of lanes and an injective
signal `α → (I → 𝒪_K)`; `N = #I`, `h = ht_x/N` and `e = e_x/N`. `Tagged(κ, b, m)` means
`PowerTag(κ, b, m)` of every lane; `Cube(w)` means `abs(har_σ(signal)) ≤ e^w/2` for every letter, lane
and `σ ∈ Arch K`; and the *excess* is `excess(b, m) = h − (m μ_b/n_K)·e`. (OAI26lib:
Sharp/Batch.lean, Batch, Tagged, Cube, excess; Analytic/Hartley.lean, the Hartley coordinate.)

- The Hartley coordinates `(har_σ)_σ` identify `K ⊗ ℝ` with `ℝ^(Arch K)` as real vector spaces; a
  cube condition at `w` bounds `abs(σ(y)) ≤ e^w/2` for every `σ` (at a complex `σ` the conditions at
  `σ` and `σ̄` bound `Re σ(y) + Im σ(y)` and `Re σ(y) − Im σ(y)`, and the sum of their squares is
  `2 abs(σ(y))²`).

*Needs:* §1.9.

**Checks.**

- `abs(har_σ(i)) = 1` for both embeddings of `ℚ(i)`: `σ(i) = ±i` gives `har_σ(i) = Re + Im = ±1`,
  so `i` satisfies `Cube(w)` exactly when `e^w ≥ 2`.

### 1.11 The edge and the target of a band

For a band `b = (a, b)`, define `Band.edge` as
`edge(b) = (a⁻¹ log a⁻¹ − b⁻¹ log b⁻¹ − μ_b log μ_b)/2`, and for a number field `K` define `target`
as `target_K(b) = μ_b((R_K − log 2π − γ)/2 + wt_K ℓ_b) + edge(b)`. (OAI26lib:
Analytic/Marker.lean, edge, target; DeskTheory/Band.lean.)

- edge and target_K are continuous in the band, and `edge(c·b) = edge(b)/c` for `c > 0` (the
  terms in `log c` cancel because `a⁻¹ − b⁻¹ − μ_b = 0`).

*Needs:* Mathlib `Real.log`, `Real.eulerMascheroniConstant`.

**Checks.**

- `edge(refBand) = (0 + (2/3)log(3/2) + (1/3)log 3)/2 ≈ 0.318257`.
- `target_(ℚ(i))(refBand) ≈ 0.098844`: `R = log 2`, `μ = 1/3`, `wt·ℓ = (1/2)log(3/2)`, and
  `(1/3)((log 2 − log 2π − γ)/2 + 0.202733) ≈ −0.219413`. At `ℚ` the target is `≈ 0.050897`.

### Examples

The point model (1.3); Teichmüller lifts of `p` (1.4); the slab `(1, 2)` (1.2); the values of
edge and target at the reference band (1.11).

### Dependencies

1.2 needs 1.1. 1.3 needs 1.1. 1.4 needs 1.3. 1.5 needs 1.4. 1.6 needs only the libraries. 1.7
needs 1.6. 1.8 needs 1.7. 1.9 needs 1.5 and 1.8. 1.10 needs 1.9. 1.11 needs only the libraries.

## Layer 2: the interfaces

Each interface is a proposition about worlds (2.1) or about a setup `P` over a number field `F`
(2.2–2.12). They are stated with every quantifier, so that later roadmaps can prove instances and
consumers can use them without reading the library. The last section, 2.13, derives caps from the
pressure laws and rebates.

### 2.1 The world rules

For worlds `w`, `w′` on `α` and a real `e`, `Shift(w, w′, e)` means
`N_w′(cut of v by (F, U)) ≤ e^c N_w(cut of v by (F, U))` for every word `v`, horizontally bounded
cell `U` and real `c` with `e·q₁ ≤ c` on `U`. The *world rules* at a scene and a prime `p` assert,
for all worlds on all types `α` and all labels `l = (F, U, k)`:

- (i) if `p^j(h + q₁d) ≤ log p` on `U`, then `Hit(l, h, d, g)` holds exactly when
  `‖e_(F,V)(ghost_j D^n proj_(F,U)(g))‖ ≤ e^(−c)` for every `n < k`, every cell `V ⊆ p^j U` and
  every `c ≤ p^j h + q₁d` on `V`;
- (ii) `Hit(l, h, d, g)`, `k′ ≤ k` and `h′ + q₁d′ ≤ h + q₁d` on `U` give `Hit((F, U, k′), h′, d′, g)`;
- (iii) `h + q₁d ≤ 0` on `U` gives `Hit(l, h, d, g)`;
- (iv) `Shift(w, w′, e)` gives `Hit_w′(l, h, d − e, g)` from `Hit_w(l, h, d, g)`, and
  `Carries(w, id; w′, id)`;
- (v) if `N_w′` lies in the pointwise closure of `{N_u : Carries(w, f; u, g)}`, then
  `Carries(w, f; w′, g)`;
- (vi) for `w` forward, `x : α → ℤ`, `a > 0`, `d ≥ 0` and `Hit((F, {a < q₁ < pa}, k), 0, d, x)`:
  `N_w(cut of z by slab_F(b)) ≤ exp(−d·a_b)` for every band `b` and every `z : α → {0, 1}` constant
  on the classes of `x` modulo `p^k`;
- (vii) `QuietThrough(g, k)` gives `Hit(l, 0, d, g)` for some `d > 0`;
- (viii) for `w` forward on a finite `α` and `x_i : α → ℤ` with `QuietThrough(x_i, k_i)`, every map
  constant on the joint classes of the `x_i` modulo `p^(k_i)` is quiet;
- (ix) for `w` forward on a finite `α`, maps `x_i : α → ℂ_p` with `abs(x_i) ≤ 1` and a frame `F` with
  `N_w(cut of x_i by slab_F(b)) < 1` for all `i` and bands `b`, every map constant on the classes of
  the relation "`abs(x_i(j) − x_i(j′)) < 1` for all `i`" is quiet.

The *tag rule* asserts: for `K` Galois over `ℚ`, `Carries(w, x; w′, y)` with `x`, `y` valued in
`𝒪_K` and a horizontally bounded cell `U`, `Tag_w(F, U, v, n, x)` gives `Tag_w′(F, U, v, n, y)`.
*WAPI* is the conjunction of the world rules and the tag rule at every scene and every prime.
(OAI26lib: WAPI.lean, Shift, Rules, TagRules, WAPI; WCompiler.lean.)

- Rules (ii) and (iii) follow from the definition of Hit (for (iii), the only depth asked is
  `Deep_k(c, ·)` with `c ≤ 0`, and `exp(−p^j c) ≥ 1` dominates the norm of an entry of `W(A)`);
  they are kept in the statement because consumers cite the conjunction.

*Needs:* §1.5.

### 2.2 Probing

Let `P` be a setup over `F`. For a context `c`, a place `v`, starts `s`, a test `t`, a real `h` and a
world `w` on `Ω` at `v`, `Sound(c, v, s, t, h, w)` means: `w` is forward; the world of each desk of
`c` carries the identity into `w` along its coordinate; each exact read `(d, f)` of
`t + reveals(s)` gives `Hit_w(l, 0, d − h, g ∘ f)` for all labels `l` and maps `g`; each probe
`(d, l, g)` of `t` gives `Hit_w(l, 0, d − h, g)`; for tests `u`, labels `l = (G, U, k)`, `m ≤ k` and
reals `a`, `b` with `a + q₁b ≥ 0` on `U`, `Hit((G, U, m), 0, d − h, g)` and `Hit(l, −a, d − h − b, g)`
give `Q(v, s, t + u + probe(d, l, g)) ≤ Q(v, s, t + u) + (k − m)(mass(U)·a + moment(U)·b)`; and
for a band `b = (a, pa)`, `d ≥ h`, `k ∈ ℕ` and `f : Ω → ℤ`, `Hit((G, slab_G(b), k), 0, d − h, f)`
gives `Q(v, s, t + u + exact(d, f mod p^k)) ≤ Q(v, s, t + u)`.

*Probing(P)* holds when: for all `c`, `v`, `s`, `t` and every `h` with `h ≤ s_i` for all `i`, some
world is `Sound(c, v, s, t, h)`; each desk `x` is `Sound(x, v, 0, 0, 0, x_v)`; `Quiet_(x_v)(id)`
gives `e_x = 0`; for exact `t`, `Q(v, r·s, t retimed by r)/r → Q(none, s, t)` as `r → ∞`; and
`Q(none, r·s, t retimed by r) = r·Q(none, s, t)` for `r ≥ 0`. (OAI26lib: DeskTheory/API.lean,
Sound, Probing. OAI26RHE §3.4, p. 173.)

*Needs:* §§1.2 and 1.9.

### 2.3 Grading

*Grading(P)* holds when the flow of `P` satisfies the flow laws (1.8) and:

- every nonempty finite `α` has a desk with `e = log#α` and `ht = 0`;
- `t_σ ≤ u_σ + exact(0, id)` for every `σ` gives `liquid(t) ≤ liquid(u)`;
- (merge) every context `c` has a desk `x` on `Ω` such that the desk of each coordinate carries into
  `x` along it, `H_x = ent_c`, the cost on `x × z` equals the cost on `c × z` for every spectator
  context `z`, place, common start, starts of `z` and test on the joint symbols, and
  `liquid_x(Σ_i t_i pulled back) ≤ Σ_i liquid_i(t_i)`;
- (image) each desk `x` and map `f` have a desk `y` on `range f` with `Carries(x, f; y, incl)`,
  `Dom(y, incl; x, f)`, `e_y = H_x(f)` and `ht_y ≤ ht_x`;
- (kernel) each `(x, f)` has a desk `k` and a real `r ≥ 0` with `Dom(k, id; x, id)`,
  `Carries(x, id; k, id)`, `e_k = e_x − H_x(f)`, `H_k(f) = 0`, `Vanish_k(f)`,
  `d·H_x(f) + Q_k(none, 0, t) ≤ Q_x(none, 0, t + exact(d, f))` for `d ≥ 0` and exact `t`, and
  `liquid_k(t) + r + rebate_a(x, f) + wt_F Σ_σ d_σ H_x(f) ≤ liquid_x(σ ↦ t_σ + exact(d_σ, f))` for
  every ticket `t`, depths `d_σ ≥ 0` and request `a`; and, for each `ε > 0`, a *block*: a finite
  nonempty `I` and a desk `y` on `I → range f` with `Carries(x, f; y, z ↦ z_i)` for each `i`,
  `Dom(y, id; I copies of x, (f(z_i))_i)`, `e_y = #I·H_x(f)` and `ht_y ≤ #I(r + ε)`.

(OAI26lib: DeskTheory/API.lean, Grading.)

*Needs:* §§1.8 and 1.9.

### 2.4 Angular

For a frame `G`, `n ∈ M_G` and a finite `N ⊆ M_G`: `flankFee(n) = (1 + n₁/‖n‖)/2`;
`chamber(N) = {q : q₁ > 0, ⟨n, q⟩ < 0 for n ∈ N}`; and
`weight(N) = √(2π) ∫_chamber(N) q₁ dγ`, `γ` the standard Gaussian measure of `M_G`. *Angular(P)*
holds when:

- for `n ≠ 0`, each `(x, f)` has a desk `y` with `Dom(y, id; x, id)`, `Carries(x, id; y, id)`,
  `liquid_y ≤ liquid_x`, `e_x − e_y ≤ flankFee(n)·rangeLog f`, and `proj_(G,U)(g ∘ f) = 0` at every
  place on every horizontally bounded cell `U` on which `⟨n, q⟩ ≥ c` for some `c > 0`;
- certified rays are invariant under scaling by `t > 0`;
- for `N ∌ 0`, each nonempty finite `α` has a desk with `ht = 0`, `e = weight(N)·log#α`, certified
  rays at `site_G(n)` for `n ∈ N`, and `proj_(G,U)(g) = 0` on every positive cell `U` on which
  `⟨n, q⟩ ≥ 0` for some `n ∈ N`;
- for `N ∌ 0` and a context whose desks have certified rays at `site_G(n)` for every `n ∈ N`,
  `ent(f) ≤ weight(N)·rangeLog f`.

(OAI26lib: DeskTheory/API.lean, Angular; Config/Cost.lean.)

*Needs:* §§1.1 and 1.9; Mathlib `ProbabilityTheory.stdGaussian`.

**Checks.**

- `weight(∅) = √(2π)·E[g₁⁺] = 1`, so the desk of the third clause at `N = ∅` has `e = log#α`, as in
  2.3; without the factor `√(2π)` it would be `≈ 0.399·log#α`. `weight({e₁}) = 0` (the chamber is
  empty) and `weight({−e₁}) = 1`.
- `flankFee(e₁) = 1` and `flankFee(−e₁) = 0`.

### 2.5 Sensors and the pressure laws

Let `v = (p, ι_v)` be a finite place of `F`, `I` a finite set, `b_i` bands with `b_i ≤ p·a_i` and
`f_i : α → 𝒪_F`. The family is *spread* at `v` if some `z : α → (ℤ/p)^I` has
`abs(ι_v(f_i(x)) − z(x)_i) < 1` for all `x`, `i`, with fibres of equal size. A *certificate* at
`σ ∈ Arch F` for `(b_i, f_i, r, d)` is a pair of reals `ρ`, `θ` and functions `g_i`, `h_i`,
continuous on `[0, ∞)` with `abs(g(x)) ≤ C(1 + x)`, such that for all `M`, `ε > 0` and all large
integers `t` there are `C_i`, `L_i`, `R_i` with
`binom(j, k)·σ(f_i(x))^(j−k) = Σ_(p≤j, q≤k) C_i(x, p, q) L_i(r(x), j, p) R_i(x, k, q)` (the term
being `0` when `k > j`), `abs(Π_i C_i(x, p_i, q_i)) ≤ e^(t(θ+ε))` for `p_i, q_i ≤ Mt`,
`abs(L_i(r(x), j, p)) ≤ e^(d a_i (j−p) + t(g_i(j/t)+ε))` for `p ≤ j ≤ Mt`, and
`abs(R_i(x, k, q)) ≤ e^(ρ(k−q) + t(h_i(k/t)+ε))` for `q ≤ k ≤ Mt`; its *bound* is
`θ + Σ_i (E_(a_i) g_i + E_(b_i) h_i)` with `E_a g = ∫_0^∞ a e^(−ax) g(x) dx`. *Sensors(P)* holds when,
for every spread family:

- (cap) `Tag_x(b_i, f_i)` for all `i` gives `e_x ≤ log#α − Σ_i ℓ_(b_i)`;
- (marker) for nonempty finite `α`, some desk on `α` has `Tag(b_i, f_i)` for all `i`,
  `e = log#α − Σ_i ℓ_(b_i)` and `liquid(σ ↦ exact(d_σ, r_σ)) ≤ wt_F Σ_σ (d_σ rangeLog(r_σ) + bound(c_σ))`
  for `d_σ > 0` and certificates `c_σ`;
- (sensor) each `(x, b, f)` has a desk `y` with `Dom(y, id; x, id)`, `Carries(x, id; y, id)`,
  `Tag_y(b, f)`, `e_x − e_y ≤ ℓ_b` and
  `ht_y − ht_x ≤ (e_x − e_y)((h + β)/a − wt_F Σ_(v∈s) r_v) + 100e^(−β)/a` for `h ≥ 0` with
  `abs(σ(f)) ≤ e^h`, `β ≥ 1`, a finite set `s` of places and rewards `r_v`, each `r_v` being `0` or
  positive with `‖e_(G, slab(a/k, kb))(val(ι_v ∘ f))‖ ≤ exp(−(b + (b − a)/(2(k − 1)))r_v)` in `x_v`
  for some `k > 1` and frame `G`.

The *pressure laws* are `Laws(P) = Probing(P) ∧ Grading(P) ∧ Angular(P) ∧ Sensors(P)`.
(OAI26lib: DeskTheory/API.lean, Sensors, Laws; Config/Cost.lean, certificates. OAI26RHE §3.4,
p. 173, states the corresponding rules for one constructed system.)

*Needs:* §§2.2–2.4.

**Checks.**

- `E_a(1) = 1` and `E_a(x ↦ x) = 1/a`, so a certificate with `g_i = h_i = 0` has bound `θ`.

### 2.6 Harvest

An *entry* of `K` is a triple `(σ, b, m)` of a `ℚ`-automorphism `σ` of `K`, a band and an order; `Tagged_x(e, f)`
means `Tag_(x_v)(G, slab_G(j), ι_v ∘ σ, m, f)` for every `v`, `G` and `j` inside the band, and for a
ring map `κ : L → K` the same with `ι_v ∘ κ ∘ σ`. A finite family of entries is *separated* if
entries of equal colour `σ` have disjoint bands; `μ(e) = wt Σ m_i μ_(b_i)`,
`ℓ(e) = wt Σ m_i ℓ_(b_i)` and `breadth(e) = wt Σ m_i`, with `wt` that of the field of the entries.
*Harvest(P)*, for `P` over `K`, holds when, for every desk `x`, separated family `e` and
`f : α → (J → 𝒪_K)` with `J` finite and every `f_j` tagged by every `e_i`:

- `μ(e)·H_x(f) ≤ ht_x`, and the same for `L` Galois, `κ : L → K` and `f` valued in `𝒪_L` tagged
  through `κ`;
- if `abs(σ(f_j)) ≤ e^B` with `B ≥ 0` for every `σ ∈ Arch K` and `j`, then
  `wt·H_x(f) ≤ #J(max(0, B − ℓ(e)) + 100 log(4 + B + breadth(e) + ℓ(e)))`.

(OAI26lib: DeskTheory/Harvest.lean, Harvest. OAI26RHE 3.4.24, p. 209.)

*Needs:* §§1.9 and 1.10; Mathlib `IsGalois`.

### 2.7 Rebates

For bands `A`, `B` and `r > 0`, `overlap(A, B; r) = max(0, 1/max(r·a_A, a_B) − 1/min(r·b_A, b_B))`.
`AddBound(x, v, k, s, f, β)` means `Q_x(v, 0, t + exact(s, f mod p^k)) ≤ Q_x(v, 0, t) + β` for every
test `t`, where `f mod p^k` is the vector of coordinates in Mathlib's integral basis of `𝒪_K`
reduced modulo `p^k`. *Rebates(P)*, for `P` over `F`, holds when for every Galois `K`, prime
`p ∤ d_K`, embedding `ι_v : F → ℂ_p` and desk `x`:

- (tag) for a band `A` with `b ≤ 2a`, `κ : K → F`, `PowerTag(κ, A, m, x, f)` and `s > 0` with
  `s·b_A < log p`: `AddBound(x, v, m, s, f, s(n_K m log p − m ℓ_A))`;
- (multi) for bands `A_i` (`I` finite) with `b ≤ 2a`, pairwise separated (`b_i < a_j` or
  `b_j < a_i`), each below a band `B` (`b_(A_i) < a_B` and `b_B ≤ 2a_B`), orders `m_i` and `n`, maps
  `κ_i`, `κ : K → F`, `PowerTag(κ_i, A_i, m_i, x, f)`, `PowerTag(κ, B, n, x, g)`, `k = n + Σ m_i`,
  `s > 0` with `k log p < s a_B`, and finite sets `J_i` of positive integers with
  `abs(ι_v(κ(c)) − ι_v(κ_i(c))^(p^j)) < 1` for `c ∈ 𝒪_K` and `j ∈ J_i`:
  `AddBound(x, v, k, s, f − g, s n_K k log p − n log p Σ_i m_i Σ_(j∈J_i) overlap(A_i, B; p^j))`.

(OAI26lib: Analytic/Local.lean, Band.overlapMu, AddBound, RebatesAt, Rebates.)

*Needs:* §§1.9 and 1.10; Mathlib `NumberField.RingOfIntegers.basis`, `IsGalois`.

**Checks.**

- `overlap(A, A; 1) = μ_A`, and `overlap(A, B; 1) = 0` when `b_A ≤ a_B`.

### 2.8 Gaussian coupons

Put `vol_K(w) = n_K(w + (1 + log 2π)/2 − R_K/2)`, `span(g) = 2⌈e^(2g)/4⌉` and
`feeG_b(w) = μ_b(w + (1 − γ)/2) + edge(b)`. An *alphabet* `(w, g, s)` is a finite nonempty set `s` of
maps `L → 𝒪_K` with `#L(vol_K(w) − 5Σ_σ e^(−g_σ)) ≤ log#s`, `Σ_l har_σ(x_l)² ≤ #L·e^(2w)` and
`abs(har_σ(x_l)) ≤ e^(w+g_σ)` for `x ∈ s` and every `σ`. `Forecast(b, w, g, c, d, q)` for
`c : M → ℂ` and `q : M → U` means that some `c′ : U → ℂ` has `abs(c(m) − c′(q m)) ≤ e^(w−g)` and
`abs(c′(q m)) ≤ e^(w + d a_b − 3g)`. *Gaussian(P)*, for `P` over `F`, holds when for every `K` and
`κ : K → F` there is `B ≥ 0` such that, for finite `I`, `L`, bands `b_i` with `b ≤ 2a`, and
`w_i`, `g_i : Arch K → ℝ` with `g_i ≥ 10`, `g_i(σ̄) = g_i(σ)`, `span(g_i(σ))` dividing `#L` and
`B + g_i(σ) ≤ w_i`, there are alphabets `(w_i, g_i, s_i)` such that for every nonempty finite `M` and
`z_(i,l) : M → 𝒪_K` some desk `x` on `M × Π_i s_i` has `Tag_x(b_i, κ(z_(i,l)(m) + u_i(l)))` at the
letters `(m, (u_i))` for all `i`, `l`; `e_x = log#M + Σ_i (log#s_i − #L ℓ_(b_i))`; and
`liquid_x(σ ↦ exact(d, q_(σ∘κ)(m))) ≤ wt_K d Σ_σ rangeLog(q_σ) + #L Σ_i (feeG_(b_i)(w_i) + (100/a_i) wt_K Σ_σ e^(−g_i(σ)))`
whenever `d > 0` and `Forecast(b_i, w_i, g_i(σ), σ ∘ z_(i,l), d, q_σ)` for all `i`, `l`, `σ`.
(OAI26lib: Analytic/Marker.lean, feeG, Forecast, Gaussian; Analytic/Alphabet.lean, vol;
Analytic/RMSVol.lean. OAI26RHE §3.5, p. 231.)

*Needs:* §§1.10 and 1.11.

**Checks.**

- `span(0) = 2⌈1/4⌉ = 2` and `span(1) = 2⌈e²/4⌉ = 4`; `span(g)` is even for every `g`.

### 2.9 Upgrades, free reads and seed gates

For desks `x` on `α`, `y` on `β` and `prev : β → α`, `Upgrade(x, y, prev, c)` means
`Dom(y, prev; x, id)`, `Carries(x, id; y, prev)`, `liquid_y(t ∘ prev) ≤ liquid_x(t)`, `e_x − e_y ≤ c`,
and `Vanish_z(prev ∘ f)` gives `Vanish_z(f)` whenever `Carries(y, id; z, f)`. `Free(y, t, Y, d)`
means `Q_z(none, 0, u + exact(d, Y ∘ f)) ≤ Q_z(none, 0, u)` whenever `Carries(y, id; z, f)` and
`t ∘ f ≤ u`. `Scale(m, L, a)` means `m > 0`, `L` a power of `2`, `m ≤ L ≤ 2m` and `a > 0`;
`Fit(a, b)` means `a/2 ≤ a_b`, `b_b ≤ 2a` and `b_b ≤ 1.7a_b`; `rate(m, L, a, b) = (m/L)·a·μ_b`; and
`Cube(w)` of `y ∈ 𝒪_K` means `abs(har_σ(y)) ≤ e^w/2` for every `σ`. Fix `κ : K → F`. *SeedGate(D)*
holds when for `Scale(m, L, a)`, `Fit(a, b)`, `Fit(a, c)`, `0 < ε ≤ 1` with `a_c + εa ≤ a_b` and
`b_b + εa ≤ b_c`, a desk `x`, finite `N`, maps `X`, `R : α → N → {1, …, L} → 𝒪_K` with
`s ↦ (X s, R s)` injective, `PowerTag(κ, c, 1)` of each `X(·)(l, i)`, `w ≥ 0` and `Cube(w)` of all
values of `X` and `R`, there are `y` on `β`, prev and `Y : β → N → 𝒪_K` with
`Upgrade(x, y, prev, #N·L·ε)`, `PowerTag(κ, L·b, m)` of each `Y(·)(l)`,
`Cube(Lw + LD log(2L/ε))` of the values of `Y`,
`Free(y, exact(10 − aμ_c, X ∘ prev) + exact(10, R ∘ prev), Y, 10 − rate(m, L, a, c) − ε)`, and
`e_z = 0` for every `z` with `Carries(y, id; z, id)`, `Vanish_z((X − R) ∘ prev)` and `Vanish_z(Y)`.
(OAI26lib: Sharp/Encoder.lean, Upgrade, Free, Scale, Fit, rate, SeedGate.)

*Needs:* §§1.9 and 1.10.

### 2.10 Designs, gates and engines

A *design* for `κ : K → F` consists of a finite `J`, a map `owner : Arch K → J` whose fibres have
two elements, a finite nonempty `M` with maps `post_j : M → Message_j` that are jointly bijective, a
real `v`, a finite `I`, bands `b_i`, `w_i`, `prec_i : Arch K → ℝ`, a real fee, maps
`center_i`, `goal_i : M → 𝒪_K` and a subset `pad ⊆ I`. In either of two modes, *soft* or *hard*,
`Good(m, L, a, b, g, C, D, B)` means:
`n_K(v − R_K/2 − Le^(−g)) − mℓ_b ≤ log#M − Σ_(i∉pad) ℓ_(b_i) − #pad·log 2`; `#I ≤ B`, and
`#I ≤ DL(g + log L)` in hard mode; `a/C ≤ a_i ≤ Ca`, `b_i ≤ 2a_i`, `1/B ≤ b_i − a_i`;
`10 ≤ prec_i(σ) ≤ B`, `prec_i(σ̄) = prec_i(σ)`, `Σ_(i,σ) e^(−prec_i(σ)) ≤ n_K Le^(−g)`;
`0 < fee`, with `fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode;
`Forecast(b_i, w_i, prec_i(σ), σ ∘ center_i, fee/a, post_(owner σ))`; in soft mode
`abs(σ(center_i)) ≤ e^(w_i − prec_i(σ))`; and `abs(σ(goal_i − center_i)) ≤ 1`. The design *works*
when for every desk `x`, finite `N`, `msg : α → N → M` and `X_i : α → N → 𝒪_K` with
`s ↦ (msg s, (X_i s)_i)` injective, `PowerTag(κ, b_i, 1)` of each `X_i(·)(l)` and
`abs(σ(X_i(s)(l) − center_i(msg(s)(l)))) ≤ e^(w_i + prec_i(σ))`, there are `y`, prev, `Y`, `Z` with
`Upgrade(x, y, prev, #N·n_K·Le^(−g))`, `PowerTag(κ, L·b, m)` of each `Y(·)(l)`,
`Cube(v + L·(Cg in soft mode, e^(−g) in hard mode))` of `Y` and `Cube(v + Le^(−g))` of `Z`, in
soft mode `Free(y, (exact(C + 10, msg) + Σ_i exact(C + 10 − aμ_(b_i), X_i)) ∘ prev, Y, C + 10 − rate(m, L, a, b) − e^(−g))`,
and, for every desk `z` on `β` with `Carries(y, id; z, id)`, Vanish_z of
`s ↦ (X_i(prev s)(l) − goal_i(msg(prev s)(l)))_(l∈N)` for every `i`, and, for every `i ∈ pad` and
`l ∈ N`, a band `c` with `2a_c < b_c` and `PowerTag(κ, c, 1, z, s ↦ goal_i(msg(prev s)(l)))`:
`Vanish_z(Y − Z)`, and `Vanish_z(Z)` gives `e_z = 0`.

*Gates(κ, C, D)* holds when `SeedGate(D)` holds and, for both modes, every `Scale(m, L, a)` and
every `g ≥ C` there is `B ≥ 1` such that for every `T`, all large `v` and every `b` with `Fit(a, b)`
some design is good, works, has `v ≤ v_d ≤ v + 1` and `w_i ≥ T`. *Engines(P, C)* holds when every
Galois totally complex `K` and `κ : K → F` have some `D ≥ 1` with `Gates(κ, C, D)`. (OAI26lib:
Sharp/Encoder.lean, Design, Good, Works, Gates, Engines. OAI26RHE 3.6.1–3.6.8, pp. 242–257, with
Lemmas 3.118, 3.121 and 3.122, pp. 246, 250 and 251.)

*Needs:* §§2.8 and 2.9.

### 2.11 Caps, the coarse input, calibration and destruction

Let `κ : K → F` and `P` be a setup over `F`. For a batch `x`, `e = e_x/N` is its entropy per lane,
as in 1.10.

- *Caps(κ, m, T)*: every batch `x` over `K` with `Tagged(κ, b, m)` and `b ≤ 2a` has
  `e ≤ n_K(w + Te^(−w) − R_K/2) − mℓ_b` when `Cube(w)`, and
  `e ≤ Σ_σ (w_σ + Te^(−w_σ) + (1 + log 2π)/2 − R_K/2) − mℓ_b` when
  `Σ_i har_σ(signal_i)² ≤ N e^(2w_σ)` for every letter and `σ`.
- *Coarse(κ)*: there is `C` such that for all large `t`, every `m = 2^k` with
  `e^(0.4t) ≤ m ≤ 2e^(t/2)` and all large `w`, some band `b` with `abs(a − e^t) ≤ e^(−2t)` and
  `abs(b − 1.5e^t) ≤ e^(−2t)` and some batch `x` with `Cube(w)` and `Tagged(κ, b, m)` have
  `n_K(w − R_K/2) − mℓ_b − e^(−t) ≤ e` and `excess(b, m) ≤ Cm²e^(−t)t`.
- *Calibrated(κ)*: for `m > 0`, `δ > 0`, `B`, `ε > 0` and all large `w`, every band `b` with
  `δ ≤ a ≤ B`, `b ≤ 2a` and `b − a ≥ δ` and every batch `x` with `Cube(w)` and `Tagged(κ, b, m)` have
  `m² target_K(b) − ε(1 + abs(e − n_K w)) ≤ excess(b, m)`.
- *Destruction(P)*: every Galois `K`, every `κ : K → F` and every `m` have `T ≥ 0` with
  `Caps(κ, m, T)`; and every Galois totally complex `K` and `κ : K → F` have
  `Coarse(κ) ⇒ Calibrated(κ) ∧ P(1/2)`.

(OAI26lib: Analytic/Calibration.lean, Caps, Coarse, Calibrated, Destruction.) The coarse input is the
library's form of OAI26RHE Lemma 3.130 (p. 264): dyadic orders `m ≥ e^(0.4t)` where the manuscript
has `t³ ≤ m`, a cube where it has a basis box, and a band within `e^(−2t)` of `(e^t, 1.5e^t)` where
it has `e^t·(1 − θ, 1.5 + θ)` with `0 < θ < e^(−5t)`.

*Needs:* §§1.10 and 1.11; RankAndOrderOfVanishing §4.1.

### 2.12 Packet estimates

`discFactor(m)` is `1` if `m` is a power of `2` and `4` otherwise; `r_F ≥ 1` is the radius of the
library's chosen tiling of `ℝ^(Arch F)` by the Hartley vectors of `𝒪_F`, a fundamental domain of
volume `abs(d_F)^(1/2)` inside the sup-ball of radius `r_F`, within `1` of the least such radius.
*Packets(P, C)*, for `P` over `F`, holds when:

- (branch) for `κ : F → F`, a band `b` with `b ≤ 2a`, `m > 0`, `w` with `r_F ≤ e^w`, a finite
  nonempty `B ⊆ 𝒪_F` with `abs(σ(c)) ≤ e^w` for `c ∈ B` and `σ ∈ Arch F`, and `g ≥ 1`, some batch over
  `F` tagged `(κ, b, m)` with signals in `B` has `e ≥ log#B − mℓ_b − n_F m e^(−g)` and
  `h ≤ mμ_b(w + m(discFactor(m)R_F/2 + C log(2/ℓ_b)) + Cg⁶/ℓ_b)`;
- (all colours) for `b` with `b ≤ 2a`, `m > 0`, a `ℤ`-basis of `𝒪_F`, `w ≥ 0`, a finite nonempty
  `B ⊆ ℤ` with `abs(c) ≤ e^w` and `g ≥ 1`, some batch over `F` tagged `(κ, b, m)` for every
  `κ : F → F`, with basis coordinates in `B`, has `e ≥ n_F(log#B − mℓ_b − me^(−g))` and
  `h ≤ n_F mμ_b(w + mC log(2/ℓ_b) + Cg⁶/ℓ_b)`.

(OAI26lib: Sharp/Target.lean, Packets, discFactor; Analytic/Box.lean; Analytic/Tiling.lean.) Against
OAI26RHE Theorem 3.24 (p. 122), whose proof ends in §3.9 (p. 288): one system and no average, no
sector, a sup-norm set where the manuscript has a basis box, band ratio at most `2`, the error term
`Cg⁶/ℓ` with `e^(−g)` in place of a logarithmic term in `1/(εℓ)`, and the factor `4` when `m` is not a
power of `2`.

*Needs:* §§1.10 and 1.11.

**Checks.**

- `discFactor(1) = discFactor(8) = 1` and `discFactor(3) = 4`.

### 2.13 Caps from the pressure laws and rebates

Let `K` be Galois over `ℚ`, `κ : K → F` and `P` a setup over `F` with `Laws(P)` and `Rebates(P)`.
Then every `m ∈ ℕ` has a real `T ≥ 0` with `Caps(κ, m, T)`; `T` depends only on `K` and `m`.

Route, in the library's steps. Choose a prime `p > abs(d_K)`, so that `p ∤ d_K`, an embedding
`ι_v : F → ℂ_p`, and put `q = p^m`; write each `y ∈ 𝒪_K` as `low(y) + q·high(y)`, the coordinates of
`low(y)` in Mathlib's integral basis lying in `[0, q)`. Take a batch with `N` lanes, tagged
`(κ, b, m)` with `b ≤ 2a`, and `0 < s` with `s·b < log p`. (1) The reveal law of 1.8 (Grading
contains the flow laws) gives `Q(v, 0, exact(s, id)) = s·e_x` for the entropy `e_x` of the desk; the
identity is determined by the residues of the signal modulo `q` and its high parts (the signal is
injective, 1.6); so monotonicity, the tag clause of 2.7 applied lane by lane, and
`Q(v, 0, exact(s, f)) ≤ s·ent(f) ≤ s·rangeLog f` (1.8) bound `e_x` by
`rangeLog(high ∘ signal) + N(n_K m log p − m ℓ_b)`. (2) In Hartley coordinates (1.10) the lattice of
`𝒪_K` has covolume `abs(d_K)^(1/2)`: Mathlib `NumberField.mixedEmbedding.covolume_integerLattice`
gives `2^(−r₂) abs(d_K)^(1/2)` in the mixed space, and at each complex place the change to the
Hartley coordinates of `σ` and `σ̄`, `(Re σ, Im σ) ↦ (Re σ + Im σ, Re σ − Im σ)`, has determinant of
absolute value `2`. The translates of a bounded fundamental domain by that lattice are disjoint
(Mathlib `ZLattice.isAddFundamentalDomain`). Under `Cube(w)`, after padding by that domain, the high
parts of one lane lie in a box of side `(e^w + T)/q`, for a `T ≥ 0` depending only on `K` and `q`;
so they number at most `((e^w + T)/q)^(n_K)/abs(d_K)^(1/2)`, and `e^w + T ≤ exp(w + Te^(−w))`. Under
the second condition of Caps, the vectors over the lanes of the Hartley coordinates at `σ` of the
high parts lie, after padding, in a ball of `ℝ^N` of radius `√N(e^(w_σ) + T)/q`, and a ball of
radius `√N·R` has volume at most `(2πe)^(N/2) R^N` (Mathlib `EuclideanSpace.volume_ball`, with
`Γ(N/2 + 1) ≥ (N/(2e))^(N/2)`). Dividing by `N` gives the two bounds of Caps for `e = e_x/N`: the
terms `n_K m log p` cancel. (OAI26lib: Analytic/DES/Caps.lean, caps; Analytic/DES/Codec.lean,
safe_exists.)

*Needs:* §§1.6, 1.8, 1.10, 2.5, 2.7 and 2.11; Mathlib `IsGalois`,
`NumberField.RingOfIntegers.basis`, `NumberField.mixedEmbedding.covolume_integerLattice`,
`ZLattice.isAddFundamentalDomain`, `EuclideanSpace.volume_ball`.

### Examples

The weights `weight(∅) = 1` and `weight({e₁}) = 0` (2.4); the overlap of a band with itself (2.7);
span at `0` and `1` (2.8).

### Dependencies

2.1 needs 1.5. 2.2 needs 1.2 and 1.9. 2.3 needs 1.8 and 1.9. 2.4 needs 1.1 and 1.9. 2.5 needs
2.2–2.4. 2.6 needs 1.9 and 1.10. 2.7 needs 1.9 and 1.10. 2.8 needs 1.10 and 1.11. 2.9 needs 1.9 and
1.10. 2.10 needs 2.8 and 2.9. 2.11 needs 1.10, 1.11 and RankAndOrderOfVanishing §4.1. 2.12 needs
1.10 and 1.11. 2.13 needs 1.6, 1.8, 1.10, 2.5, 2.7 and 2.11.

## Layer 3: the completed zeta function of a number field as a measure

For every number field `K`, the degree map pushes the theta weight on pairs (fractional ideal,
archimedean logarithms) to a measure on `ℝ`; its two-sided exponential moments give an entire
function `ξ_K`, which is `2^(−n)` times the entire completion of the Dedekind zeta function. No
theorem of this layer assumes `K` Galois, the closed forms for Galois `K` in 3.6 and 3.7 aside.

### 3.1 Points, degrees and the theta weight

A *point* of `K` is a pair `(J, y)` of a nonzero fractional ideal `J` (a unit of Mathlib's
`FractionalIdeal (𝓞 K)⁰ K`) and `y ∈ ℝ^(places)`, a real coordinate for each infinite place; the
points carry the measure `Σ_J` Lebesgue measure. Put `m_w = 1` at a real and `2` at a complex place
(Mathlib `NumberField.InfinitePlace.mult`). Define `deg` as the degree
`deg(J, y) = (1/2)log abs(d_K) + log N(J) + Σ_w m_w y_w`, and `thetaWeight` as the theta weight
`Θ(J, y) = exp(−π Σ_w m_w e^(2y_w))` if `𝒪_K ⊆ J` and `0` otherwise. An element `x ∈ K^×` moves
`(J, y)` to `x·(J, y) = (J/(x), y + (log abs(x)_w)_w)`, with `(x)` the principal fractional ideal
(Mathlib `toPrincipalIdeal`), and `thetaSum` is the orbit sum `Θ*(J, y) = Σ_(x ∈ K^×) Θ(x·(J, y))`.
(OAI26lib: Analytic/Zeta/Ideals.lean, Lattice.lean, Point.lean.)

- Moves preserve deg (product formula); the elements fixing a point are the roots of unity.
- `Θ*` is finite and positive at every point and invariant under moves, and
  `Σ_(x ∈ K^×) (Θ/Θ*)(x·P) = 1` for every point `P`.

*Needs:* Mathlib `FractionalIdeal`, `FractionalIdeal.absNorm`, `toPrincipalIdeal`,
`NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`, `NumberField.discr`,
`NumberField.InfinitePlace.prod_eq_abs_norm`.

### 3.2 The charge, the pole and the function ξ_K

Define `charge` and `haar`, written charge_K and haar_K, as the images under deg of the measures
on points with densities `Θ` and `Θ/Θ*`; `pole` as `pole_K = haar_K([0, 1])`, a real number; `ray`
as `ray_K(s) = ∫_[0,∞) e^(st) dcharge_K(t)`, Mathlib's `ProbabilityTheory.complexMGF` of the
restriction of charge_K to `[0, ∞)`; and `xi` as

```text
ξ_K(s) = pole_K + s(s − 1)(ray_K(s) + ray_K(1 − s)).
```

The *spectrum* `Spectrum K` of `K` is the family of zeros of `ξ_K`, each zero `z` repeated
`analyticOrderNatAt (xi K) z` times, and `ZerosOnLine K`, written `Z(K)`, is the statement that every
zero of `ξ_K` has real part `1/2`. As `ξ_K` is entire and not identically zero (3.4), its zeros are
the points of the spectrum, and `Z(K)` says that every point of the spectrum has real part `1/2`.
(OAI26lib: Analytic/Zeta/Charge.lean, charge, haar, pole;
Analytic/Zeta/Xi.lean, ray, xi; Analytic/Zeta/Peel.lean, Spectrum; Analytic/Zeta/Modulus.lean, RH.)

- `ξ_K(1 − s) = ξ_K(s)` and `ξ_K(0) = ξ_K(1) = pole_K`, directly from the definition.

*Needs:* §3.1; Mathlib `ProbabilityTheory.complexMGF`, `MeasureTheory.Measure.withDensity`,
`analyticOrderNatAt`.

### 3.3 The Mellin transform of the charge

For every number field `K` and real `s > 1`,

```text
∫ e^(st) dcharge_K(t) = 2^(−n) abs(d_K)^(s/2) Γ_ℝ(s)^(r₁) Γ_ℂ(s)^(r₂) ζ_K(s),
```

`ζ_K` Mathlib's `NumberField.dedekindZeta K`. Route: by Tonelli the left side is
`abs(d_K)^(s/2)` times `Σ_(J ⊇ 𝒪_K) N(J)^s`, which is `ζ_K(s)` (put `J = I⁻¹` for the nonzero ideals
`I` of `𝒪_K`), times the product over the infinite places of `∫_ℝ e^(m_w s y − π m_w e^(2y)) dy`;
with `u = e^(2y)` that integral is `Γ_ℝ(s)/2` at a real place and `Γ_ℂ(s)/4` at a complex one, and
`r₁ + 2r₂ = n`. (OAI26lib: Analytic/Zeta/Mellin.lean, moment_mellin, for Galois `K`.)

*Needs:* §3.2; Mathlib `NumberField.dedekindZeta`, `Complex.Gammaℝ`, `Complex.Gammaℂ`,
`MeasureTheory.lintegral_lintegral_swap`, `Real.Gamma_eq_integral`.

**Checks.**

- At `K = ℚ` and `s = 2`: `J = (1/N)` with `N ≥ 1`, `deg = y − log N`, and the integral is
  `ζ(2)·(1/2)π^(−1)Γ(1) = π/12 ≈ 0.2618`. Dropping the `2^(−n)` would give `π/6`.

### 3.4 Reflection and the entire completion

For every number field `K`:

- (reflection) `∫ f d(haar_K + charge_K) = ∫ f(−t) e^t d(haar_K + charge_K)` for measurable
  `f ≥ 0`, and haar_K is pole_K times Lebesgue measure;
- ray_K is entire, and `∫ e^(st) dcharge_K = pole_K/(s(s − 1)) + ray_K(s) + ray_K(1 − s)` for real
  `s > 1`;
- `ξ_K` is entire and equals `2^(−n)` times the entire completion of `dedekindZetaData K` on `ℂ`
  (`xi_eq_entireCompletion`);
- `pole_K = 2^(r₁+r₂−n) h_K Reg_K/w_K > 0`.

Route. `Θ* + 1` at `(J, y)` is the theta series of the lattice of `J` at the parameters
`m_w e^(2y_w)`; the inversion formula of LFunctions §1.2, with covolume `2^(−r₂) abs(d_K)^(1/2) N(J)`,
parameter norm `2^(2r₂) e^(2Σ m_w y_w)` and the Euclidean dual of the lattice of `J` identified with
the lattice of its trace dual `J′` (Tau Ceti
`TauCeti.NumberField.mixedEmbedding.mixedDual_idealLattice`), gives
`(Θ* + 1)(J, y) = e^(−deg(J, y))·(Θ* + 1)(J′, −y)`. The weight `Θ/Θ*` and its transforms under
`(J, y) ↦ (J′, −y)` and under `y ↦ y + z` each sum to `1` over the moves, so they give equal
integrals to every move-invariant function; this is the reflection, and the invariance of haar_K
under translation. haar_K is finite on `[−2, −1]` (`Θ* ≥ 1` where `deg ≤ −1`, so `Θ/Θ* ≤ Θ` there,
and 3.3 at `s = 2`), hence locally finite by that invariance and a multiple of Lebesgue measure, the
multiple being pole_K. For `t ≥ 0` and real `s ≤ 2`, `e^(st) ≤ e^(2t)`, and for real `s > 1` 3.3
at `s` itself applies; so the restriction of charge_K to `[0, ∞)` has every real exponential
moment and ray_K is entire. Splitting `∫ e^(st)` at `t = 0` and
reflecting the negative half gives the second clause. So `ξ_K` is entire and agrees for real `s > 1`
with `2^(−n)s(s − 1)` times the completed Dedekind zeta function (3.3 and Tau Ceti
`TauCeti.LFunctions.completedDedekindZeta_eq_mul_dedekindZeta`), hence everywhere with `2^(−n)`
times the entire completion, which is entire (ZerosOfLFunctions §0.2); its value at `1` is `2^(−n)`
times the residue `2^(r₁+r₂) h R/w` of the completed function (Tau Ceti
`TauCeti.LFunctions.tendsto_sub_one_mul_completedDedekindZeta`). (OAI26lib: Analytic/Zeta/Point.lean,
Charge.lean, Xi.lean, which prove these steps without a Galois hypothesis.)

*Needs:* §3.3; LFunctions §§1.2 and 3.5; ZerosOfLFunctions §0.2; Tau Ceti
`TauCeti.NumberField.mixedEmbedding.mixedDual_idealLattice`,
`TauCeti.LFunctions.completedDedekindZeta_eq_mul_dedekindZeta`,
`TauCeti.LFunctions.tendsto_sub_one_mul_completedDedekindZeta`,
`TauCeti.LFunctions.dedekindZetaData`,
`TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion`.

**Checks.**

- `pole_ℚ = 2^(1−1)·1·1/2 = 1/2`, and `ξ_ℚ` is half of `zetaEntireCompletion` of ZerosOfLFunctions
  §0.2, whose value at `0` and `1` is `1`. A normalisation without `2^(−n)` (the manuscript's
  `Ξ_F = 2^(r₁+r₂) ξ_F`, OAI26RHE §3.7, p. 286, is another) would give `ξ_ℚ(1) = 1`.
- `pole_(ℚ(i)) = 2^(1−2)·1·1/4 = 1/8`, `pole_(ℚ(√−3)) = 2^(−1)/6 = 1/12` and
  `pole_(ℚ(√2)) = log(1 + √2)/2 ≈ 0.4407`.

### 3.5 The spectrum and the zeros of the completed Dedekind zeta function

For every number field `K`, the points of the spectrum, with their multiplicities, are the zeros of
`completedDedekindZeta K` with their orders. Hence `Z(K)` holds exactly when
`(dedekindZetaData K).GeneralizedRiemannHypothesis` holds, exactly when
`NumberField.ExtendedRiemannHypothesis K` holds (`zerosOnLine_iff_extendedRiemannHypothesis`); and
`Z(ℚ)` holds exactly when `RiemannHypothesis` holds. (OAI26lib: Analytic/Zeta/Modulus.lean, RH, the
condition `Z(K)` itself; the library relates it to no other form of the Riemann hypothesis.)

Route: by 3.4 and ZerosOfLFunctions §0.2 the orders of `ξ_K` are those of the completed
function away from `0` and `1`, where the entire completion does not vanish; then
RiemannHypothesisStatementsAndConsequences §§9.3 and 9.5 (the Records bullet) for the two
predicates, and Tau Ceti `NumberField.extendedRiemannHypothesis_rat_iff` at `ℚ`.

*Needs:* §3.4; ZerosOfLFunctions §0.2; RiemannHypothesisStatementsAndConsequences §§9.3 and 9.5;
Tau Ceti `TauCeti.LFunctions.AnalyticLFunctionData.GeneralizedRiemannHypothesis`,
`NumberField.ExtendedRiemannHypothesis`, `NumberField.extendedRiemannHypothesis_rat_iff`.

### 3.6 The zeros of ξ_K

For every number field `K`:

- (a) `ξ_K(s) = s(s − 1) 2^(−n) abs(d_K)^(s/2) Γ_ℝ(s)^(r₁) Γ_ℂ(s)^(r₂) ζ_K(s)` on `Re s > 1`;
- (b) `ξ_K(1 − s) = ξ_K(s)` and `ξ_K(s̄) = conj ξ_K(s)`, so the spectrum is invariant under
  `z ↦ 1 − z` and `z ↦ z̄`, with multiplicities;
- (c) every point of the spectrum has `0 < Re z < 1`;
- (d) every disc contains finitely many points of the spectrum, and
  `Σ 1/(abs(z)·abs(1 − z))` over the spectrum converges;
- (e) `ξ_ℚ` has no real zero.

For `K` Galois over `ℚ`, which is totally real or totally complex, (a) takes the closed form
`ξ_K(s) = s(s − 1) e^(Cs) (Γ(s/k)/2)^c exp(Σ_(p, j≥1) c_K(p, j) p^(−js)/j)` on `Re s > 1`, with
`k = 2` if `K` has a real place and `1` otherwise, `c` the number of infinite places,
`C = (n/2)(R_K − log(2π/k))`, and `c_K(p, j) = f_p g_p` if the residue degree `f_p` of the primes
over `p` divides `j` and `0` otherwise, `g_p` their number. (OAI26lib: Analytic/Zeta/Formula.lean,
formula, which has (a) in this closed form; Analytic/Zeta/Edge.lean, zeros_strip and no_real_zero,
which are (c) and (e); Analytic/Zeta/Peel.lean, spectrum_finite, the finiteness in (d); these for
Galois `K`; and Analytic/Zeta/Xi.lean, xi_symm, the first symmetry of (b), for every `K`.)

Route. (a) is 3.4 with 3.3. (b): the definition, and charge_K is a real measure. (c): the spectrum
is the zero set of the entire completion (3.5), which ZerosOfLFunctions §5.6a places in the closed
strip `0 ≤ Re s ≤ 1`, and ZerosOfLFunctions §6.5 removes the two edges. (d): the zeros of an entire
function that is not identically zero (`ξ_K(1) = pole_K ≠ 0`) are isolated; and ZerosOfLFunctions
§5.6a gives the summability of `m_ρ/(1 + (Im ρ)²)`, which bounds the sum since
`abs(z)·abs(1 − z) ≥ (Im z)²` and the finitely many zeros with `abs(Im z) ≤ 1` lie off `0` and `1`.
(e): for real `s > 0` with `s ≠ 1`, `ξ_ℚ(s) = s(s − 1)Γ_ℝ(s)ζ(s)/2`, both sides being analytic on
`Re s > 0` off `1` and equal on `Re s > 1` by (a), where `ζ_ℚ = ζ` (Tau Ceti
`TauCeti.LFunctions.dedekindZeta_rat_eq_riemannZeta`); so `ξ_ℚ` is positive at real `s > 1` and on
`(0, 1)`, where `ζ < 0` (Tau Ceti `TauCeti.riemannZeta_lt_zero`); it equals `pole_ℚ = 1/2` at `0`
and `1` (3.4), and (b) carries positivity to real `s < 0`. The closed form: for Galois `K` the
arithmetic factors at `p` are equal (Mathlib
`Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`),
`log ζ_K(s) = Σ_p g_p Σ_j p^(−f_p js)/j`, and in both cases
`e^(Cs)(Γ(s/k)/2)^c = 2^(−n) abs(d_K)^(s/2) Γ_ℝ(s)^(r₁) Γ_ℂ(s)^(r₂)`.

*Needs:* §§3.3–3.5; ZerosOfLFunctions §§5.6a and 6.5; Tau Ceti `TauCeti.riemannZeta_lt_zero`,
`TauCeti.LFunctions.dedekindZeta_rat_eq_riemannZeta`; Mathlib
`riemannZeta`, `NumberField.dedekindZeta`,
`Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`.

**Checks.**

- At `ℚ(i)` (`k = 1`, `c = 1`, `n = 2`, `R = log 2`): `C = log 2 − log 2π = −log π`, and both forms
  of the archimedean factor are `π^(−s)Γ(s)/2`, since `2^(−2)·4^(s/2)·2(2π)^(−s) = π^(−s)/2`; at
  `s = 2` both are `1/(2π²) ≈ 0.0507`. Without `2^(−n)` the general form would be four times larger.
- `abs(ρ)·abs(1 − ρ) = 1/4 + 14.1347² ≈ 200.04` at the first zero `1/2 + 14.1347i` of `ζ`; the
  summand `1/(Im ρ)²` would be undefined at a real zero, which (e) excludes only at `ℚ`.

### 3.7 The explicit formula

For every number field `K` and `0 < x ≤ 1`, with the sums over the spectrum,

```text
Σ (x^z + x^(1−z) − 1 − x)/(2z(1 − z))
  = (1 − x) log x + (nγ/2 − C_K)(1 − x) + (r₁/2) arch₂(x) + r₂ arch₁(x) + ramps_K(x),
```

where `C_K = (1/2) log abs(d_K) − (r₁/2) log π − r₂ log 2π`,
`arch_k(x) = k(1 − x + x log x) − Σ_(j≥0) (1 − x^(k(j+1)+1))/((j + 1)(k(j + 1) + 1))` for `k = 1, 2`
(`arch`), and `ramps_K(x) = Σ_(𝔭, j≥1) log N𝔭 · max(N𝔭^(−j) − x, 0)` over the nonzero prime ideals
`𝔭` of `𝒪_K` (`ramps`); the statement is `explicit_formula`. For `K` Galois this is the form
`(n/2) arch_k(x)` with `C = (n/2)(R_K − log(2π/k))` and the prime sum
`Σ_(p, j≥1) c_K(p, j) log p · max(p^(−j) − x, 0)`. (OAI26lib: Analytic/Zeta/Explicit.lean, explicit,
ramps; Analytic/Zeta/Arch.lean, arch.)

Route. Write `L(x)` for the left side, `S` for the sum of `1/(z(1 − z))` over the spectrum and
`Z(y)` for the sum of `y^z/(z(1 − z))`. By 3.6(b), `L(x) = x·Z(1/x) − ((1 + x)/2)·S` and
`S = Z(1)`. Tau Ceti's first Riesz explicit formula for Dedekind zeta functions
(`TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`),
whose zero series runs over the zeros of the entire completion with multiplicity, that is over the
spectrum (3.5), gives for `y ≥ 1`

```text
Σ_(N𝔞 ≤ y) Λ(𝔞)(y/N𝔞 − 1) + y(1 + EK) − y log y
  = Z(y) + r₁ G₂(y) + r₂ G₁(y) + D + (r₁ + r₂ − 1)(1 + log y),
```

with `EK` the Euler–Kronecker constant of `K` (`NumberField.eulerKroneckerConstant`),
`G_k(y) = −Σ_(j≥0) y^(−k(j+1))/(k(j + 1)(k(j + 1) + 1))` and `D` the finite part at `0` of
`ζ_K′/ζ_K`. The functional equation, the finite part at `1` (Tau Ceti
`TauCeti.LFunctions.logDerivFinitePart_dedekindZetaC_one`) and the values of the digamma function at
`1/2` and `1` (ZerosOfLFunctions §1.4; Mathlib `Complex.digamma_one`, `Complex.digamma_one_half`)
give `D = n(log 2π + γ) − log abs(d_K) − EK`. Apply the formula at `y = 1/x` and at `y = 1`, where
the Riesz sum vanishes, and substitute; `EK` cancels, `x·Σ_(N𝔞≤1/x) Λ(𝔞)(1/(xN𝔞) − 1)` is
`ramps_K(x)`, and `Σ_(j≥0) 1/((j + 1)(k(j + 1) + 1))` is `2 − 2 log 2` for `k = 2` and `1` for `k = 1`.
The Galois form follows because a Galois field is totally real (`r₁ = n`) or totally complex
(`r₂ = n/2`) and the ideals of norm `p^j` carrying `Λ` are the `𝔭^i` with `f_p i = j`.

*Needs:* §§3.5 and 3.6; ZerosOfLFunctions §1.4; Tau Ceti
`TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`,
`TauCeti.LFunctions.dedekindZetaRieszZeroSide`, `TauCeti.LFunctions.logDerivFinitePart_dedekindZetaC_one`,
`NumberField.eulerKroneckerConstant`, `TauCeti.LFunctions.completedDedekindZeta_one_sub`; Mathlib
`Ideal.absNorm`, `Complex.digamma_one`, `Complex.digamma_one_half`.

**Checks.**

- Both sides vanish at `x = 1`: every summand on the left is `0`, `arch_k(1) = 0`, and
  `ramps_K(1) = 0`.
- At `K = ℚ` and `x = 1/2` the right side is
  `−0.346574 + 0.430486 − 0.130812 + 0 ≈ −0.046899` (`ramps_ℚ(1/2) = 0`, no prime power below `2`);
  with `log 2π` in place of `log π` in `C_ℚ` it would be `≈ 0.126388`.
- As `x → 0`, the left side tends to `−S/2` and, since `Σ_(n≤y) Λ(n)/n = log y − γ + o(1)`, the right
  side at `ℚ` tends to `−1 − γ/2 + (1/2)log 4π ≈ −0.0230957`: so `S = 2 + γ − log 4π`, twice the sum
  `Σ Re(1/ρ) ≈ 0.0230957` recorded in ZerosOfLFunctions §5.6.
- `arch₁(x) = x log x + (1 − x) log(1 − x)`; at `x = 0.37` both forms give `≈ −0.65895`.

### 3.8 The effective count of primes from the zeros

`Z(ℚ)` implies `P(1/2)`: some `C > 0` has `abs(θ(e^x) − e^x) ≤ C e^(x/2)(1 + x)²` for every
`x ≥ 0`. Route: 3.5 turns `Z(ℚ)` into `RiemannHypothesis`, and RankAndOrderOfVanishing §4.1(b) gives
`P(1/2)`; put `y = e^x`. (OAI26lib: Analytic/PNT.lean, W, Effective; Analytic/Zeta/PNT.lean,
effective.) The manuscript counts prime ideals of any field with error `O(x^(11/20) log² x)`
(OAI26RHE §3.8, p. 287); the library and this section count rational primes.

*Needs:* §3.5; RankAndOrderOfVanishing §4.1.

**Checks.**

- At `x = 0` the sum of `log p` over primes with `log p ≤ 0` is empty, so the left side is `1` and
  every admissible `C` is at least `1`.

### Examples

`ξ_ℚ` and its value `1/2` at `0` and `1` (3.4); the poles of `ℚ(i)`, `ℚ(√−3)` and `ℚ(√2)` (3.4); the
explicit formula at `ℚ` and `x = 1/2` (3.7).

### Dependencies

3.1 needs only the libraries. 3.2 needs 3.1. 3.3 needs 3.2. 3.4 needs 3.3, LFunctions §§1.2 and
3.5 and ZerosOfLFunctions §0.2. 3.5 needs 3.4, ZerosOfLFunctions §0.2 and
RiemannHypothesisStatementsAndConsequences §§9.3 and 9.5. 3.6 needs 3.3–3.5 and ZerosOfLFunctions
§§5.6a and 6.5. 3.7 needs 3.5, 3.6 and ZerosOfLFunctions §1.4. 3.8 needs 3.5 and
RankAndOrderOfVanishing §4.1.

## Layer 4: four-corner kernels and a zero criterion

The kernels are the zero sides of the explicit formula for the indicator functions of two bands; by
3.7 they are elementary functions of the bands plus prime sums, and their growth detects zeros off
the line.

### 4.1 Glass functions and four-corner kernels

For a number field `K` and `x, y > 0`, the *glass function* `glass` is
`glass_K(x, y) = Re Σ (x^z y^(1−z) − (x + y)/2)/(z(1 − z))` over the spectrum. For bands `A`, `B` and
reals `i`, `j`, with `(a′, b′) = e^i·A` and `(a″, b″) = e^j·B`, the *four-corner kernel* `kernel` is

```text
kernel_K(A, B; i, j) = e^((i+j)/2) [glass_K(1/a′, 1/a″) − glass_K(1/b′, 1/a″)
                                     − glass_K(1/a′, 1/b″) + glass_K(1/b′, 1/b″)].
```

With `flash_A(z) = a^(−z) − b^(−z)` and `toll(A, B; z) = flash_A(z) flash_B(1 − z)/(z(1 − z))`: for
every number field `K`, the sum over the spectrum of `toll(A, B; z) e^((j−i)(z−1/2))` converges
absolutely to `kernel_K(A, B; i, j)`, and `toll(A, B; z) ≠ 0` at every point of the spectrum.
(OAI26lib: Analytic/DES/Wave.lean, glass, flash, toll, kernel; kernel_sum and toll_ne, for Galois
`K`.)

Route: the four-corner sum of `x^z y^(1−z)` over `x ∈ {1/a, 1/b}`, `y ∈ {1/a″, 1/b″}` with signs is
`flash_A(z) flash_B(1 − z)`, the terms `(x + y)/2` cancel, a shift by `e^i` multiplies flash by
`e^(−iz)`, and the symmetries of 3.6(b) make the sum real; absolute convergence is 3.6(d), since
`abs(flash_A(z)) ≤ 2 max(1, 1/a)` on the strip `0 < Re z < 1`. `flash_A(z) = 0` would need
`e^(zℓ_A) = 1`, so `Re z = 0`, which 3.6(c) excludes.

- `glass_K(x, x) = 0`, `glass_K(x, y) = glass_K(y, x)` and `glass_K(cx, cy) = c·glass_K(x, y)` for
  `c > 0`.
- `kernel_K(A, B; i + u, j + u) = kernel_K(A, B; i, j)` for every real `u`.

*Needs:* §3.6.

### 4.2 The glass formula

For every number field `K` and `0 < y ≤ x`,

```text
glass_K(x, y) = (x − y)(log y − log x + nγ/2 − C_K) + x((r₁/2) arch₂(y/x) + r₂ arch₁(y/x)) + x·ramps_K(y/x).
```

Route: by 3.6(b), `glass_K(x, y) = x·L(y/x)` with `L` the left side of 3.7; apply 3.7. (OAI26lib:
Analytic/DES/Wave.lean, glass_explicit, for Galois `K`.)

*Needs:* §§3.6, 3.7 and 4.1.

### 4.3 Kernels of totally complex fields on short bands

For every totally complex number field `K` and band `A` with `b ≤ 2a`,
`kernel_K(A, A; 0, 0) = 2n_K·target_K(A)` (`kernel_self_eq_target`). Route: `glass_K(x, x) = 0`, so
the bracket is `−2 glass_K(1/a, 1/b)`; at `y/x = a/b ≥ 1/2` every term of ramps_K vanishes
(`N𝔭^(−j) ≤ 1/2`); with `r₁ = 0`, `r₂ = n/2`, `C_K = (n/2)(R_K − log 2π)` and
`arch₁(x) = x log x + (1 − x) log(1 − x)`, 4.2 gives
`n μ_A(R_K − log 2π − γ) + 2μ_A ℓ_A + 2n·edge(A) = 2n·target_K(A)`. (OAI26lib:
Analytic/DES/Trace.lean, diagonal, for Galois totally complex `K`.)

*Needs:* §§1.11 and 4.2; Mathlib `NumberField.IsTotallyComplex`.

**Checks.**

- At `ℚ(i)` and refBand, 4.2 gives `−2·L(2/3) = −2·(−0.135155 + 0.573982 − 0.636514) ≈ 0.395375`,
  and `4·target(refBand) ≈ 4·0.0988437 ≈ 0.395375`.
- The hypothesis "totally complex" is needed: at `ℚ` the kernel at refBand is `≈ 0.068234`, while
  `2·target_ℚ(refBand) ≈ 0.101793`.
- The hypothesis `b ≤ 2a` is needed: at `ℚ(i)` and the band `(1, 3)` the ramp of the prime of norm
  `2` contributes `log 2·(1/2 − 1/3) ≈ 0.1155` to `L(1/3)`, which lowers the kernel by `≈ 0.2310`
  below `4·target(1, 3)`.

### 4.4 A zero criterion

For every number field `K` and bands `A`, `B`, write `G(t) = kernel_K(A, B; 0, t)`.

- (a) `Z(K)` holds if and only if `G` is bounded on `[0, ∞)`, if and only if for every `ε > 0` there
  is `C` with `abs(G(t)) ≤ Ce^(εt)` for all large `t` (`zerosOnLine_tfae`).
- (b) If, for every `ε > 0`, `G(t) ≤ Ce^(εt)` for all large `t`, then `Z(K)` holds; and if `ξ_K` has
  no real zero and, for every `ε > 0`, `G(t) ≥ −Ce^(εt)` for all large `t`, then `Z(K)` holds
  (`zerosOnLine_of_one_sided`).
- (c) In particular, if for some reals `σ` and `C`, `abs(G(t)) ≤ σ G(t) + Ct` for all large `t`, and
  either `σ < 1` or `ξ_K` has no real zero, then `Z(K)` holds.

(OAI26lib: Analytic/DES/Line.lean, line_test, which is (c) for Galois `K` with `σ = 0` or no real
point.)

Route. Under `Z(K)`, `abs(G(t)) ≤ Σ abs(toll(A, B; z))` by 4.1. Conversely, for `Re s > 1/2`
dominated convergence gives `∫_0^∞ G(t) e^(−st) dt = Φ(s)` with
`Φ(s) = Σ toll(A, B; z)/(s − z + 1/2)` over the spectrum, a meromorphic function on `ℂ` (by 3.6(d)
the series converges locally uniformly off the finitely many nearby poles) whose poles are the points
`z − 1/2`, simple with leading coefficient the multiplicity of `z` times `toll(A, B; z) ≠ 0`. For
`θ > 0` apply Tau Ceti's one-sided Landau theorem
(`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`) to `G` and to
`−G`. Under a two-sided bound, if `Φ` had a pole with real part `> θ`, the rightmost poles found for
`G` and `−G` would be one real pole whose leading coefficient is both negative and positive; so `Φ`
has no pole in `Re s > θ`. At a real point `z` of the spectrum (`0 < z < 1` by 3.6(c)),
`flash_A(z)`, `flash_B(1 − z)` and `z(1 − z)` are positive, so every real pole of `Φ` has a positive
leading coefficient: under an upper bound the theorem, applied to `G`, leaves no pole in `Re s > θ`.
Under a lower bound and no real zero of `ξ_K`, `Φ` has no real pole, so the theorem, applied to
`−G`, leaves none either. As `θ > 0` is arbitrary, no point of the spectrum has `Re z > 1/2`, and by
3.6(b) none has `Re z < 1/2`. For (c): `abs(σ) < 1` gives `abs(G) ≤ Ct/(1 − abs(σ))`; `σ ≥ 1` gives
`G ≥ −Ct/(1 + σ)`; `σ ≤ −1` gives `G ≤ Ct/(1 − σ)`.

*Needs:* §§3.6 and 4.1; Tau Ceti `TauCeti.HasLaplace`,
`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`; Mathlib
`MeromorphicOn`, `meromorphicOrderAt`, `meromorphicTrailingCoeffAt`.

**Checks.**

- The hypothesis on real points is needed for the lower bound in (b): `g(t) = e^(t/4)`, the
  contribution of a real point `z = 3/4` with positive coefficient, satisfies `g ≥ −Ct` and has
  transform `1/(s − 1/4)` with its pole at the real point `1/4 > 0`. It fails `g ≤ Ce^(εt)` for
  `ε < 1/4`, so the upper bound of (b), which needs no such hypothesis, does not apply to it.
- `ξ_ℚ` has no real zero (3.6(e)), so (b) applies to `ℚ` with a lower bound alone.

### Examples

The kernels of `ℚ(i)` and `ℚ` at the reference band (4.3); the exponential `e^(t/4)` (4.4).

### Dependencies

4.1 needs 3.6. 4.2 needs 3.6, 3.7 and 4.1. 4.3 needs 1.11 and 4.2. 4.4 needs 3.6 and 4.1.

## Layer 5: the merge inequality, shadows and calibration

The merge inequality bounds the excess of a batch below by pair sums of kernels; a shadow is a lower
bound of that form surviving a limit; calibration and destruction follow.

### 5.1 Shelves, gaps, amounts and hues

A band `A` is on the *shelf* `D` (`OnShelf`) if `D ≥ 10`, `1/D ≤ a`, `b ≤ D`, `b − a ≥ 1/D` and
`b ≤ 2a`. A finite set `t` of positive reals has *gaps* `L` (`Gaps`) if any two points of `{0} ∪ t`
are at least `L` apart. `Ready_K(t)` (`Ready`) holds if `t` has at most one point or `Z(ℚ)` and
`Z(K)` hold. `Amount(M, t, m, f)` (`Amount`) means `m > 0`, `f(0) = m`, `2e^(−i/10) ≤ f(i) ≤ 1` for
`i ∈ t`, and `Σ_({0}∪t) f ≤ M`. `Hue_K(c)` (`Hue`) means `−1/n_K ≤ c ≤ 1`. With `A_0 = A` and
`A_i = refBand` for `i ≠ 0` (`bandAt`), `ping_K(A; i, j) = kernel_K(A_i, A_j; i, j)` (`ping`) and
`ideal_K(A, c; i, j) = c_i c_j ping_K(A; i, j) + (1 − c_i c_j) ping_ℚ(A; i, j)` (`ideal`). Finally
`energy(t, f) = Σ_(i∈t) f(i)²·i` (`energy`), `pairSum(t, f, r) = Σ_(i<j in {0}∪t) f(i) f(j) r(i, j)`
(`pairSum`) and `dev(w, z) = 1 + abs(e − n_K w)`, `e` the entropy per lane of the batch `z` (1.10).
(OAI26lib: Analytic/DES/Scale.lean, Shelf; Pairs.lean; Hue.lean; Ideal.lean, ping, ideal.)

*Needs:* §§1.10, 3.2 and 4.1.

**Checks.**

- refBand is on every shelf `D ≥ 10`; the band `(1, 3)` is on none (`b > 2a`).

### 5.2 Fading and the merge inequality

For `κ : K → F` and `P` over `F`, *Fade(κ)* holds when for all `D ≥ 10`, `M ≥ 0` and `η > 0` there
are `C ≥ 0` and `L ≥ 1` such that for every `t` with gaps `L` and `Ready_K(t)`, every `(m, f)` with
`Amount(M, t, m, f)` and all large `w`, every band `A` on the shelf `D`, batch `z` over `K` with
`Cube(w)` and `Tagged(κ, A, m)`, and `c` with `Hue_K(c_i)` on `{0} ∪ t` satisfy

```text
0 ≤ n_K excess_z(A, m) + C·dev(w, z)·energy(t, f) + pairSum(t, f, ideal_K(A, c)) + η.
```

Theorem: for `K` Galois over `ℚ`, `κ : K → F`, under WAPI, and for `P` with Laws, Harvest and
Rebates, `Coarse(κ)` implies `Fade(κ)`. (OAI26lib: Analytic/DES/Fade.lean, Fade, fade. OAI26RHE
3.6.11, p. 266, states the merge inequality (3.24), p. 272, for several high bands.)

Route, in the library's steps. (1) Revealing residues modulo a product of prime powers (the kernel
clause of 2.3) raises the potential `ht − s·e` by at most `#I(s n_K(W − R_K/2) − Σ_p` mean local
gain`)`. (2) Merging a batch tagged at colours `σ_i`, bands `b_i` and orders `m_i` with a batch tagged
at a higher band gains, at an unramified `p`, `Σ_(i,j) m_i m_j log p Σ_k [Frob^k σ_i = σ_j]·overlap(b_i, b_j; p^k)`,
by the multi clause of 2.7 and the congruence `abs(ι_v(σ_j c) − ι_v(σ_i c)^(p^k)) < 1` of an
arithmetic Frobenius. (3) Induction over the times, then the second clause of 2.6 on the merged
batch: the savings are bounded by the potentials plus fees. (4) Drawing colour `i` with law
`c_i δ_id + (1 − c_i)·`uniform on `Gal(K/ℚ)`, the mean of `n_K[Frob^k σ_i = σ_j]` is
`c_i c_j c_K(p, k) + (1 − c_i c_j)`, because the Frobenius at an unramified `p` is unique and has
order `f_p` (Mathlib `IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`;
Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`). (5) The coarse input at the high times
bounds the potentials. (6) By 4.2 the pole term minus the prime sums of two bands with
`j − i ≥ 2D²` is the kernel up to `Ce^(−(j−i)/2)(1 + 2(j − i))`, ramified primes costing `O(t)`;
replacing the high bands near `(e^i, 1.5e^i)` by refBand uses `Z(ℚ)` and `Z(K)` between two high
times (4.4(a)) and nothing when `t` has one point, hence Ready. (7) Dyadic orders are interpolated
to real amplitudes by a two-point random choice.

*Needs:* §§2.1, 2.5–2.7, 2.11, 4.2, 4.4 and 5.1; Mathlib `IsArithFrobAt.exists_of_isInvariant`,
`AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`; Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`.

### 5.3 Shadows

`down_K(A, m) = m² kernel_K(A, A; 0, 0)/2` (`down`). For a number field `K`, reals `D`, `H`, a band
`A` and `m ∈ ℕ`, `Shadow_K(D, A, m, H)` (`Shadow`) holds when `A` is on the shelf `D`, `m > 0`, and
for all `M ≥ 0` and `η > 0` there are `C ≥ 0` and `L ≥ 1` such that every `t` with gaps `L` and
`Ready_K(t)`, every `f` with `Amount(M, t, m, f)` and every `c` with `Hue_K(c_i)` on `{0} ∪ t`
satisfy `0 ≤ down_K(A, m) + H + C·energy(t, f) + pairSum(t, f, ideal_K(A, c)) + η`. (OAI26lib:
Analytic/DES/Shadow.lean, down, Shadow.)

No section of this roadmap exhibits a shadow: by 5.4 a shadow of any `K` gives `Z(ℚ)`, which is the
Riemann hypothesis (3.5).

*Needs:* §5.1.

### 5.4 Shadows place the zeros on the line

For every number field `K`, `Shadow_K(D, A, m, H)` implies `Z(ℚ)` and `Z(K)` (`Shadow.zerosOnLine`).

Route. Take `t = {τ}` for one large `τ` (so Ready holds and pairSum has the single pair
`(0, τ)`), `f = m` at `0` and `1` at `τ`, `c_0 = 1` and `c_τ = c`: the shadow gives `B ≥ 0` with
`−Bτ ≤ c·kernel_K(A, refBand; 0, τ) + (1 − c)·kernel_ℚ(A, refBand; 0, τ)` for all large `τ` and every
`c ∈ [−1/n_K, 1]`. At `c = 0`, `kernel_ℚ ≥ −Bτ`, and `ξ_ℚ` has no real zero (3.6(e)), so 4.4(b) gives
`Z(ℚ)`. Under `Z(ℚ)`, `abs(kernel_ℚ(A, refBand; 0, τ)) ≤ E` with `E` the sum of `abs(toll)` (4.1).
At `c = 1`, `kernel_K ≥ −Bτ`; at `c = −1/n_K`, `kernel_K ≤ n_K Bτ + (n_K + 1)E`; so 4.4(a) gives
`Z(K)`. (OAI26lib: Analytic/DES/Line.lean, Shadow.listen and Shadow.line, for Galois `K`.)

*Needs:* §§3.6, 4.1, 4.4 and 5.3.

### 5.5 Shadows from fading

Let `K` be Galois over `ℚ`, `κ : K → F` and `P` over `F`. If `Fade(κ)`, `m > 0` and, frequently as
`w → ∞`, there are a band `A` on the shelf `D` and a batch `z` with `Cube(w)`, `Tagged(κ, A, m)`,
`n_K excess_z(A, m) ≤ down_K(A, m) + H` and `dev(w, z) ≤ V`, then `Shadow_K(D, A, m, H)` for some
band `A`. With Laws and Rebates, `Fade(κ)` and `Coarse(κ)` give a shadow. Route: the shelf is
compact, so a subsequence of the bands converges and the kernels with it (4.1 is continuous in the
bands). For the second statement, let `C` be the constant of the coarse input and `L` a time from
which it holds, fix one time `i ≥ max(10, L)` and a dyadic order `m` it allows, and take `T` from
2.13. The coarse bands at time `i`, within `e^(−2i)` of `(e^i, 1.5e^i)`, lie on the shelf
`D = 10e^i`, and the coarse batches satisfy the first statement with
`H = n_K C m² e^(−i) i + m² E/2`, `E` the supremum of `abs(kernel_K(A, A; 0, 0))` over the bands `A`
on that shelf, and `V = 2 + m + n_K(T + abs(R_K))`: the caps of 2.13 bound `e` above and the coarse
input bounds it below. (OAI26lib: Analytic/DES/Shadow.lean, Fade.project, Fade.shadow, which calls
caps.)

*Needs:* §§2.5, 2.7, 2.11, 2.13, 4.1, 5.2 and 5.3.

### 5.6 Shadows have nonnegative height

For every number field `K`, `Shadow_K(D, A, m, H)` implies `H ≥ 0` (`Shadow.height_nonneg`). Route:
5.4 gives `Z(ℚ)` and `Z(K)`. Under them, for `K` and for `ℚ`, the full double sum
`power_K(t, f) = Σ_(i, j ∈ {0}∪t) f(i) f(j) ping_K(A; i, j)` (and `power_ℚ` likewise) is a spectral
energy, a sum over the zeros of a mass times a squared chord, since on the line
`toll(A_i, A_j; z) = flash_(A_i)(z)·conj(flash_(A_j)(z))/abs(z)²`; in particular the diagonal terms
`ping_K(A; i, i)` and `ping_ℚ(A; i, i)` are nonnegative. As `abs(c_i) ≤ 1`, the diagonal terms of
`ideal_K(A, c)` are nonnegative too, and `ideal_K(A, c)` is symmetric; so with `c_0 = 1` and
`f(0) = m`, keeping only the diagonal term at `0`, `2(down_K(A, m) + pairSum(t, f, ideal_K(A, c)))`
is at most the double sum of `f(i) f(j) ideal_K(A, c; i, j)`, which is
`power_ℚ(t, f) + power_K(t, c f) − power_ℚ(t, c f)`. For the `L ≥ 1` of the shadow and each `N`,
take the integers `k ≥ N` up to the first point where the harmonic mass `H_N = Σ_k 1/(k + 1)`
reaches `N + 1` (so `N + 1 ≤ H_N ≤ N + 2`), the times `a_N(k + 1)` with spacing
`a_N = L + 1/(N + 1)`, and the probability weights `1/((k + 1)H_N)`. These times have gaps `L`,
`energy(t, weight) = a_N/H_N → 0`, and the exponential sum of the weights at a frequency `u ≠ 0` is
eventually at most `4/(abs(u)·H_N)` in modulus, so it tends to `0`, while at `u = 0` it is `1` (on a
fixed spacing `a` it would be `1` at `u = 2π/a`). Take `f = (p + b)·weight` on the times, with
`1 ≤ p + b ≤ B`, and hues `c = p/(p + b)`, where `b ≥ 1 + (n_K + 1)·sup abs(p)` makes `Hue_K(c_i)`
hold; for large `N`, `Amount(m + B, t, m, f)` holds. The chords of `f` and `c f` differ by
`b·flash_refBand` times the exponential sum, which tends to `0` at the ordinates of the zeros of
`ξ_ℚ`, none of which is `0` (3.6(e)), so the two rational energies have the same limit; choosing `p`
to cancel the low band `m·flash_A` at finitely many ordinates, then at all, gives `2H ≥ 0`.
(OAI26lib: Analytic/DES/Power.lean, power, power_eq, power_bound; Analytic/DES/Wash.lean, wash;
Analytic/DES/Response.lean, Shadow.response, Shadow.resolve, for Galois `K`, which the library
assumes because its spectral lemmas are proved for Galois fields; the route uses only 3.6, 4.1 and
5.4, which hold for every number field.)

*Needs:* §§3.6, 4.1, 5.1, 5.3 and 5.4.

### 5.7 Calibration

For `K` Galois and totally complex, `κ : K → F` and `P` over `F`: if `Fade(κ)` holds and every
shadow of `K` has `H ≥ 0`, then `Calibrated(κ)`. Route: if calibration fails, 5.5 with
`H = −n_K ε` gives a shadow, using 4.3 (`m² target_K = down_K/n_K`) and the baseline of fading; its
height is negative. (OAI26lib: Analytic/DES/Shadow.lean, Fade.close. OAI26RHE 3.6.11–3.6.12,
pp. 266–273, state the calibration, taking the zeros from the manuscript's Lemma 3.20, p. 121, and
choosing the high bands by a separation argument with `ζ(1/2) ≠ 0`, Definition 3.135, p. 272.)

*Needs:* §§2.11, 4.3, 5.2, 5.3 and 5.5.

### 5.8 Destruction

Under WAPI, every setup `P` over a number field `F` with Laws, Harvest and Rebates satisfies
`Destruction(P)`. Route: caps are 2.13. Under `Coarse(κ)` for a Galois totally complex `K`: 5.2
gives `Fade(κ)`, 5.5 a shadow, 5.4 its `Z(ℚ)` and 3.8 `P(1/2)`; 5.6 and 5.7 give `Calibrated(κ)`.
(OAI26lib: Analytic/DES/Response.lean, destruction.)

*Needs:* §§2.1, 2.5–2.7, 2.11, 2.13, 3.8, 5.2 and 5.4–5.7.

### Examples

The single-time test `t = {τ}` of 5.4; refBand on every shelf (5.1).

### Dependencies

5.1 needs 1.10, 3.2 and 4.1. 5.2 needs 2.1, 2.5–2.7, 2.11, 4.2, 4.4 and 5.1. 5.3 needs 5.1. 5.4
needs 3.6, 4.1, 4.4 and 5.3. 5.5 needs 2.5, 2.7, 2.11, 2.13, 4.1, 5.2 and 5.3. 5.6 needs 3.6, 4.1,
5.1, 5.3 and 5.4. 5.7 needs 2.11, 4.3, 5.2, 5.3 and 5.5. 5.8 needs 2.1, 2.5–2.7, 2.11, 2.13, 3.8,
5.2 and 5.4–5.7.

## Worked examples

- *The Gaussian field `ℚ(i)`.* `n = 2`, `r₂ = 1`, `d = −4`, `h = 1`, `w = 4`: `pole = 1/8` (3.4);
  `C = −log π` and the archimedean term of 3.7 is `arch₁` (3.6, 3.7); the only prime ideal of norm
  below `3` is `(1 + i)`, of norm `2`, so `ramps(x) = 0` for `x ≥ 1/2` and
  `ramps(1/3) = (log 2)/6`; at refBand, `kernel(refBand, refBand; 0, 0) ≈ 0.395375 = 4·target`
  (4.3).
- *The rationals.* For `Re s > 1`, `ξ_ℚ(s) = s(s − 1)π^(−s/2)Γ(s/2)ζ(s)/2` (3.6(a)); the entire
  function `ξ_ℚ` has value `1/2` at `0` and `1` (3.4) and no real zero (3.6(e)), and
  `S = 2 + γ − log 4π` (3.7); `Z(ℚ)` is `RiemannHypothesis` (3.5).

## Downstream consumers

- The planned PressureLawsAndTaggedPacketsPartII would prove instances of the world rules and the
  tag rule (2.1), the pressure laws (2.5), harvest (2.6), rebates (2.7) and Gaussian coupons (2.8),
  and that a setup over a Galois field with the pressure laws, harvest and rebates has Gaussian
  coupons.
- The planned PressureLawsAndTaggedPacketsPartIII would prove engines (2.10), the coarse input (2.11)
  and the packet estimates (2.12) together with `P(1/2)`.
- These instances lie outside this roadmap, and no roadmap it cites states them.
- Statements reading the zeros of Dedekind zeta functions through indicator weights may use
  Layers 3 and 4 for every number field.

## Scope and ownership

This roadmap owns the setting of Layer 1 (scenes, frames, cells, the measure Λ on every
finite-dimensional real inner product space with its elementary API, signal models, rings of
two-sided ghost sequences, worlds, tests, flows, setups, batches, edge and target), the interfaces
of Layer 2 with caps from the pressure laws and rebates (2.13), the measure form of the completed
zeta function of a number field with its relation to the library's Dedekind zeta function (3.1–3.6),
the explicit formula for indicator weights (3.7), the four-corner kernels and the zero criterion
(Layer 4), and the merge inequality, shadows, calibration and destruction (Layer 5). Other roadmaps
that need the measure Λ or scenes cite 1.2 and 1.1.

It leaves:

- the effective count `P(σ)` to RankAndOrderOfVanishing §4.1, which 3.8 composes with 3.5;
- the first Riesz explicit formula for Dedekind zeta functions, stated by
  RiemannHypothesisStatementsAndConsequences §8.4a and already in the library as Tau Ceti
  `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`,
  which 3.7 specialises;
- the explicit formula for admissible weights and every class character to
  ClassicalArithmeticCompletion §5.0: at the trivial character and the weight
  `u ↦ max(sinh((log(1/x) − u)/2), 0)` its zero side is `−x^(−1/2)` times that of 3.7. 3.7 is kept
  as the closed form of that instance: its zero sum converges absolutely, its archimedean terms are
  the elementary functions `arch_k`, and it is the form that Layer 4 reads;
- Landau's theorem for Laplace transforms, stated by PositivityOfDirichletSeriesWithKernels §§6.3
  and 6.4 and already in the library as Tau Ceti
  `TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`, which 4.4 applies;
- the existence, uniqueness and order of Frobenius elements, already in Mathlib and Tau Ceti (5.2);
- the prime number theorem `θ(e^x)/e^x → 1`, already in Mathlib as `Chebyshev.tendsto_theta_div_atTop`,
  which an instance of harvest in the planned PressureLawsAndTaggedPacketsPartII would use;
- the instances of the interfaces, which lie outside this roadmap and which no roadmap it cites
  states: they are the subject of the planned PressureLawsAndTaggedPacketsPartII (world rules and
  the tag rule, pressure laws, harvest, rebates, Gaussian coupons) and
  PressureLawsAndTaggedPacketsPartIII (engines, the coarse input, packet estimates with `P(1/2)`).
  The formal library cited in 2.1 does not prove the world rules or the tag rule either: WAPI.lean
  states them as the classes Rules and TagRules, joined in the class WAPI, gives no instance of WAPI
  and obtains Rules and TagRules only from it, and the library's theorem destruction
  (Analytic/DES/Response.lean) assumes WAPI.

No section states a Riemann hypothesis outright. `Z(ℚ)` is equivalent to Mathlib's
`RiemannHypothesis` (3.5), which GeneralizedRiemannHypothesisFromWindowBounds §5.2 states as a
theorem target, and for abelian `K`, `Z(K)` is equivalent to the extended Riemann hypothesis for `K`
(3.5), which AnalyticNumberTheoryPartI §2.42 reduces to `RiemannHypothesis` and the generalized
Riemann hypothesis for Dirichlet L-functions, GeneralizedRiemannHypothesisFromWindowBounds §5.1.
Were the instances of the planned Parts II and III proved, 5.5 and 5.4 would give `Z(K)` for every
Galois totally complex field `K`; that route rests on a machine-written, unrefereed manuscript and
its formal library. The manuscript's packet theorem for one constructed system (OAI26RHE
Theorem 3.24) and its Lemma 3.20, which asserts the Riemann hypothesis for every Dedekind zeta
function by citing other work, are not stated here.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.stdGaussian` (the standard Gaussian measure of a finite-dimensional inner
  product space, invariant under linear isometries) and `ProbabilityTheory.complexMGF` (the complex
  moment generating function of a measure), in 1.2, 2.4 and 3.2.
- `MeasureTheory.Measure.map`, `MeasureTheory.Measure.prod`, `MeasureTheory.Measure.restrict`,
  `MeasureTheory.Measure.withDensity`, `MeasureTheory.lintegral_lintegral_swap` (Tonelli).
- `PadicComplex`, `IsUltrametricDist`, `IsPowMul`, `NormedAlgebra`, `IsAlgClosed`, `TensorProduct`,
  `NumberField.RingOfIntegers`, `NumberField.RingOfIntegers.basis`.
- `InnerProductSpace`, `FiniteDimensional`, `LinearIsometry`, `ConvexOn`, `Multiset`, `AddCommGroup`.
- `FractionalIdeal`, `FractionalIdeal.absNorm`, `toPrincipalIdeal`, `Ideal.absNorm`,
  `NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`,
  `NumberField.InfinitePlace.prod_eq_abs_norm` (the product formula), `NumberField.discr`,
  `NumberField.dedekindZeta`, `NumberField.IsTotallyComplex`, `IsGalois`,
  `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`.
- `NumberField.mixedEmbedding.covolume_integerLattice` (the covolume `2^(−r₂) abs(d_K)^(1/2)` of the
  lattice of `𝒪_K` in the mixed space), `ZLattice.isAddFundamentalDomain` (a fundamental domain of a
  lattice) and `EuclideanSpace.volume_ball` (the volume of a Euclidean ball), in 2.13.
- `IsArithFrobAt.exists_of_isInvariant` (existence of an arithmetic Frobenius) and
  `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt` (uniqueness at an unramified prime), in 5.2.
- `Complex.Gammaℝ`, `Complex.Gammaℂ`, `Real.Gamma_eq_integral`, `Real.eulerMascheroniConstant`,
  `Complex.digamma_one`, `Complex.digamma_one_half`, `riemannZeta`, `RiemannHypothesis`.
- `analyticOrderNatAt`, `MeromorphicOn`, `meromorphicOrderAt`, `meromorphicTrailingCoeffAt`.
- `Chebyshev.theta`; `Chebyshev.tendsto_theta_div_atTop` is recorded in the scope.

### From Tau Ceti

- `TauCeti.NumberField.mixedEmbedding.mixedDual_idealLattice`: the Euclidean dual of the lattice of a
  fractional ideal is the image of the lattice of its trace dual (3.4).
- `TauCeti.LFunctions.completedDedekindZeta_eq_mul_dedekindZeta`,
  `TauCeti.LFunctions.tendsto_sub_one_mul_completedDedekindZeta`,
  `TauCeti.LFunctions.completedDedekindZeta_one_sub`, `TauCeti.LFunctions.dedekindZetaData`,
  `TauCeti.LFunctions.AnalyticLFunctionData.entireCompletion` (3.4, 3.6, 3.7).
- `TauCeti.LFunctions.AnalyticLFunctionData.GeneralizedRiemannHypothesis`,
  `NumberField.ExtendedRiemannHypothesis`, `NumberField.extendedRiemannHypothesis_rat_iff` (3.5).
- `TauCeti.riemannZeta_lt_zero`: `ζ(σ) < 0` for `0 < σ < 1`; and
  `TauCeti.LFunctions.dedekindZeta_rat_eq_riemannZeta`: `ζ_ℚ(s) = ζ(s)` for `Re s > 1` (3.6).
- `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`,
  `TauCeti.LFunctions.dedekindZetaRieszZeroSide`,
  `TauCeti.LFunctions.logDerivFinitePart_dedekindZetaC_one`, `NumberField.eulerKroneckerConstant`:
  the first Riesz explicit formula for every number field and every cutoff `y ≥ 1`, its zero side
  over the zeros of the entire completion with multiplicity, and the finite part at `1` (3.7).
- `TauCeti.HasLaplace`,
  `TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`: the one-sided
  Landau theorem for a function bounded above by `C e^(θu)` whose transform continues
  meromorphically to `Re s > θ` (4.4).
- `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`: the order of an arithmetic Frobenius at an
  unramified prime of a Galois extension is the inertia degree (5.2).

### From TauCetiRoadmap.LFunctions

- §1.2: the theta series of a lattice with one parameter per infinite place and its inversion
  formula, `θ_L(y) = covol(L)⁻¹ N(y)^(−1/2) θ_(L^∨)(y⁻¹)` for a full lattice `L` and positive
  parameters `y`, in Tau Ceti as `TauCeti.LFunctions.latticeTheta_inv` (3.4).
- §3.5: the completed Dedekind zeta function, its residue `2^(r₁+r₂) h R/w` at `1`, its functional
  equation and the record `dedekindZetaData` with simple poles at `0` and `1` (3.4).

### From TauCetiRoadmap.ZerosOfLFunctions

- §0.2: the entire completion of a record, entire, nonvanishing at the cleared poles, with the
  orders of the completed function elsewhere (3.4, 3.5).
- §1.4: the logarithmic derivatives of the gamma factors (3.7).
- §5.6a: the zeros of the entire completion of the Dedekind zeta function lie in the closed strip and
  `Σ m_ρ/(1 + (Im ρ)²)` converges (3.6).
- §6.5: no zero of the completed Dedekind zeta function on `Re s = 1` or `Re s = 0` (3.6).

### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences

- §9.3: the generalized Riemann hypothesis of a record (3.5).
- §9.5: the extended Riemann hypothesis of a number field and its equivalence with the generalized
  Riemann hypothesis of `dedekindZetaData K` (the Records bullet) (3.5).

### From TauCetiRoadmap.RankAndOrderOfVanishing

- §4.1: the statement `P(σ)` and its clause (b), `RiemannHypothesis` implies `P(1/2)` (2.11, 3.8).

## References

- [OAI26RHE] OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition, repository `openai/math`;
  machine-written, not peer reviewed. Cited by printed number: Lemma 3.20 (p. 121), Theorem 3.24
  (p. 122), §3.4 (p. 173), 3.4.9–3.4.17 (pp. 185–198), 3.4.24 (p. 209), §3.5 (p. 231), 3.6.1–3.6.8
  (pp. 242–257) with Lemmas 3.118, 3.121 and 3.122 (pp. 246, 250, 251), Lemma 3.130 (p. 264), 3.6.11
  (p. 266), the merge inequality (3.24) and Definition 3.135 (p. 272), 3.6.12 (p. 273), §3.7
  (p. 286), §3.8 (p. 287), §3.9 (p. 288).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  `openai/math` at commit `25d68c0`, folder `lean/OAI/NumberTheory/RankCircuits` (Lean 4 with
  Mathlib); machine-written, unrefereed, consulted as text. Cited by path and declaration name at
  each section.
