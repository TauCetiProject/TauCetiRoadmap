<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d","ts":"2026-12-17T08:57:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU/GSpin group schemes and pinned root datum, chi_pi for general GSpin, pinned transport of the standard representation, archimedean transfer (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"a K with GU(W) = PK for the compact picture; entire and Laurent-polynomial sections; Godement sections (§1.2); Siegel Eisenstein continuation (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Cauchy projectors and base change, holomorphic modules (§4.1), scalar model and injectivity, branching, critical section, nonvanishing, algebraicity","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"ff182130a2c4d07e489e222716362c492732d44769e3786a7178945f8118fa4e","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"8e0c5c98c373868ba8b1426b4bba29228d2af29d"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `8e0c5c9` (2026-12-17T08:57:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's doubled spaces and Siegel parabolic are largely built, but its group schemes, general GSpin data and archimedean transfer are not. Layer 1 has the degenerate principal series with its compact picture, Layer 4 the Cauchy decomposition and U(n, n) automorphy factors, and Layer 5 only its starting character. No Eisenstein series, local integral or L-function has been started.

### Named results

- **The modulus character of the Siegel parabolic** — for a multiplicative absolute value, the Siegel parabolic of V ⊕ (−V) has modulus |ν(p)|^(−n²)·|det Δ(p)|_E^n, and on multiplier one this is δ_EHLS ([`TauCeti.SignedHermitianSpace.siegelModulus_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.siegelModulus_eq)).
- **The compact picture of I(χ, s)** — for an open K with GU = PK on which |ν| and |det Δ|_E are trivial along P ∩ K, restriction to K identifies I(χ, s) with an s-independent space of P ∩ K-covariant smooth functions on K ([`TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel/CompactPicture.html#TauCeti.SignedHermitianSpace.siegelCompactPictureEquiv)).
- **The Cauchy decomposition** — over a field of characteristic zero, degree-d forms on m × n matrices are the direct sum, over partitions of d with at most min(m, n) rows, of tensor products of same-shape Weyl modules for GL_m × GL_n ([`TauCeti.cauchyDecomposition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy.html#TauCeti.cauchyDecomposition)).
- **The GSpin–SO exact sequence** — over a field with 2 invertible and a nondegenerate form, GSpin(Q) [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective) with [kernel the central scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.ker_gSpinToSpecialOrthogonal). This holds on rational points.
- **The split-torus pair of GSpin₂** — the pair (σ, σ⁻¹χ_π) attached to a character of GSpin₂ has product χ_π and does not depend on the chosen hyperbolic pair, in every characteristic ([`CliffordAlgebra.specialCliffordGroupSplitTorusPair_eq_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SplitTorusPair.html#CliffordAlgebra.specialCliffordGroupSplitTorusPair_eq_of_finrank_eq_two)). The same holds for SO₂.

### Notable definitions and infrastructure

- **The degenerate principal series** [`TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel.html#TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries) is I(χ, s) on GU(V ⊕ (−V)). It is the smooth part of a coinduction from the normalized Siegel character, and Layers 1–3 build on it.
- **Restriction of coinduction to a supplement** [`Representation.coindResEquivOfMulEqUniv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Coinduced/Supplement.html#Representation.coindResEquivOfMulEqUniv) identifies the coinduction from H with the coinduction from H ∩ K to K when G = HK. For open K it also respects smoothness.
- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group, with a central cocharacter and a Clifford norm; χ_π and the split-torus pairs live on it.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are done in substance. §0.3 has the degrees, weights and determinants of the five standard representations and the split-torus pairs for SO₂ and GSpin₂. It lacks χ_π for general GSpin and pinned transport. §0.0 exists only on rational points, with no group schemes for U, GU or GSpin, and §0.4 is untouched.

**Layer 1 is partial.** §1.1's listed properties are now proved: covariance, a common compact-picture carrier, restriction to multiplier one, unique extension, and agreement on K for vectors and families. They assume a subgroup K not yet constructed for GU(W). The entire and Laurent-polynomial sections are missing, and §1.2 and §1.3 are untouched.

**Layer 4 is partial.** The raising operators of §4.6 are done. §4.4 has the Cauchy decomposition and, in the README's convention P(g⁻¹Zh), an [abstract inverse-left version](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Contragredient.html#TauCeti.nonempty_equiv_rectangularHomogeneousMatrixRepInvLeft), but not the summand projectors or base change. §4.2 has the [U(n, n) action on the hermitian upper half space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HermitianUpperHalfSpace.html#TauCeti.HermitianUpperHalfSpace.blockFractionalLinear_mem), the factors J and J′, and the compact coordinates of the stabilizer, but not the scalar holomorphic module. §4.1, §4.3, §4.5 and §4.7–4.10 are untouched.

**Layer 5 is partial**, with only §5.1's character and its Levi stabilizer. **Layers 2, 3 and 6–10 are untouched.**

## The frontier

- **A good maximal compact for GU(W) (§1.1)** — this needs an open K with GU(W) = PK and |ν|, |det Δ|_E trivial on P ∩ K, so the compact picture applies unconditionally, and then the entire and Laurent-polynomial sections. §1.2 and everything analytic after it wait on this.
- **Cauchy projectors (§4.4)** — field-linear orthogonal summand idempotents compatible with field extension, and the highest-line projection fixing Δ_λ, remain; the inverse-left decomposition is only an abstract isomorphism. §4.5 and §4.7 rest on this.
- **The scalar holomorphic model (§4.2)** — this needs D²(m, χ₀) and the map ι_χ sending its generator to J_χ. It requires §4.1's holomorphic modules, which have not been started.
- **The rest of §0.3 and §0.0** — this needs χ_π for general GSpin, pinned transport of the standard representation, and U, GU and GSpin as reductive group schemes. These depend on ReductiveGroups and ReductiveGroupsPartII.
- **(k,c) models (§5.1a–5.2)** — what remains is rectangular support and the (k,c) functionals beyond the character itself. Layers 6–9 depend on them.
