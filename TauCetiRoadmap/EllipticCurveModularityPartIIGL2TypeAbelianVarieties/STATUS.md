<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityPartIIGL2TypeAbelianVarieties","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 stable-subvariety consequence; §1.2 power construction and primitivity; §1.3 Ribet's Theorem 2.1; §§1.4–1.6 endomorphism field, CM/real, A_f","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"d6e594c9d92db3147e4c9956f244f04a28e5cbfe626d84080e37401f401f0a50","roadmap":"EllipticCurveModularityPartIIGL2TypeAbelianVarieties","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: EllipticCurveModularityPartIIGL2TypeAbelianVarieties

This file documents the status of the EllipticCurveModularityPartIIGL2TypeAbelianVarieties roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. Its rational-action preamble is done, covering equivariance and the simplicity predicate. The divisibility half of §1.1 is also done. The power construction, Ribet's centralizer theorem and the endomorphism-field results (§§1.2–1.6) have not landed. I searched the tree index for the central objects of Layers 2–6 and found none of them. Those objects are GL₂-type structures, the λ-adic decomposition, modular Jacobian quotients and ℚ-curves.

### Named results

- **Divisibility by an acting division algebra (§1.1)** — Let a division algebra D over K map unitally into the endomorphisms of A with coefficients in K. Then dim_K D divides dim T₀A = dim A. Over ℚ this is the roadmap's statement for End⁰_ℚ(A), noncommutative D included ([`finrank_dvd_finrank_tangentSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/TangentSpace.html#TauCeti.AlgebraicGeometry.AbelianVariety.finrank_dvd_finrank_tangentSpace)).
- **The denominator-clearing characterization of equivariance** — Take an integral homomorphism and two rational E-actions. The homomorphism is equivariant exactly when, for each x in E, some nonzero integer n makes n·ι_A(x) and n·ι_B(x) integral endomorphisms that commute with it. This is the roadmap's native definition ([`isEquivariant_ofHom_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.isEquivariant_ofHom_iff)).
- **Independence of the chosen denominator** — Every admissible denominator gives integral composites with the same rational image, and these agree up to torsion ([`Intertwines.ofHom_comp_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.Intertwines.ofHom_comp_eq)).
- **A simple abelian variety has a division algebra of endomorphisms** — The rational endomorphism algebra of a simple abelian variety is a division ring, and in characteristic zero it is nontrivial ([`IsSimple.divisionRingEnd0`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Simple.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsSimple.divisionRingEnd0)).

### Notable definitions and infrastructure

- **The derivative action on the tangent space** — Endomorphisms with coefficients in K act K-linearly on T₀A through their differentials. This is step 1 of the §1.1 proof ([`End.tangentSpaceAlgHom`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/TangentSpace.html#TauCeti.AlgebraicGeometry.AbelianVariety.End.tangentSpaceAlgHom)).
- **Equivariant homomorphisms with coefficients** — This is the vocabulary for E-equivariant ℚ-isogenies. It is closed under composition, sums, scalars and inverses, and it can be checked on generators of E ([`IsEquivariant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Equivariant.html#TauCeti.AlgebraicGeometry.AbelianVariety.CoefficientHom.IsEquivariant)).
- **Simplicity over the ground field** — A variety is simple when it has nonzero dimension and its only closed abelian subvarieties are zero and itself. This is the substance of the suggested `IsSimpleOverQ`, and it meets the roadmap's checks. Dimension-one varieties are simple, and products of two positive-dimensional varieties are [not simple](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Simple.html#TauCeti.AlgebraicGeometry.AbelianVariety.not_isSimple_prod). The zero variety is not simple either ([`IsSimple`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Simple.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsSimple)).

### Roadmap coverage

**Layer 1 is partial.**

- **Done:** the native rational-action preamble, meaning the equivariance API and the simplicity predicate, and the divisibility theorem of §1.1.
- **Open in §1.1:** the stable-subvariety consequence.
- **§1.2:** only its input is present, the identification of the rational endomorphisms of a power Bⁿ with n×n matrices over End⁰(B) ([`end0PiAlgEquivMatrix`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/End/Matrix.html#TauCeti.AlgebraicGeometry.AbelianVariety.end0PiAlgEquivMatrix)). The power construction and primitivity are absent.
- **§§1.3–1.6:** no realisation found. These are Ribet's Theorem 2.1, the endomorphism field E_A, the totally-real-or-CM alternative, and the simplicity of A_f.

**Layers 2–6 are untouched.** These are the λ-adic system, modularity, conductors and L-functions, ℚ-curve cocycles, and modularity of ℚ-curves. A search of the index found no GL₂-type structure, λ-adic component, modular Jacobian quotient or ℚ-curve.

## The frontier

- **§1.1, stable subvarieties** — Show that a nonzero E-stable abelian subvariety B of a GL₂(E)-type A equals A. E acts on Lie(B), so the new divisibility theorem gives [E:ℚ] | dim B ≤ dim A. The fact that a [proper closed abelian subvariety has strictly smaller dimension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Simple.html#TauCeti.AlgebraicGeometry.AbelianVariety.dim_lt_of_isClosedImmersion_of_not_isIso) then closes the argument. What remains is turning the stability data into an action on Lie(B).
- **§1.2, the power construction and primitivity** — Three pieces remain: the regular E-action on Bⁿ, the equivariant change-of-basis isogeny, and the primitivity predicate. The matrix description of End⁰(Bⁿ) is the starting point.
- **§1.3, Ribet's centralizer and simple-power decomposition** (`ribetTheorem21`) — This now has §1.1 available. It still needs §1.2, the semisimple decomposition, Poincaré reducibility from AbelianSchemesAndArithmeticModuli A6, and the maximal-subfield case of Skolem–Noether.
- **§§1.4–1.5, the endomorphism field and totally real or CM** (`totallyRealOrCm`) — This follows §1.3. It also needs the Rosati and positive-involution inputs from AbelianSchemesAndArithmeticModuli and PELModuli.
- **The GL₂-type structure itself** — Every target from Layer 2 on is stated for the GL₂-type bundle imported from SmallRamificationAndAbelianVarietyBaseCases §5.1. That bundle was not found in the index.
