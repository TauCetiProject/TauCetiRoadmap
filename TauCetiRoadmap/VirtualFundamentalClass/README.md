# Roadmap: the Behrend–Fantechi virtual fundamental class

**Summary.** Let `s` be a section of a rank-`r` vector bundle `V` on a smooth `m`-fold `M`. Its
zero scheme `X` has dimension `m−r` when `s` is regular, but is all of `M` when `s=0`. Behrend
and Fantechi's [*The intrinsic normal cone*](https://arxiv.org/abs/alg-geom/9601010) repairs
this: from a perfect obstruction theory on a Deligne–Mumford stack it constructs a cycle class
of the expected dimension, the virtual fundamental class. For the zero scheme with its standard
obstruction theory, this class is `[X]` when `s` is regular and `c_r(V)∩[M]` when `s=0`. This
roadmap formalizes the construction and its relative version.

Throughout, `k` is a fixed field and stacks are quasi-separated algebraic stacks, as in
Behrend–Fantechi. Chow groups have rational coefficients, following Vistoli; the classifying
stack of the constant group `ℤ/2` has degree `½`. Properness enters only when taking the degree
of a zero-dimensional class.

The first object is the intrinsic normal cone `𝔠_X` of a Deligne–Mumford stack `X` locally of
finite type over `k`. It is a closed cone substack of the intrinsic normal sheaf
`𝔑_X = h¹/h⁰((L_X)∨)`, built from the cotangent complex `L_X`; `h¹/h⁰` turns a two-term
complex `[E⁰→E¹]` into the quotient stack `[E¹/E⁰]`. Over an affine étale chart `U` embedded
in a smooth affine scheme `M`, the cone is `[C_{U/M}/T_M|_U]`, the normal cone modulo the
tangent bundle. The roadmap proves that `𝔠_X` is independent of these choices and pure of
dimension zero. It is a vector-bundle stack exactly when `X` is a local complete intersection.

An obstruction theory is a morphism `φ: E → L_X` in the derived category, from an `E` with no
cohomology in positive degrees and coherent `H⁰` and `H⁻¹`, that is an isomorphism on `H⁰` and
surjective on `H⁻¹`. The roadmap proves that this holds exactly when the induced map
`𝔑_X → h¹/h⁰(E∨)` is a representable closed immersion. The obstructions `E` gives to
square-zero lifting of maps to `X` vanish exactly when a lift exists. The theory is perfect when
`E` has perfect amplitude in `[−1,0]`. A global two-term resolution is a separate hypothesis.

For the class, let `X` be separated, of finite type over `k` and with the resolution property,
and let `φ` be perfect, with a global resolution `[F⁻¹→F⁰] ≃ E` by vector bundles and constant
virtual rank `n = rk F⁰−rk F⁻¹`. With `F₁ = (F⁻¹)∨`, the fibre product `C(F•)` of `𝔠_X` and
`F₁` over `h¹/h⁰(E∨)` is a closed cone in `F₁`. The virtual class `[X,φ]vir = 0_F₁^![C(F•)]`
in the rational Chow group `A_n(X)_ℚ` is its intersection with the zero section. It depends
only on the obstruction theory up to derived isomorphism, not on the resolution.

If `X` is smooth with locally free obstruction sheaf `Ob = H¹(E∨)`, the class is
`c_top(Ob)∩[X]`. A pure-dimensional local complete intersection satisfying the class
hypotheses, with its cotangent obstruction theory, recovers its fundamental class. With the
external sum of obstruction theories, the class of a product is the exterior product of the
classes. Refined Gysin pullback carries the class to that of a base change, for compatible
obstruction theories and under stated hypotheses.

Over a pure `d`-dimensional algebraic stack `Y`, a morphism `X→Y` of relative Deligne–Mumford
type has a relative intrinsic normal cone, pure of dimension `d`. A globally resolved relative
perfect obstruction theory of rank `n` gives a class in `A_{d+n}(X)_ℚ`, under the same
hypotheses on `X`. Under stated hypotheses it commutes with flat and regular-immersion base
change.

In Tau Ceti, the roadmap builds on
[SchemeAndStackFoundations](../SchemeAndStackFoundations/README.md) for stacks and for the
intersection theory of schemes. It extends the cotangent complex of a scheme, from
[DerivedDeRhamCohomology](../DerivedDeRhamCohomology/README.md), to stacks.
[AlgebraicGromovWittenTheory](../AlgebraicGromovWittenTheory/README.md) uses the relative
construction over the stack of prestable curves, and
[StableReductionPartII](../StableReductionPartII/README.md) uses the rational Chow theory of
separated smooth Deligne–Mumford stacks. Particular moduli stacks, and Gromov–Witten or
Donaldson–Thomas invariants, are left to downstream projects.

Layers 0 and 1 treat dimension, sites and cones on stacks. Layer 2 builds the rational Chow
theory of Deligne–Mumford stacks, and Layer 3 cotangent complexes on stacks. Layers 4 to 6
build cone stacks, the intrinsic normal cone and obstruction theories. Layer 7 combines Layers 2
and 6 into the virtual class, Layer 8 proves its functoriality, and Layer 9 gives the relative
version.

## How to read the build

The main dependency lanes are:

```text
shared stack, vector-bundle, scheme Chow, and derived foundations
        ├── stack sites and representable cones ───────────── cone stacks ───┐
        ├── rational Chow and Gysin theory for DM stacks ────────────────────┤
        └── geometric cotangent complexes on stacks ──────── h¹/h⁰ ─────────┤
                                                                             v
                      intrinsic normal cone → obstruction theories → VFC → relative VFC
```

Within a layer, prove the ordinary functorial and descent API before the named milestone. The
scheme cases are compatibility tests against the supplier roadmaps, not replacement definitions.

## The end goals

Fix a field `k`.

1. **The intrinsic normal cone.** For every Deligne–Mumford stack `X` locally of finite type
   over `k`, construct the intrinsic normal sheaf
   `𝔑_X = h¹/h⁰((L_X)∨)` and its canonical closed cone substack `𝔠_X ↪ 𝔑_X`. Prove that
   `𝔠_X` is pure of stack-dimension zero, has abelian hull `𝔑_X`, and is independent of all
   étale charts and embeddings into smooth schemes.
2. **Obstruction theories.** Define an obstruction theory as a morphism
   `φ : E → L_X` in the derived category, where `Hⁱ(E)=0` for `i>0` and `H⁰(E)` and
   `H⁻¹(E)` are coherent, inducing an isomorphism on `H⁰` and a surjection on `H⁻¹`. Prove the equivalent closed-immersion statement
   `𝔑_X ↪ h¹/h⁰(E∨)` and the square-zero deformation interpretation. Define perfectness by
   perfect amplitude in `[-1, 0]`; keep the existence of a global resolution as a separate
   hypothesis.
3. **The virtual fundamental class.** If `X` is separated and of finite type over `k`, `φ` is perfect of constant rank
   `n`, and `X` has the resolution property and `E` a global resolution, construct
   `[X, φ]vir ∈ A_n(X)_ℚ`. The class depends on the obstruction theory in the derived category,
   not on a chosen complex, chart, presentation of a cone stack, or global resolution.
4. **The basic properties.** Prove the no-obstruction, locally-free-obstruction, local complete
   intersection, product, and compatible Gysin-pullback formulas of Behrend–Fantechi §5.
   Recover the ordinary fundamental class for a pure-dimensional local complete intersection with
   the resolution and class hypotheses, equipped with its
   cotangent-complex obstruction theory.
5. **The relative construction.** For a morphism `f : X → Y` of relative
   Deligne–Mumford type over a pure-dimensional algebraic stack `Y` of dimension `d`, construct
   `𝔠_{X/Y} ↪ 𝔑_{X/Y}` and, from a globally resolved relative perfect obstruction theory of
   rank `n`, the class `[X/Y, φ]vir ∈ A_{d+n}(X)_ℚ`. Prove flat and regular-immersion base
   change, products, and compatible functoriality in the smooth cases specified in §9.5.
6. **A stable public interface.** Package the construction so a future formalization of a
   moduli stack supplies a Deligne–Mumford stack and a perfect obstruction theory, then receives
   a virtual class without reopening its chosen atlas, local embeddings, or resolution.

The classical construction has the following fixed shape. If

```text
F• = [F⁻¹ → F⁰] ≃ E,
F₀ = (F⁰)∨,                 F₁ = (F⁻¹)∨,
𝔈 = h¹/h⁰(E∨) ≅ [F₁/F₀],
C(F•) = 𝔠_X ×_𝔈 F₁,
```

then `C(F•)` is a closed cone in the vector bundle `F₁`, and

```text
[X, φ]vir = 0_F₁^! [C(F•)] ∈ A_rk(E)(X)_ℚ.
```

The roadmap must culminate in this formula, with every symbol in it independently usable and
with the independence theorem making the left-hand side intrinsic.

## Conventions

Use quasi-separated algebraic stacks as in Behrend–Fantechi, Notations and Conventions, p. 5. Use finite type over the
field for Chow class constructions, and local finite type for the local cone and site constructions.

- **Cohomological grading and signs.** Complexes are cohomologically graded. A two-term
  obstruction complex is `[E⁻¹ → E⁰]`; its virtual rank is
  `rank(E⁰) - rank(E⁻¹)`. After derived duality set
  `E₀ = (E⁰)∨` and `E₁ = (E⁻¹)∨`, so `h¹/h⁰(E∨) = [E₁/E₀]`. Never reverse this quotient or
  define virtual dimension as the rank of the obstruction bundle alone.
- **Dimension grading.** Write `A_i(X)_ℚ` for cycles of dimension `i` modulo rational
  equivalence, tensored with `ℚ`. The virtual class is dimension-graded. The dimension of a
  pure-dimensional stack can be negative: `B𝔾_a` over `Spec k` has dimension `−1`.
- **The classical global-resolution hypothesis is visible.** Perfectness and existence of a global two-term resolution are distinct conditions. A perfect complex is only locally a
  bounded complex of vector bundles; that does not supply the global presentation used by the
  original Chow-theoretic construction.
- **The virtual class does not require properness.** Properness is a hypothesis on the
  degree or pushforward operation, never a field of an obstruction theory and never a premise of
  the construction of the virtual class itself.
- **Stacks are groupoid-valued fppf stacks.** Use the carriers from
  `SchemeAndStackFoundations` Layer 1. An algebraic stack has diagonal representable by algebraic
  spaces and a smooth surjective scheme atlas; a Deligne–Mumford stack has an étale surjective
  scheme atlas. Do not identify a stack with a chosen presentation groupoid.
- **Use genuine 2-categorical pullbacks.** Quotient stacks, diagonals, atlases, base change, and
  local embeddings carry specified 2-cells. Any strict model must be accompanied by comparison
  equivalences proving that the exported object is independent of strictification choices.
- **Keep the two sites distinct.** Cone stacks and torsors naturally live over the big fppf
  site; `L_X`, coherent complexes, and the original obstruction theory live on the small étale
  site of a Deligne–Mumford stack. Construct the morphism of ringed topoi and the comparison
  functors used in `h¹/h⁰((E_fl)∨)` rather than treating the sites as definitionally equal.
- **Cone means graded affine cone.** A cone over `X` is the relative spectrum of a graded
  quasi-coherent `𝒪_X`-algebra `S` with `S₀ = 𝒪_X`, coherent `S₁`, and generated by `S₁`,
  with its vertex and `𝔸¹`-action. In particular `X ⊔ X` and `𝔸^∞_X` are not cones in this sense. An
  abelian cone is `C(ℱ) = Spec_X Sym(ℱ)` for a coherent sheaf `ℱ`. A vector bundle is the
  abelian cone of a finite locally free dual.
- **Cone stacks remember their action.** A cone stack is locally a quotient `[C/E]` of a cone
  by a vector bundle acting compatibly with contraction. Its `𝔸¹`-action, vertex, morphisms, and
  coherence 2-cells are structure, not comments. In particular, spell out the coherence axioms
  which the original paper leaves to the reader.
- **Obstruction theories are morphisms, not pairs of sheaves.** The morphism
  `E → L_X` in the derived category and its homotopy class are essential. Kernel and cokernel
  data alone cannot state transitivity, compatibility, or the relative functoriality theorem.
  This derived morphism is distinct from the obstruction theories of deformation functors in
  `SchemeAndStackFoundations` §4.5.
- **Rational coefficients are deliberate.** The first summit follows Vistoli's rational
  intersection theory for separated Deligne–Mumford stacks. Do not promise integral stack Chow
  groups while silently dividing by stabilizer orders.
- **No chosen atlas leaks into the API.** Atlases and local embeddings are proof data used to
  construct stack objects. The exported intrinsic cone, Chow class, and comparison maps are
  invariant under refinement and equivalence.

## Layer 0: shared stack foundations and stack dimension

### 0.1 Shared stack carriers

Import stacks in groupoids, 2-fibre products, representable morphisms, algebraic and
Deligne–Mumford stacks, atlases, quotient stacks, and quasi-coherent modules from
`SchemeAndStackFoundations` Layer 1. Every object and morphism in this roadmap uses those
carriers, including their specified 2-cells and equivalences.

*Needs:* SchemeAndStackFoundations Layer 1.

### 0.2 Dimension and pure dimension

Define dimension and pure dimension of a locally finite-type algebraic stack over a field by a
smooth scheme atlas with the relative-dimension correction. Prove independence of the atlas,
invariance under stack equivalence, and compatibility with open substacks, products, smooth
maps, and base-field extension.

The atlas formula and its independence are given in Stacks Project Tags
[0AFM](https://stacks.math.columbia.edu/tag/0AFM),
[0AFN](https://stacks.math.columbia.edu/tag/0AFN) and
[0AFP](https://stacks.math.columbia.edu/tag/0AFP).

**API.**

- Compute dimension on a smooth chart by subtracting the relative dimension at each point.
- Transport dimension and purity under equivalences, smooth maps, products and scalar extension.

*Needs:* SchemeAndStackFoundations Layer 1.

**Checks.**

- On a scheme, the atlas correction gives its usual dimension.
- A rank-one additive classifying stack over a field has dimension `−1`.
- A vector bundle of rank `r` over a pure `d`-dimensional base has dimension `d+r`.

### 0.3 Quotient dimension

Prove `dim [U/G] = dim U - dim G` when the finite-type group scheme `G` acts on the finite-type scheme `U` (Stacks Project, Tags 0AFL–0AFR).
Include the negative-dimensional classifying-stack case.

*Needs:* §0.2 and SchemeAndStackFoundations quotient stacks.

**Gate.** Stack dimension is independent of every atlas and gives the expected dimensions for
schemes, quotient stacks, and smooth morphisms.

### Examples

**Checks.**

- A smooth scheme has its usual Krull dimension.
- The classifying stack of the multiplicative group has dimension −1.
- In characteristic p, the classifying stack of μₚ has dimension zero.

### Dependencies

SchemeAndStackFoundations Layer 1.

## Layer 1: stack sites, representable cones, and normal cones

### 1.1 Ringed sites and comparison

Construct the lisse-étale site and, for a Deligne–Mumford stack, the small étale site, their
structure sheaves, and the morphisms to the big fppf ringed site used by
`SchemeAndStackFoundations` §1.22. Prove that quasi-coherent modules agree under these
comparisons and that the equivalences commute with pullback and atlas restriction
(Stacks Project, [Tag 07B1](https://stacks.math.columbia.edu/tag/07B1)).

**API.**

- Restrict quasi-coherent modules to each smooth chart and recover them by descent.
- Compare the small étale and big fppf realizations on a Deligne–Mumford stack and prove the pullback compatibility.

*Needs:* §0.1, SchemeAndStackFoundations §§1.10, 1.22 and AlgebraicVectorBundles L1A–L2B.

**Checks.**

- The small étale site of a scheme recovers its supplied étale site.
- A smooth atlas pulls the structure sheaf back to the scheme structure sheaf.
- An identity stack map induces the identity on quasi-coherent modules.

### 1.2 Locally free sheaves

Extend the finite-presentation, finite-locally-free, dual, symmetric-algebra, and exterior-power
API from `AlgebraicVectorBundles` and `SchemeAndStackFoundations` to quasi-coherent modules on
algebraic spaces and stacks by descent. Prove that the restriction to a scheme is the supplied
scheme API.

**API.**

- Descend finite local freeness and rank from charts.
- Identify chart pullback of the dual, symmetric algebra and exterior powers with the corresponding operations on the pulled-back module.

*Needs:* §1.1 and AlgebraicVectorBundles L1A–L2B.

**Checks.**

- The dual of the trivial rank-two bundle has rank two.
- Its exterior square is a line bundle.
- Its third exterior power is zero.

### 1.3 Relative spectrum

Construct `Spec_X 𝒜` for a quasi-coherent algebra on an algebraic space or stack, with its
universal property and arbitrary base change. For a scheme, identify it with
`AlgebraicVectorBundles` L1A. Treat graded algebras and the affine morphism represented by a
symmetric algebra; relative `Proj` is not needed for this roadmap.

**API.**

- Identify maps over the base into the relative spectrum with algebra homomorphisms to the structure algebra.
- Identify its pullback along an arbitrary base change with the relative spectrum of the pulled-back algebra.

*Needs:* §§0.1, 1.1–1.2 and AlgebraicVectorBundles L1A.

**Checks.**

- `Spec_X 𝒪_X = X`.
- `Spec_X 𝒪_X[t] = 𝔸¹_X`.
- `Spec_X(𝒪_X × 𝒪_X) = X ⊔ X`.

### 1.4 Graded and abelian cones

Define graded cones, vertices, contraction actions, cone morphisms, closed subcones, products,
and abelian hulls over algebraic spaces and stacks. For coherent `ℱ`, construct
`C(ℱ) = Spec_X Sym(ℱ)`. Identify the finite-locally-free case with the supplier's geometric
vector bundle on schemes and its descended stack version.

Source: Behrend–Fantechi §1, pp. 5–7.

**API.**

- Give the vertex, scalar contraction, product and closed subcone maps on their graded algebras.
- Identify the abelian hull with the spectrum of the symmetric algebra of the degree-one module.

*Needs:* §§1.2–1.3.

**Checks.**

- The symmetric algebra of a finite locally free dual gives the ordinary geometric vector bundle.
- The degree-zero algebra `𝒪_X × 𝒪_X` does not define a cone under the grading convention.
- The symmetric algebra on an infinite-rank free module fails the coherence condition.

### 1.5 Normal cones and deformation

Import scheme normal cones and deformation to the normal cone from
`SchemeAndStackFoundations` §5.5. Extend their formation to representable closed immersions of
algebraic spaces and stacks by smooth descent. Prove products and agreement with the
scheme definition.

A local immersion is a representable unramified morphism of finite type. Choose compatible
smooth atlases `U → X` and `V → Y` with a closed immersion `U ↪ V`, and descend
`C_{U/V} ↪ N_{U/V}` by comparison on common refinements (Vistoli Lemma 1.19 and (1.20),
pp. 623–624; Kresch, *Canonical rational equivalence*, Lemma 4.1, p. 13). For a cartesian
base change construct the closed immersion `C_{X′/Y′} ↪ C_{X/Y} ×_X X′`; it is an
isomorphism for flat base change. For a regular local immersion prove equality with
the normal bundle. Construct the deformation charts and their comparisons used in
specialization, with compatible generic ambient fibres and special cone fibres.

**API.**

- Construct the map to the normal sheaf from the surjection from the symmetric algebra to the associated graded.
- For a closed immersion identify the deformation’s generic fibre with the ambient stack
  and its special fibre with the normal cone. For a local immersion use the open
  deformation charts and verify that the specializations agree under smooth refinements.

*Needs:* §§1.1–1.4 and SchemeAndStackFoundations §5.5.

**Checks.**

- For a Cartier divisor the cone is its normal line bundle.
- For the origin in the plane the cone is the affine plane.
- For the origin of the node the cone is again the node.
- The finite étale atlas `Spec k → BC₂` has normal cone the rank-zero bundle on `Spec k`. It has degree two, so it is a regular local immersion that is not a closed immersion.

### 1.6 Smooth ambient comparison

Develop exact sequences of cones under a smooth ambient morphism and the action of
`T_M|_X` on `C_{X/M}`. Prove that these actions and sequences commute with smooth refinement of
the ambient presentation (Behrend–Fantechi Prop. 3.1 and Lemma 3.2, pp. 23–24).

*Needs:* §§1.4–1.5 and SchemeAndStackFoundations §5.5.

**Gate.** The stack definitions descend uniquely from smooth presentations and reduce on
`Spec(B/I) ↪ Spec B` to `⊕ I^m/I^{m+1}` and `I/I²`.

### Examples

**Checks.**

- The trivial rank-r bundle has affine r-space as each fibre and the origin as its vertex.
- The degree-zero algebra 𝒪 × 𝒪 and the symmetric algebra of a free module of infinite rank fail the cone conditions.
- The normal cone to the node at its origin is a proper closed subcone of its normal sheaf.

### Dependencies

Layer 0, AlgebraicVectorBundles L1A–L2B and SchemeAndStackFoundations §5.5.

## Layer 2: rational Chow theory and Gysin maps for Deligne–Mumford stacks

This lane consumes every scheme-level cycle, Chow, Chern, normal-cone, and Gysin carrier from
`SchemeAndStackFoundations` Layer 5. It adds the stack theory required by Behrend–Fantechi.

### 2.1 Rational Chow groups

Build Vistoli's dimension-graded rational Chow groups for separated Deligne–Mumford stacks,
with cycles on integral closed substacks and the stabilizer and residue-degree factors required
for pushforward. Prove atlas independence and agreement with the supplied scheme Chow groups.
For `X` pure of dimension `n`, define `A^c(X)_ℚ = A_{n−c}(X)_ℚ`. For a finite constant group
`G`, verify the `1/|G|` degree of `BG`.

Prove that every separated finite-type Deligne–Mumford stack over `k` admits a
proper surjective cover by a scheme of finite type. Use the finite scheme cover
of Laumon–Moret-Bailly, Thm. 16.6, which supplies the standing cover hypothesis
of Vistoli §3 (see also Deligne–Mumford, Thm. 4.12 and Vistoli, p. 626).

Source: Vistoli (3.1)–(3.4), pp. 632–634, and p. 620 for the degree of a classifying stack.

**API.**

- Send a closed integral substack to its cycle class and kill principal divisors in the cycle quotient.
- Compute degrees of proper zero-cycles, with the generic stabilizer weight.

*Needs:* §§0.2–0.3 and SchemeAndStackFoundations §5.1.

**Checks.**

- `A₀(pt)_ℚ = ℚ`.
- The fundamental class of `B(ℤ/2)` has degree `1/2`.
- For `ℙ¹`, a rational point generates `A¹(ℙ¹)_ℚ`.

### 2.2 Chow operations

For separated finite-type Deligne–Mumford stacks, extend the scheme operations as follows.

**API.**

- For flat `f : X → Y` of pure relative dimension `e`, define
  `f^* : A_k(Y)_ℚ → A_{k+e}(X)_ℚ`.
- For proper `f : X → Y`, define `f_* : A_k(X)_ℚ → A_k(Y)_ℚ` with stabilizer weights.
  For representable proper maps also define the integral operation. Use the proper scheme
  covers of §2.1 to verify descent to rational equivalence and push–pull
  (Vistoli (3.6)–(3.7), p. 635, and Lemmas (3.8)–(3.9), pp. 636–638).
- Give localization for a closed substack and its open complement, and the exterior product
  with its dimension grading. Identify each operation with the scheme operation on schemes.

*Needs:* §2.1, including the proper scheme cover, and SchemeAndStackFoundations Layer 5.

**Checks.**

- For `q : BC₂ → Spec k`, `q_*[BC₂]=½[pt]`.
- For the atlas `p : Spec k → BC₂`, `p^*[BC₂]=[pt]` and `p_*[pt]=2[BC₂]`.

### 2.3 Homotopy invariance and Chern classes

Use the rational groups of §2.1. For a finite surjective scheme cover
`g : S → X` of a separated Deligne–Mumford stack, prove that
`A_*(S×_X S)_ℚ → A_*(S)_ℚ → A_*(X)_ℚ → 0` is a cokernel presentation,
with first map the difference of the projection pushforwards and second map
`g_*`. Lift each integral cycle by dividing a dominating component by its
weighted generic degree. Lift rational equivalences by pulling back rational
functions along those components and using the pushforward of principal divisors.
For two lifts of the same integral cycle, use a component of their fibre product
dominating both and compare its two degree-normalized pushforwards
(Vistoli Lemma (3.8), pp. 636–637, for surjectivity and lifting rational equivalence).
The fibre product of the cover with itself is a scheme because the diagonal of
`X` is finite.

Descend the scheme Chern operations along this presentation. For a line bundle
`L` and an integral substack `V`, compute `c₁(L) ∩ [V]` by pulling `L|_V`
to an integral scheme finite and dominant over `V`, taking the divisor of
a rational section there, and pushing down divided by the weighted degree.
Use the scheme projection formula on the fibre products of covers to prove
independence. This also treats line bundles with nontrivial generic stabilizer
action. Apply the same cokernel presentation to the pullbacks of the cover to
the vector or projective bundle. Flat push–pull (Vistoli Lemma (3.9), pp. 637–638)
makes the scheme homotopy and projective-bundle isomorphisms descend.
Prove the Chern pullback, Whitney sum and top-Chern laws using the descended
operations, and obtain `0_E^! 0_{E*}[X] = c_top(E) ∩ [X]` from the
zero-section inverse to vector-bundle pullback. Kresch, *Cycle groups for Artin
stacks*, §3.6 and Thm. 2.1.12(vi)–(viii), gives the corresponding statements
for his cycle groups.

*Needs:* §§1.2, 2.1 (proper scheme cover), 2.2 and SchemeAndStackFoundations Layer 5.

**Checks.**

- For the sign character `χ` in characteristic different from two, `c₁(𝒪(1) ⊠ χ) ∩ [ℙ¹ × BC₂]=[pt × BC₂]`. The character term is killed by two and vanishes rationally.

### 2.4 Refined Gysin maps

Extend refined Gysin pullback to representable regular local immersions of
Deligne–Mumford stacks using Layer 1 and the supplied scheme deformation. Prove base change,
excess intersection, composition, proper-pushforward and flat-pullback compatibility, and the
self-intersection formula. Use Vistoli (3.10)–(3.13), pp. 638–639, for the
construction, and Lemma (3.20), p. 641, for the compatibility formulas it
proves. For excess intersection, composition and self-intersection use
SchemeAndStackFoundations §5.5 on the test schemes of (3.10), and prove
compatibility with the passage from those tests to the stack operations.
Vistoli sets aside excess intersection on p. 614.

*Needs:* §§1.5, 2.2–2.3 and SchemeAndStackFoundations Layer 5.

**Checks.**

- For `i : pt ↪ 𝔸¹`, `i^![𝔸¹]=[pt]` and `i^![pt]=0` by the dimension shift.

### 2.5 Bivariant orientations and comparison

Build the rational bivariant groups for morphisms of relative Deligne–Mumford type
to algebraic stacks, in the range of Behrend–Fantechi §7. Construct the flat
orientation from §2.2 for flat morphisms of pure relative dimension with finite
unramified diagonal. Construct the regular-local-immersion orientation for the
representable regular local immersions of §2.4. Both act on rational Chow groups
of separated finite-type Deligne–Mumford test stacks with separated finite-type
Deligne–Mumford pullbacks. Form the orientation of an
lci morphism admitting a factorization by composing the regular-local-immersion and
smooth orientations. Prove independence of the factorization, the composition law
and compatibility with the scheme orientations (Vistoli (3.10)–(3.13) and §5).
Construct Vistoli’s canonical rational equivalence by deformation to the normal cone
(Kresch Prop. 2.3, p. 7), with smooth base change (Behrend–Fantechi Props. 3.3–3.4,
pp. 25–26). For a regular local immersion `Y′ ↪ Y` of smooth Deligne–Mumford stacks
and `X′ = X ×_Y Y′`, prove invariance under `T_{Y′}|_{X′}`. Its action on
`N_{Y′/Y}|_{X′}` is trivial and its action on `C_{X/Y}|_{X′}` is induced by
Behrend–Fantechi Lemma 3.2. Extend this restricted invariance to smooth algebraic bases by
smooth pullback (Kresch Thm. 3.1, pp. 10–12).

For proper `f : X → Y` between separated Deligne–Mumford stacks, operational `c` on
`Y` and `α ∈ A_*(X)_ℚ`, construct the cap action and prove
`f_*(f^*c ∩ α) = c ∩ f_*α`, including `c = c₁(L)` (Vistoli Def. 5.1, pp. 650–651).

Use the bivariant pullback for operational classes and the flat and regular-immersion orientations above.

*Needs:* §§2.1–2.4 and §1.5.

**Checks.**

- For `q : ℙ¹ × BC₂ → ℙ¹` and `c=c₁(𝒪(1))`, both sides of the projection formula are `½[pt]`.
- For the origin in `𝔸²` and the base immersion `Y′={t=0}`, the comparison lives on `𝔸³` with coordinates `(n,a,b)`. Its boundary is `[n=0]−[b=0]` and its rational function is `c·n/b` with `c∈kˣ`. Translation of `a` fixes it, while `b ↦ b+1` gives `c·n/(b+1)`. The nodal divisor `{xy=0}` has tangent fibre dimensions two at the origin and one off it, so the smooth tangent-bundle argument does not apply to that regular immersion.

**Gate.** For every rank-`r` vector bundle `E → X` on a separated Deligne–Mumford stack, there is
a grading-correct map `0_E^! : A_{i+r}(E)_ℚ → A_i(X)_ℚ`, invariant under bundle isomorphism and
compatible with the cartesian squares in Layers 7–9.

### Examples

**Checks.**

- The degree of the classifying stack of a finite constant group of order m is 1/m.
- The inverse to flat pullback for a trivial rank-r bundle sends its total-space fundamental class to the base fundamental class.
- The zero-section self-intersection of 𝒪(1) on the projective line is a point class.

### Dependencies

Layer 1 and SchemeAndStackFoundations Layer 5.

## Layer 3: geometric cotangent complexes and perfect complexes on stacks

### 3.1 Derived operations on stack sites

Instantiate the ringed-site tensor, internal Hom, pullback, duality, cohomology, truncation, and
Ext constructions from `EnhancedDerivedSheaves` on the sites of Layer 1. Prove
pseudofunctoriality under stack morphisms and comparison across the small étale, lisse-étale,
and big fppf sites. Construct arbitrary-morphism pullback on the quasi-coherent derived
categories by descent and site comparison; do not assume arbitrary stack morphisms induce
morphisms of lisse-étale topoi (Stacks Project, Tags 07BF and 0GR1).

*Needs:* Layer 1, DerivedModuleAlgebra, EnhancedDerivedSheaves and DerivedDeRhamCohomology §5.8.

**Checks.**

- On the classifying stack of the constant cyclic group `C_p`, `Ext¹(𝒪,𝒪)` is zero in characteristic zero and is `k` in characteristic `p`, by the cyclic group cochain complex with trivial coefficients.

### 3.2 Perfectness and global resolutions

Define perfect complexes and Tor amplitude `[a,b]` locally on an atlas. Descend finite locally
free resolutions, duals, ranks, direct sums, pullback, shifts, cones, and the two-out-of-three
properties from the scheme theory. Define a global two-term resolution as an isomorphism
`[F⁻¹ → F⁰] ≅ E` in the derived category, not as equality of chosen complexes.

**API.**

- Test amplitude on an atlas and transport it by pullback.
- Compare a global resolution with its derived object, including the dual complex and virtual rank.

*Needs:* §§1.2, 3.1 and DerivedDeRhamCohomology §5.8.

**Checks.**

- A line bundle placed in degree zero has perfect amplitude `[0,0]`.
- Adding a contractible two-term identity summand preserves the derived object and its virtual rank.
- The direct sum of two global two-term resolutions is a resolution of the direct sum.

### 3.3 Relative cotangent complexes

Consume the scheme cotangent complex from DerivedDeRhamCohomology §5.8 and compare its
Zariski and small étale realizations. Extend to algebraic spaces using the small étale site
of SchemeAndStackFoundations §1.10. Construct the cotangent complex for every morphism
between the locally finite-type algebraic stacks in scope, including `L_Y = L_{Y/k}`.
Choose a smooth presentation `V → Y` and a smooth scheme atlas `U → X ×_Y V`.
On the resulting compatible smooth presentation `U → X` over `V → Y`, recover the pullback of `L_{X/Y}` as the fibre of
`L_{U/Y} → L_{U/X}`, using the transitivity triangle on the presentation and
`L_{U/Y} = fib(L_{U/V} → L_{V/Y}|_U[1])` in the sense of the triangle
`L_{V/Y}|_U → L_{U/Y} → L_{U/V} → L_{V/Y}|_U[1]`.
Here the two smooth relative complexes are the corresponding sheaves of differentials.
Construct the comparison maps under refinements and descend in the quasi-coherent derived
category, with the transitivity triangle `f*L_Y → L_X → L_{X/Y} →` and flat base change.
For morphisms of relative Deligne–Mumford type prove vanishing in positive degrees and
coherence in degrees zero and minus one. For representable morphisms use the simplicial
étale construction recalled in Webb, Appendix B, Example B.8 and the paragraph following
it. For the other morphisms in scope use the chart formula above and Laumon–Moret-Bailly,
*Champs algébriques*, §17. Behrend–Fantechi §7 treats the relative Deligne–Mumford case.

**API.**

- Compute the cotangent complex on compatible smooth charts.
- Expose the transitivity maps, flat base-change equivalence and the two smooth chart comparison triangles.

*Needs:* §§1.1, 3.1, DerivedDeRhamCohomology §5.8 and SchemeAndStackFoundations §1.10.

**Checks.**

- For the smooth atlas `pt → B𝔾_m`, the transitivity triangle on the point is `k[−1] → 0 → k → k`.
- For the identity morphism the relative complex is zero.
- For `𝔸^r_X → X`, the relative complex is free of rank `r` in degree zero.

### 3.4 Local presentation

For a local embedding `U ↪ M` with `M` smooth, construct the canonical comparison
`L_X|_U → [I/I² → Ω_M|_U]` and prove that it is an isomorphism on `H⁰` and `H⁻¹`. Prove
`L_X` satisfies Behrend–Fantechi’s coherence condition (Illusie III, Cor. 3.1.3 for the
embedding comparison). For a local complete intersection, prove that `L_X` is perfect of
Tor amplitude `[-1,0]` (Stacks Project, Tag 08SL).

For an lci morphism of Deligne–Mumford stacks, prove relative perfect Tor amplitude `[−1,0]` étale locally using DerivedDeRhamCohomology §0.20 and Stacks Project Tag 08SL.

*Needs:* §§3.2–3.3 and DerivedDeRhamCohomology §§0.20, 5.8.

### 3.5 Square-zero lifting

Globalize `DerivedModuleAlgebra` §0.25 to square-zero extensions of schemes and stacks. For
`g : T → X`, put the obstruction in `Ext¹(g*L_X,J)`, characterize its vanishing, and describe
lifts and automorphisms by the adjacent Ext groups. State the result for the lifting groupoid.
Behrend–Fantechi §4, pp. 32–34, describes the obstruction in `Ext¹` and the
torsor of isomorphism classes of lifts under `Ext⁰` for Deligne–Mumford stacks.

*Needs:* §§3.1, 3.3 and DerivedModuleAlgebra §0.25.

**Gate.** The geometric complex agrees on affines with `DerivedModuleAlgebra`, its local embedding
model agrees with the Kähler presentation complex, and all comparisons commute with refinement of
étale charts.

### Examples

**Checks.**

- A finite locally free sheaf in degree zero has perfect amplitude [0,0].
- The complex `[𝒪³ → 𝒪]` on the affine line has virtual rank `−2` for every differential.
- The cotangent complex of Spec k over the classifying stack of the multiplicative group is one-dimensional in degree zero.

### Dependencies

Layer 1, DerivedModuleAlgebra, EnhancedDerivedSheaves, SchemeAndStackFoundations §1.10
and DerivedDeRhamCohomology §§0.20 and 5.8.

## Layer 4: cone stacks and the `h¹/h⁰` construction

### 4.1 Quotient presentations

Define an action of a vector bundle `E` on a cone `C`, the quotient stack `[C/E]`, and its
vertex and `𝔸¹`-action. Develop equivariant morphisms, homotopies, quotient 2-morphisms, and
the equivalence criterion for a map of presentations `[C/E] → [D/F]`:
the square of `E → C` over `F → D` is cartesian and the action map
`F × C → D` is an epimorphism of fppf sheaves, for example flat, surjective and locally of finite
presentation (Behrend–Fantechi, `E`-cones, p. 9, quotient, p. 12, and Prop. 1.7, p. 13, where the
map is called surjective). Surjectivity on points is not enough: over a field `k`, with
`E = F = 0`, the closed immersion of cones `Spec k[t] → Spec k[t, u]/(u², tu)` is a homeomorphism
and its square is cartesian, but it is not an isomorphism. Equivalently, the criterion can use the
square of `E × C → C × C` over `F × D → D × D`, whose restriction to the vertex in the first factor
`C` is the square above; for cones the two conditions agree when the action map is an epimorphism.

**API.**

- Present objects and arrows of the quotient by the indicated action groupoid.
- Compare its pullback with the quotient of the pulled-back action.

*Needs:* §§0.1, 1.4.

**Checks.**

- For the trivial action of the additive line on a point the quotient is `B𝔾_a`.
- The translation action of the line on itself has point quotient.
- For the zero bundle acting on a cone the quotient is that cone.

### 4.2 Cone stacks and exactness

Define cone stacks, abelian cone stacks, vector-bundle stacks, abelian hulls, actions of a
vector-bundle stack, and short exact sequences. Prove closure of cone stacks under
fibre products and quotients by actions of vector bundles. Prove that exactness is local
on the base. Define their dimension from local quotient
presentations and prove the expected rank formula for vector-bundle stacks
(Behrend–Fantechi Defs. 1.9, 1.11 and 1.12 and Prop. 1.10, pp. 14–15).

For vector-bundle-stack actions require the local exact presentations of Behrend–Fantechi Prop. 1.13, p. 15. The trivial action of `B𝔾_a` on a point has quotient `B²𝔾_a`, which has a nonzero second homotopy sheaf and is outside this result.

*Needs:* §4.1 and SchemeAndStackFoundations quotient stacks.

**Checks.**

- A cone modulo the zero-rank bundle represents the original cone.
- A trivial action of `E` gives the product with the classifying stack of `E`.
- For `[F₁/F₀]`, the relative stack dimension is `rank F₁ − rank F₀`.

### 4.3 The strictly commutative Picard stack

For a two-term complex of abelian sheaves `E⁰ → E¹`, construct the strictly commutative Picard stack
`h¹/h⁰(E) = [E¹/E⁰]`. Show that a chain homotopy induces a specified 2-isomorphism and a
quasi-isomorphism induces an equivalence. Extend the construction to derived objects by
truncation and prove independence of resolutions.

Use Behrend–Fantechi §2, pp. 16–19, following Deligne in SGA 4, Exposé XVIII,
§1.4. The quotient and the chain-homotopy 2-isomorphism are on p. 16,
quasi-isomorphism invariance is Prop. 2.1, and the derived comparison of maps
and their automorphisms is Lemma 2.2.

**API.**

- Present the Picard stack by the differential in a two-term complex.
- Identify its sheaves of isomorphism classes and of automorphisms of the unit with the appropriate cohomology sheaves and prove quasi-isomorphism invariance.

*Needs:* §§3.1–3.2, 4.1–4.2.

**Checks.**

- The zero differential gives the product of `E¹` and the classifying stack of `E⁰`.
- An isomorphism as the differential gives a contractible quotient stack over the base.
- The complex `k[2]` on a point gives the zero Picard stack after truncation.

### 4.4 The abelian cone stack

For a derived `𝒪_X`-complex `E` satisfying `Hⁱ(E)=0` for `i>0` and coherent `H⁰,H⁻¹`, construct
the abelian cone stack `h¹/h⁰((E_fl)∨)`. Prove it is a vector-bundle stack when `E` is perfect
of amplitude `[-1,0]`.

Behrend–Fantechi Prop. 2.4, p. 20, supplies the construction.

**API.**

- Construct the local presentation by the two-term truncation and identify its abelian cone stack on overlaps.
- For perfect amplitude `[-1,0]`, identify the result with the vector-bundle quotient of a locally free resolution.

*Needs:* §§1.3–1.4, 3.1, 4.1–4.3.

**Checks.**

- `E=k` on a point gives `B𝔾_a` after duality.
- `E=k[1]` gives the additive line after duality.
- The acyclic identity complex gives the point.

### 4.5 Maps and triangles

Prove the cohomological criterion for a morphism `φ : E → L` to induce a representable map,
closed immersion, or equivalence of the dual `h¹/h⁰` stacks (Behrend–Fantechi Props. 2.5–2.6, pp. 21–22). For a distinguished triangle `E → F → G → E[1]` with `E,F` satisfying §4.4’s coherence and vanishing conditions and `G` perfect of Tor amplitude `[−1,0]`, prove that the dual cone stacks of `G,F,E` in that order form a short exact sequence (Behrend–Fantechi Prop. 2.7, p. 22).

*Needs:* §§3.2, 4.2–4.4.

**Gate.** A global resolution `[F⁻¹ → F⁰] ≃ E` yields the quotient presentation
`h¹/h⁰(E∨) ≃ [(F⁻¹)∨/(F⁰)∨]`, functorially up to the required 2-isomorphism.

**Checks.**

- For `k[1] → 0 → k[2]`, the resulting sequence is `0 → 0 → 𝔸¹` and is not exact.

### Examples

**Checks.**

- A cone with a zero-rank acting bundle represents itself.
- The quotient for the zero differential is the product of the degree-one sheaf with the classifying stack of the degree-zero sheaf.
- Adding an acyclic identity summand leaves the cone stack equivalent and preserves its dimension.

### Dependencies

Layers 0, 1 and 3.

## Layer 5: the intrinsic normal sheaf and cone

### 5.1 Intrinsic normal sheaf

For a Deligne–Mumford stack `X`, define
`𝔑_X = h¹/h⁰((L_X,fl)∨)`. For every affine étale chart `U → X` and local embedding
`U ↪ M` into a smooth affine scheme, prove the presentation
`𝔑_X|_U ≃ [N_{U/M}/T_M|_U]`.

Behrend–Fantechi Def. 3.6, pp. 27–28, gives the intrinsic normal sheaf and its local presentation.

**API.**

- Compute the normal sheaf on a local embedding as the normal sheaf modulo the restricted tangent bundle.
- Identify the presentation maps for refinements and étale pullback.

*Needs:* §§1.5–1.6, 3.3–3.4, 4.4.

**Checks.**

- For a smooth scheme with the identity local embedding, the sheaf is the classifying stack of its tangent bundle.
- For the dual numbers in the affine line the tangent action on the normal line is multiplication by `2x`, trivial in characteristic two.
- In `k[x,y]/(x²,xy)`, the conormal has fibre rank two at the origin and rank one at the generic point, so the normal sheaf is not a vector-bundle stack.

### 5.2 Refinements of local embeddings

Define the category of local embeddings and common refinements. Prove that under a refinement
`(U',M') → (U,M)`, the pair `(C_{U/M} ↪ N_{U/M})|_{U'}` is the quotient of
`(C_{U'/M'} ↪ N_{U'/M'})` by `T_{M'/M}|_{U'}` (Behrend–Fantechi Lemma 3.8, p. 29).

*Needs:* §§1.1, 1.5–1.6, 5.1.

**Checks.**

- Refine an embedding using `M×𝔸¹` with the new coordinate zero. The cone becomes `C_{U/M}×𝔸¹`, and quotient by translation in the new normal direction recovers `C_{U/M}`.

### 5.3 Intrinsic normal cone

Glue `[C_{U/M}/T_M|_U]` inside the already intrinsic `𝔑_X`; prove cocycle coherence and
uniqueness. Call the result `𝔠_X`. The construction must be unchanged under equivalence of
Deligne–Mumford stacks and scalar extension of the ground field.

Behrend–Fantechi Cor. 3.9 and Def. 3.10, p. 29, give the descent comparison and closed cone.

**API.**

- Map the intrinsic cone into the intrinsic normal sheaf by its local closed immersions.
- Identify the restrictions on common refinements and prove invariance under stack equivalence and extension of scalars.

*Needs:* §§1.5–1.6, 4.2, 5.1–5.2.

**Checks.**

- For a smooth scheme, the cone equals its intrinsic normal sheaf.
- For a regular hypersurface, its ordinary normal cone is the normal bundle before the tangent quotient.
- For `I=(x²,xy)` in the plane, the Rees relation `y(x²)−x(xy)=0` gives the linear relation `yT₁−xT₂=0`; the normal cone fibre at the origin is the plane with coordinates `T₁,T₂`.

### 5.4 Dimension and basic properties

Prove `𝔠_X` is pure of stack-dimension zero and its abelian hull is `𝔑_X`. Prove that
`X` is a local complete intersection exactly when `𝔠_X` is a vector-bundle stack; in that
case `𝔠_X = 𝔑_X`. Prove the smooth specialization `𝔠_X = B T_X` and the product formula
for finite-type stacks (Behrend–Fantechi Thm. 3.11 and Props. 3.12–3.13, with the
characterization in Prop. 3.12 restricted to the vector-bundle-stack condition).

*Needs:* §§0.2–0.3, 3.4, 4.4, 5.1–5.3.

### 5.5 Pullback and transitivity

For a smooth morphism `f : X → Y` of Deligne–Mumford stacks, prove the short exact sequence
of cone stacks `B T_{X/Y} → 𝔠_X → f*𝔠_Y` (the smooth case of Behrend–Fantechi Prop. 3.14).
For a local complete intersection morphism, apply the transitivity triangle and Layer 4
to obtain the exact sequence of abelian cone stacks
`h¹/h⁰((L_{X/Y})∨) → 𝔑_X → f*𝔑_Y`. Use Behrend–Fantechi Prop. 2.7, p. 22, and the proof of Prop. 3.14, p. 31. For smooth `f` the cone map has source `𝔠_X` and target `f*𝔠_Y`. The relative base-change cone map is specified in §9.3.
For the Cartier divisor `x+y+z=0` in `Spec k[x,y,z]/(xy,xz,yz)` over `k=ℚ`, check that
the map of intrinsic cones to the pullback of the base cone misses a point on the
origin fibre, so lci alone does not give the short exact sequence of cones.

*Needs:* §§3.3–3.4, 4.5, 5.1–5.4.

**Gate.** Recomputing `𝔠_X` from two unrelated atlases gives canonically equivalent closed cone
substacks of `𝔑_X`, and the comparison satisfies the cocycle condition rather than merely
existing noncanonically.

### Examples

**Checks.**

- On a smooth stack the normal sheaf and cone are both the classifying stack of the tangent bundle.
- On the dual numbers the normal sheaf and cone agree by the regular hypersurface presentation.
- On Spec k[x,y]/(x²,xy), equality of the normal sheaf and cone holds without the vector-bundle-stack condition.

### Dependencies

Layers 0, 1, 3 and 4.

## Layer 6: obstruction theories and their deformation meaning

### 6.1 Obstruction theories

For `E` satisfying the Layer 4 condition `Hⁱ(E)=0` for `i>0` with coherent `H⁰(E)` and
`H⁻¹(E)`, define an obstruction theory `φ : E → L_X` by the two cohomological conditions
`H⁰(φ)` is an isomorphism and `H⁻¹(φ)` is an epimorphism. Prove this is equivalent to the
induced map `𝔑_X → h¹/h⁰(E∨)` being a representable closed immersion (Behrend–Fantechi
Def. 4.4 and Thm. 4.5).

**API.**

- Construct the cohomological tests on `H⁰` and `H⁻¹` for a map to the cotangent complex.
- Transport the tests under isomorphism of theories and compare them with the square-zero lifting criterion.

*Needs:* §§3.1–3.4, 4.4–4.5, 5.1.

**Checks.**

- The identity on the cotangent complex is an obstruction theory.
- On a smooth scheme, adding a coherent locally free sheaf in degree `−1` to the cotangent complex still gives an obstruction theory by projection.
- On a point, the zero map from an infinite direct sum in degree `−1` fails the coherence condition.

### 6.2 Obstruction cone

Define the obstruction cone as the image of `𝔠_X` in `h¹/h⁰(E∨)` and prove it is a closed
pure-zero-dimensional cone stack. Prove invariance under isomorphism of obstruction theories
in the derived category.

Behrend–Fantechi, note after Def. 4.4, p. 34, gives this cone embedding.

**API.**

- Send the intrinsic normal sheaf and its cone to the abelian cone stack of the obstruction complex.
- Identify the obstruction cone as the image of the closed cone embedding.

*Needs:* §§4.4–4.5, 5.1–5.3, 6.1.

**Checks.**

- The identity theory gives the original intrinsic cone.
- On a smooth curve the canonical theory gives `B T_X`.
- Adding an obstruction line to the canonical theory embeds the original cone along the zero section of the new line.

### 6.3 Lifting criterion

Connect the definition to square-zero deformation theory. For `g : T → X` and an extension
`T ↪ T̄` with ideal `J`, identify the obstruction class obtained from `E`; prove it vanishes
exactly when a lift exists and identify the lift groupoid with the corresponding torsor of
trivializations of the cone-stack obstruction.

Source: Behrend–Fantechi Thm. 4.5.

*Needs:* §§3.5, 6.1–6.2.

### 6.4 Perfect obstruction theories

Define perfect obstruction theories by amplitude `[-1,0]`, prove their obstruction targets
are vector-bundle stacks, and define virtual rank. Prove étale pullback of absolute theories and external direct sum over the field.
For smooth absolute pullback use a compatible theory with the relative tangent
term as in §8.1. The perfectness, cone and product inputs are Behrend–Fantechi
Def. 5.1, p. 37, Prop. 2.4, p. 20, and Prop. 5.7, p. 41.

**API.**

- Identify the abelian cone stack with a vector-bundle stack for a perfect theory.
- Pull back absolute perfect obstruction theories along étale morphisms.

*Needs:* §§3.2–3.4, 4.4, 6.1.

**Checks.**

- The pullback of the zero theory on a point to the affine line fails the degree-zero isomorphism.
- The canonical theory on a smooth curve has virtual rank one.
- Adding a rank-two bundle in degree minus one lowers its virtual rank to minus one.

### 6.5 Global two-term resolutions

Define existence of a global two-term resolution and show it is stable under the pullbacks,
external sums, and comparison constructions used below (Behrend–Fantechi Def. 5.2,
p. 38, Props. 5.7 and 7.2, pp. 41, 50). Keep global resolvability separate from perfectness.

**API.**

- Compare resolutions by roofs of chain quasi-isomorphisms.
- Identify the induced presentations and virtual ranks after restriction and the addition of a contractible summand.

*Needs:* §§3.2, 4.3, 6.4.

**Checks.**

- A line bundle in degree zero has a global resolution with zero degree-minus-one term.
- An acyclic identity summand can be added to any global resolution.
- Base change of a globally resolved vector bundle preserves its rank and resolution.

### 6.6 Curvilinear obstructions

At `p ∈ X(k)`, prove that the coarse space `N_p` of `p^*𝔑_X` is a universal
obstruction space for deformations over local Artinian `k`-algebras with residue field `k`.
Assume `k` is algebraically closed for the curvilinear criterion. There is a
deformation centred at `p` over `k[t]/(t^m)` with obstruction `v ⊗ t^m`
to lifting along `k[t]/(t^(m+1)) → k[t]/(t^m)` for some `m ≥ 1` exactly when
`v` belongs to the coarse cone `C_p` of `p^*𝔠_X`. Here the obstruction lies
in `N_p ⊗ₖ (t^m)/(t^(m+1))` (Behrend–Fantechi Lemma 4.6 and Prop. 4.7,
pp. 36–37).

*Needs:* §§5.3, 6.2–6.3.

**Checks.**

- At the origin of `Spec k[x,y]/(x²+y², x³)`, the two equations form a
  regular sequence with zero linear terms, so `C_p = N_p = k²` in their
  coordinates. Over `ℂ`, the arc `(t, it + t³)` gives `x²+y² = 2it⁴ + t⁶`
  and `x³ = t³`, so the obstruction at `m = 3` is `(0,1) ⊗ t³`.
  Over `ℝ`, a deformation represented by `(α,β)` with
  `ord(α²+β²) = 2 min(ord α, ord β) ≥ m` has `ord(α³) ≥ 3m/2 > m`.
  Every curvilinear obstruction over `ℝ` has second coordinate zero.

### Examples

**Checks.**

- The identity on a smooth cotangent complex is a perfect obstruction theory.
- The direct sum of that complex with a vector bundle in degree −1 is also a perfect obstruction theory, with rank lowered by the bundle rank.
- The zero map from an infinite-dimensional vector space in degree −1 on a point fails coherence.

### Dependencies

Layers 3–5.

## Layer 7: construction and independence of the virtual class

### 7.1 The resolved cone

Let `φ : E → L_X` be perfect of constant virtual rank `n`, and choose a global resolution
`F• = [F⁻¹ → F⁰] ≃ E`. Form the vector-bundle stack
`𝔈 = h¹/h⁰(E∨)`, the vector bundles `F₀=(F⁰)∨`, `F₁=(F⁻¹)∨`, and the closed cone
`C(F•) = 𝔠_X ×_𝔈 F₁ ↪ F₁`.

Behrend–Fantechi Def. 5.2, p. 38, defines the resolved cone.

**API.**

- Compute the resolved cone by fibre product with the degree-one bundle.
- Identify the smooth projection to the intrinsic cone with its degree-zero bundle torsor.

*Needs:* §§4.2–4.4, 5.3, 6.2, 6.4–6.5.

**Checks.**

- For the point with zero theory the resolved cone is the point.
- For the smooth affine line with its canonical theory the degree-one dual bundle is zero and the resolved cone is the affine line itself.
- For a smooth scheme with obstruction bundle, the resolved cone in that bundle is its zero section.

### 7.2 Zero-section formula

Prove `C(F•) → 𝔠_X` is smooth of relative dimension `rank F₀`, hence `C(F•)` is pure of
dimension `rank F₀`. Define
`[X,φ]vir = 0_F₁^![C(F•)]` and verify that its dimension is
`rank F₀-rank F₁ = rank E = n` (Behrend–Fantechi Def. 5.2).
Write `cl_X(F•)` for this expression with the two-term resolution specified.
Section 7.3 supplies independence of the resolution for the public class.

**API.**

- Identify the relative dimension of the projection of the resolved cone to the intrinsic cone.
- Apply zero-section Gysin and compute the output degree as the rank difference.

*Needs:* §§0.2, 2.4, 5.4, 7.1.

**Checks.**

- The canonical theory on a pure-dimensional smooth scheme gives its fundamental class.
- The canonical theory on the dual numbers gives twice the point class.
- The zero section of a line bundle on a smooth projective curve yields the first Chern class capped with the curve class.

### 7.3 Independence of resolution

For a separated finite-type Deligne–Mumford stack with the resolution property, take
a roof representing the derived isomorphism between the dual complexes `[F₀ → F₁]`
and `[H₀ → H₁]`. Resolve the apex by finite-rank vector bundles in degrees at most
one and truncate to degrees zero and one. Its degree-zero cokernel is locally free
by the Tor amplitude. Add the contractible summands `[F₀ = F₀]` and `[H₀ = H₀]`
to the common complex, using the given differentials in degree one. The resulting
`[K₀ → K₁]` maps to both dual complexes by degreewise surjective chain quasi-isomorphisms.
For `α : K₁ → F₁`, identify the cone in `K₁` with the smooth pullback of the cone
in `F₁`, and likewise over `H₁`. Apply the zero-section identity
`0_{K₁}^! α^* = 0_{F₁}^!` on Chow groups (Behrend–Fantechi Prop. 5.3).
Deduce invariance under derived isomorphism of theories and equivalence of stacks.

*Needs:* §§2.4, 3.2, 6.5, 7.1–7.2.

**Checks.**

- For the zero complex over a point, compare it with `[k = k]`. The comparison bundle
  projects from `𝔸¹` to the zero bundle, so the pullback of `[pt]` is `[𝔸¹]` and
  its zero-section Gysin class is `[pt]`. The map in the opposite direction is
  the origin immersion and does not give smooth pullback.

### 7.4 Public construction

Define the class noncomputably from the mere existence of a global resolution, with the
independence theorem as its choice-independence proof. Also expose a theorem evaluating the
intrinsic definition using any supplied resolution, so downstream proofs can calculate.

**API.**

- Evaluate the public class on any supplied two-term resolution.
- Transport the class along equivalences of stacks and isomorphisms of obstruction theories.

*Needs:* §§7.1–7.3.

**Checks.**

- For the dual numbers with their cotangent theory, the zero-dimensional class is `2[pt]` using any global resolution.

### 7.5 Obstruction sheaf formulas

Prove the no-obstruction theorem: if `H⁻¹(E)=0` and `H⁰(E)` is locally free, then `X` is
smooth and `[X,φ]vir=[X]`. If `X` is smooth with locally free obstruction
sheaf `Ob = H¹(E∨)`, prove `[X,φ]vir = c_top(Ob) ∩ [X]` (Behrend–Fantechi Props. 5.5–5.6).

*Needs:* §§2.3–2.4, 6.1, 7.1–7.4.

### 7.6 Local complete intersections and products

For a pure-dimensional local complete intersection, prove that the canonical obstruction theory `L_X → L_X`
is perfect, is globally resolvable whenever a global smooth embedding supplies the resolution,
and gives the ordinary fundamental class (Behrend–Fantechi, example following Prop. 5.3).
For `(X,E)` and `(Y,F)` as in §7.3, form the external sum perfect obstruction theory
`E ⊞ F → L_{X×Y}` with the external sum resolution. The product has the resolution
property by Gross, *Tensor generators on schemes and stacks*, Theorem A
(i) ⇔ (iii). In the quotient presentations `[U/GL_n]` and `[V/GL_m]`,
induce the action along the block embedding `GL_n × GL_m ↪ GL_(n+m)`.
The resulting presentation is `[(U×V) ×^(GL_n×GL_m) GL_(n+m) / GL_(n+m)]`.
Over the torsor `GL_(n+m) → GL_(n+m)/(GL_n×GL_m)`, the associated bundle
with fibre `U×V` is a product. Quasi-affineness descends along this torsor.
The base is affine: identify an ordered complementary decomposition with its
projection onto the first summand and take the open and closed rank-`n`
locus in the affine scheme of idempotent matrices. Prove
`[X×Y,E⊞F]vir = [X,E]vir × [Y,F]vir` in `A_{rk E + rk F}(X×Y)_ℚ`
(Behrend–Fantechi Prop. 5.7).

*Needs:* §§2.2–2.4, 3.4, 5.4, 7.1–7.4.

### 7.7 Virtual degree

For proper `X` and virtual dimension zero, define `deg [X,φ]vir ∈ ℚ` and prove invariance under
equivalence of proper Deligne–Mumford stacks (Vistoli (3.6)(ii)–(3.7), p. 635, for
pushforward along `X → Spec k`).

*Needs:* §§2.1–2.2, 7.4.

**Checks.**

- The dual numbers with their cotangent theory have virtual degree two. For `BC₂` the canonical theory gives degree `½`.

### Examples

**Checks.**

- Adding an acyclic summand to a chosen global resolution preserves the class.
- A smooth scheme with its canonical theory gives its ordinary class.
- The dual numbers give twice the point class. A zero section on a smooth scheme gives the top Chern class capped with its fundamental class.

### Dependencies

Layers 2 and 6.

## Layer 8: compatible pullback and functoriality

### 8.1 Compatible theories

Let `X′ = X ×_Y Y′`, `u : X′ → X`, `g : X′ → Y′`, and let `v : Y′ → Y` be a
lci morphism with finite unramified diagonal and constant virtual relative
dimension. Take separated finite-type Deligne–Mumford endpoints `X,X′` with
perfect theories `E,F` of constant rank and two-term resolutions `E•,F•`.
Use §7.2 for evaluation on these resolutions and §7.3 for the public
classes when the endpoints have the resolution property. A compatibility
datum over `v` is a morphism of distinguished triangles from
`u^*E → F → g^*L_{Y′/Y} → u^*E[1]` to
`u^*L_X → L_{X′} → L_{X′/X} → u^*L_X[1]` that extends the obstruction-theory
maps and the relative cotangent comparison (Behrend–Fantechi Def. 5.8, p. 41).
Derive the exact sequence of vector-bundle stacks used in the cone comparison.

**API.**

- Give the three comparison maps and their commutative triangle squares.
- Pass to the exact sequence of vector-bundle stacks by duality and the amplitude criterion.

*Needs:* §§3.3–3.4, 4.5, 6.4–6.5.

**Checks.**

- The identity square has comparison maps `(id,id,0)` on the base, total and zero relative terms.

### 8.2 Smooth pullback

Under §8.1, if `v` is smooth, use the flat orientation of §2.5. On given
two-term resolutions `E•,F•`, identify the pulled-back intrinsic and obstruction
cones and commute flat pullback with zero-section Gysin to prove
`v^! cl_X(E•) = cl_X′(F•)`. This includes the direct sum resolution of the
canonical smooth pullback theory in §8.4. By §7.3 this gives
`v^![X,E]vir = [X′,F]vir` for the public classes (Behrend–Fantechi
Prop. 5.10(1), p. 42).

*Needs:* §§2.2–2.5, 5.5, 7.1–7.4, 8.1.

### 8.3 Regular-immersion pullback

Under §8.1, if `v` is a regular local immersion of smooth stacks, prove
`v^! cl_X(E•) = cl_X′(F•)` on the supplied resolutions using the rational
equivalence and restricted tangent invariance of §2.5. Descend the actual
cycle and rational-function data through the tangent and resolution bundle
actions, then compare the resolved cones and apply zero-section Gysin as
in §7.2. Under §7.3, identify these evaluations with the public virtual
classes (Behrend–Fantechi Prop. 5.10(2), pp. 42–44).

*Needs:* §§2.4–2.5, 5.3, 7.1–7.3, 8.1.

### 8.4 Functoriality

Under §8.1, assume that `Y′` and `Y` are smooth with finite unramified
diagonals over `k`, and that `Y′` is of finite type. Factor `v` by its graph
and the smooth projection, and write `M = Y′ × X` for the middle space after
base change. It is separated, finite type and Deligne–Mumford. Work on the
open and closed loci of constant smooth relative dimension of the projection
and combine the evaluations using the direct sum of their Chow groups. For the
smooth projection evaluate §7.2 on the resolution
`[pr_X^*E⁻¹ → pr_X^*E⁰ ⊕ pr_{Y′}^*Ω_{Y′}]` of the direct sum theory on `M`,
using zero in the new summand of the differential. Apply §8.2 and the
regular-immersion comparison of §8.3 to this fixed evaluation.
Use §7.3 at the endpoints to conclude `v^![X,E]vir = [X′,F]vir`
(Behrend–Fantechi Prop. 5.10(2), pp. 42–44).

The graph comparison is made on affine étale charts of `X′`. Set
`P = g^*Ω_{Y′}` and `K = fib(u^*E → u^*L_X)`. The obstruction to lifting
`P → g^*L_{Y′/Y}` to `F`, compatibly with the canonical map
`P → L_{X′}`, lies in `Ext¹(P,K)`. This group vanishes on those charts:
`P` is a vector bundle and `K` has cohomology only in degrees at most minus one.
On each chart use the compatible lift, whose homotopy class is unique with the
comparison fixed because `Ext⁰(P,K)=0`. Use it to form the graph comparison of
§8.3 on the chart. On refinements prove agreement of the actual rational equivalence
data, using their tangent invariance and smooth base change in §2.5, and descend the
cycle supports and rational functions to the global resolved cones before taking
their Chow classes.

For a smooth conic `C ↪ ℙ²`, the graph `C ↪ C × ℙ²` has conormal
`Ω_{ℙ²}|_C` of rank two and the projection to `ℙ²` has relative cotangent bundle
pulled back from `Ω_C` of rank one. The composite has virtual rank `1−2=−1`
and conormal line `𝒪_C(−2)` in degree minus one.

*Needs:* §§2.5, 3.1, 3.3, 6.1, 7.2–7.3, 8.1–8.3.

### 8.5 Coherence

For successive squares over `v : Y′ → Y` and `w : Y″ → Y′`, take compatible
data for `E,F` over `v` and for `F,G` over `w`. Assume all three endpoints
satisfy §7.3. When each square satisfies §8.2 or §8.4, use the bivariant composition law
`(v∘w)^! = w^!v^!` to obtain `(v∘w)^![X,E]vir = [X″,G]vir`.
For products of such squares prove agreement with the exterior-product formula of
§7.6. Transport these equalities when a square or a compatibility triangle is
replaced by an isomorphic one.

*Needs:* §§2.5, 7.3, 7.6, 8.1–8.4.

### Examples

**Checks.**

- Flat extension of the ground field commutes with the class.
- For the origin `i : pt ↪ 𝔸¹` and canonical smooth theories, the adjusted pullback theory is zero and the virtual class is `[pt]`, agreeing with `i^![𝔸¹]`.
- The projection `BC₂ × BC₂ → BC₂` has fibre `BC₂`, so it is a smooth
  morphism with finite unramified diagonal. Its flat orientation takes
  `[BC₂]` to `[BC₂ × BC₂]`, of degree `1/4`.
- For the successive smooth projections `𝔸² → 𝔸¹ → pt`, the two flat
  pullbacks take `[pt]` first to `[𝔸¹]` and then to `[𝔸²]`, the same
  value as pullback along the composite.

### Dependencies

Layers 2, 5 and 7.

## Layer 9: the relative intrinsic cone and virtual class

### 9.1 Relative intrinsic cone

For `f : X → Y` of relative Deligne–Mumford type, define
`𝔑_{X/Y} = h¹/h⁰((L_{X/Y})∨)` and construct `𝔠_{X/Y}` on smooth charts of the target,
using local closed embeddings into schemes smooth over those charts and descending the
cone along their common refinements. For `Y` pure of dimension `d`, prove purity of
`𝔠_{X/Y}` of dimension `d` (Behrend–Fantechi §7).

**API.**

- Compute the relative normal sheaf from the dual relative cotangent complex.
- Present the relative cone on a chart by its normal cone and the relative tangent action, with coherent comparison under refinements.

*Needs:* §§0.2, 1.5–1.6, 3.3, 4.4, 5.1–5.3.

**Checks.**

- For a smooth morphism the cone is `B T_{X/Y}`.
- For a regular closed immersion the cone is the normal bundle.
- For the identity map the cone is the zero cone.

### 9.2 Relative virtual class

Define relative obstruction theories `E → L_{X/Y}`, perfectness, global resolution, and
constant virtual rank as in the absolute case. For separated finite-type
Deligne–Mumford `X`, evaluate the relative cone on a supplied resolution of `E`
by the same zero-section Gysin formula as §7.2, with grading `d + rank E`.
With the resolution property, apply the relative version of §7.3 to obtain
`[X/Y,φ]vir ∈ A_{d+rank E}(X)_ℚ`.

For a cartesian base change of a relative theory, construct the map from the
derived pullback of the theory to the new relative cotangent complex. Prove the
obstruction-theory conditions using the isomorphism on degree zero and surjection
in degree minus one for the cotangent base-change map. Behrend–Fantechi
Prop. 7.2, p. 50, treats the flat and regular-immersion applications.

**API.**

- Evaluate the relative class by a resolved cone and zero-section Gysin.
- Compare evaluations under change of resolution and identify the absolute class over the field.
- Construct the relative theory under cartesian base change and compare its cotangent map.

*Needs:* §§6.1–6.5, 7.1–7.4, 9.1.

**Checks.**

- For the identity of a separated smooth scheme the relative class is its fundamental class.
- For `pt → B𝔾_m` the relative rank one cancels base dimension minus one.
- For the identity square over the plane divisor `xy=0` the class is the sum of the axes.

### 9.3 Flat base change

For a cartesian base change `Y' → Y`, construct
`𝔠_{X'/Y'} → 𝔠_{X/Y} ×_Y Y'`; prove it is a closed immersion in general and an equivalence
for flat base change (Behrend–Fantechi Prop. 7.1).

Let `u : X′ → X` be the projection and let `v : Y′ → Y` be flat of pure relative
dimension with finite unramified diagonal. Assume that `Y′` is pure-dimensional
and that `X′` is separated, finite type, Deligne–Mumford and has the resolution
property. Pull the global
resolution back along `u` and prove
`v^![X/Y,φ]vir = [X′/Y′,u^*φ]vir` using the flat bivariant orientation of §2.5
(Behrend–Fantechi Prop. 7.2(1), p. 50).

*Needs:* §§2.2–2.5, 6.4, 9.1–9.2.

**Checks.**

- The flat morphism `B𝔾_m → Spec k` has base change `X′=B𝔾_m` for `X=Spec k`; the resulting source is Artin and the virtual Chow-class formula does not apply.

### 9.4 Regular base change and formulas

For `v : Y′ → Y` a representable regular local immersion of smooth algebraic
stacks of constant dimension, put `X′ = X ×_Y Y′` and `u : X′ → X`. Assume
that `X′` is separated finite type Deligne–Mumford with the resolution property.
Apply deformation to the normal cone and the rational equivalence of §2.5 to prove
`v^![X/Y,φ]vir = [X′/Y′,u^*φ]vir` (Behrend–Fantechi Prop. 7.2(2), p. 50).
The pulled-back resolution supplies the resolution of `u^*φ`.
Prove the relative no-obstruction and obstruction-bundle formulas over a smooth
base and the product formula (Props. 7.3–7.4).

*Needs:* §§1.5, 2.5, 7.5–7.6, 9.1–9.2.

### 9.5 Relative functoriality

Over a pure-dimensional algebraic base `Y` let `v : Z′ → Z` be lci with finite
unramified diagonal and constant virtual relative dimension. Assume `Z′` and `Z`
have finite unramified diagonals over `Y`. Write `X′ = X ×_Z Z′`, `u : X′ → X`,
and `g : X′ → Z′`. Let `E,F` be relative perfect obstruction theories for
`X/Y,X′/Y` respectively, with resolutions `E•,F•` satisfying the class
hypotheses of §9.2. Define
compatibility over `v` by a morphism from the distinguished triangle
`u^*E → F → g^*L_{Z′/Z} → u^*E[1]` to
`u^*L_{X/Y} → L_{X′/Y} → L_{X′/X} → u^*L_{X/Y}[1]`, with the relative cotangent
map as its third component.

Prove `v^![X/Y,E]vir = [X′/Y,F]vir` when `v` is smooth, using the relative cone
comparison. When `Y` is smooth over `k`, both `Z,Z′` are smooth over `Y`,
and `Z′ → Y` is of finite type, prove the same formula by factoring through the
graph over `Y` and smooth projection. The intermediate `Z′ ×_Y X` is separated
finite type Deligne–Mumford. Evaluate its class on the direct sum resolution
formed from the pullback of `E•` and the pullback of `Ω_{Z′/Y}` in degree zero.
Apply the fixed-resolution comparison of §8.4 with `g^*Ω_{Z′/Y}` and the
relative formula of §9.2. These cases use Behrend–Fantechi Prop. 7.5, p. 51,
with smooth `Y` in the graph case for the tangent action of §2.5. Over
`Y = Spec k` identify the relative class with the absolute class.

*Needs:* §§2.5, 8.1–8.5, 9.2–9.4.

### 9.6 Pullback from smooth stacks

In a cartesian diagram

```text
X --j--> V
|g       |h
v        v
Y --i--> W
```

with `V` and `W` smooth and `i,j` local immersions, assume that `h` has unramified diagonal. Prove that
`j^*L_{V/W} → L_{X/Y}` is a relative perfect obstruction theory. If `i` is also a regular
local immersion and the relative class hypotheses hold, prove that the resulting virtual class is the
zero-section intersection of `C_{X/V}` in `g^*N_{Y/W}`. These are the separate hypotheses and
conclusions of Behrend–Fantechi Example 7.6.

*Needs:* §§1.5, 3.3–3.4, 6.4, 9.1–9.4.

### Examples

**Checks.**

- Over Spec k the relative construction gives the absolute class.
- For a point over the classifying stack of the multiplicative group, the base dimension and relative rank cancel.
- For the identity square over the regular divisor xy=0 in the affine plane, the construction gives the sum of the two axis classes.

### Dependencies

Layers 1–8.

## Acceptance criteria and worked examples

Build these examples with the layers. They are tests of signs, descent, stabilizer factors, and
the distinction between actual and virtual dimension.

- **Affine normal cone.** For `X = Spec(B/I) ↪ Spec B`, compute
  `C_{X/B} = Spec_X(⊕ I^m/I^{m+1})` and `N_{X/B}=Spec_X Sym(I/I²)`. For a regular sequence the
  comparison is an isomorphism. As a strict nonregular test, take
  `B=k[x,y]/(xy)` and `I=(x,y)`: the normal cone is `Spec k[a,b]/(ab)`, a proper closed subcone
  of the normal sheaf `Spec k[a,b]`.
- **Smooth schemes and stacks.** For smooth `X`, verify
  `𝔑_X = 𝔠_X = B T_X` and the canonical obstruction theory yields `[X]`. For a finite étale
  group `G`, verify the same statement on `BG` and obtain its rational fundamental class.
- **Quotient descent.** If a finite étale group `G` acts on `U`, identify
  `𝔠_[U/G]` with `[𝔠_U/G]` equivariantly and show that a `G`-equivariant obstruction theory on
  `U` gives the descended virtual class on `[U/G]` with the correct stabilizer weighting.
- **Zero locus of a section.** For a section `s` of a rank-`r` vector bundle `V → M` on a
  smooth `m`-fold, give its zero scheme the standard obstruction theory
  `[V∨|_X → Ω_M|_X]`. Prove the virtual dimension is `m-r`, its virtual class is the refined
  zero-section pullback, and its pushforward to `M` is `c_r(V)∩[M]`. When `s` is regular this
  is `[X]`; when `s=0`, the underlying scheme remains `M` while the virtual class is
  `c_r(V)∩[M]`.
- **Resolution independence.** Add an acyclic vector-bundle summand `[K ≅ K]` to a global
  resolution. Compute both cone presentations and prove the zero-section classes agree. This is
  the smallest test of Proposition 5.3.
- **Products.** Check the class of the product of two zero loci equals the exterior product of
  their virtual classes and that virtual dimensions add.
- **Flat and regular base change.** Test flat field extension and the pullback along a regular
  divisor. The two routes—base-changing the obstruction theory first or applying the bivariant
  class to the virtual cycle—must agree.
- **A fibre of a smooth-ambient morphism.** For a fibre product of smooth stacks as in the final
  Layer 9 item, compute the relative virtual class both from `j^*L_{V/W}` and from the ordinary
  normal cone; prove equality.
- **Proper virtual dimension zero.** On a proper zero-dimensional scheme which is a local
  complete intersection, the degree of the virtual class agrees with the ordinary
  dimension `dim_k Γ(X,𝒪_X) = Σ_x length(𝒪_{X,x}) · [κ(x):k]`, after rationalization.

## Downstream consumers

[AlgebraicGromovWittenTheory](../AlgebraicGromovWittenTheory/README.md) uses Layer 9
over the prestable-curve stack. [StableReductionPartII](../StableReductionPartII/README.md)
uses §§2.1–2.3 and the cap action and projection formula of §2.5 on smooth
Deligne–Mumford stacks.

## Scope and ownership

The supplier roadmaps do not specify stack dimension, the lisse-étale and small étale ringed
sites of a Deligne–Mumford stack and their comparison with the big fppf site, relative spectra and
cones over stacks, or Vistoli's rational Chow and bivariant theory for separated
Deligne–Mumford stacks. DerivedDeRhamCohomology supplies the scheme cotangent complex. This roadmap extends it to
algebraic spaces and stacks and constructs Picard and vector-bundle stacks, the intrinsic
normal cone, obstruction theories, and the virtual fundamental class. The layers above supply exactly these
extensions and then assemble the displayed formula. In particular, this roadmap supplies the
rational Chow groups, proper pushforward and Chern classes on separated smooth Deligne–Mumford
stacks used in StableReductionPartII. SchemeAndStackFoundations owns the underlying scheme
intersection theory. [EquivariantIntersectionTheory](../EquivariantIntersectionTheory/README.md)
Layer 2 owns the integral Edidin–Graham groups `A^G_*(U)` of quotient stacks `[U/G]`.
Layer 2 here constructs Vistoli’s rational Chow groups for separated Deligne–Mumford stacks.
The comparison with the rationalized Edidin–Graham groups is outside this roadmap’s scope.

This roadmap constructs the classical Chow-valued Behrend–Fantechi class and its relative
version. It does not construct a particular moduli stack of stable maps or sheaves, prove that
such a moduli stack is proper, or derive Gromov–Witten or Donaldson–Thomas invariants. Those are
downstream projects which must separately build the moduli object and its perfect obstruction
theory.

It also does not remove the global-resolution hypothesis by developing Chow groups for arbitrary
Artin vector-bundle stacks; construct virtual structure sheaves in `K`-theory; introduce derived
algebraic stacks; or build cosection-localized, reduced, logarithmic, equivariant, or symmetric
virtual cycles. Those constructions are outside this roadmap. The intrinsic cone, obstruction
theory, and classical class remain separate objects, and the global resolution appears as a
premise only at the Chow-valued construction step.

## Exact supplier contracts

The dependency manifests pin Mathlib and Tau Ceti. This roadmap uses the APIs at those pins. The shared Tau Ceti roadmaps below
own the foundational carriers; this roadmap imports their results and does not define competing
scheme-level versions.

### From Mathlib

- **Descent and fibred-category foundations.** `CategoryTheory.Functor.IsFibered`, the
  Grothendieck construction, bicategories and pseudofunctors, descent data, and
  [`Pseudofunctor.IsStack`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Sites/Descent/IsStack.html#CategoryTheory.Pseudofunctor.IsStack)
  are present. The latter permits category-valued fibres; use `StackInGroupoids` from
  `SchemeAndStackFoundations` §1.18 for the groupoid-valued condition.
- **Sites of schemes.** Mathlib has the big étale, fppf, and fpqc topologies on `Scheme`, proves
  subcanonicity, and has small Zariski and étale sites
  (`AlgebraicGeometry/Sites/{Etale,Fpqc,Small}.lean`). These are the base sites for the stack
  layer, not themselves algebraic stacks or their lisse-étale sites.
- **Schemes and morphism properties.** Schemes, pullbacks, fibres, open and closed immersions,
  smooth, étale, unramified, flat, proper, finite-presentation, quasi-compact, separated, and
  descent/base-change APIs are available under `Mathlib/AlgebraicGeometry/`.
- **Sheaves of modules.** `Scheme.Modules` is an abelian category with pullback and pushforward.
  Mathlib defines quasi-coherent and finite-presentation sheaves locally by presentations and
  proves substantial affine-cover and pushforward results. The Tau Ceti roadmaps below extend this
  input to the finite-locally-free, relative-spectrum, and stack-level packages used here.
- **Homological algebra.** Mathlib has homological and homotopy categories, the triangulated
  derived category of an abelian category, bounded variants, Ext, derived functors, shifts,
  truncations, and distinguished triangles. `EnhancedDerivedSheaves` §0.3 and E1.8 specify
  derived tensor, internal Hom and perfect complexes; `DerivedModuleAlgebra` §0.4 specifies
  the affine cotangent complex. This roadmap extends the required geometry to stacks.
- **Kähler and presentation-level cotangent theory.** `RingTheory/Kaehler/*` and
  `RingTheory/Extension/Cotangent/*` contain Kähler differentials and the naive complex
  `I/I² → S ⊗ Ω`, together with functoriality and flat-base-change results. This is an affine
  input and a test oracle; it is not Illusie's cotangent complex on a scheme or stack.
- **Ideals, graded algebra, and `Proj`.** Ideal sheaves and closed subschemes, graded algebras,
  projective spectra, and `reesAlgebra` are present. They do not form
  the conormal algebra, relative normal cone, blowup, or deformation-to-the-normal-cone API.
- **Raw scheme cycles.** `AlgebraicGeometry.AlgebraicCycle` gives locally finite functions on
  scheme points with quasi-compact pushforward.

### From Tau Ceti

- Tau Ceti supplies
  `TauCeti.AlgebraicGeometry.Chow.ChowGroup` and
  `TauCeti.AlgebraicGeometry.Chow.ChowGroup.pushforward` for closed immersions of locally
  Noetherian schemes,
  as well as `SchPseudofunctor` and `Spaces.IsAlgebraicSpace`. The remaining scheme Chow and
  Gysin theory is owned by `SchemeAndStackFoundations` Layer 5.

- For schemes, use `TauCeti.AlgebraicGeometry.relativeSpec` with `relativeSpecHomIso`
  and `relativeSpecBaseChangeIso` from `RelativeSpec/Functor.lean`,
  `RelativeSpec/UniversalProperty.lean` and `RelativeSpec/BaseChange.lean`.
  Use `gradedRelativeSpecEquiv` from `RelativeSpec/Graded.lean` and
  `gradedSymmetricAlgebra` from `Modules/Quasicoherent/GradedAlgebra/SymmetricAlgebra/Basic.lean`.
- Use `FiniteLocallyFreeSheaf` and `GeometricVectorBundle` from
  `VectorBundle/FiniteLocallyFree.lean` and `VectorBundle/Geometric.lean`.
  Use `AlgebraicGeometry.Scheme.IdealSheafData.blowup` from `Blowup/IdealSheaf.lean`.

### From other Tau Ceti roadmaps

- [`SchemeAndStackFoundations`](../SchemeAndStackFoundations/README.md) Layer 1 owns descent,
  algebraic spaces, stacks in groupoids, algebraic and Deligne–Mumford stacks, representable
  morphisms, 2-fibre products, quotient stacks, and quasi-coherent modules on stacks. Its Layer 5
  owns dimension-graded cycle groups, rational equivalence, Chow groups, Chern classes, normal
  cones, deformation to the normal cone, and refined Gysin maps for schemes locally of finite
  type over a field.
- [`AlgebraicVectorBundles`](../AlgebraicVectorBundles/README.md) Layers 1–3 supply
  stalk comparisons and strong monoidality of module pullback, flat base change for internal Hom,
  and pullback comparisons for symmetric and exterior powers. Its L1A–L2B refer to the
  Tau Ceti declarations above.
- [`DerivedModuleAlgebra`](../DerivedModuleAlgebra/README.md) §§0.1–0.17 and 0.25 own module
  derived tensor, the full cotangent complex of rings, transitivity, base change, localization,
  smooth and regular-quotient computations, and square-zero obstruction classes.
- [`EnhancedDerivedSheaves`](../EnhancedDerivedSheaves/README.md) Layers 0 and E1 own derived
  tensor and internal Hom on ringed sites, enhanced quasicoherent derived sheaves, and perfect
  complexes on schemes. This roadmap uses those constructions on the stack sites supplied above.
- [`DerivedDeRhamCohomology`](../DerivedDeRhamCohomology/README.md) §5.8
  supplies the scheme cotangent complex. Layer 3 identifies its étale realization and supplies
  the algebraic space and stack extensions.
- The [Jacobian challenge](../JacobianChallenge/README.md) owns the line-bundle and divisor lane.
  Tau Ceti's `SchemeWeilDivisor.toAlgebraicCycle` is the codimension-one comparison used by
  `SchemeAndStackFoundations`; this roadmap does not introduce another divisor or line-bundle
  carrier.

## References

- R. Webb, [*The moduli of sections has a canonical obstruction theory*](https://doi.org/10.1017/fms.2022.61),
  Forum Math. Sigma 10 (2022), e78, Appendix B, Example B.8 and the following paragraph
  for the representable cotangent complex.
- A. Kresch, [*Cycle groups for Artin stacks*](https://arxiv.org/abs/math/9810166),
  Invent. Math. 138 (1999), 495–536. See §3.6, Prop. 3.6.3, Cor. 3.6.4, and
  Thm. 2.1.12(vi)–(viii) (arXiv v1 numbering) for the corresponding operations
  on Kresch's groups.
- P. Gross, [*Tensor generators on schemes and stacks*](https://arxiv.org/abs/1306.5418),
  Algebraic Geometry 4 (2017), 501–522, Theorem A (i) ⇔ (iii) for the resolution property.

- A. Kresch, [*Canonical rational equivalence of intersections of divisors*](https://arxiv.org/abs/alg-geom/9710011), Theorem 3.1 for the restricted tangent action.

- K. Behrend and B. Fantechi,
  [*The intrinsic normal cone*](https://doi.org/10.1007/s002220050136), Invent. Math. 128
  (1997), 45–88; [arXiv version](https://arxiv.org/abs/alg-geom/9601010). This is the
  specification (all numbered locators refer to arXiv v1) for cone stacks, `h¹/h⁰`, the intrinsic cone, obstruction theories, the global-
  resolution construction, and the absolute and relative properties.
- A. Vistoli,
  [*Intersection theory on algebraic stacks and on their moduli spaces*](https://doi.org/10.1007/BF01388892),
  Invent. Math. 97 (1989), 613–670, for rational Chow and bivariant theory on
  Deligne–Mumford stacks and the canonical rational equivalence used in functoriality.
- W. Fulton, *Intersection Theory*, 2nd ed., Springer, 1998, Chapters 1–6, for rational
  equivalence, Chern classes, deformation to the normal cone, and refined Gysin maps.
- L. Illusie,
  [*Complexe cotangent et déformations I*](https://doi.org/10.1007/BFb0059052) and II,
  Lecture Notes in Mathematics 239 and 283, for the cotangent complex, transitivity, perfect
  amplitude, and square-zero deformation theory.
- G. Laumon and L. Moret-Bailly, *Champs algébriques*, Ergebnisse der Mathematik 39,
  Springer, 2000, §17 for the cotangent complex and Thm. 16.6 for finite scheme
  covers of Deligne–Mumford stacks.
- P. Deligne and D. Mumford, [*The irreducibility of the space of curves of given genus*](https://doi.org/10.1007/BF02684599),
  Publ. Math. IHÉS 36 (1969), Thm. 4.12, for the scheme cover used by Vistoli.
- The Stacks Project: [algebraic stacks](https://stacks.math.columbia.edu/tag/026N),
  [properties of algebraic stacks](https://stacks.math.columbia.edu/tag/04X8),
  [lisse-étale and flat-fppf sites](https://stacks.math.columbia.edu/tag/08MZ),
  [the cotangent complex](https://stacks.math.columbia.edu/tag/08P5),
  [Chow homology and Chern classes](https://stacks.math.columbia.edu/tag/02P3), and
  [Chow groups of algebraic spaces](https://stacks.math.columbia.edu/tag/0EDR).
