<!--tauceti-status:v1 {"roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R07.1","remaining":"everything, starting with relative Frobenius and Verschiebung of commutative group schemes (R07.1.1)","state":"untouched"},{"id":"Layer R07.G","state":"untouched"},{"id":"Layer R07.2","remaining":"W_n^m kernels and the Dieudonne ring action, the Dieudonne functor, and the finite and p-divisible classifications","state":"partial"},{"id":"Layer R07.3","remaining":"filtered (phi, N)-modules, weak admissibility, realizations of filtered Frobenius modules, the Fontaine-Laffaille functor","state":"partial"},{"id":"Layer R07.4","state":"untouched"},{"id":"Layer R07.5","state":"untouched"},{"id":"Layer R07.6","state":"untouched"}],"readme_sha":"badf54e5d9210ffec0fd7db49f42cd4d295029db735729f46fad14d7ada5bb24","roadmap":"FiniteFlatGroupsAndIntegralPadicHodgeTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: FiniteFlatGroupsAndIntegralPadicHodgeTheory

This file documents the status of the FiniteFlatGroupsAndIntegralPadicHodgeTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic foundations of Dieudonné theory (Layer R07.2) have started: the Dieudonné ring, Dieudonné modules, the Witt vector group schemes `W_n` and the `p`-adic coefficient lemmas. Layer R07.3 has the carrier category of filtered Frobenius modules. None of the roadmap's headline theorems has been reached: Raynaud's uniqueness theorem, the Dieudonné, Fontaine–Laffaille and Kisin classifications, and Fontaine's ramification bound. Layers R07.1, R07.G, R07.4, R07.5 and R07.6 have not begun.

### Named results

- **Frobenius-fixed Witt vectors are the `p`-adic integers**: over a domain `k` of characteristic `p`, a Witt vector is fixed by Frobenius exactly when it comes from `ℤ_p` ([`WittVector.frobenius_eq_self_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/PadicConstants.html#TauCeti.WittVector.frobenius_eq_self_iff)). This is more general than the perfect field the roadmap asks for.
- **Descent of characteristic polynomials to `ℤ_p`**: if a matrix over `W(k)` is `σ`-conjugate to itself over a faithful `W(k)`-algebra, its characteristic polynomial has coefficients in `ℤ_p` ([`WittVector.exists_padic_charpoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/PadicConstants.html#TauCeti.WittVector.exists_padic_charpoly)). This makes the Frobenius of a Dieudonné module over a finite field usable for point counts.
- **Dieudonné modules are modules over the Dieudonné ring**: Dieudonné modules, defined by their semilinear `F` and `V` with `FV = VF = p`, form a category equivalent to left modules over `D_k` ([`DieudonneModule.equivModuleCat`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Module.html#TauCeti.DieudonneModule.equivModuleCat)).
- **The points of the Witt group scheme**: morphisms `Spec A → W_n` over `Spec R` form a group isomorphic to the truncated Witt vectors `W_n(A)` ([`WittGroup.schemePointsMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/WittGroup/Scheme.html#TauCeti.WittGroup.schemePointsMulEquiv)).

### Notable definitions and infrastructure

- **The Dieudonné ring** [`DieudonneRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Ring.html#TauCeti.DieudonneRing) is defined over any perfect ring of characteristic `p`, as a subring of the skew Laurent polynomials `W(k)[F, F⁻¹; σ]`. Its [universal property](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Ring.html#TauCeti.DieudonneRing.lift) lets one build actions on modules and on Witt groups from `F`, `V` and the scalars. Its [basis](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dieudonne/Ring.html#TauCeti.DieudonneRing.basis) as a free left `W(k)`-module is `…, V, 1, F, …`.
- **The Witt group scheme** [`WittGroup.groupScheme`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/WittGroup/Scheme.html#TauCeti.WittGroup.groupScheme) is defined over any base, through an explicit [coordinate Hopf algebra](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/WittGroup/Basic.html#TauCeti.WittGroup.coordinateHopfAlgebra) with Witt addition as its comultiplication. The contravariant Dieudonné module will be built from homomorphisms into these groups.
- **Filtered Frobenius modules** [`FilteredFrobeniusModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FilteredFrobeniusModule/Basic.html#TauCeti.FilteredFrobeniusModule) are `ℤ`-filtered modules with divided Frobenius maps `φ^i` satisfying `φ^i = ϖ φ^(i+1)`. They come with biproducts, Tate twists, rank-one objects with a single jump, and filtration support `[a, b]`. They also have a criterion: a morphism is an isomorphism exactly when it is bijective and strict. Generation is a separate predicate, not part of the structure.

### Roadmap coverage

R07.2 is partial. The Dieudonné ring and Dieudonné modules of §R07.2.5 and the coefficient statements §§R07.2.18–R07.2.19 are proved. Of §R07.2.4 only `W_n` itself exists; its Frobenius kernels `W_n^m`, their exact sequences and the action of the Dieudonné ring are missing. Nothing has started from the canonical decomposition of §R07.2.1 onwards, including the Dieudonné functor and the classifications. R07.3 is partial: it has only the basic carrier of §R07.3.3a, without free objects, duals, tensor products or any Galois realization. Filtered `(φ, N)`-modules, weak admissibility and the Fontaine–Laffaille functor have not started. R07.1, R07.G, R07.4, R07.5 and R07.6 are untouched.

## The frontier

- **Finite Witt group schemes `W_n^m` (§R07.2.4)**: define the Frobenius kernels of the existing `W_n` and prove the two short exact sequences, then let the Dieudonné ring act through its universal property.
- **The contravariant Dieudonné module (§R07.2.6)**: this needs `W_n^m` and the canonical decomposition of §R07.2.1. Together with base change, it opens the way to the finite Dieudonné classification (§R07.2.8).
- **Realizing filtered Frobenius modules (§R07.3.3a)**: free objects with split filtration steps, duals and tensor products, and the interval realization `U_[a,b]`. The realization depends on the crystalline period ring of §R07.P2.
- **Filtered `(φ, N)`-modules and weak admissibility (§§R07.3.1–R07.3.2)**: the rest of the roadmap uses these, and nothing has started.
- **Relative Frobenius and Verschiebung of group schemes (§R07.1.1)**: this is the entry point to Layer R07.1. It consumes SchemeAndStackFoundations §0.29.
