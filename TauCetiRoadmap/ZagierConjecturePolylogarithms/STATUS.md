<!--tauceti-status:v1 {"roadmap":"ZagierConjecturePolylogarithms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.5 L₃ ≅ B₃ (needs Polylogarithms' B₃), descent of the weight-three cobracket to L₃ (killing Q₃ and its specializations), identities (29) and D₃₁(x,1)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"26efce8e74a0b5919c062e4576edeae29c0ecaa2659e97520da3fc9d6200f924","roadmap":"ZagierConjecturePolylogarithms","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: ZagierConjecturePolylogarithms

This file documents the status of the ZagierConjecturePolylogarithms roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is built: the raw symbols, both specializations, the presentations of L₃(F) and L₄(F), and the raw cobrackets in both weights. Layer 1 still lacks three things: the comparison L₃ ≅ B₃ (§1.5), the descent of the weight-three cobracket to L₃ (§1.6), and the specialized identities. Layers 2 through 6 have not begun, and neither main theorem is in sight.

### Named results

There are no headline theorems yet. The closest results are structural:

- **δ² = 0 in weight three.** The raw weight-three cobracket followed by [x]₂ ⊗ c ↦ (1 − x) ∧ x ∧ c [vanishes on every raw symbol](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightThree.html#TauCeti.RawPolylogSymbols.rationalDifferentialWedge_comp_weightThreeCobracket), degenerate arguments included. This is the complex condition that §1.6 asks for, proved before descent.
- **The generic relations hold in the presentations.** The [six-point relation Q₃ vanishes in L₃(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightThree.html#TauCeti.PolylogWeightThree.mk_weightThreeGenericRelation), and so does the [heptagon relation Q₄ in L₄(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.PolylogWeightFour.mk_weightFourGenericRelation), for pairwise distinct points of ℙ¹(F).
- **Functoriality of the relation families.** Field embeddings carry every relation to a relation, specializations included, for instance [in weight four](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/WeightFour.html#TauCeti.RawPolylogSymbols.map_mem_specializedRelations_weightFourGeneratingRelations), and likewise in weight three.
- **The cobrackets at degenerate arguments.** In weight four, the values on [D₃₁(1, y)](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightFour.html#TauCeti.RawPolylogSymbols.weightFourCobracketThreeOne_double_one_left) and D₃₁(x, 1) are proved, as is the [antisymmetry](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightFour.html#TauCeti.RawPolylogSymbols.weightFourCobracketTwoTwo_double_swap) of the Λ²B₂ part. In weight three, the values on D₂₁(1, y), D₂₁(x, 1) and D₂₁(1, 1) are proved, and the cobracket is [symmetric on double symbols](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightThree.html#TauCeti.RawPolylogSymbols.weightThreeCobracket_double_comm).

### Notable definitions and infrastructure

- **The presented polylogarithmic group.** This is [Raw(F) modulo a generating family and all its iterated specializations](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation), and both L₃ and L₄ are instances of it. Each cobracket descent (§1.6, §3.1) comes down to showing that a map [kills every relation](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Relations.html#TauCeti.PolylogPresentation.exists_comp_mk_eq_iff).
- **The raw cobrackets.** The [weight-three cobracket](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightThree.html#TauCeti.RawPolylogSymbols.weightThreeCobracket) goes from Raw₃(F) to B₂ ⊗ U. The [weight-four cobracket](https://taucetiproject.org/docs/TauCeti/RingTheory/PolylogLieCoalgebra/Cobracket/WeightFour.html#TauCeti.RawPolylogSymbols.weightFourCobracket) goes from Raw₄(F) to (L₃ ⊗ U) ⊕ Λ²B₂. Both commute with field embeddings.
- **The rational pre-Bloch differential.** The [differential](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/RationalPreBloch.html#TauCeti.preBloch.rationalDifferential) ℚ ⊗ P(A) → Λ²(ℚ ⊗ Aˣ), [x]₂ ↦ (1 − x) ∧ x, is functorial in ring maps. It works together with the [rational vector](https://taucetiproject.org/docs/TauCeti/Algebra/GroupWithZero/Units/UnitVector.html#TauCeti.unitVector) u(x) and with oddness of [x]₂ under inversion.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.4 and §1.7 are done. §1.6 is done at the raw level: the formula, the degenerate values, functoriality, symmetry on doubles and δ² = 0. Its descent to L₃(F) is missing, meaning that the map kills Q₃ and all its specializations, and so are its compatibility with specialization and its agreement with δ₃. §1.5 (L₃ ≅ B₃) is untouched. The specialized identities are not established: relation (29), and D₃₁(x,1) = −S₄(1−x⁻¹) − S₄(1−x) + S₄(x). Neither are §1.7's two checks against specialization. Layers 2–6 are untouched: searches of the tree index for Stasheff cells, the Bigrassmannian, decorated flags, motivic or Hodge correlators, scissors congruence and the Grassmannian tetralogarithm find nothing for this roadmap.

## The frontier

- **Descent of the weight-three cobracket (§1.6).** It remains to show that the raw cobracket kills Q₃ and every specialization of it, which is the five-term bookkeeping on δQ₃, and then to pass it to L₃(F) through the descent criterion. Symmetry is already handled. Specializations also need the cobracket to commute with specialization in both tensor factors.
- **Specialized identities in L₃ and L₄.** Specializing Q₃ at a collision should give relation (29), and specializing Q₄ should give D₃₁(x,1) in single symbols. Both lie entirely inside what now exists. §1.5 depends on (29), and §1.7's remaining checks depend on the weight-four identity.
- **L₃ ≅ B₃ (§1.5).** This is blocked on Polylogarithms' explicit trilogarithm group: searching the tree index for a trilogarithm group finds nothing. Agreement of the L₃ cobracket with δ₃ waits on the same comparison.
- **Oriented Stasheff cells (§2.1).** This is purely combinatorial, and it is the first step toward the cluster identities that the descent of the weight-four cobracket (§3.1) needs. Elsewhere in Tau Ceti, [triangulations of a convex polygon are counted by Catalan numbers](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Catalan/Triangulation.html#TauCeti.Polygon.card_triangulations_eq_catalan), which supplies the vertices of K_m. The cell complex, its orientations and d² = 0 have not been built.
