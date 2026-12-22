<!--tauceti-status:v1 {"roadmap":"FiniteGelfandPairsAndZonalPolynomials","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 IsGelfandPair and the multiplicity-free/fixed-dimension equivalence; §1.3 spherical functions, idempotents, Fourier inversion and Plancherel","state":"partial"},{"id":"Layer 2","remaining":"H_n, coset-type classification and counts, matching Gelfand pair, Ind 1 ≅ ⊕ S^(2λ)","state":"untouched"},{"id":"Layer 3","remaining":"zonal characteristic Z_λ, its norm and integrality, and Z_λ = J_λ^(2)","state":"untouched"}],"readme_sha":"59c68ac905ea5ffda243585ddc027bbd5a78c1ee1fe7f7680cdac8b31163bbf4","roadmap":"FiniteGelfandPairsAndZonalPolynomials","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: FiniteGelfandPairsAndZonalPolynomials

This file documents the status of the FiniteGelfandPairsAndZonalPolynomials roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convolution and corner-algebra foundation of Layer 1 (§1.1) is in place. The Gelfand criterion of §1.2 and the spherical basis of §1.3 are not. Layer 2 (the perfect-matching pair) and Layer 3 (zonal polynomials and Jack functions) have not begun.

### Named results

- **The corner-algebra isomorphism** — when |K| is invertible in the coefficients, the algebra of bi-K-invariant Hecke functions is isomorphic to the corner e_K A[G] e_K of the group algebra ([`toGroupAlgebraCornerAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/GroupAlgebraCorner.html#Subgroup.HeckeFunctionAlgebra.toGroupAlgebraCornerAlgEquiv)).
- **Hecke functions as right-convolution operators** — Hecke functions act by right convolution on the coset permutation representation, and this is packaged as an algebra equivalence. Each function can be recovered from its operator's value on the identity coset ([`toRightConvolutionAlgEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/Level.html#Subgroup.HeckeFunctionAlgebra.toRightConvolutionAlgEquiv)).
- **The coset module as a left ideal** — the coset permutation representation is isomorphic to A[G]e_K ([`cosetToGroupAlgebraIdealEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/OfMulAction/Coset/GroupAlgebraIdeal.html#Subgroup.cosetToGroupAlgebraIdealEquiv)). Under this isomorphism, right convolution becomes right multiplication by the corner element ([`cosetToGroupAlgebraIdealEquiv_toRightConvolutionAlgEquiv_apply`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/RightConvolution/GroupAlgebraIdeal.html#Subgroup.HeckeFunctionAlgebra.cosetToGroupAlgebraIdealEquiv_toRightConvolutionAlgEquiv_apply)).
- **Gelfand's trick** — if an automorphism of G sends every g⁻¹ into KgK, then any two Hecke functions commute ([`commute_of_inv_mem_doubleCoset`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/FunctionAlgebra.html#Subgroup.HeckeFunctionAlgebra.commute_of_inv_mem_doubleCoset)). This is the general Hecke-algebra statement, which this roadmap consumes. It has not been restated for the roadmap's counting convolution.

### Notable definitions and infrastructure

- **Counting and normalized convolution** ([`countingConvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/FiniteConvolution.html#TauCeti.countingConvolution), [`normalizedConvolution`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/FiniteConvolution.html#TauCeti.normalizedConvolution)) — the README's two conventions, both proved associative. On bi-invariant functions, counting convolution is |K| times the Hecke product ([`countingConvolution_eq_natCast_card_smul_heckeConv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/FiniteConvolution.html#Subgroup.IsHeckeFunction.countingConvolution_eq_natCast_card_smul_heckeConv)). This is the bridge that lets the Hecke-algebra results speak about the roadmap's convolution.
- **The normalized adapter** ([`toNormalizedFunction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/HeckeAlgebra/FiniteConvolution.html#Subgroup.HeckeFunctionAlgebra.toNormalizedFunction)) — scaling by |G|/|K| carries the Hecke product to normalized convolution, sends the unit to (|G|/|K|)1_K, and is a bijection onto the bi-invariant functions when |G| is invertible. This is the convention §1.3's idempotents and Plancherel formula are written in.
- **The subgroup average e_K** ([`groupAlgebraSubgroupAverage`](https://taucetiproject.org/docs/TauCeti/Algebra/MonoidAlgebra/SubgroupCharSum.html#TauCeti.groupAlgebraSubgroupAverage)) — an idempotent whose left ideal and corner are identified with the coset-constant and bi-invariant elements, respectively.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is done as far as the tree shows: the normalized adapter, the corner comparison, the right-convolution realisation and closure of convolution under bi-invariance.
- §1.2 is missing everything except the inversion criterion, and that only in its general Hecke-function form. Missing are:
  - a predicate `IsGelfandPair`;
  - the equivalence of commutativity, multiplicity-freeness of Ind_K^G 1, and dim V^K ≤ 1;
  - the comparison with the locally compact Gelfand predicate.
- §1.3 has nothing: a search for spherical functions ω_π, primitive idempotents, Fourier inversion or Plancherel finds none for finite pairs.

**Layers 2 and 3 are untouched.** No hyperoctahedral subgroup H_n, coset-type classification, matching Gelfand pair, zonal characteristic or Jack functions turn up in the tree. The tree does contain some symmetric-function supplier material, such as a stable Littlewood-type Schur sum over even-row diagrams, but it is owned elsewhere.

## The frontier

- **The Gelfand predicate and inversion criterion (§1.2)** — define `IsGelfandPair` as commutativity of counting convolution on bi-invariant functions. Derive the inversion criterion from the existing Gelfand's trick through the counting/Hecke bridge. The README requires this over every field, so the case where |K| vanishes in the field needs separate care.
- **The multiplicity-free criterion (§1.2)** — commutativity ⇔ Ind_K^G 1 multiplicity-free ⇔ dim V^K ≤ 1 for every irreducible V, over an algebraically closed field where |G| is invertible. This needs Maschke/Schur and Frobenius reciprocity from the CharacterTheory and InductionRestriction suppliers, together with the corner and ideal isomorphisms now available.
- **Spherical functions and Plancherel (§1.3)** — needs:
  - ω_π = |K|⁻¹Σ_k χ_π(gk), with ω_π(e)=1 and the trace formula against the projection P_K;
  - orthogonality, and the idempotents (dim π)ω_π;
  - Fourier inversion and the Plancherel identity.

  This depends on §1.2 and on character orthogonality.
- **The perfect-matching pair (Layer 2)** — define H_n as the stabiliser of the standard matching and classify double cosets by partitions using the two-coloured multigraph. Then prove the coset-count formulas and the decomposition Ind 1 ≅ ⊕ S^(2λ). Nothing is in place yet.
- **Zonal polynomials as Jack functions at α=2 (Layer 3)** — needs:
  - Z_λ and its norm;
  - dominance triangularity;
  - the identification Z_λ = J_λ^(2).

  This is gated on Layers 1–2, on MacdonaldPolynomials §3.1 and on the SchurWeyl stable ring.
