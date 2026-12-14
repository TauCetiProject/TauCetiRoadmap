<!--tauceti-status:v1 {"roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the column and row spectral sequences and their convergence (1.2, 1.3); product-total forms of assembly and comparison","state":"partial"},{"id":"Layer 2","remaining":"horseshoe for complexes and relative horseshoe; derived functors on D+, Cartan-Eilenberg resolutions, hypercohomology spectral sequences","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"1458e6486a313456db4c3946161f51efde55bddab86a2b53c667ea77da4926f7","roadmap":"SpectralSequencesAndConvergencePartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SpectralSequencesAndConvergencePartII

This file documents the status of the SpectralSequencesAndConvergencePartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its corollaries but not its spectral sequences. The acyclic assembly lemma and the comparison of totals are proved for finite antidiagonals and for the direct-sum total in the half-plane case, and the product total complex is defined. The two spectral sequences of a double complex and their convergence have not begun. Layer 2 has only the horseshoe lemma for objects, and Layers 3–6 are untouched.

### Named results

- **The acyclic assembly lemma** — a double complex whose antidiagonals are finite and whose columns or rows are exact has an acyclic total complex, in any abelian category ([`acyclic_total_of_finite_antidiagonals`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/AcyclicAssembly.html#HomologicalComplex₂.acyclic_total_of_finite_antidiagonals)).
- **The acyclic assembly lemma for half-plane double complexes** — the same conclusion holds for the direct-sum total when the category has exact sequential colimits and the antidiagonals vanish far enough out ([`acyclic_total_of_bounded`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Colimit.html#HomologicalComplex₂.acyclic_total_of_bounded)).
- **The comparison of totals** — a morphism of double complexes that is a quasi-isomorphism on every column induces one on total complexes. This is proved for finite antidiagonals ([`quasiIso_total_map_of_finite_antidiagonals`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/MappingCone.html#HomologicalComplex₂.quasiIso_total_map_of_finite_antidiagonals)) and for direct-sum totals in the half-plane case ([`quasiIso_total_map_of_bounded`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Colimit.html#HomologicalComplex₂.quasiIso_total_map_of_bounded)).
- **The horseshoe lemma for injective resolutions** — in an abelian category, injective resolutions of the ends of a short exact sequence extend to one of the middle term, and the three fit into a sequence that is split in each degree ([`exists_injectiveResolution_horseshoe`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/Injective/Horseshoe.html#CategoryTheory.ShortComplex.ShortExact.exists_injectiveResolution_horseshoe)).

### Notable definitions and infrastructure

- **The product total complex** ([`totalProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Product.html#HomologicalComplex₂.totalProduct)) is a functor that commutes with flipping. Its comparison with the direct-sum total is [an isomorphism for finite antidiagonals](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Product.html#HomologicalComplex₂.isIso_totalToTotalProduct). This is the carrier that the product-total statements of 1.3–1.5 need.
- **Totalization preserves colimits** ([`IsColimit.totalComplex`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/Colimit.html#CategoryTheory.Limits.IsColimit.totalComplex)). Combined with the fact that [colimits of quasi-isomorphisms](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ShortComplex/Colimit.html#TauCeti.quasiIso_of_isColimit) are quasi-isomorphisms when the colimits are exact, it reduces the half-plane direct-sum results to finite truncations.
- **The horseshoe resolution** ([`horseshoe`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Abelian/Injective/Horseshoe.html#CategoryTheory.InjectiveResolution.horseshoe)) has terms `I₁ⁿ ⊞ I₃ⁿ` and a twisted differential. It is the building block that the README's existence proof for Cartan–Eilenberg resolutions iterates.

### Roadmap coverage

**Layer 1 is partial.** 1.1 is done in substance: both totals exist over countable (co)products, and the product total has its functor, its flip isomorphism and its comparison with the direct-sum total. 1.4 and 1.5 are done for finite antidiagonals and for the direct-sum half-plane case. Their product-total forms are missing. The augmented form of 1.5 is in place only for finite antidiagonals ([`quasiIso_totalCoaugmentationUpInt`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/TotalComplex/UpInt.html#HomologicalComplex₂.quasiIso_totalCoaugmentationUpInt)). 1.2 and 1.3, the column and row spectral sequences and their convergence, are untouched. **Layer 2 is partial.** Of 2.1, only the horseshoe lemma for objects, part (a), has landed. The forms for complexes and the relative form, and all of 2.2–2.6, are open. **Layers 3, 4, 5 and 6 are untouched:** composite functors, Tor and Ext, products, and the Bockstein spectral sequence.

## The frontier

- **The two spectral sequences of a double complex (1.2)** — filter the total complex by columns, and through the flip by rows, then identify the first and second pages. Every later spectral sequence in the roadmap is an instance, and nothing for this has landed. It builds on Part I's spectral sequence of a filtered complex.
- **Convergence (1.3)** — strong convergence for finite antidiagonals and for the direct-sum half-plane case, through the canonical presentation of Part I §5.2. The acyclic assembly lemma was proved by other routes, so it does not supply this.
- **Horseshoe for complexes and the relative horseshoe (2.1(a′), (b))** — these are the remaining parts of 2.1. Together with the object form now in place, they are what 2.3's Cartan–Eilenberg resolutions and their functoriality need.
- **Right derived functors on `D⁺` (2.2)** — the comparison of Mathlib's two right derived functors and Leray's acyclicity lemma are both stated in `Suggested.lean`, and neither has landed.
- **Product-total forms of 1.3(c), 1.4 and 1.5** — the product total complex is now available. These forms still need Part I's half-plane criterion of §7.5 and the replete category class of §7.4.
