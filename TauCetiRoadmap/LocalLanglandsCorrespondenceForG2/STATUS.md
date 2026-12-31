<!--tauceti-status:v1 {"roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Griess without a fixed vector and three of its forms; §0.2 parameter statements; spin7_not_acceptable; §0.1 parameter forms; §§0.3–0.7, 0.9, 0.10","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 labelling of M₃(F), D₁, D₂ by μ₃-characters via Kottwitz; A₂ packets §§4.2–4.5","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"2c80f388d0ec609e726f58de9b0f535650e0356a849a871b3b8e2130f53b8c19","roadmap":"LocalLanglandsCorrespondenceForG2","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: LocalLanglandsCorrespondenceForG2

This file documents the status of the LocalLanglandsCorrespondenceForG2 roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun. Griess's conjugacy theorem is proved when v ∘ ρ has a nonzero fixed vector, and its semisimple form is proved directly, but the general theorem is not. The group theory of §0.2 is now complete, including the centralizers that give S_φ ≅ μ₃ or S₃, though none of its statements about parameters is. Layers 1–10 are untouched. The one exception is a class-field-theory input to §4.1, the classification of central simple algebras over a local field, which is now in place.

### Named results

- **Griess's theorem with a fixed vector**: over an algebraically closed field in which 2 ≠ 0, if v ∘ ρ is semisimple and fixes a nonzero imaginary octonion, then ρ′ is conjugate to ρ in Aut(𝕆) exactly when v ∘ ρ ≅ v ∘ ρ′ ([`TauCeti.Octonion.exists_conj_eq_iff_of_invariants_imaginaryRep_ne_bot`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Griess.html#TauCeti.Octonion.exists_conj_eq_iff_of_invariants_imaginaryRep_ne_bot)).
- **Conjugacy of semisimple G₂ elements**: two semisimple automorphisms of the octonions are conjugate exactly when they have the same characteristic polynomial on the imaginary octonions. This is the third form of Griess's theorem in §0.0, proved without the theorem ([`TauCeti.Octonion.isConj_iff_charpoly_restrictImaginary_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Semisimple.html#TauCeti.Octonion.isConj_iff_charpoly_restrictImaginary_eq)).
- **Centralizers of irreducible A₂ homomorphisms**: over an algebraically closed field, if τ : Γ → SL₃ has irreducible standard representation, its centralizer in G₂ is μ₃ when τ is not self-dual ([`TauCeti.Octonion.centralizer_range_specialLinearAut_comp_of_isEmpty_equiv_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizer_range_specialLinearAut_comp_of_isEmpty_equiv_dual)) and μ₃ ⋊ C₂ ≅ S₃ when it is ([`TauCeti.Octonion.centralizerRangeSpecialLinearAutCompEquivOfNotMem`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizerRangeSpecialLinearAutCompEquivOfNotMem)). This is the group-level content of the S_φ computation in §0.2.
- **Stabilizers of nonisotropic imaginary octonions**: the stabilizer in Aut(𝕆) of an imaginary octonion of nonzero norm is a conjugate of the long-root SL₃ ([`TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Idempotent.html#TauCeti.Octonion.exists_stabilizer_eq_map_range_specialLinearAut_of_norm_ne_zero)).
- **Determination up to duality by ρ ⊕ ρ∨**: a representation of dimension at most three with trivial determinant is determined up to duality by its sum with its dual ([`Representation.nonempty_prod_dual_equiv_prod_dual_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/DualSum.html#Representation.nonempty_prod_dual_equiv_prod_dual_iff)). This is the injectivity-modulo-duality comparison of §0.2.

### Notable definitions and infrastructure

- **v restricted to the long-root SL₃**: as a representation, the imaginary octonions are 1 ⊕ Std ⊕ Std∨ ([`TauCeti.Octonion.imaginaryRepSpecialLinearAutEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Griess.html#TauCeti.Octonion.imaginaryRepSpecialLinearAutEquiv)). It drives both the fixed-vector case of Griess and the centralizer computation.
- **The splitting of the octonion representation**: it is the trivial line plus v ∘ ρ ([`TauCeti.Octonion.octonionRepEquivProd`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Representation.html#TauCeti.Octonion.octonionRepEquivProd)).
- **The model of Spin₇(ℂ)**: [`TauCeti.sumSquaresSeven`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Complex/Seven.html#TauCeti.sumSquaresSeven). Every nondegenerate seven-dimensional complex form gives an isomorphic Spin group, and the centre is {±1}. These are the API items of §0.8.

### Roadmap coverage

Layer 0 is partial.

- **§0.0:** the API is done and so is the fixed-vector case. The case without a fixed vector is missing, so there is no `griess_conjugacy`. Of its four derived forms only the semisimple one is present.
- **§0.2:** the group theory is done. That covers the stabilizer, [the normalizer of the long-root SL₃](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Normalizer.html#TauCeti.Octonion.normalizer_range_specialLinearAut_eq_range_specialLinearSemidirectAut), the 1 ⊕ τ ⊕ τ∨ comparison, and the centralizers of SL₃, SO₃ and irreducible A₂ homomorphisms. None of the statements about parameters is present.
- **§0.1:** only the SL₃ restriction of v is present. **§0.8:** the API is done, but the theorem is not.
- **§§0.3–0.7, 0.9, 0.10:** searches for spin detection, weak equivalence, Chenevier's criteria and `spin7_not_acceptable` found nothing.

Layers 1–10 are untouched. For §4.1, [central simple algebras over a nonarchimedean local field are classified by degree and invariant](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/CentralSimple/Classification.html#TauCeti.CSA.nonempty_algEquiv_iff_deg_eq_and_invMap_eq). This is an input to §4.1, not one of its milestones. Searches for octonion algebras over number fields, the spin transfer, Kret–Shin parameters and Xu's packets found nothing.

## The frontier

- **Griess's theorem in general (§0.0)**: only the case where v ∘ ρ has no nonzero fixed vector remains. After that come three derived forms: transport to fields isomorphic to ℂ, acceptability, and the Weil–Deligne form, which gives standard injectivity (§0.4).
- **Detection of discrete A₂ parameters (§0.2)**: every group-level ingredient is proved. What remains:
  - identify the long-root SL₃ with j(SL₃) of ExceptionalThetaCorrespondencesForG2;
  - restate the centralizer and duality results for Weil–Deligne parameters, which gives S_φ ≅ μ₃ or S₃ and injectivity modulo duality;
  - prove the pole criterion, which needs the L-factors of EndoscopicTransferAndUnitaryTraceComparison §10.1.
- **Spin₇ is unacceptable (§0.8)**: the μ₄ × μ₄ example and its local form on the Weil group remain.
- **Branching (§0.1)**: the spin restrictions through G₂, SL₄ and Spin₇ → Spin₈ remain, as does the transport of all four restrictions to Weil–Deligne parameters. These depend on ClassicalGroups and SpinRepresentations.
- **Cubic inner forms (§4.1)**: the degree-three classification is available. What remains is to label M₃(F), D₁ and D₂ by characters of μ₃ through the Kottwitz pairing, and to state the Jacquet–Langlands compatibilities, which come from other roadmaps.
