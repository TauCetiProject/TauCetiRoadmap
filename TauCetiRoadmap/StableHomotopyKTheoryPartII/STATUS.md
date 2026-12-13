<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Weyl weights and W-invariants, the p = 2 relation b² = βb, the spectral coefficient comparison, and the Greenlees-tower spectral sequence (§1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"uniform direct sums in §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"3c7a34f5b42bae8f8d4c92c82021bf180c6bf1b5bb82290873eb0a14380e8770","roadmap":"StableHomotopyKTheoryPartII","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two algebraic entry points are in place. One is the algebra of §1.1: the Tate cohomology ring of a finite cyclic group, with the roadmap's normalized generators. The other is the pro-constancy lemma of §3.1. Layers 1 and 3 are therefore partial. A search of the tree turns up no Steenrod algebra, Singer construction, Adams spectral sequence, Tate construction on spectra or KU, so nothing spectral has begun: no Segal theorem in any form, no Frobenius comparison and no free-loop result.

### Named results

- **Two-periodicity of Tate cohomology with ℤ/n coefficients**: for a cyclic group of order n, cup product with the periodicity class u is a bijection from each Tate group to the one two degrees up, in every integer degree. Its inverse t exists for this reason ([cupMul_zmodPeriodicityClass_bijective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.cupMul_zmodPeriodicityClass_bijective)).
- **The Bockstein normalization of §1.1**: βb = u and βe = 1, where b is the character sending the chosen generator to 1 and e = b·t. This is the sign convention that fixes the Bockstein coefficients in §6.2 ([bockstein_zmodNormKernelClass](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.bockstein_zmodNormKernelClass), [bockstein_zmodCharacterClass](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.bockstein_zmodCharacterClass)).
- **Integral Tate cohomology of a cyclic group**: it is ℤ/|G| in every even degree and zero in every odd degree, the additive half of §1.1's statement for Hℤ ([tateCohomologyTrivialIntLinearEquivEven](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/CyclicTrivial.html#Rep.FiniteCyclicGroup.tateCohomologyTrivialIntLinearEquivEven), [subsingleton_tateCohomology_trivial_int_of_odd](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/CyclicTrivial.html#Rep.FiniteCyclicGroup.subsingleton_tateCohomology_trivial_int_of_odd)).
- **Pro-constancy of finite systems with finite limit**: a cofiltered diagram of finite sets or finite groups with finite limit is isomorphic, as a pro-object, to the constant one on its limit. No surjectivity is assumed. This is Nikolaus–Scholze Lemma III.1.8 ([isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite), [the group version](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite_grpCat)).
- **The pro-isomorphism criterion**: the comparison from a constant pro-object to a cofiltered diagram is an isomorphism exactly when some leg has a retraction that inverts the legs up to transitions ([isIso_lift_mapCone_iff](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Hom.html#TauCeti.Pro.isIso_lift_mapCone_iff)).

### Notable definitions and infrastructure

- **The Tate cohomology ring with algebra coefficients**: the cup product followed by multiplication of coefficients. It is associative, unital and graded-commutative, and odd classes square to zero when 2 is invertible. This is the ring in which every §1.1 relation is stated ([cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/RingCoefficients.html#TauCeti.TateCohomology.cupMul)).
- **The Bockstein on Tate cohomology**: the connecting map of 0 → ℤ/n → ℤ/n² → ℤ/n → 0, which Layer 6 will need for its βP^i components ([bockstein](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Bockstein.html#TauCeti.TateCohomology.bockstein)).

### Roadmap coverage

- **Layer 1 (partial).** Most of the algebra of §1.1 is done for C_p and, more generally, for cyclic groups of any order n: the additive groups, the generators b, u, t and e, the relations βb = u, βe = 1, t⁻¹e = b and b² = e² = 0 at odd n, two-periodicity, and the integral groups. Three parts of §1.1 are missing: the Weyl action of W = 𝔽_p^× with its weights and invariants, the p = 2 relation b² = βb, and the comparison with the spectral Tate coefficients of H𝔽_p and Hℤ. §1.2, the Greenlees-tower spectral sequence, has not begun.
- **Layer 3 (partial).** §3.1 is done for sets and finite groups, apart from its uniform statement about direct sums. §§3.2–3.4 have nothing yet.
- **Layers 2 and 4–8 (untouched).** The tree has nothing for Singer modules, continuous cohomology of towers, inverse-limit Adams spectral sequences, power operations on E∞ rings, representation spheres, Steenrod components, KU or free loop spaces. The algebraic Tate diagonal of a ring automorphism exists elsewhere in the tree, but it does not realise any §4 milestone.

## The frontier

- **Weyl weights on the cyclic Tate ring (§1.1)**: the conjugation action of a ∈ 𝔽_p^× on b, u, t and e is still missing. The remaining targets are that t has weight a and e weight zero, that the invariants are 𝔽_p[t^(±(p−1))]⊗Λ(e), and the p = 2 relation b² = βb ≠ 0. The generators and relations these statements need are all in place.
- **Uniform direct sums of the finite-tower comparison (§3.1)**: a direct sum of copies of one pro-abelian-group comparison stays pro-constant because a single index serves every copy. §3.3 needs this for vector spaces of uncountable dimension.
- **The Greenlees-tower homological Tate spectral sequence (§1.2)**: continuous mod-p homology of a Tate construction, with strong convergence and multiplicativity. It depends on the spectral Tate machinery supplied by KTheoryFiniteLocalFields and BordismFormalGroups.
- **Singer construction and finite-type Segal (Layer 2)**: the algebraic Singer module R₊(M) and its Tor-equivalence come first. Both need the Steenrod algebra from TangentialBordism.
- **The bounded-below generalized Segal conjecture (§3.4)**: the first summit. It needs truncated Tate functors (§3.2), the arbitrary-dimensional H𝔽_p case (§3.3) and finite-type Segal.
