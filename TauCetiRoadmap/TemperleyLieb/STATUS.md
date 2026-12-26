<!--tauceti-status:v1 {"roadmap":"TemperleyLieb","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Brauer comparison intertwining composition and loop counts; full faithfulness of the comparison from CircleCentralSelfDualityCat","state":"partial"},{"id":"Layer 3","remaining":"TLCat.lift, sphericality and quantum dimension, ribbon structure, the evaluation functors, general mono/epi criterion","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the Gram determinant formula and its link to the trace pairing, semisimplicity, nondegeneracy, faithfulness of the evaluation representation","state":"partial"},{"id":"Layer 6","remaining":"the Morrison coefficient formula, the negligible ideal, §6.7 and Goodman–Wenzl","state":"partial"},{"id":"Layer 7","remaining":"MonoidalLinear on Karoubi, ribbon descent, the abelian bridge, general Clebsch–Gordan and classification, root-of-unity quotient","state":"partial"},{"id":"Layer 8","remaining":"monoidal TL(R,−δ) ≌ TL(R,δ)^z, the central involution splitting, the functors Γ, Γ⁺ and Ψ, the even part","state":"partial"}],"readme_sha":"6c074a9a1deb94edf6b8543b85906fe1e4f13005a0297d7125bc117ef123d403","roadmap":"TemperleyLieb","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: TemperleyLieb

This file documents the status of the TemperleyLieb roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 4 are done. Layers 2, 3 and 5 to 8 are partial. The biggest gap is still the self-duality universal property `TLCat.lift`, which every evaluation functor waits on. Sphericality, the Gram determinants, semisimplicity and the root-of-unity quotient have not been reached.

### Named results

- **The presentation theorem**: the presented Temperley–Lieb algebra on `n` strands is isomorphic to the diagram algebra, by the map sending each generator to its diagram ([`presentedTLEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Presentation.html#TauCeti.TemperleyLieb.presentedTLEquiv)).
- **Existence and uniqueness of the Markov trace**: at every `δ` the presented tower carries exactly one unnormalized Markov trace ([`existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/MarkovTrace.html#TauCeti.TemperleyLieb.existsUnique_isMarkovTrace)).
- **The Kauffman braiding**: at `δ = −(A² + A⁻²)`, `A • 𝟙 + A⁻¹ • (cap ≫ cup)` on two strands extends to a braiding of `TL(R, δ)`, symmetric exactly when `A⁻¹ = A` and balanced with twist `−A³` ([`kauffmanBraiding`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Kauffman/Braiding.html#Units.kauffmanBraiding)).
- **Existence and uniqueness of the Jones–Wenzl projection**: once `[1], …, [n]` are units, exactly one element is idempotent, has augmentation `1` and is killed by every generator ([`existsUnique_jonesWenzl`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/JonesWenzl.html#TauCeti.TemperleyLieb.existsUnique_jonesWenzl)).
- **The Clebsch–Gordan rule for one strand**: in `Karoubi (Mat_ TL)`, `X_(n+1) ⊗ X_1 ≅ X_n ⊞ X_(n+2)` when `[1], …, [n + 2]` are units ([`clebschGordanIso`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/ClebschGordan.html#TauCeti.TLCat.clebschGordanIso)).

### Notable definitions and infrastructure

- **The Jones–Wenzl objects**: [`jonesWenzlObj`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/JonesWenzl/Hom.html#TauCeti.TLCat.jonesWenzlObj) `X_n` is the summand cut out by `f_n`. Its endomorphisms are the scalars, and `Hom(X_a, X_b) = 0` for `a ≠ b`. These are §7.3's inputs.
- **The twist by a monoidal involution**: [`AssociatorTwist.ofInvolution`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/InvolutionTwist.html#TauCeti.AssociatorTwist.ofInvolution) builds `C^z` with the sign 3-cocycle on parities. It comes with the super braiding and a braiding from a square root of `−1`, and is the target of the monoidal sign equivalence.

### Roadmap coverage

**Layers 0, 1 and 4 are done.** Layer 4's last item, the augmentation as [the coefficient of the identity diagram](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Augmentation.html#TauCeti.TemperleyLieb.basisPlanarMatching_repr_nested), is now proved.

- **Layer 2** has the diagram category with its monoidal, rigid and pivotal structure and the through-strand factorization. The Brauer comparison is now injective with planar image, and the strands and circles of a composite are described by a glued graph. Still missing are the intertwining with `composeDiagram` and `middleLoopCount`, and the full faithfulness of the comparison from the circle-central self-duality category.
- **Layer 3** has the category, monoidal reflections, the dagger monoidal structure, the pivotal structure with its rotation, and the Kauffman braiding. It lacks `TLCat.lift`, sphericality and the quantum dimension, the ribbon structure, the evaluation functors and the general mono/epi criterion, which is known only for `cup`, `cap` and the circle.
- **Layer 5** has the cellular theory and the Temperley–Lieb cell structure. The Gram determinant formula, semisimplicity, nondegeneracy and faithfulness are open.
- **Layer 6** has the projections, both recursions, Wenzl's recursion as a splitting, the quantum dimension, the partial trace and absorption. It lacks Morrison's coefficient formula, the negligible ideal, §6.7 and Goodman–Wenzl.
- **Layer 7** has the envelopes with tensor ideals and structure descent. It also has the Jones–Wenzl objects, their Hom computations and one-strand Clebsch–Gordan. It lacks `MonoidalLinear` on `Karoubi`, ribbon descent, the abelian bridge, the general fusion rule and classification, and the root-of-unity quotient.
- **Layer 8** has §8.1 in full, including the recognition criterion, plus comodule targets, the sign equivalence, §8.3's general twist and braidings, the `SL₂` self-duality and `TLDetCat` with a lifting construction. It lacks the monoidal `TL(R, −δ) ≌ TL(R, δ)^z`, the functors `Γ`, `Γ⁺` and `Ψ`, and the even part.

## The frontier

- **`TLCat.lift` and the universal property of `TLDiagCat`**: the comparison functor has to be shown fully faithful. That unblocks §3.6 and Layer 8.
- **The monoidal sign equivalence**: what remains is the Temperley–Lieb instance, the parity involution `z_n = (−1)ⁿ` and the functor `TL(R, −δ) ⥤ TL(R, δ)^z` from the self-duality `(cup, −cap)`. It needs `TLCat.lift`.
- **The generic classification of §7.4**: what remains is the general Clebsch–Gordan rule `X_a ⊗ X_b ≅ ⊞ X_c`, the decomposition of every object into Jones–Wenzl objects, and §7.3's abelian bridge.
- **Sphericality and the quantum dimension of `TL(R, δ)`**: what remains is the closure computation that `quantumDim (of n) = δⁿ`. The negligible ideal and the ribbon structure need it.
- **The Gram determinant formula**: what remains is the universal polynomial `P_(n,k)`, the identification of `det G_(n,k)` with its value at `δ`, and the link to the trace pairing.
