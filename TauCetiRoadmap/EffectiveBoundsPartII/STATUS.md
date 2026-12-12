<!--tauceti-status:v1 {"roadmap":"EffectiveBoundsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"bounded first-jet generators (1.2): integer parameters in [0,D] with the conjugate first-jet map onto","state":"partial"},{"id":"Layer 2","remaining":"monomial-value height bound (2.4) and specialising the general covolume bound to the relation lattice of kappa","state":"partial"},{"id":"Layer 3","remaining":"Minkowski choice of short relations, truncation to l+1-n of them, and gradient surjectivity on the relation space (3.1-3.3)","state":"partial"},{"id":"Layer 4","remaining":"the explicit small model theorem (4.2)","state":"partial"},{"id":"Layer 5","remaining":"logarithmic models (5.2), field-class count via isolated-point bound (5.5), discriminant count (5.6)","state":"partial"}],"readme_sha":"739c0691276f1e204fa8467322b1a57c212f27acc2a7f84acccef7a11ff69f8a","roadmap":"EffectiveBoundsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EffectiveBoundsPartII

This file documents the status of the EffectiveBoundsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done: every number field has a ℚ-basis of algebraic integers with houses at most δ². Layers 1 through 5 each have general-purpose pieces, proved for arbitrary families or systems. The specific bounded tuple κ and its short relations are not yet built, so none of the four main theorems is proved.

### Named results

- **Couveignes's short rational basis**: every number field K has a ℚ-basis of algebraic integers whose houses are at most δ². The members are ℤ-independent, but their ℤ-span need not be the ring of integers ([`exists_basis_isIntegral_house_le_rootDiscr_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/ShortBasis.html#TauCeti.NumberField.exists_basis_isIntegral_house_le_rootDiscr_sq); https://git.taucetiproject.org/taucetiproject/tauceti/pulls/1312).
- **Short independent integers from second Minkowski**: K contains n independent algebraic integers with nondecreasing houses, whose product of houses is at most √|disc K|, and the first ⌊n/2⌋+1 of them have house at most δ ([`exists_linearIndependent_house_le_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/ShortBasis.html#TauCeti.NumberField.exists_linearIndependent_house_le_rootDiscr)).
- **Products of large subspaces span**: if dim V + dim W exceeds dim D in a finite-dimensional division algebra D, then V·W = D ([`Submodule.mul_eq_top_of_finrank_lt_add`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/ProductSpan.html#Submodule.mul_eq_top_of_finrank_lt_add)).
- **Covolume of integer relations**: for a family of m algebraic integers that spans K and has conjugates bounded by H, the lattice of integer relations has covolume at most √((mH²)ⁿ)/√|disc K|. It rests on the exact formula √det(BBᵀ)/minor gcd ([`covolume_intLattice_ker_linearCombination_le_of_norm_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RelationLattice.html#TauCeti.NumberField.covolume_intLattice_ker_linearCombination_le_of_norm_le), [`Module.Basis.covolume_intLattice_ker_linearCombination`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RelationLattice.html#Module.Basis.covolume_intLattice_ker_linearCombination)).
- **A common nonzero Jacobian minor**: suppose a subspace of codimension less than n maps into the span of the joint gradients of some equations at a tuple in K, under a map onto the product over all conjugates. Then some r of those equations have a Jacobian determinant that is nonzero in K, and so nonzero at every conjugate ([`exists_aeval_jacobian_comp_ne_zero_of_rank_quotient_lt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CanonicalEmbedding/JacobianMinor.html#TauCeti.NumberField.exists_aeval_jacobian_comp_ne_zero_of_rank_quotient_lt)).

### Notable definitions and infrastructure

- **The Jacobian-open algebra** ([`JacobianOpenAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.JacobianOpenAlgebra)) is the quotient by a square system with the Jacobian inverted. It is [étale for every system](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/JacobianOpen.html#TauCeti.JacobianOpenAlgebra.etale). Its maps to an algebra correspond exactly to points where the equations vanish and the Jacobian is a unit. Together with the [idempotent splitting](https://taucetiproject.org/docs/TauCeti/RingTheory/Etale/Idempotent.html#TauCeti.Algebra.Etale.exists_isIdempotentElem_ker_eq_span) of surjections onto étale algebras, it supplies the component statement of the model theorem.
- **The least central-binomial rank** ([`Nat.centralBinomialRank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank)) is the parameter r(n). It comes with the [bound 3 log n from n = 73 on](https://taucetiproject.org/docs/TauCeti/NumberTheory/EffectiveBounds/CentralBinomialRank.html#Nat.centralBinomialRank_le_three_mul_log), and r(n) ≥ 5 exactly when n > 14.
- **The coefficient box** has [exactly (2C+1)^(|ι|·M) elements](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/CoefficientBox.html#TauCeti.MvPolynomial.ncard_coefficientBox), with real coefficient bounds reduced exactly to their floors.

### Roadmap coverage

Layer 0 is done; its headline §0.5 and the steps §§0.3–0.4 are proved. Layers 1 through 5 are all partial, each missing the step specific to κ:

- **Layer 1.** §1.1, the parameter family with its conjugate configuration equivalence and house bound, is in place. So is §1.3, the descent from onto first jets to rational evaluation onto K, but only with onto first jets as a hypothesis. §1.2, the bounded first-jet generators, is missing.
- **Layer 2.** §§2.2, 2.3 and 2.5 are proved for an arbitrary spanning family. The monomial-value height estimate of §2.4 and the specialisation to κ remain.
- **Layer 3.** The linear algebra of §§3.4–3.5 is done. §§3.1–3.3 are not: the Minkowski choice of short relations, the truncation, and surjectivity of the gradients on the relation space.
- **Layer 4.** §4.1 is in place for arbitrary square systems. The explicit model theorem of §4.2 is not.
- **Layer 5.** §§5.1, 5.3 and 5.4 are done. §§5.2, 5.5 and 5.6 are not begun.

## The frontier

- **Bounded first-jet generators (§1.2).** Needs a parameter matrix in {0,…,D}^(n×r) at which the degree-d first-jet map at the conjugates of κ is onto. It uses the nonzero maximal minor and degree bound of GenericDoublePointInterpolation §5.3 and grid non-vanishing; every later layer waits on it.
- **The relation lattice of κ (§§2.1, 2.4).** Apply the general covolume bound to the monomial values of κ, and prove that each monomial value is at most H₀ = C₀^d, which gives covol(L) ≤ G^(n/2)/√|disc K|.
- **Short relations and gradient surjectivity (§§3.1–3.3).** Second Minkowski on L in its own real span, via SuccessiveMinima. Then keep ℓ+1−n relations and show that the gradient map on L_ℂ is onto, which is the hypothesis the common-minor theorem needs.
- **The explicit model theorem (§4.2).** Assembly once the three items above exist; the étale component map is already available.
- **Counting (§§5.2, 5.5, 5.6).** The field-class count for bounded systems needs the isolated-point bound d^r, which comes from the projective Bézout inequality in SchemeAndStackFoundations. The logarithmic models and discriminant count then follow.
