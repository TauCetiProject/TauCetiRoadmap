<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU/GSpin group schemes with pinning, chi_pi for general GSpin, pinned transport of the standard representation, archimedean transfer (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"a K with GU(W) = PK for the compact picture; entire and Laurent-polynomial sections; Godement sections (§1.2); Siegel Eisenstein continuation (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"iota_chi and its injectivity, non-scalar D(kappa) and strong positivity, Cauchy projectors, branching, critical section, nonvanishing, algebraicity","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"cebbeaae374e2f32eaefafe9b875ccd047a52acab6c865d87c773c1ed871cd36","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0's doubled spaces and Siegel parabolic are built, but its group schemes, general GSpin data and archimedean transfer are not. Layer 1 has the degenerate principal series and its compact picture. Layer 4 has the Cauchy decomposition, the U(n, n) automorphy factors and the algebraic scalar holomorphic module, and Layer 5 has only its starting character. No Eisenstein series, local integral or L-function has been started.

### Named results

- **The modulus character of the Siegel parabolic**: for a multiplicative absolute value, the Siegel parabolic of V ⊕ (−V) has modulus |ν(p)|^(−n²)·|det Δ(p)|_E^n, and on multiplier one this is δ_EHLS ([`TauCeti.SignedHermitianSpace.siegelModulus_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.siegelModulus_eq)).
- **The compact picture of I(χ, s)**: take an open K with GU = PK on which |ν| and |det Δ|_E are trivial along P ∩ K. Restriction to K then identifies I(χ, s) with an s-independent space of P ∩ K-covariant smooth functions on K ([`TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel/CompactPicture.html#TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv)).
- **The Cauchy decomposition**: over a field of characteristic zero, degree-d forms on m × n matrices split as a direct sum of tensor products of same-shape Weyl modules for GL_m × GL_n. There is one summand for each partition of d with at most min(m, n) rows ([`TauCeti.cauchyDecomposition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy.html#TauCeti.cauchyDecomposition)).
- **The PBW freeness of the scalar holomorphic module**: D(a, b) is free of rank one over U(𝔭⁺) on its generator, the algebraic input for §4.3 ([`TauCeti.universalEnvelopingEquivScalarHolomorphicModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/ScalarHolomorphicModule.html#TauCeti.universalEnvelopingEquivScalarHolomorphicModule)).
- **The GSpin–SO exact sequence**: over a field with 2 invertible and a nondegenerate form, GSpin(Q) [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective) with [kernel the central scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.ker_gSpinToSpecialOrthogonal). This holds on rational points.

### Notable definitions and infrastructure

- **The degenerate principal series** [`TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel.html#TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries) is I(χ, s) on GU(V ⊕ (−V)). It is the smooth part of a coinduction from the normalized Siegel character, and Layers 1–3 build on it.
- **The scalar holomorphic module** [`TauCeti.ScalarHolomorphicModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/ScalarHolomorphicModule.html#TauCeti.ScalarHolomorphicModule) is the gl(m ⊕ n)-module induced from the character a tr A + b tr D of the block lower triangular subalgebra. Its [universal property](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/ScalarHolomorphicModule.html#TauCeti.existsUnique_lieModuleHom_apply_scalarHolomorphicGenerator) is how the realization map ι_χ of §4.2 will be built.
- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group, with a central cocharacter and a Clifford norm. χ_π and the split-torus pairs live on it.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are essentially done. §0.3 has the degrees, weights and determinants of the five standard representations, the split-torus pairs for SO₂ and GSpin₂, and combinatorial root data with the dualities such as [GSpin₂ₙ₊₁^∨ = GSp₂ₙ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralSpin/RootDatum.html#TauCeti.flip_gspinOddRootDatum). It still lacks χ_π for general GSpin and pinned transport. §0.0 exists only on rational points, with no group schemes for U, GU or GSpin, and §0.4 is untouched.

**Layer 1 is partial.** §1.1's listed properties are proved, but they assume a subgroup K that has not been constructed for GU(W). The entire and Laurent-polynomial sections are missing, and §1.2 and §1.3 are untouched.

**Layer 4 is partial.** §4.6's raising operators are done. §4.1 has only the scalar case, with its universal property and uniqueness of maps. §4.2 has the U(n, n) action, J and J′, the compact coordinates and the algebraic module D², but not ι_χ. §4.3 has the PBW freeness but not injectivity. §4.4 has the Cauchy decomposition, but not its projectors or base change. §4.5 and §4.7–4.10 are untouched.

**Layer 5 is partial**, with only §5.1's character and its Levi stabilizer. **Layers 2, 3 and 6–10 are untouched.**

## The frontier

- **The realization ι_χ and its injectivity (§4.2–4.3)**: ι_χ should send the generator of D(a, b) to J_χ = j^(−m+a_χ) j′^(−m+b_χ) on U(n, n), via the universal property and the differentiated right action. Injectivity then also needs irreducibility in the holomorphic range.
- **A good maximal compact for GU(W) (§1.1)**: this needs an open K with GU(W) = PK and |ν|, |det Δ|_E trivial on P ∩ K. The entire and Laurent-polynomial sections come next, and §1.2 and the analysis after it wait on these.
- **Cauchy projectors (§4.4)**: what remains is field-linear summand idempotents compatible with field extension, and the highest-line projection fixing Δ_λ. §4.5 and §4.7 rest on this.
- **General holomorphic modules (§4.1)**: D(κ) for non-scalar K-types, the restricted dual D_c(κ), strong positivity and the one-dimensional cohomology. These need highest-weight K-modules from RepresentationTheory/ClassicalGroups.
- **The rest of §0.3 and §0.0**: χ_π for general GSpin, pinned transport of the standard representation, and U, GU and GSpin as reductive group schemes. These depend on ReductiveGroups and ReductiveGroupsPartII.
