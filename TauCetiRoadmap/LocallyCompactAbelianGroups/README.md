# Roadmap: structure and duality of locally compact abelian groups

**Summary.** A locally compact abelian group, here always Hausdorff, has a dual group: the
group of its continuous characters, the continuous homomorphisms into the circle, with the
topology of uniform convergence on compact sets. The Pontryagin duality theorem says that the
evaluation map from a group to the dual of its dual is an isomorphism of topological groups. This
roadmap builds what a library needs around that theorem: the dictionary between closed subgroups
of a group and closed subgroups of its dual, the structure theory of locally compact abelian
groups, and Fourier analysis relative to a closed subgroup.

For a closed subgroup `H` of `G`, the annihilator `H^⊥` is the group of characters of `G` that
are trivial on `H`. The roadmap proves that the annihilator of the annihilator is `H`; that the
dual of `G/H` is `H^⊥`; that every character of `H` extends to `G`, restriction being an open
surjection from the dual of `G` onto the dual of `H` with kernel `H^⊥`; that `H` is compact
exactly when `H^⊥` is open, and open exactly when `H^⊥` is compact. A continuous homomorphism is
strict when it is open onto its range. Duality carries strict homomorphisms to strict
homomorphisms and strict exact sequences to strict exact sequences; it exchanges closed
embeddings with open surjections, products with direct sums, and directed unions of open
subgroups with projective limits. A group is metrizable exactly when its dual is σ-compact,
connected exactly when its dual has no compact subgroup other than the trivial one, and totally
disconnected exactly when every element of its dual lies in a compact subgroup. For a compact
group, connected means that the discrete dual is torsion-free, and totally disconnected that it
is a torsion group.

The structure theory starts from compactly generated groups, those generated as groups by a
compact subset. The principal structure theorem says that a compactly generated locally compact
abelian group is isomorphic to `ℝ^a × ℤ^b × K` with `K` compact. Every locally compact abelian
group is isomorphic to `ℝ^a × G₁`, where `G₁` has a compact open subgroup, and `a` is determined
by the group. A group has no small subgroups when some neighbourhood of the identity contains no
subgroup other than the trivial one; a locally compact abelian group has this property exactly
when it is isomorphic to `ℝ^m × 𝕋^n × D` with `D` discrete, and exactly when its dual is
compactly generated. The groups that are compactly generated and have no small subgroups are
the elementary groups
`ℝ^m × 𝕋^n × ℤ^k × F` with `F` finite, classified by `m`, `n`, `k` and the isomorphism class of
`F`. Closed subgroups and Hausdorff quotients of compactly generated groups are compactly
generated, and those of elementary groups are elementary. Every locally compact abelian group is
the directed union of its open compactly generated subgroups, and each of these is the projective
limit of its elementary quotients by compact subgroups. The groups `ℝ^n` and all tori are
injective: a continuous homomorphism from a closed subgroup into one of them extends to the whole
group, so a closed subgroup isomorphic to `ℝ^n` or to a torus is a direct factor. An open
surjection onto `ℝ^n × ℤ^k` has a continuous homomorphic section. In particular a locally compact
abelian group with a proper continuous homomorphism to `ℝ` is the product of the compact kernel
and the image, which is `0`, infinite cyclic, or `ℝ`.

For Haar measures on `H`, `G` and `G/H` related by Weil's formula
`∫_G f = ∫_(G/H) ∫_H f(xh) dh d(xH)`, the dual measures on the three dual groups are related in
the same way. The Poisson summation formula for the closed subgroup `H` says that for integrable
`f` whose Fourier transform is integrable on `H^⊥`,
`∫_H f(xh) dh = ∫_(H^⊥) f̂(χ) conj(χ(x)) dχ` for almost every coset `xH` in `G/H`, and for every
`x` when the left side is defined for every `x` and is a continuous function of `x`. For a
discrete subgroup with compact quotient this is the summation formula with the covolume factor.

The Pontryagin duality theorem itself, Fourier inversion and the Plancherel theorem are
[VonNeumannAlgebras](../VonNeumannAlgebras/README.md) Layer 11's, proved there from the
commutative reduced group C*-algebra without any structure theory; this roadmap consumes them.
[BanachAlgebras](../BanachAlgebras/README.md) Layer 7 supplies the identification of the
characters of `L¹(G)` with the dual group and the duals of `ℝ`, `ℤ` and the circle.
[AnalyticNumberTheoryPartII](../AnalyticNumberTheoryPartII/README.md) supplies quotient measures
for second countable groups and the duality of restricted products, and its adelic Poisson
formula is an instance of the formula proved here, as is the lattice formula of
[HilbertModules/HeisenbergImprimitivity](../HilbertModules/HeisenbergImprimitivity/README.md).
[ArithmeticStatisticsPartVII](../ArithmeticStatisticsPartVII/README.md) proves character
extension and the duality of quotients for groups with a compact open subgroup; those statements
are the case `a = 0` of the ones here.

## How to read the build

Layer 0 is the part of the theory that uses no characters: strict homomorphisms, compactly
generated groups, compact elements and Weil's lemma on monothetic groups, groups with no small
subgroups, closed subgroups of `ℝ^n`, the splitting of open divisible subgroups, and the existence
of a discrete free subgroup with compact quotient in a compactly generated group. Layer 1 is
annihilators and the exactness of duality, with the duals of products, unions and limits and the
countability dictionary. Layer 2 is the structure theory: the principal structure theorem,
injectivity and projectivity, the decomposition `ℝ^a × G₁`, groups with no small subgroups,
elementary groups, and approximation by elementary groups. Layer 3 is the part of the dictionary
that needs the structure theory: connectedness, compact elements, torsion and divisibility, with
the description of compact monothetic groups by their duals. Layer 4 is Fourier analysis relative
to a closed subgroup: Weil's formula, dual measures and the Poisson summation formula.

Layers 0 to 3 are built in order. Layer 4 needs Layer 1 and not Layers 2 and 3. The route to the
structure theorem is fixed in §2.2 and is not circular: the duality theorem is a supplier's and
is proved without structure theory, Layer 1 uses it, and Layer 2 uses Layers 0 and 1. The hardest
targets are §0.7, §1.4, §2.2, §2.3 and §4.1.

## Conventions

### Generality and encoding

- **Hausdorff.** Layers 1 to 4 assume `[T2Space G]`, as VonNeumannAlgebras Layer 11 does. Nothing
  is lost: §1.3 proves that the dual of a locally compact group is the dual of its Hausdorff
  quotient. Layer 0 states each result with the separation it uses.
- **Multiplicative convention.** The general theory is stated for multiplicative groups,
  `[CommGroup G]`, because Mathlib's `PontryaginDual A` is defined for a multiplicative monoid `A`
  and takes values in `Circle`. Additive groups enter through `Multiplicative`: `ℝ^n` is
  `Multiplicative (Fin n → ℝ)` and `ℤ^n` is `Multiplicative (Fin n → ℤ)`. This is the convention
  of the existing Tau Ceti declarations (`TauCeti.circleEquivPontryaginDualInt`,
  `TauCeti.fourierPontryaginDualEquiv`). No additive copy of `PontryaginDual` and no dual built
  on `AddChar` is introduced. §0.5, which is about real vector spaces, is stated additively.
- **Countability.** No statement assumes second countability, σ-compactness or metrizability
  unless it says so. The places are the open mapping theorem (§0.1) and its use in §2.3, the
  dictionary of §1.8, the monothetic groups of §3.3, the product formula for dual measures
  (§4.2), and the comparison with Mathlib's quotient measures in §4.5.
- **Strict homomorphisms and exact sequences.** Strictness is Mathlib's `Topology.IsStrictMap`
  applied to the underlying map; a strict short exact sequence is Mathlib's
  `TopologicalGroup.IsSES`; exactness at one term is Mathlib's `Function.MulExact`. No new
  predicate is introduced.
- **Isomorphisms.** Canonical objects are definitions carrying data: annihilators, the
  isomorphisms `(G/H)^ ≃ₜ* H^⊥` and `Ĥ ≃ₜ* Ĝ/H^⊥`, the dual of a product, the subgroup of compact
  elements. Structure theorems are existence statements, `Nonempty (G ≃ₜ* …)` with the compact or
  discrete factor realized as a subgroup of `G`, because the splittings are not canonical. The
  invariants `a`, `b`, `m`, `n`, `k` are characterized by uniqueness theorems and are not
  definitions.
- **Unions and limits.** A directed union of open subgroups is a family `H : ι → Subgroup G` of
  open subgroups, directed for `≤`, with `⨆ i, H i = ⊤`. A projective limit is expressed without
  category theory: the canonical map into the product is a closed embedding whose range is the
  set of compatible families.
- **Quotient measures.** On `G ⧸ H` Mathlib's instance `QuotientGroup.measurableSpace` is the
  quotient σ-algebra. It contains the Borel σ-algebra of the quotient topology, and Mathlib
  proves the two equal for Polish `G` (`QuotientGroup.borelSpace`); no equality is available
  without countability. Measures on `G ⧸ H` in Layer 4 are measures for `borel (G ⧸ H)`, and
  "almost every coset" refers to such a measure. For a Haar measure that is not σ-finite the
  preimage in `G` of a null set of `G ⧸ H` need not be null, so statements that hold for almost
  every coset are not restated as holding for almost every element of `G`.
- **Fourier convention.** The transform is `f̂(χ) = ∫ f(x) χ(x) dμ(x)`, without conjugation, and
  inversion carries the conjugate, as in VonNeumannAlgebras Layer 11 and BanachAlgebras §7.5. The
  Poisson formula therefore has `conj(χ(x))` on the dual side.
- **Lie groups.** The class of groups `ℝ^m × 𝕋^n × D` is characterized by the absence of small
  subgroups, and §2.5 shows that these are the locally compact abelian groups that carry a Lie
  group structure. The statement that a locally Euclidean group has no small subgroups is proved
  in LocallyCompactGroupsAndGleasonYamabe §4.1.

### Notation

- **Groups.** `G` is a commutative topological group:
  `[CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]`. *LCA group* means that `G` is
  moreover `[LocallyCompactSpace G]` and `[T2Space G]`. Sections of Layer 0 that hold for
  noncommutative groups say so and use `[Group G]`.
- **Dual.** `Ĝ` is Mathlib's `PontryaginDual G`, the group `G →ₜ* Circle` with the compact-open
  topology. Mathlib proves that it is a Hausdorff topological group, locally compact when `G` is,
  compact when `G` is discrete and discrete when `G` is compact. The dual of a continuous
  homomorphism `f : G →ₜ* H` is `PontryaginDual.map f : Ĥ →ₜ* Ĝ`, `χ ↦ χ ∘ f`, written `f̂`.
- **Evaluation.** `ev : G → PontryaginDual (PontryaginDual G)`, `ev(x)(χ) = χ(x)`. For an LCA
  group VonNeumannAlgebras Layer 11 proves that `ev` is an isomorphism of topological groups,
  natural in `G`. This is *the duality theorem*. The same layer's earlier statement, that `ev` is
  injective, is *point separation*: for `x ≠ 1` there is `χ` with `χ(x) ≠ 1`.
- **Standard groups.** `ℝ^n` is `Multiplicative (Fin n → ℝ)`, `ℤ^n` is
  `Multiplicative (Fin n → ℤ)`, `𝕋` is Mathlib's `Circle` and `𝕋^n` is `Fin n → Circle`, with
  `𝕋^I` for `I → Circle`. The covering `ℝ → 𝕋` is `Circle.exp`, `t ↦ e^(it)`, with kernel `2πℤ`.
  The identification of `ℝ` with its dual is BanachAlgebras A7.StandardDuals's `y ↦ γ_y`,
  `γ_y(x) = Circle.exp (x * y)`; that of `𝕋` with the dual of `ℤ` is Tau Ceti's
  `TauCeti.circleEquivPontryaginDualInt`, `z ↦ (n ↦ z^n)`; that of `ℤ` with the dual of `𝕋` is
  `n ↦ (z ↦ z^n)`.
- **Subgroups and quotients.** A subgroup `H : Subgroup G` has the subspace topology and `G ⧸ H`
  the quotient topology. `G ⧸ H` is Hausdorff exactly when `H` is closed, and
  `QuotientGroup.mk : G → G ⧸ H` is an open map (Mathlib `QuotientGroup.isOpenQuotientMap_mk`).
- **Strict.** A continuous homomorphism `f` is *strict* when `Topology.IsStrictMap f`: the map
  from `G` onto `Set.range f` with the subspace topology is a quotient map. For a homomorphism of
  topological groups this map is then open. Bourbaki's « morphisme strict »; Hewitt–Ross and
  Armacost say *open onto its image* or *proper*, a word this roadmap keeps for proper maps in
  the sense of topology (`IsProperMap`).
- **Isomorphic** means isomorphic as topological groups: `Nonempty (G ≃ₜ* H)` with Mathlib's
  `ContinuousMulEquiv`.
- **Haar measures.** A Haar measure is a measure with `[μ.IsHaarMeasure] [μ.Regular]` for the
  Borel σ-algebra. Two such measures on the same group differ by a positive scalar (Mathlib
  `MeasureTheory.Measure.isMulLeftInvariant_eq_smul_of_regular`).
- **Fourier transform.** For a Haar measure `μ` on `G` and `f ∈ L¹(μ)`, `f̂(χ) = ∫ f(x) χ(x) dμ(x)`
  for `χ ∈ Ĝ` (`fourierTransform μ f χ`). The *dual measure* `μ̂` is the Haar measure on `Ĝ` for
  which `f(x) = ∫ f̂(χ) conj(χ(x)) dμ̂(χ)` whenever `f ∈ L¹(μ)` is continuous and `f̂ ∈ L¹(μ̂)`; it
  is VonNeumannAlgebras Layer 11's.
- **Names.** Lean names for targets are suggestions for declarations in Tau Ceti under
  `TauCeti/Topology/Algebra/PontryaginDual/` (Layers 1 and 3),
  `TauCeti/Topology/Algebra/Group/` (Layers 0 and 2) and `TauCeti/Analysis/Fourier/Pontryagin/`
  (Layer 4). Declarations cited as Tau Ceti's exist in the Tau Ceti library.

## Layer 0: topological groups without characters

### 0.1 Strict homomorphisms and strict exact sequences

Mathlib has `Topology.IsStrictMap` with its criteria: the embeddings are the injective strict
maps (`Topology.isEmbedding_iff_isStrictMap_injective`), the quotient maps are the surjective
strict maps (`Topology.isQuotientMap_iff_isStrictMap_surjective`), and a continuous closed map is
strict (`IsClosedMap.isStrictMap`), so that a continuous homomorphism from a compact group to a
Hausdorff group is strict (`Continuous.isClosedMap`). For groups it has
`MonoidHom.isStrictMap_iff_isOpenQuotientMap_rangeRestrict` (`f` is strict if and only if it is
an open map onto `Set.range f`), `MonoidHom.isOpenQuotientMap_of_isQuotientMap` (a surjective
strict homomorphism is open), `MonoidHom.isStrictMap_iff_isEmbedding_kerLift` and
`MonoidHom.isStrictMap_iff_isHomeomorph_quotientKerEquivRange` (`f` is strict if and only if
`G ⧸ ker f → range f` is a homeomorphism), `MonoidHom.isStrictMap_prodMap`,
`QuotientGroup.isClosedMap_coe` (for a compact subgroup `H`, `G → G ⧸ H` is a closed map), and
the structure `TopologicalGroup.IsSES φ ψ` (`φ` a closed embedding, `ψ` an open quotient map,
`Function.MulExact φ ψ`). Prove, for continuous homomorphisms of topological groups, not
necessarily commutative:

- If `G` is locally compact, `H` is Hausdorff and `f : G → H` is strict, then `Set.range f` is
  closed (`isClosed_range_of_isStrictMap`), and `f` is the composite of the open surjection
  `G → G ⧸ ker f` and a closed embedding. *Route:* the range is a locally compact subgroup of a
  Hausdorff group, hence closed.
- The open mapping theorem (`isStrictMap_of_sigmaCompact_of_isClosed_range`): if `G` is locally
  compact and σ-compact, `H` is locally compact and Hausdorff and `f : G → H` is a continuous
  homomorphism with closed range, then `f` is strict. The surjective case is Mathlib's
  `MonoidHom.isOpenMap_of_sigmaCompact`; the general case applies it to the closed subgroup
  `range f`.
- Compact sets lift (`exists_isCompact_subset_image_mk`): if `G` is locally compact and `H ≤ G` is
  a subgroup, every compact subset of `G ⧸ H` is contained in the image of a compact subset of
  `G`; if `H` is closed it is the image of one.
- If `H` is a compact subgroup, `G → G ⧸ H` is a proper map.
- A continuous homomorphism `f` of Hausdorff locally compact groups is a proper map if and only if
  it is strict and `ker f` is compact (`isProperMap_iff_isStrictMap_and_isCompact_ker`).
  *Route:* Mathlib's
  `isProperMap_iff_isClosedMap_and_compact_fibers`, and a closed surjective homomorphism onto its
  range is open.
- `TopologicalGroup.IsSES φ ψ` holds if and only if `φ` is injective and strict with closed
  range, `ψ` is surjective and strict, and `range φ = ker ψ`; in that case `ψ` induces
  `B ⧸ range φ ≃ₜ* C`.

(Bourbaki, TG III §2 no. 8; Hewitt–Ross I, §5.)

**Checks.**

- The identity `ℝ_d → ℝ`, from the reals with the discrete topology, is a continuous bijective
  homomorphism of locally compact groups that is not strict. `ℝ_d` is not σ-compact, so the open
  mapping theorem needs that hypothesis.
- `Circle.exp : ℝ → 𝕋` is strict, being an open surjection. `ℤ → 𝕋`, `n ↦ e^(in)`, is injective
  and not strict: its range is dense and not discrete.
- Strict homomorphisms are not closed under composition. `ℤ → ℝ` is a closed embedding and
  `ℝ → ℝ/√2ℤ` an open surjection; the composite `ℤ → ℝ/√2ℤ` is injective with dense range in a
  compact group, so it is not strict.
- `t ↦ (e^(it), e^(i√2t))`, `ℝ → 𝕋²`, is injective, not strict, and its range is not closed.

*Needs:* Mathlib `Topology.IsStrictMap`, `Topology.isEmbedding_iff_isStrictMap_injective`,
`Topology.isQuotientMap_iff_isStrictMap_surjective`, `IsClosedMap.isStrictMap`,
`MonoidHom.isStrictMap_iff_isOpenQuotientMap_rangeRestrict`,
`MonoidHom.isOpenQuotientMap_of_isQuotientMap`, `MonoidHom.isStrictMap_iff_isEmbedding_kerLift`,
`MonoidHom.isStrictMap_iff_isHomeomorph_quotientKerEquivRange`, `MonoidHom.isStrictMap_prodMap`,
`QuotientGroup.isClosedMap_coe`, `TopologicalGroup.IsSES`, `Function.MulExact`,
`MonoidHom.isOpenMap_of_sigmaCompact`, `QuotientGroup.isOpenQuotientMap_mk`,
`isProperMap_iff_isClosedMap_and_compact_fibers`.

### 0.2 Compactly generated groups

Define, for a topological group `G`, not necessarily commutative,

```lean
def IsCompactlyGeneratedGroup (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ K : Set G, IsCompact K ∧ Subgroup.closure K = ⊤
```

The name avoids Mathlib's `IsCompactlyGenerated`, a property of complete lattices, and
`CompactlyGeneratedSpace`, a property of topological spaces; neither is this notion. Prove:

- A compact group is compactly generated. A discrete group is compactly generated if and only if
  it is finitely generated (`Group.FG`). A connected locally compact group is compactly
  generated, by any compact neighbourhood of `1` (Tau Ceti
  `Subgroup.closure_eq_top_of_mem_nhds_one`: a connected group is generated by any neighbourhood
  of `1`).
- A locally compact compactly generated group is generated by a compact neighbourhood of `1`,
  and is σ-compact.
- The image of a compactly generated group under a continuous surjective homomorphism is
  compactly generated; so is a finite product of compactly generated groups.
- If `G` is locally compact, `H` is a closed normal subgroup, and `H` and `G ⧸ H` are compactly
  generated, then `G` is compactly generated (§0.1, lifting of compact sets).
- In a locally compact group every compact subset lies in an open compactly generated subgroup
  (`exists_openSubgroup_isCompactlyGeneratedGroup`). Hence the open compactly generated subgroups
  form a family directed for `≤` whose union is `G`.

(Hewitt–Ross I, §5 and §9; Morris, Ch. 2.)

**Checks.**

- `ℝ^n` is generated by its closed unit ball, `ℤ^n` by the standard basis.
- `ℚ_p` is not compactly generated: a compact subset lies in some `p^(−n)ℤ_p`, a proper subgroup.
- `ℚ` with the discrete topology is not compactly generated: it is not finitely generated.
- Closed subgroups are not covered here. In the free group on two generators with the discrete
  topology, the commutator subgroup is not finitely generated; for commutative groups §2.6
  proves that closed subgroups of compactly generated groups are compactly generated.

*Needs:* Mathlib `Subgroup.closure`, `Group.FG`, `SigmaCompactSpace`, `OpenSubgroup`; §0.1; Tau
Ceti `Subgroup.closure_eq_top_of_mem_nhds_one`.

### 0.3 Compact elements, monothetic groups and Weil's lemma

An element `x` of a topological group is *compact* when it lies in a compact subgroup. For a
Hausdorff group this is the same as: the closure of `Subgroup.zpowers x` is compact. For a
commutative Hausdorff group define `compactElements G : Subgroup G`, the set of compact elements;
it is a subgroup because the product of two compact subgroups is a compact subgroup. Every
compact subgroup is contained in it. A continuous homomorphism maps compact elements to compact
elements, and for a compact subgroup `K ≤ G` an element is compact if and only if its image in
`G ⧸ K` is.

A topological group is *monothetic* when it has a dense cyclic subgroup,
`∃ a, Dense (Subgroup.zpowers a : Set G)`. A Hausdorff monothetic group is commutative.

Prove **Weil's lemma**, `isCompact_closure_zpowers_or_isClosedEmbedding_zpow`: for an element `a`
of a locally compact Hausdorff group, not necessarily commutative, either the closure of
`Subgroup.zpowers a` is compact, or `n ↦ a^n` is a closed embedding of `ℤ` with the discrete
topology. Deduce that a locally compact Hausdorff monothetic group is compact or isomorphic to
`ℤ`, and that in a locally compact Hausdorff group an element is compact if and only if
`n ↦ a^n` is not a closed embedding of `ℤ`.

(Weil, *L'intégration dans les groupes topologiques*, §26; Hewitt–Ross I, §9; Morris, Ch. 2.)

**Checks.**

- In `ℤ` the only compact element is the identity; in `𝕋` every element is compact; in `ℝ × 𝕋`
  the compact elements are `{0} × 𝕋`.
- In a discrete commutative group the compact elements are the elements of finite order,
  `CommGroup.torsion G`.
- In `ℚ_p` every element is compact, `x ∈ p^(−n)ℤ_p`, and `ℚ_p` is not compact.
- Commutativity is needed for the subgroup: in the infinite dihedral group, discrete, two
  distinct reflections are compact elements and their product has infinite order.
- `ℝ` is not monothetic: it is neither compact nor isomorphic to `ℤ`. `ℤ_p` is monothetic,
  generated by `1`. The Klein four-group is not monothetic.

*Needs:* Mathlib `Subgroup.zpowers`, `CommGroup.torsion`, `IsCompact`, `Topology.IsClosedEmbedding`.

### 0.4 Groups with no small subgroups

Define, for a topological group `G`, not necessarily commutative,

```lean
def HasNoSmallSubgroups (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ U ∈ 𝓝 (1 : G), ∀ H : Subgroup G, (H : Set G) ⊆ U → H = ⊥
```

`G` *has no small subgroups* when some neighbourhood of `1` contains no subgroup other than the
trivial one. Prove, for topological groups not necessarily commutative:

- A subgroup of a group with no small subgroups, with the subspace topology, has none; `G × H`
  has none if and only if `G` and `H` have none; a discrete group has none; and for a real normed
  space `E`, `Multiplicative E` has none, because a nonzero vector of the ball of radius `r` has a
  multiple outside it.
- `Circle` and `Fin n → Circle` have no small subgroups: a subgroup of `Circle` inside
  `Circle.centeredArc (π/2)` is trivial (Mathlib
  `Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`).
- If an open subgroup of `G` has no small subgroups, neither has `G`.
- If `N` is a normal subgroup and both `N` and `G ⧸ N` have no small subgroups, neither has `G`.
- If `D` is a discrete normal subgroup of a Hausdorff group `G`, then `G` has no small subgroups
  if and only if `G ⧸ D` has none (`hasNoSmallSubgroups_quotient_iff_of_discrete`). *Route:* on a
  symmetric neighbourhood `V` of `1` with `V³ ∩ D = {1}` the quotient map is injective, and a
  subgroup contained in the image of `V` lifts to a subgroup contained in `V`.
- A Hausdorff Lie group has no small subgroups: `G` with `[LieGroup I ∞ G]` and
  `[BoundarylessManifold I G]` for a model with corners `I` on a finite-dimensional real normed
  space. *Route:* Tau Ceti's exponential `lieExp` is a local diffeomorphism at `0`
  (`isLocalDiffeomorphAt_lieExp_zero`), so for a norm on the Lie algebra there is `r > 0` such
  that `lieExp` is injective on the ball of radius `2r` and maps the ball of radius `r` onto a
  neighbourhood `U` of `1`. Let `K ⊆ U` be a subgroup and `lieExp X ∈ K` with `0 < ‖X‖ < r`, and
  let `m = 2^k` with `k` least such that `r ≤ 2^k ‖X‖`, so that `‖m • X‖ < 2r`. Then
  `lieExp (m • X) = (lieExp X)^m` (`lieExp_nsmul`) lies in `K ⊆ U`, so it is `lieExp Y` with
  `‖Y‖ < r`, and injectivity gives `m • X = Y`, contradicting `r ≤ ‖m • X‖`.

(Tao, *Hilbert's fifth problem and related topics*, author's draft, Definition 1.5.6 and
Exercises 1.5.6 and 1.5.8.)

*In Tau Ceti:* `TauCeti.HasNoSmallSubgroups` (the predicate); `TauCeti.HasNoSmallSubgroups.subgroup`,
`TauCeti.hasNoSmallSubgroups_prod_iff`, `TauCeti.hasNoSmallSubgroups_of_discreteTopology`,
`TauCeti.hasNoSmallAddSubgroups_of_normedAddCommGroup` (the first bullet, the normed case in
additive form, for a normed additive group with `‖n • x‖ = |n| ‖x‖` for `n : ℤ`);
`TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup` (the last bullet).

**Checks.**

- `ℤ_p` has small subgroups: every neighbourhood of `0` contains some `p^nℤ_p`.
- Real scalars are needed for normed spaces: `ℚ_p` with its absolute value is a normed additive
  group, and it has small subgroups.
- `ℕ → Circle` has small subgroups: a basic neighbourhood of `1` restricts finitely many
  coordinates and contains the subgroup of elements trivial in those coordinates.
- `ℝ → 𝕋` has discrete kernel, and both groups have no small subgroups.

*Needs:* Mathlib `Circle.centeredArc`, `Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`,
`DiscreteTopology`, `NormedSpace`, `LieGroup`, `BoundarylessManifold`; Tau Ceti `lieExp`,
`lieExp_nsmul`, `isLocalDiffeomorphAt_lieExp_zero`.

### 0.5 Closed subgroups and quotients of ℝⁿ

This section is additive. Let `E` be a finite-dimensional real normed space of dimension `n`.
Prove `AddSubgroup.exists_basis_of_isClosed`: for a closed additive subgroup `H` of `E` there are
a basis `v` of `E` and disjoint sets `s`, `t` of indices such that `H` is the set of vectors whose
coordinates are arbitrary on `s`, integers on `t`, and zero elsewhere. With `a = |s|` and
`b = |t|` (the first two items are `exists_continuousAddEquiv_quotient_of_isClosed`):

- `H ≃ₜ+ (Fin a → ℝ) × (Fin b → ℤ)`, and `a + b ≤ n`;
- `E ⧸ H ≃ₜ+ (Fin (n − a − b) → ℝ) × (Fin b → UnitAddCircle)`;
- `H` is discrete if and only if `a = 0`; `E ⧸ H` is compact if and only if `a + b = n`; `a` is
  the dimension of the largest linear subspace contained in `H`, and `a`, `b` are determined by
  `H`.

*Route:* the union of the lines contained in `H` is a linear subspace `V`, closed in `E`; the
image of `H` in `E ⧸ V` is closed and contains no line, hence is discrete, and Mathlib's
`ZLattice` theory (`ZLattice.module_free`, `ZLattice.module_finite`, applied in the span of the
image) gives a basis. Mathlib's `AddSubgroup.dense_or_isCyclic` is the case `n = 1`.

Prove the description of continuous homomorphisms between the standard groups:

- every continuous additive homomorphism between real topological vector spaces is linear
  (Mathlib `AddMonoidHom.toRealLinearMap`);
- every continuous homomorphism `ℝ^n → 𝕋^m` is `Circle.exp ∘ L` coordinatewise for exactly one
  linear map `L : ℝ^n → ℝ^m`, and every continuous homomorphism `𝕋^n → 𝕋^m` is
  `z ↦ (∏_j z_j^(A i j))_i` for exactly one integer matrix `A`;
- every continuous homomorphism from a compact group to `ℝ^n` is trivial.

(Bourbaki, TG VII §1; Hewitt–Ross I, §9; Morris, Ch. 2.)

**Checks.**

- In `ℝ` the closed subgroups are `0`, `cℤ` with `c > 0`, and `ℝ`. The subgroup `ℤ + √2ℤ` is
  dense and not closed.
- In `ℝ²`, `H = ℤ × ℝ` has `a = b = 1` and `ℝ²/H ≅ 𝕋`; `H = ℤ²` has `a = 0`, `b = 2` and quotient
  `𝕋²`; the diagonal has `a = 1`, `b = 0` and quotient `ℝ`; `H = ℤ × 0` has `a = 0`, `b = 1` and
  quotient `𝕋 × ℝ`.
- The basis cannot always be the standard one: for the diagonal of `ℝ²` no subset of the standard
  basis spans `H`.

*Needs:* Mathlib `IsZLattice`, `ZLattice.module_free`, `ZLattice.module_finite`, `ZLattice.rank`,
`AddSubgroup.dense_or_isCyclic`, `AddMonoidHom.toRealLinearMap`, `Module.Basis`, `UnitAddCircle`,
`Circle.exp`.

### 0.6 Splitting lemmas and local isomorphisms

Prove, for a commutative topological group `G`:

- **Open divisible subgroups split** (`exists_continuousMulEquiv_prod_of_isOpen_of_divisible`). If
  `D ≤ G` is an open subgroup and `D` is divisible (every element of `D` is an `n`-th power in `D`
  for every `n ≥ 1`), there is an isomorphism of topological groups `G ≃ₜ* D × (G ⧸ D)` that
  restricts to `d ↦ (d, 1)` on `D`, and `G ⧸ D` is discrete. *Route:* the identity of `D` extends to
  a homomorphism `G → D` because a divisible abelian group is injective (Mathlib
  `Module.Baer.of_divisible`), and a homomorphism that is continuous on an open subgroup is
  continuous.
- **Free discrete quotients split.** If `q : G →ₜ* F` is surjective with open kernel and `F` is
  free abelian with the discrete topology, then `q` has a continuous homomorphic section and
  `G ≃ₜ* ker q × F` (Tau Ceti `ContinuousMulEquiv.kerProdOfRightInverse`).
- **Extension of local homomorphisms.** Let `E` be a finite-dimensional real normed space, `B` a
  convex symmetric neighbourhood of `0`, `L` a topological group, not necessarily commutative,
  and `φ₀ : B → L` continuous with `φ₀(x + y) = φ₀(x) φ₀(y)` whenever `x`, `y`, `x + y ∈ B`. Then
  there is exactly one continuous homomorphism `Multiplicative E →ₜ* L` extending `φ₀`.
- **Groups locally isomorphic to a vector group**
  (`exists_continuousMulEquiv_of_discrete_of_quotient`). Let `L` be a Hausdorff commutative
  topological group and `D ≤ L` a discrete subgroup with `L ⧸ D` isomorphic to `ℝ^p × 𝕋^q`. Then
  there are `a`, `b` with `a + b = p + q` and a discrete subgroup `Δ ≤ L` with
  `L ≃ₜ* ℝ^a × 𝕋^b × Δ`. *Route:* `L → L ⧸ D` is a local homeomorphism; a local inverse composed
  with the covering `ℝ^(p+q) → ℝ^p × 𝕋^q` is, on a small ball, a local homomorphism into `L`,
  because its defect takes values in `D` and is continuous; its extension `ℝ^(p+q) → L` is open
  with discrete kernel, so its range is an open subgroup isomorphic to `ℝ^a × 𝕋^b` by §0.5; that
  subgroup is divisible and splits.

(Tao, *Hilbert's fifth problem and related topics*, author's draft, Exercise 1.4.27(ii), for
connected commutative Lie groups and their divisibility.)

**Checks.**

- `2ℤ` is open in `ℤ` and not divisible, and `ℤ` is not isomorphic to `2ℤ × ℤ/2`.
- `L = ℝ`, `D = ℤ`: `L/D ≅ 𝕋`, so `p = 0`, `q = 1`, and the conclusion holds with `a = 1`,
  `b = 0`, `Δ` trivial. The pair `(a, b)` is not `(p, q)`.
- `L = ℝ × ℤ` and `D` generated by `(1, 1)`: `L/D ≅ ℝ`, and `L ≅ ℝ × ℤ` with `a = 1`, `b = 0`,
  `Δ ≅ ℤ`.
- For `E = ℝ`, `B = (−1, 1)`, `L = 𝕋` and `φ₀ = Circle.exp` on `B`, the extension is
  `Circle.exp`.
- The source must be a vector group. The local logarithm, from the neighbourhood
  `Circle.centeredArc (π/2)` of `1` in `𝕋` to `ℝ`, satisfies `φ₀(zw) = φ₀(z) + φ₀(w)` whenever
  `z`, `w`, `zw` lie in the arc, and it does not extend to a continuous homomorphism `𝕋 → ℝ`:
  the only one is trivial (§0.5).

*Needs:* §0.5; Mathlib `Module.Baer.of_divisible`, `QuotientGroup.mk'`, `Circle.exp`,
`ContinuousMulEquiv`; Tau Ceti `ContinuousMulEquiv.kerProdOfRightInverse`.

### 0.7 A discrete free subgroup with compact quotient

Prove `exists_discrete_free_subgroup_compactSpace_quotient`: a compactly generated locally
compact Hausdorff commutative group `G` has a discrete subgroup `N`, isomorphic to `ℤ^n` for some
`n`, with `G ⧸ N` compact.

*Route (Hewitt–Ross I, §9; Morris, Ch. 2).* Let `V` be a compact symmetric neighbourhood of `1`
generating `G`. `V²` is covered by finitely many translates `fV`, `f ∈ F`; with `A` the subgroup
generated by `F`, induction gives `Vⁿ ⊆ AV`, so `G = AV`. By induction on the number of
generators, a finitely generated subgroup `A` contains a discrete free subgroup `N` of finite
rank such that the closure of `A` has compact image in `G ⧸ N`: given `N'` for the first `r − 1`
generators, apply Weil's lemma (§0.3) to the image `b` of the last generator in `G ⧸ N'`. If the
closure of the subgroup generated by `b` is compact, take `N = N'`. Otherwise that subgroup is
discrete and infinite cyclic, and `N` is its preimage, discrete because `N'` is discrete and
`N/N'` is discrete in `G ⧸ N'`, and free as an extension of `ℤ` by a free group. Finally
`G ⧸ N` is the product of two compact sets.

**Checks.**

- For `G = ℝ^a × ℤ^b × K` with `K` compact, `N = ℤ^a × ℤ^b × 1` works, with `n = a + b`.
- `ℚ_p` has no nontrivial discrete subgroup, since every element is compact and the group is
  torsion-free, and it is not compact; it is not compactly generated (§0.2).
- For `G = 𝕋`, `N` is trivial and `n = 0`.

*Needs:* §§0.2, 0.3; Mathlib `DiscreteTopology`, `CompactSpace`, `QuotientGroup`.

## Layer 1: annihilators and exactness of duality

### 1.1 The dual group

Mathlib has `PontryaginDual` with `PontryaginDual.map`, `map_one`, `map_comp`, `map_mul`,
`mapHom`, and the instances listed in the Conventions. Add the following API.

- For an LCA group `G`, `PontryaginDual.eval : G →ₜ* PontryaginDual (PontryaginDual G)` and
  `PontryaginDual.evalEquiv : G ≃ₜ* PontryaginDual (PontryaginDual G)`, with naturality
  `map (map f) ∘ eval = eval ∘ f`. These package VonNeumannAlgebras Layer 11's theorems as
  declarations; no proof of duality is given here.
- `ContinuousMulEquiv.pontryaginDual : (G ≃ₜ* H) → (Ĥ ≃ₜ* Ĝ)`.
- `PontryaginDual.prodEquiv : PontryaginDual (G × H) ≃ₜ* PontryaginDual G × PontryaginDual H`,
  `χ ↦ (χ ∘ inl, χ ∘ inr)`, for arbitrary commutative topological groups (`exists_prodEquiv`
  states its existence with these components), and its finite-product
  form `PontryaginDual (∀ i, G i) ≃ₜ* ∀ i, PontryaginDual (G i)` for a finite index type.
  *Route:* a compact subset of a product lies in a product of compact sets.
- The duals of the standard groups: `PontryaginDual ℝ^n ≃ₜ* ℝ^n`, `PontryaginDual ℤ^n ≃ₜ* 𝕋^n`
  and `PontryaginDual 𝕋^n ≃ₜ* ℤ^n`, from BanachAlgebras A7.StandardDuals and `prodEquiv`. For a
  finite commutative group `F` with the discrete topology, `F̂` is finite of the same order and
  isomorphic to `F` (Mathlib `CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity`).
  Hence the dual of `ℝ^m × 𝕋^n × ℤ^k × F` is isomorphic to `ℝ^m × ℤ^n × 𝕋^k × F`.

(Hewitt–Ross I, §23.)

**Checks.**

- Under `γ_y(x) = e^(ixy)`, the character of `ℝ²` attached to `(y₁, y₂)` is
  `(x₁, x₂) ↦ e^(i(x₁y₁ + x₂y₂))`.
- For `F = ℤ/4`, `F̂` is cyclic of order `4`, generated by `j ↦ i^j`.
- The dual of `ℝ × ℤ/2` is isomorphic to `ℝ × ℤ/2`, and the dual of `ℝ × ℤ` to `ℝ × 𝕋`.

*Needs:* VonNeumannAlgebras Layer 11 (V11.DoubleDualEmbedding and the duality theorem);
BanachAlgebras A7.StandardDuals; Mathlib `PontryaginDual`, `PontryaginDual.map`,
`ContinuousMonoidHom.inl`, `ContinuousMonoidHom.inr`,
`CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity`; Tau Ceti
`TauCeti.circleEquivPontryaginDualInt`, `TauCeti.fourierPontryaginDualEquiv`.

### 1.2 Annihilators

For a commutative topological group `G` define

```lean
-- {χ | ∀ x ∈ S, χ x = 1}
def PontryaginDual.annihilator (S : Set G) : Subgroup (PontryaginDual G)
-- {x | ∀ χ ∈ T, χ x = 1}
def PontryaginDual.coannihilator (T : Set (PontryaginDual G)) : Subgroup G
```

written `S^⊥` and `T_⊥`. Prove:

- both are closed subgroups; both maps are antitone; `S ⊆ T_⊥ ↔ T ⊆ S^⊥`; `S^⊥` is the
  annihilator of the closure of the subgroup generated by `S`, and likewise for `T_⊥`;
  `(⋃ i, S i)^⊥ = ⨅ i, (S i)^⊥`.
- For a continuous homomorphism `f : G →ₜ* H`: `(f '' S)^⊥ = f̂⁻¹(S^⊥)` and
  `(f̂ '' T)_⊥ = f⁻¹(T_⊥)`.
- For an LCA group, `evalEquiv` maps `T_⊥` onto the annihilator of `T` in the dual of `Ĝ`.
- **The bi-annihilator theorem** (`coannihilator_annihilator`, `annihilator_coannihilator`). For
  an LCA group `G` and a subgroup `H ≤ G`,
  `(H^⊥)_⊥` is the closure of `H`; for a subgroup `Λ ≤ Ĝ`, `(Λ_⊥)^⊥` is the closure of `Λ`.
  *Route:* for `x` outside the closure of `H`, point separation in the LCA group `G ⧸ closure H`
  gives a character of `G` trivial on `H` and not at `x`. For the second statement apply the
  first to `Ĝ` and use the duality theorem to realize every character of `Ĝ` as an evaluation.
- Hence `H ↦ H^⊥` is an order-reversing bijection from the closed subgroups of `G` onto the
  closed subgroups of `Ĝ`, with inverse `Λ ↦ Λ_⊥`, and for closed subgroups
  `(H₁ ⊓ H₂)^⊥` is the closure of `H₁^⊥ ⊔ H₂^⊥`, while `(H₁ ⊔ H₂)^⊥ = H₁^⊥ ⊓ H₂^⊥`. The same
  holds for arbitrary families.

(Rudin, §2.1; Hewitt–Ross I, §§23–24; Deitmar–Echterhoff, §3.6.)

**Checks.**

- `G = ℤ`, `H = nℤ`: `H^⊥` is the group of `n`-th roots of unity in `𝕋`. `G = 𝕋`, `H` the
  `n`-th roots of unity: `H^⊥ = nℤ`.
- `G = ℝ`, `H = ℤ`: `H^⊥ = {γ_y : y ∈ 2πℤ}`.
- Closure is needed in the bi-annihilator theorem: for `H = ℚ ≤ ℝ`, `H^⊥` is trivial and
  `(H^⊥)_⊥ = ℝ`.
- Closure is needed in the formula for intersections: in `ℝ` with `H₁ = ℤ` and `H₂ = √2ℤ`,
  `H₁ ⊓ H₂ = 0` has annihilator `ℝ`, and `H₁^⊥ ⊔ H₂^⊥ = 2πℤ + √2πℤ` is dense and not closed.
- `G = ℤ/6` and `H` generated by `2`: `H^⊥` is the group of characters `j ↦ ζ^j` with
  `ζ² = 1`, of order `2`, the index of `H`.

*Needs:* §1.1; VonNeumannAlgebras Layer 11 (point separation and the duality theorem); Mathlib
`PontryaginDual`, `Subgroup.topologicalClosure`, `QuotientGroup`.

### 1.3 The dual of a quotient

For a locally compact commutative group `G` and a subgroup `H`, with `π = quotientMap H`, the
quotient homomorphism `G →ₜ* G ⧸ H`, prove `PontryaginDual.isClosedEmbedding_map_mk`:
`π̂ = map π` is a closed embedding of the dual of `G ⧸ H` into `Ĝ` with range `H^⊥`
(`range_map_mk`). Define the resulting isomorphism

```lean
def PontryaginDual.quotientEquivAnnihilator (H : Subgroup G) :
    PontryaginDual (G ⧸ H) ≃ₜ* PontryaginDual.annihilator (H : Set G)
```

Neither Hausdorffness of `G` nor closedness of `H` is used. *Route:* a character of `G` trivial
on `H` factors through `G ⧸ H`, continuously because the quotient map is open. The topologies
agree because every compact subset of `G ⧸ H` lies in the image of a compact subset of `G`
(§0.1), so uniform convergence on compact subsets of `G` gives uniform convergence on compact
subsets of `G ⧸ H`; the converse is continuity of `map π`.

Deduce that the dual does not see the failure of the Hausdorff property: for a locally compact
commutative group `G` with `N` the closure of `{1}`, every character is trivial on `N`, and
`map (QuotientGroup.mk' N)` is an isomorphism of topological groups from the dual of the
Hausdorff group `G ⧸ N` onto `Ĝ`.

(Rudin, Thm 2.1.2; Hewitt–Ross I, §23; Deitmar–Echterhoff, §3.6.)

**Checks.**

- `G = ℝ`, `H = ℤ`: the characters of `ℝ/ℤ` are `x ↦ e^(2πikx)`, `k ∈ ℤ`, and these are the
  `γ_y` with `y ∈ 2πℤ = ℤ^⊥`. The subspace topology of `2πℤ` in `ℝ` is discrete, as the dual of a
  compact group must be.
- `G = ℚ_p` with its standard character of conductor `ℤ_p` and `H = p^aℤ_p`: the dual of
  `ℚ_p/p^aℤ_p` is `p^(−a)ℤ_p`, compact, as the dual of a discrete group must be.
- For `H` dense in `G`, `G ⧸ H` is indiscrete, its dual is trivial, and `H^⊥` is trivial.
- For the reals with the indiscrete topology the closure of `{0}` is the whole group and the dual
  is trivial.

*Needs:* §§0.1, 1.2; Mathlib `PontryaginDual.map`, `QuotientGroup.mk'`,
`QuotientGroup.isOpenQuotientMap_mk`, `Topology.IsClosedEmbedding`.

### 1.4 Extension of characters and the dual of a subgroup

For an LCA group `G` and a closed subgroup `H` with inclusion `ι = inclusion H : H →ₜ* G`, prove
`PontryaginDual.isOpenQuotientMap_map_subtype`: restriction `ι̂ = map ι : Ĝ → Ĥ` is a surjective
open map with kernel `H^⊥`. In particular every continuous character of `H` extends to a
continuous character of `G`. Define the resulting isomorphism

```lean
def PontryaginDual.quotientAnnihilatorEquiv (H : Subgroup G) (hH : IsClosed (H : Set G)) :
    PontryaginDual G ⧸ PontryaginDual.annihilator (H : Set G) ≃ₜ* PontryaginDual H
```

*Route (Rudin, Thm 2.1.4; Deitmar–Echterhoff, Prop. 3.6.1).* Put `Γ = Ĝ` and `Λ = H^⊥`, closed
in `Γ`. By §1.3 applied to `Λ ≤ Γ`, the dual of `Γ ⧸ Λ` is the annihilator of `Λ` in the dual of
`Γ`, which under `evalEquiv` is `Λ_⊥ = H` (§1.2). Dualizing this isomorphism and applying the
duality theorem to the LCA group `Γ ⧸ Λ` gives `Γ ⧸ Λ ≃ₜ* Ĥ`, and the composite
`Γ → Γ ⧸ Λ → Ĥ` is restriction, by naturality of `eval`. The proof uses the duality theorem for
`G` and for `Γ ⧸ Λ` and no structure theory.

Prove also the elementary special case: a continuous character of an open subgroup of any
commutative topological group extends to the group, by divisibility of the circle
(Mathlib `Module.Baer.of_divisible`); no local compactness is needed.

**Checks.**

- `G = ℝ`, `H = ℤ`: restriction is `γ_y ↦ e^(iy)`, `ℝ → 𝕋`, an open surjection with kernel
  `2πℤ = ℤ^⊥`.
- `G = ℤ/4`, `H = 2ℤ/4`: the character of `H` with value `−1` at `2` extends to the characters
  with value `i` or `−i` at `1`.
- The identity `ℝ_d → ℝ` is injective and not an embedding, and the statement does not apply:
  its dual `ℝ → PontryaginDual ℝ_d` is injective with dense range and is not surjective: a
  continuous bijective homomorphism from the σ-compact group `ℝ` onto a compact group would be a
  homeomorphism (§0.1).
- Extension is not unique: the extensions of a character of `H` form a coset of `H^⊥`.

*Needs:* §§1.1–1.3; VonNeumannAlgebras Layer 11 (the duality theorem and its naturality); Mathlib
`IsOpenQuotientMap`, `Module.Baer.of_divisible`.

### 1.5 Compact, open and discrete

For an LCA group `G` and a closed subgroup `H`, prove:

- `H` is compact if and only if `H^⊥` is open; `H` is open if and only if `H^⊥` is compact
  (`isCompact_iff_isOpen_annihilator`, `isOpen_iff_isCompact_annihilator`).
  *Route:* if `H` is compact, `H^⊥` is the set of characters mapping `H` into
  `Circle.centeredArc (π/2)`, open in the compact-open topology; if `H` is open, `H^⊥` is the
  dual of the discrete group `G ⧸ H`. The converses follow by applying these to `H^⊥ ≤ Ĝ` and
  using §1.2.
- `H` is open of finite index if and only if `H^⊥` is finite, and then the order of `H^⊥` is the
  index of `H`. `G ⧸ H` is compact if and only if `H^⊥` is discrete.
- `G` is compact if and only if `Ĝ` is discrete; `G` is discrete if and only if `Ĝ` is compact.
  One direction of each is a Mathlib instance; the other follows from the duality theorem
  (`compactSpace_of_discreteTopology_dual`, `discreteTopology_of_compactSpace_dual`).
- `G` has a compact open subgroup if and only if `Ĝ` has one: the annihilator of a compact open
  subgroup is compact and open.

(Bruhat 1961, §9, p. 60, for compact subgroups and open annihilators; Jakobsen 2017,
Remark 5.10, p. 32, for compact quotients and discrete annihilators.)

**Checks.**

- `G = ℚ_p`, `H = p^aℤ_p`, compact and open: `H^⊥ = p^(−a)ℤ_p`, compact and open.
- `G = ℝ`, `H = ℤ`, not compact and not open: `H^⊥ = 2πℤ` is neither open nor compact, and
  `G ⧸ H` is compact while `H^⊥` is discrete.
- Closedness is needed: `ℚ ≤ ℝ` has trivial, hence compact, annihilator and is not open.
- `G = ℤ`, `H = nℤ` of index `n`: `H^⊥` has `n` elements.

*Needs:* §§1.2–1.4; Mathlib `Circle.centeredArc`, the instances `CompactSpace (PontryaginDual A)`
for discrete `A` and `DiscreteTopology (PontryaginDual A)` for compact `A`.

### 1.6 Duality of homomorphisms and exact sequences

Let `f : G →ₜ* H` be a continuous homomorphism of LCA groups. Prove:

- `ker f̂ = (range f)^⊥` and `ker f = (range f̂)_⊥`; hence the closure of `range f̂` is
  `(ker f)^⊥`. Consequently `f` has dense range if and only if `f̂` is injective, and `f` is
  injective if and only if `f̂` has dense range.
- `f` is strict if and only if `f̂` is strict, and then `range f̂ = (ker f)^⊥`
  (`isStrictMap_map_iff`, `range_map_eq_annihilator_ker`). *Route:* a strict
  `f` has closed range (§0.1) and factors as an open surjection followed by a closed embedding;
  §§1.3 and 1.4 dualize the two factors. The converse is the same statement for `f̂` with the
  duality theorem.
- `f` is a closed embedding if and only if `f̂` is an open surjection; `f` is an open surjection
  if and only if `f̂` is a closed embedding.
- If `f : A →ₜ* B` and `g : B →ₜ* C` are continuous homomorphisms of LCA groups with
  `Function.MulExact f g` and `g` strict, then `Function.MulExact ĝ f̂`.
- `PontryaginDual.isSES_map`: if `TopologicalGroup.IsSES f g` then `TopologicalGroup.IsSES ĝ f̂`.

(Hewitt–Ross I, §24; Armacost, Ch. 1; Moskowitz 1967, §2.)

**Checks.**

- The sequence `ℤ → ℝ → 𝕋`, with `n ↦ 2πn` and `Circle.exp`, is strict short exact. Its dual is
  `ℤ → ℝ → 𝕋`, `k ↦ k` and `y ↦ e^(2πiy)`: the same sequence up to the scaling of `ℝ` by `2π`.
- Strictness of `g` is needed for exactness of the dual. Take `A` trivial, `B = ℝ_d`, `C = ℝ` and
  `g` the identity, which is not strict; `MulExact f g` holds. In the dual sequence
  `ℝ → PontryaginDual ℝ_d → 1` the first map is not surjective.
- `f : ℤ → 𝕋`, `n ↦ e^(in)`, is injective with dense range and not strict; `f̂ : ℤ → 𝕋` is the
  same map, injective with dense range.

*Needs:* §§0.1, 1.1–1.4; Mathlib `TopologicalGroup.IsSES`, `Function.MulExact`,
`Topology.IsStrictMap`.

### 1.7 Products, direct sums, directed unions and projective limits

Infinite products and sums are covered by AnalyticNumberTheoryPartII §5.3h's duality of
restricted products: for LCA groups `G i` with open subgroups `H i`, compact for all but finitely
many `i`, the dual of `Πʳ i, [G i, H i]` is `Πʳ i, [Ĝ i, (H i)^⊥]`. That theorem is not restated.
Prove its two extreme cases as named corollaries:

- for compact `G i` and `H i = ⊤`: the dual of `∀ i, G i` is the direct sum of the discrete
  groups `PontryaginDual (G i)`, namely `Πʳ i, [PontryaginDual (G i), ⊥]` with its topology,
  which is discrete;
- for discrete `G i` and `H i = ⊥`: the dual of the direct sum `Πʳ i, [G i, ⊥]` is
  `∀ i, PontryaginDual (G i)` with the product topology.

Prove the algebraic statement in full generality: for arbitrary commutative topological groups
`G i`, every continuous character of `∀ i, G i` depends on finitely many coordinates, because the
preimage of `Circle.centeredArc (π/2)` contains a subgroup `∏_(i ∉ S) G i` with `S` finite.

Prove the duality between directed unions and projective limits.

- **Projective limits by compact subgroups** (`isClosedEmbedding_pi_mk_of_directed`). Let `G` be a
  Hausdorff topological group, not necessarily commutative or locally compact, and
  `K : ι → Subgroup G` a family of compact normal subgroups, directed for `≥`, with `⨅ i, K i = ⊥`.
  Then `x ↦ (x K i)_i` is a closed embedding of `G` into `∀ i, G ⧸ K i` whose range is the set of
  families `(y i)` with `y j ↦ y i` under `G ⧸ K j → G ⧸ K i` whenever `K j ≤ K i`. Every
  neighbourhood of `1` contains some `K i`.
- **Directed unions** (`isClosedEmbedding_restrict_of_directed`). Let `G` be a commutative
  topological group and `H : ι → Subgroup G` a family of open subgroups, directed for `≤`, with
  `⨆ i, H i = ⊤`. Then restriction `χ ↦ (χ|_(H i))_i` is a closed embedding of `Ĝ` into
  `∀ i, PontryaginDual (H i)` whose range is the set of families compatible under restriction.
  *Route:* a compatible family of continuous characters on open subgroups glues to a continuous
  character; a compact subset of `G` lies in one `H i`.
- **The two are dual.** For an LCA group `G` and a family `H i` as above, the subgroups
  `(H i)^⊥ ≤ Ĝ` are compact, directed for `≥`, with trivial intersection. Conversely for compact
  subgroups `K i ≤ G`, directed for `≥`, with trivial intersection, the `(K i)^⊥` are open,
  directed for `≤`, with union `Ĝ`. *Route:* §§1.2 and 1.5; the supremum of the open subgroups
  `(K i)^⊥` is open, hence closed, and its coannihilator is `⨅ i, K i`.

(Hewitt–Ross I, §23; Morris, Ch. 3 and Ch. 5.)

**Checks.**

- The dual of `ℕ → Circle` is the group of finitely supported integer sequences, discrete, and
  the dual of that group is `ℕ → Circle`.
- `ℤ_p = lim ℤ/pⁿ` with `K n = pⁿℤ_p`, compact with trivial intersection. In the dual, the
  discrete group `ℤ[1/p]/ℤ`, the annihilators `(K n)^⊥` are the subgroups of `pⁿ`-torsion,
  finite, increasing, with union the whole group.
- `ℚ_p = ⋃ p^(−n)ℤ_p` is a directed union of compact open subgroups, and its dual, `ℚ_p`, is the
  projective limit of the duals `ℚ_p/pⁿℤ_p` of these subgroups along the restriction maps.
- Trivial intersection is needed: for `G = 𝕋` and the single subgroup `K = {±1}`, the map
  `𝕋 → 𝕋/K` is not injective.

*Needs:* §§0.1, 1.2–1.5; AnalyticNumberTheoryPartII §5.3h; Mathlib `RestrictedProduct`,
`Directed`, `Topology.IsClosedEmbedding`.

### 1.8 Metrizability and σ-compactness

For an LCA group `G` prove:

- `G` is metrizable if and only if `Ĝ` is σ-compact; `G` is σ-compact if and only if `Ĝ` is
  metrizable (`metrizableSpace_iff_sigmaCompactSpace_dual`,
  `sigmaCompactSpace_iff_metrizableSpace_dual`). *Route:* if `(U n)` is a countable basis of
  neighbourhoods of `1`, the sets `{χ | χ '' U n ⊆ closure (Circle.centeredArc (π/4))}` are compact
  and cover `Ĝ`. Conversely a locally compact σ-compact space has a sequence of compact sets such
  that every compact set lies in one of them, so the compact-open topology of the dual of `Ĝ` has a
  countable basis of neighbourhoods of `1`, and `G` is isomorphic to that dual. A first countable
  topological group is metrizable.
- `G` is second countable if and only if `Ĝ` is second countable, and if and only if `G` is
  both metrizable and σ-compact.
- A compact `G` is metrizable if and only if `Ĝ` is countable; a discrete `G` is countable if
  and only if `Ĝ` is metrizable.

(Hewitt–Ross I, §24; Morris, Ch. 5.)

**Checks.**

- `ℝ_d` is metrizable and not σ-compact; its dual is compact, hence σ-compact, and not
  metrizable.
- `ℝ`, `ℤ`, `𝕋`, `ℚ_p` are second countable, and so are their duals.
- `(ℤ/2)^I` for uncountable `I` is compact and not metrizable; its dual, the direct sum of `I`
  copies of `ℤ/2`, is uncountable.

*Needs:* §1.1; VonNeumannAlgebras Layer 11 (the duality theorem); Mathlib
`ContinuousMonoidHom.locallyCompactSpace_of_hasBasis`, `SigmaCompactSpace`,
`TopologicalSpace.MetrizableSpace`, `SecondCountableTopology`,
`IsUniformGroup.uniformity_countably_generated`, `UniformSpace.metrizableSpace`.

## Layer 2: structure theory

### 2.1 Compact groups with finitely generated dual

Let `K` be a compact Hausdorff commutative group. Prove that the following are equivalent
(`hasNoSmallSubgroups_iff_fg_dual` is (1) ⇔ (3), `hasNoSmallSubgroups_iff_torus_prod_finite` is
(1) ⇔ (4)):

1. `K` has no small subgroups;
2. `K` is isomorphic to a closed subgroup of `𝕋^k` for some `k`;
3. the discrete group `K̂` is finitely generated;
4. `K` is isomorphic to `𝕋^n × F` for some `n` and some finite group `F`.

*Route:* (1 ⇒ 2) let `U` be a neighbourhood of `1` containing no nontrivial subgroup; by point
separation the open sets `{x | χ x ≠ 1}` cover the compact set `K ∖ interior U`, so finitely many
characters `χ₁, …, χ_k` have `⋂ ker χ_j ⊆ U`, hence trivial, and `(χ_j)_j` is an injective
continuous homomorphism of a compact group, a closed embedding. (2 ⇒ 3) by §1.4 the dual of a
closed subgroup of `𝕋^k` is a quotient of `ℤ^k`. (3 ⇒ 4) a finitely generated abelian group is
`ℤ^n × F` (Mathlib `AddCommGroup.equiv_free_prod_directSum_zmod`), its dual is `𝕋^n × F̂` by
§1.1, and `K` is the dual of `K̂`. (4 ⇒ 1) is §0.4.

Deduce:

- a closed subgroup of `𝕋^k` is isomorphic to `𝕋^n × F` with `n ≤ k`, and a Hausdorff quotient
  of `𝕋^k` is isomorphic to `𝕋^n` with `n ≤ k`;
- for every compact Hausdorff commutative group `K`, the subgroups `A_⊥ ≤ K` (§1.2), for `A` a
  finitely generated subgroup of `K̂`, are compact, directed for `≥`, have trivial intersection,
  and each `K ⧸ A_⊥` is isomorphic to some `𝕋^n × F`, its dual being `(A_⊥)^⊥ = A`. By §1.7, `K`
  is the projective limit of the groups `K ⧸ A_⊥`, and every neighbourhood of `1` contains some
  `A_⊥`.

(Hewitt–Ross I, §§24–25; Morris, Ch. 5; Deitmar–Echterhoff, Ch. 4.)

**Checks.**

- `K = ℤ_p`: the dual `ℤ[1/p]/ℤ` is not finitely generated, and `ℤ_p` has small subgroups. For
  `A` generated by `p^(−n)`, `A_⊥ = pⁿℤ_p` and `K ⧸ A_⊥ = ℤ/pⁿ`.
- `K` the dual of the discrete group `ℚ`: for `A = (1/n)ℤ`, `K ⧸ A_⊥ ≅ 𝕋`, and `K` is the
  projective limit of circles along the maps `z ↦ z^m`. `ℚ` is not finitely generated, so `K` has
  small subgroups.
- For `K = 𝕋 × ℤ/2` the dual is `ℤ × ℤ/2`, generated by two elements.

*Needs:* §§0.4, 1.1, 1.4, 1.7; VonNeumannAlgebras Layer 11 (point separation and the duality
theorem); Mathlib `AddCommGroup.equiv_free_prod_directSum_zmod`.

### 2.2 The principal structure theorem

Prove `exists_continuousMulEquiv_real_int_compact`: a compactly generated LCA group `G` is
isomorphic to `ℝ^a × ℤ^b × K` for some `a`, `b` and a compact subgroup `K ≤ G`.

*Route.* By §0.7 there is a discrete subgroup `N ≅ ℤ^n` with `G ⧸ N` compact. In `Ĝ`, the
annihilator `N^⊥` is the dual of `G ⧸ N` (§1.3), hence discrete, and `Ĝ ⧸ N^⊥` is the dual of
`N` (§1.4), hence isomorphic to `𝕋^n` (§1.1). By §0.6, `Ĝ` is isomorphic to `ℝ^a × 𝕋^b × Δ` with
`Δ` discrete and `a + b = n`. By the duality theorem and §1.1, `G` is isomorphic to the dual of
that group, `ℝ^a × ℤ^b × Δ̂`, and `Δ̂` is compact.

The route is not circular. The duality theorem is VonNeumannAlgebras Layer 11's, proved there
from the Plancherel theorem for the commutative C*-algebra `C*_r(G)` with no structure theory.
§§1.3 and 1.4 use that theorem and Layer 0. §§0.6 and 0.7 use no characters. Rudin, Ch. 2, and
Deitmar–Echterhoff, Ch. 3–4, take the same route. Hewitt–Ross (§9, then §24) and Morris prove
the structure theorem first, by a longer argument inside the group, and deduce the duality
theorem from it; that order is not followed.

Prove the uniqueness statements: in any isomorphism `G ≃ₜ* ℝ^a × ℤ^b × K` with `K` compact, the
image of `1 × 1 × K` is `compactElements G`, which is therefore compact
(`isCompact_compactElements`) and the largest compact subgroup of `G`; `a` and `b` are determined
by `G` (`eq_of_continuousMulEquiv_real_int_compact`); and the number `n` of §0.7 is `a + b` for
every choice of `N`. Deduce that a connected LCA group is isomorphic to `ℝ^a × K` with `K`
compact and connected.

(Rudin, §2.4; Hewitt–Ross I, §9; Deitmar–Echterhoff, §4.2; Morris, Ch. 4.)

**Checks.**

- `G = ℝ × 𝕋`: `a = 1`, `b = 0`, `K = 0 × 𝕋`. The factor `ℝ` is not canonical:
  `{(t, e^(it)) : t ∈ ℝ}` is another closed subgroup complementary to `K`.
- A finitely generated discrete group is compactly generated, with `a = 0` and `K` finite: the
  theorem contains the statement that it is `ℤ^b × K`.
- `ℚ_p` is not compactly generated and is not of this form: its compact elements are all of
  `ℚ_p`, which is not compact.
- `G = ℝ^×`, the nonzero reals: `a = 1`, `b = 0`, `K = {±1}`.

*Needs:* §§0.3, 0.6, 0.7, 1.1, 1.3, 1.4; VonNeumannAlgebras Layer 11 (the duality theorem).

### 2.3 Injectivity, projectivity and splitting

Prove, for LCA groups:

- **Projectivity of `ℝ^n` and of free discrete groups** (`exists_lift_real_free`). Let `p : A →ₜ* B`
  be a surjective open homomorphism of LCA groups and `φ : P →ₜ* B` a continuous homomorphism, where
  `P` is `ℝ^n`, or a free abelian group with the discrete topology, or a product of the two. Then
  there is a continuous homomorphism `ψ : P →ₜ* A` with `p ∘ ψ = φ`. *Route for `P = ℝ`:* the fibre
  product `E = {(x, t) | p x = φ t}` is a closed subgroup of `A × ℝ` and its projection `q` to `ℝ`
  is open and surjective. An open compactly generated subgroup `E'` of `E` maps onto an open
  subgroup of `ℝ`, that is onto `ℝ`. Write `E' ≅ ℝ^a × ℤ^b × K` (§2.2). `q` is trivial on `K`, takes
  countably many values on `ℤ^b`, and is linear on `ℝ^a` (§0.5); so it is nonzero on `ℝ^a`, and a
  linear section of it composed with `E → A` is `ψ`.
- **Injectivity of `ℝ^n` and of tori** (`exists_extension_real_torus`). Let `H` be a closed subgroup
  of an LCA group `G` and `f : H →ₜ* J` a continuous homomorphism, where `J` is `ℝ^n`, or `𝕋^I` for
  an arbitrary index type `I`, or a product of the two. Then `f` extends to a continuous
  homomorphism `G →ₜ* J`. *Route:* for `J = 𝕋` this is §1.4, and a product of injective groups is
  injective. For `J = ℝ`, dualize: `f̂ : ℝ → Ĥ` lifts along the open surjection `Ĝ → Ĥ` of §1.4 by
  projectivity, and the dual of the lift restricts to `f` on `H` by naturality of `eval`.
- **Vector subgroups and tori are direct factors** (`exists_complement_of_real_torus`). If `V` is a
  closed subgroup of an LCA group `G` and `V` is isomorphic to `ℝ^n × 𝕋^I`, there is a closed
  subgroup `G' ≤ G` with `V × G' ≃ₜ* G` by multiplication.
- **Sections** (`exists_section_real_free`). If `q : G →ₜ* P` is a surjective open homomorphism of
  LCA groups with `P` as in the first item, then `q` has a continuous homomorphic section and
  `G ≃ₜ* ker q × P` (Tau Ceti `ContinuousMulEquiv.kerProdOfRightInverse`).

Prove the consequences for a continuous homomorphism `ν : G →ₜ* Multiplicative ℝ` of an LCA
group:

- if `ν` is strict, its range is closed, hence trivial, infinite cyclic or everything (§0.5), and
  `G ≃ₜ* ker ν × range ν`;
- if `G` is σ-compact and the range of `ν` is closed, `ν` is strict (§0.1);
- `ν` is a proper map if and only if it is strict and `ker ν` is compact; in that case
  `ker ν = compactElements G` (`ker_eq_compactElements_of_isProperMap`), and `Ĝ` is isomorphic to
  the product of the discrete group `PontryaginDual (ker ν)` and the dual of the range.

State the last three also for a continuous map `N : G → ℝ` with `N (x * y) = N x * N y` and
`0 < N x`, through `ν = Real.log ∘ N`; when `ν` is strict the range of `N` is trivial, or
`{qⁿ : n ∈ ℤ}` for one `q > 1`, or the set of all positive reals.

(Moskowitz 1967, §3; Armacost, Ch. 6; Hewitt–Ross I, §§24–25; Weil, *Basic Number Theory*,
Ch. VII §3, for groups with a proper homomorphism to the positive reals.)

**Checks.**

- The identity `ℝ_d → ℝ` is surjective, not open, and has no continuous homomorphic section:
  a continuous homomorphism from the connected group `ℝ` to a discrete group is trivial.
  Openness of `p` and `q` is needed.
- `𝕋` is not projective: the identity of `𝕋` does not lift along `Circle.exp : ℝ → 𝕋`, since
  every continuous homomorphism `𝕋 → ℝ` is trivial.
- `ℤ` is not injective: `2ℤ → ℤ`, `2n ↦ n`, does not extend to `ℤ`.
- `ν : ℝ × 𝕋 → ℝ`, the first projection, is proper with kernel `0 × 𝕋`. `ν : ℝ² → ℝ`, the first
  projection, is strict and not proper, and still splits. `ν : ℤ² → ℝ`, `(m, n) ↦ m + √2n`, is
  injective with dense range, not strict, and its range is not closed.
- `G = ℝ^×` with `N = |·|`: the kernel is `{±1}` and `G ≅ {±1} × ℝ`. `G = ℚ_p^×` with
  `N = |·|_p`: the range is `{pⁿ}`, the kernel is `ℤ_p^×`, compact, and `G ≅ ℤ_p^× × ℤ`.

*Needs:* §§0.1, 0.5, 0.6, 1.1, 1.4, 2.2; VonNeumannAlgebras Layer 11 (the duality theorem and
its naturality); Mathlib `isProperMap_iff_isClosedMap_and_compact_fibers`, `Real.log`; Tau Ceti
`ContinuousMulEquiv.kerProdOfRightInverse`.

### 2.4 The decomposition ℝ^a × G₁

Prove `exists_continuousMulEquiv_real_prod`: every LCA group `G` has a closed subgroup `G₁` with
a compact subgroup `K ≤ G₁` open in `G₁`, and a number `a`, such that `G ≃ₜ* ℝ^a × G₁`.

*Route:* an open compactly generated subgroup `G'` (§0.2) is `ℝ^a × ℤ^b × K` (§2.2), so `G` has
the open subgroup `ℝ^a × K`. The closed subgroup `V ≅ ℝ^a` is a direct factor of `G` (§2.3),
`G ≃ₜ* V × G₁`; then `G₁ ⊓ G' ≅ G' ⧸ V ≅ ℤ^b × K` is open in `G₁`, and its subgroup of compact
elements is compact and open in it.

Prove:

- every LCA group has an open subgroup isomorphic to `ℝ^a × K` with `K` compact;
- the identity component of `G` is `ℝ^a × C`, with `C` the identity component of `G₁`, which is
  compact and connected;
- `a` is determined by `G` (`eq_of_continuousMulEquiv_real_prod`): the quotient of the identity
  component by its subgroup of compact elements is isomorphic to `ℝ^a`;
- the following are equivalent: `a = 0`; `G` has a compact open subgroup; the identity component
  of `G` is compact; `Ĝ` has a compact open subgroup. A totally disconnected LCA group has a
  compact open subgroup.

(Rudin, Thm 2.4.1; Hewitt–Ross I, §24; Morris, Ch. 6; Deitmar–Echterhoff, §4.2.)

**Checks.**

- `ℚ_p`: `a = 0`, with compact open subgroup `ℤ_p`. `ℝ × ℚ_p`: `a = 1`.
- `ℂ^×` is isomorphic to `ℝ × 𝕋` by `z ↦ (log |z|, z/|z|)`: `a = 1`, `G₁ = 𝕋`.
- `ℝ_d`: `a = 0`, and `G₁ = ℝ_d` has the trivial subgroup as compact open subgroup.
- An infinite-dimensional real Hilbert space is a commutative topological group that is not
  locally compact, and it has no open subgroup of the form `ℝ^a × K` with `K` compact.

*Needs:* §§0.2, 0.3, 1.5, 2.2, 2.3; Mathlib `Subgroup.connectedComponentOfOne`.

### 2.5 Groups with no small subgroups

For an LCA group `G` prove that the following are equivalent
(`hasNoSmallSubgroups_iff_real_torus_discrete` is (1) ⇔ (3),
`hasNoSmallSubgroups_iff_isCompactlyGeneratedGroup_dual` is (1) ⇔ (4)):

1. `G` has no small subgroups;
2. `G` has an open subgroup isomorphic to `ℝ^m × 𝕋^n` for some `m`, `n`;
3. `G` is isomorphic to `ℝ^m × 𝕋^n × D` for some `m`, `n` and a discrete subgroup `D ≤ G`;
4. `Ĝ` is compactly generated;
5. there are `d` and a `ChartedSpace (EuclideanSpace ℝ (Fin d)) G` for which `G` is a
   `LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin d)) ∞ G`.

*Route:* (1 ⇒ 2) with `G ≃ₜ* ℝ^a × G₁` and `K ≤ G₁` compact open (§2.4), `K` has no small
subgroups, so `K ≅ 𝕋^n × F` (§2.1), and `ℝ^a × 𝕋^n` is open in `G`. (2 ⇒ 3) is §0.6, the open
subgroup being divisible. (3 ⇒ 1) is §0.4. (3 ⇒ 4) the dual is `ℝ^m × ℤ^n × D̂` with `D̂` compact.
(4 ⇒ 3) apply §2.2 to `Ĝ` and dualize. (3 ⇒ 5) the open subgroup `ℝ^m × 𝕋^n` is a Lie group and
its charts translate to `G`. (5 ⇒ 1) is §0.4: a Lie group has no small subgroups. (5 ⇒ 2) also
holds directly: the exponential of the commutative Lie group `G` is a continuous open homomorphism
from its Lie algebra, a finite-dimensional real normed space, with discrete kernel and with range
the identity component (Tau Ceti `TauCeti.lieExpAddMonoidHom`, `TauCeti.isOpenMap_lieExp`,
`TauCeti.range_lieExp`, `TauCeti.discreteTopology_ker_lieExpAddMonoidHom`), so the identity
component is an open subgroup isomorphic to the quotient of that space by a discrete subgroup,
which is `ℝ^m × 𝕋^n` by §0.5.

Prove:

- by duality: an LCA group is compactly generated if and only if its dual has no small
  subgroups (`isCompactlyGeneratedGroup_iff_hasNoSmallSubgroups_dual`);
- `m`, `n` and the isomorphism class of `D` are determined by `G`: the identity component is
  `ℝ^m × 𝕋^n`, and `D ≅ G ⧸ G₀`;
- a closed subgroup of an LCA group with no small subgroups has none, and so has the quotient by a
  closed subgroup (`hasNoSmallSubgroups_quotient`). *Route for quotients:* the composite of the
  covering `ℝ^(m+n) → ℝ^m × 𝕋^n`, the open inclusion into `G` and the quotient map `G → G ⧸ C` is
  open, so its range is an open subgroup isomorphic to a quotient of `ℝ^(m+n)` by a closed subgroup,
  which is `ℝ^p × 𝕋^q` (§0.5).

(Morris, Ch. 6; Hewitt–Ross I, §§9 and 24; Deitmar–Echterhoff, Cor. 4.2.5–4.2.6.)

**Checks.**

- `ℝ_d` is discrete, so it has no small subgroups, with `m = n = 0` and `D = ℝ_d`; its dual is
  compact, hence compactly generated.
- The dual of the discrete group `ℚ` is compact and has small subgroups; `ℚ` is not compactly
  generated.
- `ℚ_p` is its own dual, has small subgroups and is not compactly generated.
- Closedness is needed for quotients: `ℝ ⧸ ℚ` is indiscrete, and its only neighbourhood of the
  identity is the whole group.
- `G = ℝ × ℤ`: `m = 1`, `n = 0`, `D ≅ ℤ`, and the dual `ℝ × 𝕋` is generated by the compact set
  `[−1, 1] × 𝕋`.

*Needs:* §§0.4, 0.5, 0.6, 1.1, 2.1, 2.2, 2.4; VonNeumannAlgebras Layer 11 (the duality theorem);
Mathlib `LieGroup`, `ChartedSpace`; Tau Ceti `TauCeti.lieExpAddMonoidHom`,
`TauCeti.isOpenMap_lieExp`, `TauCeti.range_lieExp`,
`TauCeti.discreteTopology_ker_lieExpAddMonoidHom`.

### 2.6 Elementary groups; closed subgroups and quotients

An LCA group is *elementary* (`IsElementary`) when it is compactly generated and has no small
subgroups. Prove:

- `G` is elementary if and only if `G ≃ₜ* ℝ^m × 𝕋^n × ℤ^k × F` for some `m`, `n`, `k` and a
  finite group `F` (`isElementary_iff`);
- `G` is elementary if and only if `Ĝ` is, and the dual of `ℝ^m × 𝕋^n × ℤ^k × F` is isomorphic
  to `ℝ^m × 𝕋^k × ℤ^n × F`;
- classification (`eq_of_continuousMulEquiv_elementary`): if
  `ℝ^m × 𝕋^n × ℤ^k × F ≃ₜ* ℝ^m' × 𝕋^n' × ℤ^k' × F'` then `m = m'`, `n = n'`, `k = k'` and
  `F ≃* F'`. *Route:* the identity component is `ℝ^m × 𝕋^n`, its compact elements
  are `𝕋^n`, the component group is `ℤ^k × F` with torsion subgroup `F`; `𝕋^n ≃ₜ* 𝕋^n'` gives
  `ℤ^n ≃* ℤ^n'` on duals, and a continuous isomorphism `ℝ^m ≃ₜ* ℝ^m'` is linear.

Prove for a closed subgroup `H` of an LCA group `G`:

- if `G` is compactly generated, so are `H` (`isCompactlyGeneratedGroup_subgroup`) and `G ⧸ H`.
  *Route for `H`:* `Ĥ ≅ Ĝ ⧸ H^⊥` (§1.4)
  is a Hausdorff quotient of a group with no small subgroups, so has none (§2.5).
- if `G ≃ₜ* ℝ^a × ℤ^b × K` with `K` compact, then `H ≃ₜ* ℝ^a' × ℤ^b' × (H ⊓ K)` with `a' ≤ a`
  and `a' + b' ≤ a + b`, and `G ⧸ H ≃ₜ* ℝ^a'' × ℤ^b'' × K''` with `K''` compact, `a'' ≤ a` and
  `b'' ≤ b`. Here `K` is the subgroup `compactElements G`. *Route:* the image of `H` in
  `G ⧸ K ≅ ℝ^a × ℤ^b` is closed, because `G → G ⧸ K` is a closed map, and is a closed subgroup of
  `ℝ^(a+b)` whose largest linear subspace lies in `ℝ^a` (§0.5); the map from `H` onto that image
  is closed, hence open, so `H ⧸ (H ⊓ K)` is isomorphic to the image, and `H → H ⧸ (H ⊓ K)`
  splits by §2.3. For the quotient, `G ⧸ H` is compactly
  generated, so §2.2 applies to it; the composite `G → G ⧸ H → ℝ^a'' × ℤ^b''` is surjective and
  trivial on `K`. Its component to `ℤ^b''` is trivial on the connected group `ℝ^a`, so `ℤ^b`
  maps onto `ℤ^b''`. Its component to `ℝ^a''` maps `ℝ^a` onto a linear subspace `W` (§0.5), and
  `ℝ^a'' ⧸ W` is the image of `ℤ^b`, a countable real vector space, so `W = ℝ^a''`.
- if `G` is elementary, so are `H` and `G ⧸ H` (`isElementary_subgroup_and_quotient`).

The groups `ℝ^k × ℤ^p × 𝕋^q × F` that HilbertModules/HeisenbergImprimitivity takes as standing
hypothesis are the elementary groups.

(Morris, Ch. 6; Hewitt–Ross I, §9; Armacost, Ch. 2.)

**Checks.**

- `G = ℝ²`, `H = ℤ × ℝ`: `a' = b' = 1`, and `G ⧸ H ≅ 𝕋` with `a'' = b'' = 0`.
- `G = ℝ × ℤ` and `H` generated by `(1, 1)`: `G ⧸ H ≅ ℝ` with `(a'', b'') = (1, 0)`, so `b''`
  can be smaller than `b` while `a''` is not.
- `ℝ × 𝕋` and `ℝ²` are not isomorphic: `(m, n)` is `(1, 1)` and `(2, 0)`.
- The order of `F` does not classify: `ℤ/4` and `ℤ/2 × ℤ/2` are elementary, of the same order,
  and not isomorphic.
- Commutativity is needed for closed subgroups: in the discrete free group on two generators the
  commutator subgroup is closed and not finitely generated.
- `ℤ ≤ ℝ`: `ℝ` has `(a, b) = (1, 0)` and `ℤ` has `(a', b') = (0, 1)`, so `b' ≤ b` is false while
  `a' + b' ≤ a + b` holds.

*Needs:* §§0.1, 0.2, 0.3, 0.5, 1.1, 1.4, 2.2, 2.3, 2.5; VonNeumannAlgebras Layer 11 (the duality
theorem).

### 2.7 Approximation by elementary groups

For a compactly generated LCA group `Γ`, let `𝒩(Γ)` be the set of compact subgroups `N ≤ Γ` such
that `Γ ⧸ N` is elementary. Prove:

- `N ∈ 𝒩(Γ)` if and only if `N` is compact and `N^⊥` is compactly generated;
- `𝒩(Γ)` is closed under finite intersections, and contains every compact subgroup that contains
  one of its members;
- every neighbourhood of `1` in `Γ` contains a member of `𝒩(Γ)` (`exists_isElementary_quotient`),
  and `⨅ N ∈ 𝒩(Γ), N = ⊥`;
- `Γ → ∀ N : 𝒩(Γ), Γ ⧸ N` is a closed embedding whose range is the set of compatible families:
  `Γ` is the projective limit of its elementary quotients by compact subgroups (§1.7).

*Route:* with `Γ ≃ₜ* ℝ^a × ℤ^b × K` (§2.2), every compact subgroup lies in `K`, and for a
finitely generated `A ≤ K̂` the subgroup `A_⊥ ≤ K` belongs to `𝒩(Γ)` by §2.1; these have trivial
intersection. `Γ ⧸ (N₁ ⊓ N₂)` embeds as a closed subgroup of `Γ ⧸ N₁ × Γ ⧸ N₂` (§0.1, the maps
being proper), and §2.6 applies.

Deduce for an arbitrary LCA group `G`: `G` is the directed union of its open compactly generated
subgroups (§0.2), each of which is such a projective limit; and for every neighbourhood `U` of
`1` there are an open subgroup `Γ ≤ G` and a compact subgroup `N ≤ Γ` contained in `U` with
`Γ ⧸ N` elementary.

(Hewitt–Ross I, §9 and §24; Bruhat 1961, §§1–2 and §9, pp. 60–61; Deitmar–Echterhoff, §4.2.)

**Checks.**

- `Γ = ℤ_p`: `𝒩(Γ)` is the set of subgroups `pⁿℤ_p`, the quotients are `ℤ/pⁿ`.
- `Γ = ℝ × ℤ_p`: the quotients are `ℝ × ℤ/pⁿ`.
- `Γ` the dual of discrete `ℚ`: `((1/n)ℤ)_⊥ ∈ 𝒩(Γ)` with quotient `𝕋`, and the trivial subgroup
  is not in `𝒩(Γ)`.
- `G = ℚ_p` is the union of the compact open subgroups `p^(−n)ℤ_p`, and has no compact subgroup
  with elementary quotient: a compact subgroup `N` is trivial or some `pⁿℤ_p`, and `ℚ_p ⧸ N` is
  `ℚ_p` or a discrete group that is not finitely generated. The passage to open compactly
  generated subgroups is needed.
- If `Γ` is elementary, `⊥ ∈ 𝒩(Γ)` and the limit is `Γ`.

*Needs:* §§0.1, 0.2, 1.3, 1.7, 2.1, 2.2, 2.5, 2.6.

## Layer 3: connectedness, torsion and divisibility

### 3.1 The identity component and the compact elements

For an LCA group `G` prove:

- `compactElements G` is a closed subgroup (`isClosed_compactElements`). *Route:* with
  `G ≃ₜ* ℝ^a × G₁` and `K ≤ G₁` compact open (§2.4), the compact elements are `1 × B` where `B` is
  the preimage in `G₁` of the torsion subgroup of the discrete group `G₁ ⧸ K` (§0.3), an open
  subgroup of `G₁`.
- The identity component `Subgroup.connectedComponentOfOne G` is the intersection of the open
  subgroups of `G`. *Route:* an open subgroup is closed and so contains the identity component
  (Tau Ceti `Subgroup.connectedComponentOfOne_le_of_isOpen`).
  With `G ≃ₜ* ℝ^a × G₁` and `K ≤ G₁` compact open (§2.4), the open subgroups of `G` contained in
  `ℝ^a × K` are the `ℝ^a × U` with `U` an open subgroup of `K`, and the identity component of `G`
  is `ℝ^a × K₀`. In the compact group `K` the identity component is the intersection of the
  clopen sets containing `1` (Mathlib `connectedComponent_eq_iInter_isClopen`), and each of them
  contains an open subgroup (Mathlib
  `IsTopologicalGroup.exist_openSubgroup_sub_clopen_nhds_of_one`).
- `PontryaginDual.annihilator_connectedComponentOfOne`: the annihilator of the identity component of
  `G` is `compactElements Ĝ`, and the annihilator of `compactElements G` is the identity component
  of `Ĝ` (`annihilator_compactElements`). *Route:* for compact `G`, the annihilator of an open
  subgroup is finite and the coannihilator of a finite subgroup is open (§1.5), so the annihilator
  of the intersection of the open subgroups is the union of the finite subgroups of `Ĝ`, its torsion
  subgroup. For general `G` reduce to the compact open subgroup `K` of `G₁` by §2.4, §1.3 and §1.4:
  a character of `G₁` is a compact element if and only if its restriction to `K` has finite order.

Deduce:

- `G` is connected if and only if `Ĝ` has no compact subgroup other than the trivial one; `G`
  is totally disconnected if and only if every element of `Ĝ` is compact.
- For compact `G`: the annihilator of the identity component is `CommGroup.torsion Ĝ`; `G` is
  connected if and only if `Ĝ` is torsion-free (`connectedSpace_iff_isMulTorsionFree_dual`); `G`
  is totally disconnected if and only if `Ĝ` is a torsion group
  (`totallyDisconnectedSpace_iff_torsion_dual`).
- For discrete `G`: `Ĝ` is connected if and only if `G` is torsion-free; `Ĝ` is totally
  disconnected if and only if `G` is a torsion group.

(Hewitt–Ross I, §24; Rudin, §2.5; Morris, Ch. 5; Armacost, Ch. 3.)

**Checks.**

- `G = ℝ`: connected, and `ℝ̂ ≅ ℝ` has no nontrivial compact subgroup. `G = ℝ × 𝕋`: connected,
  with dual `ℝ × ℤ`.
- `G = ℚ_p`: totally disconnected, and every element of the dual `ℚ_p` is compact.
- `G = 𝕋`: connected, with torsion-free dual `ℤ`. `G = ℤ_p`: totally disconnected, with dual the
  torsion group `ℤ[1/p]/ℤ`. `G = 𝕋 × ℤ/2`: the identity component is `𝕋 × 0`, of index `2`, and
  the torsion subgroup of the dual `ℤ × ℤ/2` has order `2`.
- The dual of discrete `ℚ` is connected because `ℚ` is torsion-free.
- `G = ℤ`: totally disconnected, and every element of `𝕋` is compact although only the roots of
  unity have finite order. "Compact element" cannot be replaced by "element of finite order"
  outside discrete duals.

*Needs:* §§0.3, 1.2–1.5, 2.4; Mathlib `Subgroup.connectedComponentOfOne`, `CommGroup.torsion`,
`connectedComponent_eq_iInter_isClopen`,
`IsTopologicalGroup.exist_openSubgroup_sub_clopen_nhds_of_one`; Tau Ceti
`Subgroup.connectedComponentOfOne_le_of_isOpen`.

### 3.2 Torsion and divisibility

For an LCA group `G` and `n ≥ 1` write `G[n]` for the kernel and `G^(n)` for the range of
`x ↦ xⁿ`, whose dual is `χ ↦ χⁿ`. Prove:

- `(G^(n))^⊥ = Ĝ[n]`, and `(G[n])^⊥` is the closure of `Ĝ^(n)`
  (`annihilator_torsion_pow`, §1.6).
- `Ĝ` is torsion-free if and only if `G^(n)` is dense in `G` for every `n ≥ 1`. In particular
  the dual of a divisible group is torsion-free.
- `xⁿ = 1` for all `x ∈ G` if and only if `χⁿ = 1` for all `χ ∈ Ĝ`.
- For compact `G`, the following are equivalent: `G` is divisible; `G` is connected; `Ĝ` is
  torsion-free. *Route:* `G^(n)` is compact, hence closed; and §3.1.
- For discrete `G`: `G` is divisible if and only if `Ĝ` is torsion-free; `G` is torsion-free if
  and only if `Ĝ` is divisible.

(Hewitt–Ross I, §24; Armacost, Ch. 4–5.)

**Checks.**

- Discrete `ℚ` is divisible and torsion-free; its dual is compact, connected, torsion-free and
  divisible.
- Discrete `ℤ[1/p]/ℤ` is a divisible torsion group; its dual `ℤ_p` is torsion-free and totally
  disconnected, and it is not divisible: `p` is not invertible in `ℤ_p`, in accordance with
  `ℤ[1/p]/ℤ` having elements of order `p`.
- `G = ℤ/n`: `xⁿ = 1` on `G` and on its dual.
- Density cannot be replaced by surjectivity. Let `G = Πʳ k : ℕ, [ℚ_p, ℤ_p]`, the sequences in
  `ℚ_p` with almost all terms in `ℤ_p`. It is its own dual (AnalyticNumberTheoryPartII §5.3h) and
  torsion-free, `G^(p)` is dense, and the constant sequence `1` is not `p` times an element of
  `G`.

*Needs:* §§1.2, 1.6, 3.1; AnalyticNumberTheoryPartII §5.3h for the last check; Mathlib
`IsMulTorsionFree`, `CommGroup.torsion`.

### 3.3 Compact monothetic groups

For a compact Hausdorff commutative group `K` and `a ∈ K` prove that `Subgroup.zpowers a` is
dense if and only if `χ ↦ χ a` is injective on `K̂` (§1.6 applied to `ℤ → K`, `n ↦ aⁿ`). Hence
`K` is monothetic if and only if the group `K̂` has an injective homomorphism into `Circle`.
Deduce:

- **Kronecker's theorem.** `(z₁, …, z_n) ∈ 𝕋^n` generates a dense subgroup if and only if
  `∏ z_j^(m_j) = 1` with integers `m_j` forces all `m_j = 0`.
- `𝕋^n × F` with `F` finite is monothetic if and only if `F` is cyclic.
- A compact connected metrizable commutative group is monothetic. *Route:* its dual is countable
  (§1.8) and torsion-free (§3.1), so it embeds in a rational vector space of countable dimension,
  which embeds in `ℝ` with range meeting `ℚ` trivially, and so in `ℝ/ℤ`.

(Hewitt–Ross I, §§24–25; Morris, Ch. 5.)

**Checks.**

- `(e^(2πi√2), e^(2πi√3))` generates a dense subgroup of `𝕋²`, because `1`, `√2`, `√3` are
  linearly independent over `ℚ`. `(e^(2πi√2), e^(4πi√2))` does not: `z₁² z₂⁻¹ = 1`, and the
  closure of the subgroup it generates is `{(z, z²)}`.
- `ℤ/2 × ℤ/2` is not monothetic: its dual has three elements of order `2` and `Circle` has one.
- `ℤ_p` is monothetic: its dual `ℤ[1/p]/ℤ` is a subgroup of `ℝ/ℤ`.
- The dual of discrete `ℚ` is monothetic: `ℚ → Circle`, `r ↦ e^(ir)`, is injective.

*Needs:* §§0.3, 1.1, 1.6, 1.8, 3.1; Mathlib `Subgroup.zpowers`.

## Layer 4: Fourier analysis relative to a closed subgroup

Throughout this layer `G` is an LCA group with the Borel σ-algebra, `H ≤ G` is a closed subgroup,
and `G ⧸ H` carries `borel (G ⧸ H)`.

### 4.1 Weil's formula

For Haar measures `μ_G` on `G` and `μ_H` on `H` and a function `f` on `G`, the *fibre integral*
is `f^H (xH) = ∫ h : H, f (x * h) ∂μ_H` (`fibreIntegral H μ_H f`), when the integral exists; it
depends only on the coset.
Prove:

- for `f` continuous with compact support, `f^H` is defined everywhere, continuous with compact
  support on `G ⧸ H`, and every continuous compactly supported function on `G ⧸ H` is of this
  form;
- `exists_unique_quotientHaar`: there is exactly one Haar measure `μ_(G/H)` on `G ⧸ H` with
  `∫ f ∂μ_G = ∫ f^H ∂μ_(G/H)` for every continuous compactly supported `f`. The three measures
  are then called *compatible*, a predicate `IsWeilCompatible μ_G μ_H μ_(G/H)`;
- any two of three compatible measures determine the third, and
  `(c • μ_G, d • μ_H, (c/d) • μ_(G/H))` is compatible for `c, d > 0`;
- the extended formula: for `f ∈ L¹(μ_G)`, the function `h ↦ f (x * h)` is `μ_H`-integrable for
  `μ_(G/H)`-almost every coset `xH`, `f^H` is almost everywhere equal to an integrable function
  on `G ⧸ H`, `‖f^H‖₁ ≤ ‖f‖₁`, and `∫ f ∂μ_G = ∫ f^H ∂μ_(G/H)`;
- integration in stages: for closed subgroups `H₁ ≤ H₂ ≤ G`, if `(μ_G, μ_(H₂), μ_(G/H₂))`,
  `(μ_(H₂), μ_(H₁), μ_(H₂/H₁))` and `(μ_G, μ_(H₁), μ_(G/H₁))` are compatible, then for every
  continuous compactly supported `g` on `G ⧸ H₁`,
  `∫ g ∂μ_(G/H₁) = ∫_(G/H₂) ∫_(H₂/H₁) g(x h H₁) dμ_(H₂/H₁)(h H₁) dμ_(G/H₂)(x H₂)`.

No countability hypothesis is made. For second countable `G` this is
AnalyticNumberTheoryPartII §5.3k, whose statement is for a not necessarily commutative group with
matching modular characters; a commutative group is unimodular and its two quotient conventions
coincide. This section proves the commutative case without countability and proves that the two
measures agree when both are defined. *Route for the extended formula:* a set of finite measure
for a regular Haar measure lies in an open set of finite measure, hence in countably many cosets
of an open compactly generated subgroup (§0.2), so an integrable function vanishes outside a
σ-compact open subgroup `G'` (Tau Ceti `IsSigmaCompact.exists_openSubgroup`; Tau Ceti's
`MeasureTheory.exists_openSubgroup_isSigmaCompact_forall_ae_eq_zero` is the almost-everywhere
form); the image of `G'` in `G ⧸ H` is open and is `G' ⧸ (G' ⊓ H)`, which
reduces the statement to a σ-compact group. There the formula passes from continuous compactly
supported functions to indicators of open sets, as suprema of upward directed families of such
functions, by inner regularity of the three measures on open sets, the fibre integral of such
an indicator being lower semicontinuous; then to the Borel subsets of an open set of finite
measure by the π-λ theorem; then to Borel functions `≥ 0`, with values in `[0, ∞]`, and to
integrable functions. Monotone convergence along sequences of continuous functions does not
suffice: when `G` is not metrizable the continuous compactly supported functions generate the
Baire σ-algebra and not the Borel σ-algebra.

(Weil, *L'intégration dans les groupes topologiques*, §§9 and 33; Bourbaki, Intégration VII §2;
Reiter–Stegeman, §3.3–3.4; Deitmar–Echterhoff, §1.5.)

**Checks.**

- `G = ℝ` with Lebesgue measure, `H = ℤ` with counting measure: `μ_(G/H)` has total mass `1`,
  and the formula is `∫_ℝ f = ∫_0^1 Σ_n f(x + n) dx`. With twice counting measure the mass is
  `1/2`.
- `G` finite with counting measures on `G` and `H`: `μ_(G/H)` is counting measure, and the
  formula for `f = 1` is `|G| = |H| · |G/H|`.
- `H = G` with `μ_H = μ_G`: `G ⧸ H` is a point of mass `1`. `H = ⊥` with mass `1`:
  `μ_(G/H) = μ_G`.
- `H` compact with `μ_H(H) = 1`: `μ_(G/H)` is the image of `μ_G`. `H` open with `μ_H` the
  restriction of `μ_G`: `μ_(G/H)` is counting measure.
- `G = ℝ_d × ℝ`, which is not σ-compact, with the Haar measure that restricts to Lebesgue
  measure on the open subgroup `0 × ℝ`, and `H = ℝ_d × 0` with counting measure: the compatible
  measure on `G ⧸ H ≅ ℝ` is Lebesgue measure.

*Needs:* §§0.1, 0.2; AnalyticNumberTheoryPartII §5.3k; Mathlib
`MeasureTheory.Measure.IsHaarMeasure`, `MeasureTheory.Measure.Regular`,
`MeasureTheory.Measure.isMulLeftInvariant_eq_smul_of_regular`, `RealRMK.integral_rieszMeasure`,
`QuotientGroup.isOpenQuotientMap_mk`, `QuotientGroup.measurableSpace`,
`QuotientGroup.borelSpace`; Tau Ceti `IsSigmaCompact.exists_openSubgroup`,
`MeasureTheory.exists_openSubgroup_isSigmaCompact_forall_ae_eq_zero`.

### 4.2 Dual measures

The dual measure `μ̂` of a Haar measure `μ` on `G` is VonNeumannAlgebras Layer 11's: the Haar
measure on `Ĝ` for which Fourier inversion and the Plancherel theorem hold. Introduce the
predicate `IsDualHaar μ ν`, for Haar measures `μ` on `G` and `ν` on `Ĝ`:
`∫ ‖f̂‖² ∂ν = ∫ ‖f‖² ∂μ` for every continuous compactly supported `f`. Prove:

- for each `μ` exactly one `ν` satisfies `IsDualHaar μ ν` (`existsUnique_isDualHaar`), and it is
  Layer 11's dual measure;
- `IsDualHaar (c • μ) (c⁻¹ • ν)` for `c > 0`;
- `IsDualHaar ν μ'`, where `μ'` is the image of `μ` under `evalEquiv`: the dual of the dual
  measure is the original measure. *Route:* the dual `ν̂` of `ν` is `c • μ'` for some `c > 0`,
  and Layer 11's Plancherel theorem for `(ν, ν̂)` holds on `L¹(ν) ∩ L²(ν)`, not only on
  continuous compactly supported functions. For `f = g * h ≠ 0` with `g`, `h` continuous with
  compact support, `f̂ = ĝ ĥ` lies in `L¹(ν) ∩ L²(ν)` and the transform of `f̂` at `eval x` is
  `f(x⁻¹)` by inversion, so `∫ ‖f‖² ∂μ = ∫ ‖f̂‖² ∂ν = c ∫ ‖f‖² ∂μ` and `c = 1`;
- for an isomorphism `e : G ≃ₜ* G'`, the dual of the image of `μ` is the image of `μ̂` under the
  inverse of `ê`;
- if `G` is compact and `μ(G) = c`, then `μ̂` is `c⁻¹` times counting measure; if `G` is discrete
  and `μ` is `c` times counting measure, then `μ̂` has total mass `c⁻¹`;
- for second countable `G` and `G'`, the dual of `μ.prod μ'` is `μ̂.prod μ̂'` under
  `PontryaginDual.prodEquiv`.

(Jakobsen 2017, §3, p. 8, for the normalization of the dual measure by inversion and the
Plancherel theorem for it.)

**Checks.**

- `G = ℝ` with Lebesgue measure and `γ_y(x) = e^(ixy)`: the dual measure is `dy/(2π)`, and on
  `ℝ^n` it is `(2π)^(−n)` times Lebesgue measure.
- `G = ℤ` with counting measure: the dual is the Haar measure of mass `1` on `𝕋`, not arc
  length.
- `G = ℤ/n` with counting measure: the dual is `1/n` times counting measure; with the measure of
  mass `1` the dual is counting measure.
- `G` compact with `μ(G) = c` and `f = 1`: `f̂` is `c` at the trivial character and `0`
  elsewhere, `∫ |f̂|² dμ̂ = c² · c⁻¹ = c = ∫ |f|² dμ`.

*Needs:* §1.1; VonNeumannAlgebras Layer 11 (inversion, the Plancherel theorem, the dual Haar
measure and its rescaling); BanachAlgebras A7.CharactersAndUniqueness and A7.StandardDuals;
Mathlib `MeasureTheory.Measure.IsHaarMeasure`, `MeasureTheory.Measure.prod`.

### 4.3 The Poisson summation formula

Let `(μ_G, μ_H, μ_(G/H))` be compatible, and let `ν` be the Haar measure on `H^⊥` that
corresponds to the dual of `μ_(G/H)` under `PontryaginDual.quotientEquivAnnihilator H` (§1.3).
Prove:

- **Transform of the fibre integral** (`fourierTransform_fibreIntegral`). For `f ∈ L¹(μ_G)` and
  `χ ∈ H^⊥`, with `χ̄` the character of `G ⧸ H` induced by `χ`: the Fourier transform of `f^H` at
  `χ̄`, for `μ_(G/H)`, is `f̂(χ)`. This is §4.1 applied to `f · χ`.
- **Poisson summation, almost everywhere.** `poisson_summation_ae`: if `f ∈ L¹(μ_G)` and the
  restriction of `f̂` to `H^⊥` is `ν`-integrable, then for `μ_(G/H)`-almost every coset `xH`

  ```
  ∫ h : H, f (x * h) ∂μ_H = ∫ χ : H^⊥, f̂(χ) * conj (χ x) ∂ν.
  ```

  *Route:* Fourier inversion on the LCA group `G ⧸ H` (VonNeumannAlgebras Layer 11) applied to
  `f^H`.
- **Poisson summation, pointwise.** `poisson_summation`: if moreover `h ↦ f (x * h)` is
  `μ_H`-integrable for every `x` and `x ↦ ∫ h : H, f (x * h) ∂μ_H` is continuous on `G`, the
  identity holds for every `x`; in particular `∫ h : H, f h ∂μ_H = ∫ χ : H^⊥, f̂(χ) ∂ν`. *Route:*
  both sides are continuous functions on `G ⧸ H` that agree almost everywhere for a measure
  that is positive on nonempty open sets.
- The hypotheses of the pointwise form hold when `f` is continuous with compact support and
  `f̂` restricted to `H^⊥` is `ν`-integrable.

(Deitmar–Echterhoff, Thm 3.6.3; Rudin, §2.7; Reiter–Stegeman, §5.5; Weil 1964, §§2–4.)

**Checks.**

- `H = ⊥` with mass `1`: `μ_(G/H) = μ_G`, `H^⊥ = Ĝ`, `ν = μ̂_G`, and the formula is Fourier
  inversion.
- `H = G` with `μ_H = c⁻¹ • μ_G`: the quotient is a point of mass `c`, `ν` gives the trivial
  character mass `c⁻¹`, and the formula reads `∫ f ∂μ_H = c⁻¹ f̂(1)`.
- `G = ℝ`, `H = ℤ`, `f(x) = e^(−πx²)`: `f̂(γ_y) = e^(−y²/(4π))`, `H^⊥ = 2πℤ` with counting
  measure, and the formula is `Σ_n e^(−π(x+n)²) = Σ_k e^(−πk²) e^(−2πikx)`.
- Continuity is needed in the pointwise form. For `G = ℝ`, `H = ℤ` and `f` the indicator of
  `[0, 1]`: `f̂(γ_(2πk))` is `1` for `k = 0` and `0` otherwise, so the right side is `1` for every
  `x`; the left side is `1` for `x ∉ ℤ` and `2` for `x ∈ ℤ`. For the indicator of `[0, 1)` both
  sides are `1` for every `x`.
- `G = ℤ/2` with counting measure and `H = ⊥`: `f(x) = (1/2)(f̂(1) + f̂(sgn) sgn(x))`, the
  inversion formula of BanachAlgebras §7.5's check on `C₂`.
- "Almost every coset" cannot be replaced by "almost every `x`". Let `G = ℝ × ℝ_d` with the
  regular Haar measure that is Lebesgue measure on each open set `ℝ × {y}`, and `H = 0 × ℝ_d`
  with counting measure, so that `G ⧸ H ≅ ℝ` with Lebesgue measure. For `f(x, y) = e^(−πx²)` when
  `y = 0` and `0` otherwise, both sides are `e^(−πx²)` at every `(x, y)`. Changing `f` at the
  single point `(0, 0)`, a null set, does not change `f̂` and changes the left side on the coset
  `0 × ℝ_d`. That coset is a null set of `G ⧸ H`, and as a subset of `G` it has infinite
  measure: an open set containing it meets uncountably many of the sets `ℝ × {y}` in sets of
  positive measure.

*Needs:* §§1.3, 4.1, 4.2; VonNeumannAlgebras Layer 11 (Fourier inversion on `G ⧸ H`).

### 4.4 Compatibility of the dual measures

Prove `IsWeilCompatible.dual`: if `(μ_G, μ_H, μ_(G/H))` is compatible for `H ≤ G`, then
`(μ̂_G, ν, μ̂_H)` is compatible for `H^⊥ ≤ Ĝ`, where `ν` on `H^⊥` is as in §4.3 and
`Ĝ ⧸ H^⊥` carries the image of `μ̂_H` under the inverse of
`PontryaginDual.quotientAnnihilatorEquiv H` (§1.4).

*Route:* let `ν₂` be the measure on `Ĝ ⧸ H^⊥ ≅ Ĥ` compatible with `μ̂_G` and `ν`. For `f` in the
span of convolutions of continuous compactly supported functions on `G`, inversion on `G`
at `h ∈ H`, Weil's formula for `H^⊥ ≤ Ĝ`, and §4.3 at `x = 1` applied to `f · χ` give
`f(h) = ∫ (f|_H)^(ξ) conj(ξ h) ∂ν₂(ξ)`. The hypotheses of §4.3 hold for `f · χ` and every
`χ`: for `f = g * k` with `g`, `k` continuous with compact support, the restriction of
`(f · χ)^ = (g · χ)^ (k · χ)^` to `H^⊥` is a product of the transforms of the continuous
compactly supported functions `(g · χ)^H` and `(k · χ)^H` on `G ⧸ H`, which are square-integrable
for `ν` by the Plancherel theorem. So inversion holds on `H` for `μ_H` and `ν₂` on the continuous
compactly supported function `f|_H`, whose transform is `ν₂`-integrable by §4.1; choosing `f`
with `f(1) ≠ 0` gives `ν₂ = μ̂_H`.

Deduce the dual form of the Poisson formula: if `f ∈ L¹(μ_G)` is continuous, `f̂ ∈ L¹(μ̂_G)` and
the restriction of `f` to `H` is `μ_H`-integrable, then for almost every `χ H^⊥` in `Ĝ ⧸ H^⊥`
the Fourier transform of `f|_H` at `χ|_H` is `∫ η : H^⊥, f̂(χ * η) ∂ν`. Deduce the covolume
statement: if `H` is discrete with counting measure and `μ_(G/H)` has total mass `c < ∞`, then
`H^⊥` is discrete, `Ĝ ⧸ H^⊥` is compact, and for counting measure on `H^⊥` and `μ̂_G` the
quotient has total mass `c⁻¹`.

(Hewitt–Ross II, §31; Reiter–Stegeman, §5.5; Weil 1964, §§2–4.)

**Checks.**

- `G = ℝ` with Lebesgue measure, `H = ℤ` with counting measure: `μ̂_G = dy/(2π)`,
  `H^⊥ = 2πℤ` with `ν` counting measure, and `Ĝ ⧸ H^⊥ = ℝ/2πℤ` with the measure of total mass
  `1`, the dual of counting measure on `ℤ`: indeed
  `∫_ℝ φ(y) dy/(2π) = ∫_0^(2π) Σ_k φ(y + 2πk) dy/(2π)`.
- `G = ℤ/n` with counting measure and `H = G`: the triple is (counting, counting, mass `1`), and
  the dual triple for `H^⊥ = ⊥ ≤ Ĝ` is (`1/n` counting, mass `1`, `1/n` counting).
- Covolume: `ℤ ≤ ℝ` has covolume `1`; `2πℤ ≤ ℝ` has covolume `2π · (1/(2π)) = 1` for
  `dy/(2π)`.

*Needs:* §§1.3, 1.4, 4.1–4.3; VonNeumannAlgebras Layer 11 (Fourier inversion).

### 4.5 Lattices and the existing special cases

A subgroup `H` is a *uniform lattice* when it is discrete and `G ⧸ H` is compact. With counting
measure on `H` the *covolume* is the total mass `c` of the compatible measure on `G ⧸ H`; then
`H^⊥` is a uniform lattice in `Ĝ`, `ν` is `c⁻¹` times counting measure, and §4.3 reads

```
Σ' h : H, f (x * h) = c⁻¹ * Σ' χ : H^⊥, f̂(χ) * conj (χ x).
```

Prove this form with its hypotheses: `f ∈ L¹(μ_G)`, `Σ_χ |f̂(χ)| < ∞` over `H^⊥`, absolute
convergence of the left side for every `x`, and continuity of the left side in `x`
(`poisson_summation_lattice`). Prove that for countable `H` and second countable `G` the
compatible measure on `G ⧸ H` satisfies Mathlib's `MeasureTheory.QuotientMeasureEqMeasurePreimage`.

The following existing statements are instances. Each is compared with §4.3 once, by proving
that the measures and characters of the instance are those of §4.3; none is restated or
reproved.

- **Euclidean lattices.** Tau Ceti's `SchwartzMap.tsum_eq_tsum_dual_fourier`: `G = E` a
  finite-dimensional real inner product space, `H = L` a lattice, `f` a Schwartz function. The
  character attached to `w` is `x ↦ e^(−2πi⟨x, w⟩)`, so that `f̂` is Mathlib's `𝓕 f`; under this
  parametrization the dual of Lebesgue measure is Lebesgue measure, `H^⊥` is the dual lattice,
  and `c` is `ZLattice.covolume L`.
- **Lattices in elementary groups.** HilbertModules/HeisenbergImprimitivity §2.3, for
  `G = M × M̂` with `M = ℝ^k × ℤ^p × 𝕋^q × F`, its self-duality `σ`, and `c_D` the covolume.
- **Adeles.** AnalyticNumberTheoryPartII §5.3h: `G = V_𝔸`, `H = V`, the self-duality
  `y ↦ ψ(B(·, y))`, the self-dual measure, for which `c = 1` and `H^⊥ = V`.

(Jakobsen 2017, Remark 5.10, pp. 32–33, for the form with the factor `c⁻¹`.)

**Checks.**

- `G = ℝ`, `H = aℤ` with `a > 0`: `c = a`, `H^⊥ = (2π/a)ℤ`, and for `f(x) = e^(−πx²)` at
  `x = 0`: `Σ_n e^(−πa²n²) = a⁻¹ Σ_k e^(−πk²/a²)`, the theta functional equation.
- `G = ℤ/2`, `H = G` with counting measure on `H`: `c = 1/2` when `G` carries the measure of
  total mass `1` (each point of mass `1/2`, as for the phase measure in
  HilbertModules/HeisenbergImprimitivity §2.3's check), and `c = 1` for counting measure on `G`.
- `G = ℤ`, `H = nℤ`: `c = n`, `H^⊥` is the group of `n`-th roots of unity, and the formula is
  `Σ_k f(x + nk) = n⁻¹ Σ_(ζⁿ=1) f̂(ζ) ζ^(−x)`.

*Needs:* §§4.1–4.4; HilbertModules/HeisenbergImprimitivity §2.3; AnalyticNumberTheoryPartII
§5.3h; Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`; Mathlib
`MeasureTheory.QuotientMeasureEqMeasurePreimage`, `ZLattice.covolume`.

## Downstream consumers

- HilbertModules/HeisenbergImprimitivity states its imprimitivity theorem for lattices in
  elementary groups; §§2.6 and 4.3 are the statements that a version for an arbitrary closed
  subgroup starts from.
- ArithmeticStatisticsPartVII and ArithmeticGaloisDuality prove character extension and
  exactness of duality for groups with a compact open subgroup and for groups of bounded
  exponent; §§1.3, 1.4 and 1.6 contain those statements.
- OperatorKTheory compares annihilators in discrete abelian groups; §1.2 is the general
  statement.
- Bruhat's definition of the Schwartz–Bruhat functions on an arbitrary LCA group is by the pairs
  `(Γ, N)` of §2.7 (Bruhat 1961, §9, pp. 60–61).

## Scope and ownership

**Owned here.** Compactly generated groups, compact elements, Weil's lemma and monothetic groups,
groups with no small subgroups and the absence of small subgroups in Lie groups, closed subgroups of
`ℝ^n`, the splitting lemmas and the discrete free cocompact subgroup (Layer 0). Annihilators, the
dual of a quotient and of a closed subgroup, extension of characters, the compact–open and
compact–discrete correspondences, duality of strict homomorphisms and exact sequences, the duals of
finite products, directed unions and projective limits, and the countability dictionary (Layer 1).
The principal structure theorem, injectivity and projectivity, the decomposition `ℝ^a × G₁`, the
classification of groups with no small subgroups and of elementary groups, closed subgroups and
quotients of compactly generated groups, and approximation by elementary groups (Layer 2). The
dictionary for connectedness, compact elements, torsion and divisibility, and compact monothetic
groups (Layer 3). Weil's formula for closed subgroups of LCA groups without countability, the
predicate for dual measures and its API, the Poisson summation formula for a closed subgroup and the
compatibility of dual measures (Layer 4).

**Owned elsewhere.** The duality theorem, point separation, Fourier inversion, the Plancherel
theorem and the dual Haar measure are VonNeumannAlgebras Layer 11's. The correspondence between
characters of `L¹(G)` and the dual group, the uniqueness theorems for the transform and the
duals of `ℝ`, `ℤ` and `𝕋` are BanachAlgebras §7.5's. Quotient measures on second countable
groups, not necessarily commutative, are AnalyticNumberTheoryPartII §5.3k's; the duality of
restricted products, local and adelic self-duality and the adelic Poisson formula are its
§§5.3g–5.3h. Character and annihilator duality relative to a quadratic polar pairing on a group
with a compact open subgroup is ArithmeticStatisticsPartVII's; its statements for the evaluation
pairing are the case `a = 0` of §§1.2–1.5, and it keeps the transport through the polar adjoint.
Character duality for the groups of bounded exponent of arithmetic duality is
ArithmeticGaloisDuality's. Schwartz–Bruhat functions on elementary groups and Poisson summation
for lattices in them are HilbertModules/HeisenbergImprimitivity §§2.1–2.3's. The Peter–Weyl
theorem is RepresentationTheory/CompactGroups Layer 5's; it is not used here, point separation
for compact abelian groups being a case of Layer 11's. The exponential of a Lie group and its
local invertibility, used in §0.4, are Tau Ceti's. The elementary criteria for strict maps and
the closedness of the quotient map by a compact subgroup are Mathlib's (§0.1).

**Not in this roadmap.** Schwartz–Bruhat spaces and distributions on LCA groups. The Bohr
compactification, almost periodic functions and the duality between the discrete and the Bohr
topologies, beyond the example `ℝ_d` used in Checks. The converse of §2.3, that `ℝ^n × 𝕋^I` and
`ℝ^n` times a free discrete group are the only injective and projective LCA groups. The theorem
that a locally Euclidean topological group has no small subgroups, the theorem that a locally
compact group with no small subgroups is a Lie group beyond the commutative case of §2.5, and the
Gleason–Yamabe structure theory of locally compact groups that are not commutative, which belong
to LocallyCompactGroupsAndGleasonYamabe. Cardinal invariants (weight, density,
dimension) and their behaviour under duality. Locally connected and arcwise connected groups.
Self-dual groups and their classification. Mackey's theory of induced representations and of
group extensions. Spectral synthesis. Bochner's theorem and positive definite functions, which
are in Tau Ceti under `TauCeti/Analysis/Bochner/`.

The boundary in one sentence: a statement about an arbitrary Hausdorff locally compact abelian
group, its closed subgroups, its dual and their Haar measures is here; a statement about a space
of functions or distributions on such a group other than `L¹`, about a noncommutative group, or
about one particular arithmetic group is not.

## Exact supplier contracts

### From Mathlib

- `PontryaginDual` with `PontryaginDual.map`, `map_apply`, `map_one`, `map_comp`, `map_mul`,
  `mapHom`, and the instances `T2Space`, `IsTopologicalGroup`, `LocallyCompactSpace`,
  `CompactSpace` for discrete source and `DiscreteTopology` for compact source;
  `ContinuousMonoidHom` with `comp`, `prod`, `inl`, `inr`, `fst`, `snd`, `compLeft`;
  `ContinuousMulEquiv`; `ContinuousMonoidHom.locallyCompactSpace_of_hasBasis`.
- `Circle`, `Circle.exp`, `Circle.centeredArc`,
  `Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`, `UnitAddCircle`.
- `Topology.IsStrictMap`, `Topology.isEmbedding_iff_isStrictMap_injective`,
  `Topology.isQuotientMap_iff_isStrictMap_surjective`, `IsClosedMap.isStrictMap`,
  `Continuous.isClosedMap`, `MonoidHom.isStrictMap_iff_isOpenQuotientMap_rangeRestrict`,
  `MonoidHom.isOpenQuotientMap_of_isQuotientMap`, `MonoidHom.isStrictMap_iff_isEmbedding_kerLift`,
  `MonoidHom.isStrictMap_iff_isHomeomorph_quotientKerEquivRange`, `MonoidHom.isStrictMap_prodMap`,
  `QuotientGroup.isClosedMap_coe`, `TopologicalGroup.IsSES`, `Function.MulExact`,
  `MonoidHom.isOpenMap_of_sigmaCompact`, `IsOpenQuotientMap`, `QuotientGroup.isOpenQuotientMap_mk`,
  `IsProperMap`, `isProperMap_iff_isClosedMap_and_compact_fibers`, `Topology.IsClosedEmbedding`.
- `Subgroup.closure`, `Subgroup.zpowers`, `Subgroup.topologicalClosure`,
  `Subgroup.connectedComponentOfOne`, `OpenSubgroup`, `Group.FG`, `CommGroup.torsion`,
  `IsMulTorsionFree`, `connectedComponent_eq_iInter_isClopen`,
  `IsTopologicalGroup.exist_openSubgroup_sub_clopen_nhds_of_one`, `RestrictedProduct`.
- `IsZLattice`, `ZLattice.module_free`, `ZLattice.module_finite`, `ZLattice.rank`,
  `ZLattice.covolume`, `AddSubgroup.dense_or_isCyclic`, `AddMonoidHom.toRealLinearMap`,
  `Module.Basis`, `Module.Baer.of_divisible`, `AddCommGroup.equiv_free_prod_directSum_zmod`,
  `CommGroup.monoidHom_mulEquiv_of_hasEnoughRootsOfUnity`.
- `SigmaCompactSpace`, `TopologicalSpace.MetrizableSpace`, `SecondCountableTopology`,
  `IsUniformGroup.uniformity_countably_generated`, `UniformSpace.metrizableSpace`.
- `MeasureTheory.Measure.IsHaarMeasure`, `MeasureTheory.Measure.Regular`,
  `MeasureTheory.Measure.isMulLeftInvariant_eq_smul_of_regular`, `MeasureTheory.Measure.prod`,
  `MeasureTheory.QuotientMeasureEqMeasurePreimage`, `RealRMK.integral_rieszMeasure`,
  `QuotientGroup.measurableSpace`, `QuotientGroup.borelSpace`.
- `LieGroup`, `ChartedSpace`, `BoundarylessManifold`, `NormedSpace`, `Real.log`.

### From Tau Ceti

- `TauCeti.circleEquivPontryaginDualInt` (`TauCeti/Topology/Algebra/PontryaginDual.lean`) and
  `TauCeti.fourierPontryaginDualEquiv` (`TauCeti/Analysis/Fourier/AddCircle.lean`): the duals of
  `ℤ` and of the circle, in the multiplicative convention used here.
- `lieExp` and `lieExp_nsmul` (`TauCeti/Geometry/Lie/Exponential/Basic.lean`) and
  `isLocalDiffeomorphAt_lieExp_zero` (`TauCeti/Geometry/Lie/Exponential/LocalInverse.lean`): the
  exponential of a finite-dimensional Hausdorff real Lie group without boundary, the identity
  `lieExp (m • X) = (lieExp X)^m`, and that it is a smooth local diffeomorphism at `0`; consumed
  by §0.4.
- `TauCeti.lieExpAddMonoidHom`, `TauCeti.isOpenMap_lieExp`, `TauCeti.range_lieExp` and
  `TauCeti.discreteTopology_ker_lieExpAddMonoidHom`
  (`TauCeti/Geometry/Lie/Exponential/CommutativeGroup/Basic.lean`): for a commutative Lie group
  the exponential is a homomorphism from the Lie algebra, an open map with range the identity
  component, and its kernel is discrete; consumed by §2.5.
- `Subgroup.closure_eq_top_of_mem_nhds_one` and `Subgroup.connectedComponentOfOne_le_of_isOpen`
  (`TauCeti/Topology/Algebra/Group/Connected.lean`): a connected topological group is generated
  by any neighbourhood of `1`, and an open subgroup contains the identity component; consumed by
  §§0.2 and 3.1.
- `ContinuousMulEquiv.kerProdOfRightInverse`
  (`TauCeti/Topology/Algebra/ContinuousMonoidHom/KerProdEquiv.lean`): a continuous homomorphism
  `f : G →ₜ* P` of a commutative topological group with a continuous homomorphic right inverse
  gives `G ≃ₜ* ker f × P`; consumed by §§0.6 and 2.3.
- `IsSigmaCompact.exists_openSubgroup`
  (`TauCeti/Topology/Algebra/Group/OpenSubgroup/SigmaCompact.lean`) and
  `MeasureTheory.exists_openSubgroup_isSigmaCompact_forall_ae_eq_zero`
  (`TauCeti/MeasureTheory/Group/SigmaCompactSupport.lean`): a σ-compact subset of a locally
  compact group lies in a σ-compact open subgroup, and countably many integrable functions for a
  measure that is inner regular for compact sets on sets of finite measure, as a regular Haar
  measure is, vanish almost everywhere outside one; consumed by §4.1.
- `SchwartzMap.tsum_eq_tsum_dual_fourier` (`TauCeti/Analysis/Fourier/PoissonSummation.lean`):
  Poisson summation over a full lattice of a finite-dimensional real inner product space,
  compared in §4.5.

### From TauCetiRoadmap.VonNeumannAlgebras

Layer 11, the harmonic-analysis paragraphs for an arbitrary locally compact Hausdorff abelian
group. **V11.DoubleDualEmbedding**: `ev` is an injective continuous homomorphism and a topological
embedding with closed range; consumed as point separation by §§1.2 and 2.1. The closing paragraph
of that block: Fourier inversion for `f ∈ L¹` with `f̂ ∈ L¹`, with the dual Haar measure
normalized by it; the Plancherel theorem; that `ev` is an isomorphism of topological groups, with
its naturality; and the compatibility of the dual measure with rescaling. The duality theorem is
consumed by §§1.1, 1.2, 1.4–1.6, 1.8, 2.1–2.6 and 3.1; inversion and the Plancherel theorem by
§§4.2–4.4. The Fourier convention `f̂(γ) = ∫ f(x) γ(x) dμ(x)` is that layer's.

### From TauCetiRoadmap.BanachAlgebras

§7.5, **Characters and Fourier comparisons**. **A7.CharactersAndUniqueness**: the transform
without conjugation and its injectivity on `L¹`, consumed by §4.2. **A7.StandardDuals**: the
isomorphisms `Multiplicative ℝ ≃ₜ* PontryaginDual (Multiplicative ℝ)`, `y ↦ γ_y`, and the duals
of `ℤ` and `Circle` with their Haar normalizations, consumed by §§1.1 and 4.2.

### From TauCetiRoadmap.AnalyticNumberTheoryPartII

§5.3k, **Quotient measures and the two quotient conventions**: existence and uniqueness of the
quotient measure on a second countable group, the extension to integrable functions and
composition in stages; §4.1 proves the commutative case without countability and agreement with
it. §5.3h, **Adelic Schwartz–Bruhat functions and Poisson summation**: the duality of restricted
products, consumed by §1.7 and by a check of §3.2, and the adelic Poisson formula, compared in
§4.5.

### From TauCetiRoadmap.HilbertModules.HeisenbergImprimitivity

§2.1, **The Schwartz–Bruhat space**, and §2.3, **Orthogonality, Poisson summation and the
fundamental identity**: Poisson summation for a lattice in `M × M̂`, compared in §4.5. Its
standing groups are the elementary groups of §2.6.

### From TauCetiRoadmap.ArithmeticStatisticsPartVII

**Locally compact character and annihilator duality**: character extension, the dual of a
quotient and the double annihilator for groups with a compact open subgroup, relative to a
quadratic polar pairing. Not consumed. §§1.2–1.5 prove the statements for the evaluation pairing
on every LCA group; §2.4 identifies that roadmap's class of groups as the case `a = 0`.

## References

- D. L. Armacost, *The Structure of Locally Compact Abelian Groups*, Marcel Dekker, 1981.
- N. Bourbaki, *Topologie générale*, chapitres 3 et 7; *Intégration*, chapitre 7; *Théories
  spectrales*, chapitre 2.
- F. Bruhat, « Distributions sur un groupe localement compact et applications à l'étude des
  représentations des groupes p-adiques », *Bull. Soc. Math. France* 89 (1961), 43–75.
- A. Deitmar and S. Echterhoff, *Principles of Harmonic Analysis*, 2nd ed., Springer, 2014,
  Ch. 1, 3 and 4.
- G. B. Folland, *A Course in Abstract Harmonic Analysis*, 2nd ed., CRC Press, 2016, Ch. 4.
- E. Hewitt and K. A. Ross, *Abstract Harmonic Analysis I*, 2nd ed., Springer, 1979, §§5, 9,
  23–25; *Abstract Harmonic Analysis II*, Springer, 1970, §31.
- M. S. Jakobsen, « On a (no longer) new Segal algebra: a review of the Feichtinger algebra »,
  arXiv:1608.04566v2, 2017.
- E. R. van Kampen, « Locally bicompact abelian groups and their character groups », *Ann. of
  Math.* (2) 36 (1935), 448–463.
- S. A. Morris, *Pontryagin Duality and the Structure of Locally Compact Abelian Groups*, London
  Math. Soc. Lecture Note Series 29, Cambridge University Press, 1977.
- M. Moskowitz, « Homological algebra in locally compact abelian groups », *Trans. Amer. Math.
  Soc.* 127 (1967), 361–404.
- L. S. Pontryagin, *Topological Groups*, 2nd ed., Gordon and Breach, 1966.
- H. Reiter and J. D. Stegeman, *Classical Harmonic Analysis and Locally Compact Groups*, 2nd
  ed., Oxford University Press, 2000, Ch. 3 and 5.
- W. Rudin, *Fourier Analysis on Groups*, Interscience, 1962, Ch. 2.
- T. Tao, *Hilbert's fifth problem and related topics*, draft of 2012 on the author's page,
  §1.5.
- A. Weil, *L'intégration dans les groupes topologiques et ses applications*, 2e éd., Hermann,
  1953; « Sur certains groupes d'opérateurs unitaires », *Acta Math.* 111 (1964), 143–211;
  *Basic Number Theory*, 3rd ed., Springer, 1974, Ch. VII §3.
