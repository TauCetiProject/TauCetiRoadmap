<!--tauceti-status:v1 {"roadmap":"FreeGroupsAndLimitGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"primitive-recursive coding of index, subgroup conjugacy, basis and intersection data (2.9); membership is done","state":"partial"},{"id":"Layer 3","remaining":"a primitive-recursive validity predicate for formula codes and the decoding and capture-avoidance checks of 3.1","state":"partial"},{"id":"Layer 4","remaining":"packaged induced splitting (4.10), remaining folds and folded-graph existence (4.10a), Grushko-Neumann and Grushko decompositions (4.11), standard refinements (4.12)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"normal forms (6.0b), curves and arcs (6.0d), 6.1a, rest of 6.3, surface identification of finite-index subgroups (6.4), most radicals (6.8)","state":"partial"},{"id":"Layer 7","remaining":"length bound for minimal solutions (7.6), hence 7.7-7.8 and the recursive positive theory of 7.11; 7.9(3)","state":"partial"},{"id":"Layer 8","remaining":"8.2, centralizer-chain Lyndon completion (8.6a), finite tower cover theorem (8.6b), 8.7, 8.9","state":"partial"},{"id":"Layer 9","remaining":"Lyndon's group as infinite words (9.5), infinite-word graphs (9.6), Howson for limit groups (9.7)","state":"partial"},{"id":"Layer 10","remaining":"accessibility and trees of cylinders (10.1a), existence of JSJ decompositions (10.2) onward","state":"partial"},{"id":"Layer 11","remaining":"discriminating basic-sequence families (11.4), 11.4a-11.7 including the implicit function theorems","state":"partial"}],"readme_sha":"bc9823dba13dca8e9653a9d8ba026403789bd6c9241a502baee13d0e28bc1140","roadmap":"FreeGroupsAndLimitGroups","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: FreeGroupsAndLimitGroups

This file documents the status of the FreeGroupsAndLimitGroups roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done. Layers 2 and 3 each lack only parts of their primitive-recursive coding. The rest are partial: Layer 4 has Kurosh but not Grushko, Layer 8 is done through §8.6, and Layer 9 has Chiswell's theorem. No summit is reached. Decidability of satisfiability, finite JSJ and Makanin–Razborov diagrams, and the implicit function theorems are all still open.

### Named results

- **The Champetier–Guirardel theorem** — a group is a limit group exactly when it is finitely generated and fully residually free ([`TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LimitGroup/Characterization.html#TauCeti.LimitGroup.isLimitGroup_iff_isFullyResiduallyFree)).
- **Merzljakov's theorem** — over a nonabelian free group, a positive `∀∃` sentence holds exactly when its system has a formal solution in `G[X]` ([`TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAlgGeom/FormalSolution.html#TauCeti.GroupAlgGeom.exists_isFormalSolution_iff_forallExistsAlt)).
- **The structure theorem for groups acting on trees** — a group acting on a tree without inversions is the fundamental group of its quotient graph of groups ([`TauCeti.GTree.Lifting.π₁Equiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GTree/QuotientGraphOfGroups.html#TauCeti.GTree.Lifting.π₁Equiv)).
- **The Kurosh subgroup theorem** — every subgroup of a free product is the free product of a free group and its intersections with conjugates of the factors ([`Subgroup.exists_bijective_coprod_lift_subgroupOf_conj`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CoprodI/Kurosh.html#Subgroup.exists_bijective_coprod_lift_subgroupOf_conj)).
- **Chiswell's theorem** — a group has a free `Λ`-valued Lyndon length function exactly when it acts freely by isometries on a `Λ`-tree ([`TauCeti.LyndonLength.exists_isFree_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/LambdaTree/Chiswell.html#TauCeti.LyndonLength.exists_isFree_iff)).

### Notable definitions and infrastructure

- **The Bass–Serre tree** ([`TauCeti.GraphOfGroups.bassSerreTree`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/BassSerre/Tree.html#TauCeti.GraphOfGroups.bassSerreTree)) is what gives Kurosh. For Grushko–Neumann, the groundwork so far is two subgroup-preserving folds and the `S`-wedge of Kapovich, Weidmann and Myasnikov ([`TauCeti.GraphOfGroups.AGraph.subgroup_wedge`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GraphOfGroups/AGraph/Wedge/Basic.html#TauCeti.GraphOfGroups.AGraph.subgroup_wedge)).
- **Generalised equations and their solutions.** All five elementary transformations carry solutions and coordinate-group maps, for example the isomorphism for removing a lonely base ([`TauCeti.GenEq.removeLonelyHom_bijective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/GenEq/Elementary/Lonely/Basic.html#TauCeti.GenEq.removeLonelyHom_bijective)). Solvability is already decidable once a computable bound on the length of solutions is given ([`TauCeti.EqIneqSystem.computablePred_exists_isSolution_of_norm_le`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/EqIneqSystem/BoundedSolvability.html#TauCeti.EqIneqSystem.computablePred_exists_isSolution_of_norm_le)), so what is missing is the bound itself.
- **Formula codes as primitive-recursive data.** Connectives, quantifiers, substitution, renaming, shifting of bound variables and the prenex normal form are all primitive recursive on codes of formulas ([`TauCeti.FormulaCode.primrec_toPrenex`](https://taucetiproject.org/docs/TauCeti/ModelTheory/Encoding/Prenex.html#TauCeti.FormulaCode.primrec_toPrenex)). This is the syntactic side that the recursive theories of Layer 7 rely on.

### Roadmap coverage

- **Layers 1 and 5** are done, including §5.12. Beyond the milestones, `F₂` discriminates free groups of every rank ([`FreeGroup.exists_monoidHom_fin_two_forall_ne_one`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/Discrimination.html#FreeGroup.exists_monoidHom_fin_two_forall_ne_one)).
- **Layer 2** is done except for part of §2.9's coding. Membership is primitive recursive on graph tables, but index, subgroup conjugacy, bases and intersection data are not.
- **Layer 3** is done except for part of §3.1. The tree has no primitive-recursive test of which numbers code formulas (terms have one), and it lacks §3.1's checks on decoding and on capture-avoiding substitution.
- **Layer 4** has §§4.1–4.2, 4.5–4.8, the minimal subtree of §4.9, Dehn twists (§4.13) and Kurosh. It lacks the packaged induced graph of groups (§4.10), the remaining folds and a folded-graph existence theorem (§4.10a), the existence of Grushko decompositions and the Grushko–Neumann formula (§4.11, though the decompositions are defined), and an existence theorem for standard refinements (§4.12).
- **Layer 6** has §§6.2, 6.5 and 6.6, plus the Schreier formula for bordered surface groups. Normal forms (§6.0b), curves and arcs (§6.0d), §6.1a, the rest of §§6.3–6.4 and most of §6.8 are open.
- **Layer 7** has §§7.2, 7.4, 7.10 and §7.9(1)–(2). The length bound for minimal solutions (§7.6) is missing, and with it §§7.7–7.8 and the recursiveness half of §7.11.
- **Layer 8** has §§8.1 and 8.3–8.6. Raw TQ systems, fundamental points, normalized towers and tower covers are defined, but §§8.2, 8.6a, 8.6b, 8.7 and 8.9 are open. **Layer 9** has §§9.1–9.4 but not §§9.5–9.7.
- **Layers 10 and 11** have JSJ trees, Makanin–Razborov diagrams, Dunwoody's dual-graph lemma, lifts in terms of coordinate groups (§11.2) and discrimination in twist towers. Neither has a headline theorem.

## The frontier

- **A length bound for minimal solutions (§7.6).** Bounding periodicity exponents, together with the finite-tree argument, would give satisfiability and the existential and universal theories (§§7.7–7.8), and would feed the tower covers of §8.6b.
- **Grushko–Neumann (§4.11).** This needs the remaining folds and a finite folded graph realizing the induced splitting (§4.10a). The existence of Grushko decompositions follows from them.
- **The rest of the formula coding (§3.1).** What remains is a primitive-recursive validity predicate for formula codes and the section's checks, which would close Layer 3.
- **Existence of standard refinements (§4.12).** What remains is constructing one when `T₁` is elliptic with respect to `T₂`, and the collapse-and-fold comparison. Accessibility needs this.
- **Lyndon's completion as a centralizer chain (§8.6a).** Tensor completions already give Lyndon's group with its universal property. Realizing it as a direct limit of centralizer extensions would unlock §§8.7, 8.2 and 9.5.
