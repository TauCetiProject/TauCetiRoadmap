# Roadmap: the BGG category O

**Summary.** Let `𝔤` be a finite-dimensional Lie algebra over a field `K` of characteristic zero
with nondegenerate Killing form, `𝔥` a splitting Cartan subalgebra, `Φ⁺` the positive roots of a
base, `𝔟 = 𝔥 ⊕ 𝔫⁺` the Borel subalgebra, `W` the Weyl group, `ρ` the half-sum of `Φ⁺` and
`w · λ = w(λ + ρ) − ρ` the dot action. The category `O` of Bernstein, Gelfand and Gelfand consists of
the finitely generated `𝔤`-modules that are sums of `𝔥`-weight spaces and locally finite over
`𝔟`. Its standard objects are the Verma modules `M(λ) = U(𝔤) ⊗_{U(𝔟)} K_λ`, `λ ∈ 𝔥^*`, with simple
heads `L(λ)`. This roadmap develops the structure theory of `O` and proves its main theorems.

- *The theorem of Bernstein–Gelfand–Gelfand.* `L(μ)` is a composition factor of `M(λ)` exactly when
  `μ` is strongly linked to `λ`: there are positive roots `β₁, …, β_r` with
  `μ = s_{β_r} ⋯ s_{β_1} · λ` and each step `λ_{i} = s_{β_i} · λ_{i−1}` lowering the weight by a
  positive integer multiple of `β_i`. `M(λ)` is simple exactly when `λ` is antidominant, that is,
  `⟨λ + ρ, α^∨⟩ ∉ ℤ_{>0}` for every `α ∈ Φ⁺`. This holds for every `λ ∈ 𝔥^*`, integral or not.
- *Kac–Kazhdan.* More generally, for a symmetrizable generalized Cartan matrix `A`, any realization
  over a field of characteristic zero, and the Kac–Moody algebra `𝔤(A)` presented by the Chevalley
  and Serre relations, `L(μ)` is a subquotient of `M(λ)` exactly when `μ` is reached from `λ` by
  steps `ν ↦ ν − nβ` with `β` a positive root (real or imaginary), `n ∈ ℤ_{>0}` and
  `2(ν + ρ, β) = n(β, β)`. The Shapovalov determinant, the Jantzen sum formula and the
  Gabber–Kac theorem are proved on the way.
- *Highest weight structure.* `O = ⊕_χ O_χ` over central characters; the blocks are indexed by the
  antidominant weights and the cosets of the integral Weyl groups. `O` has enough projectives,
  each `P(λ)` has a Verma flag, and BGG reciprocity `(P(λ) : M(μ)) = [M(μ) : L(λ)]` holds. Each block
  is a finite highest weight category in the sense of Cline–Parshall–Scott, equivalent to modules
  over a finite-dimensional quasi-hereditary `K`-algebra, of finite global dimension.
- *Functors.* Translation functors `T_λ^μ` are exact and biadjoint, and are equivalences between
  blocks whose weights lie in the same facet; wall-crossing functors `Θ_s` send projectives to
  projectives. The projective functors of Bernstein–Gelfand are classified: the indecomposable
  ones on a regular integral block are indexed by `W`, and each is determined by its value on the
  dominant Verma module. Twisting functors `T_w` satisfy the braid relations.
- *Soergel.* For `λ` integral dominant, `End_O P(w₀ · λ) ≅ C^{W_λ}`, the `W_λ`-invariants of the
  coinvariant algebra of `W` (Endomorphismensatz); the functor `V = Hom_O(P(w₀ · λ), −)` is fully
  faithful on projectives (Struktursatz); every block is equivalent to an integral block of a
  possibly different semisimple Lie algebra with the same Coxeter data.
- *The Kazhdan–Lusztig conjecture.* For `λ` antidominant, regular and integral, and `x, w ∈ W`,
  `[M(w · λ) : L(x · λ)] = P_{w₀w, w₀x}(1)`, where `P` are the Kazhdan–Lusztig polynomials of
  `(W, S)`; the same formula holds on singular blocks for `x` minimal in `xW_λ`, and on
  nonintegral blocks with `(W, S)` replaced by the integral Weyl group and its Coxeter generators.
  The regular integral case is the principal-block multiplicity theorem of
  SpringerResolutionAndCharacteristicCycles, transported by translation. Soergel's functor
  identifies the Hom spaces between the indecomposable projectives of the principal block with
  reductions of Hom spaces between Soergel bimodules, which grades them, and the Elias–Williamson
  theorem computes their graded dimensions from Kazhdan–Lusztig polynomials; forgetting the
  grading, this is Soergel's algebraic proof of the same multiplicities.
- *Koszul duality.* Each block of `O` with integral central character carries a Koszul grading;
  the principal block is Koszul self-dual, and the singular block of `λ` is Koszul dual to the
  regular block of the parabolic category `O^𝔭` with `W_λ = W_𝔭` (Beilinson–Ginzburg–Soergel).
- *Parabolic category O.* `O^𝔭` has enough projectives, standard filtrations by parabolic Verma
  modules, BGG reciprocity and a BGG resolution of finite-dimensional modules by parabolic Verma
  modules (Lepowsky); its composition multiplicities are alternating sums of Kazhdan–Lusztig
  values.

Neighbouring roadmaps. KacMoody builds symmetrizable Kac–Moody algebras, their Verma modules, Kac's
category `O`, duals and characters; this roadmap adds the composition series, blocks and
homological structure. StratifiedAlgebras owns quasi-hereditary algebras and highest weight
categories, including the recognition of a central-character summand of `O` from Verma flags
(its S8.1), which this roadmap feeds. SoergelBimodules owns Soergel bimodules and the
Elias–Williamson theorem, with its transfer to every field of characteristic zero, which Layer 5
consumes. LocallyAnalyticRepresentationsOfLocalGroups Layer 4 owns the finiteness, closure and
duality properties of `O` and of its parabolic subcategories for split reductive Lie algebras,
which this roadmap cites. SpringerResolutionAndCharacteristicCycles owns the principal-block
multiplicity theorem, which Layer 5 extends to all blocks.

Guide. Layer 0 fixes the two categories `O` (finite type and Kac–Moody), the transfer from `ℂ`
to an arbitrary field of characteristic zero, and multiplicities. Layer 1 studies Verma modules
for symmetrizable Kac–Moody algebras, with finite type as the main case. Layer 2 builds blocks,
projectives, BGG reciprocity and the highest weight structure in finite type. Layer 3 constructs
translation, wall-crossing, projective and twisting functors. Layer 4 is Soergel's theory, Layer 5
the Kazhdan–Lusztig conjecture, Layer 6 Koszul duality, Layer 7 the parabolic category.
Layers 2–7 are finite type; the Kac–Moody theory stops at §2.1. `Suggested.lean` states the
finite-type Verma theorems of Layers 1–2, that `O` has enough projectives and that dominant Verma
modules are projective, the Gabber–Kac theorem and the two Kac–Kazhdan theorems; the rest of the
categorical theory needs carriers the pins do not provide (an abelian structure on `O`,
standard-filtration multiplicities, blocks).

## Conventions

- `K` is a field of characteristic zero. In finite type, `𝔤` is a finite-dimensional Lie algebra
  over `K` with nondegenerate Killing form (`LieAlgebra.IsKilling`), `𝔥 ⊆ 𝔤` a Cartan subalgebra
  that is split (`LieModule.IsTriangularizable K 𝔥 𝔤`), `Φ = IsKilling.rootSystem 𝔥` its root
  system, `b : Φ.Base` a base, `Φ⁺` the roots positive for `b` (`b.IsPos`), `𝔫^±` the sums of the
  positive and negative root spaces, `𝔟 = TauCeti.borelSubalgebra 𝔥 b = 𝔥 ⊕ 𝔫⁺`.
  Split reductive Lie algebras enter through §0.1.
- `ρ = TauCeti.weylVector Φ b` and `w · λ = TauCeti.dotAction Φ b w λ = w(λ + ρ) − ρ`. For
  `α ∈ Φ`, `α^∨ = Φ.coroot α ∈ 𝔥`, and `⟨λ, α^∨⟩ = λ(α^∨)`. `s_α` is the reflection in `α`.
- `M(λ) = TauCeti.VermaModule b λ` and `L(λ) = TauCeti.irreducibleQuotient b λ`; `v_λ` is the
  generator of `M(λ)`. Tau Ceti defines both for every `λ ∈ 𝔥^* = Module.Dual K 𝔥`.
- `λ` is *integral* if `⟨λ, α^∨⟩ ∈ ℤ` for all `α ∈ Φ`; *antidominant* if `⟨λ + ρ, α^∨⟩ ∉ ℤ_{>0}`
  for all `α ∈ Φ⁺` (`IsAntidominant`); *dominant* if `⟨λ + ρ, α^∨⟩ ∉ ℤ_{<0}` for all `α ∈ Φ⁺`
  (`IsDominant`); see Humphreys §3.5.
  `Φ_[λ] = {α ∈ Φ : ⟨λ, α^∨⟩ ∈ ℤ}` is a root system and `W_[λ]` is its Weyl group, generated by
  the `s_α`, `α ∈ Φ_[λ]` (Humphreys §3.4); its Coxeter generators `S_[λ]` are the reflections in
  the simple roots of `Φ_[λ] ∩ Φ⁺`. `W_λ° = {w ∈ W_[λ] : w · λ = λ}`; for antidominant `λ` it is
  the standard parabolic subgroup of `(W_[λ], S_[λ])` generated by `S_[λ] ∩ W_λ°`.
- The partial order on `𝔥^*` is `μ ≤ λ` iff `λ − μ ∈ ℕΦ⁺_simple`. `μ ↑ λ` (*strongly linked*)
  means `μ = λ` or there are `α₁, …, α_r ∈ Φ⁺` with
  `μ = s_{α_r} · (⋯ (s_{α_1} · λ)) ≤ ⋯ ≤ s_{α_1} · λ ≤ λ` (Humphreys §5.1); each step is a
  reflection step (`IsReflectionStep`), and `μ ↑ λ` is `StronglyLinked`.
- `w₀` is the longest element of `W`; `ℓ` the length; `≤` on `W` the Bruhat order
  (KazhdanLusztigCombinatorics §1.1). `P_{x,w}` are the Kazhdan–Lusztig polynomials of
  KazhdanLusztigCombinatorics §1.3, with `P_{x,w} = 0` unless `x ≤ w`.
- `O` is the full subcategory of `𝔤`-modules `M` with `TauCeti.IsCategoryO 𝔥 𝔟 M`, taken inside
  Tau Ceti's category `TauCeti.LieModuleCat` of Lie modules (`CategoryO`). Multiplicities
  `[M : L(μ)]` are Jordan–Hölder multiplicities (§0.3), `(M : M(μ))` the number of subquotients
  isomorphic to `M(μ)` in a standard filtration (§2.3).
- Kac–Moody setting: `I` a finite index set, `A` a symmetrizable generalized Cartan matrix with
  symmetrizer `d` (`TauCeti.SymmetrizableDatum I`), `R` a realization on a finite-dimensional
  `K`-space `H` (`TauCeti.CartanRealization`), and `𝔤(A) = TauCeti.KacMoody.PresentedLieAlgebra R`,
  the Lie algebra generated by `H`, `e_i`, `f_i` modulo the Chevalley and Serre relations; it is the
  algebra of KacMoody §1.1. `(·,·)` is the dual of a nondegenerate standard invariant form on `H`
  (`TauCeti.CartanRealization.InvariantForm`, `LinearMap.BilinForm.dualForm`); its values on the
  root lattice do not depend on the choice. `ρ ∈ H^*` is any weight with `ρ(h_i) = 1`; `(λ + ρ, β)`
  for `β` in the root lattice does not depend on the choice. Positive roots are the nonzero
  `β ∈ Q₊` with `TauCeti.KacMoody.rootSpace R β ≠ ⊥` (`IsPositiveRoot`), counted with multiplicity
  `dim 𝔤(A)_β` where the text says so. `M(λ) = TauCeti.KacMoody.VermaModule R λ` and
  `L(λ) = TauCeti.KacMoody.IrreducibleModule R λ`.
- Kac's category `O` for `𝔤(A)` is that of KacMoody §3.3: weight modules with finite-dimensional
  weight spaces whose weights lie in finitely many cones `λ_j − Q₊`. Its objects need not have
  finite length, and multiplicities are local (§0.3).
- Sources stated over `ℂ` are transferred to `K` by §0.2. Humphreys is cited by section and
  theorem number.

## Layer 0: the categories, coefficients and multiplicities

### 0.1 The finite-type category and its reductive form

For a finite-dimensional Lie algebra `𝔤` with Lie subalgebras `𝔥 ⊆ 𝔟`, Tau Ceti's
`TauCeti.IsCategoryO 𝔥 𝔟 M` is the predicate "finitely generated, sum of `𝔥`-weight spaces,
`𝔟`-locally finite", with closure under quotients, submodules, finite direct sums and images
(`IsCategoryO.quotient`, `.lieSubmodule`, `.prod`, `.directSum`, `.of_surjective`), and
`isCategoryO_vermaModule`, `isCategoryO_irreducibleQuotient`, `isCategoryO_of_finiteDimensional`.

A module in `O` is Noetherian and Artinian over `U(𝔤)`: this is
LocallyAnalyticRepresentationsOfLocalGroups §4.2 (i), stated there for the Lie algebra of a split
reductive group, which every split reductive `𝔤` here is. Prove that an extension in the category
of `𝔤`-modules of two modules in `O` lies in `O` exactly when `𝔥` acts semisimply on it (finite
generation and local finiteness over `𝔟` pass to extensions because `U(𝔟)` is Noetherian), so
that `O` is closed under extensions among `𝔥`-weight modules but not among all `𝔤`-modules. Prove
the remaining properties (Humphreys §1.1, Theorem 1.1):

- every weight space of a module in `O` is finite-dimensional, and for `M` in `O` the set of
  weights lies in finitely many cones `λ_j − ℕΦ⁺_simple`.
- `M ⊗ F` lies in `O` for `M` in `O` and `F` finite-dimensional.
- Every module in `O` has a finite filtration with highest weight subquotients
  (Humphreys Corollary 1.2).
- Hence, in finite type, `O` is the full subcategory of finitely generated objects of Kac's
  category `O` of KacMoody §3.3 for the Chevalley presentation of `𝔤`, compared with `𝔤` through
  KacMoody's finite-type comparison (KacMoody §3.1).

For a split reductive Lie algebra `𝔤 = 𝔷 ⊕ [𝔤, 𝔤]` with `𝔥 = 𝔷 ⊕ 𝔥'`, `𝔥' ⊆ [𝔤, 𝔤]` split
Cartan, and `𝔟 = 𝔷 ⊕ 𝔟'`, prove that a module in `O` is the direct sum over `ζ ∈ 𝔷^*` of the
submodules on which `𝔷` acts by `ζ`, finitely many nonzero, and that this gives an equivalence
`O(𝔤) ≃ ⊕_{ζ ∈ 𝔷^*} O([𝔤, 𝔤])` sending `M_𝔤(λ)` to `M_{[𝔤,𝔤]}(λ|_{𝔥'})` in the summand `λ|_𝔷`.
Every theorem of Layers 1–7 transfers to split reductive `𝔤` through this equivalence, which is
how gl_N is covered. The category `O` of LocallyAnalyticRepresentationsOfLocalGroups §4.2 is
this category.

*Needs:* Tau Ceti `TauCeti.IsCategoryO`, `TauCeti.isCategoryO_vermaModule`,
`TauCeti.isCategoryO_irreducibleQuotient`, `TauCeti.isCategoryO_of_finiteDimensional`,
`TauCeti.isCategoryO_iff_of_finiteDimensional`; KacMoody §§3.1, 3.3;
LocallyAnalyticRepresentationsOfLocalGroups §4.2.

**Checks.**

- `𝔤 = sl₂`, `𝔥 = K h`: the induced module `U(𝔤) ⊗_{U(𝔥)} K_0` is finitely generated and a sum
  of weight spaces, but it is not in `O`: the vectors `f^b e^a ⊗ 1` with `a − b` fixed span an
  infinite-dimensional weight space, and the vectors `e^a ⊗ 1` are linearly independent, so
  `1 ⊗ 1` is not `𝔟`-locally finite.
- `𝔤 = gl₂`: the trivial module twisted by the trace character `ζ = tr` lies in the summand
  `ζ` and corresponds to the trivial `sl₂`-module.
- `𝔤 = sl₂`: inducing from `𝔟` the two-dimensional module `K[t]/(t²)` on which `e` acts by `0`
  and `h` by multiplication by `λ + t` gives a `𝔤`-module extension of `M(λ)` by `M(λ)` on which
  `h` is not semisimple, so it is not in `O`.

### 0.2 Coefficient fields

Sources prove the theorems of this roadmap over `ℂ`. Prove the transfer principle used throughout:
every theorem of Layers 1–7 stated over a field `K` of characteristic zero follows from its
statement over `ℂ`.

- *Split forms.* A split Killing Lie algebra `(𝔤, 𝔥, b)` over `K` is `K ⊗_ℚ 𝔤_ℚ` for the split
  form `𝔤_ℚ` of the same root system, compatibly with `𝔥` and `b` (Chevalley basis; Mathlib
  `Matrix.ToLieAlgebra` and the Serre presentation of LieHighestWeight). A Kac–Moody realization
  over `K` is the base change of a realization over `ℚ` of the same matrix
  (`TauCeti.CartanRealization.map`), and `𝔤(A)` commutes with base change.
- *Finitely generated subfields.* A statement about finitely many weights `λ_1, …, λ_n ∈ H_K^*`
  involves only the subfield `k₀ ⊆ K` generated by their values on a `ℚ`-basis of `H_ℚ`, which is
  finitely generated over `ℚ` and embeds in `ℂ`.
- *Base change of the objects.* For a field extension `k ⊆ k'`, `k' ⊗_k M_k(λ) ≅ M_{k'}(λ)` and
  `k' ⊗_k L_k(λ) ≅ L_{k'}(λ)` (`L(λ)` is absolutely irreducible: Tau Ceti
  `Algebra/Lie/HighestWeight/AbsoluteIrreducibility.lean` in finite type; in Kac–Moody type the
  radical of the contravariant form of KacMoody §3.4 commutes with base change). `k' ⊗_k −` is exact
  and faithful, preserves `O`, standard filtrations and projectivity, and sends a projective cover
  `P_k(λ) → L_k(λ)` to a projective cover, since every simple object of `O` has endomorphism
  ring `k` (Humphreys Theorem 1.3 and §0.3). Hence multiplicities `[M : L(μ)]`, `(P : M(μ))`,
  dimensions of `Hom` and `Ext` groups, and the blocks are unchanged by field extension.
- *Algebras.* For a block `O_χ` defined over `k`, the basic algebra `End(P)^op` of §2.4 over `k'`
  is `k' ⊗_k` of that over `k`. The isomorphisms of algebras in Layers 4–6 are constructed
  explicitly over `K` (from the functor `V` and Soergel modules), so no descent of an isomorphism
  chosen over `ℂ` is needed.

*Needs:* Tau Ceti `TauCeti.CartanRealization.map`, the absolute irreducibility results of
`Algebra/Lie/HighestWeight/AbsoluteIrreducibility.lean`; Mathlib `Matrix.ToLieAlgebra`,
`IntermediateField.adjoin`, `IsAlgClosed.lift`; KacMoody §3.4.

### 0.3 Finite length and multiplicities

Finite type. Every module in `O` is Artinian over `U(𝔤)`, so has finite length
(LocallyAnalyticRepresentationsOfLocalGroups §4.2 (i); Humphreys Theorem 1.11). Prove that
`Hom_O(M, N)` is finite-dimensional and that every simple module in `O` is `L(λ)` for a unique `λ`
(Humphreys Theorem 1.3). Define `[M : L(μ)]` as
`TauCeti.jordanHolderMultiplicity (U 𝔤) M (L(μ))`, regarding Lie modules as `U(𝔤)`-modules, and
prove additivity on short exact sequences and the character identity
`ch M = Σ_μ [M : L(μ)] ch L(μ)`.

Kac–Moody type. A module in Kac's `O` can have infinite length (Kumar Lemma 2.1.9 constructs
only local filtrations). For `V` in `O` and `λ ∈ H^*` construct a finite filtration whose
subquotients are either `L(λ_i)` with `λ_i ≥ λ` or have no weights `≥ λ` (Kumar Lemma 2.1.9);
define `[V : L(μ)]` as the number of subquotients `≅ L(μ)` in such a filtration for any `λ ≤ μ`,
prove independence of the filtration (Kumar Definition 2.1.11) and
`ch V = Σ_μ [V : L(μ)] ch L(μ)` in the completed character ring of KacMoody §4.1 (Kumar
Lemma 2.1.12). For `V` of finite length the two definitions of `[V : L(μ)]` agree, and
`[V : L(μ)] ≠ 0` iff `L(μ)` is a subquotient of `V` (the predicate `IsLieSubquotient` of
`Suggested.lean`).

*Needs:* §0.1; Tau Ceti `TauCeti.jordanHolderMultiplicity`,
`TauCeti.jordanHolderMultiplicity_ne_zero_iff`; Mathlib `IsArtinian`, `IsNoetherian`,
`CompositionSeries`; KacMoody §§3.3, 4.1–4.2; LocallyAnalyticRepresentationsOfLocalGroups §4.2.

**Checks.**

- `sl₂`, `λ = n ∈ ℕ` (identifying `𝔥^*` with `K` by `λ ↦ λ(h)`): `M(n)` has length two,
  `[M(n) : L(n)] = [M(n) : L(−n − 2)] = 1`.
- Affine `A_1^(1)` at the critical level `λ = −ρ` with `ρ(c) = 2`, i.e. `(λ + ρ)(c) = 0`:
  `2(λ + ρ, kδ) = 0 = n(kδ, kδ)` for every `k, n ≥ 1`, so by §1.4 `M(λ)` has the subquotients
  `L(λ − nkδ)` for all `n, k ≥ 1` and infinite length, while each local multiplicity is finite.

## Layer 1: Verma modules

### 1.1 The Gabber–Kac theorem

Let `𝔯 ⊆ 𝔤(A)` be the sum of all ideals meeting `H` trivially and `𝔤̄(A) = 𝔤(A)/𝔯` (Kumar
Definition 1.5.6). Prove **the Gabber–Kac theorem**: for symmetrizable `A`, `𝔯 = 0`, that is, an
ideal of `𝔤(A)` meeting `H` trivially is zero (`eq_bot_of_disjoint_cartanSubalgebra`), so the
Serre relations generate the kernel of `𝔤̃(A) → 𝔤̄(A)`, `𝔤̃(A)` being the algebra presented by the
Chevalley relations alone (Kumar Corollary 3.2.10).

Route: KacMoody §1.3, base changed to `K` by §0.2, gives an invariant form on `𝔤(A)` whose
pairings `𝔤_α × 𝔤_{−α} → K` are nondegenerate, with `[x, y] = (x, y) ν^{−1}(α)` for `x ∈ 𝔤_α`, `y ∈ 𝔤_{−α}`. The ideal `𝔯` is
stable under `ad H`, so it is the sum of its intersections with the root spaces, and
`𝔯 ∩ 𝔤_0 = 𝔯 ∩ H = 0`. For `α ≠ 0`, `x ∈ 𝔯 ∩ 𝔤_α` and `y ∈ 𝔤_{−α}`, `[x, y]` lies in
`𝔯 ∩ H = 0`, so `(x, y) = 0`; hence `x = 0`.

Consequences used below: the root space decomposition, the root multiplicities and the invariant
form of KacMoody §1.2–1.3 are those of the contragredient algebra of Kac–Kazhdan, so the
statements of Kac–Kazhdan, proved for that algebra, apply to `𝔤(A)` on any realization (with the
central splitting `TauCeti.KacMoody.exists_isMinimal_restrict_lieEquiv_prod` reducing to a minimal
realization).

*Needs:* §0.2; KacMoody §§1.1–1.3; Tau Ceti `TauCeti.KacMoody.PresentedLieAlgebra`,
`TauCeti.KacMoody.exists_isMinimal_restrict_lieEquiv_prod`.

**Checks.**

- `A = (2)`: `𝔤(A)` is `sl₂` plus the central part of `H`, and `𝔯 = 0`.
- `A = diag(2, 2)` (type `A_1 × A_1`): in the algebra `𝔤̃(A)` without Serre relations,
  `[f_1, f_2] ≠ 0` and `[e_1, [f_1, f_2]] = −a_12 f_2 = 0`, `[e_2, [f_1, f_2]] = a_21 f_1 = 0`, so
  it generates a nonzero ideal meeting `H` trivially; in `𝔤(A)` it is the Serre relator
  `(ad f_1)^{1 − a_12} f_2`, hence `0`, as `𝔯 = 0` requires.

### 1.2 Verma modules in finite type

Prove (Humphreys §§1.3, 3.6, 4.2):

- `M(λ)` is free of rank one over `U(𝔫⁻)` and has character
  `e^λ ∏_{α ∈ Φ⁺} (1 − e^{−α})^{−1}`; as an object of `O` it has finite length (§0.3);
- every nonzero homomorphism `M(μ) → M(λ)` is injective, and `dim Hom(M(μ), M(λ)) ≤ 1`
  (Humphreys Theorem 4.2; `injective_of_lieModuleHom_vermaModule`,
  `rank_lieModuleHom_vermaModule_le_one`);
- `M(λ) ⊗ F`, for `F` finite-dimensional, has a filtration with subquotients `M(λ + ν)`, `ν`
  running over the weights of `F` with multiplicity (Humphreys Theorem 3.6).

*Needs:* §0.3; Tau Ceti `TauCeti.VermaModule`, `TauCeti.universalEnvelopingEquivVermaModule`,
`TauCeti.existsUnique_lieModuleHom_apply_vermaGenerator`; Mathlib `UniversalEnvelopingAlgebra`.

**Checks.**

- In `sl₂`, `Hom(M(−2), M(0))` is spanned by `v_{−2} ↦ f v_0`, injective; `Hom(M(0), M(−2)) = 0`
  because `0 ≰ −2`.
- For an affine Kac–Moody algebra the bound `dim Hom ≤ 1` fails (Kac–Kazhdan Proposition 4.1);
  the second bullet is a finite-type statement.

### 1.3 The Shapovalov form, the determinant and the Jantzen filtration

Kac–Moody type, `A` symmetrizable. Let `F_η` be the matrix of the contravariant form of
KacMoody §3.4 on `M(λ)_{λ−η}` in a PBW basis, as a polynomial function of `λ`. Prove:

- **the Kac–Kazhdan determinant formula** (Kac–Kazhdan Theorem 1; Kumar Theorem 2.3.4):
  up to a nonzero constant,
  `det F_η(λ) = ∏_{β ∈ Δ⁺} ∏_{n ≥ 1} ((λ + ρ, β) − n(β, β)/2)^{mult(β) · 𝒫(η − nβ)}`, with `𝒫` the
  Kostant partition function counting root multiplicities (KacMoody §4.3);
- the Jantzen filtration `M(λ) = M^0 ⊇ M^1 ⊇ ⋯` defined by the order of vanishing of the
  contravariant form on `M(λ + tρ')` along a generic line, with `M^1` the maximal submodule;
- **the Jantzen sum formula** (Kac–Kazhdan (4.2); Kumar Corollary 2.3.5):
  `Σ_{i ≥ 1} ch M^i = Σ_{(β, n)} ch M(λ − nβ)`, the sum over positive roots `β` counted with
  multiplicity and `n ∈ ℤ_{>0}` with `2(λ + ρ, β) = n(β, β)`.

Finite type: the determinant is Shapovalov's,
`det F_η = ∏_{α ∈ Φ⁺} ∏_{n ≥ 1} (⟨λ + ρ, α^∨⟩ − n)^{𝒫(η − nα)}` (Humphreys §5.8), and the sum
formula is
`Σ_{i>0} ch M^i = Σ_{α ∈ Φ⁺, ⟨λ+ρ,α^∨⟩ ∈ ℤ_{>0}} ch M(s_α · λ)` (Humphreys Theorem 5.3).

*Needs:* §§0.2, 0.3, 1.1; KacMoody §§1.2–1.4, 3.4, 4.2–4.3; Mathlib `MvPolynomial`, `Matrix.det`.

**Checks.**

- `sl₂`, `η = nα`: `F_η` is the scalar `(f^n v, f^n v) = n! ∏_{j=0}^{n−1} (λ(h) − j)`, which up to the
  constant `n!` is `∏_{k=1}^{n} (⟨λ + ρ, α^∨⟩ − k)`; the exponent `𝒫(nα − kα) = 1` for `k ≤ n`.
- Affine `A_1^(1)`, `η = δ`: `𝒫(0) = 1` and the imaginary root `δ` (multiplicity one) contributes
  the factor `(λ + ρ, δ)`, which vanishes exactly at the critical level.

### 1.4 Composition factors of Verma modules

Prove:

- **Kac–Kazhdan** (Kac–Kazhdan Theorem 2; Kumar Corollary 2.3.6): for symmetrizable `A`, `L(μ)` is
  a subquotient of `M(λ)` exactly when there are positive roots `β_1, …, β_k` and positive integers
  `n_1, …, n_k` with `λ − μ = Σ n_i β_i` and
  `2(λ + ρ − n_1β_1 − ⋯ − n_{i−1}β_{i−1}, β_i) = n_i(β_i, β_i)` for each `i`, that is, by a chain
  of Kac–Kazhdan steps (`IsKacKazhdanStep`; `isLieSubquotient_vermaModule_iff_kacKazhdan`). Route:
  induction on `λ − μ` using the sum formula of §1.3.
- **The Verma embedding** in finite type (Humphreys Theorem 4.6, with Shapovalov elements §4.12):
  if `α ∈ Φ⁺` and `⟨λ + ρ, α^∨⟩ ∈ ℤ_{>0}`, then `M(s_α · λ)` embeds in `M(λ)`
  (`exists_injective_lieModuleHom_of_isReflectionStep`).
- **The BGG theorem** (Humphreys Theorem 5.1): in finite type, `[M(λ) : L(μ)] ≠ 0` iff `μ ↑ λ`
  (`isLieSubquotient_vermaModule_iff`), and `Hom(M(μ), M(λ)) ≠ 0` iff `μ ↑ λ`. Derive it from the
  Kac–Kazhdan statement (for finite type,
  every root is real and `2(ν + ρ, β)/(β, β) = ⟨ν + ρ, β^∨⟩`) together with the Verma embedding for
  the second equivalence.
- **Bruhat order** (Humphreys §5.2): for `λ` antidominant regular integral, `[M(w · λ) : L(x · λ)] ≠ 0`
  iff `x ≤ w`.

*Needs:* §§1.2, 1.3; KazhdanLusztigCombinatorics §1.1.

**Checks.**

- `sl₃`, `λ = 0`: `μ ↑ 0` for all six `μ = w · 0`, and `M(0)` has composition factors `L(w · 0)`,
  `w ∈ W`, each with multiplicity one (KL polynomials of `S_3` are all `1`).
- `sl₂`, `λ = −1 = −ρ`: `⟨λ + ρ, α^∨⟩ = 0`, no step, `M(−1)` simple; `λ = 1/2`: not integral,
  `M(1/2)` simple.

### 1.5 Simplicity and the integral Weyl group

Prove:

- **Simplicity** (Humphreys Theorems 4.4 and 4.8): in finite type, `M(λ)` is simple iff `λ` is
  antidominant (`isIrreducible_vermaModule_iff`). Kac–Moody type (Kac–Kazhdan Proposition 3.1):
  `M(λ)` is simple iff `2(λ + ρ, β) ≠ n(β, β)` for every positive root `β` and every `n ∈ ℤ_{>0}`
  (`isIrreducible_vermaModule_iff_kacKazhdan`).
- In finite type, `Φ_[λ]` is a root system, `W_[λ]` its Weyl group, and
  `W_[λ] = {w ∈ W : w · λ − λ ∈ ℤΦ}` (Humphreys Theorem 3.4); each `W_[λ] · λ` contains a unique
  antidominant weight (Humphreys Proposition 3.5); `W_λ°` is generated by the reflections `s_α`,
  `α ∈ Φ_[λ]`, with `⟨λ + ρ, α^∨⟩ = 0`, and for antidominant `λ` it is the standard parabolic
  subgroup of `(W_[λ], S_[λ])` generated by `S_[λ] ∩ W_λ°` (route: `λ + ρ` lies in the closed
  antidominant chamber of `Φ_[λ]`, and the stabilizer of a point of a closed chamber is generated
  by the simple reflections fixing it).
- If `λ` is dominant, `M(λ)` is projective in `O` (Humphreys Proposition 3.8;
  `projective_vermaModule_of_isDominant`).

*Needs:* §1.4; ReflectionInvariantTheory §§3.1–3.2 (Coxeter presentation of `W_[λ]`); Mathlib
`RootPairing.weylGroup`.

**Checks.**

- `sl₃`, `λ = (1/2)ϖ_1` in fundamental weight coordinates: `⟨λ, α_1^∨⟩ = 1/2`,
  `⟨λ, α_2^∨⟩ = 0`, `⟨λ, (α_1 + α_2)^∨⟩ = 1/2`, so `Φ_[λ] = {±α_2}` and `W_[λ] = {1, s_2}`.
- `sl₂`, `λ = −2`: antidominant, `M(−2) = L(−2)`; `λ = 0`: dominant, `M(0)` projective, not simple.

## Layer 2: blocks, projectives and the highest weight structure

### 2.1 Central characters and blocks

Finite type. Let `χ_λ : Z(𝔤) → K` be the central character of `M(λ)` (Tau Ceti
`TauCeti.vermaCentralCharacter`). Prove:

- **Harish-Chandra linkage**: `χ_λ = χ_μ` iff `μ ∈ W · λ` (Tau Ceti
  `TauCeti.vermaCentralCharacter_eq_iff`, over an algebraically closed field; extend to every `K`
  by §0.2); in particular the composition factors of `M(λ)` have highest weights in `W · λ`
  (`exists_dotAction_eq_of_isLieSubquotient`);
- `O = ⊕_χ O_χ`, with `O_χ` the modules on which `z − χ(z)` acts nilpotently for all `z ∈ Z(𝔤)`
  (Humphreys §1.12); each `O_χ` has finitely many simple objects;
- **blocks** (Humphreys §1.13 and Theorem 4.9): for `λ` antidominant, the simple objects
  `L(w · λ)`, `w ∈ W_[λ]`, form one block, and every block arises this way; for integral `λ` the
  block is `O_{χ_λ}`. Write `O_λ` for the block of antidominant `λ`.

Kac–Moody type. Let `~` be the equivalence relation on `H^*` generated by the Kac–Kazhdan steps.
Prove that modules in `O` of types in distinct classes have no extensions,
`Ext^n_𝔤(M, N) = 0` (Kumar Theorem 3.3.8(a)), and **the Deodhar–Gabber–Kac decomposition**: every
`V` in `O` is uniquely `⊕_Λ V_Λ` with `V_Λ` of type `Λ` (Kumar Corollary 3.3.10(a₁)).

*Needs:* §§1.4, 1.5; Tau Ceti `TauCeti.vermaCentralCharacter`,
`TauCeti.vermaCentralCharacter_eq_iff`, `TauCeti.harishChandraIso`; Mathlib `Subalgebra.center`.

**Checks.**

- `sl₂`: `O_{χ_0}` has simples `L(0)` and `L(−2)`; for `λ = −1`, `O_{χ_{−1}}` is semisimple with one
  simple `M(−1)`; for `λ = −3/2` and `s · λ = −1/2`, `χ_λ = χ_{s·λ}` while `W_[λ] = 1`, so
  `O_{χ_λ}` is the sum of two blocks, each semisimple with one simple Verma module.

### 2.2 Duality

The duality `M ↦ M^∨` on `O` (Humphreys §3.2) is the restricted dual `⊕_μ (M_μ)^*` with `𝔤`
acting through the transpose anti-involution fixing `𝔥`; it is exact, contravariant and
involutive, preserves characters and fixes every simple object
(LocallyAnalyticRepresentationsOfLocalGroups §4.4). Prove that it preserves each block, that
`M(λ)^∨` has simple socle `L(λ)`, that `dim Hom(M(μ), M(λ)^∨) = δ_{λμ}`, and that
`Ext^1_O(M(μ), M(λ)^∨) = 0` (Humphreys Theorem 3.3 (b)–(d)). The Kac–Moody construction is
KacMoody §3.4's contravariant dual; in finite type it is this one.

*Needs:* §0.1; KacMoody §3.4; LocallyAnalyticRepresentationsOfLocalGroups §4.4.

### 2.3 Projectives and standard filtrations

Prove (Humphreys §§3.7–3.10, 6.12–6.13):

- a module has a *standard filtration* if it has a filtration with Verma subquotients; the
  multiplicity `(M : M(λ)) = dim Hom(M, M(λ)^∨)` is independent of the filtration
  (Humphreys Theorem 3.7);
- `O` has enough projectives (`enoughProjectives_categoryO`); each `L(λ)` has a projective cover
  `P(λ) → L(λ)` (Tau Ceti
  `TauCeti.IsProjectiveCover`), `P(λ)` indecomposable and unique up to isomorphism, and
  `dim Hom(P(λ), M) = [M : L(λ)]` (Humphreys Theorems 3.8 and 3.9);
- every projective has a standard filtration; `P(λ)` has one with top `M(λ)`, `(P(λ) : M(λ)) = 1`
  and all other factors `M(μ)` with `μ > λ` (Humphreys Theorem 3.10);
- **the Ext criterion**: `M` has a standard filtration iff `Ext^1_O(M, N^∨) = 0` for every `N` with
  a standard filtration, iff `Ext^1_O(M, M(λ)^∨) = 0` for all `λ` (Humphreys §§6.12–6.13);
- `Ext^n_O(M(μ), M(λ)^∨) = 0` for `n > 0`.

*Needs:* §§1.2, 2.2; Tau Ceti `TauCeti.IsProjectiveCover`; Mathlib `CategoryTheory.Projective`,
`CategoryTheory.EnoughProjectives`, `CategoryTheory.Abelian.Ext`.

### 2.4 BGG reciprocity and the highest weight structure

Prove:

- **BGG reciprocity** (Humphreys Theorem 3.11): `(P(λ) : M(μ)) = [M(μ) : L(λ)]` for all `λ, μ`.
- **Each block is a finite highest weight category** (Cline–Parshall–Scott Example 3.3(c) and
  Theorem 3.6; Humphreys §§3.13, 13.7). For a block `O_λ` let
  `P = ⊕_{x} P(x · λ)`, over coset representatives of `W_[λ]/W_λ°`, and `A_λ = End_O(P)^op`. Then
  `Hom_O(P, −) : O_λ ≃ A_λ-mod` (finitely generated left modules, `A_λ` acting by precomposition),
  and `A_λ` is a split quasi-hereditary `K`-algebra whose standard modules are the images of the
  Verma modules, with the order `≤`. Route: feed the data of §§2.2–2.3 (Verma modules with simple
  heads and lower support, the kernel flags of `P(λ) → M(λ)` by higher Vermas, the duality fixing
  simples) into StratifiedAlgebras S8.1, and apply its S2.2 and S2.3.
- **Finite global dimension** (Humphreys Theorem 6.9): the principal block `O_0` has global
  dimension `2ℓ(w₀)`; every block has finite global dimension, by StratifiedAlgebras S2.3.

*Needs:* §§2.1–2.3; StratifiedAlgebras S2.2, S2.3, S8.1.

**Checks.**

- `sl₂`, principal block: `P(0) = M(0)`, `P(−2)` has a standard filtration `0 → M(0) → P(−2) →
  M(−2) → 0`, so `(P(−2) : M(0)) = 1 = [M(0) : L(−2)]` and `(P(0) : M(−2)) = 0 = [M(−2) : L(0)]`.
  `A_0` is the algebra of StratifiedAlgebras' rank-one check for S8.1, of dimension `5`
  (`dim End P(0) = 1`, `dim End P(−2) = 2`, `dim Hom(P(0), P(−2)) = dim Hom(P(−2), P(0)) = 1`),
  and its global dimension is `2 = 2ℓ(w₀)`.

### 2.5 Tilting modules

Prove that for each `λ` there is a unique indecomposable `T(λ)` in `O` with both a standard
filtration and a filtration by duals of Verma modules, with `(T(λ) : M(λ)) = 1` and all other
factors `M(μ)`, `μ < λ` (Humphreys Theorem 11.2), and that `T(λ)` for `λ` antidominant in its block
is `M(λ)`, while for `λ` dominant regular integral `T(λ) = P(w₀ · λ)` (Humphreys §§11.1–11.2 and
Theorem 7.16). Route: specialize StratifiedAlgebras S3.1 to `A_λ`.

*Needs:* §2.4; StratifiedAlgebras S3.1.

### 2.6 The BGG resolution

Prove (Humphreys Theorems 6.2 and 6.5): for `λ` dominant integral with `L(λ)` finite-dimensional,
there is an exact sequence
`0 → C_m → ⋯ → C_1 → C_0 → L(λ) → 0`, `C_k = ⊕_{ℓ(w) = k} M(w · λ)`, `m = ℓ(w₀)`; and
`Ext^1_O(M(μ), M(λ)) ≠ 0` for `μ = s_α · λ < λ` with `α` simple. Route: the weak BGG resolution
from the Koszul complex `U(𝔤) ⊗_{U(𝔟)} Λ^k(𝔤/𝔟) ⊗ L(λ)` (Humphreys §6.2), its exactness, and the
analysis of weights of exterior powers (Humphreys §§6.3–6.4).

*Needs:* §§1.4, 2.3; Mathlib `ExteriorAlgebra`.

**Checks.**

- `sl₂`, `λ = n ∈ ℕ`: `0 → M(−n − 2) → M(n) → L(n) → 0`.
- The Euler characteristic of the resolution is the Weyl character formula
  `ch L(λ) = Σ_w (−1)^{ℓ(w)} ch M(w · λ)`, the finite case of KacMoody §4.4.

## Layer 3: functors on O

### 3.1 Translation functors

For `λ, μ` with `μ − λ` integral, let `ν` be the dominant `W`-conjugate of `μ − λ`, and define
`T_λ^μ M = pr_μ(L(ν) ⊗ pr_λ M)`, with `pr_λ` the projection onto `O_{χ_λ}` (Humphreys §7.1).
Prove (Humphreys §§7.1–7.14):

- `T_λ^μ` is exact, commutes with duality, and is left and right adjoint to `T_μ^λ`
  (Humphreys Propositions 7.1 and 7.2);
- for `λ, μ` antidominant and compatible with `μ` in the closure of the facet of `λ`:
  `T_λ^μ M(w · λ) ≅ M(w · μ)` (Humphreys Theorem 7.6), `T_λ^μ L(w · λ)` is `L(w · μ)` or `0`
  (Humphreys Proposition 7.7), and it is `L(w · μ)` iff `w · μ` lies in the upper closure of the
  facet of `w · λ` (Humphreys Theorem 7.9);
- if `λ, μ` lie in the same facet, `T_λ^μ : O_λ → O_μ` is an equivalence (Humphreys Theorem 7.8);
- translation sends projectives to projectives, and `T_μ^λ P(w · μ) ≅ P(w · λ)` when `w · μ` lies
  in the upper closure of the facet of `w · λ` (Humphreys Theorems 7.11 and 7.12): by adjunction
  `Hom(T_μ^λ P(w · μ), L(y · λ)) ≅ Hom(P(w · μ), T_λ^μ L(y · λ))`, which the second bullet makes
  one-dimensional for `y = w` and zero otherwise; translation out of a wall `T_μ^λ M(w · μ)` has a
  standard filtration with factors `M(wx · λ)`, `x ∈ W_μ°` (Humphreys Theorem 7.14).
- In the setting of the second bullet, if `T_λ^μ L(x · λ) ≅ L(x · μ)` then
  `[T_λ^μ M : L(x · μ)] = [M : L(x · λ)]` for all `M` in `O` (Humphreys §7.7, Exercise; prove it).

*Needs:* §§2.1–2.4; the Lie module structure on tensor products (`Mathlib.Algebra.Lie.TensorProduct`).

**Checks.**

- `sl₂`, `λ = 0`, `μ = −1`: `T_0^{−1} M(0) = M(−1)`, `T_0^{−1} M(−2) = M(−1)`, `T_0^{−1} L(0) = 0`,
  `T_0^{−1} L(−2) = M(−1)` (Humphreys §7.7, Example).
- `sl₂`, `λ = −2`, `μ = −1`: `T_λ^μ P(−2)` has the two Verma factors `M(−1)`, so it is
  `M(−1) ⊕ M(−1)` and not `P(−1) = M(−1)`: translation onto the wall does not send `P(w · λ)` to
  `P(w · μ)`. Out of the wall, `T_μ^λ P(−1) = T_μ^λ M(−1)` has the Verma factors `M(0)` and
  `M(−2)` and is `P(−2)`, the fourth bullet for `w = 1`.

### 3.2 Wall-crossing

For `λ` regular antidominant integral and `μ` antidominant with `W_μ° = {1, s}`, `s ∈ S_[λ]`,
define `Θ_s = T_μ^λ T_λ^μ` on `O_λ` (Humphreys §7.15). Prove: `Θ_s` is exact and self-adjoint;
for `w < ws`, `Θ_s M(w · λ) ≅ Θ_s M(ws · λ)` has a standard filtration with submodule
`M(ws · λ)` and quotient `M(w · λ)` (Humphreys Theorem 7.14); `Θ_s` sends projectives to
projectives; and the antidominant projective `P(λ)` is self-dual, the injective hull of `L(λ)`,
with `(P(λ) : M(w · λ)) = 1` for all `w ∈ W_[λ]` (Humphreys Theorem 7.16).

*Needs:* §3.1.

### 3.3 Projective functors

A *projective functor* is a direct summand of `M ↦ F ⊗ M` for a finite-dimensional `F`, restricted
to `O` (Bernstein–Gelfand Definition 3.1; Humphreys §10.5). Prove:

- projective functors are exact, preserve projectives, have projective adjoints, and commute with
  `pr_χ` up to splitting (Bernstein–Gelfand Lemma 3.2; Humphreys §10.5);
- **morphisms** (Bernstein–Gelfand Theorem 3.5; Humphreys Theorem 10.7): let `J_χ ⊆ Z(𝔤)` be the
  kernel of a central character `χ`, and `F, G` direct summands of functors `E ⊗ −`, `E`
  finite-dimensional, on the category of `𝔤`-modules annihilated by `J_χ`; for `M(λ)` with
  central character `χ`, evaluation `Hom(F, G) → Hom(F M(λ), G M(λ))` is injective, and bijective
  when `λ` is dominant;
- **classification** (Bernstein–Gelfand Theorem 3.3; Humphreys Theorem 10.8): every projective
  functor is a finite direct sum of indecomposable ones. Let `Ξ` be the set of pairs `(μ, λ)` with
  `μ − λ` integral, modulo the diagonal dot action of `W`; each class has a representative with
  `λ` dominant and `μ` minimal in `W_λ° · μ` (Bernstein–Gelfand state this in `ρ`-shifted
  weights). For each such representative there is an indecomposable projective functor `F_{μ,λ}`,
  unique up to isomorphism, with `F_{μ,λ} M(λ) ≅ P(μ)` and `F_{μ,λ} M(ν) = 0` for `χ_ν ≠ χ_λ`, and
  `(μ, λ) ↦ F_{μ,λ}` is a bijection from `Ξ` onto the isomorphism classes of indecomposable
  projective functors;
- in particular, on the principal block the indecomposable projective functors are
  `θ_w = F_{w · 0, 0}`, `w ∈ W`, with `θ_w M(0) ≅ P(w · 0)`;
- (Bernstein–Gelfand Theorem 3.4) a projective functor is determined up to isomorphism by the
  endomorphism `[M] ↦ [FM]` it induces on `K₀(O)`; this assignment is additive and multiplicative,
  adjoint functors induce adjoint operators for the inner product on `K₀(O)` of
  Bernstein–Gelfand §1.12, and the operators commute with the `W`-action on `K₀(O)`.

The functors `Θ_s` of §3.2 are the `θ_s`.

*Needs:* §§3.1, 3.2.

**Checks.**

- `sl₂`, principal block: the indecomposable projective functors are the identity and
  `θ_s = Θ_s`, with `θ_s M(0) = P(−2)` and `θ_s θ_s ≅ θ_s ⊕ θ_s`: on `K₀(O_0)` with basis
  `[M(0)], [M(−2)]`, `θ_s` acts by the matrix with all entries `1`, whose square is twice itself.
- `sl₂`, `λ = −1`, dominant with `W_λ° = {1, s}`: the class of `(0, −1)` is
  `{(0, −1), (−2, −1)}`, and its representative has `μ = −2`, the minimal element of
  `W_λ° · 0 = {0, −2}`; its functor is translation out of the wall, with value `P(−2)` on `M(−1)`
  (§3.1, Checks). The maximal choice `μ = 0` would ask for `F M(−1) ≅ P(0) = M(0)`, which no
  projective functor gives: `F M(−1)` is a direct summand of the projective
  `pr_{χ_0}(E ⊗ M(−1))`, whose standard filtration has as many factors `M(0)` as `M(−2)`, so it is
  a direct sum of copies of `P(−2)`.
- `sl₂`, principal block: multiplication by `c − χ(c)`, `c` the Casimir element, is an
  endomorphism of the identity functor that vanishes on every Verma module of the block but not
  on `P(−2)`, since `Z(𝔤) → End P(−2) ≅ K[x]/(x²)` is onto (§4.1). `P(−2)` is annihilated by
  `J_χ²` and not by `J_χ`, so the morphism theorem fails on the modules annihilated by a power of
  `J_χ`.

### 3.4 Twisting functors

For `s ∈ S` simple with root vector `f_s ∈ 𝔤_{−α_s}`, let `U_s` be the localization of `U(𝔤)` at
the Ore set `{f_s^n}` and define Arkhipov's twisting functor
`T_s M = φ_s((U_s/U(𝔤)) ⊗_{U(𝔤)} M)`, `φ_s` the twist by an automorphism of `𝔤` lifting `s`
(Humphreys §12.7). Prove (Humphreys Theorem 12.6, (a)–(f), with the construction of §12.7):

- `T_s` preserves `O` and each `O_χ`, is right exact, and commutes with projective functors;
- `T_s M(λ) ≅ M(s · λ)` when `s · λ < λ`;
- `T_s T_t T_s ⋯ ≅ T_t T_s T_t ⋯` (braid relations), so `T_w` is defined for `w ∈ W`;
- the left derived functor `L T_s` is an autoequivalence of `D^b(O_λ)`.

*Needs:* §§2.3, 3.3; Mathlib `OreLocalization`, `CategoryTheory.Functor.leftDerived`.

## Layer 4: Soergel's functor V

### 4.1 The coinvariant algebra and the Endomorphismensatz

Let `S = Sym(𝔥)`, graded with `deg 𝔥 = 2`, and `C = S/(S^W_+)` the coinvariant algebra of `W` on
`𝔥` (ReflectionInvariantTheory §3.5, over `K`). For `λ` integral dominant let
`W_λ = {w ∈ W : w · λ = λ}`. Let `ξ : Z(𝔤) → S` be the Harish-Chandra homomorphism normalized
by `ξ(z) − z ∈ U(𝔤)𝔫⁺` (Soergel §1.2). Prove:

- (Soergel Proposition 1) for `P` an antidominant projective (projective cover of a simple Verma
  module), multiplication `Z(𝔤) → End_O P` is surjective;
- **Endomorphismensatz** (Soergel Endomorphismensatz 3; Humphreys §13.12): (i) the image of
  `Z(𝔤) → S → C`, the composite of `ξ`, translation by `λ` and the projection, is `C^{W_λ}`, and
  (ii) its kernel is the annihilator of `P(w₀ · λ)`. Hence `End_O P(w₀ · λ) ≅ C^{W_λ}` canonically,
  a commutative graded local algebra of dimension `|W/W_λ|`.

Route: (i) is classical invariant theory (Soergel, Bemerkung 2 after Endomorphismensatz 3); (ii)
by deformation of `λ` over a power series ring, following Soergel's proof of Endomorphismensatz 3.

*Needs:* §§2.3, 3.2; ReflectionInvariantTheory §3.5; Tau Ceti `TauCeti.harishChandraIso`.

**Checks.**

- `sl₂`, `λ = 0`: `C = K[x]/(x²)`, `W_0 = 1`, `End P(−2) ≅ K[x]/(x²)`, of dimension `2 = |W|`.
- `λ = −ρ` (most singular): `W_λ = W`, `C^W = K`, and `P(−ρ) = M(−ρ)` has `End = K`.

### 4.2 The Struktursatz

Let `P = P(w₀ · λ)` for `λ` integral dominant and `V = Hom_O(P, −) : O_λ → mod-C^{W_λ}`. Prove
**the Struktursatz** (Soergel Struktursatz 2 and Struktursatz 9; Humphreys §13.11): for every `M` in
`O` and every projective `Q` in the block, `V : Hom_O(M, Q) → Hom_{C^{W_λ}}(VM, VQ)` is an
isomorphism. In particular `V` is fully faithful on projectives, and
`O_λ ≃ mod-End_{C^{W_λ}}(⊕_x V P(x · λ))`.

*Needs:* §4.1; StratifiedAlgebras S2.2 (projective generator).

### 4.3 V on projective objects

Regular case, `λ = 0`. Prove:

- (Soergel §2.4, Theorem 10 and its Korollar 1) `V ∘ Θ_s ≅ C ⊗_{C^s} V` as functors
  `O_0 → mod-C`, `Θ_s` the wall-crossing functor of §3.2;
- hence, for a reduced expression `x = s_1 ⋯ s_r`, `P(x · 0)` is a direct summand of
  `Θ_{s_r} ⋯ Θ_{s_1} M(0)` and `V P(x · 0)` is a direct summand of
  `C ⊗_{C^{s_r}} C ⊗_{C^{s_{r−1}}} ⋯ ⊗_{C^{s_1}} K`; and
- **Soergel Theorem 4**: `V P(x · 0) ≅ D_x`, where `D_x` is the indecomposable graded `C`-module
  of Soergel's Zerlegungssatz 1(iii): the direct summand of `C ⊗_{C^{s_r}} ⋯ ⊗_{C^{s_1}} K`, for a
  reduced expression `x = s_1 ⋯ s_r`, that is not a summand of such a module for a shorter
  expression.
- **Comparison with Soergel bimodules over `R`.** Let `R = Sym(𝔥)` with the realization of
  SoergelBimodules Conventions 2 on `X = 𝔥` whose roots are the coroots `α^∨ ∈ 𝔥` and whose
  coroots are the roots `α ∈ 𝔥^*` (the Cartan realization of the dual root system, of finite type),
  `B_y` the indecomposable Soergel bimodule of SoergelBimodules §1.4, and `K = R/R_+`. Since `R^W`
  acts on a Soergel bimodule equally from both sides, `B ⊗_R K` is a graded `C`-module, and
  `(B_{s_r} ⊗_R ⋯ ⊗_R B_{s_1}) ⊗_R K ≅ C ⊗_{C^{s_r}} ⋯ ⊗_{C^{s_1}} K` up to a shift (`R^s → C^s`
  is onto in characteristic `0`). Prove that for Soergel bimodules `B, B′` reduction induces an
  isomorphism of graded spaces `Hom^•(B, B′) ⊗_R K ≅ Hom_C(B ⊗_R K, B′ ⊗_R K)`, where `Hom^•` is
  the graded free right `R`-module of SoergelBimodules §1.4, and that `B_{x^{−1}} ⊗_R K ≅ D_x`. So
  `Hom_C(D_x, D_y) ≅ Hom^•(B_{x^{−1}}, B_{y^{−1}}) ⊗_R K`, whose graded dimension is the graded
  rank that the Hom formula of SoergelBimodules §1.4 computes from characters: the form §5.2
  consumes. The reduction is one-sided: `K ⊗_R Hom^•(B, B′) ⊗_R K` is too small (Check). Route:
  for `B = R` the left side is `Γ_{≤e}B′ ⊗_R K`, the part of `B′` supported on the diagonal, which
  injects into `B′ ⊗_R K` because `B′/Γ_{≤e}B′` is filtered by shifts of the free right
  `R`-modules `R_x` (SoergelBimodules §1.3). For `B′` the Bott–Samelson bimodule of
  `(s_r, …, s_1)` both sides have dimension the number of subexpressions with product `e`: on the
  left by the Hom formula, on the right because `Hom_C(K, V F) ≅ Hom_O(M(0), F)` (the Struktursatz
  and `V M(0) = K`) has dimension `(F : M(0))` for `F = Θ_{s_r} ⋯ Θ_{s_1} M(0)` (§3.2). The general
  case follows from the self-adjointness of `B_s ⊗_R −` and of `C ⊗_{C^s} −` and by passing to
  direct summands; then `B_{x^{−1}} ⊗_R K ≅ D_x` by induction on `ℓ(x)`, its degree-zero
  endomorphism ring being a quotient of the local ring `End(B_{x^{−1}})`.

*Needs:* §§3.2, 4.2; SoergelBimodules §§1.2–1.4 (Bott–Samelson and Soergel bimodules, the support
filtration and characters, Hom formula, classification of the `B_y`) and §4.5 (their hypotheses
hold for this realization over `K`).

**Checks.**

- `sl₂`, `x = y = s`: `D_s = C ⊗_{C^s} K = C = K[x]/(x²)`, since `C^s = K`, so `End_C(D_s)` is
  two-dimensional, as `End_O P(−2)` is (§4.1). A bimodule endomorphism of `B_s` is determined by
  the image of `1 ⊗ 1`, which can be any element, so `End^•(B_s) ≅ B_s` and
  `End^•(B_s) ⊗_R K = R/R^s_+R` is two-dimensional, the value at `v = 1` of the
  graded rank `1 + v⁻²` of SoergelBimodules §1.4's Check, while
  `K ⊗_R End^•(B_s) ⊗_R K = K ⊗_{R^s} K = K` is one-dimensional.

### 4.4 Equivalences of blocks

Prove (Soergel Theorem 11 and the Bemerkung after it; Humphreys §13.13): for antidominant `λ, λ'`
(for Lie algebras `𝔤, 𝔤'` with Cartan and Borel subalgebras) and an isomorphism of Coxeter systems
`(W_[λ], S_[λ]) ≅ (W_[λ'], S_[λ'])` carrying `S_[λ] ∩ W_λ°` onto `S_[λ'] ∩ W_{λ'}°`, there is an
equivalence `O_λ ≃ O_{λ'}` sending `L(x · λ)` to `L(x' · λ')` and `M(x · λ)` to `M(x' · λ')`. In
particular every block is equivalent to an integral block of a semisimple Lie algebra whose Weyl
group is `(W_[λ], S_[λ])`. Route: `V` and the Struktursatz for nonintegral `λ` (Soergel
Struktursatz 9), with `End P` described by the coinvariants of `W_[λ]` (Soergel
Endomorphismensatz 7), reducing to regular `λ` by Soergel Theorem 10 (under `V`, translation onto
a wall becomes restriction of scalars).

*Needs:* §§4.1–4.3; ReflectionInvariantTheory §3.1.

**Checks.**

- `sl₃`, `λ = (1/2)ϖ_1 − ϖ_2 − ρ`: `λ + ρ` pairs to `1/2`, `−1`, `−1/2` with `α_1^∨`, `α_2^∨`,
  `(α_1 + α_2)^∨`, so `λ` is antidominant and regular, `W_[λ] = {1, s_2}`, and `O_λ` is equivalent
  to the principal block of `sl₂`. For `λ = (1/2)ϖ_1 − ρ` instead, `W_λ° = W_[λ]` and `O_λ` is
  equivalent to the semisimple singular block of `sl₂`.

## Layer 5: the Kazhdan–Lusztig conjecture

### 5.1 Statement

Prove the following, for every `𝔤` as in Conventions.

- **Regular integral blocks** (Humphreys §8.4, (1) and (2)): for `λ` antidominant, regular and
  integral and `x, w ∈ W`,
  `[M(w · λ) : L(x · λ)] = P_{w₀w, w₀x}(1)`, equivalently in `K₀(O_λ)`,
  `[L(w · λ)] = Σ_{x ≤ w} (−1)^{ℓ(w) − ℓ(x)} P_{x,w}(1) [M(x · λ)]`. For `λ = −2ρ` this is the
  principal-block multiplicity theorem of SpringerResolutionAndCharacteristicCycles §11.3, whose
  `m_{w,v} = [M(ww₀ · 0) : L(vw₀ · 0)]` is `[M(w · (−2ρ)) : L(v · (−2ρ))]`; it is cited from there.
  Route for the other `λ`: the translation equivalence `O_{−2ρ} ≃ O_λ` of §3.1 (Humphreys
  Theorem 7.8), which sends `M(w · (−2ρ))` to `M(w · λ)` and `L(w · (−2ρ))` to `L(w · λ)`.
- **Singular integral blocks**: for `λ` antidominant integral, `x ∈ W` minimal in `xW_λ°` and
  `w ∈ W`, `[M(w · λ) : L(x · λ)] = P_{w₀w, w₀x}(1)`. Route: translate from the regular block by
  §3.1 (Theorem 7.6, Theorem 7.9 and the multiplicity statement of its last bullet).
- **Nonintegral blocks**: for `λ` antidominant, with `w_[λ]` the longest element of `W_[λ]` and
  `P^{[λ]}` the Kazhdan–Lusztig polynomials of `(W_[λ], S_[λ])`, and `x, w ∈ W_[λ]` with `x`
  minimal in `xW_λ°`: `[M(w · λ) : L(x · λ)] = P^{[λ]}_{w_[λ]w, w_[λ]x}(1)`. Route: §4.4 reduces to
  an integral block.
- **Characters**: consequently `ch L(x · λ)` is the alternating sum of Verma characters with
  coefficients `P_{·,·}(1)`, and by BGG reciprocity `(P(x · λ) : M(w · λ)) = P_{w₀w, w₀x}(1)` in the
  regular integral case.

*Needs:* §§1.4, 2.4, 3.1, 4.4; KazhdanLusztigCombinatorics §§1.3–1.4;
SpringerResolutionAndCharacteristicCycles §11.3.

**Checks.**

- Extreme cases (Humphreys §8.4): `M(λ)` antidominant is simple, `P_{w₀,w₀} = 1`; for `w = w₀`
  all `P_{x, w₀} = 1` and the formula is the Weyl character formula of §2.6.
- In the dominant notation the regular case reads `[M(y · 0) : L(z · 0)] = P_{y,z}(1)`, since
  `w · (−2ρ) = ww₀ · 0` and `P` is invariant under conjugation by `w₀`. For `sl₄`,
  `[M(0) : L(z · 0)] = P_{1,z}(1)` is `2` for `z = s_2s_1s_3s_2` and `z = s_1s_2s_3s_2s_1`
  (where `P_{1,z} = 1 + q`) and `1` for the other `22` elements of `S_4`, as Humphreys §8.4
  (Exercise) predicts.
- Principal block indexing: `w · (−2ρ) = −wρ − ρ = ww₀ · 0`, so the regular case at `λ = −2ρ` is
  `m_{w,v} = [M(ww₀ · 0) : L(vw₀ · 0)] = P_{w₀w, w₀v}(1)` of SpringerResolutionAndCharacteristicCycles
  §11.3 with the same indices.

### 5.2 Graded Hom spaces between projectives

In the principal block (`λ = 0`, dot-dominant convention, equivalently `−2ρ` by `w ↦ ww₀`), for
`x, y ∈ W`, prove:

- `Hom_O(P(x · 0), P(y · 0)) ≅ Hom_C(D_x, D_y) ≅ Hom^•(B_{x^{−1}}, B_{y^{−1}}) ⊗_R K` (Soergel
  Theorem 4 and the Struktursatz, then §4.3), which grades `Hom_O(P(x · 0), P(y · 0))`; its graded
  dimension is the graded rank that Soergel's Hom formula (SoergelBimodules §1.4) computes from
  `ch B_{x^{−1}}` and `ch B_{y^{−1}}`.
- **Soergel's conjecture** `ch B_x = C'_x` for the realization of §4.3 over `K` is
  SoergelBimodules §4.5 (finite Weyl groups over every field of characteristic `0`), which
  transfers Elias–Williamson's theorem over `ℝ` (SoergelBimodules §4.2; Elias–Williamson,
  Theorem 1.1; their abstract records that the Kazhdan–Lusztig conjecture follows by Soergel's
  results). §4.5 is stated for the realization from a finite-type Cartan matrix over `ℚ`; here it
  is applied to the transposed Cartan matrix (that of `Φ^∨`), base changed to `K`. Hence the
  graded dimensions of the first bullet are given by Kazhdan–Lusztig polynomials; Layer 6 uses
  them.

*Needs:* §§2.4, 4.2, 4.3; KazhdanLusztigCombinatorics §1.3; SoergelBimodules §§1.4, 4.2, 4.5.

**Checks.**

- At `v = 1`, with `ch B_w = C'_w`, the dimension of the first bullet is
  `Σ_z P_{z,x}(1) P_{z,y}(1)` (using `P_{u^{−1}, v^{−1}} = P_{u,v}`), while
  `dim Hom_O(P(x · 0), P(y · 0)) = [P(y · 0) : L(x · 0)]`, which is
  `Σ_z [M(z · 0) : L(x · 0)] [M(z · 0) : L(y · 0)]` by §2.3 and BGG reciprocity; by §5.1 the two
  agree. Both are `N = M Mᵀ` for a unitriangular
  matrix `M` (rows and columns ordered compatibly with the Bruhat order), and such a factorization
  is unique, so this computation alone also gives `[M(z · 0) : L(x · 0)] = P_{z,x}(1)`: Soergel's
  algebraic proof of the principal case of §5.1 (Soergel §1.1, Bemerkung 5 after
  Zerlegungssatz 1).
- `sl₂`: `D_1 = K` and `D_s = C = K[x]/(x²)`; the four spaces `Hom_C(D_x, D_y)` have dimensions
  `1, 1, 1, 2`, in total `5 = dim A_0` (§2.4, Check).

## Layer 6: graded category O and Koszul duality

### 6.1 Koszul rings

Use the Koszul rings of DGAInfinity Layer 11: a positively graded ring `A = ⊕_{j≥0} A_j` with
`A_0` semisimple and a graded projective resolution of `A_0` whose `i`-th term is generated in
degree `i` (BGS Definition 1.1.2; DGAInfinity §11.2); the Koszul dual `E(A) = Ext^•_A(A_0, A_0)`;
for left finite Koszul `A`, `E(A)` is Koszul and `E(E(A)) ≅ A` (BGS Theorem 1.2.5; DGAInfinity
§11.4), with the derived equivalence of BGS Theorem 1.2.6, constructed in BGS Theorem 2.12.6
(DGAInfinity §11.2b).

*Needs:* DGAInfinity §§11.2, 11.2b, 11.4.

### 6.2 Koszulity of the blocks

For `λ` integral dominant let `S_λ = {s ∈ S : s · λ = λ}`, `L_λ` the sum of the simple objects
`L(x · λ)` of `O_λ`, `P_λ` the sum of their projective covers and `A_λ = End_O(P_λ)^op` the algebra
of §2.4. BGS work with `End_O(P_λ)`, whose finitely generated right modules form `O_λ` (BGS §1.1);
the duality of §2.2 gives `A_λ ≅ End_O(P_λ)` (BGS §1.3). Prove:

- (BGS Theorem 1.1.1) `End_O P_0 ≅ Ext^•_O(L_0, L_0)` and this ring is Koszul;
- (BGS Theorems 3.9.1 and 3.10.2) the algebras `A_λ` carry Koszul gradings, compatible with the idempotents of the simple objects, and the
  grading is the one induced on `End_C(⊕_x D_x)` from the grading of the `D_x` (Soergel §1.2,
  Bemerkung 2 after Theorem 4);
- (BGS Remark 2 after Theorem 1.1.3) `A_0` is Koszul self-dual.

Define the graded category `O^ℤ_λ` as finitely generated graded `A_λ`-modules, with grading shift
`(M⟨n⟩)_j = M_{j−n}` (BGS §1.2), graded lifts of `M(x · λ)`, `L(x · λ)`, `P(x · λ)`, and the
forgetful functor to `O_λ`.
Prove (BGS Theorem 3.11.4(i) and Proposition 3.11.6): `dim Ext^i_O(M(x · λ), L(y · λ))` is the
multiplicity of a shifted graded simple module in a graded parabolic Verma module of the Koszul
dual block, as in the diagram of BGS Theorem 3.11.4(i); and Verma modules are rigid, their socle
and radical filtrations coinciding.

Route: Koszulity from Soergel's description by graded `C`-modules together with
the numerical Koszulity criterion `P(A, t) P(E(A), −t) = 1` (BGS first proof of Theorem 3.9.1),
the Hilbert polynomials being computed from the Kazhdan–Lusztig polynomials of §5.2. The
characters of `B_x` (SoergelBimodules §§1.3, 4.5) make this route algebraic; BGS's original
route uses the geometry of the flag variety.

*Needs:* §§4.2, 4.3, 5.2, 6.1; KazhdanLusztigCombinatorics §1.4; SoergelBimodules §§1.3–1.4, 4.5.

### 6.3 Parabolic–singular duality

For a standard parabolic `𝔮 ⊇ 𝔟` with simple reflections `S_𝔮` let `O^𝔮` be the parabolic category
of Layer 7 and `O^𝔮_0` its principal block, with simple objects `L^𝔮_x = L(x^{−1}w₀ · 0)` for `x` in
the set `W^𝔮` of longest representatives of `W/W_𝔮`, and projective covers `P^𝔮_x`. Prove
**Beilinson–Ginzburg–Soergel Koszul duality** (BGS Theorems 1.1.3, 3.7.1, 3.10.2 and 3.11.1): if
`S_λ = S_𝔮`, then

- `End_O(⊕ P(x · λ)) ≅ Ext^•_{O^𝔮}(⊕ L^𝔮_x, ⊕ L^𝔮_x)` and
  `End_{O^𝔮}(⊕ P^𝔮_x) ≅ Ext^•_O(⊕ L(x · λ), ⊕ L(x · λ))`, sums over `x ∈ W^λ = W^𝔮`, with the
  idempotents corresponding;
- both right-hand sides are Koszul and Koszul dual to each other;
- there is a contravariant equivalence of triangulated categories
  `K : D^b(O^ℤ_λ) → D^b(O^{𝔮,ℤ}_0)` exchanging graded lifts of projectives and simples and Verma
  modules with parabolic Verma modules, with `K(M[n]) = K(M)[−n]` and
  `K(M⟨n⟩) = K(M)[n]⟨n⟩` (BGS Theorem 3.11.1; the covariant functor of BGS Theorem 1.2.6 has
  `[−n]⟨−n⟩` instead, and the duality composed with it reverses `⟨n⟩`).

*Needs:* §6.2; §§7.1–7.3.

**Checks.**

- `sl₂`: `λ = −ρ` (singular, `S_λ = S`) is dual to `O^𝔤_0`, the finite-dimensional modules in the
  principal block, which is semisimple with one simple: both algebras are `K`.
- `𝔮 = 𝔟`, `λ = 0`: the statement is the self-duality of §6.2.
- Grading witness, `sl₂`, `𝔮 = 𝔟`, `λ = 0`: an arrow of degree one gives a nonzero map
  `P_x → P_y⟨−1⟩` between graded lifts of projectives. `K` sends it to a nonzero element of
  `Hom(L_y[−1]⟨−1⟩, L_x) = Ext^1(L_y⟨−1⟩, L_x)` on the dual side; the rule `[−n]⟨−n⟩` would put it
  in `Ext^{−1} = 0`.

## Layer 7: parabolic category O

### 7.1 The category O^𝔭

For a subset `I` of the simple roots let `𝔭 = 𝔭_I ⊇ 𝔟` be the standard parabolic with Levi
`𝔩_I` (Humphreys §9.1). `O^𝔭` is the full subcategory of `O` of modules that are locally finite
over `𝔭` and direct sums of finite-dimensional simple `𝔩_I`-modules (Humphreys §9.3); it is the
category `O^𝔭` of LocallyAnalyticRepresentationsOfLocalGroups §4.2, which proves it closed under
submodules, quotients and finite direct sums. Prove that `O^𝔭` is closed under tensoring with
finite-dimensional modules, under duality and under extensions in `O`, so that it is a Serre
subcategory of `O` (Mazorchuk, Lectures on algebraic categorification, §4.6), and that its simple
objects are the `L(λ)` with `λ ∈ Λ_I^+ = {λ : ⟨λ, α^∨⟩ ∈ ℕ for α ∈ I}` (Humphreys
Proposition 9.3). Route for extensions: in an extension in `O` of two modules of `O^𝔭`, each
vector generates a finite-dimensional `U(𝔩_I)`-module, `U(𝔩_I)` being Noetherian, and it is
semisimple because the centre of `𝔩_I` lies in `𝔥`.

*Needs:* §§0.1, 2.2; LocallyAnalyticRepresentationsOfLocalGroups §4.2.

**Checks.**

- `𝔭 = 𝔤`: `O^𝔤` consists of the finite-dimensional modules in `O`; an extension in `O` of two of
  them is finite-dimensional, hence semisimple by Weyl's theorem, so it lies in `O^𝔤`.

### 7.2 Parabolic Verma modules and their characters

For `λ ∈ Λ_I^+` the parabolic Verma module is `M_I(λ) = U(𝔤) ⊗_{U(𝔭)} F_I(λ)`, `F_I(λ)` the simple
finite-dimensional `𝔩_I`-module of highest weight `λ` (Humphreys §9.4). Prove:
`M_I(λ)` lies in `O^𝔭`, is the largest quotient of `M(λ)` in `O^𝔭`, has simple head `L(λ)`, and
`ch M_I(λ) = Σ_{w ∈ W_I} (−1)^{ℓ(w)} ch M(w · λ)` (Humphreys Proposition 9.6). Consequently the
composition multiplicities `[M_I(λ) : L(μ)]` are alternating sums of the multiplicities of §5.1,
`[M_I(w · λ) : L(x · λ)] = Σ_{z ∈ W_I} (−1)^{ℓ(z)} P_{w₀zw, w₀x}(1)` for `λ` antidominant regular
integral (with `w` such that `w · λ ∈ Λ_I^+`), Humphreys §9.7.

*Needs:* §§5.1, 7.1.

**Checks.**

- `𝔭 = 𝔤` and `λ ∈ Λ_I^+`, that is, `⟨λ, α^∨⟩ ∈ ℕ` for every simple `α`: `M_I(λ) = L(λ)` is
  finite-dimensional and the character formula is Weyl's.
- `𝔭 = 𝔟`: `M_∅(λ) = M(λ)`.

### 7.3 Projectives and reciprocity in O^𝔭

Prove (Humphreys Theorem 9.8): `O^𝔭` has enough projectives; `M_I(λ)` is projective for `λ`
dominant; projectives tensored with finite-dimensional modules stay projective; every projective is
a direct sum of indecomposable `P_I(λ)`, `λ ∈ Λ_I^+`, projective covers of `L(λ)`; projectives
have standard filtrations by parabolic Verma modules with `(P_I(λ) : M_I(λ)) = 1` and other factors
`M_I(μ)`, `μ > λ`; and `(P_I(λ) : M_I(μ)) = [M_I(μ) : L(λ)]`. Each `O^𝔭_χ` is a finite highest
weight category (StratifiedAlgebras S2.2 applied to the data above).

The **Zuckerman functor** `Γ^𝔭 : O → O^𝔭`, the largest quotient lying in `O^𝔭`, is left adjoint
to the inclusion. Prove: `Γ^𝔭` is right exact, sends projectives of `O` to projectives of `O^𝔭`,
`Γ^𝔭 P(λ) ≅ P_I(λ)` for `λ ∈ Λ_I^+`, `Γ^𝔭 P(λ) = 0` otherwise, `Γ^𝔭 M(λ) = M_I(λ)` for
`λ ∈ Λ_I^+`; its left derived functors `L_iΓ^𝔭` exist on `D^b(O)`. Route: `Γ^𝔭 M = M/N` with `N`
the smallest submodule such that `M/N` lies in `O^𝔭`; it exists because `O^𝔭` is closed under
submodules and finite direct sums (`M/(N₁ ∩ N₂)` embeds in `M/N₁ ⊕ M/N₂`) and `M` is Artinian.
The adjunction is the universal property of this quotient; projectivity of `Γ^𝔭 P` follows from
the adjunction and exactness of the inclusion; the remaining statements follow from the head of
`P(λ)` and §7.2.

*Needs:* §§2.3, 7.2; StratifiedAlgebras S2.2.

### 7.4 Blocks and the BGG resolution of O^𝔭

Prove:

- `O^𝔭 = ⊕_χ O^𝔭_χ`, and each block in `O^𝔭_χ` contains a simple parabolic Verma module
  (Humphreys §9.15, Proposition);
- **the BGG–Lepowsky resolution** (Humphreys Theorem 9.16): for `λ` dominant integral with `L(λ)`
  finite-dimensional (`⟨λ, α^∨⟩ ∈ ℕ` for every simple `α`), as in §2.6, there is an exact
  sequence `0 → C_m → ⋯ → C_0 → L(λ) → 0`, `C_k = ⊕ M_I(w · λ)` over `w ∈ ^I W`, the minimal
  length representatives of `W_I \ W`, with `ℓ(w) = k`, `m = ℓ(w₀) − ℓ(w_I)`.

*Needs:* §§2.1, 2.6, 7.2.

**Checks.**

- `𝔭 = 𝔟`: the resolution is that of §2.6. `𝔭 = 𝔤`: `m = 0`, `C_0 = L(λ)`.
- `sl₃`, `I = {α_1}`, `λ = 0`: `^I W = {1, s_2, s_2s_1}`, giving
  `0 → M_I(s_2s_1 · 0) → M_I(s_2 · 0) → M_I(0) → K → 0`.

### 7.5 Parabolic Koszul duality

Prove that the blocks `O^𝔮_χ` with integral `χ` are Koszul (BGS Theorem 3.10.2 for the regular
block, `A^𝔮` there; the general integral case is Backelin's theorem, in Backelin, *Koszul duality
for parabolic and singular category O*, as reported in Humphreys §13.15), and that the duality of
§6.3 matches translation onto a wall on `O` with the derived Zuckerman functor on `O^𝔮`, and
translation out of a wall with the inclusion (Ryom-Hansen, *Koszul duality of translation- and
Zuckerman functors*; Mazorchuk, Lectures on algebraic categorification, Theorem 10.16 (a)–(b);
Humphreys §13.15).

*Needs:* §§6.2, 6.3, 7.3.

## Scope and ownership

This roadmap owns: the finite-type category `O` over a field of characteristic zero and its
reductive form (§0.1), the transfer from `ℂ` (§0.2), multiplicities (§0.3), the Gabber–Kac
theorem in the form `𝔯 = 0`, derived from the invariant form of KacMoody §1.3 (§1.1), the
Shapovalov and Kac–Kazhdan determinants, Jantzen filtrations and sum formulas
(§1.3), composition factors and simplicity of Verma modules for symmetrizable Kac–Moody algebras
(§§1.4–1.5), the Deodhar–Gabber–Kac decomposition and finite-type blocks (§2.1), the duality,
projectives, standard filtrations, BGG reciprocity, the highest weight structure, tilting modules
and the BGG resolution in finite type (§§2.2–2.6), translation, wall-crossing, projective and
twisting functors (Layer 3), Soergel's Endomorphismensatz, Struktursatz and block equivalences
(Layer 4), the Kazhdan–Lusztig conjecture for all blocks of finite type from the principal
block, and the graded Hom spaces between projectives of the principal block (Layer 5), the Koszul
grading and Koszul duality of `O` (Layer 6), and the parabolic category with parabolic Verma
modules, Zuckerman functors and the BGG–Lepowsky resolution (Layer 7).

It does not own, and cites:

- Kac–Moody algebras, their invariant form with nondegenerate root-space pairings, Verma and
  simple modules, Kac's category `O`, contravariant forms and characters (KacMoody).
- The finiteness and closure properties of `O` and `O^𝔭` and the restricted duality on `O`, for
  split reductive Lie algebras (LocallyAnalyticRepresentationsOfLocalGroups §§4.2, 4.4).
- The principal-block multiplicity theorem in characteristic zero
  (SpringerResolutionAndCharacteristicCycles §11.3).
- Quasi-hereditary algebras, highest weight categories, BGG reciprocity in that generality and
  characteristic tilting modules (StratifiedAlgebras).
- Kazhdan–Lusztig polynomials and the Bruhat order (KazhdanLusztigCombinatorics); the coinvariant
  algebra and the Coxeter presentation (ReflectionInvariantTheory).
- Soergel bimodules, their characters, Soergel's Hom formula and the Elias–Williamson theorem
  (SoergelBimodules §§1.2–1.4, 4.2, 4.5).
- Koszul rings and their duality (DGAInfinity Layer 11).

Outside this roadmap: the Kazhdan–Lusztig conjecture for symmetrizable Kac–Moody algebras
(proved by Kashiwara–Tanisaki and Casian, reported in Humphreys §13.6) and the representation
theory of Kac's `O` beyond §2.1 (projectives exist only in truncated subcategories); category `O`
for Lie superalgebras such as `gl(m|n)`; Enright–Shelton functors, Enright completions, shuffling
functors and primitive ideals (Humphreys Chapters 12–13 beyond §§12.6–12.7); the geometric routes
(Beilinson–Bernstein localization and the perverse-sheaf proof of the principal-block
multiplicity theorem, SpringerResolutionAndCharacteristicCycles Layer 10 and §11.3); quantum and
modular
analogues; the classification of blocks of `O^𝔭` beyond §7.4, which the literature does not
settle in general (Humphreys §9.15).

Neighbouring statements owned elsewhere: LocallyAnalyticRepresentationsOfLocalGroups §§4.1–4.5
develop highest weight theory, `O`, `O^𝔭`, generalized Verma modules of algebraic highest weight,
the restricted duality and low-length Verma multiplicities for split reductive Lie algebras; this
roadmap cites §4.2 in §§0.1, 0.3 and 7.1 and §4.4 in §2.2, and states what they do not (parabolic
Verma modules of arbitrary highest weight in Layer 7, tensoring with finite-dimensional modules,
the `Hom` and `Ext` statements of §2.2). SpringerResolutionAndCharacteristicCycles §11.3 owns the
principal-block multiplicity theorem, which §5.1 cites. HigherHidaAndColemanTheory §6.5 states
the algebraic BGG resolution for the Levi subalgebras of its setting; §2.6 states it for every
split semisimple Lie algebra over a field of characteristic zero.

## Exact supplier contracts

### From Mathlib

`LieAlgebra.IsKilling`, `LieAlgebra.IsKilling.rootSystem`, `LieModule.IsTriangularizable`,
`LieSubalgebra.IsCartanSubalgebra`, `LieModule.IsIrreducible`, `LieSubmodule`,
`LieModuleHom`, `UniversalEnvelopingAlgebra`, `RootPairing.Base`, `RootPairing.Base.IsPos`,
`RootPairing.weylGroup`, `Matrix.ToLieAlgebra`, `IsArtinian`, `IsNoetherian`, `CompositionSeries`,
`CategoryTheory.Projective`, `CategoryTheory.EnoughProjectives`, `CategoryTheory.Abelian.Ext`,
`CategoryTheory.Functor.leftDerived`, `OreLocalization`, `ExteriorAlgebra`, `CoxeterSystem`,
`LinearMap.BilinForm.Nondegenerate`, `Relation.ReflTransGen`.

### From Tau Ceti

Finite type: `TauCeti.IsCategoryO` and its closure lemmas
(`Algebra/Lie/CategoryO/Basic.lean`), `TauCeti.isCategoryO_vermaModule`,
`TauCeti.isCategoryO_irreducibleQuotient`, `TauCeti.isCategoryO_of_finiteDimensional`
(`Algebra/Lie/CategoryO/HighestWeight.lean`); `TauCeti.VermaModule`, `TauCeti.vermaGenerator`,
`TauCeti.existsUnique_lieModuleHom_apply_vermaGenerator`,
`TauCeti.universalEnvelopingEquivVermaModule`, `TauCeti.irreducibleQuotient`
(`Algebra/Lie/HighestWeight/Verma.lean`); `TauCeti.borelSubalgebra`
(`Algebra/Lie/Weights/Borel.lean`); `TauCeti.weylVector`, `TauCeti.dotAction`
(`LinearAlgebra/RootSystem/Weyl/`); `TauCeti.vermaCentralCharacter`,
`TauCeti.vermaCentralCharacter_eq_iff`, `TauCeti.harishChandraIso`
(`Algebra/Lie/HighestWeight/CentralCharacter/`); the absolute irreducibility results of
`Algebra/Lie/HighestWeight/AbsoluteIrreducibility.lean`; `TauCeti.jordanHolderMultiplicity`
(`RingTheory/CompositionSeries/Multiplicity.lean`); `TauCeti.IsProjectiveCover`
(`Algebra/Module/ProjectiveCover/Basic.lean`).

Kac–Moody type: `TauCeti.SymmetrizableDatum`, `TauCeti.CartanRealization`,
`TauCeti.CartanRealization.posRootCone`, `TauCeti.CartanRealization.map`,
`TauCeti.CartanRealization.InvariantForm`, `LinearMap.BilinForm.dualForm`
(`LinearAlgebra/Matrix/Cartan/`, `LinearAlgebra/BilinearForm/Dual/Form.lean`);
`TauCeti.KacMoody.PresentedLieAlgebra`, `TauCeti.KacMoody.rootSpace`,
`TauCeti.KacMoody.VermaModule`, `TauCeti.KacMoody.IrreducibleModule`,
`TauCeti.KacMoody.borelSubalgebra`, `TauCeti.KacMoody.exists_isMinimal_restrict_lieEquiv_prod`
(`Algebra/Lie/KacMoody/`).

### From KacMoody

§§1.1–1.4 (the algebra on any realization, root spaces, the invariant form with its
nondegenerate pairings `𝔤_α × 𝔤_{−α}`, which §1.1 uses, PBW and the Chevalley involution),
§§2.1–2.3 (Weyl group, Tits cone, parabolic quotients), §3.1 (Verma and
simple modules, used with weights in `H_K^*` over the coefficient field `K`, as in Tau Ceti's
`TauCeti.KacMoody.VermaModule`), §3.3 (Kac's category `O`), §3.4 (restricted and contravariant
duals, the contravariant form on `M(λ)`), §§4.1–4.4 (completed characters, the Verma character, the
Weyl–Kac formula). KacMoody §3.1 states its constructions over `ℚ`; this roadmap uses them over
`K` with arbitrary weights, which Tau Ceti already provides.

### From StratifiedAlgebras

S2.2 (Artin equivalences; the intrinsic formulation in a length category with a projective
generator), S2.3 (BGG reciprocity with division-ring multiplicities, finite global dimension),
S3.1 (characteristic tilting modules), S8.1 (recognition of a central-character summand of `O`
as a finite split highest weight category from Verma flags). §2.4 supplies S8.1's inputs over any
field of characteristic zero; S8.1 is stated over `ℂ` and transfers by §0.2.

### From KazhdanLusztigCombinatorics

§1.1 (Bruhat order), §1.3 (Kazhdan–Lusztig polynomials `P_{u,v}` of a Coxeter system), §1.4
(inverse Kazhdan–Lusztig polynomials). Invariance `P_{σ(u), σ(v)} = P_{u,v}` under an automorphism
`σ` of the Coxeter system follows from §1.3's uniqueness and is used in §5.1's comparisons.

### From ReflectionInvariantTheory

§3.1 (chambers and the Coxeter presentation of `W` and `W_[λ]`), §3.5 (the coinvariant algebra
`C`, its dimension `|W|` and the basis from divided differences).

### From DGAInfinity

§11.2 (Koszulity), §11.2b (the bounded Koszul duality equivalence of BGS Theorem 2.12.6, for a
Koszul ring finitely generated over its degree-zero part on both sides with left Noetherian
dual), §11.4 (double duality), in the setting of BGS Section 2.

### From LocallyAnalyticRepresentationsOfLocalGroups

§4.2 (for the Lie algebra of a split reductive group over a field of characteristic zero, `O`
and `O^𝔭` are abelian, Noetherian and Artinian, and closed under submodules, quotients and finite
direct sums), used in §§0.1, 0.3 and 7.1; §4.4 (the restricted duality on `O` is exact,
contravariant and involutive, preserves characters and fixes every simple object), used in §2.2.
Every split reductive Lie algebra over such a field is the Lie algebra of a split reductive group.

### From SpringerResolutionAndCharacteristicCycles

§11.3: for the Lie algebra of a split reductive group over a field of characteristic zero,
`[M(ww₀ · 0) : L(vw₀ · 0)] = P_{w₀w, w₀v}(1)` for `w, v ∈ W`; §5.1 transports it to every regular
integral block.

### From SoergelBimodules

For a finite Weyl group `W`, applied to the realization of §4.3 (`X = 𝔥`, roots the coroots
`α^∨`, coroots the roots `α`; the Cartan realization of the dual root system, defined over `ℚ` and
base changed to `K`):

- §1.2: Bott–Samelson bimodules `B_s = R ⊗_{R^s} R(1)` and their tensor products, and the category
  of Soergel bimodules;
- §1.3: the support filtration, with subquotients sums of shifts of the `R_x`, used in §4.3, and the
  character `ch : [SBim] → H`;
- §1.4: Soergel's Hom formula, the classification of indecomposables `B_w` and the
  categorification `H ≅ [SBim]`, under the hypotheses of reflection faithfulness over an infinite
  field of characteristic `≠ 2`;
- §4.2: Soergel's conjecture for Elias–Williamson's real realization;
- §4.5: Soergel's conjecture over every field `K ⊇ ℚ` for the realization from a finite-type
  Cartan matrix over `ℚ`, which §4.5 shows is reflection faithful over every field of
  characteristic `0`, so that §1.4 applies over `K`.

§4.5 is stated for "its Cartan matrix", i.e. the realization with roots `α_s` in `X`; this roadmap
uses it for the transposed matrix, which is again of finite type with the same Coxeter system.
SoergelBimodules does not consume this roadmap.

## References

- J. E. Humphreys, *Representations of semisimple Lie algebras in the BGG category O*, Graduate
  Studies in Mathematics 94, AMS, 2008. (§§1.1–1.3, 1.11–1.13; §§3.2–3.11, 3.13; §§4.2, 4.4, 4.6,
  4.8, 4.9, 4.12; §§5.1–5.3, 5.8; §§6.2–6.5, 6.9, 6.12–6.13; §§7.1–7.16; §8.4; §§9.1–9.8,
  9.15–9.16; §§10.5, 10.7, 10.8; §§11.1–11.2; §§12.6–12.7; §§13.6, 13.7, 13.11–13.13, 13.15.)
- V. G. Kac and D. A. Kazhdan, *Structure of representations with highest weight of
  infinite-dimensional Lie algebras*, Adv. Math. 34 (1979) 97–108. (Theorem 1, Proposition 3.1,
  formula (4.2), Theorem 2, Proposition 4.1.)
- S. Kumar, *Kac–Moody groups, their flag varieties and representation theory*, Progress in
  Mathematics 204, Birkhäuser, 2002. (Definition 1.5.6; Lemmas 2.1.9, 2.1.12, Definition 2.1.11;
  Theorem 2.3.4, Corollaries 2.3.5, 2.3.6; Corollary 3.2.10; Theorem 3.3.8, Corollaries 3.3.10.)
- I. N. Bernstein and S. I. Gelfand, *Tensor products of finite and infinite dimensional
  representations of semisimple Lie algebras*, Compositio Math. 41 (1980) 245–285. (Definition 3.1,
  Lemma 3.2, Theorems 3.3–3.5.)
- E. Cline, B. Parshall and L. Scott, *Finite dimensional algebras and highest weight categories*,
  J. reine angew. Math. 391 (1988) 85–99. (Definition 3.1, Example 3.3(c), Theorem 3.6.)
- W. Soergel, *Kategorie O, perverse Garben und Moduln über den Koinvarianten zur Weylgruppe*,
  J. Amer. Math. Soc. 3 (1990) 421–445. (§1.1 Zerlegungssatz 1 and Bemerkung 5; §1.2
  Struktursatz 2, Proposition 1, Endomorphismensatz 3, Theorem 4; Struktursatz 9, Theorems 10–12.)
- A. Beilinson, V. Ginzburg and W. Soergel, *Koszul duality patterns in representation theory*,
  J. Amer. Math. Soc. 9 (1996) 473–527. (Theorems 1.1.1, 1.1.3, Definition 1.1.2, Theorems 1.2.5,
  1.2.6, 3.7.1, 3.9.1, 3.10.2, 3.11.1, 3.11.4, Proposition 3.11.6.)
- B. Elias and G. Williamson, *The Hodge theory of Soergel bimodules*, Ann. of Math. 180 (2014)
  1089–1136, arXiv:1212.0791. (Theorem 1.1, Soergel's conjecture; abstract.)
- V. Mazorchuk, *Lectures on algebraic categorification*, arXiv:1011.0144v3. (§4.6; Theorem 10.16.)
- E. Backelin, *Koszul duality for parabolic and singular category O*, Represent. Theory 3 (1999)
  139–152.
- S. Ryom-Hansen, *Koszul duality of translation- and Zuckerman functors*, J. Lie Theory 14 (2004)
  151–163.
