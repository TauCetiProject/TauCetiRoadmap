<!--tauceti-status:v1 {"roadmap":"AdditivePolynomialsAndWoundUnipotentGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 in many variables, the R{F} and R{τ} evaluation isomorphisms, Hom(𝔾_aⁿ, 𝔾_aᵐ) as matrices, primitive elements, units of k{F}, and R[[F]]","state":"partial"},{"id":"Layer 2","remaining":"§2.2 ideals and modules over k{F} and L{τ}; §2.3 the kernel correspondence and right-divisor criterion in L{τ}","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c9b8d95e45c8dcc1b33e5e8e0ac37c77e0e33ef36ecece042dd89ae734568ab5","roadmap":"AdditivePolynomialsAndWoundUnipotentGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: AdditivePolynomialsAndWoundUnipotentGroups

This file documents the status of the AdditivePolynomialsAndWoundUnipotentGroups roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the algebra at the bottom of the roadmap has begun. Division with remainder in skew polynomial rings (§2.1) is proved. In Layer 1, the additive identity holds in one variable, and the degree theory of the twisted rings is already in place. The group-theoretic layers have not begun: vector groups, split and wound unipotent groups, Russell's forms of `𝔾_a`, Tits' structure theory, torus actions, Conrad's solvable groups and Oesterlé's criterion (Layers 3–9).

### Named results

- **Right division with remainder** — in an Ore extension `R[X; σ, δ]`, dividing by a polynomial `g` with a unit leading coefficient writes every `f` uniquely as `q·g + r`, where `r` is zero or has lower degree than `g` ([`existsUnique_eq_mul_left_add_of_isUnit_leadingCoeff`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_left_add_of_isUnit_leadingCoeff)).
- **Left division with remainder** — if in addition `σ` is bijective, every `f` is uniquely `g·q + r` ([`existsUnique_eq_mul_right_add_of_isUnit_leadingCoeff`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_right_add_of_isUnit_leadingCoeff)). Existence needs only a surjective `σ` and uniqueness only an injective one.
- **Left division needs a surjective twist** — if every element can be divided on the left by `X` with a constant remainder, then `σ` is surjective. This is why left division fails in `k{F}` over an imperfect field ([`surjective_of_forall_exists_eq_X_mul_add`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.surjective_of_forall_exists_eq_X_mul_add)).
- **The additive identity in one variable** — over a ring killed by a prime `p`, a polynomial satisfies `f(X + Y) = f(X) + f(Y)` exactly when it is a `p`-polynomial ([`Polynomial.aeval_C_X_add_Y_eq_iff_mem_span`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/AdditivePolynomial.html#Polynomial.aeval_C_X_add_Y_eq_iff_mem_span)).

### Notable definitions and infrastructure

- **Ore extensions and their identification with skew polynomials.** Through [`skewPolynomialEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/SkewPolynomial.html#TauCeti.OreExtension.skewPolynomialEquiv), statements proved for `R[X; σ, δ]` apply to Mathlib's `SkewPolynomial`, and so to `R{F}` and `R{τ}`. The degree theory includes [`isDomain`](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Degree.html#TauCeti.OreExtension.isDomain), which says an Ore extension of a domain by an injective endomorphism is a domain. That covers the domain-and-degree part of §1.5.
- **The additive polynomial of a finite subgroup**, [`AddSubgroup.additivePolynomial`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/AdditivePolynomial.html#AddSubgroup.additivePolynomial), the product `∏_(v ∈ V)(x − v)`, with its additivity and separability. This is the polynomial `a_V` that §2.3's kernel correspondence in `L{τ}` is built on.

### Roadmap coverage

- **Layer 1 is partial.** The one-variable case of the additive identity (§1.1) is there, together with the degree and domain facts of §1.5. Still missing:
  - §1.1 for a family of variables;
  - the evaluation map from `R{F}` onto the additive polynomials and its `𝔽_q`-linear analogue for `R{τ}` (§1.2);
  - homomorphisms between vector groups as matrices over `R{F}` (§1.3);
  - the `R{F}`-module of primitive elements (§1.4);
  - the units of `k{F}` (§1.5);
  - Russell's ring `R[[F]]` (§1.6).
- **Layer 2 is partial.** §2.1 is done, in the more general setting of Ore extensions. Ideals and modules over `k{F}` and `L{τ}` (§2.2) and the kernel correspondence in `L{τ}` (§2.3) are not found.
- **Layers 3–9 are untouched.** A search of the tree finds no subgroup schemes of vector groups, no properties (S) or (W), no forms of `𝔾_a` and no split part. The suppliers they rest on are present, including `𝔾_a` with its Frobenius and its unipotence.

## The frontier

- **Principal left ideals of `k{F}` (§2.2).** This should now follow directly from right division: every left ideal is `k{F}·g`, and submodules of finitely generated free modules are free. The decomposition into cyclic modules over a perfect field still needs a Smith normal form for rings with division on both sides.
- **Kernels and right divisors in `L{τ}` (§2.3).** Right division together with `AddSubgroup.additivePolynomial` gives the route to the criterion "`f` right-divides `g` exactly when `ker f ⊆ ker g`". The bijection with Galois-stable `𝔽_q`-subspaces also needs Galois descent of the coefficients of `e_V`.
- **The additive identity in many variables and the evaluation of `R{F}` (§§1.1–1.2).** The many-variable statement is `isAdditivePolynomial_iff_isPPolynomial`. It and the ring isomorphism from `R{F}` onto the additive polynomials under composition extend the existing one-variable criterion.
- **Homomorphisms of vector groups as matrices over `R{F}` (§1.3).** These are `vectorGroupHom_bijective` and `vectorGroupHom_mul`. They are the bridge from the algebra to the group schemes and depend on §§1.1–1.2.
- **The definitions of (S) and (W) (Layers 4–5).** `IsSplit` and `IsWound` are stated in the roadmap's target file but are not yet in the library. Every theorem of Tits, Russell, Conrad and Oesterlé waits on them.
