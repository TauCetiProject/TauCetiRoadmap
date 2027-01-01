<!--tauceti-status:v1 {"roadmap":"ChernSimonsMatrixModels","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"rotated-ray Gaussian API, the integrals Z_{p,q} and W_{p,q}, their closed form and nonvanishing, canonical framing, unknot evaluations, mirror symmetry","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"start with the sinh Weyl denominator identity and the U(N) partition integral via Tau Ceti's Andréief identity","state":"untouched"}],"readme_sha":"c827f98b14a6de17c8b7cb9cbe88b78ca8d81807bae3cbd9caedbb1df87e3ed0","roadmap":"ChernSimonsMatrixModels","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ChernSimonsMatrixModels

This file documents the status of the ChernSimonsMatrixModels roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebraic base of Layer 1 exists so far: division-free SU(2) characters, quantum natural numbers, and the exact criterion for a quantum dimension to vanish. None of the Gaussian matrix integrals has been defined, and Layers 2–4 have not begun.

### Named results

- **The quantum-dimension vanishing criterion** — provided e^g ≠ 1, the color n has [n]_v = 0 at v = e^(−g/2) exactly when e^(ng) = 1 ([`quantumNat_exp_neg_div_two_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Complex.html#TauCeti.quantumNat_exp_neg_div_two_eq_zero_iff)). This is the hypothesis every later unknot-normalized invariant divides by.
- **Nonvanishing on the integrable alcove** — at level k every color 1 ≤ n ≤ k + 1 has nonzero quantum dimension ([`quantumNat_exp_pi_mul_I_div_add_two_ne_zero`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Complex.html#TauCeti.quantumNat_exp_pi_mul_I_div_add_two_ne_zero)). Companion results show the same for every real coupling, and settle the fundamental color: [2]_v ≠ 0 exactly when e^(2g) ≠ 1.
- **Weyl's character formula without the denominator** — 2 sinh(z) · χ_n(z) equals the two-term Weyl numerator on the whole complexified torus ([`sinh_mul_su2Character`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Complexified.html#TauCeti.sinh_mul_su2Character)). The character at z is [n]_v at v = e^(−z) ([`su2Character_eq_quantumNat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Complexified.html#TauCeti.su2Character_eq_quantumNat)).

### Notable definitions and infrastructure

- **The complexified SU(2) character** χ_n ([`su2Character`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Complexified.html#TauCeti.su2Character)) is defined as a weight sum and agrees with the symmetric-power character on the compact torus. A product of characters expands over one weight per color, so the multi-component Wilson-loop integrands can be reduced to finite exponential polynomials.
- **The division-free quantum natural number** [n]_v ([`quantumNat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Nat.html#TauCeti.quantumNat)) is invariant under v ↦ v⁻¹ and agrees with Tau Ceti's quotient-form quantum integer away from v² = 1 ([`quantumNat_eq_quantumInteger`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Nat.html#TauCeti.quantumNat_eq_quantumInteger)). This is the README's bridge in §1.2.

### Roadmap coverage

Layer 1 is partial. Its algebraic ingredients are in place: the character, the quantum natural number and its bridge (§1.2), and the quantum-dimension nonvanishing statements of §1.3 item 3. Everything analytic is still to do. I searched the index and found none of the following: the rotated-ray Gaussian API of §1.1, the partition integral Z_{p,q}, the Wilson-loop integrals, canonical framing, the unknot evaluations, or mirror symmetry. Layers 2, 3 and 4 are untouched: the index has no Morton sum, no Jones-trace or Melvin–Morton–Rozansky bridge, no Hopf-link integral, and no U(N) integral. Some suppliers that Layer 4 consumes already exist in Tau Ceti, namely Andréief's identity [`integral_det_mul_det`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Determinant/Andreief.html#MeasureTheory.integral_det_mul_det) and the bialternant formula [`diagramSchurPoly_mul_alternant`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Bialternant.html#TauCeti.diagramSchurPoly_mul_alternant). So does the type-A₁ inverse twist of the modular-data roadmap.

## The frontier

- **Rotated complex Gaussian integrals (§1.1).** Build the API on top of Mathlib's complex Gaussian integration: integrability and evaluation along e^(iθ)ℝ for finite exponential polynomials, constancy on connected components of the admissible angles, ratio invariance, and the quarter-turn mirror identity. Nothing for this was found in the index, and every later layer depends on it.
- **The SU(2) Seifert partition and Wilson-loop integrals (§1.2).** Define Z_{p,q} and W_{p,q}^{(n₁,…,n_d)}, prove they are integrable and give Z its closed form, and prove Z ≠ 0 ↔ e^g ≠ 1, the p ↔ q symmetry and the trivial-color identity. The weight-sum expansion of character products is ready to feed these integrands.
- **Canonical framing, unknots and mirror symmetry (§1.3).** Show that the Gaussian prefactors cancel, that every Seifert unknot presentation evaluates to [n]_v, and that T(p, −q) inverts v. The nonvanishing half of §1.3 is already done.
- **Morton's colored torus-knot sum (§2.1).** This is the first headline evaluation, and it needs all of Layer 1 first.
- **The Weyl denominator identity for A_{N−1} with hyperbolic sines (§4.1).** It is independent of the SU(2) layers. No sinh-product form of it was found in the index, although Tau Ceti has a formal Weyl-denominator theory for highest-weight modules that may be adaptable.
