# Roadmap: diversities and their tight spans

**Summary.** A *diversity* on a set `X` is a function `δ` on the finite subsets of `X`, with
`δ(A) ≥ 0`, `δ(A) = 0` exactly when `A` has at most one point, and the triangle inequality
`δ(A ∪ C) ≤ δ(A ∪ B) + δ(B ∪ C)` whenever `B` is nonempty. Restricted to pairs it is a metric;
the diameter of finite sets in a metric space is a diversity, and the integral of the pointwise
spread (maximum minus minimum) of integrable functions is a pseudo-diversity, the same notion
without the strict positivity. The word is used in the
sense of Bryant and Tupper; it is unrelated to Leinster's diversity of a probability distribution
and to diversity relations in modal logic.

The roadmap builds the tight span of a diversity, following the metric tight span of Isbell and
Dress. Its points are the minimal functions `f` on finite subsets with `f(∅) = 0` and
`δ(A₁ ∪ ⋯ ∪ Aₖ) ≤ f(A₁) + ⋯ + f(Aₖ)` for every finite family. Headline results: the tight span
`T_X` carries a diversity `δ_T` into which `X` embeds by `x ↦ (A ↦ δ(A ∪ {x}))`; a diversity is
hyperconvex exactly when it is injective, and `T_X` is hyperconvex and is the injective envelope
of `X`; for the diameter diversity of a metric space, `T_X` is the metric tight span with its
diameter diversity. Two metric consequences follow: the induced metric of a hyperconvex diversity
is complete, and if the diversity is also bounded, every map nonexpansive for the induced metric
has a fixed point. Finally, the `L¹` diversities satisfy a cyclic inequality
`2 δ(A₁ ∪ ⋯ ∪ Aₙ) ≤ δ(A₁ ∪ A₂) + ⋯ + δ(Aₙ ∪ A₁)` for `n ≥ 2` nonempty sets, and on a finite set
they are exactly the nonnegative combinations of cut diversities.

Everything is stated on Mathlib alone (finite sets, minimal elements, diameters, Bochner integrals).
The roadmap runs parallel to InjectiveMetricSpacesAndTightSpans (hyperconvex metric spaces and
Isbell's tight span) and to L1MetricsAndTheCutCone (the metric cut cone); it uses neither.

Layer 1 defines diversities and their maps. Layer 2 builds the tight span and its diversity.
Layer 3 proves the hyperconvexity and envelope theorems. Layer 4 treats the diameter diversity,
completeness and fixed points. Layer 5 treats `L¹` and cut diversities.

## Conventions

- `X`, `Y`, `Y₁`, `Y₂` are types with decidable equality; finite subsets are `Finset`s. For a
  finite family `𝒜` of finite subsets, `⋃ 𝒜` is `𝒜.sup id`, and `⋃ ∅ = ∅`.
- A *pseudo-diversity* is `δ : Finset X → ℝ` with `δ ≥ 0`, `δ(A) = 0` when `A` has at most one
  point, and the triangle inequality for nonempty `B`. A *diversity* also has `δ(A) > 0` when `A`
  has two or more points. The *induced metric* is `d(x, y) = δ({x, y})`.
- The image of a finite set under a map uses classical decidable equality on the target.
- `T_X`, the tight span, is a set of functions `Finset X → ℝ`, ordered pointwise. Its diversity
  `δ_T` is defined on finite subsets of the subtype `T_X`.
- Real suprema `⨆` are Mathlib's conditionally complete ones: an unbounded or empty family has
  supremum `0`. The suprema in §2.3 and §4.1 are over families bounded above (proved there), or
  over an empty index type in §4.1 (for `F = ∅` or `X` empty), which gives the intended value `0`.
- In Layer 5, the *spread* of `g : X → ℝ` on a finite `A` is `max g − min g` over `A`, and `0` on
  `∅`. For a measure `μ` on `Ω` and `f : X → Ω → ℝ`, the `L¹` diversity of `f` sends `A` to the
  integral over `ω` of the spread of `x ↦ f x ω` on `A`. The cut diversity of `U ⊆ X` is `1` on
  sets meeting both `U` and its complement, and `0` otherwise.

## Layer 1: diversities and their maps

### 1.1 Diversities

Definitions `IsPseudoDiversity` and `IsDiversity`, as in the Conventions ([BT12, (D1)–(D2)];
[BT14, §2] relaxes (D1) to pseudo-diversities).

- Monotonicity: `A ⊆ B` gives `δ(A) ≤ δ(B)`. For one new point `b`, the triangle inequality with
  `B = {b}` and `C = ∅` gives `δ(A) ≤ δ(A ∪ {b}) + δ({b}) = δ(A ∪ {b})`; induct ([BT12, Prop. 2.1]).
- Overlapping unions: if `A ∩ B` is nonempty, `δ(A ∪ B) ≤ δ(A) + δ(B)` (triangle inequality with
  the middle set `A ∩ B`). Hence for a point `z`, `δ(A) ≤ δ(A ∪ {z}) ≤ ∑_{a ∈ A} δ({z, a})`.
- The induced metric of a diversity is a metric ([BT12, Prop. 2.1]).

*Needs:* none.

**Checks.**
- On `X = {1, 2, 3}`, the function `δ(A) = |A| − 1` (`0` on `∅`) is a diversity: pairs have
  value `1` and the whole set `2`, and each instance of the triangle inequality holds (checked on
  all `8 · 7 · 8` triples of subsets with `B` nonempty).
- The cut diversity of `{1}` on `{1, 2, 3}` is a pseudo-diversity and not a diversity: it vanishes
  on `{2, 3}`.

### 1.2 Nonexpansive maps and embeddings

A map `φ : Y₁ → Y₂` is *nonexpansive* from `δ₁` to `δ₂` when `δ₂(φ(A)) ≤ δ₁(A)` for every finite
`A`, and an *embedding* when it is injective and `δ₂(φ(A)) = δ₁(A)` for every finite `A`
([BT12, Def. 2.5, Def. 3.2]). Definitions `IsNonexpansive` and `IsDiversityEmbedding`.

- A map nonexpansive between diversities is nonexpansive for the induced metrics.
- For diversities, the injectivity in the definition of an embedding is automatic: if
  `φ x = φ y` with `x ≠ y`, then `δ₁({x, y}) = δ₂({φ x}) = 0`, although `δ₁` is positive on
  two-point sets.

*Needs:* none.

### Dependencies

Layer 1 uses nothing outside Mathlib.

## Layer 2: the tight span

### 2.1 Tight functions

A function `f : Finset X → ℝ` is *admissible* for `δ` when `f(∅) = 0` and
`δ(⋃ 𝒜) ≤ ∑_{A ∈ 𝒜} f(A)` for every finite family `𝒜`; the *tight span* `T_X` is the set of
admissible functions that are minimal for the pointwise order ([BT12, Def. 2.2]). Definitions
`IsAdmissible` and `tightSpan`.

**Theorem.** For every `δ : Finset X → ℝ`, every admissible `g` lies above some `f` in `T_X`.
(Proved here. The source uses this in the proofs of its Theorems 2.8, 3.3 and 3.6 without a
proof.) Lean: `IsAdmissible.exists_tight_le`.

- Taking `𝒜 = {A}` shows `f(A) ≥ δ(A)` for admissible `f`; for a pseudo-diversity, `f ≥ 0`.

*Needs:* Mathlib `zorn_le_nonempty₀`.

**Checks.**
- Two points `a, b` with `δ({a, b}) = 1`. The admissible functions are those with `f(∅) = 0`,
  `f({a}), f({b}) ≥ 0`, `f({a}) + f({b}) ≥ 1` and `f({a, b}) ≥ 1`. The tight span is the segment
  of `f` with `f({a}) = t`, `f({b}) = 1 − t`, `f({a, b}) = 1`, `0 ≤ t ≤ 1`; the admissible `g`
  with `g({a}) = g({b}) = g({a, b}) = 1` lies above each point of it.

Route. Let `S` be the set of admissible `f ≤ g`, ordered by the reverse of the pointwise order;
`g ∈ S`. Let `C ⊆ S` be a nonempty chain and `h(A) = inf_{c ∈ C} c(A)`, which exists since
`c(A) ≥ δ(A)`. Then `h(∅) = 0` and `h ≤ g`. For a finite family `𝒜 = {A₁, …, Aₖ}` and `ε > 0`,
pick `cᵢ ∈ C` with `cᵢ(Aᵢ) < h(Aᵢ) + ε/k`; the chain has a least of `c₁, …, cₖ`, call it `c`,
and `δ(⋃ 𝒜) ≤ ∑ c(Aᵢ) ≤ ∑ cᵢ(Aᵢ) < ∑ h(Aᵢ) + ε`. So `h ∈ S` is a bound of `C`. Zorn's lemma gives
an element `f` of `S` minimal for the pointwise order within `S`. If `f′ ≤ f` is admissible, then
`f′ ≤ g`, so `f′ ∈ S` and `f ≤ f′`: `f` is minimal among all admissible functions.

### 2.2 The supremum formula

**Theorem.** Let `δ` be a diversity and `f : Finset X → ℝ`. Then `f ∈ T_X` exactly when
`f(∅) = 0` and, for every finite `A`, `f(A)` is the least upper bound of the numbers
`δ(A ∪ ⋃ 𝒜) − ∑_{B ∈ 𝒜} f(B)` over finite families `𝒜` ([BT12, Thm. 2.3]). Lean:
`mem_tightSpan_iff`.

The statement uses a least upper bound rather than an equation with `⨆`: the equation is false
for junk reasons. On `X = ℕ` with `δ(A) = |A| − 1` (`0` on `∅`), the zero function makes every
family unbounded, so each `⨆` is `0 = f(A)`, while `f` is not admissible.

- For `f ∈ T_X`: `f` is monotone, `f(A ∪ B) ≤ f(A) + f(B)`,
  `f(A ∪ C) ≤ δ(A ∪ B) + f(B ∪ C)` for nonempty `B`, and `f(A)` is also the least upper bound of
  `δ(A ∪ B) − f(B)` over single finite sets `B` ([BT12, Prop. 2.4]).
- For a point `p` and tight `f, g`, `f(A) − g(A) ≤ f({p}) + g({p})`: by the third bullet with
  `B = {p}`, `C = ∅`, `f(A) ≤ δ(A ∪ {p}) + f({p})`, and `g(A) + g({p}) ≥ δ(A ∪ {p})` by
  admissibility.

*Needs:* §1.1, §2.1.

**Checks.**
- On `{1, 2, 3}` with `δ(A) = |A| − 1`, the function with value `1/2` on points, `3/2` on pairs
  and `2` on the whole set satisfies the single-set formula of the last bullet at every `A`, but
  it is not admissible (`1/2 + 1/2 + 1/2 < 2`), so not tight: the formula over families is needed
  ([BT12, Example 2]).

Route ([BT12, Thm. 2.3]). If `f` is tight, each number in the family is at most `f(A)` by
admissibility applied to `𝒜 ∪ {A}` (when `A ∈ 𝒜`, admissibility for `𝒜` makes the number at
most `0 ≤ f(A)`).
If `u < f(A₀)` were another upper bound, then `A₀ ≠ ∅` (for `A₀ = ∅` the family `𝒜 = ∅` gives
the value `δ(∅) = 0 = f(∅)`), and the function equal to `f` except `u` at `A₀` is admissible
(for a family `𝒜` containing `A₀`, `u` bounds the number for `𝒜 ∖ {A₀}`, which gives the
inequality for `𝒜`), lies
below `f` and differs from it, against minimality. Conversely, the least-upper-bound property with
`𝒜 = {B₁, …}` gives admissibility, and any admissible `g ≤ f` has
`δ(A ∪ ⋃ 𝒜) − ∑ f(B) ≤ δ(A ∪ ⋃ 𝒜) − ∑ g(B) ≤ g(A)` for all `𝒜`, hence `f(A) ≤ g(A)`. The bullets
follow as in [BT12, Prop. 2.4].

### 2.3 The diversity of the tight span

For a finite set `F` of tight functions, `δ_T(F)` is the supremum, over choices `a(f)` of finite
subsets for `f ∈ F`, of `δ(⋃_{f ∈ F} a(f)) − ∑_{f ∈ F} f(a(f))`; it is `0` on `∅`
([BT12, after Def. 2.5]; [EP, Thm. 2.15]). Definition `tightSpanDiversity`.

**Theorem.** For a diversity `δ`, `δ_T` is a diversity on `T_X` ([BT12, Thm. 2.7]). Lean:
`isDiversity_tightSpanDiversity`.

- The family defining `δ_T(F)` is bounded above: for `X` empty it is `{0}`; otherwise fix `p`,
  then `δ(⋃ a(f)) ≤ ∑_f δ(a(f) ∪ {p})` (overlapping unions, §1.1) and
  `f(a(f)) ≥ δ(a(f) ∪ {p}) − f({p})`, so every value is at most `∑_{f ∈ F} f({p})`.
- `δ_T(F)` equals the supremum over finite families `𝒜` of `δ(⋃ 𝒜) − ∑_{A ∈ 𝒜} min_{f ∈ F} f(A)`
  for nonempty `F` ([BT12, (2.8)]).
- For `f ∈ F` and `F` with at least two members, `δ_T(F)` is the supremum over `𝒜` of
  `f(⋃ 𝒜) − ∑_{A ∈ 𝒜} min_{g ∈ F∖{f}} g(A)` ([BT12, Lemma 2.6]); in particular `δ_T({f, g})` is
  the supremum of `f(A) − g(A)` over finite `A`, and also of `g(A) − f(A)`.

*Needs:* §1.1, §§2.1–2.2.

Route. The second bullet is proved here. Given `𝒜` and `F`, send each `A ∈ 𝒜` to an `f` attaining
the minimum and let `a(f)` be the union of the sets sent to `f` (`∅` if none); subadditivity of
tight functions (§2.2) bounds the sum of minima below by `∑ f(a(f))`, and the unions agree. Given a
choice `a`, take `𝒜` the image of `a`; each minimum is at most `f(a(f))` for some `f` with that
value, and the remaining terms are `≥ 0`. Then follow [BT12, Lemma 2.6 and Thm. 2.7]: `𝒜 = {∅}`
gives `δ_T ≥ 0`; `δ_T` is monotone; `δ_T({f}) = 0` by `f ≥ δ` and subadditivity; for `f₁ ≠ f₂`,
`δ_T({f₁, f₂}) = sup_A (f₁(A) − f₂(A)) > 0`, since two distinct minimal admissible functions are
not comparable; and the triangle inequality follows from Lemma 2.6 and the subadditivity of the
middle point `h`, then monotonicity.

### 2.4 The Kuratowski embedding

The Kuratowski map sends `x` to the function `A ↦ δ(A ∪ {x})`, which lies in `T_X`
([BT12, Def. 2.5, Thm. 2.8]). Definition `kappa`; its membership proof is part of the
definition: admissibility is the triangle inequality with middle set `{x}`, applied along the
family, and if an admissible `g` lies below it, then `g({x}) ≤ δ({x}) = 0`, so
`δ(A ∪ {x}) ≤ g(A) + g({x}) ≤ g(A)`.

**Theorem.** Let `δ` be a diversity and write `κ` for the Kuratowski map.
- `κ` is an embedding of `δ` into `δ_T`.
- For finite `Y ⊆ X` and `f ∈ T_X`, `δ_T(κ(Y) ∪ {f}) = f(Y)`.
- If `δ′` is a diversity on `T_X` with `δ′(κ(Y) ∪ {f}) = f(Y)` for all finite `Y` and all
  `f ∈ T_X`, then `δ_T ≤ δ′` on every finite subset of `T_X`.

([BT12, Thm. 2.8].) Lean: `isDiversityEmbedding_kappa`.

*Needs:* §1.1, §§2.1–2.3.

**Checks.**
- In the two-point example of §2.1, `κ(a)` is the point `t = 0` and `κ(b)` the point `t = 1`,
  and `δ_T({κ(a), κ(b)}) = sup_A (κ(a)(A) − κ(b)(A)) = 1 = δ({a, b})` (attained at `A = {b}`).

Route ([BT12, Thm. 2.8]). Injectivity: `κ(x)({x}) = 0 < δ({x, y}) = κ(y)({x})`. Taking singletons
in §2.3 gives `δ_T(κ(Y)) ≥ δ(Y)`, and the triangle inequality, applied once for each set of a
family, gives `≤`. The formula for `κ(Y) ∪ {f}` comes from the single-set formula of §2.2 in one
direction and the same telescoping in the other. For the last part, write `F = κ(Y) ∪ G` and
bound each term of the second bullet of §2.3 by `δ′(κ(Y) ∪ F)` using the hypothesis and the
triangle inequality of `δ′` with middle sets `{f_A}`; monotonicity of `δ′` ends the proof.

### Examples

- The two-point segment of §2.1: `T_X` is a segment of length `1`, `κ` sends `a, b` to its ends.
- For a diversity on `X = {1, 2, 3}`, `T_X` has a three-dimensional cell when
  `2 δ(X) > δ({1, 2}) + δ({2, 3}) + δ({1, 3})` (for example `δ(A) = |A| − 1`), and is
  one-dimensional otherwise ([BT12, Example 1]).

### Dependencies

§2.2 uses §1.1 and §2.1; §2.3 uses §1.1 and §§2.1–2.2; §2.4 uses §1.1
and §§2.1–2.3; §2.1 uses only Mathlib's Zorn lemma.

## Layer 3: hyperconvexity and the injective envelope

### 3.1 Hyperconvex and injective diversities

`δ` is *hyperconvex* when for every `r : Finset X → ℝ` with `δ(⋃ 𝒜) ≤ ∑_{A ∈ 𝒜} r(A)` for every
finite family `𝒜`, some `z ∈ X` has `δ(Y ∪ {z}) ≤ r(Y)` for every finite `Y`
([BT12, Def. 3.2]). It is *injective* for a universe `v` when, for diversities `δ₁` on `Y₁` and
`δ₂` on `Y₂` (types in `v`), every embedding `π` of `δ₁` into `δ₂` and every nonexpansive `φ`
from `δ₁` to `δ`, some nonexpansive `ψ` from `δ₂` to `δ` has `ψ ∘ π = φ`. Definitions
`IsHyperconvex` and `IsInjectiveDiversity`.

**Theorem.** A diversity on `X : Type u` is hyperconvex exactly when it is injective for the
universe `max u v` ([BT12, Thm. 3.3]). Lean: `isHyperconvex_iff_isInjectiveDiversity`.

- A hyperconvex diversity has `X` nonempty: for `X` empty, `r = 0` satisfies the hypothesis.

*Needs:* §1.2, §§2.1–2.2.

**Checks.**
- The two-point diversity `δ({a, b}) = 1` is not hyperconvex: `r({a}) = r({b}) = 1/2`,
  `r({a, b}) = 1`, `r(∅) = 0` satisfies the hypothesis (every family covering `{a, b}` has sum at
  least `1`), but `z = a` gives `δ({a, b}) = 1 > 1/2 = r({b})`, and `z = b` likewise.

Route. Injective implies hyperconvex as in [BT12, Thm. 3.3], with one case added: replace `r(∅)`
by `0` (the hypothesis for `𝒜` follows from that for `𝒜 ∖ {∅}`, and `r(∅) ≥ δ(∅) = 0`) and take
`f ∈ T_X` below `r` (§2.1). If `f({x}) = 0` for some `x`, then `z = x` works: admissibility for the
family `{Y, {x}}` gives `δ(Y ∪ {x}) ≤ f(Y) + f({x}) = f(Y) ≤ r(Y)` (for `Y = {x}`, use
`δ({x}) = 0 ≤ f({x})`). Otherwise `f({x}) > 0` for every `x`; adjoin a point `x*` to `X` (as
`Option X`, lifted to the universe `max u v`) with `δ*(A ∪ {x*}) = f(A)`. The bullets of §2.2 give
the triangle inequality, and monotonicity of `f` with `f({x}) > 0` gives positivity on sets of two
or more points, so `δ*` is a diversity; the extension of the identity of `X` sends `x*` to the
required `z`. (Without the added case `δ*` can vanish on a two-point set: the source takes it for
a diversity.)
Hyperconvex implies injective by Zorn's lemma, as in the source. A partial extension is a pair
`(D, ψ)` with `π(Y₁) ⊆ D ⊆ Y₂` and `ψ : D → X` nonexpansive from `δ₂` restricted to `D`, with
`ψ ∘ π = φ`; the pair on `D = π(Y₁)` with `ψ(π(t)) = φ(t)` is one, because `π` is injective and
`δ(φ(A)) ≤ δ₁(A) = δ₂(π(A))`. Extension of maps orders the pairs; a chain has its union as an upper
bound, because nonexpansiveness is a condition on finite sets. For a maximal `(D, ψ)` and `y ∉ D`
it suffices to find `z ∈ X` with `δ(ψ(A) ∪ {z}) ≤ δ₂(A ∪ {y})` for every finite `A ⊆ D`. The source
puts `r = ∞` on sets outside `ψ(D)`; here `r` is real. If `D` is empty, take any point of `X`
(nonempty by the bullet above). Otherwise fix `p₀ ∈ D`, `q₀ = ψ(p₀)`; on `C ⊆ ψ(D)` let `r(C)` be
the infimum of `δ₂(A ∪ {y})` over finite `A ⊆ D` with `ψ(A) = C`, and on other `C` let
`r(C) = δ(C ∪ {q₀}) + δ₂({p₀, y})`. Given a family and `ε > 0`, choose for each of its sets `C`
inside `ψ(D)` a set `A_C` with `ψ(A_C) = C` and `δ₂(A_C ∪ {y}) ≤ r(C) + ε`, and let `U` and `V` be
the unions of the inside and of the outside sets. If no set is outside,
`δ(U) ≤ δ₂(⋃ A_C) ≤ δ₂(⋃ A_C ∪ {y}) ≤ ∑ δ₂(A_C ∪ {y})` (nonexpansiveness of `ψ`, then overlapping
unions at `y`). Otherwise `δ(U ∪ V) ≤ δ(U ∪ {q₀}) + δ({q₀} ∪ V)`; the first term is at most
`δ₂(⋃ A_C ∪ {p₀}) ≤ δ₂(⋃ A_C ∪ {y}) + δ₂({y, p₀}) ≤ ∑ δ₂(A_C ∪ {y}) + δ₂({y, p₀})`, the second at
most `∑ δ(C ∪ {q₀})` over the outside sets, and the outside sets carry at least one copy of
`δ₂({p₀, y})`. Letting `ε → 0` gives the hypothesis of hyperconvexity; its point `z` has
`δ(ψ(A) ∪ {z}) ≤ r(ψ(A)) ≤ δ₂(A ∪ {y})`, so setting `ψ(y) = z` extends `ψ` nonexpansively, against
maximality.

### 3.2 The tight span is hyperconvex

**Theorem.** For a diversity `δ`, the diversity `δ_T` of the tight span is hyperconvex
([BT12, Thm. 3.6]). Lean: `isHyperconvex_tightSpanDiversity`.

*Needs:* §§2.1–2.3, §3.1.

Route ([BT12, Def. 3.4, Lemma 3.5, Thm. 3.6]). For finite `F ⊆ T_X` and finite `Y`, let `Φ_F(Y)`
be the infimum of `∑_{A ∈ 𝒜} min_{f ∈ F} f(A)` over families `𝒜` with union `Y` (`+∞` when `F`
is empty and `Y ≠ ∅`; `Φ_F(∅) = 0`). By the second bullet of §2.3, `δ_T(F)` is the supremum of
`δ(Y) − Φ_F(Y)` over finite `Y`, and joining near-optimal families with the minimising functions
attached gives `Φ_{F ∪ G}(Y ∪ Z) ≤ Φ_F(Y) + Φ_G(Z)`. Given `r` on finite subsets of `T_X` with the
hypothesis, put `r(∅) = 0` (as in §3.1) and `ω(A) = inf_F (r(F) + Φ_F(A))` over finite `F`. Each
term is at least `δ_T(F) + Φ_F(A) ≥ δ(A)` (the family `{F}` in the hypothesis), so `ω` is real,
`ω ≥ δ`, and `ω(∅) = 0` (take `F = ∅`). `ω` is admissible: for a family `𝒜` and `ε > 0` pick
`F_A` with `r(F_A) + Φ_{F_A}(A) ≤ ω(A) + ε`; then, with `G` the union of the `F_A`,
`δ(⋃ 𝒜) ≤ δ_T(G) + Φ_G(⋃ 𝒜) ≤ ∑_A r(F_A) + ∑_A Φ_{F_A}(A)` by the hypothesis on the family of the
distinct `F_A` (and `r ≥ δ_T ≥ 0`) and subadditivity of `Φ`. So §2.1 gives tight `g ≤ ω`. For
`F ⊆ {g}`, `δ_T(F ∪ {g}) = 0 ≤ r(F)`. For other finite `F` with `g ∉ F`, the third bullet of
§2.3 applied to `F ∪ {g}` and `g` gives
`δ_T(F ∪ {g}) = sup_A (g(A) − Φ_F(A)) ≤ sup_A (ω(A) − Φ_F(A)) ≤ r(F)`; for `g ∈ F` the same
bullet gives `sup_A (g(A) − Φ_{F ∖ {g}}(A))`, which is no larger since `Φ_F ≤ Φ_{F ∖ {g}}`.

### 3.3 The injective envelope

**Theorem.** Let `δ` be a diversity on `X` and `π` an embedding of `δ` into a hyperconvex
diversity `δ_Y` on a type `Y` in any universe. Some embedding `φ` of `δ_T` into `δ_Y` has
`φ(κ(x)) = π(x)` for every `x` ([BT12, Lemma 3.7, Thm. 3.8]). Lean:
`exists_isDiversityEmbedding_tightSpan`.

*Needs:* §1.2, §2.4, §3.1.

Route ([BT12, Lemma 3.7, Thm. 3.8]). By §3.1, `δ_Y` is injective for the universe `max v u`;
apply it, after lifting `X` and `T_X` to that universe, to the embedding `κ` and the
nonexpansive `π`, giving a nonexpansive `φ` with `φ ∘ κ = π`. For tight `f`, the function
`A ↦ δ_Y(π(A) ∪ {φ(f)})` is admissible (`π` is an embedding, then overlapping unions at `φ(f)`)
and below `f` (it is `δ_Y(φ(κ(A) ∪ {f})) ≤ δ_T(κ(A) ∪ {f}) = f(A)` by §2.4), hence equal to `f`.
So `φ(f) = φ(f′)` forces `f = f′`: `φ` is injective, and `F ↦ δ_Y(φ(F))` is a diversity on `T_X`
satisfying the hypothesis of the last part of §2.4, which gives `δ_T ≤ δ_Y ∘ φ`;
nonexpansiveness gives equality. (The source calls `δ_Y ∘ φ` a diversity before injectivity is
known.)

### 3.4 Hyperconvexity and the Kuratowski map

**Theorem.** A diversity is hyperconvex exactly when its Kuratowski map onto `T_X` is surjective,
that is, an isomorphism of `δ` with `δ_T` ([BT12, Cor. 3.9]). Lean:
`isHyperconvex_iff_surjective_kappa`.

*Needs:* §2.4, §§3.1–3.3.

Route ([BT12, Cor. 3.9]). If `δ` is hyperconvex, §3.3 with `π` the identity gives `φ` with
`φ ∘ κ = id`, injective, so `κ` is onto. If `κ` is onto, it is an isomorphism (§2.4), and
hyperconvexity of `δ_T` (§3.2) transports along it.

### Dependencies

§3.1 uses §1.2 and §§2.1–2.2; §3.2 uses §§2.1–2.3 and §3.1; §3.3 uses §1.2, §2.4 and §3.1;
§3.4 uses §2.4 and §§3.1–3.3.

## Layer 4: metric consequences

### 4.1 The tight span of a diameter diversity

The *diameter diversity* of a pseudometric space sends a finite set to its diameter
([BT12, Def. 4.1]). Definition `diameterDiversity`. For a metric space it is a diversity whose
induced metric is the given one.

**Theorem.** Let `X` be a metric space, `δ` its diameter diversity, and call `g : X → ℝ`
*extremal* when it is minimal among functions with `d(x, y) ≤ g(x) + g(y)` for all `x, y`.
- For `f ∈ T_X`, the function `g(x) = f({x})` is extremal, and
  `f(A) = max(diam A, max_{a ∈ A} g(a))` for nonempty finite `A`.
- Every extremal `g` is `x ↦ f({x})` for some `f ∈ T_X`.
- For finite `F ⊆ T_X`, `δ_T(F)` is the largest of `sup_x |f({x}) − f′({x})|` over `f, f′ ∈ F`
  (and `0` for `F` empty).

So restriction to singletons identifies `T_X` with the extremal functions, carrying `δ_T` to the
diameter for the uniform distance ([BT12, Thm. 4.3]). The extremal functions with the uniform
distance are the points of Isbell's metric tight span (InjectiveMetricSpacesAndTightSpans,
§§1.1, 4.1). Lean: `tightSpan_diameterDiversity`.

*Needs:* §1.1, §§2.1–2.3.

**Checks.**
- Two points at distance `1`: the extremal `g` with `g(a) = g(b) = 1/2` corresponds to the tight
  `f` with `f({a, b}) = max(1, 1/2) = 1`; the guess `f(A) = max_A g` would give `1/2`, which is
  not admissible. The uniform distance from it to `κ(a)`, where `g = (0, 1)`, is `1/2`.

Route (proved here; the source goes through metric injectivity and the categorical envelope). For
extremal `g`: `g ≥ 0` (take `x = y`); for every `a` and `ε > 0` some `y` has
`g(a) + g(y) < d(a, y) + ε` (otherwise lowering `g(a)` by `ε/2` keeps the inequalities, using the
case `y = a` for the pair `(a, a)`). Define `E_g(∅) = 0` and `E_g(A) = max(diam A, max_A g)`.
`E_g` is admissible: the diameter of `⋃ 𝒜` is `d(a, b)` with `a ∈ A₁`, `b ∈ A₂`; if `A₁ = A₂`,
`E_g(A₁) ≥ diam A₁`; otherwise `E_g(A₁) + E_g(A₂) ≥ g(a) + g(b) ≥ d(a, b)`, all other terms being
`≥ 0`. It is tight by §2.2: each number of §2.2 is at most `E_g(A)` by admissibility; if
`E_g(A) = diam A`, the family `∅` attains it; if `E_g(A) = g(a)`, the families `{{y}}` give
`diam(A ∪ {y}) − g(y) ≥ d(a, y) − g(y) > g(a) − ε`.
This proves the second part. For `f ∈ T_X`, `g = f({·})` is admissible for `d`; if `g′ ≤ g` is
admissible for `d`, then `E_{g′}` is admissible for `δ` (same argument, which used only
admissibility and `g′ ≥ 0`) and `E_{g′} ≤ f` (since `f ≥ δ` and `f` is monotone, §2.2), so
`E_{g′} = f` and `g′ = g`: `g` is extremal and `f = E_g`. For the third part, `δ_T({f₁, f₂})` is
the supremum of `f₁(A) − f₂(A)` (§2.3); with `fᵢ = E_{gᵢ}` this is at most
`max(0, sup (g₁ − g₂))` and at least `sup (g₁ − g₂)` (singletons) and `0` (`A = ∅`); by the
symmetry in §2.3 it equals `sup |g₁ − g₂|`, which is finite by the second bullet of §2.2. For
larger `F`, in the defining supremum of §2.3 the diameter of `⋃ a(f)` is `d(a, b)` with `a` in
`a(f₁)`, `b` in `a(f₂)`; dropping the other (nonnegative) terms bounds the value by the value for
`{f₁, f₂}` (or by `0` if `f₁ = f₂`), and monotonicity of `δ_T` gives the reverse inequality.

### 4.2 Completeness of the induced metric

**Theorem.** Let `δ` be a hyperconvex diversity. Every sequence `(sₙ)` that is Cauchy for the
induced metric (for every `ε > 0` some `N` has `δ({sₘ, sₙ}) < ε` for `m, n ≥ N`) converges for it:
some `x` has `δ({sₙ, x}) → 0` ([EP, Prop. 3.10]). Lean:
`IsHyperconvex.exists_tendsto_of_cauchy`.

*Needs:* §1.1, §3.1.

Route (a variant of [EP, Prop. 3.10], with an upper limit in place of the source's choice of tails).
Put `ρ(y) = limsup_m d(y, sₘ)`, finite since Cauchy sequences are bounded, and
`r(Y) = ∑_{y ∈ Y} ρ(y)`. For a family with union `Y ≠ ∅` and `ε > 0`, choose `m` with
`d(y, sₘ) ≤ ρ(y) + ε` for all `y ∈ Y`; then `δ(Y) ≤ ∑_{y ∈ Y} d(y, sₘ) ≤ r(Y) + |Y| ε`, and
`r(Y)` is at most the sum of `r` over the family since `ρ ≥ 0`. Hyperconvexity gives `x` with
`d(x, sₙ) ≤ ρ(sₙ) = limsup_m d(sₙ, sₘ)`, which tends to `0` by the Cauchy property.

### 4.3 Fixed points

**Theorem.** Let `δ` be a hyperconvex diversity bounded above on finite sets, and `T : X → X` a
map with `δ({T x, T y}) ≤ δ({x, y})` for all `x, y`. Then `T` has a fixed point ([EP, Thm. 4.2]).
Lean: `IsHyperconvex.exists_fixedPoint`.

Boundedness of the induced metric alone does not suffice: `δ(A) = |A| − 1` on a countably
infinite set has a tight span whose induced metric is bounded and carries a fixed-point-free
nonexpansive map ([EP, Thm. 3.11]).

*Needs:* §1.1, §3.1.

Route ([EP, Lemma 4.1, Thm. 4.2]). Call `A ⊆ X` admissible when it is an intersection of closed
balls of the induced metric; then `A = ⋂_x B̄(x, r_x(A))` with `r_x(A) = sup_{a ∈ A} d(x, a)`.
Order the nonempty admissible `T`-invariant sets by inclusion. A chain (the empty chain gives
`X`, nonempty by §3.1) has nonempty intersection: with `ρ(x) = inf_i r_x(Aᵢ)` and
`r(Y) = ∑_{y ∈ Y} ρ(y)`, a point of a small enough `Aᵢ` shows the hypothesis of hyperconvexity up
to `ε`, and the resulting `z` lies in every `Aᵢ`. Zorn gives a minimal `A`; then `A` equals the
ball hull of `T(A)`, so `r_x(A) = r_x(T(A))`. If `A` has two points, let
`c = sup_{n ≥ 2} (sup_{x₁, …, xₙ ∈ A} δ({x₁, …, xₙ}))/n`; it is positive and attained at some `N`
because `δ` is bounded (`sup δ / n → 0`). Choose `y₁, …, y_N ∈ A` with
`δ({y₁, …, y_N}) > (N − 1) c`; since `δ({y₁, …, y_N}) ≤ ∑_{i ≥ 2} d(y₁, yᵢ)`, two points of `A` are
at distance more than `c`. Put `p(x) = c` if `x ∈ A` and `r_x(A) > c`, and `p(x) = r_x(A)`
otherwise, and `r(Y) = ∑_{y ∈ Y} p(y)`. For finite `Y`, split off its points `y₁, …, yᵢ` in `A`
with `p = c` (or take any point of `A` if there is none). Then
`δ(Y) ≤ δ({y₁, …, yᵢ}) + ∑_{j > i} d(y₁, y_j) ≤ i c + ∑_{j > i} r_{y_j}(A)`, the middle step
because the supremum defining `c` bounds `δ` on `i`-point subsets of `A` by `i c`. So
hyperconvexity gives `x̄` with `d(x̄, x) ≤ p(x)` for all `x`. Then `x̄ ∈ A` and
`x̄ ∈ ⋂_{a ∈ A} B̄(a, c)`, so `A′ = A ∩ ⋂_{a ∈ A} B̄(a, c)` is a nonempty
admissible set; it is `T`-invariant because `r_{T y}(A) = r_{T y}(T(A)) ≤ r_y(A) ≤ c` for `y ∈ A′`;
and it is smaller than `A`, since its diameter is at most `c`, against minimality.

### Dependencies

§4.1 uses §1.1 and §§2.1–2.3; §§4.2–4.3 use §1.1 and §3.1.

## Layer 5: `L¹` diversities and cut diversities

### 5.1 The cyclic inequality

Definitions `spread` and `lOneDiversity`, as in the Conventions ([BT14, §2.1, item 3]).

**Theorem.** Let `μ` be a measure on `Ω` and `f : X → Ω → ℝ` with every `f x` integrable. The
`L¹` diversity `δ` of `f` is a pseudo-diversity, and for `n ≥ 2` and nonempty finite sets
`A₀, …, A_{n−1}`, `2 δ(A₀ ∪ ⋯ ∪ A_{n−1}) ≤ ∑ᵢ δ(Aᵢ ∪ A_{i+1})`, indices mod `n`
([BT14, Prop. 5]). Lean: `isPseudoDiversity_lOneDiversity`.

The source states the inequality without the two hypotheses; both are needed (Checks).

*Needs:* §1.1; Mathlib `MeasureTheory.integral_mono`, `MeasureTheory.integral_add`.

**Checks.**
- `n = 1` fails: `Ω` one point, `X = {0, 1} ⊆ ℝ` with `f x = x`, `A₀ = {0, 1}`: the left side is
  `2`, the right side `δ(A₀ ∪ A₀) = 1`.
- An empty set fails: same data, `n = 3`, `A₀ = {0}`, `A₁ = ∅`, `A₂ = {1}`: the left side is `2`,
  the right side `0 + 0 + 1 = 1`.
- On `{1, 2, 3}`, `δ(A) = |A| − 1` violates the inequality for the three singletons
  (`4 > 1 + 1 + 1`), so it is not an `L¹` diversity.

Route. Each integrand is a finite maximum minus a finite minimum of integrable functions, hence
integrable. The pseudo-diversity axioms hold pointwise for the spread (the diameter diversity of
`ℝ`) and integrate. By integration it suffices to prove the inequality for the spread of finite
sets of reals. Let the minimum of the union lie in `Aᵢ` and the maximum in `Aⱼ`. If
`i = j`, both `Aᵢ ∪ A_{i−1}` and `Aᵢ ∪ A_{i+1}` (the same term counted twice when `n = 2`) have
spread at least the spread of the union. Otherwise pick `y_k ∈ A_k` with `yᵢ` the minimum and
`yⱼ` the maximum; each of the two arcs of the cycle from `i` to `j` bounds `yⱼ − yᵢ` by the sum of
`|y_{k+1} − y_k| ≤ spread(A_k ∪ A_{k+1})` along it, and the two arcs use each term once
([BT14, Prop. 5]).

### 5.2 Finite `L¹` diversities are cut combinations

Definition `cutDiversity`, as in the Conventions ([BT14, §3.3]). Restricted to pairs, the cut
diversity of `U` is the cut semimetric of `U` (L1MetricsAndTheCutCone).

**Theorem.** Let `X : Type u` be finite and `δ : Finset X → ℝ`. Then `δ` is the `L¹` diversity of
some integrable family on some measure space `Ω : Type u` exactly when
`δ = ∑_U c(U) δ_U` for some `c ≥ 0` on the subsets `U` of `X` ([BT14, Prop. 9, (i) ⇔ (iii)]).
Lean: `exists_lOneDiversity_iff`.

*Needs:* §5.1.

**Checks.**
- On `{1, 2, 3}`, `δ(A) = |A| − 1` is not a cut combination: the pair values force weight `1/2`
  on each of the three nontrivial cuts (a set and its complement give the same cut), and then
  the whole set gets `3/2 ≠ 2`.

Route. If `δ = ∑ c(U) δ_U`, take `Ω` the finite subsets of `X`, all sets measurable, `μ` the sum
of `c(U)` times the Dirac mass at `U`, and `f x U = 1` if `x ∈ U`, else `0`; the spread of
`x ↦ f x U` on `A` is `δ_U(A)`. Conversely ([BT14, Prop. 9, (i) ⇒ (iii)]), put
`λ(U, ω) = max(0, min_{u ∈ U, v ∉ U} (f u ω − f v ω))` for `U ≠ ∅, X` and `0` otherwise; for each
`ω` the spread on `A` equals `∑_U λ(U, ω) δ_U(A)` (the `U` with `λ > 0` are the strict upper level
sets, and their gaps add up to the spread). `λ(U, ·)` is integrable, being dominated by
`|f u| + |f v|`; integrate and set `c(U) = ∫ λ(U, ω) dμ(ω) ≥ 0`.

### Dependencies

§5.1 uses §1.1; §5.2 uses §5.1.

## Scope and ownership

**Owned here.** Diversities and pseudo-diversities, their nonexpansive maps and embeddings, the
tight span of a diversity and its diversity, the Kuratowski embedding, hyperconvex and injective
diversities and their equivalence, the envelope property, the diameter-diversity comparison with
the metric tight span, completeness and the fixed-point theorem for hyperconvex diversities,
`L¹` and cut diversities, the cyclic inequality and the finite cut-cone description.

**Left to other roadmaps.** Hyperconvex and injective metric spaces, Isbell's metric tight span and
its uniqueness: InjectiveMetricSpacesAndTightSpans. The metric cut cone and `ℓ¹`-embeddable
metrics: L1MetricsAndTheCutCone. Diversity indices of probability distributions (Hill numbers):
AxiomaticCharacterizationsOfEntropy. This roadmap uses none of their statements.

**Not treated.** Phylogenetic and `ℝ`-tree diversities and their tight spans [BT12, §5], the
Steiner tree problem [BT12, §6], hypergraph Steiner diversities and min-cut / max-flow ratios
[BT14, Thm. 1–3, §5], distortion bounds and embedding dimension [BT14, §4], the dimension bound
of [BT14, Prop. 9 (ii)], and the explicit inequalities of [BT14, Props. 10–11].

**Prior formalization.** None found: no Lean development of Bryant–Tupper diversities, of
hyperconvex diversities or of diversity tight spans appears in pinned Mathlib or Tau Ceti, in the
roadmaps or open pull requests, or in an index of public Lean repositories.

## Exact supplier contracts

### From Mathlib

- `Minimal` (`Mathlib/Order/Defs/Unbundled.lean`): the tight span and extremal functions.
- `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`): §2.1, applied to the order dual.
- `Metric.diam` (`Mathlib/Topology/MetricSpace/Bounded.lean`): §4.1; for a finite set it is
  the largest distance between two of its points.
- `MeasureTheory.integral_mono`, `MeasureTheory.integral_add`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): §5.1, for integrable functions.
- `finRotate` (`Mathlib/Logic/Equiv/Fin/Rotate.lean`): the cyclic successor in §5.1.

## References

- [BT12] D. Bryant and P. F. Tupper, *Hyperconvexity and tight-span theory for diversities*,
  Adv. Math. 231 (2012) 3172–3198; [arXiv:1006.1095v5](https://arxiv.org/abs/1006.1095v5).
- [BT14] D. Bryant and P. F. Tupper, *Diversities and the geometry of hypergraphs*, Discrete
  Math. Theor. Comput. Sci. 16(2) (2014);
  [arXiv:1312.5408v3](https://arxiv.org/abs/1312.5408v3).
- [EP] B. Piątek and R. Espínola, *Diversities, hyperconvexity and fixed points*, Nonlinear Anal.
  95 (2014) 229–245; [arXiv:1303.7146v1](https://arxiv.org/abs/1303.7146v1).
