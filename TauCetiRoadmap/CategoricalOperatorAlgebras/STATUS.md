<!--tauceti-status:v1 {"roadmap":"CategoricalOperatorAlgebras","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
# Status: CategoricalOperatorAlgebras

This file documents the status of the CategoricalOperatorAlgebras roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The C* half of CA1a is nearly complete. Linking algebras, the completion that adjoins orthogonal sums, and all of the W*-category theory are still missing. CA2a is partial: it has dagger monoidal structure, the tensor norm laws, standard solutions of the conjugate equations and signed self-duality cups, but no unitary dual functors and no pseudounitarity theory. CA1b, CA2b and CA3–CA10 have not begun.

### Named results

- **Endomorphism algebras are C*-algebras** — in any C*-category, [End X is a unital C*-algebra](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#CategoryTheory.End.instCStarAlgebra) with the dagger as its star, and its positive elements are [exactly the composites f†f](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#CategoryTheory.End.nonneg_iff).
- **Idempotent completeness is unitary splitting** — [a C*-category is idempotent complete exactly when every self-adjoint idempotent splits through an isometry](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Idempotent.html#TauCeti.CStarCategory.isIdempotentComplete_iff), because every idempotent is similar to its range projection.
- **Orthogonal sums are biproducts** — a finite biproduct can be [orthogonalized](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#CategoryTheory.Limits.Bicone.orthogonalize) by a positive square root, so [a C*-category has finite orthogonal sums exactly when it has finite biproducts](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Biproduct.html#TauCeti.CStarCategory.hasFiniteOrthogonalBiproducts_iff).
- **Uniqueness of standard solutions** — for an object with scalar endomorphisms, any solution of the conjugate equations [rescales to a standard one](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.exists_pos_isStandard_rescale) when the unit also has scalar endomorphisms, and [two standard solutions differ by a unitary](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Standard.html#CategoryTheory.ExactPairing.IsStandard.isUnitary_rightDualIso_hom).
- **Whiskering by a dualizable object is isometric** — over a tensor unit with scalar endomorphisms, tensoring with a nonzero object that has a right dual [preserves norms](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Monoidal.html#TauCeti.CStarCategory.norm_whiskerLeft). In general tensor products of arrows obey [the cross-norm bound](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Monoidal.html#TauCeti.CStarCategory.norm_tensorHom_le).

### Notable definitions and infrastructure

- **[C*-categories](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Basic.html#TauCeti.CStarCategory)** are built on Mathlib's native `Preadditive` and `Linear ℂ` carriers. Each Hom space X ⟶ Y is [a right Hilbert module over End X](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/HilbertModule.html#TauCeti.CStarCategory.instCStarModule), so Hilbert-module tools apply directly to morphisms.
- **The [dagger Karoubi envelope](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi)** keeps only the self-adjoint idempotents. For a C*-category it is [again a C*-category](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Category/Karoubi.html#TauCeti.DaggerKaroubi.instCStarCategory). Dagger functors extend to it [uniquely up to unitary isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/Karoubi.html#TauCeti.DaggerKaroubi.liftUnique).
- **Hilbert C*-modules as a C*-category.** With adjointable operators, [Hilbert C*-modules form a C*-category](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category/Basic.html#TauCeti.HilbertModuleCat.instCStarCategory) whose [finite orthogonal sums are the module direct sums](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Category/Biproduct.html#TauCeti.HilbertModuleCat.instHasFiniteOrthogonalBiproducts). Finite-dimensional Hilbert spaces also form [a dagger monoidal category](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Category/Monoidal.html#TauCeti.FDHilbertCat.instDaggerMonoidalCategory).

### Roadmap coverage

**CA1a is partial.** The following are done:
- the dagger and C*-axioms;
- Hom-space analysis: Cauchy–Schwarz, polarization, closed kernels, and contractive dagger functors that are isometric when faithful;
- finite orthogonal sums and unitary splittings;
- the dagger Karoubi completion with its universal property;
- Hilbert spaces, and Hilbert C*-modules with the zero module and direct sums.

The following remain:
- finite linking algebras;
- the additive completion that adjoins orthogonal sums, and the combined universal property;
- the compact operators as a closed ideal of the Hilbert-module category, and its linking algebra L_B(E⊕B);
- everything on W*-categories.

The compact operators already exist at the operator level, as [a two-sided ideal of the adjointable endomorphisms](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/Module/Adjointable/Compact.html#TauCeti.AdjointableMap.compactOperatorIdeal) that absorbs composition.

**CA2a is partial.** It has the following:
- dagger monoidal categories and dagger tensor functors;
- the tensor norm laws;
- standard solutions and their uniqueness, both for objects with scalar endomorphisms;
- [signed cups](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/SignedCup.html#TauCeti.IsSignedCup), whose sign on a simple self-dual object [does not depend on the cup](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Dagger/SignedCup.html#TauCeti.IsSignedCup.sign_eq_of_simple).

It still lacks the following:
- balanced solutions with their direct-sum, subobject and tensor compatibilities;
- unitary dual functors;
- the identification of the sign with the Frobenius–Schur indicator, and the tensor sign law;
- pseudounitarity, the grading groupoid and Penneys' Theorem A.

**Untouched:** CA1b, CA2b and CA3–CA10.

## The frontier

- **Unitary dual functors (CA2a).** Standard solutions exist for objects with scalar endomorphisms. Next come balanced solutions for finite orthogonal sums, unitary dual functors, the pivotal structure they induce, and positivity of its traces and dimensions.
- **Signs of self-duality.** Signed cups and the independence of the sign are in place. What remains is to prove that the sign equals the Frobenius–Schur indicator ν₂ and to establish the tensor sign law under a unitary symmetric braiding.
- **Finishing the Hilbert C*-module example.** The direct sums are done. What remains is to present the operator-level compact operators as a closed ideal of the category and to identify the linking algebra L_B(E⊕B). This draws on HilbertModules H3.
- **Finite linking algebras and the additive completion.** Build linking algebras with matrix positivity and recover Hom norms from their corners. Then adjoin orthogonal sums to the dagger Karoubi envelope to get the full finite unitary Cauchy completion.
- **W*-categories.** These need weak-* Hom spaces, preduals, normal functors and the W*-Cauchy completion. They depend on VonNeumannAlgebras V4 and on linking algebras.
