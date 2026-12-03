<!--tauceti-status:v1 {"roadmap":"MetaplecticAutomorphicForms","to_sha":"759adc0d1492c0df6b270bb4bf3de2269ed7ae7a","ts":"2026-12-02T23:32:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.18 smooth vectors of the Hilbert model; adapted symplectic basis and transitivity on Lagrangians in 0.9a","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Weil index Fourier characterization and real place, Hilbert-symbol identities, general Leray form, then 2.4-2.8","state":"partial"},{"id":"Layer 3","remaining":"mutual centralizers in 3.1 over a local field; 3.2 onward","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"736d5745d1b211f02d0e6802676894f9778ef113124fea606ab33bb53c5aee72","roadmap":"MetaplecticAutomorphicForms","to_sha":"759adc0d1492c0df6b270bb4bf3de2269ed7ae7a"}-->
# Status: MetaplecticAutomorphicForms

This file documents the status of the MetaplecticAutomorphicForms roadmap up until `759adc0` (2026-12-02T23:32:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the Heisenberg group and its Schrödinger models, is done except for the smooth-vector theorem and part of the Lagrangian linear algebra. Over nonarchimedean fields, Layer 2 has the Weil index and its basic algebra plus the transverse Leray form, and Layer 3 has the orthogonal–symplectic dual pair. Stone–von Neumann (Layer 1), the metaplectic cover itself, and Layers 4–8 have not begun.

### Named results

- **The Weil index has absolute value one** — for a continuous nontrivial ψ and a form with nondegenerate polar form, |γ_ψ(Q)| = 1 ([`norm_weilIndex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/Norm.html#AddChar.norm_weilIndex)).
- **Multiplicativity of the Weil index** — γ_ψ(Q ⊕ Q′) = γ_ψ(Q) γ_ψ(Q′) ([`weilIndex_orthogonalSum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/OrthogonalSum.html#AddChar.weilIndex_orthogonalSum)), together with γ_ψ(−Q) = γ_ψ(Q)⁻¹ ([`weilIndex_neg_eq_inv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/Inv.html#AddChar.weilIndex_neg_eq_inv)) and γ = 1 on the hyperbolic plane.
- **The Weil index as a Gauss sum** — for an open lattice L on which ψ∘Q is trivial, γ_ψ(Q) is the unit normalization of the finite sum of ψ(Q(x)) over L′/L ([`weilIndex_eq_finsum_div_norm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex/GaussSum.html#AddChar.weilIndex_eq_finsum_div_norm)). This is the form used for the ℚ₂ check γ(x²) = (1 − i)/√2.
- **The compactly induced Schrödinger model** — for locally constant ψ and continuous B, compact induction from (H(Y), ψ_Y) is isomorphic to the Schrödinger representation on S(X), with smooth vectors and compact support modulo H(Y) both characterized ([`compactInductionSchroedingerEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/CompactInduction.html#LinearMap.compactInductionSchroedingerEquiv)).
- **Strong continuity of the Schrödinger representation on Lᵖ** — for p finite, a continuous unitary ψ and a jointly continuous pairing, h ↦ ρ_ψ(h)f is continuous; with p = 2 this is the Hilbert model the unitary theory needs ([`continuous_schroedingerLp_apply`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Continuous.html#LinearMap.continuous_schroedingerLp_apply)).

### Notable definitions and infrastructure

- [`weilIndex`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/AddChar/WeilIndex.html#AddChar.weilIndex) defines γ_ψ(Q) over a nonarchimedean local field as a limit of quadratic Gauss integrals over coordinate boxes. It is the scalar that the Leray cocycle and Rao factor set will be built from.
- [`schroedinger`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.html#LinearMap.schroedinger) is the half-form Schrödinger representation, with variants on Schwartz, Schwartz–Bruhat and Lᵖ spaces that are all compared to one pointwise formula. Both forms of Stone–von Neumann will be stated against it.
- [`isometryGroupToMulAut`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/Bilinear.html#LinearMap.BilinForm.isometryGroupToMulAut) is the faithful action of the isometry group on the Heisenberg group. It comes with joint continuity and preservation of the product Haar measure, which is the action that the oscillator normalizer of Layer 1 twists by.

### Roadmap coverage

Layer 0 is partial. Sections 0.1–0.17 are proved, with the Hilbert model done as the p = 2 case of the Lᵖ representation. Two pieces remain: in 0.9a, the corrected Lagrangian complement is there but the adapted symplectic basis and transitivity of Sp(W) on Lagrangians are not; and 0.18 is missing. Layer 2 is partial. In 2.1 the nonarchimedean index has its norm, isometry invariance, Gauss-sum formula and checks, but the Fourier-transform characterization and the real place are missing. Section 2.2 has multiplicativity, inversion and the hyperbolic plane, but none of the Hilbert-symbol identities. Section 2.3 has only the transverse graph form. Sections 2.4–2.8 are untouched. Layer 3 is partial: 3.1 is proved except for the full mutual-centralizer statement over a local field, and 3.2 onward is untouched. Layers 1 and 4–8 are untouched.

## The frontier

- **Smooth Stone–von Neumann (1.1)** — the induced model of 0.16 is now in place. What remains is the uniqueness argument, which depends on the Schur lemma of SmoothRepresentationsOfLocalGroups §SR.3a.1.
- **Unitary Stone–von Neumann (1.2)** — the strongly continuous L² model exists. The classification of irreducible unitary representations and the Hilbert-multiplicity statement are both open.
- **Weil index characterization and the real place (2.1)** — the Fourier-transform identity for ψ∘q, and γ(ax²) = exp(πi sgn(a)/4) over ℝ. The current definition only covers nonarchimedean fields.
- **Weil index and Hilbert symbol (2.2)** — the identities for γ(a, η) and the diagonal formula. These need the Hilbert symbols of QuadraticFormInvariants §6C and GlobalQuadraticForms Layer 4.
- **Full Leray form (2.3)** — the isotropic reduction of a general Lagrangian triple to the transverse case. The Leray cocycle (2.4) also needs the normalizer of 1.3.
