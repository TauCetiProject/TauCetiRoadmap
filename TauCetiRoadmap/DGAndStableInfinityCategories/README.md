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
  `H⁰(C) ≃ h N_dg(C)` as triangulated categories (Faonte, Theorem 4.3.1, transferred from strictly
  pretriangulated dg categories in §2.2). Between pretriangulated dg categories a dg functor is a
  quasi-equivalence exactly when its dg nerve is an equivalence of ∞-categories.
- **The comparison theorem (Layer 4).** The ∞-category obtained from small dg categories by
  inverting the Morita equivalences is equivalent to `Cat^perf_k`, the ∞-category of
  `Perf(k)`-modules in idempotent-complete small stable ∞-categories (Cohn, Corollary 5.5). Under
  `Ind` it is also equivalent to the ∞-category of compactly generated presentable `k`-linear
  stable ∞-categories, with compact-preserving colimit-preserving functors (Cohn, Corollary 5.7).
- **Localization (Layer 5).** For a full dg subcategory `B ⊆ C`, the image of the Drinfeld dg
  quotient `C/B` is the idempotent completion of the ∞-categorical Verdier quotient. Exact sequences of dg
  categories in Keller's sense correspond to exact sequences in `Cat^perf_∞` in the sense of
  Blumberg–Gepner–Tabuada.
- **Compatibility (Layer 6).** `Ind` of the image of `C` is the derived ∞-category of dg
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

Layers 1 and 2 are on the dg side and use only Mathlib, Tau Ceti and ModelCategories. Layer 3 sets
up `k`-linear stable ∞-categories from the merged ∞-categorical roadmaps. Layer 4 proves the
comparison, and Layers 5 and 6 use it.

## Conventions

1. **Ring and universes.** `k : Type u` is a commutative ring. A small dg category is a type
   `C : Type u` with `TauCeti.DGCategory k C`, that is, a category enriched in
   `CochainComplex (ModuleCat.{u} k) ℤ`. `dgcat_k` is the category of small dg categories and dg
   functors (`CategoryTheory.EnrichedFunctor`).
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
   homotopy, as in Keller, ICM 2006, §4.5 and Cohn, Definition 2.19. Faonte's Definition 4.1.3
   asks for representability by an object, not up to homotopy; we call that *strictly
   pretriangulated*. `IsMoritaFibrant` (§1.5) adds that `H⁰(C)` is idempotent complete.
6. **Morita equivalences.** A dg functor `F : C → D` is a Morita equivalence when restriction along
   it is an equivalence of derived categories `D(D) ≃ D(C)` (DGAInfinity §6.3). Equivalently, `F`
   induces an equivalence of the idempotent completions of `H⁰(pretr C)` and `H⁰(pretr D)`
   (Keller, ICM 2006, §4.6). Quasi-equivalences are Morita equivalences; the converse fails
   (`k` and `M₂(k)`).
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
7.1.2.8, p. 1209, in homological grading; Hovey, *Model categories*, Theorem 2.3.11.)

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
Proposition 7.1.4.3, p. 1220). Tensoring with a cofibrant complex preserves quasi-isomorphisms,
so cofibrant complexes are K-flat.

*Needs:* §1.1; ModelCategories §4.1.4; Mathlib `CochainComplex`, `MonoidalCategory`.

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
Théorème 2.1.)

The generating cofibrations are `∅ → k`, the inclusion of the empty dg category into the
one-object dg category `k`, and, for each `n`, the dg functor between the dg categories with two
objects and Hom complex `S(n)` (respectively `D(n)`) from the first to the second, generated by
`S(n) → D(n)`. The generating trivial cofibrations are `k → K`, into the `k`-linear category of two
objects joined by an isomorphism, and the inclusions of the first object into the dg categories
with two objects and Hom complex `D(n)`.

*Proof route.* Apply the recognition theorem, with §1.1 for the Hom-wise lifting conditions.
ModelCategories §5.1.3 does not apply directly, since the weak equivalences are not created by a
right adjoint to a model category; the essential surjectivity condition is handled through `K`. A
second route is the Dwyer–Kan model structure on categories enriched in a monoidal model category
satisfying Muro's hypotheses, instantiated at §§1.1–1.2; that general structure is a target of the
open roadmap EnrichedHomotopyTheory, which leaves the dg instance to others.

*Needs:* §§1.1–1.2; ModelCategories §4.1.4; Mathlib `CategoryTheory.EnrichedFunctor`; Tau Ceti
`TauCeti.DGCategory`, `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.

**Checks.**

- `k → K` is a quasi-equivalence that is not bijective on objects, so a definition of weak
  equivalence by bijectivity on objects would reject it.
- The dg functor from `k` to the one-object dg category `k ⊕ kε`, with `ε` in cohomological degree
  `−1`, `ε² = 0` and `dε = 0`, is fully faithful on `H⁰` and bijective on objects, but not a
  quasi-equivalence: `H^{−1}` of the endomorphism complex changes.

### 1.4 Pretriangulated dg categories

Define `IsPretriangulated` (Convention 5) and prove:

1. `IsPretriangulated` is invariant under quasi-equivalence
   (`IsPretriangulated.of_isQuasiEquivalence`).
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
   (Cohn, Corollary 2.21 and Proposition 2.25; Keller, ICM 2006, §4.5).
5. Between pretriangulated dg categories, a dg functor is a quasi-equivalence exactly when it
   induces an equivalence on `H⁰` (`isQuasiEquivalence_of_isEquivalence_mapDGHomotopyCategory`,
   with Tau Ceti `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`
   for the converse), because `Hⁿ Hom(X, Y) = H⁰ Hom(X, Y[n])`.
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
ICM 2006, Theorem 4.10 and §4.6; Cohn, Proposition 2.30 and Remark 2.32).

Prove: a dg functor between Morita fibrant dg categories is a Morita equivalence exactly when it
is a quasi-equivalence; a dg functor `F` is a Morita equivalence exactly when the idempotent
completion of `H⁰(pretr F)` is an equivalence (Balmer–Schlichting, §1).

*Proof route.* Apply Smith's theorem to the cofibrations of §1.3 and the Morita equivalences. These
are accessible, because they are created by the accessible functor `C ↦ Ĉ_perf`, and satisfy two
out of three. The solution set condition follows from the cardinality bound of Tabuada's proof.

*Needs:* §§1.3–1.4; ModelCategories §4.2.2; DGAInfinity §§5.5, 6.3; Mathlib
`CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi`.

**Checks.**

- The dg categories `k` and `M₂(k)` (one object each) are Morita equivalent but not
  quasi-equivalent (DGAInfinity §6.3, Checks).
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
- a quasi-equivalence goes to a map that is fully faithful (`isFullyFaithful_mapDGNerve`) and
  essentially surjective on homotopy categories, that is, a categorical equivalence. Full
  faithfulness is the Dold–Kan description of mapping spaces (Tau Ceti
  `TauCeti.dgNerve.rightMappingSpaceIso`; HA Remark 1.3.1.12, p. 83), and essential surjectivity
  is `TauCeti.dgNerve.homotopyCategoryEquiv` (HA Remark 1.3.1.11, p. 83).

The Joyal model structure is GeneralizedCohomology §2.11's.

*Needs:* §1.3; GeneralizedCohomology §2.11; Tau Ceti `TauCeti.dgNerve`,
`TauCeti.dgNerve.quasicategory`, `CategoryTheory.EnrichedFunctor.mapDGNerve`,
`TauCeti.dgNerve.rightMappingSpaceIso`, `TauCeti.dgNerve.homotopyCategoryEquiv`,
`SSet.IsFullyFaithful`, `SSet.CategoricalFibration`.

### 2.2 Stability of the dg nerve

Prove that for pretriangulated `C`, `N_dg(C)` is stable (`isStable_dgNerve`). The zero object is an
object homotopy equivalent to the empty twisted complex; the suspension of `X` is `X[1]`; the
cofibre of a closed degree-zero `f : X → Y` is the cone of `f`, the object representing the twisted
complex `(Y ⊕ X[1], f)`. The triangulated structure that stability puts on `h N_dg(C)` (HA Theorem
1.1.2.14, p. 27) is the one of §1.4 on `H⁰(C)`, through `TauCeti.dgNerve.homotopyCategoryEquiv`,
including the signs of rotation (Faonte, Theorem 4.3.1).

*Proof route.* Faonte proves the theorem for strictly pretriangulated dg categories, through
homotopy limits in the model category of dg modules. For a pretriangulated `C` the embedding
`C → pretr(C)` is a quasi-equivalence (§1.4), so `N_dg(C) → N_dg(pretr C)` is a categorical
equivalence (§2.1). `pretr(C)` is strictly pretriangulated (§1.4, item 2), and stability is
invariant under categorical equivalence. Alternatively, use Tau Ceti's candidate cofibre squares
`TauCeti.dgNerve.mappingConeTriangle` and verify the pullback-pushout criterion of
`SSet.IsStable` directly, by computing mapping spaces with `TauCeti.dgNerve.rightMappingSpaceIso`.

This generalizes the stability and sign comparison stated for dg categories of complexes closed
under shifts and cones in EnhancedDerivedSheaves §E0.6, and makes it a corollary.

*Needs:* §§1.4, 2.1; Mathlib `CategoryTheory.Pretriangulated`; Tau Ceti `SSet.IsStable`,
`SSet.HasZeroVertex`, `TauCeti.dgNerve.mappingConeTriangle`, `TauCeti.dgNerve.homotopyCategoryEquiv`.

**Checks.**

- The dg nerve of the one-object dg category `k` is not stable: it has no zero object.
- For `C = CochainComplex (ModuleCat k) ℤ`, `Σ` of `k` in degree `0` is `k` in cohomological degree
  `−1`, and the cofibre of `0 → K` is `K`.
- The rotation of the triangle of `f` carries `−f[1]`, as in Mathlib's rotation of distinguished
  triangles.

### 2.3 Exactness and detection

Prove:

1. A dg functor between pretriangulated dg categories induces an exact functor of dg nerves: it
   preserves zero objects and cofibre squares up to equivalence, since it preserves cones up to
   homotopy equivalence.
2. Between pretriangulated dg categories, a dg functor is a quasi-equivalence exactly when its dg
   nerve is fully faithful and essentially surjective on homotopy categories
   (`isQuasiEquivalence_iff_mapDGNerve`). Full faithfulness of the nerve gives `Hⁿ` of Hom
   complexes for `n ≤ 0` (mapping spaces see only the connective truncation); shifts give the
   remaining degrees.

*Needs:* §§1.4, 2.1–2.2; GeneralizedCohomology §2.11; EnhancedDerivedSheaves §E0.4.

**Checks.**

- The hypotheses in item 2 are needed: the inclusion of `k` into `k ⊕ kε`, with `ε` in cohomological
  degree `+1`, `ε² = 0` and `d = 0`, is not a quasi-equivalence, but it is an isomorphism of dg
  nerves, since the dg nerve sees only Hom complexes in degrees `≤ 0`.

## Layer 3: k-linear stable ∞-categories

### 3.1 Small stable ∞-categories

`Cat^ex_∞` has small limits and filtered colimits, computed in `Cat∞` (HA Theorem 1.1.4.4 and
Proposition 1.1.4.6, p. 35). `Cat^perf_∞` is a reflective subcategory with reflector `Idem` (Cohn,
§4, after Notation 4.7). A stable ∞-category is idempotent complete exactly when its homotopy
category is (HA Lemma 1.2.4.6, p. 69). A functor of stable ∞-categories is fully faithful
(respectively an equivalence) exactly when it is on homotopy categories (Blumberg–Gepner–Tabuada
(BGT), Proposition 5.10 and Corollary 5.11).

`Ind` is an equivalence from `Cat^perf_∞` to the ∞-category `Pr^L_{st,ω}` of compactly generated
presentable stable ∞-categories and colimit-preserving functors that preserve compact objects, with
inverse the compact objects (EnhancedDerivedSheaves §E5:presentability.1).

*Needs:* GeneralizedCohomology §2.11; EnhancedDerivedSheaves §§E0.4, E5:abstract.4,
E5:presentability.1–2.

**Checks.**

- The nerve of an abelian category is not stable, so it is not an object of `Cat^ex_∞`.
- For a field `k`, the full subcategory of `D∞(k)` on complexes whose total cohomology is finite
  and even-dimensional is stable: it is closed under shifts, and under cones because
  `dim H(cone f) = dim H(X) + dim H(Y) − 2 rank H(f)`. Its homotopy category is not idempotent
  complete, since `k ⊕ k` splits into two copies of `k`, which lie outside it. Its idempotent
  completion is `Perf(k)`.

### 3.2 Symmetric monoidal structure and k-linear categories

Equip `Cat^perf_∞` with the symmetric monoidal structure for which `Ind` is symmetric monoidal into
`Pr^L_{st,ω}`, with the tensor product of presentable stable ∞-categories: `Ind(A) ⊗ Ind(B)` is
compactly generated by the objects `a ⊠ b`, and compact-preserving functors are closed under
tensor (EnhancedDerivedSheaves §E5:presentability.2; HA Proposition 4.8.1.15, p. 712; Cohn,
Theorem 4.42 and the proof of Proposition 5.6). `Perf(k)` is a commutative algebra in
`Cat^perf_∞`, as the compact objects of the presentably symmetric monoidal `D∞(k)`, whose tensor
product preserves compact objects.

Define `Cat^perf_k := Mod_{Perf(k)}(Cat^perf_∞)`, with the module objects of
EnhancedDerivedSheaves §E5:abstract.2, and `LinCat^ω_k := Mod_{D∞(k)}(Pr^L_{st,ω})`. Prove that
`Ind` induces an equivalence `Cat^perf_k ≃ LinCat^ω_k` (Cohn, Proposition 5.6). Prove that
`Cat^perf_∞` is presentable (BGT Corollary 4.25) and that its tensor product preserves small
colimits in each variable, so that `Cat^perf_k` is presentable (HA Corollary 4.2.3.7, p. 529, as
used in Cohn, §4).

*Needs:* §3.1; EnhancedDerivedSheaves §§E1.3, E5:abstract.2–4, E5:presentability.1–2.

**Checks.**

- The unit of `Cat^perf_k` is `Perf(k)`, and `Perf(k) ⊗_{Perf(k)} A ≃ A`.
- Morphisms of `Cat^perf_k` are `k`-linear structure, not a property of exact functors. For
  `k = ℤ[i]`, base change along complex conjugation is an exact autoequivalence `φ` of `Perf(ℤ[i])`,
  but it admits no `Perf(ℤ[i])`-linear structure for the standard module structure on both sides:
  linearity would give `φ(M) ≃ M ⊗ φ(ℤ[i]) ≃ M`, while `φ` sends `ℤ[i]/(2 + i)` to
  `ℤ[i]/(2 − i)`, which is not isomorphic to it.

### 3.3 Linear Schwede–Shipley and rectification

Prove: let `A` be an object of `Cat^perf_k` and `X ∈ A` an object that generates `A` as a thick
subcategory. Then `E = End(X)` is an associative algebra in `D∞(k)` and `A ≃ Perf(E)` in
`Cat^perf_k`, carrying `X` to `E`. Here `Perf(E)` is the compact part of the right `E`-modules in
`D∞(k)`. (HA Proposition 4.8.5.8, pp. 747–748, applied to `Ind(A)` left-tensored over `D∞(k)`, as in
the proof of HA Theorem 7.1.2.1, p. 1206.)

Every associative algebra in `D∞(k)` is the image of a dg algebra over `k`: the ∞-category of
associative algebras in `D∞(k)` is the localization of cofibrant dg algebras at quasi-isomorphisms
(HA Proposition 7.1.4.6, pp. 1221–1222, with HA Theorem 7.1.2.13, p. 1212, identifying `D∞(k)`
with `Mod_k`).

Every object of `Cat^perf_k` is the filtered colimit of its thick subcategories generated by one
object, since finitely many objects are thickly generated by their direct sum.

*Needs:* §3.2; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.1–2,
E5:spectra-comparison.

**Checks.**

- For `A = Perf(k)` and `X = k`, `End(X) = k`. For `X = k ⊕ k[1]` it is the four-dimensional
  graded matrix algebra, not `k`, and `Perf` of it is again `Perf(k)`.

## Layer 4: The comparison theorem

### 4.1 Hqe and Hmo as ∞-categories

Define `Hqe_∞` and `Hmo_∞` as relative localizations (Convention 10). Through §§1.3 and 1.5 they are
the underlying ∞-categories of the two model structures, with homotopy categories Mathlib's
localizations `Hqe` and `Hmo`. Mapping spaces are Toën's: `Map_{Hqe_∞}(C, D)` is the nerve of the
category of right quasi-representable `C ⊗^L Dᵒᵖ`-modules and their quasi-isomorphisms (Toën,
Theorem 4.2 and Corollary 4.8), and `Map_{Hmo_∞}(C, D)` is `Map_{Hqe_∞}(C, D̂_pe)` for the Morita
fibrant replacement `D̂_pe` of §1.5, that is, the nerve of the category of `C ⊗^L Dᵒᵖ`-modules `M`
with every `M(X, −)` perfect, and their quasi-isomorphisms (Toën, Theorems 4.2, 6.1 and 7.2(2),
with the perfect Morita morphisms of Definition 7.1).

*Needs:* §§1.3, 1.5; GeneralizedCohomology §2.11; DGAInfinity §§5.1, 5.5, 6.5.

### 4.2 Symmetric monoidal structure on Hmo

The tensor product of dg categories (Tau Ceti `TauCeti.tensorEnrichedCategory`) restricted to dg
categories with cofibrant Hom complexes preserves quasi-equivalences and Morita equivalences in
each variable. The symmetric monoidal localization of EnhancedDerivedSheaves §E5:abstract.3
therefore makes `Hqe_∞` and `Hmo_∞` symmetric monoidal, with unit `k`, tensor `⊗^L`, and the
localization from the nerve of `dgcat_k` symmetric monoidal on those dg categories.

*Needs:* §§1.2–1.3, 4.1; EnhancedDerivedSheaves §E5:abstract.3; Tau Ceti
`TauCeti.tensorEnrichedCategory`.

**Checks.**

- `k ⊗^L C ≃ C`, and `M₂(k) ⊗^L C` is Morita equivalent to `C` but not quasi-equivalent to it
  when `C = k`.

### 4.3 Morita invariance and the comparison functor

Prove that `Ψ` sends a dg functor to an equivalence exactly when it is a Morita equivalence, so it
descends to a conservative functor `Ψ̄ : Hmo_∞ → Cat^perf_∞`. By BGT Corollary 5.11 and HA Lemma
1.2.4.6, `Ψ(F)` is an equivalence exactly when the idempotent completion of `H⁰(pretr F)` is one
(§2.2), which is the criterion of §1.5. Make `Ψ̄` symmetric monoidal: on dg categories with
cofibrant Hom complexes, `N_dg(pretr(C ⊗ D))` receives the external product, and after `Idem` it is
`Ψ(C) ⊗ Ψ(D)`, by checking on generators. `Ψ̄(k) = Perf(k)`, because `pretr(k)` is quasi-equivalent
to the dg category of finite cell complexes, whose dg nerve has idempotent completion the compact
objects of `D∞(k)` (§6.1).

Define `Θ : Hmo_∞ → Cat^perf_k` as the composite of `Hmo_∞ ≃ Mod_k(Hmo_∞)` (HA Proposition 4.2.4.9,
p. 532: modules over the unit are all objects) with the functor on module objects induced by the
symmetric monoidal `Ψ̄`.

*Needs:* §§2.2–2.3, 3.1–3.2, 4.2; EnhancedDerivedSheaves §§E5:abstract.2–4.

### 4.4 The comparison theorem

Prove that `Θ : Hmo_∞ → Cat^perf_k` is an equivalence (Cohn, Corollary 5.5). Composing with `Ind`
(§3.2), `Hmo_∞ ≃ LinCat^ω_k` (Cohn, Corollary 5.7). Consequences:

1. Every object of `Cat^perf_k` is `Θ(C)` for a Morita fibrant dg category `C`, and two Morita
   fibrant dg categories with equivalent images are quasi-equivalent.
2. `Hmo(C, D)` is the set of equivalence classes of exact `k`-linear functors `Θ(C) → Θ(D)`.
3. `Hmo_∞` is presentable.

*Proof route.* This is not Cohn's proof, which passes through spectral categories and Tabuada's
Quillen equivalence between dg categories and `Hk`-module categories (Cohn, Corollary 3.25). Those
spectral categories are not owned by any roadmap, so the comparison runs through the dg nerve.

- *Full faithfulness.* Both sides commute with filtered colimits: a dg category is the filtered
  colimit of its full subcategories on finite sets of objects, and each is Morita equivalent to the
  one-object dg category on the direct sum. For dg algebras `A` and `B`, Toën's description (§4.1)
  identifies `Map_{Hmo_∞}(A, B)` with the core of perfect-valued `A ⊗^L Bᵒᵖ`-modules. On the other
  side, exact `k`-linear functors `Perf(A) → Perf(B)` are the left `A`-module objects of `Perf(B)`
  in the `k`-linear sense (HA Theorem 4.8.4.1, p. 730), which are again perfect-valued
  bimodules. Identify the two by evaluation at the generator.
- *Essential surjectivity.* By §3.3, an object of `Cat^perf_k` is a filtered colimit of `Perf(E)`
  with `E` the image of a dg algebra `A`, and `Perf(E) = Θ(A)`. Filtered colimits in `Hmo_∞` exist
  and `Θ` preserves them.

*Needs:* §§3.3, 4.1–4.3; DGAInfinity §§6.3–6.5.

**Checks.**

- `Θ(k) = Perf(k)` and `Θ(M₂(k)) ≃ Perf(k)`, as `k` and `M₂(k)` are Morita equivalent.
- For a field `k`, `Θ(k[x]/x²)`, with `x` in degree `0`, is not equivalent to `Perf(k)`: in the
  homotopy category of `Perf(k)` every endomorphism algebra of an object is semisimple, being a
  product of matrix algebras over `k`, while the generator of `Θ(k[x]/x²)` has endomorphism algebra
  `k[x]/x²`.

## Layer 5: Localization and Verdier quotients

### 5.1 The Drinfeld quotient and the Verdier quotient

Let `B ⊆ C` be a full dg subcategory, with the flatness hypothesis of DGAInfinity §7.2 (or after the
homotopically flat replacement of DGAInfinity §7.1). The dg functor `C → C/B` kills `B` up to
homotopy, so `N_dg(pretr C) → N_dg(pretr(C/B))` factors through the stable quotient
`N_dg(pretr C)/N_dg(pretr B)` of GeneralizedCohomology §2.11. Prove that the factorization is an
equivalence, and hence `Ψ(C/B) ≃ Idem(N_dg(pretr C)/N_dg(pretr B))`.

*Proof route.* The homotopy category of the stable quotient is the Verdier quotient
`H⁰(pretr C)/H⁰(pretr B)`, by the filtered mapping formula of GeneralizedCohomology §2.11 (the small
form of BGT Proposition 5.9). On homotopy categories the factorization is Drinfeld's comparison
`C^tr/B^tr ≃ (C/B)^tr` (DGAInfinity §7.2; Drinfeld, Theorem 3.4). BGT Corollary 5.11 then gives
an equivalence of stable ∞-categories.

*Needs:* §§2.2–2.3, 4.3; DGAInfinity §§7.1–7.2; GeneralizedCohomology §2.11; Mathlib
`CategoryTheory.ObjectProperty.trW`.

**Checks.**

- For `B = C` the quotient is zero on both sides, as in DGAInfinity §7.1, Checks.
- Without `Idem` the comparison with `Ψ(C/B)` fails in general: the Verdier quotient of idempotent
  complete categories need not be idempotent complete, which is why exact sequences in
  `Cat^perf_∞` complete the quotient (BGT Proposition 5.13).

### 5.2 Exact sequences

A sequence `A → B → C` of `Hqe` whose composite is zero in `Hmo` is exact in Keller's sense when
`A → B` induces an equivalence of `Perf(A)` onto a thick subcategory of `Perf(B)` and `B → C`
induces an equivalence of the idempotent completion of the Verdier quotient with `Perf(C)`
(Keller, ICM 2006, Theorem 4.11 (ii), and the definition after it). For a full dg subcategory, the
sequence `B ⊆ C → C/B` of §5.1 is exact. Prove that it is exact exactly when `Ψ` of it is exact in `Cat^perf_∞` in the sense
of BGT Definitions 5.8 and 5.12, equivalently Proposition 5.13: the composite is zero, the first
functor is fully faithful, and the induced functor from the idempotent completion of the Verdier
quotient is an equivalence.

*Needs:* §§4.3, 5.1; EnhancedDerivedSheaves §E5:presentability.3.

**Checks.**

- For a commutative ring `R` and `f ∈ R`, the dg categories of perfect complexes give a sequence
  `Perf_f(R) → Perf(R) → Perf(R[1/f])`, with `Perf_f(R)` the perfect complexes whose cohomology is
  killed by inverting `f`. It is exact on both sides: `Perf(R[1/f])` is the idempotent completion
  of the Verdier quotient, and the quotient itself need not be idempotent complete.

### 5.3 Ind and compact objects

For `B ⊆ C` as in §5.1, `Ind` of the sequence `Ψ(B) → Ψ(C) → Ψ(C/B)` is the localization sequence
of EnhancedDerivedSheaves §E5:presentability.3: `Ind(Ψ(C/B))` is the Verdier quotient of
`Ind(Ψ(C))` by `Ind(Ψ(B))`, with compact objects `Idem` of the small quotient. On derived
categories this is the localization `D(C) → D(C/B)`, with kernel the localizing subcategory
generated by `B` (Keller, ICM 2006, Theorem 4.11 (iii)).

*Needs:* §§5.1–5.2, 6.1; EnhancedDerivedSheaves §E5:presentability.3.

## Layer 6: Derived categories, idempotent completion and t-structures

### 6.1 Derived categories of dg modules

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

*Needs:* §§1.1, 2.2, 3.2, 4.3; DGAInfinity §§5.1, 5.5; EnhancedDerivedSheaves §§E1.3,
E5:presentability.1, E5:spectra-comparison; Tau Ceti `TauCeti.KInjectiveDGCategory`,
`TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv`.

**Checks.**

- For a field `k`, the compact objects of `Ind(Ψ(k))` are the complexes with finite-dimensional
  total cohomology, and the countable sum `⊕_ℕ k` is not compact.

### 6.2 Idempotent completion

Prove: for pretriangulated `C`, `N_dg(C)` is idempotent complete exactly when `H⁰(C)` is (HA Lemma
1.2.4.6), so `C` is Morita fibrant exactly when `N_dg(C)` is an idempotent-complete stable
∞-category. For every `C`, `Ψ(C) ≃ N_dg(Ĉ_perf)`, with `Ĉ_perf` the Morita fibrant replacement of
§1.5: Morita fibrant replacement on the dg side is `Idem` on the ∞-side.

*Needs:* §§1.5, 2.2, 4.3.

**Checks.**

- The bounded derived dg category of finitely generated projective modules over a ring `R` is
  Morita fibrant, and `Ψ` of it is `Perf(R)`.

### 6.3 t-structures

For pretriangulated `C`, a t-structure on `C` is a t-structure on the triangulated category `H⁰(C)`
of §1.4, in Mathlib's cohomological convention (`CategoryTheory.Triangulated.TStructure`). Prove:

1. t-structures on `H⁰(C)` correspond to t-structures on `N_dg(C)` in the sense of
   GeneralAlgebraicKTheoryPartII §3.1 (a t-structure on its homotopy category, HA Definition
   1.2.1.1, p. 37), through `H⁰(C) ≃ h N_dg(C)`, after converting Mathlib's cohomological indexing
   to the homological one.
2. The hearts agree (`CategoryTheory.Triangulated.TStructure.heart`), and boundedness agrees
   (`CategoryTheory.Triangulated.TStructure.bounded`).
3. A dg functor between pretriangulated dg categories is t-exact
   (`CategoryTheory.Functor.TExact`) exactly when its dg nerve is t-exact.
4. A t-structure is invariant under quasi-equivalence of pretriangulated dg categories, and
   restricts to a full pretriangulated dg subcategory exactly when it restricts to the full
   subcategory of `H⁰` (`CategoryTheory.ObjectProperty.HasInducedTStructure`).

No statement is made about extending a t-structure along `C → Ψ(C)` when `H⁰(C)` is not
idempotent complete.

*Needs:* §§1.4, 2.2; GeneralAlgebraicKTheoryPartII §3.1; Mathlib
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
quasi-equivalences (Layer 2); `Cat^perf_∞` with its symmetric monoidal structure, `Cat^perf_k` and
`LinCat^ω_k` (§§3.1–3.2); the linear Schwede–Shipley theorem (§3.3); `Hqe_∞`, `Hmo_∞`, their
monoidal structures and the comparison theorem (Layer 4); the comparisons of quotients, derived
categories, idempotent completion and t-structures (Layers 5–6).

Used from elsewhere and not reproved: dg categories, quasi-equivalences, twisted objects, the dg
nerve and its homotopy category and mapping spaces (Tau Ceti); derived categories of dg modules,
`pretr`, `Perf`, Morita equivalences, the Morita bicategory and Drinfeld quotients with Drinfeld's
comparison (DGAInfinity Layers 5–7); the dg nerve comparisons for complexes, `Idem`, `Ind`,
presentable categories and their tensor product, module objects, monoidal localization and `D∞(k)`
(EnhancedDerivedSheaves); relative localization, `Cat∞`, the stable quotient and `Ind_κ`
(GeneralizedCohomology §2.11); the recognition theorems (ModelCategories); t-structures on stable
∞-categories (GeneralAlgebraicKTheoryPartII §3.1).

Overlaps and consumers:

- The open roadmap LocalizationOfDGCategories states the projective model structure, Tabuada's
  model structure, `Hqe`, `Hmo` and Toën's description of them in its Layer 1. Those statements are
  instances of §§1.1–1.3 and 4.1 here.
- The open roadmap RealizationAndSimpleMindedCollections states dg and stable statements about
  hearts and realization functors. Its comparisons between pretriangulated dg categories and stable
  ∞-categories are instances of Layers 2, 4 and 6 here.
- EnhancedDerivedSheaves §E0.6 states the stability and sign comparison for dg categories of
  complexes closed under shifts and cones; §2.2 here proves it for every pretriangulated dg
  category.
- The open roadmap EnrichedHomotopyTheory states the Dwyer–Kan model structure on categories
  enriched in a monoidal model category under Muro's hypotheses; §1.3 here is the dg instance,
  proved directly.
- The open InfinityCategoryTheory roadmaps develop ∞-categorical localization, presentability of
  underlying ∞-categories of combinatorial model categories, and Verdier quotients of stable
  ∞-categories. This roadmap uses the merged foundations of GeneralizedCohomology §2.11 and
  EnhancedDerivedSheaves instead.

Not in this roadmap: spectral categories and Tabuada's Quillen equivalence with dg categories;
Haugseng's equivalence between dg categories and categories enriched in `D∞(k)` (Haugseng,
Theorem 5.8 and Example 5.11), which needs a theory of enriched ∞-categories that no roadmap owns;
`A∞`-categories and Faonte's `A∞`-nerve; noncommutative motives and additive invariants.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory`, `HomologicalComplex.quasiIso`, `CochainComplex`.
- `CategoryTheory.EnrichedFunctor`, `CategoryTheory.EnrichedFunctor.comp`.
- `SSet.Quasicategory`, `SSet.mapHomotopyCategory`.
- `CategoryTheory.Pretriangulated`, `CategoryTheory.Functor.IsTriangulated`,
  `CategoryTheory.ObjectProperty.IsTriangulated`, `CategoryTheory.ObjectProperty.trW`.
- `CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi`.
- `CategoryTheory.Triangulated.TStructure` with `heart` and `bounded`,
  `CategoryTheory.Functor.TExact`, `CategoryTheory.ObjectProperty.HasInducedTStructure`.

### From Tau Ceti

- `TauCeti.DGCategory`, `TauCeti.DGHomotopyCategory`, `TauCeti.DGFullSubcategory`,
  `TauCeti.tensorEnrichedCategory`.
- `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`,
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence.isEquivalence_mapDGHomotopyCategory`,
  `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory`.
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
- §E5:abstract.2: module objects `LMod_A(M)` and `Mod_A(C)`.
- §E5:abstract.3: symmetric monoidal localization.
- §E5:abstract.4: the symmetric monoidal structure on `D∞(k)`, and idempotent completion `Idem`
  with its universal property and monoidal extension.
- §§E5:presentability.1–3: compact objects, `Ind` and its compact objects, `PrL`, the tensor
  product of presentable categories, and the `Ind` of a Verdier quotient.
- §E5:spectra-comparison: `D∞(k) ≃ Mod_{Hk}`.

### From GeneralizedCohomology

- §2.11: `Cat∞`, relative localization with its universal property, the Joyal model structure, the
  stable quotient `A/B` with its exact universal property and filtered mapping formula, and
  `Ind_κ`.

### From ModelCategories

- §2.2: Quillen equivalences.
- §4.1.4: the recognition theorem for cofibrantly generated model structures.
- §4.2.2: Smith's recognition theorem.

### From GeneralAlgebraicKTheoryPartII

- §3.1: t-structures on small stable ∞-categories as t-structures on the homotopy category, with
  hearts and boundedness.

## References

- A. Blumberg, D. Gepner, G. Tabuada, *A universal characterization of higher algebraic K-theory*,
  Geom. Topol. 17 (2013), 733–838; arXiv:1001.2282v4. Propositions 5.9, 5.10, 5.13, Corollaries
  4.25, 5.11, Definitions 5.8, 5.12.
- P. Balmer, M. Schlichting, *Idempotent completion of triangulated categories*, J. Algebra 236
  (2001), 819–834. §1.
- A. Bondal, M. Kapranov, *Enhanced triangulated categories*, Math. USSR Sb. 70 (1991), 93–107.
- L. Cohn, *Differential graded categories are k-linear stable infinity categories*,
  arXiv:1308.2587v2. Definition 2.19, Propositions 2.24, 2.25, 2.30, 5.6, Corollaries 2.21, 3.25,
  5.5, 5.7, Remark 2.32, Notation 4.7, Theorem 4.42.
- V. Drinfeld, *DG quotients of DG categories*, J. Algebra 272 (2004), 643–691; arXiv:math/0210114.
  §2.4, Main Theorem 1.6.2, Theorem 3.4.
- G. Faonte, *Simplicial nerve of an A-infinity category*, Theory Appl. Categ. 32 (2017), No. 2,
  31–52; arXiv:1312.2127. Definition 4.1.3, Theorem 4.3.1.
- R. Haugseng, *Rectification of enriched ∞-categories*, Algebr. Geom. Topol. 15 (2015),
  1931–1982; arXiv:1312.3881. Theorem 5.8, Example 5.11.
- M. Hovey, *Model categories*, Math. Surveys Monogr. 63, AMS, 1999. Theorem 2.3.11.
- B. Keller, *On differential graded categories*, Proc. ICM Madrid 2006, Vol. II, 151–190;
  arXiv:math/0601185v5. Theorems 4.1, 4.8, 4.10, 4.11, §§4.5–4.6.
- J. Lurie, *Higher Algebra*, version of September 2017. Definition 1.2.1.1 (p. 37), Lemma 1.2.4.6
  (p. 69), Theorem 1.1.2.14 (p. 27), Proposition 1.1.3.4 (p. 31), Theorem 1.1.4.4 and Proposition
  1.1.4.6 (p. 35), Remarks 1.3.1.11–1.3.1.12 (p. 83), Propositions 1.3.1.19–1.3.1.20 (p. 86),
  Corollary 4.2.3.7 (p. 529), Proposition 4.2.4.9 (p. 532), Proposition 4.8.1.15 (p. 712), Theorem
  4.8.4.1 (p. 730), Proposition 4.8.5.8 (pp. 747–748), Theorem 7.1.2.1 (p. 1206), Proposition 7.1.2.8
  (p. 1209), Proposition 7.1.2.11 and Theorem 7.1.2.13 (p. 1212), Proposition 7.1.4.3 (p. 1220),
  Proposition 7.1.4.6 (pp. 1221–1222).
- G. Tabuada, *Une structure de catégorie de modèles de Quillen sur la catégorie des
  dg-catégories*, C. R. Math. Acad. Sci. Paris 340 (2005), 15–19; arXiv:math/0407338v1.
  Théorème 2.1.
- G. Tabuada, *Invariants additifs de dg-catégories*, Int. Math. Res. Not. 2005, no. 53,
  3309–3339; arXiv:math/0507227v1. Théorème 5.1, Remarque 5.3.
- B. Toën, *The homotopy theory of dg-categories and derived Morita theory*, Invent. Math. 167
  (2007), 615–667; arXiv:math/0408337v7. Theorems 4.2, 6.1, 7.2, Corollary 4.8, Definition 7.1.
