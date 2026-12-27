<!--tauceti-status:v1 {"roadmap":"IncidenceAlgebrasAndBinomialPosets","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Stanley's Z(B_d, x) = x^d and the simplicial form Z(P, x) = Σ W_i (x − 1)^i (EC1 Prop. 3.16.2)","state":"partial"},{"id":"Layer 3","remaining":"χ of subspace lattices and of Π_n (§3.4); the §3.3 partition statements on Finpartition s","state":"partial"},{"id":"Layer 4","remaining":"binomial examples beyond ℕ and the classical definition (§§4.1–4.2); reduced incidence algebra, chain enumeration, rank-selected μ (§§4.3–4.5)","state":"partial"}],"readme_sha":"e92d4faf088cfdfbe765c3a8461da7e3d779f7c2d2415e609d7cc0dd662216df","roadmap":"IncidenceAlgebrasAndBinomialPosets","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: IncidenceAlgebrasAndBinomialPosets

This file documents the status of the IncidenceAlgebrasAndBinomialPosets roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the incidence algebra itself, is done. Layers 2 and 3 are done apart from a few named items: order complexes and Stanley's zeta polynomial, then the Möbius algebra, the crosscut theorem, partition lattices and characteristic polynomials. Layer 4 has its definition of binomial posets and the basic counting, but only one example, and the reduced incidence algebra has not begun.

### Named results

- **The crosscut theorem** — in a finite lattice, if `X` omits `⊤` and every other element lies below some member of `X`, then `μ(⊥, ⊤)` is the signed count of the subsets of `X` whose meet is `⊥` ([`IncidenceAlgebra.mu_top_eq_sum_crosscut`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Crosscut.html#IncidenceAlgebra.mu_top_eq_sum_crosscut)). The form on intervals by coatoms, which FiniteGroupInvariants waits on, is [`IncidenceAlgebra.mu_eq_sum_coatoms_Icc`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Crosscut.html#IncidenceAlgebra.mu_eq_sum_coatoms_Icc).
- **Philip Hall's theorem, simplicial form** — for `s < t`, `μ(s, t)` is the reduced Euler characteristic of the order complex of the open interval `(s, t)` ([`IncidenceAlgebra.mu_eq_reducedEulerChar_Ioo`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/OrderComplex.html#IncidenceAlgebra.mu_eq_reducedEulerChar_Ioo)).
- **Stanley's zeta polynomial at the integers** — for a bounded finite poset, `Z(P, n) = ζⁿ(⊥, ⊤)` for every integer `n`, so `Z(P, −1) = μ(⊥, ⊤)` ([`TauCeti.eval_intCast_stanleyZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/StanleyZeta.html#TauCeti.eval_intCast_stanleyZeta)). For an arbitrary finite poset, the values at `n ≥ 2` count multichains ([`TauCeti.eval_natCast_stanleyZeta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/StanleyZeta.html#TauCeti.eval_natCast_stanleyZeta)).
- **Möbius values of set partitions and the falling factorial** — on an `n`-element type, `Σ_π μ(⊥, π) x^#π = x (x − 1) ⋯ (x − n + 1)`, Stanley's (3.38) ([`TauCeti.sum_mu_setoid_mul_X_pow_card_quotient`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/FallingFactorial.html#TauCeti.sum_mu_setoid_mul_X_pow_card_quotient)).
- **The unit criterion** — over a ring, an incidence function is invertible exactly when its diagonal values are units ([`IncidenceAlgebra.isUnit_iff_forall_isUnit_apply_self`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Units.html#IncidenceAlgebra.isUnit_iff_forall_isUnit_apply_self)). This is what ExponentialStructuresAndPartitionLattice needs.

### Notable definitions and infrastructure

- **The Möbius algebra** of a finite meet-semilattice with a top element is isomorphic to the algebra of functions on it ([`TauCeti.MoebiusAlgebra.equivPi`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/MoebiusAlgebra.html#TauCeti.MoebiusAlgebra.equivPi)). The elements `δ_t` become a complete set of orthogonal idempotents. This structure theorem is the one that computes `μ` multiplicatively.
- **Restriction to convex subsets** as a ring homomorphism ([`IncidenceAlgebra.restrictRingHom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Restriction.html#IncidenceAlgebra.restrictRingHom)), together with transport along order isomorphisms and the locality of inverses. These let any computation on an interval be done in the interval as a poset in its own right, and Layer 4's reduced functions will depend on them.
- **Binomial posets** ([`TauCeti.IsBinomialPoset`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/BinomialPoset.html#TauCeti.IsBinomialPoset)), with Stanley's count (3.89) of the rank-`k` elements of an `n`-interval ([`TauCeti.IsBinomialPoset.card_grade_mul`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/BinomialPoset.html#TauCeti.IsBinomialPoset.card_grade_mul)). This count is the identity that the convolution formula (3.90) of §4.3 needs.

### Roadmap coverage

Layer 1 is done. Restriction, transport and locality (§1.1), units (§1.2) and chain counts (§1.3) are all proved. So are the Möbius functions of chains and boolean intervals and the count of spanning sets of `F_q^n` (§1.4).

Layer 2 is done except for two items of §2.2. The first is the identity `Z(B_d, x) = x^d` for Stanley's polynomial: the pair version [`Finset.zetaPoly_eq_X_pow_card_sdiff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/IncidenceAlgebra/Finset.html#Finset.zetaPoly_eq_X_pow_card_sdiff) exists, but the statement for Stanley's polynomial was not found. The second is the simplicial formula `Z(P, x) = Σ W_i (x − 1)^i`.

Layer 3 is done for §3.1, §3.2 and the `Setoid` form of §3.3. Two things remain. One is the transfer of the §3.3 statements to `Finpartition s`. The other is the characteristic polynomials of subspace lattices and of `Π_n` in §3.4; that section's API and boolean value are proved.

Layer 4 is partial. §4.1 is proved, except that the equivalence with Stanley's classical definition was not found. In §4.2 only `ℕ` is shown to be binomial ([`TauCeti.isBinomialPoset_nat`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/BinomialPoset.html#TauCeti.isBinomialPoset_nat)). Searches found nothing for §§4.3–4.5.

## The frontier

- **Characteristic polynomials of subspace and partition lattices (§3.4)** — still needed: `χ = ∏_(i < n) (X − q^i)` for `Submodule F (Fin n → F)` and `X · χ(Π_n) = descPochhammer ℤ n`. The inputs are in place: the subspace Möbius values, the `q`-binomial theorem over subspaces ([`TauCeti.sum_submodule_pow_choose_mul_pow`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/QPochhammer.html#TauCeti.sum_submodule_pow_choose_mul_pow)) and the falling-factorial identity above.
- **The rest of §2.2** — still needed: Stanley's `Z(B_d, x) = x^d` and the simplicial form (EC1 Prop. 3.16.2). The multichain count it compares against exists as [`TauCeti.IsSimplicialPoset.natCard_monotone_fin_eq_sum`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SimplicialPoset.html#TauCeti.IsSimplicialPoset.natCard_monotone_fin_eq_sum).
- **Binomial examples (§4.2)** — still needed: finite subsets of an infinite set with `B(n) = n!`, finite-dimensional subspaces over `F_q` with `B(n) = [n]_q!`, and the Segre and Veronese constructions. The classical-definition equivalence of §4.1 is also still open.
- **The reduced incidence algebra (§4.3)** — not begun. This covers the convolution formula (3.90), the subalgebra of length-dependent functions, and its isomorphism with `K⟦x⟧`. Chain enumeration (§4.4) and rank-selected Möbius functions (§4.5) come after it.
- **Partition statements on `Finpartition` (§3.3)** — still needed: carrying the `Setoid` results across the order isomorphism with `Finpartition s`.
