# Roadmap: nonsymmetric Tannaka reconstruction

**Summary.** Tannaka reconstruction recovers an algebraic object from its category of
representations together with the functor forgetting the action. This roadmap develops the
reconstruction theorems for linear abelian categories over a field `k`, *without* any symmetry
hypothesis: the monoidal structure may be neither symmetric nor braided, the fiber functor need not
respect a symmetry when one exists, and the reconstructed Hopf algebra (or Hopf algebroid) need not
be commutative.

The general theorem is reconstruction over a base algebra (Deligne; Bruguières; Phùng Hồ Hải). Let
`R` be a `k`-algebra, `C` a locally finite `k`-linear abelian category and `ω` an exact faithful
functor from `C` to finitely generated projective right `R`-modules. Then the coend `Coend_R(ω)` is
an `R`-coring and `ω` induces an equivalence of `C` with its comodules finitely generated over `R`.
If `C` is monoidal and `ω` is monoidal into `R`-bimodules, the coend is an `R`-bialgebroid and the
equivalence is monoidal; if every object has a right dual, it is a Hopf algebroid. Over a
commutative base `B`, monoidal natural transformations between the two pullbacks of `ω` to a
commutative `B ⊗_k B`-algebra `A` are the `B ⊗_k B`-algebra maps `Coend_B(ω) → A`, and a symmetric
`ω` on a symmetric `C` has commutative coend, which, when every object of `C` has a right dual, is
the coordinate ring of an affine groupoid acting on `Spec B`. This
is the form in which the TannakianCategories roadmap obtains Deligne's reconstruction theorem for
groupoids. Every theorem below with fiber functors to finite-dimensional vector spaces is, as far as
reconstruction goes, the case `R = k`, where a coring is a coalgebra, a bialgebroid a bialgebra and a
Hopf algebroid a Hopf algebra.

Over the base field, the first theorem is coalgebra reconstruction in its functorial form. Let `C`
be an essentially small `k`-linear abelian category and `ω : C → Vect_fd(k)` an exact faithful
`k`-linear functor. Then `C` is equivalent, compatibly with `ω`, to the finite-dimensional right
comodules over the coend coalgebra `Coend(ω) = colim End(ω X)^∨`; the coalgebra is unique up to
unique isomorphism; exact functors compatible with fiber functors correspond to coalgebra maps; the
ind-completion of `C` is the category of all `Coend(ω)`-comodules; and `End(ω) = Coend(ω)^∨`, a
pro-finite-dimensional algebra, has `C` as its category of continuous finite-dimensional modules.

The second theorem is the monoidal one (EGNO, Theorem 5.4.1). If `C` is monoidal and `ω` is
strong monoidal, then `Coend(ω)` is a bialgebra and `C` is monoidally equivalent to its
finite-dimensional comodules, compatibly with `ω` as a monoidal functor. If every object of `C` has
a left dual (in EGNO's sense), the bialgebra has an antipode; if every object has both duals, the
antipode is bijective. Conversely every bialgebra, bialgebra with antipode, and Hopf algebra with
bijective antipode arises this way, and the correspondence is a bijection up to the evident
equivalences. A braiding on `C` is the same thing as a coquasitriangular structure (universal
`r`-form) on `Coend(ω)`; a symmetry is a cotriangular one; and `Coend(ω)` is commutative exactly when
`C` carries a braiding for which `ω` is braided into vector spaces with the ordinary flip. Tensor
endomorphisms of `ω ⊗ A`, for a commutative `k`-algebra `A`, are the algebra maps
`Coend(ω) → A`; when every object of `C` has a left dual in EGNO's sense they are all invertible,
and the group scheme of tensor automorphisms of `ω` is the spectrum of the largest commutative
quotient of `Coend(ω)`.

The worked example is the quantum group `B(E)` of a nondegenerate bilinear form `E ∈ GL_n(k)`
(Dubois-Violette–Launer): it is the coend of the fiber functor on the Temperley–Lieb category
`TL(k, δ)` sending the generator to `kⁿ` with cap `E`, where `δ = tr(Eᵗ E⁻¹)`. For the standard
`E_q` this is `O(SL_q(2))`, which is therefore the Hopf algebra reconstructed from the forgetful
functor on tilting modules for `U_q(sl₂)`, for every field and every `q ∈ kˣ`, through the
comparison of QuantumGroupsAtRootsOfUnity §10.2; and Bichon's theorem, that `B(E)` and
`O(SL_q(2))` have monoidally equivalent comodule categories whenever `δ = −[2]_q`, is an instance of
the bi-Galois theory of the last layer.

The roadmap then treats the situations in which symmetry fails in a controlled way: a symmetric
category with a fiber functor that is monoidal but not symmetric (super vector spaces with the
parity-forgetting fiber; a representation category of a finite group with a twisted fiber functor,
whose Hopf algebra is noncommutative), and its comparison with the symmetric Deligne–Milne case;
fiber functors with values in `Γ`-graded vector spaces, for an abelian group `Γ` such as `ℤ` or
`ℤ²`, which correspond to bialgebra maps `Coend(ω) → k[Γ]`, together with Radford's projection
theorem, for an arbitrary Hopf algebra through Yetter–Drinfeld modules, with the split graded case as
a corollary; and the dictionary between subcategories and quotient categories on one
side and sub- and quotient Hopf algebras on the other, including the injectivity criterion of
Deligne–Milne, Proposition 2.21, now without commutativity (Tau Ceti already proves the
surjectivity criterion for arbitrary coalgebra maps). A
consequence used in practice: a monoidal category with a fiber functor that is generated, under
subquotients, by the image of `Rep(G)` for an affine group scheme `G` is `Rep` of a closed subgroup
scheme of `G`, even if it was only known to be monoidal. The last layer compares two fiber functors
on a category with duals through their bi-Galois object, the noncommutative replacement for the
torsor of tensor isomorphisms.

The roadmap builds on **MotivesAndAlgebraicCycles**, whose §5.2 supplies the coalgebra
reconstruction theorem itself and whose §§6.1–6.3 own the symmetric (neutral Tannakian) case: this
roadmap adds the monoidal, braided and graded structure for arbitrary fiber functors and proves that
its constructions specialize to those of §6.2. Tau Ceti's comodule library (finite comodules, their
abelian, monoidal and right-rigid structure, matrix coefficients, Hopf ideals) is the carrier
throughout, as consumed by **ReductiveGroups**, Layers 0–1 and 3, which owns the commutative
(affine group scheme) dictionary. **QuantumGroups**, Layer 6, reconstructs compact quantum groups
from unitary fiber functors on C*-tensor categories; §4.4 here identifies the underlying Hopf algebra
of that reconstruction with the algebraic coend. **HopfologicalAlgebra** §7.3 supplies the
bicharacter-braided graded ambient and bosonization used in §5.4, and **PivotalSpherical** §8.1 and
**PresentationsOfMonoidalCategories** §3.4 supply the twisted categories `Vec^ω_G` used as
non-examples. **TemperleyLieb** supplies the Temperley–Lieb category and its universal property for
the example of §§2.6 and 7.3, and **QuantumGroupsAtRootsOfUnity** §10.2 its comparison with
`U_q(sl₂)`.

Layer 0 completes the comodule API that the reconstruction lands in (the monoidal forgetful functor
and monoidal corestriction, taken from the TemperleyLieb roadmap; left duals from a bijective
antipode; coefficient subcoalgebras of subcategories). Layer 1 is the abelian theory: coring
reconstruction over a base algebra, then over `k` the coend, its uniqueness and functoriality, the
pro-finite dual and the ind-completion. Layer 2 is the monoidal theory: bialgebroids and Hopf
algebroids over a base, then bialgebras, antipodes, both duals, tensor automorphisms, and the
example `B(E)`. Layer 3 adds braidings. Layer 4 studies symmetric categories with nonsymmetric fiber
functors, twisting, and the comparisons with MotivesAndAlgebraicCycles and QuantumGroups. Layer 5
treats gradings. Layer 6 is the subcategory and quotient dictionary, finite generation and the
pro-finite structure. Layer 7 treats change of fiber functor, with Bichon's theorem as its example.

## Conventions

- **Base field and smallness.** `k` is a field, of arbitrary characteristic unless a statement
  says otherwise. Categories are essentially small (`EssentiallySmall.{u}`), with morphisms in
  `Type u`, the universe of `k`; Hopf algebras live in `Type u`, so that their finite comodules
  `TauCeti.FGComoduleCat.{u, u, u} k H` carry Tau Ceti's monoidal structure.
- **Fiber functors.** A *fiber functor* on a `k`-linear abelian category `C` is a `k`-linear
  functor `ω : C ⥤ FGModuleCat k` that is faithful and exact (`PreservesFiniteLimits` and
  `PreservesFiniteColimits`). If `C` is monoidal (`MonoidalCategory`, `MonoidalPreadditive`,
  `MonoidalLinear k`), a *monoidal fiber functor* is a fiber functor with a strong monoidal
  structure `ω.Monoidal` (EGNO, Definition 5.1.1). No hypothesis is placed on `End(𝟙_ C)`, on
  simplicity of the unit, or on exactness of `⊗`: biexactness of `⊗` follows from the existence of
  a monoidal fiber functor, and is proved in §2.1. A *braided* fiber functor on a braided `C` is one
  with `ω.Braided`, for Mathlib's symmetric structure on `FGModuleCat k` (the flip).
- **Comodules.** Comodules are right comodules (`TauCeti.Comodule`), with coaction
  `ρ(m) = m₀ ⊗ m₁` (Sweedler notation, summation implicit), and `FGComoduleCat k H` is the category
  of finite-dimensional ones. The matrix coefficient of `φ ∈ M^∨` and `m ∈ M` is
  `c(φ, m) = φ(m₀) m₁` (`TauCeti.Comodule.matrixCoefficient`). The tensor product of comodules over a
  bialgebra has coaction `m ⊗ n ↦ m₀ ⊗ n₀ ⊗ m₁ n₁` (`TauCeti.Comodule.tensor`), so
  `c(φ ⊗ ψ, m ⊗ n) = c(φ, m) c(ψ, n)` in this order. The unit object is `k` with coaction
  `1 ↦ 1 ⊗ 1`.
- **The coend.** For a fiber functor `ω`, `Coend(ω) = (⊕_X ω(X)^∨ ⊗ ω(X)) / E`, where `E` is
  spanned by `λ ⊗ ω(f)(v) − ω(f)^∨(λ) ⊗ v` for `f : X ⟶ Y`, `v ∈ ω(X)`, `λ ∈ ω(Y)^∨`
  (EGNO, (1.9)). Write `[λ | v]` for the class of `λ ⊗ v`. Its comultiplication is
  `Δ[λ | v] = Σᵢ [λ | eᵢ] ⊗ [eᵢ^∨ | v]` for a basis `eᵢ` of `ω(X)` with dual basis `eᵢ^∨`, and its
  counit is `ε[λ | v] = λ(v)`. Each `ω(X)` is a right comodule by `v ↦ Σᵢ eᵢ ⊗ [eᵢ^∨ | v]`, so that
  `c(λ, v) = [λ | v]`. Over an essentially small `C` this is Mathlib's `CategoryTheory.Limits.coend`
  of `(X, Y) ↦ ω(X)^∨ ⊗ ω(Y)` on a small model, computed in `ModuleCat k`.
- **Corings, bialgebroids and Hopf algebroids over a base.** In §§1.0 and 2.0 only, `R` is a
  `k`-algebra, not necessarily commutative, and `ω` takes values in finitely generated projective
  right `R`-modules (in §2.0, `R`-bimodules that are finitely generated projective as right
  modules), with `ω(X)^* = Hom_R(ω(X), R)` a left `R`-module. `Coend_R(ω)` is the quotient of
  `⊕_X ω(X)^* ⊗_k ω(X)` by the relations `E` above, an `R`-bimodule; it is characterized by
  `Nat(ω, ω ⊗_R M) ≅ Hom_{R-R}(Coend_R(ω), M)` for `R`-bimodules `M` (Hai 2008, (2.1)). An
  *`R`-coring* is a comonoid in `R`-bimodules for `⊗_R`; a right comodule over it is a right
  `R`-module `M` with a coassociative counital `R`-linear coaction `M → M ⊗_R L`. An
  *`R`-coalgebroid*, *`R`-bialgebroid* (Takeuchi's `×_R`-bialgebra) and *Hopf algebroid* are as in
  Hai 2008, §§1.2, 1.6 and 1.8: a bialgebroid carries two commuting `R`-bimodule structures, a
  product and a unit `R ⊗_k R → L` (source and target maps `s, t : R → L`); it is a Hopf algebroid
  when its Galois map `β(h ⊗ g) = h g₁ ⊗ g₂` is bijective, equivalently when it has an antipode in
  Hai's sense, a map `∇(g) = g⁻ ⊗ g⁺` with `β⁻¹(h ⊗ g) = h g⁻ ⊗ g⁺` (Hai 2008, §1.8 and (1.28);
  Schauenburg's `×_R`-Hopf algebras, Schauenburg 2000). For `R = k` these are a coalgebra, a
  bialgebra and a Hopf algebra, the Galois map being bijective exactly when an antipode exists, with
  `S(h) = (id ⊗ ε) β⁻¹(1 ⊗ h)`. For a commutative `B` and `ω` valued in `B`-modules (bimodules with
  equal actions, tensor `⊗_B`), the two bimodule structures make `Coend_B(ω)` a `B ⊗_k B`-module,
  and a bialgebroid is a `B ⊗_k B`-ring whose source and target images commute. A commutative Hopf
  algebroid over a commutative `B` is the coordinate ring of an affine groupoid acting on `Spec B`
  (Deligne 1990, 1.14–1.15, pp.116–117). `C` is *locally finite* if its Hom spaces are
  finite-dimensional and its objects have finite length (EGNO, Definition 1.8.1).
- **Multiplication, unit and antipode on the coend.** For a monoidal fiber functor with structure
  isomorphisms `J_{X,Y} : ω(X) ⊗ ω(Y) ≅ ω(X ⊗ Y)`, the product is
  `[λ | v] · [μ | w] = [(λ ⊗ μ) ∘ J_{X,Y}⁻¹ | J_{X,Y}(v ⊗ w)]` (a coefficient of `X ⊗ Y`, factors in
  this order), and the unit is `[1^∨ | 1]` on `ω(𝟙_ C) ≅ k`. If `X` has a Mathlib right dual `Xᘁ`,
  the antipode is `S[λ | v] = [v̂ | λ̂]`, where `λ̂ ∈ ω(Xᘁ)` and `v̂ ∈ ω(Xᘁ)^∨` correspond to `λ` and
  `v` under the identification `ω(Xᘁ) ≅ ω(X)^∨` induced by `ω` of the evaluation and coevaluation
  (EGNO, §5.3: `S(a)_X = a*_{X*}`).
- **Duals.** Mathlib's right dual `Xᘁ` (`HasRightDual`), with coevaluation `𝟙_ C ⟶ X ⊗ Xᘁ` and
  evaluation `Xᘁ ⊗ X ⟶ 𝟙_ C`, is EGNO's *left* dual `X*`; Mathlib's left dual `ᘁX` is EGNO's right
  dual. Statements below use Mathlib's names. On finite comodules over a Hopf algebra, the right
  dual of `M` is `M^∨` with the coaction characterized by `Σ φ₀(m) φ₁ = S(c(φ, m))`
  (`TauCeti.Comodule.dual`); the left dual, when `S` is bijective, uses `S⁻¹` in place of `S`.
- **Hopf algebras.** "Hopf algebra" means Mathlib's `HopfAlgebra`: a bialgebra with an antipode,
  not required to be bijective. EGNO's "Hopf algebra" (Definition 5.3.10) is a Hopf algebra with
  bijective antipode, and is always called that here.
- **Coquasitriangular structures.** A coquasitriangular structure on a bialgebra `H` is a
  convolution-invertible linear map `r : H ⊗ H → k` with, for all `x, y, z ∈ H`,
  `r(x y, z) = r(x, z₁) r(y, z₂)`, `r(x, y z) = r(x₂, y) r(x₁, z)`, and
  `r(x₁, y₁) x₂ y₂ = y₁ x₁ r(x₂, y₂)`. The associated braiding of comodules is
  `c_{M,N}(m ⊗ n) = r(m₁, n₁) n₀ ⊗ m₀`; the three equations are exactly the two hexagon identities and
  colinearity of `c` for this formula. The structure is *cotriangular* when
  `r(y₁, x₁) r(x₂, y₂) = ε(x) ε(y)`, which is the condition `c_{N,M} ∘ c_{M,N} = id`. Sources differ
  from this convention by `r ↦ r ∘ flip` or by convolution inversion; this is the pinned one.
- **Cocycle twists.** A 2-cocycle on a bialgebra `H` is a convolution-invertible
  `σ : H ⊗ H → k` with `σ(x, 1) = σ(1, x) = ε(x)` and
  `σ(x₁, y₁) σ(x₂ y₂, z) = σ(y₁, z₁) σ(x, y₂ z₂)`. The twisted bialgebra `H_σ` has the same
  coalgebra and product `x ·_σ y = σ(x₁, y₁) x₂ y₂ σ⁻¹(x₃, y₃)`. The twisted monoidal structure on the
  forgetful functor of `FGComoduleCat k H` is `J^σ_{M,N}(m ⊗ n) = σ⁻¹(m₁, n₁) m₀ ⊗ n₀`.
- **Graded vector spaces.** For an abelian group `Γ`, written multiplicatively as a `CommGroup`,
  finite-dimensional `Γ`-graded vector spaces are presented as `FGComoduleCat k (MonoidAlgebra k Γ)`:
  by Tau Ceti's weight decomposition (`TauCeti.Algebra.Coalgebra.Comodule.MonoidAlgebra.Basic`) a
  comodule is the direct sum of its weight spaces, the degree-`γ` part being the weight space of
  the group-like `single γ 1`. The tensor product adds degrees. No Koszul sign is used anywhere in
  this roadmap; the only symmetric structures on graded vector spaces that appear are named
  explicitly (the flip, and the bicharacter braidings of §3.1).
- **Subquotients and images.** An object `Y` is a *subquotient* of `X` if there are a monomorphism
  `S ⟶ X` and an epimorphism `S ⟶ Y`. For an exact functor `F : C ⥤ D`, the image `Im F` is the full
  subcategory of `D` on subquotients of objects `F(X)` (EGNO, Definition 1.8.18). `F` is
  *surjective* if `Im F = D`: every object of `D`, not only every simple one, is a subquotient of
  some `F(X)`. This is the roadmap's notion, the form used in Deligne–Milne, Proposition 2.21(b);
  EGNO, Definition 1.8.3, asks it only of simple objects, which is weaker (§6.1, third Check).
  `F` is *injective* if it is fully faithful (EGNO, Definition 1.8.3). The
  image of `F` is *closed under subobjects in the strong sense* if every monomorphism `Y ⟶ F(X)` is
  isomorphic, over `F(X)`, to `F(j)` for a monomorphism `j : Z ⟶ X`.

## Layer 0: the comodule category as a target

The reconstruction lands in `FGComoduleCat k H`. Tau Ceti already supplies its abelian structure
over a field (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian`, exact forgetful functor), its
monoidal structure over a bialgebra (`.Finite.Monoidal`), right duals over a Hopf algebra with no
commutativity or bijectivity hypothesis (`.Finite.RightRigid`), the braided and rigid structure in
the commutative case (`.Finite.Symmetric`, `.Finite.Rigid`), corestriction along coalgebra maps
(`TauCeti.FGComoduleCat.corestrict`), matrix coefficients and finite coefficient subcoalgebras
(`TauCeti.Comodule.matrixCoefficient`, `TauCeti.Comodule.matrixCoefficientSubcoalgebra`), and the
fundamental theorem of coalgebras (`TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`,
`TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`). This layer adds what the noncommutative
reconstruction needs on top.

### 0.1 The forgetful functor as a monoidal functor

For a bialgebra `H` over `k`, not necessarily commutative, the forgetful functor
`forget₂ (FGComoduleCat k H) (SemimoduleCat k)` is already strong monoidal with identity structure
maps: the monoidal structure of `FGComoduleCat` is induced along it by `Monoidal.induced`, and
Mathlib's instance `Monoidal.fromInducedMonoidal` makes the inducing functor monoidal. Its
exactness, for `forget₂ (FGComoduleCat k H) (ModuleCat k)`, is the pair of `PreservesFiniteLimits`
and `PreservesFiniteColimits` instances of Tau Ceti's `Finite/Abelian`. The TemperleyLieb roadmap,
§8.2, owns, for every bialgebra over a commutative ring: the strong monoidal structure on
`forget₂ (FGComoduleCat k H) (ModuleCat k)` with identity structure maps, compatible with the one
above through `ModuleCat.equivalenceSemimoduleCat`, and its faithfulness; and the strong monoidal
structure, with identity structure maps, on `TauCeti.FGComoduleCat.corestrict f` along a bialgebra
map `f : H →ₐc[k] H'`, compatible with the forgetful functors and with composition of bialgebra maps.
This roadmap uses both throughout and does not build them again. The `k`-linear structure is
Tau Ceti's, for every coalgebra, respectively bialgebra, over a commutative ring: the instance
`TauCeti.FGComoduleCat.instLinear` on `FGComoduleCat R B`, built on the scalar action on Hom spaces
`TauCeti.FGComoduleCat.homModule`, and the `R`-linearity of
`forget₂ (FGComoduleCat R B) (ModuleCat R)` (`Finite/Preadditive`); and the instances `TauCeti.FGComoduleCat.instMonoidalPreadditive` and
`TauCeti.FGComoduleCat.instMonoidalLinear` on `FGComoduleCat R H` for a bialgebra `H`
(`Finite/FiberFunctor`). Over a field, `forget₂ (FGComoduleCat k H) (ModuleCat k)` reflects
isomorphisms by instance search at the pins (Mathlib's `reflectsIsomorphisms_forget₂`).
This roadmap uses these at `R = k` (§§1.2, 2.2, 2.6 and every monoidal fiber functor on a comodule
category). This subsection adds only the `k`-linearity of `TauCeti.FGComoduleCat.corestrict f` for
every coalgebra map `f`, which is not in Tau Ceti: corestriction acts as the identity on underlying
linear maps, so it commutes with the scalar action.

*Needs:* TemperleyLieb §8.2; Tau Ceti `FGComoduleCat` (`Finite/Basic`, `Finite/Preadditive`,
`Finite/Monoidal`, `Finite/Corestrict/Basic`, `Finite/Abelian`, `Finite/FiberFunctor`); Mathlib
`Linear`, `Functor.Linear`, `MonoidalPreadditive`, `MonoidalLinear`, `Monoidal.induced`,
`Monoidal.fromInducedMonoidal`, `Functor.Monoidal`, `Functor.ReflectsIsomorphisms`,
`ModuleCat.equivalenceSemimoduleCat`.

**Checks.**

- For `H = MonoidAlgebra k Γ`, the forgetful functor sends the tensor product of the weight lines of
  degrees `γ` and `δ` to the tensor product of the underlying lines, which is the weight line of
  degree `γ δ`; the identity structure map is a comodule isomorphism because `single γ 1 * single δ 1
  = single (γ δ) 1`.

### 0.2 Left duals from a bijective antipode

For a Hopf algebra `H` with bijective antipode `S` (an explicit hypothesis
`hS : Function.Bijective (antipode k)`), construct the left dual `ᘁM` of a finite comodule: the
linear dual with coaction characterized by `Σ φ₀(m) φ₁ = S⁻¹(c(φ, m))`, with evaluation
`M ⊗ ᘁM ⟶ 𝟙` given by `m ⊗ φ ↦ φ(m)`. Package the rigid structure as a definition depending on `hS`
(as Tau Ceti does for modules in `TauCeti.FiniteHopfModuleCat.rigidCategory`), using
`TauCeti.HopfAlgebra.inverseAntipode`. Prove that for commutative `H` it agrees with the left duals
of `TauCeti.FGComoduleCat.instRigidCategory` (where `S² = id`).

*Needs:* §0.1; Tau Ceti `Finite/RightRigid`, `HopfAlgebra/InverseAntipode`,
`Algebra/Category/FiniteHopfModuleCat/Rigid` (the module-side model).

**Checks.**

- For `H = MonoidAlgebra k Γ`, `S(single γ 1) = single γ⁻¹ 1`, and both duals of the weight line of
  degree `γ` have degree `γ⁻¹`.
- In Sweedler's four-dimensional Hopf algebra `H₄` (`g² = 1`, `x² = 0`, `gx = −xg`,
  `Δx = x ⊗ 1 + g ⊗ x`, characteristic not two), `S(x) = −gx` and `S⁻¹(x) = gx`. On the
  two-dimensional comodule with off-diagonal coefficient `x`, the right and left duals have
  coactions differing in the sign of that coefficient. If the coaction of the dual is defined by
  `Σ φ₀(m) φ₁ = T(c(φ, m))`, the evaluation `m ⊗ φ ↦ φ(m)` is colinear exactly when
  `a₂ T(a₁) = ε(a)` for all `a`; this holds for `T = S⁻¹`, while for `T = S` and `a = x` the left
  side is `S(x) + x g = −2gx ≠ 0`, so using `S` for the left dual fails.

### 0.3 Coefficient subcoalgebras of subcategories

For a set `𝒮` of finite comodules over a coalgebra `B`, let `Coeff(𝒮) ⊆ B` be the span of all
matrix coefficients of members of `𝒮` (for one comodule `M`, Tau Ceti's
`TauCeti.Comodule.matrixCoefficientSubmodule`); it is a subcoalgebra. Tau Ceti already proves:
`Coeff(M × N) = Coeff(M) ⊔ Coeff(N)` (`TauCeti.Comodule.matrixCoefficientSubmodule_prod`); the
coefficients of a quotient of `M` lie in `Coeff(M)`
(`TauCeti.Comodule.matrixCoefficientSubmodule_le_of_surjective`); a subcomodule `B₀` of the regular
comodule lies in `Coeff(B₀)` (`TauCeti.Subcomodule.toSubmodule_le_matrixCoefficientSubmodule`);
`Coeff(𝟙) = k·1` (`TauCeti.Comodule.trivial_rankOne_matrixCoefficientSubmodule_eq_span_singleton_one`);
over a bialgebra, `Coeff(M) · Coeff(N) ⊆ Coeff(M ⊗ N)`
(`TauCeti.Comodule.matrixCoefficientSubmodule_mul_le`); and over a Hopf algebra, the coefficients
of the right dual `Mᘁ` are the images under `S` of those of `M`
(`TauCeti.Comodule.matrixCoefficientSet_dual`), so `Coeff(Mᘁ) = S(Coeff(M))`. Prove: the
coefficients of a subobject of `M` lie in `Coeff(M)`; `Coeff(B₀) ⊆ B₀` for a finite-dimensional
subcoalgebra `B₀` regarded as a right comodule, so that `Coeff(B₀) = B₀`; the full subcategory of
`FGComoduleCat k B` on comodules with coefficients in a subcoalgebra `D` is the essential image of
`corestrict (D.val)`, closed under subquotients and finite sums; over a bialgebra, the reverse
inclusion `Coeff(M ⊗ N) ⊆ Coeff(M) · Coeff(N)`; and `Coeff(ᘁM) = S⁻¹(Coeff(M))` when `S` is
bijective. For every finite comodule `M`, the full subcategory `⟨M⟩` of subquotients of finite sums
of copies of `M` is the category of finite comodules over the finite-dimensional coalgebra
`Coeff(M)`.

*Needs:* §0.2; Tau Ceti `TauCeti.Comodule.matrixCoefficient`,
`TauCeti.Comodule.matrixCoefficientSubmodule` and the coefficient lemmas named above,
`TauCeti.Comodule.matrixCoefficientSubcoalgebra`, `TauCeti.Subcoalgebra`,
`TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`.

**Checks.**

- For `B = MonoidAlgebra k Γ`, `Coeff` of the weight line of degree `γ` is `k · single γ 1`, and
  `Coeff` of a sum of weight lines of degrees in a finite set `T` is `span {single γ 1 | γ ∈ T}`.
- For `O(𝔾_a) = k[t]` and its two-dimensional comodule `e₁ ↦ e₁ ⊗ 1`, `e₂ ↦ e₁ ⊗ t + e₂ ⊗ 1`, the
  coefficient coalgebra is `span {1, t}`. Taking only diagonal coefficients gives `k · 1` and loses
  `t`.

### Dependencies

Tau Ceti's comodule library as listed; Mathlib's monoidal and rigid category API.

## Layer 1: coring and coalgebra reconstruction and their functoriality

§1.0 proves the reconstruction theorem over an arbitrary base algebra `R`. Over `k` the existence
statement (an essentially small abelian `k`-linear category with an exact faithful
finite-dimensional fiber is finite comodules over a coalgebra, compatibly with the fiber) is its
case `R = k`, and is also MotivesAndAlgebraicCycles §5.2, `coalgebra_reconstruction`. The rest of the
layer works over `k`: it identifies that coalgebra with the coend of the Conventions, and develops
uniqueness, functoriality, the pro-finite dual, the finite case and the ind-completion. None of it
uses a monoidal structure.

### 1.0 Coring reconstruction over a base algebra

Let `R` be a `k`-algebra, `C` an essentially small locally finite `k`-linear abelian category and
`ω` an exact faithful `k`-linear functor from `C` to finitely generated projective right
`R`-modules. Construct `L = Coend_R(ω)` with its `R`-bimodule structure, its universal property, its
`R`-coring structure (`Δ` and `ε` defined through the universal property by the iterated and the
identity coaction), and the lift `ω̃` of `ω` to right `L`-comodules finitely generated over `R`.
Call an `R`-coring *semi-transitive* (Hai 2008, §2.1) when its right comodules are projective over
`R`, every comodule is the filtered union of its subcomodules finitely generated over `R`, and the
category of comodules finitely generated over `R` is locally finite. Prove the reconstruction
theorem: `L` is semi-transitive and `ω̃` is an equivalence of abelian categories; conversely, for a
semi-transitive `R`-coring `L` the forgetful functor of its comodules finitely generated over `R` is
exact and faithful with projective values, and the comparison map `Coend_R(forget) → L` is an
isomorphism of corings (Hai 2008, Theorem 2.1.2, after Deligne 1990 and Bruguières 1994, Théorème
5.2). Coalgebroid maps out of `Coend_R(ω)` correspond to coactions on `ω` (Hai 2008, Lemmas 2.1.1
and 2.2.2). *Route.* On a finite hull `⟨X⟩` (subquotients of finite sums of `X`), a finite abelian
category since `C` is locally finite (EGNO, §1.8), choose a projective generator `P` and put
`A = End(P)`, so that `Hom(P, −)` identifies `⟨X⟩` with finite-dimensional right `A`-modules; then
`ω|⟨X⟩` is `Hom(P, −) ⊗_A M` for the `A`-`R`-bimodule `M = ω(P)`, and `Coend_R(ω|⟨X⟩) = M^* ⊗_A M`
is the comatrix coring of `M`. Exactness and faithfulness of `ω` make `M` faithfully flat as a left
`A`-module, and faithfully flat descent identifies comodules over `M^* ⊗_A M` with right
`A`-modules. Pass to the filtered colimit over `X`.

*Needs:* Mathlib `Abelian`, `Linear`, `Module.Projective`, `Module.FaithfullyFlat`,
`CategoryTheory.Limits.coend`. Hai 2008, §2.1; Bruguières 1994; Deligne 1990; EGNO, §1.8.

**Checks.**

- `R = k`: an `R`-coring is a coalgebra, every comodule over a field is projective and is the union
  of its finite-dimensional subcomodules (Tau Ceti `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`),
  so every coalgebra is semi-transitive and the theorem is the equivalence of §1.1.
- For `R = M_n(k)` and `C = Vect_fd(k)` with `ω(V) = V ⊗_k kⁿ` (row vectors, a right
  `M_n(k)`-module), `Coend_R(ω) = (kⁿ)^* ⊗_k kⁿ` is `R` itself as an `R`-bimodule, with the trivial
  coring structure `R ≅ R ⊗_R R`. Its comodules are all right `R`-modules, and the theorem is the
  Morita equivalence of `Vect_fd(k)` with finitely generated right `M_n(k)`-modules. The coend is
  not `k`, the coend of the identity fiber: the base is part of the data.
- The trivial base change: for a commutative `B` and `ω = − ⊗_k B` on `Vect_fd(k)`,
  `Coend_B(ω) = B ⊗_k B`, the trivial groupoid of `Spec B`.

### 1.1 The coend coalgebra and its universal coaction

Construct `Coend(ω)` with its coalgebra structure as in the Conventions, the right comodule
structures on every `ω(X)`, and the resulting lift `ω̃ : C ⥤ FGComoduleCat k Coend(ω)` with
`ω̃ ⋙ forget = ω`. Prove that `Coend(ω)` is the filtered colimit of the duals `End(ω|⟨X⟩)^∨` of the
finite-dimensional algebras of natural endomorphisms of `ω` restricted to the finite hulls `⟨X⟩`
(subquotients of finite sums of `X`), and identify `Coend(ω)` with Mathlib's
`CategoryTheory.Limits.coend` of `(X, Y) ↦ ω(X)^∨ ⊗ ω(Y)`. Prove that `C` is locally finite, with
the length of `X` bounded by `dim ω(X)`. Then `ω̃` is an equivalence: this is §1.0 for `R = k`
(first Check there). Identify it with the equivalence of MotivesAndAlgebraicCycles §5.2 applied to
the full underlying diagram of `C`, so that `Coend(ω)` is canonically isomorphic to the coalgebra
constructed there; the isomorphism of the presentation `Coend(ω)` with that coalgebra is
MotivesAndAlgebraicCycles §6.6 (the formal coefficient presentation is the coefficient module over a
field) for `T₁ = T₂ = ω` on the full underlying diagram, and is imported, not reproved. For
`C = FGComoduleCat k B` with its forgetful functor, construct the coalgebra isomorphism
`Coend(forget) ≅ B`, `[φ | m] ↦ c(φ, m)`, for an arbitrary coalgebra `B` (generalizing EGNO, Example
5.4.4(i), where `B = O(G)` for an affine group scheme `G`).

*Needs:* §§0.3, 1.0; MotivesAndAlgebraicCycles §5.2 (`coalgebra_reconstruction` and the finite-hull
equivalence, for the comparison) and §6.6 (the coefficient presentation over a field); Mathlib
`CategoryTheory.Limits.coend`. EGNO, §1.10 and Theorem 1.10.1.

**Checks.**

- For `C = FGModuleCat k` with the identity fiber, `Coend(ω) = k` with `Δ(1) = 1 ⊗ 1`: the relation
  for `f : k ⟶ k^n` identifies every `[λ | v]` with `λ(v) [1 | 1]`.
- For `C = FGComoduleCat k B`, the class `[φ | m]` maps to `c(φ, m)`, not to `φ(m)`: the latter is
  the counit.
- For the category of finite-dimensional modules over the dual numbers `k[ε]/(ε²)` with its
  forgetful functor, `Coend(ω)` is the two-dimensional coalgebra dual to `k[ε]/(ε²)`. An exact
  faithful fiber does not force semisimplicity.

### 1.2 Uniqueness and functoriality

A *fibered category* is a pair `(C, ω)`; a morphism `(C, ω) → (C', ω')` is an exact `k`-linear
functor `G : C ⥤ C'` with a natural isomorphism `θ : ω' ∘ G ≅ ω`. Construct the induced coalgebra map
`Coend(G, θ) : Coend(ω) → Coend(ω')`, `[λ | v] ↦ [λ ∘ θ⁻¹ | θ(v)]`, and prove that it is compatible
with identities and composition. Prove that
naturally isomorphic morphisms (by an isomorphism compatible with the `θ`) give the same coalgebra
map. Prove the strong form of reconstruction (the abelian analogue, with all exact functors and all
coalgebra maps as morphisms, of EGNO, Remark 5.2.4, which treats finite-dimensional bialgebras with
isomorphisms and equivalences as morphisms): `Coend`
is an equivalence from the category of fibered categories, with morphisms taken up to compatible
isomorphism, to the category of coalgebras over `k`, with quasi-inverse `B ↦ (FGComoduleCat k B,
forget)`. In particular: an equivalence `E : FGComoduleCat k B ≌ FGComoduleCat k B'` with
`forget ∘ E ≅ forget` is isomorphic to corestriction along a coalgebra isomorphism
(`exists_coalgEquiv_of_equivalence`), and a coalgebra map along which corestriction is an
equivalence is bijective (`bijective_of_corestrict_isEquivalence`).

*Needs:* §1.1.

**Checks.**

- The trivial example: for the inclusion `kg → kg ⊕ kh` of one group-like into the coalgebra
  spanned by two group-likes, corestriction identifies `Vect_fd(k)` with the full subcategory of
  comodules of weight `g`; the induced coalgebra map is the inclusion, not the projection.
- Changing `θ` changes the coalgebra map by conjugation: for `C = FGComoduleCat k B`, `G = id`
  and `θ` given on each comodule by `m ↦ m₀ v(m₁)` for a convolution-invertible `v : B → k`, the
  induced map is `b ↦ v⁻¹(b₁) b₂ v(b₃)`. For cocommutative `B` this is the identity; for
  `B = Fun(G, k)` with `G` a finite group and `v` evaluation at `g`, it is `f ↦ f(g⁻¹ · g)`,
  conjugation, which is not the identity when `g` is not central.

### 1.3 The pro-finite dual and the finite case

Equip `End(ω) = lim_X End(ω|⟨X⟩)` with its inverse-limit topology, in which the kernels of the maps
`End(ω) → End(ω(X))` form a basis of neighbourhoods of `0`. Construct the isomorphism of topological
algebras `End(ω) ≅ Coend(ω)^∨` (the dual algebra of the coalgebra, with the finite topology), and
the equivalence of `C` with the category of finite-dimensional left `End(ω)`-modules on which the
action is continuous for the discrete topology (EGNO, Theorem 1.10.1). Prove that the following are
equivalent: `C` is a finite abelian category (EGNO, Definition 1.8.6); `Coend(ω)` is
finite-dimensional; some object `X` has every object a subquotient of a finite sum of copies of `X`
(Gabber's lemma, EGNO, Proposition 1.8.17); `C ≃ End(ω)-mod_fd`. In the finite case identify
`End(ω)` with `End(P)ᵒᵖ` for the projective generator `P` representing `ω`.

*Needs:* §1.1; Mathlib `Module.Dual`, linear topologies. EGNO, §1.8 and Theorem 1.10.1;
Deligne–Milne, Proposition 2.14.

**Checks.**

- For `C = FGComoduleCat k k[t]` (representations of `𝔾_a`, `Δt = t ⊗ 1 + 1 ⊗ t`), `End(ω)` is
  the algebra of formal series `Σ aₙ δₙ` with `δₙ` dual to `tⁿ` and
  `δ_m δ_n = binom(m + n, m) δ_{m+n}`; in characteristic zero it is `k[[δ₁]]`. It is not
  finite-dimensional, `C` is not finite, and no single object generates under sums and
  subquotients.
- For `C = FGComoduleCat k (MonoidAlgebra k Γ)` with `Γ` finite of order `n`, `End(ω) = k^Γ` is
  finite-dimensional and `C ≃ (k^Γ)-mod_fd`.

### 1.4 The ind-completion

Prove that every comodule over a coalgebra is the directed union of its finite-dimensional
subcomodules (EGNO, Exercise 1.9.4(ii); as sets, Tau Ceti's
`TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`), as a filtered colimit in
`ComoduleCat k B`, and that finite comodules are compact (finitely presentable) objects of
`ComoduleCat k B`. Deduce `exists_ind_equivalence_comoduleCat`: an equivalence
`Ind (FGComoduleCat k B) ≌ ComoduleCat k B` whose restriction along `Ind.yoneda` is isomorphic to
the inclusion `TauCeti.FGComoduleCat.incl`, and hence
`Ind C ≌ ComoduleCat k Coend(ω)` extending `ω̃`. Prove that `ComoduleCat k B` is a Grothendieck
abelian category (`IsGrothendieckAbelian`) with the finite comodules as a generating family.

*Needs:* §1.1; Tau Ceti `TauCeti.ComoduleCat`, `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`,
`TauCeti.FGComoduleCat.incl`, `Comodule/Limits`, `Comodule/Abelian`; Mathlib `CategoryTheory.Ind`,
`Ind.yoneda`, `IsGrothendieckAbelian`. EGNO, Exercise 1.9.4(ii).

**Checks.**

- The regular comodule `B` itself lies in `ComoduleCat k B` but, for `B` infinite-dimensional, not in
  `FGComoduleCat k B`; it is the colimit of its finite subcoalgebras.
- For `B = k[t]`, the finite subcomodules of the regular comodule are exactly the spans of
  `1, t, …, tⁿ` (in characteristic zero), and `B` is their directed union; it is not a finite sum
  of finite comodules.

### Dependencies

Layer 0; MotivesAndAlgebraicCycles §5.2; Mathlib `Ind`, `coend`, Grothendieck categories.

## Layer 2: monoidal fiber functors, bialgebroids, bialgebras and Hopf algebras

§2.0 is the monoidal reconstruction theorem over a base algebra; §§2.1–2.4 are its case `R = k`,
developed with the explicit formulas of the Conventions, the converse constructions and the
functoriality over `k`.

### 2.0 Bialgebroids and Hopf algebroids over a base

Let `R` be a `k`-algebra, `C` a `k`-linear monoidal category and `ω` a `k`-linear strong monoidal
functor to `R`-bimodules (tensor product `⊗_R`, unit `R`) whose values are finitely generated
projective as right `R`-modules. Prove that `L = Coend_R(ω)` is an `R`-coalgebroid (Hai 2008,
Lemma 2.2.1), that `Coend_R` of a tensor product of two such functors is the `×_R`-product of their
coends (Proposition 2.2.3), and that the monoidal structure `J` and `ω(𝟙) ≅ R` make `L` an
`R`-bialgebroid; that if every object of `C` has a Mathlib right dual, `L` is a Hopf algebroid; and
that if every object also has a left dual, `L` has an opposite antipode as well (Theorem 2.2.4).
For `C` essentially small, locally finite and abelian and `ω` exact and faithful, prove that `ω̃` is
a monoidal equivalence of `C` with the right `L`-comodules finitely generated over `R`, and the
converse for bialgebroids semi-transitive as corings (Corollary 2.2.5); for `C` rigid, the
Hopf algebroid form with its converse (Theorem 2.2.6). These are the base-algebra versions of
EGNO, Theorem 5.4.1(1)–(3).

**Commutative base.** Let `B` be commutative and `ω` take values in `B`-modules. For a commutative
`k`-algebra `A` with `k`-algebra maps `p₁, p₂ : B → A` (a commutative `B ⊗_k B`-algebra), prove
that monoidal natural transformations `ω ⊗_{B, p₁} A → ω ⊗_{B, p₂} A` correspond bijectively to
`B ⊗_k B`-algebra maps `L → A`, naturally in `A`, with composition corresponding to convolution
through `Δ`, and that when every object of `C` has a right dual all of them are invertible (the
inverse at `X` is the transpose of the component at the dual, Deligne–Milne, Proposition 1.13).
Deduce, when every object of `C` has a right dual, that this groupoid-valued functor on commutative
`B ⊗_k B`-algebras is represented by `L_ab = L / I_ab`, with `I_ab` the two-sided ideal generated by
all commutators: `Spec L_ab` is an affine `k`-groupoid acting on `Spec B`, the groupoid of tensor
isomorphisms of `ω`. Prove that if `C` is braided and `ω` is braided for the flip of `B`-modules,
then `L` is commutative and `L = L_ab` (the argument of §3.3, over `B`); when moreover every object
of `C` has a right dual and `C`, `ω` satisfy the hypotheses of the monoidal equivalence above, `ω̃`
is an equivalence of `C` with the representations of the affine groupoid `Spec L` acting on
`Spec B`. For `k` perfect, `C` rigid, locally finite and abelian with `End(𝟙) = k`, `ω` exact and
faithful and `B ≠ 0`, prove that `L` is projective and faithfully flat over `B ⊗_k B` (Bruguières
1994: the coend of such a fiber functor is a transitive quantum groupoid, and over a perfect field
transitivity is projectivity and faithful flatness over `B ⊗_k B`).

*Needs:* §1.0; Mathlib `MonoidalCategory`, `Functor.Monoidal`, `Functor.Braided`,
`NatTrans.IsMonoidal`, `HasRightDual`, `HasLeftDual`, `Module.FaithfullyFlat`. Hai 2008, §§1.2–1.8
and 2.2; Bruguières 1994; Schauenburg 2000; Deligne–Milne, Proposition 1.13.

**Checks.**

- `R = k`: `L` is the bialgebra of §2.1, a Hopf algebroid over `k` is a Hopf algebra (Hai 2008,
  §1.8, Remark: `∇(h) = S(h₁) ⊗ h₂`), and `L_ab` is the abelianization of §2.5.
- Scalar extension: if `ω = ω₀ ⊗_k B` for a monoidal fiber functor `ω₀` to `FGModuleCat k`, then
  `Coend_B(ω) = Coend(ω₀) ⊗_k B ⊗_k B`, and, when every object of `C` has a right dual, the
  groupoid of tensor isomorphisms is the constant one
  `Spec(Coend(ω₀)_ab) × Spec B × Spec B`. For `C = Vec_G = FGComoduleCat k k[G]`, `G` a finite
  nonabelian group, `L = k[G] ⊗_k B ⊗_k B` is not commutative, and `L_ab = k[G_ab] ⊗_k B ⊗_k B`.
- `C = Vect_fd(k)` with `ω = − ⊗_k B`: `L = B ⊗_k B`, the trivial groupoid `Spec B × Spec B`.

### 2.1 The bialgebra structure on the coend

For a monoidal fiber functor `(ω, J)`, prove that the product and unit of the Conventions are well
defined on `Coend(ω)` (compatibility with the relations `E`, using naturality of `J`), associative
and unital (from the monoidal-functor axioms), and that `Δ` and `ε` are algebra maps, so that
`Coend(ω)` is a bialgebra (EGNO, Theorem 5.2.1 and §5.4). Prove that the lift
`ω̃ : C ⥤ FGComoduleCat k Coend(ω)` is strong monoidal with structure maps `J`, and that the
isomorphism `ω̃ ⋙ forget ≅ ω` is a monoidal natural isomorphism for the monoidal forgetful functor
of §0.1. Prove that `⊗` on `C` is biexact.

*Needs:* §§0.1, 1.1. EGNO, §§5.2, 5.4.

**Checks.**

- For `C = FGComoduleCat k (MonoidAlgebra k Γ)` with the forgetful functor, the product of the
  coefficients of the weight lines of degrees `γ` and `δ` is the coefficient of their tensor
  product, `single γ 1 * single δ 1 = single (γ δ) 1`; the reversed product convention
  `[μ | w] · [λ | v]` gives the same answer here (`Γ` is abelian) and is distinguished in §2.2.
- For the finite monoid `M = {1, 0}` (multiplication, `0` absorbing) and `C = Vec_M` (finite
  comodules over the monoid algebra `k[M]`), the forgetful functor is monoidal and the
  reconstructed bialgebra is `k[M]`, with `Δ(m) = m ⊗ m`, dual to EGNO's `Fun(M, k)`
  (Exercise 5.2.6). It has no antipode: the group-like `0` is not invertible.

### 2.2 Bialgebra reconstruction

State and prove `bialgebra_reconstruction`: `C` is monoidally equivalent to `FGComoduleCat k
Coend(ω)` by `ω̃`, compatibly with the fiber functors by a monoidal natural isomorphism (stated
between the composites with the forgetful functors to `SemimoduleCat k` of §0.1). This is the case
`R = k` of §2.0 (Hai 2008, Corollary 2.2.5), transported to Tau Ceti's comodule categories. Prove the
converse direction: for a bialgebra `H`, the bialgebra `Coend(forget)` is isomorphic to `H` by the
isomorphism of §1.1, which is a bialgebra isomorphism. Upgrade the equivalence of §1.2 to an
equivalence between monoidal fibered categories (monoidal `C`, monoidal fiber functor; morphisms
are exact monoidal functors with a monoidal isomorphism `θ`, up to compatible monoidal isomorphism)
and bialgebras with bialgebra maps (generalizing EGNO, Theorem 5.4.1(1), a bijection on
isomorphism classes, and Remark 5.2.4, the finite-dimensional case with isomorphisms as morphisms).
In particular a monoidal morphism of monoidal fibered categories induces a bialgebra map, and an
equivalence of
comodule categories that is monoidal over the forgetful functors is corestriction along a bialgebra
isomorphism.

*Needs:* §§1.2, 2.0, 2.1.

**Checks.**

- The order of factors is detected by a noncommutative bialgebra. For a finite nonabelian group
  `G` and `C = Vec_G = FGComoduleCat k k[G]` with its forgetful functor, the reconstructed
  bialgebra is `k[G]`: the coefficient of the line of degree `g ⊗ h` is `gh`. With the reversed
  convention (coefficient of `Y ⊗ X`) one would obtain `k[G]ᵐᵒᵖ`, and the comparison of §1.1 would
  not be multiplicative.
- For `C = Vect_fd(k)` with the identity fiber functor, the reconstructed bialgebra is `k`.
- For a finite group `G` and a 3-cocycle `ω` that is not a coboundary, `VecTwisted k G ω`
  (PivotalSpherical §8.1) has no monoidal fiber functor (EGNO, Example 5.1.3): its forgetful
  functor is only quasi-monoidal, and the theorem would make it monoidally equivalent to comodules
  over a bialgebra, whose associator is that of vector spaces.

### 2.3 Antipode from duals

Assume every object of `C` has a Mathlib right dual (EGNO left dual). Prove that the map `S` of the
Conventions is well defined and satisfies both convolution identities
`μ ∘ (S ⊗ id) ∘ Δ = η ∘ ε = μ ∘ (id ⊗ S) ∘ Δ` (EGNO, Proposition 5.3.1), so that `Coend(ω)` is a
Hopf algebra (Mathlib `HopfAlgebra`) and the monoidal equivalence `ω̃` carries the chosen right
duals of `C` to Tau Ceti's antipode-twisted duals (`TauCeti.FGComoduleCat.instRightRigidCategory`).
Prove the abstract form `exists_antipode_of_rightRigid`: a bialgebra over a field whose finite
comodules form a right-rigid monoidal category has an antipode. It is the case `R = k` of §2.0:
the coend of the forgetful functor is a Hopf algebroid over `k`, and `S(h) = (id ⊗ ε) β⁻¹(1 ⊗ h)`
(Conventions). No commutativity is assumed; the
commutative case is MotivesAndAlgebraicCycles §6.2, `exists_antipode_of_rigid_finite_comodules`,
which follows from this one. Prove uniqueness of the antipode from uniqueness of duals (EGNO,
Remark 5.4.2), compatibly with Mathlib's convolution uniqueness statements in
`Mathlib.RingTheory.HopfAlgebra.Convolution`, and EGNO, Theorem 5.4.1(2): monoidal fibered
categories with right duals correspond to Hopf algebras.

*Needs:* §§2.0, 2.2; Tau Ceti `Finite/RightRigid`. EGNO, §5.3, Proposition 5.3.1, Theorem 5.4.1.

**Checks.**

- The bialgebra `O(M₂) = k[a, b, c, d]` of the matrix monoid, `Δ` given by matrix multiplication,
  has no antipode, and its defining two-dimensional comodule has no right dual in
  `FGComoduleCat k O(M₂)`: the coefficients of a right dual would form a matrix inverse to
  `[[a, b], [c, d]]` over `k[a, b, c, d]`, forcing `ad − bc` to be a unit.
- For `H = MonoidAlgebra k Γ`, the reconstructed antipode is `single γ 1 ↦ single γ⁻¹ 1`; the
  identity map fails the convolution identity on `single γ 1` for `γ ≠ 1`.

### 2.4 Both duals and the bijective antipode

Prove `antipode_bijective_iff_hasLeftDual`: for a Hopf algebra `H` over a field, `S` is bijective
exactly when every finite comodule also has a Mathlib left dual (EGNO, Corollary 5.3.7(ii) and
Remark 5.3.8 for one direction; the left duals of §0.2 for the construction; for the converse,
build `S⁻¹` from the left duals by the formula of the Conventions with `ᘁX` in place of `Xᘁ`).
Deduce EGNO, Theorem 5.4.1(3): rigid monoidal fibered categories correspond to Hopf algebras with
bijective antipode. Prove that the antipode of a finite-dimensional Hopf algebra is bijective
(EGNO, Proposition 5.3.15).

*Needs:* §§0.2, 2.3. EGNO, Corollary 5.3.7, Proposition 5.3.15, Remark 5.4.3.

**Checks.**

- Takeuchi's free Hopf algebra on the `n × n` matrix coalgebra, `n ≥ 2`, has a non-bijective
  antipode (Takeuchi 1971, Theorem 11; EGNO, Remark 5.4.3). Its finite comodules have all Mathlib
  right duals but not all left duals: a monoidal category with fiber functor and one-sided duals.
- For `H = (k[G])^∨` with `G` a finite group, `S` is bijective with `S² = id`, and left and right
  duals of a comodule coincide as comodules.

### 2.5 Tensor endomorphisms and the group of a nonsymmetric fiber functor

For a monoidal fiber functor `ω` and a commutative `k`-algebra `A`, prove that monoidal natural
endomorphisms of the scalar extension `ω ⊗ A` correspond bijectively to algebra maps
`Coend(ω) → A`, with composition corresponding to convolution (Joyal–Street, §8, Proposition 3,
for any algebra `A`), and that when `C` has right duals every such endomorphism is invertible, with
inverse `φ ∘ S`. On comodules this is
`fgPointTensorIsoHom_bijective`: Tau Ceti's map `TauCeti.Tannaka.fgPointTensorIsoHom k H A`, from
algebra-valued points to tensor automorphisms of `TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor`,
is bijective for every Hopf algebra `H` over a field, commutative or not; Tau Ceti proves this for
commutative `H` (`TauCeti.Tannaka.fgPointTensorIsoEquiv`), and the proof by matrix coefficients and
`TauCeti.Tannaka.reconstructedPoint` does not use commutativity except through its packaging.
Prove naturality in `A`: the points functor `A ↦ (H →ₐ[k] A)` is isomorphic to Tau Ceti's
`TauCeti.Tannaka.tensorAutFunctor k H`, extending `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`
to noncommutative `H`.

For a Hopf algebra `H`, define the abelianization `H_ab = H / I_ab`, with `I_ab` the two-sided
ideal generated by all commutators `xy − yx`. Prove that `I_ab` is a Hopf ideal
(`Ideal.IsHopfIdeal`, two-sided; Tau Ceti `TauCeti.HopfIdeal`), that `H_ab` is a commutative Hopf
algebra, that every algebra map from `H` to a commutative algebra factors uniquely through `H_ab`,
and hence that, when `C` has right duals (so that `Coend(ω)` is a Hopf algebra, §2.3), the group
functor of tensor automorphisms of `ω` is represented by `Coend(ω)_ab`:
`Aut^⊗(ω) = Spec(Coend(ω)_ab)`. Prove that
corestriction along `H → H_ab` is surjective in the sense of the Conventions (by Tau Ceti's
`CoalgHom.surjective_iff_forall_exists_mono_epi`, §6.1), so that
`Rep(Aut^⊗(ω))` is generated under subquotients by the image of `C`.

*Needs:* §§2.3, 1.2; Tau Ceti `Finite/Corestrict/Surjective`,
`Representation/Tannaka/{Monoidal,Reconstruction,Equivalence,
GroupFunctor}`, `TauCeti.HopfIdeal`; Mathlib `Ideal.IsHopfIdeal`, `HopfAlgebra.Quotient`.
Joyal–Street, §8, Proposition 3.

**Checks.**

- For the quantum function algebra `O_q(SL₂)` with `q² ≠ 1` (generators `a, b, c, d`, relations
  `ab = q ba`, `ac = q ca`, `bd = q db`, `cd = q dc`, `bc = cb`, `ad − da = (q − q⁻¹) bc`,
  `ad − q bc = 1`, Klimyk–Schmüdgen), the abelianization is `k[a, a⁻¹]` with `b = c = 0`,
  `d = a⁻¹`: the tensor automorphism group of the standard fiber functor on its comodules is the
  diagonal torus `𝔾_m`, not `SL₂`.
- For commutative `H`, `H_ab = H` and the theorem is Tau Ceti's `pointsFunctorIsoTensorAutFunctor`.
- For `H = Fun(G, k)^∨ = k[G]` with `G` a finite nonabelian group (comodules over the group algebra
  are `G`-graded vector spaces), `H_ab = k[G_ab]`: tensor automorphisms of the forgetful functor of
  `Vec_G` form the diagonalizable group with character group `G_ab`, not `G`.

### 2.6 Example: the quantum group of a bilinear form as the coend of a Temperley–Lieb fiber functor

The coend of the Conventions, its product (§2.1) and its antipode (§2.3) are defined by the same
formulas for any `k`-linear strong monoidal functor `ω` from a `k`-linear monoidal category with
right duals to `FGModuleCat k`; exactness is used only in the reconstruction equivalences. Construct
them in that generality, with the functoriality of §1.2 for monoidal natural isomorphisms, and prove
that the coend does not change under the extension of `ω` along `Mat_` and `Karoubi`: the
coefficients of a summand of a finite biproduct of objects `X` are combinations of coefficients of
the `X`.

For `n ≥ 1` and `E ∈ GL_n(k)`, let `B(E)` be the algebra with generators `a_ij`, `1 ≤ i, j ≤ n`,
and relations `E⁻¹ aᵗ E a = I = a E⁻¹ aᵗ E` for the matrix `a = (a_ij)`, with the Hopf structure
`Δ(a_ij) = Σ_l a_il ⊗ a_lj`, `ε(a_ij) = δ_ij`, `S(a) = E⁻¹ aᵗ E` (Dubois-Violette–Launer,
as restated in Bichon 2003, §1 and Proposition 2.1). Its standard comodule is `V = kⁿ` with
`e_j ↦ Σ_i e_i ⊗ a_ij`, and `β : V ⊗ V → k`, `β(e_i ⊗ e_j) = E_ij`, is a comodule map (Bichon
2003, Proposition 2.2(i)). With the coevaluation `1 ↦ Σ_ij (E⁻¹)_ij e_i ⊗ e_j` it is an
`ExactPairing V V` in `FGComoduleCat k B(E)`, with circle value `δ_E := Σ_ij E_ij (E⁻¹)_ij = tr(Eᵗ E⁻¹)`. The relations
say `aᵗ E a = E` and `a E⁻¹ aᵗ = E⁻¹`, so `B(E)` is the Hopf algebra `H(b)` of the nondegenerate
bilinear form `b = E`, the case `m = 2` of the universal Hopf algebra `H(w)` preserving a
preregular `m`-linear form `w` (a preregular bilinear form is a nondegenerate one, and `H(b) ≅
H(w)` for `w = b` by the remark after Theorem 5 of Bichon–Dubois-Violette 2013). TemperleyLieb
§3.1a (TLCat.lift) gives a `k`-linear strong monoidal functor
`ω̃_E : TL(k, δ_E) ⥤ FGComoduleCat k B(E)`, `of 1 ↦ V`, cup and cap to this pairing; write
`ω_E` for its composite with the forgetful functor.

Prove `Coend(ω_E) ≅ B(E)` as Hopf algebras, `[e_i^∨ | e_j] ↦ a_ij`. *Route.* The lift `ω̃_E` and
`Coend(forget) ≅ B(E)` (§§1.1, 2.2) give a bialgebra map `Coend(ω_E) → B(E)`. Conversely,
`ω_E(of 1)` is a `Coend(ω_E)`-comodule on which `ω_E(cap)` is a comodule map with matrix `E`, so the
universal property of `B(E)` (Bichon 2003, Proposition 2.2(ii), stated there over an algebraically
closed field; the argument is formal and holds over any field) gives a Hopf algebra map
`B(E) → Coend(ω_E)`. Both are the identity on generators: the `[e_i^∨ | e_j]` generate
`Coend(ω_E)`, since every object of `TL(k, δ_E)` is a tensor power of `of 1` with identity
structure maps. Hence `Coend(ω_E)` is presented by the coefficients of the generating object,
subject to the two matrix relations coming from the cup and the cap, which generate all morphisms
by the presentation theorem (TemperleyLieb §2.6). This is the nonsymmetric reconstruction of the
quantum group of the bilinear form `E` from the single self-duality it preserves, with no
semisimplicity hypothesis.

Comparison with `U_q(sl₂)`. For a field `k` and `q ∈ kˣ`, including `q = ±1`, the functor
`TL(k, −[2]_q) ⥤ Tilt_q(sl₂)` of QuantumGroupsAtRootsOfUnity §10.2, followed by the forgetful
functor, is `ω_(E′)` for the matrix `E′ = [[0, −q⁻¹], [1, 0]]` of that section's cap in the basis
`v₀, v₁ = F v₀` of `Δ(1)` (its cup `v₀ ⊗ v₁ − q v₁ ⊗ v₀` is the coevaluation above, and
`δ_(E′) = −q⁻¹ − q = −[2]_q`). Reversing the basis, `PᵗE′P = E_q := [[0, 1], [−q⁻¹, 0]]` for
`P = [[0, 1], [1, 0]]`, and `B(E_q) = O(SL_q(2))` in Kassel's presentation (Bichon 2003, end of §2).
Since §10.2 extends this functor to a monoidal equivalence `Karoubi (Mat_ TL(k, −[2]_q)) ≌
Tilt_q(sl₂)` compatible with the fiber functors, prove: the Hopf algebra reconstructed from the
forgetful functor on `Tilt_q(sl₂)` is `O(SL_q(2))`, for every field and every `q ∈ kˣ`.

*Needs:* §§1.1, 1.2, 2.1–2.3; TemperleyLieb §§2.6, 3.1a, 8.2; QuantumGroupsAtRootsOfUnity §10.2;
Mathlib `FreeAlgebra`, `RingQuot`, `Mat_`, `Karoubi`. Dubois-Violette–Launer 1990; Bichon 2003,
§§1–2.

**Checks.**

- `E_q = [[0, 1], [−q⁻¹, 0]]` has `E_q⁻¹ = [[0, −q], [1, 0]]` and `δ_(E_q) = 1 · (−q) + (−q⁻¹) · 1 =
  −[2]_q`, matching the loop value of QuantumGroupsAtRootsOfUnity §10.2; at `q = 1` this is `−2`
  and `B(E_1) = O(SL₂)`, the case `δ = −2` of TemperleyLieb Layer 8. For `E = [[0, 1], [1, 0]]`
  (`q = −1`) the loop value is `+2`.
- With `a = [[a, b], [c, d]]`, the relation `E_q⁻¹ aᵗ E_q a = I` reads `da − q bc = 1`,
  `ad − q⁻¹ cb = 1`, `db = q bd`, `ca = q ac`. These are the relations of §2.5's Check with `q`
  replaced by `q⁻¹`; the two presentations differ by `q ↔ q⁻¹`, which does not change `δ`.
- `E = I_n`: `B(I_n)` has relations `aᵗ a = I = a aᵗ`, loop value `n`, and abelianization (§2.5)
  `O(O_n)`. A congruent matrix `PᵗEP` gives a monoidally isomorphic functor (`P` intertwines the two
  forms), hence an isomorphic coend, matching `B(PᵗEP) ≅ B(E)` (Bichon 2003, Proposition 2.3).

### Dependencies

Layers 0–1; Tau Ceti `Finite/Monoidal`, `Finite/RightRigid`, `Representation/Tannaka`,
`HopfIdeal`; Mathlib `Bialgebra`, `HopfAlgebra`, `Ideal.IsHopfIdeal`; TemperleyLieb §§2.6, 3.1a and
QuantumGroupsAtRootsOfUnity §10.2 for the example of §2.6.

## Layer 3: braidings and coquasitriangular structures

### 3.1 Coquasitriangular bialgebras

Define coquasitriangular and cotriangular structures on a bialgebra as in the Conventions
(`CoquasitriangularStructure`, whose axioms are written with a representation `Σ x′ ⊗ x″` of each
`Δ x`); convolution invertibility is the hypothesis `IsUnit (toConv r)` in Mathlib's convolution
algebra `WithConv (H ⊗[k] H →ₗ[k] k)`, and `r⁻¹` is its inverse there. Construct the braiding
`c_{M,N}` on `FGComoduleCat k H`, prove the hexagon identities and naturality, and prove
`exists_equiv_coquasitriangularStructure_braidedCategory`: for any bialgebra `H` over `k`,
`r ↦ c` is a bijection from coquasitriangular structures on `H` to braidings on `FGComoduleCat k H`
(Joyal–Street, §10, Proposition 3, for all comodules). Prove that `c` is a symmetry exactly when
`r` is cotriangular. Prove that every coquasitriangular Hopf algebra has bijective antipode, via the
braided-rigidity construction `BraidedCategory.rigidCategoryOfRightRigidCategory` and §2.4. For a
commutative bialgebra prove that
`r = ε ⊗ ε` is cotriangular and that its braiding is Tau Ceti's flip
(`TauCeti.FGComoduleCat.instBraidedCategory`). For an abelian group `Γ` and a bicharacter
`χ : Γ × Γ → kˣ`, prove that `r(single γ 1, single δ 1) = χ(γ, δ)` is coquasitriangular on
`MonoidAlgebra k Γ`, cotriangular exactly when `χ(γ, δ) χ(δ, γ) = 1`, and that its comodule
category is HopfologicalAlgebra §7.3's bicharacter-braided category of `Γ`-graded vector spaces.

*Needs:* Layer 2; Mathlib `BraidedCategory`, `SymmetricCategory`, `WithConv`, `Coalgebra.Repr`,
`BraidedCategory.rigidCategoryOfRightRigidCategory`; HopfologicalAlgebra §7.3. Kassel 1995
(cobraided bialgebras); Majid 1995 (dual quasitriangular structures).

**Checks.**

- `Γ = ℤ`, `χ(i, j) = q^{ij}`: the braiding is `v ⊗ w ↦ q^{|v||w|} w ⊗ v`, and the multiplicativity
  axiom `r(xy, z) = r(x, z₁) r(y, z₂)` reads `q^{(i + i') j} = q^{ij} q^{i'j}`.
- `Γ = ℤ/2`, `χ(1, 1) = −1` (characteristic not two): super vector spaces with the Koszul
  braiding, cotriangular; `r = ε ⊗ ε` on the same `MonoidAlgebra k (ℤ/2)` gives the ordinary flip.
  The same bialgebra carries two different cotriangular structures.
- For `χ` not symmetric, `r(γ, δ) = χ(δ, γ)⁻¹ χ(γ, δ)` is a nontrivial bicharacter with
  `r(γ, δ) r(δ, γ) = 1`, hence cotriangular although `χ` is not. The constant `r(γ, δ) = 2`
  (characteristic not two) is a non-example: it is not multiplicative, and the first axiom fails at
  `x = y = z = 1`, where it reads `2 = 4`.

### 3.2 Braided reconstruction

For a braided monoidal `C` with monoidal fiber functor `ω`, define
`r([λ | v], [μ | w]) = (μ ⊗ λ)(J_{Y,X}⁻¹ ω(c_{X,Y}) J_{X,Y}(v ⊗ w))` and prove that it is a
coquasitriangular structure on `Coend(ω)` for which `ω̃` is braided; it is cotriangular exactly when
`C` is symmetric. Conversely the braiding of §3.1 on `FGComoduleCat k H` reconstructs `r`. Upgrade
the equivalence of §2.2 to braided monoidal fibered categories and coquasitriangular bialgebras,
and to symmetric ones and cotriangular bialgebras (EGNO, §8.3, dually; Joyal–Street, §10,
Proposition 3).

*Needs:* §§2.2, 3.1. EGNO, §8.3; Joyal–Street, §10, Proposition 3.

**Checks.**

- For `C = FGComoduleCat k k[ℤ]` with the braiding `q^{ij}` and the forgetful functor, the
  reconstructed `r` is `χ(i, j) = q^{ij}`; with the transposed formula `(λ ⊗ μ)(…)` one would obtain
  `r = χ ∘ flip`, which differs when `χ` is not symmetric.

### 3.3 Braided fiber functors and commutativity

Prove: if `ω` is braided into `FGModuleCat k` with the flip, then `r = ε ⊗ ε` and `Coend(ω)` is
commutative (`bialgebra_reconstruction_commutative_of_braided`). Conversely, prove that `Coend(ω)`
is commutative exactly when there is a braiding on `C` for which `ω` is braided, and that this
braiding is then unique and a symmetry. Neither rigidity nor `End(𝟙) = k` is used.

*Needs:* §3.2.

**Checks.**

- Super vector spaces with the parity-forgetting fiber functor: `Coend = MonoidAlgebra k (ℤ/2)` is
  commutative, so `C` admits a braiding making `ω` braided (the trivial-sign one), but the Koszul
  symmetry of super vector spaces is a different braiding, and `ω` is not braided for it.

### Dependencies

Layer 2; HopfologicalAlgebra §7.3; Mathlib braided and rigid categories.

## Layer 4: symmetric categories, nonsymmetric fiber functors and comparisons

### 4.1 Comparison with neutral Tannakian reconstruction

Let `C` be rigid symmetric with `End(𝟙) = k` and `ω` a symmetric monoidal fiber functor, the
neutral fiber datum of MotivesAndAlgebraicCycles §6.1. Prove that `Coend(ω)`, with the bialgebra and
antipode of §§2.1–2.3, is isomorphic as a Hopf algebra to the coefficient Hopf algebra `B` of
MotivesAndAlgebraicCycles §6.2, by the isomorphism of §1.1, compatibly with both reconstruction
equivalences and fiber comparisons; and that `Spec Coend(ω)` with the group structure of §2.5 is
the affine group scheme `G_ω = Aut^⊗(ω)` of §6.2. Prove that the functoriality of §1.2 and §2.2
specializes to the homomorphisms `G_C → G_D` of MotivesAndAlgebraicCycles §6.3, and the criteria
of §6.1 below to its Proposition 2.21 criteria, under the dictionary that an injective Hopf map
`O(G') → O(G)` is a faithfully flat quotient `G → G'` and a surjective one is a closed immersion.

*Needs:* §§2.3, 2.5, 3.3, 6.1; MotivesAndAlgebraicCycles §§6.1–6.3. Deligne–Milne, Theorem 2.11
and Proposition 2.21.

**Checks.**

- For `C = Rep(𝔾_m)` with its forgetful functor both constructions give `k[t, t⁻¹]` with `t`
  group-like; the coefficient of the degree-one character is `t`, not `t⁻¹`.

### 4.2 Twisting fiber functors

For a bialgebra `H` and a 2-cocycle `σ` (Conventions), prove that `J^σ` is a monoidal structure
on the forgetful functor of `FGComoduleCat k H` exactly when `σ` satisfies the cocycle identity,
that the bialgebra reconstructed from `(forget, J^σ)` is the cocycle twist `H_σ`, that `H_σ` is a
Hopf algebra when `H` is (dual of EGNO, Exercise 5.14.2, which gives the antipode of a twisted
Hopf algebra), and that for a coquasitriangular `r` the reconstructed structure is
`r_σ(x, y) = σ(y₁, x₁) r(x₂, y₂) σ⁻¹(x₃, y₃)`. Prove that two cocycles give isomorphic monoidal
fiber functors exactly when they are gauge equivalent, `σ'(x, y) = v(x₁) v(y₁) σ(x₂, y₂) v⁻¹(x₃ y₃)`
for a convolution-invertible `v : H → k` with `v(1) = 1`, and, for finite-dimensional `H`, that
every monoidal fiber functor on `FGComoduleCat k H` is isomorphic to some `(forget, J^σ)` (dual of
EGNO, Proposition 5.14.4, using that every fiber functor on a finite abelian category is
represented by a projective generator).

*Needs:* §§2.2, 3.2. EGNO, §5.14.

**Checks.**

- `H = MonoidAlgebra k Γ` and `σ(single γ 1, single δ 1) = α(γ, δ)` for a normalized 2-cocycle
  `α ∈ Z²(Γ, kˣ)`: `H_σ = H` (the twisted product of group-likes is `α(γ,δ) α(γ,δ)⁻¹ γ δ`), while
  `r_σ(γ, δ) = α(δ, γ) α(γ, δ)⁻¹` is the alternating bicharacter of `α`. For `Γ = (ℤ/2)²`,
  `k` algebraically closed of characteristic not two and `α` cohomologically nontrivial, `r_σ` is
  nontrivial: non-isomorphic fiber functors on `Vec_Γ` (classified by `H²(Γ, kˣ)`, EGNO,
  Remark 5.14.5) give the same Hopf algebra and different cotriangular structures. Over `k = ℝ`
  this fails: the cocycle pulled back from `β ∈ Z²(ℤ/2, ℝˣ)` with `β(1, 1) = −1` along the first
  projection is not a coboundary, yet it is symmetric, so its `r_σ` is trivial.
- On a cyclic group every alternating bicharacter is trivial, so the Koszul `r` of super vector
  spaces (§3.1) is not a twist of `ε ⊗ ε`.

### 4.3 Nonsymmetric fiber functors on symmetric categories

For a symmetric `C` and an arbitrary monoidal fiber functor `ω`, prove that `Coend(ω)` is
cotriangular (§3.2), and record the three possibilities as theorems on explicit examples: `ω`
symmetric, in which case §4.1 applies; `Coend(ω)` commutative but `ω` not symmetric; and `Coend(ω)`
noncommutative. Prove for a finite group `G` and a twist of the forgetful functor of
`Rep(G) = FGComoduleCat k (Fun(G, k))` by a cocycle `σ` (equivalently a Drinfeld twist
`J ∈ k[G] ⊗ k[G]`), that the reconstructed Hopf algebra is `Fun(G, k)_σ = (k[G]^J)^∨`. Let `A` be
an abelian subgroup of order prime to the characteristic of `k`, and assume `k` contains the roots
of unity of order the exponent of `A`, so that `k[A]` has the basis of idempotents `e_χ`,
`χ ∈ Â = Hom(A, kˣ)`. Prove for `J` supported on `A` with a 2-cocycle `α` on `Â`, that
`Fun(G, k)_σ` is commutative, when `A` is normal in `G`, exactly when the alternating form
`α(χ, ψ) α(ψ, χ)⁻¹` is invariant under the conjugation action of `G` on `Â`. The proof is the
computation `Δ^J(g) = (g ⊗ g) Σ α(g·χ, g·ψ) α(χ, ψ)⁻¹ e_χ ⊗ e_ψ` in `k[G]^J`, with `e_χ` the
idempotents of `k[A]`. All twists of `k[G]` are classified in EGNO, Corollary 7.12.24.

*Needs:* §§3.2, 4.1, 4.2. EGNO, §5.14 and Corollary 7.12.24.

**Checks.**

- Super vector spaces (characteristic not two) with the parity-forgetting fiber functor:
  `Coend = MonoidAlgebra k (ℤ/2)`, commutative, with the Koszul cotriangular structure; there is
  no symmetric fiber functor (the odd line has self-braiding `−1`, MotivesAndAlgebraicCycles §6.1),
  so the monoidal equivalence `sVect ≃ Rep(μ₂)` is not symmetric.
- `G = ℤ/3 × S₃ ≅ (ℤ/3)² ⋊ ℤ/2`, with `ℤ/2` acting by `(x, y) ↦ (x, −y)`, `k` containing a
  primitive cube root of unity `ζ`, characteristic not three, and `α(χ, ψ) = ζ^{χ₁ ψ₂}` on
  `Â ≅ (ℤ/3)²`: the alternating form `ζ^{χ₁ψ₂ − χ₂ψ₁}` is inverted by the determinant `−1` action,
  so `Fun(G, k)_σ` is noncommutative. A symmetric category with a fiber functor whose Hopf algebra
  is noncommutative.
- For `A = (ℤ/2)²` (characteristic not two) every automorphism of `A` preserves the unique
  nondegenerate alternating form, so twisting along a Klein four subgroup never destroys
  commutativity by this criterion.

### 4.4 Comparison with compact quantum group reconstruction

For a rigid C*-tensor category with a unitary fiber functor `τ`, as in QuantumGroups §§0.1 and 6.1,
prove that the underlying `ℂ`-linear category is abelian and semisimple, that `τ` is a monoidal
fiber functor in the sense of the Conventions, and that the coefficient Hopf algebra (Hopf core) of
QuantumGroups §6.1 is isomorphic, as a Hopf algebra with bijective antipode, to `Coend(τ)`,
compatibly with the two reconstruction equivalences. The star structure is extra data on `Coend(τ)`
and is not reconstructed here.

*Needs:* §2.4; QuantumGroups §§0.1, 6.1–6.2.

**Checks.**

- For `Rep(C₂)` with its forgetful functor, both reconstructions give the two-dimensional algebra
  `C(C₂) = Fun(C₂, ℂ)`.

### Dependencies

Layers 2–3; MotivesAndAlgebraicCycles §§6.1–6.3; QuantumGroups §§0.1, 6.1–6.2.

## Layer 5: gradings

### 5.1 Graded fiber functors

A *`Γ`-graded fiber functor* on a monoidal `C` is a strong monoidal functor
`ω : C ⥤ FGComoduleCat k (MonoidAlgebra k Γ)` whose composite `ω̄` with the forgetful functor is a
fiber functor (in particular `k`-linear). Prove `graded_bialgebra_reconstruction`: there are a
bialgebra map `π : Coend(ω̄) →ₐc[k] MonoidAlgebra k Γ` and a monoidal isomorphism
`ω ≅ corestrict π ∘ ω̃`. Since corestriction is monoidal with identity structure maps (§0.1, from TemperleyLieb §8.2),
this is a monoidal isomorphism of the underlying functors to `SemimoduleCat k` whose components
are morphisms of graded spaces, which is how `Suggested.lean` states it. Prove that `Γ`-gradings
of a monoidal fiber functor `ω̄` correspond bijectively to bialgebra maps
`Coend(ω̄) → MonoidAlgebra k Γ`, equivalently (§2.5) to homomorphisms `D(Γ) → Aut^⊗(ω̄)` from
the diagonalizable group with character group `Γ`, and that `π` factors through `Coend(ω̄)_ab`.
Specialize to `Γ = ℤ` (one grading torus) and `Γ = ℤ²` (bigradings), and to the composite of a fiber
functor to graded spaces with the functor forgetting the grading.

*Needs:* §§0.1, 2.2, 2.5; Tau Ceti weight decomposition
(`TauCeti.Algebra.Coalgebra.Comodule.MonoidAlgebra.Basic`, `Comodule/Weight/Decomposition`).

**Checks.**

- `C = Rep(G × 𝔾_m)` for an affine group scheme `G`, with the fiber functor graded by the
  `𝔾_m`-weight: `π : O(G) ⊗ k[t, t⁻¹] → k[t, t⁻¹]` is `ε ⊗ id`. On `Rep(G)`, grading by the weights
  of a cocharacter `λ : 𝔾_m → G` gives `π = λ^*`; for `G = 𝔾_m` and `λ(t) = t²` the character of
  weight one lies in degree two.

### 5.2 Gradings of the category

A *`Γ`-grading* of a `k`-linear monoidal `C` is a decomposition `C = ⊕_{γ ∈ Γ} C_γ` into full
subcategories with every object a finite direct sum of homogeneous ones,
`Hom(C_γ, C_δ) = 0` for `γ ≠ δ`, `𝟙 ∈ C_1` and `C_γ ⊗ C_δ ⊆ C_{γδ}`. Prove that `Γ`-gradings of
`FGComoduleCat k H` correspond to *cocentral* bialgebra maps `π : H → MonoidAlgebra k Γ`, those with
`π(h₁) ⊗ h₂ = π(h₂) ⊗ h₁`, and to decompositions `H = ⊕_γ H_γ` into subcoalgebras with
`H_γ H_δ ⊆ H_{γδ}` and `1 ∈ H_1`. In group terms, a grading of `Rep(G)` is a central homomorphism
`D(Γ) → G`.

*Needs:* §§0.3, 5.1.

**Checks.**

- `Rep(G × 𝔾_m)` is `ℤ`-graded by the `𝔾_m`-weight and the corresponding `π` is cocentral. The
  noncentral cocharacter `t ↦ diag(t, 1)` of `GL₂` gives a bialgebra map `O(GL₂) → k[t, t⁻¹]` that
  is not cocentral: the weight spaces of the standard representation are not subcomodules.

### 5.3 Invertible objects and group-like elements

For a bialgebra `H`, prove that invertible objects of `FGComoduleCat k H` are one-dimensional,
that one-dimensional comodules correspond to group-like elements, `GroupLike k H` (Mathlib), with
tensor product corresponding to multiplication, and that a one-dimensional comodule is invertible
exactly when its group-like element is a unit of `H`. For a Hopf algebra every group-like element is
a unit, with inverse `S(g)`, so the invertible objects are exactly the one-dimensional comodules
(EGNO, Exercise 5.3.14). Over `k[M]` for the monoid `M = {1, 0}` of §2.1, the line of weight `0` is
one-dimensional and not invertible. Prove that monoidal functors
`FGComoduleCat k (MonoidAlgebra k Γ) ⥤ C` compatible with fiber functors (a family `L_γ` of
invertible objects with coherent isomorphisms `L_γ ⊗ L_δ ≅ L_{γδ}`, trivialized by `ω`)
correspond to bialgebra maps `ι : MonoidAlgebra k Γ → Coend(ω)`. Call the pair `(ι, π)` *split* when
`π ∘ ι = id`, i.e. the grading of the fiber functor puts `ω(L_γ)` in degree `γ`.

*Needs:* §§2.2, 5.1; Mathlib `GroupLike`, `IsGroupLikeElem`; Tau Ceti `Bialgebra/GroupLike/Map`,
`Comodule/GroupLike`.

**Checks.**

- In `Rep(𝔾_m × G)` the shift `L_n = (weight n character) ⊠ k` gives `ι(single n 1) = t^n ⊗ 1`, and
  `π ∘ ι = id` for the grading of §5.1's first Check.

### 5.4 Radford's projection theorem

Let `K` and `H` be Hopf algebras over `k`, neither assumed commutative or cocommutative, with Hopf
algebra maps `ι : K → H` and `π : H → K` such that `π ∘ ι = id`. Construct the braided monoidal
category `YD(K)` of left-left Yetter–Drinfeld modules over `K`: left `K`-modules `V` with a left
`K`-coaction `v ↦ v₋₁ ⊗ v₀` satisfying `δ(h · v) = h₁ v₋₁ S(h₃) ⊗ h₂ · v₀`, with the tensor product
of modules and comodules and the braiding `c(v ⊗ w) = v₋₁ · w ⊗ v₀` (Andruskiewitsch–Schneider,
§1.2), and Hopf algebras in it (Mathlib `CategoryTheory.HopfObj`). Prove that the right coinvariants
`R = H^{co π} = {h | h₁ ⊗ π(h₂) = h ⊗ 1}` form a Hopf algebra in `YD(K)`, a subalgebra of `H`, with
the adjoint action `x · r = ι(x₁) r ι(S x₂)`, the coaction `r ↦ π(r₁) ⊗ r₂` and the coproduct
`Δ_R(r) = r₁ ι(S π(r₂)) ⊗ r₃`; that the biproduct (bosonization) `R # K`, with multiplication
`(r # x)(s # y) = r (x₁ · s) # x₂ y` and comultiplication
`Δ(r # x) = r⁽¹⁾ # (r⁽²⁾)₋₁ x₁ ⊗ (r⁽²⁾)₀ # x₂`, is a Hopf algebra; and that `r # x ↦ r ι(x)` is a
Hopf algebra isomorphism `R # K ≅ H`, with inverse `h ↦ ϑ(h₁) # π(h₂)` for
`ϑ(h) = h₁ ι(S π(h₂))` (Radford 1985, Theorem 3; Andruskiewitsch–Schneider, §1.5). Conversely, for
every Hopf algebra `R` in `YD(K)`, `π(r # x) = ε(r) x` and `ι(x) = 1 # x` are Hopf algebra maps with
`π ∘ ι = id` and `(R # K)^{co π} = R`. Package this as an equivalence between the category of
split Hopf algebra projections onto `K` and the category of Hopf algebras in `YD(K)`. Under §§1.2
and 2.2, `ι` corresponds to a monoidal functor `FGComoduleCat k K ⥤ C` and `π` to a lift of the
fiber functor to `FGComoduleCat k K`, compatible with fiber functors and composing to the identity,
so the theorem decomposes `Coend(ω)` for every such split pair.

Corollaries:

- **Abelian group algebras.** For `K = MonoidAlgebra k Γ` with `Γ` abelian, `YD(K)` is the category
  of `Γ`-graded vector spaces with a `Γ`-action preserving the grading, braided by
  `c(v ⊗ w) = |v| · w ⊗ v` for homogeneous `v`; the action on `R` is
  `γ · h = ι(γ) h ι(γ)⁻¹`. When the action is diagonal by a bicharacter, the biproduct is
  HopfologicalAlgebra §7.3's bosonization. Applied to a split pair `(ι, π)` of §5.3, the group of
  the fiber functor is a semidirect product of the grading torus and the kernel of its action on
  the invertible objects.
- **Commutative `H`.** If `H` is commutative, so are `K` and `R`; then `R` is an ordinary
  commutative Hopf algebra `O(Π)` with `Π = ker(Spec ι)`, and `H ≅ O(Π ⋊ Spec K)` agrees with Tau
  Ceti's semidirect-product coordinate Hopf algebra
  (`TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.SemidirectProduct`).

*Needs:* §§1.2, 2.2, 5.1, 5.3; Mathlib `CategoryTheory.HopfObj`, `BraidedCategory`,
`HopfAlgebra`; HopfologicalAlgebra §7.3; Tau Ceti `CommHopfAlgCat/SemidirectProduct`. Radford 1985,
Theorem 3; Andruskiewitsch–Schneider, §§1.2 and 1.5.

**Checks.**

- Sweedler's four-dimensional Hopf algebra `H₄` (`g² = 1`, `x² = 0`, `gx = −xg`, `Δg = g ⊗ g`,
  `Δx = x ⊗ 1 + g ⊗ x`, characteristic not two) with `K = k[ℤ/2]`, `ι` the inclusion of `k[g]` and
  `π(x) = 0`: `R = k[x]/(x²)` with `x` primitive in the super braiding, the exterior superalgebra;
  `x ∈ H^{co π}` because `x₁ ⊗ π(x₂) = x ⊗ 1 + g ⊗ π(x)`.
- `H = K` with `ι = π = id` gives `R = k`; `H = R₀ ⊗ K` for an ordinary Hopf algebra `R₀`, with
  `ι` and `π` the inclusion and projection of the second factor, gives `R = R₀` with trivial action
  and coaction, where the braiding is the flip.
- A nonabelian case: for a finite group `G = N ⋊ Q`, `H = k[G]`, `K = k[Q]`, `R = k[N]` with `Q`
  acting by conjugation and the coaction `n ↦ 1 ⊗ n`; the braiding of `YD(K)` on `R` is again the
  flip, and `R # K = k[N ⋊ Q]`.

### Dependencies

Layers 0–2; Mathlib `CategoryTheory.HopfObj`; HopfologicalAlgebra §7.3; Tau Ceti weight
decomposition and semidirect products.

## Layer 6: subcategories, quotients and the pro-finite structure

### 6.1 Injective and surjective coalgebra maps

For a coalgebra map `f : B → B'` over `k`, prove `injective_iff_full_and_subobject_closed`:
`f` is injective exactly when `corestrict f` is full and its image is closed under subobjects in the
strong sense. The surjectivity criterion is Tau Ceti's
`CoalgHom.surjective_iff_forall_exists_mono_epi` (`Finite/Corestrict/Surjective`): `f` is
surjective exactly when every finite `B'`-comodule is a subquotient of a corestricted one, with
surjectivity in the sense of the Conventions (EGNO, Exercise 1.9.6; for commutative Hopf algebras,
Deligne–Milne, Proposition 2.21(b)); this roadmap uses it and does not reprove it. Prove the image
factorization: `corestrict f` factors as a surjective functor onto `Im(corestrict f) =
FGComoduleCat k f(B)` followed by an injective one, corresponding to `B ↠ f(B) ↪ B'` (EGNO,
Definition 1.8.18 and §6.3). Transport these statements to morphisms of fibered categories via
§1.2.

*Needs:* §§0.3, 1.2; Tau Ceti `Finite/Corestrict/Surjective`. EGNO, Exercise 1.9.6, Definition
1.8.18; Deligne–Milne, Proposition 2.21.

**Checks.**

- Restriction from `SL₂` to its Borel subgroup `B` is fully faithful (`U^B = U^{SL₂}` for every
  `SL₂`-module, `SL₂/B` being proper; Bien–Borel 1992), yet `O(SL₂) → O(B)` is not injective: the
  highest-weight line of the standard representation is a `B`-stable subobject not in the image.
  Fullness alone does not detect injectivity.
- `kg ⊕ kh → k`, both group-likes to `1`, is surjective and not injective; corestriction is not full
  (`Hom(g, h) = 0` but both map to the trivial comodule).
- Let `B` have basis a group-like `g` and an `x` with `Δx = g ⊗ x + x ⊗ g`, and let `f : k → B`
  send `1` to `g`. The only simple `B`-comodule is the line of weight `g`, which is in the image of
  `corestrict f`, so `corestrict f` is surjective in the sense of EGNO, Definition 1.8.3; but the
  two-dimensional comodule with coaction `v₀ ↦ v₀ ⊗ g`, `v₁ ↦ v₀ ⊗ x + v₁ ⊗ g` is not a
  subquotient of a corestricted one, and `f` is not surjective. The Conventions' notion is the one
  for which Tau Ceti's `CoalgHom.surjective_iff_forall_exists_mono_epi` holds.

### 6.2 Tensor subcategories and sub-bialgebras

For a Hopf algebra `H`, prove that `D ↦ Coeff(D)` is an order isomorphism between full monoidal
subcategories of `FGComoduleCat k H` closed under subquotients and finite sums (Mathlib
`ObjectProperty.IsMonoidal`, `IsClosedUnderSubobjects`, `IsClosedUnderQuotients`) and
sub-bialgebras of `H`, with inverse `D' ↦` comodules with coefficients in `D'`; that the
subcategories also closed under right duals correspond to Hopf subalgebras
(`Subalgebra.IsHopfSubalgebra`), and, for bijective `S`, those closed under both duals to Hopf
subalgebras stable under `S⁻¹`. These are the injective tensor functors of §6.1 with monoidal
structure.

*Needs:* §§0.3, 2.4, 6.1; Tau Ceti `HopfAlgebra/Subalgebra`.

**Checks.**

- Polynomial representations of `GL_n` form a monoidal subcategory closed under subquotients and
  sums, with coefficient sub-bialgebra `O(M_n) ⊂ O(GL_n)`; it is not closed under duals (`det⁻¹` is
  missing), and `O(M_n)` is not a Hopf subalgebra.

### 6.3 Quotient Hopf algebras and generated categories

Prove that for monoidal fibered categories `(C, ω)`, `(D, ω_D)` with right duals and a monoidal
morphism `F : C ⥤ D`, the Hopf algebra map `Coend(F) : Coend(ω) → Coend(ω_D)` is surjective exactly
when `F` is surjective, and identify its kernel with a two-sided Hopf ideal (Mathlib
`Ideal.IsHopfIdeal`, Tau Ceti `TauCeti.HopfIdeal`) and `D` with `FGComoduleCat k (Coend(ω) / ker)`.
Prove the closed-subgroup theorem: if `C = Rep(G)` for an affine group scheme `G` (commutative
`Coend(ω) = O(G)`) and `F` is surjective, then `Coend(ω_D)` is commutative, `D ≃ Rep(G')` for the
closed subgroup scheme `G' = Spec Coend(ω_D)` of `G` (ReductiveGroups, Layer 3), `F` is restriction
along `G' ⊆ G`, and `D` carries a unique symmetric structure for which `F` and `ω_D` are symmetric.
In `Suggested.lean`, `exists_closed_subgroup_of_surjective` states all but the last clause for
`C = FGComoduleCat k H`, `H` a commutative Hopf algebra: a surjective bialgebra map `π` from `H`
onto a commutative Hopf algebra `H'`, a monoidal equivalence `D ≌ FGComoduleCat k H'` compatible
with `ω_D`, and a monoidal identification of `F` followed by it with corestriction along `π`.

*Needs:* §§2.3, 3.3, 6.1; ReductiveGroups, Layer 3 (closed subgroup schemes and Hopf ideals of
coordinate rings).

**Checks.**

- Restriction `Rep(GL₂) → Rep(T)` to the diagonal torus is surjective (every character of `T` is a
  subquotient of a tensor power of the standard representation and its dual), and the
  reconstructed quotient is `O(GL₂) → k[t₁^{±1}, t₂^{±1}]`.
- The restriction `Rep(SL₂) → Rep(B)` of §6.1 is surjective and full but not an equivalence:
  surjectivity and fullness together do not give injectivity of `O(SL₂) → O(B)`.

### 6.4 Finite generation and finiteness

Prove that a bialgebra `Coend(ω)` is finitely generated as an algebra exactly when some object `X`
has every object of `C` a subquotient of a finite sum of tensor powers `X^{⊗n}`, and, for right
duals, that it is finitely generated as a Hopf algebra (by `Coeff(X)` under products and `S`)
exactly when every object is a subquotient of finite sums of tensor products of `X` and its iterated
right duals. Prove that `Coend(ω)` is finite-dimensional exactly when `C` is a finite abelian
category (§1.3), and that then the antipode, if it exists, is bijective (§2.4), recovering EGNO,
Theorems 5.2.3 and 5.3.12 (finite bialgebras and finite Hopf algebras as module categories of their
duals).

*Needs:* §§1.3, 2.4, 6.2. EGNO, §§5.2–5.3.

**Checks.**

- `k[t, t⁻¹]` is finitely generated as a Hopf algebra by `Coeff` of the degree-one character, but
  as an algebra it needs the dual character too: the degree-one character alone tensor-generates
  only the nonnegative degrees, whose coefficient sub-bialgebra is `k[t]`.

### 6.5 The pro-finite structure

For each object `X` of a rigid `C`, let `⟨X⟩^⊗` be the smallest full subcategory containing `X`,
closed under tensor products, both duals, finite sums and subquotients, and `H_X ⊆ Coend(ω)` the
corresponding Hopf subalgebra (§6.2). Prove that `Coend(ω)` is the directed union of the `H_X`,
that `⟨X⟩^⊗` is finite exactly when `H_X` is finite-dimensional, and that `Coend(ω)` is the directed
union of finite-dimensional Hopf subalgebras exactly when every object lies in a finite rigid
monoidal subcategory; call `C` *pro-finite* in that case (a condition on the tensor structure,
distinct from local finiteness in the sense of EGNO, Definition 1.8.1, which every `C` with a fiber
functor satisfies, §1.1). In that case prove that `End(ω) = lim_X H_X^∨` is an inverse limit of
finite-dimensional Hopf algebras with bijective antipodes, with completed coproduct
`End(ω) → End(ω) ⊗̂ End(ω)` dual to the multiplication, and that `C` is equivalent to its
continuous finite-dimensional modules as a monoidal category (EGNO, §5.4). For commutative
`Coend(ω)` this is the statement that `Aut^⊗(ω)` is a pro-finite group scheme; the finite case is
MotivesAndAlgebraicCycles §6.3 and is not reproved.

*Needs:* §§1.3, 6.2, 6.4. EGNO, §5.4 and Example 5.4.4(vi).

**Checks.**

- For a discrete group `Λ` and `C` the representations factoring through finite quotients,
  `Coend(ω) = O(Λ̂^{fin})` is the directed union of `Fun(Λ/N, k)` over finite-index normal `N`
  (EGNO, Example 5.4.4(vi)); for `Λ = ℤ` this is `colim_n Fun(ℤ/n, k)`.
- `Rep(𝔾_m)` is locally finite in the sense of EGNO, Definition 1.8.1, but not pro-finite:
  `⟨t⟩^⊗` is all of `Rep(𝔾_m)`, which is not finite.

### Dependencies

Layers 0–2; ReductiveGroups, Layer 3; MotivesAndAlgebraicCycles §6.3.

## Layer 7: change of fiber functor

### 7.1 The bi-Galois object of two fiber functors

For monoidal fiber functors `ω₁, ω₂` on `C`, let `Coend(ω₁, ω₂) = (⊕_X ω₂(X)^∨ ⊗ ω₁(X)) / E`, with
the relations of the Conventions. This is the formal coefficient presentation of
MotivesAndAlgebraicCycles §6.6 for the representations `T₁ = ω₁` and `T₂ = ω₂` of the full
underlying diagram of `C`; that section supplies its left `Coend(ω₂)`-coaction and right
`Coend(ω₁)`-coaction, their commutation, and, over a field, its identification with the coefficient
module, and they are imported, not reproved. Construct its multiplication from `J₁` and `J₂`, with
no symmetry hypothesis, and prove that the two coactions are algebra maps. When every object of `C`
has a right dual, so that `Coend(ω₁)` and `Coend(ω₂)` are Hopf algebras (§2.3), prove that it is a
`(Coend(ω₂), Coend(ω₁))`-bi-Galois object: a nonzero algebra with commuting coactions whose two
Galois maps `A ⊗ A → A ⊗ H₁` and `A ⊗ A → H₂ ⊗ A` are bijective (Ulbrich 1989 for the one-sided
Galois property; Schauenburg 1996, as restated in Bichon 2003, §3). Without duals this fails
(fourth Check). None of this uses exactness: as for the coend of §2.6, construct
`Coend(ω₁, ω₂)`, its two coactions and its product for any two `k`-linear strong monoidal functors
from a `k`-linear monoidal category to `FGModuleCat k`, and, when every object has a right dual,
prove that the two Galois maps are bijective in that generality, their inverses being built from
the duals as the antipode of §2.3 is. There nonvanishing of `Coend(ω₁, ω₂)` is a separate
hypothesis, which §7.3 verifies for its functors. Prove that
monoidal natural transformations `ω₁ ⊗ A → ω₂ ⊗ A`, for commutative `A`, correspond to algebra maps
`Coend(ω₁, ω₂) → A`, and that all of them are invertible when `C` has right duals. Prove Ulbrich's
theorem: monoidal fiber functors on `FGComoduleCat k H` correspond, up to monoidal isomorphism, to
left `H`-Galois objects up to isomorphism, by `ω ↦ Coend(ω, forget)` and
`A ↦ (M ↦ M □_H A)`, the forgetful functor corresponding to `H` itself (Ulbrich 1989). For two
symmetric fiber functors on a neutral Tannakian category, prove that the identification of
MotivesAndAlgebraicCycles §6.6 is multiplicative for the product above, so that, by its §6.8,
`Coend(ω₁, ω₂)` is the coordinate algebra of the torsor of tensor isomorphisms.

*Needs:* §§2.3, 2.5, 2.6, 4.2; MotivesAndAlgebraicCycles §§6.5, 6.6, 6.8. Ulbrich 1989;
Schauenburg 1996.

**Checks.**

- `C = Vec_Γ` for a finite group `Γ` (comodules over `k[Γ]`): fiber functors twisted by
  `α ∈ Z²(Γ, kˣ)` correspond to the twisted group algebras `k_α[Γ]` as `k[Γ]`-Galois objects.
- For `Γ = (ℤ/2)²`, `α` nontrivial and `k` algebraically closed of characteristic not two,
  `k_α[Γ] ≅ M₂(k)` has no algebra map to any nonzero commutative algebra: the twisted and untwisted
  fiber functors are not isomorphic after any commutative base change. Unlike the symmetric case,
  nonsymmetric fiber functors are not locally isomorphic.
- `Coend(ω, ω) = Coend(ω)` with both coactions given by `Δ`.
- Without duals the Galois property fails. For the monoid `M = {1, 0}` and `C = Vec_M` of §2.1
  with its forgetful functor, `Coend(ω, ω) = k[M]`, and its Galois map `a ⊗ b ↦ a b₁ ⊗ b₂` sends
  both `1 ⊗ 0` and `0 ⊗ 0` to `0 ⊗ 0` (here `0` is the absorbing element of `M`, a basis vector of
  `k[M]`), so it is not injective.

### 7.2 Monoidal equivalences of comodule categories

Prove that an `(H₂, H₁)`-bi-Galois object `A` (left `H₂`-, right `H₁`-coaction) gives a monoidal
equivalence `FGComoduleCat k H₂ ≌ FGComoduleCat k H₁`, `M ↦ M □_{H₂} A`, and that every
`k`-linear monoidal equivalence arises this way up to monoidal isomorphism (Schauenburg 1996,
stated there for all comodules; restrict along §1.4): Hopf algebras are monoidally Morita
equivalent exactly when there is a bi-Galois object between them (Schauenburg 1996, Theorem 5.5,
as restated in Bichon 2003, §3). Prove that
`H_σ` and `H` are monoidally Morita equivalent through the bi-Galois object `H` with twisted
multiplication.

*Needs:* §7.1. The cotensor product `M □_H A` of a right and a left comodule is constructed here as
the equalizer of the two coactions, generalizing the equalizer used for induced comodules in Tau
Ceti `TauCeti.Comodule.induced` (`Comodule/Induced`).

**Checks.**

- For `H = MonoidAlgebra k Γ` and a 2-cocycle `α`, `H_σ = H` and the bi-Galois object is
  `k_α[Γ]`; the resulting monoidal autoequivalence of `Vec_Γ` is the identity on objects, with
  monoidal structure `α⁻¹`, and is isomorphic to the identity exactly when `α` is a coboundary.

### 7.3 Example: comodules over `B(E)` and over `O(SL_q(2))`

For `E ∈ GL_m(k)` and `F ∈ GL_n(k)` let `B(E, F)` be the algebra with generators `z_ij`
(`1 ≤ i ≤ m`, `1 ≤ j ≤ n`) and relations `F⁻¹ zᵗ E z = I_n`, `z F⁻¹ zᵗ E = I_m`, so that
`B(E, E) = B(E)` (Bichon 2003, Definition 3.1). With the generalized coend of §2.6, prove that
`Coend(ω_F, ω_E)`, for the two monoidal functors of §2.6 on `TL(k, δ)` with `δ = δ_E = δ_F`, is
isomorphic to `B(E, F)` by `[e_i^∨ | f_j] ↦ z_ij`, compatibly with the left `B(E)`- and right
`B(F)`-coactions (the cap relation for `Coend(ω_F, ω_E)` is `zᵗ E z = F`). By §7.1, in its
generality without exactness (`TL(k, δ)` is not abelian, and every object has a right dual), it is
a `B(E)`-`B(F)`-bi-Galois object as soon as it is nonzero; this is Bichon 2003, Proposition 3.3.
Bichon proves that `B(E, F) ≠ 0` when `tr(Eᵗ E⁻¹) = tr(Fᵗ F⁻¹)` (Proposition 3.4 for `E = E_q`, and
the Remark at the end of his §3, proved at the end of his §4, in general) by the diamond lemma;
this nonvanishing is a target here. Bichon works over an algebraically closed field throughout,
while the targets of this subsection and of §2.6 are over any field `k`: the universal properties
used are formal, and `B(E, F)` embeds in `B(E, F) ⊗_k k̄`, the algebra with the same presentation
over an algebraic closure `k̄`, so nonvanishing over `k̄` gives nonvanishing over `k`. With §7.2
this gives Bichon's theorem (Bichon 2003, Theorem 1.1, stated there over an algebraically closed
field), over any field `k`: for `E ∈ GL_n(k)`, `n ≥ 2`, and `q ∈ kˣ` with
`q² + tr(Eᵗ E⁻¹) q + 1 = 0`, that is `δ_E = −[2]_q`,
`FGComoduleCat k B(E) ≌ FGComoduleCat k O(SL_q(2))` as monoidal categories. The theorem is
characteristic-free and makes no cosemisimplicity hypothesis: it holds at roots of unity. The
equivalence does not preserve dimensions when `n ≠ 2`, so `B(E_q, E)` is then a non-cleft Galois
object.

*Needs:* §§2.6, 7.1, 7.2. Bichon 2003, Definition 3.1, Propositions 3.3–3.4 and Theorem 1.1.

**Checks.**

- `n = 3`, `E = I₃`, `δ = 3`: `q² + 3q + 1 = 0`, and `B(I₃)`, whose standard comodule has dimension
  `3`, has comodule category monoidally equivalent to that of `O(SL_q(2))`, whose standard comodule
  has dimension `2`: a monoidal equivalence that is not compatible with any fiber functors.

### Dependencies

Layers 2 and 4; MotivesAndAlgebraicCycles §§6.5, 6.6, 6.8; for §7.3, §2.6 and Bichon 2003.

## Scope and ownership

This roadmap owns: coring, bialgebroid and Hopf algebroid reconstruction for fiber functors with
values in modules over a `k`-algebra, with the groupoid of tensor isomorphisms over a commutative
base and the commutativity of the coend of a symmetric fiber functor; the coend coalgebra of a fiber
functor and the identification of its lift `ω̃` with the equivalence of MotivesAndAlgebraicCycles
§5.2 (the underlying isomorphism of the presentation with that coalgebra is its §6.6), its
uniqueness, functoriality, pro-finite dual, finite case and ind-completion; the bialgebra, antipode
and bijective-antipode reconstruction for monoidal fiber functors with no symmetry hypothesis, with
the corresponding categorical equivalences; tensor endomorphisms of nonsymmetric fiber functors and
the abelianization; coquasitriangular and cotriangular structures and braided reconstruction;
cocycle twists of fiber functors and the analysis of nonsymmetric fiber functors on symmetric
categories; graded fiber functors, gradings of monoidal categories, invertible objects,
Yetter–Drinfeld modules over an arbitrary Hopf algebra and Radford's projection theorem; the
dictionary between subcategories, quotient categories, sub-bialgebras, Hopf subalgebras and quotient
Hopf algebras for arbitrary Hopf algebras over a field, finite generation and the pro-finite
structure; bi-Galois objects of pairs of fiber functors, Ulbrich's theorem and Schauenburg's
monoidal Morita theory; the coend for monoidal functors from non-abelian rigid categories, the Hopf
algebras `B(E)` and `B(E, F)` as coends of Temperley–Lieb fiber functors, the identification of the
Hopf algebra reconstructed from tilting modules for `U_q(sl₂)` with `O(SL_q(2))`, and Bichon's
monoidal equivalences. It also owns the comodule API of Layer 0 not yet in Tau Ceti, except what
TemperleyLieb §8.2 owns (below).

It does not own:

- **Coalgebra reconstruction over a field and the symmetric theory.** MotivesAndAlgebraicCycles
  §5.2 owns `coalgebra_reconstruction` over a field, the case `R = k` of §1.0 here, with which §1.1
  identifies it; its §§6.1–6.3 own neutral fiber data, the commutative
  reconstruction, finite-type and connectedness criteria and Proposition 2.21 for affine group
  schemes; §6.6 owns the coefficient module of two representations of one diagram, its formal
  presentation with commuting left and right coactions, and their identification over a field,
  which §§1.1 and 7.1 here apply to the full underlying diagram of `C`; §§6.5 and 6.8 own torsors
  of tensor isomorphisms between symmetric fiber functors. Layer 4.1 and §7.1 here prove that the
  general constructions specialize to these.
- **The affine group scheme dictionary.** ReductiveGroups, Layers 0–1 and 3, owns comodules as
  representations, closed subgroup schemes, quotients, Hopf ideals of coordinate rings and
  Takeuchi's correspondence for commutative Hopf algebras.
- **Compact quantum groups.** QuantumGroups owns C*-tensor categories, unitary fiber functors and
  the reconstruction of compact quantum groups with their star structure and completions; §4.4 here
  only identifies underlying Hopf algebras.
- **Braided graded ambients and Nichols algebras.** HopfologicalAlgebra §7.3 owns the
  bicharacter-braided category of graded vector spaces, Nichols algebras and the Radford–Majid
  bosonization in that ambient; §5.4 here owns Yetter–Drinfeld modules over an arbitrary Hopf
  algebra, the biproduct and the projection theorem, of which the diagonal case of §7.3 is an
  instance.
- **Symmetric fiber functors over a base.** The TannakianCategories roadmap owns tensor categories
  with symmetric fiber functors over commutative `k`-algebras and `k`-schemes, faithful flatness of
  their groupoids over an arbitrary field, gerbes, descent and deformations; it obtains Deligne's
  reconstruction theorem for groupoids from §§1.0 and 2.0 here.
- **Monoidal forgetful functor and monoidal corestriction.** TemperleyLieb §8.2 owns the strong
  monoidal structure on `forget₂ (FGComoduleCat R H) (ModuleCat R)` and on
  `TauCeti.FGComoduleCat.corestrict` along bialgebra maps, for every bialgebra; §0.1 here uses them.
- **Linear structure and the surjectivity criterion.** Tau Ceti proves `Linear R` on
  `FGComoduleCat R B` for every coalgebra (`Finite/Preadditive`) and `MonoidalPreadditive` and
  `MonoidalLinear R` for every bialgebra (`Finite/FiberFunctor`), and the surjectivity criterion
  for coalgebra maps, `CoalgHom.surjective_iff_forall_exists_mono_epi`
  (`Finite/Corestrict/Surjective`); §§0.1 and 6.1 here use them. §0.1 owns only the `k`-linearity
  of corestriction, §6.1 the injectivity criterion and the image factorization.
- **Temperley–Lieb categories and tilting modules.** TemperleyLieb owns `TL(k, δ)`, its
  presentation and its universal property; QuantumGroupsAtRootsOfUnity owns `Tilt_q(sl₂)` and its
  equivalence with the Karoubi envelope of `TL(k, −[2]_q)`. §§2.6 and 7.3 consume them.
- **Fusion data.** PivotalSpherical §8.1 owns `VecTwisted` (`Vec^ω_G`), and
  PresentationsOfMonoidalCategories owns presentations of semisimple monoidal categories by
  F-symbols.

Out of scope: quasi-fiber functors and quasi-Hopf algebras (EGNO, §§5.12–5.13); weak Hopf algebras
and multi-fusion reconstruction (EGNO, §7.23); fiber functors over a base ring `k` that is not a
field, and fiber functors into a general tensor category (the relative reconstruction
of MotivesAndAlgebraicCycles §6.4 covers the case it states); existence theorems for fiber
functors (Deligne's theorems, EGNO, §§9.9 and 9.11); exact sequences of tensor categories.

## Exact supplier contracts

### From Mathlib

Mathlib at the pin of this repository's Lake manifest.

- Categories: `Abelian`, `Linear`, `Functor.Linear`, `Functor.Additive`, `EssentiallySmall`,
  `PreservesFiniteLimits`, `PreservesFiniteColimits`, `CategoryTheory.Ind`,
  `CategoryTheory.Limits.coend`, `IsGrothendieckAbelian`, `ObjectProperty.IsClosedUnderSubobjects`,
  `ObjectProperty.IsClosedUnderQuotients`, `ObjectProperty.IsMonoidal`.
- Monoidal structure: `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear`,
  `Functor.Monoidal`, `Functor.Braided`, `NatTrans.IsMonoidal`, `Monoidal.induced`,
  `Monoidal.fromInducedMonoidal` (the monoidal structure of the inducing functor),
  `BraidedCategory`, `SymmetricCategory`, `ExactPairing`, `HasRightDual`, `HasLeftDual`,
  `RightRigidCategory`, `LeftRigidCategory`, `RigidCategory`,
  `BraidedCategory.rigidCategoryOfRightRigidCategory`, `CategoryTheory.HopfObj` (Hopf algebras in
  a braided category, §5.4); `FGModuleCat k` with its rigid symmetric monoidal structure;
  `ModuleCat.equivalenceSemimoduleCat`.
- Algebra: `Coalgebra`, `Bialgebra`, `HopfAlgebra` (antipode not assumed bijective),
  `HopfAlgebra.antipode`, coalgebra and bialgebra maps and equivalences (`→ₗc`, `→ₐc`, `≃ₗc`,
  `≃ₐc`), `Submodule.IsCoideal`, `Ideal.IsHopfIdeal` with `Ideal.IsTwoSided` and the quotient Hopf
  algebra, `GroupLike`, `IsGroupLikeElem`, `MonoidAlgebra` with its bialgebra structure,
  `WithConv` and the convolution uniqueness of the antipode in
  `Mathlib.RingTheory.HopfAlgebra.Convolution`, `Coalgebra.Repr` (representations of `Δ x`, used to
  write the axioms of `CoquasitriangularStructure`), `Module.Dual`, `Module.Projective` and
  `Module.FaithfullyFlat` (§§1.0, 2.0). Mathlib has no corings, coalgebroids or bialgebroids over
  a noncommutative base; §§1.0 and 2.0 build them.

### From Tau Ceti

- Comodules: `TauCeti.Comodule`, `TauCeti.ComoduleCat`, `TauCeti.FGComoduleCat` with
  `Finite/Abelian` (abelian over a field, exact forgetful functor), `Finite/Monoidal`,
  `Finite/RightRigid` (right duals for any Hopf algebra), `Finite/Symmetric`, `Finite/Rigid`
  (commutative case), `Finite/Corestrict/Basic` (`TauCeti.FGComoduleCat.corestrict`),
  `Finite/Corestrict/Surjective` (`CoalgHom.surjective_iff_forall_exists_mono_epi`, the
  surjectivity criterion of §6.1), `Finite/Preadditive` (`TauCeti.FGComoduleCat.instLinear` and
  the linearity of the forgetful functor to `ModuleCat`, for every coalgebra), `Finite/FiberFunctor`
  (`TauCeti.FGComoduleCat.instMonoidalPreadditive`, `TauCeti.FGComoduleCat.instMonoidalLinear`,
  for every bialgebra), `TauCeti.FGComoduleCat.homModule` (`Finite/Basic`, the module structure on
  Hom spaces underlying `instLinear`), `TauCeti.FGComoduleCat.incl`, `TauCeti.Comodule.coact`,
  `TauCeti.Comodule.tensor`, `TauCeti.Comodule.dual`, `Comodule/Limits`, `Comodule/Abelian`.
- Coefficients and finiteness: `TauCeti.Comodule.matrixCoefficient`,
  `TauCeti.Comodule.matrixCoefficientSubmodule` with
  `TauCeti.Comodule.matrixCoefficientSubmodule_prod`,
  `TauCeti.Comodule.matrixCoefficientSubmodule_le_of_surjective`,
  `TauCeti.Comodule.matrixCoefficientSubmodule_mul_le`,
  `TauCeti.Comodule.matrixCoefficientSet_dual`,
  `TauCeti.Comodule.trivial_rankOne_matrixCoefficientSubmodule_eq_span_singleton_one` and
  `TauCeti.Subcomodule.toSubmodule_le_matrixCoefficientSubmodule` (used in §0.3),
  `TauCeti.Comodule.matrixCoefficientSubcoalgebra`, `TauCeti.Subcoalgebra`,
  `TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`,
  `TauCeti.Subcoalgebra.iUnion_finiteDimensional_subcoalgebras_eq_univ`,
  `TauCeti.Subcomodule.exists_finite_subcomodule_mem`,
  `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`.
- Hopf algebra API: `TauCeti.HopfAlgebra.inverseAntipode`, `Subalgebra.IsHopfSubalgebra`,
  `TauCeti.HopfIdeal`, group-like maps (`Bialgebra/GroupLike/Map`), weight decomposition over
  `MonoidAlgebra` (`Comodule/MonoidAlgebra/Basic`, `Comodule/Weight/Decomposition`), and
  `CommHopfAlgCat/SemidirectProduct`.
- Tannaka for known Hopf algebras: `TauCeti.Tannaka.fgPointTensorIsoHom`,
  `TauCeti.Tannaka.reconstructedPoint`, `TauCeti.Tannaka.fgPointTensorIsoEquiv` (commutative case),
  `TauCeti.Tannaka.tensorAutFunctor`, `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`,
  `TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor`.
- Module-side model for §0.2: `TauCeti.FiniteHopfModuleCat.rigidCategory` and
  `TauCeti.FiniteHopfModuleCat.leftDual`.

### From MotivesAndAlgebraicCycles

- §5.2: `coalgebra_reconstruction` (an essentially small `K`-linear abelian category with exact
  faithful `ω : C ⥤ FGModuleCat K` is equivalent to `FGComoduleCat K B` compatibly with `ω`), and the
  finite case through the representing projective object; used in §1.1 for the comparison with the
  case `R = k` of §1.0.
- §§6.1–6.3: neutral fiber data, the coefficient Hopf algebra `B` and `G_ω`,
  `neutralTannakian_recognition`, `exists_antipode_of_rigid_finite_comodules` (commutative case),
  finite and finite-type criteria and Deligne–Milne Proposition 2.21 for affine group schemes; used
  in §§2.3, 4.1, 6.5 as the specialization targets.
- §6.6: the coefficient module of two representations `T₁, T₂` of one diagram, its formal
  presentation by the edge relation, the commuting left and right coactions, and the identification
  of the presentation with the coefficient module over a field; used in §§1.1 and 7.1 for the full
  underlying diagram of `C`.
- §§6.5, 6.8: torsors of tensor isomorphisms between symmetric fiber functors; used in §7.1.

### From ReductiveGroups

- Layers 0–1: the point-representation/comodule dictionary for affine group schemes.
- Layer 3: closed subgroup schemes, their Hopf ideals, quotients and Takeuchi's correspondence; used
  in §6.3.

### From QuantumGroups

- §0.1: rigid C*-tensor categories and unitary fiber functors.
- §§6.1–6.2: the coefficient Hopf algebra of a unitary fiber functor and its filtered-union
  description; used in §4.4.

### From HopfologicalAlgebra

- §7.3: the bicharacter-braided category of `Γ`-graded vector spaces, Hopf algebras in it, and the
  Radford–Majid bosonization; used in §§3.1 and 5.4.

### From TemperleyLieb

- §8.2: for every bialgebra `H` over a commutative ring `R`, the strong monoidal structure with
  identity structure maps on `forget₂ (FGComoduleCat R H) (ModuleCat R)`, compatible through
  `ModuleCat.equivalenceSemimoduleCat` with `Monoidal.fromInducedMonoidal` on
  `forget₂ (FGComoduleCat R H) (SemimoduleCat R)`, and its faithfulness; for a bialgebra map
  `f : H →ₐc[R] H'`, the strong monoidal structure with identity structure maps on
  `TauCeti.FGComoduleCat.corestrict f`, compatible with the forgetful functors and with composition;
  Used in §0.1 and from there in Layers 2, 5 and 6 at `R = k`.
- §2.6: the presentation theorem (the Temperley–Lieb category is generated as a monoidal category by
  the cup and the cap, subject to the snake and circle relations); §3.1a: TLCat.lift, the `R`-linear
  strong monoidal functor `TL(R, δ) ⥤ C` determined by a self-duality `ExactPairing V V` with
  circle value `δ`. Used in §§2.6 and 7.3.

### From QuantumGroupsAtRootsOfUnity

- §10.2: for every field `k` and every `q ∈ kˣ`, including `q = ±1`, the `k`-linear monoidal
  functor `TL(k, −[2]_q) ⥤ Tilt_q(sl₂)` sending the generator to `Δ(1)` (basis `v₀`, `v₁ = F v₀`),
  the cup to `1 ↦ v₀ ⊗ v₁ − q v₁ ⊗ v₀` and the cap to the functional with `v₀ ⊗ v₁ ↦ −q⁻¹`,
  `v₁ ⊗ v₀ ↦ 1`, and its extension to a monoidal equivalence
  `Karoubi (Mat_ TL(k, −[2]_q)) ≌ Tilt_q(sl₂)`. Used in §2.6.

### From PivotalSpherical and PresentationsOfMonoidalCategories

- PivotalSpherical §8.1: `VecTwisted R G ω`. PresentationsOfMonoidalCategories §3.4: its F-symbol
  presentation. Used for the non-example that `Vec^ω_G` with `ω` cohomologically nontrivial has no
  fiber functor (EGNO, Example 5.1.3), stated as a Check in §2.2's context.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, Mathematical Surveys
  and Monographs 205, American Mathematical Society (2015). §§1.8–1.10, 5.1–5.4, 5.14, 6.3, 7.12,
  8.3.
- [DM] P. Deligne, J. S. Milne, *Tannakian categories*, in *Hodge Cycles, Motives, and Shimura
  Varieties*, Lecture Notes in Mathematics 900, Springer (1982), 101–228. Proposition 1.13,
  Proposition 2.14, Theorem 2.11, Proposition 2.21.
- [Del90] P. Deligne, *Catégories tannakiennes*, in *The Grothendieck Festschrift*, Vol. II,
  Progress in Mathematics 87, Birkhäuser (1990), 111–195. 1.12 and 1.14–1.15, pp.116–117.
- [Bru] A. Bruguières, *Théorie tannakienne non commutative*, Communications in Algebra 22 (1994),
  5817–5860. Théorème 5.2 (as cited by [Hai], Theorem 2.1.2); the correspondence between
  nonsymmetric Tannakian categories and transitive quantum groupoids, and the characterization of
  transitivity over a perfect field (as summarized in Zbl 0808.18005).
- [Hai] Phùng Hồ Hải, *Tannaka–Krein duality for Hopf algebroids*, Israel Journal of Mathematics
  167 (2008), 193–225, arXiv:math/0206113. §§1.2, 1.6, 1.8, (1.28), (2.1); Lemma 2.1.1, Theorem 2.1.2; Lemmas
  2.2.1–2.2.2, Proposition 2.2.3, Theorem 2.2.4, Corollary 2.2.5, Theorem 2.2.6 (numbering of the
  arXiv version).
- [Sch00] P. Schauenburg, *Duals and doubles of quantum groupoids (`×_R`-Hopf algebras)*, in *New
  Trends in Hopf Algebra Theory*, Contemporary Mathematics 267, American Mathematical Society
  (2000), 273–299.
- [JS] A. Joyal, R. Street, *An introduction to Tannaka duality and quantum groups*, in *Category
  Theory (Como, 1990)*, Lecture Notes in Mathematics 1488, Springer (1991), 413–492. §8,
  Proposition 3; §10, Proposition 3.
- [Sch96] P. Schauenburg, *Hopf bigalois extensions*, Communications in Algebra 24 (1996),
  3797–3825. Theorem 5.5 (as restated in [Bic], §3).
- [Ulb] K.-H. Ulbrich, *Fibre functors of finite dimensional comodules*, Manuscripta Mathematica 65
  (1989), 39–46.
- [Rad] D. E. Radford, *The structure of Hopf algebras with a projection*, Journal of Algebra 92
  (1985), 322–347. Theorem 3.
- [AS] N. Andruskiewitsch, H.-J. Schneider, *Pointed Hopf algebras*, in *New Directions in Hopf
  Algebras*, MSRI Publications 43, Cambridge University Press (2002), 1–68, arXiv:math/0110136.
  §1.2 (Yetter–Drinfeld modules), §1.5 (biproducts).
- [Tak71] M. Takeuchi, *Free Hopf algebras generated by coalgebras*, Journal of the Mathematical
  Society of Japan 23 (1971), 561–582. Theorem 11.
- [Kas] C. Kassel, *Quantum Groups*, Graduate Texts in Mathematics 155, Springer (1995).
- [Maj] S. Majid, *Foundations of Quantum Group Theory*, Cambridge University Press (1995).
- [KS] A. Klimyk, K. Schmüdgen, *Quantum Groups and Their Representations*, Springer (1997).
- [DVL] M. Dubois-Violette, G. Launer, *The quantum group of a non-degenerate bilinear form*,
  Physics Letters B 245 (1990), 175–177.
- [Bic] J. Bichon, *The representation category of the quantum group of a non-degenerate bilinear
  form*, Communications in Algebra 31 (2003), 4831–4851, arXiv:math/0111114. §§1–2 (Theorem 1.1,
  Propositions 2.1–2.3, the matrix `E_q`), Definition 3.1, Propositions 3.3–3.4, the Remark ending §3.
- [BDV] J. Bichon, M. Dubois-Violette, *The quantum group of a preregular multilinear form*,
  Letters in Mathematical Physics 103 (2013), doi:10.1007/s11005-012-0603-4, arXiv:1210.5337. §§2–3,
  Theorems 1 and 5 and the remark after Theorem 5.
- [BB] F. Bien, A. Borel, *Sous-groupes épimorphiques de groupes linéaires algébriques I*, Comptes
  Rendus de l'Académie des Sciences Paris 315 (1992), 649–653.
