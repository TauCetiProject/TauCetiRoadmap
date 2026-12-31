<!--tauceti-status:v1 {"roadmap":"TwistedAutomorphicDescents","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"isotropic-subspace parabolics and moduli (§0.1); N_ℓ as unipotent radical; orbit comparison (§0.3); ambient datum (§0.6); unitary branch","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ce7e0b66b41f27e25102ff1055fbb8cada7e09c7bc71e0db119ff331118a776c","roadmap":"TwistedAutomorphicDescents","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: TwistedAutomorphicDescents

This file documents the status of the TwistedAutomorphicDescents roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the rational Bessel coordinates, has begun, and only on its orthogonal side. The Bessel datum, its normal form, the Witt-index count, the Bessel subgroup, the Levi decomposition of the flag stabilizer, the Bessel character and now framed relevant pairs are in place. Still missing from Layer 0 are the isotropic-subspace parabolics and moduli, N_ℓ as unipotent radical, the rational orbit comparison and the ambient datum. Layers 1–7 have not begun.

### Named results

- **Existence of Bessel data** — over a field where 2 is invertible, a regular quadratic space of dimension d and Witt index r carries an orthogonal Bessel datum of index ℓ exactly when ℓ ≤ r and 2ℓ + 1 ≤ d ([`OrthogonalBesselDatum.nonempty_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.nonempty_iff)).
- **The Jiang–Zhang normal form of the anisotropic vector** — their Lemma 2.4, proved with a special orthogonal map rather than just an orthogonal one ([`OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.exists_specialOrthogonal_apply_w_eq_add_smul)).
- **The Levi decomposition of the flag stabilizer** — over a field, in finite dimension, the special orthogonal maps preserving each line ⟨eᵢ⟩ and ⟨e₋ᵢ⟩ form the direct product GL₁^ℓ × SO(V_ℓ). This group sits between the Bessel subgroup and the complete-flag parabolic ([`OrthogonalBesselDatum.leviSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum/Levi.html#TauCeti.OrthogonalBesselDatum.leviSubgroupEquiv)).
- **The Bessel subgroup of a framed pair is SO(W)** — for a frame of an isometry W → V, the stabilizer embedding SO(W) → SO(V) is injective and its image is exactly the subgroup fixing every e±ᵢ and w ([`OrthogonalRelevantFrame.range_specialOrthogonalEmbedding`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum/RelevantFrame.html#TauCeti.OrthogonalRelevantFrame.range_specialOrthogonalEmbedding)).
- **Witt index of the Bessel space** — after a datum splits ℓ hyperbolic planes off V, the two cases of §0.5 become exact criteria ([first case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_eq_iff), [second case](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.add_wittIndex_formClass_restrict_besselSpace_add_one_eq_iff)).

### Notable definitions and infrastructure

- **The orthogonal Bessel datum** ([`OrthogonalBesselDatum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum)) — the isotropic flag, its dual vectors and the anisotropic w, with the middle and Bessel spaces. It moves along isometries and [extension of scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum.html#TauCeti.OrthogonalBesselDatum.baseChange), which gives later layers their localization step.
- **The Bessel unipotent and its character** ([`OrthogonalBesselDatum.besselCharacter`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum/Unipotent.html#TauCeti.OrthogonalBesselDatum.besselCharacter)) — the additive coordinate n ↦ B(n e₂, e₋₁) + ⋯ + B(n w, e₋ℓ) on N_ℓ, composed with ψ. A Bessel coefficient integrates against this character. It is invariant under the Bessel subgroup and transported along isometries.
- **Framed orthogonal relevant pairs** ([`OrthogonalRelevantFrame`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/BesselDatum/RelevantFrame.html#TauCeti.OrthogonalRelevantFrame)) — an isometry W → V together with Bessel-datum vectors spanning a complement of its image. Forgetting the frame gives W⊥ ≅ ℓ hyperbolic planes ⊥ ⟨Q(w)⟩. Frames extend scalars and transport along isometries, and transport intertwines the stabilizer embeddings.

### Roadmap coverage

Layer 0 is partial. On the orthogonal side, §0.2, §0.4 and §0.5 are done. In §0.1, the Bessel datum API and the framed relevant pairs, with forgetting, scalar extension and transport, are done. So is the complete-flag parabolic with its Levi GL₁^ℓ × SO(V_ℓ). A search of the index finds no isotropic-subspace parabolic with Levi GL_j × SO(V_j) and no normalized moduli. §0.3 has its unipotent and character, but not the rational nilpotent-orbit comparison or the scalar extension of N_ℓ and its character. §0.6 is untouched. The unitary branch is not addressed on the roadmap's side, although Hermitian Bessel infrastructure exists under `FramedHermitianSpace`. Layers 1–7 are untouched. The objects they are built on, such as automorphic realizations, Eisenstein families and local zeta integrals, are not available on the pinned APIs.

## The frontier

- **Ambient datum for a prescribed relevant pair (§0.6)** — given a framed pair W ⊂ V, build in H^a ⊥ W a Bessel datum of index a − j − 1 and an isometry of its Bessel space onto V that respects W ⊂ V. This also needs the even-SO normalizer twist t. The framed pairs, their stabilizer embedding and the Bessel-datum-to-frame map now supply most of the inputs.
- **N_ℓ as the unipotent radical (§0.1, §0.3)** — N_ℓ is known to lie in the flag stabilizer and to be normalized by it. What remains is the decomposition of the flag stabilizer as the Levi subgroup times N_ℓ, plus scalar extension of N_ℓ and its character.
- **Isotropic-subspace parabolics and moduli (§0.1)** — the stabilizer of span(e₁, …, e_j) with Levi GL_j × SO(V_j), and the normalized induction moduli of both parabolics. These depend on ReductiveGroups Layer 7b and the adjoint-modulus inputs the README lists.
- **Rational Bessel orbit comparison (§0.3)** — match the Bessel character with the generalized Fourier character of a rational orbit of partition p_ℓ(d). This is blocked on the rational nilpotent-orbit and Fourier-support gaps the roadmap flags.
