# Roadmap: Kottwitz gerbs and global isocrystals

**Summary.** Let `F` be a local or global field and `K/F` a finite Galois extension. The fields have
characteristic zero in Layers 1-7; Layer 8 treats global function fields. A Galois gerb for `K/F`
with commutative band is a group extension `1 → D(K) → E → Gal(K/F) → 1`, where `D` is a group of
multiplicative type over `F` whose character group `X` is a `Gal(K/F)`-module. Kottwitz attaches to
`K/F` the module `X(K) = ℤ` when `F` is local and `X(K) = ℤ[V_K]_0`, the degree-zero divisors on the
places of `K`, when `F` is global, and a canonical gerb `E(K/F)` whose class is the fundamental
class, resp. Tate's class `α₃(K/F)`. This roadmap builds the theory of such gerbs from factor sets,
their representations (finite-dimensional `K`-spaces with a semilinear action, graded by the
characters of the band), and the category `Isoc_F`, the colimit over `K` of the representation
categories of `E(K/F)`. It then builds the limit gerb of the `E(K/F)`, Kaletha's global rigid gerb,
and the comparison of the two.

The headline theorems are the following. Over `ℝ` the gerb is the Weil group
`W_ℝ = ℂ^× ∪ jℂ^×`, `j² = −1`; a representation of weight `n` is a real structure when `n` is even
and a quaternionic structure when `n` is odd, so the simple object of slope `1/2` has rank two and
endomorphism algebra the Hamilton quaternions. Over a number field `F` every object `M` of `Isoc_F`
localizes at each place `u` to an object of `Isoc_{F_u}`; `loc_u M` is trivial for all but finitely
many `u`, and the degrees `deg(loc_u M)` sum to zero. The rank-one objects are classified by
`ℤ[V_F]_0`, and more generally `B(F,T) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}` for a torus `T` split by `K`.
`Isoc_F` is semisimple, and the endomorphism algebra of the simple object with weight `λ` is a
central division algebra over the field of definition `F_λ` of `λ` whose local invariant at each
place `w` is `−λ_w mod ℤ`.

The limit gerb `E_F` is determined by its localizations, and exact tensor functors
`Rep(G) → Isoc_F` are classified by `B(F,G)`. `Isoc_ℚ` has a fibre functor over the field generated
by all roots of unity. Kaletha's cohomology `H¹(P → E, Z → G)` realizes every inner form of a
connected reductive group over a number field, and a family of local classes is global if and only
if one sum of invariants vanishes. Over a global function field `Isoc_F` is Drinfeld's category of
isoshtukas.

**Why Layers 6 and 8 need Iakovenko 2022.** Kottwitz defines `B(F,G)` by algebraic cocycles at
finite levels. He mentions the Tannakian category of a gerb but does not pursue that point of view
(Kottwitz 2014, §2.2, p. 7), and for a global field he gives no interpretation of `B(F,G)` by tensor
functors, not even for `G = GL_n` (Iakovenko 2022, p. 3). So Kottwitz's paper gives the
constructions of Layers 1–5, and the theorems about `Isoc_F` as a tensor category over a global
field need a second source:

- (meaning of `B(F,G)`, §6.3) `B(F,G)` classifies the exact tensor functors `Rep(G) → Isoc_F`. Over
  a nonarchimedean local field of characteristic zero this is Kottwitz's theorem on isocrystals with
  `G`-structure; over a global field it is Iakovenko's Proposition 6.1. Without it the category `Isoc_F` and the set
  `B(F,G)` have no stated relation for general `G`;
- (local-global principle, §6.4) the limit gerb is determined by its localizations. It is one of the
  main steps in the comparison with isoshtukas (Iakovenko 2022, p. 4);
- (fibre functors, §6.5) `Isoc_F` is defined by a gerb and comes with no fibre functor over `F`. The
  theorem gives one over an explicit extension, for `F = ℚ` over `ℚ^{cyc}`;
- (function fields, §§8.2–8.3) Kottwitz's construction also covers global function fields. That the
  category it gives is Drinfeld's category of isoshtukas, and that `B(F,G)` classifies isoshtukas
  with `G`-structure, are Iakovenko's Theorems 12.1 and 12.2. They connect Layers 1–6 with the
  objects that Drinfeld introduced for the Langlands correspondence over function fields.

Scholze's ICM lecture explains the interest of `Isoc_ℚ` (Scholze 2018, §9, as reported in Iakovenko
2022, p. 3): it is an analogue of the category of isoshtukas, and he conjectures a Weil cohomology
theory for varieties over `𝔽̄_p` with values in it. The conjecture is a motivation and not a target.
Layer 7 needs only §§6.1–6.2 of Layer 6.

The roadmap builds on SchemeAndStackFoundations (Galois descent and Galois gerbs with a linear
algebraic kernel), on ClassFieldTheory and EndoscopicTransferAndUnitaryTraceComparison (fundamental
classes and Tate–Nakayama isomorphisms), and on VectorBundlesAndIsocrystals and
BunGAndNewtonStrata (isocrystals and `B(G)` at a nonarchimedean place), on
LanglandsParametersAndPacketsDictionary (`B(F,G)` at an archimedean place, local rigid inner
twists) and on TannakianCategories (gerbes of fibre functors). It supplies Tate's global class and
the global places.

Layer 1 constructs the gerbs and classifies their isomorphisms, and Layer 2 treats their
representations and algebraic cocycles. Layer 3 constructs the canonical gerbs, `Isoc_F` and
`B(F,G)`. Layer 4 identifies `Isoc_F` at the local places, and Layer 5 treats localization, the
product formula and the simple objects over a number field. Layer 6 constructs the limit gerb and
treats `G`-structures, the local-global principle, fibre functors and the torus of Weil numbers.
Layer 7 treats the global rigid gerb and its comparison with the limit gerb. Layer 8 extends the
theory to global function fields.

## Conventions

In Layers 1-7 a local field is a finite extension of `ℚ_p`, or `ℝ`, or `ℂ`, and a global field is
a number field; Layer 8 states what holds in positive characteristic. `Γ = Gal(F̄/F)`.
`F̄` is a fixed algebraic closure of `F`, and `K ⊆ L` run through the finite Galois extensions of
`F` in `F̄`. `V_K` is the set of places of `K`. For a `Gal(K/F)`-module `X` (any abelian group, not
necessarily finitely generated), `D_X` is the affine `F`-group of multiplicative type with
character group `X`, pro-algebraic when `X` is not finitely generated, and
`D_X(K) = Hom(X, K^×)` with `(σd)(x) = σ(d(σ⁻¹x))`. A weight of a representation is an element of
`X`. Slopes are normalized in Layer 4: at a nonarchimedean place the weight `λ ∈ ℚ` of an object
is the slope of the corresponding isocrystal of VectorBundlesAndIsocrystals, with arithmetic
Frobenius. `Br~(F)` is `ℚ` for `F` nonarchimedean, `½ℤ` for `F = ℝ`, `ℤ` for `F = ℂ`, and the
kernel of the sum map `⊕_{u ∈ V_F} Br~(F_u) → ℚ` for `F` a number field (Kottwitz 2014,
§§10.5–10.6, p. 47). A linear algebraic group is an affine group scheme of finite type over a
field, as in SchemeAndStackFoundations §1.24.

For a set `S` of places of `F`, `S_K` is the set of places of `K` over `S`. A finite set `S` is
*admissible* for `K` if it contains the archimedean places and the places that ramify in `K`, every
ideal class of `K` contains an ideal with support in `S_K`, and every stabilizer in `Gal(K/F)` of a
place of `K` is the stabilizer of a place in `S_K`. For an abelian group `Y`, `Y[S_K]_0` is the
group of finitely supported functions `S_K → Y` with sum zero. For a finite group `G` and a
`G`-module `Y`, `I_G Y` is the subgroup generated by the elements `σy − y`.

## Layer 1: gerbs with commutative band

### 1.1 Bands of multiplicative type

For a `Gal(K/F)`-module `X`, any abelian group, define `D_X(K) = Hom(X, K^×)` with the
action of the Conventions, and for a homomorphism `f : X₂ → X₁` of modules the map
`f^* : D_{X₁}(K) → D_{X₂}(K)`. Prove that `D_X(K)` is the group of `K`-points of the `F`-group of
multiplicative type with coordinate ring `K[X]^{Gal(K/F)}` (Kottwitz 2014, §2.2, p. 7), by Galois
descent of the group algebra `K[X]`, and that it is the limit of the algebraic groups `D_Y` over the
finitely generated submodules `Y ⊆ X` stable under `Gal(K/F)`.
*Needs:* SchemeAndStackFoundations §1.24; Mathlib `AddMonoidHom`, `AddMonoidAlgebra`.

### 1.2 Gerbs from factor sets

A Galois gerb for `K/F` bound by `D_X` is a group extension `1 → D_X(K) → E → Gal(K/F) → 1` that
induces the Galois action on `D_X(K)` in the sense of Tau Ceti's `GroupExtension.InducesAction`
(Kottwitz 2014, §2.2, (2.1), p. 7, after Langlands–Rapoport 1987). For a normalized factor set
`α : Gal(K/F)² → D_X(K)` define the gerb `E_α` as the Tau Ceti extension of the factor set
(`gerbOfFactorSet`). Tau Ceti's `TauCeti.GroupExtension.exists_factorSet` shows that every gerb is
isomorphic to some `E_α`; the class of the gerb in `H²(Gal(K/F), D_X(K))` is the class of `α`. For
`X` finitely generated, prove that a gerb bound by `D_X` is a `GaloisGerb` of
SchemeAndStackFoundations §1.25 with linear algebraic kernel `D_X ⊗_F K` and discrete kernel
`D_X(K)`.
*Needs:* §1.1; SchemeAndStackFoundations §1.25; Tau Ceti `TauCeti.FactorSet`,
`TauCeti.FactorSet.groupExtension`, `GroupExtension.InducesAction`,
`TauCeti.GroupExtension.exists_factorSet`; Mathlib `GroupExtension`,
`groupCohomology.IsMulCocycle₂`.

### 1.3 Morphisms, change of band and isomorphism classes

A morphism of gerbs over `K/F` is a pair of a module map `f : X₂ → X₁` and a group homomorphism
`E₁ → E₂` over `Gal(K/F)` that restricts to `f^*` on the bands (Kottwitz 2014, §2.8, p. 9). Two
gerbs bound by `D_X` are isomorphic over `D_X(K)` and `Gal(K/F)` if and only if their classes agree
(Kottwitz 2014, §2.9, p. 10). For factor sets this means that `α/β` is a coboundary. Tau Ceti has
these statements: `TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`,
`TauCeti.FactorSet.cohomologyClass_eq_iff`, and in every universe
`TauCeti.FactorSet.nonempty_groupExtensionEquiv` and `TauCeti.GroupExtension.isMulCoboundary₂_div`.
Prove:

- (change of band) for `f` and a gerb `E₁` bound by `D_{X₁}` there is a gerb `f_* E₁` whose class
  is the image of `[E₁]` under `f^*`, and a morphism `E₁ → f_*E₁`, unique up to unique isomorphism;
- (automorphisms) the automorphisms of `E` over the band and `Gal(K/F)` are the 1-cocycles
  `Z¹(Gal(K/F), D_X(K))` (`exists_equiv_self_equiv_cocycles`); the inner ones, by elements of
  `D_X(K)`, are the coboundaries; so the set of isomorphisms `E → E'` up to conjugation by `D_X(K)`
  is empty or a torsor under `H¹(Gal(K/F), D_X(K))`;
- (change of field) for finite Galois extensions `K/F` and `K'/F'` with compatible embeddings
  `F → F'` and `K → K'`, and the induced map `Gal(K'/F') → Gal(K/F)`, the pullback
  `E' = E ×_{Gal(K/F)} Gal(K'/F')` followed by the pushout along `D_X(K) → D_X(K')` is a gerb
  `E^{K'/F'}` for `K'/F'` bound by `D_X`. Prove that `E' → E^{K'/F'}` is injective,
  `E^{K'/F'} = D_X(K')·E'` and `D_X(K') ∩ E' = D_X(K)` (Kottwitz 2014, §2.10, p. 10). The cases
  used are `K ⊆ L` over `F` (§3.2) and the completions `F_u ⊆ K_v` (§5.1).

*Needs:* §1.2; Tau Ceti: the four declarations above; Mathlib `GroupExtension.Equiv`,
`groupCohomology.IsMulCocycle₁`.

**Checks.**
- For `X = 0` the only gerb is `Gal(K/F)` itself.
- For `K = F` a gerb is the group `D_X(F)` and every automorphism is the identity.
- For `F = ℝ`, `K = ℂ`, `X = ℤ` with trivial action, `H²(Gal(ℂ/ℝ), ℂ^×) = ℝ^×/ℝ_{>0}` has two
  elements: the split gerb `ℂ^× ⋊ Gal(ℂ/ℝ)` and the Weil group `W_ℝ` of §4.2, which are not
  isomorphic, since `j² = −1` is not a norm `z·z̄`.

## Layer 2: representations

### 2.1 Representations and algebraic cocycles

A representation of a gerb `E` bound by `D_X` is a finite-dimensional `K`-space `V` with a
homomorphism `E → Aut_{add}(V)` and a grading `V = ⊕_{x∈X} V_x` by `K`-subspaces such that `e`
over `σ` acts `σ`-semilinearly and maps `V_x` into `V_{σx}`, and `d ∈ D_X(K)` acts on `V_x` by
`d(x)` (`GerbRep`). Morphisms are the `K`-linear `E`-equivariant maps that respect the gradings.
Prove that the multiset of weights is `Gal(K/F)`-stable, that `Rep(E)` is an abelian `F`-linear
category with finite-dimensional morphism spaces, and that, when `D_X(K)` separates the elements
of `X` (for example `X` free), the action determines the grading and the condition on `V_{σx}`
follows from the others.

For a linear algebraic group `G` over `F`, an algebraic 1-cocycle of `E` in `G(K)` is a pair
`(ν, c)` of a `K`-homomorphism `ν : D_X → G` and a 1-cocycle `c : E → G(K)`, for the action of `E`
through `Gal(K/F)`, with `c_d = ν(d)` for `d ∈ D_X(K)` and `Int(c_e) ∘ σ(ν) = ν` for `e` over `σ`.
The set `H¹_alg(E, G(K))` is the quotient by `G(K)`, where `g` sends `(ν, c)` to
`(Int(g) ∘ ν, e ↦ g c_e σ(g)⁻¹)` (Kottwitz 2014, §§2.3–2.4, p. 8). Prove that the isomorphism
classes of representations of rank `n` correspond to `H¹_alg(E, GL_n(K))`, with the grading as `ν`,
and that the automorphism group of the representation of `b` is the stabilizer of `b` in
`GL_n(K)`, the group `J_b(F)` (Kottwitz 2014, §2.6, p. 9).
*Needs:* §1.1; §1.3; SchemeAndStackFoundations §1.24; Mathlib `DirectSum.IsInternal`,
`Module.Finite`.

### 2.2 Tensor structure and functoriality

Define the tensor product (`V_x ⊗ W_y` in weight `x + y`, diagonal action), the dual (weight
`−x`) and the unit (`K` in weight `0`, with the Galois action through `E → Gal(K/F)`). Prove that
`Rep(E)` is a rigid symmetric monoidal abelian `F`-linear category with `End(𝟙) = F`, and that the
forgetful functor to `K`-spaces is exact, faithful and tensor. Prove that a morphism of gerbs
(§1.3) induces an exact tensor functor in the other direction and a map on `H¹_alg(·, G(K))`,
and that conjugate morphisms induce isomorphic functors and the same map. For a change of field
(§1.3), prove that `V ↦ K' ⊗_K V` is an exact tensor functor `Rep(E) → Rep(E^{K'/F'})`, with the
map `H¹_alg(E, G(K)) → H¹_alg(E^{K'/F'}, G(K'))` (Kottwitz 2014, Examples 2.2–2.3, p. 11).
*Needs:* §2.1; SchemeAndStackFoundations §1.24.

**Checks.**
- For `X = 0`, `E = Gal(K/F)` and `Rep(E)` is equivalent to finite-dimensional `F`-spaces by
  Galois descent.
- For `K = F` a representation is an `X`-graded `F`-space.
- For `F = ℚ`, `K = ℚ(i)`, `X = ℤ/3` with `σ` acting by `−1`, the group `D_X(K)` is trivial, so
  the condition on `V_{σx}` does not follow from the action.
- The weight multiset of `V ⊗ V^∨` contains `0` with multiplicity at least `dim V`.

## Layer 3: Kottwitz's canonical gerbs and the category `Isoc_F`

### 3.1 Tate's classes and the canonical gerbs

Put `X(K) = ℤ` (trivial action) for `F` local, and `X(K) = ℤ[V_K]_0` for `F` a number field
(Kottwitz 2014, §1.2, p. 2; §10.1, p. 46). A Tate–Nakayama triple for a finite group `G` is a
triple `(X, A, α)` of `G`-modules `X`, `A` and a class `α ∈ H²(G, Hom(X, A))` such that, for every
subgroup `G'`, cup product with the restriction of `α` is an isomorphism
`Ĥ^r(G', X) → Ĥ^{r+2}(G', A)` for all `r`, and `H¹(G', Hom(X, A)) = 0` (Kottwitz 2014, §4.1,
p. 20). For `F` local the triple is `(ℤ, K^×, α(K/F))` with the fundamental class (Kottwitz 2014,
§5.1, p. 25). For `F` a number field and `G = Gal(K/F)` construct Tate's three triples
`(X_i, A_i, α_i)`, `i = 1, 2, 3`: `X₃ = ℤ[V_K]_0 ⊆ X₂ = ℤ[V_K] → X₁ = ℤ`, and `A₃ = K^× ⊆ A₂`,
the ideles, `→ A₁`, the idele classes. The class `α₁` is the global fundamental class. The class
`α₂` has the component `i_v(α(K_v/F_u))` at each place `u` of `F`, with `v | u` chosen and
`i_v : K_v^× → A₂`, under `H²(G, Hom(X₂, A₂)) ≅ ∏_u H²(G_v, A₂)` (Kottwitz 2014, Lemma 6.2,
p. 27). The class `α₃(K/F)` is the image of the unique class `α̃ ∈ H²(G, Hom((X), (A)))` over
`(α₂, α₁)`, where `Hom((X), (A))` is the group of triples of homomorphisms `X_i → A_i` compatible
with the two sequences (Kottwitz 2014, §6.2 and Lemma 6.3, pp. 27–28, after Tate 1966). Its
existence uses that `α₁` restricted to `G_v` is the image of `α(K_v/F_u)` under
`K_v^× → A₂ → A₁`; prove this from ClassFieldTheory §C.3 and §10.1, since both classes have the
invariant `1/[K_v:F_u]`. Prove that the three triples are Tate–Nakayama triples (Kottwitz
2014, §6.3, p. 28; the vanishing of `H¹` is Lemma 6.5, p. 28, by Lemma A.4, p. 85). Prove
Nakayama's form: for a Tate–Nakayama triple `(X, A, α)` and every `G`-module `M` that is
torsion-free as an abelian group, cup product with `α` is an isomorphism
`Ĥ^r(G, M ⊗ X) → Ĥ^{r+2}(G, M ⊗ A)` for all `r` (Kottwitz 2014, (4.1), p. 20). Prove also that
`α_i(K/F)` restricts to `α_i(K/F')` for each intermediate field `F'` (Kottwitz 2014, Lemma 6.4,
p. 28). Define `E(K/F)` as a gerb with class `α(K/F)`, resp. `α₃(K/F)` (§1.2); it is unique up to
an isomorphism that is unique up to conjugation by `D_{X(K)}(K)` (§1.3).
*Needs:* §1.3; ClassFieldTheory §§C.3–C.4, Layer 6, Layer 10 and Layer 11;
EndoscopicTransferAndUnitaryTraceComparison §1.2.

### 3.2 Inflation

For `K ⊆ L`, let `p : X(K) → X(L)` be Kottwitz's map: multiplication by `[L:K]` on `ℤ` for `F`
local, and the restriction of `v ↦ Σ_{w|v} [L_w:K_v] w` for `F` global (Kottwitz 2014, §8.3, p. 37;
§10.3, p. 47). Prove `p^*(α(L/F)) = inf(α(K/F))` in `H²(Gal(L/F), Hom(X(K), L^×))`: for `F` local
this is `inf(α(K/F)) = [L:K]·α(L/F)` (ClassFieldTheory §C.3), and for `F` global it is the case
`i = 3` of `p_i(α_i(L/F)) = inf(α_i(K/F))`, which follows from the cases `i = 1, 2` (Kottwitz 2014,
§8.4, (8.17), pp. 38–39). Prove that there is a morphism `E(L/F) → E(K/F)^{L/F}` over `p`, unique up
to conjugation by `Hom(X(K), L^×)` (Kottwitz 2014, §8.1, (8.6), p. 35, for `F` local; Lemma 8.3, p.
38, for `F` global). Define the inflation functor `Inf_{L/K} : Rep(E(K/F)) → Rep(E(L/F))` as
`V ↦ L ⊗_K V` (§2.2) followed by the pullback along this morphism, and in the same way the inflation
map `H¹_alg(E(K/F), G(K)) → H¹_alg(E(L/F), G(L))` for a linear algebraic group `G` over `F`
(Kottwitz 2014, §8.1, p. 35; §8.7, pp. 42–43). Prove that `Inf_{L/K}` is an exact fully faithful
tensor functor, that another choice of the morphism gives an isomorphic tensor functor and the same
inflation map, and that `Inf_{M/L} ∘ Inf_{L/K} ≅ Inf_{M/K}` as tensor functors. This isomorphism is
not unique, since `D_{X(K)}(F)` acts on the identity functor of `Rep(E(K/F))`.
*Needs:* §2.2; §3.1; ClassFieldTheory §C.3.

### 3.3 The category `Isoc_F` and `B(F,G)`

Choose a tower `K_1 ⊆ K_2 ⊆ …` of finite Galois extensions of `F` with union `F̄`. Define
`Isoc_F` as the colimit of the categories `Rep(E(K_n/F))` along the inflation functors, a rigid
symmetric monoidal abelian `F`-linear category, and prove that another tower, or other choices in
§§3.1–3.2, give a tensor equivalent category. Let `D_F` be the pro-torus over `F` with character
group `X*(D_F) = colim_K X(K)` along `p` (Kottwitz 2014, §10.4, p. 47); the weights of the objects
of `Isoc_F` are elements of `X*(D_F)`. Prove `X*(D_F) ≅ Br~(F)` for `F` local (Kottwitz 2014, §10.5,
p. 47). For `F` a number field prove that, for every finite extension `K` of `F` in `F̄`, the
elements of `X*(D_F)` fixed by `Gal(F̄/K)` form the group `Br~(K)`, with the exact sequence
`0 → X(K) → Br~(K) → Br(K) → 0` (Kottwitz 2014, §10.6, pp. 47–48). For a linear algebraic group
`G` over `F`, define `B(F,G) = colim_K H¹_alg(E(K/F), G(K))` along the inflation maps (Kottwitz
2014, §10.2, p. 46); for `G = GL_n` it is the set of isomorphism classes of rank-`n` objects of
`Isoc_F`. For a torus `T` split by `K`, prove
`H¹_alg(E(K/F), T(K)) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}`, extending the Tate–Nakayama isomorphism
`H¹(Gal(K/F), T(K)) ≅ Ĥ⁻¹(Gal(K/F), X_*(T) ⊗ X(K))` (Kottwitz 2014, (1.2)–(1.3), pp. 1–2; §4.3,
p. 21), and that the inflation maps are bijective for `T` (Kottwitz 2014, Lemma 8.1, p. 36;
Lemma 8.4, p. 41). Hence `B(F,T) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}`. For `F = ℝ` or `ℂ`, prove that the
colimit is attained at `K = ℂ` and is the set `B(F,G)` that
LanglandsParametersAndPacketsDictionary §1.4 defines with the Weil group of `F`, compatibly with
the Newton maps and with the isomorphisms for tori.
*Needs:* §§3.1–3.2; ClassFieldTheory §10.1; EndoscopicTransferAndUnitaryTraceComparison §1.2;
LanglandsParametersAndPacketsDictionary §1.4.

**Checks.**
- For `T = 𝔾_m` and `F` local, `B(F,𝔾_m) ≅ ℤ` and `H¹(F,𝔾_m) = 0` (Hilbert 90).
- For `F = ℂ`, `Isoc_ℂ` is the category of `ℤ`-graded `ℂ`-spaces and `B(ℂ,G)` is the set of
  conjugacy classes of cocharacters (Kottwitz 2014, §13.4, p. 66).

## Layer 4: local places

### 4.1 Nonarchimedean places

For `F` nonarchimedean, construct an exact tensor equivalence between `Isoc_F` and the category of
`F`-isocrystals of VectorBundlesAndIsocrystals Layer 1 that sends the weight `λ ∈ ℚ = X*(D_F)` to
the slope `λ`, and the objects of `Rep(E(K/F))` to the isocrystals with slopes in `[K:F]^{-1}ℤ`
(Kottwitz 2014, §1.2, p. 3, for `F = ℚ_p`). The invariant convention of ClassFieldTheory §C.3 fixes
the sign. Prove that it identifies `B(F,GL_n)` with the Kottwitz set of `GL_n` of
BunGAndNewtonStrata §0.6, and construct for connected reductive `G` the bijection of `B(F,G)` with
the Kottwitz set of `G` (Kottwitz 2014, §13.3, p. 65). Route: for `K` unramified an algebraic
cocycle of `E(K/F)` is a decent representative, and every class of the Kottwitz set has one
(BunGAndNewtonStrata §1.12). For general `K`, the gerb restricted to inertia splits, because the
completed maximal unramified extension of `F` has trivial Brauer group; Steinberg's theorem then
makes the cocycle trivial on inertia.
*Needs:* §3.3; ClassFieldTheory §C.3; VectorBundlesAndIsocrystals Layer 1, Finite isocrystals over
the completed maximal unramified coefficient field, Dieudonné–Manin classification of finite
isocrystals, Tensor and dual calculus for isocrystals, Division endomorphisms of a simple
isocrystal; BunGAndNewtonStrata §§0.6, 1.9 and 1.12; ReductiveGroupsPartII §RG2.1.1.

**Checks.**
- (sign) The simple isocrystal `D(s,r)` of slope `s/r` has endomorphism invariant `−s/r`:
  `End(D(−1,3))` has invariant `1/3` and `End(D(1,3))` has invariant `2/3`
  (VectorBundlesAndIsocrystals Layer 1, Slope-labelled cyclic algebra). A functor normalized with
  geometric Frobenius would exchange the two.

### 4.2 The real place

Let `K = ℂ`, `F = ℝ`, and let `W_ℝ = ℂ^× ∪ jℂ^×`, `j² = −1`, `jzj⁻¹ = z̄`, be the Weil group of Tau
Ceti (`TauCeti.ClassFieldTheory.WeilGroupReal`). Prove that `E(ℂ/ℝ) ≅ W_ℝ` as extensions of
`Gal(ℂ/ℝ)` by `ℂ^×`: both have the nontrivial class in `H²(Gal(ℂ/ℝ), ℂ^×)`. A
representation of weight `n ∈ ℤ` (slope `n/2 ∈ ½ℤ = X*(D_ℝ)`) is a `ℂ`-space `V` with a
semilinear `j`, `j² = (−1)^n`. Prove: for `n` even, `V ↦ V^{j}` is an equivalence with real
vector spaces; for `n` odd, `V` is a left module over the Hamilton quaternions `ℍ` and this is an
equivalence with `ℍ`-modules. Hence `Isoc_ℝ` is semisimple, its simple objects are `S_n`, of rank
one with `End = ℝ` for `n` even and of rank two (`V = ℍ`) with `End = ℍ^{op} ≅ ℍ` for `n` odd, and
the class of `End(S_n)` in `Br(ℝ) = ½ℤ/ℤ` is the image of `−n/2`. In particular a representation of
odd weight of a nonsplit gerb for `ℂ/ℝ` bound by `𝔾_m` has even rank (`even_finrank_of_odd_weight`).
*Needs:* §3.3; LanglandsParametersAndPacketsDictionary §1.4; Tau Ceti
`TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq`,
`TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j`,
`TauCeti.ClassFieldTheory.WeilGroupReal.not_rightInverse_mk'_range_includeComplex`; Mathlib
`Quaternion`, `starRingEnd`.

**Checks.**
- No object of odd weight has rank one: `jv = cv` would give `c c̄ = −1`
  (`not_exists_mul_conj_eq_neg_one`).
- The `ℝ`-linear maps of `ℍ` commuting with left multiplication are right multiplications
  (`exists_eq_mul_right_of_commute`), so `End(S_1) ≅ ℍ`.
- `B(ℝ,𝔾_m) ≅ ℤ` (§3.3): the rank-one objects are the `S_n` with `n` even, `n/2 ∈ ℤ`.

## Layer 5: number fields

### 5.1 Localization

Let `F` be a number field, `u` a place of `F`, `v | u` a place of `K`, and `G_v = Gal(K_v/F_u)`
the decomposition group. The change of field of §1.3 gives the gerb `E(K/F)^{K_v/F_u}` for
`K_v/F_u` bound by `D_{X(K)}`. Prove that there is a morphism `E(K_v/F_u) → E(K/F)^{K_v/F_u}` over
the module map `ℤ[V_K]_0 → ℤ`, `Σ n_w w ↦ n_v`, unique up to conjugation (Kottwitz 2014, §7.3,
p. 31; Lemma 7.1, p. 32). Define the localization functor `Rep(E(K/F)) → Rep(E(K_v/F_u))` as
`V ↦ K_v ⊗_K V` (§2.2) followed by the pullback, and the localization map on `H¹_alg(·, G)` in the
same way. An `F`-embedding `F̄ → F̄_u` chooses `v` for each `K`. Prove that localization is
compatible with inflation, construct the exact tensor functor `loc_u : Isoc_F → Isoc_{F_u}` and
the map `B(F,G) → B(F_u,G)`, and prove that another embedding gives an isomorphic functor and the
same map (Kottwitz 2014, §10.9, p. 49). On `Br~(F)` it is the projection to `Br~(F_u)`.
*Needs:* §3.3.

### 5.2 The product formula

A weight `λ ∈ Br~(K)` is a finitely supported family of local slopes `λ_w ∈ Br~(K_w)`,
`w ∈ V_K`, with `Σ_w λ_w = 0` (`GlobalWeight`); `λ_w` is the slope relative to `K_w`. Under
`Br~(F) → Br~(K)` a weight `x` over `F` goes to `λ_w = [K_w:F_u] x_u` for `w | u` (Kottwitz 2014,
(10.3), p. 48), so the slope relative to `F_u` is `λ_w/[K_w:F_u]`. Prove that for every object `M`
of `Isoc_F` of rank `n`, `loc_u M ≅ 𝟙^n` for all but finitely many `u` (Kottwitz 2014,
Corollary 14.3, p. 70, for `GL_n`), and that `Σ_u deg(loc_u M) = 0`, where `deg` is the sum of the
slopes relative to `F_u` with multiplicity.
*Needs:* §5.1.

**Checks.**
- `F = ℚ`, `K = ℚ(i)`, `x = ½[3] − ½[∞]`: `3` is inert and `∞` is complex in `K`, both of local
  degree two, so the image in `Br~(K)` is `[w_3] − [w_∞]`. Both sums are zero: `½ − ½` over `ℚ`
  and `1 − 1` over `K`.

### 5.3 Rank one and tori

Prove that the rank-one objects of `Isoc_F` are classified by `B(F,𝔾_m) ≅ X(F) = ℤ[V_F]_0`: a
weight `λ ∈ Br~(F)` is the weight of a rank-one object if and only if all `λ_u` are integers, that
is, `λ` maps to `0` in `Br(F)` (§3.3). For a torus `T` split by `K`, prove that `loc_u` on
`B(F,T)` is the composite `(M ⊗ X₃)_G → (M ⊗ X₂)_G → (M ⊗ ℤ[V_u])_G → M_{G_v}`, with
`M = X_*(T)`, `G = Gal(K/F)`, `V_u` the places of `K` over `u`, the second map the projection to
the summand `ℤ[V_u]`, and the last map `Σ m_w w ↦ Σ_{σ ∈ G_v\G} σ(m_{σ⁻¹v})` (Kottwitz 2014,
§7.7, (7.13) and Lemma 7.4, p. 34).
*Needs:* §5.1; §5.2.

### 5.4 Simple objects and their endomorphism algebras

For `λ ∈ X*(D_F)` let `F_λ` be the fixed field of its stabilizer in `Gal(F̄/F)`, a finite
extension. Prove that `Isoc_F` is semisimple, that there is a unique simple object `S_λ` with
weights the orbit of `λ`, and that `End(S_λ)` is a central division algebra over `F_λ` whose local
invariant at each place `w` of `F_λ` is `−λ_w mod ℤ`, with `λ_w` relative to `(F_λ)_w`; for
`w | u`, `loc_u S_λ` has the slope `λ_w/[(F_λ)_w:F_u]` relative to `F_u`. Hence its class in
`Br(F_λ)` is the image of `−λ` under `Br~(F_λ) → Br(F_λ)`. Prove `rank S_λ = [F_λ:F]·d`, where `d`
is the degree of `End(S_λ)`, and that `d` is the order of its class. For number fields the
route below gives this statement from the published results of the earlier sections. The category
with its localization functors is in Scholze 2018, Construction 9.3; Drinfeld's theorem is the
matching statement for global function fields (Iakovenko 2022, Theorem 11.1, p. 32; §8.2). Route:
for `λ ∈ X(K)`, `V ↦ V_λ` is an equivalence from the representations of `E(K/F)` with weights in the
orbit of `λ` to the modules over the crossed product algebra of `K/F_λ` with factor set `λ(α(K/F))`.
Its class is `λ_*α₃(K/F_λ)` (Lemma 6.4 of §3.1), with local invariants `λ_w` by §5.1 (Kottwitz 2014,
(7.6), p. 32); `End(S_λ)` is the opposite of its division algebra, and a cyclic extension of `F_λ`
with prescribed local degrees splits it.
*Needs:* §3.1; §5.1; §5.3; ClassFieldTheory §10.1; ArithmeticGaloisDuality §R02.4.7;
VectorBundlesAndIsocrystals Layer 1, Arithmetic Brauer invariant and slope normalization; Tau Ceti
`TauCeti.CrossedProduct`, `TauCeti.BrauerGroup.crossedProductClass`.

**Checks.**
- `λ = 0`: `S_0 = 𝟙`, `End = F`.
- Hamilton quaternions: `F = ℚ`, `λ = ½[2] − ½[∞]` (`exists_hamiltonWeight` is a sanity check of
  the definition `GlobalWeight` with this weight). No rank-one object has
  this weight; `S_λ` has rank two and `End(S_λ)` is the quaternion algebra `(−1,−1)_ℚ`, ramified
  exactly at `{2, ∞}`. Its localization at `∞` is `S_{−1}` of §4.2, and at `2` the isocrystal of
  slope `1/2`.
- `2λ = [2] − [∞]` has a rank-one object, with integral slopes `1` and `−1`.
- (sign) `F = ℚ`, `λ = ⅓[p] − ⅓[ℓ]` for primes `p ≠ ℓ`: `End(S_λ)` has degree three with
  `inv_p = 2/3` and `inv_ℓ = 1/3`; the weight `−λ` gives the opposite algebra.
- (orbit) For `F = ℚ` and `K = ℚ(i)`, a weight `[w] − [w']` on the two places above `5` is not
  `Gal`-fixed over `ℚ`; its orbit has two elements, so the object over `ℚ` has rank two although
  the slopes are integers.

## Layer 6: the limit gerb and its representations

### 6.1 The pro-torus `D_F` and the limit gerb

For `F` local let `D_K = 𝔾_m`, the torus with character group `X(K) = ℤ`. For `F` a number field and
`S` admissible for `K` let `D_{K,S}` be the torus over `F` with character group `ℤ[S_K]_0`. For
`K ⊆ L` and `S ⊆ S'`, Kottwitz's map `p` of §3.2 gives a surjection `D_{L,S'} → D_{K,S}`. A cofinal
sequence of pairs `(K_n, S_n)` exists, and `D_F(F̄) = lim D_{K,S}(F̄)`, with the inverse limit
topology of discrete groups. Let `ξ_{K,S} ∈ H²(Γ, D_{K,S}(F̄))` be the image of `α₃(K/F)`, resp.
`ξ_K` the image of `α(K/F)`. Prove:

- (finite levels) `H¹(Γ, D_{K,S}(F̄)) = 0`, and `H¹(Γ_u, D_{K,S}(F̄_u)) = 0` for every place `u`
  (Kottwitz 2014, Lemma 14.4, p. 70); `ξ_{L,S'}` maps to `ξ_{K,S}` (§3.2);
- (Milnor sequence) for a countable tower `D_n` of groups of multiplicative type with surjective
  transitions on `F̄`-points and `D = lim D_n`, the sequence
  `0 → lim¹ H^{i−1}(Γ, D_n(F̄)) → H^i(Γ, D(F̄)) → lim H^i(Γ, D_n(F̄)) → 0` is exact for `i = 1, 2`,
  with continuous cochains (Kaletha–Taïbi 2018, §3.1, pp. 11–12);
- (canonical class) `H²(Γ, D_F(F̄)) ≅ lim H²(Γ, D_{K,S}(F̄))`, so there is a unique class `ξ_F` with
  image `ξ_{K,S}` for all `(K,S)` (Kaletha–Taïbi 2018, §3.8, p. 23; Iakovenko 2022, (10.5), p. 29).

The limit gerb `E_F` is an extension `1 → D_F(F̄) → E_F → Γ → 1` of topological groups with class
`ξ_F`. It is unique up to isomorphism. Two isomorphisms can differ by more than conjugation by
`D_F(F̄)`: the obstruction is `H¹(Γ, D_F(F̄)) = lim¹ D_{K,S}(F)`, with `D_K` in place of `D_{K,S}`
for `F` local. This group is zero for `F = ℝ` and `F = ℂ`. It is uncountable for `F` nonarchimedean
(Kaletha–Taïbi 2018, Lemma 3.6.4, p. 22), and it is not zero for `F` a number field (Iakovenko 2022,
§4.7, p. 16, stated there without proof).
*Needs:* §§3.1–3.3; §1.3; Tau Ceti `TauCeti.ModuleTower.lim`, `TauCeti.ModuleTower.limOne`,
`TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`; ArithmeticGaloisDuality §R02.1.2 (the
case of finite modules, as a model of the proof) and §R02.1.5 (continuous extensions).

**Checks.**
- For `F = ℂ`, `D_F = 𝔾_m` and `E_F = ℂ^×`. For `F = ℝ` the tower stops at `K = ℂ` and
  `E_F = E(ℂ/ℝ) ≅ W_ℝ`.
- For `F` nonarchimedean, `H²(Γ, F̄^×) = ℚ/ℤ` and the transition maps are multiplication by `[L:K]`.
  The family `ξ_K = 1/[K:F]` is compatible, since `[L:K]·1/[L:F] = 1/[K:F]`.

### 6.2 `Isoc_F` as the representation category of `E_F`

An algebraic 1-cocycle of `E_F` in `G(F̄)` is a continuous 1-cocycle `E_F → G(F̄)`, `G(F̄)`
discrete, whose restriction to `D_F(F̄)` is an algebraic homomorphism that factors through some
`D_{K,S}`. `H¹_alg(E_F, G)` is the quotient by `G(F̄)`. In the same way `Rep(E_F)` is the category
of finite-dimensional semilinear representations over `F̄`, continuous for the discrete topology,
with a grading by `X*(D_F)` as in §2.1. Prove:

- the inflation maps give a bijection `B(F,G) ≅ H¹_alg(E_F, G)`, natural in the linear algebraic
  group `G` and compatible with localization (Kaletha–Taïbi 2018, Lemma 3.12.1, pp. 29–30), and a
  tensor equivalence `Isoc_F ≅ Rep(E_F)` (Iakovenko 2022, Proposition 5.2, p. 18);
- `H¹_alg(E_F, G)` and the equivalence class of `Rep(E_F)` do not depend on the choice of `E_F`
  (Kaletha–Taïbi 2018, §3.1, p. 12);
- `Isoc_F` is a Tannakian category over `F`, with the fibre functor `V ↦ F̄ ⊗_K V` over `F̄`. Its
  gerbe of fibre functors has the band `D_F`, and its class in `H²_fpqc(F, D_F)` is `ξ_F` (Iakovenko
  2022, §4.7, p. 16).

Route for the last item: at a finite level the gerbe is algebraic with a smooth band, so the fpqc
class is a Galois class; §6.1 gives the limit. Fix the sign of the comparison by the simple objects:
the image of `ξ_F` under a `Γ`-fixed weight `λ` is `+λ` in `Br(F)`, and `End(S_λ)` has the class
`−λ` (§5.4).
*Needs:* §2.2; §3.3; §5.4; §6.1; TannakianCategories §§3.1–3.3.

**Checks.**
- The full subcategory of objects of weight `0` is `Rep(Γ)` on finite-dimensional `F̄`-spaces with
  semilinear continuous action, which is the category of finite-dimensional `F`-spaces.
- `Isoc_ℝ` has no fibre functor over `ℝ`: on the simple object `S_1` of rank two, `ℍ` would act on
  `ℝ²`, but every nonzero `ℍ`-module has real dimension at least four.

### 6.3 Tensor functors `Rep(G) → Isoc_F`

Let `G` be a linear algebraic group over `F`. For `b = (ν, c)` in `Z¹_alg(E_F, G)` and `V` in
`Rep(G)` let `N_b(V)` be `F̄ ⊗_F V`, graded by `ν`, on which `e` over `σ` acts by `c_e ∘ (σ ⊗ 1)`.
Prove that `N_b : Rep(G) → Isoc_F` is an exact `F`-linear tensor functor, and that `b ↦ N_b` is a
bijection from `B(F,G)` to the isomorphism classes of exact `F`-linear tensor functors (Iakovenko
2022, Proposition 6.1, p. 19, with Proposition 6.2, pp. 20–21). Prove that the tensor automorphisms
of `N_b` are the group `J_b(F)` of §2.1. Route: `Rep(G)` is generated by one faithful
representation, so a functor lands in one `Rep(E(K/F))`. Its composite with the forgetful functor is
a fibre functor over `K`, hence a `G`-torsor. This torsor is trivial over a finite Galois extension
`L ⊇ K`; a trivialization turns the action of `E(L/F)` into an algebraic 1-cocycle. Two
trivializations differ by an element of `G(L)`.
*Needs:* §2.1; §2.2; §6.2; TannakianCategories §§1.3 and 3.1.

**Checks.**
- For `G = GL_n` the functor `N_b` is determined by its value on the standard representation, and
  the statement is the classification of rank-`n` objects of §3.3.
- The functors with values in the objects of weight `0` correspond to `H¹(F, G)` (Iakovenko 2022,
  (6.3), p. 20).
- For `F = ℝ`, `G = 𝔾_m` and the character `z` of `𝔾_m`, `N_b(z)` has even weight (§4.2). This gives
  `B(ℝ,𝔾_m) ≅ ℤ`.

### 6.4 The local-global principle for the class

Let `F` be a number field, and put `H²(𝔸, T) = ⊕_u H²(F_u, T)` for a torus `T` over `F` (Iakovenko
2022, Proposition 10.1, p. 28). Prove that the localization map `H²(F, D_F) → lim H²(𝔸, D_{K,S})` is
injective (Iakovenko 2022, Theorem 10.1, (10.11), p. 30). Hence `ξ_F` is the unique class whose
restriction to each place `u` is the image of `ξ_{F_u}` under the map `D_{F_u} → D_F` of §5.1, and
two gerbs with band `D_F` that are isomorphic at every place, compatibly with the band, are
isomorphic. Prove:

- (one level) for `S` admissible for `K` and `v ∈ S` let `K_v/F_v` be the completion at a place over
  `v`. The kernel of `H²(F, D_{K,S}) → ∏_u H²(F_u, D_{K,S})` is isomorphic to `(1/g)ℤ/ℤ`, where
  `g = g_{K,S}` is the greatest common divisor over `v ∈ S` of the numbers `[K:F]/[K_v:F_v]`. Use
  the sequence `1 → 𝔾_m → ∏_{v∈S} Res_{K^v/F} 𝔾_m → D_{K,S} → 1`, `K^v` the decomposition field, the
  vanishing of `H³(F, 𝔾_m)`, and the Brauer sequences of `F` and of the `K^v` (Iakovenko 2022,
  (10.6)–(10.10), pp. 29–30);
- (transition) for `(K,S) ≤ (E,S')` the map of these kernels is multiplication by `[E:K]`, because
  `Σ_w p(x)_w = [E:K]·Σ_v x_v` (Iakovenko 2022, p. 30);
- (limit) for every `(K,S)` there is `(E,S')` such that the transition map of the kernels is zero.
  So the kernels form a Mittag-Leffler system with limit `0` (Iakovenko 2022, Lemma 10.2, p. 30).

The choice of `E` needs care: `E/F` must be Galois and must have large local degrees. Route: put
`N = [K:F]`. Take a cyclic extension `C/F` of degree `N` with local degree `N` at a finite place
`v₀`, put `E = KC`, and let `S'` contain `S` and `v₀` and be admissible for `E`. Then `N` divides
`[E_{v₀}:F_{v₀}]`, so `g_{E,S'}` divides `[E:F]/N = [E:K]`, and multiplication by `[E:K]` is zero on
`(1/g_{E,S'})ℤ/ℤ`.
*Needs:* §5.1; §6.1; ClassFieldTheory §10.1; ArithmeticGaloisDuality §R02.4.7 and §R02.4.2;
ProfiniteCohomology Layer 7.

**Checks.**
- One level is not sufficient. Let `F = ℚ` and `K = ℚ(√13, √17)`. Since `13 ≡ 8²` modulo `17`,
  `17 ≡ 2²` modulo `13` and `17 ≡ 1` modulo `8`, the primes `17`, `13` and `2` each split in one
  quadratic subfield; the other primes are unramified, so all decomposition groups are cyclic. The
  numbers `4/[K_v:ℚ_v]` are `2` or `4`, and an admissible `S` contains `13`, which ramifies, so
  `g = 2` for every admissible `S`.
- For `K/ℚ` cyclic and `S` with an inert prime, `g = 1` (Iakovenko 2022, Remark 4, p. 29).
- The principle is for the class `ξ_F`, not for `B(F,G)`: the kernel of `B(F,T) → ∏_u B(F_u,T)` is
  the kernel of `H¹(F,T) → ∏_u H¹(F_u,T)`. For the norm-one torus of the field `K` of the first
  Check this kernel is `ℤ/2`.

### 6.5 Fibre functors

Let `L/F` be an algebraic extension such that `Br(L') = 0` for every finite extension `L'/L`; this
is the case of cohomological dimension at most one. Prove that `Isoc_F` has a fibre functor over `L`
(Iakovenko 2022, §9, p. 25). Route: for a finite Galois extension `L''/L` the module `L''^×` is
cohomologically trivial, by Hilbert 90 and the hypothesis; so is `L''^× ⊗ X_*(T)` for a torus `T`
split by `L''`. Hence `H¹(L,T) = H²(L,T) = 0`, and the Milnor sequence of §6.1 gives
`H²(L, D_F) = 0`. Prove:

- the hypothesis holds for `L = F·ℚ^{cyc}`, `ℚ^{cyc}` the field generated by all roots of unity,
  since its local degrees at finite places are divisible by every integer and it is totally
  imaginary. So `Isoc_ℚ` has a fibre functor over `ℚ^{cyc}` (Iakovenko 2022, Theorem 9.1, p. 25);
- (splitting criterion) let `S` be admissible for `K`, and let `(E,S')` be as in the limit statement
  of §6.4. A finite extension `L/F` with `L ∩ E = F`, and with `[L_w:F_v]` divisible by
  `[E_{v'}:F_v]` for all `v ∈ S'`, `w | v` and `v' | v`, splits `ξ_{K,S}` (Iakovenko 2022, §13.1,
  pp. 38–39);
- for a finite set `S` of primes and an integer `m ≥ 1` there are infinitely many primes `q ∉ S`
  such that `m` divides the order of every `p ∈ S` modulo `q`. Use Chebotarev's theorem in Kummer
  extensions of cyclotomic fields (after Iakovenko 2022, Theorem 13.3, pp. 39–41);
- for `K/ℚ` finite Galois and `S` admissible, there are infinitely many primes `q` such that the
  category of representations of `E(K/ℚ)` with weights in `ℤ[S_K]_0` has a fibre functor over
  `ℚ(ζ_q)` (Iakovenko 2022, Theorem 13.1, p. 37).

*Needs:* §6.1; §6.2; §6.4; ClassFieldTheory §10.1; ArithmeticGaloisRepresentations §5.9;
TannakianCategories §3.3.

**Checks.**
- A fibre functor over `L` on the objects with weights in the orbit of `λ`, `F_λ = F`, makes
  `End(S_λ)` act on `L^d` and hence splits it over `L`. Let `λ = ½[2] − ½[∞]`. `ℚ(ζ_3)` splits the
  quaternion algebra `(−1,−1)_ℚ`, since `2` has order two modulo `3`. `ℚ(ζ_7)` does not split it,
  since `2` has order three modulo `7`. So not every prime `q` is possible.
- For `F` nonarchimedean, the maximal unramified extension of `F` satisfies the hypothesis.

### 6.6 The torus of Weil numbers and its gerb

Fix a prime `p`. For `q = p^n`, `W(q)` is the group of algebraic numbers `π` such that, for some
integer `m` (the weight), `|ρ(π)|² = q^m` for every embedding `ρ : ℚ(π) → ℂ`, and such that `p^l π`
is an algebraic integer for some `l`. Let `W = colim W(p^n)` along `π ↦ π^{n'/n}` for `n | n'`, and
let `D_W` be the pro-torus over `ℚ` with character group `W` (Iakovenko 2022, §14.1, p. 41). For a
CM field `K`, Galois over `ℚ`, let `W^K` be the group of the elements of `W` with a representative
`π ∈ K ∩ W(p^n)` for which `s_v(π)·[K_v:ℚ_p]` is an integer for all `v | p`, with
`s_v(π) = ord_v(π)/ord_v(p^n)`. Prove:

- `W = colim W^K`, and with `K⁺` the maximal totally real subfield the sequence
  `0 → W^K → (⊕_{v|p} ℤ·v) ⊕ ℤ → ⊕_{w|p in K⁺} ℤ·w → 0` is exact. The first map sends `π` to
  `(Σ_v s_v(π)[K_v:ℚ_p]·v, m)`. The second map sends `(Σ n_v v, m)` to
  `Σ_w (Σ_{v|w} n_v − m[K⁺_w:ℚ_p])·w` (Iakovenko 2022, (14.4)–(14.6), p. 42; the printed (14.6) has
  the degree `[K_v:ℚ_p]`, which agrees with `[K⁺_w:ℚ_p]` only when `w` splits in `K`);
- the map `π ↦ Σ_{v|p} s_v(π)[K_v:ℚ_p]·v − m·Σ_{v|∞} v` is an injection `W^K → ℤ[V_K]_0`, by the
  product formula. These maps are compatible with §3.2 and give an injection `ω : W → X*(D_ℚ)` and a
  surjection `D_ℚ → D_W` (Iakovenko 2022, Proposition 14.2, pp. 42–43);
- let `ξ_W ∈ H²(ℚ, D_W)` be the image of `ξ_ℚ`. Its restriction to `ℚ_ℓ`, `ℓ ≠ p`, is zero. Its
  restriction to `ℚ_p` is the image of `ξ_{ℚ_p}` under `W → ℚ`, `π ↦ s_v(π)`, with `v` the place of
  the chosen embedding `ℚ̄ → ℚ̄_p`. Its restriction to `ℝ` is the image of `ξ_ℝ` under
  `W → X(ℂ) = ℤ`, `π ↦ −m`, that is slope `−m/2` in the normalization of §4.2 (Iakovenko 2022,
  Proposition 14.3, pp. 43–44);
- `H²(ℚ, D_W) → ∏_u H²(ℚ_u, D_W)` is injective, so these restrictions determine `ξ_W` (Iakovenko
  2022, Proposition 14.1, p. 42, after Milne 2003, §3);
- the representations of the gerb with class `ξ_W` are the full tensor subcategory of `Isoc_ℚ` of
  objects with weights in `ω(W)`. The simple objects `S_π` correspond to the `Γ`-orbits in `W`. With
  `π` replaced by a power such that `ℚ(π) = ℚ(π^N)` for all `N ≥ 1`, `End(S_π)` is a central
  division algebra over `ℚ(π)` with invariant `−s_w(π)[ℚ(π)_w:ℚ_p]` at `w | p`, `m/2` at a real
  place, and `0` at the other places (from §5.4).

*Needs:* §5.4; §6.1; §6.2; ClassFieldTheory §10.1 (Brauer sequence); CurvesOverFiniteFields §1.1
(Weil numbers of weight one).

**Checks.**
- (inert prime) `K = ℚ(i)`, `p = 3`: one place `v` of `K` over `3`, `K_v = ℚ_9`, `K⁺_w = ℚ_3`. The
  kernel of the second map is `{(n, m) : n = m}`, generated by the element of weight one with
  representative `3 ∈ W(9)`. Its image in `X*(D_ℚ)` is `½[3] − ½[∞]`, and `End(S_π)` is the
  quaternion algebra ramified at `{3, ∞}`.
- (split prime) `K = ℚ(i)`, `p = 5`, `π = 2 + i ∈ W(5)` of weight one: the image is `[v] − [∞]`,
  with `v` the place at which `π` is not a unit. All invariants are integers, so `End(S_π) = ℚ(i)`
  and `rank S_π = 2`.
- `π = p ∈ W(p)` has weight two and the image `[p] − [∞]` in `Br~(ℚ)`; `S_π` has rank one.

## Layer 7: the global rigid gerb

In this layer `F` has characteristic zero. `Z` is a central subgroup of multiplicative type of an
affine algebraic group `G` over `F`, finite unless the text says otherwise. For `F` local,
`1 → u → W → Γ → 1` is Kaletha's extension of LanglandsParametersAndPacketsDictionary §1.6, with
class `ξ` the class of `−1`, and `H¹(u → W, Z → G)` is the set of §1.7 there; for `Z` infinite take
the colimit over the finite subgroups of `Z`. `G_ad`, `G_der` and `G_sc` have the usual meaning for
`G` connected reductive.

### 7.1 Local comparison

Let `F` be nonarchimedean. Its limit gerb `E_F` has the band `D_F` with `X*(D_F) = ℚ`, and `X*(u)`
is the group of locally constant functions `Γ → ℚ/ℤ`. Let `φ : u → D_F` be the map that is dual to
`x ↦` the constant function `−x mod ℤ`. Prove:

- `φ` sends `ξ` to `ξ_F`, so there is a map of extensions `W → E_F` over `φ`. It induces a map
  `B(F,G)_bas → H¹(u → W, Z(G) → G)` that does not depend on the choices, where the index `bas`
  means that `ν` is central (Kaletha 2018b, §3.3, (3.13)–(3.14) and Lemma 3.1, p. 8);
- for a torus `T` with `Y = X_*(T)`, split by `K`, the isomorphisms `B(F,T) ≅ Y_Γ` and
  `H¹(u → W, T → T) ≅ (Y ⊗ ℚ / I_Γ Y)_tors` turn this map into `y ↦ y − N^♮(y)`, with
  `N^♮(y) = [K:F]^{-1} Σ_{σ ∈ Gal(K/F)} σy` (Kaletha 2018b, Proposition 3.2, p. 9);
- for `G` connected reductive, compute the dual map from `π₀` of the group `Z(Ĝ̄)⁺` of
  LanglandsParametersAndPacketsDictionary §1.8, in the limit over `Z`, to `Z(Ĝ)^Γ` (Kaletha 2018b,
  Proposition 3.3, pp. 10–11);
- (connected centre) every connected reductive `G` has an embedding `G → G'` into a connected
  reductive group with `Z(G')` connected and `G'/G` an induced torus, such that
  `H¹(F, Z(G)) → H¹(F, Z(G'))` is bijective. For `Z` finite, `H¹(u → W, Z → G) → H¹(u → W, Z → G')`
  is bijective (Kaletha 2018b, Definition 5.1, p. 17, Corollary 5.3, p. 18, Fact 5.8, p. 20).

*Needs:* §3.3; §4.1; §§6.1–6.2; LanglandsParametersAndPacketsDictionary §§1.3 and 1.6–1.8;
BunGAndNewtonStrata §1.18.

**Checks.**
- For `T = 𝔾_m` the map is `y ↦ y − y = 0`, and `H¹(u → W, 𝔾_m → 𝔾_m) = (ℚ/0)_tors = 0`.
- For `T` the norm-one torus of a quadratic extension, `Y_Γ = ℤ/2`, `N^♮ = 0`, and the map is the
  injection `ℤ/2 → ℚ/2ℤ`, `1 ↦ 1`.
- For `T = Res_{K/F} 𝔾_m`, `K/F` quadratic, and `y = e` a basis vector, the image is `(e − σe)/2`,
  of order two modulo `ℤ(e − σe)`. The image of `y = e + σe` is `0`. In `GL_2` the first class is
  that of slope `1/2`, up to sign, and gives the unit group of the quaternion division algebra.

### 7.2 The finite groups `P_{E,Ṡ,N}` and their classes

Let `F` be a number field and `E/F` finite Galois. Let `S` be admissible for `E` and the preimage of
a set of places of `ℚ`. Let `Ṡ ⊆ S_E` contain one place over each place of `S`, such that every
`σ ∈ Gal(E/F)` fixes a place in `Ṡ` (Kaletha 2018a, Conditions 3.3.1, p. 26). Let `N` be an integer
whose prime divisors lie in `S`. Define `M_{E,Ṡ,N}` as the group of functions
`f : Gal(E/F) × S_E → (1/N)ℤ/ℤ` with `Σ_w f(σ,w) = 0` for every `σ`, `Σ_σ f(σ,w) = 0` for every `w`,
and `f(σ,w) = 0` unless `σ^{-1}w ∈ Ṡ`. The action is `(τf)(σ,w) = f(τ^{-1}σ, τ^{-1}w)`. Let
`P_{E,Ṡ,N}` be the finite group of multiplicative type with character group `M_{E,Ṡ,N}`. Let `Γ_S`
be the Galois group of the maximal extension of `F` that is unramified outside `S`, and `O_S` its
ring of `S`-integers. Prove:

- (Tate's class for `S`) construct `α₃(E,S) ∈ H²(Gal(E/F), Hom(ℤ[S_E]_0, O_{E,S}^×))` as in §3.1,
  with the `S`-units, the ideles that are units outside `S`, and the idele classes in place of
  `A₃`, `A₂` and `A₁`. For a torus `T` split by `E` and `Y = X_*(T)`, cup product gives
  isomorphisms `Ĥ^{i−2}(Gal(E/F), Y[S_E]_0) ≅ Ĥ^i(Gal(E/F), T(O_{E,S}))` for all `i`, compatible
  with a change of `S` and of `E` (Kaletha 2018a, §3.1, (3.1), p. 12, and pp. 13–19);
- (duality for `H²`) for `Z` finite, split by `E`, with exponent dividing `N`, `A = X*(Z)` and
  `A^∨ = Hom(A, ℚ/ℤ)`, there is a functorial injection
  `Θ_{E,S} : Ĥ^{-1}(Gal(E/F), A^∨[S_E]_0) → H²(Γ_S, Z(O_S))`. It is the connecting map of the
  Tate–Nakayama isomorphisms for `1 → Z → T → T/Z → 1`, with the sign of Kaletha 2018a, Lemma 3.2.5,
  p. 22 (Proposition 3.2.4, p. 21). In the limit over `(E,S)` the `Θ_{E,S}` give an isomorphism onto
  `H²(Γ, Z(F̄))` (Corollary 3.2.9, p. 25). For `E ⊆ K` the transition map on `Ĥ^{-1}` is induced by
  a section `S_E → S_K` of the restriction of places and does not depend on it (Lemma 3.1.7, p. 17);
- `H ↦ (w ↦ H(·)(1,w))` is an isomorphism from `Hom(A, M_{E,Ṡ,N})^Γ` to the elements of `A^∨[S_E]_0`
  that are supported on `Ṡ` and killed by the norm, and these elements represent every class in
  `Ĥ^{-1}(Gal(E/F), A^∨[S_E]_0)` (Kaletha 2018a, Lemma 3.3.2, p. 26);
- for `Z = P_{E,Ṡ,N}` the identity gives a class `ξ_{E,Ṡ,N} ∈ H²(Γ_S, P_{E,Ṡ,N}(O_S))`. For `E ⊆ K`,
  `S ⊆ S'` and `Ṡ ⊆ (Ṡ')_E`, where `(Ṡ')_E` is the set of the restrictions to `E` of the places in
  `Ṡ'`, let `M_{E,Ṡ,N} → M_{K,Ṡ',N}` send `f` to the function with the value
  `f(σ|_E, u|_E)` at `(σ,u)` if `u ∈ S_K` and `σ^{-1}u ∈ Ṡ'`, and `0` otherwise ((3.7), p. 28). For
  these maps and the inclusions in `N` the classes are compatible (Kaletha 2018a, §3.3, pp. 27–28,
  and Lemma 3.3.5, p. 28).

*Needs:* §3.1; ClassFieldTheory §C.4 and Layer 11; ArithmeticGaloisDuality §R02.1.5 (unbalanced
products) and §R02.3.3 (`S`-ideles and the `S`-class formation); ReductiveGroups §9D.1.

**Checks.**
- `F = ℚ`, `E = ℚ(i)`, `N = 2`, `S = {2, 5, ∞}`: `Ṡ` consists of the places over `2` and `∞` and of
  one place `w` over `5`. The conditions force `f(1,w) = f(σ,w) = 0` and the same at `w̄`, and at
  `2` and `∞` the function has one common value. So `M_{E,Ṡ,N} = ℤ/2`, `P_{E,Ṡ,N} = μ_2`, and
  `ξ_{E,Ṡ,N}` is the class of the quaternion algebra ramified at `{2, ∞}`. Without the support
  condition the group has order eight.

### 7.3 The pro-finite group `P` and the canonical class

Choose a tower `(E_i, S_i, Ṡ_i)`, each term as in §7.2, that exhausts `F̄` and all places, with
`Ṡ_i ⊆ (Ṡ_{i+1})_{E_i}`. The condition that every element of `Gal(E_i/F)` fixes a place in `Ṡ_i` is
not automatic (Kaletha–Taïbi 2018, Condition 3.3.1 and Example 3.3.3, pp. 14–15). The tower
determines a set `V̇` of places of `F̄` that contains one place `v̇` over each place `v` of `F`. Put
`P = P_{V̇} = lim P_{E_i,Ṡ_i,N}`, the limit over `i` and `N` (Kaletha 2018a, (3.8)–(3.9), p. 29).
For each `v` define `loc_v : u_v → P` over `F_v`, dual to `f ↦ f(·, v̇)` on the decomposition group
(Kaletha 2018a, (3.11), pp. 30–31). Prove:

- `Hom_F(P, Z)` is the group of finitely supported `f : V̇ → A^∨` with sum zero, `f(v̇) = 0` for `v`
  complex, and `f(v̇) + σf(v̇) = 0` for `v` real, `σ ∈ Γ_v` nontrivial (Kaletha 2018a, Lemma 3.3.6,
  pp. 29–30). The class of the tower gives a surjection `Hom_F(P, Z) → H²(Γ, Z(F̄))` ((3.10), p.
  29);
- `H¹(Γ, P(F̄)) = 0` and `H¹(Γ_v, P(F̄_v)) = 0` for every `v` (Kaletha 2018a, Propositions
  3.4.5–3.4.6, pp. 35–37);
- (canonical class) the map `H²(Γ, P(F̄)) → lim H²(Γ, P_i(F̄))`, `P_i` the stages of the tower, is
  surjective but not injective, since `lim¹ H¹(Γ, P_i(F̄)) ≠ 0` (Taïbi 2018, §6.3, pp. 870–873). The
  local classes `loc_v(ξ_v)` define, by Shapiro's lemma, a class `x ∈ H²(Γ, P(𝔸̄))`,
  `𝔸̄ = F̄ ⊗_F 𝔸`. For a tower of isogenies of tori `T_i → U_i` with kernels `P_i`, and surjective
  transitions whose kernels are tori, there is a unique `ξ_P ∈ H²(Γ, P(F̄))` whose image in the
  limit is `(ξ_i)` and whose image in the hypercohomology `H²(𝔸, T → U)` is that of `x`. It does not
  depend on the tower of tori (Kaletha 2018a, Proposition 3.5.2, p. 40, Definition 3.5.4, p. 41) nor
  on the tower with given `V̇` (Kaletha–Taïbi 2018, Lemma 3.8.3, pp. 24–25). It localizes to
  `loc_v(ξ_v)` (Kaletha 2018a, Corollary 3.3.8, p. 32).

The uniqueness needs that `lim¹ H¹(Γ, P_i(F̄)) → lim¹ H¹(𝔸, T_i → U_i)` is an isomorphism (Kaletha
2018a, Lemma 3.5.3, p. 41). For this prove the following for an isogeny `T → U` of tori over `F`:
`H^i(𝔸, T → U)` is the restricted product of the local groups; the sequence that relates the
hypercohomology over `F`, over `𝔸` and of `𝔸/F` is exact; `H¹(𝔸/F, T → U)` is compact; the image of
`H¹(𝔸, T → U)` in it is open; the kernel `ker¹(F, T → U)` of `H¹(F, T → U) → H¹(𝔸, T → U)` is
finite; and the cokernel `cok¹(F, T → U)` of this map is Pontryagin dual to `H¹(Γ, M)/ker¹(F, M)`,
with `M` the character group of the kernel of `T → U` and `ker¹(F, M)` the group of the classes that
are trivial at every place (Kottwitz–Shelstad 1999, Theorem C.1.B, (C.1.1) and Lemmas C.2.D, C.3.A,
C.3.B and C.3.C, as cited in Kaletha 2018a, §3.5, pp. 37–41). Prove also
`colim_i H¹(Γ, X*(P_i)) = 0` (Kaletha 2018a, Lemmas 3.4.2–3.4.4, pp. 33–34). Then the groups
`cok¹(F, T_i → U_i)` have `lim = 0` by duality and `lim¹ = 0` by compactness.

The global rigid gerb is an extension `1 → P(F̄) → E^{rig} → Γ → 1`
with class `ξ_P`.
*Needs:* §7.2; LanglandsParametersAndPacketsDictionary §1.6; ArithmeticGaloisDuality §§R02.1.2 and
R02.4.3 (Poitou–Tate); ProfiniteCohomology Layer 7; EndoscopicTransferAndUnitaryTraceComparison §1.2
(complexes of tori).

**Checks.**
- For `Z = μ_n`, `A^∨ = (1/n)ℤ/ℤ` with trivial action, and `Hom_F(P, μ_n)` is the group of families
  in `(1/n)ℤ/ℤ` with sum zero, `0` at complex places and killed by `2` at real places. This is
  `Br(F)[n]`, and the surjection onto `H²(Γ, μ_n) = Br(F)[n]` is an isomorphism.

### 7.4 Cohomology, localization and inner forms

`H¹(P → E^{rig}, Z → G)` is the set of classes of continuous 1-cocycles `E^{rig} → G(F̄)` whose
restriction to `P(F̄)` is an algebraic homomorphism `P → Z` (Kaletha 2018a, §3.6, p. 42). Prove:

- it is independent of the extension `E^{rig}` up to unique bijection and functorial in `[Z → G]`,
  and `1 → H¹(Γ, G) → H¹(P → E^{rig}, Z → G) → Hom_F(P, Z) → H²(Γ, G)` is exact, the last term only
  for `G` commutative ((3.18), p. 42);
- there are localization maps `loc_v : H¹(P → E^{rig}, Z → G) → H¹(u_v → W_v, Z → G)`, functorial
  and compatible with that sequence ((3.19)–(3.20), pp. 43–44);
- (realization) for `G` commutative or connected reductive, `H¹(P → E^{rig}, Z → G) → H¹(Γ, G/Z)` is
  surjective, and for `G` connected reductive every class comes from a maximal torus of `G` (Lemmas
  3.6.1–3.6.2, pp. 42–43). So for `Z ⊇ Z(G_der)` every inner form of `G` over `F` is given by a
  class in `H¹(P → E^{rig}, Z → G)`; its localizations are rigid inner twists in the sense of
  LanglandsParametersAndPacketsDictionary §1.7 (Taïbi 2018, p. 835; Kaletha 2018a, §4.3, pp. 64–65);
- for `G` connected reductive the class `loc_v(x)` is trivial for almost all `v` (Kaletha 2018a,
  Corollary 3.7.5, p. 47).

Route for the realization: a class in `H¹(Γ, G/Z)` comes from a maximal torus (Kaletha 2018a, Lemma
A.1); for a torus use the exact sequence and the surjectivity in §7.3.
*Needs:* §7.3; LanglandsParametersAndPacketsDictionary §1.7;
EndoscopicTransferAndUnitaryTraceComparison §1.9.

**Checks.**
- `H¹(P → E^{rig}, μ_n → 𝔾_m) = 1`: `H¹(Γ, 𝔾_m) = 0`, and `Hom_F(P, μ_n) → Br(F)` is injective
  (§7.3).
- `G = SL_2`, `Z = μ_2`: every quaternion algebra over `F` comes from a class in
  `H¹(P → E^{rig}, μ_2 → SL_2)`. No quaternion division algebra comes from a class in `B(F,SL_2)`
  with central `ν`: `X*(D_F)` is torsion-free, so `ν` is trivial and the class lies in
  `H¹(F, SL_2)`, whose image in `H¹(F, PGL_2)` is trivial.

### 7.5 Tate–Nakayama duality and the image of localization

For a torus `T ⊇ Z` with `Y = X_*(T)`, `Ȳ = X_*(T/Z)`, let `Ȳ[S_i,Ṡ_i]_0` be the group of
`f ∈ Ȳ[S_{i,E_i}]_0` with `f(w) ∈ Y` for `w ∉ Ṡ_i`. Let `Ȳ[V̇]_{0,+,tor}` be the colimit over `i` of
the torsion subgroups of `Ȳ[S_i,Ṡ_i]_0 / I_{Gal(E_i/F)} Y[S_{i,E_i}]_0`. The transition maps come
from a map `S_{i,E_i} → S_{i+1,E_{i+1}}` that is a section of the restriction of places and maps
`Ṡ_i` into `Ṡ_{i+1}` (Kaletha 2018a, Lemma 3.7.1 and (3.21), p. 45). Prove:

- there is a unique isomorphism of functors `Ȳ[V̇]_{0,+,tor} ≅ H¹(P → E^{rig}, Z → T)` that extends
  the Tate–Nakayama isomorphism for `H¹(Γ, T)` and induces the isomorphism of §7.3 on `Hom_F(P, Z)`.
  It is compatible with `loc_v` and the local isomorphisms of
  LanglandsParametersAndPacketsDictionary §1.8 (Kaletha 2018a, Theorem 3.7.3, p. 47);
- (image for tori) a family in `⊕_v H¹(u_v → W_v, Z → T)` is the localization of a global class if
  and only if the sum of its invariants in `(Ȳ/I_Γ Y)_tors` is zero (Corollary 3.7.4, p. 47);
- for `G` connected reductive let `H¹_sc(P → E^{rig}, Z → G)` be the quotient by the relation of
  LanglandsParametersAndPacketsDictionary §1.8, with `E^{rig}` in place of `W` (Kaletha writes
  `H¹_ab`). Put `Λ = Y/X_*(T_sc)` and `Λ̄ = Ȳ/X_*(T_sc)`. The isomorphism extends to
  `H¹_sc(P → E^{rig}, Z → G)`. Its source is the colimit, over `i` and over the maximal tori `T`, of
  the kernel of the norm `N_{E_i/F}` on `{f ∈ Λ̄[S_{i,E_i}]_0 : f(w) ∈ Λ for w ∉ Ṡ_i}` modulo
  `I_{Gal(E_i/F)} Λ[S_{i,E_i}]_0` (Theorem 3.8.1 and (3.30), p. 58, with §3.8, pp. 57–58). For
  `G = T` this is the torsion subgroup above. For `Λ̄` with torsion the torsion subgroup can be too
  large at the archimedean places;
- (image for reductive groups) a family of classes in `H¹(u_v → W_v, Z → G)`, almost all trivial, is
  the localization of a class in `H¹(P → E^{rig}, Z → G)` if and only if the sum of its invariants
  in `(Ȳ/X_*(T_sc) / I_Γ(Y/X_*(T_sc)))_tors` is zero (Corollary 3.8.2, p. 58).

*Needs:* §§7.2–7.4; LanglandsParametersAndPacketsDictionary §1.8;
EndoscopicTransferAndUnitaryTraceComparison §§1.2 and 1.9 (Kneser, Hasse principle).

**Checks.**
- `Z = 1` and `G = T`: the criterion is that of ReductiveGroupsPartIII §2.0 for `H¹(F,T)`.
- `G = SL_2`, `Z = μ_2`: `Y = X_*(T_sc)` and `Ȳ/Y = ℤ/2`, so the invariant of a class is the
  invariant of its quaternion algebra, and a family is global if and only if the number of places
  with a division algebra is even.
- (norm, not torsion) `F = ℚ`, `G = SL_3`, `Z = μ_3`: `Λ = 0` and `Λ̄ = ℤ/3` with trivial action. At
  `∞` the norm is multiplication by `2`, so `H¹_sc(P → E^{rig}, Z → G)` is the group of families in
  `ℤ/3` with sum zero and value `0` at `∞`. This agrees with `Hom_F(P, μ_3)` in §7.3.

### 7.6 Comparison with Kottwitz's gerbs

There is no canonical map between `E_F` and `E^{rig}` over a number field; both map to a third gerb.
For `(E,Ṡ)` as in §7.2, with the prime divisors of `[E:F]` in `S`, let `M^{mid}_{E,Ṡ}` be the group
of functions
`f : Gal(E/F) × S_E → [E:F]^{-1}ℤ` with `Σ_w f(σ,w) = 0` for every `σ`, `Σ_σ f(σ,w) ∈ ℤ` for every
`w`, and `f(σ,w) = 0` unless `σ^{-1}w ∈ Ṡ`. Define `c^{iso}(f)(w) = Σ_σ f(σ,w)` in `ℤ[S_E]_0` and
`c^{rig}(f) = −f mod ℤ` in `M_{E,Ṡ,[E:F]}` (Kaletha–Taïbi 2018, §2.4, pp. 8–9). The transition maps
of `M^{mid}` have the formula of §7.2 (§2.5, p. 10). For `F` local put `P = u`, `E^{rig} = W` and
`ξ_P = ξ` (§7.1); the groups are `M^{iso} = ℤ`, `M^{mid} = {f : Gal(E/F) → (1/N)ℤ, Σ_σ f(σ) ∈ ℤ}`
and `M^{rig} = X*(u_{E/F,N})`, with the same formulas (§2.1, p. 6). Prove:

- `c^{iso}` and `c^{rig}` are surjective, and the kernel of `c^{rig}` is an induced module (Fact
  2.1.1, p. 6; Proposition 2.4.1 and Fact 2.4.2, p. 9; Corollary 2.4.5, p. 10). So the pro-torus
  `T^{mid}` that is the limit of the dual tori receives injections of `D_F` and of `P` (Proposition
  3.4.1, pp. 15–16);
- the images of `ξ_F` and of `ξ_P` in `H²(Γ, T^{mid}(F̄))` agree (Proposition 3.6.1, p. 20, and
  Corollary 3.6.2, p. 21, for `F` local; Proposition 3.7.1, p. 23, and Corollary 3.8.5, p. 26, for
  `F` a number field). Hence there are maps of gerbs `E_F → E^{mid} ← E^{rig}` and maps
  `H¹(D_F → E_F, Z → G) ← H¹(T^{mid} → E^{mid}, Z → G) → H¹(P → E^{rig}, Z → G)`, `Z` a central
  subgroup of multiplicative type, that do not depend on the choices (§3.9, (3.7), p. 26) and
  commute with localization (Fact 3.11.1, pp. 27–28);
- for `Z = T` a central torus these maps form cartesian squares with the restriction maps to
  `Hom_F(D_F,T) ← Hom_F(T^{mid},T) → Hom_F(P,T)`, and the four maps out of the terms with `T^{mid}`
  to the terms with `D_F` and `P` are surjective (Corollary 3.10.1, p. 27);
- for `G` connected reductive and `T` a central torus,
  `H¹(T^{mid} → E^{mid}, T → G) → H¹(D_F → E_F, T → G) → H¹(Γ, G/T)` are surjective (Corollary
  3.13.13, p. 34);
- (tori, `F` local) `H¹_alg(E^{mid}, T) ≅ {(λ,μ) : λ ∈ Y_Γ, μ ∈ Y ⊗ ℚ, N^♮(λ) = N^♮(μ)}` for `F`
  nonarchimedean. The map to `B(F,T) ≅ Y_Γ` is `(λ,μ) ↦ λ`, and the map to `(Y ⊗ ℚ/I_Γ Y)_tors` is
  `(λ,μ) ↦ λ − μ` (Propositions 3.13.3 and 3.13.6, pp. 31–32). With `μ = N^♮(λ)` this is the map of
  §7.1.

*Needs:* §§6.1–6.2; §§7.1–7.4.

**Checks.**
- `F = ℝ`, `E = ℂ`, `N = 2`: `M^{mid}` is the group of pairs in `½ℤ` with integral sum. The pair
  `(½, ½)` has `c^{iso} = 1` and `(½, −½)` has `c^{iso} = 0`, and both have the nonzero image in
  `M^{rig} = ℤ/2`. So `c^{rig}` does not factor through `c^{iso}`.
- For `T = 𝔾_m` and `F` nonarchimedean, `λ = μ`, and the map to `H¹(u → W, 𝔾_m → 𝔾_m) = 0` is zero.

### 7.7 Compatible Tate cocycles

Let `E_0 = F ⊆ E_1 ⊆ …` be a tower of finite Galois extensions with union `F̄`, with finite sets of
places `S_k` as in Taïbi 2018, §2, pp. 837–838. For a finite group `G`, a normal subgroup `N`, a
section `s` of `G → G/N` with `s(1) = 1`, and an abelian group `A`, define `AW²` on functions
`α : G × G → A` by `AW²(α)(σ,τ) = ∏_{n∈N} α(σ, n s(τ)) / α(σ, n)`, `σ ∈ G`, `τ ∈ G/N` (Definition
3.1.2, p. 839). For places `v` of `F` choose sections `ζ_{k,v}` of the restriction from the places
of `E_{k+1}` over `v` to those of `E_k` as in Taïbi 2018, §4.2, p. 845. For
`α : Γ × Gal(E_{k+1}/F) → Maps(V_{E_{k+1}}, A)` define
`AWES²_k(α) : Γ × Gal(E_k/F) → Maps(V_{E_k}, A)` by

```text
AWES²_k(α)(σ,τ)(σ_k τ·w)
  = ∏_{n ∈ Gal(E_{k+1}/E_k)}
      α(σ, nτ̃)(σ_{k+1} nτ̃·ζ_{k,v}(w)) / α(σ, n)(σ_{k+1} n·ζ_{k,v}(τ·w)),
```

where `w` lies over `v`, `σ_k` is the image of `σ` in `Gal(E_k/F)`, and `τ̃` is a lift of `τ` to
`Gal(E_{k+1}/F)` (Definition 4.2.1, p. 845). Prove:

- for a `G`-module `A` and a normalized cocycle `α_N` in the image of a class `c ∈ H²(G, A)` under
  the Akizuki–Witt map, there is a cocycle `α ∈ c` with `AW²(α) = α_N` (Corollary 3.1.7, p. 842);
- for all `k` there are 2-cocycles `α_k` that represent Tate's class `α̃` of §3.1 for `E_k/F`, with
  `AWES²_k(α_{k+1}) = α_k` (Theorem 4.4.2, p. 850). The proof uses the compactness of the idele
  classes of norm one. There are compatible `N`-th roots of the `α_k` (Proposition 5.1.2, p. 853);
- these cocycles give an explicit extension `1 → P → E → Γ → 1`, explicit localization maps and an
  explicit form of the isomorphism of §7.5 on cocycles (§§5.2–5.4, pp. 855–865). The class of the
  extension is the canonical class `ξ_P` (Proposition 5.5.2, p. 867);
- for `G` connected reductive and `z ∈ Z¹(P → E^{rig}, Z → G)`, for almost all `v` the localization
  of `z` is, up to a coboundary with values in `Z`, inflated from `Z¹(Gal(K(v)/F_v), G(O_{K(v)}))`
  for a finite unramified extension `K(v)/F_v` (Proposition 6.1.1, p. 868; Kaletha 2018a,
  Proposition 3.9.1, p. 62).

*Needs:* §3.1; §§7.2–7.5; ClassFieldTheory §C.3 and Layers 6 and 11.

**Checks.**
- For `N = 1`, `AW²(α) = α` when `α(σ,1) = 1` for all `σ`.
- For local fields `F ⊆ K ⊆ L` the Akizuki–Witt map sends the fundamental class of `L/F` to that of
  `K/F`. This agrees with `inf(α(K/F)) = [L:K]·α(L/F)` of §3.2.
- The canonical class is necessary for the last target: there is a tower with a class that has the
  same image in `lim H²(Γ, P_i(F̄))` and for which the localizations are ramified at infinitely many
  places (Taïbi 2018, Proposition 6.3.1, p. 870).

## Layer 8: global function fields

### 8.1 Layers 1–6 in positive characteristic

Let `F` be a global function field with field of constants `𝔽_q`, or a local field of positive
characteristic, and let `F̄` be a separable closure. A linear algebraic group is smooth here, as in
Kottwitz 2014, §2.3, p. 8. A finite nonempty set `S` of places of a global function field `F` is
admissible for `K` if it contains the places that ramify in `K`, the places in `S_K` generate the
divisor class group of `K`, and the condition of the Conventions on stabilizers holds. Prove the
statements of Layers 1–6 with the following suppliers and changes:

- Layers 1 and 2 hold for every finite Galois extension of infinite fields. The comparison with
  `GaloisGerb` in §1.2 is for `X` without `p`-torsion, `p` the characteristic, since `D_X` must be
  smooth;
- §§3.1–3.3 hold; Kottwitz 2014 treats all local and global fields. The local class formation is in
  ClassFieldTheory Layer 6. The global class formation and the Brauer sequence are in
  ArithmeticGaloisDuality §R02.3.2, in place of ClassFieldTheory Layers 10 and 11. The isomorphisms
  for tori come from Nakayama's form in §3.1, because EndoscopicTransferAndUnitaryTraceComparison
  §1.2 has characteristic zero. There are no archimedean places, so `Br~(F)` is the group of
  finitely supported families in `ℚ` with sum zero;
- §4.1 holds for a local field `𝔽_q((t))` (Iakovenko 2022, Theorem 7.1, p. 21; Kottwitz 2014, §13.3,
  p. 65); the suppliers named there treat every nonarchimedean local field;
- §§5.1–5.3 hold, and §5.4 holds up to its last step. ArithmeticGaloisDuality §R02.4.7 is for number
  fields; for function fields the equality of the degree and the order of the class of `End(S_λ)`
  follows from §§8.2–8.3;
- the group extension `E_F` of §6.1 does not exist here. A point of `D_F(F̄)` has compatible
  `p^n`-th roots, so its image in `D_{K,S}(F̄)` consists of homomorphisms into `𝔽̄_q^×`, and the
  `p`-part of `ξ_{K,S}` does not lift. Define `E_F` as the affine fpqc gerbe over `F` with band
  `D_F` and class `ξ_F ∈ H²_fpqc(F, D_F)`. In §§6.1, 6.4, 6.5 and 8.3 the cohomology of `D_F` over
  `F`, over `F_u` and over an algebraic extension of `F` is fpqc cohomology; read `H^i_fpqc(F, D_F)`
  for `H^i(Γ, D_F(F̄))`; the transition maps are surjective as maps of fpqc sheaves, and for a torus
  the fpqc cohomology is Galois cohomology (Iakovenko 2022, Theorem 9.2, p. 26). In §6.2 replace
  `Rep(E_F)` by the representations of this gerbe (TannakianCategories §3.3) and `H¹_alg(E_F, G)` by
  the isomorphism classes of morphisms of gerbes `E_F → TORS(G)`, where `TORS(G)` is the gerbe of
  fpqc `G`-torsors. In §6.3 take `b` in `Z¹_alg(E(K/F), G(K))` for some `K`, and `K ⊗_F V` for
  `N_b(V)`;
- in the limit statement of §6.4 let `C` be the constant field extension of degree `N`. Its local
  degree at `v` is `N/gcd(N, deg v)`. Let `S'` contain places whose degrees have greatest common
  divisor one; then the least common multiple of the local degrees is `N`;
- the first target of §6.5 holds with `L = F ⊗_{𝔽_q} 𝔽̄_q`, whose finite extensions have trivial
  Brauer group by Tsen's theorem. So `Isoc_F` has a fibre functor over `F ⊗ 𝔽̄_q` (Iakovenko 2022,
  Theorem 9.1, p. 25). The splitting criterion holds with the pairs `(E,S')` of the changed limit
  statement. The other targets of §6.5 are for number fields.

Section 6.6 and Layer 7 are for characteristic zero only.
*Needs:* Layers 1–6; ArithmeticGaloisDuality §R02.3.2; ClassFieldTheory §§C.3–C.4 and Layer 6;
VectorBundlesAndIsocrystals Layer 1; BunGAndNewtonStrata §0.6; TannakianCategories §§3.2–3.3.

**Checks.**
- For `F = 𝔽_q((t))` and `[K:F] = p` the class `ξ_K` has order `p`. The image of `D_F(F̄)` in
  `D_K(F̄) = F̄^×` lies in `𝔽̄_q^×`, and `H²(Γ, 𝔽̄_q^×)` has no `p`-torsion, since `x ↦ x^p` is
  bijective on `𝔽̄_q^×`. So no extension of `Γ` by `D_F(F̄)` maps to `ξ_K`.
- For `F = 𝔽_q(t)` the rank-one objects are classified by `ℤ[V_F]_0`; the object of weight
  `[0] − [1]` has slope `1` at `t = 0`, slope `−1` at `t = 1` and slope `0` at all other places.
- The map `x ↦ x^p` on `𝔾_m` is surjective for the fpqc topology, but `t` is not a `p`-th power in
  the separable closure of `𝔽_p(t)`.

### 8.2 Drinfeld's `φ`-spaces

Let `F` be a global function field with field of constants `𝔽_q`. A `φ`-space over `F` is a
finite-dimensional vector space `V` over `F ⊗ 𝔽̄_q` with a bijective map `φ : V → V` that is linear
for `id ⊗ Frob_q` (Iakovenko 2022, Definition 6, p. 31, after Drinfeld 1988). These objects are also
called isoshtukas. For a finite separable extension `L/F`, `a ∈ L^× ⊗ ℚ` and a place `w` of `L`, let
`deg_w(a) = [κ(w):𝔽_q]·ord_w(a)`. Prove:

- `φ`-spaces form an `F`-linear semisimple Tannakian category (Iakovenko 2022, Theorem 11.1(1), p.
  32);
- (Drinfeld) the simple `φ`-spaces are classified by the `Γ`-orbits in `F̄^× ⊗ ℚ`: to an element `a`
  belongs the smallest field `L ⊇ F` with `a ∈ L^× ⊗ ℚ`. The simple object has rank `[L:F]·d(a)`,
  where `d(a)` is the common denominator of the numbers `deg_w(a)`, and its endomorphism algebra is
  a central division algebra over `L` of degree `d(a)` with invariants `−deg_w(a) mod ℤ` (Theorem
  11.1, p. 32);
- (band) tensor products of objects of types `a₁` and `a₂` have type `a₁a₂`, and the band of the
  category is the pro-torus with character group `F̄^× ⊗ ℚ` (Proposition 11.1, p. 32; §11.2, p. 33).
  The map `a ↦ (deg_w(a))_w` is an isomorphism of `Γ`-modules `F̄^× ⊗ ℚ ≅ X*(D_F)`, because the
  class groups of degree zero and the groups of constants are finite (§12.4, p. 35);
- (localization) for a place `u` of `F`, the completion of the simple object of type `a` at `u` is a
  sum over the places `w | u` of `L` of isocrystals over `F_u` that are isotypic of slope
  `deg_w(a)/[L_w:F_u]` and of rank `d(a)[L_w:F_u]` (Theorem 11.2, p. 33).

*Needs:* §3.3; VectorBundlesAndIsocrystals Layer 1; ArithmeticGaloisDuality §R02.3.2;
TannakianCategories §3.1.

**Checks.**
- `F = 𝔽_q(t)`, `a = (t/(t − 1))^{1/2}`: `deg_0(a) = ½`, `deg_1(a) = −½`, all others `0`. The simple
  object has rank two, with basis `e₁, e₂` and `φ(e₁) = e₂`, `φ(e₂) = t/(t − 1)·e₁`. Its
  endomorphism algebra is the quaternion algebra ramified at `t = 0` and `t = 1`.
- (residue degree) Let `P ∈ 𝔽_q[t]` be monic irreducible of degree two, and `a = (P/t²)^{1/2}`. Then
  `deg_P(a) = 2·½ = 1` and `deg_0(a) = −1`, so the simple object has rank one, although
  `ord_P(a) = ½`. Over `𝔽_{q²}`, `P = ℓℓ'`, and the object is `φ(e) = (ℓ/t)·e`.

### 8.3 Isoshtukas and `Isoc_F`

Prove that for a global function field `F` the category `Isoc_F` is tensor equivalent to the
category of `φ`-spaces, such that the weight `λ` corresponds to the type `a` with `deg_w(a) = λ_w`
(Iakovenko 2022, Theorem 12.1, p. 34). Prove that for a smooth linear algebraic group `G` over `F`
the set `B(F,G)` is in bijection with the isomorphism classes of exact `F`-linear tensor functors
from `Rep(G)` to `φ`-spaces, the isoshtukas with `G`-structure (Theorem 12.2, p. 37).

Route: both categories have the band `D_F` (§8.2). By §6.4 the class in `H²(F, D_F)` is determined
by its restrictions to the places `u`. The group `H²(F_u, D_F)` is `Hom(X*(D_F)^{Γ_u}, Br(F_u))`,
and the class of a Tannakian category sends a fixed character to the class that its simple object
defines (Proposition 12.1, p. 36, and (12.17), p. 36). For both categories the simple object of
weight `λ` has the slope of `λ` at `u` (§5.1 and §8.2), so the restrictions agree. Use one sign
convention for both categories, as in §6.2: `End(S_λ)` has the class `−λ`, and the local class of
the gerbe has the invariant `+λ`.
*Needs:* §§6.2–6.4; §§8.1–8.2; TannakianCategories §§3.2–3.3; ClassFieldTheory §C.4.

**Checks.**
- The unit object is `(F ⊗ 𝔽̄_q, id ⊗ Frob_q)`, of type `a = 1` and weight `0`, with `End = F`.
- For `G = 𝔾_m` and `F = 𝔽_q(t)`, both sides are `ℤ[V_F]_0`: the second Check of §8.1 corresponds to
  `φ(e) = t/(t − 1)·e`.
- The rank and the invariants of §8.2 are those of §5.4 with `λ_w = deg_w(a)`.

## Scope and ownership

This roadmap owns Galois gerbs for finite `K/F` with band of multiplicative type: their construction
from factor sets, morphisms, change of band and field, and the `H¹`-classification of isomorphisms;
their representations, algebraic 1-cocycles and tensor structure; Tate's global class `α₃(K/F)` with
its restriction and inflation; Kottwitz's canonical gerbs `E(K/F)`, the inflation functors, `Isoc_F`
and `B(F,G)` as colimits; the comparison with isocrystals at a nonarchimedean place; the
representations of the real gerb; and, for a number field, localization, the product formula,
rank-one objects, `B(F,T)` and the endomorphism algebras of simple objects.

It also owns the limit gerb `E_F` with its canonical class, tensor functors `Rep(G) → Isoc_F`, the
local-global principle for `H²(F, D_F)`, the fibre functors of `Isoc_F`, and the torus of Weil
numbers with its gerb; Kaletha's global group `P`, its canonical class and gerb, the sets
`H¹(P → E^{rig}, Z → G)` with localization, duality and the realization of inner forms, the
comparison of rigid gerbs with Kottwitz's gerbs at the local and global level, and compatible Tate
cocycles; and, over a global function field, the analogues of Layers 1–6 and the comparison of
`Isoc_F` with Drinfeld's `φ`-spaces.

It does not own Galois gerbs with nonabelian linear algebraic kernel and the general theory of
pro-gerbs (SchemeAndStackFoundations §1.25); the classification of group extensions by factor sets
(Tau Ceti); the fundamental classes of class formations and the Tate–Nakayama isomorphisms for `K^×`
and the idele classes (ClassFieldTheory, EndoscopicTransferAndUnitaryTraceComparison §1.2, and
ArithmeticGaloisDuality §R02.3.2 for function fields); isocrystals and `B(G)` at a nonarchimedean
place (VectorBundlesAndIsocrystals, BunGAndNewtonStrata); the set `B(F,G)` for `F = ℝ, ℂ`
(LanglandsParametersAndPacketsDictionary §1.4) and the Weil group of `ℝ` (Tau Ceti); Kaletha's local
group `u`, its canonical class, local rigid inner twists and their duality
(LanglandsParametersAndPacketsDictionary §§1.6–1.8); the Kottwitz map and basic elements for
reductive groups (EndoscopicTransferAndUnitaryTraceComparison §1.11); or Tannakian duality for
gerbes (TannakianCategories §§3.2–3.3).

Outside the roadmap are transfer factors, `L`-packets and multiplicity formulas, and the category of
motives over a finite field. The statement that the gerb of §6.6 is that of motives over `𝔽̄_p`
assumes the Tate conjecture (Iakovenko 2022, Theorem 14.1 and Corollary 14.1, pp. 44–45) and is not
a target.

## Exact supplier contracts

### From SchemeAndStackFoundations

§1.24 `galois_descent_affine`, semilinear actions and linear algebraic groups; §1.25 `GaloisGerb`,
its morphisms and conjugacy.

### From ClassFieldTheory

§C.3 fundamental classes, their restriction and the scaled inflation formula; §C.4 Tate's theorem
and its Tate–Nakayama generalization; Layer 6 the local class formation; Layer 10, §10.1
Mathematical interface: the Brauer sequence `0 → Br(K) → ⊕_v Br(K_v) → ℚ/ℤ → 0` and the sum of local
invariants; Layer 11 the global class formation. Layers 10 and 11 are for number fields.

### From EndoscopicTransferAndUnitaryTraceComparison

§1.2 local and global Tate–Nakayama isomorphisms for tori and for complexes of tori; §1.9 Kneser's
theorem, the Hasse principle and the reduction of classes to a maximal torus.

### From LanglandsParametersAndPacketsDictionary

§1.3 extended pure inner twists at a nonarchimedean place; §1.4 the set `B(F,G)` for `F = ℝ, ℂ`;
§1.6 the group `u` and its class `ξ`; §1.7 the sets `H¹(u → W, Z → G)` and rigid inner twists; §1.8
their duality and the quotient `H¹_sc`.

### From TannakianCategories

§1.3 torsors as exact tensor functors; §3.1 Tannakian categories; §§3.2–3.3 the gerbe of fibre
functors, representations of gerbes, and the classification by `H²_fpqc(k, A)` for a commutative
band `A`.

### From VectorBundlesAndIsocrystals

Layer 1: finite isocrystals over `Ĕ`, the Dieudonné–Manin classification, the tensor and dual
calculus, the division endomorphisms of a simple isocrystal, the slope-labelled cyclic algebra and
the arithmetic Brauer invariant `inv_E[D_λ] = λ`, with `D_λ ≅ End_Φ(D(−d,h))` for `λ = d/h`.

### From BunGAndNewtonStrata

§0.6 the Kottwitz set `B(G)` of a nonarchimedean local field; §1.9 decent representatives; §1.12
existence of decent representatives; §1.18 basic classes.

### From ReductiveGroups, ReductiveGroupsPartII and ReductiveGroupsPartIII

ReductiveGroups §9D.1 groups of multiplicative type. ReductiveGroupsPartII §RG2.1.1 Steinberg's
theorem `H¹(L, H) = 1` for connected reductive `H` over `L = Ĕ`. ReductiveGroupsPartIII §2.0 the
image of `H¹(F,T)` in the sum of the local groups, for the comparison in §7.5.

### From ArithmeticGaloisDuality

§R02.1.2 continuous cochains into inverse limits; §R02.1.5 continuous extensions and unbalanced
products; §R02.3.2 the class formation and the Brauer sequence of a global function field, and its
constant field extensions; §R02.3.3 `S`-ideles and the `S`-class formation; §R02.4.2 local terms;
§R02.4.3 Poitou–Tate duality for finite modules; §R02.4.7 cyclic extensions with prescribed local
degrees, for number fields.

### From ArithmeticGaloisRepresentations, ProfiniteCohomology and CurvesOverFiniteFields

ArithmeticGaloisRepresentations §5.9 Chebotarev's theorem for a finite quotient. ProfiniteCohomology
Layer 7 Shapiro's lemma. CurvesOverFiniteFields §1.1 Weil numbers of weight one.

### From Tau Ceti

`GroupExtension.InducesAction`, `TauCeti.FactorSet`, `TauCeti.FactorSet.groupExtension`,
`TauCeti.FactorSet.cohomologyClass_eq_iff`, `TauCeti.FactorSet.nonempty_groupExtensionEquiv`,
`TauCeti.GroupExtension.exists_factorSet`, `TauCeti.GroupExtension.isMulCoboundary₂_div`,
`TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`,
`TauCeti.ClassFieldTheory.WeilGroupReal` with the lemmas named in §4.2, `TauCeti.CrossedProduct`,
`TauCeti.BrauerGroup.crossedProductClass`, `TauCeti.ModuleTower.lim`, `TauCeti.ModuleTower.limOne`,
`TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`.

### From Mathlib

`GroupExtension`, `GroupExtension.Equiv`, `groupCohomology.IsMulCocycle₁`,
`groupCohomology.IsMulCocycle₂`, `AddMonoidAlgebra`, `DirectSum.IsInternal`, `Quaternion`,
`NumberField.InfinitePlace`, `Rat.infinitePlace`, `IsDedekindDomain.HeightOneSpectrum`.

## References

Each source is cited by section or number and page of the version named here.

- V. G. Drinfeld, *The proof of Petersson's conjecture for GL(2) over a global field of
  characteristic p*, Funct. Anal. Appl. 22 (1988), no. 1, 28–43. Cited through Iakovenko 2022,
  §11.1, pp. 31–32.
- S. Iakovenko, *Representations of the Kottwitz gerbes*, arXiv:2205.06510 (2022),
  [arXiv:2205.06510](https://arxiv.org/abs/2205.06510).
- T. Kaletha, *Rigid inner forms of real and p-adic groups*, Ann. of Math. 184 (2016), 559–632,
  [arXiv:1304.3292](https://arxiv.org/abs/1304.3292). Cited through
  LanglandsParametersAndPacketsDictionary §§1.6–1.8.
- (Kaletha 2018a) T. Kaletha, *Global rigid inner forms and multiplicities of discrete automorphic
  representations*, Invent. Math. 213 (2018), 271–369,
  [arXiv:1501.01667v4](https://arxiv.org/abs/1501.01667v4). Pages of the arXiv version.
- (Kaletha 2018b) T. Kaletha, *Rigid inner forms vs isocrystals*, J. Eur. Math. Soc. 20 (2018),
  61–101, [arXiv:1502.00650v2](https://arxiv.org/abs/1502.00650v2). Pages of the arXiv version.
- T. Kaletha and O. Taïbi, *Global rigid inner forms vs isocrystals*, arXiv:1812.11373v1 (2018),
  [arXiv:1812.11373](https://arxiv.org/abs/1812.11373).
- R. E. Kottwitz, *B(G) for all local and global fields*, arXiv:1401.5728v1 (2014),
  [arXiv:1401.5728](https://arxiv.org/abs/1401.5728).
- R. E. Kottwitz and D. Shelstad, *Foundations of twisted endoscopy*, Astérisque 255 (1999). Cited
  through Kaletha 2018a, §3.5, pp. 37–41.
- R. P. Langlands and M. Rapoport, *Shimuravarietäten und Gerben*, J. reine angew. Math. 378 (1987),
  113–220. Cited through Kottwitz 2014, §2.1, p. 7.
- J. S. Milne, *Gerbes and abelian motives*, arXiv:math/0301304 (2003),
  [arXiv:math/0301304](https://arxiv.org/abs/math/0301304). Cited through Iakovenko 2022, §14.1, p.
  42.
- P. Scholze, *p-adic geometry*, Proc. Int. Congress of Mathematicians 2018, Rio de Janeiro, vol. 1,
  899–933, [arXiv:1712.03708](https://arxiv.org/abs/1712.03708).
- O. Taïbi, *Akizuki–Witt maps and Kaletha's global rigid inner forms*, Algebra & Number Theory 12
  (2018), no. 4, 833–884, [doi:10.2140/ant.2018.12.833](https://doi.org/10.2140/ant.2018.12.833).
- J. Tate, *The cohomology groups of tori in finite Galois extensions of number fields*, Nagoya
  Math. J. 27 (1966), 709–719. Cited through Kottwitz 2014, §6.2, p. 26.
