<!--tauceti-status:v1 {"roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"grid variation, reconstructions, cell averages, projection error, and conservation of the conservative update","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the Harten–Hyman–Lax theorem and Godunov's barrier, semi-discrete and fully discrete","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"weak solutions and Rankine–Hugoniot, elementary waves, Hugoniot and wave curves, Lax's theorem","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"9f1aaa2d832ac37e1fc2b0b7991c2477473fd18017053fc570f904a710e87a2d","roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: FiniteVolumeSchemesAndHyperbolicSystems

This file documents the status of the FiniteVolumeSchemesAndHyperbolicSystems roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 7, on Tadmor's entropy-conservative and entropy-stable fluxes, has all of its headline theorems. It is the one layer the roadmap marks as standing alone. Layers 1–6 on the finite volume theory of scalar conservation laws and Layers 8–9 on hyperbolic systems are untouched. The whole spine of grid functions, conservative schemes, the Lax–Wendroff theorem, monotone schemes and their convergence has still to be laid.

### Named results

- **Tadmor's characterization of entropy-conservative fluxes**: a consistent two-point flux is entropy conservative exactly when there is a consistent numerical entropy flux satisfying the cell equality, and Tadmor's flux is one such witness ([`entropyConservative_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservative_iff)).
- **Tadmor's characterization of entropy-stable fluxes**: the same statement with inequalities in place of equalities. The forward direction rests on the three-point identity, which writes the cell defect of Tadmor's flux as half the sum of the two interface defects ([`entropyStable_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyStable_iff)).
- **The semi-discrete cell entropy inequality**: along a solution of the semi-discrete scheme with an entropy-stable flux, the entropy of each cell decreases at least as fast as the difference of Tadmor's entropy fluxes across its interfaces, with no consistency hypothesis needed ([`hasDerivAt_entropy_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.hasDerivAt_entropy_le)).
- **The scalar entropy-conservative flux theorem**: for a strictly convex `C²` entropy and a `C¹` flux on an open interval, the flux `(ψ b − ψ a)/(w b − w a)` is continuous, equals an `η''`-weighted average of `f`, and is the unique entropy-conservative flux off the diagonal ([`entropyConservativeFlux_spec`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservativeFlux_spec)).

### Notable definitions and infrastructure

- **Tadmor's numerical entropy flux** ([`tadmorEntropyFlux`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.tadmorEntropyFlux)) is the explicit witness in both characterizations. It is also the flux that appears in the cell entropy inequality, so it is what a later discrete entropy argument for schemes will reuse.
- **The scalar entropy-conservative flux** ([`entropyConservativeFlux`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservativeFlux)) now comes with a Cauchy mean-value form ([`exists_mem_uIcc_entropyConservativeFlux_eq`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.exists_mem_uIcc_entropyConservativeFlux_eq)), which places its value in the range of `f` between the two states.

### Roadmap coverage

Layer 7 is done. Its characterization (7.1), the semi-discrete entropy inequality (7.2) and the scalar flux theorem (7.3) are all proved. Its worked Checks are not among the landed declarations: the viscosity form of entropy stability and the Burgers fluxes for the quadratic and logarithmic entropies. Layers 1–6 and 8–9 are untouched. This covers grid functions and conservative schemes, the Lax–Wendroff theorem, monotone and TVD schemes, convergence, order barriers, error estimates, the Riemann problem for systems and small total variation.

## The frontier

- **Layer 1, grid functions and conservative schemes**: still needed are the definitions of `gridTV`, cell averages, reconstructions and the conservative update, the variation identities and projection error of 1.1, and conservation of the update. Every scalar layer depends on it. Its reconstruction identity relies on GeometricMeasureTheory §3.3.
- **Godunov's barrier (5.2)**: the semi-discrete and fully discrete barriers for linear schemes use only the definitions of Layers 1 and 3. The roadmap's cited prior formalization already proves the fully discrete version in its own conventions.
- **The Crandall–Majda cell entropy inequality (3.4)**: this needs the monotone-scheme definitions of Layer 3. It is the discrete entropy inequality that Layer 4's convergence proof consumes, and it too has a cited prior formalization.
- **Rankine–Hugoniot (8.1)**: the weak-solution definition and the single-jump characterization open Layer 8, which stands apart from the scalar layers except for one Check against the scalar integral solutions.
- **Layer 7 Checks**: the viscosity-form criterion and the Burgers flux formulas are short consequences of the landed theorems and would round off the layer.
