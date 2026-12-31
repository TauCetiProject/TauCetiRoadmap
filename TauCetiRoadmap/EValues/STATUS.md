<!--tauceti-status:v1 {"roadmap":"EValues","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 target 2: a test φ has level α under the null iff φ/α is an e-variable","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"26d323f5b8f52fa3480e19976113ca2e4f6464a3433d003d9ad36692418fdedc","roadmap":"EValues","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: EValues

This file documents the status of the EValues roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for one target in §1.2, the description of tests as e-variables. It covers e-variables, p-variables and calibration, classes closed under lower limits, and the Komlós lemma for `[0, ∞]`-valued functions. Utilities, numeraires, the reverse information projection and products (Layers 2–5) have not begun, so none of the three headline theorems is in reach yet.

### Named results

- **The Komlós lemma for nonnegative functions** — every sequence of measurable functions with values in `[0, ∞]` has convex combinations of its tails that converge almost everywhere for an s-finite measure, with no integrability assumed and with a limit that may be infinite (Delbaen–Schachermayer, Lemma A1.1; [`TauCeti.komlos_ennreal`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Komlos.html#TauCeti.komlos_ennreal)).
- **Vovk–Wang calibration** — a nonincreasing `f`, zero on `(1, ∞]`, with `∫₀¹ f ≤ 1`, turns every p-variable into an e-variable ([`TauCeti.IsPVar.lintegral_comp_le_one`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/PValue.html#TauCeti.IsPVar.lintegral_comp_le_one)). Conversely, such an `f` is a calibrator for the uniform law only if `∫₀¹ f ≤ 1` ([`Antitone.forall_isPVar_lintegral_comp_le_one_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/PValue.html#Antitone.forall_isPVar_lintegral_comp_le_one_iff)).
- **Markov's inequality for e-values** — if `X` has integral at most `1` under every measure of the null, then `1/X` is a p-variable ([`Measurable.isPVar_inv_of_lintegral_le_one`](https://taucetiproject.org/docs/TauCeti/Statistics/Testing/PValue.html#Measurable.isPVar_inv_of_lintegral_le_one)).
- **The largest infinite set of a class** — for an s-finite `P`, a convex class closed under lower limits has an element that is infinite, up to `P`-null sets, wherever any element is ([`TauCeti.IsEVarClass.exists_forall_ae_eq_top`](https://taucetiproject.org/docs/TauCeti/Statistics/EValue/Class.html#TauCeti.IsEVarClass.exists_forall_ae_eq_top)). The existence of numeraires will need this at points where the utility's derivative vanishes.

### Notable definitions and infrastructure

- **E-variables and randomized e-variables** ([`TauCeti.IsEVar`](https://taucetiproject.org/docs/TauCeti/Statistics/EValue/Basic.html#TauCeti.IsEVar), [`TauCeti.IsRandEVar`](https://taucetiproject.org/docs/TauCeti/Statistics/EValue/Basic.html#TauCeti.IsRandEVar)) are defined for an arbitrary set of measures, with no topology or domination. They come with convexity, closure under lower limits, and pullback along measurable maps and Markov kernels. The equivalence of the two definitions through the mean is in place, and §2.3 will use it to show that randomization does not help.
- **Classes of e-variables** ([`TauCeti.IsEVarClass`](https://taucetiproject.org/docs/TauCeti/Statistics/EValue/Class.html#TauCeti.IsEVarClass)) are the setting of the existence theorem of §3.2. The e-variables of a sub-probability null form one, and so do its bounded or sub-σ-algebra-measurable parts.
- **A Cauchy selection lemma in inner product spaces** ([`Antitone.exists_forall_mem_cauchySeq_of_norm_sq_le_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/Minimal.html#Antitone.exists_forall_mem_cauchySeq_of_norm_sq_le_inner)) is the `L²` step behind the Komlós lemma. It is applied to `e^(−X)`. A [version of Komlós for decreasing convex sets](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Komlos.html#Antitone.exists_forall_mem_ae_tendsto_of_convex) comes with it.

### Roadmap coverage

Layer 1 is done except for §1.2 target 2. All of §1.1, §1.3 and §1.4 is proved, together with the roadmap's checks for them: the Bernoulli `1/4` null, the Dirac null with an infinite e-value, the integral-one functions that do not form a class, and the Rademacher and `X_n = n` examples for Komlós. In §1.2, p-variables, Markov's bound and calibration in both directions are proved. A search of the tree finds no statement that a test `φ` of level `α` is the same thing as an e-variable `φ/α`. Layers 2, 3, 4 and 5 are untouched: the tree has no `EVarUtility`, `maxEVarUtility`, numeraire, `ripr`, `effectiveSet`, `klIntegral` or product statement. The suppliers they rely on, [`MeasureTheory.erealIntegral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/EReal/Basic.html#MeasureTheory.erealIntegral) and [`TauCeti.klBin`](https://taucetiproject.org/docs/TauCeti/InformationTheory/KullbackLeibler/Bernoulli.html#TauCeti.klBin), are in the tree.

## The frontier

- **Tests as bounded e-variables (§1.2 target 2)** — for `0 < α < ∞` and measurable `φ : 𝓧 → [0, 1]`, `φ` has level `α` under every measure of the null if and only if `φ/α` is an e-variable. This is the last gap in Layer 1 and needs nothing new.
- **Utilities of an e-value (§§2.1–2.2)** — `EVarUtility` with its extended derivative, the tangent inequality and the monotonicity of the derivative, then the logarithm and the bounded logarithms `boundedLog N`. The extended integral they rely on is available, and the README marks the Statlib files for these sections as free to copy.
- **The maximal expected utility (§2.3)** — `maxEVarUtility` and its randomized version, their equality by Jensen's inequality and the equivalence of the randomized and plain definitions already proved, and the data-processing inequality.
- **Existence and uniqueness of the numeraire (§§3.1–3.2)** — the Larsson–Ramdas–Ruf theorem. The class infrastructure and the Komlós lemma it rests on are in place, so the remaining prerequisite is Layer 2.
- **The reverse information projection and strong duality (Layer 4), and products (Layer 5)** — these wait on the numeraire.
