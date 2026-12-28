<!--tauceti-status:v1 {"roadmap":"SymmetricPolynomialsAndBinaryForms","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"waringCoeff and its integrality, then Waring's formula in the e and in the h","state":"untouched"},{"id":"Layer 3","remaining":"the alternating-group decomposition g + hΔ (3.3); 3.1-3.2 exist as MvPolynomial Vandermonde lemmas, not under IsAlternating","state":"partial"},{"id":"Layer 4","remaining":"Jacobian nonvanishing over every field, rank over a parameter system, ∏ dᵢ = |G|, converse CST, ∑ dᵢ = n + N","state":"partial"},{"id":"Layer 5","remaining":"forms and their SLₙ-invariants, finite generation, raising/lowering kernel, Cayley-Sylvester, Hermite reciprocity, small binary forms","state":"partial"}],"readme_sha":"1de9ab620193b12c9a4e20ecedbefdc79e3472684529bb48ec8ae80b74608818","roadmap":"SymmetricPolynomialsAndBinaryForms","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: SymmetricPolynomialsAndBinaryForms

This file documents the status of the SymmetricPolynomialsAndBinaryForms roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the complete homogeneous polynomials and the power sums give the other two classical presentations of the symmetric polynomials. Layers 3, 4 and 5 are partial. Layer 3 has division by the Vandermonde product, Layer 4 has its first target (the unit Jacobian of the residual quotient), and Layer 5 has only its partition count. Waring's formula (Layer 2) has not begun.

### Named results

- **The fundamental theorem for the hₖ**: over every commutative ring, the symmetric polynomials in n variables form the polynomial algebra R[h₁, …, hₙ] ([`TauCeti.hsymmAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/AlgHom.html#TauCeti.hsymmAlgEquiv)). It rests on the [algebraic independence of the hₖ](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/AlgHom.html#TauCeti.hsymmAlgHom_injective).
- **Algebraic independence of the power sums**: p₁, …, pₙ are algebraically independent whenever n! is a non-zero-divisor, in particular over ℤ ([`TauCeti.psumAlgHom_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/AlgHom.html#TauCeti.psumAlgHom_injective)).
- **The power sums do not generate over ℤ**: in two variables e₂ is not in ℤ[p₁, p₂], so generation needs the unit hypothesis ([`TauCeti.esymm_two_notMem_adjoin_psum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/PowerSum/AlgHom.html#TauCeti.esymm_two_notMem_adjoin_psum)).
- **Antisymmetric polynomials are Vandermonde times symmetric**: if 2 is regular, a polynomial that every permutation multiplies by its sign is Δ times a symmetric polynomial ([`MvPolynomial.exists_isSymmetric_eq_vandermonde_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Discriminant.html#MvPolynomial.exists_isSymmetric_eq_vandermonde_mul)).
- **The unit Jacobian of the residual quotient**: for a faithful action over a field with pseudoreflection subgroup H, write basic invariants of G as polynomials P in those of H. Then det(∂Pᵢ/∂Yₖ) is a unit ([`Representation.isUnit_det_pderiv_of_aeval_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/ResidualJacobian.html#Representation.isUnit_det_pderiv_of_aeval_eq)). This is the roadmap's 4.3 target and the pivot of its route to the converse of Chevalley–Shephard–Todd.

### Notable definitions and infrastructure

- **Derivations away from the inertia**: a derivation that vanishes on the invariants is zero once every element outside a subgroup moves something off itself modulo a prime ([`Derivation.eq_zero_of_forall_exists_smul_sub_notMem`](https://taucetiproject.org/docs/TauCeti/RingTheory/Invariant/Derivation.html#Derivation.eq_zero_of_forall_exists_smul_sub_notMem)). Together with the [Jacobian criterion along a ring map](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Jacobian/Derivation.html#TauCeti.algebraMap_aeval_jacobian_ne_zero), it turns trivial inertia into a nonvanishing Jacobian. The roadmap's routes for 4.3 and 4.5 both use this mechanism.
- **Partitions in a box**: the [box partition count](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/Box.html#TauCeti.boxPartitionCount) is identified with the Gaussian coefficients and proved symmetric in the two sides of the box. It also counts the monomials of each weight in the coefficients of a binary form. Cayley–Sylvester and Hermite reciprocity need exactly these counts.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is untouched. No Waring coefficient or partition expansion of pₖ appears in the tree.
- **Layer 3** is partial. 3.1–3.2 exist in substance as `MvPolynomial` Vandermonde lemmas, though not under `IsAlternating`. The alternating-group decomposition g + hΔ of 3.3 was searched for and not found.
- **Layer 4** is partial. The unit Jacobian of 4.3 is proved. So are its supporting targets: the derivation lemma, the Jacobian criterion, and the chain rule ([`TauCeti.jacobian_aeval`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Jacobian/Basic.html#TauCeti.jacobian_aeval)). The Jacobian nonvanishing over every field is not proved: Tau Ceti has it [only in characteristic zero](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SymmetricAlgebra/Jacobian.html#Representation.jacobian_ne_zero_of_surjective_aeval). The rank over a parameter system (4.1), the product of the degrees (4.2), the converse (4.4) and the sum of the degrees (4.5) are absent.
- **Layer 5** is partial in the thinnest sense. The box partition count of 5.3 and its symmetry are proved. Forms, `formInvariants`, finite generation, the joint-kernel description, Cayley–Sylvester, Hermite reciprocity and the small binary forms are not.

## The frontier

- **Jacobian nonvanishing over every field (4.3)**: the README's route takes B = S = Sym(V*), Q = 0, and I the kernel of ρ in the new derivation lemma, then applies the Jacobian criterion for a basis of V*. Every ingredient is now in the tree.
- **Invariants of the alternating group (3.3)**: when 2 is invertible and n ≥ 2, every Aₙ-invariant is g + hΔ for unique symmetric g, h. This follows from the existing Vandermonde division.
- **Product of the degrees, then the converse (4.1, 4.2, 4.4)**: what remains is the rank ∏ dᵢ of Sym W over a homogeneous system of parameters, then ∏ dᵢ = |G| and the comparison of sorted degrees. Combined with the unit Jacobian, these give the converse of Chevalley–Shephard–Todd. That [a homogeneous system of parameters is a regular sequence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymmetricAlgebra/Regular.html#TauCeti.SymmetricAlgebra.isRegular_of_finite_quotient) is already in the tree.
- **Waring's formula (Layer 2)**: define the coefficient k(ℓ − 1)!/∏ mᵢ!, prove it is an integer, then expand pₖ over partitions in the eⱼ and in the hⱼ. Newton's identity for the hₖ, which the h-form uses, is [available](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/PowerSum.html#TauCeti.mul_hsymm_eq_sum).
- **Forms and Cayley–Sylvester (5.1–5.3)**: define forms and their SLₙ-invariants, and specialise [Hilbert's finiteness for linearly reductive bialgebras](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/LinearlyReductive.html#TauCeti.ComoduleAlgebra.fg_coinvariants_symmetricAlgebra). Then describe binary invariants by the raising and lowering derivations. The box count is ready for the dimension formula.
