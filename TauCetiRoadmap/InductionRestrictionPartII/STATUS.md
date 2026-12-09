<!--tauceti-status:v1 {"roadmap":"InductionRestrictionPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer RS.0","remaining":"the five-term exact sequence (RS.0.1) and the Hall-coinvariant comparison (RS.0.3)","state":"partial"},{"id":"Layer RS.1","remaining":"local class normalization, normalized factors commuting, and the reduced-cover homology image (RS.1.2-1.4)","state":"partial"},{"id":"Layer RS.3","remaining":"all of RS.3.1-3.5; needs the supplied unit action on the marked extension","state":"untouched"},{"id":"Layer RS.4","remaining":"fiber theorems RS.4.1-4.3, 4.5-4.7, parity linear algebra RS.4.11-4.17 and RS.4.19","state":"partial"},{"id":"Layer RS.6","remaining":"odd-index-two reduction, centralizer comparisons, the anti-diagonal multiplier, the order-96 model and RS.6.10","state":"partial"}],"readme_sha":"15e861c99003bde808056c748450edcad8aa1997411bca815dbc759589cfa66b","roadmap":"InductionRestrictionPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: InductionRestrictionPartII

This file documents the status of the InductionRestrictionPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pure-algebra parts of the roadmap have started landing: the two-adic solvability criterion, the parity degree series, the power law for commuting-pair classes, finiteness of integral homology, and the wreath, sum-kernel and graph models. Nothing yet touches a reduced cover, the universal marked extension or the unit action. Layer RS.3 has not begun, and none of the fixed-fiber theorems or multiplier comparisons are proved.

### Named results

- **The two-adic survival criterion**: in a torsion commutative group and for odd q > 1, the equation h^(q−1) = b^((q−1)/2) is solvable exactly when the obstruction threshold of b is below v₂(q−1). This is RS.4.10 in the abstract form the roadmap's Lean file states ([`exists_pow_sub_one_eq_pow_iff_obstructionThreshold_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ElementaryTwoQuotient/TorsionImage.html#TauCeti.exists_pow_sub_one_eq_pow_iff_obstructionThreshold_lt)).
- **The parity degree series**: integer degree vectors with every coordinate at least N₀, parities in a set C, and a given total degree have generating series X^(N·N₀)·W(X)·(1−X²)^(−N), where W is the weight polynomial of the translated parity set. This is RS.4.18 for arbitrary C ([`mk_natCard_parityDegrees_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/ParityDegreeSeries.html#TauCeti.mk_natCard_parityDegrees_eq)).
- **The power law for homological commutators**: for commuting x and y, ⟨xⁿ, y⟩ = n⟨x, y⟩ in H₂(G, ℤ). This is RS.1.1, proved together with additivity, antisymmetry and naturality ([`homologicalCommutator_pow_left`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/HomologicalCommutator.html#TauCeti.groupHomology.homologicalCommutator_pow_left)).
- **Finiteness of integral homology**: a finite group with finitely generated integral coefficients has finite homology in every positive degree. This covers RS.0.2 ([`groupHomology.finite_succ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Finiteness.html#groupHomology.finite_succ)).
- **The order of the sum-kernel model**: the kernel of ((a, b), t) ↦ [a][b] in (G×G)⋊C₂ has order 2|G||[G,G]| ([`card_sumKernelModel`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/SwapWreath.html#TauCeti.card_sumKernelModel)). It is the whole wreath product exactly when G is perfect ([`sumKernelModel_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/SwapWreath.html#TauCeti.sumKernelModel_eq_top_iff)).

### Notable definitions and infrastructure

- The [torsion-image filtration](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ElementaryTwoQuotient/TorsionImage.html#TauCeti.torsionImageFiltration) B_t of A/A² and the [obstruction threshold](https://taucetiproject.org/docs/TauCeti/Algebra/Group/ElementaryTwoQuotient/TorsionImage.html#TauCeti.obstructionThreshold) t_A(b) turn fiber survival into a single comparison of 2-adic valuations. They are exhaustive, functorial and computed on cyclic 2-groups (RS.4.8–4.9).
- The [homological commutator](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/HomologicalCommutator.html#TauCeti.groupHomology.homologicalCommutator) ⟨x, y⟩, the class of [x|y] − [y|x]. Its bilinearity and naturality are what the planned exterior-square comparison Λ²G → M(G) of RS.6.8 needs.
- The [swap wreath product](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/SwapWreath.html#TauCeti.SwapWreath) and its [sum-kernel model](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/SwapWreath.html#TauCeti.sumKernelModel), with graph embeddings and the anti-diagonal model G⋊C₂. These are the marked carriers on which Wood's Table 2 examples are to be stated. For odd-order abelian G, the outside involutions form one conjugacy class.

### Roadmap coverage

**RS.0** is partial: finiteness (RS.0.2) is done, but the five-term exact sequence (RS.0.1) and the Hall-coinvariant comparison (RS.0.3) are not. **RS.1** is partial: the power law (RS.1.1) is done, while local normalization, commuting normalized factors and the reduced-cover homology image (RS.1.2–1.4) are not. **RS.3** is untouched. **RS.4** is partial. Square-times-torsion solvability, the filtration, the threshold, the two-adic criterion in abstract-group form and the parity degree series (RS.4.4, 4.8–4.10, 4.18) are done. The fiber statements (RS.4.1–4.3, 4.5–4.7), involution spanning and the binary parity maps (RS.4.11–4.17), and RS.4.19 have not landed. **RS.6** is partial: the RS.6.9 model formulas and the RS.6.8 anti-diagonal construction are in place, but no multiplier computation (RS.6.1–6.5, the RS.6.8 comparison) nor the order-96 model and its applications (RS.6.6–6.7, 6.10) has landed. This is the first report for the roadmap. It covers the declarations visible here, and part of one pull request's declaration list was truncated.

## The frontier

- **The anti-diagonal multiplier (RS.6.8)**: prove that M(G) → M(F(G)) is bijective for odd-order abelian G. This needs the degree-two Künneth comparison, the exterior-square map built from the homological commutator, and the odd-index-two reduction RS.6.1.
- **Hall coinvariants (RS.0.3)**: identify M(H)_G with the Hall-primary part of M(G). Finiteness is now available, so this rests on Tau Ceti's homological transfer, and it in turn feeds RS.6.1.
- **The five-term exact sequence (RS.0.1)**: this needs the section-cocycle class map from InverseGaloisAndArithmeticFundamentalGroups (IG.3.4).
- **The fixed-fiber theorems (RS.4.1–4.7, 4.10 on fibers)**: the algebra waiting at the end is done, but every statement needs the supplied reduced cover, marked extension and unit action. The roadmap records these as absent at its pins.
- **Kernel automorphisms and degree restrictions (RS.3)**: untouched, and blocked on the same supplied unit action.
