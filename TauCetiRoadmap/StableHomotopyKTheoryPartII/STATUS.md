<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the spectral Tate coefficient comparison for HF_p and HZ, the Milnor dual, and the Greenlees-tower spectral sequence (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"odd-primary Singer module, Singer Tor-equivalence in all degrees, continuous cohomology, inverse-limit Adams SS, §§2.5–2.7","state":"partial"},{"id":"Layer 3","remaining":"uniform direct sums in §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"everything spectral: §§4.1–4.7 and spherical Witt vectors in §4.8; only the integral Witt-vector input of §4.8 is in","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"all of KU; only the cyclotomic Chinese-remainder splitting behind §7.2 is in","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"065ed08982e9e23838b8dbd8774846d0730ffc8edcd8b87df8ffd9b4af787bf8","roadmap":"StableHomotopyKTheoryPartII","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic half of §1.1 is complete. That covers the cyclic Tate cohomology ring with the roadmap's generators, its Weyl action and its invariant subring, all as rings. Layer 2 has its algebraic start: Steenrod algebras at every prime, the mod 2 Singer construction, and the degree-zero part of the Singer comparison. Layers 3, 4 and 7 have isolated algebraic inputs. Nothing spectral has begun: no Greenlees tower, no Tate construction on spectra, no Segal theorem.

### Named results

- **The invariant cyclic Tate ring** — for G cyclic and p an odd prime dividing its order, the classes of Ĥ*(G; 𝔽_p) fixed by every automorphism of G form the ring 𝔽_p[t^(±(p−1))]⊗Λ(e), with coordinates independent of the generator ([fixedPointsTateRingEquiv](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/GradedRing/Invariants.html#TauCeti.TateCohomology.fixedPointsTateRingEquiv)).
- **The Singer augmentation on indecomposables** — at p = 2, ε: R₊(M) → M induces an isomorphism modulo decomposables, and every Steenrod-linear map from R₊(M) to a bounded-below module factors uniquely through ε. This is the degree-zero case of §2.4 ([existsUnique_comp_augmentation_eq_of_forall_lt_eq_bot](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Singer/Coinvariants.html#TauCeti.SingerModule.existsUnique_comp_augmentation_eq_of_forall_lt_eq_bot)).
- **Tor-equivalences are Ext-equivalences** — over a connected graded algebra over a field, a map inducing an isomorphism on Tor induces one on Ext into every bounded-below module. This is the general half of §2.4 ([isExtEquivFor_of_isIso_balancedTor_map](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/Ext/TorEquivalence.html#TauCeti.GradedModuleCat.isExtEquivFor_of_isIso_balancedTor_map)).
- **Pro-constancy of finite systems with finite limit** — a cofiltered diagram of finite sets or finite groups with finite limit is pro-isomorphic to the constant pro-object on that limit, with no surjectivity assumed. (Nikolaus–Scholze III.1.8; [isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite)).
- **Galois theory of W(k)[1/p]** — for a finite field k, W(k)[1/p] is Galois over ℚ_p with the Galois group of k over 𝔽_p, and every ring endomorphism of W(k) is a power of Frobenius ([galEquivResidue](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/FractionRing/Galois.html#TauCeti.WittVector.galEquivResidue), [exists_eq_wittVectorFrobenius_pow](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/FiniteField.html#RingHom.exists_eq_wittVectorFrobenius_pow)).

### Notable definitions and infrastructure

- **Steenrod algebras by generators and relations** — at p = 2 [the squares modulo Sq⁰ = 1 and Adem](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Basic.html#TauCeti.ModTwoSteenrodAlgebra), at odd p [β and the P^i](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/OddPrime/Basic.html#TauCeti.OddPrimeSteenrodAlgebra). Each has a criterion turning operators that satisfy the relations into a module, which is how the Singer action is built. The Milnor dual and the identification with stable operations are absent.
- **The Singer construction R₊(M)** — at p = 2, the module of finite sums x^r ⊗ a with Singer's twisted action. It is an exact, graded functor with a surjective natural augmentation ([SingerModule](https://taucetiproject.org/docs/TauCeti/Algebra/SteenrodAlgebra/ModTwo/Singer/Basic.html#TauCeti.SingerModule)).
- **The Tate cohomology ring** — ⨁_r Ĥʳ(G; R) as a graded algebra, on which the automorphism group of G acts by ring automorphisms ([TateRing](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/GradedRing/Basic.html#TauCeti.TateCohomology.TateRing)).

### Roadmap coverage

- **Layer 1 (partial).** §1.1's group-cohomological content is done at every prime, including the invariant subring as a ring and the Steenrod algebras of the preamble. Three things are missing: the comparison with the spectral Tate coefficients of H𝔽_p and Hℤ, the Milnor dual, and all of §1.2.
- **Layer 2 (partial).** At p = 2, §2.3 is done. Two parts of §2.4 are in: the general Tor-to-Ext step and the degree-zero Singer comparison. The odd-primary Singer module, the Tor-equivalence in all degrees, and §§2.1–2.2 and 2.5–2.7 are absent.
- **Layer 3 (partial).** §3.1 is done except for its uniform direct-sum remark. The lim¹ step §3.3 uses is in. §§3.2–3.4 have nothing.
- **Layers 4 and 7 (partial, algebraic inputs only).** For §4.8 the integral Witt-vector input is in: étaleness, rank [k : 𝔽_p], and endomorphisms of W(k) matched with those of k. For §7.2, the [cyclotomic Chinese-remainder splitting](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Quotient/Cyclotomic.html#TauCeti.CyclotomicQuotient.quotientEquivPi) of (1+X)^(p^r)−1 after inverting X is in.
- **Layers 5, 6 and 8 (untouched).** Nothing for representation spheres, E∞ power operations, the total Steenrod operation or free-loop Segal.

## The frontier

- **Singer Tor-equivalence in all degrees (§2.4)**: the degree-zero comparison and the general Tor-to-Ext step are both in. What remains is Tor^A(𝔽₂, R₊M) ≅ Tor^A(𝔽₂, M) in every homological degree. It needs the sub-Hopf algebras A(n) and freeness of A over them, which the tree lacks.
- **The odd-primary Singer construction (§2.3)**: the odd Steenrod algebra is present, but no R₊(M) at odd p exists.
- **Uniform direct sums in §3.1**: what remains is that a direct sum of copies of one pro-group comparison stays pro-constant with a single index. §3.3 needs this for uncountable dimension; the tree has no such statement.
- **Spectral Tate coefficients of H𝔽_p and Hℤ (§1.1)**: the algebraic ring is finished. What remains is its comparison with the Tate construction of H𝔽_p, which needs KTheoryFiniteLocalFields §4.5.
- **The Greenlees-tower spectral sequence and continuous cohomology (§1.2, §2.1)**: the first spectral step, it waits on the spectral Tate machinery that KTheoryFiniteLocalFields and BordismFormalGroups supply.
