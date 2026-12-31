<!--tauceti-status:v1 {"roadmap":"EffectiveBoundsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"§1.2 holds only assuming a nonzero maximal minor of the universal first-jet matrix (GenericDoublePointInterpolation §5.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the explicit small model theorem (§4.2) is proved only under the nonzero universal first-jet minor hypothesis","state":"partial"},{"id":"Layer 5","remaining":"logarithmic models (§5.2), isolated-point bound and field-class count (§5.5), discriminant count (§5.6)","state":"partial"}],"readme_sha":"739c0691276f1e204fa8467322b1a57c212f27acc2a7f84acccef7a11ff69f8a","roadmap":"EffectiveBoundsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: EffectiveBoundsPartII

This file documents the status of the EffectiveBoundsPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 2 and 3 are done. Couveignes's explicit model theorem is proved, but only under one hypothesis: that the universal first-jet matrix has a nonzero maximal minor. That hypothesis is the remaining gap in both Layer 1 and Layer 4. In Layer 5 the parameter choice and the coefficient box are in place. The logarithmic models, the field-class count and the count by discriminant have not been begun.

### Named results

- **Couveignes's explicit model theorem, conditionally.** Suppose some maximal minor of the universal first-jet matrix in degree d at n points is nonzero. Then K has a small model in r variables of degree at most d, with coefficients bounded by the roadmap's B(n,r,d,δ) ([`hasBoundedModel_explicitCoefficientBound_of_selectedMinor_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/SmallModel.html#TauCeti.NumberField.hasBoundedModel_explicitCoefficientBound_of_selectedMinor_ne_zero)).
- **Small models from well-poised tuples.** Let κ be a tuple of algebraic integers with houses at most C ≥ 1 whose conjugates are well poised in degree d. Then κ yields a small model with coefficients at most √M·C^d. This statement needs no hypothesis on the minor ([`hasBoundedModel_of_wellPoised`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/SmallModel.html#TauCeti.NumberField.hasBoundedModel_of_wellPoised)).
- **Short equations with a nonzero Jacobian.** For the same κ there are r integer polynomials of degree at most d, with coefficients at most √M·C^d, that vanish at κ. Their Jacobian determinant is nonzero at κ under every embedding. This is the output of Layer 3 ([`exists_aeval_eq_zero_aeval_jacobian_ne_zero_abs_coeff_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/ShortRelations.html#TauCeti.NumberField.exists_aeval_eq_zero_aeval_jacobian_ne_zero_abs_coeff_le)).
- **Couveignes's short rational basis.** Every number field has a ℚ-basis of algebraic integers whose houses are at most δ². Nothing says that this basis spans the ring of integers ([`exists_basis_isIntegral_house_le_rootDiscr_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/ShortBasis.html#TauCeti.NumberField.exists_basis_isIntegral_house_le_rootDiscr_sq)).
- **Covolume of the relation lattice.** For κ as above, the integer relations of degree at most d have covolume at most √((M C^(2d))ⁿ)/√|disc K| ([`covolume_intLattice_monomialRelations_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/MonomialRelations.html#TauCeti.NumberField.covolume_intLattice_monomialRelations_le)).

### Notable definitions and infrastructure

- **Small models** ([`HasBoundedModel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/SmallModel.html#TauCeti.NumberField.HasBoundedModel)) are the roadmap's model predicate. A small model is an integral tuple κ that generates K, together with a square integer system that vanishes at κ with nonzero Jacobian, and a compatible surjection from the Jacobian-open algebra onto K. The surjection [follows from the other conditions](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/SmallModel.html#TauCeti.NumberField.hasBoundedModel_iff), and the predicate is invariant under isomorphism of fields. The logarithmic models and the counts will be stated in terms of it.
- **The Jacobian-open algebra** ([`JacobianOpenAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.JacobianOpenAlgebra)) is étale for every square system. Its maps to an algebra are exactly the points where the equations vanish and the Jacobian is a unit, which makes K one of its field factors.
- **The least central-binomial rank** ([`Nat.centralBinomialRank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank)) is the parameter r(n). It is [at most 3 log n from n = 73 on](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank_le_three_mul_log), which is the input §5.2 needs.

### Roadmap coverage

- **Done.** Layer 0 (§§0.3–0.5) and Layer 2 (§§2.1–2.5) are done. Layer 3 is done too: §§3.1–3.2 use sup norms in place of Euclidean norms, and §3.3, the surjectivity of gradients on the relation space, is now proved at well-poised points.
- **Layer 1, partial.** §§1.1 and 1.3 are done. §1.2 is proved only under the hypothesis that the universal first-jet matrix has a nonzero minor.
- **Layer 4, partial.** §4.1 is done. §4.2 has its predicate, its explicit bound B and the headline theorem, but the headline depends on the same minor hypothesis.
- **Layer 5, partial.** §§5.1, 5.3 and 5.4 are done; §§5.2, 5.5 and 5.6 have not been begun.

## The frontier

- **The nonzero universal first-jet minor.** For d ≥ 5 and M ≥ n(r+1), the result needed is that some maximal minor of the universal first-jet matrix is nonzero (GenericDoublePointInterpolation §5.3). The index has the [selected minor](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation/UniversalMinor.html#TauCeti.selectedMinor), its degree bounds, bounded integer specialisation and the well-poised principal open set. It has no theorem that the minor is nonzero. Proving one makes §1.2 and §4.2 unconditional at once.
- **Logarithmic models (§5.2).** What remains is an estimate showing that B is at most (nδ)^(Q₀ log n) when r = d = r(n), using the central-binomial bounds above. The estimate can be proved now. The headline then follows from the model theorem, with the minor hypothesis until that is discharged.
- **Isolated points and the field-class count (§5.5).** This needs the bound d^r on isolated affine zeros, derived from the projective Bézout inequality of SchemeAndStackFoundations. The index has neither that bound nor the Jacobian-open point bound.
- **The count by discriminant (§5.6).** This waits on §§5.2 and 5.5.
