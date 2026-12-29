<!--tauceti-status:v1 {"roadmap":"GaussManinAndKatzPCurvature","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"de Rham DGA over a general base and Künneth; base-linear Rπ_* (§0.0); Koszul filtration and extension classes on schemes","state":"partial"},{"id":"Layer 1","remaining":"ring-level p-curvature laws exist; MIC(S/T), its abelian structure, scheme-level p-curvature, Cartier descent and Nilp^ν(S/T) remain","state":"partial"},{"id":"Layer 2","remaining":"scheme-level Frobenius twist, Cartier isomorphism and conjugate spectral sequence; affine inverse Cartier exists","state":"untouched"},{"id":"Layer 3","remaining":"relative de Rham cohomology, Katz–Oda Gauss–Manin, Kodaira–Spencer; only module-level Higgs/horizontality algebra and the Čech–de Rham complex exist","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"203cc34b6943c40a3eac5c19d0f7d651e32e73488400d927eea25e13d56222bc","roadmap":"GaussManinAndKatzPCurvature","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: GaussManinAndKatzPCurvature

This file documents the status of the GaussManinAndKatzPCurvature roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is essentially complete for rings: the Cartan calculus with its characteristic-`p` identities, the change-of-lift formula, Hochschild's identity and the affine Koszul filtration. For schemes over an affine base, the de Rham complex now has its wedge product and the graded Leibniz rule. Layers 1 and 3 exist in ring-level form: `p`-curvature with its tensor, dual, base-change and quotient laws, and Katz's horizontality criterion. Relative de Rham cohomology does not exist yet, so the Gauss–Manin connection and Layers 2, 4 and 5 have not begun.

### Named results

- **The `p`-th power identity for Lie derivatives** — in characteristic `p`, the Lie derivative along `δ^p` on the algebraic de Rham complex is the `p`-th power of the Lie derivative along `δ`, Katz's (3.4.2.3) ([`Derivation.deRhamLieDeriv_pPow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_pPow)).
- **The change-of-lift formula** — if two derivations differ by a relative derivation, as two lifts of one base derivation do, then `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d` on relative forms. ([`Derivation.deRhamLieDeriv_sub_deRhamLieDeriv_eq_extDeriv_contractLeft_add_of_sub_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_sub_deRhamLieDeriv_eq_extDeriv_contractLeft_add_of_sub_eq)).
- **Hochschild's identity** — for a derivation `D` in characteristic `p`, `D^{p−1}(x^{p−1}Dx) − x^{p−1}D^p x = −(Dx)^p` for every `x`. ([`Derivation.iterate_pow_mul_sub_pow_mul_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.iterate_pow_mul_sub_pow_mul_iterate)).
- **Katz's dual `p`-curvature sign formula** — the `p`-curvature of the dual connection is minus the transpose of the original `p`-curvature, as in Remark 6.0.1 of Katz's 1972 paper, for modules over a ring ([`TauCeti.ModuleConnection.add_pCurvature_dual_apply`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Hom.html#TauCeti.ModuleConnection.add_pCurvature_dual_apply)).
- **Katz's horizontality criterion, in module form** — for a module with connection and a Griffiths-transversal filtration, the vanishing of the graded Higgs components is tied to horizontality of the filtration, as in Corollary 1.4.1.9 ([`TauCeti.ModuleConnection.grHiggs_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Higgs.html#TauCeti.ModuleConnection.grHiggs_eq_zero_iff)).

### Notable definitions and infrastructure

- **The algebraic de Rham complex of a scheme over `Spec R`** ([`TauCeti.AlgebraicGeometry.deRhamComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/DeRham.html#TauCeti.AlgebraicGeometry.deRhamComplex)). It now carries a [wedge product](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Wedge.html#TauCeti.AlgebraicGeometry.differentialFormsWedge) that is associative, unital and graded-commutative, and the differential obeys the graded Leibniz rule. In substance it is the DGA of §0.1 over an affine base.
- **The Lie derivative along a non-relative derivation** ([`Derivation.deRhamLieDeriv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv)). It is in substance the relative Lie derivative `L_P` of §0.2, and it extends uniquely to localizations, which any sheaf-level version will need.
- **The Čech–de Rham total complex** of a presheaf of commutative algebras with respect to a family of objects ([`TauCeti.KaehlerDeRham.cechDeRhamTotalComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CechTotal.html#TauCeti.KaehlerDeRham.cechDeRhamTotalComplex)). It is the home of the cocycle model of §3.3.

### Roadmap coverage

**Layer 0 is partial.** §§0.2 and 0.4 are done for rings, including Deligne's scaling coefficient, and so are the affine Koszul filtration of §0.3 and its [graded pieces](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/KoszulFiltration.html#TauCeti.DeRham.koszulGradedEquiv). Two pieces exist over `Spec R`: §0.1 as a DGA, and the smooth cotangent sequence. Searches found no de Rham complex for a general morphism `X → S`, no Künneth decomposition, no base-linear `ℝπ_*` (§0.0), and no Koszul filtration or extension classes on schemes.

**Layers 1 and 3 are partial, at ring level only.** For Layer 1, §1.2(1)–(3) hold for modules over a ring. Quotient connections and their `p`-curvature give the affine start of §1.3. There is no `MIC(S/T)`, no `Nilp^ν(S/T)` and no Cartier descent interface. For Layer 3 there are Griffiths transversality, the graded Higgs component and the horizontality criterion, together with the Čech–de Rham total complex. There is no relative de Rham cohomology, Gauss–Manin connection or Kodaira–Spencer class.

**Layers 2, 4 and 5 are untouched.** Their affine inputs exist: the inverse Cartier operator, now natural in algebra maps, and the Cartier isomorphism for polynomial algebras. Searches found no scheme-level Cartier isomorphism, conjugate spectral sequence, Hasse–Witt operation or `F`-zip.

## The frontier

- **The de Rham complex over a general base.** Extend the de Rham DGA from schemes over `Spec R` to a morphism `π : X → S`, as a sheaf of `π^{−1}𝒪_S`-DGAs, with Künneth. The sheaf `Ω¹_{X/S}` of a general morphism already exists.
- **`MIC(S/T)` and `Nilp^ν(S/T)`.** Globalize the ring-level connection and `p`-curvature laws, including the dual, Hom and quotient constructions, and prove the categorical statements of §§1.1 and 1.3. The tensor-product nilpotence bound for families of endomorphisms is already proved. This waits on the general-base de Rham complex.
- **The base-linear pushforward of §0.0.** Construct `ℝπ_*` on `π^{−1}𝒪_S`-modules with its filtration spectral sequences. Every cohomological target waits on this.
- **The scheme-level Koszul filtration.** Generalize the cotangent sequence to towers `X → S → T`, globalize the affine graded-piece isomorphism to `Ω^•_{X/T}`, and add the extension classes of §0.3.
- **The Čech formula for Gauss–Manin (§3.3).** The ingredients are in place; what remains is the cocycle operator itself, and its identification with `∇_{GM}` once §§0.0 and 3.2 exist.
