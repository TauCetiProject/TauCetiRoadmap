# Roadmap: ocneanu rigidity

**Summary.** After a choice of bases, a fusion category is described by finitely many numbers. Its
fusion rules say how tensor products of simple objects decompose, and its F-symbols are the matrix
entries of the associativity isomorphisms. Ocneanu rigidity says that when the global dimension is
nonzero, every deformation of these numbers is undone by a change of bases. The roadmap proves it in
cohomological form, extends it to braidings and module categories, and deduces finiteness theorems.

Throughout, `k` is an algebraically closed field of any characteristic. A fusion category over `k`
is a rigid monoidal category that is `k`-linear, abelian and finite semisimple. Its unit object is
simple, its morphism spaces are finite-dimensional, and its tensor product is bilinear. Its global
dimension is the sum of the squared norms of its simple objects up to isomorphism, defined without a
pivotal structure. The category is separable when this sum is nonzero.

Let `F` be an additive `k`-linear monoidal functor from a fusion category `C` to a `k`-linear
monoidal category `D` with finite direct sums and bilinear tensor product, not necessarily rigid or
abelian. The relative centre Z(F) consists of objects `X` of `D` with natural isomorphisms
`X ⊗ F(W) ≅ F(W) ⊗ X` compatible with the monoidal structure of `F`; for `F` the identity it is
equivalent to the centre of `C`. The Davydov–Yetter cohomology `H_DYⁿ(F; X, Y)`, with coefficients
`X`, `Y` in Z(F), is built from natural transformations between tensor products of values of `F`.

The first main theorem is the vanishing theorem: if `C` is separable, then `H_DYⁿ(F; X, Y) = 0`
for all `X`, `Y` in Z(F) and `n ≥ 1`. Separability is needed: for ℤ/p-graded vector spaces in
characteristic `p`, the global dimension is zero and the first cohomology of the identity functor,
with trivial coefficients, is `Hom(ℤ/p, k) ≠ 0`. Following Gainutdinov, Haferkamp and Schweigert,
the proof identifies this cohomology with that of a comonad on Z(F). Dividing an averaging identity
by the global dimension makes every object projective relative to the comonad, which forces
vanishing.

The second main theorem is formal rigidity. Let `C` be separable and `A` a local Artinian
`k`-algebra with residue map to `k`. Every lift of the F-symbols of `C` to `A` comes from the
constant lift by a change of bases reducing to the identity. Two lifts agreeing modulo an ideal `I`
killed by the maximal ideal differ by a factor `1 + θ`, with `θ` a Davydov–Yetter 3-cocycle with
values in `I`. It is a coboundary exactly when the lifts differ by a change of bases congruent to
the identity modulo `I`. Over the constant F-symbols, every lift of the R-symbols of a braiding is
constant, and the symbols of a module category lift only by module changes of bases reducing to
the identity. The same conclusions hold over `k⟦t⟧`.

Formal rigidity yields finiteness through a lemma on orbits. Let a group scheme whose coordinate
ring is a finitely generated domain act on an affine scheme of finite type over an algebraically
closed field. If every lift of a point to a local Artinian algebra is a translate of it, there are
finitely many orbits.

For fusion rules with a duality involution, there are finitely many separable fusion categories
with these rules up to linear monoidal equivalence; for the rules of ℤ/2 in characteristic other
than 2 there are exactly two. Each has finitely many braidings and, for each rank, finitely many
semisimple left module categories with split simples, up to equivalence. The rank of an
indecomposable one is bounded in terms of the fusion rules, so there are finitely many
indecomposable ones. All these categories are defined over the algebraic closure of the prime
field.

In characteristic zero every fusion category is separable, by a theorem of PivotalSpherical. The
last layer removes the hypothesis from the vanishing theorem, from formal rigidity over
Artinian algebras, and from the finiteness theorems and fields of definition.

The roadmap builds on [PivotalSpherical](../PivotalSpherical/README.md), which supplies the
global dimension and the averaging identity for the centre of `C`, extended here to Z(F).
[PresentationsOfMonoidalCategories](../PresentationsOfMonoidalCategories/README.md) supplies
F-symbols, R-symbols and their classification, extended here to module categories.
[SchemeAndStackFoundations](../SchemeAndStackFoundations/README.md) supplies the Artinian
coefficient algebras for deformations.

## How to read the build

Each layer lists numbered targets. A target's *Needs:* clause names what it uses beyond the
supplier contracts; targets of the same layer are listed in dependency order. Checks belong to
their targets; each layer ends with examples and its dependencies. Layers 0–3 construct the
relative centre and the two cochain complexes; Layer 4 proves vanishing; Layers 5–7 build the
deformation and parameter-space theory needed for finiteness in Layer 8 and its characteristic-zero
form in Layer 9.

## Conventions

- **Fusion hypotheses.** "`C` is fusion over `k`" means the following instance list: `[Field k] [IsAlgClosed k] [Abelian C] [Linear k C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C] [RigidCategory C] [IsFiniteSemisimpleCategory C] [Fintype (SimpleClasses C)] [Simple (𝟙_ C)] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]`, as
  instance arguments, not bundled. Scalars `𝟙_ C ⟶ 𝟙_ C` are read in `k` through
  `TauCeti.endAlgEquivOfSimple k (𝟙_ C)`.
- **Separable.** `C` is separable when `normGlobalDim C a ≠ 0`, with `normGlobalDim` the
  squared-norm global dimension of PivotalSpherical 6.2. It takes a family
  `a : ∀ S : SimpleClasses C, S.repr ≅ (S.reprᘁ)ᘁ`, and its value does not depend on `a`
  (PivotalSpherical 6.1). Below, `normGlobalDim C` abbreviates `normGlobalDim C a` for any such
  family. This is a hypothesis on theorems, not a class.
- **Duals.** Right duals are primary: `η_ X Xᘁ : 𝟙_ C ⟶ X ⊗ Xᘁ`, `ε_ X Xᘁ : Xᘁ ⊗ X ⟶ 𝟙_ C`,
  `fᘁ` the right adjoint mate. The image of an exact pairing under a monoidal functor is
  `CategoryTheory.Functor.mapExactPairing`.
- **Centre of a functor.** For a monoidal functor `F : C ⥤ D`, a half-braiding relative to `F` on
  `X : D` is a natural family `β Y : X ⊗ F.obj Y ≅ F.obj Y ⊗ X`, in the direction of Mathlib's
  `HalfBraiding`, compatible with `F`'s tensorator `μ` and unit as in [GHS] (3.7) and (3.9), p. 13.
- **Tensor powers.** The n-fold tensor functor Tₙ(F) : (Fin n → C) ⥤ D sends `(X₀, …, X_{n−1})` to
  `F X₀ ⊗ (F X₁ ⊗ (⋯ ⊗ F X_{n−1}))`, right-nested, with T₀(F) = 𝟙_D.
- **Davydov–Yetter cochains** ([GHS] Definition 3.3, (3.10)–(3.12), p. 14). For X, Y ∈ Z(F) the
  `n`-cochains are the natural transformations
  X ⊗ Tₙ(F)(−) ⟶ Tₙ(F)(−) ⊗ Y. The differential of `f`
  at `(X₀, …, Xₙ)` is

  `(F X₀ ◁ f_{X₁…Xₙ}) ∘ (β^X_{X₀} ▷ …) + ∑_{i=1}^{n} (−1)^i f_{X₀,…,X_{i−1}⊗X_i,…,Xₙ} + (−1)^{n+1} (… ◁ β^Y_{Xₙ}) ∘ (f_{X₀…X_{n−1}} ▷ F Xₙ)`

  The middle terms identify
  `F X_{i−1} ⊗ F X_i` with `F (X_{i−1} ⊗ X_i)` through `μ` and rebracket by `D`'s associators. In
  degree `0` the cochains are `X.1 ⟶ Y.1` and the differential is
  `f ↦ (F X₀ ◁ f) ∘ β^X_{X₀} − β^Y_{X₀} ∘ (f ▷ F X₀)`. Trivial coefficients mean
  X = Y = 𝟙_Z(F).
- **Comonad cochains.** For a comonad `G` on a `k`-linear category and objects `X`, `Y`, the
  complex has `Hom (G^{n+1} X, Y)` in degree `n`: `Hom (-, Y)` applied to the augmented resolution
  of target 2.1, then Mathlib's `alternatingCofaceMapComplex`.
- **Artinian algebras.** An Artinian `k`-algebra means an object `A` of the Artinian coefficient
  category `C_k` of SchemeAndStackFoundations §4.2 (with `Λ = k`), with residue map
  `π : A →ₐ[k] k`. A lift of `P : FSymbols k N` to `A` is `Q : FSymbols A N` with `Q.map π = P`;
  the constant lift is `P.map (algebraMap k A)`.
- **Skeletal conventions** (fusion bases, `F`, `R`, gauges, duality scalars `s_a`, the pentagon)
  are those of PresentationsOfMonoidalCategories, unchanged; Layer 6 extends them to module
  categories.

**Checks.**

- For `F = 𝟭 Vec` and scalar cochains, `δ⁰ = 0`, `δ¹ = id` and `δ² = 0` on the one-dimensional
  cochain spaces, so `δ ≫ δ = 0`.
- Over ℂ, in `Vec(C₂)` with coefficients the unit object with the trivial and the sign half-braiding,
  `δ⁰(1)` at the generator is `1 − (−1) = 2`: the degree-0 differential detects that `1` is not an
  intertwiner.
- For the identity comonad on `Vec`, `X = Y = k`: every cochain space is `k`, and the
  differentials alternate `0, id, 0, …`.

## Layer 0: preliminaries

### 0.1 Tensor powers of a functor

For `F : C ⥤ D` monoidal, Tₙ(F) as in the
conventions, with the isomorphisms Tₙ₊₁(F) ≅ F ⊗ Tₙ(F) and the merge
isomorphisms identifying the component at `(…, X_{i−1} ⊗ X_i, …)` with a restriction of
Tₙ₊₁(F) through `μ` ([GHS] (3.4)–(3.5), p. 12; at arity zero take the value
at `k` of the source's zero-fold tensor functor). For `k`-linear `C` and `D`, assume
`MonoidalPreadditive D` and `MonoidalLinear k D`; if `F` is `k`-linear, the tensor-power functor
is `k`-linear in each slot. *Needs:* Mathlib `Functor.pi`, `MonoidalPreadditive`, `MonoidalLinear`.

**Checks.**

- in `Vec` with `F = 𝟭`, objects of dimensions `2, 3`: the tensor functor in arities `0, 1, 2` has
  dimensions `1, 2, 6`, detecting a zero-fold tensor incorrectly set to zero.
- Merging three vector spaces has dimension `(2·3)·4 = 2·(3·4) = 24`.
- Additivity in a slot gives `(2 + 3)·4 = 2·4 + 3·4 = 20`, while a constant functor does not.
- With direct sum as tensor on finite-dimensional vector spaces and `F = id`, fixing the
  second slot at `k` sends the first-slot zero map to `diag(0,1) ≠ diag(0,0)`; this monoidal
  structure fails the tensor-linearity hypotheses.

### 0.2 Natural transformations on semisimple products

Let `C₀, …, C_{n−1}` be abelian, finite
semisimple and `k`-linear with split simples, and `Φ Ψ : (∀ i, C_i) ⥤ D` be `k`-linear in each
variable. Restriction to tuples of `SimpleClasses` representatives is a `k`-linear equivalence
`(Φ ⟶ Ψ) ≃ₗ[k] ∏ s, (Φ.obj (repr ∘ s) ⟶ Ψ.obj (repr ∘ s))`. Linearity, not just additivity, is
needed. Corollary: Davydov–Yetter cochain spaces are finite-dimensional when `D` is Hom-finite.
*Needs:* Tau Ceti `natTrans_ext_of_simple`.

**Checks.**

- For the two-fold tensor functor on `Vec`, natural endomorphisms form `k`, agreeing with
  the one simple tuple's endomorphism space of dimension `1`.
- For the real rotation representation `V` of `C₃`, `dim End V = 2`, whereas the scalar
  subspace has dimension `1`: the split hypothesis excludes it.
- Over `k = 𝔽̄₂`, the additive Frobenius twist sends scalar `a` to `a²`. For a root of
  `a² + a + 1 = 0`, `a² − a = 1`, so naturality forces every component of a transformation
  from the identity to the twist to be zero, although `Hom(k,k) = k`; slot linearity excludes it.

### 0.3 Linear endofunctors

For a `k`-linear category `M` with finite biproducts, Endₖ(M)
is the full subcategory of `M ⥤ M` on additive `k`-linear functors, with `Φ ⊗ Ψ := Ψ ⋙ Φ` (the
reverse of Mathlib's `endofunctorMonoidalCategory`, so that a left action is monoidal into it).
Instances: `MonoidalCategory`, `Preadditive`, `Linear k`, `MonoidalPreadditive`,
`MonoidalLinear k`, `HasFiniteBiproducts`.

**Checks.**

- in `Vec × Vec`, with `Φ` the swap and `Ψ (V, W) = (V, 0)`, `Φ ⊗ Ψ` sends `(k, 0)` to
  `(0, k)` while `Ψ ⊗ Φ` sends it to `(0, 0)`, so the tensor order is detected.
- In `Vec`, `(id ⊕ id) k = k²`, with dimension `2`, detecting pointwise biproducts.
- The zero endofunctor sends `k` to dimension `0`, whereas the tensor unit sends it to dimension `1`.

### 0.4 The action functor

A `MonoidalLeftAction C M`, `k`-linear in each variable, gives a
`k`-linear monoidal functor A : C ⥤ Endₖ(M), `X ↦ (X ⊙ -)`, corresponding to
Mathlib's `curriedActionMop`. *Needs:* 0.3.

**Checks.**

- `Vec(C₂)` acting on itself: `g` acts by the swap and `g²` by the identity, and
  the action functor sends `μ` to the canonical isomorphism.
- in the regular `Vec(S₃)` action, with `a = (12)`, `b = (23)`, applying the image of
  `a ⊗ b` to `δ_e` gives `δ_(123)`, whereas reversed composition gives `δ_(132)`.
- over ℂ in the `Vec` action on `Vec`, the image of `2·id_k` at `k³` is `2 I₃`; the zero
  morphism gives `0`, excluding a functor that forgets the action on morphisms.

### Examples

The tensor-power dimension calculations in 0.1 and the noncommuting regular action in 0.4 pin the tensor order.

### Dependencies

Mathlib functor categories, monoidal actions and finite biproducts; Tau Ceti natural transformations on semisimple categories.

## Layer 1: the centre of a tensor functor

Fix `C` fusion over `k`, and `D` a `k`-linear monoidal category: `[Preadditive D] [Linear k D] [MonoidalCategory D] [MonoidalPreadditive D] [MonoidalLinear k D] [HasFiniteBiproducts D]`. Fix
`F : C ⥤ D` monoidal, additive and `k`-linear. `D` need not be rigid or abelian. This generality
extends [GHS], whose targets are tensor categories; the argument uses only the duals of the
objects `F X`.

### 1.1 The relative centre

([GHS] Definitions 3.1, 3.2, arXiv:1910.06094v2 p. 13).
Define the relative centre Z(F) to have objects of `D` equipped with a relative half-braiding
as in the conventions, and morphisms commuting with the half-braidings.

- Tensor product and unit make the relative centre monoidal.
- The forgetful functor U_F : Z(F) ⥤ D is faithful and monoidal.
- The relative centre is preadditive and `k`-linear and has finite biproducts.

**Checks.**

- over ℂ, with `F : Vec(C₂) ⥤ Vec` forgetful, the unit objects with trivial and sign
  half-braidings have intertwiner space zero, since `f = −f`.
- Over ℂ in the same example, sign tensored with sign has character `+1`;
  trivial tensored with sign has character `−1`, detecting the tensor product.
- Over ℂ for `F = id` on `Vec`, twice the interchange is natural but has unit component `2`
  and tensor components `2` versus `4`; it is excluded by both coherence laws.

### 1.2 Functoriality

Construct the monoidal equivalence Z(id_C) ≌ `Center C` identifying half-braidings,
and the monoidal functor J_F : `Center C` ⥤ Z(F), sending `(X, β)` to `(F X, F β)`
transported along `μ`. *Needs:* 1.1.

**Checks.**

- `Center (Vec(C₂))` over `ℂ` has four simple classes, as does Z(id_Vec(C₂));
  thus the identity comparison preserves the four labels.
- Along the forgetful functor in that example, the induced functor keeps characters `±1`,
  so the two half-braidings on the underlying one-dimensional space remain distinct.
- Over ℂ for `F = id` on `Vec`, the unit and its image both have half-braiding scalar `1`;
  the scalar map `2` is sent to `2`, excluding a zero map on morphisms.

### 1.3 Comparison with the unitary relative centre

For a dagger tensor functor `F` between
C*-tensor categories, CategoricalOperatorAlgebras CA6's unitary relative centre is equivalent, as
a monoidal category, to the full subcategory of Z(F) on unitary half-braidings. *Needs:*
1.1; CategoricalOperatorAlgebras CA6.

**Checks.**

- For `F = id` on `C₂`-graded finite-dimensional Hilbert spaces, a half-braiding on `𝟙 ⊕ 𝟙` is
  determined by its component at `g`, an involution `A` of the underlying two-dimensional space.
  `A = [[1,1],[0,−1]]` has `A² = 1` but `A A* = [[2,−1],[−1,1]] ≠ 1`,
  so this object of Z(F) lies outside the unitary subcategory, while `diag(1,−1)` lies inside.

### 1.4 Induction

Define induction I_F : D ⥤ Z(F), with underlying object
`⨁ S : SimpleClasses C, F S.repr ⊗ V ⊗ F (S.reprᘁ)` and half-braiding as in PivotalSpherical 11.1
with `F` inserted, using `Functor.mapExactPairing`. The adjunction U_F ⊣ I_F has counit the projection onto the `𝟙`-summand. At `F = 𝟭 C`,
through 1.2's equivalence, it is PivotalSpherical 11.1's `I`. Prove F ⋙ I_F ≅ I ⋙ J_F.
*Needs:* 1.2; PivotalSpherical 11.1.

**Checks.**

- For `C = Vec(C₂)`, `F` forgetful and `V = k`, the underlying object has
  dimension `2`, one summand per group element.
- For `C = Vec`, `F = id`, `V = k²`, the underlying object has dimension `2`;
  for `V = 0` it has dimension `0`, detecting an unwanted extra unit summand.
- For `C = FDRep ℂ S₃`, `F` forgetful and `V = ℂ`, the three summands have
  dimensions `1, 1, 4`, totaling `6`, rather than the number `3` of simple classes.

### 1.5 Coinduction

([GHS] (3.14), p. 15). Define coinduction L_F : D ⥤ Z(F), with
underlying object `⨁ S, F S.repr ⊗ V ⊗ F (ᘁS.repr)`, the finite-biproduct form of the coend
`∫^X F(X) ⊗ V ⊗ F(ᘁX)`, with half-braiding from the left pairings `(ᘁS, S)`. The adjunction L_F ⊣ U_F has unit the inclusion of the
`𝟙`-summand and counit assembled from the half-braiding and the evaluations of the left pairings.
Neither adjunction involves a choice. *Needs:* 1.2.

**Checks.**

- For `C = Vec(C₂)`, `F` forgetful and `V = k`, the underlying object has
  dimension `2`, one summand per group element.
- For `C = Vec`, `F = id`, `V = k²`, the underlying object has dimension `2`;
  for `V = 0` it has dimension `0`, detecting an unwanted extra unit summand.
- For `C = FDRep ℂ S₃`, `F` forgetful and `V = ℂ`, the three summands have
  dimensions `1, 1, 4`, totaling `6`, rather than the number `3` of simple classes.

### 1.6 Comparing the two

For each simple `T` choose `a_T : T ≅ Tᘁᘁ`; its left mate is
`ᘁa_T.hom : Tᘁ ⟶ ᘁT`, using the canonical mixed-dual identifications. Define
θ : L_F ≅ I_F by setting its inverse on the last factor of the `T`-summand
to `doubleDualTrace (a_T.inv)ᘁ • F.map (ᘁa_T.hom)`, the scalar being the second factor of
`squaredNorm a_T`, and define `θ.hom` by inversion. The scalar is nonzero by PivotalSpherical
6.1 applied to the simple `Tᘁ`. The comparison is a morphism in Z(F)
and does not depend on the choices. *Needs:* 1.4, 1.5; PivotalSpherical 6.1.

**Checks.**

- in `Vec` over ℂ, `a = 3 • can` has mate factor `3` and `doubleDualTrace (a.inv)ᘁ = 1/3`,
  giving `θ.inv = (1/3)·3 = 1` and `θ.hom = 1`, as for `a = can`; using `doubleDualTrace a.hom = 3`
  as the scalar instead gives `3·3 = 9`, which fails choice independence. In `Vec` the scalar
  `(doubleDualTrace a.hom)⁻¹` also gives `1`, so this Check tests choice independence only.
- For the two-dimensional simple of `Repℂ(S₃)`, with both of its duals identified with the dual
  space through the standard pairings, the canonical bidual map has mate factor `1` and scalar
  `2`, so `θ.inv` has factor `2`; rescaling it by `3` gives `(2/3)·3 = 2`. The scalar
  `(doubleDualTrace a.hom)⁻¹` gives `1/2` for both choices, and with it the composite of 1.7 for
  `F = 𝟭` and `Z = 𝟙` would be `1 + 1 + 1 = 3`, the number of simple classes, instead of `6`.
- At `V = 0`, both functors have underlying object `0`, and both comparison maps are
  the unique map `0 ⟶ 0`; their composite is `0 = 𝟙 0`.

### 1.7 The averaging identity

For every Z ∈ Z(F),
the composite of the unit of U_F ⊣ I_F, θ⁻¹ at U_F Z and the counit of L_F ⊣ U_F
is `normGlobalDim C • 𝟙 Z`. The `S`-summand
contributes `squaredNorm a_S` for `a_S : S ≅ Sᘁᘁ`, with no pivotal structure. This is not stated in the sources; the
computation is that of [EGNO] Lemma 9.3.1 and the proof of Theorem 9.3.2 (p. 279), and at
`F = 𝟭 C` the statement is PivotalSpherical 11.2. *Needs:* 1.6; PivotalSpherical 6.2.

**Checks.**

- `FDRep ℂ S₃`, `F = 𝟭`, `Z = 𝟙`: the summands contribute `1, 1, 4` and the composite is
  `6 • 𝟙`. `C = Vec`: the composite is `1`.

### 1.8 The central comonad and relative projectivity

([GHS] Definition 2.4, p. 7).
Define the central comonad G_F on Z(F) from L_F ⊣ U_F, with underlying functor U_F ⋙ L_F. An object `X` is `G`-projective when the counit `G X ⟶ X` has a
section. If `C` is separable, every Z ∈ Z(F) is G_F-projective, with section the unit of U_F ⊣ I_F followed by θ⁻¹ at U_F Z,
scaled by `normGlobalDim C`⁻¹.
*Needs:* 1.7.

**Checks.**

- `Vec(Q₈)` in characteristic `3`: the composite is `8 = 2` and the section factor is `2`,
  with `2 · 2 = 1`.
- `Vec(C₂)` in characteristic `2`: the composite is `0`, and the counit of the
  comonad at `𝟙` has no section; treating `0⁻¹ = 0` as a normalization would give `0 ≠ 1`.
- For `C = Vec` over ℂ, the section and counit at the unit have scalar `1`;
  using twice the section would give counit composite `2 ≠ 1`.

### Examples

The pointed and representation-category checks in 1.1 and 1.4–1.8 distinguish character products, dual mates and the averaging normalization.

### Dependencies

Layer 0; PivotalSpherical §§6.1–6.2 and §§11.1–11.2; CategoricalOperatorAlgebras CA6 for 1.3; the pinned dual-pairing and monoidal APIs.

## Layer 2: comonad cohomology

For a comonad `G` on a `k`-linear category `𝒵` and objects `X Y : 𝒵`. Independent of Layers 0
and 1.

### 2.1 The augmented resolution

([BB] §1). Construct the augmented simplicial resolution of `X`, an object of `SimplicialObject.Augmented 𝒵`, with `G^{n+1} X` in degree `n` and augmentation `ε : G X ⟶ X`. The face `d_i` applies the
counit at position `i`, counted from the outermost factor; the degeneracy `s_i` applies the comultiplication at position `i`. Prove
the simplicial identities and functoriality in `X`. *Needs:* Mathlib `Comonad`,
`SimplicialObject.Augmented`.

**Checks.**

- for `G = 𝟭` every face and degeneracy is the identity and the augmentation is `𝟙`.
- for the free–forgetful comonad `G = k[C₂] ⊗ −` on `Rep C₂`, with `g² = e` and
  trivial `X = k`, number positions from the outermost factor. Then
  `d₀(g ⊗ g ⊗ 1) = e ⊗ 1` and `d₁(g ⊗ g ⊗ 1) = g ⊗ 1`, detecting reversed faces.
- for the same comonad, degrees `0, 1, 2` have dimensions `2, 4, 8`;
  `s₀(g ⊗ 1) = g ⊗ e ⊗ 1`, and both adjacent faces return `g ⊗ 1`, excluding a misplaced
  comultiplication or a shift to `GⁿX`.

### 2.2 Free objects

For `X = G W`, comultiplication at `W` gives a right extra degeneracy of the
resolution: the augmentation section is `Δ_W` and the degree-`n` map is `G^{n+1}(Δ_W)`.
Its splitting face is the last face. Precompose the simplicial part by `SimplexCategory.rev.op`,
keeping the augmentation, to obtain Mathlib's left `ExtraDegeneracy`. This strengthens the
projectivity of free objects in [GHS] Lemma 2.5(1), p. 7, using the comonad identities
([BB] §1). *Needs:* 2.1; Mathlib `SimplexCategory.rev`, `SimplexCategory.rev_map_δ`,
`SimplexCategory.rev_map_σ`.

**Checks.**

- for `G = 𝟭`, `X = k`, the extra degeneracy is the identity and gives `dh + hd = 1` on the
  augmented complex `k → k → k → ⋯` with differentials `1, 0, 1, …`.
- For the C₂ comonad of 2.1, `W = k` trivial and `X = G W`, the right extra degeneracy
  sends `e ⊗ g` to `e ⊗ g ⊗ e`; the outermost face gives `g ⊗ e ≠ e ⊗ g`.
- On the reversed resolution, the zeroth face is the original last face, which sends
  `e ⊗ g ⊗ e` to `e ⊗ g`, giving the required identity.

### 2.3 Extra codegeneracies

The cosimplicial dual of Mathlib's `ExtraDegeneracy`: an extra
codegeneracy on an augmented cosimplicial object in a preadditive category with a zero object
(`HasZeroObject`) gives a homotopy equivalence between its alternating coface complex and the
augmentation in degree `0`. For a right extra codegeneracy, reverse the cofaces first.
Reversal multiplies the degree-`n` cochain differential by `(−1)^{n+1}`; multiplication in
degree `n` by `q_n = (−1)^{n(n+1)/2}` is a cochain isomorphism between the reversed and original
complexes, since `q_{n+1} = (−1)^{n+1} q_n`. Transport the homotopy equivalence along it.
*Needs:* Mathlib `ExtraDegeneracy.homotopyEquiv`, `SimplexCategory.rev`.

**Checks.**

- For the constant augmented cosimplicial object `k`, the alternating differential is
  `0, 1, 0, …` and the augmentation is `1`, so `H⁰ = k` and `H¹ = 0`.
- For the zero object, the contracting equation is `0 + 0 = 𝟙 0 = 0`.
- On the constant object `ℂ`, a proposed zero extra codegeneracy fails the splitting equation
  `0·1 = 0 ≠ 1`, excluding a contraction unconnected to the augmentation.
- The one-object ℂ-linear category with endomorphism ring ℂ has `id = 1 ≠ 0` and hence
  no zero object. Its constant extra codegeneracy is `1`, but the single-degree complex
  cannot be formed there; the zero-object hypothesis excludes it.
- In degrees `0,1,2,3`, the comparison factors are `1,−1,−1,1`; the differential factors
  `−1,1,−1` satisfy `q_{n+1} = (−1)^{n+1} q_n` in each of the first three degrees.

### 2.4 The cochain complex

Define the comonad cochain complex C_G(X,Y) in `CochainComplex (ModuleCat k) ℕ` as
in the conventions, with its augmentation from `Hom (X, Y)`. It is contravariant in `X` and
covariant in `Y`. *Needs:* 2.1.

**Checks.**

- for `G = 𝟭`, `X = Y = k`, precomposition with `2 • 𝟙` multiplies every cochain by `2` and
  commutes with the differential.
- over ℂ for `G = 𝟭`, `X = k²`, `Y = k³`, each cochain space has dimension `6`;
  replacing `X` by `0` makes every space zero, distinguishing Hom from a constant complex.
- over ℂ in the `C₂` comonad example of 2.1, for trivial `X = Y = k`, an equivariant
  cochain on `G²X` is determined by values `f(e ⊗ e) = 0`, `f(e ⊗ g) = 1`. Its differential
  at `g ⊗ g ⊗ e ⊗ 1` in `G³X` is `0 − 1 + 1 = 0`, and at `e ⊗ g ⊗ g ⊗ 1` it is
  `1 − 0 + 1 = 2`; postcomposition by `2` gives `4`, detecting the coface signs.

### 2.5 Vanishing

([GHS] Proposition 2.12, p. 10; [BB] §4). If `X` is `G`-projective, the
augmented cochain complex is exact: `H^0 ≅ Hom (X, Y)` and `H^n = 0` for `n ≥ 1`. The proof makes
`X` a retract of `G X`, applies `Hom(-,Y)` to the reversed resolution of 2.2, and transports
the contraction back by 2.3 before using functoriality. The zero object needed in 2.3 is
that of `ModuleCat k`. *Needs:* 2.2, 2.3, 2.4.

**Checks.**

- for `G = 𝟭`, `H^0 = k` and `H^n = 0` for `n ≥ 1`. For the Sweedler algebra `H₄` with the
  comonad of its centre, `dim H²_DY = 1` ([GHS] Remark 5.2, p. 35): the trivial coefficient is not projective
  there.

### Examples

The identity comonad and the free–forgetful comonad for C₂ in 2.1 and 2.4 distinguish the degree shift, faces and differential signs.

### Dependencies

Mathlib comonads, simplicial objects, extra degeneracies and alternating coface complexes; no dependence on Layers 0 or 1.

## Layer 3: Davydov–Yetter cohomology

Keep the hypotheses of Layer 1, and let X, Y ∈ Z(F).

### 3.1 The complex

([GHS] Definition 3.3, p. 14). Define the Davydov–Yetter complex C_DY(F;X,Y) in
`CochainComplex (ModuleCat k) ℕ` with the cochains and differential of the conventions,
and write H_DYⁿ(F;X,Y) for its degree-`n` homology. Prove `δ ≫ δ = 0` for a
`k`-linear monoidal functor between `k`-linear monoidal categories with bilinear tensoring;
this identity does not require the source to be fusion.
Omit the coefficients for trivial coefficients, and write C_DY(C) and H_DYⁿ(C) for `F = 𝟭 C`. *Needs:* 0.1, 1.1.

**Checks.**

- for the trivial group and scalar cochains, `δ⁰ = 0`, `δ¹ = 1`, `δ² = 0`, so
  both consecutive composites are zero; setting every differential to zero would give spurious `H¹`.
- over ℂ on `C₃`, let the normalized 2-cochain `γ` be `1` at `(1,2)` and zero elsewhere.
  Then `δγ(1,1,1) = 0 − 0 + 1 − 0 = 1`, detecting the overall sign.
- for the same `γ`, `δγ(1,2,1) = 0 − 0 + 0 − 1 = −1`;
  `δ(δγ)` at `(1,1,1,1)` is `1 − 0 − 1 − 1 + 1 = 0`, detecting the inner-face signs.

### 3.2 Functoriality

Morphisms of Z(F) act on coefficients; a monoidal natural
isomorphism `F ≅ F'` and precomposition by a monoidal equivalence `C' ≌ C` induce
isomorphisms of complexes after transporting coefficients. The coefficient maps are defined
termwise; on cohomology they give [GHS] Corollary 3.12, p. 18. The isomorphisms under change of
functor and source are constructed from Definition 3.3, p. 14, by transport. *Needs:* 3.1.

**Checks.**

- Precomposition by the inversion autoequivalence `σ` of `Vec(C₃)` sends the 2-cochain `γ` of
  3.1, `γ(1,2) = 1`, to `γ ∘ (σ × σ)`, which is `1` at `(2,1)`. Its differential at `(2,2,2)` is
  `0 − 0 + 1 − 0 = 1 = δγ(1,1,1)`, whereas `γ` itself gives `0 − 1 + 0 − 0 = −1` there.

### 3.3 Low degrees

([GHS] Remark 3.7, p. 15). For trivial coefficients and `End (𝟙_ D) = k` (for
example `F = 𝟭 C`), the degree-0 differential vanishes, and H_DY¹(F) is the space of
derivations: natural `θ : F ⟶ F` with `θ_{X⊗Y} ∘ μ = μ ∘ (θ_X ▷ F Y + F X ◁ θ_Y)`. In general it is
derivations modulo inner derivations. *Needs:* 3.1.

**Checks.**

- `Vec(C₃)` in characteristic `3` with `θ(g) = 1`: `δθ(g,g) = 1 − 2 + 1 = 0`, a nonzero
  derivation. For the action functor of `Vec(C₂)` on `Vec × Vec`, `End (𝟙_ D) = k²` and `f = (1, 0)`
  has `δ⁰ f ≠ 0`.

### 3.4 Comparison

([GHS] Theorem 3.11, pp. 18–19, and §3.4). For `C` fusion,
C_DY(F;X,Y) ≅ C_G(X,Y) for G = G_F. In degree `n` it composes
the adjunction isomorphisms of L_F ⊣ U_F with 0.2, multiplied by
`q_n = (−1)^{n(n+1)/2}`. The unsigned comparison uses the innermost-first faces of [GHS]
(2.14), p. 8; the factor transports it to 2.1's outermost-first convention as in 2.3.
(U_F ⋙ L_F)ⁿ has underlying object
`⨁_{S₁…Sₙ} F Sₙ ⊗ ⋯ ⊗ F S₁ ⊗ X ⊗ F (ᘁS₁) ⊗ ⋯ ⊗ F (ᘁSₙ)`, and the left pairings identify maps out
of it with cochains, with no choices. Verifying that the differentials agree is the content.
*Needs:* 0.2, 1.8, 2.3, 2.4, 3.1.

**Checks.**

- `Vec(C₂)` over `ℂ`, trivial coefficients: both complexes have dimensions `1, 2, 4` in
  degrees `0, 1, 2`.
- For the forgetful functor `Vec(C₂) ⥤ Vec` over ℂ with trivial and sign half-braidings
  as coefficients, the scalar cochain `1` has raw outermost-first differential `−1 − 1 = −2`.
  The degree-one comparison factor `−1` converts this to `2 = 1 − (−1)`, the
  Davydov–Yetter differential.

### Examples

The C₃ calculations in 3.1 and 3.3 test the differential in characteristic zero and in characteristic three.

### Dependencies

Layers 0–2, specifically the tensor powers, relative centre, central comonad and comonad cochain complex.

## Layer 4: the vanishing theorem

### 4.1 Ocneanu rigidity, cohomological form

([ENO] Theorem 2.27, arXiv:math/0203060v11 p. 9;
[GHS] Corollary 3.18 and Remark 3.19, pp. 25–26; [ENO] §9.1, p. 43). Let `C` be fusion over `k` and separable, and `D`, `F` as in Layer
1. Then H_DYⁿ(F;X,Y) = 0 for all X, Y ∈ Z(F) and `n ≥ 1`. *Needs:* 1.8, 2.5,
3.4.

**Checks.**

- `Vec(S₃)` over `ℂ`: Davydov–Yetter cohomology is `H^n(S₃, ℂ) = 0` in degrees `1, 2`.

### 4.2 Specializations

Each a named theorem: H_DYⁿ(C) = 0 for `n ≥ 1`;
H_DYⁿ(F) = 0 for every `k`-linear monoidal `F : C ⥤ D`; the cohomology of the action functor
for a `k`-linear left module category `M` with finite biproducts vanishes in positive degrees;
H_DY¹(id_C;X,X) = 0 for `X` the image of `(Center.ofBraided C).obj Y`
under the inverse of 1.2's equivalence when `C` is braided.
*Needs:* 0.4, 1.2, 4.1.

**Checks.**

- `Vec(C₂)` over `ℂ` with coefficients a simple of the centre: `H¹ = H¹(C₂, ℂ) = 0`.

### 4.3 Sharpness in positive characteristic

([EGNO] Example 7.22.5, p. 184). For `Vec(ℤ/p)`
over `k` of characteristic `p`, H_DY¹(C) ≅ Hom(ℤ/p, k) ≠ 0 and `normGlobalDim = 0`.
*Needs:* 3.3.

**Checks.**

- `Vec(C₂)` over `ℂ` and over the algebraic closure of `𝔽₂`: `H^n = 0` and `H^n = k` for
  `n > 0`, matching `normGlobalDim = 2` and `0`.

### Examples

The checks in 4.1–4.3 compare vanishing with the positive-characteristic counterexample of zero global dimension.

### Dependencies

Layers 1–3 and the action functor of 0.4.

## Layer 5: formal rigidity of F-symbols and R-symbols

Fix `P : FSymbols k N` satisfying the rigidity criterion of PresentationsOfMonoidalCategories
Layer 5, so that `Model P` is fusion over `k`, and separable.

### 5.1 The skeletal global dimension

`squaredNorm a_S = (s_a s_ā)⁻¹` for `S = Model.simple a` and `a_S : S ≅ Sᘁᘁ` and
`normGlobalDim (Model P) = ∑ a, (s_a s_ā)⁻¹`. In `Model P`, `(simple a)ᘁᘁ = simple a`
(PresentationsOfMonoidalCategories Layer 6), so take `a_S` to be the identity through this equality: the two bidual traces are `s_a⁻¹`
and `s_ā⁻¹`. No pivotal structure is used. *Needs:* PivotalSpherical 6.1, 6.2.

**Checks.**

- Fibonacci, `s_τ = φ⁻¹`: `squaredNorm a_τ = φ²` and `normGlobalDim = (5 + √5)/2`. Yang–Lee,
  `s_τ = −φ`: `φ⁻²` and `(5 − √5)/2`. `C₂` with `F^{111}_1 = −1` over `ℂ`: both traces are `−1`
  and the norm is `1`.

### 5.2 The F-dictionary

Let `A ↠ A'` be a surjection in `C_k` whose kernel `I` satisfies
`𝔪_A · I = 0`. For lifts `Q₁ Q₂ : FSymbols A N` of `P` with equal images in `A'`, write
`Q₂.F = (1 + θ) · Q₁.F`; since `𝔪_A · I = 0`, `θ = (Q₂.F − Q₁.F) · P.Finv` with entries in `I`.
Through 0.2 and the left basis of `Hom((a ⊗ b) ⊗ c, d)`, `θ` is a 3-cocycle in the Davydov–Yetter complex of `Model P` tensored with `I`. For `γ` a 2-cochain tensored with `I`, `θ = −δγ` if and only if
`Q₂ = g • Q₁` with `g^{ab}_c = 1 + γ^{ab}_c`, acting by the gauge formula of
PresentationsOfMonoidalCategories with unconstrained unit components. *Needs:* 0.2, 3.1, 5.1;
SchemeAndStackFoundations §4.2.

**Checks.**

- over `ℂ[ε]/(ε²)`, take `C₃` with `F = 1` and the normalized `γ` with `γ(1,2) = 1`, zero
  elsewhere. At `(1,1,1)`, `δγ = 1` while `F′/F = 1 − ε`, so `θ = −δγ`; this holds on all `27`
  triples, and `δθ = 0` on all `81` quadruples.

### 5.3 Normalizing

A family of units acting by that formula preserves the triangle if and only
if its unit components `g^{ua}_a`, `g^{au}_a` are one constant `c`; dividing by `c` gives a
normalized gauge with the same action, and preserves `g.map π = 1`. *Needs:* 5.2.

**Checks.**

- the gauge with every entry `2` has `G_L / G_R = 4/4 = 1`; dividing by `2` gives the trivial
  normalized gauge.

### 5.4 The R-dictionary

For `R₁ R₂ : RSymbols (P.map (algebraMap k A))` with equal images in
`A'`, write `R₂ = (1 + β) R₁`. For each `a`, `β` at `a` is a 1-cocycle in the Davydov–Yetter complex of `Model P`
with coefficients given by transporting `(Center.ofBraided (Model P)).obj (Model.simple a)`
through the inverse of 1.2's equivalence (for the reduction of `R₁`), tensored with `I`; `hexagon_forward` is exactly `δ¹ = 0`. Coboundaries `δ f`,
`f ∈ End (Model.simple a) ⊗ I = I`, vanish by naturality of the braiding. *Needs:* 1.2, 3.1.

**Checks.**

- `ι = ℤ/2` with `F = 1` over `k[ε]/(ε²)`, `R₁ = 1` and `R₂^{11}_0 = 1 + bε`: `hexagon_forward`
  at `(1,1,1)` reads `(1 + bε)² = 1`, so `2b = 0`; at `a = 1`, `δ¹β` at `(1,1)` is
  `β(1,1) − β(1,0) + β(1,1) = 2b`, with `β(1,0) = 0` because `R^{10}_1 = 1` for both. A
  coboundary `δ⁰f` of a scalar `f` is `f − f = 0`, so in characteristic `2` every `b` gives a
  class and only `b = 0` is trivial.

### 5.5 Formal rigidity of fusion categories

([ENO] Theorem 2.28, p. 9, and §9.1, p. 43; [EGNO] Theorem 9.1.4,
p. 276, in characteristic zero). For every `A` in `C_k` and every lift `Q` of `P` to `A`, there is a normalized gauge `g`
over `A` with `g.map π = 1` and `Q = g • P.map (algebraMap k A)`. Induction along the
`𝔪_A`-adic filtration, using 5.2, 5.3 and H_DY³(Model P) = 0; units lift.
*Needs:* 4.2, 5.2, 5.3.

**Checks.**

- `ι = ℤ/2`, `N_{ab}^c = [a + b = c]`, over `k[ε]/(ε²)`: lifts of `F^{111}_1 = 1` are `1 + cε`
  with `2c = 0` (the pentagon at `(1,1,1,1)`), and normalized gauges fix `F^{111}_1`. For
  `char k ≠ 2` only the constant lift exists; for `char k = 2` the lifts for different `c` are
  pairwise inequivalent, matching `normGlobalDim = 0`.

### 5.6 Formal rigidity of braidings

For `R : RSymbols P` and every
lift `R'` of `R` to `RSymbols (P.map (algebraMap k A))`, `R' = R.map (algebraMap k A)`. With 5.5:
a lift of `(P, R)` is gauge equivalent to the constant lift. This follows from the vanishing
in 4.2 and the dictionary 5.4 along the Artinian filtration. *Needs:* 4.2, 5.4, 5.5.

**Checks.**

- for `char k ≠ 2`, `R^{11}_0 = ±1 + bε` with `(R^{11}_0)² = 1` forces `b = 0`.

### 5.7 Power series

Over `k⟦t⟧`: lifts of `P` are `g • P.map (algebraMap k k⟦t⟧)` with
`g ≡ 1 mod t`, and lifts of `R` are constant, by compatible gauges over `k[t]/(t^n)`. *Needs:*
5.5, 5.6.

**Checks.**

- over `ℂ⟦t⟧`, `R ≡ 1` with `R² = 1` gives `(R − 1)(R + 1) = 0` with `R + 1` a unit, so
  `R = 1`.

### Examples

The Fibonacci, Yang–Lee and pointed examples in 5.1–5.7 test the dimension formula and formal rigidity.

### Dependencies

Layers 0, 1, 3 and 4; PresentationsOfMonoidalCategories Layers 0–6; PivotalSpherical §§6.1–6.2; SchemeAndStackFoundations §4.2.

## Layer 6: module categories

Fix fusion rules `N` on `ι` with unit `u`, `P : FSymbols R N`, and a `Fintype` index `κ`.
Targets 6.3 and 6.4 assume `[Nontrivial R]`. Targets 6.5–6.8 are over a field and assume
that `P` satisfies PresentationsOfMonoidalCategories Layer 5's rigidity criterion.

### 6.1 Data

Define module rules for `N` on `κ` as multiplicities `Nm : ι → κ → κ → ℕ` with
`Nm_{u m}^n = if m = n then 1 else 0`. A module-symbol presentation `Q` over `P` with rules `Nm`
consists of `M`, `Minv`, both
inverse laws, the module pentagon and the module triangle. These are the coordinate equations
of [Ostrik] Definition 6 and Remark 3, pp. 5–6; their commutative-ring form is a deduction by
writing the coherence diagrams in the specified bases, with both inverse matrices retained.

- `M^{a b m}_n : Matrix (Σ c, Fin N_{ab}^c × Fin Nm_{cm}^n) (Σ p, Fin Nm_{bm}^p × Fin Nm_{ap}^n) R`
  is defined by the left and right bases of `Hom((a ⊗ b) ⊙ m, n)` and `Hom(a ⊙ (b ⊙ m), n)`,
  exactly as `F` is.
- The **module pentagon** is the pentagon of PresentationsOfMonoidalCategories with
  `A, B, C ∈ ι` and `D, E, r, s ∈ κ`. In it, `F^{XYZ}_W` becomes `M^{XYZ}_W` whenever `Z ∈ κ`, and
  `N_{XY}^Z` becomes `Nm_{XY}^Z` whenever `Y ∈ κ` (the index sets of `i₃`, `k`, `m`, `n`, `z`). It
  is Mathlib's pentagon for `MonoidalLeftAction`.
- The **module triangle** is `M^{a u m}_n[(a,0,j),(m,0,l)] = if j = l then 1 else 0`.
- Prove that the associator matrices determine the presentation, and define relabeling
  along `τ : κ ≃ κ'` and base change along ring maps.

**Checks.**

- the regular module of `C₂` has `Nm = N` and every associator block `1`, satisfying the
  inverse laws, pentagon and triangle; relabeling `κ` by the identity and mapping `ℤ → 𝔽₃` keep it.
- For unit fusion rules with one module label, `Nm_{um}^m = 0` fails the required value `1`,
  excluding the zero action on a nonzero module.
- For the same rules over ℂ, taking `M = Minv = −1` satisfies both inverse equations
  (`(−1)² = 1`) but fails the module triangle (`−1 ≠ 1`).

### 6.2 The model

The module model Mod(Q) has objects `κ → FintypeCat` and grade-wise `Mat R`
morphisms, `Preadditive`, `Linear R`, finite biproducts, essentially small;
`(X ⊙ Y)_n = Σ a m, X_a × Y_m × Fin Nm_{am}^n`, with `(αₗ_ X Y Z).inv` built from `M` as
`(α_ X Y Z).inv` is built from `F`. **Main theorem:** `Model P` acts on Mod(Q) by a `MonoidalLeftAction`,
`R`-linear in each variable. *Needs:* 6.1; PresentationsOfMonoidalCategories Layer 1.

**Checks.**

- for the regular module of `C₂`, `δ_g ⊙ δ_m = δ_{g+m}` and `g ⊙ (h ⊙ m) = (g + h) ⊙ m`.
- for unit fusion rules, an object of multiplicity `2` acting on module multiplicities
  `(1,3)` gives `(2,6)`; zero acting gives `(0,0)`, excluding a direct-sum action.
- for the regular `C₂` module over ℂ, take normalized gauge `h^{g,0}_1 = 2` and all
  other entries `1`. Then `M^{g,g,0}_0 = 1/2`, so the model action associator has inverse
  coefficient `1/2` and forward coefficient `2`; using `M` for the forward map reverses them.

### 6.3 Extraction and reconstruction

Take `C` as in PresentationsOfMonoidalCategories Layer 2
with a normalized fusion basis, `M` `R`-linear with finite biproducts and a `MonoidalLeftAction C M` `R`-linear in each variable, `IsSplitSimpleFamily R T` for `T : κ → M`, and a normalized action
basis `φ^{am→n}_i` with `φ^{um→m}_0` the left unitor. Extraction gives `Nm` and a module-symbol presentation
over the extracted `P`; reconstruction is an `R`-linear equivalence Mod(Q) ≌ M which is a module
functor along `Model P ≌ C`; extracting from Mod(Q) returns `Q`. *Needs:* 6.2; PivotalSpherical 3.3;
PresentationsOfMonoidalCategories §§2.2–2.3.

**Checks.**

- over the zero ring and unit fusion rules, extraction gives rank `0` in place of the
  prescribed multiplicity `1`; models with one and two module labels are equivalent trivial
  categories, but `1 ≠ 2` prevents a label bijection in 6.4. Both targets exclude this ring.
- In the regular module of `C₂` with its canonical action basis, extraction gives every block
  `1`. Rescaling `φ^{g,0→1}` by `2` doubles the right basis vector `(g ◁ φ^{g,0→1}) ≫ φ^{g,1→0}`
  and fixes the left basis vector of `Hom((g ⊗ g) ⊙ 0, 0)`, so it extracts `M^{g,g,0}_0 = 1/2`,
  the gauged presentation of 6.2's Check.
- `FDRep ℂ S₃` acting on `Vec` through the forgetful functor, with one module label:
  extraction gives `Nm_{a,0}^0 = 1, 1, 2` for the three simples, their dimensions, whereas
  recording only whether `Hom(a ⊙ 0, 0)` is nonzero would give `1, 1, 1`.

### 6.4 Gauge and classification

A module gauge is a family of units `h^{am}_n` of
`Matrix (Fin Nm_{am}^n) (Fin Nm_{am}^n) R` with `h^{um}_m = 1`, acting by
`M' = H_L · M · H_R⁻¹`, `H_L[(c,i,j),(c,i,j')] = h^{cm}_n[j,j']`,
`H_R[(p,k,l),(p,k',l')] = h^{bm}_p[k,k'] h^{ap}_n[l,l']`, both zero off the diagonal. At
`(a, u, m, n)` the module triangle gives `M' = (h^{um}_m)⁻¹ · 1`, so a gauge preserving the
triangle has `h^{um}_m = 1`, with no rescaling. Classification: Mod(Q) and Mod(Q′) are
equivalent as `R`-linear module categories over `Model P`, by a module functor over the identity,
if and only if `Q'` is obtained by relabeling `Q` along some bijection `τ` and then applying a module gauge `h`. *Needs:* 6.3.

**Checks.**

- `Vec` acting on `Vec` with `h^{u m}_m = c`: `M' = c · 1 · c⁻² = c⁻¹`, so the triangle forces
  `c = 1`; over ℂ the value `c = 2` gives `M′ = 1/2 ≠ 1`.
- `Vec` acting on `Vec²` has one class at rank `2`; swapping the two labels gives the
  same class, so equivalence must allow relabeling.
- In a one-dimensional block over ℂ, `h = 0` is not a gauge: multiplication by any
  proposed inverse gives `0 ≠ 1`.

### 6.5 Rigidity of the action

Over a field, `Nm_{ā m}^n = Nm_{a n}^m`, from the adjunction
`(Xᘁ ⊙ -) ⊣ (X ⊙ -)` given by `η_ X Xᘁ` and `ε_ X Xᘁ` ([EGNO] Proposition 7.1.6, p. 133, whose
left dual `X*` is `Xᘁ` here). *Needs:* 6.2.

**Checks.**

- the regular module of `C₃`: `M_{g⁻¹} = M_gᵀ`. For `S₃` with `a = (12)`, `b = (23)`, `M_b M_a`
  and `M_{ab}` have the same nonzero entries.

### 6.6 Dictionary and formal rigidity

([ENO] Corollary 2.35, p. 10, and §9.1, p. 43;
[EGNO] Corollary 9.1.6(i), p. 277, in characteristic zero). As in 5.2, with `θ` a 2-cocycle for the action functor Model P ⥤ Endₖ(Mod(Q)),
and `θ = −δγ` for a 1-cochain `γ` if and only if `Q₂ = (1 + γ) • Q₁`. For separable `Model P`,
every lift of `Q` to `A` in `C_k`, with `P` replaced by its constant lift, is
the scalar extension of `Q` acted on by a module gauge `h` reducing to the identity; likewise over `k⟦t⟧`. *Needs:* 0.4, 4.2, 6.4.

**Checks.**

- The regular module of `C₂` over `k[ε]/(ε²)`, with `γ(g,0) = 1` and zero elsewhere: the gauge
  `1 + εγ` gives `M′^{g,g,0}_0 = (1 + ε)⁻¹ = 1 − ε`, so `θ = −1` there (the coefficient of
  `ε`), while `δγ(g,g,0) = γ(g,0) − γ(e,0) + γ(g,1) = 1`; the dictionary with `θ = δγ` would be
  off by sign.
- `Vec(C₂)` acting on `Vec` over `k[ε]/(ε²)`: `M^{g,g,0}_0 = 1 + cε`, with every other block `1`,
  is a lift for every `c`, and the gauge `h^{g,0}_0 = 1 + dε` changes `c` to `c − 2d`. For
  `char k ≠ 2` every lift is gauge trivial; for `char k = 2` the lifts with `c ≠ 0` are not,
  matching `normGlobalDim = 0`.

### 6.7 Bounds on module fusion rules

Over a field, let `(M_a)_{mn} = Nm_{am}^n` and
`K := max_c ∑_{a,b} N_{ab}^c`. Then `M_b M_a = ∑_c N_{ab}^c M_c` and `M_ā = M_aᵀ`, so
`A := M_Σ = ∑_a M_a` is symmetric with `A² ≤ K · A` entrywise. The bound is a deduction
from this inequality, viewing `A` as a real matrix and using the Euclidean operator norm:
for nonnegative symmetric `A`, it gives `‖A‖ ≤ K`, hence `A_{ii} ≤ K`
and `∑_j A_{ij}² = (A²)_{ii} ≤ K A_{ii} ≤ K²`. Thus every `Nm_{am}^n ≤ K`, each row has at
most `K²` nonzero entries, and for each `κ` there are finitely many module rules with these
identities. Compare [Ostrik] §2.1, Proposition 1, p. 2, for finiteness of irreducible based
modules. *Needs:* 6.5.

**Checks.**

- the regular module of `C₂`: `K = 2`, `M_Σ = [[1,1],[1,1]]`, `M_Σ² = 2 M_Σ`. `Vec(C₂)`
  acting on `Vec`: `M_Σ = [2]`, `M_Σ² = [4] = K M_Σ`.
- For the regular Fibonacci module, `K = 3` and `A = [[1,1],[1,2]]`; then
  `A² = [[2,3],[3,5]] ≤ [[3,3],[3,6]] = K A`. The row-square sums `2,5` are at most `9`.

### 6.8 Indecomposable module categories

A module category is indecomposable when it is nonzero
and not equivalent to a direct sum of two nonzero module subcategories. For models: `κ` is
nonempty and the graph on `κ` with an edge `m – n` whenever some `Nm_{am}^n ≠ 0` is connected. In
an indecomposable one every simple is a summand of some `a ⊙ m`, for fixed `m`, so
`Fintype.card κ ≤ K²`. The passage from indecomposability to irreducibility is
[Ostrik] §2.1, Lemma 1, p. 3; combine it with the bound of 6.7. *Needs:* 6.7.

Over `Vec_G` for finite `G` with `char k ∤ |G|`, equivalence classes of indecomposable
semisimple module categories are parametrized by pairs `(H, [ψ])`, with `H ≤ G` and
`[ψ] ∈ H²(H, kˣ)`, modulo simultaneous `G`-conjugation. For each subgroup conjugacy
representative `H`, this means taking the `N_G(H)`-orbits in `H²(H, kˣ)`; the simple labels
are `G/H` ([EGNO] Example 7.4.10 and Exercise 7.4.11, p. 137).

**Checks.**

- over `Vec(C₂)` the indecomposable module categories are `Vec(C₂)` (rank `2`) and `Vec`
  (rank `1`), within the bound `4`.
- The zero module category (`κ = ∅`) has `0` labels and is not indecomposable, although
  it does not split; the nonempty condition excludes it.
- For the diagonal `Vec` action on `Vec²`, the action graph has two isolated vertices,
  and all Hom spaces from the first summand to the second have dimension `0`; it is decomposable.
- Over ℂ, let `H = C₃²` and `G = H ⋊ ⟨t⟩`, where `t` has order `2` and
  `t(a,b) = (−a,b)`. For a primitive cube root `ζ`, the cocycles
  `α((a,b),(c,d)) = ζ^(ad)` and `α⁻¹` have distinct commutators `ζ` and `ζ⁻¹` on
  `((1,0),(0,1))`, but conjugation by `t` exchanges them. Thus the three classes
  `H²(H, ℂˣ) ≅ C₃` give two normalizer orbits `{0}` and `{1,2}`, hence two module
  equivalence classes with this stabilizer, both of rank `|G/H| = 18/9 = 2`.

### Examples

The regular pointed modules and zero-ring control in 6.2–6.8 distinguish reconstruction, gauges and indecomposability.

### Dependencies

Layers 0 and 4; PresentationsOfMonoidalCategories Layers 0–3 and 5; PivotalSpherical §3.3; the Artinian conventions of Layer 5 for 6.6.

## Layer 7: representability and finite orbits

### 7.1 Coordinate rings

Construct the F-symbol coordinate ring A_N = `MvPolynomial V ℤ ⧸ J`, with `V` the entries of
`F` and `Finv` and `J` generated by the inverse laws, the pentagon and the triangle, with a
bijection between `FSymbols R N` and ring maps A_N → R, natural in `R`. For `P` over a field `K`,
construct finitely generated `K`-algebras representing its R-symbols and module-symbol
presentations with fixed rules `Nm`. *Needs:* PresentationsOfMonoidalCategories Layer 0; 6.1.

**Checks.**

- For `C₂` the normalized F-symbol ring is `ℤ[x, x⁻¹]/(x² − 1)`, with two ℂ-points
  `±1`, excluding a ring with no pentagon relation.
- For `C₂` with `F = 1`, the braiding ring is `K[r, r⁻¹]/(r² − 1)`, with two points
  in characteristic zero and one in characteristic two, detecting the hexagon relation.
- For `Vec` acting on `Vec`, the module ring is `K`, with one `K`-point; retaining a
  free unit-associator parameter would give more.

### 7.2 Gauge group schemes

The normalized gauge group is represented by the tensor product of
`GeneralLinear.coordinateHopfAlgebra ℤ (N_{ab}^c)` over triples with `a, b ≠ u`, with a coaction
on the F-symbol coordinate ring representing the gauge action; likewise the module gauge group on
the module-symbol coordinate ring. The fusion and separable locus is the principal open where
`∏_a s_a` and `∑_a (s_a s_ā)⁻¹` are units; it is gauge invariant. *Needs:* 7.1, 5.1; Tau Ceti
`GeneralLinear.coordinateHopfAlgebra`.

**Checks.**

- in characteristic `2`, `C₂` has `s_1 = 1` a unit and `∑ (s_a s_ā)⁻¹ = 0`: the fusion locus
  is nonempty and the separable locus is empty.
- for `C₂` over ℂ, the normalized gauge group is `GL₁` and fixes the two F-points
  `x = ±1`; each has squared-norm sum `2`, so both belong to the separable locus.
- for unit fusion rules all tensor gauge factors are absent, so the gauge group is
  trivial and both localization functions equal `1`; localizing must leave the coefficient
  ring unchanged, including after base change to `𝔽₂`.

### 7.3 Finite orbits

Let `K` be algebraically closed, `X = Spec 𝒪` with `𝒪` a finitely generated
`K`-algebra, and `G` a group scheme over `K` whose coordinate Hopf algebra `H` is finitely
generated and a domain, acting on `X` as in `TauCeti.SchemeAction.isConstructible_orbit`. Suppose that for
every `x : 𝒪 →ₐ[K] K`, every `A` in `C_K` and every `y : 𝒪 →ₐ[K] A` with `π ∘ y = x`, there is
`g : H →ₐ[K] A` with `y = g · x`. Then `X(K)` has finitely many `G(K)`-orbits, each an irreducible
component of `X(K)` ([EGNO] proof of Theorem 9.1.4, p. 276, which argues via tangent spaces).
Proof route, each step a target:

- with `A = 𝒪_{X,x}/𝔪^n` for `n ≥ 1` and Krull's intersection theorem, the kernel of the orbit comorphism
  `𝒪 → H` maps to `0` in `𝒪_{X,x}`;
- so the orbit closure of `x`, which is irreducible because `H` is a domain, contains every
  component through `x`; so `x` lies on exactly one component `Z_x`, the orbit closure;
- by `TauCeti.SchemeAction.isConstructible_orbit` and `Topology.IsConstructible.dense_interior` the orbit contains a dense open
  subset of `Z_x`; two points of `Z_x` therefore have meeting orbits (using that finite-type
  `K`-algebras are Jacobson), so `Z_x` is one orbit;
- finiteness follows from `NoetherianSpace.finite_irreducibleComponents`.

*Needs:* SchemeAndStackFoundations §4.2; Tau Ceti `TauCeti.SchemeAction.isConstructible_orbit`,
`Topology.IsConstructible.dense_interior`.

**Checks.**

- `𝔾_a` translating `𝔸¹_K`: one orbit, one component, and the comorphism `x ↦ t` has kernel
  `0`. The trivial group on `Spec K[ε]/(ε²)` fails the hypothesis, through the nonconstant lift
  `ε ↦ ε`.

### 7.4 Isolated points

With `H = K`: if every `A`-point lifting a `K`-point is constant, `X(K)`
is finite. *Needs:* 7.3.

**Checks.**

- `𝒪 = K × K` with the trivial group: two points.

### 7.5 Points over a subfield

For an algebraically closed subfield `F ⊆ K` and
`𝒪 = K ⊗_F 𝒪_F` with `𝒪_F` finitely generated, every nonempty Zariski-open subset of `X(K)`
contains a point coming from `𝒪_F →ₐ[F] F`: expand a function in an `F`-basis of `K` and apply the
Nullstellensatz over `F`. If `G` and the action are defined over `F`, every orbit in 7.3 contains
such a point. *Needs:* 7.3.

**Checks.**

- `F = ℚ̄ ⊆ ℂ`, `X = 𝔸¹`: the open set `x ≠ π` contains the `F`-point `0`.

### Examples

The C₂ parameter rings in 7.1–7.2 and the affine-line and dual-number examples in 7.3–7.5 test localization and the orbit hypotheses.

### Dependencies

Layers 5 and 6; PresentationsOfMonoidalCategories Layer 0; SchemeAndStackFoundations §4.2; the pinned general-linear group schemes, constructible-orbit, Jacobson and Krull-intersection APIs.

## Layer 8: finiteness theorems

Let `K` be algebraically closed.

### 8.1 Fusion categories

([ENO] Theorem 2.28, p. 9, and §9.1, p. 43;
[EGNO] Theorem 9.1.4, p. 276, in characteristic zero). Let `N` be
fusion rules with a duality involution. There are finitely many `P₁, …, Pₘ : FSymbols K N` such
that every separable fusion category `C` over `K` with a bijection `e : SimpleClasses C ≃ ι`
sending `𝟙` to `u` and `fusionCoeff` to `N` is `K`-linearly monoidally equivalent to some
`Model Pᵢ`. The characteristic-zero family formulation is
`finite_fusion_representatives`: for any family of fusion categories in fixed object and
morphism universes, with bijections of simple classes to one finite type preserving `N`, a finite
subset of the family represents every member up to linear monoidal equivalence. *Needs:* 5.5, 7.2, 7.3; PresentationsOfMonoidalCategories Layers 2, 3.

**Checks.**

- fusion rules `ℤ/2` over `K` with `char K ≠ 2`: exactly two classes, `F^{111}_1 = ±1`. With
  `char K = 2`: one class, and it is not separable, so the list of separable ones is empty.
  Fibonacci rules over `ℂ`: two classes, Fibonacci and Yang–Lee.

### 8.2 Braidings

([ENO] Remark 2.33, p. 10, with §9.1, p. 43). For `P` separable, `RSymbols P` is finite. For `C`
separable and fusion over `K`, `Finite (BraidedCategory C)`, since a braiding is determined by
its R-symbols in a fixed fusion basis. The characteristic-zero signature is
`finite_braidedCategory`. *Needs:* 5.6, 7.1, 7.4.

**Checks.**

- with `char K ≠ 2`, `F^{111}_1 = 1` has braidings `R^{11}_0 = ±1` and `F^{111}_1 = −1` has
  `±i`; with `char K = 2` there is one braiding.

### 8.3 Braided fusion categories

With `N` as in 8.1, there are finitely many separable braided
fusion categories with fusion rules `N` up to `K`-linear braided monoidal equivalence. This is a
deduction from 8.1 and 8.2; compare [ENO] Theorem 2.28, p. 9, and Remark 2.33, p. 10.
The characteristic-zero family signature `finite_braided_fusion_representatives` has the same
hypotheses as the family formulation of 8.1, with braidings, and uses braided equivalences.
*Needs:* 8.1, 8.2.

**Checks.**

- `ℤ/2` over `ℂ`: four braided classes `(F, R) = (1, ±1), (−1, ±i)`.

### 8.4 Module categories of fixed rank

([ENO] Corollary 2.35, p. 10, and §9.1, p. 43;
[EGNO] Corollary 9.1.6(i), p. 277, in characteristic zero). For `C` separable and fusion over `K` and each `r`, there are finitely many
`K`-linear semisimple left module categories with split simples, of rank `r`, up to equivalence
of module categories. In `finite_module_representatives`, for any family of such Hom-finite
module categories in fixed universes and characteristic zero with exactly `r` simple classes,
a finite subset represents every member by a linear equivalence whose functor has
`Functor.LeftLinear C` structure; the action is additive and `k`-linear in both variables.
*Needs:* 6.3, 6.4, 6.6, 6.7, 7.1, 7.2, 7.3.

**Checks.**

- over `Vec`, one module category of each rank.

### 8.5 Indecomposable module categories

There are finitely many indecomposable ones in
total ([EGNO] Corollary 9.1.6(ii), p. 277, in characteristic zero; in arbitrary characteristic,
combine 6.8 with the separable fixed-rank result 8.4). The characteristic-zero family signature
`finite_indecomposable_module_representatives` uses the same hypotheses as 8.4 without fixed rank,
with nonempty simple classes and, for every pair of simples `S, T`, an object `X` with
`Hom(X ⊙ S, T) ≠ 0`; by 6.8 this expresses indecomposability. *Needs:* 6.8, 8.4.

**Checks.**

- Over `Vec` the semisimple module categories are `Vecʳ`, one for each rank `r`. Only `r = 1` is
  indecomposable: in `Vec²`, `Hom(X ⊙ S, T) = 0` for the two distinct simples and every `X`.
  Without that hypothesis the family of all `Vecʳ` has no finite set of representatives.

### 8.6 Fields of definition

Let `F` be the algebraic closure
of the prime field in `K`. Every separable fusion category over `K` is equivalent to
`Model (P.map (algebraMap F K))` for some `P : FSymbols F N`; for such `P`, every braiding is
`R.map (algebraMap F K)` for some `R : RSymbols P`, and every module category is equivalent to
the module model of the scalar extension of `Q` from `F` to `K` for some `Q` over `P`. This is deduced from 7.5; [EGNO] Corollary 9.1.8, p. 277, gives
the characteristic-zero field-of-definition result. *Needs:* 7.5, 8.1, 8.2, 8.4.

**Checks.**

- the semion has `F = −1`, `R = i`, both algebraic over `ℚ`.

### Examples

The C₂ and Fibonacci counts, the Vec module categories and the semion field of definition are computed in 8.1–8.6.

### Dependencies

Layers 5–7; PresentationsOfMonoidalCategories Layers 2–3.

## Layer 9: characteristic zero

### 9.1 Ocneanu rigidity in characteristic zero

For `K` algebraically closed of characteristic
zero every fusion category is separable (PivotalSpherical 6.9), so 4.1, 5.5, 5.6, 6.6 and 8.1 to
8.6 hold without the separability hypothesis. *Needs:* 4.1, 5.5, 5.6, 6.6, 8.1–8.6;
PivotalSpherical 6.9.

**Checks.**

- `ℤ/2` over `ℂ`: `H^n = 0` for `n > 0`, two fusion classes and two braidings on each;
  separability from `normGlobalDim = 2`.

### 9.2 Finite tensor functors and tensor-autoequivalence classes

For `C` separable fusion and `D` fusion over an algebraically closed
`k`, prove that there are finitely many `k`-linear strong tensor
functors `C ⥤ D` up to monoidal isomorphism, and that `π₀ Aut_⊗(C)` is
a finite group under composition, with inverse and choice independence
([ENO] Theorem 2.31, p. 9; [ENO] §9.1, p. 43, records that the theorem
holds in positive characteristic and needs only nondegeneracy of the
source). The characteristic-zero form follows by 9.1.

Bound the multiplicities of a functor's images on the finite simple
family by Frobenius–Perron dimensions, through
`TauCeti.frobeniusPerronDim` and `TauCeti.one_le_frobeniusPerronDim`;
the pinned library has no lemma that a tensor functor preserves
Frobenius–Perron dimensions, so proving that invariance is a step of
this target. For each of the finitely many possible image matrices
construct the finite-dimensional tensorator and unit-constraint
variety, its coherence equations and change-of-basis action. Conclude
with 4.2, which gives `H_DYⁿ(F) = 0` for separable `C`, and with the
orbit theorem 7.3 and the coordinate ring and gauge group scheme of
7.1–7.2: every isomorphism orbit is open and the orbits are finite in
number by finite type. Construct transport to the actual functor
category, not only numerical assignments to simples. An action trivial
on objects need not be trivial on morphisms before a monoidal natural
comparison is supplied.

For `C` separable fusion and braided over `k` of characteristic other than 2 with a
balanced structure `θ`, and `f` an invertible object of the transparent
centre of `C` with `θ_f = −id_f`, prove `f ⊗ X ≇ X` for every simple
`X`: transparency makes the double braiding of `f` with `X` the
identity, so `θ_(f ⊗ X) = θ_f ⊗ θ_X`, and an isomorphism `f ⊗ X ≅ X`
would give `θ_X = −θ_X`, hence `θ_X = 0`, against invertibility of the
twist. Deduce `Nat(f ⊗ id, id) = 0`. Then, for the identity functor
with coefficients `X = (f, c_(f,−))` and `Y = 𝟙` in `Z(id)`, the
Davydov–Yetter cochain spaces of 3.1 are products over tuples of simple
representatives by 0.2, so degree 0 is `Hom(f, 𝟙)`, which vanishes
because `f` is invertible with `θ_f = −id_f` and hence `f ≇ 𝟙`, and
degree 1 vanishes by the previous sentence; with
`H_DY²(id; X, Y) = 0` from 4.1 every 2-cocycle with these coefficients
is therefore zero. The coefficient complex, its tensor-constraint
coboundary maps and the positive-degree vanishing are 3.1, 4.1 and 9.1
and are not restated here ([GHS] Definition 3.3, p. 14; Corollary 3.18,
p. 25; Remark 3.19, p. 26, for algebraically closed k with nonzero
global dimension of the source). The coefficients are the two objects
of Z(id), not ungraded coefficient vector spaces. Vanishing of H²
and of the degree-one cochain space together implies that every
2-cocycle is zero: ker δ²=im δ¹=0.

The free-action statement alone requires fusion, not separability;
separability is used for the cohomology vanishing, and characteristic
zero supplies it by 9.1. The consumer
AccessibleTensorTowersAndCompactReconstruction §5.2 uses the intrinsic
Drinfeld-isomorphism proof of [EGNO] Proposition 9.15.4(i), p. 318,
over ℂ instead of choosing a balanced twist. Its §5.3 takes the
coefficient vanishing directly from 3.1, 4.1 and 9.1.

**Checks.**

- Super vector spaces over `ℂ`: `f ⊗ 𝟙 = f ≇ 𝟙` and `f ⊗ f = 𝟙 ≇ f`,
  so by 0.2 both `Nat(f ⊗ id, id)` and `Hom(f, 𝟙) ⊕ Hom(𝟙, f)` are zero.
- Ising: the invertible `ψ` has `θ_ψ = −1` but is not transparent, and
  `ψ ⊗ σ ≅ σ`, so `Nat(ψ ⊗ id, id)` is one-dimensional. Transparency
  cannot be dropped.
- `Rep(S₃)` over `ℂ`: the sign character is transparent with `θ = 1`
  and fixes the two-dimensional simple, so `Nat(f ⊗ id, id)` is again
  one-dimensional. `θ_f = −id_f` cannot be dropped.
- `Vec(C₂) ⥤ Vec` over `ℂ`: `H²(C₂, ℂˣ) = 0`, so there is one fibre
  functor up to monoidal isomorphism.

*Needs:* 0.1–0.4, 1.1, 3.1, 4.1, 4.2, 7.1–7.3, 9.1;
BraidedFusionAndModularData §0.1; PivotalSpherical Layer 10;
Tau Ceti `frobeniusPerronDim`, `one_le_frobeniusPerronDim`.

### Examples

The C₂ example in 9.1 specializes both the vanishing theorem and the finiteness counts.

### Dependencies

Layers 4–8; PivotalSpherical §6.9. §9.2 also uses Layers 0–3 and 7,
PivotalSpherical Layer 10 and BraidedFusionAndModularData §0.1, as its own `*Needs:*` line says.

## Downstream consumers

The finiteness and deformation theorems apply to fusion categories with fixed fusion rules
and their semisimple module categories.

## Scope and ownership

- **Generality.** Fusion categories (simple unit), braided fusion categories, and semisimple
  module categories with split simples over fusion categories, over an algebraically closed field
  `k` of any characteristic. The core hypothesis is that the global dimension is nonzero; Layer 9
  removes it in characteristic zero. Symbol and module presentations use commutative rings;
  deformations use the Artinian coefficient category `C_k` and `k⟦t⟧`.
- **Owned here.** Everything in the Summary. In particular: the centre Z(F) of a
  non-unitary tensor functor and its induction functors; comonad cohomology; Davydov–Yetter
  cohomology; presentations of module categories by symbols; the orbit-counting lemma. Target
  9.2 owns the finiteness of tensor functors between two fixed fusion categories and of
  `π₀ Aut_⊗(C)`, and the vanishing of the central-coefficient 2-cocycles of the identity
  functor for a transparent invertible object of twist `−1`.
- **Not owned here.**
  - [PivotalSpherical](../PivotalSpherical/README.md) owns the fusion infrastructure: finite
    semisimple categories, simple classes, fusion coefficients, Perron–Frobenius, the squared norm
    and the global dimension without a pivotal structure (6.1, 6.2), the Radford isomorphism and
    the pivotalization (6.4 to 6.8), nonvanishing of the global dimension in characteristic zero
    (6.9), and the induction functor of the absolute centre with its averaging identity (11.1,
    11.2).
  - [PresentationsOfMonoidalCategories](../PresentationsOfMonoidalCategories/README.md) owns
    `FSymbols`, `RSymbols`, `Model P`, gauge, extraction and classification.
  - [CategoricalOperatorAlgebras](../CategoricalOperatorAlgebras/README.md) CA6 owns the unitary
    relative centre. Target 1.3 here compares the two.
  - [SchemeAndStackFoundations](../SchemeAndStackFoundations/README.md) §4.2 owns the Artinian
    coefficient category and small extensions.
- **Excluded.** Multifusion categories; non-semisimple finite tensor categories, where
  Davydov–Yetter cohomology can be nonzero ([GHS] Remark 5.2, p. 35); bimodule categories and
  Morita theory; weak Hopf algebras; unitary structures.

The transparent centre and its simple classes are owned by
BraidedFusionAndModularData §0.1, not by §9.2.

## Exact supplier contracts

### From Mathlib

- Monoidal: `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear`, `RigidCategory`,
  `ExactPairing`, `Functor.Monoidal`, `NatTrans.IsMonoidal`, `BraidedCategory`,
  `MonoidalOpposite` (`Cᴹᵒᵖ`), `Center`, `HalfBraiding`, `Center.forget`, `Center.ofBraided`,
  `MonoidalLeftAction`, `curriedActionMop`, `Functor.LeftLinear`, `Functor.pi`.
- Homological: `Comonad`, `Adjunction.toComonad`, `SimplicialObject.Augmented.ExtraDegeneracy`
  and `ExtraDegeneracy.homotopyEquiv` (`Mathlib/AlgebraicTopology/ExtraDegeneracy.lean`),
  `SimplexCategory.rev`, `SimplexCategory.rev_map_δ`, `SimplexCategory.rev_map_σ`
  (`Mathlib/AlgebraicTopology/SimplexCategory/Rev.lean`),
  `alternatingCofaceMapComplex`, `HomologicalComplex.homology`.
- Commutative algebra: `Ideal.iInf_pow_eq_bot_of_isLocalRing` (Krull intersection),
  `PrimeSpectrum.isConstructible_comap_image` (Chevalley),
  `NoetherianSpace.finite_irreducibleComponents`, `isJacobsonRing_of_finiteType`,
  `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (Nullstellensatz), `PowerSeries`.

### From Tau Ceti

Each item is implemented at the pin.

- Fusion: `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.natTrans_ext_of_simple`
  (`CategoryTheory/Semisimple/Basic.lean`), `TauCeti.SimpleClasses`, `TauCeti.fusionCoeff`,
  `TauCeti.endAlgEquivOfSimple` (`CategoryTheory/Preadditive/Schur.lean`),
  `TauCeti.nonempty_iso_rightDual_rightDual` (`CategoryTheory/Semisimple/Rigid.lean`),
  `TauCeti.doubleRightDualFunctor`, `TauCeti.globalDim`, `TauCeti.globalDim_ne_zero`.
- Frobenius–Perron dimensions: `TauCeti.frobeniusPerronDim` and
  `TauCeti.one_le_frobeniusPerronDim`
  (`CategoryTheory/Semisimple/FrobeniusPerron.lean`), for §9.2's multiplicity bound.
- Balanced structure: `TauCeti.BalancedCategory`
  (`CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`), for §9.2's chosen-twist variant.
- Duals along functors: `CategoryTheory.Functor.mapExactPairing`
  (`CategoryTheory/Monoidal/Rigid/Functor.lean`).
- The centre: `CategoryTheory.Center.instAbelian`, `Center.rigidCategory`, `Center.pivotalCategory`.
- Module objects: `Monoidal/Mod/InternalHom.lean`, `Monoidal/Mod/Closed.lean`.
- Group schemes and orbits: `GeneralLinear.coordinateHopfAlgebra`, `GeneralLinear.groupScheme`;
  `TauCeti.SchemeAction.isConstructible_orbit` and `TauCeti.SchemeAction.isLocallyClosed_orbit`
  (`AlgebraicGeometry/GroupAction/LocallyClosed.lean`), for a group object `G` in `Over S` acting
  by `ModObj G X`; `Topology.IsConstructible.dense_interior` (`Topology/Constructible/Basic.lean`).

### From other roadmaps, as targets

- PivotalSpherical: 3.3 `IsSplitSimpleFamily` and its dual-basis API; 6.1 `doubleDualTrace` and
  `squaredNorm`, 6.2 `normGlobalDim` and `normGlobalDim_eq_globalDim`, 6.9
  `normGlobalDim_ne_zero` in characteristic zero, 11.1 the induction functor `I` of the absolute
  centre, 11.2 its averaging identity.
  Layer 10 supplies the balanced structure used by §9.2, without
  requiring its spherical-implies-ribbon theorem.
- BraidedFusionAndModularData §0.1: the transparent centre and its
  simple classes, with transparency expressed by the identity double braiding.
- PresentationsOfMonoidalCategories: Layers 0 to 5 (`FSymbols`, `RSymbols`, `map`, `reindex`,
  `Model`, extraction and reconstruction, the gauge group and the
  classification, the rigidity criterion), and Layer 6 (`(simple a)ᘁᘁ = simple a`).
- SchemeAndStackFoundations §4.2: the Artinian coefficient category `C_Λ`, dual numbers, small
  extensions.
- CategoricalOperatorAlgebras CA6: the unitary relative centre.

## References

- [ENO] P. Etingof, D. Nikshych, V. Ostrik, *On fusion categories*, Ann. of Math. 162 (2005),
  arXiv:math/0203060v11: Proposition 2.1 (p. 4), Theorems 2.27, 2.28, 2.31 (p. 9), Remark 2.33,
  Corollary 2.35 (p. 10), §7.3 (pp. 28–29), §9.1 (p. 43).
- [GHS] A. M. Gainutdinov, J. Haferkamp, C. Schweigert, *Davydov–Yetter cohomology, comonads and
  Ocneanu rigidity*, Adv. Math. 414 (2023), 108853, arXiv:1910.06094v2: Definition 2.4 (p. 7),
  Proposition 2.12 (p. 10), Definitions 3.1–3.3 (pp. 13–14), Remark 3.7 and (3.14) (p. 15),
  Theorem 3.11 (pp. 18–19), Lemma 2.5 (p. 7), Corollary 3.12 (p. 18), Lemma 3.17 and Corollary 3.18 (pp. 24–25),
  Remark 3.19 (p. 26), Remark 5.2 (p. 35). Page numbers for [GHS] and [ENO] refer to the cited arXiv versions.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Mathematical
  Surveys and Monographs 205 (2015): Proposition 7.1.6 (p. 133), Example 7.4.10 and Exercise 7.4.11 (p. 137),
  Example 7.22.5 (p. 184), Theorem 9.1.4 (p. 276), Corollaries 9.1.6 and 9.1.8 (p. 277),
  Lemma 9.3.1 and Theorem 9.3.2 (p. 279).
  Proposition 9.15.4(i) (p. 318) gives the intrinsic free-action statement
  consumed by AccessibleTensorTowersAndCompactReconstruction §5.2.
- [BB] M. Barr, J. Beck, *Homology and standard constructions*, in Seminar on Triples and
  Categorical Homology Theory, Lecture Notes in Math. 80 (1969), §§1, 4.
- A. Davydov, *Twisting of monoidal structures*, arXiv:q-alg/9703001.
- D. Yetter, *Braided deformations of monoidal categories and Vassiliev invariants*, Contemp.
  Math. 230 (1998).
- [Ostrik] V. Ostrik, *Module categories, weak Hopf algebras and modular invariants*, Transform.
  Groups 8 (2003), arXiv:math/0111139v1: §2.1, Proposition 1 (p. 2), Lemma 1 (p. 3),
  Definition 6 and Remark 3 (pp. 5–6). Page numbers refer to this arXiv version.
