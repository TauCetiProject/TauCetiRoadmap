<!--tauceti-status:v1 {"roadmap":"PSHAlgebras","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the antipode, H(ρ) as universal PSH-subalgebras, and the decomposition as a PSH-algebra isomorphism ⊗ H(ρ) ≃ H (the basis bijection is done)","state":"partial"},{"id":"Layer 2","remaining":"polynomial generation H = ℤ[x_1, x_2, …] (§2.1(4)), the Jacobi–Trudi classification and isomorphism with Λ_ℤ (§2.2), and rigidity (§2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"52fc02a1ce04e8422671e54db09c679680046c8504308ad8a65581643bc52501","roadmap":"PSHAlgebras","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: PSHAlgebras

This file documents the status of the PSHAlgebras roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete. The axioms, automatic (co)commutativity, the adjoint operators and Zelevinsky's decomposition on bases are all proved, but the antipode is missing and the decomposition is not yet an isomorphism of PSH-algebras. Layer 2 has its canonical sequences but none of the comparison with Λ_ℤ, and Layer 3 has not begun.

### Named results

- **Zelevinsky's decomposition theorem, on bases** — every basis element is, in exactly one way, a product of ρ-primary basis elements, one for each primitive ρ and almost all equal to 1. This is also proved layer by layer on Ω_n ([`TauCeti.PSHAlgebra.primaryBasisEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Decomposition.html#TauCeti.PSHAlgebra.primaryBasisEquiv), [`TauCeti.PSHAlgebra.layerEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Decomposition.html#TauCeti.PSHAlgebra.layerEquiv)).
- **Existence and uniqueness of the canonical sequences** — over every primitive basis element ρ of any PSH-algebra there are exactly two sequences of basis elements x_0 = 1, x_1 = ρ, … with ρ* x_{n+1} = x_n ([`TauCeti.PSHAlgebra.exists_isCanonicalSequence_pair`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/CanonicalSequence.html#TauCeti.PSHAlgebra.exists_isCanonicalSequence_pair)).
- **The alternating relation** — for the two canonical sequences x and y over ρ, Σ_k (−1)^k x_k y_{n−k} = 0 for n ≥ 1. A divided-power coproduct formula Δx_n = Σ x_i ⊗ x_j comes with it ([`TauCeti.PSHAlgebra.IsCanonicalSequence.sum_antidiagonal_neg_one_pow_smul_mul_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/CanonicalSequence.html#TauCeti.PSHAlgebra.IsCanonicalSequence.sum_antidiagonal_neg_one_pow_smul_mul_eq_zero)).
- **Zelevinsky's commutativity theorem** — every PSH-algebra is commutative, and by self-duality [cocommutative](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isCocomm), although the axioms assume neither ([`TauCeti.PSHAlgebra.isMulCommutative`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isMulCommutative)).
- **The Heisenberg relation** — for a primitive basis element ρ, ρ*(ρx) = ρ ρ*x + x. For distinct primitives, ρ* commutes with multiplication by the other ([`TauCeti.PSHAlgebra.adjoint_basis_basis_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Adjoint.html#TauCeti.PSHAlgebra.adjoint_basis_basis_mul_self)).

### Notable definitions and infrastructure

- **PSH-algebras of finite type** — a ℤ-bialgebra built on Mathlib's `Bialgebra`, with a homogeneous basis whose structure constants for multiplication and comultiplication agree and are nonnegative, together with the form that makes the basis orthonormal ([`TauCeti.PSHAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra)).
- **The adjoint operators x*** — the adjoint of left multiplication by x under the form. Every structural argument runs through these operators: primitivity, exhaustion, the primary bases and the recursion that builds the canonical sequences ([`TauCeti.PSHAlgebra.adjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Adjoint.html#TauCeti.PSHAlgebra.adjoint)).
- **The weight of a basis element** — the multiset of primitives whose product contains it. It is additive on products and refines the degree, and it is what makes the primary bases and the decomposition tractable ([`TauCeti.PSHAlgebra.weight`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Weight.html#TauCeti.PSHAlgebra.weight)).

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 lacks only the antipode: a tree search finds no `HopfAlgebra` structure on a PSH-algebra.
- §1.2 is done: primitives are characterised by vanishing structure constants, ρ* is bundled as a `Derivation`, and the Heisenberg relations and exhaustion are proved.
- In §1.3, several parts are proved: the bijection of bases (including the degree-n form), divisibility of the degrees of the ρ-primary elements by deg ρ, and their identification with the elements occurring in powers of ρ. Still missing are H(ρ) as a universal PSH-subalgebra and the multiplication map ⊗_ρ H(ρ) ≃ H as an isomorphism of PSH-algebras.

**Layer 2 is partial.**
- §2.1(1)–(3) are done.
- Polynomial generation (§2.1(4)) is not proved.
- Neither §2.2 (Jacobi–Trudi elements, the PSH-isomorphism with Λ_ℤ, ω) nor §2.3 (rigidity, layer cardinalities) has anything in the tree.

**Layer 3 is untouched.** The tree contains no PSH structure on R(S_*) or R(G ≀ S_*). The only wreath-product embedding found is the imprimitive S_k ≀ S_m → S_{mk}, not the block embedding G_m × G_n → G_{m+n} that §3.2 needs.

## The frontier

- **Primary components as PSH-algebras (§1.3(1)–(2))** — make span Ω(ρ) a universal PSH-subalgebra with unique primitive ρ, and promote the basis bijection to the multiplication isomorphism ⊗_ρ H(ρ) ≃ H. The combinatorial content is already in place.
- **Antipode (§1.1(2))** — give every PSH-algebra its unique antipode from connectedness, making it a Mathlib `HopfAlgebra ℤ H`.
- **Polynomial generation (§2.1(4))** — show that x_1, x_2, … are algebraically independent and generate H when H is universal, and likewise for the y_n. The canonical sequences, their coproduct and the alternating relation are available.
- **Λ_ℤ as a universal PSH-algebra and the Jacobi–Trudi classification (§2.2)** — no PSH-algebra structure on the symmetric functions was found in the tree. This, together with §2.1(4), is the prerequisite for rigidity in §2.3.
- **Wreath-product Mackey theory (§3.2)** — the block embeddings G_m × G_n ↪ G_{m+n} and the double-coset parametrisation. These depend only on the wreath-product library and can proceed independently of Layer 2.
