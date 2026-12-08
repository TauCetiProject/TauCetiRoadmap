<!--tauceti-status:v1 {"roadmap":"FaltingsFinitenessAndIsogenyTheorems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R28.1","remaining":"Hodge line and modular height adapters, Hermite-Minkowski in fixed degree, descent to K-isomorphism classes, Satz 1","state":"untouched"},{"id":"Layer R28.2","remaining":"isogeny height formula, Hodge-Tate and induced-module determinants, the determinant identity","state":"untouched"},{"id":"Layer R28.3","remaining":"corrected Satz 2, polarization reduction, powers of principally polarized models (R28.3.6), isomorphic quotients","state":"untouched"},{"id":"Layer R28.4","remaining":"-1 as four squares in Z_l, Weil-pairing identification in R28.4.2, Zarhin idempotent lemma, Satz 3, Satz 4, Korollare 1-3","state":"partial"},{"id":"Layer R28.5","remaining":"everything after R28.5.1: Frobenius test set, Satz 5, Raynaud bound, stable lattices, Satz 6, unpolarized Shafarevich, curves","state":"partial"},{"id":"Layer R28.6","remaining":"elliptic curves as abelian varieties, semisimplicity, Tate Hom, isogeny criterion, finite isogeny classes, integral commutant","state":"untouched"}],"readme_sha":"2fbd7c76c6f7d8cb76fd2456881e02f38dfb66790dd74fb47354cceff406d4f4","roadmap":"FaltingsFinitenessAndIsogenyTheorems","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: FaltingsFinitenessAndIsogenyTheorems

This file documents the status of the FaltingsFinitenessAndIsogenyTheorems roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two self-contained algebraic inputs are done: the finiteness of Weil polynomials (R28.5.1) and the linear algebra of Zarhin's quaternion construction (most of R28.4.2). None of the arithmetic has started. No heights, semiabelian models, Tate-module statements or elliptic-curve exports exist yet, so none of Faltings' Satz 1–6 is in reach without the three height layers.

### Named results

- **Finiteness of Weil polynomials**: for fixed degree bound `n` and radius `r`, only finitely many monic integer polynomials of degree at most `n` have all complex roots of absolute value `r`. This is R28.5.1 in a slightly stronger form, since the degree is bounded rather than fixed. A variant allows roots of absolute value at most `r`. ([`Polynomial.finite_monic_norm_aroots_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.finite_monic_norm_aroots_eq), [`Polynomial.finite_monic_norm_aroots_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MahlerMeasure.html#Polynomial.finite_monic_norm_aroots_le))
- **Zarhin's subspace is Lagrangian**: suppose `2` is invertible, `e` is reflexive and nondegenerate, and `uᵀu = −1`. Then the sum of the graph of `u` over `W^ι` and the graph of `−u` over `(W^⊥)^ι` is its own orthogonal in `V^ι × V^ι`. ([`LinearMap.BilinForm.zarhinSubspace_eq_orthogonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ZarhinSubspace.html#LinearMap.BilinForm.zarhinSubspace_eq_orthogonal))
- **Galois stability of Zarhin's subspace**: a group acting on `V` by similitudes of `e` and preserving `W` preserves Zarhin's subspace under the diagonal action. This is what will make the subspace `π`-stable inside `V_l(A^8)`. ([`LinearMap.BilinForm.map_zarhinSubspace_le_of_representation`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ZarhinSubspace.html#LinearMap.BilinForm.map_zarhinSubspace_le_of_representation))
- **Recovery of `W`**: when `2` is invertible, the map `(s, t) ↦ ½(s − uᵀt)` sends Zarhin's subspace onto `W^ι`. This lets an idempotent for the Lagrangian subspace be turned back into one for an arbitrary stable `W`. ([`LinearMap.BilinForm.map_zarhinSubspace_eq_pi`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ZarhinSubspace.html#LinearMap.BilinForm.map_zarhinSubspace_eq_pi))
- **The quaternion matrix identity**: the matrix `v` of right multiplication by `a + bi + cj + dk` satisfies `v·vᵀ = vᵀ·v = (a² + b² + c² + d²)·1`. The README flagged this identity as missing from the library. ([`Quaternion.toMatrix_mulRight_mul_transpose`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/MulMatrix.html#Quaternion.toMatrix_mulRight_mul_transpose))

### Notable definitions and infrastructure

- **Zarhin's subspace** ([`LinearMap.BilinForm.zarhinSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ZarhinSubspace.html#LinearMap.BilinForm.zarhinSubspace)) is stated for any index type and any square matrix with `uᵀu = −1`, not only for the `4 × 4` quaternion matrix. A dimension formula, `card ι · dim V`, comes with it.
- **The orthogonal sum of a family of bilinear forms** ([`LinearMap.BilinForm.pi`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Prod.html#LinearMap.BilinForm.pi)) is the form on `V^ι` that R28.3.6 must identify with the Weil pairing of a power of a principal polarization. It is alternating, symmetric or nondegenerate exactly when every summand is.

### Roadmap coverage

R28.4 and R28.5 are partial, and the other four layers are untouched. In R28.4, the abstract part of R28.4.2 is done: the quaternion identity, the orthogonal-sum form, isotropy, directness, dimension, maximal isotropy, stability and recovery. Its last item is not done, the identification with the Weil pairing on `V_l(A^8)`. R28.4.1 (`−1` as a sum of four squares in `ℤ_l`) and R28.4.3–R28.4.8 (Zarhin's idempotent lemma, Satz 3, Satz 4 and Korollare 1–3) are not done. In R28.5, only R28.5.1 is done. The heights (R28.1), the isogeny height formula and determinant identity (R28.2), the erratum (R28.3) and the elliptic-curve exports (R28.6) have nothing yet.

## The frontier

- **`−1` as a sum of four squares in `ℤ_l` (R28.4.1)**: a Hensel's-lemma argument, with the explicit quadruple `(a, 1, 1, 2)`, `a² = −7`, at `l = 2`. Together with the quaternion identity it supplies the matrix `u` with `uᵀu = −1` that Zarhin's subspace needs.
- **Hermite–Minkowski in fixed degree (R28.1.4)**: an adapter that specialises the library's bounded-degree restricted-ramification finiteness to degree exactly `n`. R28.1.5, R28.1.8 and the Frobenius test set all use it.
- **The finite Frobenius test set (R28.5.2)**: a finite set of places at which equal Frobenius traces force two semisimple `l`-adic representations to be isomorphic. It needs R28.1.4 together with Chebotarev density and the Brauer–Nesbitt trace input from the supplier roadmaps. With R28.5.1 it is the non-Tate half of Satz 5.
- **Closing R28.4.2**: identifying the orthogonal-sum form on `V_l(A)^8` with the Weil pairing of `λ^8` waits on the power construction of R28.3.6, which in turn needs polarization descent (R28.1.7) and the Weil-pairing product comparison from ArithmeticGaloisRepresentations.
- **The height layers (R28.1–R28.3)**: these are mostly adapters to ArakelovGeometryAndAbelianHeights. Satz 1, the corrected Satz 2 and everything downstream of the Tate conjecture are blocked on them.
