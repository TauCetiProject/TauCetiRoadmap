<!--tauceti-status:v1 {"roadmap":"JetSchemesAndArcSpaces","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1 structure of T[u]/(u^{m+1}) (freeness, truncation kernels, units, base change, power-series limit); the multivariate Taylor-expansion derivation of 0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"8f26f37cb7e9532dabbf0b5168e3e138279ac020ab5ea25e0e8a639bcf0ff160","roadmap":"JetSchemesAndArcSpaces","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: JetSchemesAndArcSpaces

This file documents the status of the JetSchemesAndArcSpaces roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly built. Hasse–Schmidt derivations are in place, along with their identification with jets and arcs of the spectrum (0.2). The structure theory of truncated polynomial rings (0.1) has barely begun. Nothing from the jet algebras of Layer 1 onward has landed.

### Named results

- **Hasse–Schmidt derivations as jets** — Hasse–Schmidt derivations of order `m` from `A` to `B` correspond bijectively to `R`-algebra maps `A → B[u]/(u^{m+1})`, naturally in `A` and `B` (Vojta, Lemma 1.7): [`equivAlgHomAdjoinRoot`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.equivAlgHomAdjoinRoot).
- **Hasse–Schmidt derivations as arcs** — derivations of infinite order correspond bijectively to `R`-algebra maps `A → B⟦u⟧`: [`equivAlgHomPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.equivAlgHomPowerSeries).
- **Restriction is truncation** — lowering the order of a derivation corresponds to reducing jets modulo a lower power of `u`, and restricting from infinite order corresponds to truncating power series: [`equivAlgHomAdjoinRoot_restrict_apply`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.equivAlgHomAdjoinRoot_restrict_apply), [`equivAlgHomAdjoinRoot_restrict_top_apply`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.equivAlgHomAdjoinRoot_restrict_top_apply).
- **First-order Hasse–Schmidt derivations are derivations** — when the zeroth component is the structure map `A → B`, an order-one Hasse–Schmidt derivation is the same thing as an `R`-derivation `A → B`: [`equivDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.equivDerivation). The roadmap's more general version, with an arbitrary algebra map as zeroth component, is available only in this normalised form.

### Notable definitions and infrastructure

- **Hasse–Schmidt derivations of order `n ∈ ℕ ∪ {∞}`**: [`TauCeti.HasseSchmidtDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation). These are closed under composition with algebra maps on either side and under restriction of order. They are exactly what the jet algebra of Layer 1 is meant to represent.
- **Hasse derivatives as an infinite-order example**: [`hasseDeriv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/HasseSchmidt.html#TauCeti.HasseSchmidtDerivation.hasseDeriv). The Hasse derivatives of `R[X]` form a Hasse–Schmidt derivation. This is the roadmap's check that, in characteristic `p`, higher components are not determined by the first.
- **Coefficients of remainders modulo `X^n`**: [`Polynomial.coeff_modByMonic_X_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Div.html#Polynomial.coeff_modByMonic_X_pow). A class in `R[X]/(X^n)` has exactly the low-degree coefficients of any representative. This lets jets be read off coefficient by coefficient.

### Roadmap coverage

Layer 0 is partial. In 0.2, the correspondence with algebra maps, the first-order case, truncation and composition are done, but the multivariate Taylor expansion `P ↦ P(x + v)` as a Hasse–Schmidt derivation is missing. In 0.1, only the coefficient lemmas for truncated polynomials have landed. The basis `1, u, …, uᵐ`, the finiteness and projectivity instances, the kernels of truncation, the nilpotent-thickening property, base change and the inverse-limit description of `T⟦u⟧` are all absent. Layers 1 through 7 are untouched: jet and arc algebras, differentials and jet coordinates, smoothness, jet schemes, jets of group schemes, Koszul criteria, and contact loci with Mustaţă's theorem.

## The frontier

- **Truncated polynomial rings (0.1)** — prove that `T[u]/(u^{m+1})` is free on `1, …, uᵐ` (the `finite_X_pow` and `projective_X_pow` instances). Also needed: the truncation kernels, with one-step kernels square-zero; units detected by the constant coefficient; base change; and `T⟦u⟧` as the inverse limit of truncations.
- **Taylor expansion as a Hasse–Schmidt derivation (0.2)** — for `MvPolynomial σ R`, show that `P ↦ P(x + v)` is an infinite-order Hasse–Schmidt derivation with components given by the multivariate Hasse derivatives. The roadmap names Tau Ceti's multivariate Hasse-derivative Taylor formula as the supplier.
- **The jet algebra and its universal property (1.1)** — define the Hasse–Schmidt relations, the jet algebra and jet coordinates. Then prove that maps out of the jet algebra are the `T[u]/(u^{m+1})`-points, which is the correspondence above composed with a presentation. After that comes the comparison with Tau Ceti's Weil restriction for finitely presented algebras.
- **The arc algebra (1.5)** — the infinite-order analogue, as the colimit of the jet algebras. Its points are already described by the power-series correspondence.
- **First-order jets are the tangent bundle (2.1)** — the order-one jet algebra as the symmetric algebra of Kähler differentials. It needs 1.1, with the order-one case of 0.2 already available.
