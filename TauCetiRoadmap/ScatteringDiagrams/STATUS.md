<!--tauceti-status:v1 {"roadmap":"ScatteringDiagrams","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Dynkin's form, completed coproduct and group-likes, completed exp/log on the enveloping algebra, group-like identification of the completed group","state":"partial"},{"id":"Layer 1","remaining":"jointLoopGeneration, semilinear pullback and stratifications, d∘d=0, Stokes and the sweep identity, polyhedral bases","state":"partial"},{"id":"Layer 2","remaining":"FiniteWallDiagram, completed KS diagrams and equivalence, reconstruct and reconstructionEquiv, mapDiagram and indexed presentations","state":"partial"},{"id":"Layer 3","remaining":"equivalence, refinement and coordinate changes of directed diagrams; local scattering, completion existence and uniqueness","state":"partial"},{"id":"Layer 4","remaining":"function-wall actions and the tropical vertex, principal and quantum realizations; only the §4.4 slab normal form is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"covariance and descent (6.1-6.2) and focus-focus theta sections via broken lines; only the model product formula is in","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"76096618976ce13c974911afa72edd9343a64a8f8b1997c7879b32e6b1da27b0","roadmap":"ScatteringDiagrams","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: ScatteringDiagrams

This file documents the status of the ScatteringDiagrams roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the algebraic base is in place, including the BCH group, its completion and change of degree. Polyhedral complexes are done. Generic paths now include chamber connectivity, but joint-loop generation is still unproved. Wall groups, directed diagrams and KS complexes have path products and loop criteria for consistency. Reconstruction, equivalence of diagrams, consistent completion, broken lines and positivity have not started. The focus-focus product formula and the slab normal form stand as isolated instances outside the layered build.

### Named results

- **The PBW symmetrization theorem**: over a commutative ℚ-algebra, symmetrization from the symmetric algebra of any Lie algebra to its enveloping algebra is a filtered coalgebra isomorphism. No freeness or flatness is assumed ([`exists_pbwSymmetrizationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Symmetrization/Equiv.html#TauCeti.UniversalEnvelopingAlgebra.exists_pbwSymmetrizationEquiv)).
- **The algebraic BCH group**: there is a unique element of the free nilpotent Lie algebra on `X`, `Y` whose exponential is `exp X · exp Y` ([`eq_bchElement_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/BCH.html#TauCeti.FreeLieAlgebra.eq_bchElement_iff)). Evaluating it gives an [associative product](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BCHGroup.html#TauCeti.bch_assoc), which makes every nilpotent rational Lie algebra a group.
- **Exponentiating derivation actions**: a filtration-raising Lie action by derivations integrates to an action of the completed BCH group on the completed algebra by algebra automorphisms. It is faithful when the filtration detects the Lie action ([`completedBCHAction`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtered/BCH.html#TauCeti.AlgFiltration.completedBCHAction)).
- **Connectivity of the chamber graph**: when finitely many codimension-one polyhedra cut an open convex region into chambers, any two chambers are joined by a chain of chambers whose closures meet off the singular support ([`connected_chamberAdjacencyGraph`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/Path/Chamber.html#Convex.connected_chamberAdjacencyGraph)).
- **The focus-focus theta multiplication formula**: in `K[t, w^{±1}, x, y]/(t^{k+1}, xy − t(1+w))`, `ϑ_{n,b}ϑ_{m,c} = t^r Σ_j binom(r,j) ϑ_{n+m,b+c+j}` ([`modelTheta_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/FocusFocus.html#TauCeti.FocusFocus.modelTheta_mul)). Each `ϑ` here is an explicit model element, not yet a theta function built from broken lines.

### Notable definitions and infrastructure

- **The completed BCH group** ([`completedBCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.PositiveDegrees.completedBCHGroup)) supplies the wall labels. It has a [sign factorization](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Sign/Completion.html#TauCeti.PositiveDegrees.completedSignFactorizationEquiv), which reconstruction needs. Through [`changeDegreeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/ChangeDegree.html#TauCeti.PositiveDegrees.changeDegreeEquiv), it is also independent of the choice of degree function.
- **Diagrams with transport**: [directed diagrams](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Basic.html#TauCeti.DirectedDiagram) and [KS complexes](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Basic.html#TauCeti.KSComplex) both have order-`k` path products. Each is consistent exactly when every admissible loop has trivial product. Labels come from abelian [wall groups](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/WallSpace/Group.html#TauCeti.DirectedWallSpaces.wallGroup).
- **Completed ray subgroups** ([`completedRaySubgroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Ray/Completion.html#TauCeti.PositiveDegrees.completedRaySubgroup)): under [abelian rays](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Ray/Abelian.html#TauCeti.IsAbelianRays), a label on a supported ray splits into homogeneous factors at each cutoff. This is the algebraic half of §2.4.

### Roadmap coverage

- **Layer 0** is partial.
  - §§0.1–0.3 and §§0.6–0.8 look complete.
  - §0.5 now has *changeDegreeEquiv*, but lacks the group-like identification.
  - §0.4 lacks Dynkin's form, the completed coproduct and group-like elements, and the exponential and logarithm on the completed enveloping algebra.
- **Layer 1** is partial.
  - §1.1 is done.
  - §1.2 now has chamber adjacency, coarsening of crossing words under subdivision, and a reduction of loops in convex open sets to transverse triangle words. It lacks *jointLoopGeneration* and its relative-homotopy form.
  - §1.3 lacks pullback and compatible stratifications.
  - §1.4 has the coboundary on presentations, the transverse sweep, and separation of cochains by small tests. It lacks `d∘d = 0`, Stokes and `dS_n + S_n d = −1`.
  - §1.5 is untouched.
- **Layer 2** is partial.
  - *FiniteWallDiagram* (§2.1) is missing.
  - The completed diagrams and equivalence of §2.2 are missing.
  - *reconstruct* and *reconstructionEquiv* (§2.3) are missing.
  - §2.4 has only the abelian-ray group theory.
- **Layer 3** is partial.
  - §3.1 is complete.
  - §3.2 lacks equivalence, refinement and coordinate changes.
  - §3.3 is untouched.
  - §3.4 has only lemmas used by the uniqueness proof: central differences and escape along a direction.
- **Layers 4 and 6** are partial only through the slab normal form and the focus-focus product formula.
- **Layers 5 and 7** are untouched.

## The frontier

- **Joint-loop generation (§1.2)**: loops in a convex open set already reduce to words of small transverse triangles. What remains is to show that each triangle word is a product of conjugates of joint meridians, and to state the result for homotopic paths in an open set.
- **Kontsevich–Soibelman reconstruction (§§2.1–2.3)**: *FiniteWallDiagram* and completed diagrams with their equivalence, then *reconstruct g* and *reconstructionEquiv*.
- **Directed equivalence, completion and uniqueness (§§3.2–3.4)**: equivalence and refinements of directed diagrams, then local scattering and *exists_outgoingCompletion*. The central-difference and escape lemmas start the route to *outgoingCompletion_unique*.
- **Cochain identities (§1.4)**: `d∘d = 0`, the Stokes formula for the intersection pairing, and the sweep identity. The classification of [exposed faces of a transverse sweep](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sweep/Face.html#Set.isExposed_sweep_iff) supplies the facets for the last of these.
- **Abelian-ray presentations (§2.4)**: indexed walls and *mapDiagram*, and change of degree on consistent classes. These wait on §2.3's reconstruction.
