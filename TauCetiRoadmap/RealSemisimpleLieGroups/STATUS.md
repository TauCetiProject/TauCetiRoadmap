<!--tauceti-status:v1 {"roadmap":"RealSemisimpleLieGroups","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: inner conjugacy of Cartan involutions (exists_conj_cartanInvolution) and Int(g0) with its K_theta","state":"partial"},{"id":"Layer 1","remaining":"finrank_eq_realRank across all theta (needs §0.2); rank of Sigma; m_lambda via complex roots; IwasawaData link; su(p,q) and sl3 tables","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"59d6f5796f824596d7f7491264c6b8223bc74c9413cda487beec251c6ab3ecd1","roadmap":"RealSemisimpleLieGroups","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: RealSemisimpleLieGroups

This file documents the status of the RealSemisimpleLieGroups roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lie-algebra theory of Layers 0 and 1 is nearly complete. The one structural gap is the conjugacy of Cartan involutions (§0.2), which is what would make the dimension of 𝔞 independent of θ. Layers 2–5, the group-level and geometric theory, have not begun.

### Named results

- **Conjugacy of maximal abelian subspaces** — for a fixed Cartan involution θ, any two maximal abelian subspaces of 𝔭 are [conjugate by an automorphism commuting with θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.exists_lieEquiv_map_eq), and so [have the same dimension](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.finrank_eq). The proof is a maximization argument on a compact group of automorphisms, not the README's route through `Ad(K)𝔞 = 𝔭`.
- **The restricted root system** — the restricted roots form a [crystallographic, possibly nonreduced root system](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.exists_restrictedRootPairing) on (𝔞*, 𝔞), and each reflection is [induced by an automorphism of 𝔤₀](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Reflection.html#LieEquiv.IsCartanInvolution.exists_lieEquiv_forall_mem_restrictedRootSpace).
- **Simple transitivity of the Weyl group on positive systems** — for regular H₀, H₁ ∈ 𝔞, [exactly one w ∈ W(Σ)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.existsUnique_weylGroup_forall_restrictedRoots_pos_iff) carries the positive system of H₀ onto that of H₁.
- **The Iwasawa decomposition of the Lie algebra** — 𝔤₀ = 𝔨 ⊕ 𝔞 ⊕ 𝔫 for a regular H₀ ([`isCompl_fixedSubalgebra_sup_positiveRestrictedRootSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Iwasawa.html#LieEquiv.IsMaximalAbelianInP.isCompl_fixedSubalgebra_sup_positiveRestrictedRootSpace)), with 𝔫 nilpotent.
- **The split criterion against the complexification** — dim 𝔞 equals the rank of 𝔤₀ ⊗ ℂ [exactly when 𝔪 = 0](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieEquiv.IsMaximalAbelianInP.finrank_eq_rank_iff). In general the real rank is [at most that rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieAlgebra.realRank_le_rank).

### Notable definitions and infrastructure

- [`LieAlgebra.realRank`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank) is a choice-free supremum of dim 𝔞. It is [additive over products](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank_prod), vanishes exactly on compact algebras, and is [attained by split forms](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieEquiv.IsMaximalAbelianInP.finrank_eq_realRank_of_eq_bot), for instance [r for 𝔰𝔩_{r+1}(ℝ)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/SpecialLinear/RestrictedRoot/RealRank.html#TauCeti.realRank_sl).
- [`RootPairing.indivisible`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Indivisible.html#RootPairing.indivisible), the reduced subsystem with the same Weyl group, lets base and chamber results for reduced systems apply to the nonreduced Σ.
- The [maximally split Cartan subalgebra 𝔞 ⊕ 𝔱](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/MaximallySplit.html#LieEquiv.IsMaximalAbelianInM.isCartanSubalgebra_cartanSubalgebra), together with [base change of Cartan subalgebras](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BaseChange/Cartan.html#LieSubalgebra.isCartanSubalgebra_baseChange), connects the real structure to the complexified root data.

### Roadmap coverage

Layer 0 is done except for §0.2. §0.1, §0.3 and §0.4 are proved, including [restriction to ideals](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Ideal.html#LieEquiv.IsCartanInvolution.isCartanInvolution_restrictIdeal) and products. Of §0.2 only "θ is determined by 𝔨" exists; inner conjugacy and `Int(𝔤₀)` are absent. Layer 1 is partial. §1.1 and §1.2 are done apart from the identification with LieGroups' `IwasawaData` and the higher-rank tables (𝔰𝔲(p, q) in rank ≥ 2, 𝔰𝔩₃). In §1.3, dim 𝔞 is independent of 𝔞 for fixed θ, but neither `finrank_eq_realRank` for every θ nor equality with the rank of Σ is proved. Conjugacy is by θ-commuting automorphisms, not by K_θ ⊆ `Int(𝔤₀)`. For reductive algebras the decomposition 𝔞 = (𝔭 ∩ 𝔷) ⊕ 𝔞′ is proved, with only [an upper bound](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Reductive/MaximalAbelian.html#LieEquiv.IsMaximalAbelianInP.finrank_le_realRank_add) against the real rank. §1.4 is done except for m_λ as the number of complex roots restricting to λ. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Conjugacy of Cartan involutions (§0.2)** — `exists_conj_cartanInvolution` and `Int(𝔤₀)`. This is now the main blocker in Layer 1. The Lie-algebra part through ω = θ′θ and log ω² can be built first, while `Int(𝔤₀)` needs LieGroups Layers 2, 4 and 9.
- **`finrank_eq_realRank` (§1.3)** — follows from §0.2 together with the fixed-θ conjugacy now proved. After it come equality with the rank of Σ and the exact reductive dimension formula.
- **Multiplicities from the complexification (§1.4)** — show that m_λ counts the roots of the maximally split Cartan subalgebra that restrict to λ. The base-change and dimension results are in place.
- **Higher-rank tables (§§1.2–1.4)** — 𝔰𝔲(p, q) of type BC_p or C_p, 𝔰𝔩₃(ℝ) and 𝔰𝔩₃(ℂ), and real-rank values for 𝔰𝔬(p, q), 𝔰𝔭(2n, ℝ) and 𝔰𝔩ₙ(ℂ), which the README makes acceptance criteria.
- **Cartan's fixed-point theorem (§5.4)** — `exists_forall_smul_eq_of_sectionalCurvature_nonpos` is not in the tree. It is independent of the Lie theory, and a [Cartan–Hadamard diffeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Covering/CartanHadamard.html#TauCeti.Manifold.cartanHadamardDiffeomorph) is already available.
