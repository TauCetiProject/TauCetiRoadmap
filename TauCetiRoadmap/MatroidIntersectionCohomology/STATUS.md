<!--tauceti-status:v1 {"roadmap":"MatroidIntersectionCohomology","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 top-degree map, vanishing above rank, C/(y)≅A(M), H with injective map into C; all of §1.2 minor/Gysin maps and §1.3 deletion decomposition and Hodge package","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"6c4d1ccb4c61b8d372387374b7c17bb590917f37d0a52833e31980af15f5de7f","roadmap":"MatroidIntersectionCohomology","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: MatroidIntersectionCohomology

This file documents the status of the MatroidIntersectionCohomology roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists: the augmented Chow ring of a matroid, its grading and the monomial calculus of §1.1. The degree map, the Möbius algebra embedding, every minor and Gysin map, the deletion decomposition and all of Layers 2 and 3 have not begun.

### Named results

- **Basis independence of the flat monomials** — for a flat F, the product of the classes `y_e` over a basis of F is the same for [every finite basis](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.yFlat_eq_prod), so the monomial y_F is well defined. It lies in degree rk F, and products over dependent sets [vanish](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.prod_y_eq_zero_of_not_indep).
- **The Möbius algebra product rule inside C(M)** — y_F y_G = y_(F∨G) when the ranks of F and G add up to the rank of F∨G ([`yFlat_mul_yFlat_eq_yFlat_sup_of_eRk_add_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.yFlat_mul_yFlat_eq_yFlat_sup_of_eRk_add_eq)), and the product is [zero otherwise](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.yFlat_mul_yFlat_eq_zero_of_eRk_add_ne). This is the multiplication H must have, but it is proved only for elements of C. H itself is not yet a separate algebra.

### Notable definitions and infrastructure

- **The augmented Chow ring** [`Matroid.AugmentedChowRing`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing) is the actual quotient of the polynomial ring in `x_F` (proper flats, empty included) and `y_e` by the three families of relations in the README. It works over any commutative coefficient ring and has a [degree grading](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.augmentedChowGrading) induced from total degree, which is what the roadmap requires in place of an abstract algebra with matching dimensions.
- **Its universal property** [`AugmentedChowRing.lift`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.lift), together with the extension principle that algebra maps out of C(M) are [determined by the `x_F`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/ChowRing/Augmented.html#Matroid.AugmentedChowRing.algHom_ext), is the tool for building the pullbacks of §1.2 and the deletion map θ_i of §1.3.
- **Flat-lattice rank lemmas**: the ranks of two flats add up to the rank of their join [exactly when bases are disjoint with independent union](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Flat/Lattice.html#Matroid.Flat.eRk_add_eRk_eq_eRk_sup_iff). This feeds the Möbius product rule.

### Roadmap coverage

Layer 1 is partial. §1.1 has the presentation, grading, generator degrees, y_e² = 0, the vanishing of dependent products, basis-independent y_F and the Möbius product formula. It does not yet have the normalised top-degree map C^d(M) → Q or its isomorphism property, vanishing of C^k for k > d, the identification C/(y_i) ≅ A(M), the empty-ground-set endpoint, or H as a graded algebra with an injective map into C and nilpotent augmentation ideal. §§1.2 and 1.3 are untouched. Layers 2 and 3 are untouched: the tree index holds no intersection cohomology modules, no Z-polynomial and no graded filtration. The supplier side has the Kazhdan–Lusztig conditions and their [uniqueness](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/KazhdanLusztig/Uniqueness.html#TauCeti.isKL_unique), which Layer 3 will consume.

## The frontier

- **Top degree and vanishing above rank** — construct the degree map C^d(M) → Q normalised on maximal augmented-cone monomials, and prove that it is an isomorphism and that C^k = 0 for k > d. The current monomial lemmas (incomparable x_F x_G = 0, y_e x_F = 0 for e ∉ F, y_F annihilating x_G unless F ≤ G) are the inputs a reduction to cone monomials needs.
- **The graded Möbius algebra H and its embedding** — define H on the flat basis, using the product rule already proved in C, and prove the injective graded map H → C, including y_E in top degree. Then prove that the positive-degree ideal is nilpotent with H/m = Q.
- **C/(y_i) ≅ A(M)** — this needs the ordinary Chow ring from MatroidZetaFunctions §2.2. A search of the tree index found no ordinary matroid Chow ring, so this step is blocked on that supplier.
- **Minor pullbacks and Gysin maps (§1.2)** — the pullback C(M) → A(M/F) ⊗ C(M|F), the contraction maps C(M) → C(M/F), and their pushforwards. The universal property makes the pullbacks routine to define, but the ordinary factor again depends on A(M).
- **Deletion decomposition and augmented Hodge theory (§1.3)** — θ_i, the semismall decomposition, and augmented PD/HL/HR. These gate the whole of Layer 2.
