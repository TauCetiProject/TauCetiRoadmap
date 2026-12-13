<!--tauceti-status:v1 {"roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"grid variation, cell averages, reconstructions, projection error, and conservation of the conservative update","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the Harten–Hyman–Lax theorem and Godunov's barrier, semi-discrete and fully discrete","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"hyperbolicity and elementary waves, fans as weak solutions, Hugoniot and wave curves, Lax's theorem; the scalar Check of 8.1","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"1915d584d0746d93e4b8bb2baf4fdc5778816a6b8bea39c0eb3abf0768688802","roadmap":"FiniteVolumeSchemesAndHyperbolicSystems","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: FiniteVolumeSchemesAndHyperbolicSystems

This file documents the status of the FiniteVolumeSchemesAndHyperbolicSystems roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 7 has all of its headline theorems. It covers Tadmor's entropy-conservative and entropy-stable fluxes, and it stands alone in the roadmap. Layer 8, on the Riemann problem for systems, has begun with the Rankine–Hugoniot condition. Nothing has landed for the finite volume theory of scalar laws in Layers 1–6 or for the small-total-variation theory of Layer 9.

### Named results

- **The Rankine–Hugoniot condition**: a single jump from `a` to `b` with speed `s` is a weak solution with Riemann data from `a` to `b` exactly when `f b − f a = s(b − a)` ([`isWeakConservationLaw_singleJump_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.isWeakConservationLaw_singleJump_iff)).
- **Tadmor's characterization of entropy-conservative fluxes**: a consistent two-point flux is entropy conservative exactly when some consistent numerical entropy flux satisfies the cell equality. Tadmor's flux is one such witness ([`entropyConservative_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservative_iff)).
- **Tadmor's characterization of entropy-stable fluxes**: the same statement with inequalities in place of equalities. It rests on a three-point identity that writes the cell defect of Tadmor's flux as half the sum of the two interface defects ([`entropyStable_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyStable_iff)).
- **The semi-discrete cell entropy inequality**: along a solution of the semi-discrete scheme with an entropy-stable flux, each cell's entropy decreases at least as fast as the difference of Tadmor's entropy fluxes across its interfaces. No consistency hypothesis is needed ([`hasDerivAt_entropy_le`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.hasDerivAt_entropy_le)).
- **The scalar entropy-conservative flux theorem**: take a strictly convex `C²` entropy and a `C¹` flux on an open interval. Then the flux `(ψ b − ψ a)/(w b − w a)` is continuous, equals an `η''`-weighted average of `f`, and is the only entropy-conservative flux off the diagonal ([`entropyConservativeFlux_spec`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservativeFlux_spec)).

### Notable definitions and infrastructure

- **Weak solutions of a conservation law** ([`IsWeakConservationLaw`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.IsWeakConservationLaw)): a measurable, essentially bounded `u` on `(0, ∞) × ℝ` that satisfies the integral identity against compactly supported `C¹` test functions. Together with the [Riemann datum](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/RankineHugoniot.html#TauCeti.riemannData), this is the notion that Layer 8's shocks, fans and Lax's theorem are stated in.
- **Tadmor's numerical entropy flux** ([`tadmorEntropyFlux`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.tadmorEntropyFlux)) is the explicit witness in both characterizations and the flux in the cell entropy inequality. A later discrete entropy argument for schemes can reuse it.
- **The scalar entropy-conservative flux** ([`entropyConservativeFlux`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.html#TauCeti.entropyConservativeFlux)) also has a Cauchy mean-value form, which places its value in the range of `f` between the two states.

### Roadmap coverage

Layer 7 is done: the characterization (7.1), the semi-discrete inequality (7.2) and the scalar flux theorem (7.3) are proved. Its worked Checks are not among the landed declarations; these are the viscosity form of entropy stability and the Burgers fluxes. Layer 8 is partial. The Rankine–Hugoniot headline of §8.1 is proved, but its scalar Check against integral solutions has not landed. Nothing has landed for §§8.2–8.5, which cover hyperbolicity and elementary waves, Hugoniot curves, wave curves and Lax's theorem. Layers 1–6 and Layer 9 are untouched. Between them they cover grid functions and conservative schemes, the Lax–Wendroff theorem, monotone and TVD schemes, convergence, order barriers, error estimates and small total variation.

## The frontier

- **Fans are weak solutions (8.2)**: this needs the definitions of strict hyperbolicity, Lax shocks, contacts, rarefaction fans and Riemann fans, and then a proof that `W(x/t)` is a weak solution. The route glues pieces along jumps by the now-proved Rankine–Hugoniot condition.
- **Layer 1, grid functions and conservative schemes**: still needed are `gridTV`, cell averages, reconstructions, the conservative update, the variation identities and projection error of 1.1, and conservation of the update. Every scalar layer depends on it. The reconstruction identity relies on GeometricMeasureTheory §3.3.
- **Godunov's barrier (5.2)**: the semi-discrete and fully discrete barriers for linear schemes use only the definitions of Layers 1 and 3, not their theorems.
- **The Crandall–Majda cell entropy inequality (3.4)**: this needs the monotone-scheme definitions of Layer 3. It is the discrete entropy inequality that Layer 4's convergence proof consumes.
- **Checks for Layers 7 and 8.1**: the viscosity-form criterion and the Burgers flux formulas follow quickly from landed theorems. The scalar identification of weak solutions with integral solutions needs the `IsIntegralSolution` definition from HamiltonJacobiAndConservationLaws §5.1.
