<!--tauceti-status:v1 {"roadmap":"FreeGroupsAndLimitGroups","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"primitive-recursive coding of Stallings graphs, index, conjugacy and intersection data (2.9); membership is done","state":"partial"},{"id":"Layer 3","remaining":"primitive-recursive coding of formulas, substitution and prenex forms (3.1)","state":"partial"},{"id":"Layer 4","remaining":"packaged induced splitting (4.10), remaining folds and folded-graph existence (4.10a), Grushko-Neumann and Grushko decompositions (4.11(2)-(4)), existence of standard refinements (4.12)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"normal forms (6.0b), curves and arcs (6.0d), 6.1a, rest of cutting and gluing (6.3), covers (6.4), standard forms (6.6), most radicals (6.8)","state":"partial"},{"id":"Layer 7","remaining":"length bound for minimal solutions (7.6), hence 7.7-7.8; 7.9(3)","state":"partial"},{"id":"Layer 8","remaining":"finite-rank abelian subgroups (8.2), centralizer-chain Lyndon completion (8.6a), tower covers (8.6b), 8.7-8.9","state":"partial"},{"id":"Layer 9","remaining":"Lyndon's group as infinite words (9.5), infinite-word graphs (9.6), Howson for limit groups (9.7)","state":"partial"},{"id":"Layer 10","remaining":"accessibility (10.1a; Dunwoody's dual-graph lemma is in), existence of JSJ decompositions (10.2) onward","state":"partial"},{"id":"Layer 11","remaining":"11.2, discriminating twist families (11.4), 11.4a-11.7","state":"partial"}],"readme_sha":"59465cd298cd234ba0cc8e5e5e4d062123c5c3c594bb415d49aad7b160b226d6","roadmap":"FreeGroupsAndLimitGroups","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: FreeGroupsAndLimitGroups

This file documents the status of the FreeGroupsAndLimitGroups roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done, and Layers 2 and 3 lack only parts of their primitive-recursive coding. Layer 4 has the structure theorem and Kurosh, and is building the folds and refinements Grushko and JSJ theory need. Layer 8 is done through §8.6, and Layer 9 has Chiswell's theorem. Layers 6, 7, 10 and 11 are partial. None of the summits has been reached: decidability of satisfiability, finite JSJ and Makanin–Razborov diagrams, and the implicit function theorems.

### Named results

- **The Champetier–Guirardel theorem** — a group is a limit group exactly when it is finitely generated and fully residually free ([`TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LimitGroup/Characterization.html#TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree)).
- **Merzljakov's theorem** — over a nonabelian free group, a positive `∀∃` sentence holds exactly when its system has a formal solution in `G[X]` ([`TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAlgGeom/FormalSolution.html#TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt)).
- **The structure theorem for groups acting on trees** — a group acting on a tree without inversions is the fundamental group of its quotient graph of groups ([`TauCeti.GTree.Lifting.π₁Equiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/QuotientGraphOfGroups.html#TauCeti.GTree.Lifting.π₁Equiv)).
- **The Kurosh subgroup theorem** — every subgroup of a free product is the free product of a free group and its intersections with conjugates of the factors ([`Subgroup.exists_bijective_coprod_lift_subgroupOf_conj`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CoprodI/Kurosh.html#Subgroup.exists_bijective_coprod_lift_subgroupOf_conj)).
- **Chiswell's theorem** — a group has a free `Λ`-valued Lyndon length function exactly when it acts freely by isometries on a `Λ`-tree ([`TauCeti.LyndonLength.exists_isFree_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LambdaTree/Chiswell.html#TauCeti.LyndonLength.exists_isFree_iff)).

### Notable definitions and infrastructure

- **The Bass–Serre tree** ([`TauCeti.GraphOfGroups.bassSerreTree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/BassSerre/Tree.html#TauCeti.GraphOfGroups.bassSerreTree)) lets subgroups of a graph of groups be studied through their action on a single tree. Kurosh came from it.
- **Folds of group-labelled graphs.** Two folds now preserve the represented subgroup and do not raise complexity ([`TauCeti.GraphOfGroups.AGraph.subgroup_fold`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/AGraph/Fold.html#TauCeti.GraphOfGroups.AGraph.subgroup_fold)). This is the descent behind Grushko–Neumann.
- **Generalised equations and their solutions.** All five elementary transformations carry solutions and coordinate-group maps (for example [`TauCeti.GenEq.cutBaseHom_bijective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/GenEq/Elementary/Cut/Solution.html#TauCeti.GenEq.cutBaseHom_bijective)). Solutions in the sense of Kharlampovich–Myasnikov now have their own structure ([`TauCeti.GenEq.Solution`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/GenEq/Solution.html#TauCeti.GenEq.Solution)).

### Roadmap coverage

- **Layers 1 and 5** are done; **Layers 2 and 3** lack only primitive-recursive coding. Layer 2 has membership but not graph, index, conjugacy or intersection data (§2.9), and Layer 3 lacks the coding of formulas (§3.1).
- **Layer 4** has §§4.1–4.2 and 4.5–4.8, the minimal subtree of §4.9, Dehn twists of one-edge splittings and Kurosh. For §4.10 there are restricted actions and the finiteness of orbit-hull quotients for finitely generated subgroups ([`TauCeti.GTree.finite_quotient_V_orbitTree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/OrbitHull.html#TauCeti.GTree.finite_quotient_V_orbitTree)), but no packaged induced graph of groups. §4.10a has two folds but not the full set or a folded-graph existence theorem. §4.12 defines standard refinements and proves their ellipticity and deformation-space properties, but not their existence. Grushko–Neumann and Grushko decompositions are open.
- **Layer 6** has §§6.2 and 6.5, face presentations, invariance of Euler characteristic and orientability under polygonal moves (§6.0b, without normal forms), partial cutting (§6.3) and the genus-two radical. §§6.0d, 6.1a, 6.4 and 6.6 are open, as is most of §6.8.
- **Layer 7** has §§7.2 and 7.10, §7.9(1)–(2), and all five elementary transformations of §7.4, though only some of the derived moves. §7.6 is missing, so §§7.7–7.8 are too.
- **Layer 8** has §§8.1 and 8.3–8.6. §8.2, §8.6a, §8.6b (only defined) and §§8.7–8.9 are open.
- **Layer 9** has §§9.1–9.4. §§9.5–9.7 are untouched.
- **Layers 10 and 11** have JSJ trees, Makanin–Razborov diagrams with components, cut equations, basic sequences, twist discrimination, and now Dunwoody's lemma that the dual graph of a track pattern is a tree ([`TauCeti.SerreGraph.isTree_dualGraph`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Graph/Serre/DualGraph/Tree.html#TauCeti.SerreGraph.isTree_dualGraph)). Neither has a headline theorem.

## The frontier

- **Grushko–Neumann (§4.11(2)).** Two folds with subgroup preservation and the complexity bound are in place. What remains is the rest of the folds, the `S`-wedge, and a finite folded graph realizing the induced splitting (§4.10a). Grushko decompositions follow from these.
- **Existence of standard refinements (§4.12).** The definition and its properties are proved. What remains is constructing one when `T₁` is elliptic with respect to `T₂`, and the collapse-and-fold comparison.
- **A length bound for minimal solutions (§7.6).** The elementary transformations and minimality orders exist. Bounding exponents of periodicity and the finite-tree argument would give decidability of satisfiability and of the existential and universal theories (§§7.7–7.8).
- **Lyndon's completion as a centralizer chain (§8.6a).** Tensor completions give Lyndon's group with its universal property. It still has to be realised as a direct limit of centralizer extensions. That unlocks §§8.7, 8.2 and 9.5.
- **Accessibility (§10.1a).** Dunwoody's dual-graph lemma is in. The finite-resolution argument still needs presentation complexes from `ClassifyingSpaces` and §4.12's refinements, and existence of JSJ decompositions (§10.2) waits on it.
