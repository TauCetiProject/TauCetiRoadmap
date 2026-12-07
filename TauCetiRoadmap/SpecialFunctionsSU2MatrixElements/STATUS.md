<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rotations and Euler angles on SO(3) (§1.2) and the Haar measure in Euler angles (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"wignerSmallD and matrixElement_euler (§2.3), the Jacobi, Legendre and Ferrers forms, symmetries, and the Vilenkin–Klimyk conversion","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"230cc0a9f692085d4eb811e04248483c5129ea1ef3bcbad9dab89dc577bdc234","roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SpecialFunctionsSU2MatrixElements

This file documents the status of the SpecialFunctionsSU2MatrixElements roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four pieces of the foundation are in place: the Euler coordinates on SU(2) (§1.1), the unitary model and the unitary dual (§1.4), and the matrix elements with their group law, unitarity and centre (§§2.1–2.2). The rotations and Haar measure of Layer 1 and the Euler-angle and special-function forms of Layer 2 are still open. Layers 3 to 6 have not begun.

### Named results

- **The unitary dual of SU(2)**: the unitary models of `Symᵈ(ℂ²)` are pairwise inequivalent, and every continuous unitary irreducible representation is carried onto one of them by a linear isometry ([`isIrrepSkeleton_irrepModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/UnitaryModel.html#TauCeti.SU2.isIrrepSkeleton_irrepModel)).
- **The explicit polynomial formula**: `D^j_{m'm}(g)` is a fixed polynomial in the four entries of `g`, the binomial expansion of the action on monomials ([`matrixElement_eq_entrySum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement.html#TauCeti.SU2.matrixElement_eq_entrySum)).
- **Euler angles cover SU(2)**: every element is `euler α β γ` with `0 ≤ α < 2π`, `0 ≤ β ≤ π`, `−2π ≤ γ < 2π`, where the `4π` range of `γ` separates `g` from `−g` ([`exists_euler_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Euler.html#TauCeti.SU2.exists_euler_eq)).
- **Euler angles are a bijection on the generic set**: on the open box the parametrization is a bijection onto the elements whose top row has two nonzero entries, which is the input needed for a change of variables in the Haar measure ([`bijOn_euler`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Euler.html#TauCeti.SU2.bijOn_euler)).
- **The representations of SO(3)**: for even `d` the unitary model factors through the double cover SU(2) → SO(3), because `−1` acts by `(−1)^d` ([`exists_unitaryModel_eq_comp_pauliRotation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement.html#TauCeti.SU2.exists_unitaryModel_eq_comp_pauliRotation)).

### Notable definitions and infrastructure

- **The unitary model** ([`unitaryModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/UnitaryModel.html#TauCeti.SU2.unitaryModel)) transports Tau Ceti's weight-basis model of `Symᵈ(ℂ²)` by the invariant norms `√(i!(d−i)!)`. This makes the standard basis orthonormal, so that matrix elements are genuine unitary matrix coefficients. Its unitarity is proved through the Bombieri–Weyl form.
- **The matrix element** ([`matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement.html#TauCeti.SU2.matrixElement)) is `⟪e_{m'}, T^j(g) e_m⟫` in Edmonds's convention. It already carries the group law, row and column orthonormality, and the diagonal action of the torus, which are the inputs for the Euler-angle formula and the identities of Layer 3.
- **The Euler element and its box** ([`euler`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Euler.html#TauCeti.SU2.euler), [`eulerBox`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Euler.html#TauCeti.SU2.eulerBox)) fix Edmonds's convention `g_α b_β g_γ`, together with the inverse formula and the one-parameter subgroup `eulerMiddle`.

### Roadmap coverage

Layer 1 is partial. §1.1 (Euler coordinates) and §1.4 (the unitary model, its irreducibility and the unitary dual) are done. §1.2 (rotations about the axes, Euler angles on SO(3)) and §1.3 (Haar measure in Euler angles) have not landed. Layer 2 is partial. §2.1 (matrix elements and the entry polynomial) and §2.2 (group law, unitarity, centre, SO(3) representations) are done. §§2.3–2.7 have not landed: Edmonds's `d^j` and the Euler-angle formula, the Jacobi and hypergeometric forms, the symmetries, the Legendre/Ferrers/Gegenbauer forms, and the Vilenkin–Klimyk conversion. Layers 3–6 (group-law identities, the Lie-algebra action, characters and Krawtchouk polynomials, the sphere and the Gel'fand pair) are untouched.

## The frontier

- **Matrix elements in Euler angles (§2.3).** The next step is to define Edmonds's finite sum `wignerSmallD` and prove `D^j_{m'm}(euler α β γ) = e^{im'α} d^j_{m'm}(β) e^{imγ}`. The ingredients are in place: the entry polynomial, the diagonal torus action and the Euler factors. Almost everything later needs this formula.
- **Rotations and SO(3) Euler angles (§1.2).** This needs `rotationZ`, `rotationY`, `pauliRotation_euler`, and the covering of SO(3) by Euler angles. The last should follow from `exists_euler_eq` and the surjectivity of the double cover.
- **Haar measure in Euler angles (§1.3).** What remains is `eulerMeasure` and the identification of the Haar probability measure as its image. The generic-set bijection is already proved, and this result is a prerequisite for Schur orthogonality in coordinates (§3.3).
- **Closed forms and symmetries (§§2.4–2.6).** These cover the Jacobi form, the symmetries and the special values at `0` and `π`, and Legendre polynomials as the zonal matrix elements. All of them wait on §2.3, and the Jacobi form also uses LaguerreJacobi's Jacobi polynomials.
- **Infinitesimal operators and the Casimir (§4.1).** Layer 4 uses only Layers 1 and 2, so the Lie-algebra matrices, their commutation relations and the Casimir eigenvalue `−j(j+1)` could start now, alongside §2.3.
