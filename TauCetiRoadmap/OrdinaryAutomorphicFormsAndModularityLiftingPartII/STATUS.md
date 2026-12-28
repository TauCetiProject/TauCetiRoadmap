<!--tauceti-status:v1 {"roadmap":"OrdinaryAutomorphicFormsAndModularityLiftingPartII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1–1.2 polarized deformation problems and Taylor–Wiles presentations over Λ; §1.4 the dyadic dual Selmer class","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f94345e3e52281b74b05c78b992786eec37f57bac26a61bfc0b14ddaa64847ca","roadmap":"OrdinaryAutomorphicFormsAndModularityLiftingPartII","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: OrdinaryAutomorphicFormsAndModularityLiftingPartII

This file documents the status of the OrdinaryAutomorphicFormsAndModularityLiftingPartII roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** README §1.3 on weak adequacy with the full adjoint and near adequacy is complete, and it is the only part of the roadmap begun. The rest of Layer 1 has not started: deformation problems and Taylor–Wiles presentations over Λ, and the dyadic dual Selmer class. Neither has anything in Layers 2 to 6, from the ordinary Hecke algebras at p = 2 to both R = T theorems.

### Named results

- **Near adequacy is relaxed adequacy** — if the field contains the eigenvalues of the semisimple elements of H ⊂ GL(V), as a large enough finite field does, H is nearly adequate exactly when it is relaxed adequate. The direction from relaxed to near adequacy holds over any field. This is BCGP25 Lemma 5.3.1 and Remark 5.3.4, the deduction §1.3 asks for ([`Subgroup.isRelaxedAdequate_iff_isNearlyAdequate`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/NearAdequacy.html#Subgroup.isRelaxedAdequate_iff_isNearlyAdequate)).
- **The spanning criterion for weak adequacy** — the trace annihilator U vanishes exactly when the semisimple elements of H span End V, the equivalence (3) ⇔ (U) of §1.3 ([`Subgroup.isWeaklyAdequate_iff_semisimpleTraceAnnihilator_eq_bot`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Subgroup.isWeaklyAdequate_iff_semisimpleTraceAnnihilator_eq_bot)).
- **The trace condition on the full adjoint** — when the field contains the relevant eigenvalues, U = 0 exactly when every simple subrepresentation of End V pairs nontrivially with some eigenspace projection of a semisimple element. This is (1) ⇔ (U), proved over k itself ([`Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom)).
- **The trace condition on the trace-zero adjoint** — the same criterion holds over simple submodules of the trace-zero endomorphisms. Because U lies in the trace-zero part, the two forms agree even when p divides dim V ([`Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom_le_ker_trace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom_le_ker_trace)).

### Notable definitions and infrastructure

- **Near adequacy** — weak adequacy together with vanishing H¹ with trivial and with adjoint coefficients, BCGP25 Definition 5.3.3. This is the big-image hypothesis that the dyadic R = T theorem and the dual Selmer class of §1.4 assume ([`Subgroup.IsNearlyAdequate`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/NearAdequacy.html#Subgroup.IsNearlyAdequate)).
- **The trace annihilator** — the endomorphisms w with tr(gw) = 0 for every semisimple g in the image. It is conjugation-stable, lies in the trace-zero part and is cut out by eigenspace projections. Every criterion above passes through it ([`Representation.semisimpleTraceAnnihilator`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator)).
- **Eigenspace projections** — they are defined whenever the generalized eigenspaces span, and they are polynomials in the endomorphism once it satisfies a nonzero polynomial. They make the criteria work over a finite field rather than only over its algebraic closure ([`Module.End.scalarOn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Decomposition.html#Module.End.scalarOn)).

### Roadmap coverage

Layer 1 is partial. §1.3 is done. Its two descriptions of U, H-stability, U ⊂ ad⁰ and the equivalences (1) ⇔ (3) ⇔ (U) are proved over any field containing the eigenvalues. Near adequacy is defined and identified with relaxed adequacy. Two caveats remain. Relaxed adequacy is defined in this roadmap's own module rather than taken from PotentialAutomorphyInfrastructurePartII §5.4, and a search of the tree finds no other version. The README's GL₂(𝔽₂) and A₅ checks are not formalised. §1.1 (polarized deformation problems over Λ up to Ĝ_n-conjugacy), §1.2 (Thorne's complex and Taylor–Wiles presentations over Λ) and §1.4 (the unavoidable dyadic dual Selmer class) have not started. Layers 2 to 6 are untouched.

## The frontier

- **The unavoidable dyadic dual Selmer class (§1.4)** — what remains is to show that the scalar class from F⁺K⁺_m/F⁺ survives every Taylor–Wiles datum and is nonzero under near adequacy, which is now defined. The tree has abstract duality of Selmer data ([`TauCeti.SelmerData.dual`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SelmerData/Dual.html#TauCeti.SelmerData.dual)). It is unclear whether this covers the dual Selmer groups for 𝒢_n-valued representations that the README says are missing at the pins.
- **Polarized deformation problems and presentations over Λ (§§1.1–1.2)** — these are blocked on the O-coefficient presentation contract from GlobalGaloisDeformations and on deformation-ring carriers for 𝒢_n-valued representations. The tree holds no deformation rings in this form.
- **Ordinary Hecke algebras at p = 2 (Layer 2)** — the ingredients are in the tree: [algebraic modular forms on Hermitian spaces](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/AlgebraicModularForm.html#TauCeti.FramedHermitianSpace.algebraicModularForms) and [Hida's ordinary projector](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/OrdinaryProjection.html#Module.End.ordinaryProjection). Nobody has combined them: there is no ordinary part at level U(l^{b,c}) and no Hida–Hecke algebra over Λ.
- **GSp₄ deformation problems (Layer 5)** — nothing has started. The tree has GSp₄ modular forms and Hecke rings from other roadmaps, but no GSp₄-valued deformation problems and no GSp₄-reasonableness.
- **The two R = T theorems (4.7–4.8, 6.3–6.4)** — neither can be stated yet. They need deformation rings, ordinary automorphic representations and Hida–Hecke algebras, which the tree does not provide in this form.
