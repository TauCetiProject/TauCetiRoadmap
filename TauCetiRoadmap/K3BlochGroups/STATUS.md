<!--tauceti-status:v1 {"roadmap":"K3BlochGroups","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steinberg plus space and the identification of K3(A) with third homology of the stable Steinberg group","state":"untouched"},{"id":"Layer 2","remaining":"injectivity of the Milnor map and the indecomposable quotient K3ind(F)","state":"untouched"},{"id":"Layer 3","remaining":"curve specialization (3.12), five-term certificates (3.3), invert-2 statements (3.17), B_raw/K_raw = B after inverting 6, parts of 3.1","state":"partial"},{"id":"Layer 4","remaining":"bounded-below reindexing (4.1), naturality and H3(M2) sequence for psi (4.12), frame products and connecting maps (4.4-4.8), then 4.13 onward","state":"partial"},{"id":"Layer 5","remaining":"finite-field indecomposables, the finite cross-ratio homomorphism and the finite Bloch sequence","state":"untouched"},{"id":"Layer 6","remaining":"five-term equality certificates, boundary certificates and coefficient comparisons","state":"untouched"}],"readme_sha":"ae65baded3a896267b01283d088c623c5748e2c54ec13eedf78369a8313eaa43","roadmap":"K3BlochGroups","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: K3BlochGroups

This file documents the status of the K3BlochGroups roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is essentially done. What remains there is the curve-specialization presentation, the five-term certificates and a few statements after inverting 2 or 6. In Layer 4 the rank-two picture over infinite fields is in place up to the surjective Bloch map H₃(GL₂(F)) → B(F), but the general-rank Suslin machinery has only begun. Layers 1, 2, 5 and 6 have not begun.

### Named results

- **The rank-two Bloch map is surjective**: for an infinite field F, the edge map of the configuration spectral sequence gives [ψ : H₃(GL₂(F), ℤ) → B(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/RankTwoHomology.html#TauCeti.rankTwoGroupHomologyToBlochGroup), and [every Bloch element is hit](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/RankTwoHomology.html#TauCeti.rankTwoGroupHomologyToBlochGroup_surjective) (Weibel, K-book, Theorem VI.5.7).
- **The pre-Bloch group as configuration homology**: the GL₂(F)-coinvariants of the ordered configurations of ℙ¹(F) have homology ℤ, 0, 0 and, in degree three, [P(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/ConfigurationHomology.html#TauCeti.configurationComplex.coinvariantsHomologyThreeEquivPreBloch), with (0, ∞, 1, x) ↦ [x] (Lemma VI.5.6).
- **Matsumoto exactness of the Bloch boundary**: for every field the cokernel of ∂ : P(F) → antisymSquare is [Matsumoto's K₂(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Matsumoto.html#TauCeti.preBloch.quotientRangeBoundaryEquiv), so 0 → B → P → antisymSquare → K₂ → 0 is exact.
- **The Calegari–Garoufalidis–Zagier comparisons**: for |F| ≥ 3, B_new is [(B + H)/H](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/ModifiedBloch/Comparison.html#TauCeti.modifiedBlochGroup.supQuotientInvSubgroupEquiv), and B_new embeds in the older B_old. The maps B → B_new → B_old have 2-torsion kernels and cokernels once |F| ≥ 4, and they [become isomorphisms after inverting 2](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/ModifiedBloch/Exterior.html#TauCeti.projExteriorBlochGroup.baseChange_ofModifiedBlochGroup_bijective).
- **Goncharov's generic presentation**: over every field, the group with one relation for each five distinct points of ℙ¹ is [the pre-Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/GenericPresentation.html#TauCeti.genericPreBloch.equivPreBloch), with no correction at small fields.

### Notable definitions and infrastructure

- The [Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Basic.html#TauCeti.blochGroup) is the kernel of the boundary into the antisymmetric tensor cokernel rather than the exterior square. This keeps the 2-torsion that all the convention comparisons measure.
- [Group hyperhomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Basic.html#HomologicalComplex.groupHyperhomology) comes with its spectral sequence, change-of-group maps and a [transgression criterion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Transgression.html#HomologicalComplex.mem_range_groupHyperhomologyToCoinvariants_three_iff_of_mem_transgressionThree) for lifting degree-three coinvariant classes. That criterion is how the rank-two d³ was handled without a page-three computation.
- Suslin's [top frame coinvariants](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/TopCoinvariants/Basic.html#TauCeti.topFrameCoinvariants) Sₙ are defined over rings where general position holds, with generators ⟨a₁, …, aₙ⟩, the exchange relation and a [surjection onto Kₙᴹ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/TopCoinvariants/MilnorK.html#TauCeti.topFrameCoinvariantsToMilnorK_surjective). They are the starting point of §§4.4–4.8.

### Roadmap coverage

**Layer 3 is partial, and most of it is done.**
- Done: §3.2, §§3.4–3.11 and §§3.13–3.15. The small-field table now runs through 𝔽₁₁.
- Nearly done: §3.16 lacks only the isomorphism B_raw/K_raw → B after inverting 6; the tree has only that its cokernel is killed by six. §3.3 lacks the five-term certificates, and §3.17 lacks the statements after inverting 2.
- Partly done: §3.1 lacks the comparison with antisymmetric tensors when 2 is invertible, the product formula and most of the cyclic computations.
- Untouched: §3.12, the rational smooth-curve specialization.

**Layer 4 is partial.**
- Done: §4.0 and §4.10. §4.3's scalar acyclicity and split-extension isomorphism appear to be supplied by the tree's [scalar-acyclicity results](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/ScalarAcyclicity.html#TauCeti.groupHomology.isZero_groupHomology_mulAutRepresentation_succ).
- Nearly done: §4.1 lacks bounded-below reindexing. §4.11 has its second page and the d³ chain computation, done through a zigzag. §4.12 has ψ and its surjectivity, but not its naturality, the H₃(M₂) exact sequence or the H₁ and H₂ formulas.
- Partly done: §4.2 has the frame complex only for m = 0, with [acyclicity over semilocal rings with infinite residue fields](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.frameSystem_chainComplex_exactAt_of_lt). §4.4 lacks the products.
- Untouched: §§4.5–4.8 and §§4.13–4.22.

**Layers 1, 2, 5 and 6 are untouched.**

## The frontier

- **Finishing §4.12**: naturality of ψ in the field, the H₃(M₂) → H₃(GL₂) → B → 0 exact sequence, and H₁(GL₂) ≅ Fˣ and H₂(GL₂) ≅ ∧²Fˣ ⊕ K₂(F). With these, the rank-two half of Suslin's sequence is complete.
- **Frame products and connecting maps (§§4.4–4.6)**: the product Sₙ ⊗ Sₘ → Sₙ₊ₘ, the connecting maps δₙ, and the Milnor section θₙ with its retraction. All of them build on the new Sₙ.
- **Independent-vector chains Cⁿ,ᵐ (§4.2)**: the m > 0 complexes with their lower-block action and acyclicity over infinite fields. The affine and column–row frame systems in the tree may supply them.
- **Layer 3 loose ends**: B_raw/K_raw ≅ B after inverting 6, the five-term certificates (§3.3), the statements after inverting 2 (§3.17), and the curve specialization of §3.12. The last needs the smooth-stalk DVR adapter.
- **Homological K₃ (Layer 1)**: the Steinberg plus space and K₃(A) ≅ H₃(St(A)). The tree now has the [notion of a plus construction](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Acyclic/PlusConstruction.html#ContinuousMap.IsPlusConstruction) but no construction of BSt(A)⁺.
