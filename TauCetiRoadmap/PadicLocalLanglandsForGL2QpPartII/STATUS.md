<!--tauceti-status:v1 {"roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"§§1.1–1.2 (N_rig, injectivity of P(∇)), §1.5 Kirillov model of Π(V), §1.6 residue pairing, and §1.7 beyond the function-space unipotent lemma","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything except §§4.3 and 4.8; the multiplicity diagram, Steinberg and special types, bounded duals, Banach and Galois multiplicities","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.3 for finite products and the E-algebra variant; §§6.1–6.2 and 6.4–6.6, including the factorisation","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e0620d552421b5b171e0a397914cb4b6901e44c0d48f4f537896a0753f7762d0","roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: PadicLocalLanglandsForGL2QpPartII

This file documents the status of the PadicLocalLanglandsForGL2QpPartII roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the headline theorems has been reached: not the Galois-socle theorem, the Banach multiplicities, the realisation for every supercuspidal type, or the factorisation of arithmetic cohomology. All of them need carriers that the tree does not yet provide. The progress so far is self-contained foundations in three layers. Layer 1 has its P-finite vectors and Kirillov function spaces (§§1.3–1.4). Layer 4 has §4.3 and the G-bounded vectors of §4.8. Layer 6 has rigidity over a principal ideal domain (§6.3, without finite products). The other layers have not begun.

### Named results

- **Rigidity over principal ideal domains** (CDN23, Lemme 5.12) — over a principal ideal domain with zero Jacobson radical, two representations on finite free modules with equivalent, absolutely irreducible fibres at every maximal ideal are equivalent ([`nonempty_equiv_of_nonempty_equiv_baseChange_residueField`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute/Rigidity.html#Representation.nonempty_equiv_of_nonempty_equiv_baseChange_residueField)).
- **Dospinescu–Le Bras, Remarque 7.5** — if (u(pⁿ)−1)^k kills v, then (1−u(b))^k v is a compactly supported P-finite vector for every b ∈ ℚ_p. This is how §1.3 produces vectors of infinite slope ([`one_sub_pow_apply_mem_compactMirabolicFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.one_sub_pow_apply_mem_compactMirabolicFinite)).
- **Extension of a partial operator with prescribed spectrum** (Colmez–Dospinescu–Nizioł, Lemme 2.18) — a partial linear map whose domain contains no nonzero invariant subspace extends to an operator with any prescribed distinct eigenvalues and an eigenbasis ([`exists_extend_eigenbasis`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearPMap/ExtendEigenbasis.html#LinearPMap.exists_extend_eigenbasis)).
- **Banach–Steinhaus for G-bounded vectors** — on a barrelled locally convex space, every vector is G-bounded exactly when the operators of the representation are equicontinuous ([`boundedVectors_eq_top_iff_uniformEquicontinuous`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BoundedVectors.html#ContRepresentation.boundedVectors_eq_top_iff_uniformEquicontinuous)).
- **No Kirillov function is fixed by the whole unipotent subgroup** — this is the function-space half of the §1.7 statement that no nonzero P-finite vector is fixed by u(ℚ_p). In addition, the functions fixed by u(p^N ℤ_p) are characterised ([`eq_zero_of_forall_kirillovAction_inl_eq_self`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#Representation.eq_zero_of_forall_kirillovAction_inl_eq_self)).

### Notable definitions and infrastructure

- **Π^P-fin and Π_c^P-fin** — the [P-finite vectors](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.mirabolicFinite) and their [infinite-slope part](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.compactMirabolicFinite). They are defined from the action of P alone, so they apply to Banach and locally analytic representations once those exist. They are the domain of the §1.5 Kirillov model.
- **The Kirillov representations of P** — [LP(ℚ_p^×, X)^Γ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#Representation.kirillovSubrep) and its compactly supported part, with the twist [ε(y)e^{ty}](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#AddChar.kirillovTwist). They work for any locally t-nilpotent coefficient module, so they will be the target of the Kirillov map once X = D⁻_dif(V).
- **G-bounded vectors** — the [subrepresentation of vectors with bounded orbit](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/BoundedVectors.html#ContRepresentation.boundedVectors), functorial along continuous intertwining maps. §4.9 needs it to identify étale cohomology inside pro-étale cohomology, and §4.10 needs it for the bounded duals.

### Roadmap coverage

Layer 1 is partial. §§1.3–1.4 are done over abstract coefficients, and §1.7 has only the function-space fixed-vector lemma. §§1.1–1.2, 1.5 and 1.6 and the rest of §1.7 have not begun. Layer 4 is partial: §§4.3 and 4.8 are done, and §§4.1–4.2, 4.4–4.7 and 4.9–4.14 are untouched. Layer 6 is partial. §6.3 is proved for a single principal ideal domain, but finite products of such rings and the variant with a finite algebra E of commuting endomorphisms are not, and §§6.1–6.2 and 6.4–6.6 are untouched. Layers 0, 2, 3, 5 and 7 are untouched.

## The frontier

- **The P-finite Kirillov model (§1.5)** — construct the injection Π(V)^P-fin → LP(ℚ_p^×, D⁻_dif(V))^Γ and prove it is an isomorphism on Π_c^P-fin. The function spaces and P-finite vectors are ready. Admissible unitary Banach representations, V ↦ Π(V) and D⁺_dif(V) do not appear in the tree. With §1.5 in place, this window's unipotent lemma transfers directly to Π(V)^P-fin.
- **Étale cohomology as bounded vectors and bounded duals (§§4.9–4.10)** — the G-bounded vectors are ready. §4.9 needs the Drinfeld tower's étale and pro-étale cohomology. §4.10 needs universal unitary completions and the Banach–Steinhaus route.
- **Completing §6.3** — the reduction from a finite product of principal ideal domains to one factor, and the variant for a finite A-algebra E acting compatibly. Both should follow the existing route.
- **The unfiltered equation and invertibility of ∂ (§§1.1–1.2)** — a Robba ring now exists in the tree ([`RobbaRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Basic.html#TauCeti.RobbaRing)), but no search found (φ,Γ)-modules over it or N_rig(V), and those are what these sections need.
- **The headline theorems** — the Galois-socle theorem (§4.14), the realisation for every supercuspidal type (§3.3) and the factorisation (§6.6) cannot be stated yet. They need the Drinfeld tower as a rigid space with its cohomologies, and the base correspondence.
