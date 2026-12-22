<!--tauceti-status:v1 {"roadmap":"PerfectoidSpacesPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the D^b versions of §0.1 and §0.3 (two-out-of-three, R lim); linear functors (§0.4); uniform annihilation through derived tensor products (§0.5)","state":"partial"},{"id":"Layer 1","remaining":"the annular tower and Bhatt's quantitative Riemann extension theorem with its derived and limit forms","state":"untouched"},{"id":"Layer 2","remaining":"the uniform Banach material: norm-unit-ball dictionary, Banach root saturation, localisations, uniform limits and colimits, root algebras (2.2-2.9)","state":"partial"},{"id":"Layer 3","remaining":"almost perfectoid algebras and André's perfectoid Riemann extension theorem","state":"untouched"},{"id":"Layer 4","remaining":"almost Galois theory, ramified almost purity and the perfectoid Abhyankar lemma","state":"untouched"},{"id":"Layer 5","remaining":"Tor-injectivity, colimits, generator criterion and products for purity; almost purity (5.2) and the Kummer tower (5.3-5.12)","state":"partial"}],"readme_sha":"efbc82c8c4436e55179e9a914bb8533090c37c69d0c794b0d35ef96cf013eea8","roadmap":"PerfectoidSpacesPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: PerfectoidSpacesPartII

This file documents the status of the PerfectoidSpacesPartII roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is the most advanced layer. Bhatt's almost-pro-zero calculus (§0.1), the uniform towers of §0.2 and the derived-limit lemmas for module towers (§0.3) are in place, while linear functors, derived tensor products and everything in `D^b` are still missing. Layers 2 and 5 each have only their opening section: André's closures and pure maps. None of the headline theorems has started: the quantitative and perfectoid Riemann extension theorems, the perfectoid Abhyankar lemma and André's flatness theorem.

### Named results

- **Bhatt's Lemma 3.4 for module towers** — the [limit](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_lim) and the [first derived limit](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.IsAlmostProZero.isAlmostZero_limOne) of an almost-pro-zero tower are almost zero.
- **Bhatt's Lemma 3.5 for module towers** — an almost-pro-isomorphism of towers of modules induces almost isomorphisms on `lim` and `lim¹` ([`isAlmostIso_limMap_of_almostProIsomorphism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.isAlmostIso_limMap_of_almostProIsomorphism), [`isAlmostIso_limOneMap_of_almostProIsomorphism`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/TowerLimit.html#TauCeti.Almost.BasicSetup.isAlmostIso_limOneMap_of_almostProIsomorphism)). The version for coherent towers in `D^b` is not established.
- **Almost-pro-zero diagrams form a Serre class** — over a cofiltered index category they contain zero and are closed under subobjects, quotients and extensions ([`isSerreClass_isAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.isSerreClass_isAlmostProZero)).
- **André's comparison of closures, corrected** — the complete integral closure away from `t` always [lies in](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.awayCompleteIntegralClosure_le_rootSaturation_pRootClosure) the root saturation of the `p`-root closure. The two are [equal](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.awayCompleteIntegralClosure_eq_rootSaturation_pRootClosure) when some `t^N` carries the `p`-root closure into `R`. The roadmap gives a counterexample showing that André's Remarque 2.5.6 needs this hypothesis.
- **Faithfully flat means flat and pure** — a ring homomorphism is faithfully flat exactly when it is flat and universally injective ([`RingHom.faithfullyFlat_iff_flat_and_isPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Pure.html#RingHom.faithfullyFlat_iff_flat_and_isPure)).

### Notable definitions and infrastructure

- **Almost-pro-zero and uniformly almost-pro-zero towers** ([`IsAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/ProZero.html#TauCeti.Almost.BasicSetup.IsAlmostProZero), [`IsUniformlyAlmostProZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/UniformProZero.html#TauCeti.Almost.BasicSetup.IsUniformlyAlmostProZero)). The uniform notion fixes how far up the tower one must go independently of the level. Layer 1 states Bhatt's quantitative Riemann extension theorem in this form, and with it the [uniform almost-pro-isomorphisms](https://taucetiproject.org/docs/TauCeti/RingTheory/Almost/UniformProZero.html#TauCeti.Almost.BasicSetup.IsUniformAlmostProIso) out of a constant module.
- **The `p`-root closure and its relatives** ([`pRootClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.pRootClosure), [`awayCompleteIntegralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#TauCeti.awayCompleteIntegralClosure), the algebraic [root saturation](https://taucetiproject.org/docs/TauCeti/RingTheory/IntegralClosure/PRootClosure.html#Subalgebra.rootSaturation)). These ring-level objects are what the Banach root saturation of §2.3 is built from.
- **Pure maps** ([`LinearMap.IsPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pure/Basic.html#LinearMap.IsPure), [`RingHom.IsPure`](https://taucetiproject.org/docs/TauCeti/RingTheory/RingHom/Pure.html#RingHom.IsPure)), defined as universally injective maps and testable on finitely presented modules. Almost purity (§5.2) and the purity of Kummer extensions (§5.9) will be stated in these terms.

### Roadmap coverage

Layer 0 is partial.
- §0.1 is done for module towers. Two-out-of-three for almost-pro-isomorphisms is not stated as such, and the `D^b` version is missing.
- §0.2 is done: the definition, sub- and quotient towers, enlarging the constants, comparison with almost-pro-zero for `tg`, and the criterion for uniform almost-pro-isomorphisms.
- §0.3 is done for module towers but not for coherent towers in `D^b`.
- §0.4 and §0.5 are untouched.

Layer 2 is partial. §2.1 is done, and the uniform Banach material of §2.2–2.9 has not started. Layer 5 is partial. Most of §5.1 is done: purity tested on finitely presented modules, the flat–pure characterisation of faithful flatness, and flatness descending along pure maps. §5.2–5.12 are untouched. Layers 1, 3 and 4 are untouched.

## The frontier

- **Linear functors (§0.4)** — Bhatt's Lemma 3.6: an `A`-linear functor such as `Hom`, `Ext`, `⊗` or `Tor` applied termwise preserves almost-pro-zero towers. Nothing for it is in the tree yet.
- **The `D^b` statements of Layer 0** — almost-pro-isomorphisms of towers in `D^b` with two-out-of-three, and the fact that they induce almost isomorphisms on `R lim` (the second half of §0.3). This builds on the module-tower lemmas now in place and on DerivedModuleAlgebra §1.1.
- **Uniform annihilation through derived tensor products (§0.5)** — the uniform constants must survive `K ⊗^L −` for every complex `K`. This needs chain-level mapping cones and DerivedModuleAlgebra §0.2. Bhatt's derived Riemann extension theorem (§1.3) depends on it.
- **Complete §5.1, then almost purity (§5.2)** — still missing are `Tor`-injectivity, stability under filtered colimits, the split-injection criterion for finitely presented cokernels, the generator criterion and products of pure ring maps. After those come almost pure maps and almost (faithful) flatness.
- **The norm–unit-ball dictionary and Banach root saturation (§2.2–2.3)** — these need the spectral seminorm and uniformization from AdicSpacesPartII. They lead to the Banach localisations, uniform limits and root algebras of Layer 2.
