# Progress log: PolynomialMethodInCombinatorics

An append-only record of what landed on the PolynomialMethodInCombinatorics roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"220f434d595a53972706ff4293e53bb39fa39075","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#12394"],"roadmap":"PolynomialMethodInCombinatorics","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
## PolynomialMethodInCombinatorics: 2026-12-06 to 2026-12-06 (`220f434` to `c84fe6f`)

**Dvir's theorem on Kakeya sets over finite fields** is proved, in the sharpened form due to Alon and Tao: a set of points of `Fⁿ`, for a field `F` with `q` elements, that contains a full line in every direction has at least `(q + n − 1 choose n)` points ([`Finset.choose_le_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.choose_le_card_of_isKakeya)), and so at least `qⁿ / n!` ([`Finset.pow_le_factorial_mul_card_of_isKakeya`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Kakeya.html#Finset.pow_le_factorial_mul_card_of_isKakeya)). It arrived in one pull request, https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12394, which also supplied the polynomial toolkit beneath it.

That toolkit is the whole of the roadmap's Layer 3. Fewer than `(b + n choose n)` points always lie on a nonzero polynomial of total degree at most `b` ([`Finset.exists_ne_zero_totalDegree_le_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#Finset.exists_ne_zero_totalDegree_le_eval_eq_zero)), and fewer than `(b + n − 1 choose n − 1)` on a nonzero homogeneous one of degree `b` ([`TauCeti.exists_isHomogeneous_ne_zero_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/VanishingOnFinset.html#TauCeti.exists_isHomogeneous_ne_zero_eval_eq_zero)). A polynomial vanishing at more points of a line than its degree vanishes on the whole line ([`MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/LineRestriction.html#MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line)). Both counting results rest on a general linear-algebra lemma: a space of polynomials of dimension larger than a finite set contains a nonzero member vanishing on it.

Dvir's second bound, for sets meeting many lines in many points, has not landed, so the Kakeya layer is not finished. Nothing has appeared yet for restricted sums, grid covers and regular subgraphs, or joints. The joints theorem now has everything it needs from Layer 3.
