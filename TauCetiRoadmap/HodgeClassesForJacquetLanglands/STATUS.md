<!--tauceti-status:v1 {"roadmap":"HodgeClassesForJacquetLanglands","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"§1.2 similitude groups and det norm identity; §1.6 quaternionic exterior space; §§1.7–1.8 exceptional isogeny and isomorphism; §1.1 discriminant class","state":"partial"},{"id":"Layer 2","remaining":"everything; waits on the quaternionic exterior space of §1.6","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"7fbdbb41a4e79c880e104e982818c7e9709ac693383b47c1383c8422e41d0d67","roadmap":"HodgeClassesForJacquetLanglands","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: HodgeClassesForJacquetLanglands

This file documents the status of the HodgeClassesForJacquetLanglands roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Hermitian exterior construction, has four of its eight targets. These are the Hermitian volume (§1.1, without its discriminant-class reading), the exterior operator (§1.3), its square (§1.4) and the skew-pairing identities (§1.5). The quaternionic structure, the similitude groups and the exceptional maps (§§1.2, 1.6–1.8) have not landed. The index contains nothing that realises a target of Layer 0 or Layers 2–10, so they have not begun.

### Named results

- **The skew-pairing identities** — let `b = i·h` be the Gram form on the middle exterior power, twisted by a scalar. Then `b(Lx, y) = (−1)^k b(Ly, x)`, and for trace-zero `i` also `σ(b(Lx, Ly)) = −J·b(x, y)`, where `J` is the volume (Ichino–Prasanna, Lemma 5.4 and Remark 5.5). These are exactly the relations the right quaternionic action needs: [`LinearMap.IsExteriorStar.smul_sesqExteriorPower_apply_comm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.smul_sesqExteriorPower_apply_comm), [`LinearMap.IsExteriorStar.apply_smul_sesqExteriorPower_apply_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.apply_smul_sesqExteriorPower_apply_apply).
- **The square of the exterior operator** — for a Hermitian form, applying the exterior operator twice is multiplication by the Hermitian volume (Ichino–Prasanna, Proposition 5.3). It is proved over any integral domain in every even rank: [`LinearMap.IsExteriorStar.comp_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.comp_self).
- **Existence and uniqueness of the exterior operator** — for any sesquilinear form and trivialised top exterior power, exactly one semilinear map between complementary exterior powers turns the determinant pairing into the wedge pairing (Ichino–Prasanna §5.2): [`LinearMap.existsUnique_isExteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.existsUnique_isExteriorStar).
- **Comparison with the Hodge star** — when `σ` is the identity and the form is perfect, the operator is the inverse of Mathlib's Hodge star: [`LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm).
- **The inverse-norm rescaling law** — scaling the trivialisation by `α` divides the volume by the norm of `α`, which fixes the quaternion symbol up to isomorphism: [`LinearMap.mul_sesqVolume_of_apply_eq_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.mul_sesqVolume_of_apply_eq_mul).

### Notable definitions and infrastructure

- **The Hermitian volume** [`LinearMap.sesqVolume`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume) — the parameter `J` of the quaternion algebra in §1.6. It is computed in any basis as a [Gram determinant divided by a norm](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_eq_det_div), and it is nonzero exactly when the Gram matrix is invertible.
- **The exterior operator** [`LinearMap.exteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.exteriorStar) — the canonical conjugate-linear map characterised by the wedge-pairing identity. Since its square and skew identities are known, it is ready to serve as right multiplication by `j`.
- **Graded symmetry of the wedge pairing** [`exteriorPower.wedgePairing_comm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/WedgePairing.html#exteriorPower.wedgePairing_comm) — swapping the arguments in complementary degrees `k + l` costs `(−1)^(kl)`. This is what turns the operator's defining identity into the symmetry statements above.

### Roadmap coverage

Layer 1 is partial. §§1.3–1.5 are done, in more generality than asked. §1.1 is done except for identifying the class of a nonzero volume in `F^×/N(E^×)` with the discriminant class. The following are missing:

- §1.2: the unitary similitude group functors and the determinant norm identity. The index has adelic matrix unitary similitudes from other work, but not these.
- §1.6: the quaternionic exterior space.
- §1.7: the exceptional isogeny, including its point-level similitude identity.
- §1.8: the projective isomorphism.

Layers 0 and 2–10 are untouched. Searches of the index for the Jacquet–Langlands Hodge data, the block decomposition, harmonic Schwartz forms, theta classes, the Kottwitz hypothesis and the correspondence operator found nothing. Ichino–Prasanna is cited only in the exterior-operator file. Some prerequisites from other roadmaps are present, such as the Brauer-group Hasse principle, bilinearity of the quaternion symbol and harmonic tensors.

## The frontier

- **The quaternionic exterior space (§1.6)** — make `⋀²U` a free right module of rank three over `E ⊕ Ej` with `j² = J`, acting by `x·j = Lx`, carrying the skew-Hermitian form `b(x, y) − J⁻¹ j b(Lx, y)`. Show that the form is nondegenerate and compatible with rescaling the trivialisation. Every input is now in place, including the quaternion rescaling isomorphisms [`TauCeti.QuaternionAlgebra.normMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SymbolEquiv.html#TauCeti.QuaternionAlgebra.normMulEquiv).
- **The point-level similitude identity (§1.7)** — prove `L ∘ ⋀²g = (ν²/det g)·(⋀²g ∘ L)` for an `E`-linear similitude `g` of any sesquilinear form. The lemmas on precomposing the form with an endomorphism are available.
- **The discriminant class (§1.1)** — identify the class of a nonzero Hermitian volume in `F^×/N(E^×)` with the discriminant of the form.
- **The similitude groups and exceptional maps (§§1.2, 1.7–1.8)** — the group functors `GU_E(U)`, `GSU_E(U)` and `GU_B(X)°`, the identity `N(det g) = ν^n`, the isogeny with kernel `Res_{E/F}μ₂`, and the projective isomorphism. These need ReductiveGroups Layers 3 and 6 and RepresentationTheory/SpinRepresentations Layer 6.
- **The block restrictions (Layer 2)** — the two-plane decomposition `⋀²U = W ⊕ W₀` and the quaternion tensor model. Both wait on §1.6.
