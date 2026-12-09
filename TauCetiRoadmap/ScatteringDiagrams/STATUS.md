<!--tauceti-status:v1 {"roadmap":"ScatteringDiagrams","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Dynkin's form, completed coproduct and group-likes, completed exp/log, changeDegreeEquiv, completed-group action by automorphisms (§0.6)","state":"partial"},{"id":"Layer 1","remaining":"path perturbation and jointLoopGeneration, semilinear stratifications and pullback, cochain coboundary and Stokes, polyhedral bases and coefficient diagrams","state":"partial"},{"id":"Layer 2","remaining":"FiniteWallDiagram, equivalence, joint-word consistency criterion, KS complexes and reconstruction","state":"partial"},{"id":"Layer 3","remaining":"wall groups in 3.1; directed walls, local scattering and completion in 3.2-3.4","state":"partial"},{"id":"Layer 4","remaining":"function-wall actions and the tropical vertex, principal and quantum realizations; only the §4.4 slab normal form is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"covariance and descent (6.1-6.2) and focus-focus theta sections via broken lines; only the model product formula is in","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"223eafc053a1cd29f981a58a0fce7cbfd8788ea160fb55367e0624b987bc312f","roadmap":"ScatteringDiagrams","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: ScatteringDiagrams

This file documents the status of the ScatteringDiagrams roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic foundations are largely in place: PBW symmetrization, Minkowski–Weyl, the BCH group with its completion, and all of §1.1's polyhedral complexes. The completed coproduct, the completed-group action, joint-loop generation and the cochain coboundary are still open. No scattering diagram, wall group, broken line or theta function exists yet. Two `Suggested.lean` headlines do now have isolated instances outside the layered build: the slab normal form from Layer 4 and the focus-focus product formula from Layer 6.

### Named results

- **The Baker–Campbell–Hausdorff element** — in the free nilpotent Lie algebra of class `c` on `X`, `Y`, there is a unique element whose exponential in the truncated enveloping algebra is `exp X · exp Y`. Through degree three it is `X + Y + ½[X,Y] + (1/12)([X,[X,Y]] + [Y,[Y,X]])` ([`bchElement`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/BCH.html#TauCeti.FreeLieAlgebra.bchElement), [`eq_bchElement_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/BCH.html#TauCeti.FreeLieAlgebra.eq_bchElement_iff)).
- **Associativity of the BCH product** — evaluating the BCH element makes every nilpotent rational Lie algebra a group, with Lie ideals as normal subgroups and Lie quotients as quotient groups ([`bch_assoc`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BCHGroup.html#TauCeti.bch_assoc), [`BCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BCHGroup.html#TauCeti.BCHGroup)).
- **The PBW symmetrization theorem** — over a commutative ℚ-algebra, symmetrization from the symmetric algebra of any Lie algebra to its enveloping algebra is a filtered coalgebra isomorphism, with no freeness or flatness assumption ([`exists_pbwSymmetrizationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Symmetrization/Equiv.html#TauCeti.UniversalEnvelopingAlgebra.exists_pbwSymmetrizationEquiv)).
- **The focus-focus theta multiplication formula** — in `K[t, w^{±1}, x, y]/(t^{k+1}, xy − t(1+w))`, `ϑ_{n,b}ϑ_{m,c} = t^r Σ_j binom(r,j) ϑ_{n+m,b+c+j}` with `r = (|n|+|m|−|n+m|)/2` ([`modelTheta_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/FocusFocus.html#TauCeti.FocusFocus.modelTheta_mul)). This is the `Suggested.lean` statement, about explicit model elements rather than broken-line theta functions.
- **The Minkowski–Weyl theorem** — a pointed cone over an ordered field is finitely generated exactly when it is cut out by finitely many halfspaces ([`PointedCone.fg_iff_dualFG`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/MinkowskiWeyl.html#PointedCone.fg_iff_dualFG)).

### Notable definitions and infrastructure

- **The completed BCH group** ([`completedBCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.PositiveDegrees.completedBCHGroup)) of a positively graded rational Lie algebra is the limit of the BCH groups of its truncations. It has a filtration in which commutators add degrees, and [induced maps](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.GradedLieHom.completedMap) along graded Lie homomorphisms. Wall labels and wall groups will live here.
- **Crossing words** ([`crossingWord`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/Path/Crossing/Word.html#Quiver.Path.crossingWord)) record an admissible path's wall crossings in the free group on the walls, compatibly with concatenation, reversal, subdivision and deleting walls. Together with polygonal path products and [consistency of wall transport](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/Path/Consistency.html#TauCeti.WallComplement.IsConsistent), they give the path-level language that §2.1's diagrams need.
- **Finite polyhedral complexes** ([`FinitePolyhedralComplex`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/PolyhedralComplex/Basic.html#TauCeti.FinitePolyhedralComplex)) now have common refinements, an exact comparison with toric fans, and an [ambient subdivision](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/PolyhedralComplex/AmbientSubdivision.html#TauCeti.FinitePolyhedralComplex.ambientSubdivision) by sign cells.

### Roadmap coverage

**Layer 0** is partial.
- §§0.1–0.3, §0.7 and §0.8 look complete.
- §0.4 has PBW, the BCH element and the BCH group with its stated laws, but it lacks Dynkin's form, the completed coproduct, completed group-like elements and the completed exponential.
- §0.5 has the completed BCH group and the maps it induces, but it lacks the group-like identification and *changeDegreeEquiv*.
- §0.6 exponentiates single completed Lie elements, but the completed group does not act yet.

**Layer 1** is partial.
- §1.1 is done.
- §1.2 lacks the perturbation result, *jointLoopGeneration* and chamber adjacency.
- §1.3 has semilinear families with disjoint union, restriction and post-composition, but it lacks pullback and compatible stratifications.
- §1.4 lacks the coboundary, the Stokes formula and the cochain-level sweep.
- §1.5 has chart changes and the lattice-automorphism group, but it has no polyhedral bases or coefficient diagrams.

**Layer 2** is partial: there are path products and consistency for wall families, but no *FiniteWallDiagram*, equivalence or reconstruction.

**Layer 3** is partial: §3.1 is done except for wall groups, and §§3.2–3.4 are untouched.

**Layer 4** is partial only through §4.4's slab normal form, product rule and chamber maps.

**Layer 6** is partial only through the focus-focus model algebra and its product formula.

**Layers 5 and 7** are untouched.

## The frontier

- **Wall groups (§3.1)**: define *wallGroup w m* inside the completed BCH group and prove that it is abelian and commutes for proportional normals. Their prerequisite, the completed BCH group, is now in place.
- **Completed coproduct and group-likes (§§0.4–0.5)**: the completed coproduct, the completed exponential and logarithm, and the identification of the completed BCH group with the completed group-like elements.
- **The completed-group action (§0.6)**: *expDerivationAction_exists*, a homomorphism from the completed BCH group to the automorphisms of a filtered algebra's completion.
- **Joint loops and wall diagrams (§§1.2, 2.1)**: path perturbation preserving crossings, then *jointLoopGeneration*, then *FiniteWallDiagram* with its path product, equivalence and the joint-word consistency criterion.
- **Coboundary and sweep on cochains (§1.4)**: the coboundary with `d∘d = 0`, Stokes for the pairing, and the cochain-level sweep identity.
