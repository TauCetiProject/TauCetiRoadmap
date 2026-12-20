<!--tauceti-status:v1 {"roadmap":"ZagierConjecturePolylogarithms","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.5 L₃ ≅ B₃ (needs Polylogarithms' B₃), §1.6 the cobracket on L₃, §1.7 the raw weight-four cobracket","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3979debda652e246ef64e00a0ad31f15ae7a74a3f2a3f3e01a50f83ef810bed3","roadmap":"ZagierConjecturePolylogarithms","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: ZagierConjecturePolylogarithms

This file documents the status of the ZagierConjecturePolylogarithms roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is more than half built. The raw symbols, both kinds of one-parameter specialization, and the presentations of L₃(F) and L₄(F) are all in place. The comparison L₃ ≅ B₃ and the two cobrackets (§§1.5–1.7) have not landed. Layers 2 through 6 have not begun, and neither main theorem is in sight.

### Named results

There are no headline theorems yet. The results that come closest are structural:

- **The generic relations hold in the presentations.** The [six-point relation Q₃ vanishes in L₃(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.PolylogWeightThree.mk_weightThreeGenericRelation), and so does the [heptagon relation Q₄ in L₄(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.PolylogWeightFour.mk_weightFourGenericRelation), for pairwise distinct points of ℙ¹(F). The double symbol is [symmetric in L₃](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.PolylogWeightThree.double_comm).
- **Functoriality of the relation families.** Field embeddings carry every relation to a relation, specializations included, in [weight three](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.RawPolylogSymbols.map_mem_specializedRelations_weightThreeGeneratingRelations) and in [weight four](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.RawPolylogSymbols.map_mem_specializedRelations_weightFourGeneratingRelations). This works because [specialization commutes with field embeddings](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.map_comp_specialization).
- **Specialization is a retraction.** [Specialization of symbols](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specialization_comp_map_C) and [specialization of units](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/UnitSpecialization.html#TauCeti.RawPolylogSymbols.unitSpecialization_comp_baseChange_C) both fix constants. Each is therefore a left inverse of the map induced by F → F(t).

### Notable definitions and infrastructure

- **The presented polylogarithmic group** — [Raw(F) modulo the span of a generating family and all its iterated specializations](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation), defined once for any family of generating relations. It carries an exact descent criterion, functoriality under embeddings and an induced specialization F(t) → F. L₃ and L₄ are both instances of it. The later cobracket descents (§1.6, §3.1) should reduce to checking that a map [kills every relation](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation.exists_comp_mk_eq_iff).
- **The raw symbol module and the specialization table** — the free ℚ-space on single and double symbols, with the Goncharov–Rudenko [five-case table](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specializeAlong). The table can be read along any order function, which is the form §3.14 will need.
- **The unit specialization** — [ℚ ⊗ F(t)ˣ → ℚ ⊗ Fˣ, sending a unit to its leading coefficient at t = 0](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/UnitSpecialization.html#TauCeti.RawPolylogSymbols.unitSpecialization). The cobracket–specialization compatibilities of §1.6 and §3.14 need it in the U(F) slot.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.4 are done: the raw module, specialization of symbols and of units, and the quotients L₃ and L₄ with their descent, functoriality and specialization API. §§1.5–1.7 are untouched: L₃ ≅ B₃, the cobracket on L₃, and the raw weight-four cobracket. The specialized identities that §1.3 and §1.4 give as checks, relation (29) and D₃₁(x,1) = −S₄(1−x⁻¹) − S₄(1−x) + S₄(x), are not established either. Layers 2–6 are untouched. That covers Stasheff cells and cluster maps; the weight-four cobracket, the extension theorem and the correlators; the Bigrassmannian and flags; periods, scissors congruence and the Chern cocycle; and the Zagier theorem itself.

## The frontier

- **The raw weight-four cobracket (§1.7)** — the map Raw₄(F) → (L₃⊗U) ⊕ Λ²B₂ given by the four-term formula plus [x]₂∧[y]₂, with the degenerate cases at argument 1. Its domain and L₃ are now available. B₂ must be the rational pre-Bloch group; the tree index holds an integral [pre-Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/PreBloch.html#TauCeti.preBloch), which would still have to be tensored with ℚ.
- **The cobracket on L₃ (§1.6)** — the map into B₂⊗U, together with a proof that it kills symmetry, Q₃ and all specializations. The descent criterion and the unit specialization supply the machinery. The hard part is the five-term bookkeeping on δQ₃.
- **Specialized identities in L₃ and L₄** — specializing Q₃ at a collision to obtain relation (29), and specializing Q₄ to obtain D₃₁(x,1) in single symbols. Both lie entirely inside what now exists, and §1.5 depends on (29).
- **L₃ ≅ B₃ (§1.5)** — this is blocked on Polylogarithms' explicit trilogarithm group: a search of the tree index for B₃ or a trilogarithm group finds nothing.
- **Oriented Stasheff cells (§2.1)** — purely combinatorial, and nothing in this roadmap is a prerequisite. Elsewhere in Tau Ceti, [triangulations of a convex polygon are counted by Catalan numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.Polygon.card_triangulations_eq_catalan), which gives the vertices of K_m. The cell complex, its orientations and d² = 0 have not been built.
