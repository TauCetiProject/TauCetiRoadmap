# Roadmap: monoidal supercategories

**Summary.** Frobenius Heisenberg categories need the signed string diagrams, envelopes and
products built here. These constructions support their basis theorems and the identification of
the split Grothendieck ring of the Karoubi envelope of the Heisenberg category with the
Heisenberg double.

A *supercategory* is a category enriched in super modules: every Hom space is
`ℤ/2`-graded and composition is even. In a *monoidal supercategory* the tensor product of
morphisms obeys the super interchange law, `(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)`.
So sliding an odd morphism past another changes a sign, and string diagrams are invariant only up
to those signs. These categories carry every diagrammatic categorification with odd generators:
Frobenius superalgebras in Frobenius Heisenberg categories, Clifford algebras in isomeric
categorification, odd nilHecke algebras and odd Khovanov homology, and Lie
superalgebras.

A *`Π`-supercategory* has, for each object `λ`, an object `Πλ` with an odd isomorphism `Πλ ≅ λ`.
The comparison theorems are those of Brundan–Ellis, *Monoidal supercategories* (cited as BE), and
the roadmap proves them.

- *Envelopes.* The `Π`-envelope `A_π` of a supercategory `A` is a `Π`-supercategory, and
  restriction along `A → A_π` is a superequivalence `ℋom(A_π, B) ≃ ℋom(A, B)` for every
  `Π`-supercategory `B`: `−_π` is left 2-adjoint to the forgetful 2-functor.
- *Supercategories versus `Π`-categories.* Taking even morphisms makes a `Π`-supercategory into a
  `Π`-category: an ordinary category with an endofunctor `Π` and an isomorphism `ξ : Π² ≅ id`. The
  associated-supercategory construction inverts this: the 2-supercategory of `Π`-supercategories is
  2-superequivalent to the 2-supercategory `D₂(Π-ℭ𝔞𝔱)` associated to the 2-category of
  `Π`-categories.
- *Monoidal versions.* The same comparison holds for monoidal `Π`-supercategories and monoidal
  `Π`-categories, strict or not, as an equivalence of categories. The `Π`-envelope of a monoidal
  supercategory is monoidal, with BE's sign formula. Monoidal superfunctors extend along `A → A_π`
  uniquely up to unique isomorphism. Every monoidal supercategory is monoidally superequivalent to a
  strict one.
- *2-supercategories.* For strict targets, restriction along the envelope is an equivalence of the
  categories of 2-superfunctors and 2-natural transformations, and with supermodifications it is a
  2-superequivalence. The associated-`Π`-2-supercategory construction is compatible with 2-natural
  transformations. BE's global 2-adjunction and 2-equivalence are not used, because 2-natural
  transformations do not form a 2-category. This is the setting for super Kac–Moody 2-categories.
- *Graded versions and Grothendieck rings.* Graded supercategories, `(Q, Π)`-envelopes, and super
  Karoubi envelopes. The split Grothendieck ring of a graded monoidal supercategory is an algebra
  over `ℤ_π[q, q⁻¹]`, where `ℤ_π = ℤ[π]/(π² − 1)`.

Beyond BE, the roadmap builds strict monoidal supercategories and 2-supercategories presented by
generators and relations with parities, with their string-diagram calculus and pivotal structures.
It also builds module supercategories, symmetric products, localizations, and free symmetric
monoidal supercategories on an algebra, which Frobenius Heisenberg categories need.

The roadmap builds on Mathlib's graded algebra, graded objects and bicategories, and on
EnrichedCategories: a supercategory is a category enriched in superspaces, and
EnrichedCategories supplies its natural transformations, products, opposites and functor
supercategories. Alex Ellis's `string-diagrams-lean` supplies Brundan–Ellis
constructions and string-diagram presentations for Layers 0–5.

Layer 0 builds superspaces, superalgebras and superbimodules. Layer 1 builds supercategories,
`Π`-supercategories, envelopes and the comparison with `Π`-categories. Layer 2 builds monoidal
supercategories, their `Π`-versions and their strictification. Layer 3 builds 2-supercategories.
Layer 4 builds graded versions, Karoubi envelopes and Grothendieck groups. Layer 5 builds
presentations and string diagrams. Layer 6 builds module supercategories, symmetric products and
localizations.

## Conventions

- **Base.** `k` is a commutative ring. A *superspace* is a `ℤ/2`-graded `k`-module
  `V = V_0̄ ⊕ V_1̄`. The braiding `v ⊗ w ↦ (−1)^(|v||w|) w ⊗ v` makes superspaces a symmetric
  monoidal category `SVec`. Graded superspaces carry an extra `ℤ`-grading, which never contributes
  signs.
- **Superalgebras** are `k`-algebras with a `GradedAlgebra` grading by `ZMod 2`. Tensor products
  have the product `(a′ ⊗ b)(a ⊗ b′) = (−1)^(|a||b|) a′a ⊗ bb′` (Mathlib's `GradedTensorProduct`).
  BE's super-opposite (Remark 1.3) has `a • b = (−1)^(|a||b|) ba`.
- **Lean carriers.** `SVec` is `SuperModuleCat k`, a type synonym of Mathlib's
  `GradedObject (ZMod 2) (ModuleCat k)` with Mathlib's monoidal structure
  `GradedObject.monoidalCategory` and the Koszul braiding, which is `(−1)^(ij)` times the braiding
  of `ModuleCat k` on the summand `V_i ⊗ W_j` (§0.1). The synonym keeps Mathlib's unsigned
  `GradedObject.symmetricCategory` off it; Tau Ceti's `TauCeti.koszulSymmetricCategory` on cochain
  complexes is the model. A supercategory is a Mathlib `EnrichedCategory (SuperModuleCat k) C`, as
  Tau Ceti's `TauCeti.DGCategory` is a category enriched in cochain complexes, and a superfunctor is
  a Mathlib `EnrichedFunctor`. The underlying category is Mathlib's `ForgetEnrichment`, whose
  morphisms are the even morphisms. Even supernatural transformations are EnrichedCategories'
  `V`-natural transformations `CenterUnitGradedNatTrans`. Odd ones are Mathlib `GradedNatTrans` at
  the Drinfeld-center object `Center.ofBraided` of the odd line `Πk`, whose half-braiding is the
  Koszul braiding, so that their naturality square is BE's sign rule. `A ⊠ B` is Tau Ceti's
  `TauCeti.tensorEnrichedCategory` on `A × B`, with the signs of the next item, the opposite
  supercategory is Mathlib's `EnrichedCategory.opposite`, and for small `A`, `ℋom(A, B)` is
  EnrichedCategories' functor `V`-category `[A, B]` at `V = SVec`. Graded superspaces are
  `GradedObject (ℤ × ZMod 2) (ModuleCat k)` with the sign of the parity components, and graded
  supercategories are enriched in them.
- **The product `⊠` and BE's tensor product of morphisms.** Mathlib's `eComp` composes in
  diagrammatic order, `(X ⟶[V] Y) ⊗ (Y ⟶[V] Z) ⟶ (X ⟶[V] Z)`, and in
  `TauCeti.tensorEnrichedCategory` it first applies `MonoidalCategory.tensorμ`
  (`TauCeti.eComp_tensor_eq`), which braids the second factor of the first morphism past the
  first factor of the second. Write `f ⊗ₜ g` for the morphism of `A ⊠ B` given by `f` and `g`.
  Composition in the carrier is then `(f ⊗ₜ g) ∘ (h ⊗ₜ k) = (−1)^(|f||k|) (f ∘ h) ⊗ₜ (g ∘ k)`,
  while BE's product (BE after Example 1.2) has
  `(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)`. The identity on objects with
  `f ⊗ g ↦ (−1)^(|f||g|) f ⊗ₜ g` is an isomorphism of supercategories from BE's product to
  `A ⊠ B`. Throughout, `f ⊗ g` is BE's: for a superfunctor `⊗ : C ⊠ C → C`, the morphism `f ⊗ g`
  is `(−1)^(|f||g|)` times the image of `f ⊗ₜ g`. So `f ⊗ 1` and `1 ⊗ g` are the images of
  `f ⊗ₜ 1` and `1 ⊗ₜ g`, `f ⊗ g = (f ⊗ 1) ∘ (1 ⊗ g)`, and the super interchange law
  `(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)` (BE (1.1), Definition 1.4) holds as
  printed. Likewise the horizontal composite `yx` of 2-morphisms in a 2-supercategory is
  `(−1)^(|x||y|)` times the image of `y ⊗ₜ x` under the composition superfunctor. Every formula
  in this roadmap for `f ⊗ g`, for `yx` or for composition in a product `⊠`, including BE's, is in
  this convention.
- **Monoidal supercategories and 2-supercategories.** Neither is a Mathlib `MonoidalCategory` or
  `Bicategory` on all morphisms: `whisker_exchange` fails for two odd morphisms. A monoidal
  supercategory (BE Definition 1.4) is a supercategory `C` with a superfunctor `⊗ : C ⊠ C → C`, a
  unit object, and an associator and unitors that are isomorphisms of the underlying category,
  natural for morphisms of both parities, with the pentagon and triangle axioms. It is strict when
  these are identities. Strict or not, its underlying category of even morphisms is a Mathlib
  `MonoidalCategory`, and a monoidal `Π`-category is a Mathlib `MonoidalCategory` with the data of
  BE Definition 1.14. A
  2-supercategory (BE Definition 2.2) is the same structure on many objects: supercategories
  `ℋom_𝔄(λ, μ)`, composition superfunctors `ℋom_𝔄(μ, ν) ⊠ ℋom_𝔄(λ, μ) → ℋom_𝔄(λ, ν)`, identity
  1-morphisms, and associators and unitors that are even supernatural isomorphisms, with the
  pentagon and triangle axioms. Its underlying bicategory of even 2-morphisms is a Mathlib
  `Bicategory`, and a 2-superfunctor gives a Mathlib `Pseudofunctor` of underlying bicategories.
- **Diagrams** are read bottom to top; `f ⊗ g` puts `f` to the left of `g`.
- **Signs.** BE's signs are used, with `ξ = ζζ` (BE Definition 1.7), except in four places, each
  stated in full in the layer that builds it:
  - odd ∘ odd in the associated `Π`-supercategory (Layer 1) is `ĝ ∘ f̂ = −ξ_ν ∘ Πg ∘ f`; BE (5.2)
    prints `ξ_ν ∘ Πg ∘ f`. The proof of BE Lemma 5.1 uses `ζ_(Πν) ∘ Πg = −g ∘ ζ_μ` for the even
    morphism `g : μ → Πν`, whereas supernaturality of `ζ` gives `ζ_(Πν) ∘ Πg = g ∘ ζ_μ`.
  - in the associated `Π`-2-supercategory (Layer 3), odd ∘ odd vertical composition is
    `−ξ_μ H ∘ π_μ y ∘ x` (the proof of BE Lemma 5.4 prints `ξ_μ H ∘ π_μ y ∘ x`, following (5.2)),
    and odd–odd horizontal composition is `ξ_ν KH ∘ π_ν (β_(ν,μ))⁻¹_K H ∘ yx` (BE prints a leading
    `−` after (5.5)). The proof of Lemma 5.4 uses `−ζ_ν K ζ_μ H ∘ yx = (ζ_ν K ∘ y)(ζ_μ H ∘ x)`; the
    super interchange law gives `+`, as `y` is even.
  - in the associated graded `(Q, Π)`-supercategory (Layer 4; BE after Theorem 6.13), two odd
    morphisms compose using `−ξ`; BE prints `ξ`. In degree zero this is the rule of Layer 1.
  - BE Definition 2.2(iii) and Theorem 5.5 state that 2-supercategories, 2-superfunctors and
    2-natural transformations, and the `Π`-versions, form (strict) 2-categories `2-𝔖ℭ𝔄𝔗`,
    `Π-2-𝔖ℭ𝔄𝔗` and `Π-2-ℭ𝔄𝔗`. With 2-natural transformations as 2-morphisms the interchange law
    fails (Layer 3, Check). Layer 3 states the data of a 2-natural transformation, the operations
    on them that are used, and the form of BE Theorem 5.5 that is proved.

  BE's printed signs in the constructions (5.2), (5.5) and after Theorem 6.13 are those of the same
  constructions applied to `(Π, −ξ)`, to `(π, β, −ξ)` and to the `(Q, Π)`-category data with `ξ`
  replaced by `−ξ`, respectively. With the signs above, BE Lemmas 5.1 and 5.4, Theorems 5.3 and
  6.13 and the equivalences (2) of Theorems 1.9 and 1.15 hold as printed. The printed and corrected
  signs agree when `2 = 0`; the Checks of Layers 1–3 separate them over `ℤ`.

## Layer 0: superspaces and superalgebras (MSC0)

### 0.1 Superspaces

`SVec` as `SuperModuleCat k` (Conventions; BE Example 1.2, §1.2): Mathlib's monoidal structure on
`GradedObject (ZMod 2) (ModuleCat k)` with the Koszul symmetric braiding, and the identification of
a `ℤ/2`-graded `k`-module `V = V_0̄ ⊕ V_1̄` (a `DirectSum.Decomposition`) with the graded object
`i ↦ V_i`. `SuperModuleCat k` is monoidal closed, with internal hom of parity `r` the product over
`i` of `Hom_k(V_i, W_(i+r))`, and complete, as EnrichedCategories' functor `V`-categories require.
Quotients by graded submodules; finite-dimensional superspaces over a field; graded superspaces on
`GradedObject (ℤ × ZMod 2) (ModuleCat k)` and their graded superdimension `Σ q^n π^r dim V_(n,r)`.

*Needs:* Mathlib `DirectSum`, `ZMod 2`, `GradedObject.monoidalCategory`, `SymmetricCategory`,
`MonoidalClosed`.

**Check.** For the odd line `Πk`, the braiding of `Πk ⊗ Πk` is `−1`. Mathlib's unsigned
`GradedObject.symmetricCategory` gives `1`; the two differ unless `2 = 0` in `k`.

### 0.2 Superalgebras

Superalgebras (BE Example 1.2(ii)); their tensor products with the Koszul sign of the Conventions;
super-opposites (BE Remark 1.3).

*Needs:* §0.1; Mathlib `GradedAlgebra`, `GradedTensorProduct`.

**Check.** Over `ℤ`, in `Λ(ξ) ⊗ Λ(ξ)`, `ξ` odd, `(ξ ⊗ 1)(1 ⊗ ξ) = ξ ⊗ ξ` and
`(1 ⊗ ξ)(ξ ⊗ 1) = −ξ ⊗ ξ ≠ ξ ⊗ ξ`. Without the Koszul sign both would be `ξ ⊗ ξ`; over a ring with
`2 = 0` the two products agree.

### 0.3 Superbimodules

`(A, B)`-superbimodules (BE Example 1.2(iii), 1.5(i)) with homomorphisms
`f(avb) = (−1)^(|f||a|) a f(v) b`; the balanced tensor product over a superalgebra.

*Needs:* §0.2.

### 0.4 Symmetric Frobenius superalgebras

Symmetric Frobenius superalgebras over `k`. Such an `A` is free of finite rank, possibly with an
integer grading. It carries a homogeneous supersymmetric trace whose pairing is **perfect**.
Given a finite homogeneous basis of `A`, prove that the dual basis for this pairing is homogeneous.
Over a general ring the existence of such a basis is an extra hypothesis for this assertion alone.
Nondegeneracy is not enough over a ring. Frobenius Heisenberg categories use the
case of an even trace of degree `−2d`. Construct the basis-independent Casimir tensor. Two even
homogeneous traces of the same degree differ by a degree-zero even central unit
(Brundan–Savage–Webster, *Foundations of Frobenius Heisenberg categories*, cited as BSW-F,
(4.1)–(4.4), the proof of Lemma 5.3, Remark 10.8). Over a field, for purely even and trivially
graded `A`, these traces are Tau Ceti's symmetric Frobenius functionals
`LinearMap.IsSymmetricFrobeniusFunctional`, and `A` is symmetric Frobenius in the sense of
`TauCeti.IsSymmetricFrobenius`.

*Needs:* §0.2; Tau Ceti `LinearMap.IsSymmetricFrobeniusFunctional`, `TauCeti.IsSymmetricFrobenius`.

**Checks.** Over a field, for finite-dimensional, purely even and trivially graded `A`, a linear
form is a symmetric Frobenius trace of degree zero exactly when it is a
`LinearMap.IsSymmetricFrobeniusFunctional`. Over `ℤ`, on the purely even `A = ℤ[x]/(x²)`, the form
`t(a + bx) = b` is a symmetric Frobenius trace, while `t(a + bx) = 2b` is symmetric with
nondegenerate but not perfect pairing (Gram determinant `−4`), so it is not one.

### 0.5 Symmetric superalgebra

Construct the symmetric algebra in supermodules as the quotient of the tensor algebra by the Koszul
commutators and the squares of odd elements. Give its universal property for parity-preserving maps
to supercommutative algebras, in which odd elements square to zero. When `2` is invertible in `k`
the squares follow from the commutators, since `v ⊗ v + v ⊗ v = 2v²` for odd `v`. Otherwise they
are imposed separately. When `2 = 0` the quotient by the commutators alone is a polynomial algebra
on odd generators. Allow an independent integer grading. Give scalar extension and its universal
property, also for supermodules over a supercommutative base.

*Needs:* §0.2.

**Check.** Over `ℤ`, let `V = ℤx` with `x` odd. The tensor algebra is `ℤ[x]`, and the Koszul
commutators `ax ⊗ bx + bx ⊗ ax = 2abx²` generate the ideal `(2x²)`. In `ℤ[x]/(2x²)` the square `x²`
is nonzero, while the symmetric superalgebra is `ℤ[x]/(x²)`.

## Layer 1: supercategories, `Π`-supercategories and envelopes (MSC1)

### 1.1 Supercategories

Supercategories (BE Definition 1.1), with the carriers of the Conventions: superfunctors;
supernatural transformations, even or odd, and their parity components; superequivalences, which
are EnrichedCategories' `V`-equivalences, so that a full, faithful and evenly dense superfunctor is
one; the underlying category of even morphisms; the product `A ⊠ B` (BE after Example 1.2) with
its composition rule, and the isomorphism of the Conventions from BE's product to it; and the
opposite supercategory with `g^op ∘ f^op = (−1)^(|f||g|)(f ∘ g)^op`. Superalgebras as one-object
supercategories (BE Example 1.2(ii)); the unit supercategory `I`.

*Needs:* §§0.1–0.2; EnrichedCategories §§1.1.1, 1.2.1, 1.3.1; Mathlib `EnrichedCategory`,
`EnrichedFunctor`, `ForgetEnrichment`, `GradedNatTrans`, `Center.ofBraided`,
`EnrichedCategory.opposite`; Tau Ceti `TauCeti.tensorEnrichedCategory`,
`TauCeti.eComp_tensor_eq`.

**Checks.** Let `A` be the one-object supercategory with endomorphism superalgebra the exterior
algebra `Λ_ℤ(ξ, η)` on odd `ξ, η`. Every odd element `aξ + bη` is an odd supernatural transformation
of the identity superfunctor. Commuting with every morphism without the sign would force
`2aξη = 2bξη = 0`, so `a = b = 0`.

Let `B` be the one-object supercategory with endomorphism superalgebra `Λ_ℤ(ξ)`, `ξ` odd. In
`B ⊠ B`, `(ξ ⊗ₜ 1) ∘ (1 ⊗ₜ ξ) = −ξ ⊗ₜ ξ` and `(1 ⊗ₜ ξ) ∘ (ξ ⊗ₜ 1) = ξ ⊗ₜ ξ`, whereas BE's rule
gives `(ξ ⊗ 1) ∘ (1 ⊗ ξ) = ξ ⊗ ξ` and `(1 ⊗ ξ) ∘ (ξ ⊗ 1) = −ξ ⊗ ξ`; the isomorphism of the
Conventions sends `ξ ⊗ ξ` to `−ξ ⊗ₜ ξ`. Reading `ξ ⊗ ξ` as `ξ ⊗ₜ ξ`, without that sign, would give
`(ξ ⊗ 1) ∘ (1 ⊗ ξ) = −ξ ⊗ ξ`, the mirrored law
`(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|f||k|) (f ∘ h) ⊗ (g ∘ k)`; it differs from BE's law since
`2 ξ ⊗ₜ ξ ≠ 0` in the free `ℤ`-module `Λ_ℤ(ξ) ⊗ Λ_ℤ(ξ)`.

### 1.2 Superfunctor supercategories

For small `A`, the supercategory `ℋom(A, B)` of superfunctors and supernatural transformations (BE
Example 1.2(iv)) is EnrichedCategories' functor `V`-category `[A, B]` at `V = SVec`: identify its
Hom superspaces in parity `r` with the supernatural transformations of parity `r` of §1.1, and its
composition with vertical composition of supernatural transformations.

*Needs:* §§0.1, 1.1; EnrichedCategories §3.2.1.

### 1.3 `Π`-categories and `Π`-supercategories

`Π`-categories and `Π`-supercategories (BE Definitions 1.6, 1.7): `ξ = ζζ`, `Πζ = −ζΠ` (BE
Corollary 3.3(i)), and the other formulas of BE Corollary 3.3.

*Needs:* §1.1.

### 1.4 The `Π`-envelope

The `Π`-envelope (BE Definition 1.10, as printed). `A_π` has objects `Π^a λ` (`a ∈ ℤ/2`) and
`Hom(Π^a λ, Π^b μ) = Π^(a+b) Hom(λ, μ)`: a homogeneous `f : λ → μ` gives `f^b_a : Π^a λ → Π^b μ` of
parity `|f| + a + b`, and for `g : λ → μ`, `f : μ → ν`, `f^c_b ∘ g^b_a = (f ∘ g)^c_a`.
`Π(Π^a λ) = Π^(a+1) λ` and `ζ_(Π^a λ) = (1_λ)^a_(a+1)`, so
`Π(f^b_a) = (−1)^(|f|+a+b) f^(b+1)_(a+1)` and `ζζ = −1`. A supercategory `A` is *`Π`-complete* if
every object of `A` is the target of an odd isomorphism. **Lemma** (BE Lemma 4.1): `J : A → A_π`
is a superequivalence if and only if `A` is `Π`-complete. **Theorem** (BE Theorem 4.3): extension
along `J` is a superequivalence `ℋom(A, νB) ≃ ℋom(A_π, B)`, natural in `A` and `B`.

*Needs:* §§1.2–1.3.

**Check.** Over a field, `k` and `Πk` are isomorphic in the `Π`-envelope of `SVec` by an odd
isomorphism but not by an even one.

### 1.5 The associated `Π`-supercategory

The associated `Π`-supercategory (BE (5.1)–(5.2), Lemma 5.1; sign of Conventions). `E₁` sends
`(A, Π, ζ)` to `(A̲, Π̲, ζζ)` and a superfunctor `F` to `(F̲, β_F)`, with
`β_F = −ζ_B F ζ_A⁻¹ : Π_B F ⇒ F Π_A`. For a `Π`-category `(A, Π, ξ)`, `D₁A = Â` has the objects
of `A`, `Hom_Â(λ, μ)_0̄ = Hom_A(λ, μ)` and `Hom_Â(λ, μ)_1̄ = Hom_A(λ, Πμ)`; write `f̂` for `f`
viewed in `Â`. For homogeneous `f̂ : λ → μ` and `ĝ : μ → ν`, `ĝ ∘ f̂` is given by `g ∘ f` if `f̂` is
even, by `Πg ∘ f : λ → Πν` if `f̂` is odd and `ĝ` even, and by `−ξ_ν ∘ Πg ∘ f : λ → ν` if both are
odd. `Π̂ = Π` on objects, `Π̂f̂` is given by `(−1)^|f̂| Πf`, and the odd `ζ̂_λ : Πλ → λ` by
`1_(Πλ)`. `D₁(F, β_F)` sends `f̂` to the morphism given by `Ff` if `f̂` is even and by
`(β_F)⁻¹_μ ∘ Ff` if it is odd. **Lemma** (BE Lemma 5.1): `E₁D₁ = I`, and `T_A : D₁E₁A → A`, the
identity on objects with `f̂ ↦ f` (even) and `f̂ ↦ ζ_μ ∘ f` (odd), is an isomorphism of
supercategories with `F T_A = T_B (D₁E₁F)`.

*Needs:* §1.3.

**Check.** In `Â`, `ζ̂_λ ∘ Π̂ζ̂_λ = ξ_λ`, so `E₁D₁A = A`; BE's printed odd ∘ odd rule gives
`−ξ_λ`. For the `Π`-category of free `ℤ`-superspaces of finite rank and even maps (BE Example 1.8,
`ξ = −1`) and `λ = ℤ`, the two rules give `−1` and `1`. They agree whenever `2 = 0`.

## Layer 2: monoidal supercategories (MSC2)

### 2.1 Monoidal supercategories

Monoidal supercategories (BE §1, Definition 1.4), with the carrier and the tensor product of
morphisms `f ⊗ g` of the Conventions: the super interchange law
`(f ⊗ g) ∘ (h ⊗ k) = (−1)^(|g||h|) (f ∘ h) ⊗ (g ∘ k)`, strictness, monoidal superfunctors, monoidal
natural transformations and monoidal superequivalences. The underlying category of a monoidal
supercategory is a Mathlib `MonoidalCategory`. `End(A)` is a strict monoidal supercategory (BE
Example 1.5(ii)), with `(x ⊗ y)_λ = x_(Kλ) ∘ F y_λ` for `x : F ⇒ G` and `y : H ⇒ K`, and
`A-SMod-A` is a monoidal supercategory (BE Example 1.5(i)).

*Needs:* §§0.3, 1.1–1.2; Mathlib `MonoidalCategory`.

**Check.** For odd endomorphisms `f, g` of the unit, `f ⊗ g = −g ⊗ f`. A nonzero witness: for the
one-object supercategory `A` with endomorphism superalgebra the exterior algebra `Λ_ℤ(f, g)` on odd
`f, g`, these are odd endomorphisms of the unit `I` of `End(A)` with `f ⊗ g = fg` and `g ⊗ f = −fg`,
which differ since `2fg ≠ 0`.

### 2.2 Monoidal `Π`-supercategories and `Π`-categories

Monoidal `Π`-supercategories and monoidal `Π`-categories (BE Definitions 1.12–1.14), the
categories `Π-SMon` and `Π-Mon` of BE (1.9), and the functor `E : Π-SMon → Π-Mon` (BE after
(1.9)), which makes a monoidal superfunctor `F` a monoidal `Π`-functor with `j = (Fζ)⁻¹ ∘ i ∘ ζ`.
A monoidal `Π`-supercategory `(A, π, ζ)` is a `Π`-supercategory with `Π = π ⊗ −` and
`ζ_λ = l_λ ∘ (ζ ⊗ 1_λ)`, and its `β` and `ξ` satisfy BE (1.6)–(1.8) and `β_π = −1` (BE after
Definition 1.12). A monoidal `Π`-category `(A, π, β, ξ)` is a `Π`-category with `Π = π ⊗ −` and
`ξ_λ = l_λ ∘ (ξ ⊗ 1_λ) ∘ a⁻¹_(π,π,λ)`; `ξΠ = Πξ` follows from (1.8) and `β_π = −1`.

*Needs:* §§1.3, 2.1.

### 2.3 The `Π`-envelope of a monoidal supercategory

**Theorem** (BE Definition 1.16, Theorem 1.15). The `Π`-envelope of a monoidal supercategory `A`
is a monoidal `Π`-supercategory, with `(Π^a λ) ⊗ (Π^b μ) = Π^(a+b) (λ ⊗ μ)`,
`f^b_a ⊗ g^d_c = (−1)^(a|g| + |f|d + ad + ac) (f ⊗ g)^(b+d)_(a+c)`, unit object `Π^0̄ 𝟙`,
`π = Π^1̄ 𝟙`, `ζ = (1_𝟙)^0̄_1̄`, and coherence maps `(a_(λ,μ,ν))^s_s` on
`(Π^p λ, Π^q μ, Π^t ν)` with `s = p + q + t`, and `(l_λ)^p_p` and `(r_λ)^p_p` on `Π^p λ`; `J` is a
strict monoidal superfunctor. For every strict monoidal `Π`-supercategory `B`, restriction along
`J` is an equivalence from the category of monoidal superfunctors `A_π → B` and monoidal natural
transformations (BE Definition 1.4(ii)–(iii)) to that of monoidal superfunctors `A → B`, with a
section on the nose, the one-object case of BE Lemma 4.7: with `π^0̄ = 𝟙`, `ζ^0̄ = 1_𝟙` and
`ζ^1̄ = ζ`, `R̃(Π^a λ) = π^a ⊗ Rλ` and `R̃(f^b_a) = (−1)^(a|f|) ((ζ^b)⁻¹ ∘ ζ^a) ⊗ Rf`; the
coherence map `c̃` on `(Π^b μ, Π^a λ)` is
`(m^(b,a) ⊗ c_(μ,λ)) ∘ (1_(π^b) ⊗ (β^a_(Rμ))⁻¹ ⊗ 1_(Rλ))`, where `β^1̄ = β`, `m^(1̄,1̄) = −ξ` and
the other `β^a`, `m^(b,a)` are identities, and `ĩ = i`. A monoidal natural transformation `θ`
extends uniquely, by `θ̃_(Π^a λ) = 1_(π^a) ⊗ θ_λ`. So, for strict `B`, an extension along `J`
exists and is unique up to a unique monoidal isomorphism restricting to the identity, but it is
not unique on the nose. For example, on the envelope of the unit supercategory over `ℚ`, the
identity and the functor multiplying each homogeneous `f` by `(−1)^|f|` both extend the
inclusion. §2.6 extends the equivalence to non-strict `B`.

*Needs:* §§1.4, 2.2.

### 2.4 Monoidal `Π`-supercategories and monoidal `Π`-categories

**Theorem** (BE Theorem 1.15). The functor `E : Π-SMon → Π-Mon` of §2.2, which sends a monoidal
`Π`-supercategory to its underlying monoidal `Π`-category, is an equivalence of categories, for
monoidal `Π`-supercategories and monoidal `Π`-categories that need not be strict. Its inverse `D`
is the one-object case of BE Lemma 5.4 with the coherence maps inserted. For a monoidal
`Π`-category `(A, π, β, ξ)`, `DA = Â` is the associated `Π`-supercategory `D₁A` of §1.5 for the
`Π`-category structure of §2.2, with the coherence maps of `A`. Write `f : λ → π ⊗ μ` for the
morphism giving an odd `f̂ : λ → μ`, and
`γ_(μ,μ′) = a_(π,μ,μ′) ∘ (β_μ⁻¹ ⊗ 1_(μ′)) ∘ a⁻¹_(μ,π,μ′) : μ ⊗ (π ⊗ μ′) → π ⊗ (μ ⊗ μ′)`. For
homogeneous `f̂ : λ → μ` and `ĝ : λ′ → μ′`, `f̂ ⊗ ĝ` is given by `f ⊗ g` if both are even; by
`a_(π,μ,μ′) ∘ (f ⊗ g)` if `f̂` is odd and `ĝ` even; by `γ_(μ,μ′) ∘ (f ⊗ g)` if `f̂` is even and `ĝ`
odd; and by `ξ_(μ⊗μ′) ∘ (1_π ⊗ γ_(μ,μ′)) ∘ a_(π,μ,π⊗μ′) ∘ (f ⊗ g)` if both are odd, with `ξ_ν` of
§2.2 and the sign of the Conventions. The odd `ζ̂ : π → 𝟙` is given by `r_π⁻¹`. **Lemma.** With
this tensor product, the unit object `𝟙`, the coherence maps of `A` and `ζ̂`, `Â` is a monoidal
`Π`-supercategory: the tensor product is a superfunctor `Â ⊠ Â → Â`, so it obeys the super
interchange law of the Conventions, and `a`, `l` and `r` are natural for morphisms of both
parities, by BE (1.6)–(1.8) and the pentagon and triangle axioms of `A`. A monoidal `Π`-functor
`(F, c, i, j)` goes to `D₁(F, β_F)`, with `(β_F)_λ = c_(π,λ) ∘ (j ⊗ 1_(Fλ))` and the same `c` and
`i`. **Lemma.** `D(F, c, i, j)` is a monoidal superfunctor: `c` is supernatural for morphisms of
both parities, by the two compatibilities of `j` with `β` and `ξ` in BE Definition 1.14(ii).
**Lemma.** `ED = I`, and `T_A : DEA → A`, the identity on objects with `f̂ ↦ f` (even) and
`f̂ ↦ ζ_μ ∘ f` (odd), is a strict monoidal superfunctor and an isomorphism, with
`F T_A = T_B (DEF)`.

*Needs:* §§1.5, 2.2.

**Check.** In `Â`, `l_𝟙 ∘ (ζ̂ ⊗ ζ̂) = ξ`, so `ED` recovers `ξ`; BE's printed odd–odd sign gives
`−ξ`. For the monoidal `Π`-category of free `ℤ`-superspaces of finite rank and even maps
(`π = Πℤ`, `ξ = −1`, BE Example 1.8) the two rules give `−1` and `1`.

### 2.5 Strictification

**Theorem** (BE after Definition 1.4). Every monoidal supercategory `A` is monoidally
superequivalent to a strict one. `A^str` has objects the pairs `(F, φ)` of a superfunctor
`F : A → A` and an even supernatural isomorphism `φ_(X,Y) : F(X) ⊗ Y ≅ F(X ⊗ Y)` compatible with the
associator, morphisms the supernatural transformations compatible with `φ`, tensor product by
composition, and unit the identity superfunctor; `X ↦ (X ⊗ −, a_(X,−,−))` and `f ↦ f ⊗ −` give a
monoidal superequivalence `A → A^str`. This is the proof of Etingof–Gelaki–Nikshych–Ostrik,
*Tensor categories*, Theorem 2.8.5, in which `f ⊗ −` is a supernatural transformation of parity
`|f|` by the super interchange law. For a monoidal `Π`-supercategory `(A, π, ζ)`, the image of `π`
and of `ζ` followed by the unitor make `A^str` a strict monoidal `Π`-supercategory. Postcomposition
with a monoidal superequivalence `S : B → B′` is an equivalence from monoidal superfunctors `C → B`
and monoidal natural transformations to those `C → B′`, commuting with restriction along any
monoidal superfunctor `C′ → C`.

*Needs:* §§2.1–2.2.

### 2.6 Extension along the envelope for non-strict targets

**Theorem** (BE Theorem 1.15, the 2-adjunction). For every monoidal `Π`-supercategory `B`, strict
or not, restriction along `J : A → A_π` is an equivalence from the category of monoidal
superfunctors `A_π → B` and monoidal natural transformations to that of monoidal superfunctors
`A → B`. Take the monoidal superequivalence `S : B → B^str` of §2.5, with `B^str` the strict
monoidal `Π`-supercategory of §2.5. Postcomposition with `S` is an equivalence on both sides and
commutes with restriction along `J`, and restriction along `J` into `B^str` is an equivalence by
§2.3. So an extension along `J` exists and is unique up to a unique monoidal isomorphism
restricting to the identity.

*Needs:* §§2.3, 2.5.

## Layer 3: 2-supercategories (MSC3)

### 3.1 2-supercategories

2-supercategories (BE Definition 2.2), with the carrier of the Conventions: 2-superfunctors,
2-natural transformations, supermodifications, and superequivalences in the two formulations given
in the prose after BE Definition 2.2, with the super Whitehead theorem relating them. The
underlying bicategory of even 2-morphisms is a Mathlib `Bicategory`, and a 2-superfunctor gives a
Mathlib `Pseudofunctor` of underlying bicategories. `𝔖ℭ𝔞𝔱`, the strict 2-supercategory of small
supercategories with the hom supercategories `ℋom(A, B)` of §1.2 (BE after Definition 2.1), and
`𝔖𝔅𝔦𝔪`, the 2-supercategory of superalgebras and superbimodules (BE §2).

*Needs:* §§0.3, 1.1–1.2; Mathlib `Bicategory`, `Pseudofunctor`.

### 3.2 Data of a 2-natural transformation

The data of a 2-natural transformation (BE Definition 2.2(iii); oplax). For 2-superfunctors
`ℝ, 𝕊 : 𝔄 → 𝔅`, `(X, x) : ℝ ⇒ 𝕊` consists of 1-morphisms `X_λ : ℝλ → 𝕊λ` and even supernatural
transformations `x_(μ,λ) : X_μ (ℝ −) ⇒ (𝕊 −) X_λ` of superfunctors
`ℋom_𝔄(λ, μ) → ℋom_𝔅(ℝλ, 𝕊μ)`. So `(x_(μ,λ))_F : X_μ (ℝF) ⇒ (𝕊F) X_λ` is even, and
`(x_(μ,λ))_G ∘ X_μ (ℝφ) = (𝕊φ) X_λ ∘ (x_(μ,λ))_F` for `φ : F ⇒ G` of either parity. For `𝔅` strict
the axioms of BE Definition 2.2(iii) read, with `c^ℝ, i^ℝ` and `c^𝕊, i^𝕊` the compositors and
unitors of `ℝ` and `𝕊`,
`(x_(ν,λ))_(GF) ∘ X_ν c^ℝ_(G,F) = c^𝕊_(G,F) X_λ ∘ (𝕊G)(x_(μ,λ))_F ∘ (x_(ν,μ))_G (ℝF)` and
`(x_(λ,λ))_(1_λ) ∘ X_λ i^ℝ = i^𝕊 X_λ`; `(X, x)` is strong if every `x_(μ,λ)` is invertible. For
`𝔅` strict, `(X, x)` followed by `(Y, y) : 𝕊 ⇒ 𝕋` is
`(Y_λ X_λ, (y_(μ,λ))_F X_λ ∘ Y_μ (x_(μ,λ))_F)`, and the whiskerings by 2-superfunctors
`ℙ : 𝔅 → ℭ` and `ℚ : 𝔇 → 𝔄` are `(ℙX_λ, (c^ℙ_(𝕊F, X_λ))⁻¹ ∘ ℙ(x_(μ,λ))_F ∘ c^ℙ_(X_μ, ℝF))` and
`(X_(ℚλ), (x_(ℚμ,ℚλ))_(ℚF))`. For weak `𝔅`, such as `𝔖𝔅𝔦𝔪`, state a separate target with the
associators and unitors inserted: the unit axiom reads
`(x_(λ,λ))_(1_λ) ∘ X_λ i^ℝ = i^𝕊 X_λ ∘ l_(X_λ)⁻¹ ∘ r_(X_λ)`, the identity transformation of `ℝ` has
cells `r_(ℝF)⁻¹ ∘ l_(ℝF)`, and vertical composition is associative and unital up to even
invertible supermodifications. These composites and
whiskerings, with their identities, are the structure on 2-natural transformations that this
roadmap uses. They do not make 2-supercategories, 2-superfunctors and 2-natural transformations
a 2-category: the two composites of whiskerings that interchange would identify differ in
general (Check).

*Needs:* §3.1.

**Check.** Let `𝔄` be the strict 2-supercategory with one object, 1-morphisms the elements of `S₃`
composed by multiplication, and every space of 2-morphisms zero. Each `m ∈ S₃`, with `x = 0`, is a
strong 2-natural transformation `𝕀 ⇒ 𝕀`. For `mn ≠ nm`, `m` followed by `n` and `n` followed by
`m` have components `nm ≠ mn`; in a 2-category both would equal the horizontal composite of `m` and
`n`.

### 3.3 `Π`-2-supercategories and their envelope

`Π`-2-supercategories (BE Definition 3.1), and `Π-𝔖ℭ𝔞𝔱`, the strict `Π`-2-supercategory of
small `Π`-supercategories (BE after Definition 3.1). The `Π`-envelope of a 2-supercategory (BE
Definition 4.4 with (4.3)–(4.4)): vertical composition is that of §1.4 applied homwise,
horizontal composition is `y^d_b x^c_a = (−1)^(b|x| + |y|c + bc + ab) (yx)^(c+d)_(a+b)`
(BE (4.4), as printed), and `ζζ = −1`. The interchange law is BE Lemma 4.5. A 2-supercategory `𝔄`
is *`Π`-complete* if every object `λ` has a 1-morphism `π_λ : λ → λ` and an odd 2-isomorphism
`π_λ ≅ 1_λ`, and the canonical embedding is a 2-superequivalence if and only if `𝔄` is
`Π`-complete (BE Lemma 4.6). Its universal property: BE Lemma 4.7 gives the extension data, and
BE Theorem 4.9, for strict targets, the equivalence of categories
`Hom(𝔄, ν𝔅) → Hom(𝔄_π, 𝔅)` of 2-superfunctors and 2-natural transformations, compatible with the
composites and whiskerings of §3.2. The last sentence of Theorem 4.9, a global strict
2-adjunction, has the interchange problem of §3.2 and is not used. Extend the extension map to
supermodifications, as BE Remark 4.10 proposes. Keep the object components, and check the
modification square on shifted 1-morphisms by the conjugation that defines the extended structure
cells. Moving a homogeneous modification past the odd conjugating cell gives the same Koszul sign
on both sides. Restriction along `𝕁 : 𝔄 → 𝔄_π` inverts it componentwise. Then, for strict `𝔅`,
extension is a 2-superequivalence `𝔥𝔬𝔪(𝔄, ν𝔅) → 𝔥𝔬𝔪(𝔄_π, 𝔅)`, with restriction as a quasi-inverse.

*Needs:* §§1.4, 3.2.

### 3.4 `Π`-2-categories and the associated `Π`-2-supercategory

`Π`-2-categories (BE Definition 5.2) and the associated `Π`-2-supercategory (BE (5.4)–(5.5),
Lemma 5.4; signs of Conventions). `E₂` sends `(𝔄, π, ζ)` to `(𝔄̲, π, β, ζζ)`, with `β`
of BE Lemma 3.2, and acts on 2-superfunctors as printed in BE after (5.4). For a strict
`Π`-2-category `(𝔄, π, β, ξ)`, `D₂𝔄 = 𝔄̂` has the objects and 1-morphisms of `𝔄`, and
`ℋom_𝔄̂(λ, μ) = D₁ ℋom_𝔄(λ, μ)` for `Π = π_μ −` and `ξ = ξ_μ −` (§1.5). So
`Hom_𝔄̂(F, G)_1̄ = Hom_𝔄(F, π_μ G)`, and for odd `x̂ : F ⇒ G`, `ŷ : G ⇒ H` given by
`x : F ⇒ π_μ G`, `y : G ⇒ π_μ H`, `ŷ ∘ x̂` is given by `−ξ_μ H ∘ π_μ y ∘ x`. For homogeneous
`x̂ : F ⇒ H` and `ŷ : G ⇒ K`, with `F, H : λ → μ` and `G, K : μ → ν`, the horizontal composite
`ŷx̂ : GF ⇒ KH` is given by `yx` if `x̂` is even (for odd `ŷ`, `yx : GF ⇒ π_ν KH` represents
the odd 2-cell); by
`(β_(ν,μ))⁻¹_K H ∘ yx : GF ⇒ K π_μ H ⇒ π_ν KH` if `x̂` is odd (`x : F ⇒ π_μ H`) and `ŷ` even; and by
`ξ_ν KH ∘ π_ν (β_(ν,μ))⁻¹_K H ∘ yx : GF ⇒ π_ν K π_μ H ⇒ π_ν² KH ⇒ KH` if both are odd
(`y : G ⇒ π_ν K`). The odd `ζ̂_λ : π_λ ⇒ 1_λ` is given by `1_(π_λ)`, and `D₂` on `Π`-2-functors is
as printed in BE after (5.5). **Lemma** (BE Lemma 5.4): `E₂D₂ = I`, and `𝕋_𝔄 : D₂E₂𝔄 → 𝔄`, the
identity on objects and 1-morphisms with `x̂ ↦ x` (even) and `x̂ ↦ ζ_μ G ∘ x` (odd), is an
isomorphism of 2-supercategories with `ℝ𝕋_𝔄 = 𝕋_𝔅 (D₂E₂ℝ)`. So `D₂` and `E₂` are mutually inverse
equivalences of the categories `Π-2-Cat` and `Π-2-SCat`. A `Π`-2-natural transformation is a
2-natural transformation of `Π`-2-functors that also satisfies the parity coherence of BE
Definition 5.2(iii),
`(x_(λ,λ))_(π_λ) ∘ X_λ j^ℝ_λ ∘ (β_(𝕊λ,ℝλ))_(X_λ) = j^𝕊_λ X_λ : π_(𝕊λ) X_λ ⇒ (𝕊π_λ) X_λ`, with `j`
the parity structure of the `Π`-2-functors. For a 2-natural transformation `u = (X, x) : ℝ ⇒ 𝕊` of
2-superfunctors between `Π`-2-supercategories, `E₂u = (X, x)` with the same components and even
structure cells is a `Π`-2-natural transformation `E₂ℝ ⇒ E₂𝕊` (BE after (5.6)), and `D₂E₂u` is
`(X, x)` again, a 2-natural transformation `D₂E₂ℝ ⇒ D₂E₂𝕊`. The prewhiskering of `u` by `𝕋_𝔄`
equals the postwhiskering of `D₂E₂u` by `𝕋_𝔅`: both have the same components and even structure
cells, since `𝕋` fixes 1-morphisms and even 2-morphisms. For weak `𝔄`, insert the associators and
unitors as in the one-object formulas of §2.4, with `π_μ`, `β_(ν,μ)` and `ξ_μ` in place of `π`,
`β` and `ξ`, and with `ζ̂_λ` given by `r_(π_λ)⁻¹`.

*Needs:* §§1.5, 2.4, 3.3.

**Check.** In `𝔄̂`, `ζ̂_λ ζ̂_λ = ξ_λ`, using `(β_(λ,λ))_(1_λ) = 1`, so `E₂D₂𝔄 = 𝔄`; BE's printed
odd–odd horizontal sign gives `−ξ_λ`. Let `𝔄` be the strict one-object `Π`-2-category whose
monoidal `Π`-category underlies `(End(V), Π, ζ)` (BE Example 1.13(ii)), for the `Π`-supercategory
`V` of free `ℤ`-superspaces of finite rank (BE Example 1.8, `ξ = −1`). At the object `ℤ` the two
rules give `−1` and `1`; they agree whenever `2 = 0`. With the corrected rules `𝕋` preserves
composites of odd 2-morphisms: by the super interchange law,
`(ζ_ν K ∘ y)(ζ_μ H ∘ x) = ζ_ν K ζ_μ H ∘ yx` because `y` is even.

### 3.5 Comparison theorems

**Theorem** (BE Theorem 5.3): `𝔻₁ : Π-ℭ𝔞𝔱 → E₂(Π-𝔖ℭ𝔞𝔱)`, which is
`D₁` on objects and 1-morphisms and sends a `Π`-natural transformation `y` to `ŷ`, `ŷ_λ = y_λ`,
and `𝔼₁`, which is `E₁` and sends `x` to `x̲`, are strict `Π`-2-functors with `𝔼₁𝔻₁ = 𝕀` and
`𝔻₁𝔼₁ ≅ 𝕀` by `(T, 1)`. **Theorem** (BE Theorem 5.5, stated for the composites and whiskerings
of §3.2): `𝔻₂` and `𝔼₂` are `D₂` and `E₂` on objects and 1-morphisms; `𝔻₂(Y, y) = (Y, y)` is a
bijection from `Π`-2-natural transformations `ℝ ⇒ 𝕊` to 2-natural transformations `D₂ℝ ⇒ D₂𝕊`
with inverse `𝔼₂`, and both preserve identities, composites and whiskerings. **Corollary** (BE
Corollary 5.6, which prints `Π-2-𝔖ℭ𝔞𝔱` and `Π-2-ℭ𝔞𝔱̂`): `Π-𝔖ℭ𝔞𝔱` is 2-superequivalent to
`D₂(Π-ℭ𝔞𝔱)`. Apply `D₂` to BE Theorem 5.3 and use `𝕋` on the strict `Π`-2-supercategory of
`Π`-supercategories; this is the reading of BE's own proof.

*Needs:* §§1.5, 3.4.

## Layer 4: gradings, Karoubi envelopes and Grothendieck groups (MSC4)

### 4.1 Graded supercategories and the `(Q, Π)`-envelope

Graded supercategories (BE §6), enriched in the graded superspaces of the Conventions, the graded
product `⊠` and the monoidal category `GSCat`. The `(Q, Π)`-envelope with grading shifts `Q^m` (BE
Definition 6.8; also BSW-F, Definitions 2.1–2.2), and the monoidal structure on the
`(Q, Π)`-envelope of a graded monoidal supercategory, with the sign of §2.3 (BE §6; BSW-F (2.15),
(2.17)–(2.18)). Its parity shift and `ζ` are those of §1.4, with
`Π(f^b_a) = (−1)^(|f|+a+b) f^(b+1)_(a+1)` (BE Definitions 1.10, 6.8). BSW-F, after Definition
2.1, prints `Π f^s_r = f^(s+1)_(r+1)`; with that `Π` the map `ζ_(Π^r X) = (1_X)^r_(r+1)` is not
supernatural on odd morphisms unless `2 = 0`.

*Needs:* §§1.4, 2.3.

### 4.2 Graded forms of Layers 1–3

The graded forms of Layers 1–3, with `(Q, Π)` in place of `Π` (BE §6):
- graded `(Q, Π)`-supercategories (BE Definition 6.4, Corollary 6.7), `(Q, Π)`-completeness and the
  universal property of the `(Q, Π)`-envelope (BE Theorem 6.9), the graded §1.4;
- `(Q, Π)`-categories (BE Definition 6.12), the associated graded `(Q, Π)`-supercategory (BE after
  Theorem 6.13, with the sign of the Conventions), and BE Theorem 6.13, the graded forms of §1.5
  and of BE Theorem 5.3 in §3.5;
- for graded monoidal supercategories, the graded forms of §§2.2, 2.4–2.6 and of the universal
  property of §2.3;
- graded 2-supercategories and 2-superfunctors (BE Definitions 6.2–6.3), graded
  `(Q, Π)`-2-supercategories (BE Definition 6.5, Lemma 6.6), the `(Q, Π)`-envelope of a graded
  2-supercategory and its extension property (BE Definition 6.10, Lemma 6.11 and the graded
  Theorem 4.9 after it), the graded §§3.2–3.3;
- `(Q, Π)`-2-categories (BE Definition 6.14), their associated graded `(Q, Π)`-2-supercategories,
  and the graded forms of BE Lemma 5.4 and Theorem 5.5, which BE leaves to the reader after
  Definition 6.14: the graded §§3.4–3.5.

*Needs:* §4.1; Layers 1–3.

### 4.3 Super Karoubi envelopes

Super Karoubi envelopes (BE §1.5, Example 1.17). `SKar(A) = Kar(A̲_π)`, the additive Karoubi
envelope of the category of even morphisms of `A_π`; for graded `A`, `GSKar(A) = Kar(A̲_(q,π))`, the
additive Karoubi envelope of the category of even degree-zero morphisms of `A_(q,π)` (BE §6). Both
are additive and idempotent complete and carry the parity shift; `GSKar(A)` also carries `Q`;
both are monoidal when `A` is.
`SKar(I) ≃ SVec_fd` over a field, monoidally.
`SKar(A)` for a superalgebra `A` is equivalent to finitely generated projective right
`A`-supermodules and even homomorphisms. For a small supercategory `𝒞` form its locally unital
superalgebra with corners `1_Y B 1_X = Hom(X,Y)`. Sending `X` to `1_X B` extends to equivalences of
supercategories from `Kar(𝒞_π)` to finite projective right supermodules and from `Kar(𝒞_(q,π))` to
graded projectives in the graded case (BSW-F (2.11)–(2.12)); here `Kar` of a supercategory is the
completion of its additive envelope at homogeneous idempotents, with all morphisms (BSW-F §2).

*Needs:* §§0.1–0.3, 4.1; Mathlib `Mat_`, `Karoubi`.

### 4.4 Grothendieck groups

Grothendieck groups (BE §§1.5, 6). Split `K₀` of `SKar(A)`, resp. `GSKar(A)`, so objects are
identified only along even (degree-zero) isomorphisms; `[X ⊕ Y] = [X] + [Y]`, `[ΠX] = π[X]`
and, in the graded case, `[QX] = q[X]`, as a `ℤ_π`-module, resp. `ℤ_π[q, q⁻¹]`-module. For
monoidal `A` it is a ring with `[X][Y] = [X ⊗ Y]`: Tau Ceti's `TauCeti.SplitK0.instRing` with
`TauCeti.SplitK0.of_mul_of`, on the biadditivity of GrothendieckEulerForms §1.4
(`TauCeti.SplitK0.map₂`). GrothendieckEulerForms supplies the split group (§2.1) and the integer
shift action (§2.6). The parity involution `[X] ↦ [ΠX]` is built here, from
`TauCeti.SplitK0.mapEquiv` of the autoequivalence `Π`, and commutes with the shift action. BSW-F
§2 writes `K₀(Kar(𝒞_(q,π)))` for the split `K₀` of the even degree-zero subcategory of its
supercategory `Kar(𝒞_(q,π))`; that subcategory is `GSKar(𝒞)`.

**Krull–Schmidt.** Let `k` be a field and the Hom spaces of `A` finite-dimensional. Then every
object of `SKar(A)` is a finite direct sum of objects with local even endomorphism rings, unique up
to even isomorphism and permutation of the summands. For graded `A` whose Hom spaces are
finite-dimensional in each degree, the same holds in `GSKar(A)`, with even degree-zero
endomorphisms and isomorphisms. Both categories are Hom-finite over `k`, additive and idempotent
complete, so this is Tau Ceti's `TauCeti.isKrullSchmidt_of_module_finite` with the uniqueness
`TauCeti.exists_equiv_iso_of_biproduct_iso_of_isLocalRing`, as in the graded Krull–Schmidt theorem
of TwoKacMoodyAlgebras §0.4 for purely even linear bicategories.

*Needs:* §4.3; GrothendieckEulerForms §§1.4, 2.1, 2.6; Tau Ceti `TauCeti.SplitK0.mapEquiv`,
`TauCeti.SplitK0.instRing`, `TauCeti.SplitK0.of_mul_of`, `TauCeti.isKrullSchmidt_of_module_finite`,
`TauCeti.exists_equiv_iso_of_biproduct_iso_of_isLocalRing`.

**Check.** Over a field, `K₀(SKar(I)) = ℤ_π` with `[k^(m|n)] = m + nπ`, and, for the purely even
degree-zero graded unit `I`, `K₀(GSKar(I)) = ℤ_π[q, q⁻¹]` with `[Q^m Π^a k] = q^m π^a`: the
multiplicities of the one-dimensional objects indexed by (degree, parity) are independent. If
instead classes were taken in the additive Karoubi completion of the full graded supercategory
`I_(q,π)`, along all homogeneous isomorphisms, then `π = q = 1`, since `Πk ≅ k` there by an odd
isomorphism and `Qk ≅ k` by one of nonzero degree.

## Layer 5: presentations and string diagrams (MSC5)

BE draws morphisms of strict monoidal supercategories as string diagrams in (1.2)–(1.3), and
2-morphisms of strict 2-supercategories in the passage after BE Definition 2.1. The presentations,
gradings and pivotal structures of this layer are this roadmap's constructions: they extend
TwoKacMoodyAlgebras' presentations and DiagrammaticCoherence's coherence theorems with parities.

### 5.1 Presentations

Strict monoidal supercategories and strict 2-supercategories presented by objects (or regions and
strand colours), homogeneous generating morphisms with parities and degrees, and relations; the
quotient by the tensor ideal of the relations and of the Koszul-signed interchange law; and the
universal property for (2-)superfunctors. A relation "this matrix of morphisms is invertible in the
additive envelope" is imposed by adjoining an inverse matrix. The purely even case is
TwoKacMoodyAlgebras §§0.2–0.3.

*Needs:* §§2.1, 3.1, 4.1, 4.3; TwoKacMoodyAlgebras §§0.2–0.3; DiagrammaticCoherence §§0.1–0.3.

### 5.2 String diagrams

Morphisms are linear combinations of diagrams, and the interchange law holds for arbitrary diagrams
with the sign `(−1)^(|f||g|)` (BE (1.3)). Planar comparison: two diagrams with homogeneous
generators that differ by a progressive planar isotopy (DiagrammaticCoherence §2.1) evaluate to the
same morphism times `(−1)^N`, where `N` is the number of pairs of odd generators whose relative
heights the isotopy exchanges, that is, the Koszul sign of the permutation of the heights of the
odd generators. The reversed monoidal supercategory `C^rev` has `X ⊗^rev Y = Y ⊗ X` and
`f ⊗^rev g = (−1)^(|f||g|) g ⊗ f`, the sign the super interchange law forces, and the opposite
supercategory `C^op` of §1.1 is monoidal with `f^op ⊗ g^op = (f ⊗ g)^op`. Reflections of
signatures in the vertical and horizontal axes, and rotation through 180°, induce monoidal
superfunctors to `C^rev`, `C^op` and `(C^op)^rev`, and colour maps of signatures induce monoidal
superfunctors. Odd endomorphisms of the unit supercommute.

*Needs:* §5.1; DiagrammaticCoherence §2.1.

**Check.** For odd `x, y`, `(x ⊗^rev 1) ∘ (1 ⊗^rev y) = (1 ⊗ x) ∘ (y ⊗ 1) = −y ⊗ x`, and the
super interchange law in `C^rev` asks for `x ⊗^rev y = −y ⊗ x`. The unsigned
`x ⊗^rev y = y ⊗ x` fails whenever `2 y ⊗ x ≠ 0`, as for the odd endomorphisms of the unit in the
Check of §2.1.

### 5.3 Gradings

Gradings of presentations, and the homogeneous decomposition of Hom spaces.

*Needs:* §5.1.

### 5.4 Duals and pivotality

In a Mathlib `Bicategory`: biadjunctions, mates (`Bicategory.mateEquiv`) and conjugates
(`Bicategory.conjugateEquiv`), and pivotal structures. When each 1-morphism `F` has a chosen right
adjoint `F^∨`, a pivotal structure is a family of invertible 2-morphisms `F ≅ F^∨∨`, natural for
the double conjugate and compatible with the comparisons for composites and identities.

The super version. In a 2-supercategory an adjunction `F ⊣ G` has even unit and counit satisfying
the zigzag identities, so it is an adjunction of the underlying bicategory. The mate
`x^∨ : G′ ⇒ G` of a 2-morphism `x : F ⇒ F′` of either parity, for adjunctions `F ⊣ G` and
`F′ ⊣ G′`, is Mathlib's conjugate (`Bicategory.conjugateEquiv`): it is given by the formula for
even ones and has the parity of `x`. Mates satisfy `(y ∘ x)^∨ = (−1)^(|x||y|) x^∨ ∘ y^∨` and, for
horizontal composites taken with the composite adjunctions, `(yx)^∨ = (−1)^(|x||y|) x^∨ y^∨`. On
one object, for a monoidal supercategory `C` with chosen right duals,
`(f ⊗ g)^∨ = (−1)^(|f||g|) g^∨ ⊗ f^∨`, and taking duals is a monoidal superfunctor
`C → (C^op)^rev` (§5.2). A pivotal structure is a family of even invertible 2-morphisms
`F ≅ F^∨∨`, natural for the double mate of 2-morphisms of both parities and compatible with the
comparisons for composites and identities. It is strict when `F^∨∨ = F`, the family is the
identity and `x^∨∨ = x` for every `x`; on one object, taking duals is then an isomorphism of
strict monoidal supercategories `C → (C^op)^rev` (BSW-F (5.16)). On the underlying bicategory a
pivotal structure is one of the first paragraph.

Presentations with duals and cyclicity. Take a presentation (§5.1) of a strict 2-supercategory
with an involution `F ↦ F^∨` on its generating 1-morphisms, `F^∨ : μ → λ` for `F : λ → μ`, and,
for each generating 1-morphism `F`, even generating 2-morphisms `η_F : 1_λ ⇒ F^∨F` and
`ε_F : FF^∨ ⇒ 1_μ`. Applied to `F` and to `F^∨` they are units and counits of `F ⊣ F^∨` and
`F^∨ ⊣ F`, a single pair when `F = F^∨`. The zigzag identities of both adjunctions must hold in the
presented 2-supercategory, as relations or as consequences of the other relations: BSW-F (5.2)
imposes those of one adjunction and (5.12) derives those of the other. Further relations, also
involving the units and counits, are allowed, as in BSW-F Definition 5.1. In a graded presentation
(§5.3) the zigzag relations are homogeneous, so `η_F` and `ε_F` have degrees summing to zero;
BSW-F (5.1) gives the two cup–cap pairs of the Frobenius Heisenberg category the degrees
`κd, −κd` and `−κd, κd`. The *pivotal extension* of a presentation with such an involution
adjoins the `η_F` and `ε_F` subject only to the zigzag relations. A 2-morphism `x` is *cyclic* if
`x^∨∨ = x`, the double mate being taken with these adjunctions; the units and counits are cyclic
by the zigzag identities.
**Theorem.** If every generating 2-morphism other than the units and counits is cyclic, the
presented 2-supercategory is strictly pivotal; on one object, the dual of a diagram with
homogeneous generators is its rotation through 180° with each generator replaced by its mate,
times `(−1)^(z(z−1)/2)` for `z` odd generators (BSW-F (5.13)–(5.16)).

*Needs:* §§1.1, 3.1, 5.1–5.3; DiagrammaticCoherence §§4.1, 5.1; Mathlib `Bicategory.mateEquiv`,
`Bicategory.conjugateEquiv`.

**Check.** For an odd endomorphism `x` of `F` in a strictly pivotal monoidal supercategory, the
dual of `x ∘ x` is `−x^∨ ∘ x^∨`, so the sign `(−1)^(z(z−1)/2)` with `z = 2` is `−1`; rotation
without the sign would give `x^∨ ∘ x^∨`, which differs whenever `2 x^∨ ∘ x^∨ ≠ 0`.

### 5.5 Pivotal monoidal categories

For a monoidal category `C`, Mathlib's one-object bicategory `MonoidalSingleObj C` composes
1-morphisms by `X ≫ Y = X ⊗ Y`, so an adjunction `X ⊣ Y` in it is the same data as an exact pairing
`ExactPairing X Y`, and chosen right adjoints are chosen right duals. **Theorem.** For right rigid
`C`, the pivotal structures of §5.4 on `MonoidalSingleObj C` are the monoidal natural isomorphisms
`𝟭 C ≅ doubleRightDualFunctor C`. They are the `TauCeti.PivotalCategory` structures of
PivotalSpherical's Conventions, through `TauCeti.pivotalCategoryOfRightRigid`.

*Needs:* §5.4; Mathlib `MonoidalSingleObj`, `ExactPairing`; Tau Ceti `TauCeti.PivotalCategory`,
`TauCeti.doubleRightDualFunctor`, `TauCeti.pivotalCategoryOfRightRigid`.

## Layer 6: module supercategories, symmetric products and localization (MSC6)

### 6.1 Module supercategories

Give the action specified by a strict monoidal superfunctor `𝒞 → End(𝒜)` and the induced left
action on a quotient by a left tensor ideal (BSW-F §2 and Definition 6.3).

*Needs:* §§2.1, 5.1.

### 6.2 Extension of scalars and linear products

For a supercommutative `k`-superalgebra `R`, construct `R ⊗_k 𝒞` by extending Hom spaces.
Composition satisfies `(r⊗f) ∘ (s⊗g)=(−1)^(|f||s|)rs⊗(f∘g)`. Prove compatibility with monoidal
presentations and quotients by the extended relations. For `R`-linear module supercategories use
the product `𝒱 ⊠_R 𝒲` with tensor products of Homs over `R` and the composition rule of BE's
product (Conventions), and extend the two actions to its additive, parity and Karoubi completion.
For projectives over two `R`-superalgebras this completion is equivalent to projectives over their
tensor product. Prove this on the two regular modules and pass to shifts, finite sums and summands
(BSW-F, the opening of §6, the product `⊠_R` after Definition 6.3, and (6.15)).

*Needs:* §§0.2, 4.3, 5.1, 6.1.

### 6.3 Symmetric product

Symmetric product (BSW-F §3). For presented strict monoidal supercategories `𝒞, 𝒟`, the free
product with adjoined even degree-zero isomorphisms `σ_(X,Y) : X ⊗ Y → Y ⊗ X`, natural in both
variables and compatible with `⊗` (BSW-F (3.5)–(3.6)). Prove that two monoidal
superfunctors with such interchanges extend uniquely to the product. In the graded variant
`⊙_(2d)` the elementary two-colour crossings carry opposite degrees (BSW-F (4.26)).

*Needs:* §§5.1, 5.3.

### 6.4 Localization

Localization of a presented strict monoidal supercategory at a family of even morphisms.
In the graded case adjoin an inverse of opposite degree to each homogeneous morphism, as for the
dot dumbbells of BSW-F (4.27)–(4.28). Prove the universal property for monoidal superfunctors and
for actions of the localized product.

*Needs:* §§5.1, 5.3, 6.1, 6.3.

### 6.5 Free symmetric monoidal supercategory on an algebra

For a graded superalgebra `A`, the free strict symmetric graded monoidal supercategory `Wr(A)` on an
object `↑` with a homomorphism `A → End(↑)` (BSW-F §3): the strict graded monoidal supercategory
presented (§5.1) by `↑`, an even degree-zero crossing `↑ ⊗ ↑ → ↑ ⊗ ↑` and, for each `a ∈ A`, a
token `↑ → ↑` of the degree and parity of `a`, subject to the relations BSW-F (3.2): the crossing
squares to the identity and satisfies the braid relation, the token is linear and multiplicative
in `a` with `1 ↦ 1_↑`, and tokens slide through the crossing. Its universal property: strict graded
monoidal superfunctors from `Wr(A)` to a strict graded monoidal supercategory `𝒟` correspond to an
object `X` of `𝒟`, an even degree-zero `s : X ⊗ X → X ⊗ X` with `s² = 1` and the braid relation,
and a graded superalgebra homomorphism `A → End(X)` whose values slide through `s`.

*Needs:* §§0.2, 5.1, 5.3.

## Downstream consumers

- **Frobenius Heisenberg categories** use Layers 0, 2 and 4–6 for labelled diagrams, module
  actions and comultiplications into localized symmetric products, and the graded super Karoubi
  envelope for their Morita equivalence.
- Super Kac–Moody 2-categories and odd categorification use Layer 3.

## Scope and ownership

This roadmap owns superspaces and superalgebras beyond Mathlib, supercategories,
`Π`-supercategories and their envelopes, the BE comparison theorems, monoidal supercategories and
their strictification, 2-supercategories, gradings, super Karoubi envelopes and Grothendieck
groups, presentations and string diagrams with parities, duals and pivotality in bicategories and
2-supercategories, module supercategories, symmetric products, localization and free symmetric
monoidal supercategories. EnrichedCategories owns categories enriched in a general `V`; this
roadmap takes `V = SVec` and owns what parity adds: odd supernatural transformations,
`Π`-structures, and monoidal and 2-categorical supercategories. The purely even
Kac–Moody presentation is TwoKacMoodyAlgebras'. Super Kac–Moody 2-categories, odd nilHecke algebras
and odd symmetric functions are outside this roadmap.

## Exact supplier contracts

### From Mathlib

`GradedAlgebra`, `GradedTensorProduct`, `DirectSum`, `GradedObject` with
`GradedObject.monoidalCategory`, `ModuleCat`, `MonoidalClosed`, `EnrichedCategory`, `eComp`,
`MonoidalCategory.tensorμ`, `EnrichedFunctor`, `ForgetEnrichment`, `GradedNatTrans`,
`Center.ofBraided`, `EnrichedCategory.opposite`, `Bicategory`, `Bicategory.mateEquiv`,
`Bicategory.conjugateEquiv`, `MonoidalCategory`, `SymmetricCategory`, `Pseudofunctor`, `Karoubi`,
`Mat_`, `MonoidalSingleObj`, `ExactPairing`.

### From Tau Ceti

`TauCeti.PivotalCategory`, `TauCeti.doubleRightDualFunctor` and
`TauCeti.pivotalCategoryOfRightRigid`, the pivotal categories of PivotalSpherical's Conventions,
for §5.5. `TauCeti.isKrullSchmidt_of_module_finite` and
`TauCeti.exists_equiv_iso_of_biproduct_iso_of_isLocalRing`, Krull–Schmidt in Hom-finite
idempotent-complete linear categories, and `TauCeti.SplitK0.mapEquiv`, `TauCeti.SplitK0.instRing`
and `TauCeti.SplitK0.of_mul_of`, for §4.4. `TauCeti.tensorEnrichedCategory`, the tensor product of
enriched categories, and `TauCeti.eComp_tensor_eq`, its composition, for §1.1.
`LinearMap.IsSymmetricFrobeniusFunctional` and `TauCeti.IsSymmetricFrobenius`, the purely even
case, for §0.4. `TauCeti.DGCategory` and `TauCeti.koszulSymmetricCategory` are the models for the
carriers of the Conventions.

### From EnrichedCategories

§1.1.1 supplies `V`-natural transformations and their 2-category, §1.2.1 tensor products and
opposites, §1.3.1 `V`-equivalences, and §3.2.1 the functor `V`-category. At `V = SVec` these are
the even supernatural transformations, `A ⊠ B`, opposites and superequivalences of §1.1, and
`ℋom(A, B)` of §1.2.

### From TwoKacMoodyAlgebras

§§0.2–0.3: presentations of linear 2-categories, which §5.1 extends to parities.

### From DiagrammaticCoherence

§§0.1–0.3 supply signatures, congruences and interpretations of presentations, and §§2.1, 4.1
and 5.1 the planar, rigid and pivotal coherence theorems, which Layer 5 extends with Koszul signs.

### From GrothendieckEulerForms

§2.1 supplies split Grothendieck groups, §2.6 the integer shift action and §1.4 the biadditivity
behind the ring structure, used in §4.4. The parity involution is built in §4.4.

### Existing formalizations

[string-diagrams-lean](https://github.com/apellis/string-diagrams-lean) (A. P. Ellis; integration
permitted by its author) formalizes BE §§1–6 and most of the appendix, over a commutative ring:
- Layer 0: `StringDiagrams.Super.{SVec, SVecBraided, SVecQuotient, Superalgebra, SuperOpposite,
  Superbimodule, BalancedTensor, BimoduleMonoidal}`.
- Layer 1: `…Super.{Parity, Supernatural, PiCategory, Pi, Envelope, EnvelopeAdjunction,
  EnvelopeNaturality, Underlying, Associated, PiCatD1, PiCatE1, BoxProduct}`.
- Layer 2: `…Super.{Monoidal, EndMonoidal, MonoidalPi, MonoidalEnvelope, MonoidalUniversal,
  MonoidalAssociated, MonoidalPiCat}`.
- Layer 3: `…Super.{TwoSCat, TwoEnvelope*, PiTwo*, PiTwoCategory, AssociatedTwo*, PiCatAssociated,
  SBim}`.
- Layer 4: `…Super.{Graded*, GSCat*, BoxProductGraded, QEnvelope, QPi*, SKar*, K0*, KrullSchmidt*}`.
- Layer 5: the core modules `StringDiagrams.{Signature, Syntax, Presentation, Interpretation,
  Interchange, Horizontal, Grading, Monoidal}`, `LayerMap.*` and `Biadjunction.*`.

Its README lists the departures from BE of the Conventions for Layers 1 and 3 among its errata,
and `…Super.Associated` and `…Super.AssociatedTwo` use the same signs. Layer 6 (symmetric products,
localization, free symmetric monoidal supercategories) has no counterpart there. It states the
super interchange law as separate `Prop` classes over Mathlib's `MonoidalCategoryStruct` and
`BicategoryStruct`; integration moves its results to the enriched carriers of the Conventions.

## References

- J. Brundan and A. P. Ellis, *Monoidal supercategories*, Comm. Math. Phys. 351 (2017), 1045–1089,
  [Corrected text, arXiv:1603.05928v3](https://arxiv.org/abs/1603.05928v3).
- J. Brundan, A. Savage and B. Webster, *Foundations of Frobenius Heisenberg categories*,
  J. Algebra 578 (2021), 115–185, §§2–6.
  [Corrected text, arXiv:2007.01642v3](https://arxiv.org/abs/2007.01642v3)
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor categories*, Mathematical Surveys and
  Monographs 205, American Mathematical Society, 2015, §2.8.
