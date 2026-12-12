<!--tauceti-status:v1 {"roadmap":"PCurvature","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the operator identity [D, mulLeft a] = mulLeft (D a) in Module.End R A of 0.4; its connection analogue has landed","state":"partial"},{"id":"Layer 1","remaining":"the p-curvature tensor (end of 1.2), functoriality (1.3), the matrix formula of 1.4, nilpotence (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the Frobenius image (2.0), Cartier descent (2.1), its consequences (2.2), rank one over k(x) (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"075b51825d89236c1e67c15a4029d1cb6910615330e622450957192723c5e25a","roadmap":"PCurvature","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: PCurvature

This file documents the status of the PCurvature roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete apart from one small operator identity. Jacobson's theory of restricted Lie algebras and the `p`-th power of a derivation is in place. In Layer 1, the `p`-curvature of a connection and Katz's structure theorem are now proved. Functoriality, the matrix formula and nilpotence are not. Layer 2 has only the one-variable horizontal-unit criterion, and Layers 3 and 4 have not begun.

### Named results

- **Jacobson's formula** — in a ring of characteristic `p`, `(a + b)^p = a^p + b^p + Λ_p(a, b)` with `Λ_p` a universal Lie polynomial. Applied to derivations, it makes the derivations of a characteristic-`p` algebra a restricted Lie algebra ([`add_pow_eq_jacobson`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Restricted/Jacobson.html#TauCeti.LieAlgebra.add_pow_eq_jacobson), [`instRestrictedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.instRestrictedLieAlgebra)).
- **Katz's `p`-linearity** — for every connection, `ψ(aD) = a^p ψ(D)`. It is deduced from Hochschild's formula and Deligne's identity for Leibniz operators ([`pCurvature_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature_smul), [`smul_pow_char_of_leibniz`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.smul_pow_char_of_leibniz)).
- **Katz's additivity** — for a flat connection, `ψ(D + E) = ψ(D) + ψ(E)`, because the covariant derivative carries Jacobson's polynomial of two derivations to that of their covariant derivatives ([`IsFlat.pCurvature_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.pCurvature_add)).
- **The `p`-curvature is commuting and horizontal** — for a flat connection, the values of `ψ` commute with each other and with every covariant derivative (Katz (5.2.2)–(5.2.3)) ([`IsFlat.commute_pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.commute_pCurvature), [`IsFlat.commute_evalDerivation_pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.commute_evalDerivation_pCurvature)).
- **Horizontal units in one variable** — over a local ring of characteristic `p` with `D^p = 0` and `D x = 1`, `D + a` has a horizontal unit exactly when `a^p + D^{p−1}(a) = 0`. This is the Layer 2.3 criterion, proved as an operator identity on `A` ([`exists_unit_horizontal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.exists_unit_horizontal_iff)).

### Notable definitions and infrastructure

- **The `p`-curvature of a connection** — `ψ(D) = (∇_D)^p − ∇_{D^p}`, defined on Tau Ceti's Kähler-valued module connections. It is an `A`-linear endomorphism that kills horizontal sections, and every Layer 1 statement is phrased through it ([`pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature)).
- **Flat connections** — a connection is flat when its covariant derivative preserves brackets, which makes it a Lie morphism from derivations to endomorphisms. This hypothesis governs additivity and all later descent statements ([`IsFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Flat.html#TauCeti.ModuleConnection.IsFlat), [`IsFlat.evalDerivationLieHom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Flat.html#TauCeti.ModuleConnection.IsFlat.evalDerivationLieHom)).
- **The `p`-th power of a derivation** — `D^[p]` packaged as a derivation, compatible with base change, localization and coordinates (`pPow p ∂_i = 0`). With it, the `p`-curvature in coordinates reduces to the `(∇_{∂_i})^p` ([`pPow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow), [`IsFlat.pCurvature_eq_sum_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.pCurvature_eq_sum_smul)).

### Roadmap coverage

- **Layer 0 is partial, one statement short of done.** Sections 0.1–0.3 are done, and so is the conjugation identity of 0.4. The connection analogue `[∇_D, a] = D(a)` of 0.4's commutator identity has landed. The bare operator identity `[D, mulLeft a] = mulLeft (D a)` in `Module.End R A` does not appear among the landed declarations.
- **Layer 1 is partial.**
  - 1.1 is done.
  - 1.2 is done except for packaging `ψ` as the `p`-curvature tensor.
  - 1.4 has only its rank-one operator identities on `A`: the rank-one formula and zero `p`-curvature for `d − du/u`.
  - Functoriality (1.3), the matrix formula of 1.4 and nilpotence (1.5) are untouched.
- **Layer 2 is partial.** Only 2.3 is done.
- **Layers 3 and 4 are untouched.**

## The frontier

- **Functoriality (1.3).** This is now unblocked, since 1.1 and 1.2 are in place. It needs horizontal maps, direct sums, tensor products, duals, base change, localization and étale pull-back, and the étale faithfully flat equivalence uses additivity. Nilpotence (1.5) follows it.
- **The matrix formula (1.4).** For `M = A^n` with `∇_D = D + Γ(D)`, prove `ψ(D) = Γ_p(D) − Γ(D^p)`. The rank-one formula also needs restating for the connection carrier rather than as an operator identity on `A`.
- **Rank one over `κ(x)` (2.4).** Building on 2.3, prove that zero `p`-curvature is equivalent to `a` having simple poles, vanishing at `∞` and having residues in `𝔽_p`. The descent from `κ̄(x)` uses the base change of 1.3.
- **The Frobenius image, the `p`-curvature tensor and Cartier descent (2.0, 2.1).** These need the relative Frobenius and étale coordinates of SchemeAndStackFoundations, and the degree-`0` Cartier isomorphism of DerivedDeRhamCohomology. The Frobenius twist of 2.0 is also what the tensor form of 1.2 waits on.
- **Kronecker's theorem and partial fractions (4.1, 4.2).** These are independent of Layers 0–3, and 4.1 rests on Tau Ceti's infinitude of primes with a given Frobenius class. Nothing has landed yet.
