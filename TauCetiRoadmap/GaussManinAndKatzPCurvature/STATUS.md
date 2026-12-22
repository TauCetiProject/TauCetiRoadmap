<!--tauceti-status:v1 {"roadmap":"GaussManinAndKatzPCurvature","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"(L_D)^p = L_{D^p}; relative Lie derivative; general Hochschild identity; Koszul filtration; scheme-level de Rham DGA and base-linear pushforward (§0.0)","state":"partial"},{"id":"Layer 1","remaining":"globalize connections and p-curvature to MIC(S/T) and Nilp^ν(S/T) on schemes","state":"untouched"},{"id":"Layer 2","remaining":"scheme-level Cartier isomorphism and conjugate spectral sequence; affine inverse Cartier exists","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"203cc34b6943c40a3eac5c19d0f7d651e32e73488400d927eea25e13d56222bc","roadmap":"GaussManinAndKatzPCurvature","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GaussManinAndKatzPCurvature

This file documents the status of the GaussManinAndKatzPCurvature roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work toward this roadmap's own targets so far is the Cartan calculus of Layer 0, and it covers ring maps only. On the algebraic de Rham complex of a ring map, the Lie derivative now has its homotopy formula, commutator laws and scaling law. Nothing has been built at the level of schemes: no relative de Rham complex of a morphism, no `MIC(S/T)`, no scheme-level Cartier isomorphism, no Gauss–Manin connection. Layers 1–5 have not begun. The headline, Katz's `p`-curvature formula, cannot yet be stated.

### Named results

- **The Cartan homotopy formula.** For a derivation δ, the Lie derivative on the algebraic de Rham complex is `d ∘ ι_δ + ι_δ ∘ d`. This is the §0.2 definition of `L_D`, recovered from the derivation-extension construction ([`Derivation.deRhamLieDeriv_eq_extDeriv_contractLeft_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_eq_extDeriv_contractLeft_add)).
- **Lie bracket preservation.** The Lie derivative along a commutator of derivations is the commutator of the Lie derivatives, `L_[δ₁,δ₂] = [L_δ₁, L_δ₂]` ([`Derivation.deRhamLieDeriv_commutator`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_commutator)).
- **The Cartan commutator.** Commuting the Lie derivative along δ with contraction along ε gives contraction along [δ, ε] ([`Derivation.deRhamLieDeriv_contractLeft_commutator`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_contractLeft_commutator)).
- **Scaling a vector field.** The Lie derivative along `s·δ` is `s·L_δ + ds ∧ ι_δ`, which is the law `L_{bD} = b L_D + db ∧ ι_D` of §0.2 ([`Derivation.deRhamLieDeriv_smul_derivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_smul_derivation)).

### Notable definitions and infrastructure

- **The algebraic de Rham DG algebra of a ring map.** It has a unique exterior derivative and a universal property among DG algebras ([`TauCeti.KaehlerDeRham.isDGAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Basic.html#TauCeti.KaehlerDeRham.isDGAlgebra)). It is the affine carrier from *DerivedDeRhamCohomology* that §0.1 is meant to globalize, and the Lie derivative above is built on it.
- **The inverse Cartier operator** in characteristic `p` ([`TauCeti.KaehlerDeRham.inverseCartier`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier)), with the Cartier isomorphism for polynomial algebras ([`TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/CartierIsomorphism.html#TauCeti.KaehlerDeRham.mvPolynomialCohomologyBasis)). These are affine supplier inputs for §2.2, not the smooth scheme-level theorem.
- **Affine `p`-curvature of a module connection** ([`TauCeti.ModuleConnection.pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature)), with Katz's additivity, `p`-linearity and horizontality. This is the *PCurvature* interface that Layer 1 is supposed to globalize.

### Roadmap coverage

Layer 0 is partial. On rings, the de Rham DGA and the Cartan calculus of §0.2 exist: the homotopy formula, both commutator identities, the scaling law and the Leibniz rule. Searches of the tree index found none of the following:

- the characteristic-`p` identity `(L_D)^p = L_{D^p}`;
- the relative Lie derivative for compatible pairs of derivations;
- the base-linear derived pushforward of §0.0;
- the scheme-level de Rham DGA of §0.1;
- the Koszul filtration of §0.3;
- the general form of Hochschild's identity in §0.4 (only its unit form and Deligne's scaling identity, which §0.4 cites, are present).

Layers 1–5 are untouched at the scheme level. Their affine inputs (connections, `p`-curvature, the inverse Cartier operator) exist under the supplier roadmaps. A transversality predicate for module connections ([`TauCeti.ModuleConnection.IsGriffithsTransversal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/DeRham.html#TauCeti.ModuleConnection.IsGriffithsTransversal)) is not the §3.4 theorem for `∇_{GM}`. The searches found nothing for:

- the category `MIC(S/T)` or nilpotent connections;
- the Frobenius-twist identifications of §2.1 or the conjugate spectral sequence;
- relative de Rham cohomology sheaves, Hodge filtration or Gauss–Manin connection;
- Kodaira–Spencer classes;
- Hasse–Witt operations or `F`-zips;
- Katz's formula.

## The frontier

- **The `p`-th power identity for Lie derivatives.** Prove `(L_D)^p = L_{D^p}` on the de Rham complex in characteristic `p`. The Lie derivative and its commutator laws are in place, and the `p`-th power of a derivation comes from [`Derivation.pPow_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.pPow_smul)'s API.
- **The relative Lie derivative `L_P` for compatible pairs.** For compatible pairs `(D_A, P)`, define it, prove that it descends to relative forms, and prove `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d`. Sections 3.3 and 5.1 need this operator.
- **Hochschild's identity.** Prove the general form `D^{p−1}(x^{p−1}D x) − x^{p−1}D^p x = −(D x)^p` from §0.4. Only the unit form is present.
- **The Koszul filtration.** §0.3 needs the Koszul filtration on exterior powers of a locally split sequence, with `gr^r_K ≅ ⋀^r 𝒢 ⊗ ⋀^{n−r} ℱ`. Its affine case needs no scheme input.
- **The scheme-level de Rham complex.** Globalize the de Rham DGA to `Ω^•_{X/S}` for a scheme morphism, then build the base-linear pushforward of §0.0. Every later layer is blocked on this, and the roadmap's own acceptance file records that no headline theorem is statable until it exists.
