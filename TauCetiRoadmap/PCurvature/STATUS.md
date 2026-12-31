<!--tauceti-status:v1 {"roadmap":"PCurvature","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"direct sums and the assembled étale faithfully flat equivalence (1.3); the p-curvature tensor (1.2); 5.5.2, pull-back and 5.8 for nilpotence (1.5)","state":"partial"},{"id":"Layer 2","remaining":"ker d = A′ for smooth A (2.0); injectivity and the full Cartier descent equivalence (2.1); rank-one consequences of 2.2; rank one over κ(x) (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"partial fractions and reduction (4.2), Honda's theorem (4.3), the Kummer trivialisation (4.4)","state":"partial"}],"readme_sha":"77ef1ae632743c5c875927d4c67d55e422ab351f5edb25d42fc21bc8eda0873d","roadmap":"PCurvature","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: PCurvature

This file documents the status of the PCurvature roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks only direct sums, the `p`-curvature tensor, the assembled étale equivalence and part of nilpotence. Layer 2 has Katz's local argument in exact coordinates up to surjectivity of the Cartier map, but not Cartier descent itself. Layer 4 has Kronecker's theorem and nothing more, and Layer 3 has not begun.

### Named results

- **Jacobson's formula**: in a ring of characteristic `p`, `(a + b)^p = a^p + b^p + Λ_p(a, b)`, with `Λ_p` a universal Lie polynomial ([`add_pow_eq_jacobson`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Restricted/Jacobson.html#TauCeti.LieAlgebra.add_pow_eq_jacobson)).
- **Katz's structure theorem**: `ψ(aD) = a^p ψ(D)` for every connection, and `ψ(D + E) = ψ(D) + ψ(E)` for flat ones ([`pCurvature_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature_smul), [`IsFlat.pCurvature_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.pCurvature_add)).
- **The matrix formula**: on `A^n` with `∇_D = D + Γ(D)`, the `p`-curvature is `Γ_p(D) − Γ(D^p)` ([`pCurvature_eq_toLin'`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Matrix.html#TauCeti.ModuleConnection.pCurvature_eq_toLin')).
- **Local horizontal generation**: if `Ω¹` has a basis of exact differentials, a flat connection has `ψ = 0` exactly when it is spanned by its horizontal sections ([`IsFlat.pCurvature_eq_zero_iff_span`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Cartier.html#TauCeti.ModuleConnection.IsFlat.pCurvature_eq_zero_iff_span)).
- **Kronecker's theorem**: an algebraic integer `c` with `c^p ≡ c` modulo almost every prime lies in `ℤ` ([`exists_intCast_eq_of_eventually_pow_sub_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Kronecker.html#NumberField.RingOfIntegers.exists_intCast_eq_of_eventually_pow_sub_mem)).

### Notable definitions and infrastructure

- **The `p`-curvature**: `ψ(D) = (∇_D)^p − ∇_{D^p}`, defined as an `A`-linear endomorphism ([`pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature)). For flat connections it is also a [Frobenius-semilinear map on derivations](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Semilinear.html#TauCeti.ModuleConnection.IsFlat.pCurvatureSemilinear).
- **Katz's Taylor projector**: a truncated Taylor sum in a coordinate `x` ([`katzProjector`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/KatzProjector.html#Module.End.katzProjector)) that projects onto the kernel of a nilpotent operator. It drives the local Cartier argument.
- **The Cartier comparison map**: `A ⊗_{A′} M^∇ → M`, where `M^∇` is the module of [horizontal sections over the Frobenius image](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Cartier.html#TauCeti.ModuleConnection.horizontalSectionsOverFrobenius) ([`cartierComparison`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Cartier.html#TauCeti.ModuleConnection.cartierComparison)). Cartier descent is the statement that this map is bijective.

### Roadmap coverage

- **Layer 0 is done.**
- **Layer 1 is partial.**
  - 1.1 and 1.4 are done.
  - 1.2 is done except for packaging `ψ` as the tensor `M → M ⊗ F^*Ω¹`.
  - 1.3 has horizontal maps, quotients and spanning horizontal sections. It also has [tensor products](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/TensorProduct.html#TauCeti.ModuleConnection.pCurvature_tensor), [`Hom`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Hom.html#TauCeti.ModuleConnection.pCurvature_hom) and duals. Base change, localization, formally étale pull-back and faithfully flat descent of vanishing are done. Direct sums are missing. The étale faithfully flat equivalence is not yet one statement, though its pieces exist.
  - 1.5 is partial, which earlier reports missed. It has [nilpotence of exponent `≤ ν`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Nilpotent.html#TauCeti.ModuleConnection.IsNilpotentPCurvature) and its [characterisation by horizontal filtrations](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Nilpotent.html#TauCeti.ModuleConnection.IsFlat.isNilpotentPCurvature_iff_exists_horizontal_filtration). Nilpotence passes to subobjects and quotients, [has exponent `≤ m + n − 1`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Nilpotent/Operations.html#TauCeti.ModuleConnection.IsNilpotentPCurvature.tensor) on tensor products and `Hom`, and is preserved by duals. Missing are 5.5.2, pull-back along the squares of 5.9, 5.8 and comparison with CR.1.3.
- **Layer 2 is partial.**
  - 2.3 is done.
  - 2.2 is done in exact coordinates.
  - In 2.0, the identity `ker d = A′` holds [for polynomial rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Frobenius/MvPolynomial.html#TauCeti.kaehlerD_mvPolynomial_eq_zero_iff), and the Frobenius image is compatible with localization. The smooth case is not done.
  - In 2.1, the comparison map is [surjective in exact coordinates](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Cartier.html#TauCeti.ModuleConnection.IsFlat.cartierComparison_surjective). The [canonical connection](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Canonical.html#TauCeti.ModuleConnection.canonical) on `A ⊗ N` is flat, has `ψ = 0` and is spanned by its horizontal sections. Injectivity is not done, and neither are the reduction from smooth `A`, the identification `N ≅ (A ⊗ N)^∇` and the equivalence.
  - The rank-one consequences of 2.2 and rank one over `κ(x)` (2.4) are not done.
- **Layer 3 is untouched.**
- **Layer 4 is partial.** 4.1 is done. Partial fractions (4.2), Honda's theorem (4.3) and the Kummer trivialisation (4.4) are not done.

## The frontier

- **Injectivity of the Cartier map (2.1).** In exact coordinates, surjectivity and Taylor reconstruction are in place, so the next step is injectivity there. Passing to smooth `A` then needs `ker d = A′` for smooth algebras. That waits on SchemeAndStackFoundations' relative Frobenius and DerivedDeRhamCohomology's degree-`0` Cartier isomorphism.
- **The étale faithfully flat equivalence (1.3, then 3.1).** Three pieces need combining:
  - [faithfully flat descent of vanishing along compatible derivations](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/BaseChange.html#TauCeti.ModuleConnection.pCurvature_baseChange_eq_zero_iff);
  - the [spanning of derivations by étale extensions](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/FormallyEtale.html#Derivation.span_range_extendOfFormallyEtale_eq_top);
  - the semilinear spanning test.

  That would give 3.1. The easy direction (3.2) additionally needs spreading out from SchemeAndStackFoundations §0.9.
- **Rank one over `κ(x)` (2.4).** This is the criterion of simple poles, vanishing at `∞` and residues in `𝔽_p`. Base change of `ψ`, which the descent from `κ̄(x)` to `κ(x)` uses, is in the tree. Together with partial fractions (4.2) and Kronecker's theorem, this is all Honda's theorem (4.3) needs.
- **The rest of nilpotence (1.5).** What remains is the coordinate criterion through products of `(∇_{∂_i})^{p w_i}`, stability under pull-back and Proposition 5.8.
- **Direct sums and the `p`-curvature tensor (1.2, 1.3).** Both are small.
