<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartIII","to_sha":"0cd6d2dfa0234c34a906974f211ac745f8479110","ts":"2026-12-31T20:24:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer F0","remaining":"formal schemes from abstract towers; general fibre products; essential surjectivity in the affine coherent equivalence; existence and algebraization","state":"partial"},{"id":"Layer R2","remaining":"admissible formal schemes and blow-ups, generic fibres, Raynaud's theorem, flattening and Hasse domains","state":"partial"},{"id":"Layer R3","remaining":"glueing-square descent, associated sheaves and Kiehl's equivalence, quasi-Stein A/B, vector bundles, proper mapping, GAGA, adic traces","state":"partial"}],"readme_sha":"865b1b5ed5213c46498a747a4825397d36452866da6b0dd2c234219cb18a61c6","roadmap":"AdicSpacesPartIII","to_sha":"0cd6d2dfa0234c34a906974f211ac745f8479110"}-->
# Status: AdicSpacesPartIII

This file documents the status of the AdicSpacesPartIII roadmap up until `0cd6d2d` (2026-12-31T20:24:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The affine theory of formal schemes, the description of a formal scheme by its thickenings, the algebra of formal models over complete rank-one valuation rings, and the Gel'fand spectrum theorem are established. All three layers are partial: Raynaud's theorem, Grothendieck's existence theorem for formal schemes, Kiehl's theorems and proper GAGA are not proved.

### Named results

- **Formal schemes as colimits of thickenings** — a formal scheme is [the colimit of the schemes cut out by powers of any ideal of definition](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Thickening/Colimit.html#TauCeti.FormalScheme.isColimitThickeningCocone), and morphisms respecting such ideals are [compatible families on the thickenings](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Thickening/Colimit.html#TauCeti.FormalScheme.mapThickeningEquiv).
- **The formal-spectrum morphism correspondence** — [morphisms into a formal spectrum](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Morphism.html#TauCeti.FormalScheme.homSpfEquiv) are homomorphisms to global sections that are continuous on affine formal opens.
- **Finite presentation over valuation rings** — over a complete rank-one valuation ring, [flat algebras topologically of finite type are topologically of finite presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.html#TauCeti.Huber.isTopologicallyFinitePresentation_of_flat), without assuming the valuation discrete.
- **Berkovich's spectral formula** — the spectral seminorm is the [supremum of evaluations on the spectrum](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.html#TauCeti.Spectrum.smoothingFun_eq_sSup).
- **The trace-form criterion for étaleness** — a finite projective algebra is [étale exactly when its trace pairing is perfect](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Projective.html#Algebra.etale_iff_projectiveTraceForm_bijective).

### Notable definitions and infrastructure

- **Coherent modules on formal schemes.** On a locally noetherian formal scheme they form [an abelian category](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Coherent/Basic.html#TauCeti.FormalScheme.cohAbelian). Over a noetherian adic ring, [the sheaf attached to a finite module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Spf/CompletedTilde/Basic.html#TauCeti.FormalScheme.Spf.completedTilde) defines an exact and [fully faithful](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Spf/CompletedTilde/Sections.html#TauCeti.FormalScheme.Spf.instFullFGModuleCatCohOfSpfCompletedTilde) functor to coherent modules on the formal spectrum.
- **Glueing squares.** The [Kedlaya-Liu notion](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/GlueingSquare.html#TauCeti.Huber.GlueingSquare) is the setting for Kiehl's descent of modules; the required [factorization of matrices near the identity](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Ultra/Factorization.html#Matrix.GeneralLinearGroup.exists_map_mul_map_eq) is proved.
- **Laurent sequences with module coefficients.** For a two-piece Laurent cover of a classical affinoid, the sequence for an algebraic module is [exact in the middle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/LaurentCover/Module.html#TauCeti.LaurentCover.exact_moduleAugmentation_moduleDiff) and [surjective at the end](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/LaurentCover/Module.html#TauCeti.LaurentCover.moduleDiff_surjective), an input to acyclicity for finite modules.

### Roadmap coverage

- **F0 is partial.** The adic-ring constructions and the formal spectrum (F0.1, F0.2) are established, as are gluing and thickenings of a given formal scheme in F0.3, and [affine fibre products](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FormalScheme/Spf/Pullback.html#TauCeti.FormalScheme.Spf.tensorPullbackIso) and invariance of properness under thickenings in F0.4. Formal schemes from abstract towers, general fibre products, the full affine coherent equivalence, existence and algebraization remain.
- **R2 is partial.** The valuation-ring algebra of R2.1, fractional valuation bounds, the finite part over a Henselian local base and Fitting-ideal inputs to flattening are present. Admissible formal schemes and blow-ups, generic fibres, Raynaud's theorem, flattening and Hasse domains remain.
- **R3 is partial.** R3.9 is done; the uniform-ring characterization, dense inverse towers, and traces for algebras and [for schemes](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Finite/Flat/Trace.html#AlgebraicGeometry.Scheme.Hom.trace) are established. Coherent sheaves and vector bundles on adic spaces, quasi-Stein Theorems A and B, proper mapping, GAGA and adic traces remain.

## The frontier

- **The affine coherent-sheaf equivalence.** Only essential surjectivity remains: every coherent module on a noetherian formal spectrum should come from a finite module. The compatible-system version [is already an equivalence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicThickeningSystem/CoherentFormalModule/Spf.html#TauCeti.AlgebraicGeometry.AdicThickeningSystem.CoherentFormalModule.spfEquivFGModuleCat).
- **Formal schemes from thickening towers.** Construct the formal scheme of an adic tower with finite-type first-order ideal, and prove the equivalence with formal schemes carrying an ideal of definition.
- **Descent along glueing squares.** Show that finite projective modules glue along a glueing square, then pass to finite modules on simple Laurent covers and Kiehl's equivalence, which also needs the associated sheaf.
- **General formal fibre products.** Glue the affine completed-tensor-product construction under the roadmap's existence hypotheses.
- **Admissible formal models and generic fibres.** Define these and their blow-ups; Raynaud's equivalence and flattening both depend on them.
