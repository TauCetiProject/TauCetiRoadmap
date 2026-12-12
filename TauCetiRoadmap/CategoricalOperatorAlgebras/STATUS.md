<!--tauceti-status:v1 {"roadmap":"CategoricalOperatorAlgebras","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
# Status: CategoricalOperatorAlgebras

This file documents the status of the CategoricalOperatorAlgebras roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The C* half of CA1a is nearly complete. It has the C*-category interface, Hom-space analysis, orthogonal sums, unitary splittings with the dagger Karoubi completion, and Hilbert spaces and Hilbert C*-modules as examples. Linking algebras and everything on W*-categories are still open. CA2a has its first dagger-monoidal interfaces. CA1b, CA2b and CA3–CA10 have not begun.

### Named results

- **Endomorphism algebras are C*-algebras.** In any C*-category, [End X is a unital C*-algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#CategoryTheory.End.instCStarAlgebra) with the dagger as its star. Its positive cone is [exactly the composites f†f](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#CategoryTheory.End.nonneg_iff).
- **Automatic contractivity of dagger functors.** A complex linear dagger functor between C*-categories [does not increase norms](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Functor.html#CategoryTheory.Functor.norm_map_le), and it is [isometric when faithful](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Functor.html#CategoryTheory.Functor.norm_map).
- **Idempotent completeness is unitary splitting.** Every idempotent is [similar to its range projection](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Idempotent.html#TauCeti.CStarCategory.exists_iso_inv_comp_idempotentRangeProjection_comp_hom_eq). It follows that [a C*-category is idempotent complete exactly when every self-adjoint idempotent splits through an isometry](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Idempotent.html#TauCeti.CStarCategory.isIdempotentComplete_iff).
- **Orthogonal sums are biproducts.** A finite biproduct can be [orthogonalized](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#CategoryTheory.Limits.Bicone.orthogonalize) by a positive square root. Hence [a C*-category has finite orthogonal sums exactly when it has finite biproducts](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#TauCeti.CStarCategory.hasFiniteOrthogonalBiproducts_iff).
- **Hilbert C*-modules form a C*-category.** With adjointable operators, operator norms and adjoints, [Hilbert C*-modules satisfy the C*-category axioms](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category.html#TauCeti.HilbertModuleCat.instCStarCategory). This extends the earlier [Hilbert-space example](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Category.html#TauCeti.HilbertCat.instCStarCategoryComplex).

### Notable definitions and infrastructure

- **[C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#TauCeti.CStarCategory)** on Mathlib's native `Preadditive` and `Linear ℂ` carriers, with the Hom norms taken as parameters. Each Hom space X ⟶ Y is also [a right Hilbert module over End X](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/HilbertModule.html#TauCeti.CStarCategory.instCStarModule), so Hilbert-module tools apply to morphisms directly.
- **The [dagger Karoubi envelope](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi)** keeps only the self-adjoint idempotents. For a C*-category it is [again a C*-category](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Karoubi.html#TauCeti.DaggerKaroubi.instCStarCategory) and is [equivalent to `Karoubi`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Karoubi.html#TauCeti.CStarCategory.daggerKaroubiEquivalence). Dagger functors [extend to it](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi.lift) [uniquely up to unitary isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi.liftUnique). This is the splitting half of the finite unitary Cauchy completion.
- **[Dagger monoidal categories](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Monoidal.html#TauCeti.DaggerMonoidalCategory)** have unitary associators and unitors. They come with a category of [dagger tensor functors](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Monoidal.html#TauCeti.DaggerTensorFunctor) whose [unitary arrows are the unitary monoidal natural isomorphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Monoidal.html#TauCeti.DaggerTensorFunctor.isUnitary_iff_isUnitary_app). This is the vocabulary in which CA2a's duality theorem is stated.

### Roadmap coverage

**CA1a is partial.** Done:
- the dagger and C*-axioms and End X as a C*-algebra;
- norms of identities and zero objects;
- Cauchy–Schwarz and polarization;
- closed kernels, and contractivity and isometry of dagger functors;
- finite orthogonal sums and their comparison with biproducts;
- similarity of idempotents to range projections;
- unitary splittings, and the dagger Karoubi completion with its universal property;
- finite-dimensional and general Hilbert spaces;
- Hilbert C*-modules as a C*-category, with the zero module as zero object.

Not done:
- finite linking algebras;
- a completion that adjoins orthogonal sums;
- for Hilbert C*-modules, direct sums as orthogonal sums and the compact operators as a closed ideal;
- all of the W* theory.

**CA2a is partial.** It has dagger monoidal structure, unitary monoidal functors and their natural isomorphisms. It does not yet have the tensor norm laws, conjugate equations, standard solutions, unitary dual functors, pseudounitarity or the grading groupoid.

**Untouched:** CA1b, CA2b and CA3–CA10.

## The frontier

- **Finishing the Hilbert C*-module example.** Show that Hilbert-module direct sums are the finite orthogonal sums. Show that the compact operators K_B(E,F) form a closed two-sided ideal. Identify the linking algebra L_B(E⊕B). This draws on HilbertModules H2–H3.
- **Finite linking algebras.** Build linking algebras for lists of objects with matrix positivity, and recover the Hom norm and positivity from two-object corners. The CA1a W* criterion is stated through these.
- **Finite unitary Cauchy completion.** The splitting half exists. What remains is the additive part that adjoins orthogonal sums, and the combined universal property for linear dagger functors.
- **Unitary duality (CA2a).** Next come the tensor norm laws, solutions of the conjugate equations with standard and balanced choices, and unitary dual functors. Penneys' bijection between pseudounitary pivotal structures and unitary dual functors sits beyond these.
- **W*-categories.** These need dual Hom spaces with weak-* continuous composition and dagger, preduals, normal functors and W*-Cauchy completion. They depend on VonNeumannAlgebras V4 and on linking algebras.
