# Roadmap: Tannaka duality for algebraic stacks

**Summary.** Tannaka duality for a stack `X` says that maps into `X` are the same thing as tensor
functors out of its category of quasi-coherent sheaves: for every test object `T`, pulling back
along `f : T → X` defines a functor

  `Hom(T, X) → Hom_{c⊗}(QCoh(X), QCoh(T))`

from the groupoid of maps to the category of colimit-preserving symmetric monoidal functors, and
the theorems say when it is an equivalence and what its image is. This roadmap builds the
abelian and the derived forms of this statement in the generality of the literature.

The abelian headlines are as follows. For a quasi-compact quasi-separated scheme `X` and an
arbitrary scheme (indeed locally ringed space) `Y`, the functor is an equivalence from the discrete
category `Hom(Y, X)` onto all colimit-preserving symmetric monoidal functors (Brandenburg and
Chirvasitu). For a geometric stack `X` (quasi-compact with affine diagonal) and any ringed site
`S` local for the étale topology, maps `S → X` are the colimit-preserving symmetric monoidal
functors that are *tame*, that is preserve flat objects and short exact sequences with flat
cokernel (Lurie). For a quasi-compact quasi-separated algebraic stack with affine stabilizers and
the resolution property, the functor is an equivalence for every algebraic stack `T` with no
condition on the functors. For a Noetherian algebraic stack `X` with affine stabilizers and every
locally excellent algebraic stack `T`, maps `T → X` and their 2-isomorphisms are the right exact
symmetric monoidal functors `Coh(X) → Coh(T)` and their natural isomorphisms (Hall and Rydh);
affine stabilizers cannot be dropped. The derived headlines replace `QCoh` by the stable
∞-category `D(X)` of quasi-coherent complexes. For a quasi-compact quasi-separated algebraic space
`X` and any algebraic space `S`, `Hom(S, X)` is equivalent to the exact symmetric monoidal
functors `Perf(X) → Perf(S)` and to the colimit-preserving symmetric monoidal functors
`D(X) → D(S)` (Bhatt). For a quasi-compact algebraic stack with quasi-affine diagonal whose `D(X)`
is compactly generated, maps from any affine scheme are the colimit-preserving symmetric monoidal
functors preserving connective objects; for a Noetherian stack with quasi-affine diagonal, those
that also preserve almost perfect objects (Bhatt and Halpern-Leistner). Consequences proved here
include algebraization of adic points `X(A) ≃ lim X(A/Iⁿ)`, compatibility of `X(−)` with
arbitrary products of rings for qcqs spaces, and fpqc descent for quasi-separated stacks with
affine stabilizers along locally Noetherian covers of locally excellent stacks.

The roadmap stands on **SchemeAndStackFoundations** Layer 1, which supplies algebraic stacks,
their quasi-coherent sheaves with pullback, pushforward and tensor product, and quotient stacks,
and on **StackPointsAndResidualGerbes**, which supplies the automorphism group of a point and
infinitesimal neighbourhoods of closed substacks. The derived layer uses the ∞-categories of
quasi-coherent complexes of **QuasicoherentSheavesOnPrestacks** (perfect, almost perfect and
connective objects, compact generation) and the symmetric monoidal ∞-categories of
**EnhancedDerivedSheaves**. The reconstruction of a group, groupoid or gerbe from an abstract
tensor category is the business of **TannakianCategories** and
**NonsymmetricTannakaReconstruction**; this roadmap starts from a given stack and classifies maps
into it, and its classifying-stack cases are compared with theirs.

Layer 0 records the closed structure, pushforward and projection formula of the tensor category
of quasi-coherent sheaves on an algebraic stack, and the finiteness, diagonal and resolution
conditions used later. Layer 1 sets up abelian tensor categories, the comparison functor and its
formal properties (descent, affine and quasi-affine morphisms, Zariski gluing), and proves the
scheme theorem. Layer 2 is Lurie's theorem for geometric stacks and the full faithfulness results
for quasi-affine diagonals and affine stabilizers. Layer 3 is Hall and Rydh's coherent Tannaka duality and its corollaries.
Layer 4 is derived Tannaka duality and its algebraization corollaries.

## Conventions

1. Algebraic stacks are SchemeAndStackFoundations §1.19's: stacks in groupoids for the fppf
   topology on schemes (Tau Ceti's `TauCeti.AlgebraicGeometry.StackInGroupoids`) with diagonal
   representable by algebraic spaces and a smooth surjection from a scheme. Algebraic spaces and
   schemes are algebraic stacks through `TauCeti.AlgebraicGeometry.StackInGroupoids.ofSheaf` and
   `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`. No separation axiom is imposed on
   algebraic spaces or stacks. Quasi-separated means quasi-compact and quasi-separated diagonal
   (SchemeAndStackFoundations §1.20).
2. For algebraic stacks `T` and `X`, `Hom(T, X)` is the groupoid whose objects are 1-morphisms
   `T → X` (`TauCeti.AlgebraicGeometry.StackInGroupoids.Hom`) and whose morphisms are
   2-isomorphisms. For a scheme `T` it is `X(T)` by
   `TauCeti.AlgebraicGeometry.StackInGroupoids.yonedaEquiv`.
3. `QCoh(X)` is SchemeAndStackFoundations §1.22's category of quasi-coherent sheaves of an
   algebraic stack. Lurie and Hall–Rydh use quasi-coherent modules on the lisse-étale site; the
   two categories agree by the restriction equivalence of [Stacks, Lemma 103.16.3 (07B1)], and
   §0.1 records this comparison. For a scheme `X`, `QCoh(X)` is Tau Ceti's
   `TauCeti.AlgebraicGeometry.QuasicoherentSheaf X` with its symmetric monoidal structure.
4. Tensor functors are strong symmetric monoidal (Mathlib `Functor.Monoidal` with
   `Functor.Braided`); natural transformations between them are monoidal (Mathlib
   `NatTrans.IsMonoidal`). "Cocontinuous" means preserving all small colimits; for functors
   between Grothendieck abelian categories it means right exact and preserving direct sums. The
   names `Hom_{c⊗}`, `Hom_{r⊗}`, `Hom^{ft}_{c⊗}`, `Hom_{c⊗,≃}` are those of [HR, §3, Definition
   3.4, and §4].
5. In Layer 4, `D(X)` is the stable symmetric monoidal ∞-category of quasi-coherent complexes,
   `Perf(X)` its dualizable objects, `APerf(X)` its almost perfect objects and `D(X)^{cn}` its
   connective objects, all taken from QuasicoherentSheavesOnPrestacks for the classical prestack
   of `X` (its §2.5) in the classical context of test rings. Cohomological grading is used.
   `Fun^L_⊗(C, D)` is the ∞-category of colimit-preserving symmetric monoidal functors and
   `Fun^{ex}_⊗` that of exact symmetric monoidal functors between stable symmetric monoidal
   ∞-categories. The sources work with spectral stacks; every statement here is the case of a
   classical algebraic stack evaluated on ordinary rings (§4.1).
6. Every theorem names its hypotheses on `X` and on `T`; none is folded into a definition. The
   comparison functor is always `f ↦ f^*`, and "is an equivalence" refers to it.

## Layer 0: tensor and finiteness structure on stacks

### 0.1 Quasi-coherent sheaves on a stack as a Grothendieck abelian tensor category

Take `QCoh(X)`, for an algebraic stack `X`, with the tensor product of `O_X`-modules of
SchemeAndStackFoundations §1.33: a Grothendieck abelian category [Stacks, Proposition 96.15.2
(0781)], symmetric monoidal with unit `O_X`, whose tensor product is cocontinuous in each variable
and is computed on compatible families as `(F ⊗ G)_x = F_x ⊗ G_x` for `x ∈ X(T)`, and on which
`f^*` is a cocontinuous tensor functor for every morphism `f` of algebraic stacks. Prove:

- `QCoh(X)` is closed, with internal Hom the quasi-coherator of the sheaf Hom [HR, Example 3.3].
- For a morphism `f : X → Y` of algebraic stacks, `f^*` is exact when `f` is flat; it has a right
  adjoint `f_*`, by the special adjoint functor theorem, `f^*` being cocontinuous on the
  Grothendieck abelian `QCoh(Y)`, and `f_*` is SchemeAndStackFoundations §1.22's pushforward when
  `f` is quasi-compact and quasi-separated; `f_*` is lax symmetric monoidal and, for `f`
  quasi-compact and quasi-separated, preserves filtered colimits [HR, Example 3.3].
- The projection formula `f_*(F ⊗ f^*G) ≅ f_*F ⊗ G` holds for `f` affine and every `G`, and for
  `f` a quasi-compact open immersion when `G` is flat, that is, its pullback along a smooth
  surjection from a scheme is flat (for instance `G` finite locally free).
- Restriction along the lisse-étale site is an equivalence of tensor categories between
  `QCoh(X)` and the quasi-coherent modules on the lisse-étale ringed site [Stacks, Lemma 103.16.3
  (07B1)].
- Commutative monoids in `QCoh(X)` (Mathlib `CommMon`) are quasi-coherent `O_X`-algebras, and
  relative spectrum identifies affine morphisms `X' → X` with `CommMon (QCoh X)ᵒᵖ`.

*Needs:* SchemeAndStackFoundations §§1.18–1.22, 1.33; Mathlib `MonoidalCategory`, `SymmetricCategory`,
`MonoidalClosed`, `IsGrothendieckAbelian`, `isLeftAdjoint_of_preservesColimits_of_isSeparating`,
`CommMon`; Tau Ceti
`TauCeti.AlgebraicGeometry.QuasicoherentSheaf`,
`TauCeti.AlgebraicGeometry.QuasicoherentSheaf.pullback`.

**Checks.**

- For a scheme, the tensor structure is Tau Ceti's on `QuasicoherentSheaf X`.
- For an affine group scheme `G` flat and of finite presentation over a ring `R`, `QCoh(BG)` is the
  category of `O(G)`-comodules with the tensor product over `R` and diagonal coaction; the regular
  comodule `O(G)` is `p_*O` for `p : Spec R → BG`, and it is a commutative monoid.
- For `j : 𝔸²_k ∖ {0} → 𝔸²_k`, `j_*O = O`, and the projection formula for `j` gives
  `j_*(j^*G) ≅ G` for every vector bundle `G` (Hartogs).
- Flatness of `G` is needed for open immersions: for the same `j`, `F = O` on `𝔸²_k ∖ {0}` and
  `G = k(0) = O/(x, y)`, `j^*G = 0`, so `j_*(F ⊗ j^*G) = 0`, while `j_*F ⊗ G = O ⊗ k(0) = k(0)`.

### 0.2 Finite type, coherent sheaves and vector bundles

A quasi-coherent sheaf on an algebraic stack is of finite type (finitely presented, finite locally
free) when its pullback along a smooth surjection from a scheme is. Prove:

- A quasi-coherent sheaf is dualizable in `QCoh(X)` iff it is finite locally free; every tensor
  functor carries finite locally free sheaves to finite locally free sheaves [HR, proof of
  Theorem 4.10, citing Brandenburg's thesis, Proposition 4.7.5].
- For `X` locally Noetherian, coherent sheaves [Stacks, Definition 103.17.2 (0GR6)] form an abelian
  Serre subcategory `Coh(X)` of `QCoh(X)` closed under tensor products and pullback along
  morphisms of locally Noetherian stacks [Stacks, Lemmas 103.17.4 (0GR8), 103.17.5 (0GR9), 103.17.7
  (0GRB)].
- For `X` Noetherian, every quasi-coherent sheaf is the filtered colimit of its coherent subsheaves
  [Stacks, Lemma 103.18.1 (0GRF)].
- For `X` and `T` locally Noetherian, restriction is an equivalence
  `Hom^{ft}_{c⊗}(QCoh(X), QCoh(T)) ≃ Hom_{r⊗}(Coh(X), Coh(T))`, and likewise for the groupoids of
  natural isomorphisms [HR, §4, paragraph after the opening display].

*Needs:* §0.1; SchemeAndStackFoundations §§1.20, 1.22; Mathlib `ExactPairing`, `HasRightDual`,
`IsNoetherianRing`; Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentSheaf.isFiniteLocallyFree`.

**Checks.**

- On `Spec k[ε]`, the module `k` is coherent and not dualizable: a dualizable module over a local
  ring is free.
- On `BG` for `G` finite over a field, `Coh(BG)` is the category of finite-dimensional
  representations, and every object is dualizable.

### 0.3 Diagonal and stabilizer conditions

For an algebraic stack `X` define: `X` has *affine* (resp. *quasi-affine*) diagonal when the
diagonal `X → X × X` is affine (resp. quasi-affine) as a representable morphism (SchemeAndStackFoundations
§1.19, `RepresentableProperty`); `X` is *geometric* when it is quasi-compact with affine diagonal
[Lurie, Definition 3.1]; `X` has *affine stabilizers* when the automorphism group algebraic space
`G_x` (StackPointsAndResidualGerbes §1.3) is an affine scheme for every field-valued point `x`;
`X` is *affine-pointed* when every morphism `Spec k → X` from the spectrum of a field is affine
[HR, Definition 4.5]; `X` is *locally excellent* when it has a smooth surjection from an excellent
scheme [HR, Theorem 1.1 and Remark 7.2]. Prove:

- quasi-affine diagonal implies affine-pointed [HR, Lemma 4.6(i)], and affine-pointed implies
  affine stabilizers [HR, remark after Definition 4.5];
- for `X` with affine stabilizers and quasi-compact diagonal, every morphism from the spectrum of
  a field to `X` is quasi-affine [HR, proof of Corollary 4.9];
- a quasi-separated algebraic space has quasi-affine diagonal: its diagonal is a quasi-compact
  separated monomorphism locally of finite type, hence quasi-finite and separated, hence
  quasi-affine by Zariski's main theorem;
- quasi-compact separated algebraic spaces and the classifying stack of a smooth affine group
  scheme over an affine scheme are geometric [Lurie, Examples 3.5 and 3.6].

*Needs:* SchemeAndStackFoundations §§0.2a, 1.9, 1.19–1.21, 0.21; StackPointsAndResidualGerbes §1.3.

**Checks.**

- The affine plane with doubled origin has quasi-affine diagonal that is not affine: the
  intersection of the two charts is `𝔸² ∖ {0}`, which is quasi-affine and not affine. It is not
  geometric.
- For an elliptic curve `E` over a field, `BE` has the non-affine stabilizer `E`.
- `B𝔾_m` over `ℤ` is geometric; `Bμ_p` over `𝔽_p` is geometric and not Deligne–Mumford.

### 0.4 The resolution property and the Totaro–Gross theorem

An algebraic stack `X` has the *resolution property* when every quasi-coherent sheaf is a quotient
of a direct sum of finite locally free sheaves [HR, §1, "On the proof of Tannaka duality"; Gross,
Definition 4.1]. Prove the Totaro–Gross theorem [Gross, Theorem A]: for a quasi-compact
quasi-separated algebraic stack `X`, the following are equivalent: (i) `X` has affine stabilizers
at closed points and the resolution property; (ii) `X ≃ [U/GL_n]` for a quasi-affine scheme `U`
with a `GL_n`-action, equivalently there is a quasi-affine morphism `X → BGL_{n,ℤ}`. Such `X` has
affine diagonal. The statement rests on that source and is not derived here.

Prove also the stratification theorem [HR, Proposition 8.2]: an algebraic stack is quasi-compact
and quasi-separated with affine stabilizers iff it has a finitely presented filtration
`∅ = X_0 ⊂ X_1 ⊂ … ⊂ X_r` by closed substacks with `|X_r| = |X|` whose strata `X_k ∖ X_{k−1}` are
quasi-compact with affine diagonal and the resolution property [HR, Definition 8.1]. The source
proves (i) ⇒ (ii) by citing Hall–Rydh, *Algebraic groups and compact generation of their derived
categories of representations*, Proposition 2.6(i); this statement also rests on its source.

*Needs:* §§0.2–0.3; SchemeAndStackFoundations §§0.2a, 1.21; StackPointsAndResidualGerbes §0.4.

**Checks.**

- Affine schemes, and `[U/GL_n]` with `U` quasi-affine, have the resolution property.
- The affine plane with doubled origin does not have the resolution property: its diagonal is not
  affine.
- For a flat affine group scheme `G` of finite presentation over a Dedekind domain, `BG` has the
  resolution property: TannakianCategories §1.1 shows that every finitely generated comodule is a
  quotient of a finite projective one, and every comodule is the union of its finitely generated
  subcomodules.
- On a quasi-compact quasi-separated scheme the resolution property is that of
  SchemeAndStackFoundations §5.7, every finitely presented module being a quotient of a finite
  locally free one: every quasi-coherent sheaf is the filtered colimit of finitely presented ones,
  hence a quotient of their direct sum, and a finitely presented sheaf that is a quotient of a
  direct sum is already a quotient of a finite subsum, being of finite type on a quasi-compact
  scheme. Asking every quasi-coherent sheaf to be a quotient of a single finite locally free sheaf
  would fail already on `Spec ℤ` for `⊕_ℕ ℤ`.

### Dependencies

SchemeAndStackFoundations Layer 1; StackPointsAndResidualGerbes §§0.4, 1.3; Mathlib's monoidal and
abelian category theory; Tau Ceti's quasi-coherent sheaves on schemes.

## Layer 1: tensor functors and the comparison functor

### 1.1 Abelian tensor categories, flatness and tameness

Following [HR, §3] and [Lurie, §5], an *abelian tensor category* is a symmetric monoidal abelian
category whose tensor product is right exact in each variable; a *Grothendieck abelian tensor
category* is one whose underlying category is Grothendieck abelian and whose tensor product is
cocontinuous in each variable (`Mathlib` `IsGrothendieckAbelian`, `MonoidalPreadditive`,
`SymmetricCategory`). An object `M` is *flat* when `M ⊗ −` is exact. The category is *tame* when
`0 → M' ⊗ N → M ⊗ N → M'' ⊗ N → 0` is exact for every short exact sequence with flat `M''` and every
`N`. A tensor functor `F` between abelian tensor categories is *tame* when it carries flat objects
to flat objects and short exact sequences with flat cokernel to short exact sequences [Lurie,
Definition 5.9]. A commutative algebra `A` is *faithfully flat* when it is flat and `A ⊗ M = 0`
implies `M = 0`; in a tame category this holds iff `1 → A` is a monomorphism with flat cokernel
[Lurie, Lemma 5.5, Definition 5.6]. Prove these equivalences, that flatness is closed under
extensions in a tame category [Lurie, Lemma 5.4], that tame tensor functors preserve faithfully
flat algebras [Lurie, Remark 5.10], that `Mod_{O_S}` of a ringed site is tame [Lurie, Example 5.7],
and that a cocontinuous tensor functor between Grothendieck abelian tensor categories has a lax
symmetric monoidal right adjoint [HR, §3].

For a commutative algebra `A` of a Grothendieck abelian tensor category `C`, prove the universal
property of `Mod_C(A)` [HR, Proposition 3.5]: cocontinuous tensor functors `Mod_C(A) → D` are pairs
of a cocontinuous tensor functor `F : C → D` and an algebra map `F(A) → 1_D`.

*Needs:* §0.1; Mathlib `Abelian`, `IsGrothendieckAbelian`, `MonoidalCategory`, `SymmetricCategory`,
`Functor.Braided`, `NatTrans.IsMonoidal`, `CommMon`, `PreservesColimitsOfSize`; EnhancedDerivedSheaves
§0.3.

**Checks.**

- In `Mod_R`, flat objects are flat modules and every cocontinuous tensor functor `Mod_R → Mod_S`
  is `S ⊗_R −` for a unique ring map `R → S` [BC, Proposition 2.2.3].
- In `Mod_ℤ` the algebra `ℚ` is flat and not faithfully flat, since `ℚ ⊗ ℤ/p = 0`;
  correspondingly the cokernel `ℚ/ℤ` of the unit `ℤ → ℚ` is not flat.

### 1.2 The comparison functor and tensorial stacks

For algebraic stacks `T` and `X`, define the comparison functor
`ω_X(T) : Hom(T, X) → Hom_{c⊗}(QCoh(X), QCoh(T))`, `f ↦ f^*`, and its factorizations through the
full subcategory `Hom^{ft}_{c⊗}` of functors preserving sheaves of finite type and through the
subcategories of natural isomorphisms [HR, §4]. Call `X` *tensorial* when `ω_X(T)` is an
equivalence for every algebraic stack `T`, equivalently for every affine scheme `T` [HR,
Definition 4.1]. Prove the descent lemma [HR, Lemma 4.2]: `Hom_{c⊗}(QCoh(X), QCoh(−))` is an fpqc
stack in categories, `Hom(−, X)` is an fppf stack, and faithfulness, full faithfulness or
being an equivalence of each variant of `ω_X(T)` for all affine `T` with one of the properties
"all", "locally Noetherian", "locally excellent" implies it for all algebraic stacks `T` with that
property.

*Needs:* §§0.1–0.3, 1.1; SchemeAndStackFoundations §§1.1, 1.18; Mathlib `Pseudofunctor`, `IsStack`.

**Checks.**

- For `X = Spec ℤ`, `Hom_{c⊗}(Mod_ℤ, QCoh(T))` has exactly one object up to unique isomorphism,
  the functor `M ↦ M ⊗ O_T`, matching the single map `T → Spec ℤ`.
- The tensor structure is essential: for an abelian variety `A` of dimension `g ≥ 1` over a field, the
  Fourier–Mukai transform `D(A) → D(Â)` is a cocontinuous exact equivalence that carries `O_A` to a
  shifted skyscraper `k(0)[−g]`, so it is not symmetric monoidal and is induced by no morphism.

### 1.3 Affine and quasi-affine morphisms

Prove: for an affine morphism `p : Y' → Y` and a cocontinuous tensor functor
`g^* : QCoh(Y) → QCoh(X)`, the relative spectrum `X'` of `g^*p_*O_{Y'}` gives a 2-cocartesian square
of Grothendieck abelian tensor categories with `g^*p_* ≅ p'_*g'^*` [HR, Corollary 3.6]; affine
schemes are tensorial [BC, Corollary 2.2.4]; for a quasi-affine morphism `X' → X`, faithfulness,
full faithfulness or equivalence of `ω_X(T)` implies the same for `ω_{X'}(T)` [HR, Lemma 4.3]; and
quasi-affine schemes are tensorial [HR, Lemma 4.4].

*Needs:* §§1.1–1.2; SchemeAndStackFoundations §§0.2, 0.2a.

**Checks.**

- For `X = 𝔸²_k ∖ {0}` and `T = Spec R`, a cocontinuous tensor functor `QCoh(X) → Mod_R` is a ring
  map `k → R` together with a pair `x, y ∈ R` generating the unit ideal, that is, a morphism
  `Spec R → X` over `ℤ`, by the quasi-affine embedding into `𝔸²_k`. For `k = ℚ` and `R = ℤ` there
  is none, although `(1, 0)` generates the unit ideal of `ℤ`.

### 1.4 Tensor localization, Zariski gluing and the scheme theorem

Prove tensor localization [HR, Theorem 5.1]: for `X` quasi-compact and quasi-separated, a finitely
presented closed immersion `i : Z → X` with ideal `I` and open complement `j : U → X`, and a
cocontinuous tensor functor `f^* : QCoh(X) → QCoh(T)`, let `Z_T` be cut out by the image of
`f^*I → O_T` with complement `U_T`; then `j_T^* f^*` factors essentially uniquely as `f_U^* j^*` with
`f_U^*` cocontinuous, the functors `(i_T^{[n]})^* f^* (i^{[n]})_*` are cocontinuous tensor functors on
the infinitesimal neighbourhoods, and finite type is preserved when `f^*` preserves it. Prove
Zariski gluing [HR, Theorem 5.10]: a quasi-compact quasi-separated algebraic stack covered by
finitely many tensorial quasi-compact opens is tensorial.

Deduce the scheme theorem [BC, Theorem 3.4.3; HR, Corollary 5.11]: for a quasi-compact
quasi-separated scheme `X` and any scheme `Y`, `f ↦ f^*` is an equivalence from the discrete
category `Hom(Y, X)` to the category of cocontinuous tensor functors `QCoh(X) → QCoh(Y)` and
monoidal natural transformations. Full faithfulness holds for `X` quasi-separated [BC, Proposition
3.1.1]. These are `exists_monoidalIso_pullback`, `eq_of_isMonoidal` and `eq_id_of_isMonoidal` in
`Suggested.lean`. Prove the two extensions of the source: `Y` may be any locally ringed space, with
`QCoh(Y)` replaced by all `O_Y`-modules [BC, Remark 3.4.4]; and right exact tensor functors between
the categories of finitely presented quasi-coherent sheaves correspond to morphisms [BC, Corollary
3.4.5].

*Needs:* §§1.2–1.3; SchemeAndStackFoundations §§0.2a, 1.22; StackPointsAndResidualGerbes §0.4;
Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentSheaf.pullback`.

**Checks.**

- For `Y = Spec k` and `X = ℙ¹_k`, the `k`-linear cocontinuous tensor functors `QCoh(ℙ¹) → Mod_k`
  correspond to `ℙ¹(k)`: the functor sends `O(−1) → O²` to a line in `k²`. Without `k`-linearity a
  functor also carries the ring endomorphism of `k` by which it acts on `Γ(ℙ¹, O) = k`, since the
  theorem counts morphisms `Spec k → ℙ¹_k` over `ℤ`: for `k = 𝔽_4` there are `2 · 5 = 10` functors
  up to isomorphism, not `5`.
- For the affine line `X` with doubled origin (quasi-compact and quasi-separated, not separated)
  the two chart inclusions `i_1, i_2 : 𝔸¹ → X` have pullbacks that are not monoidally isomorphic.
  The ideal `I` of the first origin pulls back to `(t) ⊂ O` along `i_1` and to `O` along `i_2`. A
  monoidal isomorphism is the identity on `O`, and its naturality square for `I → O` would identify
  the cokernels `k` and `0`.

### Dependencies

Layer 0; SchemeAndStackFoundations §§0.2, 0.2a, 1.1, 1.18, 1.22; StackPointsAndResidualGerbes §0.4.

## Layer 2: Lurie's theorem and full faithfulness

### 2.1 Maps from ringed sites to stacks

Let `(C, J, O)` be a small site with a sheaf of commutative rings. For an algebraic stack `X`, let
`Hom₀(C, X)` be the prestack `U ↦ X(Spec O(U))` on `C`, and let `Hom(C, X)` be its global sections
after stackification for `J` (SchemeAndStackFoundations §1.18, `Stack.stackification`) [Lurie, §4].
The ringed site is *local for the étale topology* when for every `U ∈ C` and every finite family
of étale maps `O(U) → R_i` with `O(U) → ∏ R_i` faithfully flat there is a `J`-covering family
`{V_α → U}` each member of which admits, for some `i`, a factorization `O(U) → R_i → O(V_α)`
[Lurie, Definition 4.2]; an index `i` need not be reached by any member. Prove: the
étale site of a Deligne–Mumford stack is local for the étale topology, and for it `Hom(C, X)` is
the usual groupoid of maps [Lurie, Example 4.1, Remark 4.4]; for such a ringed site, `Hom(C, X)`
is computed from any smooth atlas of `X` [Lurie, §4, paragraph after Remark 4.5]. Pullback defines
a cocontinuous tame tensor functor `f^* : QCoh(X) → Mod_O` for every `f ∈ Hom(C, X)` [Lurie, §5,
paragraph before Theorem 5.11].

*Needs:* §§0.1, 1.1; SchemeAndStackFoundations §§1.18–1.20; Mathlib `GrothendieckTopology`,
`Sheaf`, `CommRingCat`, `RingHom.Etale`, `Module.FaithfullyFlat`; Tau Ceti
`TauCeti.AlgebraicGeometry.StackInGroupoids`.

**Checks.**

- On the one-object site with a strictly henselian local ring `R` and the trivial topology, the
  site is local for the étale topology and `Hom(C, X) = X(Spec R)`: in such a family some `R_i`
  has an `R`-algebra map to `R`. The family `R → R × 0` shows that a member over every `i` cannot
  be asked for, as no member receives a map from the zero ring.
- On the one-object site with `R = ℤ` and the trivial topology, whose only covering is the
  identity, the condition fails for the Zariski cover `ℤ → ℤ[1/2] × ℤ[1/3]`: it would need a ring
  map from `ℤ[1/2]` or from `ℤ[1/3]` to `ℤ`, and there is none.

### 2.2 Local and global flatness on geometric stacks

Prove: on an algebraic stack, a locally flat quasi-coherent sheaf (flat pullback along every
`Spec A → X`) is flat in `QCoh(X)`; on a geometric stack the converse holds, so `QCoh(X)` is a
tame complete abelian tensor category [Lurie, Example 5.8].

*Needs:* §§0.1, 0.3, 1.1.

**Checks.**

- On `BG` for `G` flat affine and of finite presentation over a ring `R`, a comodule is flat in
  `QCoh(BG)` iff its underlying `R`-module is flat.

### 2.3 Lurie's Tannaka duality for geometric stacks

Prove [Lurie, Theorem 5.11]: for a ringed site local for the étale topology and a geometric stack
`X`, `f ↦ f^*` is an equivalence from `Hom(C, X)` to the groupoid of cocontinuous tame tensor
functors `QCoh(X) → Mod_O` and monoidal natural isomorphisms. Deduce [Lurie, Remark 5.12]: for an
algebraic stack `S` and a geometric stack `X`, `Hom(S, X)` is equivalent to the groupoid of
cocontinuous tame tensor functors `QCoh(X) → QCoh(S)` carrying flat objects to locally flat ones,
and `X ↦ QCoh(X)` is a fully faithful embedding of the 2-category of geometric stacks into tame
complete abelian tensor categories and tame functors.

*Proof route* ([Lurie, §§6–9]): faithfulness and fullness by descent along a smooth affine atlas
`p : Spec A → X`; essential surjectivity by applying a tame functor to the faithfully flat algebra
`p_*O_{Spec A}` to obtain a cover of `C` on which the functor becomes affine.

*Needs:* §§2.1–2.2, 1.3; SchemeAndStackFoundations §1.20.

**Checks.**

- For `X = BGL_{n,ℤ}` and `C` the small étale site of a scheme `Y`, the theorem identifies rank-`n` vector bundles on `Y` with tame
  cocontinuous tensor functors `QCoh(BGL_n) → QCoh(Y)`, the standard representation going to the
  bundle.

### 2.4 Full faithfulness for quasi-affine diagonals and affine stabilizers, and its limits

Prove [HR, Proposition 4.8]: if `X` has quasi-affine diagonal, `ω_X(T)` is fully faithful for every
algebraic stack `T`; for a quasi-affine scheme `T` and quasi-affine morphisms `f_1, f_2 : T → X`,
2-morphisms are determined by their effect on pullbacks, and a monoidal natural transformation
`f_1^* ⇒ f_2^*` is realizable when it is an isomorphism or `X` is affine-pointed. Prove [HR,
Corollary 4.9]: for `X` with affine stabilizers and quasi-compact diagonal, a monoidal natural
isomorphism `f_1^* ≅ f_2^*` forces `|f_1| = |f_2|` on underlying topological spaces.

Prove that affine stabilizers are necessary [HR, Theorem 10.1]: for `X` quasi-separated and a point
`x : Spec k → X` over an algebraically closed field with non-affine stabilizer, `Aut(x) → Aut_⊗(x^*)`
is not injective, so `X` is not tensorial; and that for `X` quasi-compact and quasi-separated with
affine stabilizers and a non-affine morphism `x : Spec k → X` from the spectrum of a field, there
is a field extension `K/k` such that `ω_X(Spec K)` is not full [HR, Theorem 10.2].

*Needs:* §§0.3, 1.2–1.4; StackPointsAndResidualGerbes §1.3.

**Checks.**

- For an elliptic curve `E` over an algebraically closed field `k` and `p : Spec k → BE`, `p^*` is
  an equivalence of abelian tensor categories while `Aut(p) = E(k)` is nontrivial [HR, proof of
  Theorem 10.1].

### Dependencies

Layers 0–1; SchemeAndStackFoundations §§1.18–1.20; StackPointsAndResidualGerbes §1.3.

## Layer 3: coherent Tannaka duality

### 3.1 Stacks with the resolution property are tensorial

Prove [HR, Theorem 4.10]: a quasi-compact quasi-separated algebraic stack with affine stabilizers
and the resolution property is tensorial. Route: by §0.4 there is a quasi-affine morphism
`X → BGL_{N,ℤ}`, so by §1.3 it suffices to treat `BGL_{N,ℤ}`, which has affine diagonal (full
faithfulness from §2.4); a cocontinuous tensor functor applied to the exact sequence
`0 → O → p_*O → Q → 0` of the universal torsor `p : Spec ℤ → BGL_N` produces the required torsor.
Record the comparison with Schäppi's theorem that every cocontinuous tensor functor out of the
category of quasi-coherent sheaves of an Adams stack is tame [Schäppi, Theorem 1.3.2].

*Needs:* §§0.4, 1.3, 2.4.

**Checks.**

- For `X = BGL_{n,ℤ}` and `T = Spec R`, the theorem identifies `GL_n`-torsors over `R` with
  cocontinuous tensor functors `QCoh(BGL_n) → Mod_R`; restricted to finite projective comodules this
  is the `GL_n` case of the torsor dictionary of TannakianCategories §1.3, both sending a torsor to
  its associated rank-`n` projective module.
- The constant group `ℤ/p` over `𝔽_p` is not linearly reductive and `B(ℤ/p)` still satisfies the
  hypotheses, every representation being the union of its finite-dimensional subrepresentations: no
  reductivity is needed.

### 3.2 Infinitesimal thickenings: the Main Lemma

Prove [HR, Lemma 6.1]: if `i : X_0 → X` is a closed immersion with nilpotent quasi-coherent ideal
and `X_0` is quasi-compact and quasi-separated with affine stabilizers and the resolution property,
then `X` is tensorial, together with the lemma on 2-cocartesian squares along nilpotent closed
immersions it rests on [HR, Lemma 6.2].

*Needs:* §§3.1, 1.3; StackPointsAndResidualGerbes §0.4.

### 3.3 Flat Mayer–Vietoris squares and formal gluing

A *flat Mayer–Vietoris square* is a 2-cartesian square with `j : U → X` an open immersion and
`f : X' → X` flat such that `f` is an isomorphism over every `W → X` with image disjoint from `U`
[HR-MV, Definitions 1.1 and 1.2]. Prove, for `j` quasi-compact [HR-MV, Theorem B]: pullback
induces equivalences
`QCoh(X) ≃ QCoh(X') ×_{QCoh(U')} QCoh(U)` and on affine and quasi-affine morphisms;
`Hom(X, W) → Hom(X', W) ×_{Hom(U', W)} Hom(U, W)` is fully faithful for every algebraic stack `W`
and an equivalence if `W` has quasi-affine diagonal. Prove that the square is a pushout of
algebraic stacks when `X` is locally the spectrum of a G-ring [HR-MV, Theorem A], and deduce the
formal gluing theorem for tensor functors [HR, Theorem 7.1] and its corollary for
`T = Spec A ⊃ V(I)` [HR, Corollary 7.3]. These statements rest on the cited sources.

*Needs:* §§0.1, 1.2; SchemeAndStackFoundations §§0.12, 0.15, 1.1a, 1.22.

**Checks.**

- For `A` Noetherian, `Â` its `I`-adic
  completion and `X = Spec A`, the square with `X' = Spec Â` and `U = X ∖ V(I)` is a flat
  Mayer–Vietoris square, and `QCoh(Spec A) ≃ QCoh(Spec Â) ×_{QCoh(U')} QCoh(U)` is the
  Beauville–Laszlo-type gluing of modules.

### 3.4 Hall–Rydh's theorem

Prove [HR, Theorem 8.4]: for algebraic stacks `T` and `X` with `X` quasi-compact and quasi-separated,
(i) if `X` has quasi-affine diagonal, `ω_X(T)` is fully faithful, and `ω^{ft}_X(T)` is essentially
surjective when `T` is locally Noetherian; (ii) if `X` has affine stabilizers, `ω_X(T)` is faithful
when `T` is locally Noetherian or has no embedded components, its variant with natural
isomorphisms is full when `T` is locally Noetherian, `ω_X(T)` is full when moreover `X` is
affine-pointed, and `ω^{ft}_X(T)` is essentially surjective when `T` is locally excellent, or `T`
is locally Noetherian and `X` is Deligne–Mumford. Deduce the headline [HR, Theorem 1.1]: for `X`
Noetherian with affine stabilizers and `T` locally excellent,
`Hom(T, X) → Hom_{r⊗,≃}(Coh(X), Coh(T))` is an equivalence.

*Proof route.* Induct on the number of strata of a filtration of §0.4, using §1.4 to restrict to
opens and infinitesimal neighbourhoods, §3.2 on the neighbourhoods of the strata and §3.3 to glue.

*Needs:* §§0.2, 0.4, 1.4, 2.4, 3.2–3.3.

**Checks.**

- For `X` a Noetherian scheme, the theorem is the coherent form of §1.4.
- The hypothesis on stabilizers is sharp by §2.4: `BE` for an elliptic curve `E` is Noetherian
  with non-affine stabilizer and is not tensorial.

### 3.5 Corollaries: fpqc descent and completions

Prove [HR, Corollary 1.4]: a quasi-separated algebraic stack with affine stabilizers satisfies
effective descent along every fpqc covering `T' → T` with `T` locally excellent and `T'` locally
Noetherian. Prove [HR, Corollary 1.5]: for `A` Noetherian and `I`-adically complete and `X`
Noetherian, `X(A) → lim X(A/Iⁿ)` is an equivalence of groupoids when `X` has affine stabilizers and
`A` is a G-ring, or `X` has quasi-affine diagonal, or `X` has quasi-finite diagonal. Prove the
general principle [HR, §1, "On the applications"]: for `T` Noetherian and locally excellent with a
closed substack `Z` such that `Coh(T) → lim Coh(Z^{[n]})` is an equivalence,
`Hom(T, X) → lim Hom(Z^{[n]}, X)` is an equivalence for every Noetherian `X` with affine stabilizers.

*Needs:* §3.4; SchemeAndStackFoundations §§1.1, 4.8, 4.10.

**Checks.**

- For `X = 𝔾_m`, `A = ℤ_p`, `I = (p)`: `ℤ_p^× = lim (ℤ/pⁿ)^×`.
- For `T` proper over `Spec A` with `A` a complete local Noetherian ring, which is excellent, so
  that `T` is locally excellent, Grothendieck's existence theorem
  (SchemeAndStackFoundations §4.10) supplies the coherent equivalence, and the corollary gives
  algebraization of compatible maps into `X`.

### Dependencies

Layers 0–2; SchemeAndStackFoundations §§0.12, 0.15, 1.1, 1.1a, 1.22, 4.8, 4.10;
StackPointsAndResidualGerbes §0.4.

## Layer 4: derived Tannaka duality

### 4.1 Quasi-coherent complexes on classical stacks

For an algebraic stack `X` take `D(X)` to be QuasicoherentSheavesOnPrestacks' `QCoh` of the
classical prestack `X^♮` (its §2.5), with pullback `f^*`, its perfect objects (its §6.3), almost
perfect objects (its §6.4) and connective objects for the t-structure (its §6.2). Prove the
comparison with the spectral conventions of [BHL, §1, "Notation and conventions"] and [Bhatt, §1,
"Notation"]: the left Kan extension of `X^♮` along the fully faithful inclusion of ordinary rings
into connective algebras restricts back to `X^♮`, étale maps out of an ordinary ring have ordinary
targets, so étale sheafification commutes with this restriction, and `QCoh` is unchanged by the
change of test rings (QuasicoherentSheavesOnPrestacks §2.4). Prove that the homotopy category of
`D(X)` for a quasi-compact quasi-separated algebraic space is AlgebraicModuliForArithmeticGeometry
§7.7's `spaceDQCoh X`, with perfect objects matching `spacePerfect X`, and deduce from [Stacks,
Theorem 75.15.4 (09IY), Proposition 75.16.1 (09M8)] that `D(X)` is compactly generated with compact
objects the perfect complexes. Prove that `D(X)` is presentable for every quasi-compact
quasi-separated algebraic stack `X`: the fpqc hypersheafification of `X^♮` is the colimit, in
hypercomplete fpqc sheaves, of the Čech nerve of a smooth surjection `Spec A → X`, as every point of
`X` lifts along it after an étale cover, and the terms of that nerve are the classical prestacks of
quasi-compact quasi-separated algebraic spaces; these have quasi-affine diagonal (§0.3) and an étale surjection from an affine
scheme [Stacks, Lemma 66.6.3 (03H6)], so QuasicoherentSheavesOnPrestacks §6.2(b) applies to them,
and `X^♮` satisfies the hypothesis of QuasicoherentSheavesOnPrestacks §3.4(b).

*Needs:* §0.3; QuasicoherentSheavesOnPrestacks §§2.4–2.5, 3.4, 5.3, 6.2–6.4;
AlgebraicModuliForArithmeticGeometry §7.7; EnhancedDerivedSheaves §§E5:abstract.1–E5:abstract.2,
E5:presentability.1–E5:presentability.2.

**Checks.**

- For `X = Spec A`, `D(X)` is `D(A)` and `Perf(X)` the perfect complexes of `A`-modules.
- For `X = BΓ` over a field `k` of characteristic dividing `|Γ|`, `O_X` is perfect (dualizable)
  and not compact (QuasicoherentSheavesOnPrestacks §8.5): perfect and compact differ on stacks.

### 4.2 Quasi-affine morphisms and compact localizations

For a quasi-affine morphism `f : U → X` of algebraic stacks with `X` quasi-compact and
quasi-separated, write `O_U = f_*O_U`, where `f_*` is the right adjoint of `f^*`: `f^*` preserves
small colimits (QuasicoherentSheavesOnPrestacks §2.3) and `D(U)` and `D(X)` are presentable (§4.1),
so `f_*` exists by the adjoint functor theorem (EnhancedDerivedSheaves §E3.2), and it is lax
symmetric monoidal (EnhancedDerivedSheaves §E5:abstract.3), so `O_U` is a commutative algebra in
`D(X)`. For `f` flat, `f_*` is the pushforward of QuasicoherentSheavesOnPrestacks §5.4(b).

Prove [BHL, Theorem 2.3, Theorem 1.10]: for a quasi-compact and quasi-separated algebraic stack
`X`, `U ↦ O_U` is a fully faithful functor from the opposite of the category of quasi-affine
`X`-stacks to commutative algebras in `D(X)`, and it identifies quasi-compact open substacks with
the commutative algebras `A` such that `O_X → A` is a localization (`A ⊗ A ≃ A`) and `A` is
compact as a commutative algebra and bounded above. Prove that the comparison map
`O_U ⊗ O_V → O_{U ×_X V}` is an equivalence when `U` and `V` are Tor-independent over `X`, that
is, `Tor_i^A(B, C) = 0` for all `i > 0` whenever `Spec A → X` is smooth and `Spec B` and `Spec C`
are affine opens of `U ×_X Spec A` and `V ×_X Spec A`; in particular when `U` or `V` is flat over
`X`. The sources work with derived fibre products, for which the map is always an equivalence
[BHL, Lemma 2.4]; Tor-independence makes the classical fibre product the derived one.

*Needs:* §4.1; QuasicoherentSheavesOnPrestacks §§2.3, 5.4; EnhancedDerivedSheaves §§E3.2,
E5:abstract.2 and E5:abstract.3.

**Checks.**

- For `j : 𝔸² ∖ {0} → 𝔸²`, `j_*O` has infinite-dimensional `H¹` and is nevertheless a compact
  commutative algebra [BHL, §1, paragraph after Theorem 1.10].
- The classical fibre product is not carried to the tensor product without Tor-independence: for
  `X = Spec ℤ` and `U = V = Spec 𝔽_p`, `U ×_X V = Spec 𝔽_p` and `O_{U ×_X V} = 𝔽_p` lies in degree
  0, while `O_U ⊗ O_V = 𝔽_p ⊗ᴸ_ℤ 𝔽_p` has `H^{−1} = Tor_1^ℤ(𝔽_p, 𝔽_p) = 𝔽_p`.

### 4.3 Geometric stacks: Lurie's derived theorem

Call an object of `D(X)` *flat* when its pullback along every `Spec A → X` is a flat `A`-module
placed in degree 0, that is, a locally flat quasi-coherent sheaf in the sense of §2.2. Prove
Lurie's derived Tannaka duality [BHL, Theorem 1.2, citing Lurie, DAG VIII, Theorem 3.4.2]: for a
geometric stack `X` (§0.3) and any affine scheme `S`, `Hom(S, X) → Fun^L_⊗(D(X), D(S))` is fully
faithful with essential image the functors preserving connective objects and flat objects.

*Needs:* §§0.3, 2.2, 4.1–4.2; QuasicoherentSheavesOnPrestacks §6.2; EnhancedDerivedSheaves
§E5:abstract.2.

### 4.4 Stacks with compactly generated derived category

Prove [BHL, Theorem 4.1]: for a quasi-compact algebraic stack `X` with quasi-affine diagonal and
compactly generated `D(X)`, and any affine scheme `S`, `Hom(S, X) → Fun^L_⊗(D(X), D(S))` is fully
faithful with essential image the functors preserving connective objects. Full faithfulness holds
for every quasi-compact `X` with quasi-affine diagonal, without compact generation [BHL, Remark 3.3
and proof of Theorem 4.1, citing Lurie, DAG VIII, Proposition 3.3.11].
Prove [BHL, Corollary 3.14]: for a quasi-compact tame separated Deligne–Mumford stack and any
prestack `S`, `Hom(S, X) ≃ Fun^L_⊗(D(X), D(S)) ≃ Fun^{ex}_⊗(D(X)^c, Perf(S))` with no condition on
the functors.

*Needs:* §§4.1–4.2; QuasicoherentSheavesOnPrestacks §§8.1–8.2; SchemeAndStackFoundations §1.23;
EnhancedDerivedSheaves §§E3.3, E5:abstract.5, E5:presentability.1.

**Checks.**

- Quasi-compact quasi-separated algebraic spaces satisfy the hypotheses by §§0.3 and 4.1; so does
  the quotient `[Z/G]` of a quasi-projective scheme `Z` over a field of characteristic zero by an
  affine group `G` of finite type, when `Z` carries a `G`-linearized ample line bundle: `D([Z/G])`
  is compactly generated (QuasicoherentSheavesOnPrestacks §8.4), and the diagonal is affine
  because `Z` is separated and `G` affine.

### 4.5 Algebraic spaces

Prove [Bhatt, Theorem 1.5]: for algebraic spaces `X` and `S` with `X` quasi-compact and
quasi-separated, pullback induces equivalences
`Hom(S, X) ≃ Fun^{ex}_⊗(Perf(X), Perf(S)) ≃ Fun^L_⊗(D(X), D(S))`; and [Bhatt, Corollary 1.6]: a
diagram `{X_i}` of qcqs spaces over a qcqs space `X` with `Perf(X) ≃ lim Perf(X_i)` has colimit `X`
in qcqs algebraic spaces. Deduce [Bhatt, Theorems 1.1 and 1.3]: for `X` a qcqs algebraic space,
`X(A) ≃ lim X(A/Iⁿ)` for every ring `A` that is `I`-adically complete for an ideal `I`, not
necessarily finitely generated, and `X(∏ A_i) ≃ ∏ X(A_i)` for every set of rings. These two are
`algebraization_of_isAdicComplete` and `bijective_points_pi` in `Suggested.lean`, for an
algebraic space in the sense of Tau Ceti's `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`,
with quasi-compactness stated as `HasAffineEtaleAtlas`, an étale atlas from an affine scheme
[Stacks, Lemma 66.6.3 (03H6)], and quasi-separatedness as `HasQuasiCompactDiagonal`, a diagonal
representable by quasi-compact morphisms of schemes [Stacks, Definition 66.3.1 (03BS)].

*Needs:* §§4.1–4.2, 4.4; SchemeAndStackFoundations §§1.3–1.10; Tau Ceti
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, `TauCeti.AlgebraicGeometry.Spaces.EtaleAtlas`;
Mathlib `IsAdicComplete`.

**Checks.**

- Quasi-compactness of `X` is needed for products: for `X = ⊔_{n ∈ ℕ} Spec ℤ`, a map from the
  quasi-compact `Spec ∏_ℕ ℤ` has image in finitely many components, so the family of all component
  inclusions is not in the image of `X(∏ ℤ) → ∏ X(ℤ)`.

### 4.6 Noetherian stacks

Prove [BHL, Theorem 5.1]: for a Noetherian algebraic stack `X` with quasi-affine diagonal and any
prestack `S`, `Hom(S, X) → Fun^L_⊗(D(X), D(S))` is fully faithful with essential image the functors
preserving connective and almost perfect objects; and the small form [BHL, Remark 3.3 and Lemma 3.13]:
`Hom(S, X)` is equivalent to symmetric monoidal functors `APerf(X)^{cn} → APerf(S)^{cn}` preserving
finite colimits. Deduce [BHL, Corollary 1.5]: for such `X`, or a classical quasi-compact separated
tame Deligne–Mumford stack, and a ring `A` complete for an ideal `I`, `X(A) ≃ lim X(A/Iⁿ)`.

*Proof route* ([BHL, §5]): treat quotients `Z/GL_N` of linearized quasi-projective schemes by
Lurie's derived theorem (§4.3) [BHL, Lemma 5.2], then pass along finite fppf covers and
stratifications.

*Needs:* §§0.4, 4.1–4.4.

**Checks.**

- `BΓ` for a finite group `Γ` over `𝔽_p` with `p | |Γ|` is Noetherian with affine diagonal, so §4.6
  applies although `O` is not compact in `D(BΓ)`.

### Dependencies

Layers 0 and 2; QuasicoherentSheavesOnPrestacks §§2.3–2.5, 3.4, 5.3–5.4, 6.2–6.4, 8.1–8.2, 8.4–8.5;
AlgebraicModuliForArithmeticGeometry §7.7; EnhancedDerivedSheaves Layers E3, E5:abstract and
E5:presentability.

## Scope and ownership

This roadmap owns: the closed structure, pushforward, projection formula and lisse-étale
comparison of the tensor category of quasi-coherent sheaves of algebraic stacks, finite type and
coherent sheaves and vector bundles on stacks as dualizable objects, the diagonal and
stabilizer conditions of Tannaka duality, the resolution property of algebraic stacks with the
Totaro–Gross theorem and the stratification by stacks with the resolution property (Layer 0);
abelian tensor categories, flatness and tameness, the comparison functor, tensorial stacks and
their formal properties, and the scheme theorem of Brandenburg and Chirvasitu (Layer 1); maps
from ringed sites to stacks and Lurie's theorem for geometric stacks, full faithfulness for
quasi-affine diagonals and the counterexamples at non-affine stabilizers (Layer 2); coherent
Tannaka duality for stacks with affine stabilizers, flat Mayer–Vietoris squares, and the descent
and completion corollaries (Layer 3); derived Tannaka duality for geometric stacks, for qcqs
algebraic spaces, for stacks with compactly generated derived categories and for Noetherian stacks,
the characterization of quasi-affine morphisms by compact localizations, and the algebraization of
adic and product points (Layer 4). Bhatt's equivalence of §4.5 is also the input of
ArcTopologyAndDescent §7.8, which requests it of SchemeAndStackFoundations; AnalyticStacks §1.2
uses the derived form of §4.2's characterization of quasi-compact opens, for animated rings,
citing [BHL, Theorem 1.10] directly.

It does not own:

- **Reconstruction of groups, groupoids and gerbes from tensor categories.** TannakianCategories
  owns fiber functors, Deligne's reconstruction theorem, the gerbe of fiber functors and the torsor
  dictionary for a flat affine group over a Noetherian base (its §1.3), which is the classifying
  stack case of Tannaka duality in its vector-bundle form; NonsymmetricTannakaReconstruction owns
  coend reconstruction over a base; MotivesAndAlgebraicCycles Layer 6 owns neutral reconstruction
  over a field. Here the stack is given, and §3.1's Check compares the `BGL_n` case with
  TannakianCategories §1.3.
- **Foundations of stacks.** SchemeAndStackFoundations Layer 1 owns algebraic stacks, `QCoh` with
  pullback, pushforward and its tensor product (§1.33), quotient stacks and tame stacks; StackPointsAndResidualGerbes owns
  automorphism groups of points and infinitesimal neighbourhoods.
- **Quasi-coherent complexes.** QuasicoherentSheavesOnPrestacks owns `QCoh` of prestacks, its
  t-structure, perfect and almost perfect objects and compact generation; AlgebraicModuliForArithmeticGeometry
  §7.7 owns the triangulated `spaceDQCoh` of an algebraic space. This roadmap owns only the
  comparisons of §4.1 and its presentability statement for quasi-compact quasi-separated algebraic
  stacks, which applies QuasicoherentSheavesOnPrestacks' criterion to them.
- **Not part of this roadmap:** algebraicity of Hom-stacks and Weil restrictions [HR, Theorems
  1.2–1.3], whose proofs add Artin's criterion (AlgebraicModuliForArithmeticGeometry Layer 7) and
  boundedness results to §3.5; Lurie's analytic comparison [Lurie, Theorem 1.1]; the recognition of
  categories of the form `Coh(X)` (Schäppi's weakly Tannakian categories); and Tannaka duality for
  spectral stacks beyond their classical points.

## Exact supplier contracts

### From Mathlib

`CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.MonoidalClosed`,
`CategoryTheory.MonoidalPreadditive`, `CategoryTheory.Functor.Braided`,
`CategoryTheory.NatTrans.IsMonoidal`, `CategoryTheory.CommMon`, `CategoryTheory.ExactPairing`,
`CategoryTheory.Abelian`, `CategoryTheory.IsGrothendieckAbelian`,
`CategoryTheory.isLeftAdjoint_of_preservesColimits_of_isSeparating` (for §0.1),
`CategoryTheory.Limits.PreservesColimitsOfSize`, `CategoryTheory.Pseudofunctor`,
`CategoryTheory.GrothendieckTopology`, `CategoryTheory.Sheaf`, `AlgebraicGeometry.Scheme`,
`CompactSpace`, `QuasiSeparatedSpace`, `RingHom.Etale`, `Module.FaithfullyFlat`;
`CategoryTheory.MorphismProperty.presheaf`, `AlgebraicGeometry.QuasiCompact`, `IsAdicComplete`,
`Ideal.Quotient.factor` and `Pi.evalRingHom` (for the statements of §4.5).

### From Tau Ceti

`TauCeti.AlgebraicGeometry.QuasicoherentSheaf` with its `MonoidalCategory` and
`SymmetricCategory` instances; `TauCeti.AlgebraicGeometry.QuasicoherentSheaf.pullback` with its
`Functor.Braided` instance (module `TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic`);
`TauCeti.AlgebraicGeometry.QuasicoherentSheaf.isFiniteLocallyFree`;
`TauCeti.AlgebraicGeometry.StackInGroupoids`, `TauCeti.AlgebraicGeometry.StackInGroupoids.Hom`,
`TauCeti.AlgebraicGeometry.StackInGroupoids.ofSheaf`, `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`,
`TauCeti.AlgebraicGeometry.StackInGroupoids.yonedaEquiv`; `TauCeti.AlgebraicGeometry.SchemePresheaf`,
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace` and `TauCeti.AlgebraicGeometry.Spaces.EtaleAtlas`
(module `TauCeti.AlgebraicGeometry.AlgebraicSpace.Basic`), for the algebraic spaces of §4.5.

### From SchemeAndStackFoundations

§0.2 and §0.2a (relative spectra, quasi-affine morphisms), §§0.12, 0.15 and 0.21 (henselization,
Néron–Popescu, G-rings and excellence), §1.1 and §1.1a (descent), §§1.3–1.10 (algebraic spaces),
§1.18 (stacks in groupoids and stackification on a site), §1.19 (algebraic stacks,
`RepresentableProperty`), §1.20 (quasi-separated morphisms and inertia), §1.21 (quotient stacks),
§1.22 (`Stacks.QCoh`, pullback, pushforward), §1.23 (tame stacks), §1.33 (the tensor product of
`Stacks.QCoh`, its Grothendieck abelian structure and the strong symmetric monoidal pullback), §4.8
and §4.10 (coherent formal modules and Grothendieck's existence theorem), §5.7 (the resolution
property of a scheme, for a Check of §0.4 only).

### From StackPointsAndResidualGerbes

§0.4 (closed substacks and infinitesimal neighbourhoods) and §1.3 (the automorphism group algebraic
space of a point).

### From AlgebraicModuliForArithmeticGeometry

§7.7 (`spaceDQCoh`, `spacePerfect` of an algebraic space).

### From QuasicoherentSheavesOnPrestacks

§2.3 (colimit-preserving pullback), §2.4 (change of test rings), §2.5 (classical prestacks of
schemes and stacks in groupoids), §3.4 (presentability), §5.3 (schemes), §5.4 (pushforward along
flat morphisms representable by qcqs schemes), §§6.2–6.4 (t-structure and the colimit presentation
of prestacks with a flat atlas, perfect and almost perfect objects), §§8.1–8.2, 8.4–8.5 (compact
generation, perfect stacks, quotient stacks in characteristic zero, non-compactness of `O_{BΓ}`).

### From EnhancedDerivedSheaves

§0.3 (tensor products on ringed sites), §E3.2 (the adjoint functor theorem), §E3.3 (stable
colimits and compact generation), §§E5:abstract.1–E5:abstract.3 and E5:abstract.5 (symmetric
monoidal ∞-categories, algebras and modules, lax symmetric monoidal right adjoints, monadicity),
§§E5:presentability.1–E5:presentability.2 (Ind-completion, presentable categories).

## References

- **BC.** M. Brandenburg, A. Chirvasitu, *Tensor functors between categories of quasi-coherent
  sheaves*, J. Algebra 399 (2014), 675–692. [arXiv:1202.5147v2](https://arxiv.org/abs/1202.5147v2).
  Locators use the arXiv version.
- **Bhatt.** B. Bhatt, *Algebraization and Tannaka duality*, Camb. J. Math. 4 (2016).
  [arXiv:1404.7483v1](https://arxiv.org/abs/1404.7483v1). Locators use the arXiv version.
- **BHL.** B. Bhatt, D. Halpern-Leistner, *Tannaka duality revisited*, Adv. Math. 316 (2017).
  [arXiv:1507.01925v1](https://arxiv.org/abs/1507.01925v1). Locators use the arXiv version.
- **Gross.** P. Gross, *Tensor generators on schemes and stacks*, Algebraic Geometry 4 (2017),
  501–522. [arXiv:1306.5418v2](https://arxiv.org/abs/1306.5418v2).
- **HR.** J. Hall, D. Rydh, *Coherent Tannaka duality and algebraicity of Hom-stacks*, Algebra
  Number Theory 13 (2019), 1633–1675. [arXiv:1405.7680v3](https://arxiv.org/abs/1405.7680v3).
  Locators use the arXiv version.
- **HR-MV.** J. Hall, D. Rydh, *Mayer–Vietoris squares in algebraic geometry*, J. London Math.
  Soc., DOI 10.1112/jlms.12575. [arXiv:1606.08517v2](https://arxiv.org/abs/1606.08517v2).
- **Lurie.** J. Lurie, *Tannaka duality for geometric stacks*.
  [arXiv:math/0412266v2](https://arxiv.org/abs/math/0412266v2).
- **Schäppi.** D. Schäppi, *A characterization of categories of coherent sheaves of certain
  algebraic stacks*. [arXiv:1206.2764v1](https://arxiv.org/abs/1206.2764v1).
- **Stacks.** The Stacks Project, https://stacks.math.columbia.edu, cited by tag.
