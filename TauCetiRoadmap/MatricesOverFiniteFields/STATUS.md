<!--tauceti-status:v1 {"roadmap":"MatricesOverFiniteFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the equivalence of ConjClasses of n × n matrices with orbit types (§2.2); n β*(n, q) = Σ μ(n/d) q^d for n ≥ 2 (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the Euler-product forms in ℝ⟦x⟧ of §3.6: for Σ_λ x^|λ|/c_f(λ), for Ẑ_n with real weights, and for 1/(1 − x)","state":"partial"}],"readme_sha":"601a764056f70915030145fac908f184bde32fef96272dc35d7c05414c45d1e9","roadmap":"MatricesOverFiniteFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: MatricesOverFiniteFields

This file documents the status of the MatricesOverFiniteFields roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, flags and Schubert cells included. Layer 2 is done except for two corollaries: the orbit-type bijection packaged as an equivalence, and the Möbius formula for β*. Layer 3 has the cycle index theorem and all its formal specializations, and lacks only the Euler-product forms in ℝ⟦x⟧ of §3.6.

### Named results

- **The cycle index theorem (Kung)** — for weights in a commutative ℚ-algebra, Σ_n Z_n(t) xⁿ = ∏_f Σ_λ t_{f,λ} x^{|λ| deg f} / c_f(λ), with Z_n defined as |GL_n|⁻¹ times a sum over matrices, converging for every topology on the coefficients ([`Module.End.hasProd_cycleIndex`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrbitType/CycleIndex.html#Module.End.hasProd_cycleIndex)).
- **Classification by orbit type** — two endomorphisms have the same orbit type exactly when they are similar ([`Module.End.orbitType_eq_orbitType_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrbitType/Realization.html#Module.End.orbitType_eq_orbitType_iff)). A finitely supported Φ occurs in dimension n exactly when Σ_f deg f · |Φ(f)| = n ([`Module.End.exists_orbitType_eq_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrbitType/Realization.html#Module.End.exists_orbitType_eq_iff)).
- **The number of conjugacy classes of matrices** — over 𝔽_q there are Σ_{λ ⊢ n} q^ℓ(λ) classes of n × n matrices, with generating function ∏_{j ≥ 1} (1 − q xʲ)⁻¹ ([`natCard_conjClasses_matrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SimilarityClass/Count.html#TauCeti.natCard_conjClasses_matrix)).
- **Hall's identity over a principal ideal domain** — for f irreducible with Q-element residue field, the modules ⊕_i R/(f^{λ_i}), λ ⊢ n, have total mass Q^(n choose 2) / ∏_{i=1}^n (Q^i − 1). The case F[X] is Stanley's Lemma 1.10.9 ([`Irreducible.sum_inv_natCard_linearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/HallIdentity.html#Irreducible.sum_inv_natCard_linearEquiv)).
- **The Schubert decomposition** — every complete flag of Kⁿ lies in exactly one Schubert cell Ω_w, as j P_w E for a unique j ∈ U_w, and over 𝔽_q the cell has q^ℓ(w) flags ([`Flag.existsUnique_mem_schubertCell`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/SchubertCell.html#Flag.existsUnique_mem_schubertCell)). It rests on the Bruhat decomposition with uniqueness over every field, 𝔽_2 included ([`existsUnique_mem_doubleCoset_permutationGL`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/Bruhat.html#TauCeti.existsUnique_mem_doubleCoset_permutationGL)).

### Notable definitions and infrastructure

- **The orbit type of an endomorphism** — defined over any field from the kernel dimensions of f(g)^i. It carries the primary decomposition and the criteria for invertible, nilpotent, scalar, semisimple and diagonalizable endomorphisms, and it is the index of the cycle index ([`Module.End.orbitType`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrbitType/Basic.html#Module.End.orbitType)).
- **Centralizer counts c_f(λ)** — the automorphisms of ⊕_{m ∈ λ} F[X]/(f^m), the denominators of the cycle index. They are computed in Stanley's product form and in the conjugate-partition form, and they give the order of the centralizer of any matrix ([`centralizerCount`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Centralizer/Count.html#TauCeti.Polynomial.MonicIrreducible.centralizerCount)).
- **Complete flags as GL_n ⧸ B** — g B ↦ g E identifies the quotient by the upper triangular group with Mathlib's complete flags, equivariantly. This turns the Bruhat cells into Schubert cells ([`flagQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/CompleteFlag.html#TauCeti.flagQuotientEquiv)).

### Roadmap coverage

Layer 1 is done. §§1.1–1.2 count subspaces, partial and complete flags, adapted bases and |GL_n(𝔽_q)|. §1.3 has the transitive action of GL(V) on complete and partial flags, with triangular and block triangular stabilizers. §1.4 has the Bruhat and Schubert decompositions with their cardinalities, and §1.5 the trace-zero count. Layer 2 is partial only in form. §2.1 and the counts of §2.3 are done, and §2.2's two halves are proved, but I found no equivalence from `ConjClasses (Matrix (Fin n) (Fin n) K)` onto orbit types. I also found no statement of n β*(n, q) = Σ_{d ∣ n} μ(n/d) q^d for n ≥ 2. Layer 3 is partial. §§3.1–3.5 are done: automorphism counts, successive Durfee squares, Hall's identity over principal ideal domains, Euler's product, centralizers, the cycle index with class form and universal version, and diagonalizable matrices. §3.6 has Σ_{λ ⊢ k} 1/c_f(λ) and its series form, the Ẑ_n identity (EC1 Cor 1.10.10) and the product for 1/(1 − x), all in formal form. Its real product forms were not found.

## The frontier

- **Euler-product forms of §3.6**: Σ_λ x^{|λ|}/c_f(λ) = ∏_{r ≥ 1} (1 − x q^{−rd})⁻¹, the product form of Ẑ_n for real weights, and 1/(1 − x) = ∏_n ∏_r (1 − q^{−rn} xⁿ)^{−β*(n,q)} in ℝ⟦x⟧. Euler's product in 𝕜⟦x⟧ ([`hasProd_inv_one_sub_pow_mul_X`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/QPochhammer/PowerSeries.html#TauCeti.hasProd_inv_one_sub_pow_mul_X)) should convert each formal form already proved.
- **The orbit-type bijection (§2.2)**: package similarity classes of size n, and `ConjClasses` of n × n matrices, as equivalent to the admissible Φ. Both directions are proved, so this is assembly.
- **The Möbius formula for β* (§2.3)**: n β*(n, q) = Σ_{d ∣ n} μ(n/d) q^d for n ≥ 2. It should follow at once from Gauss's formula ([`Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Finite/Irreducible/Count.html#Polynomial.natCast_mul_ncard_monicIrreduciblesOfDegree)) and the fact that removing X changes nothing in degree d ≠ 1.
