<!--tauceti-status:v1 {"roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"§§1.1–1.2 (N_rig, injectivity of P(∇)) and §§1.5–1.7 (Kirillov model of Π(V), residue pairing, Kirillov duality)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"everything except §4.3; the multiplicity diagram, Steinberg and special types, and the Banach and Galois multiplicities","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e0620d552421b5b171e0a397914cb4b6901e44c0d48f4f537896a0753f7762d0","roadmap":"PadicLocalLanglandsForGL2QpPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: PadicLocalLanglandsForGL2QpPartII

This file documents the status of the PadicLocalLanglandsForGL2QpPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the roadmap's headline theorems has been reached. These are the Galois-socle theorem, the Banach multiplicities, the realisation for every supercuspidal type and the factorisation of arithmetic cohomology. The roadmap's own acceptance file says none of them can yet be stated against the pinned libraries. Two sections of Layer 1 are complete: P-finite vectors and infinite slope (§1.3), and the locally polynomial Kirillov function spaces (§1.4). One self-contained lemma of Layer 4 (§4.3) is also done. Everything else is untouched.

### Named results

- **Dospinescu–Le Bras, Remarque 7.5** — if (u(pⁿ)−1)^k kills a vector v, then (1−u(b))^k v is a compactly supported P-finite vector for every b ∈ ℚ_p. This is how §1.3 produces vectors of infinite slope from P-finite ones ([`one_sub_pow_apply_mem_compactMirabolicFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.one_sub_pow_apply_mem_compactMirabolicFinite)).
- **Stability of P-finite vectors** — the P-finite vectors and those of infinite slope form P-stable subspaces whenever the orbit maps x ↦ u(x)v are continuous, and P-equivariant maps preserve both. The setting is a Hausdorff topological vector space over a complete nontrivially normed field ([`apply_mem_mirabolicFinite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.apply_mem_mirabolicFinite)).
- **Shell coordinates for compactly supported Kirillov functions** — evaluating at the powers p^j identifies LP_c(ℚ_p^×, X)^Γ with ⊕_{j∈ℤ} X ([`compactKirillovFunctionsEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#Representation.compactKirillovFunctionsEquiv)). The inclusion into LP is strict as soon as X ≠ 0 ([`compactKirillovFunctions_lt_kirillovFunctions`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#Representation.compactKirillovFunctions_lt_kirillovFunctions)).
- **Extension of a partial operator with prescribed spectrum** — this is Colmez–Dospinescu–Nizioł's Lemme 2.18. A partial linear map on a finite-dimensional space whose domain contains no nonzero invariant subspace extends to an operator with prescribed distinct eigenvalues and an eigenbasis ([`exists_extend_eigenbasis`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LinearPMap/ExtendEigenbasis.html#LinearPMap.exists_extend_eigenbasis)).

### Notable definitions and infrastructure

- **Π^P-fin and Π_c^P-fin** — [P-finite vectors](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.mirabolicFinite) and their [infinite-slope part](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/FiniteVectors.html#Representation.compactMirabolicFinite). They are defined purely from the action of P, so they apply equally to Banach and locally analytic representations once those exist. They are the domain of the Kirillov model in §1.5.
- **The Kirillov representations of P** — [LP(ℚ_p^×, X)^Γ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#Representation.kirillovSubrep) and its compactly supported subrepresentation, for any coefficient module X with a semilinear Γ-action. They are the target of the §1.5 Kirillov map once X is specialised to D⁻_dif(V).
- **The twist ε(y)e^{ty}** — the [coefficient action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Mirabolic/KirillovFunctions.html#AddChar.kirillovTwist) is the exponential of an element acting locally nilpotently, so it is a finite sum at each vector. This needs no fixed bound on the nilpotence order, which is what the README requires for D⁻_dif(V).

### Roadmap coverage

Layer 1 is partial. §§1.3 and 1.4 are done, the latter over abstract coefficient modules. §§1.1–1.2 (the unfiltered equation, injectivity of polynomials in ∇) and §§1.5–1.7 (the Kirillov model of Π(V), the residue pairing, Kirillov duality) have not begun. Layer 4 is partial: §4.3 is done and §§4.1–4.2 and 4.4–4.14 are untouched. Layers 0, 2, 3, 5, 6 and 7 are untouched.

## The frontier

- **The P-finite Kirillov model (§1.5)** — construct the injection Π(V)^P-fin → LP(ℚ_p^×, D⁻_dif(V))^Γ and show it is an isomorphism on Π_c^P-fin. The function spaces and P-finite vectors are ready. The blocker is the carriers: the acceptance file lists admissible unitary Banach representations and V ↦ Π(V) as missing at the pins, and D⁺_dif(V) is also needed.
- **The differential residue pairing (§1.6) and Kirillov duality (§1.7)** — these depend on §1.5 and on D⁺_dif with its trace and residue.
- **The unfiltered equation and invertibility of ∂ (§§1.1–1.2)** — these need N_rig(V) and the Robba ring with its (φ,Γ)-modules. The acceptance file lists the Robba ring as absent at the pins.
- **Layer 0 bookkeeping (§§0.1–0.2)** — the type sets ΦNᵖ_n, the level dictionary and the evaluation isomorphism over the finite quotient Ǧ/(p^ℤK_D(n)). The finite-group half of §0.2 may be approachable before the tower exists. The level-reading half needs the tower's cohomology.
- **The headline theorems** — the Galois-socle theorem (§4.14), the realisation for every supercuspidal type (§3.3) and the factorisation (§6.6) cannot be stated yet. They need the Drinfeld tower as a rigid space, its étale, de Rham and Hyodo–Kato cohomology, and the base correspondence.
