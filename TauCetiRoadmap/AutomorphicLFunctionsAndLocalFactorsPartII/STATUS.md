<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU group schemes; reductive structure, map to SO and pinning for the GSpin scheme; chi_pi for general GSpin; pinned transport; archimedean transfer (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"a K with GU(W) = PK for the compact picture; entire and Laurent-polynomial sections; Godement sections (§1.2); Siegel Eisenstein continuation (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"iota_chi and its injectivity; W_kappa-dual types, D_c and strong positivity; Cauchy projectors; branching; critical section, nonvanishing, algebraicity","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"cebbeaae374e2f32eaefafe9b875ccd047a52acab6c865d87c773c1ed871cd36","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0's doubled spaces and Siegel parabolic are built, but not its unitary group schemes, general GSpin data or archimedean transfer. Layer 1 has the degenerate principal series and its compact picture. Layer 4 has the Cauchy decomposition, the U(n, n) automorphy factors and the algebraic holomorphic module D(W) for an arbitrary generating type. Layer 5 has only its starting character. No Eisenstein series, local integral or L-function exists yet.

### Named results

- **The modulus character of the Siegel parabolic**: for a multiplicative absolute value, the Siegel parabolic of V ⊕ (−V) has modulus |ν(p)|^(−n²)·|det Δ(p)|_E^n, and on multiplier one this is δ_EHLS ([`TauCeti.SignedHermitianSpace.siegelModulus_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.siegelModulus_eq)).
- **The compact picture of I(χ, s)**: take an open K with GU = PK on which |ν| and |det Δ|_E are trivial along P ∩ K. Restriction to K then identifies I(χ, s) with an s-independent space of P ∩ K-covariant smooth functions on K ([`TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel/CompactPicture.html#TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv)).
- **The Cauchy decomposition**: over a field of characteristic zero, degree-d forms on m × n matrices split as a direct sum of tensor products of same-shape Weyl modules for GL_m × GL_n. There is one summand for each partition of d with at most min(m, n) rows ([`TauCeti.cauchyDecomposition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy.html#TauCeti.cauchyDecomposition)).
- **The PBW description of the holomorphic module**: D(W) is U(𝔭⁺) ⊗ W as a U(𝔭⁺)-module, so it is free over U(𝔭⁺) when W is free. In the scalar case this is the rank-one freeness §4.3 needs ([`TauCeti.HolomorphicModule.tensorEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule.tensorEquiv)).
- **The GSpin–SO exact sequence**: over a field with 2 invertible and a nondegenerate form, GSpin(Q) [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective) with [kernel the central scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.ker_gSpinToSpecialOrthogonal). This is on rational points.

### Notable definitions and infrastructure

- **The degenerate principal series** [`TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel.html#TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries) is I(χ, s) on GU(V ⊕ (−V)). It is the smooth part of a coinduction from the normalized Siegel character.
- **The holomorphic module** [`TauCeti.HolomorphicModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule) is U(gl(m ⊕ n)) ⊗_{U(𝔮)} W for a module W over gl m × gl n, with 𝔭⁻ killing W. Its [universal property](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule.lift) extends any 𝔨-map killed by 𝔭⁻, which is how D(κ) and the realization ι_χ will be built.
- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group. There is also an affine [group scheme GSpin(q)](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralSpin/Basic.html#TauCeti.GeneralSpin.groupScheme), closed in GL(C(q)), whose points are the special Clifford group.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are essentially done. §0.3 has the standard representations' weights, the split-torus pairs for SO₂ and GSpin₂, and root data with dualities such as [GSpin₂ₙ₊₁^∨ = GSp₂ₙ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralSpin/RootDatum.html#TauCeti.flip_gspinOddRootDatum). It still lacks χ_π for general GSpin and pinned transport. In §0.0, GSpin has a group scheme with the right points but no reductive structure, map to SO or pinning; U and GU have none. §0.4 is untouched.

**Layer 1 is partial.** §1.1's properties are proved, but assume a subgroup K not yet constructed for GU(W). The entire and Laurent-polynomial sections are missing, and §1.2 and §1.3 are untouched.

**Layer 4 is partial.** §4.6's raising operators are done. §4.1 has D(W) for an arbitrary generating type with its universal property, but not the highest-weight types W_κ∨, D_c(κ), strong positivity or the cohomology statement. §4.2 has the U(n, n) action, J and J′, the compact coordinates and the scalar factor J_χ, but not ι_χ. §4.3 has the PBW freeness but not injectivity. §4.4 has the Cauchy decomposition, but not its projectors or base change. §4.5 and §4.7–4.10 are untouched.

**Layer 5 is partial**, with only §5.1's character and its Levi stabilizer. **Layers 2, 3 and 6–10 are untouched.**

## The frontier

- **The realization ι_χ and its injectivity (§4.2–4.3)**: the target [J_χ](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HermitianUpperHalfSpace.html#TauCeti.HermitianUpperHalfSpace.scalarAutomorphyFactor) = j^p j′^q already has its compact transformation law. What remains is the differentiated right action on U(n, n) and the induced map out of D(a, b). Injectivity also needs irreducibility.
- **A good maximal compact for GU(W) (§1.1)**: an open K with GU(W) = PK and |ν|, |det Δ|_E trivial on P ∩ K. The entire and Laurent-polynomial sections, and §1.2, wait on it.
- **Highest-weight holomorphic modules (§4.1)**: specialize D(W) to W = W_κ∨, then build D_c(κ), strong positivity and the one-dimensional cohomology. This needs highest-weight K-modules from RepresentationTheory/ClassicalGroups.
- **Cauchy projectors (§4.4)**: field-linear summand idempotents compatible with field extension, and the highest-line projection fixing Δ_λ. §4.5 and §4.7 rest on these.
- **The rest of §0.0 and §0.3**: U and GU group schemes, reductive structure and pinning for the GSpin scheme, χ_π for general GSpin and pinned transport. These depend on ReductiveGroups and ReductiveGroupsPartII.
