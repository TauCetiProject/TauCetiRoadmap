<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spectral Tate coefficient comparison for HF_p and HZ, the invariant subring packaged as a ring, and the Greenlees-tower spectral sequence (§1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"uniform direct sums in §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"065ed08982e9e23838b8dbd8774846d0730ffc8edcd8b87df8ffd9b4af787bf8","roadmap":"StableHomotopyKTheoryPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic half of §1.1 is now essentially complete at every prime. That covers the Tate cohomology ring of a finite cyclic group with the roadmap's normalized generators, its Laurent and Laurent–exterior descriptions, and the Weyl weights and invariant classes. §3.1's pro-constancy lemma and its limit-theoretic consequences are also in place. Layers 1 and 3 are partial. Nothing spectral has begun: the tree has no Steenrod algebra, Singer construction, Greenlees tower or Tate construction on spectra.

### Named results

- **Two-periodicity of Tate cohomology with ℤ/n coefficients** — for a cyclic group of order n, cup product with the periodicity class u is a bijection onto the Tate group two degrees up, so its inverse t exists ([cupMul_zmodPeriodicityClass_bijective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.cupMul_zmodPeriodicityClass_bijective)).
- **The Weyl action on cyclic Tate cohomology** — the automorphism g ↦ g^c acts on Ĥʳ with trivial coefficients by c^(−⌈r/2⌉), so t has weight c, b and u weight c⁻¹, and e weight one ([map_trivial_eq_nsmul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/Automorphism.html#TauCeti.TateCohomology.map_trivial_eq_nsmul), [map_zmodPeriodicityClassInv](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/Automorphism.html#TauCeti.TateCohomology.map_zmodPeriodicityClassInv)).
- **The Bockstein normalization of §1.1** — βb = u and βe = 1, which fixes the sign of the Bockstein coefficients in §6.2 ([bockstein_zmodNormKernelClass](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ZModCoefficients.html#TauCeti.TateCohomology.bockstein_zmodNormKernelClass)).
- **The Tate ring in coordinates** — at order two it is the Laurent ring 𝔽₂[s^(±1)] with b² = u. At odd order every class is a unique multiple of a monomial in t and e, products with even classes multiply coefficients, and odd classes multiply to zero ([modTwoCoeff_cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/ModTwo.html#TauCeti.TateCohomology.modTwoCoeff_cupMul), [zmodCoeff_cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/LaurentExterior.html#TauCeti.TateCohomology.zmodCoeff_cupMul)).
- **Pro-constancy of finite systems with finite limit** — a cofiltered diagram of finite sets or finite groups with finite limit is pro-isomorphic to the constant pro-object on that limit, with no surjectivity assumed. This is Nikolaus–Scholze Lemma III.1.8 ([isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite)).

### Notable definitions and infrastructure

- **The Tate cohomology ring with algebra coefficients** — the cup product followed by multiplication of coefficients. It is associative, unital and graded-commutative, and every relation of §1.1 is stated in it ([cupMul](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/RingCoefficients.html#TauCeti.TateCohomology.cupMul)).
- **The Bockstein on Tate cohomology** — the connecting map of 0 → ℤ/n → ℤ/n² → ℤ/n → 0, which Layer 6 will need for its βP^i components ([bockstein](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Bockstein.html#TauCeti.TateCohomology.bockstein)).
- **Pro-constant limits are absolute** — a pro-constant cone stays a limit under every functor, and a pro-constant tower of modules has vanishing lim¹. This is the Milnor-sequence step that §3.3 uses after pro-constancy ([isLimitMapConeOfIsIsoLiftMapCone](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Const/Limit.html#TauCeti.Pro.isLimitMapConeOfIsIsoLiftMapCone), [subsingleton_limOne_of_isIso_lift_mapCone](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/ProConstant.html#TauCeti.ModuleTower.subsingleton_limOne_of_isIso_lift_mapCone)).

### Roadmap coverage

- **Layer 1 (partial).** The group-cohomological content of §1.1 is done for cyclic groups at every prime. That covers the additive groups (including the integral ones), the generators and their relations, two-periodicity, the ring descriptions at p = 2 and at odd p, the Weyl weights, and the invariant classes, which the tree describes [degree by degree for groups of prime order](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/Automorphism.html#TauCeti.TateCohomology.forall_map_trivial_eq_self_iff). Three things are missing: the comparison with the spectral Tate coefficients of H𝔽_p and Hℤ, the Steenrod-algebra conventions in the layer's preamble, and all of §1.2.
- **Layer 3 (partial).** §3.1 is done for sets and finite groups, except its uniform statement about direct sums, and the lim¹ step that §3.3 needs is available. §§3.2–3.4 have nothing yet.
- **Layers 2 and 4–8 (untouched).** The tree has nothing for Singer modules, continuous cohomology of towers, inverse-limit Adams spectral sequences, Steenrod operations, power operations on E∞ rings, representation spheres, KU or spherical Witt vectors.

## The frontier

- **Uniform direct sums in §3.1**: what remains is that a direct sum of copies of one pro-abelian-group comparison stays pro-constant, because a single index works for every copy. §3.3 needs this for vector spaces of uncountable dimension. No such statement turns up in the tree.
- **The invariant subring as a ring (§1.1)**: the weights and the invariant classes in each degree are in place. What remains is packaging them as 𝔽_p[t^(±(p−1))]⊗Λ(e), with integral invariants in degrees divisible by 2(p−1). This is bookkeeping on existing results.
- **Spectral Tate coefficients of H𝔽_p and Hℤ (§1.1)**: the comparison between these and the algebraic ring above. It needs the Eilenberg–MacLane Tate comparison that KTheoryFiniteLocalFields §4.5 supplies.
- **The Greenlees-tower homological Tate spectral sequence (§1.2)**: continuous mod-p homology of a Tate construction, with strong convergence and multiplicative structure. It depends on the spectral Tate machinery of KTheoryFiniteLocalFields and BordismFormalGroups.
- **Singer construction and finite-type Segal (Layer 2)**: the algebraic Singer module R₊(M) and its Tor-equivalence come first. Both need the Steenrod algebra from TangentialBordism, and the bounded-below Segal summit (§3.4) waits on them together with §§3.2–3.3.
