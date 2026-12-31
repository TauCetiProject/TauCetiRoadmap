<!--tauceti-status:v1 {"roadmap":"PerfectoidSpacesPartII","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the D^b statements: almost-pro-isomorphisms of complexes with two-out-of-three, and almost isomorphisms on R lim (§0.1, §0.3(2))","state":"partial"},{"id":"Layer 1","remaining":"the annular tower and Bhatt's quantitative Riemann extension theorem with its derived and limit forms","state":"untouched"},{"id":"Layer 2","remaining":"§§2.2–2.5 and 2.7–2.9: norm–unit-ball dictionary, Banach root saturation, localisations, uniform colimits, root algebras","state":"partial"},{"id":"Layer 3","remaining":"almost perfectoid algebras and André's perfectoid Riemann extension theorem","state":"untouched"},{"id":"Layer 4","remaining":"almost Galois theory, ramified almost purity and the perfectoid Abhyankar lemma","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 Tor-injectivity, filtered colimits, products; the (·)_!! algebra form of §5.2; the Kummer tower §§5.4–5.12","state":"partial"}],"readme_sha":"efbc82c8c4436e55179e9a914bb8533090c37c69d0c794b0d35ef96cf013eea8","roadmap":"PerfectoidSpacesPartII","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: PerfectoidSpacesPartII

This file documents the status of the PerfectoidSpacesPartII roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done for module towers, including uniform annihilation through derived tensor products; only its `D^b` statements are missing. Layer 2 has André's closures (§2.1) and uniform limits (§2.6). Layer 5 has most of §5.1, the module-level almost purity of §5.2, and Krull detection (§5.3). None of the headline theorems has started: the quantitative and perfectoid Riemann extension theorems, the perfectoid Abhyankar lemma, and André's flatness theorem.

### Named results

- **Bhatt's Remark 4.3** — for a uniform almost-pro-isomorphism `R → R_n` and any complex `K`, the kernel and cokernel towers of `Hⁱ(K) → Hⁱ(K ⊗ᴸ R_n)` are [uniformly almost-pro-zero with the same constants](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/UniformProZero/DerivedTensor.html#TauCeti.Almost.BasicSetup.IsUniformAlmostProIso.isUniformlyAlmostProZero_derivedTensor). This is the form in which Riemann extension feeds the derived theorem of §1.3.
- **Bhatt's Lemmas 3.4 and 3.5 for module towers** — the [limit](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_lim) and [`lim¹`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_limOne) of an almost-pro-zero tower are almost zero, so almost-pro-isomorphisms induce almost isomorphisms on both. The `R lim` version in `D^b` is not established.
- **Bhatt's Lemma 3.6** — a linear functor applied termwise [carries almost-pro-isomorphisms to almost-pro-isomorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.almostProIsomorphisms_whiskerRight), exact or not. The proof goes through scaled pro-inverses, and it applies to `Ext` and `Tor`.
- **André's Lemme A.4.1** — a map is almost pure [exactly when `m~ ⊗ f` is pure](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/Pure/Basic.html#TauCeti.Almost.BasicSetup.isAlmostPure_iff_isPure_lTensor_tilde), so almost purity is purity after applying `(·)_!`.
- **André's Krull detection lemma** — over a Noetherian ring, if an idempotent ideal of a faithfully flat algebra kills `S ⊗ M`, then each element of `R` landing in it is [killed by `1 − r` for some `r` annihilating `M`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/KrullDetection.html#Module.FaithfullyFlat.exists_mem_annihilator_one_sub_mul_eq_zero). §5.9 relies on it.

### Notable definitions and infrastructure

- **Almost-pro-zero and uniformly almost-pro-zero towers** ([`IsAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.IsAlmostProZero), [`IsUniformlyAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/UniformProZero.html#TauCeti.Almost.BasicSetup.IsUniformlyAlmostProZero)). In the uniform notion, how far up the tower one must go does not depend on the level. Layer 1 states Bhatt's quantitative Riemann extension theorem in this form.
- **Pure and almost pure maps** ([`LinearMap.IsPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pure/Basic.html#LinearMap.IsPure), [`IsAlmostPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/Pure/Basic.html#TauCeti.Almost.BasicSetup.IsAlmostPure)). They come with the split-injection, lifting and generator criteria, and with almost retractions for finitely presented cokernels. Almost faithfully flat algebras are [almost pure](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/Pure/FaithfullyFlat.html#TauCeti.Almost.Module.FaithfullyFlat.isAlmostPure_linearMap). The purity statements of §§5.9 and 5.12 will be phrased in these terms.
- **Uniform limits** ([`uniformLimit`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/UniformLimit.html#TauCeti.uniformLimit)). These are the bounded compatible families under the sup norm. For power-multiplicative norms they are [the limit for continuous homomorphisms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/UniformLimit.html#TauCeti.uniformLimit.homEquivOfIsPowMul), with the unit-ball and mod-`ϖ` comparisons André needs. They are the input to §3.8.

### Roadmap coverage

Layer 0 is partial.
- §§0.1–0.5 are done for module towers.
- Everything stated in `D^b` is missing: almost-pro-isomorphisms of complexes, and the `R lim` half of §0.3.
- Two-out-of-three for almost-pro-isomorphisms is not stated as such.

Layer 2 is partial. §§2.1 and 2.6 are done; §§2.2–2.5 and 2.7–2.9 have not started.

Layer 5 is partial.
- §5.3 is done.
- §5.1 is done except for `Tor`-injectivity, stability under filtered colimits (with the filtered-colimit-of-split-injections characterisation), and products of pure ring maps.
- §5.2 is done for modules; its algebra form through `(·)_!!` is not.
- The Kummer tower (§§5.4–5.12) is untouched.

Layers 1, 3 and 4 are untouched.

## The frontier

- **The annular tower (§1.1)** — this is the first step towards Bhatt's quantitative Riemann extension theorem, and nothing for it is in the tree. Its Layer 0 inputs are all in place, including §0.5 for the derived form (§1.3). It needs PerfectoidSpaces P1.25, P2.3 and P2.4.
- **The `D^b` statements of Layer 0** — what remains is almost-pro-isomorphisms of towers in `D^b`, with two-out-of-three, and the fact that they induce almost isomorphisms on `R lim`. These build on the module-tower lemmas and on DerivedModuleAlgebra §1.1.
- **Finish §§5.1–5.2** — what remains is `Tor`-injectivity of pure maps, filtered colimits, products of pure ring maps, and the `(·)_!!` form of almost purity for algebras. After that, the Kummer tower of §5.4 can begin.
- **The norm–unit-ball dictionary and Banach root saturation (§§2.2–2.3)** — these need the spectral seminorm and uniformization from AdicSpacesPartII, and the Laurent and Weierstrass localisations build on them. The [uniform completion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/SpectralCompletion.html#TauCeti.SpectralCompletion) already in the tree is a natural starting point for the uniform colimits of §2.7.
