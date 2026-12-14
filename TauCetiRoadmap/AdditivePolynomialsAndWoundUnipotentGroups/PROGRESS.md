# Progress log: AdditivePolynomialsAndWoundUnipotentGroups

An append-only record of what landed on the AdditivePolynomialsAndWoundUnipotentGroups roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"de92977c1f9ae963728b8944c26e79a2b9923c42","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#16172"],"roadmap":"AdditivePolynomialsAndWoundUnipotentGroups","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
## AdditivePolynomialsAndWoundUnipotentGroups: 2026-12-13 to 2026-12-13 (`de92977` to `5979d7e`)

The first work on this roadmap is division with remainder in skew polynomial rings, the opening milestone of its second layer. The results are proved for Tau Ceti's Ore extensions `R[X; σ, δ]`, which include Mathlib's skew polynomials and so the rings `k{F}` and `L{τ}`. [Right division](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_left_add_of_isUnit_leadingCoeff) says that if `g` has a unit leading coefficient, every `f` is uniquely `q·g + r` with `r` zero or of lower degree. [Left division](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.existsUnique_eq_mul_right_add_of_isUnit_leadingCoeff), `f = g·q + r`, also needs `σ` to be bijective (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/16172).

The hypotheses are split up exactly: for left division, existence needs only a surjective twist and uniqueness only an injective one. A [converse](https://taucetiproject.org/docs/TauCeti/Algebra/OreExtension/Division.html#TauCeti.OreExtension.surjective_of_forall_exists_eq_X_mul_add) shows the surjectivity is needed: if every polynomial can be divided on the left by `X` with a constant remainder, then `σ` is surjective. This is the roadmap's own check that left division fails in `𝔽_p(t){F}`. The rest of the layer has not started, namely principal left ideals in `k{F}` and the kernel correspondence in `L{τ}`.
