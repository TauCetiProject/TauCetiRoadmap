<!--tauceti-status:v1 {"roadmap":"AutomorphicCongruences","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Selmer groups and control (§§0.1–0.3); §0.5's GMA structure and completion; §0.4's direct-factor claim; §§0.6–0.9","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"everything; §5.6 can specialize the generic coefficient Eisenstein ideal once Wan's Hecke operators exist","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"70d758be56ce5b05076e9c3c2f83705dd4f76456e886e02f02ba40cc3b8c2595","roadmap":"AutomorphicCongruences","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: AutomorphicCongruences

This file documents the status of the AutomorphicCongruences roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun only on Layer 0. The generic Eisenstein ideal of §0.4 is in place. §0.5's Skinner–Urban lattice datum has its global conditions and its local data, with transport for both. §0.3 has its module-theoretic specialization divisibility. The Selmer groups of §§0.1–0.3, the lattice construction, periods and the CM congruence are not formalized, and nothing from Layers 1–8 has landed.

### Named results

- **Specialization of characteristic ideals** — Over a noetherian factorial ring A, take a prime 𝔞 with A/𝔞 normal and M/𝔞M torsion. Then Ch_A(M) mod 𝔞 divides Ch_{A/𝔞}(M/𝔞M). Over a normal base, only a principal majorant (f) ⊇ Ch_A(M) transfers. This is the algebraic content of §0.3(ii) ([`TauCeti.Iwasawa.divisorialCharIdeal_quotient_smul_top_le_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Specialization.html#TauCeti.Iwasawa.divisorialCharIdeal_quotient_smul_top_le_map)).
- **Skinner–Urban's separation lemma (Lemma 4.1.3)** — Two representations over a local ring are residually disjoint exactly when some element of the group algebra acts as the identity on the first and as zero on the second. In a lattice datum this gives projectors onto each of the three residual constituents ([`Representation.isResiduallyDisjoint_iff_exists_asAlgebraHom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ResiduallyDisjoint.html#Representation.isResiduallyDisjoint_iff_exists_asAlgebraHom)).
- **The minus-part trace congruence** — Given local data at D, every x in A[D] has trace on M⁻ = M/M⁺ in R, congruent modulo I to tr(x | V⁻) + χ′(x). This is the local input for the ordinary condition at p̄ ([`TauCeti.IsSkinnerUrbanLocalDatum.exists_algebraMap_eq_trace_quotient_and_sub_mem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Local.html#TauCeti.IsSkinnerUrbanLocalDatum.exists_algebraMap_eq_trace_quotient_and_sub_mem)).
- **Polarizations are symmetric or skew-symmetric** — Let a representation have scalar commutant, which follows by Nakayama from residual absolute irreducibility. Then a perfect polarization on a nonzero free module over a domain is ± its own transpose, which fixes the sign condition Φᵗ = −ν(c)Φ ([`Representation.IsPolarization.flip_eq_or_flip_eq_neg`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Polarization.html#Representation.IsPolarization.flip_eq_or_flip_eq_neg)).
- **Proper Eisenstein ideals are residual eigensystems** — Over local coefficients, a proper Eisenstein ideal amounts to a unique residue-field character that takes the prescribed eigenvalues on the generating operators ([`TauCeti.eisensteinIdeal_ne_top_iff_existsUnique_residueCharacter`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinIdeal/Basic.html#TauCeti.eisensteinIdeal_ne_top_iff_existsUnique_residueCharacter)).

### Notable definitions and infrastructure

- **The Skinner–Urban lattice datum** — Conditions (1)–(5) of Skinner–Urban §4.2.3 on (ν, χ, ρ, σ, I), with a ν-polarized variant. The datum carries the trace congruence and the three residual projectors, and it transports along equivalences. It is the interface that §§1.9, 2.7, 2.14 and 5.8 will instantiate ([`TauCeti.IsSkinnerUrbanDatum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Basic.html#TauCeti.IsSkinnerUrbanDatum)).
- **Local data at a subgroup** — Free D-stable plus parts V⁺ and M⁺ with Ch(M⁺) ≡ Ch(V⁺)·(X − χ) modulo I. They yield the plus- and minus-part congruences and rank M⁺ = rank V⁺ + 1, and they transport along equivalences of the plus parts or of the ambient representations ([`TauCeti.IsSkinnerUrbanLocalDatum`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SkinnerUrbanDatum/Local.html#TauCeti.IsSkinnerUrbanLocalDatum)).
- **The divisorial characteristic ideal** — Defined over any noetherian ring. Over a noetherian normal domain it is the divisorial hull of the zeroth Fitting ideal, which is what lets principal majorants specialize ([`TauCeti.Iwasawa.divisorialCharIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Iwasawa/Char/Divisorial.html#TauCeti.Iwasawa.divisorialCharIdeal)).

### Roadmap coverage

Layer 0 is partial.
- **§0.4** is done in generic form, including the fact that [enlarging the operator set enlarges the ideal](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/EisensteinIdeal/Basic.html#TauCeti.eisensteinIdeal_le_of_reindex). The companion claim, that restricting to a direct factor of the Hecke algebra enlarges the coefficient ideal, was not found in the tree.
- **§0.5** has the global datum, its polarization, and the local data with their congruences and transport. The minus characteristic-polynomial congruence assumes a congruence for the characteristic polynomial of all of M. Still missing are the (1, n, 1) generalized-matrix-algebra structure on the span of a lattice and the construction by localization and completion.
- **§0.3** has its module-level divisibility (ii). Its Selmer-group statements, the control isomorphism and the descent (iii) from K_∞ to K⁺_∞ are not there.
- **§§0.1, 0.2 and 0.6–0.9** are untouched.

Layers 1–8 are untouched: no source-specific instance of the datum or of the Eisenstein ideal exists.

## The frontier

- **Finishing §0.5** — Put the (1, n, 1) generalized-matrix-algebra structure on the R[G]-span of a lattice; generic [GMA data](https://taucetiproject.org/docs/TauCeti/RingTheory/GeneralizedMatrixAlgebra/Basic.html#TauCeti.GMAData) already exist. Then build a datum by localization and completion, checking that absolute irreducibility and disjointness are preserved.
- **Σ-primitive Selmer groups and control (§§0.1–0.3)** — [Greenberg's local condition](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SelmerStructure/Continuous/Greenberg.html#TauCeti.ContinuousCohomology.greenbergCondition) exists in continuous cohomology. The Selmer groups over Iwasawa towers and Skinner–Urban's control isomorphism (Prop. 3.2.8) were not found. Once they exist, the module-level divisibility applies directly. They rest on SelmerIwasawaCohomology.
- **Source-specific Eisenstein ideals (§§1.3, 5.6)** — Instantiate the generic ideal with Skinner–Urban's and Wan's operator lists and prove surjectivity onto the Hecke quotient. The Hecke carriers of IntegralHeckeAndGaloisDeterminants must come first.
- **The lattice construction (§0.7)** — This is where Eisenstein ideals bound Selmer groups. It needs §§0.1 and 0.6 and the generalized-matrix-algebra half of §0.5.
- **Periods and the CM congruence (§§0.8–0.9)** — Untouched. Both depend on PadicFamilies inputs.
