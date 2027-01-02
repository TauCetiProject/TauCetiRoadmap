# Roadmap: the Garden of Eden theorem for cellular automata

**Summary.** A cellular automaton over a group `G` with finite alphabet `A` is a map of the
configuration space `A^G` to itself (or to `B^G`) whose value at a cell `g` is a fixed local rule
applied to the configuration read on the finite window `gS`. Such a map is pre-injective if two
configurations that differ at finitely many cells and have the same image are equal; a
configuration outside its image is a Garden of Eden. This roadmap proves the Garden of Eden theorem
of Moore and Myhill over amenable groups, with the counting tools it rests on and the examples
showing that amenability is needed. The headline theorems are these.

- **Curtis–Hedlund–Lyndon over any group.** For a finite alphabet `A` and any alphabet `B`, both
  discrete, a map `A^G → B^G` is a cellular automaton exactly when it is continuous for the product
  topologies and commutes with the shifts.
- **Moore and Myhill.** Over a group with Følner sets, a cellular automaton `A^G → A^G`
  with finite alphabet is surjective exactly when it is pre-injective; and it is pre-injective
  exactly when it is injective on the configurations that differ at finitely many cells from one
  fixed configuration, whichever configuration is fixed.
- **Balance.** Over the same groups, a cellular automaton with memory set `S` is surjective exactly
  when every pattern on a finite set `Ω` has the same number `|A|^(|ΩS| − |Ω|)` of preimage
  patterns on `ΩS`.
- **Failure without amenability.** If two elements of `G` generate a free subgroup of rank two,
  there are a surjective cellular automaton on `{0, 1}^G` that is not pre-injective and a
  pre-injective cellular automaton on `(ℤ/2 × ℤ/2)^G` that is not surjective.

The amenable case runs through the pattern entropy of a set of configurations along a right
Følner sequence, the `limsup` of `log |X_(F_n)| / |F_n|`: a cellular automaton does not increase
it, a nonempty set missing a pattern on every tile of a tiling has entropy below `log |A|`, and a
cellular automaton is surjective exactly when its image has entropy `log |A|`.

The roadmap builds on Mathlib's shift `mulShift` on configurations and on Tau Ceti's Følner
theory of amenable groups (from the AmenableGroups roadmap); the shifts of finite type, their
entropy and their equilibrium states belong to ClassicalErgodicTheory and are not treated.

Layer 1 defines cellular automata and pre-injectivity and proves the Curtis–Hedlund–Lyndon
theorem. Layer 2 builds the pattern entropy. Layer 3 proves the theorems of Moore and Myhill and
their two strengthenings. Layer 4 gives the counterexamples over groups with free subgroups.

## Conventions

- `G` is a group (`[Group G]`), `A` and `B` alphabets; a configuration is `x : G → A`, with the
  product topology of the discrete topology on `A` where topology enters. The shift is Mathlib's
  `mulShift g x`, the configuration `h ↦ x (g * h)`.
- `IsCellularAutomaton τ` means: there are a finite `S : Finset G` (a memory set) and
  `μ : (S → A) → B` (a local rule) with `τ x g = μ (s ↦ x (g * s))` for all `x` and `g`. The
  window of the cell `g` is `gS`, and `τ (mulShift h x) = mulShift h (τ x)` follows from the
  formula.
- `IsPreInjective τ` means: if `{g | x g ≠ y g}` is finite and `τ x = τ y` then `x = y`.
- `IsRightFoelnerSeq F` for `F : ℕ → Finset G` means: each `F n` is nonempty and
  `|{h ∈ F n : h * g ∉ F n}| / |F n| → 0` for every `g`. Tau Ceti's `TauCeti.HasFoelnerSets G`
  is the left notion, with `|g F ∆ F| / |F|`; the inverse sets of a left Følner sequence form a
  right Følner sequence. ClassicalErgodicTheory (Conventions, "Følner conventions") asks for this
  conversion by inversion; the check of the orientation Layer 2 needs is that
  `{h ∈ F⁻¹ : h * g ∉ F⁻¹}` is the inverse of `F \ g F`.
- For `X : Set (G → A)` and a finite `F`, `X_F` is the set of restrictions to `F` of the elements
  of `X`, as functions `F → A` (Mathlib's `SymbolicDynamics.FullShift.LanguageOn X F` is the same
  set encoded as patterns with a default value, under `[Inhabited A]`). `patternEntropy F X` is the
  `limsup` in `ℝ` of `log |X_(F n)| / |F n|` with Mathlib's
  `Real.log`, so `log 0 = 0`; for finite `A` the sequence lies in `[0, log |A|]`, so the `limsup`
  is the usual one.
- `IsTiling E T` for `E : Finset G` and `T : Set G` means: the sets `t E`, `t ∈ T`, are pairwise
  disjoint, and for some finite `E'` the sets `t E'`, `t ∈ T`, cover `G`.
- Products of finite sets are pointwise: `Ω * S = {ω * s}` and `F S⁻¹ = {f * s⁻¹}`.
- Elementary cellular automata (Examples and Checks) are over `ℤ`, written multiplicatively as
  `Multiplicative ℤ`, with memory set `{−1, 0, 1}` and Wolfram's numbering: rule `n` sends
  `(x(i−1), x(i), x(i+1)) = (l, c, r)` to bit `4l + 2c + r` of `n`. Rule 90 is `l + r` mod 2,
  rule 150 is `l + c + r` mod 2, rule 102 is `c + r` mod 2, rule 232 is the majority vote.

## Layer 1: Cellular automata over a group

### 1.1 The Curtis–Hedlund–Lyndon theorem

Define `IsCellularAutomaton` and `IsPreInjective` (Conventions). For `[Finite A]`, a discrete
topology on `A` and on `B`, and any `τ : (G → A) → (G → B)` (`isCellularAutomaton_iff`):

`IsCellularAutomaton τ ↔ Continuous τ ∧ ∀ g x, τ (mulShift g x) = mulShift g (τ x)`.

Route: CeccheriniCoornaert2018, Theorem 3.8, whose proof is written for countable `G` and finite
`B` and uses neither. The statement is proved in PaperLib for any monoid (Prior formalization). Forward: the formula gives `τ (mulShift h x) g = μ (s ↦ x (h * g * s)) =
τ x (h * g)`; each coordinate `x ↦ τ x g` depends only on the finitely many coordinates in `gS`,
so it is locally constant into the discrete `B`, and `τ` is continuous by `continuous_pi`.
Backward: `φ x = τ x 1` is continuous into a discrete space, so every `x` has a finite `Ω_x` such
that `φ` is constant on the configurations agreeing with `x` on `Ω_x`; these cylinders are open
and cover the compact space `A^G` (Tychonoff, `Pi.compactSpace`), so finitely many cover it; let
`S` be the union of their `Ω_x` together with `1`. Two configurations agreeing on `S` have the
same `φ`. If `A` is empty, `S → A` is empty and any `μ` works; otherwise every pattern on `S`
extends to a configuration and `μ p = φ x` for any extension `x` of `p` is well defined. Then
`τ x g = mulShift g (τ x) 1 = τ (mulShift g x) 1 = μ (s ↦ x (g * s))`.

**Checks.**

- Equivariance cannot be dropped: over `ℤ` the map sending `x` to the constant configuration with
  value `x(0)` is continuous, and `x` with `x(0) = 0`, `x(1) = 1` gives `τ (mulShift 1 x)` equal
  to the constant `1` and `mulShift 1 (τ x)` equal to the constant `0`.
- Finiteness of `A` cannot be dropped: over `ℤ` with `A = ℕ`, `τ x i = x (i + x(i))` commutes with
  the shifts and is continuous (near `x`, the coordinate `i` depends only on the coordinates `i`
  and `i + x(i)`), but no finite `S` is a memory set: for `m ≥ 1` outside `S`, the configurations
  with `x(0) = m` and `x(m) = 1`, respectively `x(m) = 0`, and `0` elsewhere agree on `S` and have
  values `1` and `0` at `0`.

*Needs:* Mathlib `mulShift`, `continuous_pi`, `isOpen_pi_iff` (the open sets of the product
contain cylinders), `Pi.compactSpace`, `IsCompact.elim_finite_subcover`.
Source: CeccheriniCoornaert2018, Definition 3.1 and Theorem 3.8.

### Examples

- The inverse of a bijective cellular automaton `A^G → B^G` with `A` and `B` finite is a
  cellular automaton (CeccheriniCoornaert2018, Proposition 3.11): by 1.1 the map is a continuous
  bijection from the compact space `A^G` to the Hausdorff space `B^G`, hence a homeomorphism
  (`Continuous.homeoOfEquivCompactToT2`), and the inverse of an equivariant bijection is
  equivariant; 1.1 applies to the inverse.
- The formal-conjectures project (Prior formalization, below) shifts by `x ↦ (h ↦ x (g⁻¹ * h))`,
  which is `mulShift g⁻¹`; so by 1.1, for a finite discrete alphabet, its continuous equivariant
  self-maps of `A^G` are exactly the cellular automata of this roadmap.

### Dependencies

Mathlib only.

## Layer 2: Pattern entropy along a right Følner sequence

Define `IsRightFoelnerSeq`, `patternEntropy` and `IsTiling` (Conventions).

### 2.1 Cellular automata do not increase pattern entropy

For `[Finite A]`, any alphabet `B`, a cellular automaton `τ : (G → A) → (G → B)`, a right Følner
sequence `F` and any `X : Set (G → A)` (`patternEntropy_image_le`):
`patternEntropy F (τ '' X) ≤ patternEntropy F X`.

Route: CeccheriniCoornaert2018, Proposition 5.10 with Lemma 5.11 (stated there for countable `G`
and finite `B`; neither is used). Take a memory set `S ∋ 1`. The restriction of `τ x` to `F` is
determined by the restriction of `x` to `F S`, so `|(τ X)_F| ≤ |X_(FS)| ≤ |X_F| · |A|^|FS \ F|`
(both sides are `0` when `X` is empty). Since `F S \ F` is contained in the union over `s ∈ S` of
`{f * s : f ∈ F, f * s ∉ F}`, `|F_n S \ F_n| / |F_n| → 0` by `IsRightFoelnerSeq`. Divide the
logarithms by `|F_n|` and take `limsup`; both sequences are bounded (by `|S| log |A|` and
`log |A|`).

**Checks.** The golden mean set `X ⊆ {0, 1}^ℤ` of configurations without two consecutive `1`s has
`|X_({0,…,n})| = 2, 3, 5, 8, 13, …` for `n = 0, 1, 2, …` (the Fibonacci recursion: an admissible
word is a shorter admissible word followed by `0` or by `01`), so along `F_n = {0, …, n}`, a right
Følner sequence of `Multiplicative ℤ`, its pattern
entropy is `log ((1 + √5)/2)` (CeccheriniCoornaert2018, Example 5.6).

*Needs:* the definitions of 1.1. Source: as in the route.

### 2.2 The entropy gap

For `[Finite A]`, a right Følner sequence `F`, a nonempty `X : Set (G → A)`, a finite `E`, an
`E`-tiling `T`, and for every `t ∈ T` a pattern `p : E → A` such that every `x ∈ X` has
`x (t * e) ≠ p e` for some `e ∈ E` (`patternEntropy_lt_log_card`):
`patternEntropy F X < log |A|`.

Route: CeccheriniCoornaert2018, Lemma 5.15 and Proposition 5.16. As `X` is nonempty and `T`
covers `G`, `E` is nonempty and `|A| ≥ 2` (some `x ∈ X` differs from `p` somewhere). Lemma 5.15:
with `T_n = {t ∈ T : t E ⊆ F_n}` there are `α > 0` and `n₀` with `|T_n| ≥ α |F_n|` for `n ≥ n₀`.
Proof: enlarge `E'` to contain `E` and let `T_n⁺ = {t ∈ T : t E' ∩ F_n ≠ ∅}`; the `t E'`,
`t ∈ T_n⁺`, cover `F_n`, so `|T_n⁺| ≥ |F_n| / |E'|`. A `t ∈ T_n⁺ \ T_n` has `t g ∈ F_n` for some
`g ∈ E'` and `t h ∉ F_n` for some `h ∈ E`, so `T_n⁺ \ T_n` lies in the union over `g ∈ E'`,
`h ∈ E` of `F_n g⁻¹ \ F_n h⁻¹`, a set of the size of `F_n \ F_n h⁻¹ g =
{f ∈ F_n : f (g⁻¹ h) ∉ F_n}`; by `IsRightFoelnerSeq` at `g⁻¹ h`,
`|T_n⁺ \ T_n| / |F_n| → 0`, and `α = 1/(2|E'|)` works for large `n`. Then `X_(F_n)` embeds in
`A^(F_n \ ⋃ t E) × ∏_(t ∈ T_n) X_(t E)` with
`1 ≤ |X_(t E)| ≤ |A|^|E| − 1`, so `log |X_(F_n)| ≤ |F_n| log |A| − c |T_n|` with
`c = − log (1 − |A|^(−|E|)) > 0`, and the `limsup` is at most `log |A| − c α`.

**Checks.**

- Nonemptiness of `X` cannot be dropped: for `|A| = 1`, `X = ∅`, `E = {1}` and `T = G` every
  other hypothesis holds and `patternEntropy F ∅ = 0 = log 1`.
- The golden mean set of 2.1 misses the pattern `11` on every tile `{2k, 2k + 1}` of the tiling
  `T = 2ℤ`, `E = {0, 1}`, and indeed `log ((1 + √5)/2) < log 2`.

*Needs:* 2.1's definitions. Source: as in the route.

### 2.3 Surjectivity and full entropy

For `[Finite A]`, a cellular automaton `τ : (G → A) → (G → A)` and a right Følner sequence `F`
(`surjective_iff_patternEntropy_range`):
`Function.Surjective τ ↔ patternEntropy F (Set.range τ) = log |A|`.

Route: CeccheriniCoornaert2018, Corollary 5.17 and Theorem 5.18, (a) ⇔ (b). If `τ` is
surjective, `|(A^G)_(F_n)| = |A|^|F_n|` and every term of the sequence is `log |A|` (for empty
`A` both sides are `0`). Conversely, if `τ` is not surjective then `A` is nonempty and the image
is nonempty; it is compact, hence closed (1.1 and `IsCompact.image`), so some cylinder around a
point outside it misses it: there are a finite `E` and `p : E → A` with no `τ x` extending `p`.
The image is shift-invariant (1.1), so for every `t` the pattern `e ↦ p e` at the cells `t * e`
is missed as well. An `E`-tiling exists by Zorn's lemma (CeccheriniCoornaert2018, §5.3: a maximal
`T` with the `t E` pairwise disjoint has the `t E E⁻¹` covering `G`), and 2.2 gives entropy
`< log |A|`.

**Checks.** Rule 232 is not surjective: the word `01001` has no preimage word of length 7
(CeccheriniCoornaert2018, Example 3.12), so the pattern entropy of its image along
`{0, …, n}` is below `log 2`.

*Needs:* 1.1, 2.2; Mathlib `Pi.compactSpace`, `IsCompact.image`, `IsCompact.isClosed`,
`isOpen_pi_iff`, `zorn_subset`. Source: as in the route.

### Examples

- For finite `A` and `B` with `|A| < |B|`, no surjective cellular automaton `A^G → B^G` exists
  when `G` has a right Følner sequence: for nonempty `A`, 2.1 with `X = A^G` gives
  `log |B| ≤ log |A|`, against `1 ≤ |A| < |B|` (CeccheriniCoornaert2018, Corollary 5.12; the full
  shift `B^G` has entropy `log |B|` as in the route of 2.3); for empty `A` the domain is empty and
  the codomain is not.

### Dependencies

1.1; Mathlib `Real.log`, `limsup`, `Set.ncard`, `IsCompact.image`.

## Layer 3: The Garden of Eden theorem over amenable groups

In this layer `G` is any group with `TauCeti.HasFoelnerSets G`; no countability is assumed. Each
route first reduces to the subgroup generated by a memory set, which is countable; the survey
states the Garden of Eden theorem for possibly uncountable amenable groups and reduces it to
finitely generated groups by restriction and induction (CeccheriniCoornaert2018, §9.1, p. 41).

**Reduction.** Let `τ x g = μ (s ↦ x (g * s))` with `S : Finset G` and
`μ : (S → A) → A` (for a `τ` given by `IsCellularAutomaton τ`, choose one such pair), and let
`H = Subgroup.closure (S : Set G)`.

- `H` is countable: `FreeGroup.closure_eq_range` writes `H` as the range of
  `FreeGroup.lift Subtype.val` on `FreeGroup ↥(S : Set G)`, which is countable (Mathlib's instance
  `instCountableFreeGroup`, as `↥(S : Set G)` is finite); `Set.countable_range` and
  `MonoidHom.coe_range` conclude.
- `TauCeti.HasFoelnerSets H`: give `G` the discrete topology `⊥`; instance search makes it a
  topological group. `TauCeti.amenable_iff_hasFoelnerSets` turns `HasFoelnerSets G` into
  `Amenable G`, `TauCeti.Amenable.subgroup H` gives `Amenable H` for the subspace topology
  (discrete, and a topological group, both by instance search), and
  `amenable_iff_hasFoelnerSets` on `H` gives `HasFoelnerSets H`, a statement that involves no
  topology.
- Product structure: choose a set `R` of representatives of the left cosets `r H` with `1 ∈ R`, so
  every `g` is `r * h` for unique `r ∈ R` and `h ∈ H`. For `x : G → A` put `x_r h = x (r * h)`; then
  `x ↦ (x_r)_(r ∈ R)` is a bijection `(G → A) ≃ (R → H → A)`. Let `τ_H` be the cellular automaton
  on `H → A` with memory set `S`, read in `H`, and local rule `μ`. Since `S ⊆ H`, the window
  `r h S` lies in `r H`, and `(τ x)_r h = μ (s ↦ x (r * h * s)) = τ_H x_r h`: `(τ x)_r = τ_H x_r`.

From the product structure:

- (a) `τ` is surjective iff `τ_H` is. If `τ_H` is, a preimage of `y` is assembled from preimages
  `x_r` of the `y_r`. If `τ` is and `z : H → A` is given, then `A` is nonempty (as `H` is); a
  preimage `x` of any `y` with `y_1 = z` has `τ_H x_1 = z`.
- (b) `τ` is pre-injective iff `τ_H` is. If `τ_H` is and `x`, `y` differ on a finite `D` with
  `τ x = τ y`, each `x_r`, `y_r` differ on the finite `{h | r * h ∈ D}` and have the same image, so
  `x_r = y_r` for all `r` and `x = y`. If `τ` is and `z`, `w` differ at finitely many cells with
  `τ_H z = τ_H w`, the configurations with `x_1 = z`, `y_1 = w` and `x_r = y_r = z` for `r ≠ 1`
  differ at finitely many cells and have the same image, so `x = y` and `z = w`.
- (c) If `τ` is injective on `{x | {g | x g ≠ c g}.Finite}`, then `τ_H` is injective on the
  corresponding class of `c_1`: for `z`, `w` in it with `τ_H z = τ_H w`, the configurations with
  `x_1 = z`, `y_1 = w` and `x_r = y_r = c_r` for `r ≠ 1` lie in the class of `c` and have the same
  image, so `z = w`.
- (d) The balance identity of 3.4 holds for all finite `Ω ⊆ G` iff it holds for all finite
  `Ω ⊆ H` (computed in `H`). For finite `Ω ⊆ G` let `Ω_r = {h ∈ H | r * h ∈ Ω}`, nonempty for
  finitely many `r`. `Ω` is the disjoint union of the `r Ω_r`, and as `S ⊆ H`, `Ω * S` is the
  disjoint union of the `r (Ω_r * S) ⊆ r H`; so `|Ω| = ∑_r |Ω_r|` and `|Ω * S| = ∑_r |Ω_r * S|`.
  The value of `patternMap S μ Ω q` at `r * h` reads `q` only on `r (Ω_r * S)`, so the patterns
  mapped to `p` are the families of patterns on the `Ω_r * S` mapped to `p_r = (h ↦ p (r * h))`,
  and `c(Ω, p) = ∏_r c_H(Ω_r, p_r)`. Multiplying the identities for the `(Ω_r, p_r)` gives the one
  for `(Ω, p)`, the exponents adding; conversely a finite `Ω ⊆ H` is its own `Ω_1`, with `Ω * S`
  the same set in `H` and in `G`.

Each route below runs over `H`, which is countable with Følner sets: by
`TauCeti.hasFoelnerSets_iff_exists_seq` it has a left Følner sequence, and the inverse sets form a
right Følner sequence `F` (Conventions), to which Layer 2 applies. Where a route takes a memory set
`S ∋ 1`, it uses `S ∪ {1} ⊆ H`, which defines the same `τ_H`.

**Check.** In the symmetric group `S₃`, with `S = {σ}` or `S = {1, σ}` for a 3-cycle `σ` and for a
transposition `σ`, so that `H` is a proper subgroup, the identities `c(Ω, p) = ∏_r c_H(Ω_r, p_r)`
and `|Ω * S| = ∑_r |Ω_r * S|` hold for every `Ω ⊆ S₃` and every `p`, for all local rules with
`|A| = 2`, all with `|A| = 3` and `|S| = 1`, and `40` with `|A| = 3` and `|S| = 2` for each such
`S`; for each of these rules, balance over `S₃` holds iff balance over `H` holds iff `τ` is
bijective.

*Needs:* Mathlib `FreeGroup.closure_eq_range`, `instCountableFreeGroup`, `Set.countable_range`,
`MonoidHom.coe_range`; Tau Ceti `TauCeti.Amenable.subgroup`, `TauCeti.amenable_iff_hasFoelnerSets`.
Source: CeccheriniCoornaert2018, §9.1, p. 41.

### 3.1 Moore's theorem

For `[Finite A]` and a cellular automaton `τ : (G → A) → (G → A)`
(`isPreInjective_of_surjective`): if `τ` is surjective then `IsPreInjective τ`.

Route: by the Reduction, (a) and (b), it suffices to treat `τ_H` over `H`; write `G`, `τ` for `H`,
`τ_H`. (The statement, without the Reduction, is proved in trureturing; Prior formalization.)
CeccheriniCoornaert2018, Proposition 3.18 and Theorem 5.18, (b) ⇒ (c). Take a memory set
`S ∋ 1`. If `τ` is not pre-injective, Proposition 3.18 gives a finite `Ω` and distinct mutually
erasable patterns `p₁ ≠ p₂` on `Ω`: whenever `y₁` and `y₂` agree off `Ω` and restrict to `p₁` and
`p₂` on `Ω`, `τ y₁ = τ y₂` (from a pair `x₁ ≠ x₂` agreeing off a finite `Δ` with `τ x₁ = τ x₂`,
take `Ω = Δ S⁻¹ S` and `pᵢ` the restriction of `xᵢ`: a window `g S` meeting `Δ` lies in `Ω`, where
`yᵢ` agrees with `xᵢ`, and a window missing `Δ` sees `y₁` and `y₂` agree). Let `E = Ω S⁻¹ S ⊇ Ω`,
`T` an `E`-tiling, and `Z` the configurations that
restrict to the translate of `p₁` on no `t Ω`, `t ∈ T`. `Z` is nonempty (put `p₂` on every `t Ω`)
and misses a pattern on every `t E`, so `patternEntropy F (τ '' Z) ≤ patternEntropy F Z < log |A|`
by 2.1 and 2.2. Replacing `p₁` by `p₂` on every `t Ω` where `x` shows `p₁` does not change
`τ x` (the windows `g S` meeting `t Ω` lie in `t E`, and the `t E` are disjoint), so
`τ '' Z = Set.range τ`, contradicting 2.3.

*Needs:* 2.1, 2.2, 2.3, the Reduction; Tau Ceti `hasFoelnerSets_iff_exists_seq`.
Source: as in the route.

### 3.2 Myhill's theorem

For `[Finite A]` and a cellular automaton `τ : (G → A) → (G → A)`
(`surjective_of_isPreInjective`): if `IsPreInjective τ` then `τ` is surjective.

Route: by the Reduction, (a) and (b), it suffices to treat `τ_H` over `H`; write `G`, `τ` for `H`,
`τ_H`. (The statement, without the Reduction, is proved in trureturing; Prior formalization.)
CeccheriniCoornaert2018, Theorem 5.18, (c) ⇒ (b) ⇒ (a). Take a memory set `S ∋ 1` and
suppose `τ` is not surjective; let `X = Set.range τ`. By 2.3, `patternEntropy F X < log |A|`. As
`X_(F S⁻¹)` embeds in `X_F × A^(F S⁻¹ \ F)` and `|F_n S⁻¹ \ F_n| / |F_n| → 0`, there is `n₀`
with `|X_(F_(n₀) S⁻¹)| < |A|^|F_(n₀)|`. Fix `a₀ ∈ A` and let `Z` be the configurations equal to
`a₀` off `F_(n₀)`, so `|Z| = |A|^|F_(n₀)|`. Two elements of `Z` agree on every window `g S` with
`g ∉ F_(n₀) S⁻¹`, so their images agree there and `|τ '' Z| ≤ |X_(F_(n₀) S⁻¹)| < |Z|`. Two
distinct elements of `Z` with the same image differ at finitely many cells, so `τ` is not
pre-injective.

*Needs:* 2.3, the Reduction; Tau Ceti `hasFoelnerSets_iff_exists_seq`. Source: as in the route.

### 3.3 One asymptotic class suffices

For `[Finite A]`, a cellular automaton `τ : (G → A) → (G → A)` and any `c : G → A`
(`isPreInjective_iff_injOn`):
`IsPreInjective τ ↔ Set.InjOn τ {x | {g | x g ≠ c g}.Finite}`.

Route (proved here; Kari2026, lecture 5, pages 3–4, states it for `G = ℤ^d`). Forward: two
configurations that each differ from `c` at finitely many cells differ from each other at finitely
many cells. Backward: by the Reduction, (c) and (b), it suffices to show that `τ_H` is
pre-injective when it is injective on the class of `c_1`; write `G`, `τ`, `c` for `H`, `τ_H`,
`c_1`. If `τ` is not pre-injective it is not surjective by 3.1, so 2.3 and the estimate of 3.2
give `n₀` with `|X_(F_(n₀) S⁻¹)| < |A|^|F_(n₀)|`. Run the count of 3.2 with `Z_c`, the
configurations equal to `c` off `F_(n₀)`, in place of `Z`: again `|Z_c| = |A|^|F_(n₀)|` and
`|τ '' Z_c| < |Z_c|`, and two distinct elements of `Z_c` with the same image lie in the class of
`c`.

**Checks.** Rule 102 is pre-injective (CeccheriniCoornaert2018, Example 3.15: two configurations
agreeing far to the left with the same image agree, by induction from the left), but the two
constant configurations both map to the constant `0`, so injectivity on one class does not give
injectivity.

*Needs:* 2.3, 3.1, the count in the route of 3.2, the Reduction; Tau Ceti
`hasFoelnerSets_iff_exists_seq`.
Source: as in the route.

### 3.4 The balance property

Define `patternMap S μ Ω q = (ω ↦ μ (s ↦ q (ω * s)))` for `q : (Ω * S) → A`. For `[DecidableEq G]`,
`[Finite A]`, `S : Finset G`, `μ : (S → A) → A` and `τ` with `τ x g = μ (s ↦ x (g * s))`
(`surjective_iff_balanced`): `τ` is surjective exactly when for every finite `Ω` and every
`p : Ω → A`

`|{q : (Ω * S) → A // patternMap S μ Ω q = p}| · |A|^|Ω| = |A|^|Ω * S|`.

Route (proved here; Kari2026, lecture 4, page 10, states the surjective-to-balanced direction for
`G = ℤ^d`; Bartholdi2010, Theorem 1.2, (1) ⇒ (3), states for amenable groups that a cellular
automaton without Garden of Eden preserves the Bernoulli measure, which is the forward direction:
the preimage of the cylinder of `p` is the union of the cylinders of the `c(p)` patterns on
`Ω * S` mapped to `p`). The forward direction is proved in trureturing on `ℤ` for windows of
consecutive cells and intervals `Ω` (Prior formalization). By the Reduction, (a) and (d), it suffices to treat `τ_H` over `H`; write
`G`, `τ` for `H`, `τ_H`. Write `c(p)` for the count. Backward: the identity gives `c(p) ≥ 1`
when `A` is nonempty, so every pattern on every finite `Ω` is a pattern of the image; the image
is closed (route of 2.3), so `τ` is surjective; empty `A` is trivial. Forward: if `|A| ≤ 1` every
count is `1` or the quantifier is empty. If `S` is empty, `τ` is constant, so surjectivity forces
`|A| ≤ 1`. If `Ω` is empty both sides are `1`. Otherwise `|Ω * S| ≥ |Ω|`, and
`∑_p c(p) = |A|^|Ω * S|`; let `N = |A|^(|Ω * S| − |Ω|)`. Suppose `c(p₀) < N`. Let
`E = Ω ∪ Ω * S`, `T` an `E`-tiling and `T_n = {t ∈ T : t E ⊆ F_n}`, with `|T_n| ≥ α |F_n|` for
`n ≥ n₀` (route of 2.2). Let `Y_n` be the patterns on `F_n` that read `p₀` on every `t Ω`,
`t ∈ T_n`, so `|Y_n| = |A|^(|F_n| − |T_n| |Ω|)`, and `P_n` the patterns on `F_n S` whose image
on `F_n` lies in `Y_n`. Each `q ∈ P_n` reads on each `t Ω S` one of `c(p₀)` patterns, so
`|P_n| ≤ c(p₀)^|T_n| · |A|^(|F_n S| − |T_n| |Ω S|)`, and by surjectivity `|Y_n| ≤ |P_n|`. Hence
`|A|^(−|F_n S \ F_n|) ≤ (c(p₀)/N)^|T_n| ≤ (1 − 1/N)^(α |F_n|)`; dividing the logarithms by
`|F_n|` and letting `n → ∞` gives `0 ≤ α log (1 − 1/N) < 0` (when `N = 1`, `c(p₀) = 0` and the
middle term is already `0`, below the positive left side). So every `c(p) ≥ N`, and the sum
forces `c(p) = N` for all `p`.

**Checks.**

- Over `ℤ` with memory `{−1, 0, 1}` and `Ω` an interval of length `n`, balance says every word of
  length `n` has exactly `4` preimage words of length `n + 2`. This holds for rules 90, 150 and
  102 for every `n`: the first two letters of a preimage word are free, and each later letter is
  determined by them and the word. Rule 110 fails at `n = 1` (`3` preimages of `0`, `5` of `1`).
- Balance on single cells is not enough (Kari2026, lecture 4, page 15): rule 232 gives each
  letter `4` preimages, but the word `00` has `6` preimage words of length 4.

*Needs:* 1.1, 2.2 (its tiling estimate), 2.3 (closedness of the image), the Reduction; Tau Ceti
`hasFoelnerSets_iff_exists_seq`. Source: as in the route.

### Examples

- Over `ℤ`, rule 110 has the shortest orphan `01010` (no preimage of length 7, and no word of
  length at most 4 is an orphan), and the words `00110100` and `00101100`, which agree on their
  first two and last two letters, have the same image `111110`: they are mutually erasable
  (Kari2026, lecture 5, pages 5 and 12). Rule 110 is thus neither surjective nor pre-injective,
  as 3.1 and 3.2 require of each other.
- Rule 232 maps `00000` and `00100`, which agree on their first two and last two letters, to
  `000`, so it is not pre-injective (CeccheriniCoornaert2018, Example 3.17), and it has the orphan
  `01001`, so it is not surjective.
- An injective cellular automaton is pre-injective, so by 3.2 every injective cellular automaton
  `A^G → A^G` over a group with Følner sets is surjective: with the second Example of
  Layer 1, such groups are surjunctive in the sense of formal-conjectures' `IsSurjunctive`.
- `ℤ^d` written as `Multiplicative (Fin d → ℤ)`, with its product topology, which is discrete, is
  amenable
  (`TauCeti.Amenable.of_commGroup`), hence has Følner sets (`TauCeti.amenable_iff_hasFoelnerSets`):
  3.1 and 3.2 contain the theorems of Moore and Myhill for `ℤ^d`
  (CeccheriniCoornaert2018, Theorem 4.1).

### Dependencies

Layer 2; Mathlib `FreeGroup.closure_eq_range`, `instCountableFreeGroup`, `Set.countable_range`,
`MonoidHom.coe_range`; Tau Ceti `HasFoelnerSets`, `hasFoelnerSets_iff_exists_seq`,
`Amenable.subgroup`, `amenable_iff_hasFoelnerSets`.

## Layer 4: Groups containing a free subgroup

In this layer `a b : G` satisfy `Function.Injective (FreeGroup.lift ![a, b])`: they generate a
free subgroup `H` of rank two. Write `ℓ` for the word length on `H` in `a, b` (Mathlib's
`FreeGroup.norm`, the length of `FreeGroup.toWord`, carried to `H` by the injective
`FreeGroup.lift ![a, b]`). If the reduced word of `h ≠ 1` ends in the letter `u`, then
`ℓ (h u⁻¹) = ℓ h − 1` and `ℓ (h s) = ℓ h + 1` for the three other `s ∈ {a, a⁻¹, b, b⁻¹}`; and
at `h = 1` all four `s` have `ℓ s = 1`. So every `h ≠ 1` has the unique predecessor `h⁻ = h u⁻¹`.
The source states Examples 6.1 and 6.2 for countable `G`; the arguments below do not use
countability, and no countability is assumed.

### 4.1 Moore's theorem fails

`majorityCA a b` on `G → Fin 2`: the value at `g` is `0` if
`x g + x (g * a) + x (g * a⁻¹) + x (g * b) + x (g * b⁻¹) ≤ 2` and `1` otherwise
(`majorityCA_surjective_not_isPreInjective`): it is a cellular automaton, surjective, and not
pre-injective.

Route: CeccheriniCoornaert2018, Example 6.1. Memory set `{1, a, a⁻¹, b, b⁻¹}`. The zero
configuration and the one with a single `1` at the identity have the same image `0`. For
surjectivity, given `y` choose representatives `R` of the left cosets `r H`; set `x r = 0` and,
for `h ≠ 1` in `H`, `x (r h) = y (r h⁻)` with `h⁻` the predecessor of `h` (`ℓ h⁻ = ℓ h − 1`,
`h = h⁻ s`). The four neighbours `r h s` of `r h` are distinct; at least three of them have
predecessor `h` and value `y (r h)`, so the sum is `≥ 3` when `y (r h) = 1` and `≤ 2` when
`y (r h) = 0`.

**Checks.** In the free group on `a, b`, with the ball `B₁` of radius one (5 elements): for each
of the 32 configurations `y` on `B₁` the construction above, on the ball of radius two, gives
`τ x = y` on `B₁`.

*Needs:* Mathlib `FreeGroup.lift`, `FreeGroup.norm`, `FreeGroup.toWord`. Source: as in the route.

### 4.2 Myhill's theorem fails

`kleinCA a b` on `G → ZMod 2 × ZMod 2`:
`τ x g = ((x (g * a)).1 + (x (g * a⁻¹)).1 + (x (g * b)).2 + (x (g * b⁻¹)).2, 0)`
(`kleinCA_isPreInjective_not_surjective`): it is a cellular automaton, pre-injective, and not
surjective.

Route: CeccheriniCoornaert2018, Example 6.2, with `p (α, β) = (α, 0)` and `q (α, β) = (β, 0)`.
The image lies in the configurations with second coordinates `0`. `τ` is additive, so it is
pre-injective once no nonzero finitely supported `x` has `τ x = 0`. Take such `x`, a coset
`r H` meeting its support, and `g = r h` in the support with `ℓ h` maximal. If `(x g).1 ≠ 0`,
pick `s ∈ {a, a⁻¹}` with `ℓ (h s) = ℓ h + 1`; all neighbours of `g s` other than `g` have length
`ℓ h + 2` and value `0`, so `τ x (g s) = ((x g).1, 0) ≠ 0`. Otherwise `(x g).2 ≠ 0` and the same
with `s ∈ {b, b⁻¹}` gives `τ x (g s) = ((x g).2, 0) ≠ 0`.

**Checks.** In the free group, every one of the `4^5 − 1 = 1023` nonzero configurations supported
in `B₁` has nonzero image, and so has every nonzero configuration supported in the ball of radius
two with values in `{(0, 0), (1, 0)}` or in `{(0, 0), (0, 1)}`.

*Needs:* Mathlib `FreeGroup.lift`, `FreeGroup.norm`, `FreeGroup.toWord`. Source: as in the route.

### Examples

- `G = FreeGroup (Fin 2)` with `a = FreeGroup.of 0`, `b = FreeGroup.of 1` satisfies the
  hypothesis (`FreeGroup.lift ![a, b]` is the identity), so its majority automaton is surjective
  and not pre-injective, in contrast with 3.1.

### Dependencies

Layer 1.

## Scope and ownership

Already in the libraries, and used: Mathlib's shift `mulShift`
(`Mathlib/Dynamics/SymbolicDynamics/Basic.lean`, which also has cylinders, subshifts and the
languages `LanguageOn`), compactness of products, `FreeGroup` and its reduced words; Tau
Ceti's Følner sets of discrete groups and the Følner theorem (`TauCeti.HasFoelnerSets`,
`TauCeti.hasFoelnerSets_iff_exists_seq`, `TauCeti.amenable_iff_hasFoelnerSets`), from the
AmenableGroups roadmap.

Left to other roadmaps: ClassicalErgodicTheory owns the subshifts of finite type (§8.4, with
expansiveness, mixing, specification and equilibrium states), their entropy as the logarithm
of a spectral radius (§5.2, item 4) and the topological entropy and pressure of amenable group
actions by open covers (§5.6). The pattern entropy of Layer 2 is a counting quantity for
arbitrary sets of configurations, needed for sets that are not shift-invariant; it is not
compared with §5.6 here.
DimerModelsAndLozengeTilings §4.4 has its own subshifts on group sets. Not treated: cellular
automata on subshifts (Fiorenzi's theorem for strongly irreducible subshifts of finite type),
sofic shifts, shift equivalence, zeta functions, the characterisation of amenability by the
Moore property and by the preservation of the Bernoulli measure (Bartholdi2010, Theorem 1.2) or
by the Myhill property (Bartholdi and Kielak), and Gottschalk's surjunctivity
question beyond the amenable case.

**Prior formalization.** The Garden of Eden theorem of 3.1 and 3.2 is proved for groups with
Følner sets in trureturing, and the Curtis–Hedlund–Lyndon theorem of 1.1 for any group in PaperLib.
Two more developments prove the Curtis–Hedlund–Lyndon theorem for `G = ℤ`, one states Gottschalk's
question, one proves that rule 30 is pre-injective, and three treat other automata on `ℤ` or on a
finite group. None has the reduction to the subgroup generated by a memory set, the pattern
entropy of Layer 2 as a statement, the strengthening 3.3, the balance property 3.4 over any group
other than `ℤ`, or the free-group examples of Layer 4; these are new here.

- trureturing (the-omega-institute/trureturing, Apache-2.0):
  `D5/S1/Dynamics/Symbolic/AmenableGardenOfEden.lean`, `garden_of_eden`: for a group `G`, a finite
  alphabet, a memory set `S : Finset G` and a local rule, the map `x ↦ (g ↦ φ (s ↦ x (g * s)))`
  is surjective iff it is pre-injective, under the hypothesis
  `NeBot (maxFoelner Gᵐᵒᵖ Measure.count)`: Mathlib's Følner filter for right multiplication on `G`
  with the counting measure is nontrivial, that is, `G` has right Følner sets (stated with
  Mathlib's `maxFoelner` rather than `TauCeti.HasFoelnerSets`); no countability is assumed. This is
  3.1 and 3.2. Its proof counts patterns along the Følner filter directly and does not state the
  entropy inequalities of 2.1–2.3. The same repository proves the theorem on `ℤ^d`
  (`LatticeGardenOfEden.lean`) and on `ℤ` (`GardenOfEden.lean`), and on `ℤ` the balance of 3.4
  for interval windows (`SurjectiveWordBalance.lean`, `surjective_word_balance`: every word has
  exactly `|A|^(k+1)` preimage words for a window of `k + 2` cells). These files and the files
  they import contain no `sorry`.
- PaperLib (google-deepmind/formal-papers, Apache-2.0):
  `PaperLib/Dynamics/SymbolicDynamics/SlidingBlock.lean`,
  `continuous_and_mulShift_comm_iff_exists_mulSlidingBlockCode`: for a monoid `G`, a finite
  discrete `A` and a discrete `B`, a map `A^G → B^G` is continuous and commutes with `mulShift`
  iff it is a sliding block code `x ↦ (g ↦ f (u ↦ x (g * u)))` with a finite window. This is 1.1.
- atlas-lean (facebookresearch/atlas-lean): `MathlibExt/Dynamics/CurtisHedlundLyndon.lean`,
  `curtis_hedlund_lyndon_general` and `curtis_hedlund_lyndon`: the Curtis–Hedlund–Lyndon theorem
  for configurations on `ℤ`. The same two theorems are in math-proof/lemma
  (`Lemma/Set/CurtisHedlundLyndon.lean`, commit eb705e14d), which credits atlas-lean.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0, commit
  32b7067): `FormalConjectures/Wikipedia/SurjunctiveGroup.lean` defines `IsSurjunctive` and proves
  that finite groups are surjunctive; Gottschalk's question and its negative answer are stated
  with `sorry`.
- [Rule30PrizeKit](https://github.com/WolframInstitute/Rule30PrizeKit) of the Wolfram Institute
  (no licence file, commit f97a45e4e): `equivalents/Rule30Equivalents/Preimages.lean` proves that
  rule 30 on `ℤ → Bool` is injective on configurations that agree far to the right, hence
  pre-injective (`eq_of_evol_one_eq_of_right`), and that every configuration has at most three
  preimages (`card_le_three`); the file contains no `sorry`. Its
  `lean/Ruliology/CellularAutomata/Rule30MooreMyhillRings.lean` proves Moore's direction (3.1) on `ℤ`
  for binary automata of any radius, in the form that a mutually erasable pair gives a word with
  no preimage.
- lean-elementary-cellular-automata by M. Palamarchuk
  (https://github.com/lividgreen/lean-elementary-cellular-automata, Apache-2.0, commit
  ed42d96): `ECA/Surjectivity.lean` decides which of the 256 elementary rules are injective on
  `ℤ` and proves 226 of them not surjective by orphan words.
- [ca-surjectivity](https://github.com/jkingsbery/ca-surjectivity) by J. Kingsbery (no licence,
  commit 126227d) defines local rules on `ℤ` and proves that the global map commutes with the
  shift.
- The supplement to E. Alcalá-Arroyo, A. Castillo-Ramírez, H. Ma and W. Zhang, *Generation by
  lazy and invertible cellular automata over the Klein four-group*
  (https://github.com/the-omega-institute/klein-four-lazy-ca-supplement, MIT, commit fae47ad),
  proves a membership criterion for the monoid generated by the invertible and the lazy cellular
  automata over the Klein four-group, and its cardinality.

Nothing here is taken from any of these.

## Exact supplier contracts

### From Mathlib

- `SymbolicDynamics.FullShift.mulShift` (`Mathlib/Dynamics/SymbolicDynamics/Basic.lean`):
  `[Monoid G]`, `mulShift g x h = x (g * h)`.
- `Pi.compactSpace` (`Mathlib/Topology/Compactness/Compact.lean`): a product of compact spaces is
  compact.
- `IsCompact.image` (`Mathlib/Topology/Compactness/Compact.lean`): continuous images of compact
  sets are compact.
- `Continuous.homeoOfEquivCompactToT2` (`Mathlib/Topology/Homeomorph/Lemmas.lean`): a continuous
  bijection from a compact space to a Hausdorff space is a homeomorphism.
- `FreeGroup.lift` (`Mathlib/GroupTheory/FreeGroup/Basic.lean`): `(α → β) ≃ (FreeGroup α →* β)`
  for `[Group β]`.
- `FreeGroup.closure_eq_range` (`Mathlib/GroupTheory/FreeGroup/Basic.lean`): `[Group β]`,
  `Subgroup.closure s = (FreeGroup.lift Subtype.val).range` for `s : Set β`.
- `instCountableFreeGroup` (Mathlib instance): `Countable (FreeGroup α)` for `[Countable α]`.
- `Set.countable_range`: `[Countable ι]`, `(Set.range f).Countable`; `MonoidHom.coe_range`:
  `(f.range : Set N) = Set.range f`.

### From Tau Ceti

- `TauCeti.HasFoelnerSets` (`TauCeti/GroupTheory/Amenable/Foelner.lean`): `[Group G]`, the
  maximal Følner filter of `G` acting on itself with counting measure is nontrivial.
- `TauCeti.hasFoelnerSets_iff_exists_seq` (`TauCeti/GroupTheory/Amenable/Sequence.lean`):
  `[Group G] [DecidableEq G] [Countable G]`, `HasFoelnerSets G` iff there are nonempty
  `F : ℕ → Finset G` with `|g • F n ∆ F n| / |F n| → 0` for every `g`.
- `TauCeti.amenable_iff_hasFoelnerSets` (`TauCeti/GroupTheory/Amenable/DiscreteFoelner.lean`):
  `[Group G] [TopologicalSpace G] [IsTopologicalGroup G] [DiscreteTopology G]`,
  `Amenable G ↔ HasFoelnerSets G`.
- `TauCeti.Amenable.subgroup` (`TauCeti/GroupTheory/Amenable/Subgroup.lean`): instance,
  `[Group G] [TopologicalSpace G] [DiscreteTopology G] [Amenable G] (K : Subgroup G)`,
  `Amenable K`.
- `TauCeti.Amenable.of_commGroup` (`TauCeti/GroupTheory/Amenable/Abelian.lean`): a commutative
  topological group is amenable.

## References

- [CeccheriniCoornaert2018] T. Ceccherini-Silberstein and M. Coornaert, *The Garden of Eden
  theorem: old and new*, arXiv:1707.08898v3 (2018), https://arxiv.org/abs/1707.08898 (Definition
  3.1, Theorem 3.8, Propositions 3.11, 3.18, Examples 3.12, 3.15, 3.17, Theorem 4.1, §5.3, Example
  5.6, Propositions 5.10, 5.16, Lemmas 5.11, 5.15, Corollaries 5.12, 5.17, Theorem 5.18, Examples
  6.1, 6.2, §9.1).
- [Kari2026] J. Kari, *Cellular automata*, lecture slides, University of Turku: lecture 4
  (balance), https://users.utu.fi/jkari/wp-content/uploads/sites/1251/2026/01/lecture4.pdf, and
  lecture 5 (Garden of Eden theorem),
  https://users.utu.fi/jkari/wp-content/uploads/sites/1251/2026/01/lecture5.pdf; page numbers are
  those of the PDF files.
- [Bartholdi2010] L. Bartholdi, *Gardens of Eden and amenability on cellular automata*, J. Eur.
  Math. Soc. 12 (2010), 241–248, https://doi.org/10.4171/JEMS/196 (Theorem 1.2).
