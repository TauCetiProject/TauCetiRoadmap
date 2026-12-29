<!--tauceti-status:v1 {"roadmap":"PerfectoidSpacesPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the D^b statements of §0.1 and §0.3 (two-out-of-three, R lim); uniform annihilation through derived tensor products (§0.5)","state":"partial"},{"id":"Layer 1","remaining":"the annular tower and Bhatt's quantitative Riemann extension theorem with its derived and limit forms","state":"untouched"},{"id":"Layer 2","remaining":"the uniform Banach material: norm-unit-ball dictionary, Banach root saturation, localisations, uniform limits and colimits, root algebras (2.2-2.9)","state":"partial"},{"id":"Layer 3","remaining":"almost perfectoid algebras and André's perfectoid Riemann extension theorem","state":"untouched"},{"id":"Layer 4","remaining":"almost Galois theory, ramified almost purity and the perfectoid Abhyankar lemma","state":"untouched"},{"id":"Layer 5","remaining":"the rest of §5.1 (Tor-injectivity, colimits, generator criterion, products); almost purity (5.2) and the Kummer tower (5.4-5.12)","state":"partial"}],"readme_sha":"efbc82c8c4436e55179e9a914bb8533090c37c69d0c794b0d35ef96cf013eea8","roadmap":"PerfectoidSpacesPartII","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: PerfectoidSpacesPartII

This file documents the status of the PerfectoidSpacesPartII roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is the most advanced layer. Bhatt's almost-pro-zero calculus, the uniform towers, the derived-limit lemmas and the preservation by linear functors (§§0.1–0.4) are all in place for module towers. Still missing are the `D^b` statements and uniform annihilation through derived tensor products. In Layer 2 only André's closures (§2.1) are done. In Layer 5, pure maps (most of §5.1) and Krull detection (§5.3) are done. None of the headline theorems has started: the quantitative and perfectoid Riemann extension theorems, the perfectoid Abhyankar lemma and André's flatness theorem.

### Named results

- **Bhatt's Lemmas 3.4 and 3.5 for module towers** — the [limit](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_lim) and [`lim¹`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_limOne) of an almost-pro-zero tower are almost zero. An almost-pro-isomorphism therefore induces almost isomorphisms on [`lim`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.isAlmostIso_limMap_of_almostProIsomorphism) and [`lim¹`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.isAlmostIso_limOneMap_of_almostProIsomorphism). The `D^b` version is not established.
- **Bhatt's Lemma 3.6** — a linear functor applied termwise [preserves almost-pro-zero diagrams](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.comp) and [almost-pro-isomorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.almostProIsomorphisms_whiskerRight), exact or not. It applies to `Ext` and `Tor`, now registered as linear functors.
- **Almost-pro-zero diagrams form a Serre class** — over a cofiltered index category they contain zero and are closed under subobjects, quotients and extensions ([`isSerreClass_isAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.isSerreClass_isAlmostProZero)).
- **André's Krull detection lemma** — over a Noetherian ring, if an idempotent ideal of a faithfully flat algebra kills `S ⊗ M`, then each element of `R` landing in that ideal is [killed by `1 − r` for some `r` in the annihilator of `M`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/KrullDetection.html#Module.FaithfullyFlat.exists_mem_annihilator_one_sub_mul_eq_zero). Over a local ring this [forces `M = 0`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/KrullDetection.html#Module.FaithfullyFlat.subsingleton_of_comap_ne_bot). §5.9 uses it.
- **André's comparison of closures, corrected** — the complete integral closure away from `t` always [lies in](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.awayCompleteIntegralClosure_le_rootSaturation_pRootClosure) the root saturation of the `p`-root closure. The two are [equal](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.awayCompleteIntegralClosure_eq_rootSaturation_pRootClosure) when some `t^N` carries the `p`-root closure into `R`, a hypothesis that André's Remarque 2.5.6 omits.

### Notable definitions and infrastructure

- **Almost-pro-zero and uniformly almost-pro-zero towers** ([`IsAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.IsAlmostProZero), [`IsUniformlyAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/UniformProZero.html#TauCeti.Almost.BasicSetup.IsUniformlyAlmostProZero)). In the uniform notion, how far up the tower one must go does not depend on the level. Layer 1 states Bhatt's quantitative Riemann extension theorem in this form.
- **Scaled pro-inverses** ([`HasScaledProInverse`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/ProZero.html#CategoryTheory.Functor.HasScaledProInverse)). A map of diagrams with pro-torsion kernel and cokernel has a pro-inverse up to a scalar, and every linear functor preserves such inverses. This is why non-exact functors preserve almost-pro-isomorphisms, and why [every functor preserves pro-isomorphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Functor/ProZero.html#CategoryTheory.Functor.proIsomorphisms_whiskerRight).
- **Pure maps** ([`LinearMap.IsPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pure/Basic.html#LinearMap.IsPure), [`RingHom.IsPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Pure.html#RingHom.IsPure)) are the universally injective maps, and purity can be tested on finitely presented modules. A ring map is [faithfully flat exactly when it is flat and pure](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Pure.html#RingHom.faithfullyFlat_iff_flat_and_isPure). Almost purity (§5.2) and the purity of Kummer extensions (§5.9) will be stated in these terms.

### Roadmap coverage

Layer 0 is partial.
- §§0.1–0.4 are done for module towers and linear categories.
- Two-out-of-three for almost-pro-isomorphisms is not stated as such.
- Everything in `D^b` is missing: almost-pro-isomorphisms of complexes and the `R lim` half of §0.3.
- §0.5 is untouched.

Layer 2 is partial: §2.1 is done, and the uniform Banach material of §§2.2–2.9 has not started.

Layer 5 is partial. §5.1 is mostly done and §5.3 is done. The parts of §5.1 still missing are `Tor`-injectivity, stability under filtered colimits, the split-injection and lifting criteria, the generator criterion and products of pure ring maps. §5.2 and §§5.4–5.12 are untouched.

Layers 1, 3 and 4 are untouched.

## The frontier

- **The `D^b` statements of Layer 0** — what remains is almost-pro-isomorphisms of towers in `D^b`, with two-out-of-three, and the fact that they induce almost isomorphisms on `R lim`. These build on the module-tower lemmas and on DerivedModuleAlgebra §1.1.
- **Uniform annihilation through derived tensor products (§0.5)** — the uniform constants must survive `K ⊗^L −` for every complex `K`. This needs chain-level mapping cones and DerivedModuleAlgebra §0.2. Bhatt's derived Riemann extension theorem (§1.3) depends on it.
- **Complete §5.1, then almost purity (§5.2)** — §5.1 still lacks `Tor`-injectivity, filtered colimits, the split-injection criterion for finitely presented cokernels (present here only over complete Noetherian local rings), the generator criterion and products. Then come almost pure maps and almost flatness.
- **The annular tower (§1.1)** — the first step towards Bhatt's quantitative Riemann extension theorem; nothing for it is in the tree. Its Layer 0 inputs are in place; it needs PerfectoidSpaces P1.25, P2.3 and P2.4.
- **The norm–unit-ball dictionary and Banach root saturation (§§2.2–2.3)** — these need the spectral seminorm and uniformization from AdicSpacesPartII. The rest of Layer 2 builds on them.
