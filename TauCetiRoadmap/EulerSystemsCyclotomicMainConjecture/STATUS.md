<!--tauceti-status:v1 {"roadmap":"EulerSystemsCyclotomicMainConjecture","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"c̃ tower and auxiliary-prime relations, real numbers c̃⁺, Kummer classes and the Euler system (0.15-0.17), ξ unit and C_χ, c_ℚ, Stickelberger family","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"48010cf872de545765629de583c3b0143b27b64023c7a259f86f18b6680455e4","roadmap":"EulerSystemsCyclotomicMainConjecture","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EulerSystemsCyclotomicMainConjecture

This file documents the status of the EulerSystemsCyclotomicMainConjecture roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. Its elementary norm calculations (§§0.1–0.7) are done, and so are the `p`-extended cyclotomic numbers with their non-torsion property and the basic theory of character eigensubmodules and character sums. The real cyclotomic numbers, smoothing, Kummer classes, the Euler system itself and the twisted class `c_ℚ` have not started. Nothing has landed in Layers 1 to 5.

### Named results

- **The distribution relation with the arithmetic Frobenius** — for a prime `ℓ ∤ m`, `N(1 − ζ_{mℓ}) · σ_ℓ⁻¹(1 − ζ_m) = 1 − ζ_m` down to `F(μ_m)`. Its companion for `ℓ ∣ m` gives `N(1 − ζ_{mℓ}) = 1 − ζ_m`, and both rest on the minimal polynomial of the cyclotomic step ([`norm_one_sub_mul_autEquivPow_symm_inv_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/DistributionRelation.html#IsPrimitiveRoot.norm_one_sub_mul_autEquivPow_symm_inv_apply)).
- **The two-step norm relation** — the same relation passed through an intermediate field `L` of `F(μ_{nℓ})/F(μ_m)`. This is the form needed for the auxiliary-prime relation of the cyclotomic Euler system ([`norm_norm_one_sub_mul_autEquivPow_symm_inv_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/NormRelation.html#IsPrimitiveRoot.norm_norm_one_sub_mul_autEquivPow_symm_inv_apply)).
- **The cyclotomic family is not torsion** — in characteristic zero no `c̃_{p^k}` is a root of unity, because its norm down to the base is `p` ([`not_isOfFinOrder_extendedCyclotomicNumber_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/ExtendedCyclotomicNumber.html#TauCeti.CompatibleCyclotomicTower.not_isOfFinOrder_extendedCyclotomicNumber_pow)).
- **The character decomposition** — for a finite abelian group whose order is a unit in a domain with enough roots of unity, a representation is the internal direct sum of its `χ`-eigensubmodules ([`isInternal_charEigenspace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GroupAlgebra/CharIdempotent.html#Representation.isInternal_charEigenspace)). Taking eigensubmodules is also exact under the same unit hypothesis ([`exact_charEigenspaceMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.html#Representation.IntertwiningMap.exact_charEigenspaceMap)).
- **The Euler-factor identity for twisted sums** — `S_χ(u − φ⁻¹u) = (1 − χ(φ)⁻¹)S_χ(u)`, the identity that later turns the Frobenius factor in the norm relations into a scalar on `χ`-parts ([`charSum_sub_self_inv_apply`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.html#Representation.charSum_sub_self_inv_apply)).

### Notable definitions and infrastructure

- **The `p`-extended cyclotomic numbers** `c̃_m = N(1 − ζ_{mp})`, defined along a compatible cyclotomic tower ([`extendedCyclotomicNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/ExtendedCyclotomicNumber.html#TauCeti.CompatibleCyclotomicTower.extendedCyclotomicNumber)). They come with `c̃_1 = p`, with `c̃_m = 1 − ζ_m` for `p ∣ m`, and with Rubin's sign normalization relating them to the `ζ − 1` convention ([`norm_zeta_mul_sub_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/ExtendedCyclotomicNumber.html#TauCeti.CompatibleCyclotomicTower.norm_zeta_mul_sub_one)).
- **Eigensubmodules and character sums** `V^χ` and `S_χ` for a linear character of any group ([`charEigenspace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.html#Representation.charEigenspace), [`charSum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.html#Representation.charSum)). These carry §§0.18–0.20 and are the carriers every later `χ`-part uses.
- **The character sum of a relative norm** `ξ_χ(z) = S_χ(1 ⊗ N_{M/L} z)` ([`charSumNorm`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/NormCharSum.html#TauCeti.charSumNorm)). This is the general shape of Rubin's generators `ξ_{n,χ}`. It is proved to lie in the `χ`-eigensubmodule, to transform by `χ` under Galois, and to have Rubin's product description.

### Roadmap coverage

Layer 0 is partial. Done: the minimal polynomials, the distribution relations and the `ζ − 1` sign (§§0.1–0.7), the definition of `c̃_m` (§0.8) and its non-torsion property (§0.11), and the character-component machinery (§§0.18–0.21). All of it is stated over any base field where the relevant cyclotomic polynomial is irreducible, which covers `ℚ`. Partial: the tower and auxiliary-prime relations for `c̃` (§§0.9–0.10), whose underlying norm identities are proved but which are not stated for `c̃` itself, and the generators `ξ_{n,χ}` (§0.22), which exist only in the general form `ξ_χ(z)`. Untouched: §§0.12–0.17 and §§0.23–0.31. Layers 1 to 5 and the Foundation F adapters are untouched.

## The frontier

- **Tower and auxiliary-prime relations for `c̃` (§§0.9–0.10).** The two-step norm relation is in place, so what remains is specializing it to `c̃_{mp}` and `c̃_{mℓ}` along the compatible tower.
- **Real cyclotomic numbers and smoothing (§§0.12–0.14).** `c̃_m^+` needs the real-subfield norm, which has degree 1 at conductors 1 and 2, and the transfer of the `c̃` relations to it.
- **`ξ_{n,χ}` is a unit, and the `χ`-cyclotomic units (§§0.22–0.24).** Specialize `ξ_χ(z)` to the conductor norms `u_n`, then prove it lies in the image of the global units. The vanishing of `ξ_χ` on Galois-fixed norms and its insensitivity to scalars from the base field are already proved.
- **Kummer classes and the Euler system of cyclotomic units (§§0.15–0.17).** This needs the Foundation F adapters §§F.1 and F.3 and the Tau Ceti Kummer map. None of these has been instantiated here yet.
- **Kolyvagin's bound (Layer 1).** It waits on §§0.25–0.27 and on the general descent theorem supplied by EulerSystemsAndKolyvaginSystems.
