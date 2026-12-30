<!--tauceti-status:v1 {"roadmap":"ZagierConjecturePolylogarithms","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.5 L₃ ≅ B₃ (needs Polylogarithms' B₃), §1.6 the cobracket on L₃, and the specialized identities (29) and D₃₁(x,1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"26efce8e74a0b5919c062e4576edeae29c0ecaa2659e97520da3fc9d6200f924","roadmap":"ZagierConjecturePolylogarithms","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ZagierConjecturePolylogarithms

This file documents the status of the ZagierConjecturePolylogarithms roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is built: the raw symbols, both specializations, the presentations of L₃(F) and L₄(F), and now the raw weight-four cobracket. What remains in Layer 1 is the comparison L₃ ≅ B₃ and the cobracket on L₃ (§§1.5–1.6). Layers 2 through 6 have not begun, and neither main theorem is in sight.

### Named results

There are no headline theorems yet. The closest results are structural:

- **The generic relations hold in the presentations.** The [six-point relation Q₃ vanishes in L₃(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.PolylogWeightThree.mk_weightThreeGenericRelation), and so does the [heptagon relation Q₄ in L₄(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.PolylogWeightFour.mk_weightFourGenericRelation), for pairwise distinct points of ℙ¹(F). The double symbol is [symmetric in L₃](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.PolylogWeightThree.double_comm).
- **Functoriality of the relation families.** Field embeddings carry every relation to a relation, specializations included, both [in weight three](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.RawPolylogSymbols.map_mem_specializedRelations_weightThreeGeneratingRelations) and [in weight four](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.RawPolylogSymbols.map_mem_specializedRelations_weightFourGeneratingRelations).
- **Specialization is a retraction.** [Specialization of symbols](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specialization_comp_map_C) and [specialization of units](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/UnitSpecialization.html#TauCeti.RawPolylogSymbols.unitSpecialization_comp_baseChange_C) both fix constants, so each is a left inverse of the map induced by F → F(t).
- **The weight-four cobracket at degenerate arguments.** It is proved that the cobracket takes the prescribed values on [D₃₁(1, y)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket.html#TauCeti.RawPolylogSymbols.weightFourCobracketThreeOne_double_one_left) and on [D₃₁(x, 1)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket.html#TauCeti.RawPolylogSymbols.weightFourCobracketThreeOne_double_one_right), that it vanishes on D₃₁(1, 1), and that its Λ²B₂ component is [antisymmetric](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket.html#TauCeti.RawPolylogSymbols.weightFourCobracketTwoTwo_double_swap).

### Notable definitions and infrastructure

- **The presented polylogarithmic group.** [Raw(F) modulo a generating family and all its iterated specializations](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation), with an exact descent criterion, functoriality and an induced specialization. L₃ and L₄ are both instances. Each cobracket descent (§1.6, §3.1) reduces to showing that a map [kills every relation](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation.exists_comp_mk_eq_iff).
- **The raw weight-four cobracket.** [This map](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket.html#TauCeti.RawPolylogSymbols.weightFourCobracket) goes from Raw₄(F) to (L₃ ⊗ U) ⊕ Λ²B₂, with B₂ the rational pre-Bloch group, and it [commutes with field embeddings](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket.html#TauCeti.RawPolylogSymbols.map_comp_weightFourCobracket). The cluster identities of Layer 2 and the descent of §3.1 both start from it.
- **Specialization data.** The Goncharov–Rudenko [five-case table](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Specialization.html#TauCeti.RawPolylogSymbols.specializeAlong) can be read along any order function, which is the form §3.14 needs. The [unit specialization](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/UnitSpecialization.html#TauCeti.RawPolylogSymbols.unitSpecialization) is there for the U(F) slot, together with the [rational vector](https://taucetiproject.org/docs/TauCeti/Algebra/GroupWithZero/Units/UnitVector.html#TauCeti.unitVector) u(x), which is zero at 0.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.4 and §1.7 are done. §1.5 (L₃ ≅ B₃) and §1.6 (the cobracket on L₃) are untouched. The specialized identities that §§1.3–1.4 give as checks are not established: relation (29), and D₃₁(x,1) = −S₄(1−x⁻¹) − S₄(1−x) + S₄(x). Neither are §1.7's two checks against specialization. Layers 2–6 are untouched. Between them they cover the Stasheff cells and cluster maps; the extension theorem and the correlators; the Bigrassmannian and flags; periods, scissors congruence and the Chern cocycle; and the Zagier theorem itself.

## The frontier

- **The cobracket on L₃ (§1.6).** This is the map Raw₃(F) → B₂ ⊗ U given by the four-term formula, together with a proof that it kills symmetry, Q₃ and all their specializations. The rational vector, the rational pre-Bloch group used by the weight-four cobracket and the descent criterion are all available now. The hard part is the five-term bookkeeping on δQ₃.
- **Specialized identities in L₃ and L₄.** Specializing Q₃ at a collision should give relation (29), and specializing Q₄ should give D₃₁(x,1) in single symbols. Both lie entirely inside what now exists. §1.5 depends on (29), and §1.7's remaining checks depend on the weight-four identity.
- **L₃ ≅ B₃ (§1.5).** This is blocked on Polylogarithms' explicit trilogarithm group: searching the tree index for B₃ or a trilogarithm group finds nothing.
- **Oriented Stasheff cells (§2.1).** This is purely combinatorial, and it is the first step toward the cluster identities that the descent of the weight-four cobracket (§3.1) needs. Elsewhere in Tau Ceti, [triangulations of a convex polygon are counted by Catalan numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.Polygon.card_triangulations_eq_catalan), which supplies the vertices of K_m. The cell complex, its orientations and d² = 0 have not been built.
