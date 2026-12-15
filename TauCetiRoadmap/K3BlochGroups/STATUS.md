<!--tauceti-status:v1 {"roadmap":"K3BlochGroups","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Steinberg plus space and the identification of K3(A) with third homology of the stable Steinberg group","state":"untouched"},{"id":"Layer 2","remaining":"injectivity of the Milnor map and the indecomposable quotient K3ind(F)","state":"untouched"},{"id":"Layer 3","remaining":"lecture obstruction (3.10), generic/curve/older presentations (3.11-3.13), B_new and convention maps (3.15-3.16), certificates, invert-2 statements","state":"partial"},{"id":"Layer 4","remaining":"configuration hyperhomology (4.1) onward: the Suslin map, the infinite-field Suslin sequence, rigidity and the Bloch-Wigner sequences","state":"partial"},{"id":"Layer 5","remaining":"finite-field indecomposables, the finite cross-ratio homomorphism and the finite Bloch sequence","state":"untouched"},{"id":"Layer 6","remaining":"five-term equality certificates, boundary certificates and coefficient comparisons","state":"untouched"}],"readme_sha":"ae65baded3a896267b01283d088c623c5748e2c54ec13eedf78369a8313eaa43","roadmap":"K3BlochGroups","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: K3BlochGroups

This file documents the status of the K3BlochGroups roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 3 is in place. That covers the Bloch group over every commutative ring, Matsumoto exactness over fields, the full small-field table, the exterior Bloch group, the lecture kernel and the refined cross-ratio. Still open in Layer 3 are the published CGZ conventions, the lecture obstruction and the generic and curve presentations. Layer 4 has only its configuration complex. Layers 1, 2, 5 and 6, which cover homological K₃, the indecomposable quotient, finite fields and finite witnesses, have not begun.

### Named results

- **Matsumoto exactness of the Bloch boundary**: for every field F, the cokernel of ∂ : P(F) → antisymSquare ℤ (Additive Fˣ) is [Matsumoto's symbol presentation of K₂(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Matsumoto.html#TauCeti.preBloch.quotientRangeBoundaryEquiv). With [exactness at P](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Basic.html#TauCeti.blochGroup.exact_subtype_boundary), this gives 0 → B(F) → P(F) → antisymSquare → K₂(F) → 0.
- **Bloch groups of the small fields**: computed directly from the presentation. B(𝔽₂) = 0, B(𝔽₃) ≅ ℤ, B(𝔽₄) = P(𝔽₄) ≅ ℤ/5, [B(𝔽₅) ≅ ℤ/3](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/SmallField.html#TauCeti.blochGroupZModFiveEquiv) inside P(𝔽₅) ≅ ℤ/6, and B(𝔽₇) ≅ ℤ/4 inside P(𝔽₇) ≅ ℤ/8. 𝔽₃ shows that the |F| ≥ 4 hypotheses on the torsion identities cannot be dropped.
- **The exterior Bloch group modulo the Bloch group**: for a field F, B̃(F)/B(F) is [isomorphic to the classes a ∈ Fˣ/Fˣ² with {−1, a} = 0 in K₂(F)](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Exterior.html#TauCeti.exteriorBlochGroup.quotientBlochGroupEquiv). This measures exactly what is lost by taking the boundary into the exterior square.
- **Suslin's torsion class has order dividing six**: over a field with at least four elements, c = [x] + [1 − x] is a Bloch element with [6c = 0](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/InversionSymbol.html#TauCeti.six_nsmul_blochC). This goes through [3c = ⟨−1⟩](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/InversionSymbol.html#TauCeti.three_nsmul_blochC).
- **Ordered configurations resolve the trivial module**: for an infinite G-set, the augmentation of the complex of injective words [is a quasi-isomorphism onto k](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/ConfigurationComplex.html#TauCeti.configurationComplex.quasiIso_εToSingle₀) (Weibel VI.5.5.1). For finite sets, the [Farmer–Kerz theorem](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/ConfigurationComplex.html#TauCeti.augmentedConfigurationComplex_exactAt) gives exactness.

### Notable definitions and infrastructure

- The [Bloch group](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/Basic.html#TauCeti.blochGroup) is the kernel of the boundary into the [antisymmetric tensor cokernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/AntisymSquare.html#TauCeti.antisymSquare), not into the exterior square. That keeps the 2-torsion behind B(𝔽₅) ≅ ℤ/3, and makes the convention comparisons of §§3.8–3.16 meaningful.
- Hutchinson's [refined pre-Bloch module](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/RefinedPreBloch.html#TauCeti.refinedPreBloch) and the [refined cross-ratio](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/RefinedCrossRatio.html#TauCeti.refinedCrossRatio) carry square-class coefficients. The cross-ratio is SL₂-invariant and satisfies the refined five-term relation. Together they are the input for the finite-field refined edge map of Layer 5.
- The [negative-unit tensor target](https://taucetiproject.org/docs/TauCeti/RingTheory/BlochGroup/NegUnitTensor.html#TauCeti.negUnitTensor) of Calegari–Garoufalidis–Zagier comes with its kernel identified as the boundary image of the inversion symbols. With the exterior Bloch group, it supplies both inputs to the published CGZ groups.

### Roadmap coverage

Layer 3 is partial.
- Done: §3.2 (cross-ratio), §§3.4–3.6 (presentation, boundary with Matsumoto exactness, torsion), §3.7 (small fields), §3.8 (exterior Bloch group and its exact sequence), §3.9 (lecture kernel, which is built over every commutative ring) and §3.14 (negative-unit target).
- Nearly done: §3.17 lacks only the coinvariant statements after inverting 2, and §3.3 lacks only the five-term certificates.
- Partly done: §3.1 lacks the comparison when 2 is invertible, the coinvariant and product descriptions, and the general cyclic computations. Only antisymSquare of 𝔽₃ˣ is computed.
- Untouched: §3.10 (lecture obstruction), §§3.11–3.13 (generic, curve and older projective presentations) and §§3.15–3.16 (B_new and the convention maps).

Layer 4 is partial: §4.0 is done, and §§4.1–4.22 are untouched. Layers 1, 2, 5 and 6 are untouched.

## The frontier

- **The lecture obstruction (§3.10)**: the map o : B(F) → E/L, the exact sequence 0 → K_raw → B_raw → B(F) → E/L → 0, and 6·(E/L) = 0 for |F| ≥ 4. The lecture kernel and its injection B_raw/K_raw → B are now in place.
- **Published CGZ conventions (§§3.13, 3.15–3.16)**: B_old, B_new, and κ_new : B(F) → B_new(F) with kernel B ∩ H. All of their inputs (B̃, the negative-unit target and its kernel identification) exist.
- **Group-module hyperhomology (§4.1)**: the tree now has [group hyperhomology](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology.html#HomologicalComplex.groupHyperhomology) of complexes of representations, with its spectral sequence. What remains is the bounded-below reindexing, the specialisation to the configuration complex, and its identification with Hₙ(G, ℤ) for infinite X.
- **Layer 3 loose ends**: the refined statements after inverting 2 (§3.17), the five-term certificates (§3.3), and the remaining antisymSquare comparisons (§3.1).
- **Homological K₃ (Layer 1)**: the Steinberg plus space and K₃(A) ≅ H₃(St(A)). No plus construction appears in the tree, so this still waits on the plus-construction suppliers.
