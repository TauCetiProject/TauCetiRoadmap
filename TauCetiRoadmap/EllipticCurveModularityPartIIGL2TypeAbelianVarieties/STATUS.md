<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityPartIIGL2TypeAbelianVarieties","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the simplicity predicate and §§1.1–1.6: divisibility by an acting division algebra, power construction, Ribet's Theorem 2.1, endomorphism field","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"67617e991f199fb534ce692187d9561543eef03473b42c1f8ba9daef7c5b5a2a","roadmap":"EllipticCurveModularityPartIIGL2TypeAbelianVarieties","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: EllipticCurveModularityPartIIGL2TypeAbelianVarieties

This file documents the status of the EllipticCurveModularityPartIIGL2TypeAbelianVarieties roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The equivariance API from the "native rational-action notation" preamble to Layer 1 is in place. That API covers actions of a ℚ-algebra on abelian varieties by rational endomorphisms. This first report sees only the latest window, and that window contains none of Layer 1's numbered theorems. The material here does not establish any progress on Layers 2–6, from the λ-adic system to modularity of ℚ-curves.

### Named results

- **The denominator-clearing characterization of equivariance** — An integral homomorphism is equivariant for two rational E-actions exactly when, for each x in E, some nonzero integer n makes n·ι_A(x) and n·ι_B(x) integral endomorphisms that commute with it. This matches the roadmap's native definition with equivariance on rationalized Hom ([`isEquivariant_ofHom_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.isEquivariant_ofHom_iff)).
- **Independence of the chosen denominator** — Once a homomorphism rationally intertwines two endomorphisms, every admissible denominator gives integral composites with the same rational image. Those composites agree after some nonzero integer power, that is, up to torsion ([`Intertwines.ofHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.Intertwines.ofHom_comp_eq)).
- **Rational equality is equality up to torsion** — Two integral homomorphisms have the same image in the rationalized Hom group exactly when they differ by torsion ([`ofHom_eq_ofHom_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Coefficient.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.ofHom_eq_ofHom_iff)).

### Notable definitions and infrastructure

- **Equivariant homomorphisms with coefficients** — A homomorphism with rational coefficients is equivariant for actions of an algebra E on two abelian varieties when it intertwines the two images of every element. It is closed under composition, sums, scalars and inverses, and can be checked on generators of E. This gives the vocabulary for the "E-equivariant ℚ-isogenies" that define the power construction, primitivity and Ribet's decomposition ([`IsEquivariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.IsEquivariant)).
- **Intertwining of single endomorphisms** — This is the one-element version, f ∘ α = β ∘ f in rational Hom, from which equivariance is built ([`Intertwines`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.Intertwines)).

### Roadmap coverage

**Layer 1 is partial.** The equivariance part of its notation preamble is done. That part asks for the identification with intertwining on rational Hom, denominator independence, and compatibility with identity, composition and inverses. The ℚ-simplicity predicate and the numbered targets §§1.1–1.6 are not established here. Those targets are:

- the divisibility of the dimension by the degree of an acting division algebra;
- the power construction E ⊗_F B and primitivity;
- Ribet's centralizer theorem;
- the endomorphism field and its totally-real-or-CM alternative;
- the simplicity of A_f.

**Layers 2–6 are unassessed.** Nothing for them landed in this window, and no earlier report exists to say whether they are untouched.

## The frontier

- **§1.1, the division-algebra divisibility theorem** — Construct the derivative action of rational endomorphisms on the tangent space. Then the tower law gives that the ℚ-dimension of an acting division algebra divides dim A. The companion statement is that a positive-dimensional E-stable subvariety is all of A. The equivariance API now provides the stability language this statement needs.
- **The ℚ-simplicity predicate** — `IsSimpleOverQ` in `Suggested.lean` spells it on the existing carriers, using the supplier's isogeny-invariance and division-algebra results. Nothing in this window provides it.
- **§1.2, the power construction and primitivity** — Two things remain. One is the regular E-action on the native power of B, built from an F-basis of E. The other is the proof that changing the basis gives an E-equivariant isogeny. The equivariance notion in place is exactly the one that primitivity quantifies over.
- **§1.3, Ribet's centralizer and simple-power decomposition** (`ribetTheorem21`) — This needs §§1.1–1.2, the semisimple-algebra decomposition, and the maximal-subfield case of Skolem–Noether. It is the structural theorem that the rest of Layer 1 and Layer 2 rest on.
- **§1.5, totally real or CM** (`totallyRealOrCm`) — This depends on §1.4 and on Rosati and positive-involution inputs from AbelianSchemesAndArithmeticModuli and PELModuli.
