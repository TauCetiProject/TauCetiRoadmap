<!--tauceti-status:v1 {"roadmap":"LFunctions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"a uniform L-series bound right of Re s = 1 + delta, and the growth bound for dedekindZetaData, heckeData and grossencharacterData","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"partialZeta half-plane identity, class sum and residue for nontrivial moduli, via orthogonality with continued Hecke L-functions","state":"partial"},{"id":"Layer 3","remaining":"Lambda_K(1 - s) = Lambda_K(s), completed zeta as a sum over classes, and dedekindZetaData (section 3.5)","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"presented series on the plane, orthogonality of continued functions, heckeData with completion, root number and functional equation","state":"partial"},{"id":"Layer 6","remaining":"Grossencharacter Mellin kernel, analytic cards, continuation and functional equation, finite-order case","state":"partial"},{"id":"Layer 7","remaining":"quadratic case at s = 1 of 7.1, Grossencharacter nonvanishing, angular characters, boundary data","state":"partial"},{"id":"Layer 8","remaining":"the comparison cards of 8.1","state":"partial"}],"readme_sha":"75b9c891cfac0d4076d2cb331a1349f3c32bc54b740208e26d25523b111648d7","roadmap":"LFunctions","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: LFunctions

This file documents the status of the LFunctions roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Mertens' product is proved. Hecke's method now gives the continuation, residues and functional equation of every completed partial zeta function, and the behaviour of ζ_K at s = 0. The cyclotomic factorization is done. The functional equation of Λ_K and its card are not established in the supplied material. The completed Hecke and Grossencharacter L-functions and most of the nonvanishing layer have not begun.

### Named results

- **Mertens' product over a number field**: [∏_{N𝔭 ≤ x} (1 − N𝔭⁻¹)⁻¹ ~ e^γ κ_K log x](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Mertens.html#TauCeti.LFunctions.tendsto_prod_one_sub_inv_absNorm_div_log), with κ_K the residue of ζ_K.
- **Hecke's functional equation for partial zeta functions**: [Z(I, 1 − s) = Z(I^∨, s)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/CompletedPartialZeta.html#TauCeti.LFunctions.completedPartialZeta_one_sub) for the completed partial zeta function of a fractional ideal and its trace dual, everywhere on ℂ, Neukirch VII (5.9).
- **The leading term of ζ_K at s = 0**: [ζ_K(s) / s^r → −hR/w](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.html#TauCeti.LFunctions.tendsto_dedekindZetaC_div_pow_rank_zero), with r = r₁ + r₂ − 1 the unit rank, Neukirch VII (5.11).
- **The cyclotomic factorization of ζ_K**: for ℚ(ζ_n), [the continued ζ_K is the product of the L-functions of the primitive characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/Cyclotomic.html#TauCeti.LFunctions.dedekindZetaC_eq_prod_LFunction_primitiveCharacter) inducing the characters modulo n, away from s = 1.
- **Hecke's Fourier eigenfunction lemma**: [a harmonic polynomial times the archimedean Gaussian is an eigenfunction of the Fourier transform on the mixed space](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Theta/Harmonic.html#TauCeti.LFunctions.mixedFourier_harmonicFactor_mul_archGaussian), Neukirch VII (3.5)–(3.6). This is the analytic input to the Grossencharacter theta kernels.

### Notable definitions and infrastructure

- [**The completed partial zeta function**](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/CompletedPartialZeta.html#TauCeti.LFunctions.completedPartialZeta) is identified with the Λ of Hecke's Mellin pair. It is the object from which the [partial zeta function of each ideal class](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/DedekindZeta/PartialZeta/Basic.html#TauCeti.LFunctions.partialZeta) is continued, and summing over classes recovers ζ_K.
- [**Hecke's twisted theta series**](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Grossencharacter/Theta.html#TauCeti.LFunctions.Grossencharacter.heckeTheta) of a Grossencharacter converges absolutely and is invariant under units once weighted. With the [presentation conductor](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Grossencharacter/Conductor.html#TauCeti.LFunctions.Grossencharacter.conductor), it is what the Grossencharacter Mellin kernel will be built from.
- [**The single-character cancellation package**](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/UnitaryCancelling.html#TauCeti.LFunctions.UnitaryCancelling) keeps the quadratic norm-twist branch explicit. It has a finite-family version, and it already yields [nonvanishing on Re s ≥ 1 for nontrivial ray class characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Hecke/Nonvanishing.html#TauCeti.GlobalNumberFields.RayClassCharacter.continuedLFunctionOfWeight_toUnitaryIdealWeight_ne_zero), except for quadratic characters at s = 1.

### Roadmap coverage

**Layers 1 and 4 are done.** Layer 1 gained the named one-parameter Gaussian with its self-duality and theta transformation. Layer 4 has both the quadratic and the cyclotomic factorizations, in primitive and imprimitive form.

**Layer 3** is done except for §3.5. Completed partial zeta functions, their continuation, residues and functional equation (§§3.2–3.4), the behaviour at s = 0 (§3.6) and the normalization theorem (§3.7) are in place. For §3.5, the evidence here does not establish Λ_K(1 − s) = Λ_K(s), the sum over classes for the completed functions, or `dedekindZetaData`.

**Layer 2** has `partialZeta` for every modulus, but its theorems so far cover only the trivial modulus.

**Layer 6** is partial. Presentations, the unit relation, the finite character, the harmonic polynomial, the conductor, primitive presentations, norm powers and the twisted theta series are in place. The Mellin kernel (§6.8), the cards (§6.6) and the functional equation (§§6.9–6.10) are missing.

**Layer 5** has Gauss sums (§5.3) and lacks §§5.1, 5.2, 5.4 and 5.5. **Layer 7** has the cancellation packages (§7.2) and §7.1 apart from the quadratic case at s = 1, and lacks §§7.3–7.5.

**Layers 0 and 8** are unchanged. Layer 0 lacks the uniform L-series bound and the Dedekind, Hecke and Grossencharacter growth cases. Layer 8 lacks the comparison cards.

## The frontier

- **The functional equation of Λ_K and `dedekindZetaData`** (§3.5): sum the completed partial zeta functions over a system of class representatives, then read off Λ_K(1 − s) = Λ_K(s), its residues and the card. Every ingredient is in place.
- **The Grossencharacter Mellin kernel** (§6.8): the transformation law of the weighted twisted theta series and the unitary completion as a Mellin transform. Then come the functional-equation pair, continuation and functional equation of §6.9, and the finite-order case §6.10.
- **The completed Hecke L-function** (§§5.1, 5.4): the card `heckeData`, its entirety, root number and functional equation. These wait on §6.10. The Gauss sums they need are done.
- **Partial zeta functions of an arbitrary modulus** (§2.1): the half-plane identity, sum and residue for nontrivial moduli. The route is orthogonality with the continued Hecke L-functions, so these wait on §5.1.
- **The exceptional quadratic case of §7.1**: L(1, χ) ≠ 0 for quadratic χ by Landau's argument, which needs §§5.1 and 5.4. After it come Grossencharacter nonvanishing and the angular characters of §§7.3–7.4.
