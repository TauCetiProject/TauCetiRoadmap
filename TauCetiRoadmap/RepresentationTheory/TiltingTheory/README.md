# Roadmap: Tilting theory, approximations and resolving subcategories

**Summary.** This roadmap develops approximation theory for full subcategories, resolving and coresolving subcategories, bounds on homological dimensions, and classical tilting and cotilting for Artin algebras. Its main correspondence is the Auslander–Reiten bijection between isomorphism classes of basic tilting modules of bounded projective dimension and contravariantly finite resolving subcategories with the same bound. It also supplies the Auslander–Smalø restriction theorem, the derived equivalence induced by a tilting module, and the categorical foundations of rejective subcategories.

**ArtinAlgebras** supplies the ambient module, duality and relative Auslander–Reiten infrastructure. **NoncommutativeFlatness** supplies the ordinary bimodule tensor–Hom adjunction, **DerivedModuleAlgebra** supplies resolutions, and **DGAInfinity** supplies the derived bimodule adjunction and the Morita equivalence for a compact generator.

Layers 0–1 build subcategory operations, homological bounds and approximations. Layer 2 proves the tilting correspondence. Layer 3 transports the derived adjunction to left modules and restricts the tilting equivalence. Layer 4 develops rejective subcategories.

## Conventions

- Modules are left modules, and module-theoretic targets use finitely generated modules over an Artin algebra `A`, finite over a commutative Artinian ring `R`. No field or algebraic closure is assumed for the Artin results.
- A full subcategory is represented by a native `CategoryTheory.ObjectProperty` and its full-subcategory construction. Closure under isomorphisms, finite sums, summands, extensions and kernels are explicit conditions.
- `add M` consists of summands of finite direct sums of `M`. `Gen M` consists of quotients of finite direct sums of `M`. Neither denotes arbitrary coproducts.
- `𝒳^⊥` and `⊥𝒳` use all positive Ext degrees. Degree-one orthogonality is written separately. A module in a perpendicular expression means its additive closure.
- Classical tilting here means finitely generated tilting of arbitrary finite projective dimension. The case of projective dimension at most one is stated explicitly. A module is not assumed tilting merely because it is self-orthogonal and has finite projective dimension.
- Endomorphism rings use ordinary composition. Set `B = End_A(T)ᵒᵖ` for the left-module tilting functor. Artin duality `D` changes the module side and is not vector-space duality unless the coefficient ring is a field.

| Construction or theorem | Ambient assumptions |
| --- | --- |
| Approximation factorization predicates and transport | A category and a full subcategory; additive hypotheses for sums and summands |
| Minimal approximations, `add M`-approximations | Finitely generated modules over an Artin algebra; Krull–Schmidt and finite Hom modules |
| Resolving subcategories, Wakamatsu's lemma and special approximations | Artin module category; the stated closure and approximation hypotheses |
| Restriction of almost split sequences | Functorially finite extension-closed full additive subcategory of an Artin module category |
| Tilting/cotilting correspondence | Artin algebra; a uniform finite projective/injective dimension bound on the relevant subcategory |
| Derived equivalence induced by `T` | Artin algebra and classical tilting module; finite global dimension is not required |
| Rejective subcategories and chains | Additive category; Krull–Schmidt and categorical radical for cosemisimplicity |

## Layer 0: Additive subcategories and homological bounds

**T0.1 — Native subcategory operations.** Use `FGModuleCat` and `ModuleCat` with their native comparison, object properties and full subcategories. Construct the finite additive closure of a family using finite biproducts and retracts. The signature `finiteAdd` specializes this closure to one generator. Prove its universal property, closure under isomorphisms, finite sums and summands, and transport under additive equivalences. In the Artin setting prove that two modules have equal additive closures exactly when the same isomorphism classes of indecomposables occur as summands, and construct a basic representative by taking one summand of each isomorphism class. Use uniqueness of Krull–Schmidt decomposition [KRS, Theorem 4.2].

*Needs:* Native biproducts and retracts, ArtinAlgebras §§0.2–0.5.

**T0.2 — Perpendiculars and finite relative resolutions.** The degreewise left perpendiculars are TauCeti's `CategoryTheory.ObjectProperty.extLeftOrthogonal`; add the right analogue `extRightOrthogonal` beside it, and form all-positive perpendiculars as intersections of the degreewise properties. Prove isomorphism, sum and summand invariance, dimension shifting, and closure of each all-positive perpendicular under extensions, of left perpendiculars under kernels of epimorphisms between their objects, and of right perpendiculars under cokernels of monomorphisms between theirs. Finite resolutions are Mathlib's `ObjectProperty.hasFiniteResolution` and `hasFiniteResolutionOfLength`, with TauCeti's `ExactStructure.FiniteResolution` when the resolution itself is needed; define finite coresolutions as resolutions in the opposite category, as in `hasFiniteAddCoresolution`. Splice a resolution of a syzygy onto the preceding short exact sequences and prove transport under exact equivalences. For a summand-closed family of terms, a tail `0 → P_d → P_(d−1) → K → 0` splits if `Ext¹(K,P_d) = 0`: then `K` is a summand of `P_(d−1)` and the resolution shortens by one. Give the dual coresolution statements. Keep finite relative resolution length distinct from the ordinary projective dimension of a module.

*Needs:* T0.1, the long exact Ext sequences and the native finite-resolution interfaces. See [K21, §7.1, Lemma 7.1.6] for the self-orthogonal case.

**T0.3 — Bounded projective dimension and the finite-dimension subcategory.** For `n ≥ 0` define `𝒫_{≤ n}` and `𝒫_{< ∞}` inside finitely generated modules using native projective dimension. Prove that `𝒫_{< ∞}` is resolving, and distinguish its pointwise finiteness from a uniform bound. Define the little finitistic dimension as the supremum of the finite projective dimensions in this category [Bass, §5, before Proposition 5.1]. Artin duality takes finite injective coresolutions of a finitely generated left module to projective resolutions of its right dual, and the inverse duality preserves their lengths. Taking suprema identifies the injectively defined counterpart with `findim Aᵒᵖ`. This target supplies the invariant and its elementary properties; it does not assert finiteness or contravariant finiteness for arbitrary Artin algebras.

*Needs:* T0.2, native `projectiveDimension`, ArtinAlgebras §§2.2–2.3 and §7.2.

## Layer 1: Approximations and resolving subcategories

**T1.1 — Approximation theory.** Define a right `𝒳`-approximation `f : X_M → M` by `X_M ∈ 𝒳` and factorization through `f` of every map `X → M` with `X ∈ 𝒳`. Define left approximations dually. Define right minimality by invertibility of each `u : X_M → X_M` with `f ∘ u = f`, and left minimality dually. The signatures `IsRightApproximation`, `IsLeftApproximation`, `IsRightMinimal` and `IsLeftMinimal` fix the map conventions. Use them to define contravariant, covariant and functorial finiteness (`IsContravariantlyFinite`, `IsCovariantlyFinite`, `IsFunctoriallyFinite`). Prove transport under equivalences and uniqueness of minimal approximations up to isomorphism over their target or under their source. For summand-closed subcategories in the Artin setting use Fitting decomposition to remove redundant summands, and use finite generators of Hom modules to prove functorial finiteness of `add M`. [AR, §1; K21, §6.1.]

*Needs:* T0.1 and ArtinAlgebras §§0.2–0.5.

**Check.** For an object of the subcategory the identity gives both approximations (`isRightApproximation_id`, `isLeftApproximation_id`).

**T1.2 — Resolving and coresolving conditions.** Define the Auslander–Reiten resolving condition: contains projectives and is closed under isomorphisms, direct summands, extensions and kernels of epimorphisms between its objects. Give the dual coresolving condition. Show that a projective presentation `0 → ΩX → P → X → 0` of an object of a resolving subcategory has `ΩX` in the subcategory. The long exact sequence identifies `Ext^(q+1)(X,Y)` with `Ext^q(ΩX,Y)` for `q ≥ 1`. Thus degree-one right orthogonality to this subcategory implies orthogonality in all positive degrees. Dualize using cosyzygies for coresolving subcategories. Do not require every ambient module to have a finite resolution by the subcategory.

`IsARResolving` and `IsARCoresolving` express the two subcategory conditions. The native `TauCeti.ExactStructure.IsResolving` packages additivity, extension and kernel closure together with finite resolutions of all ambient objects; its fields do not coincide with the Auslander–Reiten condition. Reuse the shared closure properties and prove a bridge from the condition here when the extra finite-resolution hypothesis holds. In particular, the projectives form an Auslander–Reiten resolving subcategory even when the algebra has infinite global dimension.

*Needs:* T0.2 and projective presentations and injective copresentations in `A-mod`. For resolving and coresolving classes in a cotorsion pair, see [K21, §7.1, Lemma 7.1.12].

**T1.3 — Wakamatsu's lemma and special approximations.** For an extension-closed subcategory, prove that the kernel of a right minimal approximation which is an epimorphism is Ext¹-right-orthogonal to the subcategory. The signature `wakamatsu` states this for the second map of a short exact complex. Prove the dual statement for a monomorphic left minimal approximation. For a contravariantly finite resolving subcategory, construct right minimal approximations, prove they are epimorphisms because the subcategory contains projectives, and obtain exact sequences `0 → Y_M → X_M → M → 0` with `X_M ∈ 𝒳` and `Y_M ∈ 𝒳^⊥`. Obtain all-positive orthogonality by dimension shifting. State and prove the dual coresolving version. [K21, Lemma 7.1.13 for the short exact sequence and its dual; AR, §1.3.]

*Needs:* T1.1–T1.2 and the long exact Ext sequences.

**T1.4 — Almost split sequences in subcategories.** Let `𝒳` be a functorially finite, replete, summand-closed, extension-closed full additive subcategory of `A-mod`. Its induced conflations are the ambient short exact sequences with all three terms in `𝒳`. Extension closure identifies its degree-one Yoneda extensions with ambient `Ext¹_A`. An object `C` is Ext-projective in `𝒳` if `Ext¹_A(C,X) = 0` for every `X ∈ 𝒳`, and Ext-injective if `Ext¹_A(X,C) = 0` for every such `X`.

Prove that every indecomposable `C ∈ 𝒳` which is not Ext-projective ends an almost split conflation, and every indecomposable which is not Ext-injective begins one [AS, Theorem 2.4 and its dual]. In each sequence `0 → L → M → N → 0` the first map is left minimal and the second right minimal. The sequence is nonsplit. Every non-section from `L` to an object of `𝒳` factors through the first map, and every non-retraction from an object of `𝒳` to `N` factors through the second. The signature `exists_relativeAlmostSplit` uses `IsRelativeAlmostSplit` for these internal factorizations.

Deduce the comparison with ambient almost split maps as follows. Given an ambient almost split epimorphism `g : E → C` and a right `𝒳`-approximation `a : X → E`, the composite `g a` cannot split. Every internal non-retraction into `C` factors first through `g` and then through `a`. Remove the redundant direct summand from `X` by T1.1. The resulting minimal right almost split map is isomorphic over `C` to the last map of the relative sequence, since the two maps factor through each other and are right minimal. Dualize for the first map.

*Needs:* T1.1, ArtinAlgebras §§3.1, 3.3, 4.3 and the induced exact structure.

## Layer 2: Classical tilting and the Auslander–Reiten correspondence

**T2.1 — Tilting and cotilting modules.** Define a classical tilting module `T` (`IsClassicalTilting`) by finite projective dimension, `Ext^q_A(T,T) = 0` for every `q > 0`, and a finite exact coresolution of the regular left module `A` by `add T`. Define cotilting dually using finite injective dimension and a finite `add C`-resolution of `D(A_A)`. Prove equivalence invariance, independence of multiplicities of indecomposable summands, existence of basic representatives, and transport between tilting and cotilting by Artin duality. Show that the coresolution of `A` can be chosen of length at most `pd_A T`, with the dual length assertion for cotilting. [Miy86, p. 113, conditions (1)–(3); AR, §5; IZ, Introduction and Theorem 2.1.]

*Needs:* T0.1–T0.3 and Artin duality.

**T2.2 — Finite coresolutions and perpendicular categories.** For a tilting module `T`, identify the modules admitting a finite `add T`-coresolution with `⊥(T^⊥)`. Use `finiteAddCoresolution_iff_leftPerp_rightPerp` with `leftPerpFG` and `rightPerpFG` to express this identification inside `A-mod`. Prove that this is a contravariantly finite resolving subcategory of `A-mod` contained in `𝒫_{≤ pd T}`, that its positive-Ext right perpendicular is `T^⊥`, and that their intersection is `add T`. Show that these perpendiculars form a complete cotorsion pair: with `𝒳 = ⊥(T^⊥)` and `𝒴 = T^⊥`, every module in `A-mod` occurs in short exact sequences `0 → Y → X → M → 0` and `0 → M → Y′ → X′ → 0` with the indicated terms in their respective classes. Prove the corresponding cotilting statements by duality. For `pd T ≤ 1`, prove `T^⊥ = Gen T`: use the length-one coresolution of `A` for generation and dimension shifting for quotient closure. For the correspondence and intersection see [AR, Theorem 5.5; IZ, Theorem 2.1 in the finite-dimensional case].

*Needs:* T1.2–T1.3 and T2.1.

**Check.** Take `A = k[ε]/(ε²)` and `T = A`. Self-injectivity puts the simple `k` in `⊥A`, while `A^⊥ = A-mod` and the nonsplit sequence `0 → k → A → k → 0` excludes `k` from `⊥(A^⊥)`. This detects a missing perpendicular in T2.2.

**T2.3 — Correspondence and order.** For every `n ≥ 0`, prove the Auslander–Reiten bijection between basic tilting modules with projective dimension at most `n` and contravariantly finite resolving subcategories `𝒳 ⊆ 𝒫_{≤ n}`:

    T ↦ ⊥(T^⊥)
    𝒳 ↦ the basic T with add T = 𝒳 ∩ 𝒳^⊥

`boundedTiltingCorrespondence` states bijectivity on additive classes using resolving properties on `FGModuleCat A`. Construct the finite additive generator on the right from special approximations and prove inverse identities and uniqueness. Prove the correspondence with the finite `add T`-coresolution description. Order additive tilting classes by inclusion of `T^⊥`, and prove the corresponding reverse inclusion relation on resolving subcategories; record the opposite convention if a consumer reverses the tilting order. Include the dual cotilting/coresolving correspondence. [AR, Theorem 5.5; IZ, Theorem 2.1 for the finite-dimensional right-module restatement over an algebraically closed field.]

*Needs:* T1.3 and T2.1–T2.2.

## Layer 3: Derived equivalence from a tilting module

**T3.1 — Derived tensor and Hom for Artin bimodules.** Let `U` be an `R`-central `(A,B)`-bimodule finite over `R`, where `A` and `B` are Artin `R`-algebras.

1. Use the outer actions, ordinary adjunction `U ⊗_B − ⊣ Hom_A(U,−)` and associator of NoncommutativeFlatness §0.7. Compare the left-module convention with the right-DG-module adjunction `TauCeti.DGBimoduleCat.tensorInternalHomAdjunction`. Regard a left `B`-module as a right `Bᵒᵖ`-module and `U` as a `(Bᵒᵖ,Aᵒᵖ)`-bimodule in degree zero. On modules the tensor comparison sends `n ⊗ u` to `u ⊗ n`. Identify the Hom actions under this comparison and prove naturality in bimodule isomorphisms and compatibility with composition of bimodules.
2. Over the commutative ground ring `R`, transport the derived bimodule tensor–Hom adjunction of DGAInfinity §5.1, including its unit and counit, along its degree-zero comparison for `Bᵒᵖ` and `Aᵒᵖ`. With the actions of item 1 this gives `U ⊗ᴸ_B − ⊣ RHom_A(U,−)` on derived categories of left modules. Prove natural comparison isomorphisms with the ordinary complex computations. A bounded-above projective resolution `P → N` computes the tensor as `U ⊗_B P`, and a bounded-below injective resolution `M → I` computes the Hom as `Hom_A(U,I)`. Where these computations apply, check their compatibility with the unit and counit of §5.1.
3. For inputs with finitely generated cohomology in degrees `[a,b]`, prove that derived tensor has finitely generated cohomology in `[a−d,b]` when `d = pd(U_B)` is finite. Derived Hom has finitely generated cohomology in `[a,b+e]` when `e = pd_A U` is finite. For modules in degree zero, compute Tor using a length-`d` projective resolution of the right module `U_B`, and Ext using a length-`e` projective resolution of the left module `U` [W94, Theorems 2.7.2 and 2.7.6]. The nonzero degrees lie in `[−d,0]` and `[0,e]`, respectively. Finitely generated projective resolutions give terms finite over the Artinian base. For a complex `X`, the truncation triangle adding `Hʲ(X)[−j]` shifts these intervals by `j`. Its long exact cohomology sequence preserves finite generation and gives the stated bounds by induction. When both dimensions are finite, restrict the adjunction to the bounded derived categories of finitely generated modules.

*Needs:* NoncommutativeFlatness §0.7 and the pinned DG adjunction for item 1, DGAInfinity §5.1 for the derived pair and degree-zero comparison, and DerivedModuleAlgebra §0.I.1 for the comparison with injective resolutions.

**T3.2 — Tilting bimodule.** For classical tilting `T`, put `E = End_A(T)` and `B = Eᵒᵖ`. Use the right action `t · op(f) = f(t)`. The left `B`-action on `Hom_A(T,M)` is precomposition, `op(f) · h = h ∘ f`. Show `B` is finite over `R` by realizing `E` inside `Hom_R(T,T)`, which embeds in a finite power of `T` by evaluation on a finite set of `R`-generators. The signature file proves `isNoetherianRing_opEnd` for every finitely generated `T` using the pinned finite-Hom instance from `TauCeti.RingTheory.Noetherian.LinearMap` and passing to the opposite algebra. Together with `IsNoetherianRing.of_finite R A` this supplies the Noetherian instances for the two finite-module categories. The finite `R`-generators of `T` also generate on either algebra side. The left projective dimension is finite by T2.1.

To bound the right projective dimension, take the finite `add T`-coresolution of `A`. Write its short exact pieces as `0 → Cᵢ → Tᵢ → Cᵢ₊₁ → 0` with `C₀ = A` and last kernel `Cₘ = Tₘ`. Each `Tᵢ ∈ add T` has vanishing positive Ext into `T` by self-orthogonality. Downward induction from `Cₘ`, using `Ext^q_A(Cᵢ,T) ≅ Ext^(q+1)_A(Cᵢ₊₁,T)` for `q > 0`, gives positive Ext vanishing for every kernel. Applying `Hom_A(−,T)` therefore yields an exact resolution ending in `Hom_A(A,T) ≅ T`. Its terms `Hom_A(Tᵢ,T)` are summands of finite powers of `E`, projective as right `B`-modules via postcomposition. Thus T3.1 applies on both sides. [Miy86, §1.]

    T ⊗ᴸ_B −  ⊣  RHom_A(T,−)

Identify the unit on `B` with right multiplication on `T` under `B ≅ Hom_A(T,T)` as left `B`-modules, and the counit on `T` with evaluation. Prove compatibility with replacing `T` by another additive generator of `add T` via the Morita equivalence of their endomorphism algebras.

*Needs:* T2.1, T3.1 and ArtinAlgebras §7.1.

**T3.3 — Equivalence and ordinary-module restrictions.** A bounded resolution of `T` by finitely generated projectives makes `T` compact in `D(A-Mod)`. The coresolution puts `A` in `thick(T)`, so `thick(T) = Perf(A)` and `T` generates the unbounded derived category under shifts, cones and coproducts. Apply DGAInfinity §6.4 to this compact generator. The DG endomorphism algebra of the resolution has cohomology only in degree zero by self-orthogonality and negative Ext vanishing. Its nonpositive truncation gives a zigzag of DG algebra quasi-isomorphisms to `E` in degree zero. Under this change of DG algebra and the right-`E` to left-`B` comparison, show that the §6.4 equivalence makes the unit and counit of the §5.1 adjunction isomorphisms for `U = T`. Its tensor and Hom are exactly the functors transported in T3.1 and specialized in T3.2. The amplitude and finiteness bounds of T3.1 therefore restrict this pair of inverse functors to

    Dᵇ(B-mod) ≃ Dᵇ(A-mod)

Here `Dᵇ(A-mod)` identifies with the bounded, finitely generated cohomology objects in `D(A-Mod)` by Artin noetherianity. `Perf(A)` can be smaller: for the dual numbers the simple in degree zero has infinite projective dimension. Compare [K21, Proposition 9.2.10] for the coherent-ring restriction, applied to opposite rings for left modules. See also [Ri, Theorem 6.4 and Proposition 8.1]. For the history of tilting and derived Morita theory see [Ha88, Chapter III, §2] and [CPS86]. The signature `boundedTiltingEquivalence` tests the triangle equivalence on `DerivedCategory.Bounded (FGModuleCat _)` and the image of the regular module.

For `M ∈ T^⊥`, identify `RHom_A(T,M)` with `Hom_A(T,M)` in degree zero. The long exact Ext sequence then gives exactness of `Hom_A(T,−)` on short exact sequences in `T^⊥`. Transport this restriction along the Morita comparison of T3.2. The essential images of standard- and costandard-filtered subcategories and the Ringel-dual order are outside this roadmap.

*Needs:* T3.1–T3.2 and DGAInfinity §§5.1 and 6.4.

## Layer 4: Rejective subcategories

**T4.1 — Adjoints and approximations.** In an additive category define a right rejective full additive subcategory by a right adjoint to inclusion with monic counit. Define left rejectivity using a left adjoint with epic unit. Prove equivalence with the existence, for every object, of a monic right approximation or an epic left approximation respectively. The signature `rightRejective_iff_monicRightApproximations` tests right rejectivity for the native full-subcategory inclusion. Construct the adjoints from the unique factorization and prove invariance under additive equivalence and duality. Monic and epic refer to the stated ambient category. [Tsu, Definition 3.11 and Proposition 3.12.]

*Needs:* T1.1 and native adjunctions.

**T4.2 — Factorization ideals and total rejective chains.** For an additive, replete, summand-closed subcategory `𝒞′` represented by `P`, use `I = CategoryTheory.ObjectProperty.factorIdeal P` and `I.Quotient`. The pinned `ObjectProperty.mem_factorIdeal_iff` identifies ideal membership with a single factorization through `𝒞′` under its nonemptiness and binary-product closure hypotheses. In a Krull–Schmidt category define cosemisimplicity by vanishing of the radical of this quotient. For a chain `𝒞 = 𝒞₀ ⊋ ⋯ ⊋ 𝒞ₙ = 0`, define total right rejectivity by requiring each term to be right rejective in the original ambient category and cosemisimple in the preceding term; give the dual definition and distinguish it from rejectivity only inside successive terms. Prove equivalence transport and the following criterion: `𝒞′` is cosemisimple in `𝒞` precisely when `I(Y,X) = rad_𝒞(Y,X)` for every indecomposable `X` outside `𝒞′` and every `Y ∈ 𝒞`. [Tsu, Definition 3.17 and the remark following it, Definition 3.19.]

*Needs:* T4.1, ArtinAlgebras §0.6 and StablePeriodicCurved §0.1.

## Worked examples and nonexamples

- For `add M`, construct approximations using generators of the finite Hom modules and remove redundant summands. For projectives, identify the right minimal approximations with projective covers.
- For `T = A`, compute `T^⊥ = A-mod`, `⊥(T^⊥) = proj A`, and the induced Morita/derived equivalence. Check the `n = 0` instance of T2.3.
- For `A = k[ε]/(ε²)`, the nonprojective simple from the T2.2 check has infinite projective dimension. It also distinguishes Auslander–Reiten resolving from the stronger finite-resolution condition.
- Use a two-vertex one-arrow path algebra from QuiverRepresentations to compute a nonprojective tilting module, its approximations, perpendiculars and endomorphism algebra. This tests conventions without presupposing a highest weight structure.

## Scope and ownership

This roadmap owns the general approximation, resolving/coresolving, classical tilting/cotilting and rejective-category results specified above. It depends on ArtinAlgebras and the general exact/derived infrastructure, not on a highest weight roadmap. Characteristic tilting modules, standard and proper filtrations, Ringel duality, stratified finitistic-dimension bounds, strong heredity-chain recognition, and integral and semi-infinite tilting theory are outside this roadmap.

Infinitely generated tilting modules, general tilting-object theory in arbitrary exact categories, classification of arbitrary tilting complexes, silting, `τ`-tilting and cluster tilting are outside this scope. Cellularity, graded/Koszul highest weight theory, highest weight covers, double-centralizer theory and exact Borel subalgebras are also outside this roadmap.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `ModuleCat`, `FGModuleCat`, `CategoryTheory.ObjectProperty`, native full subcategories, biproducts, retracts, adjunctions, mono/epi and exact sequences. `Mathlib.CategoryTheory.ObjectProperty.Basic` supplies the predicate carrier. `TauCeti/CategoryTheory/Exact/{ExactStructure,Abelian,ExtensionClosed,FullSubcategory,ExtOrthogonal,Resolving}.lean` supplies the exact-category operations and the degreewise left perpendicular `extLeftOrthogonal`; T0.2 adds `extRightOrthogonal` beside it. `Mathlib/CategoryTheory/ObjectProperty/HasFiniteResolution/{Basic,Projective}.lean` supplies `hasFiniteResolution`, `hasFiniteResolutionOfLength` and their comparison with projective dimension, and `TauCeti/CategoryTheory/Exact/Resolution/Basic.lean` supplies `ExactStructure.FiniteResolution` and `admitsFiniteResolution`. T1.2 owns the explicit comparison with the stronger native resolving condition. Reuse native projective/injective dimensions rather than defining a second homological-dimension theory.

For T3.1 use `TauCeti.DGBimoduleCat.tensorInternalHomAdjunction` in `TauCeti/Algebra/Homology/DG/Bimodule/TensorProduct/Adjunction.lean`, whose domain and codomain are categories of DG right modules. For T4.2 use `CategoryTheory.ObjectProperty.factorIdeal` in `TauCeti/CategoryTheory/Preadditive/MorphismIdeal/FactorThrough.lean` and `I.Quotient` and `TauCeti.MorphismIdeal.lift` in `MorphismIdeal/Basic.lean`.

`TauCeti/CategoryTheory/Preadditive/Radical/Approximation.lean` constructs finite radical factorizations over a division ring; it does not already define general subcategory approximations. Reuse its construction in that specialization and prove the Artin-coefficient Hom-generator argument in T1.1. `TauCeti/CategoryTheory/AlmostSplit/Minimal.lean` uses the endomorphism equations for minimality explicitly; T1.1 packages the same condition and supplies its comparison, without changing those existing almost split criteria.

### From ArtinAlgebras

[ArtinAlgebras](../ArtinAlgebras/README.md), Layers 0–2, supplies Krull–Schmidt, local endomorphism and Fitting arguments, projective covers, injective envelopes and Artin duality. Layers 3–4 supply the relative Ext and almost split infrastructure used in T1.4. Layer 7 supplies Morita equivalence and homological dimensions. This roadmap supplies the approximation/tilting theory that ArtinAlgebras excludes, and does not feed it back as a prerequisite for those foundations.

### From NoncommutativeFlatness

[NoncommutativeFlatness §0.7](../../NoncommutativeFlatness/README.md#07-rings-the-balanced-tensor-product) specifies the outer actions, associator and ordinary module adjunction. Its `Suggested.lean` names the adjunction target `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`. T3.1 takes these as inputs for its side comparison and derived restriction.

### From DGAInfinity

[DGAInfinity §5.1](../../DGAInfinity/README.md#51-derived-categories-of-dg-and-a-modules) supplies derived tensor via semi-free resolutions, derived Hom, their adjunction with its unit and counit, and the degree-zero comparison identifying the derived category of right DG modules over an ordinary ring `S` with `DerivedCategory (ModuleCat Sᵒᵖ)`. T3.1 transports this pair to left modules over the Artin algebras, compares the bounded projective and injective computations, and proves the finiteness and amplitude bounds.

[DGAInfinity §6.4](../../DGAInfinity/README.md#64-compact-generators) supplies the unbounded derived equivalence for a compact generator and identifies its perfect objects. T3.3 verifies the generator hypothesis, identifies the degree-zero endomorphism algebra, and applies this equivalence to the transported §5.1 pair.

### From exact and derived infrastructure

[GrothendieckEulerForms](../../GrothendieckEulerForms/README.md) supplies induced exact structures and exact functors; its §§3.1–3.2 specify the finite resolutions and the resolving-subcategory package that T0.2 and T1.2 consume. [StablePeriodicCurved](../../StablePeriodicCurved/README.md), Layer 0, supplies relative projective/injective and factorization-ideal interfaces; its [§2.7](../../StablePeriodicCurved/README.md#27-the-kellervossieck-comparison) supplies the derived category of an exact category when that comparison is needed. [DerivedModuleAlgebra](../../DerivedModuleAlgebra/README.md), §0.I.1, supplies K-injective replacements over associative rings, alongside native derived-category and Ext interfaces. T3.1 uses these replacements to compare the supplied derived Hom with the injective computation.

## References

- **[AR]** M. Auslander and I. Reiten, *Applications of contravariantly finite subcategories*, Advances in Mathematics 86 (1991), 111–152. [DOI](https://doi.org/10.1016/0001-8708(91)90037-8). Sections 1 and 5, especially 1.3 and Theorem 5.5, supply the approximation and correspondence foundations.
- **[AS]** M. Auslander and S. O. Smalø, *Almost split sequences in subcategories*, Journal of Algebra 69 (1981), 426–454; addendum 71 (1981), 592–594. Theorem 2.4 and its dual give the existence result in T1.4. [Publisher](https://doi.org/10.1016/0021-8693(81)90214-3).
- **[IZ]** O. Iyama and X. Zhang, *Tilting modules over Auslander–Gorenstein algebras*, Pacific Journal of Mathematics 298 (2019), 399–419. [Publisher PDF](https://msp.org/pjm/2019/298-2/pjm-v298-n2-p06-s.pdf). Theorem 2.1 restates [AR, Theorem 5.5] for finite-dimensional algebras over an algebraically closed field and right modules. Its later `τ`-tilting applications are not targets here.
- **[Bass]** H. Bass, *Finitistic dimension and a homological generalization of semi-primary rings*, Transactions of the AMS 95 (1960), 466–488. In §5, p. 478, Bass defines the little finitistic projective dimension for left modules immediately before Proposition 5.1. [Publisher](https://doi.org/10.1090/S0002-9947-1960-0157984-8).
- **[KRS]** H. Krause, *Krull-Schmidt categories and projective covers*, [arXiv:1410.2822v1](https://arxiv.org/abs/1410.2822v1) (2014), Theorem 4.2 (uniqueness of finite decompositions with local endomorphism rings).
- **[W94]** C. A. Weibel, *An Introduction to Homological Algebra* (1994), Theorems 2.7.2 and 2.7.6 (balancing Tor and Ext). [Publisher](https://doi.org/10.1017/CBO9781139644136).
- **[Ri]** J. Rickard, *Morita theory for derived categories*, Journal of the London Mathematical Society (2) 39 (1989), 436–456. [Publisher PDF](https://londmathsoc.onlinelibrary.wiley.com/doi/pdf/10.1112/jlms/s2-39.3.436). Theorem 6.4 and Proposition 8.1 give the derived-equivalence and finitely presented restriction used for T3; specialize to classical tilting modules and Artin algebras.
- **[K21]** H. Krause, *Homological Theory of Representations* (2021). [Author text, 15 September 2021](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf). Sections 6.1 and 7.1 support approximations and cotorsion arguments; §9.2, including Proposition 9.2.10, supports the derived restriction. Proposition 7.2.13 assumes finite global dimension and is not the source for the unrestricted Artin claim in T3.
- **[Miy86]** Y. Miyashita, *Tilting modules of finite projective dimension*, Mathematische Zeitschrift 193 (1986), 113–146. See p. 113 for the tilting conditions and §1 for the two module sides. [Publisher](https://doi.org/10.1007/BF01163359).
- **[CPS86]** E. Cline, B. Parshall and L. Scott, *Derived categories and Morita theory*, Journal of Algebra 104 (1986), 397–409. Historical background for derived Morita theory. [Publisher](https://doi.org/10.1016/0021-8693(86)90224-3).
- **[Ha88]** D. Happel, *Triangulated Categories in the Representation Theory of Finite Dimensional Algebras*, LMS Lecture Note Series 119 (1988). Chapter III, §2, “The invariance property”, begins on p. 103. [Publisher’s contents](https://assets.cambridge.org/97805213/39223/toc/9780521339223_toc.pdf).
- **[Tsu]** M. Tsukamoto, *Strongly quasi-hereditary algebras and rejective subcategories*, Nagoya Mathematical Journal 237 (2020), 10–38. [DOI](https://doi.org/10.1017/nmj.2018.9); [preprint v3](https://arxiv.org/pdf/1705.03279v3). Definitions 3.11, 3.17 and 3.19 and Proposition 3.12 supply the abstract rejective-category interface. Its strong quasiheredity results are outside this roadmap.
