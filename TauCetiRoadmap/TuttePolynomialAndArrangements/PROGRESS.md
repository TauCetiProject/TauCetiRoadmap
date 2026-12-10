# Progress log: TuttePolynomialAndArrangements

An append-only record of what landed on the TuttePolynomialAndArrangements roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"741516bf80fa00f2bda43d7abaf6796815f69380","prs":[48272],"roadmap":"TuttePolynomialAndArrangements","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## TuttePolynomialAndArrangements: 2026-12-05 to 2026-12-05 (`741516b` to `1b93b9e`)

The roadmap's first piece has landed: the [Tutte polynomial](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial) of a finite matroid, defined as the rank generating function, together with its [deletion–contraction recursion](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_delete_add_contract). For an element that is neither a loop nor a coloop, the polynomial is the sum of those of the deletion and the contraction. A [loop](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_X_one_mul_of_isLoop) contributes a factor `y` and a [coloop](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial_eq_X_zero_mul_of_isColoop) a factor `x`. The base values are there too: `1` for the empty matroid, `y` for a single loop and `x` for a single coloop (TauCeti#48272).

The proof needed rank formulas for minors that the roadmap had listed as a preliminary step. Contracting an independent set lowers ranks by exactly its size ([`Matroid.Indep.eRk_contract_add_encard`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/Minor/Rank.html#Matroid.Indep.eRk_contract_add_encard)), contracting a nonloop lowers them by one, and deleting a non-coloop leaves the rank of the matroid unchanged. These come with natural-number versions of the rank bounds. Duality, universality and the counts of bases and independent sets have not been proved yet, and neither have the uniform-matroid checks the roadmap lists.
