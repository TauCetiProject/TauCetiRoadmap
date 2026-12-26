<!--tauceti-status:v1 {"roadmap":"GaussManinAndKatzPCurvature","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"de Rham DGA over a general base, Künneth; base-linear Rπ_* (§0.0); Koszul filtration on Ω^•_{X/T} and extension classes; cotangent sequence beyond base Spec R","state":"partial"},{"id":"Layer 1","remaining":"only ring-level pieces exist; MIC(S/T), its abelian structure, scheme-level p-curvature and Nilp^ν(S/T) remain","state":"partial"},{"id":"Layer 2","remaining":"scheme-level Cartier isomorphism and conjugate spectral sequence; affine inverse Cartier exists","state":"untouched"},{"id":"Layer 3","remaining":"relative de Rham cohomology, Gauss–Manin, Kodaira–Spencer; only module-level Higgs/horizontality algebra and the Čech–de Rham complex exist","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"203cc34b6943c40a3eac5c19d0f7d651e32e73488400d927eea25e13d56222bc","roadmap":"GaussManinAndKatzPCurvature","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: GaussManinAndKatzPCurvature

This file documents the status of the GaussManinAndKatzPCurvature roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For rings, Layer 0 is essentially complete: the Cartan calculus with its characteristic-`p` identities, the change-of-lift formula, Hochschild's identity and the affine Koszul filtration. Ring-level pieces of Layers 1 and 3 have begun, including Katz's horizontality criterion for modules with connection. Nothing exists yet at the level of relative de Rham cohomology, so Layers 2, 4 and 5, and the Gauss–Manin connection itself, have not begun.

### Named results

- **The `p`-th power identity for Lie derivatives.** In characteristic `p`, the Lie derivative along `δ^p` on the algebraic de Rham complex is the `p`-th power of the Lie derivative along `δ`. This is Katz's (3.4.2.3) ([`Derivation.deRhamLieDeriv_pPow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_pPow)).
- **The change-of-lift formula.** If compatible derivations `P` and `Q` lift the same base derivation, then `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d` on relative forms. This is what makes the Čech formula for Gauss–Manin independent of the lifts ([`Derivation.Compatible.deRhamLieDeriv_sub_deRhamLieDeriv_eq_extDeriv_contractLeft_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.Compatible.deRhamLieDeriv_sub_deRhamLieDeriv_eq_extDeriv_contractLeft_add)).
- **Katz's horizontality criterion, in module form.** Take a module with connection and a Griffiths-transversal filtration. The vanishing of its graded Higgs components is tied to horizontality of the filtration, as in Corollary 1.4.1.9 ([`TauCeti.ModuleConnection.grHiggs_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Higgs.html#TauCeti.ModuleConnection.grHiggs_eq_zero_iff)).
- **The graded pieces of the Koszul filtration.** Take a tower `R → A → S` with `S ⊗ Ω_{A/R} → Ω_{S/R}` injective and `Ω_{S/A}` projective. Then `gr^r` of the forms of `S/R` is `Ω^r_{A/R} ⊗ Ω^•_{S/A}`, with differential `(−1)^r(id ⊗ d)` ([`TauCeti.DeRham.koszulGradedEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/KoszulFiltration.html#TauCeti.DeRham.koszulGradedEquiv)).
- **Hochschild's identity.** For a derivation `D` in characteristic `p`, `D^{p−1}(x^{p−1}Dx) − x^{p−1}D^p x = −(Dx)^p` holds for every `x` ([`Derivation.iterate_pow_mul_sub_pow_mul_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.iterate_pow_mul_sub_pow_mul_iterate)).

### Notable definitions and infrastructure

- **The Lie derivative along a non-relative derivation** ([`Derivation.deRhamLieDeriv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv)). In substance it is the relative Lie derivative `L_P` of §0.2, and the bracket, `p`-th power and change-of-lift laws are all stated for it.
- **The algebraic de Rham complex of a scheme over `Spec R`** ([`TauCeti.AlgebraicGeometry.deRhamComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/DeRham.html#TauCeti.AlgebraicGeometry.deRhamComplex)). Beside it sits the [short exact cotangent sequence of a smooth morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Cotangent/Sequence.html#TauCeti.AlgebraicGeometry.shortExact_cotangentMap) `0 → f^*Ω_{Y/R} → Ω_{X/R} → Ω_{X/Y} → 0` over `Spec R`, which earlier snapshots listed as missing.
- **The Čech–de Rham total complex** of a presheaf of commutative algebras with respect to a family of objects ([`TauCeti.KaehlerDeRham.cechDeRhamTotalComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CechTotal.html#TauCeti.KaehlerDeRham.cechDeRhamTotalComplex)). It carries the cocycle model of §3.3.

### Roadmap coverage

**Layer 0 is partial.** §§0.2 and 0.4 are done for rings, as is the affine Koszul filtration of §0.3. §0.1 exists for schemes over an affine base, and so does the smooth cotangent sequence of §0.3(1). Searches found no de Rham complex for a general morphism `X → S`, no sheaf-level DGA structure and no Künneth decomposition. They also found no base-linear `ℝπ_*` (§0.0), no Koszul filtration on `Ω^•_{X/T}`, and none of the extension-class statements of §0.3.

**Layers 1 and 3 are partial, at ring level only.** For Layer 1 there are affine connections, horizontal sections and maps, `p`-curvature and its base change, but no `MIC(S/T)` or `Nilp^ν(S/T)` on schemes. For Layer 3 there are Griffiths transversality, the graded Higgs component, the horizontality criterion for filtered modules with connection, the Čech–de Rham total complex and the iterate formula behind Lemma 3.4.2. There is no relative de Rham cohomology, Gauss–Manin connection or Kodaira–Spencer class.

**Layers 2, 4 and 5 are untouched.** Their affine inputs exist: the inverse Cartier operator, the Cartier isomorphism for polynomial algebras, and the Frobenius-linearity of `d`. Searches found no scheme-level Cartier isomorphism, conjugate spectral sequence, Hasse–Witt operation or `F`-zip.

## The frontier

- **The de Rham complex over a general base.** Extend the de Rham complex from schemes over `Spec R` to a morphism `π : X → S`, as a sheaf of `π^{−1}𝒪_S`-DGAs. Then add Künneth and the functoriality of §0.1. The sheaf `Ω¹_{X/S}` of a general morphism already exists.
- **The scheme-level Koszul filtration.** Generalize the cotangent sequence from base `Spec R` to `X → S → T`. Then globalize the affine graded-piece isomorphism to `Ω^•_{X/T}` and add the extension-class description of §0.3.
- **The base-linear pushforward of §0.0.** Construct `ℝπ_*` on `π^{−1}𝒪_S`-modules with its stupid- and canonical-filtration spectral sequences, and compare it with the Čech–de Rham total complex on affine covers. Every cohomological target waits on this.
- **`MIC(S/T)`.** Globalize the ring-level connection, horizontality and `p`-curvature results to schemes once the general-base de Rham complex exists.
- **The Čech formula for Gauss–Manin (§3.3).** The change-of-lift formula, the iterate formula and the Čech–de Rham total complex are in place. What remains is the cocycle operator itself, and its identification with `∇_{GM}` once §§0.0 and 3.2 exist.
