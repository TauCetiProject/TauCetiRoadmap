<!--tauceti-status:v1 {"roadmap":"IntegralIwasawaTheoryPartII","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Gross–Stark data (§0.1), the signed logarithm and regulator (§§0.2, 0.4), R_H-unit spanning, leading terms, Eisenstein cocycle, cap product, lower bound","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"the Case 2 and 3 algebras and normal forms, the Λ_(1)-algebra structure, and the Hecke homomorphism onto the Artin algebras (§§3.7–3.10)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"8d14eb830b45e07c30b5af6d30ee0e9c3f97901dcb61b380c7dcd47d540b472a","roadmap":"IntegralIwasawaTheoryPartII","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: IntegralIwasawaTheoryPartII

This file documents the status of the IntegralIwasawaTheoryPartII roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the six layers have started. In Layer 0, Spiess's homological vanishing (§0.7) and most of the valuation isomorphism and rank count (§0.3) are done, but the regulator, the Eisenstein cocycle and the lower bound are not. Layer 3 has the Case 1 Artin algebra with its normal form. Nothing has landed in Layers 1, 2, 4 or 5.

### Named results

- **Spiess's edge isomorphism**: if `S` is normal in `G` and `A` has no positive-degree `S`-homology, then coinflation `Hₙ(G, A) → Hₙ(G/S, A_S)` is an isomorphism in every degree. This holds for arbitrary groups and coefficient rings ([`isIso_coinfNatTrans_app_of_isZero_groupHomology_res`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Coinflation.html#TauCeti.groupHomology.isIso_coinfNatTrans_app_of_isZero_groupHomology_res)).
- **Vanishing for flat coefficients**: a representation of a commutative group that is flat over the group ring has no homology in positive degrees ([`isZero_groupHomology_succ_of_flat`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Flat.html#TauCeti.groupHomology.isZero_groupHomology_succ_of_flat)). The projective case holds over any group.
- **The valuation isomorphism on χ-components**: for a CM field and a character `χ` with `χ(c) = −1`, valued in a `ℚ`-algebra, valuation of `S`-units is an isomorphism between the χ-components of the rationalized units and of the free module on the primes above `S` ([`sUnitsValuationCharEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SUnits/CharComponent.html#TauCeti.ClassFieldTheory.sUnitsValuationCharEquiv)).
- **Rank of χ-components and invertibility of `O`**: over a domain, both χ-components have rank equal to the number of orbits of primes whose stabilizers lie in `ker χ` ([`finrank_charEigenspace_sUnits`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SUnits/CharComponent.html#TauCeti.ClassFieldTheory.finrank_charEigenspace_sUnits)). The valuation matrix `O` of the regulator [has unit determinant](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SUnits/CharComponent.html#TauCeti.ClassFieldTheory.isUnit_det_coeff_sUnitsValuation).
- **Normal form of the Case 1 Artin algebra**: `W₁` is free of rank `2^r + s − 1` on `π, …, π^s` and the `ε_J` with `J` a proper subset of the indices ([`CaseOneAlgebra.finrank_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.finrank_eq)). When `r ≤ s`, `π^r` is [nonzero in `𝔪^r/𝔪^{r+1}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.pi_pow_card_notMem_pow_succ).

### Notable definitions and infrastructure

- **The Case 1 Artin algebra**: `R[π, ε_i]/(π^{s+1}, ε_i², πε_i, ∏ε_i − (−1)^{s+1} a π^s)` over a general base ring with a formal parameter `a` ([`CaseOneAlgebra`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra)). The Hecke homomorphism of §3.8 will be built from its [universal property](https://taucetiproject.org/docs/TauCeti/NumberTheory/GrossStark/ArtinAlgebra/CaseOne.html#TauCeti.GrossStark.CaseOneAlgebra.lift).
- **Eigenvector bases of permutation modules**: the χ-eigensubmodule of `k[X]` is free on twisted orbit sums over the orbits on which `χ` is trivial on stabilizers ([`charEigenspaceOfMulActionBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/OfMulAction/CharEigenspace.html#TauCeti.charEigenspaceOfMulActionBasis)). This gives the vectors `x_i` of §0.2 and the coordinates in which `O` is written.
- **The valuation isomorphism on minus parts**: the χ-component statement is cut out of this isomorphism of `c = −1` parts ([`sUnitsValuationMinusEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SUnits/MinusPart.html#TauCeti.ClassFieldTheory.sUnitsValuationMinusEquiv)).

### Roadmap coverage

**Layer 0 is partial.** In §0.7 the edge isomorphism and the vanishing theorems are done; flat vanishing is proved only for commutative groups, which is all the application needs. The group-(co)homology cap product with contragredient coefficients is missing. The tree has only a general [cap product of cochain and chain complexes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/CapProduct.html#TauCeti.CapProduct), with naturality. In §0.3, the isomorphism, the rank count and `det O ≠ 0` are done in a general CM setting. Two pieces are missing: identifying the orbit count with `r`, which needs the Gross–Stark data of §0.1, and spanning by `R_H`-units. No declarations appear for §0.1, for the signed logarithm map of §0.2, or for §§0.4–0.6, 0.8 and 0.9.

**Layer 3 is partial.** For Case 1, §3.1 and §3.4 are done, except for the `Λ_(1)`-algebra structure. The Case 2 and 3 algebras and the Hecke homomorphism (§§3.7–3.10) are absent.

**Layers 1, 2, 4 and 5 are untouched.** Searches for restricted cohomology, the weight-one families, the Hida representations and the Gross–Stark theorem find nothing.

## The frontier

- **Gross's regulator (§§0.2, 0.4)**: define the signed logarithm map `ℓ_p^χ` and `R_p(χ) = det(ℓ_p^χ ∘ (o_p^χ)⁻¹)`, then prove `R_p(χ) = det(−L)/det(O)`. The invertibility of `O` is now available, and the tree has a [finite-extension Iwasawa logarithm vanishing at `p`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/IwasawaLog/Basic.html#TauCeti.finiteExtensionIwasawaLog). It is unclear whether this is the supplier the README names.
- **Gross–Stark data and the rest of §0.3**: the datum of §0.1, with `χ` faithful and `R` equal to the completely split primes above `p`. This would turn the orbit count into `dim U_χ = r`. The spanning of `U_χ` by `R_H`-units also remains.
- **The Case 2 and Case 3 Artin algebras (§§3.1, 3.4)**: the algebras with the extra generator `y`, their bases, and the leading line of `z = π − y`.
- **The cap product (§0.7)**: the pairing `H^q(U, M^∨) × H_q(U, M) → ℂ_p`, its balancing over `ℤ[U]` and its naturality. The general complex-level cap product may serve as the chain-level input.
- **The Eisenstein cocycle and the lower bound (§§0.5, 0.6, 0.8)**: these need the Deligne–Ribet `p`-adic `L`-function from IntegralIwasawaTheory, which does not appear in the tree index.
