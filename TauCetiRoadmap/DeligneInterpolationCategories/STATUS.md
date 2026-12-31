<!--tauceti-status:v1 {"roadmap":"DeligneInterpolationCategories","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the partition category, varying-size and oriented Brauer categories, walled Brauer algebra and the signed symmetry at −t","state":"untouched"},{"id":"Layer 1","remaining":"Mat_/Karoubi envelopes defining Rep(S_t), Rep(GL_t), Rep(O_t), Rep(Sp_t), and their traces and dimensions","state":"untouched"},{"id":"Layer 2","remaining":"the §2.1 and §2.2 equivalences of groupoids, the partition presentation and the canonical-trace comparison; only the Frobenius target side is proved","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"4fd4ac572952a1593f8ccf90c4a8d01a252d854770a5886c230e08ea09ef2547","roadmap":"DeligneInterpolationCategories","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: DeligneInterpolationCategories

This file documents the status of the DeligneInterpolationCategories roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the target side of the symmetric-group universal property (§2.1) exists: special commutative Frobenius objects, their self-duality and their isomorphism groupoid. None of the interpolation categories has been built. There are no partition, oriented or varying-size Brauer categories, so nothing exists yet for Layers 0, 1, 3 and 4.

### Named results

**Self-duality of Frobenius objects** — the pairing μ ≫ ε and copairing η ≫ Δ of a Frobenius object satisfy both triangle identities and form [an exact pairing](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.exactPairing) of the object with itself.

**The dimension loop** — for a commutative special Frobenius object the categorical dimension computed from this self-duality, c ≫ β ≫ b, is [the closed loop η ≫ ε](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.copairing_braiding_pairing), so "dimension t" means η ≫ ε = t·𝟙 in End(𝟙) without identifying End(𝟙) with R.

**Rigidity of Frobenius morphisms** — a morphism preserving multiplication, unit, comultiplication and counit [is an isomorphism](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.isIso_of_isMonHom_of_isComonHom), whose inverse is [its transpose](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.inv_eq_of_isMonHom_of_isComonHom) under the two self-dualities. The target groupoid of §2.1 is therefore proved, not assumed.

### Notable definitions and infrastructure

- [Frobenius objects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj) and [special Frobenius objects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.SpecialFrobeniusObj) are stated over Mathlib's native monoid and comonoid objects. In the commutative case [cocommutativity is derived](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Frobenius.html#TauCeti.FrobeniusObj.isCommComonObj). This is the target data the Rep(S_t) universal property will classify.
- [Exact pairings are determined by their evaluation](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Rigid/Mate.html#CategoryTheory.ExactPairing.ext_of_evaluation_eq) (or by their coevaluation), which is what makes duality data comparable across functors.

### Roadmap coverage

Layer 2 is partial. The target-side sanity checks for §2.1 that the roadmap's suggested signatures list are all proved: specialness, pairing and copairing, cocommutativity, both triangles, isomorphism of structure-preserving maps and the dimension loop. Neither universal property is stated. The §2.1 equivalence of groupoids, its comparison with Deligne's canonical-trace formulation and the partition-generator presentation are open, and so is all of §2.2 (dimension-t dualizable objects, with symmetric or skew forms). Layers 0, 1, 3 and 4 are untouched. A search of the tree finds no partition category or partition algebra, no walled or oriented Brauer category, and no varying-size Brauer category beyond the fixed-size `BrauerDiagram` and `BrauerAlgebra` suppliers. It also finds no Rep(S_t), Rep(GL_t), Rep(O_t) or Rep(Sp_t), no negligible ideal and no super fiber functors.

## The frontier

- **The partition category (§0.1)** — everything downstream depends on it. What remains is partitions of m + n vertices as the basis, composition weighted by t per erased middle component, associativity, symmetry, the identification of End(m) with the partition algebra, and the partition basis of Hom(𝟙, X^n).
- **Rep(S_t) as an envelope (§1.1)** — apply `Mat_` and `Karoubi` to the partition category with its symmetric structure. The trace and dimension computations of §1.2 come next.
- **The §2.1 universal property** — the Frobenius target side is in place. What remains is the equivalence of groupoids with functors out of Rep(S_t), the presentation of partitions by multiplication, comultiplication and symmetry, and the comparison with Deligne's canonical trace (Lemma 8.8). Blocked on the two items above.
- **Varying-size and oriented Brauer categories (§0.2)** — the free rigid symmetric category on X and X*, the walled Brauer algebra, the self-dual Brauer category compared with `TauCeti.BrauerAlgebra`, and the signed symmetry at parameter −t for Rep(Sp_t). This is independent of §0.1 apart from its component lemmas.
- **Negligible morphisms and the S_n specialization (§4.1)** — the monoidal ideal of negligible morphisms and the quotient equivalence with Rep_k(S_n). The supplier quotient `TauCeti.MonoidalQuotient` exists, but this needs Layers 1–3 first.
