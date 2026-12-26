<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartIII","to_sha":"29f3df25f8ea30b06c34d3f8eeb97136f1b83b55","ts":"2026-12-18T01:53:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F0","remaining":"global thickenings and their colimit comparison; general formal fibre products; actual coherent-sheaf comparison, existence and algebraization","state":"partial"},{"id":"Layer R2","remaining":"admissible formal schemes and blow-ups, generic fibres, Raynaud equivalence, geometric flattening and Hasse domains","state":"partial"},{"id":"Layer R3","remaining":"finite-module sheaves and descent, Kiehl equivalence and proper mapping, quasi-Stein A/B, vector bundles, proper GAGA and adic traces","state":"partial"}],"readme_sha":"b61737e0ac89917007c9f412443d22654a3ce963b6eba677578dac7956447b92","roadmap":"AdicSpacesPartIII","to_sha":"29f3df25f8ea30b06c34d3f8eeb97136f1b83b55"}-->
# Status: AdicSpacesPartIII

This file documents the status of the AdicSpacesPartIII roadmap up until `29f3df2` (2026-12-18T01:53:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine foundations of formal geometry, substantial algebra over complete rank-one valuation rings, and the Gel'fand spectrum theorem are established. All three layers remain partial: the global formal-scheme comparisons, Raynaud’s equivalence, and the main analytic coherent-sheaf theorems are still ahead.

### Named results

- **The formal-spectrum morphism correspondence** — [morphisms into a formal spectrum](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Morphism.html#TauCeti.FormalScheme.homSpfEquiv) are homomorphisms on global sections continuous on affine formal opens; in particular, [the formal-spectrum functor is fully faithful](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Spf/HomEquiv.html#TauCeti.FormalScheme.Spf.homEquiv).
- **Affine formal fibre products** — the fibre product of formal spectra is the [formal spectrum of the completed tensor product](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Spf/Pullback.html#TauCeti.FormalScheme.Spf.tensorPullbackIso).
- **Finite presentation over valuation rings** — [flat algebras topologically of finite type are topologically of finite presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.html#TauCeti.Huber.isTopologicallyFinitePresentation_of_flat), and [such finitely presented algebras are coherent](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.html#TauCeti.Huber.IsTopologicallyFinitePresentation.isCoherentRing), over complete rank-one valuation bases without assuming discrete valuation.
- **Berkovich’s spectral formula** — the spectral seminorm is the [supremum of evaluations on the spectrum](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.smoothingFun_eq_sSup), with attainment for nonempty spectrum; the spectrum is [compact](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.html#TauCeti.Spectrum.instCompactSpace) and [nonempty for nontrivial normed commutative rings](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.instNonempty).
- **The trace-form criterion for étaleness** — a finite projective algebra is [étale exactly when its trace pairing is perfect](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Projective.html#Algebra.etale_iff_projectiveTraceForm_bijective); its trace also has a [categorical realization](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.html#LinearMap.projectiveTrace_eq_categoricalTrace) and [transitivity in towers](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Projective.html#Algebra.projectiveTrace_trans).

### Notable definitions and infrastructure

- **Formal gluing and ideals of definition** — [gluing along open subschemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Gluing.html#TauCeti.FormalScheme.GlueData.glued) and [ideal sheaves of definition](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/IdealSheaf.html#TauCeti.FormalScheme.IdealSheafData.IsIdealOfDefinition) support the passage from affine constructions to global thickenings.
- **Coherent modules on formal schemes** — the [category of locally finitely presented structure modules](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Modules.html#TauCeti.FormalScheme.Coh) is defined, with pullback and direct image on ambient module categories; its affine comparison with finite modules still needs the bridge from compatible systems to actual sheaves.
- **Dense inverse towers** — [vanishing of the first derived inverse limit](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/Normed.html#TauCeti.CompactCoefficients.Tower.subsingleton_limOne_of_denseRange) holds for complete normed abelian groups with continuous dense transitions, providing an input to quasi-Stein arguments.

### Roadmap coverage

F0 is partial: F0.1’s adic-ring constructions and F0.2’s affine formal spectrum are established; F0.3 has morphism correspondence, gluing and ideal-sheaf data, and F0.4 has affine fibre products. Global thickening systems and their comparison with formal schemes, general formal fibre products, and the coherent-sheaf comparison needed for existence and algebraization remain. R2 is partial through its valuation-ring algebra, algebraic flattening inputs and fractional valuation bounds; admissible formal geometry, generic fibres and Raynaud’s theorem remain. R3 is partial: R3.9 is done, and R3.5’s [uniform-ring characterization](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Uniform/Normed.html#TauCeti.Huber.isUniform_tfae), dense-tower results and R3.8’s algebraic trace theory are established. Kiehl’s sheaf equivalence, quasi-Stein Theorems A and B, proper mapping, proper GAGA and adic correspondence operators remain.

## The frontier

- **Global thickenings and their colimit** — construct the scheme thickenings of a formal scheme from an ideal of definition and prove the comparison with adic thickening systems having finite-type first-order ideal.
- **General formal fibre products** — extend the completed-tensor-product construction from affine formal schemes by gluing, with the roadmap’s existence hypotheses.
- **The affine coherent-sheaf equivalence** — identify actual coherent structure modules on a noetherian formal spectrum with finite modules; the compatible-system version already has [its equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicThickeningSystem/CoherentFormalModule/Spf.html#TauCeti.AlgebraicGeometry.AdicThickeningSystem.CoherentFormalModule.spfEquivFGModuleCat).
- **Admissible formal models and generic fibres** — build these geometric carriers and their blow-ups to reach Raynaud’s equivalence and flattening by admissible blow-up.
- **Kiehl’s coherent-sheaf equivalence** — construct associated sheaves and finite-module acyclicity and descent; the proper-mapping and GAGA comparisons remain subsequent goals.
