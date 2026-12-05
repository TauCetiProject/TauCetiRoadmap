<!--tauceti-status:v1 {"roadmap":"CompletedCohomologyAndLocalGlobalCompatibility","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 criterion on the admissible category itself, the admissible categories, ordinary parts, Jacquet modules, and all of §§0.2–0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"c66cfd5257cad84213f3b2f166f06f47584cfc258a6f9a12c19d70b838daffc2","roadmap":"CompletedCohomologyAndLocalGlobalCompatibility","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: CompletedCohomologyAndLocalGlobalCompatibility

This file documents the status of the CompletedCohomologyAndLocalGlobalCompatibility roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely started. The only work so far is the module-theoretic core of one Layer 0 milestone, the integral-isomorphism criterion of §0.1. None of the roadmap's carriers exists yet: no admissible categories, completed cohomology, completed Hecke algebras or patched modules. The roadmap itself records that none of its headline theorems can yet be stated against its pinned libraries.

### Named results

- **Integral isomorphism from reduction modulo r** — if r is regular on M and on N and f : M → N becomes bijective after r is inverted, then f is bijective exactly when its reduction M/rM → N/rN is injective. Taking r = ϖ, this is the case m = (ϖ) of Emerton's Lemma 3.1.6 ([`TauCeti.bijective_iff_injective_quotSMulTop_map`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/IsomorphismCriterion.html#TauCeti.bijective_iff_injective_quotSMulTop_map)).
- **The isomorphism criterion on the I-torsion** — for injective f, with r regular on N and the cokernel killed by powers of r, surjectivity is detected by the kernel of the reduction modulo r meeting the I-torsion only in zero. This is the residual-socle form of the §0.1 criterion, with I in place of m ([`TauCeti.surjective_iff_disjoint_torsionBySet_ker_quotSMulTop_map`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/IsomorphismCriterion.html#TauCeti.surjective_iff_disjoint_torsionBySet_ker_quotSMulTop_map)).
- **Essentiality of the I-torsion** — in a module where every element is killed by a power of I, every nonzero submodule contains a nonzero element killed by I. This is the step in the criterion's proof where vanishing of C[m] forces the cokernel C to vanish ([`TauCeti.isEssential_torsionBySet_of_primaryComponent_eq_top`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/Essential.html#TauCeti.isEssential_torsionBySet_of_primaryComponent_eq_top)).

### Notable definitions and infrastructure

- **From rational to integral hypotheses.** Two localisation lemmas turn "f[1/ϖ] is an isomorphism" into the integral hypotheses the criterion consumes. First, injectivity descends from the localisation when the denominators are regular ([`IsLocalizedModule.injective_of_map_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LocalizedModule/Map.html#IsLocalizedModule.injective_of_map_injective)). Second, a surjective localisation leaves a torsion cokernel ([`IsLocalizedModule.exists_smul_mem_range_of_map_surjective`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LocalizedModule/Map.html#IsLocalizedModule.exists_smul_mem_range_of_map_surjective)).
- **Saturation of the range.** For injective f with r regular on the target, r is regular on the cokernel exactly when f modulo r is injective. This is how the criterion relates the exact sequence 0 → C[ϖ] → Π₁/ϖΠ₁ → Π₂/ϖΠ₂ to the cokernel ([`TauCeti.isSMulRegular_quotient_range_iff_injective_quotSMulTop_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/QuotSMulTop.html#TauCeti.isSMulRegular_quotient_range_iff_injective_quotSMulTop_map)).

### Roadmap coverage

Layer 0 is partial, and only barely. The commutative algebra behind the §0.1 integral-isomorphism criterion is proved. The criterion itself is not, because it needs the ϖ-adically admissible category with its A[G]-linear maps, which has not been built. The rest of §0.1 has not started: the m-adically admissible and orthonormalizable categories, ordinary parts and Jacquet modules. Sections 0.2–0.7 have also not started. Layers 1–6 are untouched. Nothing has landed on completed cohomology of any tower, on locally algebraic vectors, on Hecke or deformation actions, on local–global compatibility, on patching, or on the Fontaine–Mazur consequences.

## The frontier

- **The §0.1 criterion for admissible representations.** Define Emerton's ϖ-adically admissible category (EM11 Definition 3.1.1) over a complete local noetherian O-algebra A. Then apply the module criterion with r = ϖ and I = m. What remains is the category itself, plus the argument that smoothness of the reductions makes the cokernel m-power torsion. The README draws the dualities and Banach category from PadicLocalLanglandsForGL2Qp §§0.1, 0.3.
- **Ordinary parts and Jacquet modules.** Emerton's Ord_B, with its adjunction to unnormalised induction from the opposite Borel, and the specialisation of the generic Jacquet functor J_B to GL₂(ℚ_p). These rest on SmoothRepresentationsOfLocalGroups SR.0–SR.2 and OverconvergentAutomorphicForms §0.6.
- **Local Langlands adapters (§§0.2–0.4).** The Montréal functor, the Banach correspondence and the deformation and block adapters. These transport the correspondences that PadicLocalLanglandsForGL2Qp supplies to the cohomological coefficients used here.
- **Completed cohomology of the modular tower (§1.1).** This is Emerton's carrier at tame level, taken from CompletedCohomologyPartII's realisation of the canonical-model tower. Every theorem from Layer 1 onward depends on it, and none has begun.
