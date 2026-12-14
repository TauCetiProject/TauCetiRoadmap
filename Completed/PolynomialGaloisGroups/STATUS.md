<!--tauceti-status:v1 {"roadmap":"PolynomialGaloisGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"efbe8b472e2c99d671facef21d0b81f188367ebbd2b92d82b859c7bb96263594","roadmap":"PolynomialGaloisGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PolynomialGaloisGroups

This file documents the status of the PolynomialGaloisGroups roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of every listed layer is proved. The summit is Sₙ as a Galois group over ℚ in every degree. Alongside it is the labelled classification of the transitive subgroups of Sₙ for n ≤ 5, with its order, parity, primitivity and cycle-type columns filled in. The work since then has been consolidation and worked examples. The newest example is the pure quintic X⁵ − a, whose label is 5T3 whenever it is irreducible.

### Named results

- **Sₙ is a Galois group over ℚ** — for every n ≥ 1 there is a monic integral polynomial of degree n, irreducible over ℚ, whose Galois group is the full symmetric group. The proof is van der Waerden's construction from reductions at 2, 3 and 5 ([`TauCeti.exists_monic_int_polynomial_hasFullSymmetricGaloisGroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Symmetric/Realization.html#TauCeti.exists_monic_int_polynomial_hasFullSymmetricGaloisGroup)).
- **The transitive subgroups of S₅** — every transitive subgroup of S₅ is conjugate to exactly one of C₅, D₅, F₂₀, A₅ and S₅, and the analogous statements hold in degrees three and four ([`TauCeti.existsUnique_transitiveGroupLabel_five`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Classification.html#TauCeti.existsUnique_transitiveGroupLabel_five)). The order alone determines the label, except for the two groups of order four in S₄ ([`TauCeti.transitiveGroupLabel_five_iff_natCard_eq`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Order.html#TauCeti.transitiveGroupLabel_five_iff_natCard_eq)).
- **The discriminant test** — away from characteristic two, a separable polynomial, monic or not, has square discriminant exactly when the parity character of its Galois group is trivial ([`Polynomial.Separable.isSquare_discr_iff_sign_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Discriminant/Basic.html#Polynomial.Separable.isSquare_discr_iff_sign_eq_one)).
- **The factorization theorem for resolvents** — when a specialized resolvent is separable, its irreducible factors correspond to the orbits of the Galois image on Sₙ/H, and their degrees are the orbit sizes ([`TauCeti.ResolventSpec.orbitQuotientEquivFactors`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Resolvent/Root.html#TauCeti.ResolventSpec.orbitQuotientEquivFactors)).
- **The quintic solvability criterion** — an irreducible separable quintic has a solvable Galois group exactly when its separable F₂₀ resolvent sextic has a root in the base field ([`TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Resolvent/Quintic/Solvable.html#TauCeti.isSolvable_gal_iff_exists_isRoot_specialize_quinticF20Spec)). A typical application: X⁵ − a with a an integer is solvable, with label 5T3, whenever it is irreducible ([`TauCeti.hasGaloisLabel_X_pow_five_sub_C`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Certificate/Frobenius.html#TauCeti.hasGaloisLabel_X_pow_five_sub_C)).

### Notable definitions and infrastructure

- **Resolvent specifications** — an integral invariant whose stabilizer is exactly H, together with its orbit product in the elementary symmetric polynomials. One universal object specializes to every polynomial, every field and every reduction mod p ([`TauCeti.ResolventSpec`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Resolvent/Spec.html#TauCeti.ResolventSpec)).
- **Galois labels** — a polynomial has label `nTj` when some numbering of its roots carries its Galois image onto a conjugate of the reference subgroup. The label depends neither on the numbering nor on a translation of the variable, and it carries over order, parity, primitivity, solvability and the full cycle types ([`TauCeti.HasGaloisLabel`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Label.html#TauCeti.HasGaloisLabel)).
- **Blocks and intermediate fields** — the blocks containing a root of an irreducible separable polynomial correspond, reversing inclusion, to the intermediate fields of F(α)/F ([`TauCeti.rootBlockIntermediateFieldOrderIso`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Blocks.html#TauCeti.rootBlockIntermediateFieldOrderIso)). This is how primitivity of the Galois action becomes a statement about intermediate fields, and the correspondence now also holds for the conjugates of any element.

### Roadmap coverage

Layers 0, 1, 2, 3, 4, 5, 6 and 9 are all done. Layer 0 also has the correct statement without separability: the action is transitive exactly when the polynomial is a unit times a power of one irreducible. Layer 3 goes beyond the README, which asks for the discriminant test only for monic polynomials. Every row of Layer 6's table carries its cycle types, fixed points included. Layer 5's reduction step now records that a good prime's factor degrees lie in the set of Galois cycle types ([`TauCeti.factorDegrees_mem_cycleTypes`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisGroups/Reduction.html#TauCeti.factorDegrees_mem_cycleTypes)). As the README specifies, the existence of an admissible Tschirnhaus transform over an infinite field is not a milestone, and it is not proved.

## The frontier

- **Nothing within the stated scope remains.** Every milestone of the listed layers is proved. The README puts Hilbert irreducibility, the realization of Aₙ over ℚ, transitive groups in degrees 6 to 11 and Chebotarev density outside this roadmap, so further work would need a new roadmap.
- **Existence of admissible Tschirnhaus transforms** — the classical statement that over an infinite field some T separates the roots. The transport theorems for admissible transforms are proved, but no existence statement for them is. The README excludes it as a milestone, but it is the natural complement to those theorems.
- **Characteristic two** — the discriminant test is vacuous there, since every discriminant is a square. The replacement is Berlekamp's invariant, which the README puts outside this roadmap and which does not appear here.
