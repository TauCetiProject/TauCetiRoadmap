<!--tauceti-status:v1 {"roadmap":"GlimmEffros","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"}],"readme_sha":"93a715347c5b6164e925e2d50f36426946a64e5d4f50b049412dffe543ae6471","roadmap":"GlimmEffros","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: GlimmEffros

This file documents the status of the GlimmEffros roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. The Glimm–Effros dichotomy for Borel equivalence relations on Polish spaces is proved, along with its Borel-reducibility form. Everything beneath it is in the tree index as well: the local G₀ dichotomy with its exclusivity, Miller's Proposition 11, and the preparatory Layers 0 and 1.

### Named results

- **The Glimm–Effros dichotomy** — a Borel equivalence relation on a Polish space is smooth if and only if E₀ has no continuous embedding into it. This is the theorem of Harrington, Kechris and Louveau, proved here by Miller's route, which needs no forcing ([`Setoid.glimm_effros`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GlimmEffros.html#Setoid.glimm_effros)).
- **The dichotomy for Borel reducibility** — on a standard Borel space, a Borel equivalence relation is smooth exactly when E₀ is not Borel reducible to it. The new direction is that [a non-smooth relation receives a Borel reduction of E₀](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GlimmEffros.html#Setoid.borelReducible_eZero_of_not_isSmooth) ([`Setoid.isSmooth_iff_not_borelReducible_eZero`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GlimmEffros.html#Setoid.isSmooth_iff_not_borelReducible_eZero)).
- **Miller's local G₀ dichotomy** — take an even/odd choice `(I, J)` and analytic `E` and `G` on a Hausdorff space. Either the pairs of `G` related by some smooth `F ≥ E` are countably Borel colorable, or a continuous map of Cantor space sends `G_I` into `G` and `H_J` into `E`. It needs neither symmetry nor irreflexivity of `G` ([`TauCeti.local_g0_dichotomy`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Dichotomy.html#TauCeti.local_g0_dichotomy)), and the two alternatives [exclude each other](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Exclusivity.html#TauCeti.local_g0_dichotomy_exclusive).
- **Miller's Proposition 11** — let `R` be a meagre equivalence relation on Cantor space containing the edges of `H_J`, and `C` a closed set of `R`-related pairs. Then a continuous map reduces E₀ to `R` and sends distinct points outside `C` ([`TauCeti.exists_continuous_reduction_eZero_of_isClosed`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/MeagreReduction.html#TauCeti.exists_continuous_reduction_eZero_of_isClosed)).
- **Smoothness from a local coloring** — if some smooth `F ⊇ E` admits a countable Borel coloring of `F ∖ E`, then `E` is smooth. This is how the coloring alternative becomes smoothness in the main theorem ([`Setoid.isSmooth_of_hasCountableBorelColoring`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalColoring.html#Setoid.isSmooth_of_hasCountableBorelColoring)).

### Notable definitions and infrastructure

- **Miller's approximation data.** [`LocalGZero.Data`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Approximation.html#TauCeti.LocalGZero.Data) packages the parametrizations of points, edges and words. Over it sit [global approximations](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Approximation.html#TauCeti.LocalGZero.GlobalApproximation), which form a countable type, [compatible local approximations](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Approximation.html#TauCeti.LocalGZero.Data.localApproximations) and terminality. The derivative recursion and the fusion limit run on this structure, and the [dichotomy for arbitrary parametrizing data](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/LocalGZero/Dichotomy.html#TauCeti.LocalGZero.Data.exists_isSmooth_hasCountableBorelColoring_or_exists_continuous) is stated in these terms.
- **The graphs `H_J` and the even/odd choice.** [`orientedHJ`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/HJGraph.html#TauCeti.orientedHJ) is built from pairs of words, and [`IsEvenOdd`](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/HJGraph.html#TauCeti.IsEvenOdd) fixes one word at each even length and one pair at each odd length. These are the target graphs of the local dichotomy, and Proposition 11 is phrased against them.
- **Parametrizing analytic spaces.** A nonempty space carrying an analytic equivalence relation [is a continuous image of Baire space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Constructions/Polish/Analytic.html#MeasureTheory.exists_nat_nat_continuous_surjective_of_analyticSet). This lets Layer 2 work on Hausdorff spaces that need not be second countable.

### Roadmap coverage

Every layer is done. Layers 0 and 1 were done before. For Layer 2, §§2.1–2.2 are realised by the approximation and terminality declarations, including Miller's Lemmas 6 and 8. §§2.3–2.4 are realised by `local_g0_dichotomy`, and §2.5 by its exclusivity, together with Lemma 4 for `E_J` and Proposition 3 for Borel maps. Layer 3 is done through Proposition 11, which also has a variant for nowhere dense `C`. Layer 4 is done through `glimm_effros`. Layer 5 is done through the reducibility form, which is stated on standard Borel spaces rather than only on Polish ones.

## The frontier

- **Nothing remains on this roadmap.** All the milestones of Layers 0–5 are in the tree index.
- **The bi-analytic Hausdorff form (Miller's Theorem 13 in full).** The README places this outside the roadmap. [The embedding half](https://taucetiproject.org/docs/TauCeti/SetTheory/Descriptive/GlimmEffros.html#Setoid.exists_continuous_injective_reduction_eZero_of_orientedGS_orientedHJ) is already stated for Borel relations on Hausdorff spaces, so what such an extension would need is unclear from the supplied material.
- **Downstream use.** The BorelEquivalenceRelations roadmap names the converse of the easy half (its §5.4), and `Setoid.borelReducible_eZero_of_not_isSmooth` now supplies it.
