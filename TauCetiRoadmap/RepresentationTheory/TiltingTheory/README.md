# Roadmap: Tilting theory, approximations and resolving subcategories

**Summary.** A tilting object in a triangulated category generates it under shifts, cones, finite sums and direct summands, and has no maps to its nonzero shifts except zero. Applied to perfect complexes over a ring, this gives tilting complexes. Rickard's theorem characterizes equivalences of derived module categories by the existence of such a complex with prescribed endomorphism ring. A module in degree zero is a tilting complex precisely when it has a finite resolution by finitely generated projectives, no positive self-extensions and a finite coresolution of the regular module by summands of finite sums of the given module.

For finite-dimensional algebras over a field, every linear triangle equivalence of the bounded derived categories of finite modules agrees on objects with a derived tensor equivalence. Even the identity on objects and morphisms can have a shift comparison that makes the resulting triangle functor nonstandard. For classical tilting modules, cohomology in one degree gives Miyashita’s equivalences. Two-term tilting complexes induce torsion pairs and recover the Brenner–Butler theorem for modules of projective dimension at most one.

Over an Artin algebra, the Auslander–Reiten correspondence identifies basic tilting modules of projective dimension at most a given bound with contravariantly finite resolving subcategories satisfying the same bound. Artin duality identifies tilting complexes over the opposite algebra with classical cotilting complexes and gives the dual stalk criterion, Miyashita equivalences and Brenner–Butler torsion pairs. The roadmap also develops approximations, almost split sequences in subcategories, cotilting and rejective subcategories.

**DGAInfinity** supplies the derived equivalence associated to a compact generator. **DerivedModuleAlgebra** supplies finite projective models and resolutions. **NoncommutativeFlatness** supplies the ordinary bimodule adjunction and Tor. **ArtinAlgebras** supplies duality and almost split theory. **StratifiedAlgebras** uses the module correspondence and the derived equivalence for Ringel duality.

Layer 0 passes from tilting objects to complexes and stalks, then develops subcategory operations and homological bounds. Layers 1 and 2 give approximations and the module correspondence. Layer 3 proves derived Morita theory, compares standard and arbitrary equivalences, and determines the resulting equivalences on module subcategories. Layer 4 treats rejective subcategories.

## Conventions

- Write `[n]` for the cohomological shift, with `Hⁱ(X[n]) = Hⁱ⁺ⁿ(X)`. Write `thick(T)` for the smallest strictly full triangulated subcategory containing `T` and closed under retracts in the ambient category. Use small coproducts for compact generation, unbounded comparisons and generation in all modules.
- Rings are associative and unital. Use left modules. Write `A-Mod` for all left modules, `A-mod` for finitely generated ones, `proj A` for finitely generated projectives and `D(A) = D(A-Mod)`. Use `Dᵇ(A-mod)` when `A` is left Noetherian. An Artin algebra is finite over a commutative Artinian ring `R`. The approximation, cotilting and correspondence results for modules use this setting.
- Multiplication in endomorphism rings is composition. For a tilting complex `P`, write `E = End_D(A)(P)` and `B = Eᵒᵖ`. Write `F : D(B) ≃ D(A)` for the equivalence taking `B[0]` to `P` with the prescribed action, and `G` for its inverse. For a stalk `T[0]`, identify `E` with `End_A(T)`. Artin duality `D` changes the module side.
- A full subcategory is specified by a native `CategoryTheory.ObjectProperty`. Use `add T` for the retracts of finite sums of `T`, and `Gen T` for quotients of finite sums. In module categories, `𝒳^⊥` and `⊥𝒳` use every positive Ext degree. A module in either expression denotes its additive closure.
- In arbitrary rings, finiteness in a projective resolution applies to every term. For left Noetherian rings, finite generation and finite projective dimension suffice. The bound one is a special case of classical tilting.

| Construction or theorem | Ambient assumptions |
| --- | --- |
| Tilting object | Any triangulated category |
| Tilting complex, stalk criterion and Rickard's theorem | Any ring |
| Equivalence on bounded derived categories of finite modules | Both rings left Noetherian |
| Realization by an ordinary bimodule complex from a prescribed one-sided complex | Both algebras flat over a common commutative ring, with a linear endomorphism identification |
| Objectwise standard agreement | Bounded finite modules over finite-dimensional algebras over a field, or unbounded modules over flat algebras. Require linearity over the base. |
| Miyashita, two-term tilting and Brenner–Butler | All modules over rings. For finite modules assume both rings left Noetherian for the equivalences. The source torsion pair in T3.6 only needs `A` left Noetherian. |
| Approximations and transport | A category and a full subcategory, with additive structure for sums and summands |
| Minimal approximations, Wakamatsu's lemma, resolving and coresolving subcategories | Artin modules for existence of minimal approximations, the stated closure conditions in the abelian results |
| Restriction of almost split sequences | Functorially finite extension-closed full additive subcategory of Artin modules |
| Classical cotilting complexes, stalk criterion and dual equivalences | Artin algebras and finite modules |
| Tilting and cotilting correspondences | Artin algebra and a uniform finite projective or injective dimension bound |
| Classical tilting bimodule and the bounded equivalence it induces | Artin algebra, with no flatness over the base or global dimension bound |
| Rejective subcategories and chains | Additive category, with Krull–Schmidt and the categorical radical for cosemisimplicity |

## Layer 0: Tilting objects, perfect complexes and homological bounds

### T0.0a Tilting objects in a triangulated category

Let `𝒟` be a triangulated category. Define `IsTiltingObject T` by the two conditions

    Hom_𝒟(T,T[n]) = 0 for all n ∈ ℤ with n ≠ 0,
    thick(T) = 𝒟.

Use `(ObjectProperty.singleton T).IsClassicalTriangulatedGenerator` for the second condition. Its envelope allows a different finite number of cone steps for each object. Prove equivalence with the formulation for `add T` in [AI, Definition 2.1(b,c)] by extending vanishing to pairs of finite sums and retracts. Establish invariance under isomorphisms, simultaneous shift, replacement by an object with the same additive closure and triangle equivalences in both directions (`isTiltingObject_map_iff`). For a fully faithful triangle functor `F` identify `F(thick(T))`, up to isomorphism, with the thick closure of `F(T)` inside the essential image. If the essential image is closed under ambient retracts, prove the same equality for the ambient thick closure.

Prove `isTiltingObject_op_iff` for the canonical triangulation on `𝒟ᵒᵖ`. The shift of `Tᵒᵖ` by `n` is `(T[−n])ᵒᵖ`, so the Hom group identifies with `Hom(T[−n],T) ≅ Hom(T,T[n])`. Taking opposites exchanges thick subcategories in both directions since it reverses triangles and preserves retracts. Thus the classical abstract notion is self-dual. Deduce the dual detection test using `Hom(X,T[n])`.

Neither a ground ring, Hom-finiteness, an enhancement nor idempotent completeness is required. The transport statements use the shift isomorphism of the functor. Record the detection consequence of generation. If `Hom(T,X[n]) = 0` for all integers `n`, then `X = 0`, since the objects `Y` with `Hom(Y,X[n]) = 0` for all `n` form a thick subcategory.

*Needs:* Mathlib `Mathlib.CategoryTheory.Triangulated.Opposite.Pretriangulated`, `Pretriangulated`, `IsTriangulated`, `ObjectProperty.triangEnvelope`, `ObjectProperty.triangEnvelope_le_iff` and `ObjectProperty.IsClassicalTriangulatedGenerator`. Tau Ceti `TauCeti.additiveClosure`.

**Check.** For a field `k`, the object `k[0] ⊕ k[1]` generates `Perf(k)`. Projection onto the second summand followed by inclusion into the first summand of its shift is nonzero. Generation alone does not suffice.

### T0.0b Tilting complexes over a ring

For any ring `A`, identify the canonical functor from `Kᵇ(proj A)` to `D(A)` as a triangle equivalence onto `Perf(A)`. Use K-projectivity for full faithfulness and the finite-projective model predicate `TauCeti.DerivedDeRham.IsPerfect A` for the image. Prove

    Perf(A) = thick(A[0]).

Use closure under retracts, the description of a finite projective as a summand of a finite free module and the filtration of a bounded complex by brutal truncations. Prove that the perfect category is idempotent complete. Here is a direct route that uses only countable coproducts in `D(A)`. For an idempotent `e` of `X`, let `ιₙ` be the inclusions into the countable sum of copies of `X` and set `s ιₙ = ιₙ₊₁ e`. The map `1 − s` has a left inverse with components `ιₙ(1 − e) − ∑_{j<n} ιⱼ e`. The cone triangle therefore splits. For the resulting split epimorphism `q` onto the cone, the maps `q ιₙ` all coincide. Factor the map with component `e` on each copy through `q`, obtaining `v` with `v q ιₙ = e`. Then `v(q ι₀) = e` and `(q ι₀)v = 1`. For perfect `X` the splitting object is perfect by retract closure.

A **tilting complex** is a tilting object of `Perf(A)`. For an ambient `P ∈ D(A)` prove the following tests equivalent [AI, Example 2.2(a)] [K21, §§9.1–9.2].

1. `P` belongs to `Perf(A)` and is tilting there.
2. `Hom(P,P[n]) = 0` for all `n ≠ 0` and `thick(P) = Perf(A)` in `D(A)`.
3. `P` is perfect and self-orthogonal in every nonzero shift, and `A[0] ∈ thick(P)`.

The signature `IsTiltingComplex` uses test 2. Prove the comparison with test 1 as `isTiltingComplex_iff_isTiltingObject`. Identify maps from the regular stalk to `X[n]` with `Hⁿ(X)` by evaluation at one, compatibly with precomposition by right multiplication. In particular the regular stalk is tilting.

*Needs:* §T0.0a. DerivedModuleAlgebra §1.E.0. Mathlib `HomotopyCategory`, `DerivedCategory`, coproducts and K-projective comparison. Tau Ceti `TauCeti.derivedModuleCatPreadditiveCoyonedaRingIso`.

**Check.** For `A = k × k` with primitive idempotents `e₁,e₂`, the complex `Ae₁[0] ⊕ Ae₂[1]` generates because both projectives are recovered by summands and shifts. The cross Homs vanish in every degree and each summand is self-orthogonal off degree zero. Its endomorphism ring is `k × k`. Its cohomology in degrees `−1` and `0` excludes every shift of a single module.

### T0.0c The stalk criterion

For any left module `T` over any ring `A`, prove that `T[0]` is a tilting complex if and only if all three conditions hold [AH, Definition 3.2 and Remark 3.3].

1. `T` admits a finite resolution by finitely generated projectives.
2. `Extⁱ_A(T,T) = 0` for every `i > 0`.
3. There is an exact sequence `0 → A → T⁰ → ⋯ → Tᵐ → 0` with all terms `Tʲ ∈ add T`.

Identify condition 1 with perfectness of the stalk by successively splitting off the positive tail of a finite projective model. For condition 2 use the stalk comparison with Ext and vanishing in negative degrees. The coresolution in condition 3 puts `A[0]` in `thick(T[0])`. Use `hasFiniteAddCoresolution` for this finite exact sequence and prove its agreement with a resolution in the opposite category. The signature `tiltingStalk_iff` uses these comparisons.

For the converse establish a reusable lemma. Under condition 2 the termwise inclusion followed by localization induces a triangle equivalence

    Kᵇ(add T) ≃ thick(T[0])  inside D(A).

Check full faithfulness on all shifts of pairs of stalks by condition 2, then in both variables by the long exact Hom sequences of the brutal truncation triangles. For the idempotent-completeness step, the functor `Hom_A(T,−)` identifies `add T` with finite projective left modules over `End_A(T)ᵒᵖ` by the matrix calculation on finite sums and splitting idempotents. Thus the source is idempotent complete by T0.0b. Its essential image is thick and generated by the indicated stalk.

Represent `A[0]` by `C ∈ Kᵇ(add T)`. If the lowest occupied degree is `p < 0`, the chain projection `C → Cᵖ[−p]` vanishes in the derived category since `Ext^(−p)_A(A,Cᵖ) = 0`. Full faithfulness gives a null-homotopy, whose degree-`p` equation splits the first differential as a monomorphism. Cancel the contractible pair. If `pd_A T ≤ d` for a natural number `d` and the highest occupied degree is `q > d`, the inclusion `C^q[−q] → C` vanishes by `Ext^q_A(C^q,A) = 0`. Its null-homotopy splits the last differential as an epimorphism. Iterate within `add T`. Identifying `A` with the degree-zero cycles of the remaining complex supplies condition 3 with `m ≤ d` (`exists_short_coresolution_of_tiltingStalk`). In the projective homotopy category the representative of a nonprojective tilting module is its finite projective resolution.

*Needs:* §T0.0b. Mathlib stalk functors, `Abelian.Ext`, `ObjectProperty.hasFiniteResolution`, biproducts and retracts. Tau Ceti `TauCeti.additiveClosure` and `ExactStructure.FiniteResolution`.

### T0.0d Finite modules in the derived category

For a left Noetherian ring `A`, identify `Dᵇ(A-mod)` with the full subcategory of `D(A)` having bounded, finitely generated cohomology. Use `FGModuleCat.extLinearEquiv` on stalks, negative vanishing, then truncation triangles in both variables for full faithfulness. Construct the image by the same triangles. Identify the bounded perfect predicate on `FGModuleCat A` with T0.0b under this embedding. Use the agreement of projectivity for finitely generated modules and their images in all modules.

*Needs:* §T0.0b. Mathlib bounded derived categories and truncations. Tau Ceti `FGModuleCat.extLinearEquiv`, `FGModuleCat.projective_obj_iff` and `DerivedCategory.Bounded.perfect_iff`.

### T0.0e Classical cotilting complexes and stalks

Let `A` be an Artin algebra, `inj A` its finite injectives and `I = D(A_A)`. Extend Artin duality to a triangle equivalence

    D : Dᵇ(Aᵒᵖ-mod)ᵒᵖ ≃ Dᵇ(A-mod).

Dualize termwise with degree reversal, using `(DX)ⁱ = D(X⁻ⁱ)` and differential `(−1)ⁱ⁺¹ D(d_X⁻ⁱ⁻¹)`. Check the shift and cone isomorphisms, descent through homotopies and quasi-isomorphisms, and biduality with the degree sign `(−1)ⁱ`. Prove naturally `Hⁱ(DX) ≅ D H⁻ⁱ(X)`. Restrict to

    Kᵇ(proj Aᵒᵖ)ᵒᵖ ≃ Kᵇ(inj A).

By T0.0b and T0.0d the second category embeds fully faithfully in the bounded derived category with image `thick(I[0])`. Use `inj A = add I` and stupid truncations for the generators, and transport closure under retracts from the perfect side. The same image description holds in `D(A)` since bounded finite cohomology is stable under retracts.

A **classical cotilting complex** is a tilting object in `Kᵇ(inj A)`. Equivalently, `IsCotiltingComplex I Q` requires vanishing of `Hom(Q,Q[n])` for all nonzero shifts and `thick(Q) = thick(I[0])` in `D(A)`. Show independence of the choice of additive generator of `inj A`, invariance under shift and replacement with the same additive closure, and prove by T0.0a that `Q` is cotilting exactly when `DQ` is tilting over `Aᵒᵖ` for bounded finite `Q`. Identify the endomorphism rings as opposites.

For a finite left module `C`, prove `cotiltingStalk_iff` by applying T0.0c to `DC` over the Noetherian ring `Aᵒᵖ`. Thus `C[0]` is cotilting exactly when `C` has finite injective dimension, all positive self-Ext groups vanish and `I` has a finite `add C`-resolution. Duality identifies `pd(DC)` with `id C` and reverses the coresolution of the right regular module. Prove that the resolution of `I` can be taken of length at most `id C`.

*Needs:* §§T0.0a–T0.0d. ArtinAlgebras §§2.2–2.3 for finite duality and the projective–injective exchange. Mathlib shifts on opposite categories, mapping cones and localization.

### T0.1 Native subcategory operations

Use `FGModuleCat` and `ModuleCat` with their native comparison, object properties and full subcategories. Construct the finite additive closure of a family using finite biproducts and retracts. Use `TauCeti.additiveClosure` for a single generator and prove agreement for singleton families. Prove its universal property, closure under isomorphisms, finite sums and summands, and transport under additive equivalences. In the Artin setting prove that two modules have equal additive closures exactly when the same isomorphism classes of indecomposables occur as summands, and construct a basic representative by taking one summand of each isomorphism class. Use uniqueness of Krull–Schmidt decomposition [KRS, Theorem 4.2].

*Needs:* ArtinAlgebras §§0.2–0.5. Mathlib biproducts and retracts. Tau Ceti `TauCeti.additiveClosure`.

### T0.2 Perpendiculars and finite relative resolutions

Use `ObjectProperty.extLeftOrthogonal` and `ObjectProperty.extRightOrthogonal` in each degree and `positiveExtLeftOrthogonal` and `positiveExtRightOrthogonal` for their positive-degree intersections. Prove isomorphism, sum and summand invariance, dimension shifting, and closure of each all-positive perpendicular under extensions, of left perpendiculars under kernels of epimorphisms between their objects, and of right perpendiculars under cokernels of monomorphisms between theirs. Finite resolutions are Mathlib's `ObjectProperty.hasFiniteResolution` and `hasFiniteResolutionOfLength`, with TauCeti's `ExactStructure.FiniteResolution` when the resolution itself is needed; define finite coresolutions as resolutions in the opposite category, as in `hasFiniteAddCoresolution`. Splice a resolution of a syzygy onto the preceding short exact sequences and prove transport under exact equivalences. For a summand-closed family of terms, a tail `0 → P_d → P_(d−1) → K → 0` splits if `Ext¹(K,P_d) = 0`: then `K` is a summand of `P_(d−1)` and the resolution shortens by one. Give the dual coresolution statements. Keep finite relative resolution length distinct from the ordinary projective dimension of a module.

See [K21, Lemma 7.1.6] for the self-orthogonal case.

*Needs:* §T0.1. GrothendieckEulerForms §3.1. Mathlib long exact Ext sequences and finite resolutions. Tau Ceti `ExactStructure.FiniteResolution` and the Ext perpendiculars.

### T0.3 Bounded projective dimension and the finite-dimension subcategory

For `n ≥ 0` define `𝒫_{≤ n}` and `𝒫_{< ∞}` inside finitely generated modules using native projective dimension. Prove that `𝒫_{< ∞}` is resolving, and distinguish its pointwise finiteness from a uniform bound. Define the little finitistic dimension as the supremum of the finite projective dimensions in this category [Bass, §5, before Proposition 5.1]. Artin duality takes finite injective coresolutions of a finitely generated left module to projective resolutions of its right dual, and the inverse duality preserves their lengths. Taking suprema identifies the injectively defined counterpart with `findim Aᵒᵖ`. This target supplies the invariant and its elementary properties; it does not assert finiteness or contravariant finiteness for arbitrary Artin algebras.

*Needs:* §T0.2. ArtinAlgebras §§2.2–2.3, 7.2. Mathlib `projectiveDimension`.

## Layer 1: Approximations and resolving subcategories

### T1.1 Approximation theory

Define a right `𝒳`-approximation `f : X_M → M` by `X_M ∈ 𝒳` and factorization through `f` of every map `X → M` with `X ∈ 𝒳`. Define left approximations dually. Define right minimality by invertibility of each `u : X_M → X_M` with `f ∘ u = f`, and left minimality dually. Use `ObjectProperty.IsRightApproximation`, `ObjectProperty.IsLeftApproximation`, `TauCeti.IsRightMinimal` and `TauCeti.IsLeftMinimal`. Functorial finiteness is the conjunction of `IsContravariantlyFinite` and `IsCovariantlyFinite`. Prove transport under equivalences and uniqueness of minimal approximations up to isomorphism over their target or under their source. For summand-closed subcategories in the Artin setting use Fitting decomposition to remove redundant summands, and use finite generators of Hom modules to prove functorial finiteness of `add M`. [AR, §1; K21, §6.1.]

*Needs:* §T0.1. ArtinAlgebras §§0.2–0.5. Tau Ceti `ObjectProperty.IsRightApproximation` and `TauCeti.IsRightMinimal` and their duals.

**Check.** For an object of the subcategory the identity gives both approximations (`isRightApproximation_id`, `isLeftApproximation_id`).

### T1.2 Resolving and coresolving conditions

Define the Auslander–Reiten resolving condition: contains projectives and is closed under isomorphisms, direct summands, extensions and kernels of epimorphisms between its objects. Give the dual coresolving condition. Show that a projective presentation `0 → ΩX → P → X → 0` of an object of a resolving subcategory has `ΩX` in the subcategory. The long exact sequence identifies `Ext^(q+1)(X,Y)` with `Ext^q(ΩX,Y)` for `q ≥ 1`. Thus degree-one right orthogonality to this subcategory implies orthogonality in all positive degrees. Dualize using cosyzygies for coresolving subcategories. Do not require every ambient module to have a finite resolution by the subcategory.

The native `ObjectProperty.IsARResolving` asks for an epimorphism from the class onto each object. With enough projectives and closure under retracts this is equivalent to containing the projectives. Use `ObjectProperty.IsARCoresolving` dually. The native `TauCeti.ExactStructure.IsResolving` packages additivity, extension and kernel closure together with finite resolutions of all ambient objects; its fields do not coincide with the Auslander–Reiten condition. Reuse the shared closure properties and prove a bridge from the condition here when the extra finite-resolution hypothesis holds. In particular, the projectives form an Auslander–Reiten resolving subcategory even when the algebra has infinite global dimension.

For resolving and coresolving classes in a cotorsion pair, see [K21, Lemma 7.1.12].

*Needs:* §T0.2. ArtinAlgebras §§1.5, 2.3. GrothendieckEulerForms §3.2. Tau Ceti `ObjectProperty.IsARResolving`.

### T1.3 Wakamatsu's lemma and special approximations

For an extension-closed subcategory, prove that the kernel of a right minimal approximation which is an epimorphism is Ext¹-right-orthogonal to the subcategory. Apply `ObjectProperty.wakamatsu` to the short exact sequence of the kernel and the approximation. Prove the dual statement for a monomorphic left minimal approximation. For a contravariantly finite resolving subcategory, construct right minimal approximations, prove they are epimorphisms because the subcategory contains projectives, and obtain exact sequences `0 → Y_M → X_M → M → 0` with `X_M ∈ 𝒳` and `Y_M ∈ 𝒳^⊥`. Obtain all-positive orthogonality by dimension shifting. State and prove the dual coresolving version. [K21, Lemma 7.1.13 for the short exact sequence and its dual; AR, §1.3.]

*Needs:* §§T1.1–T1.2. Mathlib long exact Ext sequences. Tau Ceti `ObjectProperty.wakamatsu`.

### T1.4 Almost split sequences in subcategories

Let `𝒳` be a functorially finite, replete, summand-closed, extension-closed full additive subcategory of `A-mod`. Its induced conflations are the ambient short exact sequences with all three terms in `𝒳`. Extension closure identifies its degree-one Yoneda extensions with ambient `Ext¹_A`. An object `C` is Ext-projective in `𝒳` if `Ext¹_A(C,X) = 0` for every `X ∈ 𝒳`, and Ext-injective if `Ext¹_A(X,C) = 0` for every such `X`.

Prove that every indecomposable `C ∈ 𝒳` which is not Ext-projective ends an almost split conflation, and every indecomposable which is not Ext-injective begins one [AS, Theorem 2.4 and its dual]. In each sequence `0 → L → M → N → 0` the first map is left minimal and the second right minimal. The sequence is nonsplit. Every non-section from `L` to an object of `𝒳` factors through the first map, and every non-retraction from an object of `𝒳` to `N` factors through the second. The signature `exists_relativeAlmostSplit` uses `IsRelativeAlmostSplit` for these internal factorizations.

Deduce the comparison with ambient almost split maps as follows. Given an ambient almost split epimorphism `g : E → C` and a right `𝒳`-approximation `a : X → E`, the composite `g a` cannot split. Every internal non-retraction into `C` factors first through `g` and then through `a`. Remove the redundant direct summand from `X` by T1.1. The resulting minimal right almost split map is isomorphic over `C` to the last map of the relative sequence, since the two maps factor through each other and are right minimal. Dualize for the first map.

*Needs:* §T1.1. ArtinAlgebras §§3.1, 3.3, 4.3. GrothendieckEulerForms §0.5.

## Layer 2: Classical tilting and the Auslander–Reiten correspondence

### T2.1 Tilting and cotilting modules

Over a left Noetherian ring, a finitely generated module of finite projective dimension admits a finite resolution by finitely generated projectives. Take successive surjections from finite free modules and use dimension shifting to see that the last syzygy is projective. Thus for every left module prove `isClassicalTilting_iff_stalk` by T0.0c.

    IsClassicalTilting T  ↔  T[0] is a tilting complex.

Keep `IsClassicalTilting` available in module terms for the correspondence. It requires finite generation, finite projective dimension, `Ext^q_A(T,T) = 0` for every `q > 0`, and a finite `add T`-coresolution of `A`. Over an Artin algebra compare the predicates and additive closures computed in `FGModuleCat A` and `ModuleCat A` by the exact fully faithful inclusion. For finite `T`, a finite coresolution of the regular module with terms in `add T` has finitely generated kernels and cokernels.

Over an Artin algebra a finitely generated module `C` is cotilting if it has finite injective dimension, `Ext^q_A(C,C) = 0` for every `q > 0`, and `D(A_A)` has a finite `add C`-resolution. Identify this condition with the stalk test of T0.0e. Prove equivalence invariance, independence of multiplicities of indecomposable summands, existence of basic representatives, and transport between tilting and cotilting by Artin duality. Show that the coresolution of `A` can be chosen of length at most `pd_A T`, with the dual length assertion for cotilting. [Miy86, p. 113, conditions (1)–(3); AR, §5; IZ, Introduction and Theorem 2.1.]

*Needs:* §§T0.0c, T0.0e, T0.1–T0.3. ArtinAlgebras §§2.2–2.3. Tau Ceti `FGModuleCat.extLinearEquiv`.

### T2.2 Finite coresolutions and perpendicular categories

For a tilting module `T`, identify the modules admitting a finite `add T`-coresolution with `⊥(T^⊥)`. Use `finiteAddCoresolution_iff_leftPerp_rightPerp` with `leftPerpFG` and `rightPerpFG` to express this identification inside `A-mod`. Prove that this is a contravariantly finite resolving subcategory of `A-mod` contained in `𝒫_{≤ pd T}`, that its positive-Ext right perpendicular is `T^⊥`, and that their intersection is `add T`. Show that these perpendiculars form a complete cotorsion pair: with `𝒳 = ⊥(T^⊥)` and `𝒴 = T^⊥`, every module in `A-mod` occurs in short exact sequences `0 → Y → X → M → 0` and `0 → M → Y′ → X′ → 0` with the indicated terms in their respective classes. Prove the corresponding cotilting statements by duality. For `pd T ≤ 1`, prove `T^⊥ = Gen T`: use the length-one coresolution of `A` for generation and dimension shifting for quotient closure. For the correspondence and intersection see [AR, Theorem 5.5; IZ, Theorem 2.1 in the finite-dimensional case].

*Needs:* §§T1.2–T1.3, T2.1.

**Check.** Take `A = k[ε]/(ε²)` and `T = A`. Self-injectivity puts the simple `k` in `⊥A`, while `A^⊥ = A-mod` and the nonsplit sequence `0 → k → A → k → 0` excludes `k` from `⊥(A^⊥)`. This detects a missing perpendicular in T2.2.

### T2.3 Correspondence and order

For every `n ≥ 0`, prove the Auslander–Reiten bijection between basic tilting modules with projective dimension at most `n` and contravariantly finite resolving subcategories `𝒳 ⊆ 𝒫_{≤ n}`:

    T ↦ ⊥(T^⊥)
    𝒳 ↦ the basic T with add T = 𝒳 ∩ 𝒳^⊥

`boundedTiltingCorrespondence` states bijectivity on additive classes using resolving properties on `FGModuleCat A`. Construct the finite additive generator on the right from special approximations and prove inverse identities and uniqueness. Prove the correspondence with the finite `add T`-coresolution description. Order additive tilting classes by inclusion of `T^⊥`, and prove the corresponding reverse inclusion relation on resolving subcategories; record the opposite convention if a consumer reverses the tilting order. Include the dual cotilting/coresolving correspondence. [AR, Theorem 5.5; IZ, Theorem 2.1 for the finite-dimensional right-module restatement over an algebraically closed field.]

*Needs:* §§T1.3, T2.1–T2.2.

## Layer 3: Derived equivalence from tilting complexes and modules

### T3.0 Compact generators and tilting complexes

Over a ring `A` identify `Perf(A)` with the compact objects of `D(A)`. Transport the representable of the one-object DG category of `Aᵒᵖ` to the left regular module and compare the two thick closures. For a compact `P` prove the equivalence of the following conditions.

1. `thick(P) = Perf(A)`.
2. The smallest strictly full triangulated subcategory containing `P` and closed under small coproducts is `D(A)`.
3. For every `X`, vanishing of `Hom(P,X[n])` for all integers `n` implies `X = 0`.

For 1 ⇒ 2, use the splitting by countable coproducts from T0.0b and generation by the representable. For 2 ⇒ 3, use the localizing subcategory of objects left orthogonal to all shifts of `X`. For 3 ⇒ 1, apply the compact-generator theorem, identifying the image of the regular DG module with `P` [Ke06, Theorems 3.4 and 3.8(c)]. Thus a tilting complex is equivalently a compact generator with no nonzero self-maps in nonzero shifts.

*Needs:* §T0.0b. DGAInfinity §§5.1, 5.5, 6.4.

### T3.0a Rickard's criterion

For any rings `A,B` prove the equivalence of the following existence statements [Ri, Theorem 6.4] [K21, Theorem 9.2.4].

1. There is a tilting complex `P` over `A` and a ring isomorphism `β : Bᵒᵖ ≅ End_D(A)(P)`.
2. There is a triangle equivalence `D(B) ≃ D(A)`.
3. There is a triangle equivalence `Perf(B) ≃ Perf(A)`.

Given `(P,β)`, construct an equivalence `F` in 2 and an isomorphism `F(B[0]) ≅ P` carrying the image of right multiplication by `b` to `β(op b)`. Give the corresponding identification on perfect objects. The signatures are `rickard_iff` and `exists_equivalence_of_tiltingComplex`. For algebras over a commutative ring `R`, prove the linear version with an `R`-algebra isomorphism and `R`-linear equivalences.

Use the following construction.

1. Represent `P` by a bounded complex `L` of finite projectives. Identify the graded cohomology algebra of `Γ = End_A•(L)` with the graded self-maps of `P` by the Hom-complex comparison, including composition and shifts. In degree zero identify the multiplication with composition in `D(A)`.
2. Apply the compact-generator theorem to obtain `D(A) ≃ D(right Γ)` by derived Hom out of `L`. The algebra `Γ` has cohomology concentrated in degree zero. Use the DG algebra maps

       Γ ← τ≤0 Γ → H⁰Γ ≅ Bᵒᵖ.

   The truncation has all negative terms, the cycles in degree zero and zero positive terms. Prove that both arrows are quasi-isomorphisms, then transport the regular modules and their endomorphisms along restriction and derived extension [K21, Example 9.1.19 and Lemma 9.2.6]. Take the inverse equivalence for the displayed direction of `F`. A homotopy class of chain endomorphisms does not by itself give a strict action on `L`.
3. Every equivalence in 2 preserves coproducts and compact objects, hence restricts to 3. Apply T0.0a to the image of the regular stalk in 3 to recover 1, using `End_B(B) ≅ Bᵒᵖ`.

As a recognition result, let `𝒟` be triangle equivalent to `H⁰(𝒞)` for a small pretriangulated DG category, and assume `𝒟` idempotent complete. For a tilting object `T` prove `𝒟 ≃ Perf(End_𝒟(T)ᵒᵖ)`, carrying `T` to the regular module. Apply DG Hom out of a lift of `T`. The comparison on shifted copies of the generator extends to full faithfulness in both variables by thick closure. Its image is the perfect category by idempotent completeness. Apply the same truncation argument [Ke06, Theorem 3.8(b)] [K21, Proposition 9.1.20]. Without idempotent completeness identify the image up to direct summands. These enhancement hypotheses concern recognition alone.

*Needs:* §§T0.0a–T0.0b, T3.0. DGAInfinity §§1.3–1.4, 5.1, 5.4–5.5, 6.1, 6.4.

### T3.0b Bounded restrictions and finite modules

First show that the equivalence in T3.0a restricts to the bounded-above and bounded derived categories of all modules. For `X ∈ D(A)`, eventual vanishing of `Hom(Q,X[i])` as `i → +∞`, or as `|i| → ∞`, is a thick condition on `Q`. Thus it gives the same test with `Q = A[0]` and `Q = P` [K21, proof of Theorem 9.2.4].

For left Noetherian `A,B`, add the existence of a triangle equivalence `Dᵇ(B-mod) ≃ Dᵇ(A-mod)` to the equivalent conditions of T3.0a (`boundedRickard_iff`). Establish both restriction statements below, using [K21, Propositions 9.2.10 and 9.2.13] for the opposite rings.

1. Every triangle equivalence `F : D(B) ≃ D(A)` restricts to finite modules in the bounded derived sense. For `X ∈ Dᵇ(B-mod)`, choose a bounded-above resolution by finite projectives. Its brutal truncation from below gives a finite projective complex `Q → X` whose cone has cohomology arbitrarily far to the left. For each fixed `i`, testing on the perfect `F⁻¹(A[0])` makes `Hⁱ(FQ) → Hⁱ(FX)` an isomorphism for sufficiently low cutoff. Indeed, maps from a bounded projective model to the shifted cone and its preceding shift vanish by the degree bounds. Since `FQ` is perfect over a left Noetherian ring, its cohomology is finite. Apply the argument to the inverse too.
2. Every triangle equivalence of the two bounded finite-module categories preserves perfect complexes. In either category set `Vₛ(G) = {Y | Hom(G,Y[i]) = 0 for all i ≤ s}`. Write `Lₛ(G)` for the objects `Z` with `Hom(Z,Y) = 0` for every `Y ∈ Vₛ(G)`. Prove the intrinsic test

       X is perfect  ↔  for every G there exists s ∈ ℤ with Hom(X,Lₛ(G)) = 0.

   If `G` has cohomology in degrees at most `c`, then `D^{>s+c} ⊆ Vₛ(G)` and `Lₛ(G) ⊆ D^{≤s+c}`. A bounded projective model for `X` therefore gives the vanishing for small enough `s`. For the converse take the regular stalk, so `Lₛ(A[0]) = D^{≤s}`. For a bounded-above finite projective resolution `Q` of `X`, project onto its brutal truncation in degrees `≤ m`, with `m ≤ s` below all cohomology of `X`. This map vanishes and is null-homotopic. The equation in degree `m` splits the induced injection `coker d^(m−1) → Q^(m+1)`. Good truncation at `m` thus gives a bounded finite projective model. This proves the test and its invariance.

*Needs:* §§T0.0d, T3.0a. Mathlib bounded derived categories, truncations and projective resolutions.

**Check.** For the dual numbers over a field the simple module has the infinite periodic resolution with differential multiplication by the radical generator. Its self-Ext is nonzero in every positive degree. Thus the regular stalk is tilting in the perfect category and fails generation in the bounded finite-module category.

### T3.0c Two-sided tilting complexes

Let `A,B` be algebras flat over a commutative ring `R`, with central bimodules. A two-sided tilting complex from `B` to `A` is an `X ∈ D(A ⊗_R Bᵒᵖ)` admitting `Y ∈ D(B ⊗_R Aᵒᵖ)` with bimodule isomorphisms

    X ⊗ᴸ_B Y ≅ A[0],    Y ⊗ᴸ_A X ≅ B[0].

Specialize the Morita bimodule criterion of DGAInfinity to these ordinary algebras. Prove that this is equivalent to `X ⊗ᴸ_B −` being an equivalence, with inverse naturally isomorphic to both `Y ⊗ᴸ_A −` and `RHom_A(X,−)`. Identify `Y` with `RHom_A(X,A)` with its two actions. Prove uniqueness of the inverse up to isomorphism, compatibility of composition with derived tensor and the regular bimodule unit. Forgetting the right action gives a tilting complex with the right-multiplication identification in T3.0a.

For the converse, prove the following tensor criterion here. Over a DG `R`-algebra `D`, call a right DG module `M` **K-flat** if `M ⊗_D N` is acyclic for every acyclic left DG module `N`. Define left K-flatness symmetrically. Compatibility with cones gives preservation of quasi-isomorphisms in the other variable. Prove that semi-free modules on either side are K-flat using their graded-split filtrations, exactness of direct sums and exactness of filtered colimits of modules.

If `f : M → M′` is a quasi-isomorphism between K-flat right DG modules, prove that `f ⊗_D N` is a quasi-isomorphism for **every** left DG module `N`. In the comparison square for a semi-free resolution `Q → N`, the top map `f ⊗_D Q` is a quasi-isomorphism by left K-flatness of `Q`. The vertical maps are quasi-isomorphisms by right K-flatness of `M` and `M′`. Apply this result and its left analogue to the semi-free resolutions of DGAInfinity §5.1. Deduce that ordinary tensor with a K-flat factor computes derived tensor naturally. When the right DG module `M` is K-flat and carries an outer left action, compare via `M ⊗_D Q → M ⊗_D N` to retain that action.

Now realize each `(P,β)` of the linear version of T3.0a by such an `X` with underlying left complex isomorphic to `P` and action inducing `β` [KeT, §6.1] [Ke94, §§6.3, 9.1–9.2]. For `C = (τ≤0 Γ)ᵒᵖ`, view `L` as a strict `A`–`C` DG bimodule by graded evaluation with the Koszul sign on passage to the opposite. Resolve it by a semi-free module `U` over `A ⊗_R Cᵒᵖ`. Each filtration step remains split in graded right `C`-modules upon restriction. For each acyclic left DG `C`-module `N`, the induced filtration of `U ⊗_C N` has successive quotients that are sums of shifts of `A ⊗_R N`. They are acyclic by flatness of `A`, and filtered colimits are exact. This proves right K-flatness of `U` over `C`.

Tensor the quasi-isomorphism `C → B` induced by `β⁻¹` with `U`. Right K-flatness gives a quasi-isomorphism `U → X = U ⊗_C B` on restriction. For each left `B`-complex `N` use the natural isomorphism of left `A`-complexes

    X ⊗_B N ≅ U ⊗_C Res N.

Restriction preserves acyclicity, so `X` is right K-flat over `B`. Apply the criterion on both sides and use `U ≃ L` in the derived category to identify `X ⊗ᴸ_B −` with the composite in T3.0a. This constructs a standard equivalence with the specified value and endomorphisms on the regular module. T3.0d compares this functor with the given equivalence on arbitrary objects.

*Needs:* §T3.0a. DGAInfinity §§1.3, 5.1, 6.3. Exactness of filtered colimits of modules via Mathlib’s instance `AB5 (ModuleCat.{u} R)` in `Mathlib/Algebra/Category/ModuleCat/AB.lean`.

### T3.0d Objectwise agreement and factorization

Write a triangle functor as `(F,ξ)` with `ξ_M : F(M[1]) ≅ (FM)[1]`. An isomorphism `η : (F,ξ) ≅ (G,ζ)` must satisfy `ζ_M η_{M[1]} = (η_M)[1] ξ_M`. Extend this identity to all integer shifts. Use `NatTrans.CommShift η.hom ℤ` for the compatibility. Call an equivalence **standard** if it is isomorphic in this sense to the derived tensor functor of a two-sided tilting complex, with its canonical shift comparison. In the bounded setting take the restriction of that functor.

A **pseudo-identity** is a triangle autoequivalence fixing every object and restricting to the identity on the module category. In the bounded case impose this on every fixed shift of the module category, including its morphisms (`IsPseudoIdentity`). In the unbounded case use [Ch, Definition 6.1] with the degree-zero heart. Use the complex model for literal equalities. Under a change of model transport the functor and the isomorphisms. Prove the following factorizations up to isomorphism of triangle functors.

1. For finite-dimensional algebras over a field `k` and a `k`-linear triangle equivalence `F : Dᵇ(B-mod) ≃ Dᵇ(A-mod)`, prove

       F ≅ S ∘ H,    S = X ⊗ᴸ_B −,    H a pseudo-identity on Dᵇ(B-mod).

   Prove uniqueness of the two factors up to isomorphism. In particular `F(M) ≅ S(M)` for every complex `M`, naturally on each fixed shift of `B-mod`, hence on projectives [Ri91, Corollary 3.5] [CY, Definition 3.8 and Proposition 5.8]. Prove that a standard pseudo-identity is isomorphic to the identity, and that `F` is standard exactly when `H` is isomorphic to the identity [CY, Lemma 5.9].
2. For arbitrary algebras over a commutative ring `R` and an `R`-linear triangle equivalence `F : D(B) ≃ D(A)`, take `P = F(B[0])` and `β(op b) = F(r_b)`, with `r_b` right multiplication. Call the equivalences isomorphic to the DG construction of T3.0a **canonical**. Prove the same factorization and uniqueness with the canonical factor `Ψ(P,β)` in place of `S`. For flat `R`-algebras show that canonical and standard equivalences coincide. This gives standard objectwise agreement also in the unbounded setting under flatness [Ch, Theorems 8.5 and 9.5].

First prove `factor_of_agreement_on_regular` over left Noetherian rings. Two given bounded equivalences agreeing on the regular stalk and its endomorphisms differ by precomposition with a pseudo-identity. For the bounded proof over a field obtain `(P,β)` by restriction to perfect complexes. Construct `S` by T3.0c. For either proof the residual autoequivalence fixes the regular stalk compatibly with its endomorphisms. Test cohomology against that stalk to obtain t-exactness. Extend the isomorphism on the regular module to free modules and then to the heart by presentations. Use finite presentations in the bounded case. Prove that this gives a pseudo-identity after conjugation. For bounded complexes use induction on brutal truncations [CY, Proposition 3.7]. For unbounded complexes establish the extension to one-sided complexes by the homotopy colimits and limits of the truncations, then glue across degree zero [Ch, Theorem 6.3, Proposition 6.5 and Lemma 8.1]. Include the telescope triangles and the comparison with the original complex using exact coproducts and products of modules. Only the separate object isomorphisms are required to conjugate the action on morphisms.

For uniqueness prove that isomorphisms of tilting pairs intertwining `β` induce isomorphic canonical functors [Ch, §7 and Theorem 8.4]. Given a homotopy equivalence `L → L′` of projective representatives, form the DG algebra of upper triangular endomorphisms of its cone `C`. The kernels of the two diagonal projections are acyclic by the contractibility of `C`. Compare the induced actions after truncating this algebra. The connecting map of `0 → L′ → C → L[1] → 0` gives the required derived bimodule isomorphism over the common algebra [Ch, Lemma 7.1 and Remark 7.2]. The original homotopy equivalence need not be linear over it. For a standard autoequivalence fixing the regular stalk with its endomorphisms, truncate its bimodule complex to degree-zero cohomology. This gives the regular bimodule with both actions, hence the identity triangle functor. Apply this argument to `S₂⁻¹ ∘ S₁` for two standard factors `S₁,S₂`. In the flat case compare the tensor realization of T3.0c with any standard equivalence giving the same pair. Objectwise agreement alone makes no uniqueness assertion about arbitrary functors.

*Needs:* §§T3.0a–T3.0c. DGAInfinity §§1.3, 5.1, 6.1. Mathlib shift-compatible natural transformations, truncations, products and coproducts.

### T3.0e Nonstandard triangle equivalences

For each row below let `A = k[x]/(xᴺ)`. On `K^{−,b}(proj A) ≃ Dᵇ(A-mod)` take the identity on every object and morphism and the shift comparison `ξ_M = (1+a) id_{M[1]}`. For shift `n ∈ ℤ` multiply the usual comparison by the unit `(1+a)ⁿ` and check the shift laws. Prove that this is a triangle autoequivalence, and that neither it nor its restriction to `Kᵇ(proj A)` is standard. Here standard on perfect complexes means triangle-isomorphic to the restriction of a two-sided tilting equivalence.

| Algebra | Element and source |
| --- | --- |
| `𝔽₂[x]/(x³)` | `a = x` [HXZ, Theorem 4.4 and Example 4.6] |
| `k[x]/(x⁷)` over every field | `a = x⁵` [JZ, Theorem 1.2] |

Establish the projective model by bounded-above finite projective resolutions and K-projectivity. Work first with bounded complexes of finite free modules, using that finite projectives over these local rings are free. Separate exactness from the obstruction to standardness.

1. **Exactness.** For each map `f : C → D` produce `g : D → C` with `fgf = af` up to homotopy. Use the perfect pairing of opposite Hom spaces given by composition, supertrace and the coefficient of `x^{N−1}`. Prove nondegeneracy by pairing the Hom complexes degreewise and passing to cohomology. Under this pairing the transpose of `g ↦ fgf` has the same formula. For `fhf = 0` the endomorphism `z = hf` has null-homotopic square. The trace assertion below implies that `af` annihilates this kernel, proving existence of `g` [HXZ, Proposition 4.1 and Lemma 4.3] [JZ, Lemma 3.5].

   Extend the equations for a chain map `g` and a homotopy to bounded-above complexes. Any finite subsystem is solved by truncating brutally below all degrees involved. In bases these are linear equations over `k`, each involving finitely many unknowns. Extend the linear functional assigning each coefficient row its prescribed right side from their span to the free vector space on the unknowns. For a triangle with last arrow `w : Z → C[1]`, take `wgw = aw`. The automorphism `1 − (1+a)⁻¹gw` of `Z` fixes the incoming arrow and carries the triangle to the one with last arrow `(1+a)w`. Indeed `(gw)² = a(gw)`, so `gw` is nilpotent.
2. **Trace assertion.** Show `[x] str(z) = 0`, where `[x]` extracts the coefficient of `x`. For `N = 3` use `[x²] str(z²) = [x] str(z)` over `𝔽₂` and homotopy invariance. For `N = 7` use the weighted matrix argument of [JZ, Lemmas 3.1–3.2]. Here is an integral-weight deduction for this case. Write `z² = dh + hd`, take `Γ` to act by parity `(−1)ⁱ`, and lift `d + tΓz − t²h` entrywise to a polynomial matrix `L` over `k[x,t]` preserving the three block degrees. The square has entries in `(x⁷,t³)`. Set `x = s⁸`, `t = s¹⁸` and `W = s⁻²⁷ L(s⁸,s¹⁸)`. Then `W²` has polynomial entries. For matrix size `r` the lattice `k[s]ʳ + W k[s]ʳ` is finite free, spans `k(s)ʳ` and is `W`-stable. Thus `tr(W) ∈ k[s]`. In `tr(L(s⁸,s¹⁸))` the degree-26 coefficient must vanish. It is exactly `[x] str(z)`.
3. **Obstruction.** Standardness would give a triangle isomorphism `η : (Id,ξ) ≅ (Id,id)` by T3.0d, using the regular bimodule argument also on perfect complexes. Normalize its component on `A` to one. On `Dⱼ = cone(xʲ)[−1]` in degrees `0,1` write its components as `(uⱼ,vⱼ)`. The chain condition gives `u₁ ≡ v₁ mod x^{N−1}`. Naturality for `(x,1) : Dⱼ₊₁ → Dⱼ` propagates this congruence through `j = N−1`, since the difference of the two naturality composites is null-homotopic and its components have the form `(x^{j+1}h,xʲh)` for some `h`. Thus `x((uⱼ−vⱼ)−(uⱼ₊₁−vⱼ₊₁)) = 0`. For `D = D_{N−1}` apply naturality to the projection `D → A` and inclusion `A → D[1]`. Shift compatibility gives `u_{N−1} ≡ 1` and `(1+a)v_{N−1} ≡ 1` modulo `x^{N−1}`, impossible for `a = x^{N−2}`. The prototype `truncatedPolynomial_shift_twist` distinguishes the two shift structures explicitly.

*Needs:* §§T0.0b, T3.0b, T3.0d. Mathlib mapping cones, chain homotopies, matrix trace, finite-dimensional duality and free modules over principal ideal domains.

### T3.1 Derived tensor and Hom for Artin bimodules

Let `U` be an `R`-central `(A,B)`-bimodule finite over `R`, where `A` and `B` are Artin `R`-algebras.

1. Use the outer actions, ordinary adjunction `U ⊗_B − ⊣ Hom_A(U,−)` and associator of NoncommutativeFlatness §0.7. Compare the left-module convention with the right-DG-module adjunction `TauCeti.DGBimoduleCat.tensorInternalHomAdjunction`. Regard a left `B`-module as a right `Bᵒᵖ`-module and `U` as a `(Bᵒᵖ,Aᵒᵖ)`-bimodule in degree zero. On modules the tensor comparison sends `n ⊗ u` to `u ⊗ n`. Identify the Hom actions under this comparison and prove naturality in bimodule isomorphisms and compatibility with composition of bimodules.
2. Over the commutative ground ring `R`, transport the derived bimodule tensor–Hom adjunction of DGAInfinity §5.1, including its unit and counit, along its degree-zero comparison for `Bᵒᵖ` and `Aᵒᵖ`. With the actions of item 1 this gives `U ⊗ᴸ_B − ⊣ RHom_A(U,−)` on derived categories of left modules. Prove natural comparison isomorphisms with the ordinary complex computations. A bounded-above projective resolution `P → N` computes the tensor as `U ⊗_B P`, and a bounded-below injective resolution `M → I` computes the Hom as `Hom_A(U,I)`. Where these computations apply, check their compatibility with the unit and counit of §5.1.
3. For inputs with finitely generated cohomology concentrated in degrees `[a,b]`, prove that derived tensor has finitely generated cohomology in `[a−d,b]` when `d = pd(U_B)` is finite. Derived Hom has finitely generated cohomology in `[a,b+e]` when `e = pd_A U` is finite. For modules in degree zero, forget the outer action to calculate the bounds. Compute Tor using a length-`d` projective resolution of the right module `U_B`, and Ext using a length-`e` projective resolution of the left module `U` [W94, Theorems 2.7.2 and 2.7.6]. The output module structures come from the derived bifunctors. The nonzero degrees lie in `[−d,0]` and `[0,e]`, respectively. Finitely generated projective resolutions give terms finite over the Artinian base. For a complex `X`, the truncation triangle adding `Hʲ(X)[−j]` shifts these intervals by `j`. Its long exact cohomology sequence preserves finite generation and gives the stated bounds by induction. When both dimensions are finite, restrict the adjunction to the bounded derived categories of finitely generated modules.

*Needs:* §T0.0d. NoncommutativeFlatness §0.7. DGAInfinity §§1.3, 5.1. DerivedModuleAlgebra §0.I.1.

### T3.2 Tilting bimodule

For classical tilting `T`, put `E = End_A(T)` and `B = Eᵒᵖ`. Use the right action `t · op(f) = f(t)`. The left `B`-action on `Hom_A(T,M)` is precomposition, `op(f) · h = h ∘ f`. Show `B` is finite over `R` by realizing `E` inside `Hom_R(T,T)`, which embeds in a finite power of `T` by evaluation on a finite set of `R`-generators. The signature file proves `isNoetherianRing_opEnd` for every finitely generated `T` using the finite-Hom instance from `TauCeti.RingTheory.Noetherian.LinearMap` and passing to the opposite algebra. Together with `IsNoetherianRing.of_finite R A` this supplies the Noetherian instances for the two finite-module categories. The finite `R`-generators of `T` also generate on either algebra side. The left projective dimension is finite by T2.1.

To bound the right projective dimension, take the finite `add T`-coresolution of `A`. Write its short exact pieces as `0 → Cᵢ → Tᵢ → Cᵢ₊₁ → 0` with `C₀ = A` and last kernel `Cₘ = Tₘ`. Each `Tᵢ ∈ add T` has vanishing positive Ext into `T` by self-orthogonality. Downward induction from `Cₘ`, using `Ext^q_A(Cᵢ,T) ≅ Ext^(q+1)_A(Cᵢ₊₁,T)` for `q > 0`, gives positive Ext vanishing for every kernel. Applying `Hom_A(−,T)` therefore yields an exact resolution ending in `Hom_A(A,T) ≅ T`. Its terms `Hom_A(Tᵢ,T)` are summands of finite powers of `E`, projective as right `B`-modules via postcomposition. Thus T3.1 applies on both sides. [Miy86, §1.]

    T ⊗ᴸ_B −  ⊣  RHom_A(T,−)

Identify the unit on `B` with right multiplication on `T` under `B ≅ Hom_A(T,T)` as left `B`-modules, and the counit on `T` with evaluation. Prove compatibility with replacing `T` by another additive generator of `add T` via the Morita equivalence of their endomorphism algebras.

*Needs:* §§T2.1, T3.1. ArtinAlgebras §7.1.

### T3.3 Equivalence and ordinary-module restrictions

For a classical tilting module `T` over an Artin algebra `A`, apply the stalk criterion and T3.0a with `P = T[0]` and `B = End_A(T)ᵒᵖ`. Identify the resulting equivalence and its inverse, including the adjunction maps, with the pair of T3.2. In particular obtain

    T ⊗ᴸ_B − : Dᵇ(B-mod) ≃ Dᵇ(A-mod) : RHom_A(T,−).

Use a finite projective resolution `L → T` in nonpositive degrees. With `Γ = End_A•(L)`, the augmentation is `τ≤0 Γ`-linear for the action on `T` through `H⁰Γ`. Degree-zero cycles act on the quotient `H⁰L`, and negative degrees act trivially there. For a K-injective target `I`, precomposition gives a natural quasi-isomorphism of right `τ≤0 Γ`-modules

    Hom_A•(T,I) → Hom_A•(L,I).

This identifies the derived Hom functor with the inverse in T3.0a after restriction of scalars. Use uniqueness of left adjoints with their units and counits to compare tensor, then T3.0b and the bounds of T3.1 to restrict the pair. This argument uses the actual bimodule `T` over any Artinian base, independently of the flatness hypotheses for lifting a general complex. The signature `boundedTiltingEquivalence` records the triangle equivalence and the image of `B[0]`. For the historical module case see [Ha88, Chapter III, §2] and [CPS86].

For `M ∈ T^⊥`, identify `RHom_A(T,M)` naturally with `Hom_A(T,M)[0]`. The long exact Ext sequence proves exactness of `Hom_A(T,−)` on short exact sequences in `T^⊥`. Transport the restriction along the Morita comparison of T3.2. The identification of filtered essential images and of the Ringel-dual order belongs to StratifiedAlgebras.

*Needs:* §§T2.1, T3.0a–T3.0b, T3.1–T3.2. DGAInfinity §5.1. DerivedModuleAlgebra §0.I.1.

### T3.4 Concentration in one degree and Miyashita equivalences

Let `G : Dᵇ(𝒜) ≃ Dᵇ(ℬ)` be a triangle equivalence of bounded derived categories of abelian categories, with inverse `F`. Put `Gᵢ(M) = HⁱG(M[0])` and `Fᵢ(N) = H⁻ⁱF(N[0])` for `i ∈ ℤ`. Use the full subcategories

    𝓔ᵢ = {M | Gⱼ(M) = 0 for all j ≠ i},
    𝓣ᵢ = {N | Fⱼ(N) = 0 for all j ≠ i}.

Prove that each class is closed under extensions, finite sums and summands. Distinct classes on the same side intersect only in zero objects. Prove exact equivalences for the inherited short exact sequences

    Gᵢ : 𝓔ᵢ ≃ 𝓣ᵢ : Fᵢ.

Indeed `G(M[0]) ≅ Gᵢ(M)[−i]` naturally on `𝓔ᵢ` by truncation. Applying `F` gives `F(Gᵢ(M)[0]) ≅ M[i]`. Do the same in the other direction and check that the induced unit and counit agree with those of the shifted equivalence. Use the cohomology sequences to check exactness. The same argument works for unbounded derived categories. The prototypes `stalkCohomology`, `concentrationClass` and `concentrationEquivalence` use signed cohomological degrees, hence `−i` for the inverse.

**Miyashita's theorem.** Take any ring `A` and a module `T` satisfying T0.0c with `pd_A T ≤ d`. Set `B = End_A(T)ᵒᵖ`. For `F : D(B) ≃ D(A)` normalized by `T[0]` and the given right action, and `G` its inverse, identify the equivalences on all left modules for `0 ≤ i ≤ d` as

    Extⁱ_A(T,−) : 𝓔ᵢ ≃ 𝓣ᵢ : Torᵢᴮ(T,−).

Thus `𝓔ᵢ` is defined by vanishing of `Extʲ_A(T,M)` and `𝓣ᵢ` by vanishing of `Torⱼᴮ(T,N)` in every nonnegative degree `j ≠ i`, including degree zero when `i > 0`. Outside the interval the classes consist of zero objects. See [Miy86, Theorem 1.16] and [MPT, Proposition 1.3].

For the identification compute `Gᵢ(M)` by maps from `T[0]` to `M[i]`. Precomposition supplies the left `B`-action. Restrict to bounded derived categories of all modules by T3.0b. The bounds for `G` on stalks are `[0,d]`, so on bounded complexes `G` carries degrees `[a,b]` into `[a,b+d]`. By t-structure orthogonality and adjunction in both directions, `F` carries stalks into `[−d,0]`. Hence `F₀` is right exact. Its values on free modules and their maps are those of `T ⊗_B −` by preservation of coproducts and the specified action on the regular module. Extend by presentations. The higher `Fᵢ` vanish on projectives, so dimension shifting gives their natural identification with Tor, respecting connecting maps and the outer `A`-action. This argument uses ordinary modules over arbitrary rings.

When both rings are left Noetherian restrict to finite modules by T3.0b. For Artin algebras compare with T3.3 and use `miyashitaExtClass` for the finite source. To identify the vanishing classes alone, `concentrationClass_eq_miyashitaExtClass` needs just an isomorphism of the image of the regular stalk with `T[0]`. Identify `𝓔₀ = T^⊥` and the image of its Hom functor with `𝓣₀`. For `d = 0` recover Morita equivalence on the whole module categories.

*Needs:* §§T0.0c, T3.0a–T3.0b, T3.3. NoncommutativeFlatness §§0.7, 1.1–1.3. Mathlib truncations, cohomology and Ext.

### T3.5 Two-term tilting complexes and torsion pairs

Keep the notation of T3.4. First assume only that `G` takes stalks into degrees `[0,1]` in the bounded setting. Show that `F` takes stalks into `[−1,0]`. Prove that `(𝓔₀,𝓔₁)` and `(𝓣₁,𝓣₀)` are torsion pairs, in torsion and torsion-free order. For each pair `(𝒳,𝒴)` prove `Hom(𝒳,𝒴) = 0` and construct functorial short exact torsion sequences. Deduce that each class is the corresponding degree-zero orthogonal of the other. With `M ∈ 𝒜` and `N ∈ ℬ` they are

    0 → F₀G₀(M) → M → F₁G₁(M) → 0,
    0 → G₁F₁(N) → N → G₀F₀(N) → 0.

Apply `F` to the truncation triangle with ends `G₀(M)[0]` and `G₁(M)[−1]`. The outer cohomology groups in degrees `−1` and `1` vanish by exactness and the two amplitude bounds. This puts `Gᵢ(M)` in `𝓣ᵢ`. Taking degree zero gives the first sequence. Apply `G` to the truncation with ends `F₁(N)[1]` and `F₀(N)[0]` for the second. Check Hom-orthogonality by transporting to negative Ext. Record both orthogonal equalities and both sequences in `torsionTheories_of_twoTerm`.

**Hoshino–Kato–Miyachi.** For any ring `A` take a tilting complex `P = (P⁻¹ → P⁰)` of finite projectives. Set `B = End_D(A)(P)ᵒᵖ`, `U = H⁰(P)` and `V = H¹(Hom_A•(P,A))`. Use the induced `A–B` and `B–A` actions on cohomology. For the equivalence `F : D(B) ≃ D(A)` of T3.0a and its inverse `G` prove the natural identities [HKM, §§3–4, Theorem 4.4]

    G₀ = Hom_A(U,−),     G₁ = V ⊗_A −,
    F₀ = U ⊗_B −,        F₁ = Hom_B(V,−).

Compute `G` on stalks by the two-term Hom complex, using the dual of each finite projective term for the cokernel. Compute `F₀` by free presentations as in T3.4. Identify `F₁(N)` with maps from `G(A[0])[1]` to `N[0]`, hence with maps from `V` to `N`, compatibly with the `A`-action. In particular `(𝓔₀,𝓔₁) = (ker G₁,ker G₀)` and `(𝓣₁,𝓣₀) = (ker F₀,ker F₁)`. Deduce the two torsion pairs and both equivalences on all modules, then on finite modules when both rings are left Noetherian.

*Needs:* §§T3.0a–T3.0b, T3.4. NoncommutativeFlatness §0.7. Mathlib `CategoryTheory.Abelian.TorsionTheory`.

**Check.** Take `P = Ae₁[0] ⊕ Ae₂[1]` over `A = k × k`. The two classes on the `A`-side are the modules supported on the first and second factor respectively. The first torsion sequence is the direct sum decomposition by the two idempotents, with the first factor as subobject.

### T3.6 The Brenner–Butler theorem

For a module `T` as in T3.4 with `pd_A T ≤ 1`, take its two-term projective resolution. With `B = End_A(T)ᵒᵖ`, specialize T3.5 to obtain the torsion pairs

    (𝓔₀,𝓔₁) = (Gen∞ T, ker Hom_A(T,−)),
    (𝓣₁,𝓣₀) = (ker(T ⊗_B −), ker Tor₁ᴮ(T,−)).

Here `Gen∞ T` means quotients of arbitrary coproducts of `T`. Prove `𝓔₀ = Gen∞ T` using the length-one coresolution of `A` and projective dimension at most one. For `A` left Noetherian, restrict this source torsion pair to finitely generated modules (`brennerButler_torsion`). The trace of `T` in a finitely generated `M` is finitely generated as a submodule. Each generator lies in the sum of finitely many images of `T`, so the trace is a quotient of a finite sum of copies of `T`. The quotient of `M` by the trace is again finitely generated. Compare with T2.2 in the Artin case.

Prove the two exact equivalences [BB] [MPT, Proposition 1.2]

    Hom_A(T,−) : 𝓔₀ ≃ 𝓣₀ : T ⊗_B −,
    Ext¹_A(T,−) : 𝓔₁ ≃ 𝓣₁ : Tor₁ᴮ(T,−).

Identify the maps in the functorial sequences

    0 → T ⊗_B Hom_A(T,M) → M → Tor₁ᴮ(T,Ext¹_A(T,M)) → 0,
    0 → Ext¹_A(T,Tor₁ᴮ(T,N)) → N → Hom_A(T,T ⊗_B N) → 0.

The first inclusion is evaluation with image the trace of `T` in `M`. The last projection is the adjunction unit sending `n` to `t ↦ t ⊗ n`. Verify these descriptions on the degree-zero restrictions by naturality of the adjunction, and identify the complementary maps by truncation. Deduce vanishing of the mixed composites `FᵢGⱼ` and `GᵢFⱼ` for `i ≠ j` in `{0,1}`. When both rings are left Noetherian, restrict the equivalences and both functorial sequences to finite modules as in T3.4.

*Needs:* §§T0.0c, T2.2, T3.4–T3.5. NoncommutativeFlatness §0.7.

### T3.7 The transported heart and the HRS tilt

In the setting of T3.5 compare the torsion sequences with the universal ones for torsion pairs. The torsion subobject is right adjoint to the inclusion of the torsion class, and the torsion-free quotient is left adjoint to the inclusion of the torsion-free class.

Identify `F(ℬ)` in `Dᵇ(𝒜)` with the Happel–Reiten–Smalø heart `⟨𝓔₁[1],𝓔₀⟩`. Prove `mem_tiltedHeart_iff`. Its objects are exactly the complexes with cohomology in degrees `−1,0` belonging respectively to `𝓔₁,𝓔₀`. One implication follows from T3.5 applied to `N ∈ ℬ`. For the converse apply `G` to the truncation triangle

    H⁻¹(K)[1] → K → H⁰(K)[0] → H⁻¹(K)[2].

Both outside terms before the connecting map go to stalks in degree zero. Compare the transported exact structure with the heart structure by the short exact sequence and triangle correspondence. Identify `(𝓣₁,𝓣₀)` with `(𝓔₁[1],𝓔₀)`. This is the heart of the tilt `t⁺` shifted by `[1]` in the supplier conventions [HRS, Chapter I, Proposition 2.1].

For T3.6 this identifies `B-Mod` with the heart for `(Gen∞ T, ker Hom_A(T,−))`. Prove the finite version as well. In the two-factor example of T3.5 precisely the second factor shifts by `[1]`. For the regular stalk the tilted heart is the original heart.

*Needs:* §§T3.5–T3.6. EtaleDualityAndPerverseSheaves §2.3. BridgelandStability §7.1.

### T3.8 Derived equivalence and module classes for cotilting

For a classical cotilting complex `Q` over an Artin algebra `A`, put `B = End(Q)ᵒᵖ`. This is again an Artin algebra by finiteness of Hom between bounded complexes of finite injectives. Apply T3.0a and T3.0b to `P = DQ` over `Aᵒᵖ`, with `End(P)ᵒᵖ ≅ Bᵒᵖ`. Write `F′ : Dᵇ(Bᵒᵖ-mod) ≃ Dᵇ(Aᵒᵖ-mod)` for the resulting equivalence and `G′` for its inverse. Construct the mutually inverse triangle equivalences

    Fᶜ = D F′ D : Dᵇ(B-mod) ≃ Dᵇ(A-mod),
    Gᶜ = D G′ D : Dᵇ(A-mod) ≃ Dᵇ(B-mod).

Use biduality to identify `Fᶜ(D(B_B)[0]) ≅ Q` compatibly with the endomorphism identification. Show that the equivalence restricts to bounded complexes of finite injectives by comparing thick closures.

For `Q = C[0]` use T3.3–4 with `T = DC`. Write `𝓔′ᵢ, 𝓣′ᵢ` for the finite Miyashita classes of `T` over `Aᵒᵖ, Bᵒᵖ` respectively. Define `𝓔ᶜᵢ = {M | DM ∈ 𝓔′ᵢ}` and `𝓣ᶜᵢ = {N | DN ∈ 𝓣′ᵢ}`. For `0 ≤ i ≤ id C` prove the natural inverse equivalences

    H⁻ⁱ Gᶜ ≅ D Extⁱ_{Aᵒᵖ}(DC,D−) : 𝓔ᶜᵢ ≃ 𝓣ᶜᵢ,
    Hⁱ Fᶜ ≅ D Torᵢ^{Bᵒᵖ}(DC,D−) : 𝓣ᶜᵢ ≃ 𝓔ᶜᵢ.

Here cohomology functors are evaluated on stalks. Identify the source condition with `Extʲ_A(M,C) = 0` for all nonnegative `j ≠ i` by duality. For `id C ≤ 1` dualize both functorial torsion sequences of T3.6, obtaining the torsion pairs `(𝓔ᶜ₁,𝓔ᶜ₀)` and `(𝓣ᶜ₀,𝓣ᶜ₁)` in that order. Identify `𝓔ᶜ₀` with the submodules of finite sums of `C` by dualizing the generation criterion.

*Needs:* §§T0.0e, T2.1–T2.2, T3.0a–T3.0b, T3.3–T3.4, T3.6. ArtinAlgebras §2.2.

## Layer 4: Rejective subcategories

### T4.1 Adjoints and approximations

In an additive category define a right rejective full additive subcategory by a right adjoint to inclusion with monic counit. Define left rejectivity using a left adjoint with epic unit. Prove equivalence with the existence, for every object, of a monic right approximation or an epic left approximation respectively. Use `ObjectProperty.isRightRejective_iff_forall_exists_isRightApproximation_and_mono` for the native full-subcategory inclusion. Construct the adjoints from the unique factorization and prove invariance under additive equivalence and duality. Monic and epic refer to the stated ambient category. [Tsu, Definition 3.11 and Proposition 3.12.]

*Needs:* §T1.1. Mathlib adjunctions. Tau Ceti `ObjectProperty.IsRightRejective`.

### T4.2 Factorization ideals and total rejective chains

For an additive, replete, summand-closed subcategory `𝒞′` represented by `P`, use `I = CategoryTheory.ObjectProperty.factorIdeal P` and `I.Quotient`. The lemma `ObjectProperty.mem_factorIdeal_iff` identifies ideal membership with a single factorization through `𝒞′` under its nonemptiness and binary-product closure hypotheses. In a Krull–Schmidt category define cosemisimplicity by vanishing of the radical of this quotient. For a chain `𝒞 = 𝒞₀ ⊋ ⋯ ⊋ 𝒞ₙ = 0`, define total right rejectivity by requiring each term to be right rejective in the original ambient category and cosemisimple in the preceding term; give the dual definition and distinguish it from rejectivity only inside successive terms. Prove equivalence transport and the following criterion: `𝒞′` is cosemisimple in `𝒞` precisely when `I(Y,X) = rad_𝒞(Y,X)` for every indecomposable `X` outside `𝒞′` and every `Y ∈ 𝒞`. [Tsu, Definition 3.17 and the remark following it, Definition 3.19.]

*Needs:* §T4.1. ArtinAlgebras §0.6. StablePeriodicCurved §§0.1–0.2.

## Worked examples and nonexamples

- For `add M`, construct approximations using generators of the finite Hom modules and remove redundant summands. For projectives, identify the right minimal approximations with projective covers.
- For `T = A`, compute `T^⊥ = A-mod`, `⊥(T^⊥) = proj A`, and the induced Morita/derived equivalence. Check the `n = 0` instance of T2.3.
- For `A = k[ε]/(ε²)`, the nonprojective simple from the T2.2 check has infinite projective dimension. It also distinguishes Auslander–Reiten resolving from the stronger finite-resolution condition.
- For the path algebra of `1 → 2` over a field, with the arrow acting from vertex 1 to vertex 2, take `P₁ = (k → k)` with identity map, `P₂ = S₂` and `T = P₁ ⊕ S₁`. The sequence `0 → P₂ → P₁ → S₁ → 0` gives a projective resolution of `S₁` and, after adjoining the identity of `P₁`, a coresolution `0 → A → P₁² → S₁ → 0`. For `M = (M₁ → M₂)`, compute `Ext¹(S₁,M) = coker(M₁ → M₂)`. Thus `T^⊥ = add T` and `⊥(T^⊥) = A-mod`. The inclusion `S₂ → P₁` and `0 → S₂` are minimal left and right `add T`-approximations. The quotient `P₁ → S₁` gives the arrow from the summand labelled `S₁` to that labelled `P₁` in the opposite endomorphism algebra. Verify that the two-term projective representative of `T[0]` has cohomology only in degree zero and compare its support with that of the two-factor example of T0.0b. For T3.6 compute `𝓔₀ = add T`, `𝓔₁ = add S₂` in finite modules. The first torsion sequence for `M` has subrepresentation `(M₁ → im(M₁ → M₂))` and quotient supported at vertex 2.
- For the path algebra of `1 → 2 → 3` modulo the length-two path take `T = DA = S₁ ⊕ P₁ ⊕ P₂`. The exact sequence `0 → P₃ → P₂ → P₁ → S₁ → 0` serves both as a projective resolution of `S₁` and as an injective coresolution of `P₃`. Adjoin the identities on `P₁,P₂` to obtain a coresolution of `A`. Injectivity gives self-orthogonality. Compute `Ext²_A(S₁,S₃) ≅ k` and `Hom_A(T,S₂) ≅ k ≅ Ext¹_A(T,S₂)`. Thus `T` is tilting of projective dimension two, and the simple `S₂` belongs to no `𝓔ᵢ`. It cannot have a filtration with all factors in Miyashita classes [MPT, Example 1.4].

*Needs:* §§T0.0b–T0.0c, T1.1, T2.1–T2.3, T3.3–T3.6. QuiverRepresentations §§0.1, 1.1, 4.1.

## Scope and ownership

Large cotilting and cosilting theory with arbitrary products lie outside this roadmap. This roadmap owns classical cotilting complexes, their stalk criterion and dual equivalences, tilting objects, one-sided tilting complexes, the stalk comparison, Rickard's criterion for rings, two-sided realizations, pseudo-identity factorizations and the two nonstandard examples. It also owns the concentration equivalences, the two-term torsion pairs, the Brenner–Butler and Miyashita theorems, approximation theory, cotilting and rejective subcategories. DGAInfinity owns DG Morita theory. StratifiedAlgebras uses T2 for characteristic modules, T3.1 for the derived functors in recollements and T3.3 for the module equivalence. Characteristic tilting modules, standard and proper filtrations, Ringel duality, stratified finitistic-dimension bounds, strong heredity-chain recognition, and integral and semi-infinite tilting theory are outside this roadmap.

Higher filtration theory beyond the counterexample, large tilting modules, tilting theory in arbitrary exact categories, classification and mutation of tilting complexes, derived Picard groups, silting, `τ`-tilting and cluster tilting are outside this scope. Cellularity, graded/Koszul highest weight theory, highest weight covers, double-centralizer theory and exact Borel subalgebras are also outside this roadmap.

## Exact supplier contracts

### From Mathlib and Tau Ceti

For T0.0a use `Mathlib.CategoryTheory.Triangulated.Generators` for the classical generator and the universal property of its thick closure. For T0.0b use `TauCeti.Algebra.Homology.ModuleCat.Perfect.Basic` for `TauCeti.DerivedDeRham.IsPerfect`, and `TauCeti.Algebra.Homology.ModuleCat.DerivedCategory.Generator` for the additive Hom–cohomology isomorphism at the regular stalk. T0.0d uses the native bounded derived category, the bounded stalk functor of `TauCeti.Algebra.Homology.DerivedCategory.Bounded.Basic` and `DerivedCategory.Bounded.perfect_iff` of `TauCeti.Algebra.Homology.DerivedCategory.Perfect`. Apply the latter in `FGModuleCat A`. In `ModuleCat A` its bounded projective models can have infinitely generated terms. The inclusion of finite modules gives `FGModuleCat.extLinearEquiv` in `TauCeti.Algebra.Category.FGModuleCat.Ext.Comparison` over left Noetherian rings.

For T0–T2 use `CategoryTheory.ObjectProperty`, its native full subcategory, `TauCeti.additiveClosure`, Mathlib's `hasFiniteResolution`, `hasFiniteResolutionOfLength` and projective and injective dimensions. Use the two degreewise and positive Ext perpendiculars of `TauCeti.CategoryTheory.Exact.ExtOrthogonal`. The files `TauCeti.CategoryTheory.ObjectProperty.Approximation`, `Approximation.Wakamatsu`, `Resolving.Basic` and `Rejective` in that namespace supply the approximation predicates, Wakamatsu's lemma, the Auslander–Reiten closure conditions and the monic approximation criterion. Use `TauCeti.CategoryTheory.Minimal` for minimality. T1.2 compares the resolving condition with `TauCeti.ExactStructure.IsResolving`.

For T3.1 use `TauCeti.DGBimoduleCat.tensorInternalHomAdjunction` in `TauCeti.Algebra.Homology.DG.Bimodule.TensorProduct.Adjunction` for the adjunction before localization. For T4.2 use `CategoryTheory.ObjectProperty.factorIdeal` in `TauCeti.CategoryTheory.Preadditive.MorphismIdeal.FactorThrough` and `I.Quotient` and `TauCeti.MorphismIdeal.lift` in `MorphismIdeal.Basic`.

T3.0d–e use `Mathlib.CategoryTheory.Shift.CommShift` with explicit source and target shift structures. T3.4–7 use `DerivedCategory.homologyFunctor` on stalks and the Ext comparison above. For `CategoryTheory.Abelian.TorsionTheory` in `Mathlib.CategoryTheory.Abelian.TorsionTheory.Basic` the defining equalities concern the two orthogonals. Supply the actual short exact sequences as well.

### From ArtinAlgebras

[ArtinAlgebras](../ArtinAlgebras/README.md), Layers 0–2, supplies Krull–Schmidt, local endomorphism and Fitting arguments, projective covers, injective envelopes and Artin duality. Layers 3–4 supply the relative Ext and almost split infrastructure used in T1.4. Layer 7 supplies Morita equivalence and homological dimensions. This roadmap supplies the approximation/tilting theory that ArtinAlgebras excludes, and does not feed it back as a prerequisite for those foundations.

### From NoncommutativeFlatness

[NoncommutativeFlatness §0.7](../../NoncommutativeFlatness/README.md#07-rings-the-balanced-tensor-product) specifies the outer actions, associator and ordinary module adjunction. Its `Suggested.lean` names the adjunction target `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`. T3.1 takes these as inputs for its side comparison and derived restriction. T3.4–6 use the balanced tensor product, the actions on ring Tor, connecting morphisms and balance in §§0.7, 1.1–1.3. Start from `TauCeti.BalancedTor` in `TauCeti.Algebra.Homology.BalancedTor.Basic` over `ℤ`. Identify the outer action by naturality before comparing with cohomology.

### From EtaleDualityAndPerverseSheaves and BridgelandStability

[EtaleDualityAndPerverseSheaves](../../EtaleDualityAndPerverseSheaves/README.md) §2.3 supplies torsion sequences as part of a torsion theory and the tilt `t⁺` of a t-structure. [BridgelandStability](../../BridgelandStability/README.md) §7.1 supplies the comparison with Mathlib, uniqueness and adjoints, and the shifted heart `heart(t⁺)[1]`. T3.7 identifies this heart with the essential image of the module category under the given equivalence.

### From DGAInfinity

[DGAInfinity §5.1](../../DGAInfinity/README.md#51-derived-categories-of-dg-and-a-modules) supplies derived tensor via semi-free resolutions, derived Hom, their adjunction with its unit and counit, and the degree-zero comparison identifying the derived category of right DG modules over an ordinary ring `S` with `DerivedCategory (ModuleCat Sᵒᵖ)`. T3.1 transports this pair to left modules over the Artin algebras, compares the bounded projective and injective computations, and proves the finiteness and amplitude bounds.

[DGAInfinity](../../DGAInfinity/README.md) §§1.3–1.4 supply DG Hom, evaluation and endomorphism algebras. Sections 5.4–5.5 identify the Yoneda image, the perfect envelope and the compact objects. Sections 6.1 and 6.4 supply invariance under quasi-equivalences and the equivalence for a compact generator. T3.0 compares perfect objects across the degree-zero equivalence. T3.0a carries the generator and its endomorphisms through the truncation zigzag. T3.0c proves the K-flat comparison with the semi-free tensor of §5.1 for one-sided DG modules, applies the invertible bimodule criterion of §6.3 and proves the flat-base lift. T3.0d compares canonical equivalences by restriction and extension along the two DG quasi-isomorphisms. T3.3 compares the resulting Hom functor with the stalk computation.

### From DerivedModuleAlgebra

[DerivedModuleAlgebra](../../DerivedModuleAlgebra/README.md) §1.E.0 supplies bounded finite projective models and their closure under shifts, cones and retracts over arbitrary rings. Section 0.I.1 supplies the K-injective replacements and comparisons for T3.1 and T3.3. Section 0.2 gives the commutative analogue of the tensor criterion proved in T3.0c for DG algebras.

### From GrothendieckEulerForms

[GrothendieckEulerForms](../../GrothendieckEulerForms/README.md) §§0.5, 3.1–3.2 supply induced exact structures for T1.4 and the resolution and resolving-subcategory comparisons for T0.2 and T1.2.

### From StablePeriodicCurved

[StablePeriodicCurved](../../StablePeriodicCurved/README.md) §§0.1–0.2 supply the additive quotient by a morphism ideal and the factorization ideal for T4.2.

### From QuiverRepresentations

[QuiverRepresentations](../QuiverRepresentations/README.md) §§0.1, 1.1, 4.1 supply the path algebra, the vertex-space convention and the projective resolution in the arrow example.

## References

- **[AI]** T. Aihara and O. Iyama, *Silting mutation in triangulated categories*, [arXiv:1009.3370v3 (2011), p. 4](https://arxiv.org/pdf/1009.3370v3#page=4). Definition 2.1(b,c) and Example 2.2(a) give the intrinsic definition and its ring specialization.
- **[AH]** H. Abe and M. Hoshino, *Derived equivalences and Gorenstein algebras*, [symposium text, p. 6](https://www.mathsoc.jp/assets/file/sections/algebra/algsympo/algsymp05/AbeHoshino.pdf#page=6). Definition 3.2 and Remark 3.3 give the stalk criterion for right modules. Apply them to the opposite ring. The cancellation argument in T0.0c also gives the length bound.
- **[Ke94]** B. Keller, *Deriving DG categories*, Annales scientifiques de l’École Normale Supérieure 27 (1994), 63–102. [Section 6.3(b)](https://webusers.imj-prg.fr/~bernhard.keller/publ/ddc.pdf#page=21) gives the bimodule composition argument. [Sections 9.1–9.2](https://webusers.imj-prg.fr/~bernhard.keller/publ/ddc.pdf#page=30) give the lifting argument.
- **[Ke06]** B. Keller, *On differential graded categories*, Proceedings of the International Congress of Mathematicians, Madrid 2006, vol. II, 151–190. [Text](https://www.imj-prg.fr/wp-content/uploads/2020/prix/keller2006.pdf). Theorems 3.4, 3.8 and 3.12 give the perfect-category recognition and derived Morita criteria.
- **[KeT]** B. Keller, *Derived categories and tilting*, [lecture notes, §6.1, pp. 20–21](https://webusers.imj-prg.fr/~bernhard.keller/ictp2006/lecturenotes/keller.pdf#page=20). The flat-base formulation distinguishes a one-sided tilting complex from a bimodule realization.
- **[AR]** M. Auslander and I. Reiten, *Applications of contravariantly finite subcategories*, Advances in Mathematics 86 (1991), 111–152. [DOI](https://doi.org/10.1016/0001-8708(91)90037-8). Sections 1 and 5, especially 1.3 and Theorem 5.5, supply the approximation and correspondence foundations.
- **[AS]** M. Auslander and S. O. Smalø, *Almost split sequences in subcategories*, Journal of Algebra 69 (1981), 426–454; addendum 71 (1981), 592–594. Theorem 2.4 and its dual give the existence result in T1.4. [Publisher](https://doi.org/10.1016/0021-8693(81)90214-3).
- **[IZ]** O. Iyama and X. Zhang, *Tilting modules over Auslander–Gorenstein algebras*, Pacific Journal of Mathematics 298 (2019), 399–419. [Publisher PDF](https://msp.org/pjm/2019/298-2/pjm-v298-n2-p06-s.pdf). Theorem 2.1 restates [AR, Theorem 5.5] for finite-dimensional algebras over an algebraically closed field and right modules. Its later `τ`-tilting applications are not targets here.
- **[Bass]** H. Bass, *Finitistic dimension and a homological generalization of semi-primary rings*, Transactions of the AMS 95 (1960), 466–488. In §5, p. 478, Bass defines the little finitistic projective dimension for left modules immediately before Proposition 5.1. [Publisher](https://doi.org/10.1090/S0002-9947-1960-0157984-8).
- **[KRS]** H. Krause, *Krull-Schmidt categories and projective covers*, [arXiv:1410.2822v1](https://arxiv.org/abs/1410.2822v1) (2014), Theorem 4.2 (uniqueness of finite decompositions with local endomorphism rings).
- **[W94]** C. A. Weibel, *An Introduction to Homological Algebra* (1994), Theorems 2.7.2 and 2.7.6 (balancing Tor and Ext). [Publisher](https://doi.org/10.1017/CBO9781139644136).
- **[Ri]** J. Rickard, *Morita theory for derived categories*, Journal of the London Mathematical Society (2) 39 (1989), 436–456. [Publisher PDF](https://londmathsoc.onlinelibrary.wiley.com/doi/pdf/10.1112/jlms/s2-39.3.436). Theorem 6.4 is the derived Morita criterion. For the finite-module restriction compare Proposition 8.1 and [K21, §9.2].
- **[K21]** H. Krause, *Homological Theory of Representations* (2021). [Author text, 15 September 2021](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf). Sections 6.1 and 7.1 support the approximation and cotorsion arguments. Example 9.1.19, Proposition 9.1.20, Theorem 9.2.4, Lemma 9.2.6 and Propositions 9.2.10 and 9.2.13 supply the derived arguments. Apply the right-module statements to the opposite rings.
- **[Miy86]** Y. Miyashita, *Tilting modules of finite projective dimension*, Mathematische Zeitschrift 193 (1986), 113–146. See p. 113 for the tilting conditions and §1 for the two module sides. Theorem 1.16 is the equivalence in T3.4, also stated in [MPT, Proposition 1.3]. [Publisher](https://doi.org/10.1007/BF01163359).
- **[CPS86]** E. Cline, B. Parshall and L. Scott, *Derived categories and Morita theory*, Journal of Algebra 104 (1986), 397–409. Historical background for derived Morita theory. [Publisher](https://doi.org/10.1016/0021-8693(86)90224-3).
- **[Ha88]** D. Happel, *Triangulated Categories in the Representation Theory of Finite Dimensional Algebras*, LMS Lecture Note Series 119 (1988). Chapter III, §2, “The invariance property”, begins on p. 103. [Publisher’s contents](https://assets.cambridge.org/97805213/39223/toc/9780521339223_toc.pdf).
- **[Tsu]** M. Tsukamoto, *Strongly quasi-hereditary algebras and rejective subcategories*, Nagoya Mathematical Journal 237 (2020), 10–38. [DOI](https://doi.org/10.1017/nmj.2018.9); [preprint v3](https://arxiv.org/pdf/1705.03279v3). Definitions 3.11, 3.17 and 3.19 and Proposition 3.12 supply the abstract rejective-category interface. Its strong quasiheredity results are outside this roadmap.
- **[Ri91]** J. Rickard, *Derived equivalences as derived functors*, Journal of the London Mathematical Society (2) 43 (1991), 37–48. [Publisher](https://doi.org/10.1112/jlms/s2-43.1.37). Corollary 3.5 motivates the objectwise comparison. For the bounded formulation use [CY] and [HXZ, §1].
- **[CY]** X.-W. Chen and Y. Ye, *The D-standard and K-standard categories*, [arXiv:1612.06051v2](https://arxiv.org/pdf/1612.06051v2). Proposition 3.7, Definition 3.8, Proposition 5.8 and Lemma 5.9 give the bounded factorization and the test for standard pseudo-identities.
- **[Ch]** X.-W. Chen, *Pre-weight structures, pseudo-identities and canonical derived equivalences*, [arXiv:2311.08044v1](https://arxiv.org/pdf/2311.08044v1). Sections 5–7, Lemma 8.1 and Theorems 8.4, 8.5 and 9.5 give the unbounded comparison, invariance of the canonical realization and the flat case.
- **[HXZ]** W. Hu, C. Xi and J. Zhang, *Rickard's question on standard derived equivalences*, [2026 preprint, arXiv:2608.09062v2](https://arxiv.org/abs/2608.09062v2). Proposition 4.1, Lemmas 4.2–4.3, Theorem 4.4 and Example 4.6 with one variable and exponent three give the example over the field of two elements.
- **[JZ]** Jinbi Zhang, *Non-standard derived equivalences over arbitrary fields*, [2026 preprint, arXiv:2608.15031v1](https://arxiv.org/abs/2608.15031v1). Theorem 1.2 with one variable and exponent seven, Lemmas 2.1–2.3, 3.1–3.2 and 3.5, and Proposition 3.6 give the characteristic-free example. T3.0e specializes the trace argument to integral weights and gives a common cone calculation.
- **[BB]** S. Brenner and M. C. R. Butler, *Generalizations of the Bernstein–Gelfand–Ponomarev reflection functors*, Lecture Notes in Mathematics 832 (1980), 103–169. [Publisher](https://doi.org/10.1007/BFb0088461). Historical source. For the statement on all modules see [MPT, Proposition 1.2].
- **[HKM]** M. Hoshino, Y. Kato and J.-i. Miyachi, *On t-structures and torsion theories induced by compact objects*, [arXiv:math/0005172v1](https://arxiv.org/pdf/math/0005172v1). Corollary 3.6, Theorem 3.8, Lemmas 4.1–4.3 and Theorem 4.4 give the two-term setting and the four functors on left modules.
- **[HRS]** D. Happel, I. Reiten and S. O. Smalø, *Tilting in abelian categories and quasitilted algebras*, Memoirs of the AMS 120, no. 575 (1996), Chapter I, Proposition 2.1. For the heart convention see also [Parra and Saorín, arXiv:2001.08638v3, Proposition 2.9](https://arxiv.org/pdf/2001.08638v3#page=10).
- **[MPT]** F. Mattiello, S. Pavon and A. Tonolo, *Tilting modules and tilting torsion pairs — filtrations induced by tilting modules*, [arXiv:1901.03168v1](https://arxiv.org/pdf/1901.03168v1). Propositions 1.2–1.3 and Example 1.4 give the module equivalences and the obstruction to filtrations. Use the opposite endomorphism ring for left modules with composition as multiplication. In the display before Proposition 1.2 (p. 4), read `ker Hom_A(T,−)` in `A-Mod` and `ker Tor₁ᴮ(T,−)` in `B-Mod`. In Definition 1.5 (p. 6), the sequentially costatic condition for `N ∈ B-Mod` reads `Extⁱ_A(T,Torⱼᴮ(T,N)) = 0` for `i ≠ j`.
