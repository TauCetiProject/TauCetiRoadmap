# Roadmap: Kottwitz gerbs and global isocrystals

**Summary.** Let `F` be a local or global field of characteristic zero and `K/F` a finite Galois
extension. A Galois gerb for `K/F` with commutative band is a group extension
`1 → D(K) → E → Gal(K/F) → 1`, where `D` is a group of multiplicative type over `F` whose character
group `X` is a `Gal(K/F)`-module. Kottwitz attaches to `K/F` the module `X(K) = ℤ` when `F` is local
and `X(K) = ℤ[V_K]_0`, the degree-zero divisors on the places of `K`, when `F` is global, and a
canonical gerb `E(K/F)` whose class is the fundamental class, resp. Tate's class `α₃(K/F)`. This
roadmap builds the theory of such gerbs from factor sets, their representations
(finite-dimensional `K`-spaces with a semilinear action, graded by the characters of the band), and
the category `Isoc_F`, the colimit over `K` of the representation categories of `E(K/F)`.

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

The roadmap builds on SchemeAndStackFoundations (Galois descent and Galois gerbs with a linear
algebraic kernel), on ClassFieldTheory and EndoscopicTransferAndUnitaryTraceComparison (fundamental
classes and Tate–Nakayama isomorphisms), and on VectorBundlesAndIsocrystals and
BunGAndNewtonStrata (isocrystals and `B(G)` at a nonarchimedean place). It supplies Tate's global
class and the real and the global places.

Layer 1 constructs the gerbs and classifies their isomorphisms, and Layer 2 treats their
representations and algebraic cocycles. Layer 3 constructs the canonical gerbs, `Isoc_F` and
`B(F,G)`. Layer 4 identifies `Isoc_F` at the local places, and Layer 5 treats localization, the
product formula and the simple objects over a number field.

## Conventions

A local field is a finite extension of `ℚ_p`, or `ℝ`, or `ℂ`; a global field is a number field.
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

A Galois gerb for `K/F` bound by `D_X` is a group extension `1 → D_X(K) → E → Gal(K/F) → 1` whose
conjugation action on `D_X(K)` is the Galois action (Kottwitz 2014, §2.2, (2.1), p. 7;
`IsGaloisGerb` in `Suggested.lean`). For a normalized factor set `α : Gal(K/F)² → D_X(K)` define
the gerb `E_α` as the Tau Ceti extension of the factor set (`gerbOfFactorSet`). Prove that every
gerb is isomorphic to some `E_α`, by a set-theoretic section, and that its class in
`H²(Gal(K/F), D_X(K))` is the class of `α`. For `X` finitely generated, prove that a gerb bound by
`D_X` is a `GaloisGerb` of SchemeAndStackFoundations §1.25 with linear algebraic kernel
`D_X ⊗_F K` and discrete kernel `D_X(K)`.
*Needs:* §1.1; SchemeAndStackFoundations §1.25; Tau Ceti `TauCeti.FactorSet`,
`TauCeti.FactorSet.groupExtension`; Mathlib `GroupExtension`, `groupCohomology.IsMulCocycle₂`.

### 1.3 Morphisms, change of band and isomorphism classes

A morphism of gerbs over `K/F` is a pair of a module map `f : X₂ → X₁` and a group homomorphism
`E₁ → E₂` over `Gal(K/F)` that restricts to `f^*` on the bands (Kottwitz 2014, §2.8, p. 9). Prove:

- (change of band) for `f` and a gerb `E₁` bound by `D_{X₁}` there is a gerb `f_* E₁` whose class
  is the image of `[E₁]` under `f^*`, and a morphism `E₁ → f_*E₁`, unique up to unique isomorphism;
- (isomorphism) gerbs `E, E'` bound by `D_X` are isomorphic over `D_X(K)` and `Gal(K/F)` if and only
  if their classes agree (Kottwitz 2014, §2.9, p. 10); for factor sets, iff `α/β` is a coboundary
  (`nonempty_equiv_gerbOfFactorSet_iff`);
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

*Needs:* §1.2; Mathlib `GroupExtension.Equiv`, `groupCohomology.IsMulCocycle₁`.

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
local, and the restriction of `v ↦ Σ_{w|v} [L_w:K_v] w` for `F` global (Kottwitz 2014, §8.3,
p. 37; §10.3, p. 47). Prove `p^*(α(L/F)) = inf(α(K/F))` in `H²(Gal(L/F), Hom(X(K), L^×))`: for `F`
local this is `inf(α(K/F)) = [L:K]·α(L/F)` (ClassFieldTheory §C.3), and for `F` global it is the
case `i = 3` of `p_i(α_i(L/F)) = inf(α_i(K/F))`, which follows from the cases `i = 1, 2`
(Kottwitz 2014, §8.4, (8.17), pp. 38–39). Prove that there is a morphism
`E(L/F) → E(K/F)^{L/F}` over `p`, unique up to conjugation by `Hom(X(K), L^×)` (Kottwitz 2014,
§8.1, (8.6), p. 35, for `F` local; Lemma 8.3, p. 38, for `F` global). Define the inflation functor `Inf_{L/K} : Rep(E(K/F)) → Rep(E(L/F))` as
`V ↦ L ⊗_K V` (§2.2) followed by the pullback along this morphism, and in the same way the
inflation map `H¹_alg(E(K/F), G(K)) → H¹_alg(E(L/F), G(L))` for a linear algebraic group `G` over
`F` (Kottwitz 2014, §8.1, p. 35; §8.7, pp. 42–43). Prove that `Inf_{L/K}` is an exact fully
faithful tensor functor, that another choice of the morphism gives an isomorphic tensor functor
and the same inflation map, and that `Inf_{M/L} ∘ Inf_{L/K} ≅ Inf_{M/K}` as tensor functors. This
isomorphism is not unique, since `D_{X(K)}(F)` acts on the identity functor of `Rep(E(K/F))`.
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
Lemma 8.4, p. 41). Hence `B(F,T) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}`.
*Needs:* §§3.1–3.2; ClassFieldTheory §10.1; EndoscopicTransferAndUnitaryTraceComparison §1.2.

**Checks.**
- For `T = 𝔾_m` and `F` local, `B(F,𝔾_m) ≅ ℤ` and `H¹(F,𝔾_m) = 0` (Hilbert 90).
- For `F = ℂ`, `Isoc_ℂ` is the category of `ℤ`-graded `ℂ`-spaces and `B(ℂ,G)` is the set of
  conjugacy classes of cocharacters (Kottwitz 2014, §13.4, p. 66).

## Layer 4: local places

### 4.1 Nonarchimedean places

For `F` nonarchimedean, construct an exact tensor equivalence between `Isoc_F` and the category of
`F`-isocrystals of VectorBundlesAndIsocrystals Layer 1 that sends the weight `λ ∈ ℚ = X*(D_F)` to
the slope `λ`, and the objects of `Rep(E(K/F))` to the isocrystals with slopes in `[K:F]^{-1}ℤ`
(Kottwitz 2014, §1.2, p. 3, for `F = ℚ_p`). The invariant convention of ClassFieldTheory §C.3 fixes the sign.
Prove that it identifies `B(F,GL_n)` with the Kottwitz set of `GL_n` of BunGAndNewtonStrata §0.6,
and construct for connected reductive `G` the bijection of `B(F,G)` with the Kottwitz set of `G`
(Kottwitz 2014, §13.3, p. 65). Route: for `K` unramified an algebraic cocycle of `E(K/F)` is a
decent representative, and every class of the Kottwitz set has one (BunGAndNewtonStrata §1.12).
For general `K`, the gerb restricted to inertia splits, because the completed maximal unramified
extension of `F` has trivial Brauer group; Steinberg's theorem then makes the cocycle trivial on
inertia.
*Needs:* §3.3; ClassFieldTheory §C.3; VectorBundlesAndIsocrystals Layer 1, Finite isocrystals over
the completed maximal unramified coefficient field, Dieudonné–Manin classification of finite
isocrystals, Tensor and dual calculus for isocrystals, Division endomorphisms of a simple
isocrystal; BunGAndNewtonStrata §§0.6, 1.9 and 1.12; ReductiveGroupsPartII §RG2.1.1.

**Checks.**
- (sign) The simple isocrystal `D(s,r)` of slope `s/r` has endomorphism invariant `−s/r`:
  `End(D(−1,3))` has invariant `1/3` and `End(D(1,3))` has invariant `2/3`
  (VectorBundlesAndIsocrystals Layer 1, Slope-labelled cyclic algebra). A functor normalized with
  geometric Frobenius would exchange the two.
  Tau Ceti pull request #65909 (open) proves this invariant for the coefficient field `K_r`, the
  unramified extension of degree `r`; the case of the completed maximal unramified extension is open.

### 4.2 The real place

For `K = ℂ`, `F = ℝ`, prove that `E(ℂ/ℝ)` is the Weil group `W_ℝ = ℂ^× ∪ jℂ^×` with `j² = −1` and
`jzj⁻¹ = z̄` (the class `α(ℂ/ℝ)` is the nontrivial element of `H²(Gal(ℂ/ℝ), ℂ^×)`). A
representation of weight `n ∈ ℤ` (slope `n/2 ∈ ½ℤ = X*(D_ℝ)`) is a `ℂ`-space `V` with a
semilinear `j`, `j² = (−1)^n`. Prove: for `n` even, `V ↦ V^{j}` is an equivalence with real
vector spaces; for `n` odd, `V` is a left module over the Hamilton quaternions `ℍ` and this is an
equivalence with `ℍ`-modules. Hence `Isoc_ℝ` is semisimple, its simple objects are `S_n`, of rank
one with `End = ℝ` for `n` even and of rank two (`V = ℍ`) with `End = ℍ^{op} ≅ ℍ` for `n` odd, and
the class of `End(S_n)` in `Br(ℝ) = ½ℤ/ℤ` is the image of `−n/2`.
*Needs:* §3.3; Mathlib `Quaternion`, `starRingEnd`.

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
*Needs:* §3.3; §4.1; §4.2.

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
is the degree of `End(S_λ)`, and that `d` is the order of its class. Route: for `λ ∈ X(K)`,
`V ↦ V_λ` is an equivalence from the representations of `E(K/F)` with weights in the orbit of `λ`
to the modules over the crossed product algebra of `K/F_λ` with factor set `λ(α(K/F))`. Its class
is `λ_*α₃(K/F_λ)` (Lemma 6.4 of §3.1), with local invariants `λ_w` by §5.1 (Kottwitz 2014,
(7.6), p. 32); `End(S_λ)` is the opposite of its division algebra, and a cyclic extension of `F_λ`
with prescribed local degrees splits it.
*Needs:* §3.1; §5.1; §5.3; ClassFieldTheory §10.1; ArithmeticGaloisDuality §R02.4.7;
VectorBundlesAndIsocrystals Layer 1, Arithmetic Brauer invariant and slope normalization; Tau Ceti
`TauCeti.CrossedProduct`, `TauCeti.BrauerGroup.crossedProductClass`.

**Checks.**
- `λ = 0`: `S_0 = 𝟙`, `End = F`.
- Hamilton quaternions (`exists_hamiltonWeight`): `F = ℚ`, `λ = ½[2] − ½[∞]`. No rank-one object has
  this weight; `S_λ` has rank two and `End(S_λ)` is the quaternion algebra `(−1,−1)_ℚ`, ramified
  exactly at `{2, ∞}`. Its localization at `∞` is `S_{−1}` of §4.2, and at `2` the isocrystal of
  slope `1/2`.
- `2λ = [2] − [∞]` has a rank-one object, with integral slopes `1` and `−1`.
- (sign) `F = ℚ`, `λ = ⅓[p] − ⅓[ℓ]` for primes `p ≠ ℓ`: `End(S_λ)` has degree three with
  `inv_p = 2/3` and `inv_ℓ = 1/3`; the weight `−λ` gives the opposite algebra.
- (orbit) For `F = ℚ` and `K = ℚ(i)`, a weight `[w] − [w']` on the two places above `5` is not
  `Gal`-fixed over `ℚ`; its orbit has two elements, so the object over `ℚ` has rank two although
  the slopes are integers.

## Scope and ownership

This roadmap owns Galois gerbs for finite `K/F` with band of multiplicative type: their
construction from factor sets, morphisms, change of band and field, and the `H¹`-classification
of isomorphisms; their representations, algebraic 1-cocycles and tensor structure; Tate's global
class `α₃(K/F)` with its restriction and inflation; Kottwitz's canonical gerbs `E(K/F)`, the
inflation functors, `Isoc_F` and `B(F,G)` as colimits; the comparison with isocrystals at a
nonarchimedean place; the real place; and, for a number field, localization, the product formula,
rank-one objects, `B(F,T)` and the endomorphism algebras of simple objects.

It does not own Galois gerbs with nonabelian linear algebraic kernel and pro-gerbs
(SchemeAndStackFoundations §1.25); the fundamental classes of class formations and the
Tate–Nakayama isomorphisms for `K^×` and the idele classes (ClassFieldTheory,
EndoscopicTransferAndUnitaryTraceComparison §1.2); isocrystals and `B(G)` at a nonarchimedean
place (VectorBundlesAndIsocrystals, BunGAndNewtonStrata); the Kottwitz map and basic elements for
reductive groups (EndoscopicTransferAndUnitaryTraceComparison §1.11); or the description of
`Rep(E)` as the representations of an affine gerbe over `F` (TannakianCategories §3.3). `Isoc_F`
is the colimit of the finite stages; the limit group `lim_K E(K/F)` is not an object of this
roadmap.

## Exact supplier contracts

### From SchemeAndStackFoundations

§1.24 `galois_descent_affine`, semilinear actions and linear
algebraic groups; §1.25 `GaloisGerb`, its morphisms and conjugacy.

### From ClassFieldTheory

§C.3 fundamental classes, their restriction and the scaled inflation formula;
§C.4 Tate's theorem and its Tate–Nakayama generalization; Layer 6 the local class formation;
Layer 10, §10.1 Mathematical interface: the Brauer sequence
`0 → Br(K) → ⊕_v Br(K_v) → ℚ/ℤ → 0` and the sum of local invariants; Layer 11 the global class
formation.

### From EndoscopicTransferAndUnitaryTraceComparison

§1.2 local and global Tate–Nakayama isomorphisms
for tori.

### From VectorBundlesAndIsocrystals

Layer 1: finite isocrystals over `Ĕ`, the Dieudonné–Manin
classification, the tensor and dual calculus, the division endomorphisms of a simple
isocrystal, the slope-labelled cyclic algebra and the arithmetic Brauer invariant
`inv_E[D_λ] = λ`, with `D_λ ≅ End_Φ(D(−d,h))` for `λ = d/h`.

### From BunGAndNewtonStrata

§0.6 the Kottwitz set `B(G)` of a nonarchimedean local field; §1.9 decent
representatives; §1.12 existence of decent representatives.

### From ReductiveGroupsPartII

§RG2.1.1 Steinberg's theorem `H¹(L, H) = 1` for connected reductive `H`
over `L = Ĕ`.

### From ArithmeticGaloisDuality

§R02.4.7 cyclic extensions with prescribed local degrees.

### From Tau Ceti

`TauCeti.FactorSet`, `TauCeti.FactorSet.groupExtension`, `TauCeti.CrossedProduct`,
`TauCeti.BrauerGroup.crossedProductClass`.

### From Mathlib

`GroupExtension`, `GroupExtension.Equiv`, `groupCohomology.IsMulCocycle₁`,
`groupCohomology.IsMulCocycle₂`, `AddMonoidAlgebra`, `DirectSum.IsInternal`, `Quaternion`,
`NumberField.InfinitePlace`, `Rat.infinitePlace`, `IsDedekindDomain.HeightOneSpectrum`.

## References

- R. E. Kottwitz, *B(G) for all local and global fields*, arXiv:1401.5728v1 (2014),
  [arXiv:1401.5728](https://arxiv.org/abs/1401.5728). Cited by section and page.
- R. P. Langlands and M. Rapoport, *Shimuravarietäten und Gerben*, J. reine angew. Math. 378
  (1987), 113–220. Cited through Kottwitz 2014, §1.2, p. 3.
- J. Tate, *The cohomology groups of tori in finite Galois extensions of number fields*, Nagoya
  Math. J. 27 (1966), 709–719. Cited through Kottwitz 2014, §6.2, p. 26.
