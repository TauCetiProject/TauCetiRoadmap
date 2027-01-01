<!--tauceti-status:v1 {"roadmap":"RefinedTraceMethodsPartII","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"ψ_p and smash compatibility (§2.2), THH splitting (§2.3), HC over ℚ (§2.4), equivariant cell types of the axes (§2.5), truncated and cusp cells (§2.6)","state":"partial"},{"id":"Layer 3","remaining":"everything except the staircase lemma: §§3.1–3.4 and 3.6","state":"partial"},{"id":"Layer 4","remaining":"birelative K and TC (§4.1), K^inv(A) ≃ K^inv(B) for the squares (§4.2), relative versus birelative K (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"§§5.1–5.3, and in §5.4 the HH(k/ℚ) form of the HC formula and the K-theory of the axes","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"everything except AKN Lemma 3.6 (§9.4): §§9.1–9.3, 9.5–9.6 and the rest of §9.4","state":"partial"}],"readme_sha":"2670cecae998f4d839498adce471dacc5d2df7cabbf04f8e5c3d88ede3d82e82","roadmap":"RefinedTraceMethodsPartII","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: RefinedTraceMethodsPartII

This file documents the status of the RefinedTraceMethodsPartII roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The arithmetic layer is done. Layer 2 has its algebraic and chain-level half, and this now includes the full chain-level analysis of the axes. The first calculation is in: the cyclic homology of the axes in characteristic zero. Layers 3, 4, 5 and 9 each have a single piece: the staircase lemma, the ring-level normalization squares, that cyclic-homology count and one δ-ring lemma. Nothing homotopical has begun: there is no unstable Frobenius, no THH splitting, no Tate calculus and no K-group. Layers 6–8 are untouched.

### Named results

- **The cyclic homology of the axes in affine d-space** — over a ℚ-algebra k, the cyclic homology of k[x_1,…,x_d]/(x_ix_j) relative to the origin is free of rank c_{d−1}(n+1) in each degree n ≥ 1. It is the k-linear form of the HC half of Speirs' Theorem 30 ([`nonempty_relativeCyclicHomology_equiv_fin`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Bar/CoordinateAxes/CyclicHomology.html#TauCeti.AxesAlgebra.nonempty_relativeCyclicHomology_equiv_fin)).
- **The linear splitting for pointed-monoid algebras** — the Hochschild homology and the cyclic homology of k(Π) over k are the reduced Hochschild and reduced cyclic homology of B^cy(Π), split by weight. This is Speirs' Lemma 29 at chain level ([`reducedCyclicBarHomologyIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Bar/Algebra/PointedMonoid.html#TauCeti.reducedCyclicBarHomologyIso), [`reducedCyclicBarCyclicHomologyIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/CyclicCohomology/Normalized/CyclicBar.html#TauCeti.reducedCyclicBarCyclicHomologyIso)).
- **Sylvester's count** — for coprime a, b the coprime part T(a,b,r) of the cusp truncation set has ½(2r+1)(a−1)(b−1) elements. The Hesselholt–Nikolaus p-typical indices give the same total ([`ncard_cuspCoprimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/CuspTruncationSet/Basic.html#TauCeti.ncard_cuspCoprimeSet)).
- **The cusp quotient of Witt vectors** — W_S(R)/(V_aW_{S/a}(R) + V_bW_{S/b}(R)) ≅ W_{T(a,b,r)}(R). It is a case of the theorem that restriction to the coprime part has the Verschiebung images as kernel ([`cuspQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Big/CuspQuotient.html#TauCeti.BigWittVector.cuspQuotientEquiv)).
- **Speirs' count of words without cyclic repetitions** — there are (d−1)^m + (−1)^m(d−1) such words of length m ≥ 1. Möbius inversion turns this into cyc_d and the axes multiplicities c_{d−1} ([`card_noCyclicRepetition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Words/NoCyclicRepetition.html#TauCeti.card_noCyclicRepetition)).

### Notable definitions and infrastructure

- **The pointed-monoid algebra** k(Π) = k[Π]/k·[0] ([`PointedMonoidAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Pointed/Basic.html#TauCeti.PointedMonoidAlgebra)), with everything §2.1 asks for. The axes are identified with [k(Π_d)](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Pointed/CoordinateAxes.html#TauCeti.AxesAlgebra.pointedMonoidAlgebraEquiv) and k[x]/x^e with [k(Π_e)](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/Pointed/TruncatedPolynomial.html#TauCeti.TruncatedPolynomialMonoid.adjoinRootEquiv), so every ring of the roadmap except the cusp now enters through this construction.
- **The reduced cyclic bar construction** B^cy(Π) as a cyclic pointed set ([`reducedCyclicBar`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Bar/Pointed.html#TauCeti.reducedCyclicBar)). It has weight parts and, for the axes, the [word decomposition](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Bar/CoordinateAxes/Basic.html#TauCeti.CoordinateAxesMonoid.isColimitWordPart) into parts B(ω). The tree's general [realization of cyclic sets](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/CyclicObject/Realization/Circle.html#TauCeti.ConnesCyclicObject.realization) as spaces with a circle action, with the basepoint fixed, makes it a pointed T-space.
- **The staircase lemma** of §3.5 ([`kerStaircaseMapEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/Staircase.html#TauCeti.kerStaircaseMapEquiv), [`staircaseMap_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Pi/Staircase.html#TauCeti.staircaseMap_surjective)). Every TC computation of Layers 5–7 ends with this algebraic step.

### Roadmap coverage

Layer 1 is done. The t_ev/t_od index functions and their agreement criterion closed §1.4, and the W(k)-lengths of the products in Speirs' positive-characteristic formulas are also computed.

Layer 2 is partial:
- §2.1 is done.
- §2.2 has the cyclic pointed set, its weights and a T-space realization. It lacks smash-product compatibility and ψ_p.
- §2.4 is done over k, for both HH and HC. It lacks the form over ℚ with HH(k/ℚ) coefficients.
- §2.5 has the word decomposition, the non-equivariant contractibility of the parts with a cyclic repetition, and their homology with Connes' operator. It lacks equivariant contractibility, the representation-sphere cell types and ψ_p.
- §2.6 has only Π_e, and §2.3 has not begun.

Layer 3 is partial, with only §3.5. Layer 4 is partial: the ring-level squares of §4.2 are done, but birelative theory, K^inv(A) ≃ K^inv(B) for the squares and §4.3 are not. Layer 5 is partial, with the k-linear HC count of §5.4 and nothing of §§5.1–5.3. Layer 9 is partial. Its only piece is the δ-ideal presentation (AKN Lemma 3.6) that feeds §9.4's finite model, and it is proved with d and p in the Jacobson radical. Layers 6, 7 and 8 are untouched.

## The frontier

- **Cell types of the axes** (§2.5): identify each B(ω) T-equivariantly with its representation-sphere cell, and make the contractibility equivariant. The homology computations already fix the answer. This needs RefinedTraceMethods §2.13.
- **The unstable Frobenius** (§2.2): construct ψ_p : B^cy(Π) → B^cy(Π)^{C_p} on the realization that now exists, and prove the smash-product compatibility. The supplier is RefinedTraceMethods §2.5 (edgewise subdivision).
- **K-theory of the axes in characteristic zero** (§5.4): restate the HC count with HH(k/ℚ) coefficients, then pass to K_q through birelative theory (§§4.1, 4.3) and rational excision for K^inv (RefinedTraceMethods §4.18).
- **The cyclotomic splitting** (§2.3): THH(k(Π)) ≃ THH(k) ⊗ Σ^∞B^cy(Π) as cyclotomic spectra. This needs ψ_p and RefinedTraceMethods §§2.8 and 2.10.
- **δ-pairs** (§8.1): no δ-pair definition appears in the tree. It is the entry point to Layer 8, on which the rest of §9.4 depends.
