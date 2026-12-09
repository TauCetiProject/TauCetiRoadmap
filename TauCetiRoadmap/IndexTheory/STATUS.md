<!--tauceti-status:v1 {"roadmap":"IndexTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"I1.1 orthogonal-package comparison and triangular normal form; I1.3 separable-kernel integral equations","state":"partial"},{"id":"Layer 2","remaining":"symbol triples and representability, ind_a on K_c(T*M), naturality, excision and the order-zero norm closure","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the rest of I4.1 (adjoint sign, pullback, restriction, tensoring), equivariant quantization, external products, associated fibres","state":"partial"},{"id":"Layer 5","remaining":"clutching class of the circle operator, the sphere de Rham index, the O(n) Bott index, embedding invariance and ind_a = ind_t","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0dbeab1042011d3c50aa58f7c57044abdbddab5105f6fe6f24af7b09be8ccd7d","roadmap":"IndexTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: IndexTheory

This file documents the status of the IndexTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Hilbert-space Fredholm connectors, is done except for two bookkeeping pieces: the triangular normal form of I1.1 and the separable-kernel integral equations of I1.3. Layers 2, 4 and 5 each have a first piece, but not their defining constructions: the analytic index, equivariant quantization, the Bott index. Layers 3, 6, 7 and 8 are untouched.

### Named results

- **Norm-path classification of Fredholm operators** — two Fredholm maps between complex Hilbert spaces are joined by a path of Fredholm maps exactly when their indices agree ([`nonempty_path_iff_index_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/PathConnected.html#ContinuousLinearMap.nonempty_path_iff_index_eq)). From an infinite-dimensional space with nonempty locus, the index is a bijection from path components onto ℤ ([`fredholmIndex_bijective`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/PathConnected.html#ZerothHomotopy.fredholmIndex_bijective)). For endomorphisms it is a monoid isomorphism onto ℤ ([`fredholmIndexMulEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/ComponentGroup.html#ZerothHomotopy.fredholmIndexMulEquiv)). No separability is assumed.
- **The Putnam–Wintner unitary logarithm** — every unitary on a complex Hilbert space is exp(iA), where A is its self-adjoint Borel argument ([`exp_I_smul_borelArg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.exp_I_smul_borelArg)) and ‖A‖ ≤ π ([`norm_borelArg_le_pi`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.norm_borelArg_le_pi)). Combined with the polar decomposition, this gives norm-path connectedness of GL(H) ([instance](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Polar/Connected.html#Units.instPathConnectedSpaceContinuousLinearMap)).
- **Atkinson's theorem in the Calkin algebra** — an operator on a Banach space is Fredholm exactly when its class modulo compact operators is invertible ([`isUnit_mk_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Calkin.html#TauCeti.CalkinAlgebra.isUnit_mk_iff)).
- **Additivity of the index on short exact sequences** — in a map of short exact sequences of complete spaces, if two vertical maps are Fredholm then so is the third, and the middle index is the sum of the outer ones ([`index_eq_add_of_exact`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Snake.html#ContinuousLinearMap.IsFredholm.index_eq_add_of_exact)).
- **The Fredholm alternative with compatibility conditions** — an index-zero Fredholm map between Hilbert spaces is either bijective, or `Tx = y` is solvable exactly when y is orthogonal to a basis of `ker T*` of size `dim ker T` ([`bijective_or_exists_basis_of_index_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/Compatibility.html#ContinuousLinearMap.IsFredholm.bijective_or_exists_basis_of_index_eq_zero)).

### Notable definitions and infrastructure

- **The Calkin algebra** — [`CalkinAlgebra`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/Calkin.html#TauCeti.CalkinAlgebra) is the bounded operators modulo the compact ones, with the quotient norm. Its norm is the essential norm, and its identity has norm 1 in infinite dimensions ([`norm_one`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Compact/Calkin.html#TauCeti.CalkinAlgebra.norm_one)). Layer 2.6's essential-norm identity rests on these facts.
- **The Borel argument of a unitary** — [`Unitary.borelArg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/BorelCalculus/Unitary.html#Unitary.borelArg) applies the principal argument through the bounded Borel calculus. It works even when the spectrum is the whole circle.
- **The circle index operator** — [`circleFourierIndexOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Basic.html#TauCeti.circleFourierIndexOperator) shifts the nonnegative Fourier modes and fixes the rest. It has index −1 ([`index_circleFourierIndexOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Basic.html#TauCeti.index_circleFourierIndexOperator)), and it differs by rank one from the quantization of an elliptic order-zero symbol ([`isElliptic_circleFourierIndexSymbol`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/Hardy/CircleIndexOperator/Symbol.html#TauCeti.isElliptic_circleFourierIndexSymbol)). It is the analytic input for Layer 5.2's Bott calculation.

### Roadmap coverage

- **Layer 1 (partial).** I1.2, I1.4, I1.5 and I1.6 have all their stated milestones, including the image of the index, the criterion for a nonempty locus, and the component group.
  - I1.3 has the compatibility conditions, the minimality bound and its equivalence with index zero, but not the separable-kernel integral equations.
  - I1.1 has two of its pieces: equality of real and complexified indices, and the transverse-subspace lemma with its dimension relations. The orthogonal-package comparison and the norm-continuous triangular normal form are not established.
- **Layers 2, 4 and 5 (partial, first pieces only).**
  - Layer 2: for elliptic classical pseudodifferential operators on compact manifolds, the Sobolev index equals the index on smooth sections and is additive under direct sums and stabilization. `ind_a` on `K_c(T*M)` is not defined.
  - Layer 4: the equivariant index is additive under products of intertwiners ([`equivariantIndex_prodMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/EquivariantIndex/Prod.html#ContIntertwiningMap.equivariantIndex_prodMap)).
  - Layer 5: only the index −1 computation for the circle operator in 5.2 is in place.
- **Layers 3, 6, 7 and 8 (untouched).**

## The frontier

- **Triangular normal form (I1.1)** — reduce a nearby T to `diag(A, D − C₁A⁻¹B)` norm-continuously, and compare the orthogonal package with the native one. OperatorKTheory K4.1's rectangular Atkinson theorem is a stated prerequisite.
- **Separable-kernel integral equations (I1.3)** — boundedness, finite rank and the finite matrix reduction for `(Id + K)u = f` with an L² separable kernel.
- **The analytic index (I2.3)** — define `ind_a` on `K_c(T*M)` and prove that it does not depend on the representative or the quantization. The direct-sum and stabilization laws are ready. Symbol representability (I2.2) and PseudodifferentialOperators P5–P7 come first.
- **The circle operator's K-class (I5.2)** — use an explicit clutching homotopy to show that the circle operator's local class is `−w_(ℝ⊗ℂ)`, then combine this with 5.1's sphere identity to get the O(1) Bott index. This needs Layers 2.5 and 5.1.
- **The equivariant index of an intertwiner (I4.1)** — prove the adjoint sign, pullback along homomorphisms, restriction to subgroups and tensoring with finite representations. Additivity under products is already proved.
