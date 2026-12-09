<!--tauceti-status:v1 {"roadmap":"ScatteringDiagrams","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Dynkin's form, completed coproduct and group-likes, completed exp/log, changeDegreeEquiv (§§0.4-0.5)","state":"partial"},{"id":"Layer 1","remaining":"jointLoopGeneration and chamber adjacency, semilinear pullback and stratifications, d∘d=0, Stokes and the sweep identity, polyhedral bases","state":"partial"},{"id":"Layer 2","remaining":"FiniteWallDiagram and equivalence, completed KS diagrams, reconstruct and reconstructionEquiv, §2.4 change of coefficients","state":"partial"},{"id":"Layer 3","remaining":"equivalence, refinement and coordinate changes of directed diagrams (§3.2); local scattering and completion (§§3.3-3.4)","state":"partial"},{"id":"Layer 4","remaining":"function-wall actions and the tropical vertex, principal and quantum realizations; only the §4.4 slab normal form is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"covariance and descent (6.1-6.2) and focus-focus theta sections via broken lines; only the model product formula is in","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"76096618976ce13c974911afa72edd9343a64a8f8b1997c7879b32e6b1da27b0","roadmap":"ScatteringDiagrams","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ScatteringDiagrams

This file documents the status of the ScatteringDiagrams roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic base is mostly in place: PBW symmetrization, the BCH group and its completion, and now the action of the completed group on filtered completions. Polyhedral complexes are done too. Wall groups, directed diagrams and KS complexes now exist with path products and loop criteria for consistency, but reconstruction, equivalence of diagrams, consistent completion, broken lines and positivity have not started. The focus-focus product formula and the slab normal form stand as isolated instances outside the layered build.

### Named results

- **The PBW symmetrization theorem** — over a commutative ℚ-algebra, symmetrization from the symmetric algebra of any Lie algebra to its enveloping algebra is a filtered coalgebra isomorphism. It needs no freeness or flatness assumption ([`exists_pbwSymmetrizationEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Symmetrization/Equiv.html#TauCeti.UniversalEnvelopingAlgebra.exists_pbwSymmetrizationEquiv)).
- **The algebraic BCH group** — a unique element of the free nilpotent Lie algebra on `X`, `Y` has exponential `exp X · exp Y` ([`eq_bchElement_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Free/BCH.html#TauCeti.FreeLieAlgebra.eq_bchElement_iff)). Its evaluation is an [associative product](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BCHGroup.html#TauCeti.bch_assoc), which makes every nilpotent rational Lie algebra a group.
- **Exponentiating derivation actions** — a filtration-raising Lie action by derivations integrates to an action of the completed BCH group on the completed algebra by algebra automorphisms. The action is unique given its finite orders, and faithful when the filtration detects the Lie action ([`completedBCHAction`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Filtered/BCH.html#TauCeti.AlgFiltration.completedBCHAction)). This is §0.6's *expDerivationAction_exists*.
- **The focus-focus theta multiplication formula** — in `K[t, w^{±1}, x, y]/(t^{k+1}, xy − t(1+w))`, `ϑ_{n,b}ϑ_{m,c} = t^r Σ_j binom(r,j) ϑ_{n+m,b+c+j}` ([`modelTheta_mul`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/FocusFocus.html#TauCeti.FocusFocus.modelTheta_mul)). The formula is about explicit model elements. Theta functions built from broken lines do not exist yet.
- **The Minkowski–Weyl theorem** — a pointed cone over an ordered field is finitely generated exactly when it is cut out by finitely many halfspaces ([`PointedCone.fg_iff_dualFG`](https://taucetiproject.org/docs/TauCeti/Geometry/Convex/Cone/MinkowskiWeyl.html#PointedCone.fg_iff_dualFG)).

### Notable definitions and infrastructure

- **The completed BCH group** ([`completedBCHGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/CompletedBCHGroup.html#TauCeti.PositiveDegrees.completedBCHGroup)) is the group of wall labels. It now has a [sign factorization](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Graded/Sign/Completion.html#TauCeti.PositiveDegrees.completedSignFactorizationEquiv) into positive, zero and negative parts, the first step of Kontsevich–Soibelman reconstruction.
- **Wall groups** ([`wallGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/WallSpace/Group.html#TauCeti.DirectedWallSpaces.wallGroup)) are abelian subgroups of the completed group cut out by ray wall sums at every order. Wall groups with proportional normals commute. They are the label groups of [directed walls](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedWall/Basic.html#TauCeti.DirectedWall).
- **Diagrams with transport**: [directed diagrams](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/DirectedDiagram/Basic.html#TauCeti.DirectedDiagram) and [KS complexes](https://taucetiproject.org/docs/TauCeti/Geometry/ScatteringDiagram/KS/Basic.html#TauCeti.KSComplex) both have order-`k` path products that respect concatenation, reversal and truncation. Each is consistent exactly when every admissible loop has trivial product.

### Roadmap coverage

- **Layer 0** is partial.
  - §§0.1–0.3 and §§0.6–0.8 look complete.
  - §0.4 lacks Dynkin's form, the completed coproduct, group-like elements and the completed exponential.
  - §0.5 lacks the group-like identification and *changeDegreeEquiv*.
- **Layer 1** is partial.
  - §1.1 is done.
  - §1.2 has the perturbation lemmas and small isolating loops around joints. It lacks *jointLoopGeneration* and chamber adjacency.
  - §1.3 lacks pullback and compatible stratifications.
  - §1.4 has a coboundary on presentations and the sweep on transverse cochains. It lacks `d∘d = 0`, Stokes and the identity `dS_n + S_n d = −1`.
  - §1.5 has no polyhedral bases or coefficient diagrams.
- **Layer 2** is partial.
  - §2.2 has KS complexes with path products and consistency, but no completed diagrams or equivalence.
  - §2.3 has sign factorization and the cutoff arrangement complex, but not *reconstruct* or *reconstructionEquiv*.
  - *FiniteWallDiagram* (§2.1) and all of §2.4 are missing.
- **Layer 3** is partial.
  - §3.1 now looks complete with wall groups.
  - §3.2 has directed walls and diagrams with consistency, but lacks equivalence, refinement and coordinate changes.
  - §§3.3–3.4 are untouched.
- **Layers 4 and 6** remain partial only through the slab normal form and the focus-focus product formula.
- **Layers 5 and 7** are untouched.

## The frontier

- **Joint-loop generation (§1.2)**: the perturbation lemmas and the small isolating loops are both in place. What remains is the generic-homotopy argument showing that loop crossing words lie in the normal closure of the joint words, and then chamber adjacency.
- **Kontsevich–Soibelman reconstruction (§§2.2–2.3)**: completed diagrams and their equivalence, then *reconstruct g* on the arrangement complex and *reconstructionEquiv*. The sign factorization and the arrangement complex are now available.
- **Directed equivalence, then completion (§§3.2–3.3)**: order-`k` equivalence and refinements of directed diagrams, which unlock local scattering and the existence of consistent completions of incoming walls.
- **Cochain identities (§1.4)**: `d∘d = 0`, the Stokes formula for the intersection pairing, and the sweep identity `dS_nC + S_n dC = −C`.
- **Completed coproduct and change of degree (§§0.4–0.5)**: the completed coproduct, the completed exponential and logarithm, the group-like identification, and *changeDegreeEquiv*.
