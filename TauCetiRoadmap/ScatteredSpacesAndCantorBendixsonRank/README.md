# Roadmap: scattered spaces and the Cantor–Bendixson rank

**Summary.** A topological space is scattered when every nonempty subset has a point isolated in
it. Removing the isolated points of a set and repeating transfinitely, with intersections at
limit stages, gives the Cantor–Bendixson derivatives of the set; Mathlib defines them and the
perfect kernel, their common part. This roadmap builds the theory of scattered spaces on those
definitions: scatteredness as the vanishing of a derivative, the countability of the
Cantor–Bendixson rank, the classification of countable compact spaces by ordinals, a
characterisation of compact scattered spaces by maps onto the interval, and the atomicity of
their measures.

The headline theorems are these.

- *Countable rank.* In a second-countable space the derivatives of every set reach its perfect
  kernel at a countable ordinal.
- *Mazurkiewicz–Sierpiński.* A countable compact Hausdorff space whose `a`-th derivative, for an
  ordinal `a > 0`, has exactly `n ≥ 1` points is homeomorphic to the interval `[0, ω ^ a * n]` of
  ordinals. Every nonempty countable compact Hausdorff space is homeomorphic to an interval
  `[0, γ]` with `γ` a countable ordinal. Along the way: a countable compact Hausdorff space is
  metrizable, and a nonempty compact scattered space has a finite nonempty derivative whose own
  derivative is empty.
- *Maps onto the interval.* A compact Hausdorff space is scattered if and only if no continuous
  map sends it onto `[0, 1]`. One half is that a continuous image of a compact scattered space in
  a Hausdorff space is scattered.
- *Measures.* On a compact T1 scattered space, every finite outer-regular Borel measure is the sum
  of its point masses.

Layer 1 defines scattered spaces and proves the equivalent forms, products and continuous images.
Layer 2 is the rank: countable stabilisation and the finite top derivative of a compact
scattered space. Layer 3 classifies countable compact spaces. Layer 4 has the maps onto the
interval and the measures. The roadmap rests on
Mathlib's derived sets, Cantor–Bendixson derivatives and perfect kernel, countable bases, the
order topology of the ordinals, the Urysohn
metrization and Tietze extension theorems, and one Tau Ceti theorem on perfect sets of Polish
spaces. It sits beside BorelEquivalenceRelations, which leaves Cantor–Bendixson ranks aside.

## Conventions

- `derivedSet s` is Mathlib's set of accumulation points of `s`. A point `x ∈ s` is isolated in
  `s` when `x ∉ derivedSet s`, equivalently when some open `U` has `U ∩ s = {x}`.
- `sᵈ[a]` is Mathlib's `CantorBendixson.iteratedDerivedSet s a`, for an ordinal `a` in the
  universe of the space: `sᵈ[0] = s`, `sᵈ[a + 1] = derivedSet (sᵈ[a]) ∩ sᵈ[a]`, and the
  intersection of the earlier stages at a limit ordinal. For a closed `s` every stage is closed
  and the successor step is `derivedSet (sᵈ[a])`. `perfectKernel s` is Mathlib's
  `CantorBendixson.perfectKernel s`, the intersection of all stages. "The `a`-th derivative of
  `X`" means `(univ : Set X)ᵈ[a]`.
- Ordinals carry Mathlib's order topology, and an interval `[0, γ]` is `Set.Iic γ` with the
  subspace topology. `ω` is `Ordinal.omega0` and `ω₁` is Mathlib's first uncountable ordinal
  `Ordinal.omega 1`. "Countable ordinal" means an ordinal below `ω₁`.
- Hausdorff, T1, compact, second-countable, Polish and metrizable are Mathlib's `T2Space`,
  `T1Space`, `CompactSpace`, `SecondCountableTopology`, `PolishSpace` and
  `TopologicalSpace.MetrizableSpace`. `[0, 1]` is `unitInterval`.
- Measures are Mathlib measures on the Borel σ-algebra (`BorelSpace`); `μ.OuterRegular` is
  Mathlib's outer regularity.

## Layer 1: Scattered spaces

### 1.1 Scattered spaces

Define `IsScattered X`: every nonempty `s : Set X` has a point `x ∈ s` with `x ∉ derivedSet s`.

Checks:

- The empty space and every discrete space are scattered; `ℚ` and `[0, 1]` are not (in each, no
  point of the whole space is isolated).
- The Sierpiński space `{0, 1}`, with open sets `∅, {1}, {0, 1}`, is scattered: in `{0, 1}` the
  point `1` is isolated by `U = {1}`, and a one-point set is isolated in itself by `U = {0, 1}`.
  It is connected and not T1, so scatteredness alone separates no points.

*Needs:* Mathlib `derivedSet`.

(Definition.)

### 1.2 Four forms of scatteredness

Prove `isScattered_tfae`: for every topological space `X` the following are equivalent:
(i) `IsScattered X`; (ii) every nonempty `s` has a point `x ∈ s` and an open `U` with
`U ∩ s = {x}`; (iii) `perfectKernel univ = ∅`; (iv) `univᵈ[a] = ∅` for some ordinal `a`.

*Needs:* 1.1; Mathlib `perfect_perfectKernel`, `Perfect.subset_perfectKernel`,
`Preperfect.perfect_closure`, `iteratedDerivedSet_mem_fixedPoints`,
`perfectKernel_eq_iteratedDerivedSet_of_mem_fixedPoints`, `perfectKernel_subset_iteratedDerivedSet`.

(Proved here.) Route. (i) ⇔ (ii): `x ∉ derivedSet s` says that the filter of punctured
neighbourhoods of `x` meets `s` trivially, that is, some open `U ∋ x` has `U ∩ s ⊆ {x}`; with
`x ∈ s` this is `U ∩ s = {x}`. (i) ⇒ (iii): `univ` is closed, so `P = perfectKernel univ` is
perfect; every point of `P` lies in `derivedSet P`, so `P` has no isolated point and is empty by
(i). (iii) ⇒ (i): if a nonempty `s` has no isolated point, then `s ⊆ derivedSet s`, so `s` is
preperfect, `closure s` is perfect and nonempty, and `closure s ⊆ perfectKernel univ`, which is
then nonempty. (iii) ⇔ (iv): some stage `univᵈ[a]` is a fixed point of the derivative, and then
it equals `perfectKernel univ`; conversely `perfectKernel univ ⊆ univᵈ[a]` for every `a`.

### 1.3 Products

Prove `IsScattered.prod`: if `X` and `Y` are scattered, so is `X × Y`.

*Needs:* 1.2.

(Proved here.) Route, with form (ii) of 1.2. Let `A ⊆ X × Y` be nonempty. Its first projection
is nonempty, so it has a point `x` and an open `U` with `U ∩ π₁(A) = {x}`. The fibre
`{y | (x, y) ∈ A}` is nonempty, so it has a point `y` and an open `V` with `V` meeting the fibre
only in `y`. If `(x', y') ∈ A ∩ (U × V)`, then `x' ∈ U ∩ π₁(A)`, so `x' = x`, and then `y'` lies
in the fibre and in `V`, so `y' = y`. Thus `(U × V) ∩ A = {(x, y)}`.

### 1.4 Continuous images

Prove `IsScattered.of_surjective`: let `X` be compact and scattered, `Y` Hausdorff, and
`f : X → Y` continuous and surjective. Then `Y` is scattered.

Checks:

- The Hausdorff hypothesis cannot be weakened to T1. Let `X = [0, ω]`, compact and scattered,
  and let `Y` be `ℕ` with the cofinite topology, which is T1 and not scattered (an infinite set
  meets every nonempty open set in an infinite set). The map `f(k) = k` for `k < ω`, `f(ω) = 0`
  is surjective and continuous: the preimage of `ℕ \ F`, for a finite `F`, is a set of finite
  ordinals, open since each is isolated, together with `ω` when `0 ∉ F`, and then it contains
  all but finitely many finite ordinals, so it is a neighbourhood of `ω`.

*Needs:* 1.2; Mathlib `IsCompact.image`, `IsCompact.isClosed`, `zorn_superset`.

Pełczyński–Semadeni, Main theorem, implication (0) ⇒ (1), p. 214, deduced there from Lemma 1,
p. 212, for a compact Hausdorff `X`; here `X` need not be Hausdorff. Route (proved here, by a
different argument). Suppose `Y` is not scattered. By 1.2 the perfect kernel `P` of `Y` is a
nonempty closed set without isolated points. Let `𝓕` be the family of closed `F ⊆ X` with
`f(F) = P`; it contains `f⁻¹(P)`, a lower bound for the empty chain. A nonempty chain `(F_i)`
in `𝓕` has intersection `F` in `𝓕`: `F` is
closed, and for `y ∈ P` the closed sets `F_i ∩ f⁻¹{y}` (points of `Y` are closed) are nonempty
and form a chain, so by compactness of `X` their intersection is nonempty and `y ∈ f(F)`. By
Zorn's lemma `𝓕` has a minimal member `F`, nonempty since `P` is. As `X` is scattered, `F` has a
point `x` and an open `U` with `U ∩ F = {x}`. The set `F' = F \ U` is closed and misses `x`, so
`F' ∉ 𝓕` and `f(F') ≠ P`. But `f(F') ⊆ P = f(F') ∪ {f(x)}`, so `f(x) ∉ f(F')` and
`P \ {f(x)} = f(F')`. Being compact in the Hausdorff space `Y`, `f(F')` is closed, so the open
set `Y \ f(F')` meets `P` only in `f(x)`: `f(x)` is isolated in `P`, a contradiction.

### Examples

- `[0, ω] × [0, ω]` is scattered by 1.3. Collapsing the closed set `[0, ω] × {ω}` to a point
  gives a compact quotient that is Hausdorff (a compact Hausdorff space is normal, so a point
  outside a closed set and the set have disjoint open neighbourhoods); it is scattered by 1.4.

### Dependencies

Mathlib derived sets, perfect sets and the perfect kernel; Mathlib compactness and Zorn's lemma.

## Layer 2: The Cantor–Bendixson rank

### 2.1 Countable stabilisation

Prove `exists_lt_omega_one_iteratedDerivedSet_eq_perfectKernel`: if `X` is second-countable,
then for every `s : Set X` there is an ordinal `a < ω₁` with `sᵈ[a] = perfectKernel s`.

*Needs:* Mathlib `iteratedDerivedSet_mem_fixedPoints`, `iteratedDerivedSet_succ`,
`iteratedDerivedSet_antitone`, `perfectKernel_eq_iteratedDerivedSet_of_mem_fixedPoints`,
`TopologicalSpace.exists_countable_basis`, `Cardinal.lt_omega_iff_card_lt`.

(Proved here.) Route. Some stage is a fixed point of the derivative, so the set of `a` with
`sᵈ[a + 1] = sᵈ[a]` is nonempty; let `a₀` be its least element. Then `sᵈ[a₀]` is a fixed point
and equals `perfectKernel s`. Fix a countable basis `𝓑`. For `b < a₀` pick
`x_b ∈ sᵈ[b] \ sᵈ[b + 1]`; then `x_b` is not an accumulation point of `sᵈ[b]`, so some
`B_b ∈ 𝓑` has `B_b ∩ sᵈ[b] = {x_b}`, and `B_b ∩ sᵈ[b + 1] = ∅`. If `b < c < a₀`, then
`B_b ∩ sᵈ[c] ⊆ B_b ∩ sᵈ[b + 1] = ∅` while `x_c ∈ B_c ∩ sᵈ[c]`, so `B_b ≠ B_c`. Thus `b ↦ B_b`
injects the ordinals below `a₀` into the countable set `𝓑`, and `a₀ < ω₁`.

### 2.2 The top derivative of a compact scattered space

Prove `IsScattered.exists_finite_nonempty_iteratedDerivedSet`: if `X` is compact, nonempty and
scattered, there is an ordinal `a` such that `univᵈ[a]` is finite and nonempty and
`univᵈ[a + 1] = ∅`.

Checks:

- Compactness cannot be dropped: in `ℕ` with the discrete topology, `univᵈ[0] = ℕ` is infinite
  and `univᵈ[b] = ∅` for every `b ≥ 1`.
- The ordinal `a` is unique: if `a < a'` both qualify, then `univᵈ[a'] ⊆ univᵈ[a + 1] = ∅`.
  Without T1 a finite nonempty stage need not be followed by the empty stage: in the Sierpiński
  space of 1.1, `univᵈ[0] = {0, 1}`, `univᵈ[1] = {0}` and `univᵈ[2] = ∅`, so `a = 1`.
- For `[0, ω ^ a * n]` with `a > 0` and `n ≥ 1` the ordinal is `a`, the stage consisting of
  `ω ^ a * k` for `1 ≤ k ≤ n` (see Scope for where this computation is proved).

*Needs:* 1.2; Mathlib `isClosed_iteratedDerivedSet`, `iteratedDerivedSet_limit`,
`iteratedDerivedSet_antitone`, `Ordinal.limitRecOn`,
`IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`.

Mazurkiewicz–Sierpiński, p. 18, for bounded closed countable subsets of a Euclidean space,
with this route; here for every compact scattered space. Route. By 1.2 some stage of `univ` is
empty; let `a₁` be the least such ordinal. It is not `0`, as `X` is nonempty. It is not a limit:
the stages below `a₁` are nonempty, closed
(because `univ` is closed) and decreasing, so by compactness their intersection `univᵈ[a₁]` is
nonempty. So `a₁ = a + 1`. Then `S = univᵈ[a]` is nonempty and `derivedSet S ∩ S = ∅`: every
`x ∈ S` has an open `U_x` with `U_x ∩ S = {x}`. `S` is closed in a compact space, hence compact,
and the `U_x` cover it, so finitely many do, and `S` is finite.

### Examples

- For `X = {0} ∪ {1/(k + 1) | k ∈ ℕ} ⊆ ℝ`, `univᵈ[1] = {0}` and `univᵈ[2] = ∅`; 2.2 holds with
  `a = 1`, and the least stage that 2.1 can give is `2`.
- The Cantor–Bendixson theorem in rank form: in a Polish space a closed set `C` is countable if
  and only if `Cᵈ[a] = ∅` for some `a < ω₁`. If `C` is countable, its perfect kernel is perfect
  (Mathlib `perfect_perfectKernel`) and countable, hence empty by Tau Ceti
  `Perfect.mk_eq_continuum`, and 2.1 gives the stage. Conversely the perfect kernel lies in every
  stage, so an empty stage makes it empty, and an uncountable closed set contains a nonempty
  perfect set (Mathlib
  `exists_perfect_nonempty_of_isClosed_of_not_countable`), which lies in the kernel. The Polish
  hypothesis cannot be dropped: `ℚ` is countable and second-countable, has no isolated point,
  and every stage `univᵈ[a]` of `ℚ` is `ℚ`.

### Dependencies

Layer 1 (1.2); Mathlib Cantor–Bendixson derivatives, countable bases and ordinal arithmetic. The
second Example also uses Mathlib's perfect sets of second-countable spaces and Tau Ceti's perfect
sets of Polish spaces.

## Layer 3: Countable compact spaces

### 3.1 Countable compact spaces are metrizable

Prove `metrizableSpace_of_countable`: a countable compact Hausdorff space is metrizable.

*Needs:* Mathlib `TopologicalSpace.metrizableSpace_of_t3_secondCountable`, `t2_separation`, and
the instance making a compact Hausdorff space `T3Space`.

(Proved here.) Route. Fix `x`. For each `y ≠ x` choose an open `U_y ∋ x` with
`y ∉ closure U_y` (Hausdorff). The finite intersections of the `U_y` form a countable family of
open neighbourhoods of `x`, and it is a neighbourhood basis: for an open `W ∋ x`, the compact
set `X \ W` is covered by the open sets `X \ closure U_y`, `y ∈ X \ W`, so finitely many cover
it, and then the intersection of the corresponding `U_y` lies in `W`. The union over the
countably many points `x` of these families is a countable basis. A compact Hausdorff space is
regular, so the Urysohn metrization theorem applies.

### 3.2 The Mazurkiewicz–Sierpiński theorem

Prove `nonempty_homeomorph_Iic_opow_mul`: let `X` be a countable compact Hausdorff space, `a > 0`
an ordinal and `n ≥ 1` a natural number such that `univᵈ[a]` has exactly `n` points (its
`Set.encard` is `n`). Then `X` is homeomorphic to `[0, ω ^ a * n]`.

Checks:

- `a > 0` cannot be dropped: a three-point discrete space has `univᵈ[0]` of three points, and
  `[0, ω ^ 0 * 3] = [0, 3]` has four.
- `n ≥ 1` cannot be dropped: `[0, ω]` has `univᵈ[2] = ∅`, of `0` points, and it is not
  homeomorphic to `[0, ω ^ 2 * 0] = {0}`.

*Needs:* 2.1, 3.1; Álvarez-Samaniego–Merino Theorem 2.1; Mathlib `orderTopology_of_ordConnected`,
`perfect_perfectKernel`; Tau Ceti `Perfect.mk_eq_continuum`.

Source: B. Álvarez-Samaniego and A. Merino, arXiv:1803.00400, Theorem 2.1: for a metric space
`E`, a compact countable `K ⊆ E` whose Cantor–Bendixson characteristic is `(α, p)`, with `α > 0`
countable, is homeomorphic to the ordinal `ω ^ α · p + 1` (Definition 1.2: `α` is the least
ordinal with `K^(α)` finite and `p` is the number of its points). The theorem goes back to
Mazurkiewicz–Sierpiński, p. 18, for bounded closed countable subsets of a Euclidean space,
whose characteristic system `(α, n)` is the unique `α` with a finite nonempty derivative and its
size; the statement there does not exclude `α = 0`, for which the first Check above is a
counterexample, and the proof there starts from `(1, 1)`. Route. By 3.1 fix a metric on `X` and take
`K = X`. The stages of `univ` are closed, so they are the paper's derivatives. Since `univᵈ[a]` is
finite and nonempty and finite sets in a T1 space have no accumulation point, `univᵈ[a + 1] = ∅`;
if `univᵈ[b]` were finite for some `b < a`, then `univᵈ[b + 1] = ∅` and so `univᵈ[a] = ∅`. Hence
`a` is the least ordinal with a finite stage and `n` is its size: the characteristic of `X` is
`(a, n)`. The ordinal `a` is countable: by 2.1 some stage of index below `ω₁` is the perfect
kernel, which is empty because `X` is countable and Polish (a nonempty perfect set has the
cardinality of the continuum, Tau Ceti `Perfect.mk_eq_continuum`); `univᵈ[a] ≠ ∅` forces `a`
below that index. The space `ω ^ a · n + 1` of the paper is the set of ordinals
`≤ ω ^ a * n` with its order topology; `Set.Iic (ω ^ a * n)` is order-connected, so by
`orderTopology_of_ordConnected` its subspace topology is that order topology.

### 3.3 Countable compact spaces are countable ordinals

Prove `exists_lt_omega_one_nonempty_homeomorph_Iic`: every nonempty countable compact Hausdorff
space is homeomorphic to `[0, γ]` for some ordinal `γ < ω₁`.

*Needs:* 1.2, 2.1, 2.2, 3.1, 3.2; Mathlib `perfect_perfectKernel`,
`Cardinal.lt_omega_iff_card_lt`, `Ordinal.card_opow_le`; Tau Ceti `Perfect.mk_eq_continuum`.

(Proved here.) Route. If `X` is finite with `m ≥ 1` points, it is discrete, and so is
`[0, m - 1]`, a set of `m` ordinals each isolated; take `γ = m - 1`. Otherwise, by 3.1 `X` is a
Polish space (compact metrizable); the perfect kernel of the closed set `univ` is perfect and
countable, hence empty (`Perfect.mk_eq_continuum`), and by 1.2 `X` is scattered. By 2.2 there
is `a` with `univᵈ[a]` finite and nonempty, of
`n ≥ 1` points; `a > 0` since `X` is infinite. As in 3.2, `a < ω₁`. By 3.2, `X` is homeomorphic
to `[0, ω ^ a * n]`, and `γ = ω ^ a * n` is countable because `a` is: `ω ^ a` has cardinality at
most `max ℵ₀ (card a)` (`Ordinal.card_opow_le`), and multiplying by `n` keeps it countable.

### Examples

- `{0} ∪ {1/(k + 1)}` is homeomorphic to `[0, ω]` (`a = 1`, `n = 1`); a disjoint union of two
  convergent sequences with their limits is homeomorphic to `[0, ω * 2]` (`a = 1`, `n = 2`).

### Dependencies

Layers 1 and 2; Álvarez-Samaniego–Merino Theorem 2.1; Tau Ceti perfect sets of Polish spaces;
Mathlib metrization and the order topology
of the ordinals.

## Layer 4: Compact scattered spaces, maps onto the interval and measures

### 4.1 Maps onto the unit interval

Prove `isScattered_iff_not_exists_surjective_unitInterval`: a compact Hausdorff space `K` is
scattered if and only if there is no continuous surjection `K → [0, 1]`.

*Needs:* 1.2, 1.4; Mathlib `IsPreconnected.preperfect_of_nontrivial`,
`ContinuousMap.exists_forall_mem_restrict_eq` (Tietze), `NormalSpace` of compact Hausdorff
spaces, `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`.

Pełczyński–Semadeni, Main theorem, equivalence (0) ⇔ (3), p. 214; their proof of the converse
treats the zero-dimensional case separately. Route (proved here). If `K` is scattered and `f` maps
`K` onto `[0, 1]`, then `[0, 1]` is
scattered by 1.4; but `[0, 1]` is connected with two points and T1, so it is preperfect and has
no isolated point. Conversely suppose `K` is not scattered. By 1.2 its perfect kernel `P` is a
nonempty closed set without isolated points. Build open subsets `U_s` of `K`, for finite binary
words `s`, each meeting `P`: `U_∅ = K`; given `U_s`, the set `U_s ∩ P` has two distinct points
(a point of `P` is not isolated in `P`), and by regularity of `K` there are open `U_{s0}`,
`U_{s1}` meeting `P` with `closure U_{s0}`, `closure U_{s1}` disjoint and inside `U_s`. Words
of equal length then have disjoint closures. Let `C` be the set of points of `P` lying, for
every `k`, in `closure U_s` for some word `s` of length `k`; `C` is closed. Each `c ∈ C`
determines a unique `σ : ℕ → Bool` with `c ∈ closure U_{σ|k}` for all `k`, and `g(c) = σ` is
continuous, since `C ∩ closure U_s` is closed and its complement in `C` is the finite union of
the `C ∩ closure U_t`, `t ≠ s` of the same length. It is surjective: for each `σ` the sets
`P ∩ closure U_{σ|k}` are nonempty, compact and decreasing. The map
`h(σ) = Σ_k [σ_k] 2^(−k−1)` from `ℕ → Bool` to `[0, 1]` is continuous (uniform limit of
continuous maps) and surjective (binary expansions). By the Tietze extension theorem, `h ∘ g`
extends to a continuous map `K → [0, 1]`, which is surjective.

### 4.2 Measures on compact scattered spaces

Prove `IsScattered.measure_eq_sum_dirac`: let `K` be a compact T1 scattered space with its Borel
σ-algebra and `μ` a finite outer-regular measure on `K`. Then
`μ = Measure.sum (fun x => μ {x} • Measure.dirac x)`.

*Needs:* 1.2; Mathlib `MeasureTheory.Measure.sum_apply`, `MeasureTheory.Measure.ext`,
`MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion`,
`MeasurableSet.exists_isOpen_sdiff_lt`, `zorn_superset`.

Checks:

- Outer regularity cannot be dropped. On `[0, ω₁]` the Dieudonné measure gives a Borel set
  measure `1` when its trace on `[0, ω₁)` contains a closed unbounded set and `0` otherwise. It
  vanishes on every point and has total mass `1`, so it is not a sum of point masses. It is not
  outer regular: `{ω₁}` has measure `0`, while every open set containing `ω₁` contains a tail
  `(β, ω₁]`, whose trace `(β, ω₁)` is closed and unbounded in `[0, ω₁)`.

For a regular Borel measure on a compact Hausdorff space this is Pełczyński–Semadeni, Main
theorem, implication (0) ⇒ (10), p. 214 (every atomless regular Borel measure on a compact
scattered space vanishes), which they credit, with (0) ⇒ (1), to an earlier paper of Rudin. Here
only outer regularity and T1 are assumed. Route (proved here). The set `A` of `x` with `μ {x} > 0`
is countable (the singletons are
disjoint and `μ` is finite). Let `ν = μ.restrict Aᶜ`; then `ν {x} = 0` for every `x`. Call a
closed `F` full when `ν F = ν univ`. The intersection `F` of a chain `(F_i)` of full closed sets
is full: given `ε > 0`, outer regularity (`MeasurableSet.exists_isOpen_sdiff_lt`) gives an open
`G ⊇ F` with `μ (G \ F) < ε`; the closed
sets `F_i \ G` form a chain with empty intersection, so by compactness one of them is empty, and
`ν F ≥ ν F_i − ν (G \ F) > ν univ − ε`. By Zorn's lemma there is a minimal full closed set `F`.
If `ν univ > 0`, then `F` is nonempty, so it has a point `x` and an open `U` with `U ∩ F = {x}`;
the closed set `F \ U` is full, since `ν (F \ U) = ν F − ν {x}`, and smaller than `F`, a
contradiction. So `μ (Aᶜ) = 0`. For a Borel `s`, `μ s = μ (s ∩ A)` is the countable sum of
`μ {x}` over `x ∈ s ∩ A`, which is `Σ' x, μ {x} * Measure.dirac x s`, as the terms with `x ∉ A`
or `x ∉ s` vanish; this is `Measure.sum_apply`.

### Examples

- `[0, ω₁]` is a compact Hausdorff scattered space that is not metrizable (a countable set of
  ordinals below `ω₁` is bounded below `ω₁`, so `ω₁` has no countable neighbourhood basis); 4.1
  says it does not map onto `[0, 1]`, and 4.2 says each of its finite outer-regular Borel
  measures is a sum of point masses, of which only countably many are nonzero.

### Dependencies

Layer 1 (1.2, 1.4); Mathlib Tietze extension, normality of compact Hausdorff spaces, outer
regularity and Dirac measures.

## Scope and ownership

Owned here: the predicate `IsScattered` and the ten theorems above.

Already in the libraries, and therefore not targets: derived sets, the transfinite
Cantor–Bendixson derivatives and the perfect kernel, that the kernel of a closed set is its
largest perfect subset, and the decomposition of a closed set of a second-countable space into a
countable set and a perfect set (Mathlib); that a nonempty perfect subset of a Polish space has
the cardinality of the continuum (Tau Ceti).

Related formal work, outside the pinned libraries:

**Prior formalization.** Two developments in the repository
[LeanPool/lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0, Lean 4.36.0; read at
commit c948577; no `sorry` in the files named) touch this roadmap. Neither defines a rank of a
scattered space, proves
countable stabilisation, classifies countable compact spaces, or treats maps onto the interval
or measures.

- Dan Abramov's `ConwayRefinement` defines its own transfinite derivative
  `TopologicalSpace.Closeds.cantorBendixson` on closed sets of T1 spaces
  (`Topology/CantorBendixson.lean`) and a pointwise rank for closed well-ordered sets of linear
  orders (`Topology/CantorBendixsonRank.lean`). In `SetTheory/Ordinal/CantorBendixson.lean`,
  `Ordinal.cantorBendixson_top_eq` computes every derivative of the space of all ordinals: for
  `a ≠ 0` it is the set of `ω ^ a * q` with `q > 0`. With the homeomorphism invariance of the
  derivatives (`Homeomorph.mem_cantorBendixson_iff`) and the derivatives of an open subspace
  (`image_cantorBendixson_top_eq`, both in `Topology/CantorBendixsonReconstruction.lean`),
  applied to the open interval `[0, γ] = [0, γ + 1)`, a short argument gives the converse of
  3.2: `[0, ω ^ a * n]` has `a`-th derivative of `n` points, so `(a, n)` is a homeomorphism
  invariant. On closed sets of a T1 space its derivatives agree with Mathlib's stages. That
  converse is therefore not a target here, and an implementer may reuse or adapt this work.
- Michel Hua's `Scattered` (`LinearAlgebraCombinatoricsAndAnalysis/QuasiSoberPiCoreCompact.lean`)
  is a predicate equivalent to form (ii) of 1.2, with the theorems that a scattered space is T0
  and quasi-sober. `IsScattered` here is stated through Mathlib's `derivedSet`, and 1.2 relates
  the two forms.

A [pull request to Mathlib](https://github.com/leanprover-community/mathlib4/pull/40799),
closed without merging in June 2026, defined
scattered sets as sets with no nonempty preperfect subset, with basic lemmas: a
characterisation by points that are not accumulation points (the form of 1.1 here), subsets,
discrete sets, and the absence of nonempty perfect subsets of closed scattered sets of T1
spaces. None of the theorems of this roadmap is there.

The theorem that a compact Hausdorff space with fewer than continuum many points is scattered is
not stated here; it follows from 4.1. Cantor–Bendixson ranks of individual points, ranks of
products, and the converse of 4.2 (a compact Hausdorff space that is not scattered carries a
finite regular measure without atoms) are not treated. BorelEquivalenceRelations (on main) lists
Cantor–Bendixson ranks among the topics it leaves out; this roadmap states none of its theorems.

## Exact supplier contracts

### From Mathlib

- `derivedSet`, `relDerivedSet` (`Mathlib/Topology/DerivedSet.lean`): `derivedSet A` is the set of
  `x` with `AccPt x (𝓟 A)`; `relDerivedSet A = derivedSet A ∩ A`.
- `CantorBendixson.iteratedDerivedSet`, notation `sᵈ[a]`, `iteratedDerivedSet_succ`,
  `iteratedDerivedSet_limit` (for `Order.IsSuccLimit a`), `iteratedDerivedSet_antitone`,
  `isClosed_iteratedDerivedSet` (for closed `s`), `iteratedDerivedSet_mem_fixedPoints`,
  `CantorBendixson.perfectKernel`, `perfectKernel_subset_iteratedDerivedSet`,
  `perfectKernel_eq_iteratedDerivedSet_of_mem_fixedPoints`, `perfect_perfectKernel` (for closed
  `s`), `Perfect.subset_perfectKernel` (`Mathlib/Topology/CantorBendixson.lean`); no hypothesis on
  the space.
- `Preperfect.perfect_closure` (no hypothesis on the space),
  `exists_perfect_nonempty_of_isClosed_of_not_countable`
  (`[SecondCountableTopology α]`, closed uncountable `C` contains a nonempty perfect set),
  `IsPreconnected.preperfect_of_nontrivial` (`[T1Space α]`) (`Mathlib/Topology/Perfect.lean`).
- `orderTopology_of_ordConnected` (`[LinearOrder α] [OrderTopology α]`, `t.OrdConnected`)
  (`Mathlib/Topology/Order/Basic.lean`).
- `TopologicalSpace.metrizableSpace_of_t3_secondCountable` (`[T3Space X]`,
  `[SecondCountableTopology X]`) (`Mathlib/Topology/Metrizable/Urysohn.lean`).
- `ContinuousMap.exists_forall_mem_restrict_eq` (`[NormalSpace X]`, closed `s`, values in a set
  `t` with `TietzeExtension t`) (`Mathlib/Topology/TietzeExtension.lean`).
- `MeasureTheory.Measure.sum_apply` (for a measurable set), `MeasureTheory.Measure.ext`,
  `MeasureTheory.Measure.countable_meas_pos_of_disjoint_iUnion` (`SFinite μ`, measurable pairwise
  disjoint sets), `MeasurableSet.exists_isOpen_sdiff_lt` (`μ.OuterRegular`, `μ A ≠ ⊤`).
- `zorn_superset` (`Mathlib/Order/Zorn.lean`); `IsCompact.image`, `IsCompact.isClosed`
  (`[T2Space X]`), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
  `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`, `t2_separation`,
  `TopologicalSpace.exists_countable_basis` (`[SecondCountableTopology α]`).
- `Ordinal.limitRecOn`, `Ordinal.card_opow_le`, `Cardinal.lt_omega_iff_card_lt`
  (`x < ω_ o ↔ x.card < ℵ_ o`).

### From Tau Ceti

- `Perfect.mk_eq_continuum` (`TauCeti/Topology/MetricSpace/Perfect.lean`): in a `PolishSpace`, a
  nonempty perfect set has cardinality `𝔠`.

## References

- B. Álvarez-Samaniego and A. Merino, *Countable ordinal spaces and compact countable subsets of
  a metric space*, arXiv:1803.00400 (2018); Australian Journal of Mathematical Analysis and
  Applications 16 (2019), no. 2, article 12. Theorem 2.1 and Definition 1.2.
- S. Mazurkiewicz and W. Sierpiński, *Contribution à la topologie des ensembles dénombrables*,
  Fundamenta Mathematicae 1 (1920), 17–27, doi:10.4064/fm-1-1-17-27 (openly available on EuDML).
  Page 18: the finite nonempty derivative and the characteristic system, and the statement of
  the homeomorphism theorem.
- A. Pełczyński and Z. Semadeni, *Spaces of continuous functions (III) (Spaces C(Ω) for Ω
  without perfect subsets)*, Studia Mathematica 18 (1959), 211–222, doi:10.4064/sm-18-2-211-222
  (openly available on EuDML). Lemma 1 (p. 212) and the Main theorem (p. 214).
