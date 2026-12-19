# Roadmap: cardinal invariants of topological spaces

**Summary.** This roadmap proves the classical inequalities that bound the number of points of a
topological space by its local and global cardinal invariants. An invariant enters only as a
bound by a cardinal `κ`: "character at most `κ`" says that every point has a neighbourhood basis
with at most `κ` members, and likewise for pseudocharacter, Lindelöf number, hereditary Lindelöf
number, spread and cellularity. No hypothesis asks `κ` to be infinite unless a theorem needs it.
The headline theorems:

- Arhangel'skii's theorem: a Hausdorff space whose character and Lindelöf number are at most `κ`
  has at most `2 ^ κ` points. In particular a first-countable Lindelöf Hausdorff space, and so a
  first-countable compact Hausdorff space, has at most continuum many points.
- The Čech–Pospíšil theorem: if `κ` is infinite and every neighbourhood basis of every point of
  a nonempty compact Hausdorff space has at least `κ` members, the space has at least `2 ^ κ`
  points. Hence a compact Hausdorff space with fewer than continuum many points is scattered:
  every nonempty subset has a point isolated in it.
- The Hajnal–Juhász inequalities: a space with spread and pseudocharacter at most `κ` has at most
  `2 ^ κ` points, and so has a Hausdorff space with cellularity and character at most `κ`. A
  Hausdorff space with hereditary Lindelöf number at most `κ` has at most `2 ^ κ` points.
- In a compact Hausdorff space, a family `𝒩` such that every open set is a union of members of
  `𝒩` yields a basis with at most `#𝒩` members, so the weight is at most the number of points.

Layer 1 defines the six bounds and proves the counting estimates through a dense set `D` of a
Hausdorff space (at most `2 ^ 2 ^ #D` points, and at most `#D ^ λ` points when the character is
at most `λ`) and, for a regular space, a basis with at most `2 ^ #D` members. Layer 2 proves the
four bounds by `2 ^ κ` above and the first-countable Lindelöf corollary; the two Hajnal–Juhász
inequalities use the Erdős–Rado theorem `(2 ^ κ)⁺ → (κ⁺)²_κ` stated in the roadmap HanfNumbers.
Layer 3 treats compact Hausdorff spaces. Mathlib's cardinal arithmetic, filter bases and
separation axioms are the only other inputs.

## Conventions

- `X : Type u` is a topological space and `κ λ : Cardinal.{u}`; `#S` is the cardinality of `S`.
- The six bounds (1.1) are propositions about `X` and `κ`. A neighbourhood basis in
  `CharacterLE` may contain sets that are not open. The interiors of the members of a
  neighbourhood basis form a basis of open neighbourhoods with no more members, so the bound is
  the same as with open bases.
- `2 ^ κ` is cardinal exponentiation, `𝔠 = 2 ^ ℵ₀`, and `κ⁺` is the successor cardinal.
- At `κ = ℵ₀`, `CharacterLE`, `LindelofNumberLE` and `HereditaryLindelofNumberLE` describe the
  spaces of Mathlib's classes `FirstCountableTopology`, `LindelofSpace` and
  `HereditarilyLindelofSpace`; 2.5 is stated with the first two classes, and its route proves
  the two implications it needs.
- **Remark F (finite bases).** In a `T₁` space, a point `x` with a finite neighbourhood basis
  `B` is isolated. Proof: `V = ⋂ B` is a neighbourhood of `x`, being a finite intersection of
  neighbourhoods, and `V` lies in every neighbourhood of `x`, in particular in `X \ {y}` for
  each `y ≠ x`; so `V = {x}` and `{x}` is open. Consequently a `T₁` space with `CharacterLE X κ`
  for a finite `κ` is discrete. The same holds when every point is the intersection of finitely
  many open sets (`PseudoCharacterLE X κ` with `κ` finite): the intersection is open, and an
  empty family has intersection `X`, which then is the one point `x`.
- Juhász's tract adds `ω` to the density, cellularity, Lindelöf degree and spread, so its
  inequalities concern infinite bounds. The
  statements below allow finite `κ` where they remain true, and each route treats that case
  through Remark F.

## Layer 1: the bounds and counting through a dense set

### 1.1 Definitions

For `X` and `κ`:

- `CharacterLE X κ`: every `x` has a neighbourhood basis `B` (in the sense of
  `(𝓝 x).HasBasis`) with `#B ≤ κ`.
- `PseudoCharacterLE X κ`: every `x` is `⋂₀ 𝒰` for a family `𝒰` of open sets with `#𝒰 ≤ κ`.
- `LindelofNumberLE X κ`: every open cover has a subcover with at most `κ` members.
- `HereditaryLindelofNumberLE X κ`: every family `𝒰` of open sets has a subfamily `𝒱` with
  `#𝒱 ≤ κ` and `⋃₀ 𝒱 = ⋃₀ 𝒰`. This is the bound of the Lindelöf number of every subspace by
  `κ`, stated without subspaces.
- `SpreadLE X κ`: every `D ⊆ X` that is discrete in the subspace topology has `#D ≤ κ`.
- `CellularityLE X κ`: every family of pairwise disjoint nonempty open sets has at most `κ`
  members.

Juhász, *Cardinal functions in topology — ten years later*, Definitions 1.6–1.9, 1.14, 1.15
and 1.21 (Definitions 1.6–1.9 with the convention of adding `ω`).

### 1.2 Hausdorff spaces and their dense sets

`mk_le_two_pow_two_pow_of_dense`: if `X` is Hausdorff and `D` is dense, `#X ≤ 2 ^ 2 ^ #D`.

*Needs:* 1.1; Mathlib `t2_separation`, `Cardinal.mk_set`, `Cardinal.mk_le_of_injective`.

Juhász 2.4. Route: send `x` to the family of traces `{U ∩ D : U open, x ∈ U}`, a set of subsets
of `D`. For `x ≠ y` take disjoint open `U ∋ x`, `V ∋ y`. If the families agreed, `U ∩ D = W ∩ D`
for an open `W ∋ y`; then `W ∩ V` is a nonempty open set with `(W ∩ V) ∩ D ⊆ U ∩ V = ∅`,
against density. The map is injective into `Set (Set D)`, of cardinality `2 ^ 2 ^ #D`.

Check: Hausdorff cannot be dropped. The indiscrete topology on a set of 5 points has a dense
point, and `2 ^ 2 ^ 1 = 2 ^ 2 = 4 < 5`.

### 1.3 Density and character

`mk_le_pow_of_dense_of_characterLE`: if `X` is Hausdorff, `D` is dense and
`CharacterLE X λ`, then `#X ≤ #D ^ λ`.

*Needs:* 1.1; Remark F; Mathlib `Cardinal.mk_bounded_set_le`, `Cardinal.power_mul`,
`Cardinal.mk_le_of_injective`, `t2_separation`.

Juhász 2.5. Route. If `X` is empty there is nothing to prove; otherwise `λ ≥ 1`, because a
neighbourhood basis is nonempty (`univ ∈ 𝓝 x`). If `λ` is finite, `X` is discrete by Remark F,
so `D = X` and `#X = #D ≤ #D ^ λ`. If `D` is finite, it is closed (a `T₁` space) and dense, so
again `D = X`. Let now `λ` and `#D` be infinite. For each `x` fix a basis `𝒰ₓ` of open
neighbourhoods with `#𝒰ₓ ≤ λ`, for each nonempty open `G` a point `q(G) ∈ G ∩ D`, and put
`Nₓ = q '' 𝒰ₓ ⊆ D`. Every neighbourhood `W` of `x` and every `U ∈ 𝒰ₓ` contain some `V ∈ 𝒰ₓ`
with `V ⊆ U ∩ W`, and `q(V) ∈ W ∩ U ∩ Nₓ`; so `x ∈ closure (U ∩ Nₓ)`. For `y ≠ x` take disjoint
open `U' ∋ x`, `V' ∋ y` and `U ∈ 𝒰ₓ` with `U ⊆ U'`: then `closure (U ∩ Nₓ) ⊆ closure U'` misses
`V'`. Hence `{x} = ⋂ {closure (U ∩ Nₓ) : U ∈ 𝒰ₓ}`, and `x ↦ {U ∩ Nₓ : U ∈ 𝒰ₓ}` is injective.
Its values are families of at most `λ` subsets of `D` of size at most `λ`. There are at most
`#D ^ λ` such subsets (`mk_bounded_set_le`) and so at most `(#D ^ λ) ^ λ = #D ^ λ` such families.

Check: Hausdorff cannot be dropped. In the indiscrete topology on two points, one point is
dense, the character is at most `1`, and `1 ^ 1 = 1 < 2`.

### 1.4 A basis from a dense set

`exists_isTopologicalBasis_mk_le_two_pow_of_dense`: if `X` is regular and `D` is dense, `X` has
a topological basis with at most `2 ^ #D` members.

*Needs:* 1.1; Mathlib `closed_nhds_basis`, `Dense.open_subset_closure_inter`,
`TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds`, `Cardinal.mk_set`.

Juhász 2.7(b), attributed there to B. Efimov. Route: take `B = {interior (closure A) : A ⊆ D}`,
which has at most `#(Set D) = 2 ^ #D` members, all open. Given `x ∈ U` open, regularity gives an
open `V ∋ x` with `closure V ⊆ U`. Put `A = V ∩ D`. Density gives `V ⊆ closure A ⊆ closure V`,
so `x ∈ V ⊆ interior (closure A) ⊆ closure V ⊆ U`.

Checks:

- On every topology on at most four points (389 topologies, 23 of them regular, several not
  `T₁`) and every dense `D` of a regular one, the family `B` above is a basis with at most
  `2 ^ #D` members; exhaustive and exact.
- Regularity cannot be dropped. The cofinite topology on a set `X` with `#X = 2 ^ 𝔠` is `T₁`
  and has a countable dense set. Every nonempty open set is cofinite; if `B` is a basis then for
  `x ≠ y` some `X \ F ∈ B` contains `x` and misses `y`, so the finite sets `F` cover `X` and
  `#B ≥ #X > 2 ^ ℵ₀`.

### Examples

- `ℝ` is regular and `ℚ` is dense, so 1.4 gives a basis with at most `𝔠` members, and 1.2
  bounds `#ℝ` by `2 ^ 𝔠`; 1.3 with `λ = ℵ₀` gives the sharp bound `ℵ₀ ^ ℵ₀ = 𝔠`.
- A finite `T₁` space is discrete, so its only dense set is the whole space; Remark F applies.

### Dependencies

Mathlib only: `t2_separation`, `closed_nhds_basis`, `Dense.open_subset_closure_inter`,
`TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds`, `Cardinal.mk_set`,
`Cardinal.mk_bounded_set_le`, `Cardinal.power_mul`, `Cardinal.mk_le_of_injective`.

## Layer 2: bounds by `2 ^ κ`

### 2.1 Spread and pseudocharacter

`mk_le_two_pow_of_spreadLE_of_pseudoCharacterLE`: if `SpreadLE X κ` and
`PseudoCharacterLE X κ`, then `#X ≤ 2 ^ κ`.

(The second hypothesis makes `X` a `T₁` space: for `y ≠ x` some open set of the family at `x`
misses `y`.)

*Needs:* 1.1; Remark F; HanfNumbers 0.4 (`erdos_rado` at `n = 1`); Mathlib `Cardinal.cantor`,
`Cardinal.mk_le_of_injective`.

Juhász 2.15(a), from Hajnal and Juhász (1967). Route. If `κ` is finite, every point is open by
Remark F, so `X` is discrete, `X` itself is a discrete subset, and `#X ≤ κ < 2 ^ κ`. Let `κ` be
infinite and suppose `2 ^ κ < #X`. Choose `Y ⊆ X` with `#Y = (2 ^ κ)⁺`, a linear order on `Y`
and a type `K` with `#K = κ`. For each `p` the family at `p` is nonempty (otherwise `X = {p}`), so
it can be listed as `U_α(p)`, `α ∈ K`. Fix a well-order on `K`. For `p < q` in `Y` let `ξ` be the
least `α` with `q ∉ U_α(p)` and `η` the least `β` with `p ∉ U_β(q)`, and colour `{p, q}` by
`(ξ, η) ∈ K × K`, a set of `κ` colours. HanfNumbers `erdos_rado` gives `H ⊆ Y` with `#H ≥ κ⁺`
on which the colour is a constant `(ξ, η)`. For `p ∈ H` the open set `U_ξ(p) ∩ U_η(p)` contains
`p`, misses every later point of `H` (first coordinate) and every earlier one (second coordinate
of the pair `(q, p)`). So `H` is discrete with `#H > κ`, against `SpreadLE X κ`.

### 2.2 Cellularity and character

`mk_le_two_pow_of_cellularityLE_of_characterLE`: if `X` is Hausdorff, `CellularityLE X κ` and
`CharacterLE X κ`, then `#X ≤ 2 ^ κ`.

*Needs:* 1.1; Remark F; HanfNumbers 0.4 (`erdos_rado` at `n = 1`); Mathlib `t2_separation`,
`Cardinal.cantor`.

Juhász 2.15(b), from Hajnal and Juhász (1967). Route. If `κ` is finite, `X` is discrete by
Remark F, the singletons form a cellular family and `#X ≤ κ`. Let `κ` be infinite, suppose
`2 ^ κ < #X` and take `Y`, its order and `K` as in 2.1, and bases `U_α(p)`, `α ∈ K`, of
neighbourhoods (nonempty, since `univ ∈ 𝓝 p`). For `p < q` in `Y` choose `(α, β)` with
`U_α(p) ∩ U_β(q) = ∅` (disjoint open neighbourhoods contain basis members) and colour `{p, q}`
by `(α, β)`. Erdős–Rado gives a homogeneous `H` with `#H ≥ κ⁺` and colour `(α, β)`. The sets
`G_p = interior (U_α(p) ∩ U_β(p))`, `p ∈ H`, are open and contain `p`; for `p < q` in `H`,
`G_p ⊆ U_α(p)` and `G_q ⊆ U_β(q)` are disjoint. So `{G_p : p ∈ H}` is a cellular family with
more than `κ` members.

### 2.3 Hereditary Lindelöf number

`mk_le_two_pow_of_hereditaryLindelofNumberLE`: if `X` is Hausdorff and
`HereditaryLindelofNumberLE X κ`, then `#X ≤ 2 ^ κ`.

*Needs:* 2.1; Mathlib `t2_separation`.

Juhász 2.16 with 2.9(b) (there in terms of the height `h(X)`). (Proved here, from 2.1.) Route:
both hypotheses of 2.1 hold.

- `SpreadLE X κ`: let `D` be discrete and choose open `U_d` with `U_d ∩ D = {d}`. A subfamily
  `𝒱` of `{U_d}` with the same union and `#𝒱 ≤ κ` must contain every `U_d`, because `d` lies
  in some `U_e ∈ 𝒱` and then `e = d`. So `#D ≤ #𝒱 ≤ κ`.
- `PseudoCharacterLE X κ`: fix `x` and let `𝒲` be the family of the sets `X \ closure V`, `V`
  an open neighbourhood of `x`. Its union is `X \ {x}`: `x` lies in no member, and for `y ≠ x`
  disjoint open `V ∋ x`, `W ∋ y` give `y ∉ closure V`. Take `𝒱 ⊆ 𝒲` with `#𝒱 ≤ κ` and the same
  union, and for each member a `V` producing it. These `V` are at most `κ` open sets containing
  `x`, and a point `y ≠ x` lies in some `X \ closure V` of `𝒱`, so `y ∉ V`. Their intersection
  is `{x}` (for `𝒱 = ∅` the union is empty, so `X = {x}`).

Check: Hausdorff cannot be dropped. The indiscrete topology on three points satisfies
`HereditaryLindelofNumberLE X 1`, and `2 ^ 1 < 3`; the same space satisfies the other
hypotheses of 2.2 and 2.4 with `κ = 1`.

### 2.4 Arhangel'skii's theorem

`mk_le_two_pow_of_characterLE_of_lindelofNumberLE`: if `X` is Hausdorff, `CharacterLE X κ` and
`LindelofNumberLE X κ`, then `#X ≤ 2 ^ κ`.

*Needs:* 1.3; Remark F; Mathlib `Cardinal.isRegular_succ`, `Cardinal.mk_bounded_set_le`,
`Cardinal.power_self_eq`, `Cardinal.cantor`.

Juhász, Corollary of 2.27 (p. 31), first proved in Arhangel'skii (1969). (Proved here, by the
closure argument.) Route. If `κ` is finite, `X` is discrete by Remark F, and the cover by
singletons has a subcover with at most `κ` members, so `#X ≤ κ`. Let `κ` be infinite and fix for
each `x` a basis `𝒰ₓ` of open neighbourhoods with `#𝒰ₓ ≤ κ`.

1. If `#A ≤ 2 ^ κ` then `#closure A ≤ 2 ^ κ`. Each `y ∈ closure A` lies in `closure S` for an
   `S ⊆ A` with `#S ≤ κ` (one point of `A` in each member of `𝒰_y`). There are at most
   `(2 ^ κ) ^ κ = 2 ^ κ` such `S`, and 1.3 applied to the Hausdorff subspace `closure S`, in
   which `S` is dense and the character is at most `κ`, gives `#closure S ≤ #S ^ κ ≤ 2 ^ κ`.
2. Build closed sets `F_α`, `α < κ⁺`, increasing, with `#F_α ≤ 2 ^ κ`. Start from the closure
   of one point (or `∅` if `X` is empty); at limits take the closure of the union, which has at
   most `κ⁺ · 2 ^ κ = 2 ^ κ` points. At a successor, let `𝒲_α` be the union of the `𝒰ₓ`,
   `x ∈ F_α` (at most `2 ^ κ` sets). For each `𝒱 ⊆ 𝒲_α` with `#𝒱 ≤ κ` (at most `2 ^ κ` of
   them) and `⋃₀ 𝒱 ≠ X`, choose `p_𝒱 ∉ ⋃₀ 𝒱`; let `F_(α+1)` be the closure of `F_α` with all
   these points, by step 1 of size at most `2 ^ κ`.
3. `F = ⋃ F_α` has at most `κ⁺ · 2 ^ κ = 2 ^ κ` points and is closed: for `y ∈ closure F` each of
   the at most `κ` members of `𝒰_y` meets some `F_α`; `κ⁺` is regular, so all meet one `F_β`
   and `y ∈ closure F_β = F_β`.
4. `F = X`. Otherwise take `q ∉ F` and, for `x ∈ F`, a `U_x ∈ 𝒰ₓ` with `q ∉ U_x`. Applying
   `LindelofNumberLE X κ` to the open cover `{U_x} ∪ {X \ F}` and discarding `X \ F` gives at
   most `κ` sets `U_x` covering `F`. Each comes from a point of some `F_α`; by regularity all of
   them lie in one `𝒲_β`, so they form a `𝒱` as in step 2 with `q ∉ ⋃₀ 𝒱`. Then
   `p_𝒱 ∈ F_(β+1) ⊆ F ⊆ ⋃₀ 𝒱`, a contradiction.

### 2.5 First-countable Lindelöf spaces

`mk_le_continuum_of_lindelofSpace_of_firstCountable`: a first-countable Lindelöf Hausdorff space
has at most `𝔠` points.

*Needs:* 2.4; Mathlib `Filter.exists_antitone_basis`, `isLindelof_univ`,
`IsLindelof.elim_countable_subcover`, `Cardinal.two_power_aleph0`.

Arhangel'skii (1969), as quoted in Juhász p. 31. (Proved here, from 2.4.) Route:
`Filter.exists_antitone_basis` gives at each point a basis indexed by `ℕ`, whose range has at
most `ℵ₀` members, so `CharacterLE X ℵ₀`; `IsLindelof.elim_countable_subcover` applied to an
open cover indexed by itself gives `LindelofNumberLE X ℵ₀`; then 2.4 and `2 ^ ℵ₀ = 𝔠`.

Check: Hausdorff cannot be dropped. The indiscrete topology on `Set ℝ` is first countable and
compact and has `2 ^ 𝔠 > 𝔠` points.

### Examples

- A compact first-countable Hausdorff space has at most `𝔠` points (2.5); with 3.1 at `κ = ℵ₀`,
  one that is nonempty and has no isolated point has exactly `𝔠` points.
- The Sorgenfrey line is Hausdorff, first countable and separable, so its cellularity is
  countable and 2.2 bounds it by `𝔠` points.

### Dependencies

1.3; HanfNumbers 0.4; Mathlib `t2_separation`, `Filter.exists_antitone_basis`,
`isLindelof_univ`, `IsLindelof.elim_countable_subcover`, `Cardinal.isRegular_succ`,
`Cardinal.mk_bounded_set_le`, `Cardinal.power_self_eq`, `Cardinal.cantor`,
`Cardinal.two_power_aleph0`, `Cardinal.mk_le_of_injective`.

## Layer 3: compact Hausdorff spaces

### 3.1 The Čech–Pospíšil theorem

`two_pow_le_mk_of_forall_hasBasis`: let `X` be nonempty, compact and Hausdorff, and `κ ≥ ℵ₀`.
If every neighbourhood basis of every point has at least `κ` members, then `2 ^ κ ≤ #X`.

*Needs:* Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
`IsClosed.isCompact`, `t2_separation`, `exists_continuous_zero_one_of_isClosed`,
`Cardinal.mk_le_of_injective`.

Juhász 3.16, from Čech and Pospíšil (1938). Route (Juhász's proof). Compact Hausdorff spaces are
regular and normal.

- `κ = ℵ₀`. No point is isolated (an isolated `x` has the basis `{{x}}`). Build nonempty open
  sets `U_e` for finite binary words `e`: `U_∅ = X`; a nonempty open `U_e` has two distinct
  points, and regularity gives nonempty open `U_(e0)`, `U_(e1)` with disjoint closures inside
  `U_e`. For `s : ℕ → Bool` the set `F_s = ⋂ₙ closure U_(s|n)` is nonempty by compactness, and
  `F_s ∩ F_t = ∅` for `s ≠ t`. A point chosen in each `F_s` gives an injection, so `𝔠 ≤ #X`.
- `κ > ℵ₀`. For a closed `F` let `χ(F)` be the least size of a family `𝒱` of open sets
  containing `F` such that every open `U ⊇ F` contains a member of `𝒱`. A family as above for `{p}`
  is a neighbourhood basis of `p` (and the interiors of the members of any neighbourhood basis
  of `p` form such a family), so the hypothesis gives `χ({p}) ≥ κ`; hence a nonempty closed `F` with
  `χ(F) < κ` has two points. Two facts
  about closed sets of the compact Hausdorff, hence normal, space `X`:
  (a) If `F = ⋂_{i ∈ I} F_i` with `F_i` closed and families `𝒱_i` as above, the finite
  intersections of members of `⋃ 𝒱_i` form such a family for `F`, so `χ(F) ≤ ℵ₀ + Σ χ(F_i)`.
  Indeed, by normality every `x ∉ F_i` lies outside `closure V` for some `V ∈ 𝒱_i`, so `F` is
  the intersection of the closures of all these `V`; for open `W ⊇ F` the compact set `X \ W`
  is covered by finitely many complements of such closures, and the intersection of the
  corresponding `V` lies in `W`.
  (b) Distinct `p, q` lie in disjoint closed sets `P = f⁻¹[0, 1/3]`, `Q = f⁻¹[2/3, 1]` for an
  Urysohn function `f` with `f p = 0`, `f q = 1`. Each is an intersection of countably many open
  sets `Oₙ`; normality gives open `Vₙ` with `P ⊆ Vₙ ⊆ closure Vₙ ⊆ Oₙ`, and the argument of (a)
  shows that the finite intersections of the `Vₙ` form such a family, so `χ(P), χ(Q) ≤ ℵ₀`.
  By recursion on the length `α < κ` of `s : α → Bool` build nonempty closed `F_s`, decreasing
  along extensions, with `χ(F_s) ≤ #α + ℵ₀ < κ`: `F_∅ = X`; given `F_s`, take two of its points,
  `P` and `Q` as in (b), and put `F_(s0) = F_s ∩ P`, `F_(s1) = F_s ∩ Q` (disjoint, nonempty, and
  `χ ≤ χ(F_s) + ℵ₀` by (a)); at a limit length put `F_s = ⋂_(β<α) F_(s|β)`, nonempty by
  compactness, with `χ(F_s) ≤ #α · (#α + ℵ₀) + ℵ₀ = #α + ℵ₀` by (a). For `t : κ → Bool` the set
  `⋂_(α<κ) F_(t|α)` is nonempty by compactness; for `t ≠ t'`, first different at `α`, the sets
  lie in `F_(t|(α+1))` and `F_(t'|(α+1))`, which are disjoint. A point chosen in each gives an
  injection of `κ → Bool` into `X`.

Checks:

- `κ ≥ ℵ₀` cannot be dropped: in the one-point space the only neighbourhood basis is `{X}`, so
  the hypothesis holds for `κ = 1`, and `2 ^ 1 > 1`.
- Nonemptiness cannot be dropped: for the empty space the hypothesis is vacuous.
- Hausdorff cannot be dropped: in the cofinite topology on `ℕ` (compact, `T₁`) every
  neighbourhood basis is infinite, since finitely many cofinite sets around `x` contain a common
  point `y ≠ x` and none lies in `X \ {y}`; yet `#ℕ < 2 ^ ℵ₀`.
- Compactness cannot be dropped: `ℚ` is Hausdorff without isolated points, so every
  neighbourhood basis is infinite by Remark F, and `#ℚ < 2 ^ ℵ₀`.

### 3.2 Compact spaces with fewer than continuum many points

`exists_isolated_of_mk_lt_continuum`: if `X` is compact and Hausdorff and `#X < 𝔠`, every
nonempty `A ⊆ X` has a point `x ∈ A` and an open `U` with `U ∩ A = {x}`.

*Needs:* 3.1; Remark F; Mathlib `IsClosed.isCompact`, `Cardinal.two_power_aleph0`.

(Proved here, from 3.1.) Route: suppose no point of `A` is isolated in `A`, and let
`K = closure A`, a nonempty compact Hausdorff subspace. No point `y` of `K` is isolated in `K`:
an open `U` with `U ∩ K = {y}` meets `A`, so `U ∩ A = {y}` and `y ∈ A` would be isolated in `A`.
By Remark F every neighbourhood basis in `K` is infinite, and 3.1 with `κ = ℵ₀` gives
`𝔠 ≤ #K ≤ #X`, a contradiction.

Checks: Hausdorff cannot be dropped (the cofinite topology on `ℕ`, with `A = ℕ`: nonempty open
sets are infinite), nor compactness (`ℚ` with `A = ℚ`).

### 3.3 Weight and networks of compact spaces

`exists_isTopologicalBasis_mk_le_of_network`: if `X` is compact and Hausdorff and `𝒩` is a
family of subsets such that for every open `U` and `x ∈ U` some `N ∈ 𝒩` has `x ∈ N ⊆ U`, then
`X` has a topological basis with at most `#𝒩` members.

*Needs:* Mathlib `t2_separation`, `IsCompact.elim_finite_subcover`, `IsClosed.isCompact`,
`Cardinal.mk_finset_of_infinite`, `TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds`.

Juhász 2.8(b) with the proof of 3.11(b). (Proved here.) Route.

- `𝒩` finite. Then `X` is finite: for `x ≠ y` some `N ∈ 𝒩` contains `x` and not `y` (`T₁`), so
  `x ↦ {N ∈ 𝒩 : x ∈ N}` is injective. A finite `T₁` space is discrete; each `{x}` is open, so
  `{x} ∈ 𝒩`, and the singletons form a basis inside `𝒩`.
- `𝒩` infinite. Let `M` be the set of pairs `(N₁, N₂)` in `𝒩` that lie in disjoint open sets,
  and choose such sets `G₁(m) ⊇ N₁`, `G₂(m) ⊇ N₂` for each `m`; `#M ≤ #𝒩`. For `x ≠ y` take
  disjoint open `U ∋ x`, `V ∋ y` and `N₁, N₂` with `x ∈ N₁ ⊆ U`, `y ∈ N₂ ⊆ V`: then
  `m = (N₁, N₂) ∈ M`, `x ∈ G₁(m)` and `y ∉ closure G₁(m)`, as `G₂(m)` is an open neighbourhood
  of `y` disjoint from `G₁(m)`. The basis is the family of the open sets
  `X \ ⋃_{m ∈ s} closure G₁(m)` for finite `s ⊆ M`, of size at most `#Finset M ≤ #𝒩`. Given
  `x ∈ U` open, the compact set `X \ U` is covered by the `G₁(m)` with `x ∉ closure G₁(m)`; a
  finite subcover `s` gives `x ∈ X \ ⋃_{m ∈ s} closure G₁(m) ⊆ U`.

Checks:

- Compactness cannot be dropped. Let `p` be a free ultrafilter on `ℕ` and give `ℕ ∪ {p}` the
  topology in which the points of `ℕ` are open and the neighbourhoods of `p` are the sets
  `{p} ∪ A`, `A ∈ p`. It is Hausdorff and countable, so the singletons are a countable family as
  in 3.3, but `p` has no countable neighbourhood basis: given `A₁, A₂, …` in `p`, choose one
  after another pairwise distinct `bₙ, cₙ ∈ A₁ ∩ … ∩ Aₙ` (sets of a free ultrafilter are
  infinite) and put `B = {bₙ}`; then `cₙ ∈ Aₙ \ B` and `bₙ ∈ Aₙ ∩ B`, so neither `B` nor `ℕ \ B`
  contains an `Aₙ`, yet one of them is in `p`.
- Hausdorff cannot be dropped. Let `Y ⊆ ℕ → Bool` have `#Y = ℵ₁` (`ℵ₁ ≤ 𝔠`) with the cofinite
  topology, compact and `T₁`. The traces on `Y` of the cylinders `{z : z extends w}`, `w` a
  finite word, are countably many: for `x ∈ Y \ F`, `F` finite, a long prefix `w` of `x` differs
  from the prefixes of all points of `F`. A basis needs at least `ℵ₁` members, by the argument
  of the second Check of 1.4.

### Examples

- The singletons satisfy the hypothesis of 3.3, so a compact Hausdorff space has a basis with
  at most `#X` members.
- With 2.5, a compact first-countable Hausdorff space has a basis with at most `𝔠` members.

### Dependencies

3.1 for 3.2; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
`exists_continuous_zero_one_of_isClosed`,
`IsCompact.elim_finite_subcover`, `IsClosed.isCompact`, `t2_separation`,
`Cardinal.mk_finset_of_infinite`, `TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds`,
`Cardinal.two_power_aleph0`, `Cardinal.mk_le_of_injective`.

## Scope and ownership

Owned here: the six bounds of 1.1 and the eleven theorems of Layers 1–3.

Already in the libraries, and not targets:

- Mathlib proves Jones's lemma (`IsClosed.mk_lt_continuum`: in a separable normal space a
  closed discrete set has fewer than `𝔠` points) and that a completely regular space with fewer
  than `𝔠` points is zero-dimensional
  (`CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum`); 3.2 is a different
  consequence of the same hypothesis for compact spaces.
- Mathlib's `Perfect.exists_nat_bool_injection` and Tau Ceti's `Perfect.continuum_le_mk` give
  `𝔠` points in a nonempty perfect set of a complete metric space; 3.1 at `κ = ℵ₀` is the compact
  Hausdorff counterpart. Tau Ceti's `TauCeti.mk_le_continuum_of_secondCountableTopology` bounds
  a second-countable `T₀` space by `𝔠`.
- The Erdős–Rado theorem is stated in the roadmap HanfNumbers (Layer 0, 0.4); 2.1 and 2.2 use it.

Not treated here: the Hewitt–Marczewski–Pondiczery theorem, inequalities involving tightness,
`π`-weight or the number of regular open sets, and the open problems on Lindelöf spaces with
`G_δ` points.

**Prior formalization.** Three public Lean developments contain related material; none proves
a theorem of this roadmap, and the definitions here are stated in this roadmap's own shape.

- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Google DeepMind,
  Apache-2.0; read at commit 77fb06a). The file
  `FormalConjecturesForMathlib/Topology/CardinalInvariants.lean` defines networks
  (its `IsNetwork`), the density and the network weight as cardinals with `ℵ₀`
  added, with basic lemmas (attainment, discrete spaces, subspaces). Its `IsNetwork` is the
  hypothesis of 3.3, which is written out in the statement here. Files in
  `FormalConjectures/Paper/` state, with `sorry`, open problems of Arhangel'skii's 2013 list
  (Lindelöf spaces with `G_δ` points, weakly first-countable spaces, monolithic spaces).
- [pibase-lean](https://github.com/felixpernegger/pibase-lean) (Felix Pernegger, Apache-2.0;
  read at commit 1e10da4). `PiBaseLean/AdditionalDefs/Cardinal.lean` defines the spread and the
  extent; the π-Base theorems formalized there include countable spread implying countable
  extent and elementary comparisons with `𝔠`, but none of the inequalities above.
- [Math-Formalization](https://github.com/Arthur742Ramos/Math-Formalization) (Arthur Ramos,
  Apache-2.0; read at commit 713ee0f; the three folders below contain no `sorry`).
  `topology/compact-countable-network` proves that a
  compact Hausdorff space with a countable network is second countable and metrizable
  (`secondCountable_iff_hasCountableNetwork`), the case `#𝒩 ≤ ℵ₀` of 3.3;
  `topology/hewitt-marczewski-pondiczery` proves that a product of at most `𝔠` separable spaces
  is separable; `topology/product-countable-chain-condition` treats the countable chain
  condition of products.

An implementer may reuse the network lemmas of the last two for 3.3.

## Exact supplier contracts

### From Mathlib

- `Cardinal.mk_set` (`Mathlib/SetTheory/Cardinal/Order.lean`): `#(Set α) = 2 ^ #α`.
- `Cardinal.mk_le_of_injective`: an injection gives `#α ≤ #β`.
- `Cardinal.mk_bounded_set_le` (`Mathlib/SetTheory/Cardinal/Arithmetic.lean`):
  `#{t : Set α // #t ≤ c} ≤ max #α ℵ₀ ^ c`.
- `Cardinal.mk_finset_of_infinite`: `#(Finset α) = #α` for infinite `α`.
- `Cardinal.power_mul`: `a ^ (b * c) = (a ^ b) ^ c`.
- `Cardinal.power_self_eq`: `c ^ c = 2 ^ c` for `ℵ₀ ≤ c`.
- `Cardinal.cantor`: `a < 2 ^ a`.
- `Cardinal.isRegular_succ`: `(Order.succ c).IsRegular` for `ℵ₀ ≤ c`.
- `Cardinal.two_power_aleph0`: `2 ^ ℵ₀ = 𝔠`.
- `t2_separation` (`Mathlib/Topology/Separation/Hausdorff.lean`): disjoint open neighbourhoods
  of distinct points in a `T2Space`.
- `closed_nhds_basis` (`Mathlib/Topology/Separation/Regular.lean`): in a `RegularSpace`, closed
  neighbourhoods form a basis of `𝓝 x`.
- `Dense.open_subset_closure_inter`: for `s` dense and `t` open, `t ⊆ closure (t ∩ s)`.
- `TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds` (`Mathlib/Topology/Bases.lean`): open
  sets refining every neighbourhood form a basis.
- `Filter.exists_antitone_basis`: an antitone basis of a countably generated filter.
- `isLindelof_univ`, `IsLindelof.elim_countable_subcover`
  (`Mathlib/Topology/Compactness/Lindelof.lean`): countable subcovers in a `LindelofSpace`.
- `IsCompact.elim_finite_subcover`, `IsClosed.isCompact`,
  `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`
  (`Mathlib/Topology/Compactness/Compact.lean`): finite subcovers, closed subsets of a compact
  space, and Cantor's intersection theorem for directed families.
- `exists_continuous_zero_one_of_isClosed` (`Mathlib/Topology/UrysohnsLemma.lean`): Urysohn's
  lemma in a `NormalSpace`.

### From Tau Ceti

Nothing is used. `TauCeti.mk_le_continuum_of_secondCountableTopology`
(`TauCeti/Topology/Bases.lean`) and `Perfect.continuum_le_mk`
(`TauCeti/Topology/MetricSpace/Perfect.lean`) are related results named in Scope.

### From TauCetiRoadmap.HanfNumbers

- `TauCetiRoadmap.HanfNumbers.erdos_rado` (0.4): for `ℵ₀ ≤ κ` and `n : ℕ`,
  `PartitionRel (Order.succ (iteratedTwoPow κ n)) (Order.succ κ) (n + 1) κ`; at `n = 1` every
  colouring with at most `κ` colours of the increasing pairs of a linear order of cardinality
  `(2 ^ κ)⁺` has a homogeneous set of cardinality at least `κ⁺`. `PartitionRel` and
  `iteratedTwoPow` are defined in its 0.1 and 0.4.

## References

- I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123,
  Mathematisch Centrum, Amsterdam, second printing 1983; open at
  <https://ir.cwi.nl/pub/12982>. Definitions 1.6–1.9, 1.14, 1.15, 1.21; results 2.4, 2.5,
  2.7(b), 2.8(b), 2.9(b), 2.15, 2.16, the Corollary of 2.27 (p. 31), 3.11(b), 3.16; notes to
  Chapters 2 and 3 (p. 153).
- A. V. Arhangel'skii, On the cardinality of bicompacta satisfying the first axiom of
  countability, Soviet Math. Dokl. 10 (1969) 951–955 (cited from Juhász).
- E. Čech and B. Pospíšil, Sur les espaces compacts, Publ. Fac. Sci. Univ. Masaryk 258 (1938)
  1–14 (cited from Juhász).
- A. Hajnal and I. Juhász, Discrete subspaces of topological spaces, Indag. Math. 29 (1967)
  343–356 (cited from Juhász).
