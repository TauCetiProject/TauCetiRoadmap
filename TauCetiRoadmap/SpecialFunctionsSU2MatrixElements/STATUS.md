<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rotations and Euler angles on SO(3) (§1.2) and the Haar measure in Euler angles (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"the hypergeometric form (§2.4), the Gegenbauer form (§2.6) and the Vilenkin–Klimyk conversion (§2.7)","state":"partial"},{"id":"Layer 3","remaining":"the product formula and functional equation (§3.2), orthogonality of d^j on [0, π] (§3.3), character expansion of class functions (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Krawtchouk polynomials and their orthogonality from unitarity (§5.2)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"230cc0a9f692085d4eb811e04248483c5129ea1ef3bcbad9dab89dc577bdc234","roadmap":"SpecialFunctionsSU2MatrixElements","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: SpecialFunctionsSU2MatrixElements

This file documents the status of the SpecialFunctionsSU2MatrixElements roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The unitary dual, the matrix elements in Euler angles, the Jacobi, Legendre and Ferrers forms with Edmonds's symmetries, the addition theorems, Schur orthogonality, Plancherel and the characters are all proved. Layers 1, 2, 3 and 5 are each partial, and the gaps are the Haar measure in Euler angles, a few alternative closed forms, the product formula and the Krawtchouk polynomials. The Lie-algebra action (Layer 4) and the sphere (Layer 6) have not begun.

### Named results

- **The unitary dual of SU(2)** — the unitary models of `Symᵈ(ℂ²)` are pairwise inequivalent, and every continuous unitary irreducible representation is carried onto one of them by a linear isometry ([`isIrrepSkeleton_irrepModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/UnitaryModel.html#TauCeti.SU2.isIrrepSkeleton_irrepModel)).
- **Matrix elements in Euler angles** — `D^j_{m'm}(euler α β γ) = e^{im'α} d^j_{m'm}(β) e^{imγ}` for all real angles, Edmonds (4.1.12) ([`matrixElement_euler`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Basic.html#TauCeti.SU2.matrixElement_euler)).
- **Legendre polynomials are the zonal matrix elements** — `d^l_{00}(β) = P_l(cos β)` for integral spin and every real `β`. A special case of the Jacobi form ([`wignerSmallD_two_mul_self`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Jacobi.html#TauCeti.SU2.wignerSmallD_two_mul_self)).
- **The addition theorem for Legendre polynomials** — `P_l(cos β₁ cos β₂ − sin β₁ sin β₂ cos α) = Σ_m (−1)^m cos(mα) d^l_{m0}(β₁) d^l_{m0}(β₂)` for all real angles, read off the group law ([`legendre_addition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Addition.html#TauCeti.SU2.legendre_addition)).
- **The Plancherel formula on SU(2)** — for `f ∈ L²(SU(2))`, `∫ |f|² = Σ_{j,m',m} (2j + 1) |∫ f conj D^j_{m'm}|²` against the normalized Haar measure. It rests on [Schur orthogonality of the matrix elements](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Orthogonality.html#TauCeti.SU2.integral_matrixElement_mul_conj) ([`hasSum_plancherel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Orthogonality.html#TauCeti.SU2.hasSum_plancherel)).

### Notable definitions and infrastructure

- **The unitary model** ([`unitaryModel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/UnitaryModel.html#TauCeti.SU2.unitaryModel)) rescales Tau Ceti's weight-basis model of `Symᵈ(ℂ²)` by the invariant norms `√(i!(d−i)!)`, making the standard basis orthonormal, so Schur orthogonality and Peter–Weyl apply directly to the matrix elements.
- **The matrix element** ([`matrixElement`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/MatrixElement/Basic.html#TauCeti.SU2.matrixElement)) is `D^j_{m'm}` in Edmonds's convention. Its group law and unitarity drive every identity in Layer 3.
- **Wigner's small `d`-function** ([`wignerSmallD`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/WignerSmallD/Basic.html#TauCeti.SU2.wignerSmallD)) is Edmonds's finite sum (4.1.15) in the indices `i = j + m'`, `k = j + m`. It is the bridge from the group to the Jacobi, Legendre and Ferrers polynomials.

### Roadmap coverage

**Layer 1** is partial: Euler coordinates on SU(2) (§1.1) and the unitary model with the unitary dual (§1.4) are done, while rotations and Euler angles on SO(3) (§1.2) and the Haar measure in Euler angles (§1.3) have not landed. **Layer 2** is partial: the matrix elements, group law, unitarity, centre and SO(3) representations (§§2.1–2.2), `d^j` with the Euler-angle formula (§2.3), the Jacobi form (§2.4), all of Edmonds's symmetries and the values at `0` and `π` (§2.5), and the Legendre and Ferrers forms (§2.6) are done. The hypergeometric form, the Gegenbauer form and the Vilenkin–Klimyk conversion (§2.7) are missing. **Layer 3** is partial: the addition theorems (§3.1), Schur orthogonality (§3.3) and Plancherel (§3.4) are done. The product formula and functional equation (§3.2), the orthogonality of `d^j` on `[0, π]` with Jacobi orthogonality (§3.3), and the character expansion of class functions (§3.4) are missing. **Layer 5** is partial: the characters (§5.1) are done, including the Chebyshev and Euler-angle forms; the Krawtchouk polynomials (§5.2) are untouched. **Layers 4 and 6** (the Lie-algebra action, the sphere and the Gel'fand pair) are untouched.

## The frontier

- **Haar measure in Euler angles (§1.3).** What remains is `eulerMeasure`, `(16π²)⁻¹ sin β dα dβ dγ` on the box, and its identification with the Haar probability measure. The generic-set bijection is proved. This now blocks the orthogonality of `d^j` against `sin β` on `[0, π]` and the Jacobi-orthogonality check.
- **The product formula (§3.2).** `P_l(cos θ₁) P_l(cos θ₂) = π⁻¹ ∫_0^π P_l(cos θ₁ cos θ₂ − sin θ₁ sin θ₂ cos φ) dφ` should follow from the Legendre addition theorem by integrating over `α`, since only `m = 0` survives.
- **Krawtchouk polynomials (§5.2).** This needs a definition of `K_s(x; p, N)`, the identification of `d^j` as a Krawtchouk polynomial in the column index, and orthogonality for `0 < p < 1` from column unitarity at `eulerMiddle β`. The inputs are in place.
- **The remaining closed forms (§§2.4, 2.6, 2.7).** The hypergeometric form follows from the Jacobi form and DLMF 18.5.7, and the Gegenbauer form from LaguerreJacobi. The Vilenkin–Klimyk conversion needs `eulerX` and the phase computation `i^{m−m'}`.
- **Infinitesimal operators and the Casimir (§4.1).** Layer 4 depends only on Layers 1 and 2 and could begin now: the Lie-algebra matrices, their commutation relations and the Casimir eigenvalue `−j(j+1)`.
