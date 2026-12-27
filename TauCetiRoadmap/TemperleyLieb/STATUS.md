<!--tauceti-status:v1 {"roadmap":"TemperleyLieb","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Brauer comparison intertwining composeDiagram and middleLoopCount; full faithfulness of the comparison from CircleCentralSelfDualityCat","state":"partial"},{"id":"Layer 3","remaining":"TLCat.lift (§3.1a) and the evaluation representation (§3.6)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Gram determinant formula, the characteristic-zero semisimplicity classification, nondegeneracy, faithfulness of the evaluation functor","state":"partial"},{"id":"Layer 6","remaining":"Morrison's closed coefficient formula, the negligible ideal, §6.7 and Goodman–Wenzl","state":"partial"},{"id":"Layer 7","remaining":"MonoidalLinear on Karoubi, ribbon descent, the abelian bridge, general Clebsch–Gordan and classification, root-of-unity quotient","state":"partial"},{"id":"Layer 8","remaining":"the central involution z of Rep(SL₂) and its splitting; the functors Γ, Γ⁺ and Ψ","state":"partial"}],"readme_sha":"6c074a9a1deb94edf6b8543b85906fe1e4f13005a0297d7125bc117ef123d403","roadmap":"TemperleyLieb","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: TemperleyLieb

This file documents the status of the TemperleyLieb roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 4 are done. Layer 3 now lacks only the self-duality universal property `TLCat.lift` and the evaluation representation that depends on it. Layers 2 and 5 to 8 are partial. Nothing has been started on the Gram determinant formula, the negligible ideal, the abelian bridge or the root-of-unity quotient.

### Named results

- **The presentation theorem**: the presented Temperley–Lieb algebra on `n` strands is isomorphic to the diagram algebra, by the map sending each generator to its diagram. So it is free of rank `catalan n` ([`presentedTLEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Presentation.html#TauCeti.TemperleyLieb.presentedTLEquiv)).
- **Existence and uniqueness of the Markov trace**: at every `δ` the presented tower carries exactly one unnormalized Markov trace ([`existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/MarkovTrace.html#TauCeti.TemperleyLieb.existsUnique_isMarkovTrace)). In `TL(R, δ)` the trace is now [the categorical trace](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pivotal/Spherical.html#TauCeti.TLCat.trace_asHom) of the spherical structure.
- **Existence and uniqueness of the Jones–Wenzl projection**: once `[1], …, [n]` are units, exactly one element is idempotent, has augmentation `1` and is killed by every generator ([`existsUnique_jonesWenzl`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/JonesWenzl.html#TauCeti.TemperleyLieb.existsUnique_jonesWenzl)).
- **Generic semisimplicity**: over a field, `TL_n(K, δ)` is a semisimple ring when `[1], …, [n]` are nonzero ([`isSemisimpleRing_of_qInt_ne_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Semisimple.html#TauCeti.TemperleyLieb.isSemisimpleRing_of_qInt_ne_zero)). The proof decomposes `of n` into Jones–Wenzl objects rather than computing Gram determinants.
- **The ribbon structure**: at `δ = −(A² + A⁻²)` the Kauffman braiding `A • 𝟙 + A⁻¹ • (cap ≫ cup)` and the twist `−A³` make `TL(R, δ)` [a ribbon category](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Kauffman/Ribbon.html#Units.ribbonCategory_kauffmanBalanced).

### Notable definitions and infrastructure

- **The Jones–Wenzl objects**: [`jonesWenzlObj`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Hom.html#TauCeti.TLCat.jonesWenzlObj) `X_n` is the summand cut out by `f_n`. Its endomorphisms are the scalars, there are no maps between different ones, and `of n` is [a summand of a biproduct of `X_0, …, X_n`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Semisimple.html#TauCeti.TLCat.additiveClosure_jonesWenzlFamily_toKaroubi_of). These are the inputs for §§7.3–7.4.
- **The sphericality of `TL(R, δ)`**: the identity pivotal structure is [spherical](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pivotal/Spherical.html#TauCeti.TLCat.instSphericalCategory) and `of n` has [quantum dimension `δⁿ`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pivotal/Spherical.html#TauCeti.TLCat.quantumDim_eq_smul). With this, the negligible ideal of §6.5 can now be defined.
- **The parity-twist equivalence**: [`signTwistEquivalenceOfAddEqZero`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/ParityTwist.html#TauCeti.TLCat.signTwistEquivalenceOfAddEqZero) is §8.3's monoidal `TL(R, δ) ≌ TL(R, −δ)^z`. It is built by signing diagrams, not through `TLCat.lift`. It is the input for `Γ⁺` at `δ = +2`.

### Roadmap coverage

**Layers 0, 1 and 4 are done.**

- **Layer 3** has everything except §3.1a (`TLCat.lift`) and §3.6 (the evaluation representation). The completed items are the pivotal and spherical structures with `quantumDim (of n) = δⁿ`, the reflections, corner-dragging, the Kauffman braidings with the ribbon structure, and the full [mono/epi criterion](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/EpiMono.html#TauCeti.TLCat.mono_linearize_map_iff).
- **Layer 2** still lacks the intertwining of the Brauer comparison with `composeDiagram` and `middleLoopCount`, and the full faithfulness of the comparison from `CircleCentralSelfDualityCat`.
- **Layer 5** has the cellular theory, the Temperley–Lieb cell structure and the sufficient condition for semisimplicity. It lacks the Gram determinant formula, the characteristic-zero classification and nondegeneracy (§5.5). On the presented side the [spin model is faithful](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Spin/Faithful.html#TauCeti.TemperleyLieb.spinRep_injective), but §5.6 as stated waits on §3.6.
- **Layer 6** has the projections, the recursions, the partial trace, absorption and Morrison's [coefficient recursion](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Coefficients.html#TauCeti.TLCat.coeff_jonesWenzlHom_succ). It lacks the closed formula, the negligible ideal, §6.7 and Goodman–Wenzl.
- **Layer 7** has the envelopes, tensor ideals, braided descent to `Karoubi`, the Jones–Wenzl objects, the decomposition of `of n` and one-strand Clebsch–Gordan. It lacks `MonoidalLinear` on `Karoubi`, ribbon descent, the abelian bridge, the general fusion rule and classification, and the root-of-unity quotient.
- **Layer 8** has §8.1 and §8.3 in full, the even part with its untwisted sign equivalence, `TLDetCat` with lifting constructions, and the [vanishing of maps](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Center/TensorPower.html#TauCeti.SpecialLinear.tensorPow_hom_eq_zero) between tensor powers `V^⊗a`, `V^⊗b` in `Rep(SLₙ)` unless `a ≡ b (mod n)`. It lacks the central involution `z` with its splitting, and the functors `Γ`, `Γ⁺` and `Ψ`.

## The frontier

- **`TLCat.lift`**: the comparison functor from `CircleCentralSelfDualityCat` to `TLDiagCat` has to be shown fully faithful. This unblocks §3.6, §5.6 and every evaluation functor of Layer 8.
- **The negligible ideal**: now that the spherical trace exists, what remains is to define it and prove it a `MonoidalIdeal`. Goodman–Wenzl then still needs §6.7.
- **The Gram determinant formula**: what remains is the universal polynomial `P_(n,k)` and its identification with `det G_(n,k)`. The characteristic-zero classification of semisimplicity, with its `δ = 0`, odd `n` clause, rests on it.
- **The generic classification of §7.4**: the decomposition into Jones–Wenzl objects is in. What remains is the general Clebsch–Gordan rule `X_a ⊗ X_b ≅ ⊞ X_c` and §7.3's abelian bridge.
- **Morrison's closed formula**: the recursion is in. What remains is the sum over admissible removal sequences divided by `[n]!`.
