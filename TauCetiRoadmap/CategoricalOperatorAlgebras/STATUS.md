<!--tauceti-status:v1 {"roadmap":"CategoricalOperatorAlgebras","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
# Status: CategoricalOperatorAlgebras

This file documents the status of the CategoricalOperatorAlgebras roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The C* half of CA1a is now complete apart from the linking algebra L_B(E⊕B) of a Hilbert module. That half includes the finite unitary Cauchy completion and finite linking algebras. All of the W*-category theory is still missing. CA2a is partial: it has dagger monoidal structure, the tensor norm laws, standard solutions and intrinsic dimension, but no unitary dual functors and no pseudounitarity theory. CA1b, CA2b and CA3–CA10 have not begun.

### Named results

- **The finite unitary completion criterion** — [a C*-category is equivalent to its finite unitary completion through the canonical embedding exactly when it has finite orthogonal sums and unitary splittings](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Completion.html#TauCeti.CStarCategory.isEquivalence_finiteUnitaryCompletion_embedding_iff). Additive dagger extensions of a functor to the completion are related by [a unique compatible unitary isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Completion.html#TauCeti.FiniteUnitaryCompletion.existsUnique_unitaryIso).
- **Matrix positivity** — in the linking algebra End M of a finite family of objects, [an element is positive exactly when its action on the columns over every object is positive](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Mat.html#CategoryTheory.Mat_.nonneg_iff_forall_columnRep_nonneg). Since [a matrix unit has the norm of its entry](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Mat.html#CategoryTheory.Mat_.norm_single), the corners recover the Hom norms.
- **Idempotent completeness is unitary splitting** — [a C*-category is idempotent complete exactly when every self-adjoint idempotent splits through an isometry](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Idempotent.html#TauCeti.CStarCategory.isIdempotentComplete_iff), because every idempotent is similar to its range projection.
- **Orthogonal sums are biproducts** — a finite biproduct can be [orthogonalized](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#CategoryTheory.Limits.Bicone.orthogonalize) by a positive square root, so [a C*-category has finite orthogonal sums exactly when it has finite biproducts](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#TauCeti.CStarCategory.hasFiniteOrthogonalBiproducts_iff).
- **Uniqueness of standard solutions** — for an object with scalar endomorphisms, any solution of the conjugate equations [rescales to a standard one](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.exists_pos_isStandard_rescale) when the unit also has scalar endomorphisms. [Two standard solutions differ by a unitary](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.IsStandard.isUnitary_rightDualIso_hom).

### Notable definitions and infrastructure

- **[C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#TauCeti.CStarCategory)** are built on Mathlib's native `Preadditive` and `Linear ℂ` carriers. In a C*-category, [each End X is a unital C*-algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#CategoryTheory.End.instCStarAlgebra), and [each Hom space X ⟶ Y is a right Hilbert module over End X](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/HilbertModule.html#TauCeti.CStarCategory.instCStarModule). [Matrix categories are again C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Mat.html#CategoryTheory.Mat_.instCStarCategory).
- **[The finite unitary completion](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Completion.html#TauCeti.FiniteUnitaryCompletion)** consists of formal projection ranges in finite families of objects. It combines the dagger Karoubi envelope, which [has its own unitary universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi.liftUnique), with orthogonal sums.
- **Hilbert C*-modules as a C*-category.** With adjointable operators, [Hilbert C*-modules form a C*-category](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category/Basic.html#TauCeti.HilbertModuleCat.instCStarCategory). Its [module-compact operators form a dagger-closed two-sided ideal with norm-closed components](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category/Compact.html#TauCeti.HilbertModuleCat.compactIdeal).

### Roadmap coverage

**CA1a is partial.** The C* part is done:
- the dagger and C*-axioms;
- the Hom-space analysis;
- finite orthogonal sums and unitary splittings;
- the dagger Karoubi envelope and the finite unitary completion, with their universal properties;
- finite linking algebras with matrix positivity and corner norms;
- Hilbert spaces, and Hilbert C*-modules with the zero module, direct sums and the compact ideal.

Two parts remain:
- the linking algebra L_B(E⊕B) of a Hilbert module, containing K_B(E⊕B) as a closed ideal;
- everything on W*-categories.

**CA2a is partial.** It has the following:
- dagger monoidal categories and dagger tensor functors;
- the tensor norm laws;
- standard solutions and their uniqueness for objects with scalar endomorphisms;
- [intrinsic dimension](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Dimension.html#TauCeti.intrinsicDimension), which is [submultiplicative](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Dimension.html#TauCeti.intrinsicDimension_tensor_le) and [bounds the Hilbert dimension under a unitary fiber functor](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Category/Dimension.html#CategoryTheory.Functor.finrank_obj_le_intrinsicDimension);
- signed cups, whose sign on a simple self-dual object does not depend on the cup.

It still lacks the following:
- balanced solutions;
- unitary dual functors and their induced pivotal structure;
- the identification of the sign with ν₂;
- the tensor sign law;
- pseudounitarity and Penneys' Theorem A.

**Untouched:** CA1b, CA2b and CA3–CA10.

## The frontier

- **The Hilbert-module linking algebra (CA1a).** The compact ideal is in place. What remains is to identify the linking algebra of the pair (E, B) with L_B(E⊕B) and to show that it contains K_B(E⊕B) as a closed ideal. This draws on HilbertModules H3.
- **Unitary dual functors (CA2a).** Next come balanced solutions for finite orthogonal sums, unitary dual functors, the pivotal structure they induce, and positivity of its traces and dimensions.
- **Signs of self-duality.** The independence of the sign is proved. Two things remain: the equality of the sign with the Frobenius–Schur indicator ν₂, and the tensor sign law under a unitary symmetric braiding. Both need the induced pivotal structure above.
- **W*-categories.** Weak-* Hom spaces, the linking-algebra W* criterion, preduals, normal functors, infinite orthogonal sums and the W*-Cauchy completion all remain. Finite linking algebras now exist, so the remaining prerequisite is VonNeumannAlgebras V4.
- **Analytic bicategories (CA1b).** Not begun. It consumes the interior tensor product and imprimitivity bimodules of HilbertModules H3, and Subfactors Layer 1.
