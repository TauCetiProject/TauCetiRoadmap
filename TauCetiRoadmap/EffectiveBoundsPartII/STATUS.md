<!--tauceti-status:v1 {"roadmap":"EffectiveBoundsPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"§1.2 holds only assuming a nonzero maximal minor of the universal first-jet matrix (GenericDoublePointInterpolation §5.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.3 gradient surjectivity on the relation space of kappa, then applying the common-minor theorem to the retained short equations","state":"partial"},{"id":"Layer 4","remaining":"the explicit small model theorem (§4.2) and its model predicate","state":"partial"},{"id":"Layer 5","remaining":"logarithmic models (§5.2), isolated-point bound and field-class count (§5.5), discriminant count (§5.6)","state":"partial"}],"readme_sha":"739c0691276f1e204fa8467322b1a57c212f27acc2a7f84acccef7a11ff69f8a","roadmap":"EffectiveBoundsPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: EffectiveBoundsPartII

This file documents the status of the EffectiveBoundsPartII roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 2 are done. Short rational bases exist, and the relation lattice of a bounded tuple κ is built with its covolume bound. Couveignes's short equations are proved for any such tuple. Every other layer is partial. The chain to an explicit model is broken in two places: the bounded first-jet tuple still assumes a nonzero universal minor, and gradient surjectivity on the relation space is missing. None of the main theorems, including the explicit model theorem, the logarithmic models and the field count, is proved.

### Named results

- **Couveignes's short rational basis** — every number field K has a ℚ-basis of algebraic integers whose houses are at most δ²; nothing says that it spans the ring of integers ([`exists_basis_isIntegral_house_le_rootDiscr_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/ShortBasis.html#TauCeti.NumberField.exists_basis_isIntegral_house_le_rootDiscr_sq)).
- **Couveignes's short equations** — if κ has houses at most C ≥ 1 and its degree-d polynomial values exhaust K, then ℓ+1−n independent integer polynomials of degree at most d vanish at κ, with every coefficient at most √M·C^d. This is sharper than the roadmap's bound by the factor ℓ^(ℓ/(2n)), because relations are measured by their largest coefficient ([`exists_linearIndependent_aeval_eq_zero_abs_coeff_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/ShortRelations.html#TauCeti.NumberField.exists_linearIndependent_aeval_eq_zero_abs_coeff_le)).
- **Covolume of the relation lattice of κ** — for the same κ, the integer polynomial relations of degree at most d have covolume at most √((M C^(2d))ⁿ)/√|disc K| ([`covolume_intLattice_monomialRelations_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/MonomialRelations.html#TauCeti.NumberField.covolume_intLattice_monomialRelations_le)).
- **Bounded first-jet parameters, conditionally** — if the universal first-jet matrix has a nonzero maximal minor, a short integral basis and parameters at most n(r+1)d give a tuple with distinct, well-poised conjugates and houses at most n²(r+1)dδ² ([`exists_bounded_firstJet_parameters_of_selectedMinor_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/WellPoisedParameters.html#TauCeti.NumberField.exists_bounded_firstJet_parameters_of_selectedMinor_ne_zero)).
- **A common nonzero Jacobian minor** — if a subspace of codimension less than n maps onto the joint gradients of some equations at all conjugates, then some r of the equations have a Jacobian determinant that is nonzero in K, and hence nonzero at every embedding ([`exists_aeval_jacobian_comp_ne_zero_of_rank_quotient_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/JacobianMinor.html#TauCeti.NumberField.exists_aeval_jacobian_comp_ne_zero_of_rank_quotient_lt)).

### Notable definitions and infrastructure

- **The Jacobian-open algebra** ([`JacobianOpenAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.JacobianOpenAlgebra)) is [étale for every square system](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.JacobianOpenAlgebra.etale). Its maps to an algebra are exactly the points where the equations vanish and the Jacobian is a unit. It supplies the component statement of the model theorem.
- **The relation space of a tuple** ([`monomialRelations`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/MonomialRelations.html#TauCeti.NumberField.monomialRelations)) has dimension M−n. Its integer points are exactly the polynomials vanishing at κ, and they [span the polynomials vanishing at every conjugate](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/MonomialRelations.html#TauCeti.NumberField.span_intPoints_monomialRelations_eq_ker). This is the identification that gradient surjectivity will use.
- **The least central-binomial rank** ([`Nat.centralBinomialRank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank)) is the parameter r(n). It is [at most 3 log n from n = 73 on](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank_le_three_mul_log).

### Roadmap coverage

- **Done.** Layer 0 (§§0.3–0.5). Layer 2: the relation lattice of κ (§2.1), the minor-gcd and Gram–discriminant identities (§§2.2–2.3), the monomial house bound (§2.4) and the covolume bound (§2.5).
- **Layer 1, partial.** §§1.1 and 1.3 are done. §1.2 is proved only under the hypothesis of a nonzero universal first-jet minor.
- **Layer 3, partial.** §§3.1–3.2 are done, with sup norms in place of Euclidean norms, and §§3.4–3.5 are done in general form. §3.3, the surjectivity of gradients on the relation space of κ, is not stated.
- **Layer 4, partial.** §4.1 is done; the explicit model theorem (§4.2) is not.
- **Layer 5, partial.** §§5.1, 5.3 and 5.4 are done; §§5.2, 5.5 and 5.6 are not begun.

## The frontier

- **The nonzero universal first-jet minor.** For d ≥ 5 and M ≥ n(r+1), the result needed is that some maximal minor of the universal first-jet matrix is nonzero (GenericDoublePointInterpolation §5.3). The index has the minor, its degree bounds and bounded integer specialisation, but no such nonvanishing theorem. Proving it discharges the hypothesis of §1.2 outright.
- **Gradient surjectivity on the relation space (§3.3).** Combine the complex-span identification above with the [first-jet kernel splitting](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/JetInterpolation.html#TauCeti.firstJetMap_surjective_iff) to make the derivative map from L_ℂ onto Π_τ ℂ^r. Then feed the retained short equations into the common-minor theorem.
- **The explicit model theorem (§4.2).** No model predicate or headline theorem exists yet. Once the two items above are in place, this is assembly. The roadmap's bound B follows from the sharper √M·C^d, since it only adds the factor ℓ^(ℓ/(2n)) ≥ 1.
- **Counting (§§5.5, 5.6).** The field-class count needs the bound d^r on isolated affine points, via the projective Bézout inequality from SchemeAndStackFoundations. The index has no such bound.
- **Logarithmic models (§5.2).** This waits on §4.2 and then is an estimate with r = d = r(n).
