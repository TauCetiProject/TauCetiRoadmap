<!--tauceti-status:v1 {"roadmap":"ModularRepresentationCertificates","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the transported invariant form (P⁻¹)* Q P⁻¹ under an invertible intertwiner (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"§3.3: intertwiner vanishing across distinct eigenvalues and coefficient transport in diagonal coordinates","state":"partial"},{"id":"Layer 4","remaining":"the relative classification assembly of §4.3","state":"partial"}],"readme_sha":"7613e47ac84cf442a9ffe18630104975f01341bb2ce808a37568a9eb6dec701d","roadmap":"ModularRepresentationCertificates","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ModularRepresentationCertificates

This file documents the status of the ModularRepresentationCertificates roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: relation certificates, exact word evaluation and the scalar lift of a projective pair. Layers 2, 3 and 4 are each done except for one item. Layer 2 still needs the transported invariant form. Layer 3 still needs intertwiner transport in diagonal coordinates. Layer 4 still needs the relative assembly of §4.3.

### Named results

- **The generator certificate for `SL₂(ℤ)`** — elements `a`, `b` of any monoid with `a⁴ = 1` and `(ab)³ = a²` define exactly one homomorphism out of `SL₂(ℤ)` with `S ↦ a`, `T ↦ b`. Every homomorphism arises this way, so homomorphisms out of `SL₂(ℤ)` correspond to such pairs ([`TauCeti.ModularGroup.monoidHomEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/UniversalProperty.html#TauCeti.ModularGroup.monoidHomEquiv)).
- **The scalar lift of a projective pair** — from `A⁴ = a·1` and `(AB)³ = b·A²`, together with supplied scalars satisfying `λ⁴a = 1` and `λμ³b = 1`, it gives the homomorphism with `S ↦ λA`, `T ↦ μB`. The central element goes to `λ²A²` ([`TauCeti.ModularGroup.slLiftSMul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/UniversalProperty.html#TauCeti.ModularGroup.slLiftSMul)).
- **Central coordinate compatibility** — for an injective inclusion `j`, the finite equations `ρ S ∘ j = j ∘ a`, `ρ T ∘ j = j ∘ b` and `(ρ S)² ∘ j = ε j` hold exactly when the range of `j` is invariant and `-1` acts on it by `ε` ([`Representation.exists_comp_eq_comp_and_sq_comp_eq_smul_iff_S_T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/CentralCompatibility.html#Representation.exists_comp_eq_comp_and_sq_comp_eq_smul_iff_S_T)).
- **Diagonal translation witnesses** — a complex endomorphism is invertible and semisimple exactly when some basis diagonalises it with eigenvalues `exp(2πi r_j)` and `Re r_j ∈ [0, 1)` ([`Module.End.exists_basis_apply_eq_exp_smul_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Split/Complex.html#Module.End.exists_basis_apply_eq_exp_smul_iff)). Finite order `f^N = 1` gives exponents `a_j / N`. The unipotent image of `T` has no such witness ([`TauCeti.ModularGroup.not_exists_inv_mul_mul_map_T_eq_diagonal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/TranslationWitness.html#TauCeti.ModularGroup.not_exists_inv_mul_mul_map_T_eq_diagonal)).
- **Congruence containment from a quotient witness** — `Γ(L) ≤ ker ρ` holds exactly when `ρ` agrees on the reductions of `S` and `T` with a homomorphism out of `SL(2, ℤ/L)`, and `ρ` then factors through it ([`MonoidHom.Gamma_le_ker_iff_exists_map_S_T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FiniteImage.html#MonoidHom.Gamma_le_ker_iff_exists_map_S_T)). The reverse implications are shown to fail: a representation on `ℂ²` can have `ρ(T)⁶ = 1` and still have infinite image ([`TauCeti.ModularGroup.exists_pow_T_eq_one_and_infinite_range`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/FiniteImage.html#TauCeti.ModularGroup.exists_pow_T_eq_one_and_infinite_range)).

### Notable definitions and infrastructure

- **Generating-set tests.** Intertwiners, invariant sesquilinear forms and invariant submodules can be tested on a generating set of any group, and on `S` and `T` for the modular group ([`Representation.isIntertwiningMap_iff_S_T`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/Representation.html#Representation.isIntertwiningMap_iff_S_T)).
- **The exponent gauge.** [`TauCeti.UpperHalfPlane.exponentGauge`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/Gauge.html#TauCeti.UpperHalfPlane.exponentGauge) removes the exponential factor of exponent `r` at width `h` from a function on the upper half-plane. Changing the width and the lift then acts on the q-expansion by `X ↦ Xᵗ` followed by multiplication by `Xᵈ`, and only indices congruent to `d` mod `t` survive. This is the width and integer-lift reindexing of §3.2.
- **Normalised exponent representatives.** A nonzero complex number is `exp(2πi r)` for a unique `r` with real part in `[0, 1)`. It is real when the number has modulus one ([`Complex.existsUnique_mem_Ico_exp_two_pi_I_mul_ofReal_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Complex/Exp/InjOn.html#Complex.existsUnique_mem_Ico_exp_two_pi_I_mul_ofReal_eq)).

### Roadmap coverage

Layer 1 is done. §1.1 is the certificate and its uniqueness. §1.2 is exact word evaluation from the free group together with generator equality. §1.3 is the scalar lift with its corrected central matrix.

Layer 2 is partial. The generator tests of §2.1 and §2.2 are in place, and so are the §2.3 inclusion-matrix equations, including their behaviour under a change of coordinates. The search found no statement about the transported form `Q' = (P⁻¹)* Q P⁻¹` under an invertible intertwiner.

Layer 3 is partial. §3.1 and the width and lift reindexing of §3.2 are in place. The search found nothing for §3.3: an intertwiner between diagonal translations vanishing across distinct eigenvalues, with coefficient transport `a'_l(n) = Σ_j P_lj a_j(n − d_lj)`.

Layer 4 is partial. The forward implications of §4.1 are in place: kernel containment gives finite image, finite image gives finite order, and finite order gives semisimplicity with rational exponents. So is the quotient witness of §4.2. The search found nothing for the relative assembly of §4.3.

## The frontier

- **Intertwiners in diagonal coordinates (§3.3)** — show that `PB = B'P` between diagonal translations forces zero entries across distinct eigenvalues and integer differences `r_j − s_l` elsewhere. Then feed this into the exponent gauge to transport coefficients. Both inputs now exist.
- **Transported invariant form (§2.2)** — for an invertible intertwiner `P`, show that `(P⁻¹)* Q P⁻¹` is invariant and positive in the new coordinates. The generator-level invariance test already in place should make this short.
- **Relative assembly (§4.3)** — the conditional composition of entry soundness, catalogue no-loss, two-way datum transport, target transport and fixed-entry classifications. Its analytic inputs belong to VectorValuedModularFunctions.
