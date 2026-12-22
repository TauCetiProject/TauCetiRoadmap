<!--tauceti-status:v1 {"roadmap":"ProjectiveConfigurationTheorems","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"abstract Pappian/Desarguesian plane predicates, Hessenberg's theorem, and the Pappian-plane instance over a field","state":"untouched"},{"id":"Layer 3","remaining":"Brianchon's theorem (3.2) for tangent lines to six points of a conic, including characteristic 2","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"9ddd70bad181dce49b56577ae7dfb0f54ff85607578799611777bfe345d34819","roadmap":"ProjectiveConfigurationTheorems","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: ProjectiveConfigurationTheorems

This file documents the status of the ProjectiveConfigurationTheorems roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the four layers are now done or nearly done. The configuration theorems over a division ring (Desargues, Pappus with its commutativity criterion, and Fano) are proved, as are Pascal with Braikenridge–Maclaurin over every field and Menelaus' theorem. Brianchon's theorem is still missing, and the layer on abstract projective planes and Hessenberg's theorem has not begun.

### Named results

- **Pascal's theorem and the Braikenridge–Maclaurin theorem** — over any field, a hexagon in the projective plane whose consecutive vertices differ and whose opposite sides lie on distinct lines has its six vertices on a conic exactly when the three meets of opposite sides are collinear. Degenerate conics and characteristic 2 are included ([`Projectivization.exists_quadraticForm_iff_isCollinear`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Pascal.html#Projectivization.exists_quadraticForm_iff_isCollinear)).
- **Pappus' theorem and commutativity** — Pappus' theorem holds in the projective space of `V` over a division ring exactly when the ring is commutative or `V` has rank at most two. An explicit configuration over the rational quaternions shows it failing ([`Projectivization.isPappian_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Pappus.html#Projectivization.isPappian_iff), [`not_isPappian_quaternion`](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Projectivization/Pappus.html#TauCeti.Examples.ProjectivizationPappus.not_isPappian_quaternion)).
- **Desargues' theorem** — over any division ring and in any dimension, two triangles in perspective from a point whose corresponding sides lie on distinct lines are in perspective from a line ([`Projectivization.desargues`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Desargues.html#Projectivization.desargues)).
- **Fano's theorem** — the diagonal points of a complete quadrangle are collinear exactly when `2 = 0` in the division ring ([`Projectivization.isCollinear_diagonal_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Fano.html#Projectivization.isCollinear_diagonal_iff)).
- **Menelaus' theorem** — in an affine space over a field, the points dividing the sides of a triangle with parameters `rᵢ` are collinear exactly when `∏ rᵢ = −∏ (1 − rᵢ)`. This is the companion of Mathlib's Ceva theorem ([`Affine.Triangle.collinear_range_lineMap_iff_prod_eq_neg_prod_one_sub`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/AffineSpace/Triangle/Menelaus.html#Affine.Triangle.collinear_range_lineMap_iff_prod_eq_neg_prod_one_sub)).

### Notable definitions and infrastructure

- **The conic determinant** — row `i` of the conic matrix lists the six quadratic monomials at the `i`-th point. Six points lie on a nonzero conic exactly when its determinant vanishes, and that determinant equals the determinant of the three Pascal meets ([`TauCeti.conicMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Conic.html#TauCeti.conicMatrix), [`TauCeti.det_cross_cross_eq_det_conicMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Pascal.html#TauCeti.det_cross_cross_eq_det_conicMatrix)). This identity does the real work in Pascal's theorem, and Brianchon's route reuses it through the dual conic.
- **Ternary quadratic forms by coefficients** — every quadratic form on three-space is the form given by its six coefficients, uniquely ([`QuadraticMap.ternary`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/FinThree.html#QuadraticMap.ternary), [`QuadraticMap.ternary_injective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/FinThree.html#QuadraticMap.ternary_injective)). With this, "lies on a conic" becomes a kernel-vector condition.
- **Lines and meets of projective points** — the line through two distinct points is two-dimensional, distinct lines meet in at most one point, and three points of the plane are collinear exactly when their determinant vanishes ([`Projectivization.meet_unique`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.meet_unique), [`Projectivization.isCollinear_mk_iff_det_eq_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collinear.html#Projectivization.isCollinear_mk_iff_det_eq_zero)). Every coordinate proof in Layers 1 and 3 rests on these facts.

### Roadmap coverage

Layers 1 (Desargues, Pappus with the commutativity criterion, Fano) and 4 (Menelaus) are done. Layer 3 is partial: 3.1, Pascal and Braikenridge–Maclaurin, is done; 3.2, Brianchon's theorem on the concurrent diagonals of a circumscribed hexagon, is not found in the tree. Layer 2 is untouched: the tree has no abstract Pappian or Desarguesian plane predicates, no Hessenberg theorem and no Pappian-plane instance over a field.

## The frontier

- **Brianchon's theorem** — the diagonals of the hexagon cut out by the tangent lines at six points of a conic, no three collinear, are concurrent, characteristic 2 included. The README's route treats `2 = 0` through a kernel vector of the polar matrix and `2 ≠ 0` by applying the proved Pascal theorem to the dual conic. It first needs the facts that no line lies in the conic and that tangency equals vanishing of the polar form.
- **Abstract Pappian and Desarguesian planes** — the incidence-structure collinearity and the two plane properties of 2.1, stated for Mathlib's `Configuration.ProjectivePlane`. These are definitions only, and the rest of Layer 2 depends on them.
- **The plane over a field is Pappian** — show that collinearity on lines with normal vectors agrees with `Projectivization.IsCollinear`, then apply the proved Pappus theorem over a field ([`Projectivization.isPappian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Pappus.html#Projectivization.isPappian)). Its prerequisite, 1.2, is now in place.
- **Hessenberg's theorem** — in every projective plane, Pappus implies Desargues, following Bordg's Isabelle case analysis, including the inscribed-triangle case. This is the largest remaining item.
