<!--tauceti-status:v1 {"roadmap":"GaussManinAndKatzPCurvature","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"de Rham DGA over a general base S; base-linear Rπ_* (§0.0); scheme-level Koszul filtration and extension classes; L_P − L_Q formula for two lifts","state":"partial"},{"id":"Layer 1","remaining":"globalize connections and p-curvature to MIC(S/T) and Nilp^ν(S/T) on schemes","state":"untouched"},{"id":"Layer 2","remaining":"scheme-level Cartier isomorphism and conjugate spectral sequence; affine inverse Cartier exists","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"203cc34b6943c40a3eac5c19d0f7d651e32e73488400d927eea25e13d56222bc","roadmap":"GaussManinAndKatzPCurvature","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: GaussManinAndKatzPCurvature

This file documents the status of the GaussManinAndKatzPCurvature roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** For rings, Layer 0 is essentially complete: the Cartan calculus, including the characteristic-`p` identity `(L_D)^p = L_{D^p}`, Hochschild's identity and the affine Koszul filtration. On schemes, only a first piece exists, a de Rham complex of a scheme over an affine base. Layers 1–5 have not begun, so the headline result, Katz's `p`-curvature formula, cannot be stated yet.

### Named results

- **The `p`-th power identity for Lie derivatives.** In characteristic `p`, the Lie derivative along `δ^p` on the algebraic de Rham complex is the `p`-th power of the Lie derivative along `δ`. This is Katz's (3.4.2.3) in §0.2 ([`Derivation.deRhamLieDeriv_pPow`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_pPow)).
- **Hochschild's identity.** For a derivation `D` in characteristic `p`, `D^{p−1}(x^{p−1}Dx) − x^{p−1}D^p x = −(Dx)^p` holds for every `x`, which is the general form §0.4 asks for ([`Derivation.iterate_pow_mul_sub_pow_mul_iterate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.iterate_pow_mul_sub_pow_mul_iterate)).
- **The graded pieces of the Koszul filtration.** Take a tower `R → A → S` with `S ⊗ Ω_{A/R} → Ω_{S/R}` injective and `Ω_{S/A}` projective. Then `gr^r` of the forms of `S/R` is `Ω^r_{A/R} ⊗ Ω^•_{S/A}`, with differential `(−1)^r(id ⊗ d)`. This is the affine case of §0.3 ([`TauCeti.DeRham.koszulGradedEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/KoszulFiltration.html#TauCeti.DeRham.koszulGradedEquiv)).
- **The Cartan homotopy formula.** The Lie derivative along an `R`-derivation is `d ∘ ι_δ + ι_δ ∘ d`. Alongside it stand the commutator laws `[L_{δ₁}, L_{δ₂}] = L_{[δ₁,δ₂]}` and `[L_δ, ι_ε] = ι_{[δ,ε]}`, and the scaling law ([`Derivation.deRhamLieDeriv_eq_extDeriv_contractLeft_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_eq_extDeriv_contractLeft_add)).

### Notable definitions and infrastructure

- **The Lie derivative along a non-relative derivation** ([`Derivation.deRhamLieDeriv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv)). It is defined for any `k`-derivation of `S` that preserves the image of `R` in `Ω_{S/R}`, and [every compatible pair satisfies that condition](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/LieDeriv.html#Derivation.Compatible.D_apply_algebraMap_eq_zero). In substance, this is the relative Lie derivative `L_P` of §0.2. It commutes with `d`, and the bracket and `p`-th power laws are stated for these derivations.
- **The algebraic de Rham complex of a scheme over `Spec R`** ([`TauCeti.AlgebraicGeometry.deRhamComplex`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/DeRham.html#TauCeti.AlgebraicGeometry.deRhamComplex)). It is a complex of presheaves of `R`-modules that agrees on affine opens with the ring-level complex. The sheaves of forms are quasi-coherent, have rank `binom(n, p)` in the smooth case, and [commute with base change of the base ring](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.html#TauCeti.AlgebraicGeometry.differentialFormsBaseChangeIso). The previous snapshot missed it.
- **The canonical filtration of a cochain complex**, whose graded pieces are [quasi-isomorphic to `H^q[−q]`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Embedding/CanonicalFiltration.html#CochainComplex.instQuasiIsoIntTruncLEGradedToSingle). It is the input for the canonical-truncation `E_2` of §0.0.

### Roadmap coverage

Layer 0 is partial. Done on rings:
- §0.2, apart from the two-lift formula below;
- §0.4;
- the affine §0.3 Koszul filtration, both on exterior powers of a short exact sequence with projective quotient ([`Function.Exact.exteriorPowerGradedEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExtensionFiltration.html#Function.Exact.exteriorPowerGradedEquiv)) and on de Rham complexes of towers.

§0.1 is done for rings and exists for schemes over an affine base only. The tree index has nothing for:
- a morphism `X → S` with general `S`;
- the sheaf-level DGA structure;
- the Künneth decomposition;
- the base-linear pushforward `ℝπ_*` of §0.0;
- the scheme-level cotangent sequence and Koszul filtration;
- the extension-class and dual-sign statements of §0.3;
- the formula `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d` for two lifts.

Layers 1–5 are untouched. Their affine inputs exist under the supplier roadmaps: [affine `p`-curvature](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature), the inverse Cartier operator, and connections recovered from covariant derivatives. Searches found nothing for:
- `MIC(S/T)` or nilpotent connections on schemes;
- the Frobenius-twist identifications or a scheme-level Cartier isomorphism;
- a conjugate spectral sequence;
- the Gauss–Manin connection (the one match is symplectic, not this);
- Kodaira–Spencer classes;
- Hasse–Witt operations or `F`-zips.

## The frontier

- **The difference of two lifts.** If `P` and `Q` lift the same base derivation, prove `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d`. `P − Q` is then an `R`-derivation, so this should follow from the existing homotopy formula once the restriction is set up. §§3.3 and 5.1 need it.
- **The de Rham complex over a general base.** Extend the de Rham complex from schemes over `Spec R` to a morphism `π : X → S`, as a sheaf of `π^{−1}𝒪_S`-DGAs. Then add Künneth and the functoriality of §0.1.
- **The scheme-level Koszul filtration.** Globalize the affine graded-piece isomorphism to `X → S → T` with `π` smooth, using the cotangent sequence of smooth morphisms. Then add the extension-class description of §0.3.
- **The base-linear pushforward of §0.0.** Construct `ℝπ_*` on `π^{−1}𝒪_S`-modules, and attach the stupid- and canonical-filtration spectral sequences. The canonical filtration's graded pieces are already in place. Every later layer waits on this and the item above.
- **`MIC(S/T)`.** Globalize connections, curvature and `p`-curvature to schemes once the general-base de Rham complex exists.
