<!--tauceti-status:v1 {"roadmap":"PhiGammaModulesAndIwasawaCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Witt-level fixed-basis torsor and lifting, Artin-Schreier-Witt equivalence, Lang descent (0.5), compact continuous complexes (0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"rank-one psi formula, psi-zero projector, period-ring psi, native psi complex, character spaces and relative Gamma rings (2.3-2.8)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"fd399fa9997dbb7c53d4b91fbd3a0cdd2a7369a7cb875a4b537636adeab0a5d1","roadmap":"PhiGammaModulesAndIwasawaCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PhiGammaModulesAndIwasawaCohomology

This file documents the status of the PhiGammaModulesAndIwasawaCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first main theorem, projectivity of Frobenius modules over truncated Witt vectors, is proved. Layer 0's linearized Frobenius modules and their cohomology are in place, and Layer 2 has the algebraic construction of module ψ. Layer 0 is still missing the Witt-level basis torsor, Artin–Schreier–Witt descent, Lang descent and compact cochains. Nothing has landed for Layer 1 or for Layers 3–7, all of which need the period and Robba rings.

### Named results

- **Projectivity of Witt Frobenius modules** — over a perfect ring `R` of characteristic `p`, a `W_n(R)`-module that is flat over `ℤ/pⁿ` and has an invertible `φ^a`-linearization is projective. This is the §0.4 criterion that `Suggested.lean` targets: [`projective_of_flat_of_addEquiv_map_iterateFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfect/Projective/TruncatedWittVector.html#TauCeti.projective_of_flat_of_addEquiv_map_iterateFrobenius). It is stated for `φ^a` rather than only `φ`. Whether its hypotheses match the suggested signature exactly cannot be read off the supplied documentation.
- **The perfect-ring case** — the same statement over `R` itself, which is then lifted along the nilpotent `p` by [lifting projectivity along a nilpotent element](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Projective/Nilpotent.html#Module.Projective.of_quotient_smul_top): [`projective_of_addEquiv_iterateFrobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfect/Projective/Basic.html#TauCeti.projective_of_addEquiv_iterateFrobenius).
- **Frobenius cohomology as Ext** — `Ext¹` over the skew polynomial ring `S{F}` from the unit module to `M` is `M/(F−1)M`, and `Ext⁰` is the fixed vectors. This uses the length-one resolution of the unit module by right multiplication by `F − 1`: [`extOneAddEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Ext.html#TauCeti.FrobeniusModuleCat.extOneAddEquiv), [`unitShortComplex_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/UnitResolution.html#TauCeti.OreExtension.unitShortComplex_shortExact).
- **Fixed-scalar idempotent decomposition** — solutions of `x^p = x` correspond to complete families of orthogonal idempotents indexed by `ℤ/p`, so the fixed ring on a disconnected base consists of locally constant functions: [`frobeniusFixedIdempotentEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotents/FrobeniusFixed.html#TauCeti.frobeniusFixedIdempotentEquiv).
- **Module ψ from a linearization** — composing the inverse linearization with a tensor contraction gives a ψ characterized by `ψ(L(s⊗m)) = r(s)m`. It is a left inverse of Frobenius when `r(1) = 1`, and it is continuous given finite continuous coordinates: [`linearizationPsi`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/ExtendScalars/Contraction.html#ModuleCat.linearizationPsi), [`continuous_linearizationPsi`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/ExtendScalars/Contraction.html#ModuleCat.continuous_linearizationPsi).

### Notable definitions and infrastructure

- **Linearized Frobenius modules** — an `S`-module with an isomorphism `S ⊗_{S,σ} M ≅ M`, with no inverse to `σ` required: [`FrobeniusModuleCat`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Basic.html#TauCeti.FrobeniusModuleCat). They form a [monoidal category](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Basic.html#TauCeti.FrobeniusModuleCat.instMonoidalCategory) with [duals for finite projectives](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Dual.html#TauCeti.FrobeniusModuleCat.hasRightDual) and monoidal [base change](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/ExtendScalars.html#TauCeti.FrobeniusModuleCat.extendScalars). This is the category that both Artin–Schreier–Witt descent and the later (φ,Γ)-modules are built on.
- **The Frobenius cohomology complex** — `M → M` with differential `F − 1`, over the fixed ring `S^{σ=1}`, with `H⁰` and `H¹` identified naturally: [`cochainComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/Cohomology.html#TauCeti.FrobeniusModuleCat.cochainComplex). It is the template for the ψ and Herr complexes of Layers 2–3.
- **The algebra of Frobenius-fixed bases** — the coordinate ring of bases fixed by `x ↦ A·x^q`. It is [étale](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/FrobeniusFixedBasis.html#Matrix.FrobeniusFixedBasisAlgebra.etale) when `q` vanishes in the base and finite in characteristic `p`: [`FrobeniusFixedBasisAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/FrobeniusFixedBasis.html#Matrix.FrobeniusFixedBasisAlgebra). This is the seed of the §0.3 basis torsor.

### Roadmap coverage

Layer 0 is partial:
- **Done:** §0.1 (linearized Frobenius modules, tensor products, duals and base change) and §0.2 (finite free covers with finite projective kernels, the Frobenius complex and its Ext interpretation).
- **Partial:** §0.3 has the idempotent decomposition and the étale, finite fixed-basis algebra in characteristic `p`, but not the torsor for `W_n(R)`-modules or fixed-basis lifting. §0.4 has the projectivity criterion but not the Artin–Schreier–Witt equivalence.
- **Untouched:** §0.5 (Lang descent) and §0.6 (compact continuous complexes).

Layer 2 is partial: §2.1 (tensor contraction) and §2.2 (module ψ, its characterization and continuity) are done, and §§2.3–2.8 are untouched. Layers 1, 3, 4, 5, 6 and 7 are untouched.

## The frontier

- **Fixed-basis torsor over `W_n(R)` (§0.3)** — the fixed-basis algebra is proved étale only when `q` vanishes in the base, which is the case modulo `p`. What remains is the faithfully finite étale torsor for finite projective `W_n(R)`-modules, worked out on constant-rank clopens, and the lifting of a fixed basis from `p^m` to `p^n`.
- **Artin–Schreier–Witt equivalence (§0.4)** — finite locally free `ℤ/pⁿ`-sheaves on the étale site of `Spec R` against finite projective Witt φ-modules. It needs the torsor above together with faithfully flat descent of modules, duals and tensor products.
- **Rank-one ψ, the ψ-zero projector and the ψ complex (§§2.3, 2.4, 2.6)** — these are purely algebraic consequences of the module ψ already in place. The Frobenius-complex API is a direct model for the ψ complex.
- **Lang descent and compact cochains (§§0.5–0.6)** — §0.5 needs the small-lattice Greenberg groups. §0.6 specializes cochains, Hochschild–Serre and local duality supplied by NoncommutativeAndEquivariantIwasawa §F.3.
- **Period-ring ψ and the relative Robba rings (Layer 1, §2.5 onward)** — everything from Layer 1 on, including the Herr comparisons, needs the cyclotomic period rings, Robba rings and radius models supplied by NoncommutativeAndEquivariantIwasawa and ColemanPowerSeries.
