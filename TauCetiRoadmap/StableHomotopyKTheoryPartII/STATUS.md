<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Weyl weights and W-invariants of the cyclic Tate ring, the spectral Tate coefficient comparison for HF_p and HZ, and the Greenlees-tower spectral sequence (§1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"uniform direct sums in §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"065ed08982e9e23838b8dbd8774846d0730ffc8edcd8b87df8ffd9b4af787bf8","roadmap":"StableHomotopyKTheoryPartII","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two algebraic entry points are in place. The first is the algebra of §1.1, now covering both odd primes and p = 2: the Tate cohomology ring of a finite cyclic group with the roadmap's normalized generators. The second is the pro-constancy lemma of §3.1. Layers 1 and 3 are therefore partial. The tree has no Steenrod algebra, Singer construction, Greenlees tower or Tate construction on spectra, so nothing spectral has begun: no Segal theorem, Frobenius comparison or free-loop result.

### Named results

- **Two-periodicity of Tate cohomology with ℤ/n coefficients**: for a cyclic group of order n, cup product with the periodicity class u is a bijection from each Tate group to the one two degrees up, so its inverse t exists ([cupMul_zmodPeriodicityClass_bijective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.cupMul_zmodPeriodicityClass_bijective)).
- **The Bockstein normalization of §1.1**: βb = u and βe = 1, which fixes the sign of the Bockstein coefficients in §6.2 ([bockstein_zmodCharacterClass](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.bockstein_zmodCharacterClass), [bockstein_zmodNormKernelClass](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.bockstein_zmodNormKernelClass)).
- **The mod-two Tate ring is a Laurent ring**: for a group of order two, b² = u = βb, and Tate cohomology with 𝔽₂ coefficients is 𝔽₂[s^(±1)] with |s| = −1. Here b = s⁻¹, and multiplication by b shifts degree bijectively ([modTwoCoeff_cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ModTwo.html#TauCeti.TateCohomology.modTwoCoeff_cupMul), [cupMul_zmodCharacterClass_self_of_card_eq_two](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ModTwo.html#TauCeti.TateCohomology.cupMul_zmodCharacterClass_self_of_card_eq_two)).
- **Integral Tate cohomology of a cyclic group**: ℤ/|G| in even degrees and zero in odd degrees, which is the additive half of §1.1's statement for Hℤ ([tateCohomologyTrivialIntLinearEquivEven](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/CyclicTrivial.html#Rep.FiniteCyclicGroup.tateCohomologyTrivialIntLinearEquivEven), [subsingleton_tateCohomology_trivial_int_of_odd](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/CyclicTrivial.html#Rep.FiniteCyclicGroup.subsingleton_tateCohomology_trivial_int_of_odd)).
- **Pro-constancy of finite systems with finite limit**: a cofiltered diagram of finite sets or finite groups whose limit is finite is isomorphic, as a pro-object, to the constant pro-object on that limit. No surjectivity is assumed on the transition maps. This is Nikolaus–Scholze Lemma III.1.8 ([isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite)).

### Notable definitions and infrastructure

- **The Tate cohomology ring with algebra coefficients**: the cup product followed by multiplication of coefficients. It is associative, unital and graded-commutative, and every relation of §1.1 is stated in it ([cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/RingCoefficients.html#TauCeti.TateCohomology.cupMul)).
- **The Bockstein on Tate cohomology**: the connecting map of 0 → ℤ/n → ℤ/n² → ℤ/n → 0. Layer 6 will need it for its βP^i components ([bockstein](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Bockstein.html#TauCeti.TateCohomology.bockstein)).
- **The pro-isomorphism criterion**: a constant pro-object maps isomorphically to a cofiltered diagram exactly when some leg of the cone has a retraction that inverts the legs up to transition maps. ([isIso_lift_mapCone_iff](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Hom.html#TauCeti.Pro.isIso_lift_mapCone_iff)).

### Roadmap coverage

- **Layer 1 (partial).** The ring structure of §1.1 is done for cyclic groups of any order n. That covers the additive groups, the generators b, u, t and e, the relations βb = u, βe = 1 and t⁻¹e = b, and two-periodicity, at both primes: b² = e² = 0 at odd n, and the Laurent description with b² = βb at order two. The integral groups are done too. Three things are missing: the Weyl action of W = 𝔽_p^× with its weights and invariants, the comparison with the spectral Tate coefficients of H𝔽_p and Hℤ, and all of §1.2.
- **Layer 3 (partial).** §3.1 is done for sets and finite groups, except its uniform statement about direct sums. §§3.2–3.4 have nothing yet.
- **Layers 2 and 4–8 (untouched).** The tree has nothing for Singer modules, continuous cohomology of towers, inverse-limit Adams spectral sequences, Steenrod operations, power operations on E∞ rings, representation spheres, KU or spherical Witt vectors.

## The frontier

- **Weyl weights on the cyclic Tate ring (§1.1)**: what remains is the action of a ∈ 𝔽_p^× on b, u, t and e, the statement that t has weight a and e weight zero, and the invariants 𝔽_p[t^(±(p−1))]⊗Λ(e). Every generator and relation these statements need is now in place at every prime.
- **Uniform direct sums in §3.1**: a direct sum of copies of one pro-abelian-group comparison stays pro-constant, because a single index works for every copy. §3.3 needs this for vector spaces of uncountable dimension.
- **The Greenlees-tower homological Tate spectral sequence (§1.2)**: continuous mod-p homology of a Tate construction, with strong convergence and a multiplicative structure. It depends on the spectral Tate machinery that KTheoryFiniteLocalFields and BordismFormalGroups supply.
- **Singer construction and finite-type Segal (Layer 2)**: the algebraic Singer module R₊(M) and its Tor-equivalence come first. Both need the Steenrod algebra from TangentialBordism.
- **The bounded-below generalized Segal conjecture (§3.4)**: the first summit. It needs truncated Tate functors (§3.2), the case of H𝔽_p for vector spaces of arbitrary dimension (§3.3), and finite-type Segal.
