# Roadmap: Kottwitz gerbs and global isocrystals

**Summary.** Let `F` be a local or global field of characteristic zero and `K/F` a finite Galois
extension. A Galois gerb for `K/F` with commutative band is a group extension
`1 → D(K) → E → Gal(K/F) → 1`, where `D` is a group of multiplicative type over `F` whose character
group `X` is a `Gal(K/F)`-module. Kottwitz attaches to `K/F` the module `X(K) = ℤ` when `F` is local
and `X(K) = ℤ[V_K]_0`, the degree-zero divisors on the places of `K`, when `F` is global, and a
canonical gerb `E(K/F)` whose class is Tate's class. This roadmap builds the theory of such gerbs
from factor sets, their representations (finite-dimensional `K`-spaces with a semilinear action
graded by the characters of the band), and the category `Isoc_F`, the colimit over `K` of the
representation categories of `E(K/F)`.

The headline theorems are the following. Over `ℝ` the gerb is the Weil group
`W_ℝ = ℂ^× ∪ jℂ^×`, `j² = −1`; a representation of weight `n` is a real structure when `n` is even
and a quaternionic structure when `n` is odd, so the simple object of slope `1/2` has rank two and
endomorphism algebra the Hamilton quaternions. Over a number field `F` every object of `Isoc_F`
localizes at each place `u` to an object of `Isoc_{F_u}`; the slopes of a weight `λ ∈ Br~(K)` at the places of `K`
are nonzero at finitely many places and sum to zero, and so do the degrees `deg(loc_u M)`. The rank-one objects are classified by
`ℤ[V_F]_0`, and more generally `B(F,T) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}` for a torus `T` split by `K`.
The endomorphism algebra of the simple object with weight `λ` is a central division algebra over
the field of definition `F_λ` of `λ` whose local invariant at each place `w` is `−λ_w mod ℤ`.

The roadmap builds on SchemeAndStackFoundations §§1.24–1.25 (Galois descent and Galois gerbs with
a linear algebraic kernel), on ClassFieldTheory and EndoscopicTransferAndUnitaryTraceComparison
§1.2 (fundamental classes and Tate–Nakayama isomorphisms, which give Tate's classes), and on
VectorBundlesAndIsocrystals Layer 1 and BunGAndNewtonStrata §0.6 (isocrystals and `B(G)` at a
nonarchimedean place). It supplies the real and the global places, which no other roadmap treats.

Layer 1 builds gerbs with commutative band from factor sets, with morphisms, change of band and
the classification of isomorphisms by `H¹`. Layer 2 builds their representations and the tensor
structure. Layer 3 makes Kottwitz's canonical gerbs from Tate's classes, the inflation functors
and `Isoc_F`. Layer 4 identifies `Isoc_F` at a nonarchimedean place with isocrystals and computes
it at the real place. Layer 5 treats a number field: localization, the product formula, tori and
the endomorphism algebras of simple objects.

## Conventions

`F` has characteristic zero. `F̄` is a fixed algebraic closure, `Γ = Gal(F̄/F)`, and `K` runs
through the finite Galois extensions of `F` in `F̄`. For a `Gal(K/F)`-module `X` (any abelian group, not necessarily finitely
generated), `D_X` is the affine `F`-group of multiplicative type with character group `X`
(pro-algebraic when `X` is not finitely generated), and `D_X(K) = Hom(X, K^×)` with `(σd)(x) = σ(d(σ⁻¹x))`. `V_K` is the set of places of `K`. A weight
of a representation is an element of `X`. Slopes are normalized in Layer 4: at a nonarchimedean
place the weight `λ ∈ ℚ` of an object is the slope of the corresponding isocrystal of
VectorBundlesAndIsocrystals, with arithmetic Frobenius. Cocycles are continuous for the Krull
topology; for finite `K/F` this is no condition.

## Layer 1: gerbs with commutative band

### 1.1 Bands of multiplicative type

For a `Gal(K/F)`-module `X`, any abelian group, define `D_X(K) = Hom(X, K^×)` with the
action of the Conventions, and for a homomorphism `f : X₂ → X₁` of modules the map
`f^* : D_{X₁}(K) → D_{X₂}(K)`. Prove that `D_X(K)` is the group of `K`-points of the `F`-group of
multiplicative type with coordinate ring `K[X]^{Gal(K/F)}` (Kottwitz 2014, §2.2, p. 7), by Galois
descent of the group algebra `K[X]`, and that it is the limit of the algebraic groups `D_Y` over the
finitely generated submodules `Y ⊆ X` stable under `Gal(K/F)`.
*Needs:* SchemeAndStackFoundations §1.24; Mathlib `AddMonoidHom`, `MonoidAlgebra`.

### 1.2 Gerbs from factor sets

A Galois gerb for `K/F` bound by `D_X` is a group extension `1 → D_X(K) → E → Gal(K/F) → 1` whose
conjugation action on `D_X(K)` is the Galois action (Kottwitz 2014, §2.2, (2.1), pp. 7–8). For a
normalized factor set `α : Gal(K/F)² → D_X(K)` define the gerb `E_α` as the Tau Ceti extension of
the factor set (`gerbOfFactorSet` in `Suggested.lean`). Prove that every gerb is isomorphic to
some `E_α`, by a set-theoretic section, and that its class in `H²(Gal(K/F), D_X(K))` is the class of
`α`. For `X` finitely generated, prove that a gerb bound by `D_X` is a `GaloisGerb` of SchemeAndStackFoundations §1.25 with
linear algebraic kernel `D_X ⊗_F K` and discrete kernel `D_X(K)`.
*Needs:* §1.1; SchemeAndStackFoundations §1.25; Tau Ceti `TauCeti.FactorSet`,
`TauCeti.FactorSet.groupExtension`; Mathlib `GroupExtension`, `groupCohomology.IsMulCocycle₂`.

### 1.3 Morphisms, change of band and isomorphism classes

A morphism of gerbs over `K/F` is a pair of a module map `f : X₂ → X₁` and a group homomorphism
`E₁ → E₂` over `Gal(K/F)` that restricts to `f^*` on the bands (Kottwitz 2014, §2.8, p. 9). Prove:

- (change of band) for `f` and a gerb `E₁` bound by `D_{X₁}` there is a gerb `f_* E₁` with class
  `f^*_*[E₁]` and a morphism `E₁ → f_*E₁`, unique up to unique isomorphism;
- (isomorphism) gerbs `E, E'` bound by `D_X` are isomorphic over `D_X(K)` and `Gal(K/F)` if and only
  if their classes agree (Kottwitz 2014, §2.9, p. 10); for factor sets, iff `α/β` is a coboundary
  (`nonempty_equiv_gerbOfFactorSet_iff`);
- (automorphisms) the automorphisms of `E` over the band and `Gal(K/F)` are the 1-cocycles
  `Z¹(Gal(K/F), D_X(K))` (`nonempty_equiv_self_equiv_cocycles`); the inner ones, by elements of
  `D_X(K)`, are the coboundaries; so the set of isomorphisms `E → E'` up to conjugation by `D_X(K)`
  is empty or a torsor under `H¹(Gal(K/F), D_X(K))`;
- (change of field) for `K ⊆ L` finite Galois over `F`, the pullback to `Gal(L/F)` followed by the
  pushout along `D_X(K) → D_X(L)` is a gerb `E^L` for `L/F`. With `E' = E ×_{Gal(K/F)} Gal(L/F)`,
  which maps onto `E`, prove that `E' → E^L` is injective, `E^L = D_X(L)·E'` and
  `D_X(L) ∩ E' = D_X(K)`
  (Kottwitz 2014, §2.10, p. 10).

*Needs:* §1.2; Mathlib `GroupExtension.Equiv`, `groupCohomology.IsMulCocycle₁`.

**Checks.**
- For `X = 0` the only gerb is `Gal(K/F)` itself.
- For `K = F` a gerb is the group `D_X(F)` and every automorphism is the identity.
- For `F = ℝ`, `K = ℂ`, `X = ℤ` with trivial action, `H²(Gal(ℂ/ℝ), ℂ^×) = ℝ^×/ℝ_{>0}` has two
  elements: the split gerb `ℂ^× ⋊ Gal(ℂ/ℝ)` and the Weil group `W_ℝ` of §4.2, which are not
  isomorphic, since `j² = −1` is not a norm `z·z̄`.

## Layer 2: representations

### 2.1 Representations of a gerb

A representation of a gerb `E` bound by `D_X` is a finite-dimensional `K`-space `V` with a
homomorphism `E → Aut_{add}(V)` such that `e` acts `σ`-semilinearly for `e` over `σ`, and a grading
`V = ⊕_{x∈X} V_x` on which `d ∈ D_X(K)` acts on `V_x` by `d(x)` (`GerbRep`). Morphisms are
`K`-linear `E`-equivariant maps. Prove that `e` over `σ` maps `V_x` onto `V_{σx}`, so the multiset
of weights is `Gal(K/F)`-stable, and that `Rep(E)` is an abelian `F`-linear category with
finite-dimensional morphism spaces. Prove that the isomorphism classes of representations of rank
`n` correspond to Kottwitz's set `H¹_alg(E, GL_n(K))` of algebraic 1-cocycles, with the grading as
the first component (Kottwitz 2014, §§2.3–2.4, p. 8), and that the automorphism group of the
representation of a cocycle `b` is `J_b(F)` (Kottwitz 2014, §2.6, p. 9).
*Needs:* §1.3; Mathlib `DirectSum.IsInternal`, `Module.Finite`.

### 2.2 Tensor structure

Define the tensor product (`V_x ⊗ W_y` in weight `x + y`, diagonal action), the dual (weight
`−x`) and the unit (`K` in weight `0`, with the Galois action through `E → Gal(K/F)`). Prove that
`Rep(E)` is a rigid symmetric monoidal abelian `F`-linear category with `End(𝟙) = F`, and that the
forgetful functor to `K`-spaces is exact, faithful and tensor. Prove that a morphism of gerbs
(§1.3) induces an exact tensor functor in the other direction, and that conjugate morphisms
induce isomorphic functors.
*Needs:* §2.1; SchemeAndStackFoundations §1.24.

**Checks.**
- For `X = 0`, `E = Gal(K/F)` and `Rep(E)` is equivalent to finite-dimensional `F`-spaces by
  Galois descent.
- For `K = F` a representation is an `X`-graded `F`-space.
- The weight multiset of `V ⊗ V^∨` contains `0` with multiplicity at least `dim V`.

## Layer 3: Kottwitz's canonical gerbs and the category `Isoc_F`

### 3.1 The canonical gerbs

Put `X(K) = ℤ` (trivial action) for `F` local, and `X(K) = ℤ[V_K]_0` for `F` a number field, with
`S` the set of all places of `F` (Kottwitz 2014, §1.2, p. 2; §10.1, p. 46). For `F` local let
`α(K/F) ∈ H²(Gal(K/F), K^×)` be the fundamental class (Kottwitz 2014, §5.1, p. 25). For `F` a
number field construct Tate's three triples `(X_i, A_i, α_i)`, `i = 1, 2, 3`: `X₃ = ℤ[V_K]_0`,
`X₂ = ℤ[V_K]`, `X₁ = ℤ`, `A₃ = K^×`, `A₂` the ideles, `A₁` the idele classes, `α₁` the global
fundamental class and `α₂` assembled from the local fundamental classes, and construct the class
`α₃(K/F) ∈ H²(Gal(K/F), Hom(ℤ[V_K]_0, K^×))` with Lemmas 6.2–6.3 of Kottwitz 2014 (§6.2,
pp. 26–28, after Tate 1966). Prove that the three triples are Tate–Nakayama triples (Kottwitz 2014,
§6.3). The construction of `α₃` is a target of this roadmap. Define `E(K/F)` as a gerb with class
`α(K/F)`, resp. `α₃(K/F)` (§1.2). Prove `H¹(G', Hom(X_i, A_i)) = 0` for every subgroup `G'` of
`Gal(K/F)` (Kottwitz 2014, Lemma 6.5, p. 28, by Lemma A.4, p. 84), so `E(K/F)` is unique up to
isomorphism unique up to conjugation (§1.3).
*Needs:* §1.3; ClassFieldTheory §C.3; ClassFieldTheory §C.4; ClassFieldTheory Layer 11;
EndoscopicTransferAndUnitaryTraceComparison §1.2.

### 3.2 Inflation

For `K ⊆ L`, let `p : X(K) → X(L)` be Kottwitz's map (the identity on `ℤ` multiplied by `[L:K]`
locally; `v ↦ Σ_{w|v} [L_w:K_v] w` globally) (Kottwitz 2014, §1.2, p. 3; §10.6, p. 48). Construct
the inflation functor `Inf_{L/K} : Rep(E(K/F)) → Rep(E(L/F))`: change of field (§1.3) followed by
change of band along `p`, using `p_i(α_i(L/F)) = inf(α_i(K/F))` in `H²(Gal(L/F), Hom(X_i(K), A_i(L)))`
(Kottwitz 2014, §8.4, Lemma 8.3 and (8.17), p. 38). For `F` local this is the inflation of fundamental classes
(ClassFieldTheory Layer 2). For `F` global, (8.17) for `i = 3` is a target of this section, proved
as in Kottwitz 2014, §8.4, from the cases `i = 1, 2`. Prove that it is
an exact fully faithful tensor functor, that on isomorphism classes of rank `n` it is Kottwitz's
inflation map on `H¹_alg(·, GL_n)` (Kottwitz 2014, §8.7, pp. 42–43), and that
`Inf_{M/L} ∘ Inf_{L/K} ≅ Inf_{M/K}` by a unique isomorphism compatible with the choices of §3.1.
*Needs:* §2.2; §3.1; ClassFieldTheory Layer 2.

### 3.3 The category `Isoc_F` and `B(F,G)`

Define `Isoc_F` as the colimit of the categories `Rep(E(K/F))` along the inflation functors, a
rigid symmetric monoidal abelian `F`-linear category. Its weights form
`X*(D_F) = colim_K X(K)` (Kottwitz 2014, §10.4, p. 47). Prove `X*(D_F) ≅ ℚ` for `F`
nonarchimedean, `½ℤ` for `F = ℝ`, `ℤ` for `F = ℂ` (Kottwitz 2014, §10.5, p. 47), and for `F` a
number field `X*(D_F)^{Gal(F̄/F)} ≅ Br~(F) := ker(⊕_u Br~(F_u) → ℚ)`, the sum map (Kottwitz 2014,
§10.6, pp. 47–48). Prove the exact sequence `0 → X(F) → Br~(F) → Br(F) → 0`. For a linear
algebraic group `G` over `F`, define `B(F,G) = colim_K H¹_alg(E(K/F), G(K))` (Kottwitz 2014,
§10.2, p. 46); for `G = GL_n` it is the set of isomorphism classes of rank-`n` objects of
`Isoc_F`. For a torus `T` split by `K`, prove `B(F,T) ≅ (X_*(T) ⊗ X(K))_{Gal(K/F)}`, extending the
Tate–Nakayama isomorphism `H¹(F,T) ≅ Ĥ⁻¹(Gal(K/F), X_*(T) ⊗ X(K))` (Kottwitz 2014, (1.2)–(1.3),
p. 2; §13.2 for `F` local).
*Needs:* §3.2; ClassFieldTheory §10.1; EndoscopicTransferAndUnitaryTraceComparison §1.2.

**Checks.**
- For `T = 𝔾_m` and `F` local, `B(F,𝔾_m) ≅ ℤ` and `H¹(F,𝔾_m) = 0` (Hilbert 90).
- For `F = ℂ`, `Isoc_ℂ` is the category of `ℤ`-graded `ℂ`-spaces and `B(ℂ,G)` is the set of
  conjugacy classes of cocharacters (Kottwitz 2014, §13.4, p. 66).

## Layer 4: local places

### 4.1 Nonarchimedean places

For `F` nonarchimedean, `E(K/F)` is a Weil group `W_{K/F}` (Kottwitz 2014, §5.1, p. 25). Construct
an exact tensor equivalence between `Isoc_F` and the category of `F`-isocrystals of
VectorBundlesAndIsocrystals Layer 1 that sends the weight `λ ∈ ℚ = X*(D_F)` to the slope `λ`, and
the objects of `Rep(E(K/F))` to the isocrystals with slopes in `[K:F]^{-1}ℤ`. Prove that it
identifies `B(F,G)` with the Kottwitz set of BunGAndNewtonStrata §0.6 for connected reductive `G`
(Kottwitz 2014, §13.3, p. 65). The invariant convention of ClassFieldTheory §C.3 fixes the sign.
*Needs:* §3.3; ClassFieldTheory §C.3; VectorBundlesAndIsocrystals Layer 1, Finite isocrystals over the completed maximal
unramified coefficient field; VectorBundlesAndIsocrystals Layer 1, Dieudonné–Manin classification
of finite isocrystals; BunGAndNewtonStrata §0.6.

**Checks.**
- (sign) The simple isocrystal `D(s,r)` of slope `s/r` has endomorphism invariant `−s/r`:
  `End(D(−1,3))` has invariant `1/3` and `End(D(1,3))` has invariant `2/3`
  (VectorBundlesAndIsocrystals Layer 1, Slope-labelled cyclic algebra). A functor normalized with
  geometric Frobenius would exchange the two.

### 4.2 The real place

For `K = ℂ`, `F = ℝ`, prove that `E(ℂ/ℝ)` is the Weil group `W_ℝ = ℂ^× ∪ jℂ^×` with `j² = −1` and
`jzj⁻¹ = z̄` (the class `α(ℂ/ℝ)` is the nontrivial element of `H²(Gal(ℂ/ℝ), ℂ^×)`). A
representation of weight `n ∈ ℤ` (slope `n/2 ∈ ½ℤ = X*(D_ℝ)`) is a `ℂ`-space `V` with a
semilinear `j`, `j² = (−1)^n`. Prove: for `n` even, `V ↦ V^{j}` is an equivalence with real
vector spaces; for `n` odd, `V` is a left module over the Hamilton quaternions `ℍ` and this is an
equivalence with `ℍ`-modules. Hence `Isoc_ℝ` is semisimple, its simple objects are `S_n`, of rank
one with `End = ℝ` for `n` even and of rank two (`V = ℍ`) with `End = ℍ^{op} ≅ ℍ` for `n` odd, and
the class of `End(S_n)` in `Br(ℝ) = ½ℤ/ℤ` is the image of `−n/2`.
*Needs:* §3.3; Mathlib `Quaternion`, `Complex.conj`.

**Checks.**
- No object of odd weight has rank one: `jv = cv` would give `c c̄ = −1`
  (`not_exists_mul_conj_eq_neg_one`).
- The `ℝ`-linear maps of `ℍ` commuting with left multiplication are right multiplications
  (`exists_eq_mul_right_of_commute`), so `End(S_1) ≅ ℍ`.
- `B(ℝ,𝔾_m) ≅ ℤ` (§3.3): the rank-one objects are the `S_n` with `n` even, `n/2 ∈ ℤ`.

## Layer 5: number fields

### 5.1 Localization

Let `F` be a number field and `u` a place. An `F`-embedding `F̄ → F̄_u` chooses a place `v | u` of
each `K`; the decomposition group gives a homomorphism from `E(K_v/F_u)` to the pushout of
`E(K/F)` along `D(K) → D(K_v)`, over the inclusion of the decomposition group, with module map
`ℤ[V_K]_0 → ℤ`, `Σ n_w w ↦ n_v` (Kottwitz 2014, §§7.1–7.5, pp. 31–35). Construct the localization
functor `loc_u : Isoc_F → Isoc_{F_u}`, an exact tensor functor, compatible with inflation, and
prove that another embedding gives an isomorphic functor (Kottwitz 2014, §10.9, p. 49). On
weights it is the projection `Br~(F) → Br~(F_u)` of §3.3.
*Needs:* §3.3; §4.1; §4.2.

### 5.2 The product formula

A weight `λ ∈ Br~(K)` is a finitely supported family of local slopes `λ_w`, `w ∈ V_K`, with
`λ_w ∈ ½ℤ` at real and `λ_w ∈ ℤ` at complex places, and `Σ_w λ_w = 0` (`GlobalWeight`); `λ_w` is
the slope relative to `K_w`. Under `Br~(F) → Br~(K)` (Kottwitz 2014, §10.6, p. 48) a weight `x`
over `F` goes to `λ_w = [K_w:F_u] x_u` for `w | u`, so the slope relative to `F_u` is
`λ_w/[K_w:F_u]`. Prove that
for every object `M` of `Isoc_F` the local slopes of `loc_u M` are zero for all but finitely many
`u` (Kottwitz 2014, Corollary 14.3, via §10.9, p. 49), and that `Σ_u deg(loc_u M) = 0`, where
`deg` is the sum of the slopes relative to `F_u` with multiplicity.
*Needs:* §5.1.

**Checks.**
- `F = ℚ`, `K = ℚ(i)`, `x = ½[3] − ½[∞]`: `3` is inert and `∞` is complex in `K`, both of local
  degree two, so the image in `Br~(K)` is `[w_3] − [w_∞]`. Both sums are zero: `½ − ½` over `ℚ`
  and `1 − 1` over `K`.

### 5.3 Rank one and tori

Prove that the rank-one objects of `Isoc_F` are classified by `B(F,𝔾_m) ≅ X(F) = ℤ[V_F]_0`: a
`Gal(F̄/F)`-fixed weight `λ` is the weight of a rank-one object if and only if all `λ_u` are
integers, that is, `λ` maps to `0` in `Br(F)` (§3.3). For a torus `T` split by `K`, prove that
`loc_u` on `B(F,T)` is the composite `(M ⊗ X₃)_G → (M ⊗ X₂)_G → (M ⊗ ℤ[V_u])_G → M_{G_v}`, with
`M = X_*(T)`, `G = Gal(K/F)`, `G_v = Gal(K_v/F_u)`, `V_u` the places of `K` over `u`, the second
map the projection to the summand `ℤ[V_u]`, and the last map
`Σ m_w w ↦ Σ_{σ ∈ G_v\G} σ(m_{σ⁻¹v})` (Kottwitz 2014, §7.7, (7.13), p. 34).
*Needs:* §5.1; §5.2.

### 5.4 Simple objects and their endomorphism algebras

For `λ ∈ X*(D_F)` let `F_λ` be the fixed field of its stabilizer in `Gal(F̄/F)`, a finite extension.
Prove that `Isoc_F` is semisimple, that there is a unique simple object `S_λ` with weights the
orbit of `λ`, and that `End(S_λ)` is a central division algebra over `F_λ` whose local invariant at
each place `w` of `F_λ` is `−λ_w mod ℤ`, with `λ_w` relative to `(F_λ)_w`; for `w | u`,
`loc_u S_λ` has the slope `λ_w/[(F_λ)_w:F_u]` relative to `F_u`. Hence its class in `Br(F_λ)` is the image of `−λ` under
`Br~(F_λ) → Br(F_λ)`, and `rank S_λ = [F_λ:F]·d` where `d` is the order of that class. Route: the
automorphism group `J_b` of §2.1 is an inner form of the centralizer; `loc_w` and Layer 4 give the
local invariants; the Brauer sequence gives the global class; period equals index over a number
field.
*Needs:* §5.1; §5.3; ClassFieldTheory §10.1; ArithmeticGaloisDuality §R02.4.8;
VectorBundlesAndIsocrystals Layer 1, Arithmetic Brauer invariant and slope normalization.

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

This roadmap owns Galois gerbs for finite `K/F` with band of multiplicative type and their
construction from factor sets, morphisms, change of band and field, and the `H¹`-classification
of isomorphisms; representations of such gerbs and their tensor structure; Kottwitz's canonical
gerbs `E(K/F)`, inflation, `Isoc_F` and `B(F,G)` as a colimit; the real place; localization, the
product formula, rank-one objects, `B(F,T)` and the endomorphism algebras of simple objects for a
number field. It does not own Galois gerbs with nonabelian linear algebraic kernel and pro-gerbs
(SchemeAndStackFoundations §1.25), fundamental classes and Tate–Nakayama isomorphisms (ClassFieldTheory,
EndoscopicTransferAndUnitaryTraceComparison §1.2); it owns Tate's global class `α₃(K/F)` and its
inflation (§§3.1–3.2), isocrystals and `B(G)` at a nonarchimedean
place (VectorBundlesAndIsocrystals, BunGAndNewtonStrata), or the Kottwitz map and basic elements
for reductive groups (EndoscopicTransferAndUnitaryTraceComparison §1.11). The description of
`Rep(E)` as the representations of an affine gerbe over `F` belongs to TannakianCategories §3.3. `Isoc_F` is the colimit
of the finite stages; the limit group `lim_K E(K/F)` is not constructed here.

## Exact supplier contracts

### From SchemeAndStackFoundations
§1.24 `galois_descent_affine` and continuous semilinear actions; §1.25 `GaloisGerb`, its morphisms
and conjugacy.

### From ClassFieldTheory
§C.3 fundamental classes; §C.4 Tate's theorem and its Tate–Nakayama generalization; Layer 2 the
behavior of fundamental classes under inflation; Layer 10, §10.1 Mathematical interface: the Brauer sequence
`0 → Br(K) → ⊕_v Br(K_v) → ℚ/ℤ → 0`; Layer 11 the global class formation.

### From EndoscopicTransferAndUnitaryTraceComparison
§1.2 local and global Tate–Nakayama isomorphisms for tori, with their behavior under inflation.

### From VectorBundlesAndIsocrystals
Layer 1: finite isocrystals over `Ĕ`, the Dieudonné–Manin classification, the slope-labelled
cyclic algebra and the arithmetic Brauer invariant `inv_E[D_λ] = λ`, with
`D_λ ≅ End_Φ(D(−d,h))` for `λ = d/h`.

### From BunGAndNewtonStrata
§0.6 the Kottwitz set `B(G)` for a nonarchimedean local field.

### From ArithmeticGaloisDuality
§R02.4.8 cyclic maximal subfields of central division algebras over a number field.

### From Tau Ceti and Mathlib
Tau Ceti `TauCeti.FactorSet`, `TauCeti.FactorSet.groupExtension`; Mathlib `GroupExtension`,
`GroupExtension.Equiv`, `groupCohomology.IsMulCocycle₁`, `groupCohomology.IsMulCocycle₂`,
`DirectSum.IsInternal`, `Quaternion`, `NumberField.InfinitePlace`, `Rat.infinitePlace`,
`IsDedekindDomain.HeightOneSpectrum`.

## References

- R. E. Kottwitz, *B(G) for all local and global fields*, arXiv:1401.5728v1 (2014),
  [arXiv:1401.5728](https://arxiv.org/abs/1401.5728). Cited by section and page.
- R. P. Langlands and M. Rapoport, *Shimuravarietäten und Gerben*, J. reine angew. Math. 378
  (1987), 113–220. Cited through Kottwitz 2014, §1.2, p. 3.
- J. Tate, *The cohomology groups of tori in finite Galois extensions of number fields*, Nagoya
  Math. J. 27 (1966), 709–719. Cited through Kottwitz 2014, §6.2, p. 26.
