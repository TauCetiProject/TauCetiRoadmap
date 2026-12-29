<!--tauceti-status:v1 {"roadmap":"CategoricalOperatorAlgebras","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
# Status: CategoricalOperatorAlgebras

This file documents the status of the CategoricalOperatorAlgebras roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** CA1a's C* half is complete apart from the linking algebra L_B(E⊕B) of a Hilbert module, and its W*-category half has not begun. CA2a is partial: it now has standard solutions with a canonical trace, unitary dual functors and the pivotal structure they induce, but no balanced solutions, no self-duality sign theory and no pseudounitarity. CA3 has begun with Q-systems in a C*-tensor category. CA1b, CA2b and CA4–CA10 have not begun.

### Named results

- **The finite unitary completion criterion**: [a C*-category is equivalent to its finite unitary completion through the canonical embedding exactly when it has finite orthogonal sums and unitary splittings](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Completion.html#TauCeti.CStarCategory.isEquivalence_finiteUnitaryCompletion_embedding_iff). Additive dagger extensions to the completion are related by [a unique compatible unitary isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Completion.html#TauCeti.FiniteUnitaryCompletion.existsUnique_unitaryIso).
- **Schur's lemma and semisimplicity**: in a C*-category with unitary splittings, an object with finite-dimensional endomorphisms [is simple exactly when its endomorphisms are scalars](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Simple.html#TauCeti.CStarCategory.simple_iff_bijective_algebraMap), and every such object [is a finite orthogonal sum of objects with scalar endomorphisms](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Simple.html#TauCeti.CStarCategory.exists_isOrthogonalSum).
- **Uniqueness of standard solutions**: the standard solutions of the conjugate equations for an object are [exactly the unitary transports of any one of them](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.IsStandard.isStandard_iff_isUnitary_rightDualIso_hom). Over scalar endomorphisms, any solution [rescales to a standard one](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.exists_pos_isStandard_rescale), and standardness passes to tensor products, [subobjects](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Retract.html#CategoryTheory.ExactPairing.IsStandard.exists_isStandard_ofRetract) and [finite orthogonal sums](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard/Biproduct.html#CategoryTheory.ExactPairing.exists_isStandard_of_isBilimit).
- **The canonical trace**: closing with a standard solution gives [a faithful positive functional on End X](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Trace.html#CategoryTheory.ExactPairing.IsStandard.trace). It does not depend on the solution, it is [tracial across objects](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Trace.html#CategoryTheory.ExactPairing.IsStandard.trace_comp_comm), and it is [multiplicative on tensor products](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Trace.html#CategoryTheory.ExactPairing.IsStandard.trace_tensor_tensorHom).
- **The pivotal structure of a unitary dual functor**: [it has unitary components X ≅ Xᘁᘁ](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/UnitaryDual.html#TauCeti.isUnitary_daggerPivotalIsoApp_hom). Its traces are the closures with the chosen evaluation and coevaluation, and the chosen pairing is [standard exactly when the left and right traces agree](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/UnitaryDual.html#TauCeti.isStandard_iff_leftTrace_eq_rightTrace_pivotalCategoryOfUnitaryDual).

### Notable definitions and infrastructure

- **[C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#TauCeti.CStarCategory)** rest on Mathlib's linear categories. Each End X is a C*-algebra and each Hom space is a Hilbert module over it. Hilbert spaces and [Hilbert C*-modules](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category/Basic.html#TauCeti.HilbertModuleCat.instCStarCategory) are the standard examples.
- **[Unitary dual functors](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/UnitaryDual.html#TauCeti.IsUnitaryDualFunctor)** are chosen right duals for which mates commute with the dagger and the tensor comparisons are unitary. They feed [the induced pivotal structure](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/UnitaryDual.html#TauCeti.pivotalCategoryOfUnitaryDual), and through it the Frobenius–Schur and pseudounitarity targets.
- **[Q-systems](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Basic.html#TauCeti.IsQSystem)** are monoid objects satisfying the dagger Frobenius equations and mm† = 1. In a C*-tensor category, [the Frobenius equations follow from mm† = 1](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/QSystem.html#TauCeti.CStarCategory.isQSystem_iff). An exact pairing with ev ev† = 1 [yields the Q-system X ⊗ Y](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/QSystem/Pairing.html#CategoryTheory.ExactPairing.isQSystem_monObj).

### Roadmap coverage

**CA1a is partial.** Its C* part is done: the axioms and Hom-space analysis, orthogonal sums and unitary splittings, the dagger Karoubi envelope and the finite unitary completion, finite linking algebras with matrix positivity, semisimple decomposition, and Hilbert spaces and Hilbert C*-modules with direct sums and the compact ideal. Two things remain: the Hilbert-module linking algebra L_B(E⊕B), and all W*-category theory.

**CA2a is partial.** It has dagger monoidal categories and tensor functors, the tensor norm laws, standard solutions with their compatibilities, uniqueness and canonical trace, intrinsic dimension, signed cups, and unitary dual functors with their induced pivotal structure. It lacks balanced solutions, a proof that standard solutions give a unitary dual functor, the sign identification ε = ν₂, the tensor sign law, the universal grading groupoid, pseudounitarity and Penneys' Theorem A.

**CA3 is partial.** It has the one-object definitions, morphisms, equivalences and rescaling conventions. It does not have Frobenius bimodules, the balanced tensor product, QSys(C) or splitting.

**Untouched:** CA1b, CA2b and CA4–CA10.

## The frontier

- **Unitary dual functors from standard solutions (CA2a).** The orthogonal decomposition into simples and standard solutions for sums and subobjects are now in place. What remains is to show that a choice of standard solutions forms a unitary dual functor, and to build balanced solutions with Penneys' positivity, invertibility and uniqueness statements. The bi-involution is not yet stated.
- **Signs of self-duality (CA2a).** The induced pivotal structure, the prerequisite for both results, now exists. What remains is the equality ε = ν₂ on simple self-dual objects and the tensor sign law under a unitary symmetric braiding.
- **Q-system bimodules (CA3).** Next are unital Frobenius bimodules, the balanced projector and its unitary splitting, and QSys(C) with its comparison to Mathlib's `Bimod.monBicategory`. The bicategorical form waits on CA1b.
- **Pseudounitarity and Penneys' Theorem A (CA2a).** The universal grading groupoid and the bijections between pseudounitary pivotal structures, unitary dual functors and positive characters have not been started.
- **The Hilbert-module linking algebra and W*-categories (CA1a).** The compact ideal exists. Identifying L_B(E⊕B) draws on HilbertModules H3, and the W* theory waits on VonNeumannAlgebras V4.
