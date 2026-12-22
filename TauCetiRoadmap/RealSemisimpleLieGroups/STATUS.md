<!--tauceti-status:v1 {"roadmap":"RealSemisimpleLieGroups","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2: inner conjugacy of Cartan involutions (exists_conj_cartanInvolution) and the Lie group Int(g0) with its K_theta","state":"partial"},{"id":"Layer 1","remaining":"finrank_eq_realRank across all theta (needs §0.2); rank of Sigma; m_lambda via complex roots; IwasawaData link; su(p,q) and sl3 tables","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"3a30a5d66f9b4912fc04b1b55165bb0305c4026ed12c07f504b9482c5f4c31f5","roadmap":"RealSemisimpleLieGroups","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: RealSemisimpleLieGroups

This file documents the status of the RealSemisimpleLieGroups roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lie-algebra theory of Layers 0 and 1 is nearly complete. The one structural gap is the conjugacy of Cartan involutions (§0.2), which is what would make the dimension of 𝔞 independent of θ. Layers 2–5, the group-level and geometric theory, have not begun.

### Named results

- **Conjugacy of maximal abelian subspaces** — for a fixed Cartan involution θ, any two maximal abelian subspaces of 𝔭 are [conjugate by an automorphism commuting with θ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.exists_lieEquiv_map_eq), and so [have the same dimension](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Conjugacy.html#LieEquiv.IsMaximalAbelianInP.finrank_eq).
- **The restricted root system** — the restricted roots form a [crystallographic, possibly nonreduced root system](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.exists_restrictedRootPairing) on (𝔞*, 𝔞), and each reflection is [induced by an automorphism of 𝔤₀](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Reflection.html#LieEquiv.IsCartanInvolution.exists_lieEquiv_forall_mem_restrictedRootSpace).
- **Simple transitivity of the Weyl group on positive systems** — for regular H₀, H₁ ∈ 𝔞, [exactly one w ∈ W(Σ)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/RootPairing.html#LieEquiv.IsCartanInvolution.existsUnique_weylGroup_forall_restrictedRoots_pos_iff) carries the positive system of H₀ onto that of H₁.
- **The Iwasawa decomposition of the Lie algebra** — 𝔤₀ = 𝔨 ⊕ 𝔞 ⊕ 𝔫 for a regular H₀ ([`isCompl_fixedSubalgebra_sup_positiveRestrictedRootSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/Iwasawa.html#LieEquiv.IsMaximalAbelianInP.isCompl_fixedSubalgebra_sup_positiveRestrictedRootSpace)), with 𝔫 nilpotent.
- **The split criterion against the complexification** — dim 𝔞 equals the rank of 𝔤₀ ⊗ ℂ [exactly when 𝔪 = 0](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieEquiv.IsMaximalAbelianInP.finrank_eq_rank_iff). In general the real rank is [at most that rank](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieAlgebra.realRank_le_rank).

### Notable definitions and infrastructure

- [`LieAlgebra.realRank`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank) is a choice-free supremum of dim 𝔞. It is invariant under isomorphism, [additive over products](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RealRank.html#LieAlgebra.realRank_prod), vanishes exactly on compact algebras, and is [attained by split forms](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/ComplexRank.html#LieEquiv.IsMaximalAbelianInP.finrank_eq_realRank_of_eq_bot), for instance [r for 𝔰𝔩_{r+1}(ℝ)](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/SpecialLinear/RestrictedRoot/RealRank.html#TauCeti.realRank_sl).
- [`RootPairing.indivisible`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Indivisible.html#RootPairing.indivisible) is the reduced subsystem with the same Weyl group. It lets reduced-system base and chamber results apply to Σ.
- The [maximally split Cartan subalgebra 𝔞 ⊕ 𝔱](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/RestrictedRoot/MaximallySplit.html#LieEquiv.IsMaximalAbelianInM.isCartanSubalgebra_cartanSubalgebra), together with [base change of Cartan subalgebras](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/BaseChange/Cartan.html#LieSubalgebra.isCartanSubalgebra_baseChange), connects the real structure to the complexified root data.

### Roadmap coverage

Layer 0 is done except for §0.2. §0.1, §0.3 and §0.4 are proved, including [restriction to ideals](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Ideal.html#LieEquiv.IsCartanInvolution.isCartanInvolution_restrictIdeal), products, and the §0.1 check that [the identity is not a Cartan involution of a nontrivial 𝔰𝔩ₙ](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/SpecialLinear/Cartan/Killing.html#LieAlgebra.SpecialLinear.isCartanInvolution_refl_iff). Of §0.2 only "θ is determined by 𝔨" exists. Inner conjugacy, the Lie group `Int(𝔤₀)` and its K_θ are absent.

Layer 1 is partial. §1.1 and §1.2 are done apart from the identification with LieGroups' `IwasawaData` and the higher-rank tables (𝔰𝔲(p, q) in rank ≥ 2, 𝔰𝔩₃). In §1.3, dim 𝔞 is independent of 𝔞 for fixed θ, but two things are not proved: `finrank_eq_realRank` for every θ, and equality of the real rank with the rank of Σ. For reductive algebras the decomposition 𝔞 = (𝔭 ∩ 𝔷) ⊕ 𝔞′ is proved, but it is compared with the real rank only through [an upper bound](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Reductive/MaximalAbelian.html#LieEquiv.IsMaximalAbelianInP.finrank_le_realRank_add). §1.4 is done except that m_λ is not yet identified with the number of complex roots restricting to λ.

Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Conjugacy of Cartan involutions (§0.2)** — `exists_conj_cartanInvolution` is not in the tree. It is the main blocker for Layer 1. The Lie-algebra part, through ω = θ′θ and log ω², can be built first. Tau Ceti has an algebraic group of inner automorphisms, [`Int L`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/InnerAutomorphismGroup.html#TauCeti.intLieAlgebra), generated by exponentials exp(ad x). Nothing yet ties it to Cartan involutions, and the README's `Int(𝔤₀)` with its K_θ, a connected Lie subgroup, needs LieGroups Layers 2, 4 and 9.
- **`finrank_eq_realRank` (§1.3)** — follows from §0.2 together with the fixed-θ conjugacy already proved. After it come equality with the rank of Σ and the exact reductive dimension formula.
- **Multiplicities from the complexification (§1.4)** — show that m_λ counts the roots of the maximally split Cartan subalgebra that restrict to λ. The base-change and dimension results are in place.
- **Higher-rank tables (§§1.2–1.4)** — the README makes these acceptance criteria: 𝔰𝔲(p, q) of type BC_p or C_p, 𝔰𝔩₃(ℝ) and 𝔰𝔩₃(ℂ), and real-rank values for 𝔰𝔬(p, q), 𝔰𝔭(2n, ℝ) and 𝔰𝔩ₙ(ℂ).
- **Cartan's fixed-point theorem (§5.4)** — `exists_forall_smul_eq_of_sectionalCurvature_nonpos` is not in the tree. It does not depend on the Lie theory, and a [Cartan–Hadamard diffeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Covering/CartanHadamard.html#TauCeti.Manifold.cartanHadamardDiffeomorph) is already available.
