<!--tauceti-status:v1 {"roadmap":"ScatteringDiagrams","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c","ts":"2026-12-10T06:04:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completed coproduct and group-likes, completed exp/log on the enveloping algebra, group-like identification of the completed group","state":"partial"},{"id":"Layer 1","remaining":"jointLoopGeneration, semilinear pullback and stratifications, d∘d=0 and Stokes, sweep identity on cochains, polyhedral bases","state":"partial"},{"id":"Layer 2","remaining":"group-labelled FiniteWallDiagram, completed reconstruct and reconstructionEquiv, mapDiagram and indexed presentations","state":"partial"},{"id":"Layer 3","remaining":"refinement and coordinate changes; ζ=dA, centralStep and exists_outgoingCompletion; relative abelian completion; Scat functoriality","state":"partial"},{"id":"Layer 4","remaining":"tropical vertex group and its action on completions, pairing maps; principal and quantum realizations","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"covariance and descent (6.1-6.2) and focus-focus theta sections via broken lines; only the model product formula is in","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"76096618976ce13c974911afa72edd9343a64a8f8b1997c7879b32e6b1da27b0","roadmap":"ScatteringDiagrams","to_sha":"8794d864a7faca36e5107626fa42b9d16d70154c"}-->
# Status: ScatteringDiagrams

This file documents the status of the ScatteringDiagrams roadmap up until `8794d86` (2026-12-10T06:04:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic base is mostly built, and polyhedral complexes are complete. KS diagrams have finite-order reconstruction, and directed diagrams have uniqueness of outgoing completions, but existence of completions is not yet proved. Joint-loop generation, `d∘d = 0`, Stokes, broken lines and positivity are missing, and Layers 4 and 6 have only isolated pieces.

### Named results

- **The PBW symmetrization theorem**: over a commutative ℚ-algebra, symmetrization from the symmetric algebra of any Lie algebra to its enveloping algebra is a filtered coalgebra isomorphism (no freeness or flatness assumed; [`exists_pbwSymmetrizationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Symmetrization/Equiv.html#TauCeti.UniversalEnvelopingAlgebra.exists_pbwSymmetrizationEquiv)).
- **The algebraic BCH group and Dynkin's formula**: the unique element of the free nilpotent Lie algebra whose exponential is `exp X · exp Y` ([`eq_bchElement_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/BCH.html#TauCeti.FreeLieAlgebra.eq_bchElement_iff)) gives an [associative product](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BCHGroup.html#TauCeti.bch_assoc) on every nilpotent rational Lie algebra. It is given explicitly by [Dynkin's sum of right-normed brackets](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/Dynkin/Formula.html#TauCeti.FreeLieAlgebra.bchElement_eq_sum_rightNormedBracket).
- **Exponentiating derivation actions**: a filtration-raising Lie action by derivations integrates to an action of the completed BCH group by automorphisms of the completed algebra. The action is faithful when the filtration detects the Lie action ([`completedBCHAction`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtered/BCH.html#TauCeti.AlgFiltration.completedBCHAction)).
- **Finite-order Kontsevich–Soibelman reconstruction**: every truncated BCH element is the positive-to-negative transport of a [consistent KS complex](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Reconstruction/PathProduct.html#TauCeti.PositiveDegrees.isConsistent_reconstructFinite) on the arrangement complex. Conversely, in any consistent complex [each wall's label is the middle sign factor of that transport](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Transport.html#TauCeti.KSComplex.IsConsistent.label_eq_middle_sign_factor) at a relative-interior point of the wall.
- **Uniqueness of outgoing completions**: two consistent extensions of the same initial walls that add only outgoing walls have equivalent transport at every order ([`outgoingCompletion_unique`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Uniqueness.html#TauCeti.DirectedDiagram.outgoingCompletion_unique)).

### Notable definitions and infrastructure

- **The completed BCH group** ([`completedBCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.PositiveDegrees.completedBCHGroup)) supplies the wall labels. Its [sign factorization](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Sign/Completion.html#TauCeti.PositiveDegrees.completedSignFactorizationEquiv) drives reconstruction. It does not depend on the choice of degree function ([`changeDegreeEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/ChangeDegree.html#TauCeti.PositiveDegrees.changeDegreeEquiv)), and scalar restriction preserves it.
- **Completed KS diagrams** ([`CompletedDiagram`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Completion.html#TauCeti.CompletedDiagram)): towers of finite KS complexes with a complete path product. Consistent ones have [transport between allowed points](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Completion.html#TauCeti.CompletedDiagram.IsConsistent.transport).
- **Chamber trivializations and loop obstructions** ([`ChamberTrivialization`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Trivialization.html#TauCeti.DirectedDiagram.ChamberTrivialization), [`loopObstruction`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Obstruction.html#TauCeti.DirectedDiagram.loopObstruction)): lifts of lower-order transport to each chamber, and the central logarithm of the next-order loop product. These are the inputs to the §3.3 correction step.

### Roadmap coverage

- **Layer 0** is partial.
  - §§0.1–0.3 and §§0.6–0.8 look complete.
  - §0.4 now has Dynkin's form. It lacks the completed coproduct, completed group-like elements, and the completed exponential and logarithm on the enveloping algebra.
  - §0.5 lacks the identification of the completed group with group-like elements.
- **Layer 1** is partial.
  - §1.1 is done.
  - §1.2 lacks *jointLoopGeneration*.
  - §1.3 lacks pullback and compatible stratifications.
  - §1.4 has the coboundary, the sweep, and the sweep identity on finite transverse presentations. It lacks `d∘d = 0` and Stokes.
  - §1.5 is untouched.
- **Layer 2** is partial.
  - §2.2 is essentially in place for KS complexes.
  - Group-labelled *FiniteWallDiagram* and the groupoid version (§2.1) are missing.
  - §2.3 lacks *reconstruct g* for completed elements and the bundled *reconstructionEquiv*.
  - §2.4 has only the abelian-ray group theory.
- **Layer 3** is partial.
  - §3.1 is complete.
  - §3.2 has equivalence but lacks refinements and coordinate changes.
  - §3.3 has chamber trivializations, obstructions and stage assembly. It lacks `ζ = dA`, *centralStep*, *exists_outgoingCompletion* and the relative abelian completion.
  - §3.4 has *outgoingCompletion_unique*, but the relative version and the functoriality of *Scat* are missing.
- **Layer 4** is partial: the tropical vertex Lie algebra and its action on `R[Q]` (§4.1), and the §4.4 slab normal form.
- **Layer 6** is partial only through the focus-focus product formula.
- **Layers 5 and 7** are untouched.

## The frontier

- **Existence of outgoing completions (§3.3)**: the remaining steps are to prove `ζ_k = dA_k` for a chamber trivialization, then to construct *centralStep* by sweeping the obstruction, then to feed the stages into the existing assembly theorem. This needs the sweep identity on cochains.
- **Cochain identities (§1.4)**: `d∘d = 0`, Stokes for the intersection pairing, and descent of the sweep identity from presentations to cochains.
- **Reconstruction equivalence (§2.3)**: reconstruct a completed element as a completed diagram, and package the label formula and transport comparison as *reconstructionEquiv*. §2.4's *mapDiagram* and change of degree on consistent classes wait on this.
- **The tropical vertex group (§4.1)**: integrate the action on `R[Q]` through §0.6 to `R[[Q]]`, prove faithfulness and the ray-series formula, and build the maps along tropical pairings.
- **Joint-loop generation (§1.2)**: loops already reduce to words of small transverse triangles. What remains is to identify those words with conjugates of joint meridians, and the relative homotopy form.
