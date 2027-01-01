<!--tauceti-status:v1 {"roadmap":"LogConcaveFunctionalInequalities","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"f2f8a9ebc858be9ba19bcaee8a880e3a8281b396a5c1a9da1c64a2b2a53d7e50","roadmap":"LogConcaveFunctionalInequalities","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: LogConcaveFunctionalInequalities

This file documents the status of the LogConcaveFunctionalInequalities roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is complete. All four layers are done: the Gibbs-law foundations, Talagrand, HWI and the Bakry–Émery inequalities, the Otto–Villani theorem, and entropy dissipation and exponential decay along the Fokker–Planck equation. The Gaussian sharpness checks are proved as theorems too. Two milestones (2.3 and 2.4) were reached by a different route than the README's.

### Named results

- **The Bakry–Émery criterion** — the Gibbs law of a κ-strongly convex potential with κ > 0 satisfies the logarithmic Sobolev inequality with constant 1/κ ([`StrongConvexOn.logSobolevInequality_gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/BakryEmery.html#StrongConvexOn.logSobolevInequality_gibbsMeasure)). It is proved from the Prékopa–Leindler property through the exponential form Ent(e^g) ≤ (2κ)⁻¹ ∫ ‖∇g‖² e^g, not from HWI. A companion theorem extends it to bounded C¹ test functions with bounded gradient ([`LogSobolevInequality.apply_of_bounded`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/CompactSupport.html#MeasureTheory.Measure.LogSobolevInequality.apply_of_bounded)).
- **Talagrand's transport inequality** — for a κ-strongly convex potential, W₂(ν, π)² ≤ (2/κ) KL(ν ‖ π) for every probability law ν. No differentiability of V and no moment hypothesis on ν is needed ([`wassersteinEDist_sq_le_klDiv_gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Talagrand.html#TauCeti.wassersteinEDist_sq_le_klDiv_gibbsMeasure)).
- **The Otto–Villani theorem** — a probability measure on a finite-dimensional space that satisfies a logarithmic Sobolev inequality with constant C > 0 satisfies W₂² ≤ 2C KL ([`LogSobolevInequality.wassersteinEDist_sq_le_klDiv`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/OttoVillani.html#MeasureTheory.Measure.LogSobolevInequality.wassersteinEDist_sq_le_klDiv)). The proof goes through the Bobkov–Götze dual form along the Hopf–Lax evolution.
- **The HWI inequality** — for a Gibbs law with finite second moment and curvature bound κ of either sign, KL ≤ W₂ √I − (κ/2) W₂² ([`StrongConvexOn.klDiv_le_hwi`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/HWI.html#StrongConvexOn.klDiv_le_hwi)). It holds for compactly supported probability densities with Lipschitz gradient, a wider class than the README's C² densities.
- **Exponential entropy decay along Fokker–Planck** — along a classical solution, KL decays like exp(−2κ(t − s)) for a κ-strongly convex potential ([`IsClassicalFokkerPlanckFlow.klDiv_le_exp_mul_klDiv_of_strongConvexOn`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FokkerPlanck/Entropy/Decay.html#TauCeti.IsClassicalFokkerPlanckFlow.klDiv_le_exp_mul_klDiv_of_strongConvexOn)). More generally it decays like exp(−(2/C)(t − s)) under any logarithmic Sobolev inequality with constant C. For the quadratic potential the rate 2κ is [shown optimal](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FokkerPlanck/Entropy/GaussianTranslate.html#TauCeti.forall_klDiv_le_exp_mul_klDiv_div_two_mul_norm_sq_iff).

### Notable definitions and infrastructure

- **Classical Fokker–Planck flows.** [`IsClassicalFokkerPlanckFlow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FokkerPlanck/Entropy/Dissipation.html#TauCeti.IsClassicalFokkerPlanckFlow) packages a positive C² density solving ∂ₜh = Δh − ⟪∇V, ∇h⟫ against π, with the integrability needed to differentiate the entropy and integrate by parts. That is what makes the dissipation identity d/dt KL = −I ([`hasDerivAt_klDiv_of_isClassicalFokkerPlanckFlow`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FokkerPlanck/Entropy/Dissipation.html#TauCeti.hasDerivAt_klDiv_of_isClassicalFokkerPlanckFlow)) provable. The Gaussian translate flow is a worked instance.
- **The Gibbs law** [`gibbsMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gibbs/Potential.html#TauCeti.gibbsMeasure) is Mathlib's tilt of Lebesgue measure by −V. For the quadratic potential it is identified with the Gaussian law with covariance κ⁻¹ I. That identification lets the sharpness theorems for Talagrand and for the logarithmic Sobolev and Poincaré constants be stated as exact "if and only if" bounds.
- **The two inequalities and relative Fisher information.** [`LogSobolevInequality`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/LogSobolev.html#MeasureTheory.Measure.LogSobolevInequality) and [`relativeFisherInformation`](https://taucetiproject.org/docs/TauCeti/InformationTheory/FisherInformation/Relative.html#MeasureTheory.Measure.relativeFisherInformation) carry the entropy form KL ≤ (C/2) I that links Layer 2 to Layer 4.

### Roadmap coverage

All four layers are done. Layer 1 (Gibbs laws, the two inequalities, relative Fisher information, logarithmic Sobolev implies Poincaré) was finished earlier. Layer 2 is done: Talagrand (2.1), HWI (2.2) and Bakry–Émery (2.3) are all in the tree. The Poincaré inequality of 2.4 was proved earlier by Prékopa–Leindler and now also follows from 2.3 by way of 1.2. Layer 3, the Otto–Villani theorem, is done. Layer 4 is done: the classical flow predicate, entropy dissipation (4.1) and exponential decay (4.2) are proved, the last on any interval of times rather than only (0, ∞). The README's Gaussian checks now hold as theorems: equality on translates for Talagrand and HWI, and sharp constants and decay rate.

## The frontier

- **No roadmap milestone remains open.** Every target named in Layers 1–4 is realised in the tree.
- **The README's HWI-to-Bakry–Émery route.** It was not needed and is not in the tree: the Bakry–Émery inequality came by Prékopa–Leindler. Deriving it from HWI by approximation would add a second proof, not a missing result.
- **Out-of-scope follow-ons.** The README explicitly leaves aside the existence and regularity of classical Fokker–Planck solutions from given data, so the decay theorems apply to flows taken as hypotheses.
