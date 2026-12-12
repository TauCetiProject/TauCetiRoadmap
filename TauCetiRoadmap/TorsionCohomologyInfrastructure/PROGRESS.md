# Progress log: TorsionCohomologyInfrastructure

An append-only record of what landed on the TorsionCohomologyInfrastructure roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"de136a98189fcad1882b7181a8bae5880ad0af00","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#6172"],"roadmap":"TorsionCohomologyInfrastructure","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
## TorsionCohomologyInfrastructure: 2026-11-26 to 2026-12-04 (`de136a9` to `cf3aa02`)

The first piece of this roadmap's algebra layer has landed: the twisted-product separation theorem, [`Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq). Over any commutative ring, two polynomials `P` and `Q` of degree at most `n` with constant term `1` are recovered from their ordinary product together with their twisted product `P(u⁻¹X)·Q(uX)`, provided (in the roadmap's formulation) each `1 − u^{2j}` with `1 ≤ j ≤ n` is a unit. It is the abstract form of the character-twist computation in Scholze's Lemma 5.3.4, the step that separates a Levi factor from its dual, and it needs no domain or characteristic hypothesis (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/6172).

Alongside it comes the twisted product itself, [`Polynomial.weightedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.weightedProduct), defined by plain substitution through polynomial composition, with the basic theory the roadmap asks for: it is the ordinary product at `u = 1`, has constant coefficient `P(0)·Q(0)`, commutes with ring maps, turns into the same product with `u` inverted when the factors are swapped, and has an explicit coefficient formula. That completes §§3a.1–3a.2. The rest of Layer 3a, from finite-weight factorisation of series through the weighted determinant factors, is still open, as are all the geometric and arithmetic layers.
