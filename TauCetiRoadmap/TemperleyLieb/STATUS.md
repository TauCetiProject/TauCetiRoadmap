<!--tauceti-status:v1 {"roadmap":"TemperleyLieb","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"full faithfulness of the comparison from CircleCentralSelfDualityCat (TLDiagCat.lift); Brauer comparison intertwining composition and loop counts","state":"partial"},{"id":"Layer 3","remaining":"TLCat.lift, sphericality and quantum dimension, ribbon structure, the evaluation functors, general mono/epi criterion","state":"partial"},{"id":"Layer 4","remaining":"the augmentation as the coefficient of the identity diagram","state":"partial"},{"id":"Layer 5","remaining":"the Gram determinant formula and its link to the trace pairing, semisimplicity, nondegeneracy, faithfulness of the evaluation representation","state":"partial"},{"id":"Layer 6","remaining":"the Morrison coefficient formula, the negligible ideal, §6.7 and Goodman–Wenzl","state":"partial"},{"id":"Layer 7","remaining":"MonoidalLinear on Karoubi, TLKar, ribbon descent, the abelian bridge, generic classification, root-of-unity quotient","state":"partial"},{"id":"Layer 8","remaining":"the twisted category C^z and monoidal TL(R,−δ) ≌ TL(R,δ)^z, the central involution splitting, the functors Γ, Γ⁺ and Ψ, the even part","state":"partial"}],"readme_sha":"6c074a9a1deb94edf6b8543b85906fe1e4f13005a0297d7125bc117ef123d403","roadmap":"TemperleyLieb","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: TemperleyLieb

This file documents the status of the TemperleyLieb roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done. The presentation theorem and the existence and uniqueness of the Markov trace hold over every commutative ring and at every `δ`. `TL(R, δ)` is now pivotal and braided, with a balanced twist. Layers 2 to 8 are all partial. The biggest gap is the self-duality universal property `TLCat.lift`, which every evaluation functor waits on. Sphericality, the Gram determinants, semisimplicity and the root-of-unity quotient have not been reached.

### Named results

- **The presentation theorem**: the presented Temperley–Lieb algebra on `n` strands is isomorphic to the diagram algebra, by the map sending each generator to its diagram ([`presentedTLEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Presentation.html#TauCeti.TemperleyLieb.presentedTLEquiv)).
- **Existence and uniqueness of the Markov trace**: at every `δ` the presented tower carries exactly one unnormalized Markov trace ([`existsUnique_isMarkovTrace`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/MarkovTrace.html#TauCeti.TemperleyLieb.existsUnique_isMarkovTrace)).
- **The Kauffman braiding**: at `δ = −(A² + A⁻²)`, `A • 𝟙 + A⁻¹ • (cap ≫ cup)` on two strands extends to a braiding of `TL(R, δ)` ([`kauffmanBraiding`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Kauffman/Braiding.html#Units.kauffmanBraiding)). It is symmetric exactly when `A⁻¹ = A`, and balanced with [twist `−A³`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Kauffman/Balanced.html#Units.kauffmanBalanced_twist_one).
- **Existence and uniqueness of the Jones–Wenzl projection**: once `[1], …, [n]` are units, exactly one element is idempotent, has augmentation `1` and is killed by every generator ([`existsUnique_jonesWenzl`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/JonesWenzl.html#TauCeti.TemperleyLieb.existsUnique_jonesWenzl)).
- **Pivotality of the Temperley–Lieb categories**: the right dual of a diagram is its half-turn, so the identities `X ⟶ Xᘁᘁ` are a pivotal structure on `TL(R, δ)` ([`TLCat.instPivotalCategory`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pivotal.html#TauCeti.TLCat.instPivotalCategory)).

### Notable definitions and infrastructure

- **The trace pairing**: [`TLAlg.tracePairing`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Pairing.html#TauCeti.TLAlg.tracePairing), `⟨x, y⟩ = tr̂(star x · y)`, is symmetric and invariant, and the conditional expectation is adjoint to the tower inclusion under it.
- **The Temperley–Lieb cellular basis**: [`TLAlg.cellularBasis`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Cellular.html#TauCeti.TLAlg.cellularBasis) has the through-strand counts as cells and an explicit Gram matrix given by the cell form of half-diagrams.
- **The determinant-graded category**: [`TLDetCat`](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/DetGraded.html#TauCeti.TLDetCat) records where caps and cups end in powers of the determinant, and is the source of §8.6's `GL₂` functor.

### Roadmap coverage

**Layers 0 and 1 are done.**

- **Layer 2** has the diagram category with its monoidal, rigid and pivotal structure and the through-strand factorization. The comparison functor from the circle-central self-duality category is not yet known to be fully faithful, and the Brauer comparison is not known to intertwine composition and loop counts.
- **Layer 3** has the category, reflections, corner-dragging, the dagger, the pivotal structure and the Kauffman braiding with its balanced twist. It lacks `TLCat.lift`, sphericality and the quantum dimension, the ribbon structure, the evaluation functors (the rank-two self-dualities on `R²` exist), and the general mono/epi criterion.
- **Layer 4** is done except for one item: the augmentation as the coefficient of the identity diagram. The trace is [invariant under the star](https://taucetiproject.org/docs/TauCeti/Algebra/TemperleyLieb/Category/Adjoint.html#TauCeti.TLAlg.trace_star).
- **Layer 5** has the general cellular theory and the Temperley–Lieb cell structure. The Gram determinant formula, semisimplicity, nondegeneracy and faithfulness are open.
- **Layer 6** has the projections, both recursions, the quantum dimension, the partial trace, tensor absorption and the specialization lemma. It lacks Morrison's coefficient formula, the negligible ideal, §6.7 and Goodman–Wenzl.
- **Layer 7** has the envelopes, `MonoidalLinear` on `Mat_`, tensor ideals extended to both envelopes, and descent of rigid, braided, pivotal and spherical structure. It lacks `MonoidalLinear` on `Karoubi`, ribbon descent, the abelian bridge and all its Temperley–Lieb content.
- **Layer 8** has §8.1's monoidal extensions, linear monoidal comodule targets, the action of a central point, the sign equivalence `TL(R, δ) ≃ TL(R, −δ)`, the `SL₂` self-duality and `TLDetCat`. It lacks the twisted category of §8.3 and the functors `Γ`, `Γ⁺` and `Ψ`.

## The frontier

- **`TLCat.lift` and the universal property of `TLDiagCat`**: the comparison functor has to be shown fully faithful, which gives §3.1a through `liftDiag`. This unblocks §3.6 and the functors `Γ`, `Γ⁺`, `Ψ` of Layer 8, whose self-dualities are already in place.
- **Sphericality and the quantum dimension of `TL(R, δ)`**: what remains is the closure computation showing that the pivotal structure is spherical, with `quantumDim (of n) = δⁿ`. The negligible ideal of §6.5 and the ribbon structure need it.
- **The Gram determinant formula**: what remains is the universal polynomial `P_(n,k)`, the identification of `det G_(n,k)` with its value at `δ`, and the link to the trace pairing. Semisimplicity and nondegeneracy follow from these.
- **The twisted category `C^z` of §8.3**: the sign equivalence commutes with whiskering up to a 2-cochain whose coboundary is the sign 3-cocycle. What remains is the twisted associator and a monoidal `TL(R, −δ) ≌ TL(R, δ)^z`.
- **The augmentation as the identity coefficient**: the last item of Layer 4, which downstream roadmaps consume.
