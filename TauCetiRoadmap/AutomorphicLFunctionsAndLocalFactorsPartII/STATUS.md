<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU group schemes; reductive structure, map to SO and pinning for the GSpin scheme; chi_pi for general GSpin; pinned transport; archimedean transfer (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"a K with GU(W) = PK for the compact picture; entire and Laurent-polynomial sections; Godement sections (§1.2); Siegel Eisenstein continuation (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"iota_chi and injectivity; W_kappa-dual types, D_c, strong positivity; Cauchy base change and highest-line projection; branching; critical section onward","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"99ccff0de09beecf69e0c357d6e38e0d2e3ba6da6914ae6407e0001ec33a171a","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's doubled spaces and Siegel parabolic are built, but not its unitary group schemes, general GSpin data or archimedean transfer. Layer 1 has the degenerate principal series and its compact picture. Layer 4 has the Cauchy decomposition with its projectors and highest minor vectors, the U(n, n) automorphy factors, and the algebraic holomorphic module D(W). Layer 5 has only its starting character. No Eisenstein series, local integral or L-function exists yet.

### Named results

- **The modulus character of the Siegel parabolic**: the Siegel parabolic of V ⊕ (−V) has modulus |ν(p)|^(−n²)·|det Δ(p)|_E^n, and on multiplier one this is δ_EHLS ([`TauCeti.SignedHermitianSpace.siegelModulus_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.siegelModulus_eq)).
- **The compact picture of I(χ, s)**: take an open K with GU = PK on which |ν| and |det Δ|_E are trivial along P ∩ K. Restriction to K then identifies I(χ, s) with an s-independent space of P ∩ K-covariant smooth functions on K ([`TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel/CompactPicture.html#TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv)).
- **The Cauchy decomposition**: over a field of characteristic zero, degree-d forms on m × n matrices split as a direct sum of tensor products of same-shape Weyl modules for GL_m × GL_n, one per partition of d with at most min(m, n) rows ([`TauCeti.cauchyDecomposition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy/Basic.html#TauCeti.cauchyDecomposition)). Its summand projectors are equivariant, orthogonal idempotents that sum to the identity ([`TauCeti.cauchyProjector`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy/Summand.html#TauCeti.cauchyProjector)).
- **The highest minor line**: a degree-d form is a multiple of the leading-minor product Δ_μ exactly when the pair of upper triangular Borels scales it by the weight μ. Δ_μ lies in the μ-summand ([`TauCeti.mem_span_cauchyHighestMinor_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy/Summand.html#TauCeti.mem_span_cauchyHighestMinor_iff)).
- **The PBW description of the holomorphic module**: D(W) is U(𝔭⁺) ⊗ W as a U(𝔭⁺)-module, so it is free over U(𝔭⁺) when W is free. ([`TauCeti.HolomorphicModule.tensorEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule.tensorEquiv)).

### Notable definitions and infrastructure

- **The degenerate principal series** [`TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel.html#TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries) is I(χ, s) on GU(V ⊕ (−V)). It is built as smooth vectors of a coinduction.
- **The holomorphic module** [`TauCeti.HolomorphicModule`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule) is U(gl(m ⊕ n)) ⊗_{U(𝔮)} W for a module W over gl m × gl n, with 𝔭⁻ killing W. Its [universal property](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/GeneralLinear/HolomorphicModule.html#TauCeti.HolomorphicModule.lift) extends any 𝔨-map killed by 𝔭⁻, which is how D(κ) and the realization ι_χ will be built.
- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group. On rational points it [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective) with kernel the central scalars. An affine [group scheme GSpin(q)](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralSpin/Basic.html#TauCeti.GeneralSpin.groupScheme) has these as points.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are essentially done. §0.3 has standard weights, split-torus pairs for SO₂ and GSpin₂, and root data with dualities such as [GSpin₂ₙ₊₁^∨ = GSp₂ₙ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralSpin/RootDatum.html#TauCeti.flip_gspinOddRootDatum), but not χ_π for general GSpin or pinned transport. In §0.0, GSpin has a group scheme but no reductive structure, map to SO or pinning. U and GU have no group schemes at all. §0.4 is untouched.

**Layer 1 is partial.** §1.1's properties are proved, but they assume a subgroup K that has not been constructed for GU(W). The entire and Laurent-polynomial sections, §1.2 and §1.3 are missing.

**Layer 4 is partial.** §4.6's raising operators are done. §4.4 has the decomposition, its projectors and the highest minor line. It lacks compatibility with extension of scalars, the README's inverse-pullback convention with a lower/upper Borel pair, and the highest-line projection within a summand. §4.1 has D(W) for an arbitrary generating type, but not W_κ∨, D_c(κ), strong positivity or the cohomology statement. §4.2 has the U(n, n) action, J, J′ and J_χ, but not ι_χ. §4.5 and §4.7–4.10 are untouched.

**Layer 5 is partial**, with only §5.1's character. **Layers 2, 3 and 6–10 are untouched.**

## The frontier

- **The realization ι_χ and its injectivity (§4.2–4.3)**: the target [J_χ](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HermitianUpperHalfSpace.html#TauCeti.HermitianUpperHalfSpace.scalarAutomorphyFactor) already has its compact transformation law. What remains is the differentiated right action and the induced map out of D(a, b); injectivity also needs irreducibility.
- **Finishing §4.4**: base change of the Cauchy maps and projectors from the prime field, the highest-line projection fixing Δ_μ, and transport to the README's convention. §4.5–4.7 rest on these.
- **Highest-weight holomorphic modules (§4.1)**: the [rational Weyl modules](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/WeylModule/Rational.html#TauCeti.rationalWeylRep) now have their highest weight lines. What remains is to specialize D(W) to W_κ∨ and build D_c(κ), strong positivity and the cohomology.
- **A good maximal compact for GU(W) (§1.1)**: an open K with GU(W) = PK and |ν|, |det Δ|_E trivial on P ∩ K. The holomorphic sections and §1.2 wait on it.
- **The rest of §0.0 and §0.3**: U and GU group schemes, reductive structure and pinning for the GSpin scheme, χ_π for general GSpin and pinned transport. These depend on ReductiveGroups and ReductiveGroupsPartII.
