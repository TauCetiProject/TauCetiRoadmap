<!--tauceti-status:v1 {"roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"U/GU/GSpin group schemes and pinned root datum, chi_pi for general GSpin, pinned transport of the standard representation, archimedean transfer (§0.4)","state":"partial"},{"id":"Layer 1","remaining":"compact picture and holomorphic/polynomial sections of I(chi,s); Godement sections (§1.2); Siegel Eisenstein continuation (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Cauchy projectors and base change, holomorphic modules (§4.1), scalar model and its injectivity, branching, critical section, nonvanishing, algebraicity","state":"partial"},{"id":"Layer 5","remaining":"everything after the (k,c) character: rectangular support, (k,c) models, doubling geometry, sections and estimates","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"873e385cff208fdb6139a08b0006197945b8d2c19a39d21cb6d78ac627c678a9","roadmap":"AutomorphicLFunctionsAndLocalFactorsPartII","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: AutomorphicLFunctionsAndLocalFactorsPartII

This file documents the status of the AutomorphicLFunctionsAndLocalFactorsPartII roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's doubled spaces are largely built. The Siegel parabolic is complete with its modulus character, but the group schemes, the general GSpin data and the archimedean transfer are missing. Layers 1 and 4 have their first constructions: the degenerate principal series, the Cauchy decomposition and the U(n, n) automorphy factors. Layer 5 has only its starting character. No Eisenstein series, local integral or L-function has begun.

### Named results

- **The modulus character of the Siegel parabolic** — for a multiplicative absolute value, the Siegel parabolic of V ⊕ (−V) has modulus |ν(p)|^(−n²)·|det Δ(p)|_E^n, which on multiplier one is δ_EHLS. A companion lemma converts this to the README's row-vector convention ([`TauCeti.SignedHermitianSpace.siegelModulus_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Siegel/Modulus.html#TauCeti.SignedHermitianSpace.siegelModulus_eq)).
- **The Cauchy decomposition** — over a field of characteristic zero, degree-d forms on m × n matrices are the direct sum, over partitions of d with at most min(m, n) rows, of tensor products of same-shape Weyl modules for GL_m × GL_n ([`TauCeti.cauchyDecomposition`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Howe/Cauchy.html#TauCeti.cauchyDecomposition)).
- **U(n, n) acts on the hermitian upper half space** — fractional linear maps of U(n, n) [preserve the space](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HermitianUpperHalfSpace.html#TauCeti.HermitianUpperHalfSpace.blockFractionalLinear_mem). The stabilizer of i·1 is identified with U(n) × U(n), and the scalar factors det J^p det J′^q have the expected right transformation law ([`TauCeti.HermitianUpperHalfSpace.stabilizerBasePointEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/HermitianUpperHalfSpace.html#TauCeti.HermitianUpperHalfSpace.stabilizerBasePointEquiv)).
- **The GSpin–SO exact sequence** — over a field with 2 invertible and a nondegenerate form, GSpin(Q) [maps onto SO(Q)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.gSpinToSpecialOrthogonal_surjective) with [kernel the central scalars](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SpecialOrthogonal.html#CliffordAlgebra.ker_gSpinToSpecialOrthogonal), on rational points.
- **The split-torus pair of GSpin₂** — the pair (σ, σ⁻¹χ_π) attached to a character of GSpin₂ has product χ_π and does not depend on the hyperbolic pair chosen, in every characteristic ([`CliffordAlgebra.specialCliffordGroupSplitTorusPair_eq_of_finrank_eq_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/SplitTorusPair.html#CliffordAlgebra.specialCliffordGroupSplitTorusPair_eq_of_finrank_eq_two)). The same holds for SO₂.

### Notable definitions and infrastructure

- **The degenerate principal series** [`TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/DegeneratePrincipalSeries/Siegel.html#TauCeti.SignedHermitianSpace.siegelDegeneratePrincipalSeries) is I(χ, s) on GU(V ⊕ (−V)), the smooth vectors of a coinduction from the normalized Siegel character. The doubling sections and Eisenstein series of Layers 1–3 will be built from it.
- **The general spin group** [`CliffordAlgebra.gSpinGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/GSpin/Basic.html#CliffordAlgebra.gSpinGroup) is the even part of the Lipschitz group, with a central cocharacter and a Clifford norm. It carries the χ_π and split-torus constructions.
- **The doubled form** [`LinearMap.doubled`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Doubling/Basic.html#LinearMap.doubled) is B ⊕ (−B) with its antidiagonal–diagonal polarization. Unitary doubling is written in these coordinates.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are done in substance: the doubled form, the Siegel parabolic, its Levi decomposition, and the modulus character with its unitary restriction. §0.3 has the degrees, weights and determinants of the five standard representations and the split-torus pairs for SO₂ and GSpin₂. It lacks χ_π for general GSpin and pinned transport. §0.0 exists only on rational points, with no U, GU or GSpin group schemes, and §0.4 is untouched.

**Layer 1 is partial.** §1.1 has I(χ, s), its covariance, its restriction to multiplier one and the twist rule, but not the compact picture or holomorphic and polynomial sections. §1.2 and §1.3 are untouched.

**Layer 4 is partial.** §4.6's raising operators are done. §4.4 has the Cauchy decomposition and the leading-minor highest-weight vectors, but not the field-linear summand projectors or base-change compatibility, and its action convention differs from the README's. §4.2 has the automorphy factors J and J′ with their cocycles and the compact coordinates, but not the scalar holomorphic module or ι_χ. §4.1, §4.3, §4.5 and §4.7–4.10 are untouched.

**Layer 5 is partial**, with only §5.1's character and its Levi stabilizer. **Layers 2, 3 and 6–10 are untouched.**

## The frontier

- **The compact picture of I(χ, s) (§1.1)** — this needs the common carrier on K, unique extension of P∩K-covariant functions, and entire and polynomial sections. §1.2's Godement sections and everything analytic after them wait on it.
- **Cauchy projectors (§4.4)** — this needs field-linear orthogonal summand idempotents, compatibility with field extension, and the normalized highest-line projection fixing Δ_λ. It also needs a bridge to the README's f(g₁⁻¹Xg₂) action. §4.5 and §4.7 rest on this.
- **The scalar holomorphic model (§4.2)** — this needs D²(m, χ₀), and the map ι_χ sending its generator to J_χ, built on the automorphy factors now in place. It requires §4.1's generalized Verma modules, not yet begun.
- **The rest of §0.3 and §0.0** — this needs χ_π for general GSpin, pinned transport of the standard representation, and U, GU and GSpin as reductive group schemes. Per the README these depend on ReductiveGroups Layer 7 and ReductiveGroupsPartII RG2.0a and RG2.5.
- **(k,c) models (§5.1a–5.2)** — rectangular support and the (k,c) functionals beyond the character itself remain. Layers 6–9 depend on them.
