<!--tauceti-status:v1 {"roadmap":"K3BlochGroups","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steinberg plus space and the identification of K3(A) with third homology of the stable Steinberg group","state":"untouched"},{"id":"Layer 2","remaining":"injectivity of the Milnor map and the indecomposable quotient K3ind(F)","state":"untouched"},{"id":"Layer 3","remaining":"B_new = (B+H)/H, B_old and kappa_new (3.13, 3.15-3.16), generic/curve presentations (3.11-3.12), certificates, invert-2 statements","state":"partial"},{"id":"Layer 4","remaining":"bounded-below reindexing in 4.1, then 4.2 onward: the Suslin map, the infinite-field Suslin sequence, rigidity and the Bloch-Wigner sequences","state":"partial"},{"id":"Layer 5","remaining":"finite-field indecomposables, the finite cross-ratio homomorphism and the finite Bloch sequence","state":"untouched"},{"id":"Layer 6","remaining":"five-term equality certificates, boundary certificates and coefficient comparisons","state":"untouched"}],"readme_sha":"ae65baded3a896267b01283d088c623c5748e2c54ec13eedf78369a8313eaa43","roadmap":"K3BlochGroups","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: K3BlochGroups

This file documents the status of the K3BlochGroups roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 3 is done. That covers the Bloch group over every commutative ring, Matsumoto exactness, the small-field table, the exterior Bloch group, and the lecture kernel together with its obstruction. B_new is defined. Still open in Layer 3 are the remaining CGZ conventions and the generic and curve presentations. Layer 4 has its configuration complex and the configuration case of group hyperhomology. Layers 1, 2, 5 and 6 have not begun.

### Named results

- **Matsumoto exactness of the Bloch boundary**: for every field F, the cokernel of ∂ : P(F) → antisymSquare ℤ (Additive Fˣ) is [Matsumoto's presentation of K₂(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Matsumoto.html#TauCeti.preBloch.quotientRangeBoundaryEquiv). With [exactness at P](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Basic.html#TauCeti.blochGroup.exact_subtype_boundary), this gives 0 → B(F) → P(F) → antisymSquare → K₂(F) → 0.
- **The lecture-cycle exact sequence**: the [lecture obstruction](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/LectureKernel.html#TauCeti.lectureObstruction) o : B → E/L is surjective, and [its kernel is the image of the lecture kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/LectureKernel.html#TauCeti.lectureObstruction_exact). So 0 → K_raw → B_raw → B → E/L → 0 is exact, and over every field E/L is [killed by six](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/LectureKernel.html#TauCeti.lectureObstruction.six_nsmul_eq_zero).
- **Bloch groups of the small fields**: B(𝔽₂) = 0, B(𝔽₃) ≅ ℤ, B(𝔽₄) = P(𝔽₄) ≅ ℤ/5, [B(𝔽₅) ≅ ℤ/3](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/SmallField.html#TauCeti.blochGroupZModFiveEquiv) and B(𝔽₇) ≅ ℤ/4, all computed from the presentation. 𝔽₃ shows that the |F| ≥ 4 hypotheses cannot be dropped.
- **Suslin's torsion class has order dividing six**: over a field with at least four elements, c = [x] + [1 − x] satisfies [6c = 0](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/InversionSymbol.html#TauCeti.six_nsmul_blochC), by way of 3c = ⟨−1⟩.
- **Ordered configurations compute group homology**: for an infinite G-set X, the complex of injective words [resolves the trivial module](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/ConfigurationComplex.html#TauCeti.configurationComplex.quasiIso_εToSingle₀) (Weibel VI.5.5.1), and its augmentation [identifies Hₙ(G; C_*(X)) with Hₙ(G, k)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Configuration.html#TauCeti.configurationComplex.isIso_groupHyperhomologyAugmentation) (VI.5.5.2).

### Notable definitions and infrastructure

- The [Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Basic.html#TauCeti.blochGroup) is the kernel of the boundary into the [antisymmetric tensor cokernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/AntisymSquare.html#TauCeti.antisymSquare), not the exterior square. This keeps the 2-torsion that the convention comparisons of §§3.8–3.16 are about.
- The [modified Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/ModifiedBloch.html#TauCeti.modifiedBlochGroup) B_new of Calegari–Garoufalidis–Zagier is built on the [negative-unit tensor target](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/NegUnitTensor.html#TauCeti.negUnitTensor) and the extended pre-Bloch group. It has a universal property, and its boundary is compatible with the Bloch boundary on P(F). It is the source of the convention maps of §3.16.
- [Group hyperhomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Basic.html#HomologicalComplex.groupHyperhomology) of complexes of representations comes with its spectral sequence and [change-of-group maps](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Functoriality.html#MonoidHom.groupHyperhomologyMap). It is invariant under quasi-isomorphism and has a [natural map to the homology of coinvariants](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Coinvariants.html#HomologicalComplex.groupHyperhomologyToCoinvariants). These are the tools the Suslin-sequence spectral arguments of Layer 4 run on.

### Roadmap coverage

**Layer 3 is partial.**
- Done: §3.2, §§3.4–3.10 and §3.14. These cover the cross-ratio, the presentation, Matsumoto exactness, torsion, the small fields, the exterior Bloch group, the lecture kernel and obstruction, and the negative-unit target.
- Nearly done: §3.3 lacks only the five-term certificates, and §3.17 lacks only the coinvariant statements after inverting 2. §3.15 has B_new and its universal property, but not the identification B_new ≅ (B + H)/H for |F| ≥ 4 or its small-field checks.
- Partly done: §3.1 lacks the comparison when 2 is invertible and the cyclic computations.
- Untouched: §§3.11–3.13, the generic, curve and older B_old presentations, and §3.16, the convention maps.

**Layer 4 is partial.** §4.0 is done. §4.1 is done except for the bounded-below reindexing. §§4.2–4.22 are untouched.

**Layers 1, 2, 5 and 6 are untouched.**

## The frontier

- **CGZ convention maps (§§3.13, 3.15–3.16)**: the description B_new ≅ (B + H)/H for |F| ≥ 4, the older group B_old, and κ_new : B → B_new with kernel B ∩ H. All of their inputs, including B_new itself, are now in the tree.
- **Bounded-below hyperhomology (§4.1)**: reindexing complexes that vanish below b, together with the sign comparisons between total-complex conventions. Nothing in the tree does this yet.
- **Independent-vector chains (§4.2)**: the complexes Cⁿ,ᵐ with their lower-block action and acyclicity over infinite fields. The tree has the related unimodular frame complex of Rⁿ, with [acyclicity over semilocal rings with infinite residue fields](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.frameSystem_chainComplex_exactAt_of_lt), which may serve as a supplier.
- **Layer 3 loose ends**: the generic and curve presentations (§§3.11–3.12), the refined statements after inverting 2 (§3.17), the five-term certificates (§3.3), and the isomorphism of B_raw/K_raw with B after inverting 6.
- **Homological K₃ (Layer 1)**: the Steinberg plus space and K₃(A) ≅ H₃(St(A)). Steinberg groups exist in the tree, but no plus construction does, so this still waits on that supplier.
