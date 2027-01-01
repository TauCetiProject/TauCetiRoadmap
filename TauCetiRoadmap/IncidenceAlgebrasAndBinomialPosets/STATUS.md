<!--tauceti-status:v1 {"roadmap":"IncidenceAlgebrasAndBinomialPosets","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"χ of subspace lattices and of Π_n (§3.4); the §3.3 partition statements on Finpartition s","state":"partial"},{"id":"Layer 4","remaining":"subspace poset 𝔹(q) and Segre products (§4.2); rank-selected Möbius functions μ_S, (3.94)–(3.95), Cor. 3.19.3 and the descent-set formula (§4.5)","state":"partial"}],"readme_sha":"f7ff0a8234c77c82acbc575f0136b73f8780b95557ab8eef3151e3b2aae86200","roadmap":"IncidenceAlgebrasAndBinomialPosets","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: IncidenceAlgebrasAndBinomialPosets

This file documents the status of the IncidenceAlgebrasAndBinomialPosets roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the incidence algebra, order complexes and Stanley's zeta polynomial. Layer 3 lacks only the characteristic polynomials of the subspace and partition lattices and the move of its partition statements to `Finpartition`. In Layer 4, the reduced incidence algebra, chain enumeration and Stanley's Proposition 3.19.4 are proved. Still missing there are the subspace and Segre examples and the rank-selected Möbius functions.

### Named results

- **The crosscut theorem** — in a finite lattice, if `X` omits `⊤` and every other element lies below some member of `X`, then `μ(⊥, ⊤)` is the signed count of the subsets of `X` whose meet is `⊥` ([`IncidenceAlgebra.mu_top_eq_sum_crosscut`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Crosscut.html#IncidenceAlgebra.mu_top_eq_sum_crosscut)). It also comes in the coatom form on intervals that FiniteGroupInvariants uses.
- **Philip Hall's theorem, simplicial form** — for `s < t`, `μ(s, t)` is the reduced Euler characteristic of the order complex of `(s, t)` ([`IncidenceAlgebra.mu_eq_reducedEulerChar_Ioo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/OrderComplex.html#IncidenceAlgebra.mu_eq_reducedEulerChar_Ioo)).
- **Stanley's zeta polynomial at the integers** — for a bounded finite poset, `Z(P, n) = ζⁿ(⊥, ⊤)` for every integer `n`, so `Z(P, −1) = μ(⊥, ⊤)` ([`TauCeti.eval_intCast_stanleyZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/StanleyZeta.html#TauCeti.eval_intCast_stanleyZeta)). For simplicial posets it takes the form `Σ W_i (x − 1)^i` ([`TauCeti.IsSimplicialPoset.stanleyZeta_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SimplicialPoset/ZetaPolynomial.html#TauCeti.IsSimplicialPoset.stanleyZeta_eq_sum)).
- **Chain enumeration in binomial posets** — with `F = Σ xⁿ / B(n)`, the chains of length `k` in `n`-intervals have generating function `(F − 1)^k` ([`TauCeti.IsBinomialPoset.numChains_div_eq_coeff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/BinomialPoset/ChainEnumeration.html#TauCeti.IsBinomialPoset.numChains_div_eq_coeff)). Similarly, all chains give `(2 − F)⁻¹`, interval sizes give `F²`, and zeta-polynomial values give `F^r`.
- **The periodic descent classes** (Stanley, Proposition 3.19.4) — the permutations whose descents are exactly the multiples of `k`, counted by inversions, have the predicted `q`-exponential generating function ([`TauCeti.mk_aeval_periodicDescentPoly_div_qFactorial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Descent/Periodic/Inversions.html#TauCeti.mk_aeval_periodicDescentPoly_div_qFactorial)). It holds with its `ℤ[q]` Gaussian-binomial form and at `q = 1`, and is proved through shuffles rather than rank selection.

### Notable definitions and infrastructure

- **The reduced incidence algebra** of a binomial poset is isomorphic, over a `ℚ`-algebra, to power series by `f ↦ Σ f(n) xⁿ / B(n)` ([`TauCeti.IsBinomialPoset.reducedEquivPowerSeries`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Reduced.html#TauCeti.IsBinomialPoset.reducedEquivPowerSeries)). It turns chain counting in binomial posets into algebra in `K⟦x⟧`, and §4.5 will use it.
- **The Möbius algebra** of a finite meet-semilattice with a top element is isomorphic to the algebra of functions on it ([`TauCeti.MoebiusAlgebra.equivPi`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MoebiusAlgebra.html#TauCeti.MoebiusAlgebra.equivPi)); the crosscut theorem is proved through it.
- **The unit criterion**: over a ring, an incidence function is invertible exactly when its diagonal values are units ([`IncidenceAlgebra.isUnit_iff_forall_isUnit_apply_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Units.html#IncidenceAlgebra.isUnit_iff_forall_isUnit_apply_self)). ExponentialStructuresAndPartitionLattice relies on it.

### Roadmap coverage

Layers 1 and 2 are done. In Layer 2, `Z(B_d, x) = x^d` and the simplicial formula of EC1 Prop. 3.16.2 have closed the last gaps.

Layer 3 is done for §§3.1–3.2. It is also done for the `Setoid` form of §3.3, including (3.38) and the Whitney numbers. Two things remain. One is carrying those §3.3 statements to `Finpartition s`. The other is the §3.4 values `χ` of `Submodule F (Fin n → F)` and of `Π_n`; the API of §3.4 and its boolean value are proved.

Layer 4 is partial:
- §4.1 is done, including the classical definition and the count of flags of an interval through a given grade.
- §4.2 has `ℕ`, finite subsets of an infinite type and Veronese subposets. Searches found nothing for the subspace poset `𝔹(q)` or for Segre products.
- §§4.3–4.4 are done.
- §4.5 has Prop. 3.19.4 and its `q = 1` form. Searches found nothing for the rank-selected Möbius functions `μ_S`, Lemmas 3.19.1–3.19.2, Cor. 3.19.3 or the descent-set formula for `𝔹` and `𝔹(q)`.

## The frontier

- **Characteristic polynomials of subspace and partition lattices (§3.4)** — still needed: `χ = ∏_(i < n) (X − q^i)` for `Submodule F (Fin n → F)`, and `X · χ(Π_n) = descPochhammer ℤ n`. The subspace Möbius values ([`Submodule.mu_bot`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Submodule.html#Submodule.mu_bot)) and the falling-factorial identity ([`TauCeti.sum_mu_setoid_mul_X_pow_card_quotient`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FallingFactorial.html#TauCeti.sum_mu_setoid_mul_X_pow_card_quotient)) are both in place.
- **Rank-selected Möbius functions (§4.5)** — still needed: that `μ_S` depends only on length, (3.94), (3.95) for the Veronese poset with Cor. 3.19.3, and the descent-set formula `(−1)^(#T+1) μ_S = Σ q^(inv w)` in `𝔹` and `𝔹(q)`. The Veronese subposet and the reduced-algebra isomorphism are ready; the README names LabelledPosetsAndRankSelection §§3.1–3.3 as the supplier for the last item.
- **The remaining binomial examples (§4.2)** — still needed: the finite-dimensional subspaces of `ℕ →₀ F` with `B(n) = [n]_q!`, and the Segre product with `B = B₁ B₂`. The rank-selected formula for `𝔹(q)` in §4.5 waits on the first of these.
- **Partition statements on `Finpartition` (§3.3)** — still needed: carrying the `Setoid` results for `μ`, (3.38) and the Whitney numbers across the order isomorphism with `Finpartition s`.
