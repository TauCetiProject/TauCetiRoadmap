<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU/GSpin group schemes and pinned root datum, the absolute-value modulus character, chi_pi and split-torus pairs, archimedean transfer","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Cauchy decomposition, holomorphic modules and branching, the critical section and its nonvanishing and algebraicity","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"873e385cff208fdb6139a08b0006197945b8d2c19a39d21cb6d78ac627c678a9","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only algebraic groundwork has landed. Most of it belongs to Layer 0's doubled spaces, which are partial: the doubled hermitian space and the Siegel parabolic are largely in place, while the group schemes and the archimedean standard transfer are missing. There are footholds in Layers 4 and 5. Nothing analytic has begun: no induced sections, Eisenstein series, local integrals or L-functions.

### Named results

- **The GSpin–SO exact sequence** — over a field with 2 invertible and a nondegenerate form, the vector action of GSpin(Q) [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective), and its [kernel is the image of the central cocharacter](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.ker_gSpinToSpecialOrthogonal). This is the rational-point form of 1 → Gₘ → GSpin → SO → 1.
- **The Levi decomposition of the Siegel parabolic** — inside the stabilizer of the diagonal in the doubled space, every element is uniquely a Levi element times a radical element ([`LinearMap.isComplement'_siegelLevi_siegelRadical`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Parabolic.html#LinearMap.isComplement'_siegelLevi_siegelRadical)).
- **The modulus determinant** — a Levi element m(a,d) with multiplier c acts on the skew-adjoint radical with F-determinant c^(−n²)·N_(E/F)(det d)^n ([`TauCeti.SignedHermitianSpace.det_siegelLeviConj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.det_siegelLeviConj)). This is the algebraic core of §0.2's modulus formula.
- **The symbol of the raising operator** — the operator attached to partitions r and s corresponds under PBW to ∏Δᵢ^(rᵢ−rᵢ₊₁)∏Δ′ⱼ^(sⱼ−sⱼ₊₁) ([`TauCeti.mvPolynomialEquiv_symm_leadingMinorRaisingOperator`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/UpperRightBlock/RaisingOperator.html#TauCeti.mvPolynomialEquiv_symm_leadingMinorRaisingOperator)). Its PBW degree is exactly the sum of the partition parts.
- **The stabilizer of the (k,c) character** — for a primitive additive character ψ, a block-diagonal Levi tuple fixes ψ(Σ tr u_(i,i+1)) exactly when all its blocks agree ([`TauCeti.BlockUpperUnitriangularGroup.adjacentTraceChar_comp_blockDiagonalConj_eq_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Block.html#TauCeti.BlockUpperUnitriangularGroup.adjacentTraceChar_comp_blockDiagonalConj_eq_iff)).

### Notable definitions and infrastructure

- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group. It carries a central cocharacter, a Clifford norm and base change, and it is the carrier that the χ_π and split-torus constructions of §0.3 will need.
- **The doubled form** [`LinearMap.doubled`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Basic.html#LinearMap.doubled) is B ⊕ (−B), together with its antidiagonal–diagonal polarization. Every later unitary-doubling statement is written in these coordinates.
- **Multiplier-recording similitude groups** [`LinearMap.similitudeGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/IsometryGroup.html#LinearMap.similitudeGroup) keep the multiplier as data. As the README requires, the rank-zero case keeps every unit as a multiplier.

### Roadmap coverage

Layer 0 is partial. §0.1 is in place in substance: the doubled form, polarization, Gram matrix and blockwise isometry and similitude embeddings. §0.2 has the Siegel parabolic, its Levi and radical, the Levi decomposition, hermitian coordinates on the radical and the modulus determinant, but not the absolute-value modulus character. §0.0 exists only at the level of rational points: isometry and similitude groups, and GSpin through the Lipschitz group. The U, GU and GSpin group schemes and the pinned GSpin root datum are not established here. §0.3 has the weights, degrees and determinants of the standard representations of all five dual groups, but not χ_π, the split-torus pairs or pinned transport. §0.4 is untouched. Layer 4 is partial: §4.6's raising operators are done in the algebraic model of p⁺, and §4.4 has the leading-minor highest-weight vectors with their normalization, but not the Cauchy decomposition; the rest of the layer is untouched. Layer 5 is partial, with only §5.1's character and its stabilizer. Layers 1–3 and 6–10 are untouched.

## The frontier

- **The modulus character (§0.2)** — the remaining step is to pass from the determinant to δ_mod(m(B,λ)) = |λ|_F^(n²)|det B|_E^(−n) and to show that its restriction to U is δ_EHLS⁻¹. This also unblocks §1.1, which induces from that character.
- **The rest of §0.3** — the restriction of the central character along e₀∨ and the split-torus pairs (α,β) for SO₂ and GSpin₂ remain, together with pinned transport of the standard representation. These need the GSpin root datum from §0.0.
- **Group schemes for §0.0** — the rational-point comparisons need to be upgraded to U, GU and GSpin as reductive F-group schemes, with base change and the doubled block embedding. Per the README this depends on ReductiveGroups Layer 7 and ReductiveGroupsPartII RG2.0a and RG2.5.
- **The Cauchy decomposition (§4.4)** — the decomposition of degree-d polynomials on Mat_u into Weyl-module tensor products, with rational summand projectors, is still to be built on `TauCeti.weylModuleOfShape`. §4.5 and §4.7 rest on it.
- **Unitary degenerate principal series (§1.1)** — this is the entry point to the analytic layers and has not started. It needs the §0.2 modulus character and the induction API of SmoothRepresentationsOfLocalGroups SR.2.
