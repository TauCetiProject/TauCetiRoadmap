<!--tauceti-status:v1 {"roadmap":"MatroidIntersectionCohomology","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"top-degree map and C^k=0 for k\u003ed; injectivity of H→C; restriction pullback, ordinary Gysin pair, degree adjunction; all of §1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"6c4d1ccb4c61b8d372387374b7c17bb590917f37d0a52833e31980af15f5de7f","roadmap":"MatroidIntersectionCohomology","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: MatroidIntersectionCohomology

This file documents the status of the MatroidIntersectionCohomology roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial, and all of the new work is there. §1.1 now has the augmented Chow ring, its monomial calculus, the graded Möbius algebra H and the comparison C/(y) ≅ A(M). §1.2 has its contraction pair but not the restriction maps. Nothing has landed for the top-degree map, for §1.3, or for Layers 2 and 3.

### Named results

- **C(M) modulo the y-classes is the ordinary Chow ring** — for a matroid with finitely many flats, [`quotientSpanYAlgEquiv`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/QuotientY.html#Matroid.AugmentedChowRing.quotientSpanYAlgEquiv) identifies C(M)/(y_e) with A(M). The comparison map sends x_∅ to −β, and its [kernel](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/QuotientY.html#Matroid.AugmentedChowRing.ker_toChowRing) is exactly the ideal of the y_e.
- **Contraction pushforward and pullback** — for each flat F, the surjective graded [pullback C(M) → C(M/F)](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Contraction.html#Matroid.AugmentedChowRing.contractPullback) and a pushforward of degree rk F satisfy the [projection formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Contraction.html#Matroid.AugmentedChowRing.contractPushforward_contractPullback_mul) and ψφ = y_F. The reverse composite [vanishes unless F is the flat of loops](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Contraction.html#Matroid.AugmentedChowRing.contractPullback_contractPushforward_eq_zero_of_ne_bot), and at the flat of loops both maps are isomorphisms.
- **The augmentation of the Möbius algebra** — the irrelevant ideal of H [is nilpotent](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/GradedMoebiusAlgebra.html#Matroid.GradedMoebiusAlgebra.isNilpotent_irrelevant), and H modulo that ideal [is the coefficient ring](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/GradedMoebiusAlgebra.html#Matroid.GradedMoebiusAlgebra.quotientIrrelevantAlgEquiv).
- **Basis independence of the flat monomials** — the product of the y_e over a basis of F [does not depend on the basis](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.yFlat_eq_prod), and y_F y_G = y_(F∨G) [when the ranks add](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.yFlat_mul_yFlat_eq_yFlat_sup_of_eRk_add_eq) and is zero otherwise.

### Notable definitions and infrastructure

- **The augmented Chow ring** [`Matroid.AugmentedChowRing`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing) is the actual graded quotient presented in §1.1. Its [universal property](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.lift) is how the contraction pullback and the map to A(M) were built, and the remaining minor maps can be built the same way.
- **The graded Möbius algebra** [`Matroid.GradedMoebiusAlgebra`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/GradedMoebiusAlgebra.html#Matroid.GradedMoebiusAlgebra) is a free module on the flats, graded by rank, with the Möbius product. It comes with a [graded algebra map into C(M)](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.GradedMoebiusAlgebra.toAugmentedChowRing). This is the H whose action Layer 2 needs.
- **The ordinary Chow ring** [`Matroid.ChowRing`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Basic.html#Matroid.ChowRing), with its classes α and β, is in the tree. An earlier report called §1.1's comparison with A(M) blocked on this supplier, but it is now available.

### Roadmap coverage

**Layer 1 is partial.**

- **§1.1** has the presentation, the grading, the monomial calculus, H with its nilpotent augmentation ideal and H/m = R, the map H → C, and C/(y) ≅ A(M). It still lacks:
  - injectivity of H → C;
  - the normalised top-degree map C^d(M) → Q and its isomorphism property;
  - vanishing of C^k for k > d;
  - the statement that A(M) has top degree d − 1;
  - the empty-ground-set endpoint.
- **§1.2** has the all-flats contraction pair, with the projection formula and both composites. It still lacks:
  - degree adjunction;
  - injectivity of the pushforward;
  - the restriction pullback C(M) → A(M/F) ⊗ C(M|F) with its ψ_F;
  - the ordinary pair φOrd/ψOrd;
  - the BHMPW Lemma 2.16–2.18 compatibilities.
- **§1.3** is untouched. The tree index holds no deletion map θ_i and no augmented Hodge package.

**Layers 2 and 3 are untouched.** Searches of the tree index find no IH modules, no Z-polynomial and no m-adic filtration. On the supplier side, the Kazhdan–Lusztig polynomial and its [uniqueness](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniqueness.html#TauCeti.isKL_unique) are there.

## The frontier

- **Top degree and vanishing above rank**: construct deg: C^d(M) → Q, normalised on maximal augmented-cone monomials. Then prove it is an isomorphism and that C^k = 0 for k > d. Degree adjunction for the contraction pair, and every later Poincaré duality statement, wait on this.
- **Injectivity of H → C**: the map exists and is graded, but injectivity is not proved. It includes y_E in top degree, so it probably needs the degree map above.
- **Restriction pullback and the ordinary Gysin pair (§1.2)**: C(M) → A(M/F) ⊗ C(M|F) and its degree-one pushforward, then φOrd_F/ψOrd_F on A(M). The ordinary Chow ring is now available, so the obstacle is the specialised star pullback of MatroidHodgeTheory §1.3. The tree index shows no such pullback.
- **Deletion decomposition and augmented Hodge theory (§1.3)**: θ_i, the semismall decomposition, then augmented PD, HL and HR. These gate Layer 2.
- **Canonical IH modules (§2.1)**: these need the Gysin images and pairings from §1.2, so they are not yet reachable.
