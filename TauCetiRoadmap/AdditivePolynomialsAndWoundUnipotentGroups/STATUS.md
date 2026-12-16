<!--tauceti-status:v1 {"roadmap":"AdditivePolynomialsAndWoundUnipotentGroups","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 evaluation isomorphisms for R{F} and R{τ}, §1.3 Hom(𝔾_aⁿ, 𝔾_aᵐ) as matrices, §1.4 the R{F}-module P(H), units of k{F}, R[[F]]","state":"partial"},{"id":"Layer 2","remaining":"§2.2 ideals and modules over k{F} and L{τ}; §2.3 the kernel correspondence and right-divisor criterion in L{τ}","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"018462f26fc714a6546d41f9e110395d6bf6a653059ce113c9d0c2a5a04bb84d","roadmap":"AdditivePolynomialsAndWoundUnipotentGroups","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: AdditivePolynomialsAndWoundUnipotentGroups

This file documents the status of the AdditivePolynomialsAndWoundUnipotentGroups roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebra at the bottom of the roadmap has begun. Two of its milestones are complete: the additive identity in any number of variables (§1.1) and division with remainder in skew polynomial rings (§2.1). The rest of Layers 1–2 is open, apart from the degree theory of the twisted rings. The group-theoretic Layers 3–9 have not begun: vector groups, split and wound unipotent groups, Russell's forms of `𝔾_a`, Tits' structure theory, torus actions, solvable groups and rational points.

### Named results

- **The additive identity in many variables** — over a commutative ring in which a prime `p` vanishes, a polynomial in any family of variables satisfies `f(x + y) = f(x) + f(y)` exactly when it is a linear combination of the monomials `x_i^(pᵉ)` ([`MvPolynomial.isAdditive_iff_isPPolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Additive.html#MvPolynomial.isAdditive_iff_isPPolynomial)). This is the first headline theorem of the README, in full generality.
- **Additive monomials** — if `(X + Y)ⁿ = Xⁿ + Yⁿ` over a nonzero ring with `n ≥ 2`, then `n` is a power of a prime `ℓ` and `ℓ = 0` in the ring ([`Polynomial.isPrimePow_and_natCast_minFac_eq_zero_of_aeval_C_X_add_Y_X_pow`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/AdditivePolynomial.html#Polynomial.isPrimePow_and_natCast_minFac_eq_zero_of_aeval_C_X_add_Y_X_pow)). Without torsion, for example over a `ℚ`-algebra, the additive polynomials are just the linear forms ([`MvPolynomial.isAdditive_iff_isHomogeneous_one`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Additive.html#MvPolynomial.isAdditive_iff_isHomogeneous_one)).
- **Right division with remainder** — in an Ore extension `R[X; σ, δ]`, if `g` has a unit leading coefficient, then every `f` is uniquely `q·g + r` with `r` zero or of lower degree than `g` ([`existsUnique_eq_mul_left_add_of_isUnit_leadingCoeff`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_left_add_of_isUnit_leadingCoeff)).
- **Left division with remainder** — if in addition `σ` is bijective, then every `f` is uniquely `g·q + r` ([`existsUnique_eq_mul_right_add_of_isUnit_leadingCoeff`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_right_add_of_isUnit_leadingCoeff)). A converse shows that surjectivity of the twist is needed, which is why left division fails in `k{F}` over an imperfect field ([`surjective_of_forall_exists_eq_X_mul_add`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.surjective_of_forall_exists_eq_X_mul_add)).

### Notable definitions and infrastructure

- **Ore extensions, identified with skew polynomials.** Through [`skewPolynomialEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/SkewPolynomial.html#TauCeti.OreExtension.skewPolynomialEquiv), results about `R[X; σ, δ]` apply to `R{F}` and `R{τ}`. The degree theory includes [`isDomain`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Degree.html#TauCeti.OreExtension.isDomain), the domain-and-degree part of §1.5.
- **Additive and p-polynomials in many variables**, [`MvPolynomial.IsAdditive`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Additive.html#MvPolynomial.IsAdditive) and [`MvPolynomial.IsPPolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Additive.html#MvPolynomial.IsPPolynomial). They describe the primitive coordinates of a vector group, which is what §1.3's matrix description needs.
- **The additive polynomial of a finite subgroup**, [`AddSubgroup.additivePolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/AdditivePolynomial.html#AddSubgroup.additivePolynomial), the product `∏_(v ∈ V)(x − v)`, which is additive and separable. §2.3's kernel correspondence in `L{τ}` is built on it.

### Roadmap coverage

- **Layer 1 is partial.**
  - Done: §1.1, including both exercises, and the degree and domain facts of §1.5.
  - In the tree: the rank-one check of §1.4, that the primitive elements of `R[x]` over a ring killed by `p` are the p-polynomials ([`SymmetricAlgebra.isPrimitiveElem_iff_mem_span_ι_one_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricAlgebra/Primitive/RankOne.html#SymmetricAlgebra.isPrimitiveElem_iff_mem_span_ι_one_pow)).
  - Not found:
    - the evaluation isomorphism from `R{F}` onto the additive polynomials, and its `𝔽_q`-linear analogue for `R{τ}` (§1.2);
    - `Hom(𝔾_aⁿ, 𝔾_aᵐ)` as matrices (§1.3);
    - the `R{F}`-module of primitive elements and its base change (§1.4);
    - finiteness, separability and the units of `k{F}` (§1.5);
    - Russell's ring `R[[F]]` (§1.6).
- **Layer 2 is partial.** §2.1 is done for general Ore extensions. Principal left ideals and modules over `k{F}` and `L{τ}` (§2.2) and the kernel correspondence in `L{τ}` (§2.3) are not found.
- **Layers 3–9 are untouched.** A search of the tree finds no `vectorGroupHom`, no wound or split-part predicates, and no forms of `𝔾_a`.

## The frontier

- **The evaluation of `R{F}` (§1.2).** What remains is the ring isomorphism `Σ aᵢFⁱ ↦ Σ aᵢx^(pⁱ)` from `R{F}` onto the one-variable p-polynomials under composition, together with the `𝔽_q`-linear version for `R{τ}`. The one-variable additive criterion it rests on is in place.
- **Homomorphisms of vector groups as matrices (§1.3).** This needs `vectorGroupHom_bijective` and `vectorGroupHom_mul`. Their algebraic input is now available, namely the many-variable identity and the rank-one primitive-element theorem. They wait on §1.2's composition law.
- **Principal left ideals of `k{F}` (§2.2).** These should follow directly from right division. The cyclic decomposition over a perfect field still needs a Smith normal form for rings with division on both sides.
- **Kernels and right divisors in `L{τ}` (§2.3).** Right division and `AddSubgroup.additivePolynomial` give the criterion "`f` right-divides `g` exactly when `ker f ⊆ ker g`". The bijection with Galois-stable subspaces also needs Galois descent of the coefficients of `e_V`.
- **Properties (S) and (W) (Layers 4–5).** `IsSplit` and `IsWound` are not yet in the library. Every theorem of Tits, Russell, Conrad and Oesterlé waits on them.
