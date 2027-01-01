<!--tauceti-status:v1 {"roadmap":"DeligneInterpolationCategories","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the partition category, varying-size and oriented Brauer categories, walled Brauer algebra and the signed symmetry at −t","state":"untouched"},{"id":"Layer 1","remaining":"the four interpolation categories as envelopes, a braided extension to Mat_, and all §1.2 traces and dimensions","state":"partial"},{"id":"Layer 2","remaining":"the §2.1 and §2.2 equivalences of groupoids, the partition presentation and the canonical-trace comparison; only the Frobenius target side is proved","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"4fd4ac572952a1593f8ccf90c4a8d01a252d854770a5886c230e08ea09ef2547","roadmap":"DeligneInterpolationCategories","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: DeligneInterpolationCategories

This file documents the status of the DeligneInterpolationCategories roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two things exist so far: the target side of the symmetric-group universal property, and the generic symmetric-envelope machinery that §1.1 will apply. The envelope machinery covers braided and symmetric `Mat_` and `Karoubi`, and the restriction of monoidal natural transformations. No diagram category has been built: there are no partition, oriented or varying-size Brauer categories, so none of Rep(S_t), Rep(GL_t), Rep(O_t) or Rep(Sp_t) is defined, and Layers 0, 3 and 4 have not begun.

### Named results

**Symmetric envelopes** — the matrix category and the idempotent completion of a symmetric category are [symmetric](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Braided.html#CategoryTheory.Mat_.instSymmetricCategory) ([likewise for Karoubi](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Braided.html#CategoryTheory.Idempotents.Karoubi.instSymmetricCategory)), and the extension along `Karoubi` of a braided functor into an idempotent-complete target [is braided](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Braided.html#CategoryTheory.Idempotents.functorExtensionBraided).

**Restriction of monoidal transformations** — if every object of D is a retract of some P(X), restriction along P is [faithful](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Functor/Restriction.html#TauCeti.MonoidalFunctor.faithful_whiskeringLeft_of_retractClosure_eq_top) on monoidal natural transformations, and [full](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Functor/Restriction.html#TauCeti.MonoidalFunctor.full_whiskeringLeft_of_retractClosure_eq_top) when P is full and strong monoidal. This is the transformation-level half of extending a universal property from a diagram category to its envelope.

**Envelopes of quotients** — a full functor into an idempotent-complete category, whose image has every object as a retract, identifies its target with [the idempotent completion of the quotient by its kernel](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Quotient/Karoubi.html#CategoryTheory.Quotient.isEquivalence_functorExtension_lift_of_retractClosure_eq_top). This is the shape of the §4.1 argument that identifies a specialization with its quotient by the negligible ideal.

**Self-duality of Frobenius objects** — the pairing μ ≫ ε and copairing η ≫ Δ form [an exact pairing](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.exactPairing) of the object with itself. For a commutative special object the resulting loop is [η ≫ ε](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.copairing_braiding_pairing), so the parameter condition needs no identification of End(𝟙) with R.

**Rigidity of Frobenius morphisms** — a morphism preserving all four structure maps [is an isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.isIso_of_isMonHom_of_isComonHom), with its transpose as inverse, so the §2.1 target groupoid is proved rather than assumed.

### Notable definitions and infrastructure

- [Special Frobenius objects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.SpecialFrobeniusObj) over Mathlib's native monoid and comonoid objects. This is the data that functors out of Rep(S_t) should classify.
- The rigid envelopes, [`Mat_`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Rigid.html#CategoryTheory.Mat_.instRigidCategory) and [`Karoubi`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Rigid.html#CategoryTheory.Idempotents.Karoubi.instRigidCategory), together with the [strong monoidal extension to the matrix category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Lift.html#CategoryTheory.Functor.liftToBiproductsMonoidal). Combined with the new symmetric structure, these supply everything §1.1 needs except the diagram categories themselves.

### Roadmap coverage

Layer 0 is untouched. A search of the tree finds no partition category or partition algebra, no walled or oriented Brauer category, and no Brauer diagrams of varying size beyond the fixed-size `BrauerDiagram` and `BrauerAlgebra` suppliers. Layer 1 is partial. The generic half of §1.1 is in place: symmetric instances on both envelopes, the braided extension along `Karoubi`, and the comparison on monoidal natural transformations. Still missing in §1.1 are a braided version of the extension to `Mat_` (only the embedding is braided) and the four interpolation categories. All of §1.2 (traces, dim(X^m) = t^m, dim(X,e) = tr(e)) waits on them. Layer 2 is partial: the §2.1 target side is proved, but neither equivalence of groupoids is stated, nor the partition presentation or the canonical-trace comparison. Layers 3 and 4 are untouched. The tree has no Rep(S_t) labels, no negligible ideal for these categories and no super fiber functors.

## The frontier

- **The partition category (§0.1)** — everything downstream waits on it. What remains: a basis of partitions of m + n vertices, composition weighted by t for each erased middle component, associativity, symmetry, End(m) as the partition algebra, and the partition basis of Hom(𝟙, X^n).
- **Rep(S_t) (§1.1–1.2)** — with the symmetric envelopes now available, this is a matter of applying `Mat_` and `Karoubi` to the partition category. Then comes the trace computation by closing diagrams. Blocked on §0.1.
- **A braided extension to `Mat_`** — the braided counterpart of the strong monoidal extension to the matrix category. This is the one generic piece of §1.1 still missing, and it is needed for the symmetric extensions feeding §2.1–2.2.
- **The §2.1 universal property** — what remains: the equivalence of groupoids with special commutative Frobenius objects of dimension t, the presentation of partitions by the Frobenius generators and symmetry, and the canonical-trace comparison (Deligne Lemma 8.8). The target side and the restriction of transformations are ready.
- **Varying-size and oriented Brauer categories (§0.2)** — the free rigid symmetric category on X and X*, the walled Brauer algebra, the self-dual category compared with `TauCeti.BrauerAlgebra`, and the signed symmetry at parameter −t. This is independent of §0.1 apart from its component lemmas.
