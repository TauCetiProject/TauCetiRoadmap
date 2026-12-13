<!--tauceti-status:v1 {"roadmap":"ProjectiveConfigurationTheorems","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Pappus' theorem with the commutativity criterion (isPappian_iff) and Fano's theorem on diagonal points","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9ddd70bad181dce49b56577ae7dfb0f54ff85607578799611777bfe345d34819","roadmap":"ProjectiveConfigurationTheorems","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: ProjectiveConfigurationTheorems

This file documents the status of the ProjectiveConfigurationTheorems roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Desargues' theorem over a division ring is proved, so Layer 1 has its first configuration theorem. The rest of Layer 1 (Pappus with its commutativity criterion, and Fano) is still open. So are the abstract planes and Hessenberg's theorem, the Pascal–Brianchon layer over a field, and Menelaus' theorem.

### Named results

- **Desargues' theorem** — in the projective space of a module over any division ring, two triangles in perspective from a point whose corresponding sides lie on distinct lines are in perspective from a line ([`Projectivization.desargues`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Desargues.html#Projectivization.desargues)). The roadmap's statement has no dimension hypothesis, and the docstring is consistent with that. The full signature is not shown here.

### Notable definitions and infrastructure

- **Lines and meets of projective points** — the line through two distinct points is two-dimensional, three points are collinear exactly when the third lies on the line through the first two, and two distinct lines meet in at most one point ([`Projectivization.isCollinear_triple_iff_submodule_le_sup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.isCollinear_triple_iff_submodule_le_sup), [`Projectivization.meet_unique`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.meet_unique)). This is "the first paragraph of the route of 1.1", which both Pappus (1.2) and Fano (1.3) list as their prerequisite.
- **Normalised representatives on a line** — a point on the line through `o` and `a`, distinct from both, has representatives `w` for `a` and `o.rep + w` for itself ([`Projectivization.exists_mk_eq_and_mk_rep_add_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.exists_mk_eq_and_mk_rep_add_eq)). This is the rescaling that makes the coordinate proofs of Desargues and Fano a short linear computation.

### Roadmap coverage

Layer 1 is partial: Desargues (1.1) is done, while Pappus' theorem with the criterion "commutative or rank at most two" (1.2) and Fano's theorem on diagonal points (1.3) are not established here. Layers 2 (abstract projective planes, Hessenberg's theorem, the Pappian plane over a field), 3 (Pascal, Braikenridge–Maclaurin and Brianchon over every field) and 4 (Menelaus) are untouched.

## The frontier

- **Fano's theorem** — the diagonal points of a complete quadrangle are collinear exactly when `2 = 0`. The README's route rescales representatives to `d = a + b + c` and then needs only a short linear computation, which the new collinearity lemmas largely supply.
- **Pappus and commutativity** — `IsPappian K V` exactly when `K` is commutative or `V` has rank at most two. This needs the explicit non-commutative counterexample and the commutative case analysis with Schultz's coordinate proof. It is the largest remaining item in Layer 1.
- **Menelaus' theorem** — independent of everything else: a barycentric determinant computation in an affine space over a field, using Mathlib only.
- **Pascal and Braikenridge–Maclaurin** — rests on one polynomial identity in eighteen variables, relating the determinant of the three meets to the 6 × 6 conic determinant, together with Mathlib's cross product. It is independent of Layer 1, and Brianchon (3.2) follows from it.
- **Hessenberg's theorem** — in an abstract projective plane, Pappus implies Desargues, following Bordg's Isabelle case analysis. It needs only the incidence steps of the Desargues route. The Pappian-plane instance over a field (2.3) waits on 1.2.
