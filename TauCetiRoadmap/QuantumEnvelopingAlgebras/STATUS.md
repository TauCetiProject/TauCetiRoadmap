<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the factorization of U_R and k ⊗_R U_R ≅ U; perfection of the integral pairing; the Borel pairing and torus-amalgamated double of §1.5","state":"partial"},{"id":"Layer 2","remaining":"braid relations beyond rank two, Tanisaki factorizations, root vectors and generic PBW basis, the quantum Casimir and the character formula","state":"partial"},{"id":"Layer 3","remaining":"stability of U_A under Tᵢ, the finite-type integral PBW basis and Hopf structure of U_R, and the v = 1 comparison","state":"partial"},{"id":"Layer 4","remaining":"finite-dimensionality of V(λ) in finite type, the free lattices V_A(λ), and the integral specialization at v = 1","state":"partial"},{"id":"Layer 5","remaining":"the reduction of halves and modified forms in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"action over the roadmap's U, simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"cadba5882e4db3a14ed44c50dc4d9d907d3781089f7d275cf852f50fcf26a9d0","roadmap":"QuantumEnvelopingAlgebras","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 is done through the Serre presentation theorem over fields and over `R`, and through the nilpotent pairing; its integral triangular factorization and the double of §1.5 remain. Layer 2 now has the braid automorphisms, with the braid relations proved only in rank two. Layers 3, 4, 5 and 8 are partial, and Layers 6 and 7 have not begun.

### Named results

- **The Drinfeld–Jimbo presentation** — when every `qᵢ` is nonzero and not a root of unity, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as bialgebras, generator for generator ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **Lusztig's braid automorphisms** — for generic `q`, each `Tᵢ` is an algebra automorphism of `U` with the roadmap's generator values and explicit inverse, carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)).
- **The integral Serre presentation** — over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present the integral form `f_R`, extending the field theorem `J = I_S` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)). It specializes to `k ⊗_R f_R ≅ f_k` for every field `k` under `R` ([`halfIntegralFormBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfIntegralFormBaseChangeEquiv)).
- **The triangular decomposition** — for `q ≠ 0`, multiplication `f ⊗ K[Y] ⊗ f → U` is bijective in both orders ([`triangularMap_bijective`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Triangular/Decomposition.html#TauCeti.QuantizedEnvelopingAlgebra.triangularMap_bijective)).
- **Nondegeneracy of the nilpotent pairing** — the pairing of `f` at `q` with `f` at `q⁻¹`, normalized by `p(θᵢ, θⱼ) = δᵢⱼcᵢ`, is adjoint to both braided coproducts and nondegenerate in each degree ([`halfNilpotentPairing_nondegenerate`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Hopf/NilpotentPairing.html#TauCeti.halfNilpotentPairing_nondegenerate)).

### Notable definitions and infrastructure

- **The roadmap's `U`** [`QuantizedEnvelopingAlgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Basic.html#TauCeti.QuantizedEnvelopingAlgebra) — the radical presentation with its Hopf structure. Results proved from the Serre relations move onto it through the Drinfeld–Jimbo isomorphism.
- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm) — Hopf-stable, with a [toral basis](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Torus/Basis.html#TauCeti.QuantizedEnvelopingAlgebra.integralFormTorusBasis) for every basis of `Y`. Off roots of unity it is [spanned by `U_A⁻U_A⁰U_A⁺`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Triangular.html#TauCeti.QuantizedEnvelopingAlgebra.toSubmodule_integralForm_eq_mul), which is the starting point for the PBW basis.
- **The highest-weight module `V(λ)`** [`IrreducibleIntegrable`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable.html#TauCeti.QuantizedEnvelopingAlgebra.IrreducibleIntegrable) — `U` modulo the integrable highest-weight relations, with its universal property and the kernel `Σᵢ f θᵢ^(⟨λ, hᵢ⟩+1)` of `f → V(λ)`. Together with integrable modules and `O_int`, this is what §2.3 and the lattices `V_A(λ)` of Layer 4 build on.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial. §§1.0–1.4 are done, apart from two items in the integral part of §1.3a: the factorization of `U_R` with `k ⊗_R U_R ≅ U`, and perfection of the integral pairing over residue fields. §1.5 has toral forms, Borel subalgebras as Hopf subalgebras with `f ⊗ K[Y]` factorizations, and general skew-Hopf pairings, but neither the Borel pairing nor the double.
- **Layer 2** is partial. In §2.1 the automorphisms are done, but the braid relations are proved only in rank two, and the Tanisaki factorizations are absent. §2.2 is untouched. §2.3 has integrable modules, `O_int` and `V(λ)`, but no Casimir and no character formula.
- **Layer 3** is partial. §3.1 is done except stability under `Tᵢ`. `U_R = R ⊗_A U_A` is defined, but §3.2's PBW basis and §3.3 are missing.
- **Layers 4, 5 and 8** are partial. Layer 4 has `V(λ)` but not its finite-dimensionality, nor `V_A(λ)`. Layer 5 has the order data and the modified datum. Layer 8 has the quantum plane over the rank-one algebra over `ℂ`.
- **Layers 6 and 7** are untouched.

## The frontier

- **The general braid relations (§2.1)** — by [`isLiftable_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator/Relation.html#TauCeti.QuantizedEnvelopingAlgebra.isLiftable_iff), what remains is agreement of the two alternating words on `Eₗ` and `Fₗ` for a third node `l` joined to `i` or `j`. Root vectors (§2.2) wait on this.
- **The Borel pairing and the double (§1.5)** — build `⟨−, −⟩` on `B₊ × B₋` from the nilpotent pairing and the toral bicharacter as a skew-Hopf pairing. Then form the torus-amalgamated double and prove it isomorphic to `U ⊗ K′`.
- **`U_A` under the braid automorphisms (§3.1)** — prove `Tᵢ(U_A) = U_A`, and upgrade triangular spanning to a tensor factorization. Together with root vectors, this opens the PBW basis of §3.2.
- **The integral triangular factorization (§1.3a)** — identify `U_R` with `f_R⁻ ⊗ R[Y] ⊗ f_R⁺`, and deduce `k ⊗_R U_R ≅ U` from the new `k ⊗_R f_R ≅ f_k`.
- **Finite-dimensional `V(λ)` and the lattices `V_A(λ)` (Layer 4)** — prove `V(λ)` finite-dimensional in finite type beyond rank one, then show that `U_A · v_λ` is a free graded lattice.
