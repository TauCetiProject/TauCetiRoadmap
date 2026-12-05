# Roadmap: rings of continuous functions

**Summary.** For a topological space `X`, let `C(X)` be the ring of all continuous real functions
on `X`, bounded or not. This roadmap develops the part of the Gillman–Jerison theory that reads
the topology of a non-compact space off the ideals of `C(X)`. Its objects are zero sets
`Z(f) = {f = 0}`, z-filters and z-ultrafilters (families of zero sets), fixed and real maximal
ideals, pseudocompact spaces (every continuous real function bounded), realcompact spaces (every
real maximal ideal fixed) and P-spaces (every zero set open). The Stone–Čech compactification `βX`
is Mathlib's, for an arbitrary space.

Headline theorems:

- **Maximal ideals and βX.** For every topological space `X`, the maximal ideals of `C(X)` are
  exactly the sets `M^p = {f : p lies in the closure of Z(f) in βX}`, `p ∈ βX`; distinct points
  give distinct ideals, and `p ↦ M^p` is a homeomorphism from `βX` onto the maximal spectrum of
  `C(X)` with its hull–kernel topology (2.1–2.2). Every prime ideal lies in exactly one maximal
  ideal (1.2).
- **Compactness and its relatives.** A completely regular space is compact iff every maximal ideal
  is fixed (3.1); any space is pseudocompact iff every maximal ideal is real (3.2); a maximal ideal
  is real iff its zero sets are closed under countable intersections (3.3); hence every Lindelöf
  space is realcompact (3.4), while the countable ordinals `[0, ω₁)` are pseudocompact, not
  compact and not realcompact (3.5).
- **P-spaces.** For any space, every zero set is open iff `C(X)` is von Neumann regular iff every
  prime ideal of `C(X)` is maximal (4.1).
- **C(X) determines a realcompact space.** If `X` and `Y` are realcompact Tychonoff spaces,
  every ring isomorphism `C(X) ≅ C(Y)` is composition with a homeomorphism `Y ≅ X` (5.1).

The roadmap builds on Mathlib's Stone–Čech compactification, its maximal spectrum and its ideals
of `C(X)` for compact Hausdorff `X`. Next to the Banach–Stone theorem of BanachSpaceTheory
(isometries of `C(K)` for compact `K`), 5.1 is a theorem about ring isomorphisms and realcompact
spaces; neither is used for the other. Layer 1 sets up zero sets and the correspondence between
maximal ideals and z-ultrafilters; Layer 2 identifies the maximal ideals with `βX`; Layer 3
treats fixed and real ideals; Layer 4 P-spaces; Layer 5 the isomorphism theorem.

## Conventions

- `X`, `Y` are topological spaces; no separation axiom is assumed unless a theorem says so.
  `C(X)` is `C(X, ℝ)` with pointwise operations. `ι : X → βX` is Mathlib's `stoneCechUnit` into
  `StoneCech X`; it has dense range for every `X`, and `βX` is compact Hausdorff.
- `Z(f) = f⁻¹{0}` (`zeroSet`); a zero set is a set of this form (`IsZeroSet`). The cozero set of
  `f` is the complement of `Z(f)`. For an ideal `I`, `Z[I] = {Z(f) : f ∈ I}` (`zImage`).
- A z-filter (`IsZFilter`) is a family of zero sets that contains `X`, does not contain `∅`, is
  closed under finite intersections and contains every zero set containing one of its members. A
  z-ultrafilter (`IsZUltrafilter`) is a z-filter contained in no strictly larger z-filter. For a
  z-filter `𝓕`, `Z⁻¹[𝓕] = {f : Z(f) ∈ 𝓕}`.
- For `p ∈ βX`, `M^p = {f : p ∈ closure (ι '' Z(f))}` (`stoneCechIdealSet`), a set of functions;
  that it is an ideal is part of 2.1.
- An ideal `I` is fixed (`IsFixedIdeal`) if some point is a common zero of its members, free
  otherwise. It is real (`IsRealIdeal`) if every `f` is congruent modulo `I` to a constant. For a
  maximal ideal `M` this says that the composite `ℝ → C(X) → C(X)/M` is onto, which is equivalent
  to `C(X)/M ≅ ℝ` as rings (a ring endomorphism of `ℝ` is the identity); a maximal ideal that is
  not real is hyperreal.
- `X` is pseudocompact (`IsPseudocompact`) if every `f ∈ C(X)` is bounded; realcompact
  (`IsRealcompact`) if every real maximal ideal of `C(X)` is fixed; a P-space (`IsPSpace`) if every
  zero set is open. The definitions are made for all spaces, and each theorem states the
  hypotheses it uses. In the classical theory spaces are completely regular, and realcompactness
  is defined there through an embedding or the Hewitt realcompactification; for completely regular
  `X` the ring condition used here is equivalent to it. For other spaces `IsRealcompact` is only the
  ring condition: the co-countable line, on which every continuous real function is constant, is
  realcompact in this sense.
- Why no separation axiom is needed in 1.1, 1.2, 2.1, 2.2, 3.2–3.4 and 4.1: these statements
  speak only of `C(X)`, of zero sets and of `βX`, and their routes use only the algebra of zero
  sets, the universal property of `βX` (extension of maps into compact Hausdorff spaces) and the
  density of `ι(X)`, all of which hold for every space. For instance, on the two-point indiscrete
  space and on the Sierpiński space `C(X) = ℝ`, and `βX` is a single point.
- `[0, ω₁)` is `Set.Iio (Ordinal.omega 1)` in `Ordinal.{0}`, with the subspace topology of the
  order topology.
- Recurring facts used in the routes, each a line from the definitions:
  (Z1) `Z(f) ∩ Z(g) = Z(f² + g²)`, `Z(fg) = Z(f) ∪ Z(g)`, `Z(f + g) ⊇ Z(f) ∩ Z(g)`;
  (Z2) a function with empty zero set is a unit of `C(X)` (its pointwise inverse is continuous),
  so a proper ideal contains no such function;
  (Z3) for `f ∈ C(X)` and real `s`, `{f ≤ s} = Z(max(f − s, 0))` and `{f ≥ s} = Z(min(f − s, 0))`
  are zero sets, and so are `{|f| ≤ s}` and `{|f| ≥ s}`.

## Layer 1: zero sets, z-ultrafilters and prime ideals

### 1.1 Maximal ideals and z-ultrafilters

`zImage_bijOn`: `M ↦ Z[M]` is a bijection from the maximal ideals of `C(X)` onto the
z-ultrafilters on `X`, for every topological space `X`.

Checks. On a discrete space with three points every subset is a zero set; there are exactly 7
z-filters and 3 z-ultrafilters, and the latter are the families `{S : i ∈ S}`, which are `Z[M_i]`
for the three maximal ideals `M_i = {f : f(i) = 0}` of `C(X) = ℝ³` (enumerate the 256 families
of subsets). For the empty space there are no maximal ideals and no z-filters, since a
z-filter would contain `X = ∅`.

*Needs:* Mathlib `Ideal.exists_le_maximal`. (Proved here.)

Route. (a) If `I` is a proper ideal, `Z[I]` is a z-filter: `X = Z(0)`; `∅ ∉ Z[I]` by (Z2); closure
under intersections by (Z1) since `f² + g² ∈ I`; if `Z(f) ⊆ Z(g)` with `f ∈ I`, then
`Z(g) = Z(fg)` by (Z1), and `fg ∈ I`. (b) If `𝓕` is a z-filter, `Z⁻¹[𝓕]` is a proper ideal:
`Z(f − g) ⊇ Z(f) ∩ Z(g)` and `Z(hf) ⊇ Z(f)` with upward closure under zero sets, and `1 ∉` since
`Z(1) = ∅`. Both maps are monotone, `I ⊆ Z⁻¹[Z[I]]`, and `Z[Z⁻¹[𝓕]] = 𝓕` (every member of `𝓕` is
some `Z(f)`, and then `f ∈ Z⁻¹[𝓕]`). (c) For maximal `M`, `M ⊆ Z⁻¹[Z[M]]` and the latter is proper,
so `M = Z⁻¹[Z[M]]` ("`M` is a z-ideal"). If `Z[M] ⊆ 𝓖` for a z-filter `𝓖`, then
`M ⊆ Z⁻¹[Z[M]] ⊆ Z⁻¹[𝓖]`, a proper ideal, so `M = Z⁻¹[𝓖]` and `𝓖 = Z[Z⁻¹[𝓖]] = Z[M]`: `Z[M]` is a
z-ultrafilter. (d) Injectivity: `M = Z⁻¹[Z[M]]`. (e) Surjectivity: for a z-ultrafilter `𝓤`,
`Z⁻¹[𝓤]` is proper, so lies in a maximal `M` (`Ideal.exists_le_maximal`); then
`𝓤 = Z[Z⁻¹[𝓤]] ⊆ Z[M]`, a z-filter, so `𝓤 = Z[M]`.

Two consequences used below. (P) `Z[M]` is prime for maximal `M`: if `Z(a) ∪ Z(b) ∈ Z[M]` for
zero sets `Z(a)`, `Z(b)`, then `Z(ab) ∈ Z[M]`, so `ab ∈ M` by (c), so `a ∈ M` or `b ∈ M`. (E) Every
z-filter `𝓕` lies in some `Z[M]` with `M` maximal, by (b) and (e).

### 1.2 Prime ideals lie in a unique maximal ideal

`existsUnique_isMaximal_le`: every prime ideal `P` of `C(X)` lies in exactly one maximal ideal, for
every topological space `X`.

*Needs:* Mathlib `Ideal.exists_le_maximal`. (Proved here.)

Route. Existence: `P` is proper. Uniqueness: let `M₁ ≠ M₂` be maximal ideals containing `P`. Then
`M₁ + M₂ = C(X)`, so `1 = f₁ + f₂` with `fᵢ ∈ Mᵢ`, and `Z(f₁) ∩ Z(f₂) = ∅`. Put
`h = |f₁| − |f₂|`, `a = max(h, 0)`, `b = min(h, 0)`. Then `ab = 0 ∈ P`, so `a ∈ P` or `b ∈ P`. On
`Z(f₂)` we have `f₁ ≠ 0`, so `a > 0`; thus `Z(a) ∩ Z(f₂) = ∅`, and if `a ∈ M₂` then
`a² + f₂² ∈ M₂` has empty zero set, against (Z2). Symmetrically `b < 0` on `Z(f₁)`, so `b ∉ M₁`.
Hence neither `a ∈ P ⊆ M₂` nor `b ∈ P ⊆ M₁`, a contradiction.

### Examples

For a finite discrete `X`, `C(X) = ℝ^X`, every prime ideal is one of the maximal ideals
`{f : f(i) = 0}`, and the z-ultrafilters are the families `{S : i ∈ S}`. For `X = ℝ`, the prime
ideals strictly inside `{f : f(0) = 0}` given by the route of 4.1 lie in no other maximal ideal.

### Dependencies

Mathlib `Ideal.exists_le_maximal`.

## Layer 2: maximal ideals and the Stone–Čech compactification

### 2.1 The maximal ideals of C(X)

`isMaximal_iff_eq_stoneCechIdealSet`: for every topological space `X`, an ideal `I` of `C(X)` is
maximal iff `I = M^p` (as sets) for some `p ∈ βX`; and `p ↦ M^p` is injective.

Checks. For compact Hausdorff `X`, `ι` is a homeomorphism onto `βX` and `M^{ι(x)}` is the
ideal `{f : f(x) = 0}`, which is Mathlib's description of the maximal ideals of `C(X)`. For a
countably infinite discrete `X` and `p` outside `ι(X)`, `M^p` contains every `f` whose zero set
is cofinite, so it is a free maximal ideal.

*Needs:* 1.1 with (P) and (E); Mathlib `denseRange_stoneCechUnit`, `stoneCechExtend`,
`stoneCechExtend_stoneCechUnit`, `exists_continuous_zero_one_of_isClosed` (`βX` is normal),
`Filter.comap_neBot_iff`, `Ultrafilter.of`, `Ultrafilter.union_mem_iff`. (Source: the theorem of
Gelfand and Kolmogoroff, Walus, Theorem 2-4.12, for completely regular `X`; the route below is
written for arbitrary `X`.)

Route. Write `cl` for closure in `βX` and `𝓤^p = {Z zero set : p ∈ cl ι(Z)}`, so
`M^p = Z⁻¹[𝓤^p]`.

(a) Disjoint zero sets have disjoint closures. If `Z(f) ∩ Z(g) = ∅`, then
`h = |f| / (|f| + |g|)` is continuous `X → [0, 1]`, `0` on `Z(f)` and `1` on `Z(g)`. Its extension
`H : βX → [0, 1]` satisfies `H ∘ ι = h`, so `cl ι(Z(f)) ⊆ H⁻¹{0}` and `cl ι(Z(g)) ⊆ H⁻¹{1}`.

(b) A zero set `Z` meeting every member of a z-ultrafilter `𝓤` belongs to `𝓤`: the zero sets
containing some `Z ∩ U`, `U ∈ 𝓤`, form a z-filter containing `𝓤` and `Z`. So if `Z ∉ 𝓤`, some
`U ∈ 𝓤` is disjoint from `Z`.

(c) Every z-ultrafilter `𝓤` has a point `p ∈ ⋂_{U ∈ 𝓤} cl ι(U)` (closed sets with the finite
intersection property in the compact `βX`), and then `𝓤 = 𝓤^p`: `⊆` by the choice of `p`; if
`p ∈ cl ι(Z)` but `Z ∉ 𝓤`, (b) gives `U ∈ 𝓤` disjoint from `Z`, and (a) contradicts
`p ∈ cl ι(Z) ∩ cl ι(U)`.

(d) Every `p ∈ βX` arises in (c). As `ι` has dense range, `comap ι (𝓝 p)` is a proper filter
(`Filter.comap_neBot_iff`);
let `u` be an ultrafilter on `X` finer than it. The zero sets belonging to `u` form a z-filter,
contained by (E) in some z-ultrafilter `𝓥 = Z[M]`. Let `q` be a point given by (c) for `𝓥`. If
`q ≠ p`, take `φ : βX → [0, 1]` continuous with `φ(p) = 0`, `φ(q) = 1`, and the zero sets
`C = {φ ∘ ι ≥ 1/3}`, `D = {φ ∘ ι ≤ 2/3}` (Z3). As `C ∪ D = X ∈ u`, `C ∈ u` or `D ∈ u`. If
`C ∈ u`, then `p ∈ cl ι(C) ⊆ {φ ≥ 1/3}`; if `D ∈ u`, then `D ∈ 𝓥` and `q ∈ cl ι(D) ⊆ {φ ≤ 2/3}`;
both are false. So `q = p` and `𝓤^p = 𝓥` is a z-ultrafilter.

(e) Conclusion. If `M` is maximal, `Z[M]` is a z-ultrafilter (1.1), equal to `𝓤^p` for a point
`p` by (c), and `M = Z⁻¹[Z[M]] = M^p` by 1.1(c). Conversely, for `p ∈ βX`, `𝓤^p = Z[M]` for a
maximal `M` by (d) and 1.1, and `M^p = Z⁻¹[Z[M]] = M`. Injectivity: for `p ≠ q`, take `φ` as in
(d) and `A = {φ ∘ ι ≤ 1/3}`, a zero set. Every neighbourhood `W` of `p` meets the open set
`{φ < 1/3}` in an open neighbourhood of `p`, which contains some `ι(x)` by density, and `x ∈ A`;
so `p ∈ cl ι(A)`, while `cl ι(A) ⊆ {φ ≤ 1/3}` excludes `q`. With `A = Z(f)`, `f ∈ M^p \ M^q`.

### 2.2 The maximal spectrum is βX

`exists_homeomorph_maximalSpectrum`: for every topological space `X` there is a homeomorphism
`Φ : βX → MaxSpec C(X)`, the maximal spectrum with Mathlib's Zariski (hull–kernel) topology, with
`Φ(p) = M^p` for every `p`.

*Needs:* 2.1 and its step (d); Mathlib `MaximalSpectrum` with `MaximalSpectrum.zariskiTopology`
(induced from `PrimeSpectrum`), `PrimeSpectrum.isClosed_iff_zeroLocus`. (Source: Walus,
Corollary 2-4.13, and Henriksen–Martínez–Woods, Definition & Remarks 1.2(d), both for completely
regular `X`; the route is written for arbitrary `X`.)

Route. By 2.1, `Φ(p) = M^p` is a bijection. The closed sets of the maximal spectrum are the sets
`{M : S ⊆ M}`, intersections of the basic sets `V(f) = {M : f ∈ M}`, and
`Φ⁻¹(V(f)) = cl ι(Z(f))`, so `Φ` is continuous. Every closed `K ⊆ βX` is an intersection of sets
`cl ι(Z(f))`: for `p ∉ K` take `φ : βX → [0, 1]` with `φ(p) = 1`, `φ = 0` on `K`, and
`A = {φ ∘ ι ≤ 1/3}`; as in 2.1(e), `K ⊆ cl ι(A)` and `p ∉ cl ι(A)`. Since `Φ` is bijective,
`Φ(K)` is the corresponding intersection of the sets `V(f)`, so `Φ` is closed.

### Examples

For `X = ℕ` discrete, `βX` is Mathlib's `StoneCech ℕ` and 2.2 identifies it with the maximal
spectrum of the ring of all real sequences.

### Dependencies

Layer 1; Mathlib `StoneCech`, `stoneCechUnit`, `denseRange_stoneCechUnit`, `stoneCechExtend`,
`stoneCechExtend_stoneCechUnit`, `exists_continuous_zero_one_of_isClosed`,
`Filter.comap_neBot_iff`, `Ultrafilter.of`, `Ultrafilter.union_mem_iff`, `MaximalSpectrum`,
`PrimeSpectrum.isClosed_iff_zeroLocus`.

## Layer 3: fixed and real ideals, pseudocompact and realcompact spaces

### 3.1 Compactness and fixed ideals

`compactSpace_iff_forall_isFixedIdeal`: a completely regular space `X` is compact iff every
maximal ideal of `C(X)` is fixed.

Checks. Complete regularity cannot be dropped: `ℝ` with the co-countable topology is not compact
(the open sets `(ℝ \ D) ∪ {d}`, `d ∈ D`, for a countably infinite `D`, cover it with no finite
subcover), but any two non-empty open sets meet, so every continuous real function is constant,
`C(X) = ℝ`, and its only maximal ideal `{0}` is fixed.

*Needs:* Mathlib `CompletelyRegularSpace.completely_regular`, `IsCompact.elim_finite_subcover`,
`Ideal.exists_le_maximal`. (Source: Walus, Theorem 1-2.4, (1) ⇔ (4), under that text's standing
assumption of complete regularity.)

Route. Compact implies fixed (no separation axiom used): if a maximal `M` is free, the cozero sets
of its members cover `X`; a finite subcover by cozero sets of `f₁, …, fₙ ∈ M` gives
`Σ fᵢ² ∈ M` with empty zero set, against (Z2). Fixed implies compact: if `X` is not compact, take
an open cover with no finite subcover. For each `x`, choose a member `U ∋ x` and, by complete
regularity, `g` continuous with `g(x) = 0` and `g = 1` off `U`; then `h_x = 1 − g` has
`h_x(x) = 1` and cozero set inside `U`. The ideal generated by the `h_x` is proper: from
`1 = Σ aᵢ h_{xᵢ}` the cozero sets of the `h_{xᵢ}` would cover `X`, giving a finite subcover. A
maximal ideal containing it is free, since `h_y(y) ≠ 0` for every `y`.

### 3.2 Pseudocompactness and real ideals

`isPseudocompact_iff_forall_isRealIdeal`: for every topological space `X`, every continuous real
function on `X` is bounded iff every maximal ideal of `C(X)` is real.

*Needs:* 1.1 with (P) and (E). (Source: Hewitt's theorem, Walus, Theorem 3-3.2(b) and Theorem
3-2.4, for completely regular `X`; the route is written out here and uses no separation axiom.)

Route. (⇒) Let `|f| ≤ C` and `M` maximal. Write `A_s = {f ≤ s}`, `B_s = {f ≥ s}` (Z3); since
`A_s ∪ B_s = X`, (P) puts one of them in `Z[M]`. Let `S = {s : B_s ∈ Z[M]}`: it is downward
closed, contains `−C`, and is bounded by `C` (for `s > C`, `B_s = ∅`). Put `r = sup S`. For
`ε > 0`, `B_{r−ε} ∈ Z[M]` and `B_{r+ε} ∉ Z[M]`, so `A_{r+ε} ∈ Z[M]`, and the zero set
`{|f − r| ≤ ε}` belongs to `Z[M]`. Let `g = f − r`. If `g ∉ M`, maximality gives `h` with
`1 − hg ∈ M`; for each `n`, the set `Z(1 − hg) ∩ {|g| ≤ 1/n}` is in `Z[M]`, hence non-empty, and
at its points `|h| ≥ n`. So `h` is unbounded, a contradiction; hence `f − r ∈ M`.
(⇐) If `f` is unbounded, `g = 1 + f²` is unbounded. The zero sets `{g ≥ n}`, `n ∈ ℕ`, are
non-empty and decreasing, so the zero sets containing one of them form a z-filter, contained in
some `Z[M]` with `M` maximal by (E). If `g − r ∈ M` for a real `r`, then `{g = r}` and
`{g ≥ n}` for an integer `n > r` both lie in `Z[M]` and are disjoint, which is impossible. So `M`
is not real.

### 3.3 Real ideals and countable intersections

`isRealIdeal_iff_iInter_mem`: for every topological space `X` and maximal ideal `M` of `C(X)`,
`M` is real iff `Z[M]` is closed under countable intersections.

*Needs:* 1.1 with (P). (Source: Gillman–Jerison, Theorem 5.14, as quoted in Deb Ray–Mondal,
arXiv:2103.10980, Theorem 1.1, and Walus, Theorem 3-3.3, for Tychonoff `X`; the route is
written out here and uses no separation axiom.)

Route. (⇒) Let `sₙ = Z(fₙ)` with `fₙ ∈ M`, and `g = Σₙ 2⁻ⁿ min(|fₙ|, 1)`, a uniformly convergent
series, so `g ∈ C(X)`, `g ≥ 0` and `Z(g) = ⋂ sₙ`. As `M` is real, `g − r ∈ M` for some `r`. For
each `N`, the zero set `Z(g − r) ∩ s₀ ∩ … ∩ s_N` lies in `Z[M]` (Z1), hence is non-empty, and at
its points `r = g ≤ Σ_{n>N} 2⁻ⁿ = 2⁻ᴺ`, while `r = g ≥ 0`. So `r = 0`, `g ∈ M`, and
`⋂ sₙ = Z(g) ∈ Z[M]`. (⇐) Let `f ∈ C(X)`. The sets `{|f| ≥ n}` have empty intersection, so not
all lie in `Z[M]`; by (P) some `{|f| ≤ n}` lies in `Z[M]`. Define `S` and `r` as in 3.2(⇒) (now
`S` contains `−n` and is bounded by `n`); then `{|f − r| ≤ 1/k} ∈ Z[M]` for every `k`, so their
intersection `Z(f − r)` is in `Z[M]`, and `f − r ∈ M` by 1.1(c).

### 3.4 Lindelöf spaces are realcompact

`isRealcompact_of_lindelofSpace`: every Lindelöf space is realcompact. No separation axiom is
assumed; for a space that is not completely regular, "realcompact" is the ring condition of the
Conventions.

*Needs:* 3.3; Mathlib `isLindelof_univ`, `IsLindelof.elim_countable_subcover`. (Proved here.)

Route. Let `M` be a real maximal ideal and suppose it is free. The cozero sets of members of `M`
cover `X`; a countable subcover by cozero sets of `fₙ ∈ M` gives `⋂ Z(fₙ) = ∅`, which lies in
`Z[M]` by 3.3, against (Z2). (If `X` is empty there is no maximal ideal.)

### 3.5 The countable ordinals

`countableOrdinals_not_isRealcompact`: `[0, ω₁)` is pseudocompact, not compact and not
realcompact.

*Needs:* 3.1, 3.2; Mathlib `Ordinal.iSup_lt_omega_one`, `isCompact_Icc`, the
`CompletelyRegularSpace` instance of `Set.Iio (Ordinal.omega 1)`. (Source: Walus, Example
3-3.2, where pseudocompactness of `[0, ω₁)` is taken from that text's appendix on ordinals; the
route is written out here.)

Route. Pseudocompact: if `f` were unbounded, choose `xₙ` with `|f(xₙ)| ≥ n`; the supremum `β` of
the countably many `xₙ` is below `ω₁` (`Ordinal.iSup_lt_omega_one`), and `f` is bounded on the
compact set `[0, β]`, which lies in `[0, ω₁)`. Not compact: the open sets `[0, α)`, `α < ω₁`,
cover `[0, ω₁)` (every `x < ω₁` has `x + 1 < ω₁`), and a finite subfamily covers only `[0, α)`
for its largest `α`, which misses `α`. Not realcompact: `[0, ω₁)` is completely regular, so 3.1
gives a free maximal ideal, which is real by 3.2.

### Examples

`ℕ` and `ℝ` are realcompact (Lindelöf) and not pseudocompact; `[0, ω₁]`, being compact, is
realcompact; 3.1 and 3.2 together show that a completely regular space is compact iff it is
pseudocompact and realcompact, and 3.5 is the standard space that is the first but not the
second.

### Dependencies

Layer 1; Mathlib `CompletelyRegularSpace`, `IsCompact.elim_finite_subcover`, `LindelofSpace`,
`isLindelof_univ`, `IsLindelof.elim_countable_subcover`, `Ordinal.iSup_lt_omega_one`,
`isCompact_Icc`, `Ideal.exists_le_maximal`.

## Layer 4: P-spaces

### 4.1 Three characterisations

`isPSpace_tfae`: for every topological space `X` the following are equivalent: every zero set
is open; for every `f ∈ C(X)` there is `g` with `fgf = f`; every prime ideal of `C(X)` is maximal.

Checks. Every discrete space is a P-space, with `g = 1/f` off `Z(f)` and `0` on it. `ℝ` is not:
`Z(id) = {0}` is not open, and the route below produces a non-maximal prime ideal inside
`{f : f(0) = 0}`.

*Needs:* Mathlib `Ideal.exists_le_prime_disjoint`. (Proved here.)

Route. (zero sets open ⇒ regular) `Z(f)` is clopen; `g(x) = f(x)⁻¹` (with `0⁻¹ = 0`) is `0` on
the open set `Z(f)` and continuous off it, so `g ∈ C(X)` and `fgf = f`. (regular ⇒ primes
maximal) If `P` is prime and `a ∉ P`, then from `a(ba − 1) = 0 ∈ P` we get `ba ≡ 1` modulo `P`,
so `C(X)/P` is a field. (primes maximal ⇒ zero sets open) Suppose `x ∈ Z(f)` is not an interior
point of `Z(f)`. Let `O_x = {g : Z(g) is a neighbourhood of x}`, an ideal, and `S` the
multiplicative set of the products `fⁿh` with `n ≥ 0` and `h(x) ≠ 0`. If `fⁿh ∈ O_x`, then
`Z(f) ∪ Z(h)` is a neighbourhood of `x` while `h ≠ 0` near `x`, so `Z(f)` is a neighbourhood of
`x` (for `n = 0`, `h(x) = 0`, also false). So `O_x` and `S` are disjoint, and there is a prime
`P ⊇ O_x` disjoint from `S` (`Ideal.exists_le_prime_disjoint`). Every `h ∉ M_x = {g : g(x) = 0}`
lies in `S`, so `P ⊆ M_x`; and `f ∈ M_x \ P`. So `P` is a prime ideal strictly inside the
maximal ideal `M_x`, hence not maximal.

### Examples

A countable discrete space, and any space whose topology is closed under countable
intersections, is a P-space; then `C(X)` is von Neumann regular.

### Dependencies

Mathlib `Ideal.exists_le_prime_disjoint`.

## Layer 5: the isomorphism theorem for realcompact spaces

### 5.1 C(X) determines a realcompact space

`exists_homeomorph_of_ringEquiv`: if `X` and `Y` are realcompact and Tychonoff (`T35Space`) and
`φ : C(X) → C(Y)` is a ring isomorphism, there is a homeomorphism `σ : Y → X` with
`φ(f)(y) = f(σ(y))` for all `f` and `y`.

Checks. The separation hypotheses are needed: the two-point indiscrete space and the Sierpiński
space each have `C(X) = ℝ` (constants), as does the one-point space, and all three are
realcompact (the maximal ideal `{0}` is fixed), but they are pairwise non-homeomorphic.
Realcompactness of both spaces is needed. Every continuous real `f` on `[0, ω₁)` is eventually
constant: for each `n` there is `αₙ < ω₁` with `|f(β) − f(γ)| ≤ 1/n` for all `β, γ ≥ αₙ`
(otherwise an increasing sequence `β₁ < γ₁ < β₂ < γ₂ < …` with `|f(βₖ) − f(γₖ)| > 1/n` has a
supremum below `ω₁` at which `f` is not continuous), and `f` is constant beyond `sup αₙ < ω₁`. So
restriction `C([0, ω₁]) → C([0, ω₁))` is a ring isomorphism, while `[0, ω₁]` is compact, hence
realcompact, and `[0, ω₁)` is not compact.

*Needs:* Mathlib `CompletelyRegularSpace.completely_regular`, `T35Space`. (Source: Hewitt's
isomorphism theorem, Walus, Theorem 3-4.1, which states that realcompact spaces with isomorphic
rings `C` are homeomorphic; the form here, in which the given isomorphism is composition with the
homeomorphism, is proved by the route below.)

Route. (a) `φ` fixes constants: `φ(1) = 1`, so `φ(q) = q` for rational `q`; `φ` preserves `≥ 0`,
since `f ≥ 0` iff `f = (√f)²`; for rationals `q < r < q'`, `r − q` and `q' − r` are non-negative
constants, so `q ≤ φ(r) ≤ q'` pointwise, and `φ(r) = r`. (b) Hence `φ` and `φ⁻¹` map real maximal
ideals to real maximal ideals. (c) For `y ∈ Y`, `M_y = {g : g(y) = 0}` is maximal and real
(`g − g(y) ∈ M_y`), so `φ⁻¹(M_y)` is a real maximal ideal of `C(X)`, fixed at some `x` by
realcompactness; it is contained in the proper ideal `M_x`, so equals it. The point `x` is unique:
distinct points of a Tychonoff space are separated by a continuous function. Put `σ(y) = x`.
(d) For `f ∈ C(X)`, `f − f(σ y) ∈ M_{σ y} = φ⁻¹(M_y)`, so `φ(f)(y) = f(σ y)`. (e) The same
construction for `φ⁻¹` gives `τ : X → Y` with `φ⁻¹(g)(x) = g(τ x)`; then `f(σ(τ x)) = f(x)` for
all `f`, so `σ ∘ τ = id`, and likewise `τ ∘ σ = id`. (f) `σ` is continuous: for `U` open around
`σ(y)`, complete regularity gives `f ∈ C(X)` with `f(σ y) = 0` and `f = 1` off `U`; then
`{y' : φ(f)(y') < 1}` is an open neighbourhood of `y` mapped by `σ` into `U`. Symmetrically `τ` is
continuous.

### Examples

For `X = Y = ℕ` discrete, the ring automorphisms of the ring of real sequences are exactly the
permutations of coordinates.

### Dependencies

The definitions of Layer 3; Mathlib `CompletelyRegularSpace`, `T35Space`.

## Scope and ownership

Owned here: zero sets, z-filters and z-ultrafilters for arbitrary spaces, the sets `M^p`, fixed
and real ideals, pseudocompact, realcompact and P-spaces as predicates, and the eleven theorems
above.

Already in the libraries or on main, and therefore not targets:

- the Stone–Čech compactification `βX` for an arbitrary space with its universal property, and the
  embedding `X → βX` for completely regular `X` (Mathlib `StoneCech`, `stoneCechExtend`,
  `isDenseInducing_stoneCechUnit`);
- for compact Hausdorff `X` and `RCLike` scalars: every maximal ideal of `C(X)` is fixed
  (`ContinuousMap.setOfIdeal_eq_compl_singleton`), the closed maximal ideals are the ideals
  `{f : f(x) = 0}` (`ContinuousMap.ideal_isMaximal_iff`), and `X` is homeomorphic to the character
  space of `C(X)` (`WeakDual.CharacterSpace.homeoEval`); 3.1 extends the first beyond compact
  Hausdorff spaces (to completely regular ones), and 2.1 describes all maximal ideals for every
  space;
- the Banach–Stone theorem for isometries of `C(K)`, `K` compact Hausdorff (BanachSpaceTheory
  5.5); 5.1 is the ring-isomorphism theorem for realcompact spaces and does not use it.

Not treated: the ring `C*(X)` of bounded functions and its maximal ideals (its identification
with `C(βX)` is in the outside development described below), the Hewitt realcompactification
`υX` as a space, the ordering and real-closedness of the residue fields `C(X)/M`, P-points and
F-spaces, the intermediate rings between `C*(X)` and `C(X)`, and complex scalars.

**Prior formalization.** facebookresearch/atlas-lean (Apache-2.0, with a notice against use for
model training; read at commit 62c8d8e of `main`) proves, in
`MathlibExt/Analysis/CStarAlgebra/ContinuousMap/BoundedStoneCech.lean` by toskua, that restriction
along `stoneCechUnit` is a star-algebra isomorphism `C(βX, ℂ) ≃ C_b(X, ℂ)` for an arbitrary space
`X` (`ContinuousMap.stoneCechRestrictEquiv`; the file contains no `sorry`). That is the bounded, complex-scalar companion of this
roadmap and is not restated; with Mathlib's compact case it describes the maximal ideals of the
bounded complex functions, and it can be reused for a treatment of `C*(X)`. It contains no
zero sets, z-filters, unbounded functions, real or fixed ideals, pseudocompact, realcompact or
P-spaces. Searches of LeanPool/lean-pool, math-proof/lemma, Arthur742Ramos/Math-Formalization,
leanprover-community/physlib, leanprover/cslib, cslib-community/cslib-frontier, google-deepmind/formal-conjectures,
bjbraams/lean-CA, lean-CKMA and lean-NASC, and or4nge19/MCMC and SpinGlass found none of these
objects; lean-pool's `CompositionAlgebrasOverRings` defines a von Neumann regular ring predicate
for other purposes, and 4.1 states regularity inline instead.

## Exact supplier contracts

### From Mathlib

- `StoneCech X`, `stoneCechUnit : X → StoneCech X` (`Topology/Compactification/StoneCech.lean`):
  compact Hausdorff for every topological space `X`; `denseRange_stoneCechUnit`.
- `stoneCechExtend (hg : Continuous g) : StoneCech X → β` for `[T2Space β] [CompactSpace β]`, with
  `stoneCechExtend_stoneCechUnit : stoneCechExtend hg (stoneCechUnit a) = g a`.
- `exists_continuous_zero_one_of_isClosed` (`Topology/UrysohnsLemma.lean`), for `[NormalSpace X]`,
  disjoint closed `s`, `t`: a continuous `f` with `f = 0` on `s`, `1` on `t`, values in `[0, 1]`;
  `StoneCech X` is normal by instance.
- `CompletelyRegularSpace.completely_regular` (`Topology/Separation/CompletelyRegular.lean`): for
  closed `K` and `x ∉ K`, a continuous `f : X → [0, 1]` with `f x = 0` and `f = 1` on `K`;
  `T35Space`.
- `Filter.comap_neBot_iff` (`Order/Filter/Map.lean`): `comap m f` is proper iff every member of
  `f` meets the range of `m`, which for `f = 𝓝 p` is density of the range; `Ultrafilter.of` (an
  ultrafilter finer than a proper filter) and `Ultrafilter.union_mem_iff`
  (`Order/Filter/Ultrafilter/Defs.lean`).
- `Ideal.exists_le_maximal` (`RingTheory/Ideal/Maximal.lean`): a proper ideal lies in a maximal
  ideal; `Ideal.exists_le_prime_disjoint` (same file): for `I` disjoint from a submonoid `S`, a
  prime `p ⊇ I` disjoint from `S`.
- `MaximalSpectrum R` with `MaximalSpectrum.zariskiTopology`, induced from `PrimeSpectrum R`
  (`RingTheory/Spectrum/Maximal/Topology.lean`); `PrimeSpectrum.isClosed_iff_zeroLocus`
  (`RingTheory/Spectrum/Prime/Topology.lean`).
- `IsCompact.elim_finite_subcover`, `isLindelof_univ` for `[LindelofSpace X]`,
  `IsLindelof.elim_countable_subcover` (`Topology/Compactness/Lindelof.lean`).
- `Ordinal.iSup_lt_omega_one` (`SetTheory/Cardinal/Regular.lean`): a countable family of ordinals
  below `ω₁` has supremum below `ω₁`; `isCompact_Icc` for `CompactIccSpace Ordinal`; the
  `CompletelyRegularSpace` instance on `Set.Iio (Ordinal.omega 1)`.

### From Tau Ceti

Nothing is used: the pinned Tau Ceti library has no zero sets, z-filters or ideals of `C(X)` for
non-compact `X` (its Stone–Čech and character-space files concern Pontryagin duality and
C*-algebras).

## References

- L. Gillman and M. Jerison, *Rings of Continuous Functions*, Van Nostrand, 1960; reprinted as
  Graduate Texts in Mathematics 43, Springer, 1976. The standard account of all five layers.
- A. Deb Ray and A. Mondal, "Real compactness via real maximal ideals of B₁(X)",
  arXiv:2103.10980v2 (2023), Theorem 1.1 (quoting Gillman–Jerison, Theorem 5.14).
- E. Hewitt, "Rings of real-valued continuous functions. I", Trans. Amer. Math. Soc. 64 (1948),
  45–99. Introduces realcompact spaces, under the name Q-spaces.
- L. Gillman and M. Henriksen, "Concerning rings of continuous functions", Trans. Amer. Math. Soc.
  77 (1954), 340–362. The P-spaces of Layer 4 go back to this paper.
- Y. E. Walus, *Stone–Čech compactification and rings of continuous functions*, MSc thesis,
  University of Pretoria, 1991 (open access in the university's repository). Theorems 1-2.4,
  2-4.12 (Gelfand–Kolmogoroff), 3-2.4 and 3-3.2 to 3-3.4 (Hewitt), 3-4.1 (Hewitt's isomorphism
  theorem), Corollary 2-4.13 and Example 3-3.2; completely regular spaces throughout.
- M. Henriksen, J. Martínez and R. G. Woods, "Spaces X in which all prime z-ideals of C(X) are
  minimal or maximal", Comment. Math. Univ. Carolin. 44 (2003), 261–294, Definition & Remarks
  1.2(c) (P-points and P-spaces) and 1.2(d) (`p ↦ M^p` is a homeomorphism of `βX` onto the
  maximal ideals with the hull–kernel topology), for Tychonoff spaces.
