<!--tauceti-status:v1 {"roadmap":"CategoricalOperatorAlgebras","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
# Status: CategoricalOperatorAlgebras

This file documents the status of the CategoricalOperatorAlgebras roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** CA1a's C* half is complete except for the linking algebra L_B(E⊕B) of a Hilbert module. Its W*-category half has not begun. CA2a is partial: standard solutions exist, are unique and give a canonical trace, and unitary dual functors induce a pivotal structure with positive dimensions. Balanced solutions, the self-duality sign theory, pseudounitarity and Penneys' Theorem A are missing. CA3 is partial, with Q-systems, Frobenius bimodules and the balanced projector in place but no QSys(C). CA1b, CA2b, CA2e and CA4–CA10 have not begun.

### Named results

- **Existence of standard solutions**: in a C*-tensor category with unitary splittings whose unit has scalar endomorphisms, [every object with a right dual has a standard solution of the conjugate equations](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Existence.html#CategoryTheory.ExactPairing.exists_isStandard). These solutions are [exactly the unitary transports of any one of them](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.IsStandard.isStandard_iff_isUnitary_rightDualIso_hom).
- **The canonical trace and intrinsic dimension**: closing with a standard solution gives [a faithful positive trace on End X](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Trace.html#CategoryTheory.ExactPairing.IsStandard.trace). It is tracial and multiplicative. Intrinsic dimension is [multiplicative](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Existence.html#TauCeti.intrinsicDimension_tensor) and [additive](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Existence.html#CategoryTheory.Limits.Bicone.IsBilimit.intrinsicDimension_pt_eq_sum_of_hasUnitarySplittings).
- **Schur's lemma and the matrix decomposition**: with unitary splittings, an object with finite-dimensional endomorphisms [is simple exactly when its endomorphisms are scalars](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Simple.html#TauCeti.CStarCategory.simple_iff_bijective_algebraMap), and [its endomorphism algebra is a product of matrix algebras](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Simple/EndMatrix.html#TauCeti.CStarCategory.exists_nonempty_end_starAlgEquiv_pi_cstarMatrix).
- **The finite unitary completion criterion**: [a C*-category is equivalent to its finite unitary completion exactly when it has finite orthogonal sums and unitary splittings](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Completion.html#TauCeti.CStarCategory.isEquivalence_finiteUnitaryCompletion_embedding_iff).
- **The balanced projector computes the relative tensor product**: for Frobenius bimodules over a Q-system, the range of any unitary splitting of [the balanced projector](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Bimod.html#Bimod.balancedProjector) is [uniquely isomorphic to the coequalizer underlying Mathlib's `Bimod.tensorBimod`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Bimod.html#Bimod.isoTensorBimodXOfBalancedProjector).

### Notable definitions and infrastructure

- **[C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#TauCeti.CStarCategory)** rest on Mathlib's linear categories, and every End X is a C*-algebra. Their examples are Hilbert spaces, Hilbert C*-modules, and finite-dimensional Hilbert spaces as a [rigid category with standard duality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Category/Rigid.html#TauCeti.FDHilbertCat.isStandard_exactPairing).
- **[Unitary dual functors](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/UnitaryDual.html#TauCeti.IsUnitaryDualFunctor)** induce a pivotal structure with unitary components and [strictly positive dimensions](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/UnitaryDualTrace.html#TauCeti.leftDim_pivotalCategoryOfUnitaryDual_pos). With [spherical functionals](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Spherical/Functional.html#TauCeti.IsSphericalFunctional), they prepare the pseudounitarity targets.
- **[Q-systems](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Basic.html#TauCeti.IsQSystem) and [dagger Frobenius bimodules](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Bimod.html#TauCeti.DaggerFrobeniusBimod)** form the CA3 carrier. Connected Q-systems are standard, and rescaling by √d is [an equivalence between the unit-isometric and the standard separable normalizations](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/QSystem/Normalization.html#TauCeti.DaggerFrobenius.normalizationEquivalence), which the CA4 comparison needs.

### Roadmap coverage

- **CA1a: partial.** Its C* part is done: axioms, Hom-space analysis, orthogonal sums, unitary splittings, the dagger Karoubi envelope, the finite unitary completion, finite linking algebras, semisimple decomposition, and the Hilbert-space and Hilbert-module examples with the compact ideal. Missing are the linking algebra L_B(E⊕B) and all W*-category theory. Of the latter, only analytic groundwork has landed, for example that [a W*-algebra has a predual](https://taucetiproject.org/docs/TauCeti/Analysis/VonNeumannAlgebra/Predual.html#WStarAlgebra.exists_isPredual).
- **CA2a: partial.** It has dagger tensor structure and norm laws, the existence, uniqueness and compatibilities of standard solutions, the canonical trace, intrinsic dimension, signed self-dualities, unitary dual functors with positive pivotal dimensions, and spherical functionals. It lacks:
  - balanced solutions, and a proof that standard solutions form a unitary dual functor;
  - the bi-involution;
  - ε = ν₂ and the tensor sign law;
  - the universal grading groupoid, pseudounitarity and Theorem A.
- **CA3: partial.** It has the one-object definitions, morphisms, rescalings and the normalization equivalence, as well as Frobenius bimodules and the balanced projector with its splitting and Mathlib comparison. It lacks:
  - the actions, unitors and associators on the range, and QSys(C) with its comparison to `Bimod.monBicategory`;
  - splitting and Q-system completeness;
  - realization, and the subfactor Q-system.
- **Untouched:** CA1b, CA2b, CA2e and CA4–CA10. For CA2e, only the C*-structure on full subcategories it consumes exists.

## The frontier

- **Unitary dual functors from standard solutions (CA2a).** Standard solutions now exist for every dualizable object. The remaining step is to show that a choice of them forms a unitary dual functor, and to prove Penneys' positivity, invertibility and uniqueness for balanced solutions.
- **QSys(C) (CA3).** The balanced projector, its unitary splitting and the comparison with Mathlib's coequalizer are in place. Next come the bimodule actions on the range, the unitors and associators and their coherence, and the pseudofunctor to `Bimod.monBicategory`. The bicategorical form waits on CA1b.
- **Signs of self-duality (CA2a).** [Signed self-dualities](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/SelfDuality.html#CategoryTheory.Iso.IsSignedSelfDuality) and the sign −1 example on ℂ² exist. What remains is ε = ν₂ on simple self-dual objects and the tensor sign law under a unitary symmetric braiding.
- **Pseudounitarity and Penneys' Theorem A (CA2a).** Positive dimensions are in, but nothing yet defines pseudounitarity or the universal grading groupoid.
- **The Hilbert-module linking algebra and W*-categories (CA1a).** L_B(E⊕B) draws on HilbertModules H3. The W* theory waits on VonNeumannAlgebras V4.
