<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"polynomial Schubert-bound closures, their normality and comparisons; needs polynomial BD Grassmannian carriers","state":"untouched"},{"id":"Layer 2","remaining":"the 2.8 similitude group embedding, and all of 2.1-2.7: polynomial Hodge embeddings, chain incidence flatness, period-total embedding","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"76b5a633166eda8fce2d416117e78ec2eea5d8fb9e0050ac7bacda4063b1caf7","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has barely begun. The only formal progress is the linear algebra behind §2.8, the trace symplectic restriction of scalars in Layer 2, and only its form-level part. None of the headline theorems has started: connected tubes, normality of minuscule local models, and centrality of the test function. The roadmap's own target file notes that their carriers are missing: affine Grassmannians and flag varieties, parahoric group schemes, Schubert varieties, v-sheaf local models and nearby cycles.

### Named results

- **Trace transfer and separability** — for a finite field extension K/F and a nondegenerate K-bilinear form on a nonzero space, the traced F-form Tr_(K/F) ∘ B is nondegenerate exactly when K/F is separable ([`LinearMap.nondegenerate_trace_compBilinForm_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.nondegenerate_trace_compBilinForm_iff)). This upgrades the nondegeneracy half of §2.8 to an equivalence, matching the README's inseparable F_p(t^(1/p)) check.
- **Similitudes of a traced orthogonal sum** — a family of K-linear endomorphisms scales the trace of an orthogonal sum of forms by c ∈ F exactly when each one scales its own summand by the same multiplier c ([`LinearMap.compl₁₂_compBilinForm_pi_piMap_eq_smul_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.compl₁₂_compBilinForm_pi_piMap_eq_smul_iff)). This is the "one common multiplier" description of the similitude subgroup in §2.8.

### Notable definitions and infrastructure

- **Transfer of bilinear forms along a functional.** This is the basic API for composing a K-bilinear form with an F-linear functional K → F. Alternation is preserved ([`LinearMap.BilinForm.IsAlt.compBilinForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.BilinForm.IsAlt.compBilinForm)). Along a nonzero functional, transfer is injective and preserves nondegeneracy ([`LinearMap.nondegenerate_compBilinForm_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Transfer.html#LinearMap.nondegenerate_compBilinForm_iff)), and it respects scalar multiplication. It is the setting in which the §2.8 form is defined.
- **Orthogonal sums of a family of forms.** The orthogonal sum determines the family ([`LinearMap.BilinForm.pi_injective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Prod.html#LinearMap.BilinForm.pi_injective)) and is compatible with block-diagonal maps. That compatibility is what reduces the multiplier criterion above to one summand at a time.

### Roadmap coverage

Layer 2 is partial. Of its eight sections, only §2.8 has content, and only the bilinear-form statements: alternation, nondegeneracy under separable trace, and the common-multiplier similitude criterion. The restriction-of-scalars symplectic group embedding of §2.8 is not built, and §§2.1–2.7 have nothing. Layers 0, 1 and 3–8 are untouched. This includes the Layer 0 data specifications, the polynomial closures, the canonical and weakly normal representatives, the tangent-space and curve results, the EL/PEL comparisons, connected tubes and the central test function.

## The frontier

- **The §2.8 similitude group embedding** — with the form-level lemmas in place, what remains is the faithful embedding into the symplectic similitude group of the traced form. Its source is the subgroup of the product of similitude groups with one common multiplier in F×, and it requires r ≥ 1 and dim_K V > 0. A packaged nondegeneracy statement for the traced form on V^r should be checked or added along the way.
- **Layer 0 data (§§0.1–0.3)** — local model data, Hodge and abelian-type predicates, and the quasi-tame, essentially tame and (NE) conditions. Much of this depends on the reductive-group and parahoric carriers that ReductiveGroupsPartII is meant to provide.
- **The GL and GSp lattice-chain incidence schemes (§2.5)** — the closed incidence subschemes of finite products of Grassmannians could be defined now on top of Tau Ceti's Grassmannian scheme. Their flatness, however, needs the Schubert-splitting inputs that the roadmap records as supplier gaps.
- **The period-total Grassmannian embedding (§2.7)** — the closed immersion of a product of Grassmannians into the Grassmannian of the direct sum, cut out by idempotent stability with fixed component ranks. Its scheme-level half needs no local-model carriers.
- **Everything from Layer 3 on** — this is blocked on the integral local-model v-sheaf from GeometricSatakeAndFusion and on the tube and uniqueness results from DiamondsAndVStacksPartII. Neither is available here.
