# Roadmap: the Michal–Bastiani calculus on locally convex spaces

**Summary.** Mathlib defines first derivatives (`HasFDerivAt`) on topological vector spaces, but
its calculus of `C^n` maps (`ContDiff`, Taylor series, iterated derivatives) lives on normed
spaces. Infinite-dimensional Lie
theory and global analysis need it on spaces that are not normable: the Fréchet space
`C^∞(K, ℝⁿ)`, spaces of test functions, the product `ℝ^ℕ`, locally convex direct limits. The
standard calculus there is that of Michal and Bastiani, in the form of Glöckner and Neeb,
[*Infinite-dimensional Lie groups*](https://arxiv.org/abs/2602.12362) [GN26]. A map `f` from an
open subset `U` of a real or complex locally convex space `E` to a locally convex space `F` is
`C¹` when it is continuous, every directional derivative
`df(x)(v) = lim_{t → 0} t⁻¹ (f(x + t v) − f(x))` exists, and `df : U × E → F` is jointly
continuous; `C^k` and `C^∞` follow by iterating. No norm, and no topology on spaces of linear maps,
is involved. This roadmap builds that calculus in Mathlib's own shapes. The notions `C^n` within a
set at a point, on a set, at a point and everywhere have exactly the arguments of Mathlib's
`ContDiffWithinAt`, `ContDiffOn`, `ContDiffAt` and `ContDiff`, and are defined through a Taylor
series up to order `n` exactly as Mathlib's are, with derivatives along lines
(`HasLineDerivWithinAt`) in place of Fréchet derivatives and joint continuity in place of
continuity for the operator norm.

The headline theorems, for Hausdorff locally convex spaces over `ℝ` or `ℂ`:

- **Calculus without completeness.** The mean value theorem
  `f(y) − f(x) = ∫₀¹ df(x + t(y − x))(y − x) dt` holds with a weak integral, which exists without
  any completeness of `F`. Composites of `C^n` maps are `C^n`, with the chain rule, for arbitrary
  source sets and locally convex target sets. The `k`-th differential is a continuous symmetric
  `k`-linear map, Taylor's formula holds with remainder a weak integral, and `C¹` maps are exactly
  the maps whose difference quotients extend continuously to `t = 0`.
- **Mathlib is the normed special case.** On normed spaces a Fréchet `C^k` map is Bastiani `C^k`
  with the same Taylor series, on every set; a Bastiani `C^(k+1)` map on a locally convex set is
  Fréchet `C^k`; the two notions agree at order `∞` and, on finite-dimensional spaces, at every
  order. On `ℓ²`, for every finite `k ≥ 1`, the map `x ↦ ((n + 1)⁻ᵏ sin((n + 1) xₙ))ₙ` is
  Bastiani `C^k` and not Fréchet `C^k`.
- **Inverse functions with Banach fibres.** For a Bastiani `C^k` map, `k ≥ 2`, between open
  subsets of Banach spaces, with parameters in a locally convex set with dense interior, the
  inverse and implicit function theorems hold with `C^k` conclusions. Beyond Banach spaces they
  fail, and so do existence and uniqueness for linear differential equations.
- **Manifold interface.** Models with corners on locally convex spaces, the groupoid of `C^n`
  transition maps, and the property of being `C^n` in charts, which is a local invariant property
  in Mathlib's sense. For a Mathlib model with corners on a normed space, the groupoid at order `∞`
  is Mathlib's `contDiffGroupoid ∞`.

The roadmap is meant as the analytic foundation of a planned roadmap on manifolds modelled on
locally convex spaces (manifolds, tangent and vector bundles, vector fields, forms, Lie groups),
which is not part of this repository yet; Layer 7 is the interface such a roadmap would build on.
This roadmap builds on Mathlib's calculus
for topological vector spaces (`HasDerivWithinAt`, `HasFDerivAt` by `IsLittleOTVS`), on Mathlib's
charted spaces, structure groupoids and local invariant properties, which it uses as they are, and
on Tau Ceti's comparison of the two notions of local convexity over `RCLike` fields. It takes from
LocallyConvexDuality the Banach disks that characterize Mackey completeness.

## How to read the build

Layer 0 is the locally convex background: convexity over `ℝ` and `ℂ`, separating duals, locally
convex subsets with dense interior, sequential completeness. Layer 1 is the integration of curves:
weak integrals, the fundamental theorem of calculus, Mackey completeness. Layer 2 defines the
calculus: directional derivatives with values in a topological vector space, Bastiani Taylor
series, the four `C^n` predicates and the canonical differentials, and proves that Fréchet `C^n`
maps are Bastiani `C^n`. Layer 3 is first-order calculus: the definitions of [GN26] as theorems,
the mean value theorem, difference quotients, the chain rule, products and multilinear maps.
Layer 4 compares with Fréchet calculus on normed and on finite-dimensional spaces. Layer 5 is
higher-order calculus: symmetry, Taylor's theorem, differentiation under the integral sign,
`C^{k,ℓ}` maps, and the spaces of `C^ℓ` maps with the exponential law. Layer 6 proves the inverse
and implicit function theorems with Banach fibres, and the counterexamples that mark the limits
of the theory. Layer 7 is the interface for manifolds.

Layers 0–3 are built in order. Layer 4 needs Layers 2–3; Layer 5 needs Layers 1–4; Layer 6 needs
§§4.1 and 5.4 and the first-order calculus; Layer 7 needs §§0.2, 2.2–2.4, 3.3, 3.4 and 4.1–4.2,
and neither Layer 5 nor Layer 6. The hardest targets are §3.1 (linearity of the differential and
the agreement with the definitions of [GN26]), §3.3 (the chain rule at all orders), §5.5 (the
exponential law) and §6.1.

## Conventions

- **Scalars.** `𝕜` is `ℝ` or `ℂ` (`[RCLike 𝕜]`), with the order of `open scoped ComplexOrder`, as
  in LocallyConvexDuality. Convexity is `Convex 𝕜 s` and segments are `segment 𝕜 x y`; the
  nonnegative scalars for this order are the nonnegative reals, so these are the real notions
  (§0.1). A complex map is `C^n` over `ℂ` when its directional derivatives are complex
  derivatives along complex lines; §3.5 relates this to the real notion.
- **Spaces.** A *topological vector space* is `[AddCommGroup E] [Module 𝕜 E]`
  `[TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]`. A *locally convex space* is
  moreover `[PolynormableSpace 𝕜 E] [T2Space E]`. Mathlib's `PolynormableSpace 𝕜 E` is equivalent
  over `RCLike 𝕜` to `LocallyConvexSpace 𝕜 E` (Tau Ceti's
  `TauCeti.polynormableSpace_iff_locallyConvexSpace`). The definitions of Layer 2 need only
  topological vector spaces. A theorem that uses the Hahn–Banach theorem, which is every theorem
  from §3.1 on that integrates or estimates, asks for the space of values to be a locally convex
  space, and says so in its statement. Completeness is never part of a notion: a theorem that needs
  it says `[CompleteSpace F]`, `[SequentiallyCompleteSpace F]` (§0.3) or `[MackeyCompleteSpace 𝕜 F]`
  (§1.3), the uniform structure being `[UniformSpace F] [IsUniformAddGroup F]`. A normed space is a
  locally convex space through Mathlib's instances, so every statement applies to normed spaces as
  it stands.
- **Real structure.** Curves are maps from `ℝ`. A statement that differentiates a curve with
  values in `E` gives `E` a compatible real structure `[Module ℝ E] [IsScalarTower ℝ 𝕜 E]
  [ContinuousSMul ℝ E]`, as in LocallyConvexDuality; for `𝕜 = ℝ` this is the given structure, for
  `𝕜 = ℂ` Mathlib's `Module.complexToReal` provides the module, and Mathlib's
  `IsScalarTower.continuousSMul` the continuity. Weak integrals and segments need no real
  structure: they are written with the coercion `ℝ → 𝕜`.
- **Orders.** `n k ℓ : ℕ∞`, with `∞ = ⊤`, where Mathlib uses `n : WithTop ℕ∞`. Mathlib's order `ω`
  (analytic maps) has no counterpart here. As in Mathlib, `C^∞` within a set at a point means
  `C^k` for every finite `k`, with a neighbourhood that may depend on `k`.
- **The calculus is Bastiani's.** There are two equivalent foundations for calculus on locally
  convex spaces over `ℝ` and `ℂ`: Bastiani's, by directional derivatives [Bas64], and that of
  Bertram, Glöckner and Neeb [BGN04], by continuous extensions of difference quotients, which
  works over every non-discrete topological field and in topological vector spaces that are not
  locally convex. This roadmap defines Bastiani's, because it has the shape of Mathlib's calculus
  (`HasLineDerivWithinAt`, Taylor series up to order `n`) and is the one of [GN26]; the
  characterization of [BGN04] is a theorem (§3.2). Calculus over other topological fields is not
  in this roadmap. Kriegl–Michor's convenient calculus [KM97] is a different notion (a map on a
  non-metrizable space can be convenient-smooth without being continuous) and is not in this
  roadmap either.
- **Domains.** The predicates are defined on arbitrary sets `s`, as Mathlib's are, and the
  statements that hold on arbitrary sets are proved there (§2.2, §2.4, the chain rule's source).
  The other theorems concern open sets and *locally convex subsets with dense interior*: sets `s`
  with `IsLocallyConvexSet 𝕜 s` (§0.2) and `s ⊆ closure (interior s)`. The second condition is
  written as this inclusion and has no predicate. These sets are the domains of [GN26, §1.4], and
  in Mathlib's terms they take the place of `UniqueDiffOn`. On a set that is not locally convex
  the predicates are defined but nothing beyond the statements for arbitrary sets is proved about
  them; the chain rule asks the target set to be locally convex.
- **Order of arguments of differentials.** As in Mathlib, the new argument of a differential goes
  in front: the term of order `m + 1` of a Taylor series at `x`, applied to `Fin.cons v w`, is the
  derivative in direction `v` of the term of order `m` applied to `w`. In [GN26],
  `d^(k)f(x, y₁, …, y_k)` differentiates in the direction `y₁` first, so its last argument is
  Mathlib's first. For `C^k` maps the differentials are symmetric (§5.1), and the two agree.
- **Names: `TauCeti.LC` mirrors Mathlib.** The counterpart of a Mathlib declaration `X` of the
  calculus or of the manifold library is `TauCeti.LC.X`, with the same arguments in the same
  order: `LC.HasLineDerivWithinAt`, `LC.HasFTaylorSeriesUpToOn`, `LC.ContDiffWithinAt`,
  `LC.ContDiffOn`, `LC.fderivWithin`, `LC.iteratedFDerivWithin`, `LC.ModelWithCorners`,
  `LC.contDiffGroupoid`, `LC.ContDiffWithinAtProp`, and their lemmas
  (`LC.ContDiffWithinAt.comp`, `LC.contDiffOn_zero`, …). The README names more counterparts than
  `Suggested.lean` declares: such a name is the proposed name, by this rule, of a target stated in
  the prose around it, not a declaration to look up. Code writes the qualified `LC.X` and does
  not `open TauCeti.LC`: the counterparts do not take Mathlib's names inside `TauCeti`, where they
  would change the meaning of existing code. A theorem that passes from Mathlib's notion to this
  roadmap's is named in Mathlib's namespace with the suffix `lc` (`ContDiffWithinAt.lc`), one in
  the other direction in `LC` (`LC.ContDiffWithinAt.contDiffWithinAt`). Notions without a Mathlib
  counterpart (`IsLocallyConvexSet`, `SequentiallyCompleteSpace`, `HasWeakIntervalIntegral`,
  `weakIntervalIntegral`, `MackeyCompleteSpace`) live under `TauCeti`, and `C^{k,ℓ}` maps under
  `TauCeti.LC` (`LC.ContDiffOn₂`). Files live under `TauCeti/Analysis/LocallyConvex/WeakIntegral/`,
  `TauCeti/Analysis/Calculus/LocallyConvex/` and, for Layer 7,
  `TauCeti/Geometry/Manifold/LocallyConvex/`.
- **When Mathlib generalizes.** Mathlib's `HasLineDerivWithinAt` and `lineDerivWithin` ask for a
  normed codomain; Mathlib's derivatives of curves (`HasDerivWithinAt`, `derivWithin`) and the
  basic files of `HasFDerivAt` already allow a topological vector space, and work in progress in
  Mathlib generalizes more files the same way (composition, products, pi types, and asymptotics in
  locally convex spaces). §2.1
  gives `LC.HasLineDerivWithinAt` Mathlib's body, so that once Mathlib's line derivative allows a
  topological vector space codomain the counterpart is deleted and the name changes.
- **Citations.** `[GN26, 1.4.4]` is Definition, Lemma, Proposition or Theorem 1.4.4 of
  Glöckner–Neeb; other sources are listed under References.

## Layer 0: locally convex preliminaries

### 0.1 Convexity over `ℝ` and `ℂ`, and separation

For `E` with a compatible real structure `[Module ℝ E] [IsScalarTower ℝ 𝕜 E]`, Mathlib's
`convex_RCLike_iff_convex_real` gives `Convex 𝕜 s ↔ Convex ℝ s` under `ComplexOrder`. Prove the
equalities `segment 𝕜 x y = segment ℝ x y` and `openSegment 𝕜 x y = openSegment ℝ x y`, and the
same comparison for `StarConvex`, by the argument of that lemma: the nonnegative elements of `𝕜`
for this order are the images of the nonnegative reals.

Prove the instance `SeparatingDual 𝕜 E` for a locally convex space `E`, from
`[PolynormableSpace 𝕜 E] [T2Space E]` and the topological vector space hypotheses alone. Tau Ceti's
instance `TauCeti.instSeparatingDualOfLocallyConvexSpace` asks for a real structure and
`LocallyConvexSpace ℝ E`; the proof gives `E` the real structure `Module.restrictScalars ℝ 𝕜 E`
inside the proof, obtains `LocallyConvexSpace ℝ E` from Tau Ceti's
`TauCeti.polynormableSpace_iff_locallyConvexSpace` and `TauCeti.locallyConvexSpace_RCLike_iff`,
and applies that instance.

**Checks.**

- In `ℂ` as a space over itself, the closed unit disc is `Convex ℂ` and the unit circle is not.
  Convexity read as closure under all complex affine combinations would make the disc fail.
- The real line with the indiscrete topology is a polynormable topological vector space (for the
  zero seminorm) that is not Hausdorff; its only continuous linear functional is `0`, so
  `[T2Space E]` cannot be dropped.

*Needs:* Mathlib `Convex`, `convex_RCLike_iff_convex_real`, `segment`, `openSegment`, `StarConvex`,
`SeparatingDual`,
`Module.restrictScalars`, `PolynormableSpace`; Tau Ceti
`TauCeti.instSeparatingDualOfLocallyConvexSpace`,
`TauCeti.polynormableSpace_iff_locallyConvexSpace`, `TauCeti.locallyConvexSpace_RCLike_iff`.

### 0.2 Locally convex subsets with dense interior

Define `IsLocallyConvexSet 𝕜 s : Prop := ∀ x ∈ s, ∃ t ⊆ s, t ∈ 𝓝[s] x ∧ Convex 𝕜 t`: every point
has a convex neighbourhood in `s` [GN26, 1.4.1]. Prove, with `E` a topological vector space and
`[PolynormableSpace 𝕜 E]` where an open set is involved:

- convex sets (`Convex.isLocallyConvexSet`) and open sets (`IsOpen.isLocallyConvexSet`) are
  locally convex, and so are the intersection of a locally convex set with an open set
  (`IsLocallyConvexSet.inter_isOpen`), finite intersections of locally convex sets, products
  `s ×ˢ t`, products `Set.pi univ` over finite index types, and images and preimages under
  continuous linear equivalences;
- every point of a locally convex set has a basis of neighbourhoods in `s` consisting of convex
  sets that are open in `s` [GN26, 1.4.3];
- a convex set with nonempty interior has dense interior (from Mathlib's
  `Convex.closure_interior_eq_closure_of_nonempty_interior` through §0.1); products of sets with
  dense interior, and subsets open in a set with dense interior, have dense interior;
- **feasible directions** (`IsLocallyConvexSet.span_feasible_eq_top`): if `s` is locally convex
  with dense interior and `x ∈ s`, the directions `v` with `x + t • v ∈ s` for all `t ∈ [0, ε]`, for
  some `ε > 0`, span `E`. In a convex neighbourhood of `x` in `s` the differences `y − x` with `y`
  interior are feasible and form an open set, and an open set spans.

The last item is what makes derivatives within such sets unique (§2.3).

**Checks.**

- The complement in `ℝ²` of the open third quadrant has dense interior and is not locally convex
  at the origin: `(ε, −2ε)` and `(−2ε, ε)` lie in it, and their midpoint `(−ε/2, −ε/2)` does not.
- The segment `[0, 1] × {0}` in `ℝ²` is convex with empty interior. At its points the feasible
  directions span the line `ℝ × {0}`, not `ℝ²`.

*Needs:* Mathlib `Convex`, `nhdsWithin`, `interior`, `closure`, `Submodule.span`,
`Convex.closure_interior_eq_closure_of_nonempty_interior`, `ContinuousLinearEquiv`; §0.1.

### 0.3 Sequential completeness

Mathlib has `CompleteSpace` and `QuasiCompleteSpace` and no class for sequential completeness.
Define `class SequentiallyCompleteSpace (X) [UniformSpace X] : Prop`, every Cauchy sequence
converges. Prove that complete spaces are sequentially complete (an instance), and so are
quasi-complete topological vector spaces; that a sequentially complete space with countably
generated uniformity is complete (Mathlib's `UniformSpace.complete_of_cauchySeq_tendsto`); and
that closed subsets, products of any family, and finite products of sequentially complete spaces
are sequentially complete.

**Check.** The finitely supported real sequences with the supremum norm are not sequentially
complete: the partial sums of `∑ 2⁻ⁿ eₙ` form a Cauchy sequence without a limit.

*Needs:* Mathlib `CauchySeq`, `CompleteSpace`, `QuasiCompleteSpace`,
`UniformSpace.complete_of_cauchySeq_tendsto`, `IsUniformAddGroup`.

## Layer 1: curves and weak integrals

### 1.1 Weak integrals

For `γ : ℝ → E` and `a b : ℝ`, define `HasWeakIntervalIntegral 𝕜 γ a b z`:
`∀ φ : StrongDual 𝕜 E, φ z = ∫ t in a..b, φ (γ t)` [GN26, 1.1.6], with Mathlib's interval integral
of the scalar functions `φ ∘ γ`. Define `weakIntervalIntegral 𝕜 γ a b : E` as the weak integral
when it exists and `0` otherwise. In the statements below `E` is a locally convex space and `γ` is
continuous on `[[a, b]]`. Prove:

- uniqueness [GN26, 1.1.7], by §0.1;
- linearity in `γ`, additivity `∫_a^b + ∫_b^c = ∫_a^c` for `γ` continuous on `[[a, b]]` and on
  `[[b, c]]`, reversal, and `∫_a^b v = (b − a) • v` for constant curves [GN26, 1.1.8];
- for continuous linear `T : E →L[𝕜] F`, `T z` is the weak integral of `T ∘ γ`
  [GN26, Exercise 1.1.3(a)];
- for `a ≤ b` the weak integral lies in `(b − a) • closedConvexHull 𝕜 (γ '' [a, b])`
  [GN26, Exercise 1.1.3(d)]; and `p z ≤ (b − a) * C` for every continuous seminorm `p` with
  `p ∘ γ ≤ C` on `[a, b]` [GN26, 1.1.9];
- existence when `E` is sequentially complete [GN26, 1.1.15], and, for every `E`, in Mathlib's
  completion `UniformSpace.Completion E`;
- continuity in parameters [GN26, 1.1.11]: for a topological space `P` and `f : P × ℝ → E`
  continuous on `P ×ˢ [[a, b]]` such that every `f (p, ·)` has a weak integral,
  `p ↦ weakIntervalIntegral 𝕜 (f (p, ·)) a b` is continuous;
- uniform limits [GN26, 1.1.14]: if `a ≤ b`, `γₙ → γ` uniformly on `[a, b]` and every `γₙ` has a
  weak integral, the weak integrals converge in the completion, and to the weak integral of `γ` when
  it exists.

**Checks.**

- For `E = 𝕜` the weak integral is `∫ t in a..b, γ t`; for a Banach space `E` the weak integral of
  a continuous curve is Mathlib's Bochner integral `∫ t in a..b, γ t`.
- Let `β ≥ 0` be a smooth function supported in `[0, 1]` with integral `1`, and
  `βₙ(t) = 2ⁿ⁺¹ β(2ⁿ⁺¹ t − 1)`, supported in `[2⁻ⁿ⁻¹, 2⁻ⁿ]` with integral `1`. In the finitely
  supported real sequences with the supremum norm, `γ(t) = ∑ₙ 8⁻ⁿ βₙ(t) eₙ` (at most one term is
  nonzero at each `t`) is continuous on `[0, 1]` and has no weak integral there: the coordinates of
  its integral would be the `8⁻ⁿ`, all nonzero.

*Needs:* Mathlib `intervalIntegral`, `StrongDual`, `closedConvexHull`, `UniformSpace.Completion`
(with its topological vector space structure), `MeasureTheory.integral`, `TendstoUniformlyOn`;
§§0.1, 0.3.

### 1.2 The fundamental theorem of calculus

With the real structure on `E`, prove:

- [GN26, 1.1.5] if `a ≤ b`, `HasDerivWithinAt γ (γ' t) (Icc a b) t` for every `t ∈ [a, b]` and `γ'`
  is continuous on `[a, b]`, then `HasWeakIntervalIntegral 𝕜 γ' a b (γ b − γ a)`. No completeness
  and no local convexity is needed: apply the scalar theorem to each `φ ∘ γ`;
- [GN26, 1.1.12] if `E` is a locally convex space, `γ` is continuous on an interval `J`, `a ∈ J`,
  and the weak integral of `γ` from `a` to `t` exists for every `t ∈ J`, then
  `t ↦ weakIntervalIntegral 𝕜 γ a t` has derivative `γ t` within `J` at every `t ∈ J`.

A *`C¹` curve* on an interval `J` is a curve with a derivative within `J` at each point that is
continuous on `J`, in Mathlib's vocabulary (`HasDerivWithinAt`, `ContinuousOn`); §2.4 proves that
these are the `LC.ContDiffOn ℝ 1` curves on intervals with nonempty interior.

*Needs:* Mathlib `HasDerivWithinAt` for topological vector spaces,
`intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`; §1.1.

### 1.3 Lipschitz curves and Mackey completeness

A curve `γ` is *Lipschitz* on `[a, b]` when its difference quotients
`{((t − s : ℝ) : 𝕜)⁻¹ • (γ t − γ s) | s ≠ t ∈ [a, b]}` form a bounded set
(`Bornology.IsVonNBounded 𝕜`) [GN26, 1.1.17(a)]; the roadmap writes this boundedness and has no
predicate for it. Prove the equivalent form: for each continuous seminorm `p` there is `L` with
`p (γ s − γ t) ≤ L |s − t|` on `[a, b]`. Prove that `C¹` curves on compact intervals are Lipschitz
[GN26, 1.1.18(b)], by §1.2 and the estimate of §1.1.

Define `class MackeyCompleteSpace 𝕜 E : Prop`: every Lipschitz curve on every `[a, b]` with
`a < b` has a weak integral [GN26, 1.1.17(b)]. Prove:

- sequentially complete locally convex spaces are Mackey complete [GN26, 1.1.18(a)] (an
  instance);
- a locally convex space is Mackey complete if and only if every bounded subset is contained in a
  Banach disk (`IsBanachDisk 𝕜`, LocallyConvexDuality §1.4), if and only if every Mackey–Cauchy
  sequence converges [GN26, 1.1.18(e)], [KM97, Lemma 2.2, Theorem 2.14];
- in a Mackey complete space every `C¹` curve on a compact interval has a weak integral.

**Check.** The curve `γ` of the last Check of §1.1 is Lipschitz (the slopes of the `n`-th term are
at most `8⁻ⁿ 4ⁿ⁺¹ sup |β'|`), so the finitely supported sequences with the supremum norm are not
Mackey complete. Their completion `c₀` is.

*Needs:* Mathlib `Bornology.IsVonNBounded`, `WithSeminorms`, `PolynormableSpace`;
LocallyConvexDuality §1.4; §§1.1, 1.2.

## Layer 2: Taylor series and `C^n` maps

In this layer `E`, `F` and `G` are topological vector spaces. The section headings name the
hypotheses that some statements add.

### 2.1 Directional derivatives

Define, for `f : E → F` with `F` a topological vector space, the counterparts of Mathlib's
declarations in `Mathlib/Analysis/Calculus/LineDeriv/Basic.lean`, with Mathlib's bodies:

```
LC.HasLineDerivWithinAt 𝕜 f f' s x v :=
  HasDerivWithinAt (fun t : 𝕜 ↦ f (x + t • v)) f' ((fun t : 𝕜 ↦ x + t • v) ⁻¹' s) 0
LC.HasLineDerivAt 𝕜 f f' x v := HasDerivAt (fun t : 𝕜 ↦ f (x + t • v)) f' 0
LC.lineDerivWithin 𝕜 f s x v := derivWithin (fun t : 𝕜 ↦ f (x + t • v)) ((fun t ↦ x + t • v) ⁻¹' s) 0
LC.lineDeriv 𝕜 f x v := deriv (fun t : 𝕜 ↦ f (x + t • v)) 0
```

Port the parts of that file that do not use a norm: uniqueness for `[T2Space F]` when `0` is not
isolated in the preimage of `s`, `mono`, `congr` and `congr_of_eventuallyEq`, the relation between
the `Within` and `At` forms, the derivatives of constants, of continuous linear maps and of
`f (x + t • v)` in `t`, `smul` in the direction, and the lemma that a Fréchet derivative gives line
derivatives, for topological vector spaces: `HasFDerivWithinAt f L s x` (Mathlib, by `IsLittleOTVS`)
implies `LC.HasLineDerivWithinAt 𝕜 f (L v) s x v`. Prove, for normed `F`,
`LC.hasLineDerivWithinAt_iff`: `LC.HasLineDerivWithinAt 𝕜 f f' s x v` holds if and only if
`HasLineDerivWithinAt 𝕜 f f' s x v`, which is `Iff.rfl`, and the same for the other three.

**Check.** On `ℝ²`, `f(x, y) = x y² / (x² + y²)` with `f(0, 0) = 0` has every line derivative at
`0`, equal to `f(v)`, which is not linear in `v`.

*Needs:* Mathlib `HasDerivWithinAt`, `HasDerivAt`, `derivWithin`, `deriv` and their uniqueness
lemmas for topological vector spaces, `HasFDerivWithinAt`, `HasLineDerivWithinAt`.

### 2.2 Bastiani Taylor series and `C^n` maps

Define, for `f : E → F`, `p : E → FormalMultilinearSeries 𝕜 E F`, `s : Set E` and `n : ℕ∞`,

```
structure LC.HasFTaylorSeriesUpToOn (n : ℕ∞) (f : E → F) (p : E → FormalMultilinearSeries 𝕜 E F)
    (s : Set E) : Prop where
  zero_eq : ∀ x ∈ s, p x 0 0 = f x
  hasLineDerivWithinAt : ∀ m : ℕ, (m : ℕ∞) < n → ∀ x ∈ s, ∀ (v : E) (w : Fin m → E),
    LC.HasLineDerivWithinAt 𝕜 (fun y ↦ p y m w) (p x (m + 1) (Fin.cons v w)) s x v
  cont : ∀ m : ℕ, (m : ℕ∞) ≤ n →
    ContinuousOn (fun q : E × (Fin m → E) ↦ p q.1 m q.2) (s ×ˢ univ)
```

the counterpart of Mathlib's `HasFTaylorSeriesUpToOn`: the term of order `m + 1` is the derivative
of the term of order `m` along lines, with the new argument in front as in Mathlib's `curryLeft`,
and continuity is joint continuity of `(x, w) ↦ p x m w`, for which no topology on spaces of
multilinear maps is needed. Mathlib's `FormalMultilinearSeries` is defined for topological vector
spaces and is used as it is. Define, with Mathlib's bodies,

```
LC.ContDiffWithinAt 𝕜 n f s x := ∀ m : ℕ, (m : ℕ∞) ≤ n →
  ∃ u ∈ 𝓝[insert x s] x, ∃ p, LC.HasFTaylorSeriesUpToOn 𝕜 m f p u
LC.ContDiffOn 𝕜 n f s := ∀ x ∈ s, LC.ContDiffWithinAt 𝕜 n f s x
LC.ContDiffAt 𝕜 n f x := LC.ContDiffWithinAt 𝕜 n f univ x
LC.ContDiff 𝕜 n f := ∃ p, LC.HasFTaylorSeriesUpToOn 𝕜 n f p univ
```

Port the statements of `Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean` and
`Mathlib/Analysis/Calculus/ContDiff/Defs.lean` that hold for arbitrary sets, and
`contDiffWithinAt_singleton` of `ContDiff/Basic.lean`, with these hypotheses: for
`LC.HasFTaylorSeriesUpToOn`, `mono`, `of_le`, `congr`, `zero_eq'`, `continuousOn`,
`hasFTaylorSeriesUpToOn_zero_iff`, `hasFTaylorSeriesUpToOn_top_iff` and
`hasFTaylorSeriesUpToOn_succ_iff_left` (for `n = k + 1`: up to order `k`, and order `k + 1` is the
line derivative of order `k`); for `LC.ContDiffWithinAt`, `mono`, `mono_of_mem_nhdsWithin`, `of_le`,
`congr`, `congr_of_eventuallyEq`, `congr_of_eventuallyEq_insert`, `contDiffWithinAt_inter`,
`contDiffWithinAt_insert`, the counterpart of Mathlib's `contDiffWithinAt_infty`,
`continuousWithinAt`, `contDiffWithinAt_singleton` and `contDiffWithinAt_nat` (a finite order is
witnessed by a single neighbourhood); for `LC.ContDiffOn`, `contDiffOn_zero` (`C⁰` is
`ContinuousOn`), the counterpart of `contDiffOn_infty`, `contDiffOn_of_locally_contDiffOn`,
`contDiffOn_empty`, `mono`, `of_le`, `congr` and `IsOpen.contDiffOn_iff`; and the relations between
`LC.ContDiffWithinAt`, `LC.ContDiffOn` and `LC.ContDiffAt` (`LC.contDiffOn_univ`, for `LC.ContDiff`,
is in §2.3). Prove that the identity, constants and continuous linear maps are `LC.ContDiff` at
every order (`LC.contDiff_id`, the counterpart of Mathlib's `contDiff_const`, and
`LC.ContinuousLinearMap.contDiff`), and that composition with a continuous linear map on the right,
`LC.ContDiffWithinAt.comp_continuousLinearMap` (`f ∘ L` from `MapsTo L t s`), and on the left, the
counterpart of Mathlib's `ContDiffWithinAt.continuousLinearMap_comp`, hold for arbitrary sets.

**Checks.**

- Every function is `LC.ContDiffWithinAt 𝕜 ⊤` within `{x}` at `x`, as in Mathlib.
- `f(x) = x²` on `ℝ` has the Taylor series `p x 1 (v) = 2 x v`, `p x 2 (v₁, v₂) = 2 v₁ v₂` and
  `p x m = 0` for `m ≥ 3`.
- The `f` of the Check of §2.1 is not `LC.ContDiffAt ℝ 1` at `0`: a series would make `v ↦ f(v)`
  linear. Existence of line derivatives does not suffice.
- On `[0, ∞)`, `√x` is `C^∞` on `(0, ∞)` and not `LC.ContDiffOn ℝ 1` on `[0, ∞)`: the joint
  continuity of `p · 1` fails at `0`.

*Needs:* Mathlib `FormalMultilinearSeries`, `ContinuousMultilinearMap`, `Fin.cons`, `nhdsWithin`;
§2.1.

### 2.3 Uniqueness and the canonical differentials

Define the canonical differentials, the counterparts of Mathlib's `fderivWithin`, `fderiv`,
`iteratedFDerivWithin`, `iteratedFDeriv` and `ftaylorSeriesWithin`:

- `LC.fderivWithin 𝕜 f s x : E →L[𝕜] F` is a continuous linear map `L` with
  `∀ v, LC.HasLineDerivWithinAt 𝕜 f (L v) s x v` when there is one, and `0` otherwise;
  `LC.fderiv 𝕜 f := LC.fderivWithin 𝕜 f univ`;
- `LC.iteratedFDerivWithin 𝕜 m f s x : ContinuousMultilinearMap 𝕜 (fun _ : Fin m ↦ E) F`, by
  recursion on `m`: for `m = 0` the constant `f x`, and for `m + 1` a continuous multilinear `L`
  with `∀ v w, LC.HasLineDerivWithinAt 𝕜 (fun y ↦ LC.iteratedFDerivWithin 𝕜 m f s y w)
  (L (Fin.cons v w)) s x v` when there is one, and `0` otherwise;
  `LC.iteratedFDeriv 𝕜 m f := LC.iteratedFDerivWithin 𝕜 m f univ`;
- `LC.ftaylorSeriesWithin 𝕜 f s x : FormalMultilinearSeries 𝕜 E F`, the series of the
  `LC.iteratedFDerivWithin 𝕜 m f s x`.

Prove, for `[T2Space F]` and `s` locally convex with dense interior:

- **uniqueness**: if `LC.HasFTaylorSeriesUpToOn 𝕜 n f p s`, then
  `p x m = LC.iteratedFDerivWithin 𝕜 m f s x` for `x ∈ s` and `m ≤ n`
  (`LC.HasFTaylorSeriesUpToOn.eq_iteratedFDerivWithin`). At each point the derivative relation
  determines `L (Fin.cons v w)` for the feasible directions `v`, which span `E` (§0.2), and a
  continuous multilinear map is determined there;
- `LC.ContDiffOn.ftaylorSeriesWithin`: if `LC.ContDiffOn 𝕜 n f s`, then
  `LC.HasFTaylorSeriesUpToOn 𝕜 n f (LC.ftaylorSeriesWithin 𝕜 f s) s`; the local series glue by
  uniqueness. Hence `LC.ContDiffOn 𝕜 n f s` holds if and only if `f` has a Bastiani Taylor series
  up to order `n` on `s`, and `LC.contDiffOn_univ`;
- the counterparts of Mathlib's `iteratedFDerivWithin_zero_apply`,
  `iteratedFDerivWithin_one_apply` (`LC.iteratedFDerivWithin 𝕜 1 f s x v = LC.fderivWithin 𝕜 f s x
  (v 0)` for `C¹` maps) and `iteratedFDerivWithin_succ_apply_left` (the term of order `m + 1` at
  `Fin.cons v w` is `LC.fderivWithin 𝕜 (fun y ↦ LC.iteratedFDerivWithin 𝕜 m f s y w) s x v` for
  `C^(m+1)` maps);
- locality: `LC.fderivWithin` and `LC.iteratedFDerivWithin` within `s` and within `s ∩ u`
  agree at points of `s ∩ u` for open `u`, and they agree for functions equal on `s`.

**Check.** At the points of the segment `[0, 1] × {0}` in `ℝ²`, the derivative relation leaves the
second coordinate of `L` free: uniqueness needs the dense interior.

*Needs:* Mathlib `ContinuousMultilinearMap`, `ContinuousMultilinearMap.constOfIsEmpty`; §§0.2,
2.2.

### 2.4 Fréchet `C^n` maps are Bastiani `C^n`

For normed spaces `E` and `F` over `𝕜`, prove:

- `HasFTaylorSeriesUpToOn.lc`: a Mathlib Taylor series `HasFTaylorSeriesUpToOn (n : ℕ∞) f p s` is
  a Bastiani Taylor series `LC.HasFTaylorSeriesUpToOn 𝕜 n f p s` with the same `p`, on every set
  `s` and at every order: the line derivative comes from Mathlib's
  `HasFDerivWithinAt.hasLineDerivWithinAt` applied to `p · m` and evaluated at `w`, and joint
  continuity from continuity for the operator norm;
- hence `ContDiffWithinAt.lc`, `ContDiffOn.lc`, `ContDiffAt.lc` and `ContDiff.lc`, from Mathlib's
  predicates at `(n : ℕ∞)` to this roadmap's, on every set; in particular `Real.exp`, `Real.sin`
  and polynomials are `LC.ContDiff`, and `Ring.inverse` on a complete normed algebra is
  `LC.ContDiffAt` at every unit, by Mathlib's `contDiffAt_ringInverse` (it need not be continuous
  at a non-unit: on `ℝ` it is not continuous at `0`);
- **curves**: on an interval `J ⊆ ℝ` with nonempty interior and `F` a real locally convex space,
  `LC.ContDiffOn ℝ 1 γ J` holds exactly for the `C¹` curves of §1.2, the
  derivative being `LC.fderivWithin ℝ γ J t 1` [GN26, 1.4.13]; and the same for `C^k`
  with iterated derivatives.

*Needs:* Mathlib `HasFTaylorSeriesUpToOn`, `ContDiffWithinAt`, `ContDiffOn`, `ContDiff`,
`HasFDerivWithinAt.hasLineDerivWithinAt`, `ContinuousMultilinearMap.continuous_eval`;
§§1.2, 2.1–2.3.

## Layer 3: first-order calculus

In this layer the spaces of values are locally convex spaces, the domains topological vector
spaces.

### 3.1 Linearity, the mean value theorem, and the definitions of [GN26]

Prove:

- **the mean value theorem** [GN26, 1.2.6, 1.4.8]: if `LC.HasFTaylorSeriesUpToOn 𝕜 n f p s` with
  `1 ≤ n` and `segment 𝕜 x y ⊆ s`, then `f y − f x` is the weak integral over `[0, 1]` of
  `t ↦ p (x + t • (y − x)) 1 (y − x)` (`LC.HasFTaylorSeriesUpToOn.hasWeakIntervalIntegral_sub`).
  Apply the fundamental theorem (§1.2) to each `φ ∘ f` along the segment; no completeness is
  needed. Consequences: on a locally convex set a `C¹` map with `LC.fderivWithin 𝕜 f s = 0` is
  locally constant [GN26, 1.2.7], and `p (f y − f x) ≤ sup_{z ∈ [x, y]} p (df(z)(y − x))` for
  continuous seminorms `p`;
- **linearity is automatic** [GN26, 1.2.4, 1.2.11, 1.3.10]: on an open set `s`, `f` is
  `LC.ContDiffOn 𝕜 n f s` if and only if there are functions `d m : E → (Fin m → E) → F`, with no
  linearity assumed, such that `d 0 x 0 = f x`, `HasDerivAt (fun t ↦ d m (x + t • v) w)
  (d (m + 1) x (Fin.cons v w)) 0` for `m < n`, and `(x, w) ↦ d m x w` is continuous on `s ×ˢ univ`
  for `m ≤ n` (`LC.contDiffOn_iff_exists_dirDeriv`). This is the definition of `C^n` maps in
  [GN26, 1.3.1, 1.3.10]. Additivity of `d 1 x` comes from the mean value theorem applied at
  `x + t v` in direction `w`, the continuity of weak integrals in parameters (§1.1), and joint
  continuity; homogeneity is direct;
- **locally convex sets with dense interior** [GN26, 1.4.4, 1.4.5]: if `s` is locally convex
  with dense interior, `f` is `LC.ContDiffOn 𝕜 n f s` if and only if there are such `d m` with the
  derivative relation at the points of `interior s` and joint continuity on `s ×ˢ univ`
  (`LC.contDiffOn_iff_exists_dirDeriv_interior`): `f` is `C^n` on the interior and its iterated
  directional derivatives extend continuously. The derivative relation at boundary points along
  feasible directions comes from the mean value theorem;
- **recursion** [GN26, 1.3.1, 1.4.4]: for `s` locally convex with dense interior,
  `LC.ContDiffOn 𝕜 (n + 1) f s ↔ LC.ContDiffOn 𝕜 1 f s ∧ LC.ContDiffOn 𝕜 n
  (fun q : E × E ↦ LC.fderivWithin 𝕜 f s q.1 q.2) (s ×ˢ univ)`
  (`LC.contDiffOn_succ_iff_fderivWithin`), the counterpart of Mathlib's lemma of that name.

**Checks.**

- The function of the Check of §2.1 has directional derivatives everywhere, but
  `(x, v) ↦ df(x)(v)` is not continuous at `(0, v)`: away from `0`, `f` is smooth and `df(x)` is
  linear, and a continuous extension would make `df(0)` linear.
- On `ℝ²`, `f(x, y) = x³ y / (x⁶ + y²)` with `f(0, 0) = 0` has every directional derivative at `0`
  equal to `0` and is not continuous at `0` (on `y = x³` it is `1/2`), so it is not `C¹`.

*Needs:* Mathlib `HasDerivAt`, `Seminorm`, `segment`; §§1.1, 1.2, 2.2, 2.3.

### 3.2 Difference quotients and the calculus of Bertram, Glöckner and Neeb

For `s ⊆ E` let `s^[1] = {(x, v, t) ∈ E × E × 𝕜 | x ∈ s ∧ x + t • v ∈ s}`. Prove [GN26, 1.2.10,
1.4.9]: for `s` open, or locally convex with dense interior, `f` is `LC.ContDiffOn 𝕜 1 f s` if and
only if there is `g : E × E × 𝕜 → F` continuous on `s^[1]` with
`g (x, v, t) = t⁻¹ • (f (x + t • v) − f x)` for `t ≠ 0` (`LC.contDiffOn_one_iff_slope`), and then
`g (x, v, 0) = LC.fderivWithin 𝕜 f s x v`. Prove the higher-order form [BGN04], as recalled in
[GN26, §1.9], for `s` open, where `s^[1]` is open: `f` is `C^(k+1)` if and only if it is `C¹` and
such a `g` is `C^k` on `s^[1]`. Together these say that over `ℝ` and `ℂ`, for locally convex spaces
and open domains, the calculus of [BGN04] is the one of this roadmap.

**Checks.**

- For `f(x) = x²` on `ℝ`, `g(x, v, t) = 2 x v + t v²`.
- For `s = [0, ∞)` in `ℝ`, `s^[1]` is not locally convex at `(0, 0, 0)`: it contains `(0, ε, 0)`
  and `(0, 0, −ε)`, and not their midpoint, where `x + t v = −ε²/4`. This is why the higher-order
  form is stated on open sets.

*Needs:* §§0.2, 1.1, 3.1.

### 3.3 The chain rule

Prove [GN26, 1.2.13, 1.3.4, 1.4.10]:

- `LC.ContDiffWithinAt.comp`: if `t ⊆ F` is locally convex, `G` is a locally convex space,
  `LC.ContDiffWithinAt 𝕜 n g t (f x)`, `LC.ContDiffWithinAt 𝕜 n f s x`, `MapsTo f s t` and
  `x ∈ s`, then `LC.ContDiffWithinAt 𝕜 n (g ∘ f) s x`. The source set `s` is arbitrary; the target
  set must be locally convex, because the derivative of `g` along the curve `τ ↦ f (x + τ • v)`
  is computed with the mean value theorem on segments of `t`;
- `LC.ContDiffOn.comp`, and the counterparts of Mathlib's `ContDiffAt.comp`, `ContDiff.comp`,
  `ContDiff.comp_contDiffOn`, `ContDiffWithinAt.comp_inter` and
  `ContDiffWithinAt.comp_of_mem_nhdsWithin_image` in `ContDiff/Basic.lean`, each with the target
  set locally convex;
- `LC.fderivWithin_comp`: for `s` and `t` locally convex with dense interior and `C¹` maps,
  `LC.fderivWithin 𝕜 (g ∘ f) s x = (LC.fderivWithin 𝕜 g t (f x)).comp (LC.fderivWithin 𝕜 f s x)`;
- **Faà di Bruno's formula** [GN26, 1.3.18] (the counterpart of Mathlib's
  `HasFTaylorSeriesUpToOn.comp`): if `q` is a
  Bastiani series of `g` on `t` and `p` one of `f` on `s`, `t` is locally convex and
  `MapsTo f s t`, then `g ∘ f` has on `s` the series whose term of order `m` at `x` is the sum, over
  the ordered partitions `c : OrderedFinpartition m`, of `q (f x) c.length` applied to the blocks
  `p x (c.partSize i)`. This is Mathlib's `FormalMultilinearSeries.taylorComp`, which Mathlib
  defines for normed spaces although its definition uses only compositions and finite sums; its
  counterpart is defined for topological vector spaces, and Mathlib's
  `HasFTaylorSeriesUpToOn.comp` is the normed case.

The proof is by induction on the order, with the series of `g ∘ f` built from those of `g` and
`f`; the key lemma is that for a Bastiani series `q` on a locally convex `t` and a curve
`c(τ) = y + τ c₁(τ)` in `t` with `c₁` continuous at `0`, `τ ↦ q (c τ) m w` has derivative
`q y (m + 1) (Fin.cons (c₁ 0) w)` at `0`.

**Check.** For `f(x) = (x, x)` and `g(x, y) = x y` on `ℝ`, `LC.fderiv ℝ (g ∘ f) x 1 = 2 x`, the sum
of the two partial differentials.

*Needs:* Mathlib `FormalMultilinearSeries.taylorComp`, `OrderedFinpartition`,
`HasFTaylorSeriesUpToOn.comp`; §§0.2, 3.1.

### 3.4 Products, sums, multilinear maps and partial differentials

Prove, on arbitrary sets unless a hypothesis is named:

- **products** [GN26, 1.3.3, 1.4.6]: `LC.ContDiffWithinAt.prodMk` and `LC.ContDiffOn.prodMap` on
  `s ×ˢ t`, with the counterparts of Mathlib's `contDiffWithinAt_prod_iff`, `contDiff_fst`,
  `contDiff_snd` and `ContDiffWithinAt.prodMap`; for maps into `∀ i, F i`: on a common domain and
  for an arbitrary index type, the counterparts of Mathlib's `hasFTaylorSeriesUpToOn_pi` (a series
  on `s` is a family of series of the components on `s`, on any set) and `contDiff_pi`, and
  `LC.contDiffOn_pi` on locally convex sets with dense
  interior, where the components have series on all of `s` (§2.3); at a point,
  `LC.contDiffWithinAt_pi` for a finite index type;
- sums, negation, differences, scalar multiples by constants, and finite sums of `C^n` maps;
  products `c • f` with `c` scalar-valued and `C^n`;
- **multilinear maps** [GN26, 1.3.5]: continuous multilinear maps
  (`LC.ContinuousMultilinearMap.contDiff`) and continuous bilinear maps, given as
  `β : E →ₗ[𝕜] F →ₗ[𝕜] G` with `(x, y) ↦ β x y` jointly continuous (Mathlib's
  `IsBoundedBilinearMap` uses a norm), are `LC.ContDiff`, with the expected differentials, so that
  `(x ↦ β (f x) (g x))` is `C^n` for `C^n` maps `f`, `g`;
- **partial differentials** [GN26, 1.2.8, 1.4.11]: on `s ×ˢ t` with `s` and `t` locally convex
  with dense interior, a map `f` continuous on `s ×ˢ t` is `C¹` if and only if its partial
  differentials exist on the interior and extend continuously, and then
  `LC.fderivWithin 𝕜 f (s ×ˢ t) (x, y) (v, w) = d₁f(x, y)(v) + d₂f(x, y)(w)`.

The lemmas of these items are the ones Mathlib's proofs about `contDiffGroupoid` use (§7.2):
`ContDiffOn.prodMap`, with `comp`, `mono`, `congr`, `contDiff_id`, `of_le`, `contDiffOn_zero`,
`contDiffOn_empty` and `contDiffOn_of_locally_contDiffOn` of §§2.2 and 3.3.

**Checks.**

- The inner product of the real Hilbert space `ℓ²` is `LC.ContDiff ℝ ⊤` on `ℓ² × ℓ²`, with
  differential `(v, w) ↦ ⟪v, y⟫ + ⟪x, w⟫` at `(x, y)`.
- The pointwise criterion fails for infinite products. With `aⱼ = 1/(j + 1)`, the map
  `f : ℝ → ℝ^ℕ`, `f(x)ⱼ = |x − aⱼ|`, has every component `C^∞` on a neighbourhood of `0`, but `f`
  is not `LC.ContDiffAt ℝ 1` at `0`: every neighbourhood of `0` contains some `aⱼ`, where the
  `j`-th component has no derivative.
- Continuity of `f` cannot be dropped from the partial-differential criterion: on `[0, ∞)²`, the
  map with `f(0, 0) = 1` and `f = 0` elsewhere has zero partial differentials on the interior,
  which extend continuously, and is not continuous.

*Needs:* Mathlib `ContinuousMultilinearMap`, `Pi`, `Prod.map`; §§2.2, 2.3, 3.1, 3.3.

### 3.5 Subspaces and complex scalars

Prove:

- **values in a subspace** [GN26, 1.3.19, 1.4.16]: a `C^n` map on a locally convex set with dense
  interior with values in a sequentially closed subspace `F₀ ≤ F` is `C^n` as a map into `F₀`;
  in particular into a closed subspace;
- **complex and real** [GN26, 1.4.17]: for complex locally convex spaces `E` and `F` and `s`
  locally convex with dense interior and `1 ≤ n`, `LC.ContDiffOn ℂ n f s` holds if and only if
  `LC.ContDiffOn ℝ n f s` holds and `LC.fderivWithin ℝ f s x` is complex linear for every
  `x ∈ s`, the real structure being Mathlib's `Module.complexToReal`. At `n = 0` both sides mean
  continuity, and the differential condition is not part of the statement.

**Check.** Complex conjugation on `ℂ` is `LC.ContDiff ℝ ⊤` and not `LC.ContDiffAt ℂ 1` at any point.

*Needs:* Mathlib `Submodule`, `IsSeqClosed`, `Module.complexToReal`; §§0.1, 3.1, 3.4.

## Layer 4: comparison with Fréchet calculus

### 4.1 Normed spaces

For normed spaces `E`, `F` over `𝕜`, prove [GN26, 2.3.17]:

- `LC.ContDiffWithinAt.contDiffWithinAt`: if `s` is locally convex, `x ∈ s` and
  `LC.ContDiffWithinAt 𝕜 (k + 1) f s x`, then Mathlib's `ContDiffWithinAt 𝕜 k f s x`, for every
  `k : ℕ∞`; hence the same for `ContDiffOn`, `ContDiffAt` and `ContDiff`. The proof bounds
  `p y m − p x m` for the operator norm by the mean value theorem applied to `p · (m + 1)` on a
  convex neighbourhood, whose joint continuity gives a bound for the operator norm near `x`;
- `LC.contDiffOn_top_iff`: on a locally convex `s`, `LC.ContDiffOn 𝕜 ⊤ f s ↔ ContDiffOn 𝕜 ∞ f s`,
  with Mathlib's `∞ : WithTop ℕ∞`, and the same for the other predicates;
- `contDiffOn_iff_lc_and_continuousOn`: on a locally convex `s` with dense interior,
  `ContDiffOn 𝕜 k f s` holds if and only if `LC.ContDiffOn 𝕜 k f s` holds and
  `x ↦ LC.iteratedFDerivWithin 𝕜 k f s x` is continuous on `s` for the operator norm;
- `LC.iteratedFDerivWithin_eq`: on a locally convex `s` with dense interior, for `f`
  `ContDiffOn 𝕜 k` and `m ≤ k`, `LC.iteratedFDerivWithin 𝕜 m f s x = iteratedFDerivWithin 𝕜 m f s x`
  at `x ∈ s` (Mathlib's series is a Bastiani series by §2.4, and `s` is `UniqueDiffOn` by
  Mathlib's `uniqueDiffOn_convex` and locality, so both are the unique series).

**Checks.**

- On `ℓ² = lp (fun _ : ℕ ↦ ℝ) 2`, for `k ≥ 1`, `f_k(x) = ((n + 1)⁻ᵏ sin((n + 1) xₙ))ₙ` is
  `LC.ContDiff ℝ k`: its `j`-th differential for `j ≤ k` is
  `((n + 1)^(j−k) sin^(j)((n + 1) xₙ) v¹ₙ ⋯ vʲₙ)ₙ`, jointly continuous by dominated convergence.
  It is not `ContDiff ℝ k`: at `x_N = (π/(2(N + 1))) e_N`,
  `d^k f(x_N)(e_N, …, e_N) − d^k f(0)(e_N, …, e_N) = (sin^(k)(π/2) − sin^(k)(0)) e_N` has norm `1`,
  while `x_N → 0` (`exists_lcContDiff_not_contDiff`). The shift from `k + 1` to `k` cannot be
  removed.
- On the Banach space `L¹[0, 1]`, `f(γ) = sin ∘ γ` is `LC.ContDiff ℝ 1` with
  `df(γ)(η) = (cos ∘ γ) η` and `df(0) = id`, but its image is not a neighbourhood of `0` [GN26,
  Exercise 2.3.12]: the inverse function theorem fails for Bastiani `C¹` maps between Banach spaces,
  and `f` is not `ContDiff ℝ 1`.

*Needs:* Mathlib `ContDiffWithinAt`, `ContDiffOn`, `iteratedFDerivWithin`, `uniqueDiffOn_convex`,
`ContinuousMultilinearMap.opNorm`, `lp`, `MeasureTheory.Lp`; §§2.3, 2.4, 3.1.

### 4.2 Finite-dimensional spaces

For a finite-dimensional normed space `E`, a normed space `F` and `s` locally convex, prove
`LC.ContDiffOn 𝕜 k f s ↔ ContDiffOn 𝕜 k f s` for every `k : ℕ∞` [GN26, 2.3.19]
(`LC.contDiffOn_iff_of_finiteDimensional`), and the same for the other predicates. On a
finite-dimensional space joint continuity of `(x, v) ↦ p x m v` is continuity for the operator norm.
A Hausdorff finite-dimensional topological vector space over `𝕜` carries a unique such topology
(Mathlib's `LinearMap.continuous_of_finiteDimensional`), so the equivalence applies to every
finite-dimensional locally convex space after choosing a norm.

*Needs:* Mathlib `FiniteDimensional`, `LinearMap.continuous_of_finiteDimensional`,
`ContinuousMultilinearMap` on finite-dimensional spaces; §4.1.

## Layer 5: higher-order calculus

The spaces of values are locally convex spaces.

### 5.1 Symmetry

Prove **Schwarz's theorem** [GN26, 1.3.17, 1.4.7]: for `s` locally convex with dense interior,
`f` `C^m` on `s` and `x ∈ s`, `LC.iteratedFDerivWithin 𝕜 m f s x` is symmetric:
`LC.iteratedFDerivWithin 𝕜 m f s x (v ∘ σ) = LC.iteratedFDerivWithin 𝕜 m f s x v` for every
permutation `σ` (`LC.iteratedFDerivWithin_apply_perm`). For `m = 2` the proof compares the two
iterated difference quotients by the mean value theorem; the general case follows by induction
with the recursion of §3.1.

**Check.** For `f(x, y) = x³ y` on `ℝ²`, the second differential at `(1, 1)` is the symmetric form
`((a, b), (c, d)) ↦ 6ac + 3(ad + bc)`.

*Needs:* Mathlib `Equiv.Perm`, `ContinuousMultilinearMap.domDomCongr`; §§3.1, 3.4.

### 5.2 Taylor's theorem

Prove [GN26, 1.6.1, 1.6.14]: for `s` open, `f` `C^k` on `s` with `1 ≤ k`, and
`segment 𝕜 x (x + y) ⊆ s`,

```
f (x + y) = ∑_{j < k} (1/j!) d^j f(x)(y, …, y) + ∫₀¹ ((1 − t)^(k−1)/(k − 1)!) d^k f(x + t y)(y, …, y) dt,
```

the integral being a weak integral that exists without completeness
(`LC.taylor_hasWeakIntervalIntegral`), with `d^j f = LC.iteratedFDerivWithin 𝕜 j f s`. Equivalently
the sum runs to `j = k` and the remainder is the weak integral of
`((1 − t)^(k−1)/(k − 1)!) (d^k f(x + t y) − d^k f(x))(y, …, y)`. Prove the same on locally convex
sets with dense interior, and the Taylor formula for curves [GN26, 1.6.1].

**Check.** For `f(x) = β(x, x)` with `β` continuous and bilinear, the remainder of the second form
at order `2` is `0`, and the integral of the first form is `β(y, y)`.

*Needs:* Mathlib `Nat.factorial`, `Finset.sum`; §§1.1, 1.2, 3.1, 5.1.

### 5.3 Differentiation under the integral sign

Prove [GN26, 1.3.23, 1.4.15]: let `s ⊆ E` be locally convex with dense interior, `a, b ∈ ℝ` and
`f : E × ℝ → F` such that every `f (·, t)` is `C^k` on `s` and the differentials
`(x, t, v) ↦ LC.iteratedFDerivWithin 𝕜 j (f (·, t)) s x v` are continuous on
`s ×ˢ [[a, b]] ×ˢ univ` for `j ≤ k`. If the weak integrals `g(x) = ∫_a^b f(x, t) dt` and
`∫_a^b d^j(f(·, t))(x)(v) dt` exist for all `x ∈ s`, `v` and `j ≤ k`, then `g` is `C^k` on `s` and
`d^j g(x)(v) = ∫_a^b d^j(f(·, t))(x)(v) dt`. The integrals exist when `F` is sequentially complete.

**Check.** For `f(x, t) = exp(x t)` on `ℝ × [0, 1]`, `g(x) = (eˣ − 1)/x` with `g(0) = 1`, and
`g'(0) = 1/2`.

*Needs:* §§1.1, 3.1, 5.1.

### 5.4 `C^{k,ℓ}` maps

For `s ⊆ E₁` and `t ⊆ E₂` locally convex with dense interior, define `LC.ContDiffOn₂ 𝕜 k ℓ f s t`
for `f : E₁ × E₂ → F` [GN26, 1.7.17]: there are functions
`d i j : E₁ × E₂ → (Fin i → E₁) → (Fin j → E₂) → F`, with `d 0 0 = f` on `s ×ˢ t`, such that
`d 0 (j + 1) z 0 (Fin.cons w' w)` is the line derivative of `d 0 j · 0 w` within `s ×ˢ t` in the
direction `(0, w')` for `j < ℓ`, `d (i + 1) j z (Fin.cons v' v) w` is the line derivative of
`d i j · v w` in the direction `(v', 0)` for `i < k` and `j ≤ ℓ`, and every
`(z, v, w) ↦ d i j z v w` with `i ≤ k`, `j ≤ ℓ` is continuous on `(s ×ˢ t) ×ˢ univ`: first `j`
derivatives in the second variable, then `i` in the first. As in §3.1, linearity is not part of the
definition. Define, for a Hausdorff topological space `X`, `P ⊆ X` and `t ⊆ E₂` locally convex
with dense interior, the `C^{0,ℓ}` maps `LC.ContDiffOnParam 𝕜 ℓ f P t` for `f : X × E₂ → F`
[GN26, 1.7.2]: the same with derivatives in the second variable only. Prove:

- `C^{0,ℓ}` in the sense of the second definition, for `X = E₁`, is `LC.ContDiffOn₂ 𝕜 0 ℓ`
  [GN26, 1.7.19];
- the partial maps of a `C^{k,ℓ}` map are `C^ℓ` and `C^k`, with `d 0 j` and `d i 0` their
  differentials [GN26, 1.7.18], and every `d i j z` is multilinear and symmetric in each group of
  arguments; on open sets the mixed derivatives exist in every order of the directions and agree
  [GN26, 1.7.21];
- maps into products [GN26, 1.7.20]; `(y, x) ↦ f (x, y)` is `C^{ℓ,k}` when `f` is `C^{k,ℓ}`
  [GN26, 1.7.22];
- `C^(k+ℓ)` maps are `C^{k,ℓ}` and `C^{k,k}` maps are `C^k` (`LC.ContDiffOn.contDiffOn₂`)
  [GN26, 1.7.33]; a map is `C^∞` if and only if it is `C^{∞,∞}` (`LC.contDiffOn₂_top_iff`)
  [GN26, 1.7.34];
- **chain rules** [GN26, 1.7.26, 1.7.28]: `f ∘ (g₁ × g₂)` is `C^{k,ℓ}` for `f` `C^{k,ℓ}`, `g₁`
  `C^k` and `g₂` `C^ℓ` with values in locally convex sets with dense interior, on which `f` is
  `C^{k,ℓ}`; `h ∘ f` is `C^{k,ℓ}` for `f` `C^{k,ℓ}` and `h` `C^(k+ℓ)` on a locally convex set with
  dense interior containing the values of `f`. These are the hypotheses of [GN26].

**Check.** `f(x, y) = |x| y` on `ℝ × ℝ` is `C^{0,∞}` and not `C^{1,0}`.

*Needs:* §§3.1, 3.3, 3.4, 5.1.

### 5.5 Spaces of `C^ℓ` maps and the exponential law

For `s ⊆ E` locally convex with dense interior, let `LC.ContDiffMapOn 𝕜 ℓ s F` be the functions
`f : s → F` whose extension by `0` (`Function.extend Subtype.val f 0`) is `LC.ContDiffOn 𝕜 ℓ` on
`s`, with the pointwise vector space structure and the **compact-open `C^ℓ` topology**: the
initial topology for the maps `f ↦ ((x, v) ↦ LC.iteratedFDerivWithin 𝕜 j f s x v) ∈ C(s × E^j, F)`,
compact-open, for `j ≤ ℓ` [GN26, 1.7.10]. Do the same for `C^{k,ℓ}` maps on `s ×ˢ t`
[GN26, 1.7.17]. Prove:

- these are locally convex spaces, and for metrizable `E`, completeness, quasi-completeness,
  sequential completeness and Mackey completeness pass from `F` to them; for metrizable `F` and
  locally compact `s` the space is metrizable [GN26, 1.7.16];
- **exponential law** [GN26, 1.7.30(a), 1.7.35]: for `f` `C^{k,ℓ}` on `s ×ˢ t`,
  `f^∨ : x ↦ f (x, ·)` is a `C^k` map `s → LC.ContDiffMapOn 𝕜 ℓ t F`, and `f ↦ f^∨` is linear and
  a topological embedding `C^{k,ℓ}(s × t, F) → C^k(s, C^ℓ(t, F))`; it is an isomorphism of
  topological vector spaces when `t` is locally compact, at every order including `k = ℓ = ∞`;
- evaluation `C^ℓ(s, F) × s → F` is `C^{∞,ℓ}` when `E` is finite-dimensional and `s` locally
  compact [GN26, 1.7.25].

**Check.** For finite-dimensional `E` and normed `F`, `LC.ContDiffMapOn 𝕜 ℓ univ F` with this
topology is homeomorphic, by the identity on functions, to Tau Ceti's
`ContMDiffMap.weakWhitneyTopology` on `C^ℓ⟮𝓘(𝕜, E), E; 𝓘(𝕜, F), F⟯`.

*Needs:* Mathlib `ContinuousMap.compactOpen`, the locally convex structure of
`Mathlib/Topology/ContinuousMap/LocallyConvex.lean`, `TopologicalSpace.induced`,
`Function.extend`; Tau Ceti `ContMDiffMap.weakWhitneyTopology`; §§1.3, 4.2, 5.4.

## Layer 6: inverse functions, and the limits of the theory

### 6.1 Inverse and implicit functions with Banach fibres

Prove, for `E` a locally convex space and `F` a Banach space:

- **fixed points with parameters** [GN26, 2.3.26–2.3.28] (`LC.contDiffOn_fixedPoint`): for
  `P ⊆ E` locally convex with dense interior, `U ⊆ F` nonempty, closed, convex, with dense
  interior, and `f : E × F → F` mapping `P × U` into `U` with `f (p, ·)` a contraction on `U` with
  a constant independent of `p`, the fixed point `φ(p)` depends continuously on `p` when `f` is
  continuous on `P ×ˢ U`; it is `C^k` on `P` when `f` is `C^k` on `P ×ˢ U`, for every `k : ℕ∞`, and
  `C^{0,k}` in the parameters of a topological space `X` when `f : X × (P × U) → U` is `C^{0,k}`.
  The fixed points are Mathlib's `ContractingWith.fixedPoint`, and continuity comes from
  `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`;

and, for `k ∈ {2, 3, …} ∪ {∞}`:

- **inverse function theorem with parameters** [GN26, 2.3.34]
  (`LC.exists_contDiffOn_localInverse_param`): for `U ⊆ E` locally convex with
  dense interior, `V ⊆ F` open, `f : U × V → F` `C^k`, and `(x₀, y₀)` with
  `LC.fderivWithin 𝕜 (f (x₀, ·)) V y₀` invertible, there are neighbourhoods `U₀` of `x₀` in `U` and
  `V₀` of `y₀` such that each `f (x, ·)` restricts to a `C^k` diffeomorphism of `V₀` onto an open
  set and `(x, y) ↦ (x, f (x, y))` is a `C^k` diffeomorphism of `U₀ × V₀` onto an open subset of
  `U₀ × F`;
- **inverse function theorem** [GN26, 2.3.38] (`LC.exists_contDiffOn_localInverse`): the case
  without parameters, stated for `f : E' → F` with `E'` a Banach space and
  `LC.fderivWithin 𝕜 f U x₀` a continuous linear equivalence `E' ≃L[𝕜] F`;
- **implicit function theorem** [GN26, 2.3.40] (`LC.exists_implicitFunction`): for `f : U × V → F`
  `C^k` with `f (x₀, y₀) = 0` and invertible partial differential in `y`, the zero set of `f` near
  `(x₀, y₀)` is the graph of a `C^k` map `U₀ → V₀`.

The proofs follow [GN26, §2.3], with the differential of the inverse given by inverting the
partial differential pointwise and §5.4 for the regularity in the parameters. For `k = ∞` and `E`
a Banach space the statements without parameters also follow from Mathlib's
`ContDiffAt.toOpenPartialHomeomorph` and `ImplicitFunctionData` through §4.1; the roadmap proves
the finite orders, which do not.

**Check.** `x ↦ x³` on `ℝ` is `LC.ContDiff ℝ ⊤` and a homeomorphism whose inverse is not `C¹` at
`0`: the invertibility of the differential cannot be dropped.

*Needs:* Mathlib `ContractingWith.fixedPoint`,
`ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`, `ContinuousLinearEquiv`, `Ring.inverse`;
§§4.1, 5.4.

### 6.2 What fails beyond Banach spaces

Prove these counterexamples, which bound what the downstream roadmaps can use.

- **Inverse function theorem** (`not_injOn_of_fderiv_eq_id`): on the Fréchet space `ℝ^ℕ`
  (`ℕ → ℝ` with the product topology), `f(x)ₙ = xₙ − xₙ₊₁²` is `LC.ContDiff ℝ ⊤` with
  `LC.fderiv ℝ f 0 = id`, and is injective on no neighbourhood of `0`: for `0 < ε < 1` the point
  `xₙ = ε^(2⁻ⁿ)` satisfies `f(x) = 0 = f(0)`, and it lies in any given basic neighbourhood of `0`
  once `ε` is small. Hamilton's example [Ham82, I.5.5] on `C^∞([−1, 1], ℝ)`,
  `P(f) = f − x f f'` with `dP(0) = id` and an image that is not a neighbourhood of `0`, shows the
  same failure for surjectivity; it needs the Fréchet topology of `C^∞([−1, 1], ℝ)` and is cited,
  not formalized.
- **Uniqueness for differential equations** [GN26, Example 2.4.3] (`leftShift_ode_not_unique`):
  on `ℝ^ℕ` with the left shift `A`, `y' = A y`, `y(0) = 0` has the solution `0` and the smooth
  solution `η(t) = (h⁽ⁿ⁾(t))ₙ` for Mathlib's `expNegInvGlue = h`, which is nonzero at every
  `t > 0`.
- **Existence for differential equations** [GN26, Example 2.4.2] (`rightShift_ode_no_solution`):
  on the finitely supported real sequences, for any vector topology in which the coordinates are
  continuous, `y' = S y` for the right shift `S`, `y(0) = e₀`, has no solution on any open interval
  around `0`: its coordinates would be `tⁿ/n!`. The argument uses only the coordinates, so
  continuity of `S` is not assumed. The locally convex direct sum topology of
  LocallyConvexDuality §3.2, which is complete, is one such topology; the statement is made for
  all of them.

These bound what a theory of manifolds on this calculus can offer: no inverse function theorem,
no flows of vector fields and no existence of integral curves beyond Banach models.

*Needs:* Mathlib `expNegInvGlue`, `iteratedDeriv`, `ContinuousLinearMap.pi`,
`ContinuousLinearMap.proj`, `Finsupp.lmapDomain`, `Finsupp.lapply`; §§2.2, 2.4, 3.4.

## Layer 7: the interface for manifolds

Mathlib's `ChartedSpace`, `StructureGroupoid`, `Pregroupoid`, `ClosedUnderRestriction`,
`continuousGroupoid`, `StructureGroupoid.LocalInvariantProp` and `ModelProd` make no use of a norm
and are used as they are. Mathlib's `ModelWithCorners` requires a normed space, not only a normed
field: its type is `ModelWithCorners 𝕜 E H` with `[NormedAddCommGroup E] [NormedSpace 𝕜 E]`, and
only its field `convex_range'` refers to the norm, through `NormedSpace.restrictScalars`. So this
layer defines its own model with corners, with Mathlib's fields, and proves that on a normed space
the two are the same. This layer ends where manifolds begin: manifolds, `C^n` maps between them
and tangent bundles are not in this roadmap.

### 7.1 Models with corners

Define, field for field as Mathlib's `ModelWithCorners`, for `E` a topological vector space,

```
structure LC.ModelWithCorners (𝕜 E H) [...] [TopologicalSpace H] extends PartialEquiv H E where
  source_eq : source = univ
  convex_range' : Convex 𝕜 (range toPartialEquiv)
  nonempty_interior' : (interior (range toPartialEquiv)).Nonempty
  continuous_toFun : Continuous toFun := by fun_prop
  continuous_invFun : Continuous invFun := by fun_prop
```

with Mathlib's API that does not use a norm: the coercion to `H → E`, `I.symm`, `I.range_eq_target`,
`I.convex_range` (`Convex ℝ` for a real structure, by §0.1), `I.nonempty_interior`, `I.left_inv`,
`I.right_inv`, `I.isClosedEmbedding` when `range I` is closed, `I.image_eq`,
`I.symm_map_nhdsWithin_range`, and the `mfld_simps` lemmas of `IsManifold/Basic.lean`;
`LC.modelWithCornersSelf 𝕜 E`, the identity of `E`; products `I.prod I'` on `ModelProd H H'`; the
class `I.Boundaryless` with `range_eq_univ` and its instances for `LC.modelWithCornersSelf` and
products. In place of Mathlib's `I.uniqueDiffOn`, prove for `E` a locally convex space that
`range I ∩ u` is locally convex with dense interior for every open `u`
(`LC.ModelWithCorners.isLocallyConvexSet_range_inter`), by §0.2.

For `E` a normed space, define
`LC.ModelWithCorners.ofNormed : ModelWithCorners 𝕜 E H → LC.ModelWithCorners 𝕜 E H`, with the same
partial equivalence (its convexity field is `LC.convex_range_ofNormed`, by
`ModelWithCorners.convex_range` and §0.1), registered as a coercion `↑I`, and
`LC.ModelWithCorners.equivNormed : ModelWithCorners 𝕜 E H ≃ LC.ModelWithCorners 𝕜 E H` with
`ofNormed` as its forward map (`LC.ModelWithCorners.ofNormed_bijective`). The inverse turns
`Convex 𝕜` into the field `convex_range'` of Mathlib through `Convex.convex_isRCLikeNormedField`;
the two compositions are the identity by `ModelWithCorners.ext`. So on a normed space every model of
this roadmap is a Mathlib model and every Mathlib theorem about models applies. Prove
`↑(modelWithCornersSelf 𝕜 E) = LC.modelWithCornersSelf 𝕜 E` and `↑(I.prod J) = (↑I).prod ↑J`, both
by `rfl` on the partial equivalences, and the instance `[I.Boundaryless] → (↑I).Boundaryless`.

**Checks.**

- `LC.modelWithCornersSelf 𝕜 E` is boundaryless; `↑(modelWithCornersEuclideanHalfSpace 1)` is
  not, and its range is closed.
- The range of the product of two half-line models is the closed quadrant, convex with nonempty
  interior and not a half-space.

*Needs:* Mathlib `ModelWithCorners`, `ModelWithCorners.convex_range`,
`Convex.convex_isRCLikeNormedField`, `ModelWithCorners.ext`, `PartialEquiv`, `ModelProd`,
`modelWithCornersSelf`, `ModelWithCorners.prod`; §§0.1, 0.2.

### 7.2 The `C^n` groupoid

For `E` a locally convex space, define, with the body of Mathlib's `contDiffPregroupoid`,

```
LC.contDiffPregroupoid n I : Pregroupoid H
  property f s := LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' s ∩ range I)
LC.contDiffGroupoid n I := Pregroupoid.groupoid (LC.contDiffPregroupoid n I)
```

and prove its fields as Mathlib does, as the theorems `LC.contDiffPregroupoid_comp`,
`LC.contDiffPregroupoid_id`, `LC.contDiffPregroupoid_locality` and `LC.contDiffPregroupoid_congr`
that the definition uses: `comp` by `LC.ContDiffOn.comp` with `mono` (the target
`I.symm ⁻¹' v ∩ range I` is locally convex by §7.1), `id_mem` by `LC.contDiff_id` and `congr`,
`locality` by `LC.contDiffOn_of_locally_contDiffOn`, `congr` by the counterpart of Mathlib's
`ContDiffOn.congr`. Port the
rest of the `contDiffGroupoid` part of `IsManifold/Basic.lean`: `LC.contDiffGroupoid_le` (the
groupoid decreases with `n`, by `of_le`), `LC.contDiffGroupoid_zero_eq` (it is
`continuousGroupoid H` at `n = 0`, by `LC.contDiffOn_zero`), the counterparts of Mathlib's
`ofSet_mem_contDiffGroupoid`, `symm_trans_mem_contDiffGroupoid`, `contDiffGroupoid_prod` (by
`LC.ContDiffOn.prodMap`) and `ContDiffGroupoid.mem_of_source_eq_empty` (by the counterpart of
`contDiffOn_empty`), the instance `ClosedUnderRestriction (LC.contDiffGroupoid n I)`
(`LC.closedUnderRestriction_contDiffGroupoid`), and the membership
criterion of Mathlib's `mem_groupoid_of_pregroupoid`: an open partial homeomorphism is in the
groupoid if and only if it and its inverse are `C^n` read in the model.

For a Mathlib model `J` on a normed space prove:

- `LC.contDiffGroupoid_top_ofNormed : LC.contDiffGroupoid ⊤ ↑J = contDiffGroupoid ∞ J`;
- for finite `k`, `contDiffGroupoid_le_lc : contDiffGroupoid k J ≤ LC.contDiffGroupoid k ↑J` and
  `LC.contDiffGroupoid_succ_le : LC.contDiffGroupoid (k + 1) ↑J ≤ contDiffGroupoid k J`;
- `LC.contDiffGroupoid_ofNormed_of_finiteDimensional`: equality at every order when the model
  space is finite-dimensional.

These are §§2.4, 4.1 and 4.2 on the sets `J.symm ⁻¹' e.source ∩ range J`, which are locally convex
with dense interior.

**Check.** For the half-line model `J = modelWithCornersEuclideanHalfSpace 1` on `ℝ`, the partial
homeomorphism `x ↦ x + x²` of `[0, ∞)` lies in `LC.contDiffGroupoid ⊤ ↑J`, and `x ↦ x²` does not:
its inverse `√x` is not `C¹` on `[0, ∞)` (§2.2).

*Needs:* Mathlib `Pregroupoid`, `Pregroupoid.groupoid`, `StructureGroupoid`,
`ClosedUnderRestriction`, `continuousGroupoid`, `contDiffGroupoid`, `contDiffPregroupoid`,
`OpenPartialHomeomorph`; §§2.2, 2.4, 3.3, 3.4, 4.1, 4.2, 7.1.

### 7.3 `C^n` maps in charts

Mathlib's `ContDiffWithinAtProp I I' n f s x` is `ContDiffWithinAt 𝕜 n (I' ∘ f ∘ I.symm)
(I.symm ⁻¹' s ∩ range I) (I x)`, and the proof that it is a local invariant property composes a
`C^n` transition map of the target with a map `C^n` within an arbitrary set. Here the chain rule
needs the inner map's values in a locally convex set (§3.3), so the counterpart asks for a local
extension to the range of `I` that stays in the range of `I'`. Define, for models
`I : LC.ModelWithCorners 𝕜 E H` and `I' : LC.ModelWithCorners 𝕜 E' H'` on locally convex spaces,

```
LC.ContDiffWithinAtProp I I' n f s x :=
  ∀ m : ℕ, (m : ℕ∞) ≤ n → ∃ g : E → E',
    LC.ContDiffWithinAt 𝕜 m g (range I) (I x) ∧
    (∀ᶠ y in 𝓝[range I] (I x), g y ∈ range I') ∧
    (I' ∘ f ∘ I.symm) =ᶠ[𝓝[I.symm ⁻¹' insert x s ∩ range I] (I x)] g
```

Prove `LC.contDiffWithinAt_localInvariantProp_of_le`: for `n ≤ m`, `LC.ContDiffWithinAtProp I I' n`
is a `LocalInvariantProp` of `LC.contDiffGroupoid m I` and `LC.contDiffGroupoid m I'`, as
Mathlib's `contDiffWithinAt_localInvariantProp_of_le`. Locality holds because an open `u ∋ x` does
not change the filter; right invariance composes `g` with the transition map of the source, which
maps `range I` into `range I`; left invariance composes the transition map of the target, `C^m` on
an open subset of `range I'`, with `g`, which is where the values of `g` must lie in `range I'`;
`congr_of_forall` changes nothing in `g`. Prove:

- `LC.contDiffWithinAtProp_iff_of_mem_nhds`: for `s ∈ 𝓝 x`, `LC.ContDiffWithinAtProp I I' n f s x`
  holds if and only if `LC.ContDiffWithinAt 𝕜 n (I' ∘ f ∘ I.symm) (range I) (I x)`; so on open sets,
  at points and everywhere the property is the expected one;
- for Mathlib models `J`, `J'` on normed spaces,
  `LC.ContDiffWithinAtProp.contDiffWithinAtProp : LC.ContDiffWithinAtProp ↑J ↑J' ⊤ f s x →
  ContDiffWithinAtProp J J' ∞ f s x` for every `s`, and `LC.contDiffWithinAtProp_ofNormed_iff`, the
  equivalence when `s ∈ 𝓝 x`; at finite orders the implications of §4.1, with the shift.

**Check.** The converse of the first comparison fails within a set that is not a neighbourhood. Take
`J = 𝓘(ℝ, ℝ)`, `J'` the half-line model, `s = [0, ∞)`, `x = 0` and `f(y) = |y|` as a map to
`[0, ∞)`: Mathlib's `ContDiffWithinAtProp J J' ∞ f s 0` holds, since `f` agrees with the identity on
`s`, while `LC.ContDiffWithinAtProp ↑J ↑J' 1 f s 0` fails, since a `C¹` extension of `y ↦ y` from
`[0, ∞)` has derivative `1` at `0` and takes negative values. On open sets the two agree.

*Needs:* Mathlib `StructureGroupoid.LocalInvariantProp`, `ContDiffWithinAtProp`,
`contDiffWithinAt_localInvariantProp_of_le`, `nhdsWithin`, `Filter.EventuallyEq`; §§2.2, 3.3,
4.1, 7.1, 7.2.

## Downstream consumers

- A planned roadmap on manifolds modelled on locally convex spaces, not yet in this repository,
  would define manifolds by `HasGroupoid M (LC.contDiffGroupoid n I)` and `C^n` maps between them
  by Mathlib's `LiftPropWithinAt (LC.ContDiffWithinAtProp I I' n)`, and use
  the calculus of Layers 2–5 in the charts. It would consume §7.1 (`LC.ModelWithCorners`,
  `LC.ModelWithCorners.ofNormed`), §7.2 (`LC.contDiffGroupoid` and its comparison with
  `contDiffGroupoid`) and §7.3 (`LC.ContDiffWithinAtProp` as a `LocalInvariantProp`), and its
  agreement with Mathlib's manifolds on normed models would rest on §§4.1 and 7.1–7.3.

## Scope and ownership

**Owned here.** The calculus of Michal and Bastiani on topological vector spaces over `ℝ` and `ℂ`
and its theorems on open sets and locally convex subsets with dense interior: directional
derivatives with values in a topological vector space, Bastiani Taylor series,
`LC.ContDiffWithinAt`, `LC.ContDiffOn`, `LC.ContDiffAt`, `LC.ContDiff`, the canonical differentials,
the first- and higher-order calculus, `C^{k,ℓ}` maps, the spaces `C^ℓ(s, F)` on locally convex
subsets with their exponential law, and the comparison with Mathlib's Fréchet calculus (Layers 2–5).
The inverse and implicit function theorems with Banach fibres and the counterexamples beyond Banach
spaces (Layer 6). Weak integrals of curves, the fundamental theorem of calculus and Mackey
completeness (Layer 1). Locally convex subsets, the class `SequentiallyCompleteSpace`, and the
`SeparatingDual` instance for locally convex spaces over `RCLike 𝕜` without real structure
(Layer 0). Models with corners on locally convex spaces, the `C^n` groupoid and the property of
being `C^n` in charts (Layer 7).

**Owned elsewhere.** The comparison of `PolynormableSpace` and `LocallyConvexSpace` over `RCLike`
fields is Tau Ceti's; Banach disks are LocallyConvexDuality §1.4's, and locally convex direct sums
its §3.2. Manifolds, `C^n` maps between them, tangent and vector bundles, vector fields, forms, Lie
groups, spaces of `C^ℓ` maps on manifolds and manifolds of mappings are not in this roadmap; they
are the subject of the planned roadmap of Downstream consumers. The weak Whitney topology on maps
between normed spaces is Tau Ceti's. The Pettis integral of measurable functions with values in a
normed space, on a measure space, is BochnerSpaces' (Layer 6); for a continuous curve in a Banach
space and Lebesgue measure on `[a, b]` it is the weak integral of §1.1, which this roadmap defines
for curves in arbitrary locally convex spaces. Everything that needs a normed, Banach or
finite-dimensional space is Mathlib's, and applies here through Layer 4.

**Not in this roadmap.** Analytic maps over `ℝ` and `ℂ` [GN26, §§2.1–2.2]; ordinary differential
equations beyond the counterexamples of §6.2 [GN26, §2.4]; calculus on metrizable, Silva and
direct-sum spaces [GN26, §§2.6–2.8]; Lipschitz and `C^{k,α}` refinements [GN26, §1.5]; homogeneous
polynomials beyond Taylor's theorem [GN26, §1.6]; projective limits and quotients of `C^k` maps
[GN26, 1.3.20, 1.3.21]; the exponential law under the `k_ℝ`-space hypothesis [GN26, 1.7.30(b)];
the calculus of [BGN04] over topological fields other than `ℝ` and `ℂ`; Seeley-type extension of
`C^k` maps from half-spaces [Hn23]; the convenient calculus of Kriegl–Michor; the Nash–Moser
inverse function theorem and tame Fréchet spaces.

The boundary in one sentence: a statement about `C^n` maps on subsets of locally convex spaces over
`ℝ` or `ℂ`, about the spaces of such maps and their exponential law, about weak integrals of
curves, or about the model spaces and transition maps of manifolds is here; a statement about
manifolds themselves, about spaces of maps or sections on manifolds, about analytic maps or about
flows is not.

**Existing Lean elsewhere.** Gabriel Larotonda's library
[lc-analysis](https://github.com/glaroton/lc-analysis) (Apache-2.0, without `sorry`) formalizes the
Michal–Bastiani calculus over `ℝ` on open sets and on locally convex subsets with dense interior,
following [GN26]: weak integrals, Mackey completeness, the chain rule, symmetric higher
differentials, Taylor formulas, `C^{k,ℓ}` maps and exponential laws, the comparison with Fréchet
calculus, and counterexamples (inverse functions, existence and uniqueness of solutions of
differential equations). Its predicates (`ContDiffMBOn` by recursion on the order, the
interior-and-extension form `ContDiffLC`) are shaped differently from Mathlib's `ContDiffOn`, and
its scalars are real. Nine of its calculus modules, from an earlier revision, were imported into
Lean Pool as `LeanPool.LCAnalysis`. Both are places
to look when stuck. Integrating their code into Tau Ceti needs the agreement of the author, which
this roadmap does not presuppose: it specifies the mathematics, and nothing in it is defined by
reference to that code.

## Exact supplier contracts

### From Mathlib

- Calculus for topological vector spaces: `HasDerivAtFilter`, `HasDerivWithinAt`, `HasDerivAt`,
  `derivWithin`, `deriv` and their uniqueness lemmas, `HasFDerivWithinAt` and `HasFDerivAt` by
  `Asymptotics.IsLittleOTVS`, `FormalMultilinearSeries`, `ContinuousMultilinearMap` with
  `constOfIsEmpty`, `domDomCongr` and `continuous_eval`.
- Calculus on normed spaces, to agree with: `HasLineDerivWithinAt`, `lineDerivWithin`,
  `HasFDerivWithinAt.hasLineDerivWithinAt`, `HasFTaylorSeriesUpToOn`, `ContDiffWithinAt`,
  `ContDiffOn`, `ContDiffAt`, `ContDiff`, `iteratedFDerivWithin`, `ftaylorSeriesWithin`,
  `uniqueDiffOn_convex`, `FormalMultilinearSeries.taylorComp`, `OrderedFinpartition`,
  `ContDiffAt.toOpenPartialHomeomorph`, `ImplicitFunctionData`, `ContractingWith.fixedPoint`,
  `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`, `expNegInvGlue`, `lp`,
  `MeasureTheory.Lp`.
- Integration: `intervalIntegral`, `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
  `MeasureTheory.integral`.
- Topological vector spaces: `PolynormableSpace`, `LocallyConvexSpace`, `WithSeminorms`, `Seminorm`,
  `convex_RCLike_iff_convex_real`,
  `SeparatingDual`, `StrongDual`, `Module.restrictScalars`, `Module.complexToReal`,
  `IsScalarTower.continuousSMul`, `Convex`, `segment`, `openSegment`, `StarConvex`,
  `closedConvexHull`, `Convex.closure_interior_eq_closure_of_nonempty_interior`,
  `Bornology.IsVonNBounded`, `CauchySeq`, `CompleteSpace`, `QuasiCompleteSpace`,
  `UniformSpace.Completion`, `UniformSpace.complete_of_cauchySeq_tendsto`, `IsSeqClosed`,
  `FiniteDimensional`, `LinearMap.continuous_of_finiteDimensional`, `ContinuousLinearEquiv`,
  `ContinuousMap.compactOpen` with the locally convex structure of
  `Mathlib/Topology/ContinuousMap/LocallyConvex.lean`, `Finsupp.lmapDomain`, `Finsupp.lapply`.
- Manifolds, used as they are: `PartialEquiv`, `OpenPartialHomeomorph`, `ChartedSpace`,
  `StructureGroupoid`, `Pregroupoid`, `Pregroupoid.groupoid`, `ClosedUnderRestriction`,
  `continuousGroupoid`, `StructureGroupoid.LocalInvariantProp`, `ModelProd`; to agree with:
  `ModelWithCorners` with `ModelWithCorners.convex_range`, `ModelWithCorners.ext` and
  `Convex.convex_isRCLikeNormedField`, `modelWithCornersSelf`, `ModelWithCorners.prod`,
  `modelWithCornersEuclideanHalfSpace`, `contDiffPregroupoid`, `contDiffGroupoid`,
  `ContDiffWithinAtProp`, `contDiffWithinAt_localInvariantProp_of_le`.

### From Tau Ceti

- `TauCeti.polynormableSpace_iff_locallyConvexSpace` and
  `PolynormableSpace.toLocallyConvexSpace` (`TauCeti/Analysis/LocallyConvex/Polynormable.lean`).
- `TauCeti.instSeparatingDualOfLocallyConvexSpace` and `TauCeti.locallyConvexSpace_RCLike_iff`
  (`TauCeti/Analysis/LocallyConvex/Separation.lean`).
- `ContMDiffMap.weakWhitneyTopology`
  (`TauCeti/Geometry/Manifold/ContMDiffMap/WeakWhitney/Basic.lean`), for the Check of §5.5.

### From TauCetiRoadmap.LocallyConvexDuality

§1.4, **Banach disks and ultrabornological spaces**: `IsBanachDisk 𝕜 B` and the theorem that a
closed bounded absolutely convex subset of a sequentially complete Hausdorff locally convex space
is a Banach disk, consumed by §1.3.

## References

- [GN26] H. Glöckner and K.-H. Neeb, *Infinite-dimensional Lie groups*, book manuscript,
  [arXiv:2602.12362](https://arxiv.org/abs/2602.12362) (2026). Chapter 1 (§§1.1–1.4, 1.6, 1.7,
  1.9) and §§2.3–2.4.
- [Bas64] A. Bastiani, *Applications différentiables et variétés différentiables de dimension
  infinie*, Journal d'Analyse Mathématique 13 (1964), 1–114.
- [BGN04] W. Bertram, H. Glöckner and K.-H. Neeb, *Differential calculus over general base fields
  and rings*, Expositiones Mathematicae 22 (2004), 213–282.
- [Ham82] R. S. Hamilton, *The inverse function theorem of Nash and Moser*, Bulletin of the
  American Mathematical Society 7 (1982), 65–222. Section I.5.5.
- [Hn23] M. Hanusch, *A `C^k`-Seeley-extension-theorem for Bastiani's differential calculus*,
  Canadian Journal of Mathematics 75 (2023).
- [KM97] A. Kriegl and P. W. Michor, *The convenient setting of global analysis*, Mathematical
  Surveys and Monographs 53, American Mathematical Society, 1997. Lemma 2.2 and Theorem 2.14.
