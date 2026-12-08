<!--tauceti-status:v1 {"roadmap":"PCurvature","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the operator commutator identity [D, mulLeft a] = mulLeft (D a) of 0.4","state":"partial"},{"id":"Layer 1","remaining":"the p-curvature of a connection (1.1), Katz's structure theorem (1.2), functoriality (1.3), the matrix formula of 1.4, nilpotence (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the Frobenius image (2.0), Cartier descent (2.1), its consequences (2.2), rank one over k(x) (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"075b51825d89236c1e67c15a4029d1cb6910615330e622450957192723c5e25a","roadmap":"PCurvature","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PCurvature

This file documents the status of the PCurvature roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, Jacobson's theory of restricted Lie algebras and the `p`-th power of a derivation, is complete apart from one small operator identity. The first rank-one `p`-curvature results also hold, along with the one-variable horizontal-unit criterion of Cartier descent. The general `p`-curvature of a connection, Katz's structure theorem, Cartier descent itself, and Layers 3 and 4 have not begun.

### Named results

- **Jacobson's formula** — in a ring of characteristic `p`, `(a + b)^p = a^p + b^p + Λ_p(a, b)` with `Λ_p` a universal Lie polynomial; it is natural in Lie morphisms and vanishes on commuting elements ([`add_pow_eq_jacobson`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Restricted/Jacobson.html#TauCeti.LieAlgebra.add_pow_eq_jacobson)).
- **Jacobson's formula for derivations** — `(D + E)^p = D^p + E^p + Λ_p(D, E)`, which makes the derivations of a characteristic-`p` algebra a restricted Lie algebra ([`pPow_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow_add), [`instRestrictedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.instRestrictedLieAlgebra)).
- **Hochschild's formula** — `(aD)^p = a^p D^p + ((aD)^{p−1} a) D`, with the corrected sign recorded in the roadmap; this is the input to the `p`-linearity half of Katz's structure theorem ([`pPow_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow_smul)).
- **The rank-one `p`-curvature formula** — a connection acting as `D + a` along `D` and as `D^p + b` along `D^p` has `p`-curvature multiplication by `a^p + D^{p−1}(a) − b`. This is stated as an identity in `Module.End R A`, not for a general connection carrier ([`rankOne_pCurvature_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.rankOne_pCurvature_eq)).
- **Horizontal units in one variable** — over a local ring of characteristic `p` with `D^p = 0` and `D x = 1`, `D + a` has a horizontal unit exactly when `a^p + D^{p−1}(a) = 0` ([`exists_unit_horizontal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.exists_unit_horizontal_iff)).

### Notable definitions and infrastructure

- **Restricted Lie algebras** — the class with its `p`-map axioms, morphisms, restricted subalgebras and ideals, and the associative and `Module.End` examples. Every later "restricted morphism" statement is phrased in it ([`RestrictedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Restricted/Basic.html#TauCeti.RestrictedLieAlgebra)).
- **The `p`-th power of a derivation** — `D^[p]` packaged as a derivation, compatible with base change and localization. It supplies the term `∇_{D^p}` in the definition of the `p`-curvature ([`pPow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow)).
- **Coordinate derivations** — the derivations dual to a basis `ds_i` of exact differentials commute and have vanishing `p`-th power, and every derivation is a finite combination of them. Katz's reduction of `ψ` to the `ψ(∂_i)` will need this ([`dualDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DualDerivation.html#Module.Basis.dualDerivation), [`pPow_dualDerivation_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow_dualDerivation_eq_zero)).

### Roadmap coverage

**Layer 0 is partial, but close to done.**
- Sections 0.1–0.3 are done as stated, including the examples, base change, localization and coordinates.
- From 0.4, the conjugation identity `u ∘ D ∘ u⁻¹ = D − u⁻¹ D(u)` has landed. The bare commutator identity `[D, a] = D(a)` in `Module.End R A` does not appear among the landed declarations.

**Layer 1 is partial.** Only the rank-one part of 1.4 holds: the formula above, and zero `p`-curvature for `d − du/u`, proved as operator identities on `A`. Still missing are:
- the definition of `ψ` for a connection, with its `A`-linearity (1.1);
- Katz's structure theorem (1.2);
- functoriality (1.3);
- the matrix formula of 1.4;
- nilpotence (1.5).

**Layer 2 is partial.** Only 2.3 is done. Sections 2.0, 2.1, 2.2 and 2.4 are untouched.

**Layers 3 and 4 are untouched.**

## The frontier

- **The `p`-curvature of a connection (1.1).** Define `ψ(D) = (∇_D)^p − ∇_{D^p}` on CrystallineCohomology CR.1.3's connection carrier, evaluated through FormalConnectionsOpers §2.1, and prove that it is `A`-linear. The missing commutator identity of 0.4 is the operator form of the step `[∇_D, a] = D(a)`. The rank-one formula should then specialise directly.
- **Rank one over `κ(x)` (2.4).** Building on 2.3, prove that zero `p`-curvature is equivalent to `a` having simple poles, vanishing at `∞` and having residues in `𝔽_p`. The descent from `κ̄(x)` to `κ(x)` uses the base change of 1.3.
- **Katz's structure theorem (1.2).** The Layer 0 inputs are in place: Hochschild's formula gives `ψ(aD) = a^p ψ(D)`, and Jacobson's formula in both `Der_R(A)` and `End_R(M)` gives additivity for flat connections. This needs 1.1.
- **Kronecker's theorem and partial fractions (4.1, 4.2).** These are independent of Layers 0–3, and 4.1 rests on Tau Ceti's infinitude of primes with a given Frobenius class. Nothing has landed yet.
- **The Frobenius image and Cartier descent (2.0, 2.1).** These need the relative Frobenius and étale coordinates of SchemeAndStackFoundations and the degree-`0` Cartier isomorphism of DerivedDeRhamCohomology. So far there are only lemmas that derivations kill `p`-th powers.
