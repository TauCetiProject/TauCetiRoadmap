<!--tauceti-status:v1 {"roadmap":"FreeGroupsAndLimitGroups","to_sha":"b16b8b6a77a5b05b2b5aa227d5e876bfd14acfc4","ts":"2026-12-01T09:24:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"primitive-recursive coding of Stallings graphs, index, conjugacy and intersection data (2.9); membership is done","state":"partial"},{"id":"Layer 3","remaining":"primitive-recursive coding of formulas, substitution and prenex forms (3.1)","state":"partial"},{"id":"Layer 4","remaining":"induced-splitting interface (4.10), folds F1-F4 (4.10a), Grushko-Neumann and Grushko decompositions (4.11(2)-(4)), standard refinement (4.12)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"curves and arcs (6.0d), 6.1a, rest of cutting and gluing (6.3), covers (6.4), standard forms (6.6), most radicals (6.8)","state":"partial"},{"id":"Layer 7","remaining":"length bound for minimal solutions (7.6), hence 7.7-7.8; 7.9(3)","state":"partial"},{"id":"Layer 8","remaining":"finite-rank abelian subgroups (8.2), centralizer-chain Lyndon completion (8.6a), tower covers (8.6b), 8.7-8.9","state":"partial"},{"id":"Layer 9","remaining":"Lyndon's group as infinite words (9.5), infinite-word graphs (9.6), Howson for limit groups (9.7)","state":"partial"},{"id":"Layer 10","remaining":"accessibility (10.1a), existence of JSJ decompositions (10.2) onward","state":"partial"},{"id":"Layer 11","remaining":"11.2, discriminating twist families (11.4), 11.4a-11.7","state":"partial"}],"readme_sha":"59465cd298cd234ba0cc8e5e5e4d062123c5c3c594bb415d49aad7b160b226d6","roadmap":"FreeGroupsAndLimitGroups","to_sha":"b16b8b6a77a5b05b2b5aa227d5e876bfd14acfc4"}-->
# Status: FreeGroupsAndLimitGroups

This file documents the status of the FreeGroupsAndLimitGroups roadmap up until `b16b8b6` (2026-12-01T09:24:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Layers 2 and 3 lack only parts of their primitive-recursive coding. Layer 4 now has the structure theorem and the Kurosh subgroup theorem but not Grushko, Layer 9 has Chiswell's theorem and infinite words, and Layer 8 is done through §8.6. Layers 6, 7, 10 and 11 are partial, and the summits (decidability of satisfiability, finite JSJ and Makanin–Razborov diagrams, the implicit function theorems) have not been reached.

### Named results

- **The Champetier–Guirardel theorem**: a group is a limit group exactly when it is finitely generated and fully residually free ([`TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LimitGroup/Characterization.html#TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree)).
- **Merzljakov's theorem**: over a nonabelian free group, a positive `∀∃` sentence holds exactly when its system has a formal solution in `G[X]` ([`TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAlgGeom/FormalSolution.html#TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt)).
- **The structure theorem for groups acting on trees**: a group acting on a tree without inversions is the fundamental group of its quotient graph of groups ([`TauCeti.GTree.Lifting.π₁Equiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/QuotientGraphOfGroups.html#TauCeti.GTree.Lifting.π₁Equiv)), and the tree is equivariantly its Bass–Serre tree ([`TauCeti.GTree.Lifting.treeIso`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/Structure.html#TauCeti.GTree.Lifting.treeIso)).
- **The Kurosh subgroup theorem**: every subgroup of a free product is the free product of a free group and its intersections with conjugates of the factors ([`Subgroup.exists_bijective_coprod_lift_subgroupOf_conj`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CoprodI/Kurosh.html#Subgroup.exists_bijective_coprod_lift_subgroupOf_conj)).
- **Chiswell's theorem**: a group has a free `Λ`-valued Lyndon length function exactly when it acts freely by isometries on a `Λ`-tree ([`TauCeti.LyndonLength.exists_isFree_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LambdaTree/Chiswell.html#TauCeti.LyndonLength.exists_isFree_iff)).

### Notable definitions and infrastructure

- **The Bass–Serre tree** ([`TauCeti.GraphOfGroups.bassSerreTree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/BassSerre/Tree.html#TauCeti.GraphOfGroups.bassSerreTree)), together with the structure theorem, lets subgroups of graphs of groups be studied through their actions on one tree. Kurosh is the first payoff, and induced splittings and JSJ trees build on it.
- **Generalised equations and their elementary transformations.** All five transformations ET1–ET5 now carry graphical solutions and coordinate-group maps (for example [`TauCeti.GenEq.cutBaseHom_bijective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/GenEq/Elementary/Cut/Solution.html#TauCeti.GenEq.cutBaseHom_bijective)). They are the moves of Makanin's process, which the length bound of §7.6 and the tower covers of §8.6b are built from.
- **Tensor completions** ([`TauCeti.ExponentialGroup.Completion.isCompletion_of`](https://taucetiproject.org/docs/TauCeti/GroupTheory/ExponentialGroup/FreeCompletion.html#TauCeti.ExponentialGroup.Completion.isCompletion_of)) give Lyndon's group `F^{ℤ[t]}` as a ℤ[t]-completion with its universal property. This is the carrier for the embedding theorem and for infinite-word representations.

### Roadmap coverage

- **Layers 1 and 5** are done. Free groups are CSA, and they are equationally Noetherian ([`TauCeti.GroupAlgGeom.isEquationallyNoetherian_freeGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAlgGeom/Linear.html#TauCeti.GroupAlgGeom.isEquationallyNoetherian_freeGroup)).
- **Layer 2** has Howson, Schreier's index formula and the finite cycle spaces of §2.2a. §2.9 has a primitive-recursive membership test, but not the coding of Stallings graphs, index, conjugacy and intersection data.
- **Layer 3** is done except for the primitive-recursive coding of formulas in §3.1.
- **Layer 4** has §§4.1–4.2 and 4.5–4.8, the minimal subtree of §4.9 and the Kurosh part of §4.11. Missing are the induced-splitting interface of §4.10, the folds of §4.10a, Grushko–Neumann and Grushko decompositions, and the standard refinement of §4.12.
- **Layer 6** has §§6.2 and 6.5, face presentations (§6.0c), cutting along separating and non-separating curves (§6.3, partial), and the genus-two radical (§6.8, partial). §§6.0d, 6.1a, 6.4 and 6.6 remain open.
- **Layer 7** has §§7.2 and 7.10, §7.9(1)–(2), and all five elementary transformations of §7.4, though only some of the derived moves D1–D6. §7.6 is missing, so §§7.7–7.8 are not proved.
- **Layer 8** has §§8.1 and 8.3–8.6. Open are finite rank of abelian subgroups (§8.2), the centralizer-chain realization of Lyndon's completion (§8.6a), tower covers (§8.6b, only defined), and §§8.7–8.9.
- **Layer 9** has §§9.1–9.4, including free length functions on subgroups of `CDR(Λ, X)` ([`TauCeti.InfWord.ReducedSubgroup.isFree_lyndonLength`](https://taucetiproject.org/docs/TauCeti/GroupTheory/InfWord/CDR.html#TauCeti.InfWord.ReducedSubgroup.isFree_lyndonLength)). §§9.5–9.7 are untouched.
- **Layers 10 and 11** have JSJ trees, Makanin–Razborov diagrams with their components, cut equations, basic sequences and twist discrimination along dominated exponents, but no headline theorem.

## The frontier

- **Grushko–Neumann (§4.11(2)).** The moves A0–A1 on group-labelled graphs are in place. The folds F1–F4 and the complexity bound of §4.10a remain, and Grushko decompositions follow from them.
- **A length bound for minimal solutions (§7.6).** All elementary transformations and the minimality orders now exist. What remains is the bound on exponents of periodicity and the finite subtree argument, which give decidability of satisfiability and of the existential and universal theories (§§7.7–7.8).
- **Lyndon's completion as a centralizer chain (§8.6a).** The completion is defined, with its universal property. It still has to be realised as a direct limit of admissible centralizer extensions. That realization, the tower covers of §8.6b and §8.9(4) together give the embedding theorem (§8.7), and with it finite rank of abelian subgroups (§8.2).
- **Lyndon's group as infinite words (§9.5).** `CDR` words and Chiswell's theorem are ready, so this waits only on §8.6a.
- **Existence of JSJ decompositions (§10.2).** This needs accessibility and trees of cylinders (§10.1a), and those use the presentation-complex input from `ClassifyingSpaces`.
