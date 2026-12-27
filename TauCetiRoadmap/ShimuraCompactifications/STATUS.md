<!--tauceti-status:v1 {"roadmap":"ShimuraCompactifications","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"torsor-relative 0.8-0.12 and 0.21, 0.17 support criterion, 0.14-0.15, 0.19 naturality, glued 0.20 normalization, most of 0.22 (mapDomain, twist, semiInvariants), 0.23","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"series ring of the positive cone (8.58), stabilizer sequence (8.56), 8.6 divisibility, ideal-level moduli and cusp data (8.13-8.14), all geometry from 8.9 on","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"718a0e9ae20ecb2ff7487f7c4f4deff2e8f04f9050ea39a555e310d2d5990ec9","roadmap":"ShimuraCompactifications","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: ShimuraCompactifications

This file documents the status of the ShimuraCompactifications roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two parts are well under way: Layer 0's absolute toric geometry over arbitrary rings, and Layer 8's elementary Hilbert-cusp arithmetic, including Koecher support and the totally positive cone. Relative torus embeddings over a base have not started. Nothing in the Shimura-theoretic Layers 1–7 or in Layer 9 has landed, and no compactification exists yet.

### Named results

- **Koecher support for Hilbert cusps.** Take a totally real field of degree greater than one and a coefficient family that is covariant, with unit multipliers, under squares of a finite-index unit group. If its trace pairing with a positive weight vector is bounded below on its support, then the support consists of 0 and totally positive elements. This is the theorem of `Suggested.lean` ([`bounded_cusp_support_is_positive`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.html#TauCeti.HilbertCusp.bounded_cusp_support_is_positive)).
- **The totally positive cone is not finitely generated.** In a totally real field of degree greater than one, the totally positive elements of a nonzero fractional ideal, together with 0, form a monoid that no finite set generates ([`not_isAddFG_totallyPositiveCone`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Hilbert/PositiveCone.html#Submodule.not_isAddFG_totallyPositiveCone)).
- **Toric schemes are separated.** The toric scheme of a finite fan is separated over every commutative ring, because the tensor product of two chart rings surjects onto the ring of their common face ([`isSeparated_finiteFanScheme`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Separated.html#TauCeti.Toric.Fan.isSeparated_finiteFanScheme)).
- **Finite toric maps for a change of lattice.** For a finite fan and a compatible map `N′ → N` of lattices in the same real vector space, the glued toric morphism `X_{N′} → X_N` is finite over every commutative ring ([`isFinite_schemeMap_changeLatticeHom`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/ChangeLattice.html#TauCeti.Toric.Fan.isFinite_schemeMap_changeLatticeHom)).
- **Completed regular charts with the boundary inverted.** When there is at least one ray, the localization `Â_R[1/t]` of the completion along `t = x_1⋯x_r` is identified with the Laurent coefficient families that are finite outside every diagonal tail, multiplied by convolution ([`completedChartLaurentCoeffEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/CompletedChart.html#TauCeti.Toric.completedChartLaurentCoeffEquiv)).

### Notable definitions and infrastructure

- **Toric schemes over any commutative ring.** A fan's affine charts are glued along open face immersions. It commutes with base change and carries the [split torus action](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/TorusAction/Fan.html#TauCeti.Toric.Fan.finiteFanSchemeModObj) and global [boundary stratum ideals](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Boundary/Basic.html#TauCeti.Toric.Fan.boundaryStratum). Fan morphisms [induce toric morphisms](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Morphism.html#TauCeti.Toric.FanHom.schemeMap) functorially ([`finiteFanScheme`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.html#TauCeti.Toric.Fan.finiteFanScheme)).
- **Arithmetic cone systems.** Pink's group-invariant, locally finite cone decompositions have a [coarsest common refinement](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Arithmetic/CommonRefinement.html#TauCeti.Toric.ArithmeticFan.commonRefinement) that preserves completeness ([`ArithmeticFan`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Arithmetic/Fan.html#TauCeti.Toric.ArithmeticFan)).
- **Series on a monoid.** Mathlib's total monoid algebra now has its algebra structure, an algebra-valued [constant coefficient](https://taucetiproject.org/docs/TauCeti/Algebra/TotalMonoidAlgebra/Basic.html#TotalAddMonoidAlgebra.constantCoeffAlgHom) and change of coefficients. When the monoid is cancellative and 0 is its only additive unit, its units are the series [with unit constant coefficient](https://taucetiproject.org/docs/TauCeti/Algebra/TotalMonoidAlgebra/Inverse.html#TotalAddMonoidAlgebra.isUnit_iff_constantCoeff).

### Roadmap coverage

**Layer 0** is partial. 0.1–0.7, 0.13, 0.16 and 0.18 are done. 0.9, 0.10 and 0.12 hold for absolute fan schemes, not over a torsor. 0.17 has absolute toric morphisms, but neither the relative version nor the support criterion for properness. 0.20 has the glued finite morphism and [normality over an integrally closed domain](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/BaseChange/FieldFibres.html#TauCeti.Toric.Fan.isNormalScheme_finiteFanScheme), but its normalization statement is proved only chart by chart. 0.19 lacks naturality in `R` and the comparison with formal completion. 0.14 is done along a single equivariant lattice map, not for a finite family. 0.22 has the algebra structure, constant coefficient, `map`, units and locality, but not series modules, `mapDomain`, `twist`, `semiInvariants` or the later items. 0.8, 0.11, 0.15, 0.21 and 0.23 are untouched.

**Layer 8** is partial. 8.1–8.3, 8.5, 8.7–8.8 and 8.16–8.20 are done. 8.58 has items 1, 2 (up to finiteness of trace levels), 4 and 5, and the monotonicity in item 3. Its series ring `R[[P_Λ]]`, extension by zero and the case `F = ℚ` are missing. 8.6 has its positivity statements but not their divisibility consequence. 8.56 has the cusp unit group and the multiplier `u²ε`, but not the stabilizer exact sequence. 8.13–8.14 and all geometry from 8.9 onward are untouched.

**Layers 1–7 and 9** are untouched.

## The frontier

- **Series rings for Hilbert cusps (0.22, 8.58).** The cone's finite trace levels should give it the finite-decomposition structure, which would define `R[[P_Λ]]` with its units and locality. `mapDomain`, `twist` and `semiInvariants` are what 8.59's `q`-expansions need.
- **Finish 0.19 and 0.20.** 0.19 needs naturality in the coefficient ring and agreement with the formal completion of AdicSpacesPartIII F0. 0.20 needs the normalization statement for glued schemes.
- **Properness by supports (0.17).** The support criterion and its converse remain; the relative form waits on 0.8.
- **Character decomposition of torus torsors (0.21), then relative torus embeddings (0.8–0.11) and 0.23.** These need the relative spectrum and fpqc descent from AlgebraicVectorBundles and SchemeAndStackFoundations.
- **Mixed boundary data (Layer 1).** This gates Layers 2–7 and the finite-overlap input of 0.14–0.15.
