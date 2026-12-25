<!--tauceti-status:v1 {"roadmap":"ToricWeakFactorization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1's comparison with cone-complex star subdivision; projective subdivisions (0.2), cancellation (0.3), common regular projective refinements (0.4)","state":"partial"},{"id":"Layer 1","remaining":"completion (1.1), hyperplane separation (1.2), domination beyond rank two (1.3), toric Moishezon theorem (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"601fcd1df8bc4c5b528eaeab2f218df4e40a4dd8e9d1313950705c831be269b3","roadmap":"ToricWeakFactorization","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: ToricWeakFactorization

This file documents the status of the ToricWeakFactorization roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is at its foundations. Elementary steps and chains of regular fans (README 0.1) are in place, and the library already holds a rank-two case of domination. Projective subdivisions, completion, the De Concini–Procesi and Moishezon theorems, cobordisms of fans, collapsibility, π-desingularization and both factorization theorems have not begun.

### Named results

- **Chains of elementary steps form an equivalence relation** — being joined by finitely many regular star subdivisions along cones of dimension at least two, and their inverses, is reflexive, symmetric and transitive: [`equivalence_reflTransGen_isElementaryStep`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.equivalence_reflTransGen_isElementaryStep).
- **Chains preserve support and regularity** — all fans of a chain have the same support and are regular: [`support_eq_of_reflTransGen_isElementaryStep`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.support_eq_of_reflTransGen_isElementaryStep), [`isRegular_of_reflTransGen_isElementaryStep`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.isRegular_of_reflTransGen_isElementaryStep).
- **Non-regular fans are isolated** — a fan that is not regular is joined by a chain only to itself, as the README's check with the multiplicity-two fan requires: [`reflTransGen_isElementaryStep_iff_of_not_isRegular`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.reflTransGen_isElementaryStep_iff_of_not_isRegular).
- **Rank-two domination for equal supports** — two regular fans of rank two with the same support have a common regular refinement reached from the first by star subdivisions along two-dimensional cones: [`exists_reflTransGen_isTwoDimStarSubdivisionStep_isSubdivision`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/RankTwo.html#TauCeti.Toric.Fan.exists_reflTransGen_isTwoDimStarSubdivisionStep_isSubdivision). Such sequences [are chains](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.reflTransGen_isElementaryStep_of_reflTransGen_isTwoDimStarSubdivisionStep).

### Notable definitions and infrastructure

- **Elementary steps** — [`IsElementaryStep`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.IsElementaryStep) follows Abramovich–Matsuki–Rashid, Definition 2.1. It is characterised by [`isElementaryStep_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.isElementaryStep_iff). Every factorization theorem of the roadmap concludes with a chain of these steps.
- **Regular star subdivisions** — [`IsRegularStarSubdivision`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Subdivision/ElementaryStep.html#TauCeti.Toric.Fan.IsRegularStarSubdivision) packages `Φ*σ` together with the regularity of Φ and membership of σ. With [`starSubdivisionAlong_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/StarSubdivision.html#TauCeti.Toric.Fan.starSubdivisionAlong_eq_self_iff) (a star subdivision is the identity exactly along a ray), this justifies excluding rays from steps.

### Roadmap coverage

Layer 0 is partial. Of 0.1, everything is proved except the comparison of `Φ*σ` with the star subdivision of the complex of Φ at the barycentre. That comparison needs ConeComplexesAndSubdivisions, whose star subdivisions do not appear in the tree index. Sections 0.2–0.4 (projective subdivisions, cancellation, common regular projective refinements) are not begun, and no notion of projective subdivision of a fan appears in the tree index. Layer 1 is partial only through its rank-two case: rank-two domination for fans of equal support. Completion of fans, the hyperplane-separation step, domination in general rank and the toric Moishezon theorem are absent. Layers 2 through 7 are untouched. The tree index has nothing on cobordisms of fans in `N × ℤ`, circuits, collapsibility, π-nonsingularity, level fans or generalized cone complexes.

## The frontier

- **Projective subdivisions of fans (0.2)** — define relative and absolute projectivity, then prove reflexivity, composition, projectivity of star subdivisions and transfer of absolute projectivity. Blocked on the projective-subdivision theory of ConeComplexesAndSubdivisions §§4.2–4.3.
- **Hyperplane separation (1.2)** — show that star subdivisions along two-dimensional cones remove every cone straddling `ker ℓ`, via the lexicographic measure `(m, |R|)` in the README. This needs only 0.1 and existing fan API, so it is the nearest new theorem.
- **Domination in all ranks (1.3)** — generalise the rank-two result to the De Concini–Procesi lemma. It needs 1.2 and completion of fans (1.1).
- **Cancellation and common refinements (0.3, 0.4)** — prove that projectivity over D descends to an intermediate subdivision, and that two fans have a common regular projective refinement. These wait on 0.2, on the relative Chow lemma of ConeComplexesAndSubdivisions §4.4 and on ScatteringDiagrams §1.1.
- **Cobordisms of fans (Layer 2)** — the lifted lattice `N × ℤ`, π-strict convexity, boundaries and circuits. This needs 0.1, which is now in place, together with Tau Ceti's product lattices and ConeComplexesAndSubdivisions §§1.1, 3.1 and 3.3.
