<!--tauceti-status:v1 {"roadmap":"AutomorphicCongruences","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Selmer groups and control (§§0.1–0.3); §0.5's GMA structure, local transport and completion; §0.4's direct-factor claim; §§0.6–0.9","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything; §5.6 can specialize the generic coefficient Eisenstein ideal once Wan's Hecke operators exist","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"70d758be56ce5b05076e9c3c2f83705dd4f76456e886e02f02ba40cc3b8c2595","roadmap":"AutomorphicCongruences","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: AutomorphicCongruences

This file documents the status of the AutomorphicCongruences roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only on Layer 0. The generic Eisenstein ideal of §0.4 is in place. §0.5's Skinner–Urban lattice datum now has both its global conditions and its local data at a decomposition group. The Selmer groups of §§0.1–0.3, the lattice construction, periods and the CM congruence have not been formalized, and nothing from Layers 1–8 has landed.

### Named results

- **Skinner–Urban's separation lemma (Lemma 4.1.3)** — Two representations over a local ring are residually disjoint exactly when some element of the group algebra acts as the identity on the first and as zero on the second. In a lattice datum this gives projectors onto each of the three residual constituents ([`Representation.isResiduallyDisjoint_iff_exists_asAlgebraHom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ResiduallyDisjoint.html#Representation.isResiduallyDisjoint_iff_exists_asAlgebraHom)).
- **The minus-part trace congruence** — Given local data at D, every x in A[D] has trace on M⁻ = M/M⁺ in R, congruent modulo I to tr(x | V⁻) + χ′(x). This is the local input for the ordinary condition at p̄ ([`TauCeti.IsSkinnerUrbanLocalDatum.exists_algebraMap_eq_trace_quotient_and_sub_mem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Local.html#TauCeti.IsSkinnerUrbanLocalDatum.exists_algebraMap_eq_trace_quotient_and_sub_mem)).
- **Polarizations are symmetric or skew-symmetric** — For a representation with scalar commutant, a perfect polarization on a nonzero free module over a domain is ± its own transpose. This fixes the sign condition Φᵗ = −ν(c)Φ. Scalar commutant itself follows, by Nakayama, from residual absolute irreducibility ([`Representation.IsPolarization.flip_eq_or_flip_eq_neg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Polarization.html#Representation.IsPolarization.flip_eq_or_flip_eq_neg)).
- **Proper Eisenstein ideals are residual eigensystems** — Over local coefficients, a proper Eisenstein ideal amounts to a unique residue-field character that takes the prescribed eigenvalues on the generating operators ([`TauCeti.eisensteinIdeal_ne_top_iff_existsUnique_residueCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinIdeal/Basic.html#TauCeti.eisensteinIdeal_ne_top_iff_existsUnique_residueCharacter)).
- **Fitting ideal inside the characteristic ideal** — For a finitely generated module over a noetherian normal domain, Fitt₀(M) ⊆ Ch(M). This is the step behind the specialization divisibility of §0.3 ([`TauCeti.Iwasawa.fittingIdeal_le_divisorialCharIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Divisorial.html#TauCeti.Iwasawa.fittingIdeal_le_divisorialCharIdeal)).

### Notable definitions and infrastructure

- **The Skinner–Urban lattice datum** — Conditions (1)–(5) of Skinner–Urban §4.2.3 on (ν, χ, ρ, σ, I), with a ν-polarized variant. The datum carries the trace congruence tr σ ≡ χ′ + tr ρ + χ modulo I, which also holds for group-algebra elements, together with the three residual projectors and transport along equivalences. It is the interface that §§1.9, 2.7, 2.14 and 5.8 will instantiate ([`TauCeti.IsSkinnerUrbanDatum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Basic.html#TauCeti.IsSkinnerUrbanDatum)).
- **Local data at a subgroup** — Free D-stable plus parts V⁺ and M⁺ whose characteristic polynomials satisfy Ch(M⁺) ≡ Ch(V⁺)·(X − χ) modulo I. It yields the plus-part trace congruence, rank M⁺ = rank V⁺ + 1 and the minus-part congruences ([`TauCeti.IsSkinnerUrbanLocalDatum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Local.html#TauCeti.IsSkinnerUrbanLocalDatum)).
- **The coefficient Eisenstein ideal** — The contraction to the coefficients of the Hecke ideal generated by the differences between operators and their eigenvalues. It is identified with the Hecke quotient when the operators generate, and it commutes with flat base change. Layers 1, 2 and 5 bound this ideal below by p-adic L-functions ([`TauCeti.coefficientEisensteinIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinIdeal/Basic.html#TauCeti.coefficientEisensteinIdeal)).

### Roadmap coverage

Layer 0 is partial.
- **§0.4** is essentially done in generic form, including the fact that [enlarging the operator set enlarges the ideal](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinIdeal/Basic.html#TauCeti.eisensteinIdeal_le_of_reindex). The companion claim that restricting to a direct factor of the Hecke algebra enlarges the coefficient ideal was not found in the tree.
- **§0.5** has the global datum, its polarization and the local data with their plus and minus congruences. The minus characteristic-polynomial congruence assumes a congruence for the characteristic polynomial of all of M. Still missing are transport of the local summands, the (1, n, 1) generalized-matrix-algebra structure on the span of a lattice, and the construction by localization and completion.
- **§0.3** has only its algebraic input, the divisorial characteristic ideal. **§§0.1, 0.2 and 0.6–0.9** are untouched.

Layers 1–8 are untouched: no source-specific instance of the datum or the Eisenstein ideal exists.

## The frontier

- **Finishing §0.5** — Put the (1, n, 1) generalized-matrix-algebra structure on the R[G]-span of a lattice. Generic [GMA data](https://taucetiproject.org/docs/TauCeti/RingTheory/GeneralizedMatrixAlgebra/Basic.html#TauCeti.GMAData) already exist for this. Also extend transport to the local summands and build a datum by localization and completion.
- **Σ-primitive Selmer groups and their specialization (§§0.1–0.3)** — [Greenberg's local condition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Greenberg.html#TauCeti.ContinuousCohomology.greenbergCondition) exists in continuous cohomology. Neither the Σ-primitive ordinary Selmer groups over Iwasawa towers nor Skinner–Urban's control isomorphism was found; they rest on SelmerIwasawaCohomology.
- **Source-specific Eisenstein ideals (§§1.3, 5.6)** — Instantiate the generic ideal with Skinner–Urban's and Wan's operator lists and prove surjectivity onto the Hecke quotient. The Hecke carriers of IntegralHeckeAndGaloisDeterminants must come first.
- **The lattice construction (§0.7)** — This is where Eisenstein ideals bound Selmer groups. Its local-data input is now in place, but it still needs §§0.1 and 0.6 and the generalized-matrix-algebra half of §0.5.
- **Periods and the CM congruence (§§0.8–0.9)** — Untouched. Both depend on PadicFamilies inputs.
