<!--tauceti-status:v1 {"roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3: the multiplicity bound for generic cyclic quotients of the completed enveloping algebra","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"f63985a2ee9c12c1d24b6a3be9145d5887214f1adcdc4ac3f950e8788d6d1091","roadmap":"ArithmeticLocallySymmetricSpacesPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArithmeticLocallySymmetricSpacesPartII

This file documents the status of the ArithmeticLocallySymmetricSpacesPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the error calculus has landed: the elementary half of Layer 0, which covers proper-face polynomials and the saving at a missing coordinate. The rest of Layer 0, the bound on generic cyclic quotients of the completed enveloping algebra, is not done. Layers 1–5 have not begun, so none of the three main theorems (Fu's local homology theorem, the sharp global bound, and Bianchi sharpness) is close.

### Named results

**The saving at a missing coordinate** — for nonnegative coefficients and every x_i ≥ 1, a proper-face sum is at most (Σ c_s)·∏x_i / a whenever 0 < a ≤ x_i for all i ([`properFaceSum_le_div`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_le_div)). Taking a to be the smallest coordinate gives the form the global bound Δ(κ)/min κ_v will use ([`properFaceSum_le_div_inf'`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_le_div_inf')).

**The diagonal degree drop** — at parallel arguments (t, …, t) with t ≥ 1, a proper-face sum is at most (Σ c_s)·t^(m−1), one power below the full product ([`properFaceSum_const_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.properFaceSum_const_le)). For controlled functions it reads as a bound at parallel weights ([`IsProperFaceBound.abs_const_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.IsProperFaceBound.abs_const_le)).

**The signed-to-nonnegative majorant** — any proper-face sum with signed coefficients, evaluated at the unshifted weights k, is controlled by nonnegative proper-face coefficients in k+1 ([`exists_isProperFaceBound_properFaceSum_natCast`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.exists_isProperFaceBound_properFaceSum_natCast)). This is the step §0.1 needs to absorb the source's signed error polynomials.

### Notable definitions and infrastructure

- [`properFaceSum`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/ProperFace.html#TauCeti.properFaceSum): the multiaffine sum B_c(x) = Σ_{s⊊I} c_s ∏_{i∈s} x_i with the top monomial omitted. It is the single error class every later estimate is stated in, and it is stable under translation of the variables and under reindexing.
- [`IsProperFaceBound`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/BigOperators/ProperFace.html#TauCeti.IsProperFaceBound): a function of weights is controlled by c when |e(k)| ≤ B_c(k+1). It is closed under sums, nonnegative scaling and finite families, which is what lets Layer 2 produce one bound B_M independent of both weight and homological degree.
- [`properFacePolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/ProperFace.html#TauCeti.properFacePolynomial): the same object as an `MvPolynomial`. The top monomial is absent, each variable has degree at most one, and the total degree is at most |I|−1.

### Roadmap coverage

Layer 0 is partial: §0.1 (nonnegative proper-face polynomials with their API) and §0.2 (the missing-coordinate saving and the diagonal bound) are done, and §0.3 (generic cyclic quotients of Û) is untouched. Layers 1 (torsion multiplicities), 2 (ranks and Fu's local homology theorem), 3 (arithmetic realization and descent), 4 (cuspidal dimensions and the sharp bound) and 5 (Bianchi boundary and sharpness) are untouched. The companion `Suggested.lean` statements remain open.

## The frontier

- **Generic cyclic quotients (§0.3)** — the bound dim Hom_Û(Û/Ûδ, W_k) ≤ 2 Σ_i α_i ∏_{j≠i}(k_j+1) for generic δ, including the strips where some k_i < α_i. This needs the completed enveloping algebra, its central specialisations and the modules W_k from LocallyAnalyticDistributionsPartII (§§2.1, 3.9, 4.1, 5.2).
- **Multiplicity and degree-zero homology (§1.1)** — the evaluation isomorphism Hom_A(M,W) ≃ H₀(G, M⊗W*)^∨. It depends on rational completed Iwasawa homology from NoncommutativeAndEquivariantIwasawa §0.15 and on the self-duality of W_k.
- **The skew rank (gap:skew-rank)** — rank over the division ring of fractions of a noetherian domain, which the roadmap assigns to NoncommutativeAndEquivariantIwasawa. It blocks §1.3, the free approximations of §2.1, and the descent step §3.4.
- **Archimedean weights and split-prime indices (§3.1)** — the bookkeeping that links Δ(κ) to D(k+1) and min_σ x_σ. It needs no completed cohomology, and once it is done §0.2 can be applied to arithmetic weights.
- **The arithmetic inputs to sharpness (§§5.1, 5.3)** — the Bianchi cusp-torus cohomology and the classical fixed-type dimension formula. Both are independent of the p-adic lanes and draw on the parent ArithmeticLocallySymmetricSpaces and on ModularForms.
