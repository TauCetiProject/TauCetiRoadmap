# Progress log: EllipticSurfacesAndUniruledness

An append-only record of what landed on the EllipticSurfacesAndUniruledness roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"58dc027daf0b236841e5a95a0bd92a2655599d11","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#18519"],"roadmap":"EllipticSurfacesAndUniruledness","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
## EllipticSurfacesAndUniruledness: 2026-12-22 to 2026-12-22 (`58dc027` to `1bdd5e1`)

The first work on this roadmap is the polynomial form of the functional j-invariant bound over the projective line: a Weierstrass equation over K[t] of weight at most d that defines an elliptic curve over K(t) has a j-invariant of map degree at most 12d ([`mapDegree_j_le`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PolynomialWeight.html#WeierstrassCurve.HasWeightAtMost.mapDegree_j_le), https://git.taucetiproject.org/taucetiproject/tauceti/pulls/18519). The map degree of a rational function, the larger of the degrees of its numerator and denominator in lowest terms, is new as [`RatFunc.mapDegree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Degree.html#RatFunc.mapDegree), and it is shown to equal the degree of the extension k(t)/k(f) ([`RatFunc.finrank_eq_mapDegree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/Degree.html#RatFunc.finrank_eq_mapDegree)). That is what makes it the degree of the j-map P¹ → P¹.

Behind the bound sits a small theory of Weierstrass data on P¹ with 𝕃 = O(d). The weight condition deg aᵢ ≤ i·d is [`HasWeightAtMost`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PolynomialWeight.html#WeierstrassCurve.HasWeightAtMost), and the chart at s = 1/t is [`WeierstrassCurve.reflect`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PolynomialWeight.html#WeierstrassCurve.reflect). Each of b₂ through Δ is shown to be reflected at its own weight, and the discriminant has degree at most 12d ([`natDegree_Δ_le`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/PolynomialWeight.html#WeierstrassCurve.HasWeightAtMost.natDegree_Δ_le)). The two charts are shown to glue by a change of variables with u = T^(−d) over the Laurent polynomials.

None of this involves a surface yet. It covers only the split, polynomial case over P¹: there are no Weierstrass data on curves of higher genus, the j-degree bound is an inequality only (its equality case, all singular fibres of type Iₙ, is not proved), and nothing has landed for the plurigenera, birational invariance or uniruledness.
