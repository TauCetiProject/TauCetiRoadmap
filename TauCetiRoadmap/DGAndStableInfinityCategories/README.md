# Roadmap: dg categories and k-linear stable ∞-categories

**Summary.** Differential graded categories and stable ∞-categories are two enhancements of
triangulated categories. This roadmap compares them over an arbitrary commutative ring `k`. It
constructs the model structures on cochain complexes of `k`-modules and on small dg categories. It
proves that the dg nerve turns pretriangulated dg categories into stable ∞-categories. It then
identifies the two homotopy theories, and checks that quotients, derived categories, idempotent
completion and t-structures agree on the two sides.

Headline theorems, for a commutative ring `k`:

- **Model structures (Layer 1).** `CochainComplex (ModuleCat k) ℤ` has a combinatorial projective
  model structure: weak equivalences are the quasi-isomorphisms and fibrations the degreewise
  surjections. It is symmetric monoidal and satisfies the monoid axiom (Lurie, *Higher Algebra*
  (HA), Propositions 7.1.2.8, 7.1.2.11 and 7.1.4.3). Small dg categories over `k` carry Tabuada's
  Dwyer–Kan model structure, whose weak equivalences are the quasi-equivalences, and its left
  Bousfield localization, the Morita model structure. The fibrant objects of the Morita structure
  are the pretriangulated dg categories with idempotent-complete `H⁰` (Tabuada, *Invariants
  additifs*, Théorème 5.1; Keller, ICM 2006, Theorems 4.1 and 4.10).
- **The dg nerve (Layer 2).** For a pretriangulated dg category `C`, the dg nerve `N_dg(C)` is a
  stable ∞-category. Its suspension is the shift and its cofibres are the cones, and
  `H⁰(C) ≃ h N_dg(C)` as triangulated categories (Faonte, Theorem 4.3.1 and Proposition 3.3.2,
  transferred from strictly pretriangulated dg categories in §2.2). A dg functor out of a
  pretriangulated dg category is a quasi-equivalence exactly when its dg nerve is an equivalence
  of ∞-categories.
- **Spectral categories (Layer 4).** `Hk`-module spectra, categories enriched in them and in
  symmetric spectra, Tabuada's Quillen equivalence between dg categories and `Hk`-categories, and
  `Perf(Hk)`-module categories: the inputs of the proof of the comparison theorem.
- **The comparison theorem (Layer 5).** The ∞-category obtained from small dg categories by
  inverting the Morita equivalences is equivalent to `Cat^perf_k`, the ∞-category of
  `Perf(k)`-modules in idempotent-complete small stable ∞-categories (Cohn, Corollary 5.5). Under
  `Ind` it is also equivalent to the ∞-category of compactly generated presentable `k`-linear
  stable ∞-categories, with compact-preserving colimit-preserving functors (Cohn, Corollary 5.7).
- **Localization (Layer 6).** For a full dg subcategory `B ⊆ C`, the image of the Drinfeld dg
  quotient `C/B` is the idempotent completion of the ∞-categorical Verdier quotient. Exact sequences of dg
  categories in Keller's sense correspond to exact sequences in `Cat^perf_∞` in the sense of
  Blumberg–Gepner–Tabuada.
- **Compatibility (Layer 7).** `Ind` of the image of `C` is the derived ∞-category of dg
  `C`-modules, with homotopy category `D(C)` and compact objects `Perf(C)`. Morita fibrant
  replacement corresponds to idempotent completion. t-structures on `H⁰` of a pretriangulated dg
  category are the t-structures on its dg nerve, with the same hearts.

The most important neighbours are the following.

- DGAInfinity owns dg categories, their derived categories, pretriangulated envelopes, Morita
  equivalences and Drinfeld quotients.
- EnhancedDerivedSheaves owns the dg nerve comparisons for complexes, idempotent completion, `Ind`,
  presentable categories and their tensor product, module objects and `D∞(k)`.
- GeneralizedCohomology §2.11 owns the quasicategorical foundations: relative localization,
  `Cat∞`, the stable quotient and `Ind_κ`.
- ModelCategories (of ModelCategoryTheory) owns the recognition theorems for model structures.
- GeneralAlgebraicKTheoryPartII owns t-structures on stable ∞-categories (§3.1).

Layers 1 and 2 are on the dg side. Layer 3 sets up `k`-linear stable ∞-categories from the
∞-categorical roadmaps. Layer 4 sets up the spectral categories that the proof of the comparison
theorem uses, Layer 5 proves the comparison, and Layers 6 and 7 use it.

## Conventions

1. **Ring and universes.** `k : Type u` is a commutative ring. A small dg category is a type
   `C : Type u` with `TauCeti.DGCategory k C`, that is, a category enriched in
   `CochainComplex (ModuleCat.{u} k) ℤ`. `dgcat_k` is the category of small dg categories and dg
   functors (`CategoryTheory.EnrichedFunctor`): Mathlib's `CategoryTheory.EnrichedCat` over
   `CochainComplex (ModuleCat.{u} k) ℤ`, with Tau Ceti's `CategoryTheory.EnrichedCat.category`.
2. **Grading and signs.** Hom complexes are cohomological, as in Tau Ceti. Lurie's dg nerve uses
   homological grading; `TauCeti.dgNerve` already converts, with `Hom_m = Hom^{-m}`. The shift `[1]`
   lowers cohomological degree by one, and cones and rotations carry Mathlib's signs
   (`CochainComplex.mappingCone`, `CategoryTheory.Pretriangulated`), as in EnhancedDerivedSheaves
   §E0.6. Stable ∞-categories are graded homologically: `Σ` raises homotopy degree, and under the
   dg nerve `Σ` is `[1]`.
3. **Quasi-equivalences.** A dg functor is a quasi-equivalence when it is a quasi-isomorphism on
   every Hom complex and essentially surjective on `H⁰`
   (`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`). These are the Dwyer–Kan equivalences.
4. **Pretriangulated envelope.** `pretr(C)` is the full dg subcategory of one-sided twisted
   complexes of the additive closure of the shift closure of `C` (DGAInfinity §5.4; Tau Ceti
   `TauCeti.DGTwistedObject.oneSided`). `Suggested.lean` spells it out as `PretrEnvelope`, with
   the embedding `X ↦ X[0]` as `envelopeEmbedding`.
5. **Pretriangulated and Morita fibrant.** `IsPretriangulated` (§1.4) says that every one-sided
   twisted complex is isomorphic in `H⁰` to an object of `C`. It is Bondal–Kapranov's notion up to
   homotopy, as in Drinfeld, §2.4 and Cohn, Definition 2.19. Faonte's Definition 4.1.3 and
   Keller, ICM 2006, §4.5 ask for representability up to isomorphism of dg modules, not up to
   homotopy; we call that *strictly pretriangulated* (Drinfeld's *strongly pretriangulated*).
   `IsMoritaFibrant` (§1.5) adds that `H⁰(C)` is idempotent complete.
6. **Morita equivalences.** A dg functor `F : C → D` is a Morita equivalence when restriction along
   it is an equivalence of derived categories `D(D) ≃ D(C)` (DGAInfinity §6.3). Equivalently, `F`
   induces an equivalence of the idempotent completions of `H⁰(pretr C)` and `H⁰(pretr D)`
   (Keller, ICM 2006, §4.6). `IsMoritaEquivalence` takes this second form as its definition, with
   Tau Ceti's `CategoryTheory.EnrichedFunctor.mapOneSided` for `H⁰(pretr F)` and Mathlib's
   `CategoryTheory.Idempotents.functorExtension₂` for its extension to idempotent completions.
   Quasi-equivalences are Morita equivalences; the converse fails: for `k ≠ 0`, the inclusion of
   the one-object dg category `k` into the full dg subcategory of complexes of `k`-modules on `k`
   and `k²` (in degree `0`) is a Morita equivalence, since `k² = k ⊕ k` in `pretr`, but not a
   quasi-equivalence, since `k²` is not isomorphic to `k` in `H⁰`. Two dg categories are *Morita
   equivalent* when they are isomorphic in `Hmo` (§5.1), as `k` and `M₂(k)` are through the
   bimodule `k²`, although for `k ≠ 0` no dg functor between these two is a Morita equivalence.
7. **∞-categories.** ∞-categories are quasicategories (Mathlib `SSet.Quasicategory`). Stability is
   Tau Ceti's `SSet.IsStable` (HA Proposition 1.1.3.4); fully faithful maps are
   `SSet.IsFullyFaithful`. `Cat∞`, relative localization `M[W⁻¹]`, the stable quotient `A/B` and
   `Ind_κ` are those of GeneralizedCohomology §2.11. `Idem` is the idempotent completion of
   EnhancedDerivedSheaves §E5:abstract.4.
8. **Stable ∞-categories of small type.** `Cat^ex_∞` is the subcategory of `Cat∞` of small stable
   ∞-categories and exact functors, and `Cat^perf_∞ ⊆ Cat^ex_∞` the full subcategory of
   idempotent-complete ones (Cohn, Notation 4.7).
9. **Coefficients.** `D∞(k)` is the enhanced derived category of `k`-modules, the dg nerve of
   K-injective complexes (EnhancedDerivedSheaves §E1.3), with its symmetric monoidal structure
   (EnhancedDerivedSheaves §E5:abstract.4). `Perf(k) ⊆ D∞(k)` is its full subcategory of compact
   objects. `Cat^perf_k` is `Mod_{Perf(k)}(Cat^perf_∞)` (§3.2).
10. **The comparison functor.** `Ψ(C) := Idem(N_dg(pretr C))`. It is strictly functorial in dg
    functors, because Tau Ceti's `CategoryTheory.EnrichedFunctor.mapDGTwistedComplex` and
    `CategoryTheory.EnrichedFunctor.mapDGNerve` are. `Hqe_∞` and `Hmo_∞` are the relative
    localizations of the nerve of `dgcat_k` at the quasi-equivalences and at the Morita
    equivalences.

## Layer 1: Model structures on complexes and dg categories

### 1.1 The projective model structure on complexes

Construct the projective model structure on `CochainComplex (ModuleCat k) ℤ`. The weak equivalences
are the quasi-isomorphisms (Mathlib `HomologicalComplex.quasiIso`), the fibrations are the
degreewise surjections, and the cofibrations are the maps with the left lifting property against
surjective quasi-isomorphisms. Let `S(n)` be `k` in degree `n` and let `D(n)` be `k` in degrees
`n − 1` and `n` with identity differential. The structure is cofibrantly generated by
`I = {S(n) → D(n)}` and `J = {0 → D(n)}`, for `n ∈ ℤ`, and it is combinatorial. (HA Proposition
7.1.2.8, p. 1209, in homological grading; Hovey, *Model categories*, Theorem 2.3.11.) The existence
of a model structure with these weak equivalences and fibrations is
`exists_projectiveModelStructure`.

Prove also: every cofibrant complex is degreewise projective and K-projective; bounded-above
complexes of projective modules are cofibrant; every complex is fibrant. The identity functor is a
left Quillen equivalence from this structure to Tau Ceti's injective model structure
(`CochainComplex.modelCategoryInjective.instModelCategory`), since projective cofibrations are
monomorphisms and the weak equivalences agree.

*Proof route.* Apply the recognition theorem. A map has the right lifting property against `J`
exactly when it is surjective in every degree, because maps `D(n) → X` are the elements of
`X^{n−1}`; it has it against `I` exactly when it is a surjective quasi-isomorphism.

*Needs:* ModelCategories §4.1.4, §2.2; Mathlib `HomotopicalAlgebra.ModelCategory`,
`HomologicalComplex.quasiIso`; Tau Ceti `CochainComplex.modelCategoryInjective.instModelCategory`.

**Checks.**

- For `k = ℤ`, `ℤ/2` in degree `0` is fibrant but not cofibrant.
- For `k = ℤ/4`, the unbounded complex `⋯ → ℤ/4 → ℤ/4 → ⋯` with every differential
  multiplication by `2` is acyclic and degreewise free, but not cofibrant: a cofibrant acyclic
  complex is contractible, and this one is not (its identity is not null-homotopic, since a
  null-homotopy `h` would give `2h + h2 = 1` in `ℤ/4`).

### 1.2 Monoidal properties

The projective structure is a symmetric monoidal model structure for the tensor product of
complexes: the pushout-product of two cofibrations is a cofibration, trivial if either is, and the
unit `S(0)` is cofibrant (HA Proposition 7.1.2.11, p. 1212). It satisfies the monoid axiom (HA
Proposition 7.1.4.3, p. 1220). These are `projectiveModelStructure_monoidal`, for the model
structure of `exists_projectiveModelStructure`. Tensoring with a cofibrant complex preserves
quasi-isomorphisms, so cofibrant complexes are K-flat.

*Needs:* §1.1; ModelCategories §4.1.4; Mathlib `CochainComplex`, `MonoidalCategory`,
`CategoryTheory.MonoidalCategory.Arrow.pushoutProduct`, `CategoryTheory.MorphismProperty.pushouts`,
`CategoryTheory.MorphismProperty.transfiniteCompositions`.

**Checks.**

- For `k = ℤ`, tensoring the quasi-isomorphism `(ℤ →2 ℤ) → ℤ/2` with the non-cofibrant `ℤ/2`
  gives `(ℤ/2 →0 ℤ/2) → ℤ/2`, which is not a quasi-isomorphism: its source has cohomology in two
  degrees.

### 1.3 The Dwyer–Kan model structure on dg categories

Construct Tabuada's model structure on `dgcat_k`. The weak equivalences are the quasi-equivalences.
The fibrations are the dg functors `F : C → D` that are degreewise surjective on every Hom complex
and lift isomorphisms of `H⁰`: for `X` in `C` and an isomorphism `F X ≅ Y` in `H⁰(D)` there is an
isomorphism `X ≅ X'` in `H⁰(C)` mapping to it. Every object is fibrant. The structure is
combinatorial. Cofibrant dg categories have cofibrant Hom complexes in the sense of §1.1, hence
K-flat ones, and every dg category has a cofibrant replacement which is the identity on objects.
(HA Proposition 1.3.1.19, p. 86; Keller, ICM 2006, Theorem 4.1; Tabuada, C. R. note,
Théorème 2.1.) The existence of a model structure with these weak equivalences and fibrations is
`exists_dwyerKanModelStructure`.

The generating cofibrations are `∅ → k`, the inclusion of the empty dg category into the
one-object dg category `k`, and, for each `n`, the dg functor between the dg categories with two
objects and Hom complex `S(n)` (respectively `D(n)`) from the first to the second, generated by
`S(n) → D(n)`. The generating trivial cofibrations are the following (Tabuada, C. R. note, §2,
before Théorème 2.1).

- `k → K`, onto the object `1`, where `K` is the dg category with objects `1` and `2` freely
  generated by `f : 1 → 2` and `g : 2 → 1` of degree `0`, `r₁ : 1 → 1` and `r₂ : 2 → 2` of
  degree `−1` and `r₁₂ : 1 → 2` of degree `−2`, with `df = dg = 0`, `dr₁ = gf − 1`,
  `dr₂ = fg − 1` and `dr₁₂ = f r₁ − r₂ f`. It is a cofibrant resolution of the `k`-linear
  category of two objects joined by an isomorphism (Drinfeld, §3.7.1 and Corollary 3.7.3).
- For each `n`, the inclusion of the dg category with two objects and no morphisms between them
  into the dg category with the same two objects and Hom complex `D(n)` from the first to the
  second.

*Proof route.* Apply the recognition theorem, with §1.1 for the Hom-wise lifting conditions.
ModelCategories §5.1.3 does not apply directly, since the weak equivalences are not created by a
right adjoint to a model category; the essential surjectivity condition is handled through `K`. A
second route is the Dwyer–Kan model structure on categories enriched in a monoidal model category
satisfying Muro's hypotheses, instantiated at §§1.1–1.2; that general structure is a target of the
open roadmap EnrichedHomotopyTheory, which leaves the dg instance to others.

*Needs:* §§1.1–1.2; ModelCategories §4.1.4; Mathlib `CategoryTheory.EnrichedFunctor`,
`CategoryTheory.EnrichedCat`; Tau Ceti `TauCeti.DGCategory`, `CategoryTheory.EnrichedCat.category`,
`CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.

**Checks.**

- `k → K` is a quasi-equivalence that is not bijective on objects, so a definition of weak
  equivalence by bijectivity on objects would reject it.
- For `k ≠ 0`, the dg functor from `k` to the one-object dg category `k ⊕ kε`, with `ε` in
  cohomological degree `−1`, `ε² = 0` and `dε = 0`, is fully faithful on `H⁰` and bijective on
  objects, but not a quasi-equivalence: `H^{−1}` of the endomorphism complex changes.

### 1.4 Pretriangulated dg categories

Define `IsPretriangulated` (Convention 5) and prove:

1. `IsPretriangulated` is invariant under quasi-equivalence: for a quasi-equivalence `F : C → D`,
   `C` is pretriangulated exactly when `D` is (`isPretriangulated_iff_of_isQuasiEquivalence`).
   Both directions use that `F` induces an equivalence `H⁰(pretr C) ≃ H⁰(pretr D)` (Tau Ceti
   `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapOneSided`) carrying `X[0]`
   to `(F X)[0]` up to isomorphism, and that every object of `D` is isomorphic in `H⁰` to some
   `F X`.
2. `pretr(C)` is pretriangulated (`isPretriangulated_pretrEnvelope`). Indeed it is strictly
   pretriangulated: a one-sided twisted complex `(⊕ᵢ Pᵢ, δ)` whose summands are one-sided twisted
   complexes `Pᵢ = (⊕ⱼ Xᵢⱼ[rᵢⱼ], δᵢ)` totalizes to the twisted complex `(⊕ᵢⱼ Xᵢⱼ[rᵢⱼ], δ_tot)`,
   where `δ_tot` has the blocks `δᵢ` on the diagonal and the entries of `δ` off it. It is one-sided
   for the lexicographic levels (level of `i`, then level of `j`), and its Maurer–Cartan equation
   is the combination of those of the `δᵢ` and of `δ`. Totalization is a dg functor inverse to the
   embedding up to dg isomorphism.
3. The dg category of complexes `CochainComplex (ModuleCat k) ℤ` is pretriangulated
   (`isPretriangulated_cochainComplex`): a one-sided twisted complex of complexes totalizes to a
   complex, an iterated mapping cone.
4. For pretriangulated `C`, `H⁰(C)` is triangulated: transport the triangulated structure of the
   full subcategory `TauCeti.DGTwistedObject.oneSided` (Tau Ceti
   `TauCeti.DGTwistedObject.isTriangulated_oneSided`) along the equivalence `H⁰(C) ≃ H⁰(pretr C)`.
   A dg functor between pretriangulated dg categories induces a triangulated functor on `H⁰`
   (Cohn, Corollary 2.21 and Proposition 2.25; Drinfeld, §2.4).
5. A dg functor `F : C → D` with `C` pretriangulated is a quasi-equivalence exactly when it
   induces an equivalence on `H⁰` (`isQuasiEquivalence_of_isEquivalence_mapDGHomotopyCategory`,
   with Tau Ceti `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`
   for the converse). Indeed `Hⁿ Hom(X, Y) ≅ H⁰ Hom(X, y)` for an object `y` of `C` isomorphic in
   `H⁰(pretr C)` to the shift `Y[n]`, and the extension of `F` to twisted complexes
   (`CategoryTheory.EnrichedFunctor.mapDGTwistedComplex`, which commutes with shifts) carries this
   isomorphism to one between `F y` and `(F Y)[n]`, so that `Hⁿ Hom(F X, F Y) ≅ H⁰ Hom(F X, F y)`
   compatibly with `F`; no hypothesis on `D` is used.
6. Every dg category quasi-embeds into a pretriangulated one: `envelopeEmbedding` is an isomorphism
   on Hom complexes (Cohn, Proposition 2.24).

*Needs:* DGAInfinity §5.4; Mathlib `CategoryTheory.ObjectProperty.IsTriangulated`,
`CategoryTheory.Functor.IsTriangulated`; Tau Ceti `TauCeti.DGTwistedObject.oneSided`,
`TauCeti.DGTwistedObject.isTriangulated_oneSided`, `TauCeti.DGTwistedObject.embedding`,
`TauCeti.DGFullSubcategory`, `CategoryTheory.EnrichedFunctor.mapDGTwistedComplex`.

**Checks.**

- For `k ≠ 0`, the one-object dg category `k` is not pretriangulated: the empty twisted complex
  is one-sided and is a zero object of `H⁰`, while the object of `k` has endomorphisms `k ≠ 0`.
- For an additive `k`-linear category `A` viewed as a dg category in degree `0`, the dg category of
  bounded complexes over `A` is pretriangulated, while `A` itself is not unless all its objects
  are zero: `X[1]` would be represented by an object `Y` with `H^{−1} Hom(X, Y) = H⁰ Hom(X, X)`.

### 1.5 The Morita model structure

Construct Tabuada's Morita model structure on `dgcat_k`, the left Bousfield localization of §1.3
whose weak equivalences are the Morita equivalences (Convention 6). Its cofibrations are those of
§1.3. Its fibrant objects are the Morita fibrant dg categories, `IsMoritaFibrant`: pretriangulated
with idempotent-complete `H⁰`. A fibrant replacement of `C` is the dg category of cofibrant perfect
right `C`-modules, `Ĉ_perf` (Tabuada, *Invariants additifs*, Théorème 5.1 and Remarque 5.3; Keller,
ICM 2006, Theorem 4.10 and §4.6; Cohn, Proposition 2.30 and Remark 2.32). The existence of a
model structure whose weak equivalences are the Morita equivalences (`IsMoritaEquivalence`), whose
cofibrations are the dg functors with the left lifting property against those surjective on
objects and surjective quasi-isomorphisms on Hom complexes, and whose fibrant objects are those
satisfying `IsMoritaFibrant`, is `exists_moritaModelStructure`.

Prove: a dg functor between Morita fibrant dg categories is a Morita equivalence exactly when it
is a quasi-equivalence; a dg functor `F` is a Morita equivalence exactly when the idempotent
completion of `H⁰(pretr F)` is an equivalence (Keller, ICM 2006, §4.6).

*Proof route.* Tabuada's: apply the recognition theorem for cofibrantly generated model structures
to the generating cofibrations of §1.3 and a set of generating trivial cofibrations made of those
of §1.3 and further dg functors that adjoin, up to homotopy, shifts, iterated cones and images of
homotopy idempotents. One checks that relative cell complexes of the second set are Morita
equivalences, and that the dg functors with the right lifting property against it that are Morita
equivalences are exactly the trivial fibrations of §1.3, the dg functors surjective on objects and
surjective quasi-isomorphisms on Hom complexes (Tabuada, *Invariants additifs*, Théorème 5.1, with
Lemmes 5.1 and 5.2).

*Needs:* §§1.3–1.4; ModelCategories §4.1.4; DGAInfinity §§5.5, 6.3; Mathlib
`CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi`,
`CategoryTheory.Idempotents.functorExtension₂`, `CategoryTheory.MorphismProperty.llp`; Tau Ceti
`CategoryTheory.EnrichedFunctor.mapOneSided`.

**Checks.**

- For `k ≠ 0`, the dg categories `k` and `M₂(k)` (one object each) are Morita equivalent but not
  quasi-equivalent (DGAInfinity §6.3, Checks).
- The idempotent completion in `IsMoritaEquivalence` is needed. For `k = ℚ × ℚ`, the inclusion of
  the one-object dg category `k` into the dg category of finitely generated projective
  `k`-modules (in degree `0`) is a Morita equivalence, but `H⁰(pretr F)` is not essentially
  surjective: `ℚ × 0` is not homotopy equivalent to a bounded complex of free modules, since the
  Euler characteristic of such a complex in `K₀(k) = ℤ²` has equal coordinates and that of
  `ℚ × 0` is `(1, 0)`.
- Tau Ceti's dg Karoubi envelope is not a Morita fibrant replacement in general: it splits only
  closed degree-zero idempotents of `C`, and `TauCeti.DGKaroubi.isEquivalence_homotopyCategoryToKaroubi_iff`
  says that its `H⁰` is the idempotent completion of `H⁰(C)` exactly when it is itself idempotent
  complete. When `H⁰(C)` is idempotent complete the embedding is a quasi-equivalence
  (`TauCeti.DGKaroubi.isQuasiEquivalence_toDGKaroubi`).

## Layer 2: The dg nerve of pretriangulated dg categories

### 2.1 The dg nerve as a right Quillen functor

The dg nerve is a functor from `dgcat_k` to simplicial sets, on morphisms
`CategoryTheory.EnrichedFunctor.mapDGNerve`. Prove that it is a right Quillen functor from the
Dwyer–Kan structure of §1.3 to the Joyal model structure (HA Proposition 1.3.1.20, p. 86):

- it preserves small limits and filtered colimits, so it has a left adjoint;
- it sends fibrations of §1.3 to categorical fibrations (Tau Ceti `SSet.CategoricalFibration`);
- a quasi-equivalence goes to a map that is fully faithful and essentially surjective on homotopy
  categories, that is, a categorical equivalence. Full faithfulness holds for every dg functor
  that is a quasi-isomorphism on Hom complexes (DerivedInfinityCategories §1.1.3, through the
  Dold–Kan description of mapping spaces, Tau Ceti `TauCeti.dgNerve.rightMappingSpaceIso`; HA
  Remark 1.3.1.12, p. 83), and essential surjectivity is `TauCeti.dgNerve.homotopyCategoryEquiv`
  (HA Remark 1.3.1.11, p. 83).

The Joyal model structure is GeneralizedCohomology §2.11's.

*Needs:* §1.3; GeneralizedCohomology §2.11; DerivedInfinityCategories §1.1.3; Tau Ceti
`TauCeti.dgNerve`, `TauCeti.dgNerve.quasicategory`, `CategoryTheory.EnrichedFunctor.mapDGNerve`,
`TauCeti.dgNerve.rightMappingSpaceIso`, `TauCeti.dgNerve.homotopyCategoryEquiv`,
`SSet.IsFullyFaithful`, `SSet.CategoricalFibration`.

### 2.2 Stability of the dg nerve

Prove that for pretriangulated `C`, `N_dg(C)` is stable (`isStable_dgNerve`). The zero object is an
object homotopy equivalent to the empty twisted complex; the suspension of `X` is `X[1]`; the
cofibre of a closed degree-zero `f : X → Y` is the cone of `f`, the object representing the twisted
complex `(Y ⊕ X[1], f)`. The triangulated structure that stability puts on `h N_dg(C)`
(StableInfinityCategories §1.7.1; HA Theorem 1.1.2.14, p. 27) is the one of §1.4 on `H⁰(C)`,
through `TauCeti.dgNerve.homotopyCategoryEquiv`, including the signs of rotation (Faonte,
Theorem 4.3.1, with Proposition 3.3.2).

*Proof route.* Faonte proves the theorem for strictly pretriangulated dg categories, through
homotopy limits in the model category of dg modules, for his big dg nerve: the simplicial nerve of
the simplicial category obtained from the Hom complexes by Dold–Kan. His Proposition 3.3.2 gives
an equivalence of ∞-categories between the big dg nerve and the dg nerve used here. For a
pretriangulated `C` the embedding `C → pretr(C)` is a quasi-equivalence (§1.4), so
`N_dg(C) → N_dg(pretr C)` is a categorical equivalence (§2.1). `pretr(C)` is strictly
pretriangulated (§1.4, item 2), and stability is invariant under categorical equivalence.
Alternatively, build the candidate cofibre squares in `N_dg(C)` from the twisted complexes
`(Y ⊕ X[1], f)` of `pretr(C)`, on the model of Tau Ceti's `TauCeti.dgNerve.mappingConeTriangle`
(which is the cone 2-simplex for dg categories of cochain complexes only), and verify the
pullback-pushout criterion of `SSet.IsStable` directly, by computing mapping spaces with
`TauCeti.dgNerve.rightMappingSpaceIso`.

This generalizes the stability and sign comparison stated for dg categories of complexes closed
under shifts and cones in EnhancedDerivedSheaves §E0.6, and makes it a corollary.

*Needs:* §§1.4, 2.1; StableInfinityCategories §1.7.1; Mathlib `CategoryTheory.Pretriangulated`;
Tau Ceti `SSet.IsStable`, `SSet.HasZeroVertex`, `TauCeti.dgNerve.mappingConeTriangle`,
`TauCeti.dgNerve.homotopyCategoryEquiv`.

**Checks.**

- For `k ≠ 0`, the dg nerve of the one-object dg category `k` is not stable: it has no zero object.
- For `C = CochainComplex (ModuleCat k) ℤ`, `Σ` of `k` in degree `0` is `k` in cohomological degree
  `−1`, and the cofibre of `0 → K` is `K`.
- The rotation of the triangle of `f` carries `−f[1]`, as in Mathlib's rotation of distinguished
  triangles.

### 2.3 Exactness and detection

Prove:

1. A dg functor between pretriangulated dg categories induces an exact functor of dg nerves: it
   preserves zero objects and cofibre squares up to equivalence, since it preserves cones up to
   homotopy equivalence.
2. A dg functor `F : C → D` with `C` pretriangulated is a quasi-equivalence exactly when its dg
   nerve is fully faithful and essentially surjective on homotopy categories
   (`isQuasiEquivalence_iff_mapDGNerve`). Full faithfulness of the nerve gives `Hⁿ` of Hom
   complexes for `n ≤ 0` (mapping spaces see only the connective truncation); shifts in
   `pretr(C)`, represented in `C`, give the remaining degrees as in §1.4, item 5, with no
   hypothesis on `D`.

*Needs:* §§1.4, 2.1–2.2; GeneralizedCohomology §2.11; EnhancedDerivedSheaves §E0.4.

**Checks.**

- For `k ≠ 0`, the hypothesis in item 2 is needed: the inclusion of `k` into `k ⊕ kε`, with `ε` in
  cohomological degree `+1`, `ε² = 0` and `d = 0`, is not a quasi-equivalence, but it is an
  isomorphism of dg nerves, since the dg nerve sees only Hom complexes in degrees `≤ 0`.

## Layer 3: k-linear stable ∞-categories

### 3.1 Small stable ∞-categories

`Cat^ex_∞` has small limits and filtered colimits, computed in `Cat∞` (StableInfinityCategories
§§6.2.3–6.2.4; HA Theorem 1.1.4.4 and Proposition 1.1.4.6, p. 35), and a stable ∞-category is
idempotent complete exactly when its homotopy category is (StableInfinityCategories §6.1.4; HA
Lemma 1.2.4.6, p. 69). Prove that `Cat^perf_∞` is a reflective subcategory with reflector `Idem`
(Cohn, §4, after Notation 4.7), and that an exact functor of stable ∞-categories is fully faithful
(respectively an equivalence) exactly when it is on homotopy categories (Blumberg–Gepner–Tabuada
(BGT), Proposition 5.10 and Corollary 5.11, in the setting of `Cat^ex_∞`, whose morphisms are the
exact functors, BGT §2.2).

`Ind` is an equivalence from `Cat^perf_∞` to the ∞-category `Pr^L_{st,ω}` of compactly generated
presentable stable ∞-categories and colimit-preserving functors that preserve compact objects, with
inverse the compact objects (HA Lemma 5.3.2.9 (1), p. 900, at `κ = ω`; Cohn, Proposition 4.12).
This is the restriction to stable objects of the equivalence `Ind_ω` between idempotent-complete
small ∞-categories with finite colimits and `Pr^L_ω` (PresentableNCategories §1.2 at `κ = ω`): on
the one side, `Ind` of a small stable ∞-category is stable (GeneralizedCohomology §2.11), and
between stable ∞-categories the functors preserving finite colimits are the exact ones
(EnhancedDerivedSheaves §E0.4); on the other, the compact objects of a stable compactly generated
presentable ∞-category contain zero, are closed under finite colimits, and are closed under the
autoequivalence `Ω`, since an autoequivalence preserves compact objects; so they form a stable
subcategory.

*Needs:* GeneralizedCohomology §2.11; StableInfinityCategories §§6.1.4, 6.2.3–6.2.4;
PresentableNCategories §1.2; EnhancedDerivedSheaves §§E0.4, E5:abstract.4, E5:presentability.1–2.

**Checks.**

- The nerve of a nonzero abelian category is not stable, so it is not an object of `Cat^ex_∞`.
- For a field `k`, the full subcategory of `D∞(k)` on complexes whose total cohomology is finite
  and even-dimensional is stable: it is closed under shifts, and under cones because
  `dim H(cone f) = dim H(X) + dim H(Y) − 2 rank H(f)`. Its homotopy category is not idempotent
  complete, since `k ⊕ k` splits into two copies of `k`, which lie outside it. Its idempotent
  completion is `Perf(k)`.

### 3.2 Symmetric monoidal structure and k-linear categories

Let `Pr^L_ω` be the ∞-category of compactly generated presentable ∞-categories and
colimit-preserving functors that preserve compact objects, and `Pr^L_{st,ω}` its full subcategory
of stable ones: the `Pr^L_κ` and `Pr^L_{κ,st}` of PresentableNCategories at `κ = ω`.

1. `Pr^L_ω` is a symmetric monoidal subcategory of `Pr^L`, with the tensor product of
   presentable ∞-categories (HA Proposition 4.8.1.15, p. 712): the tensor product of compactly
   generated presentable ∞-categories is compactly generated, its compact objects are generated
   under finite colimits and retracts by the objects `C ⊠ D` with `C`, `D` compact, and
   `⊗ : Pr^L_ω × Pr^L_ω → Pr^L_ω` preserves small colimits separately in each variable
   (PresentableNCategories §2.2 at `κ = ω`; HA Lemma 5.3.2.11 (1), (2) and (4), pp. 901–902).
2. `Sp` is a commutative algebra of `Pr^L_ω`, the forgetful functor `Mod_{Sp}(Pr^L_ω) → Pr^L_ω`
   is fully faithful with essential image `Pr^L_{st,ω}`, and `Pr^L_{st,ω}`, with the tensor product
   and unit `Sp`, is a symmetric monoidal subcategory of the stable presentable ∞-categories
   (PresentableNCategories §6.4 at `κ = ω`; HA Proposition 4.8.2.18, p. 722). Prove that
   `Pr^L_{st,ω}` is closed under small colimits in `Pr^L_ω`, so that its tensor product preserves
   small colimits separately in each variable: if `Cᵢ` is a diagram of stable objects,
   `Sp ⊗ colim Cᵢ ≃ colim (Sp ⊗ Cᵢ) ≃ colim Cᵢ` by item 1, so the colimit is stable.
3. `Ind : Cat^perf_∞ → Pr^L_{st,ω}` is an equivalence (§3.1). Transport the structure of item 2 to
   `Cat^perf_∞`: `A ⊗ B = (Ind A ⊗ Ind B)^ω`, with unit `Sp^ω` and tensor product preserving small
   colimits separately in each variable. This is the structure of Blumberg–Gepner–Tabuada,
   *Uniqueness of the multiplicative cyclotomic trace* (BGT2), §4, and Cohn, §4.
4. Prove that `Perf(k) = D∞(k)^ω` is a commutative algebra in `Cat^perf_∞`: `D∞(k)` is a
   commutative algebra in `Pr^L_st` (EnhancedDerivedSheaves §E5:abstract.4), it is compactly
   generated by its unit, and the tensor product of compact objects is compact, so it is a
   commutative algebra in `Pr^L_{st,ω}` (Cohn, Proposition 4.44, for `Perf(Hk)`).

Define `Cat^perf_k := Mod_{Perf(k)}(Cat^perf_∞)`, with the module objects of
EnhancedDerivedSheaves §E5:abstract.2, and `LinCat^ω_k := Mod_{D∞(k)}(Pr^L_{st,ω})`. Prove that
`Ind` induces an equivalence `Cat^perf_k ≃ LinCat^ω_k` (Cohn, Proposition 5.6), and that
`Cat^perf_k` is presentable. First, `Cat^perf_∞` is presentable: `Pr^L_ω` is presentable
(PresentableNCategories §2.1 at `κ = ω`; HA Lemma 5.3.2.9 (2), p. 900) and its tensor product
preserves small colimits separately in each variable (item 1), so its ∞-category of `Sp`-modules,
which is `Pr^L_{st,ω}` (item 2), is presentable (HA Corollary 4.2.3.7 (1), p. 529), and `Ind`
identifies it with `Cat^perf_∞` (§3.1). Then the tensor product of `Cat^perf_∞` preserves small
colimits separately (item 3), so HA Corollary 4.2.3.7 applies to `Perf(k)`-modules (Cohn,
Corollary 4.45).

*Needs:* §3.1; PresentableNCategories §§2.1, 2.2 and 6.4; EnhancedDerivedSheaves §§E1.3,
E5:abstract.2, E5:abstract.4, E5:presentability.1–2.

**Checks.**

- The unit of `Cat^perf_k` is `Perf(k)`, and `Perf(k) ⊗_{Perf(k)} A ≃ A`.
- Morphisms of `Cat^perf_k` carry `k`-linear structure; it is not a property of exact functors.
  For `k = ℤ[i]`, base change along complex conjugation is an exact autoequivalence `φ` of
  `Perf(ℤ[i])`, but it admits no `Perf(ℤ[i])`-linear structure for the standard module structure
  on both sides: linearity would give `φ(M) ≃ M ⊗ φ(ℤ[i]) ≃ M`, while `φ` sends `ℤ[i]/(2 + i)` to
  `ℤ[i]/(2 − i)`, which is not isomorphic to it.

## Layer 4: Spectral categories

This layer owns the part of the theory of spectral categories that the comparison theorem of
Layer 5 uses, at the generality it needs: categories enriched in symmetric spectra of simplicial
sets and in modules over the commutative ring spectrum `Hk`. Symmetric spectra, `Hk` and the model
structure on `Hk`-modules are GeneralizedCohomology's (§§2.2–2.4 and 2.7 there).

### 4.1 Hk-module spectra

`Hk` is the Eilenberg–Mac Lane commutative symmetric ring spectrum of GeneralizedCohomology §2.7;
for `k : Type` it is Tau Ceti's `TauCeti.SymmetricSpectrum.eilenbergMacLane k`, a commutative
monoid object of `TauCeti.SymmetricSpectrum`.
The stable model structure on `Hk`-modules in symmetric spectra, transferred from symmetric
spectra, is GeneralizedCohomology §2.4's, which gives it for modules over every strict ring
spectrum. Prove that, `Hk` being commutative, it is cofibrantly generated, symmetric monoidal for
`∧_{Hk}` and satisfies the monoid axiom (Schwede–Shipley, *Algebras and modules in monoidal model
categories* (SS), Theorem 4.1 (2) of the published version, Theorem 3.1 (2) of
arXiv:math/9801082v1, applied to the stable model structure on symmetric spectra with the
pushout-product and monoid axioms of GeneralizedCohomology §2.4).

Prove Shipley's comparison: there is a zig-zag of weak monoidal Quillen equivalences between the
projective model structure of §1.1 and `Hk`-modules, passing through symmetric spectra in
`Ch(k)`, in `Ch_{≥0}(k)` and in simplicial `k`-modules (Shipley, *HZ-algebra spectra are
differential graded algebras*, Propositions 2.10 and 4.9, Theorem 1.1 and Corollary 2.15). Shipley
works over `ℤ` and states that `ℤ` may be replaced by any discrete commutative ring in each of
these adjunctions (Shipley, §2.2, first paragraph) and in the statements of Propositions 2.9 and
2.10 (Shipley, §2.3, after Proposition 2.10). On underlying ∞-categories the comparison is the
symmetric monoidal equivalence `D∞(k) ≃ Mod_{Hk}` of EnhancedDerivedSheaves
§E5:spectra-comparison, and it carries `k` to `Hk`.

*Needs:* §§1.1–1.2; GeneralizedCohomology §§2.2–2.4, 2.7; EnhancedDerivedSheaves
§E5:spectra-comparison; ModelCategories §§2.2, 4.1.4.

**Checks.**

- The unit `Hk` is cofibrant as an `Hk`-module, and `π₀ Hk = k` with no other homotopy.

### 4.2 Spectral categories and their Morita theory

Let `Spcat` be the category of small categories enriched in symmetric spectra, and `Hk-Cat` that of
small categories enriched in `Hk`-modules. Construct:

1. The Dwyer–Kan model structure on `Spcat`: weak equivalences the spectral functors inducing
   stable equivalences of mapping spectra and equivalences of homotopy categories (Tabuada,
   *Homotopy theory of spectral categories*, Theorem 5.10; BGT Theorem 2.2 and Corollary 2.4).
2. The Dwyer–Kan model structure on `Hk-Cat`, with the analogous weak equivalences, right proper
   (Tabuada, *Generalized spectral categories, topological Hochschild homology and trace maps*
   (Tabuada AGT), Theorem 7.25, for a commutative symmetric ring spectrum `R`, here `R = Hk`).
3. Morita equivalences of spectral categories: functors whose image under `Ψ_perf`, the
   idempotent-complete stable ∞-category of perfect modules, is an equivalence in `Cat^perf_∞`
   (BGT Definition 4.21). A functor of `Hk`-categories is a Morita equivalence when its
   underlying spectral functor is.
4. Let `Spcat^c` be the full subcategory of `Spcat` on the spectral categories that are cofibrant
   for the structure of item 1 (BGT's `(Cat_S)^c`, §4).
   `Ψ_perf` exhibits `Cat^perf_∞` as the localization of `N(Spcat^c)[DK⁻¹]` at the Morita
   equivalences: `Ψ_perf` has a fully faithful accessible right adjoint (BGT Theorem 4.23, deduced
   from Theorem 4.22; Cohn, Theorem 4.9).
5. The pointwise-cofibrant spectral categories `Spcat^flat` are closed under the smash product,
   which preserves Morita equivalences in each variable, every spectral category is Morita
   equivalent to one with the same objects (BGT2 Proposition 4.1), and
   `N(Spcat^flat)[W⁻¹] ≃ Cat^perf_∞` (BGT2 Proposition 4.4). The symmetric monoidal localization of
   HA Proposition 4.1.7.4 (p. 486) makes `N(Spcat^flat)[W⁻¹]` symmetric monoidal, and the
   equivalence is symmetric monoidal (BGT2 Theorem 4.6; Cohn, Theorem 4.42).

*Needs:* §§3.1–3.2, 4.1; GeneralizedCohomology §§2.3–2.4, 2.11; ModelCategories §4.1.4;
EnhancedDerivedSheaves §E5:abstract.3.

**Checks.**

- The one-object spectral category with endomorphisms the sphere spectrum `S` goes to `Sp^ω`
  under `Ψ_perf`, the unit of `Cat^perf_∞`.

### 4.3 Tabuada's comparison of dg categories and Hk-categories

Prove that there is a zig-zag of four Quillen equivalences between `dgcat_k` with the Dwyer–Kan
structure of §1.3 and `Hk-Cat` with that of §4.2, lifting Shipley's zig-zag of §4.1 to enriched
categories (Tabuada AGT, Theorem 1.1, with the four steps in Remarks 4.46, 6.1 and 6.2,
Proposition 8.1 and §9). On categories with one object it is Shipley's zig-zag (Tabuada AGT, §9,
the remark after the definition of `Θ`).

Tabuada writes the proof over `ℤ` and states that all results remain valid over any unital
commutative ring (Tabuada AGT, §3, first paragraph). The reason, written out step by step.

- Remark 4.46 applies Theorem 4.45, whose condition S) asks that `− ⊗ K` be a Quillen
  equivalence of the enriching category; for `Ch(k)` and `K = k[1]` this functor is the shift, an
  automorphism.
- Remarks 6.1 and 6.2 apply Tabuada's lifting criterion (Tabuada AGT, Theorem 5.1), which is
  stated for general enriching categories, to Shipley's monoidal Quillen equivalences between
  symmetric spectra in `Ch(k)` and in `Ch_{≥0}(k)`, and in `Ch_{≥0}(k)` and in simplicial
  `k`-modules, which hold for every discrete commutative ring (§4.1). The reflection condition R)
  of Theorem 5.1 asks that truncation `τ_{≥0}` and normalization reflect the homotopy-category
  condition; over `k` as over `ℤ`, neither changes `H⁰` (respectively `π₀`) of the Hom objects.
- Proposition 8.1 is proved directly through Proposition 3.13 (a Quillen adjunction is a Quillen
  equivalence when its right adjoint reflects weak equivalences between fibrant objects and the
  derived unit is a weak equivalence on cofibrant objects), with the reflection condition R) for
  the forgetful functor from simplicial `k`-modules to simplicial sets, which does not change `π₀`
  of the Hom objects.

Then prove that a dg functor is a Morita equivalence (Convention 6) exactly when its image in
`Hk-Cat` is (Cohn, Proposition 3.24). Proof: the zig-zag extends to modules over enriched
categories with many objects (Shipley, Corollary 2.15 and the sentence after it), naturally in the
category, so for each dg category `C` the derived category `D(C)` is equivalent to the homotopy
category of right modules over the corresponding `Hk`-category, compatibly with restriction along
functors. Restriction along `F` is an equivalence on one side exactly when it is on the other.
On the `Hk` side this is the Morita equivalence of §4.2, item 3: a right module over the underlying
spectral category of an `Hk`-category `A` is the same as an `Hk`-linear one, `Hk` acting through the
units `Hk → A(a, a)`, for which composition is bilinear; and `Ψ_perf` of a spectral functor is an
equivalence exactly when restriction of modules along it is, since `Ind` of it is induction of
modules, the left adjoint of restriction (§3.1). Hence the zig-zag induces an equivalence
`Hmo_∞ ≃ N(Hk-Cat)[Mor⁻¹]` (Cohn, Corollary 3.25, at the level of underlying ∞-categories).

*Needs:* §§1.3, 1.5, 4.1–4.2; DGAInfinity §§5.1, 6.3; GeneralizedCohomology §2.11;
ModelCategories §2.2.

**Checks.**

- For `C = k`, one object, the image is `Hk`, and the equivalence of derived categories is
  `D(k) ≃ Ho(Hk-modules)`.

### 4.4 Perf(Hk)-module categories

Let `Perf(Hk)^cell` be the spectral category of cell `Hk`-modules that are perfect (Cohn,
Definition 3.10 and Notation 3.11), symmetric monoidal under `∧_{Hk}`, generated by `Hk` under
finite colimits and tensors with finite spectra (Cohn, Proposition 3.14), with associated
∞-category `Perf(Hk)` (Cohn, Definition 4.43 and Proposition 4.44). Define
`Mod_{Perf(Hk)^cell}(Spcat)`, the spectral categories with a `Perf(Hk)^cell`-action preserving
finite colimits and tensors with finite spectra in each variable, and its Morita equivalences,
those of the underlying spectral categories (Cohn, Definitions 3.17–3.19).

Prove:

1. On categories closed under finite colimits and tensors with finite spectra, an `Hk`-category is
   the same as a `Perf(Hk)^cell`-module category, by the identity on underlying spectral categories
   (Cohn, Proposition 3.21). An action of `Hk` on every mapping spectrum is an action of the
   one-object spectral category `*/Hk`; the `Perf(Hk)^cell`-action is its enriched left Kan
   extension along `*/Hk → Perf(Hk)^cell`, which exists because the category is closed under the
   finite colimits and tensors that generate `Perf(Hk)^cell` from `Hk`.
2. `N(Hk-Cat)[Mor⁻¹] ≃ N(Mod_{Perf(Hk)^cell}(Spcat))[W'⁻¹]` (Cohn, Proposition 4.3). The
   argument is the following localization lemma, applied on each side to the inclusion `i` of the
   categories closed under finite colimits and tensors with finite spectra, with `R` the Morita
   fibrant replacement, which lands there (Cohn, Remark 2.32 and Proposition 2.33): if `i : A' → A`
   preserves weak equivalences and `R : A → A'` preserves weak equivalences and comes with natural
   weak equivalences `X → iRX` and `Y → RiY`, then `i` and `R` induce inverse equivalences of
   relative localizations. Proof: by the universal property of relative localization
   (GeneralizedCohomology §2.11) both functors descend, and the two natural transformations, whose
   components are weak equivalences, become natural equivalences. Item 1 identifies the two
   subcategories. Here the second transformation must be one of functors `A' → A'`: its
   components, the Yoneda embeddings of `Y` into its perfect modules, must preserve finite colimits
   and tensors with finite spectra, as the morphisms of the subcategories do (Cohn, Notation 3.20).
   A Yoneda embedding preserves cotensors on the nose, but it need not preserve tensors or finite
   colimits, and Cohn, Proposition 2.33, treats only the values of `R` on morphisms; so this
   application of the lemma is a step that this roadmap states without a source. Cohn cites HA
   Remark 1.3.4.16 here; that remark is about cofibrant, fibrant and bifibrant objects of a model
   category and is an instance of the same lemma. In particular
   `N(Mod_{Perf(Hk)^cell}(Spcat))[W'⁻¹]` is presentable, being equivalent to `Hmo_∞` (§§4.3,
   5.1); Cohn deduces this from a combinatorial Morita model structure on `Hk-Cat` instead
   (Cohn, Corollary 4.4).
3. The inclusion of the module categories whose underlying spectral category is pointwise
   cofibrant (`Mod_{Perf(Hk)^cell}(Spcat)^flat`) induces an equivalence of localizations at `W'`.
   Cohn uses this in §5 without comment. By the lemma of item 2 it suffices to give a functor
   `Q' : Mod_{Perf(Hk)^cell}(Spcat) → Mod_{Perf(Hk)^cell}(Spcat)^flat` with a natural Morita
   equivalence `Q'M → M`. On underlying spectral categories such a functor exists: BGT2
   Proposition 4.1 (1) gives a functorial Morita replacement by a pointwise-cofibrant spectral
   category with the same objects, namely cofibrant replacement in the Dwyer–Kan structure. The
   standard results that would carry a module structure along do not apply here: HA Example 4.1.7.6
   (p. 487), Proposition 4.3.3.15 and Theorem 4.3.3.17 all assume a monoidal model category, and the
   Dwyer–Kan structure on `Spcat` is not monoidal for the pointwise smash product (Cohn, §4.6, first
   paragraphs; BGT2 §4, first paragraphs); and a `Perf(Hk)^cell`-module category in Cohn's sense
   carries coherence isomorphisms, so it is not a strict module over a monoid in `Spcat`. A proof
   must therefore construct `Q'` directly, for instance from a cofibrant replacement on `Spcat` that
   is lax monoidal for the pointwise smash product. With the step named in item 2, this is one of
   the two steps of Cohn's route that this roadmap states without a source.

Cohn's proofs of items 1 and 2 are brief; the routes above are his, with the inputs named.

*Needs:* §§4.1–4.3, 5.1; GeneralizedCohomology §2.11.

## Layer 5: The comparison theorem

### 5.1 Hqe and Hmo as ∞-categories

Define `Hqe_∞` and `Hmo_∞` as relative localizations (Convention 10). Through §§1.3 and 1.5 they are
the underlying ∞-categories of the two model structures, with homotopy categories Mathlib's
localizations `Hqe` and `Hmo`, and both are presentable, as underlying ∞-categories of combinatorial
model categories (DerivedInfinityCategories §3.6.1; HA Proposition 1.3.4.22, p. 118): the structure
of §1.3 is combinatorial, and so is that of §1.5 (Cohn, Proposition 2.30). Mapping spaces are
Toën's: `Map_{Hqe_∞}(C, D)` is the nerve of the category of right quasi-representable
`C ⊗^L Dᵒᵖ`-modules and their quasi-isomorphisms (Toën, Theorem 4.2 and Corollary 4.8), and
`Map_{Hmo_∞}(C, D)` is `Map_{Hqe_∞}(C, D̂_pe)` for the Morita fibrant replacement `D̂_pe` of §1.5,
that is, the nerve of the category of `C ⊗^L Dᵒᵖ`-modules `M` with every `M(X, −)` perfect, and
their quasi-isomorphisms (Toën, Theorems 4.2, 6.1 and 7.2(2), with the perfect Morita morphisms of
Definition 7.1).

*Needs:* §§1.3, 1.5; DerivedInfinityCategories §3.6.1; GeneralizedCohomology §2.11; DGAInfinity
§§5.1, 5.5, 6.5.

### 5.2 Morita invariance of the dg nerve

Prove that `Ψ` sends a dg functor to an equivalence exactly when it is a Morita equivalence, so it
descends to a conservative functor `Ψ̄ : Hmo_∞ → Cat^perf_∞`. By BGT Corollary 5.11 and HA Lemma
1.2.4.6, `Ψ(F)` is an equivalence exactly when the idempotent completion of `H⁰(pretr F)` is one
(§2.2), which is the criterion of §1.5.

*Needs:* §§1.5, 2.2–2.3, 3.1.

### 5.3 The comparison theorem

Prove `Hmo_∞ ≃ Cat^perf_k` (Cohn, Corollary 5.5). The route is Cohn's (§5):

1. *The functor.* The symmetric monoidal localization `N(Spcat^flat) → N(Spcat^flat)[W⁻¹]` (§4.2,
   item 5) sends a `Perf(Hk)^cell`-module category to a `Perf(Hk)`-module: the nerve of a module
   object in a monoidal category is a module object in its nerve (Cohn, Proposition 4.35), and
   the image of `Perf(Hk)^cell` is `Perf(Hk)`. This defines
   `θ : N(Mod_{Perf(Hk)^cell}(Spcat)^flat)[W'⁻¹] → Mod_{Perf(Hk)}(N(Spcat^flat)[W⁻¹])` (Cohn, §5,
   before Theorem 5.1).
2. *θ is an equivalence* (Cohn, Theorem 5.1), by the Barr–Beck–Lurie comparison criterion (HA
   Corollary 4.7.3.16, p. 689) applied to the forgetful functors `G` and `G'` of the source and
   target of `θ` to `N(Spcat^flat)[W⁻¹]`:
   - both have geometric realizations, being presentable: the source by §4.4, items 2 and 3, the
     target by HA Corollary 4.2.3.7 and §3.2;
   - `G'` has a left adjoint (HA Corollary 4.2.4.8, p. 531), is conservative (HA Corollary 4.2.3.2,
     p. 527) and preserves geometric realizations (HA Corollary 4.2.3.5, p. 528);
   - `G` preserves limits; it is conservative by the definition of `W'`; it preserves geometric
     realizations and filtered colimits because the `Perf(Hk)^cell`-action preserves colimits in
     each variable, so it is accessible; being a limit-preserving accessible functor between
     presentable ∞-categories, it has a left adjoint (EnhancedDerivedSheaves §E3.2, the adjoint
     functor theorem);
   - the comparison `G'F' → GF` is an equivalence, both sides being `Perf(Hk) ⊗ −` (HA Corollary
     4.2.4.8).

   The criterion follows from the Barr–Beck–Lurie theorem (EnhancedDerivedSheaves
   §E5:abstract.5): by the first three bullets `G` and `G'` are monadic, so the source and target of
   `θ` are the modules over the monads `GF` and `G'F'` of `N(Spcat^flat)[W⁻¹]`, compatibly with the
   forgetful functors; as `G'θ ≃ G`, `θ` is restriction along the map of monads `G'F' → GF`, which
   is an equivalence by the last bullet.
3. *Assembly.* Compose with `N(Spcat^flat)[W⁻¹]^⊗ ≃ (Cat^perf_∞)^⊗` (§4.2, item 5; Cohn, Corollary
   5.2), with `N(Hk-Cat)[Mor⁻¹] ≃ N(Mod_{Perf(Hk)^cell}(Spcat))[W'⁻¹]` (§4.4; Cohn, Corollaries
   5.3 and 5.4), with `Hmo_∞ ≃ N(Hk-Cat)[Mor⁻¹]` (§4.3), and with `Perf(Hk) ≃ Perf(k)` as
   commutative algebras in `Cat^perf_∞` (§4.1). This gives `Θ : Hmo_∞ ≃ Cat^perf_k`.
4. *Large version.* Composing with `Ind` (§3.2), `Hmo_∞ ≃ LinCat^ω_k` (Cohn, Corollary 5.7).

Consequences: every object of `Cat^perf_k` is `Θ(C)` for a Morita fibrant dg category `C`, and two
Morita fibrant dg categories with equivalent images are quasi-equivalent (§1.5); `Hmo(C, D)` is
the set of equivalence classes of morphisms `Θ(C) → Θ(D)` in `Cat^perf_k`.

No identification of the underlying functor of `Θ` with `Ψ̄` of §5.2 is stated here.

*Needs:* §§3.2, 4.1–4.4, 5.1; EnhancedDerivedSheaves §§E3.2, E5:abstract.2, E5:abstract.5.

**Checks.**

- `Θ(k) = Perf(k)` and `Θ(M₂(k)) ≃ Perf(k)`, as `k` and `M₂(k)` are Morita equivalent.
- For a field `k`, `Θ(k[x]/x²)`, with `x` in degree `0`, is not equivalent to `Perf(k)`: in the
  homotopy category of `Perf(k)` every endomorphism algebra of an object is semisimple, being a
  product of matrix algebras over `k`, while the generator of `Θ(k[x]/x²)` has endomorphism algebra
  `k[x]/x²`.

## Layer 6: Localization and Verdier quotients

### 6.1 The Drinfeld quotient and the Verdier quotient

Let `B ⊆ C` be a full dg subcategory, with the flatness hypothesis of DGAInfinity §7.2 (or after the
homotopically flat replacement of DGAInfinity §7.1). The dg functor `C → C/B` kills `B` up to
homotopy, so `N_dg(pretr C) → N_dg(pretr(C/B))` factors through the stable quotient
`N_dg(pretr C)/N_dg(pretr B)` of GeneralizedCohomology §2.11. Prove that the factorization is an
equivalence, and hence `Ψ(C/B) ≃ Idem(N_dg(pretr C)/N_dg(pretr B))`.

*Proof route.* The homotopy category of the stable quotient, triangulated as in
StableInfinityCategories §1.7.1, is the Verdier quotient `H⁰(pretr C)/H⁰(pretr B)`, by the filtered
mapping formula of GeneralizedCohomology §2.11 (BGT Proposition 5.14 at `κ = ω`, for a fully
faithful exact functor of small stable ∞-categories). On homotopy categories the factorization is
Drinfeld's comparison `C^tr/B^tr ≃ (C/B)^tr` (DGAInfinity §7.2; Drinfeld, Theorem 3.4). BGT
Corollary 5.11 then gives an equivalence of stable ∞-categories.

*Needs:* §§2.2–2.3, 5.2; DGAInfinity §§7.1–7.2; GeneralizedCohomology §2.11;
StableInfinityCategories §1.7.1; Mathlib `CategoryTheory.ObjectProperty.trW`.

**Checks.**

- For `B = C` the quotient is zero on both sides, as in DGAInfinity §7.1, Checks.
- Without `Idem` the comparison with `Ψ(C/B)` fails in general: the Verdier quotient of idempotent
  complete categories need not be idempotent complete, which is why exact sequences in
  `Cat^perf_∞` complete the quotient (BGT Proposition 5.13).

### 6.2 Exact sequences

A sequence `A → B → C` of `Hqe` whose composite is zero in `Hmo` is exact in Keller's sense when
`A → B` induces an equivalence of `Perf(A)` onto a thick subcategory of `Perf(B)` and `B → C`
induces an equivalence of the idempotent completion of the Verdier quotient with `Perf(C)`
(Keller, ICM 2006, Theorem 4.11 (ii), and the definition after it). For a full dg subcategory, the
sequence `B ⊆ C → C/B` of §6.1 is exact. Prove that a sequence `A → B → C` as above is exact
exactly when `Ψ` of it is exact in `Cat^perf_∞` in the sense of RefinedTraceMethods §4.9 (BGT
Definitions 5.8 and 5.12, equivalently Proposition 5.13): the composite is zero, the first functor
is fully faithful, and the induced functor from the idempotent completion of the Verdier quotient
is an equivalence.

*Needs:* §§5.2, 6.1; EnhancedDerivedSheaves §E5:presentability.3; RefinedTraceMethods §4.9.

**Checks.**

- For a commutative ring `R` and `f ∈ R`, the dg categories of perfect complexes give a sequence
  `Perf_f(R) → Perf(R) → Perf(R[1/f])`, with `Perf_f(R)` the perfect complexes whose cohomology is
  killed by inverting `f`. It is exact on both sides: `Perf(R[1/f])` is the idempotent completion
  of the Verdier quotient, and the quotient itself need not be idempotent complete.

### 6.3 Ind and compact objects

For `B ⊆ C` as in §6.1, `Ind` of the sequence `Ψ(B) → Ψ(C) → Ψ(C/B)` is the localization sequence
of EnhancedDerivedSheaves §E5:presentability.3: `Ind(Ψ(C/B))` is the Verdier quotient of
`Ind(Ψ(C))` by `Ind(Ψ(B))`, with compact objects `Idem` of the small quotient. On derived
categories this is the localization `D(C) → D(C/B)`, with kernel the localizing subcategory
generated by `B` (Keller, ICM 2006, Theorem 4.11 (iii)).

*Needs:* §§6.1–6.2, 7.1; EnhancedDerivedSheaves §E5:presentability.3.

## Layer 7: Derived categories, idempotent completion and t-structures

### 7.1 Derived categories of dg modules

Prove that `Ind(Ψ(C))` is the derived ∞-category of right dg `C`-modules: the dg nerve of the dg
category of cofibrant right `C`-modules (projective model structure, §1.1 objectwise), a stable
presentable ∞-category compactly generated by the representables. Its homotopy category is
DGAInfinity's `D(C)` (§5.1 there), and its compact objects are `Ψ(C)`, with homotopy category
`Perf(C)` (DGAInfinity §5.5).

For `C = k`, `Ind(Ψ(k))` is `D∞(k)` of EnhancedDerivedSheaves §E1.3, through the comparison of
cofibrant and K-injective resolutions (§1.1), and hence `Mod_{Hk}` (EnhancedDerivedSheaves
§E5:spectra-comparison). For a Grothendieck abelian `k`-linear category `A`, the dg nerve of Tau
Ceti's `TauCeti.KInjectiveDGCategory A` is the dg nerve of a pretriangulated dg category, and its
stable structure is that of §2.2.

In particular `Ψ(k)`, the compact objects of `Ind(Ψ(k)) ≃ D∞(k)`, is `Perf(k)` (Convention 9).

*Needs:* §§1.1, 2.2, 3.2, 5.2; DGAInfinity §§5.1, 5.5; EnhancedDerivedSheaves §§E1.3,
E5:presentability.1, E5:spectra-comparison; Tau Ceti `TauCeti.KInjectiveDGCategory`,
`TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`.

**Checks.**

- For a field `k`, the compact objects of `Ind(Ψ(k))` are the complexes with finite-dimensional
  total cohomology, and the countable sum `⊕_ℕ k` is not compact.

### 7.2 Idempotent completion

Prove: for pretriangulated `C`, `N_dg(C)` is idempotent complete exactly when `H⁰(C)` is
(StableInfinityCategories §6.1.4; HA Lemma 1.2.4.6), so `C` is Morita fibrant exactly when `N_dg(C)`
is an idempotent-complete stable ∞-category. For every `C`, `Ψ(C) ≃ N_dg(Ĉ_perf)`, with `Ĉ_perf` the
Morita fibrant replacement of §1.5: Morita fibrant replacement on the dg side is `Idem` on the
∞-side.

*Needs:* §§1.5, 2.2, 5.2; StableInfinityCategories §6.1.4.

**Checks.**

- The bounded derived dg category of finitely generated projective modules over a ring `R` is
  Morita fibrant, and `Ψ` of it is `Perf(R)`.

### 7.3 t-structures

For pretriangulated `C`, a t-structure on `C` is a t-structure on the triangulated category `H⁰(C)`
of §1.4, in Mathlib's cohomological convention (`CategoryTheory.Triangulated.TStructure`). Prove:

1. t-structures on `H⁰(C)` correspond to t-structures on `N_dg(C)` in the sense of
   GeneralAlgebraicKTheoryPartII §3.1 (a t-structure on its homotopy category, HA Definition
   1.2.1.4, p. 38), through the triangulated equivalence `H⁰(C) ≃ h N_dg(C)` of §2.2, with the
   triangulated structure of StableInfinityCategories §1.7.1 on `h N_dg(C)`, after converting
   Mathlib's cohomological indexing to the homological one.
2. The hearts agree (`CategoryTheory.Triangulated.TStructure.heart`), and boundedness agrees
   (`CategoryTheory.Triangulated.TStructure.bounded`).
3. A dg functor between pretriangulated dg categories is t-exact
   (`CategoryTheory.Functor.TExact`) exactly when its dg nerve is t-exact.
4. A t-structure is invariant under quasi-equivalence of pretriangulated dg categories, and
   restricts to a full pretriangulated dg subcategory exactly when it restricts to the full
   subcategory of `H⁰` (`CategoryTheory.ObjectProperty.HasInducedTStructure`).

No statement is made about extending a t-structure along `C → Ψ(C)` when `H⁰(C)` is not
idempotent complete.

*Needs:* §§1.4, 2.2; GeneralAlgebraicKTheoryPartII §3.1; StableInfinityCategories §1.7.1; Mathlib
`CategoryTheory.Triangulated.TStructure`, `CategoryTheory.Functor.TExact`,
`CategoryTheory.ObjectProperty.HasInducedTStructure`.

**Checks.**

- For the dg category of bounded complexes of finite-dimensional vector spaces over a field `k`,
  the standard t-structure has heart the finite-dimensional vector spaces, and `Σ` shifts it by
  one homological degree, that is, to cohomological degree `−1`.
- For a field `k` and `R = k[x]/(x²)`, the standard t-structure on `D(R)` does not restrict to
  `Perf(R)`: the perfect complex `R →x R` in degrees `−1, 0` has `H⁰ = k`, which has infinite
  projective dimension over `R` and so is not perfect.

## Scope and ownership

Owned here: the projective model structure on `CochainComplex (ModuleCat k) ℤ` and its monoidal
properties (§§1.1–1.2); the Dwyer–Kan and Morita model structures on small dg categories (§§1.3,
1.5); the pretriangulated and Morita fibrant predicates and their basic theory (§1.4); the dg nerve
as a right Quillen functor, its stability on pretriangulated dg categories and the detection of
quasi-equivalences (Layer 2); `Cat^perf_∞` with the symmetric monoidal structure transported from
`Pr^L_{st,ω}`, `Cat^perf_k` and `LinCat^ω_k` (§§3.1–3.2); the monoidal properties of `Hk`-module
spectra, Shipley's comparison over `k`, the Dwyer–Kan structures on spectral and `Hk`-categories,
their Morita theory, Tabuada's comparison over `k` and `Perf(Hk)`-module categories (Layer 4);
`Hqe_∞`, `Hmo_∞`, Morita invariance of the dg nerve and the comparison theorem (Layer 5); the
comparisons of quotients, derived categories, idempotent completion and t-structures (Layers 6–7).

Used from elsewhere and not reproved: dg categories, quasi-equivalences, twisted objects, the dg
nerve and its homotopy category and mapping spaces (Tau Ceti); derived categories of dg modules,
`pretr`, `Perf`, Morita equivalences, the Morita bicategory and Drinfeld quotients with Drinfeld's
comparison (DGAInfinity Layers 5–7); the dg nerve comparisons for complexes, `Idem`, `Ind`,
presentable categories and their tensor product, module objects, monoidal localization, the
Barr–Beck–Lurie theorem and `D∞(k)` (EnhancedDerivedSheaves); relative localization, `Cat∞`, the
stable quotient and `Ind_κ` (GeneralizedCohomology §2.11); symmetric spectra, their stable model
structure, its monoidal properties, the transferred model structures on modules over strict ring
spectra, among them `Hk`-modules, and Eilenberg–Mac Lane ring spectra (GeneralizedCohomology
§§2.2–2.4, 2.7); the symmetric monoidal equivalence `D∞(k) ≃ Mod_{Hk}` (EnhancedDerivedSheaves
§E5:spectra-comparison); Quillen equivalences and the recognition theorem for cofibrantly
generated model structures (ModelCategories); t-structures on stable ∞-categories
(GeneralAlgebraicKTheoryPartII §3.1); the triangulated homotopy category of a stable ∞-category,
the idempotent-completeness criterion and limits and filtered colimits in `Cat^ex_∞`
(StableInfinityCategories §§1.7.1, 6.1.4, 6.2.3–6.2.4); full faithfulness of the dg nerve of a dg
functor that is a quasi-isomorphism on Hom complexes, and presentability of the underlying
∞-category of a combinatorial model category (DerivedInfinityCategories §§1.1.3 and 3.6.1); the
equivalence between `Pr^L_ω` and idempotent-complete small ∞-categories with finite colimits,
presentability of `Pr^L_ω`, its symmetric monoidal structure, and `Pr^L_{st,ω}` as the `Sp`-modules
in `Pr^L_ω` (PresentableNCategories §§1.2, 2.1, 2.2 and 6.4); exact sequences of small
idempotent-complete stable ∞-categories (RefinedTraceMethods §4.9).

Overlaps and consumers:

- The open roadmap LocalizationOfDGCategories states the same projective model structure (its §1.1),
  the same Tabuada model structure with `Hqe` and `Hmo` as its homotopy categories (its §1.3), and
  Toën's description of morphisms in `Hqe` (its §1.4), which is `π₀` of the mapping spaces of §5.1
  here. These statements are owned here (§§1.1, 1.3 and 5.1). This roadmap does not use it.
- The open roadmap RealizationAndSimpleMindedCollections states dg and stable statements about
  hearts and realization functors. Its comparisons between pretriangulated dg categories and stable
  ∞-categories are instances of Layers 2, 5 and 7 here. This roadmap does not use it.
- EnhancedDerivedSheaves §E0.6 states the stability and sign comparison for dg categories of
  complexes closed under shifts and cones; §2.2 here proves it for every pretriangulated dg
  category.
- The open roadmap EnrichedHomotopyTheory states the Dwyer–Kan model structure on categories
  enriched in a monoidal model category under Muro's hypotheses; §1.3 here is the dg instance,
  proved directly.
- The open InfinityCategoryTheory roadmaps develop ∞-categorical localization, presentability of
  underlying ∞-categories of combinatorial model categories, and Verdier quotients of stable
  ∞-categories. For localization and Verdier quotients this roadmap uses GeneralizedCohomology
  §2.11 and EnhancedDerivedSheaves. From the InfinityCategoryTheory roadmaps it takes only the
  statements of StableInfinityCategories and DerivedInfinityCategories listed above, which those
  roadmaps own.

Not in this roadmap: spectral categories beyond what Layer 4 uses (general ring spectra, the Morita
model structure on spectral categories); Haugseng's equivalence between dg categories and categories enriched in `D∞(k)` (Haugseng,
Theorem 5.8 and Example 5.11), which needs a theory of enriched ∞-categories that no roadmap owns;
`A∞`-categories and Faonte's `A∞`-nerve; noncommutative motives and additive invariants.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory` with `HomotopicalAlgebra.weakEquivalences` and
  `HomotopicalAlgebra.fibrations`, `HomologicalComplex.quasiIso`, `CochainComplex`.
- `CategoryTheory.MonoidalCategory.Arrow.pushoutProduct`, `CategoryTheory.MorphismProperty.pushouts`,
  `CategoryTheory.MorphismProperty.transfiniteCompositions`.
- `CategoryTheory.EnrichedFunctor`, `CategoryTheory.EnrichedFunctor.comp`,
  `CategoryTheory.EnrichedCat`.
- `SSet.Quasicategory`, `SSet.mapHomotopyCategory`.
- `CategoryTheory.Pretriangulated`, `CategoryTheory.Functor.IsTriangulated`,
  `CategoryTheory.ObjectProperty.IsTriangulated`, `CategoryTheory.ObjectProperty.trW`.
- `CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi`,
  `CategoryTheory.Idempotents.functorExtension₂`, `CategoryTheory.MorphismProperty.llp`,
  `CategoryTheory.Limits.IsTerminal`.
- `CategoryTheory.Triangulated.TStructure` with `heart` and `bounded`,
  `CategoryTheory.Functor.TExact`, `CategoryTheory.ObjectProperty.HasInducedTStructure`.

### From Tau Ceti

- `TauCeti.DGCategory`, `TauCeti.DGHomotopyCategory`, `TauCeti.DGFullSubcategory`,
  `TauCeti.tensorEnrichedCategory`.
- `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`,
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`,
  `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`,
  `CategoryTheory.EnrichedFunctor.mapOneSided`,
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapOneSided`.
- `CategoryTheory.EnrichedCat.category`.
- `TauCeti.DGShiftClosure.ι`, `TauCeti.DGAdditiveClosure.embedding`,
  `TauCeti.DGTwistedObject.embedding`, `TauCeti.DGTwistedObject.oneSided`,
  `TauCeti.DGTwistedObject.isTriangulated_oneSided`,
  `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`,
  `CategoryTheory.EnrichedFunctor.mapDGTwistedComplex`.
- `TauCeti.DGKaroubi.isEquivalence_homotopyCategoryToKaroubi_iff`,
  `TauCeti.DGKaroubi.isQuasiEquivalence_toDGKaroubi`.
- `TauCeti.dgNerve`, `TauCeti.dgNerve.quasicategory`, `CategoryTheory.EnrichedFunctor.mapDGNerve`,
  `TauCeti.dgNerve.homotopyCategoryEquiv`, `TauCeti.dgNerve.rightMappingSpaceIso`,
  `TauCeti.dgNerve.mappingConeTriangle`.
- `TauCeti.KInjectiveDGCategory`, `TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`,
  `CochainComplex.modelCategoryInjective.instModelCategory`.
- `SSet.IsStable`, `SSet.HasZeroVertex`, `SSet.IsFullyFaithful`, `SSet.CategoricalFibration`.
- `TauCeti.SymmetricSpectrum`, `TauCeti.SymmetricSpectrum.eilenbergMacLane`.

### From DGAInfinity

- §5.1: derived categories `D(C)` of small dg categories, with their triangulated structure.
- §5.4: the pretriangulated envelope `pretr(C)` as a full dg subcategory of one-sided twisted
  objects, with `H⁰` the triangulated subcategory `TauCeti.DGTwistedObject.oneSided`.
- §5.5: `Perf(C)` as the compact objects of `D(C)`.
- §§6.3–6.5: Morita equivalences, compact generators and the Morita bicategory, with Toën's
  description of perfect Morita morphisms.
- §§7.1–7.2: the dg quotient `C/B` and Drinfeld's comparison `C^tr/B^tr ≃ (C/B)^tr` under the
  stated flatness hypotheses.

### From EnhancedDerivedSheaves

- §E0.4: fibres, cofibres, suspension and exactness in stable quasicategories.
- §E1.3: `D∞(k)`, the dg nerve of K-injective complexes of `k`-modules.
- §E3.2: the adjoint functor theorem: a functor between presentable ∞-categories has a left
  adjoint exactly when it is accessible and preserves small limits.
- §E5:abstract.2: module objects `LMod_A(M)` and `Mod_A(C)`.
- §E5:abstract.3: symmetric monoidal localization.
- §E5:abstract.4: the symmetric monoidal structure on `D∞(k)`, and idempotent completion `Idem`
  with its universal property and monoidal extension.
- §E5:abstract.5: the Barr–Beck–Lurie theorem: for an adjunction `F ⊣ G`, the comparison functor
  into modules over the monad `GF` commutes with the forgetful functors, and it is an equivalence
  exactly when `G` is conservative and the geometric realizations of `G`-split simplicial objects
  exist and are preserved by `G`.
- §§E5:presentability.1–3: compact objects, `Ind` and its compact objects, `PrL`, the tensor
  product of presentable categories, and the `Ind` of a Verdier quotient.
- §E5:spectra-comparison: `D∞(k) ≃ Mod_{Hk}`.

### From GeneralizedCohomology

- §2.2: symmetric spectra of simplicial sets (Tau Ceti `TauCeti.SymmetricSpectrum`) and the smash
  product.
- §2.3: the stable model structure on symmetric spectra.
- §2.4: the pushout-product and monoid axioms for the stable model structure, and the transferred
  model structures on modules over a strict ring spectrum, used for `Hk`-modules.
- §2.7: Eilenberg–Mac Lane spectra `HA` of commutative rings as commutative symmetric ring
  spectra.
- §2.11: `Cat∞`, relative localization with its universal property, the Joyal model structure, the
  stable quotient `A/B` with its exact universal property and filtered mapping formula, and
  `Ind_κ`.

### From ModelCategories

- §2.2: Quillen equivalences.
- §4.1.4: the recognition theorem for cofibrantly generated model structures.

### From GeneralAlgebraicKTheoryPartII

- §3.1: t-structures on small stable ∞-categories as t-structures on the homotopy category, with
  hearts and boundedness.

### From RefinedTraceMethods

- §4.9: a sequence `A → B → C` of small idempotent-complete stable ∞-categories is exact when the
  composite is zero, `A → B` is fully faithful and `Idem(B/A) → C` is an equivalence.

### From StableInfinityCategories

Stated for stable ∞-categories in the sense of HA Definition 1.1.1.9, which Tau Ceti's
`SSet.IsStable` characterizes (HA Proposition 1.1.3.4).

- §1.7.1: the triangulated structure on the homotopy category of a stable ∞-category, with shift
  `Σ` and the distinguished triangles of cofibre sequences (HA Theorem 1.1.2.14).
- §6.1.4: a stable ∞-category is idempotent complete exactly when its homotopy category is (HA
  Lemma 1.2.4.6).
- §§6.2.3–6.2.4: `Cat^ex_∞` has small limits and small filtered colimits, preserved by its
  inclusion into `Cat∞` (HA Theorem 1.1.4.4 and Proposition 1.1.4.6).

### From DerivedInfinityCategories

- §1.1.3: a dg functor that is a quasi-isomorphism on all Hom complexes induces a fully faithful
  functor of dg nerves.
- §3.6.1: the underlying ∞-category of a combinatorial model category is presentable (HA
  Proposition 1.3.4.22).

### From PresentableNCategories

- §1.2: for every regular cardinal `κ`, `C ↦ C^κ` is an equivalence from `Pr^L_κ` to the
  ∞-category of idempotent-complete small ∞-categories with `κ`-small colimits and functors
  preserving them, with inverse `Ind_κ`; used at `κ = ω`.
- §2.1: `Pr^L_κ` is κ-compactly generated, in particular presentable; used at `κ = ω`.
- §2.2: `Pr^L_κ` is a symmetric monoidal subcategory of the presentable ∞-categories with their
  tensor product; the κ-compact objects of `C ⊗ D` are generated under κ-small colimits and
  retracts by the `c ⊠ d` with `c`, `d` κ-compact, and the tensor product preserves small colimits
  separately in each variable; used at `κ = ω`.
- §6.4: `Sp` is a commutative algebra of `Pr^L_κ`, and `Mod_{Sp}(Pr^L_κ) → Pr^L_κ` is fully faithful
  with essential image the stable objects `Pr^L_{κ,st}`, a symmetric monoidal subcategory with unit
  `Sp`; used at `κ = ω`.

## References

- A. Blumberg, D. Gepner, G. Tabuada, *A universal characterization of higher algebraic K-theory*,
  Geom. Topol. 17 (2013), 733–838; arXiv:1001.2282v4. §§2.2, 4, Propositions 5.10, 5.13, 5.14,
  Corollary 5.11, Definitions 4.21, 5.8, 5.12, Theorems 2.2, 4.22, 4.23, Corollary 2.4.
- A. Blumberg, D. Gepner, G. Tabuada, *Uniqueness of the multiplicative cyclotomic trace*, Adv.
  Math. 260 (2014), 191–232; arXiv:1103.3923v3 (BGT2). §4, Propositions 4.1, 4.4, Theorem 4.6.
- A. Bondal, M. Kapranov, *Enhanced triangulated categories*, Math. USSR Sb. 70 (1991), 93–107.
- L. Cohn, *Differential graded categories are k-linear stable infinity categories*,
  arXiv:1308.2587v2 (not published in a journal). Definitions 2.19, 3.10, 3.17–3.19, 4.43,
  Notations 3.11, 3.20, 4.7, Remark 2.32, Propositions 2.24, 2.25, 2.30, 2.33, 3.14, 3.21, 3.24,
  4.3, 4.12, 4.35, 4.44, 5.6, Corollaries 2.21, 3.25, 4.4, 4.45, 5.2–5.5, 5.7, Theorems 4.9, 4.42,
  5.1.
- V. Drinfeld, *DG quotients of DG categories*, J. Algebra 272 (2004), 643–691; arXiv:math/0210114.
  §§2.4, 3.7.1, Theorem 3.4, Corollary 3.7.3.
- G. Faonte, *Simplicial nerve of an A-infinity category*, Theory Appl. Categ. 32 (2017), No. 2,
  31–52; arXiv:1312.2127. Definition 4.1.3, Proposition 3.3.2, Theorem 4.3.1.
- R. Haugseng, *Rectification of enriched ∞-categories*, Algebr. Geom. Topol. 15 (2015),
  1931–1982; arXiv:1312.3881. Theorem 5.8, Example 5.11.
- M. Hovey, *Model categories*, Math. Surveys Monogr. 63, AMS, 1999. Theorem 2.3.11.
- B. Keller, *On differential graded categories*, Proc. ICM Madrid 2006, Vol. II, 151–190;
  arXiv:math/0601185v5. Theorems 4.1, 4.10, 4.11, §§4.5–4.6.
- J. Lurie, *Higher Algebra*, version of September 2017. Definition 1.1.1.9 (p. 19), Definition
  1.2.1.4 (p. 38), Lemma 1.2.4.6 (p. 69), Theorem 1.1.2.14 (p. 27), Proposition 1.1.3.4 (p. 31),
  Theorem 1.1.4.4 and Proposition 1.1.4.6 (p. 35), Remarks 1.3.1.11–1.3.1.12 (p. 83), Propositions
  1.3.1.19–1.3.1.20 (p. 86), Remark 1.3.4.16 (p. 116), Proposition 1.3.4.22 (p. 118), Proposition
  4.1.7.4 (p. 486), Example 4.1.7.6 (p. 487), Proposition 4.3.3.15, Theorem 4.3.3.17, Corollaries
  4.2.3.2 (p. 527), 4.2.3.5 (p. 528), 4.2.3.7 (p. 529), 4.2.4.8 (p. 531), Corollary 4.7.3.16 (p.
  689), Proposition 4.8.1.15 (p. 712), Proposition 4.8.2.18 (p. 722), Lemma 5.3.2.9 (p. 900), Lemma
  5.3.2.11 (pp. 901–902), Proposition 7.1.2.8 (p. 1209), Proposition 7.1.2.11 (p. 1212), Proposition
  7.1.4.3 (p. 1220).
- S. Schwede, B. Shipley, *Algebras and modules in monoidal model categories*, Proc. London Math.
  Soc. (3) 80 (2000), 491–511; arXiv:math/9801082v1 (SS). Theorem 4.1 (Theorem 3.1 in the arXiv
  version, whose section numbers are one lower).
- B. Shipley, *HZ-algebra spectra are differential graded algebras*, Amer. J. Math. 129 (2007),
  351–379; arXiv:math/0209215v4. §§2.2–2.3, Propositions 2.9, 2.10, 4.9, Theorem 1.1, Corollary
  2.15.
- G. Tabuada, *Une structure de catégorie de modèles de Quillen sur la catégorie des
  dg-catégories*, C. R. Math. Acad. Sci. Paris 340 (2005), 15–19; arXiv:math/0407338v1. §2,
  Théorème 2.1.
- G. Tabuada, *Homotopy theory of spectral categories*, Adv. Math. 221 (2009), 1122–1143;
  arXiv:0801.4524v3. Theorem 5.10.
- G. Tabuada, *Generalized spectral categories, topological Hochschild homology and trace maps*,
  Algebr. Geom. Topol. 10 (2010), 137–213; arXiv:0804.2791v2 (Tabuada AGT). §§3, 9, Theorems 1.1,
  4.45, 5.1, 7.25, Remarks 4.46, 6.1, 6.2, Propositions 3.13, 8.1.
- G. Tabuada, *Invariants additifs de dg-catégories*, Int. Math. Res. Not. 2005, no. 53,
  3309–3339; arXiv:math/0507227v1. Théorème 5.1, Lemmes 5.1 and 5.2, Remarque 5.3.
- B. Toën, *The homotopy theory of dg-categories and derived Morita theory*, Invent. Math. 167
  (2007), 615–667; arXiv:math/0408337v7. Theorems 4.2, 6.1, 7.2, Corollary 4.8, Definition 7.1.
