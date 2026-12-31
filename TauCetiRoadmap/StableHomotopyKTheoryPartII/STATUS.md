<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spectral Tate coefficients of HF_p and HZ, the odd-primary Milnor dual, and the Greenlees-tower spectral sequence (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"odd-primary Singer Ext-equivalence, continuous cohomology, inverse-limit Adams SS, and §§2.5–2.7","state":"partial"},{"id":"Layer 3","remaining":"uniform direct sums in §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"everything spectral: §§4.1–4.7 and spherical Witt vectors in §4.8; only the Witt-vector input of §4.8 is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"all of KU; only the algebraic coefficient ring of §7.2, cyclotomic fields with Galois action, is in","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"065ed08982e9e23838b8dbd8774846d0730ffc8edcd8b87df8ffd9b4af787bf8","roadmap":"StableHomotopyKTheoryPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of Layers 1 and 2 is largely done. That covers the cyclic Tate ring with its Weyl action and invariants, the Steenrod algebras, and the Singer construction and its Tor-equivalence at every prime. Layers 3, 4 and 7 have algebraic inputs only. Nothing spectral has begun: there is no Greenlees tower, no Tate construction on spectra, no KU and no Segal theorem.

### Named results

- **The Singer Tor-equivalence** — for every module M over the mod p Steenrod algebra A, at p = 2 and at odd p, the augmentation R₊(M) → M induces isomorphisms on Tor^A(𝔽_p, –) in all homological degrees, with no boundedness assumed. This is Adams–Gunawardena–Miller ([mod 2](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Singer/Tor.html#TauCeti.SingerModule.ModTwo.isIso_balancedTor_map_augmentation), [odd p](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/OddPrime/Singer/Tor.html#TauCeti.SingerModule.OddPrime.isIso_balancedTor_map_augmentation)).
- **The Singer Ext-equivalence at p = 2** — for every graded M and every bounded-below graded N, the augmentation induces bijections Ext^s(M, N) → Ext^s(R₊M, N), by the general [Tor-to-Ext theorem](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/Ext/TorEquivalence.html#TauCeti.GradedModuleCat.isExtEquivFor_of_isIso_balancedTor_map) ([isExtEquivFor_gradedAugmentation](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Singer/Ext.html#TauCeti.SingerModule.ModTwo.isExtEquivFor_gradedAugmentation)).
- **The invariant cyclic Tate ring** — for p odd, the classes of Ĥ*(C; 𝔽_p) fixed by every automorphism of the cyclic group form 𝔽_p[t^(±(p−1))]⊗Λ(e), independently of the generator ([fixedPointsTateRingEquiv](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/GradedRing/Invariants.html#TauCeti.TateCohomology.fixedPointsTateRingEquiv)).
- **The algebraic Tate diagonal** — for C_p permuting tensor factors and an 𝔽_p-vector space V of any dimension, V → Ĥ⁰(C_p; V^⊗p) is bijective, since freely permuted words carry no Tate cohomology ([tateDiagonal_bijective](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/TensorPower/TateDiagonal.html#TauCeti.TateCohomology.tateDiagonal_bijective)).
- **Pro-constancy of finite systems with finite limit** — a cofiltered diagram of finite sets or finite groups with finite limit is pro-isomorphic to the constant pro-object on that limit, with no surjectivity assumed. This is Nikolaus–Scholze III.1.8 ([isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite)).

### Notable definitions and infrastructure

- **Steenrod algebras by generators and relations** — the [mod 2](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Basic.html#TauCeti.ModTwoSteenrodAlgebra) and [odd-primary](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/OddPrime/Basic.html#TauCeti.OddPrimeSteenrodAlgebra) algebras are graded, with Serre–Cartan bases. At p = 2 [Milnor's identification with the dual of 𝔽₂[ξ₁, ξ₂, …]](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/AdmissibleBasis.html#TauCeti.ModTwoSteenrodAlgebra.equivMilnorGradedDual) is in the tree.
- **The Singer construction R₊(M)** — a [single underlying module for every prime](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/Singer/Basic.html#TauCeti.SingerModule) carries Singer's twisted action. At each prime it is an exact functor on graded modules with a natural surjective augmentation, and it preserves flat modules.
- **The finite subalgebras** — the subalgebras generated by the Sq^i with i < 2^n, or by [β and the P^i with i < p^n](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/OddPrime/FiniteSubalgebra.html#TauCeti.OddPrimeSteenrodAlgebra.finiteSubalgebra), are finite and exhaust A. They take the place of the chain A_p(n) in the Tor-equivalence proof.

### Roadmap coverage

- **Layer 1 (partial).** The group-cohomological content of §1.1 is done at every prime. That includes the Weyl group as units, the weights, the invariant ring, and the Hℤ invariants in degrees divisible by 2(p−1). The mod 2 Milnor dual is present, but the odd-primary dual is not. Missing: the comparison with the spectral Tate coefficients of H𝔽_p and Hℤ, and all of §1.2.
- **Layer 2 (partial).** §2.3 is done at both primes. §2.4 is done at p = 2. At odd p its Tor half and degree-zero factorisation are in, but the Ext consequence has not been stated. §§2.1–2.2 and 2.5–2.7 have nothing.
- **Layer 3 (partial).** §3.1 is done except for its uniform direct-sum remark. The lim¹ step for §3.3 and the algebraic mixed-words computation behind §3.2 are in. The spectral §§3.2–3.4 are absent.
- **Layers 4 and 7 (partial, algebraic inputs only).** For §4.8 there is the Galois theory of [W(k)[1/p]](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/FractionRing/Galois.html#TauCeti.WittVector.galEquivResidue). For §7.2 the coefficient ring is in: inverting X, the quotient by (1+X)^(p^r)−1 is [a product of cyclotomic fields](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Quotient/Cyclotomic/PadicField.html#TauCeti.CyclotomicQuotient.quotientEquivPiCyclotomicField), the units act by Galois, and the invariants for r = 1 are ℚ_p. There are no spectra and no KU.
- **Layers 5, 6 and 8 (untouched).**

## The frontier

- **Odd-primary Singer Ext-equivalence (§2.4)**: the odd Tor-equivalence, the graded Singer functor and the general Tor-to-Ext theorem are all present. What remains is the graded Tor statement at odd p, and its combination with them as was done at p = 2.
- **Uniform direct sums in §3.1**: a direct sum of copies of one pro-group comparison stays pro-constant with a single index. The tree has no such statement, and §3.3 needs it for bases of arbitrary cardinality.
- **R₊(𝔽_p) as localized H*(BC_p) (§2.3)**: no declaration found ties R₊(𝔽_p) to the cohomology of BC_p. This is the bridge to §2.6.
- **The odd-primary Milnor dual (§1.1 preamble)**: only the exterior part Λ(Q₀, Q₁, …) is in the tree. The full dual is absent.
- **Spectral Tate coefficients, the Greenlees tower and continuous cohomology (§1.1, §1.2, §2.1)**: the first spectral steps. They wait on the Tate machinery of KTheoryFiniteLocalFields §4.5 and BordismFormalGroups §F6.5.
