<!--tauceti-status:v1 {"roadmap":"OrdinaryAutomorphicFormsAndModularityLiftingPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"near adequacy and its comparison with relaxed adequacy (§1.3); Λ-coefficient deformation problems and presentations (§§1.1–1.2); the dyadic dual Selmer class (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"f94345e3e52281b74b05c78b992786eec37f57bac26a61bfc0b14ddaa64847ca","roadmap":"OrdinaryAutomorphicFormsAndModularityLiftingPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: OrdinaryAutomorphicFormsAndModularityLiftingPartII

This file documents the status of the OrdinaryAutomorphicFormsAndModularityLiftingPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only work so far is the linear-algebra core of weak adequacy with the full adjoint (Layer 1, §1.3). It proves the equivalences between the trace annihilator, the spanning condition and the trace condition on simple submodules, over an algebraically closed field. Nothing about deformation problems, ordinary Hecke algebras, patching or either R = T theorem has started. The README notes that none of the headline theorems can yet be stated against the pinned libraries.

### Named results

- **The spanning criterion for weak adequacy** — the trace annihilator U vanishes exactly when the semisimple elements of the image of ρ span End V. This is the equivalence (3) ⇔ (U) of §1.3 ([`Representation.semisimpleTraceAnnihilator_eq_bot_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator_eq_bot_iff)).
- **The trace condition on the full adjoint** — over an algebraically closed field, U = 0 if and only if every simple subrepresentation of End V meets some eigenspace projection of a semisimple ρ(g) with nonzero trace. This is (1) ⇔ (U) ([`Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom)).
- **The trace condition on the trace-zero adjoint** — the same criterion with simple submodules of the trace-zero endomorphisms instead. Because U already consists of trace-zero endomorphisms, the two forms agree in every characteristic, including when p divides dim V ([`Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom_le_ker_trace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator_eq_bot_iff_forall_isAtom_le_ker_trace)).

### Notable definitions and infrastructure

- **The trace annihilator** — the endomorphisms w with tr(ρ(g)w) = 0 for every semisimple ρ(g). It is the object §1.3 is about. It has been shown to be conjugation-stable and to lie in the trace-zero endomorphisms, and it can be computed from eigenspace projections ([`Representation.semisimpleTraceAnnihilator`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeakAdequacy.html#Representation.semisimpleTraceAnnihilator)).
- **Nondegeneracy of the trace form** — the pairing (f, g) ↦ tr(fg) on the endomorphisms of a finite free module is nondegenerate. This turns "U = 0" into "the semisimple elements span" ([`LinearMap.nondegenerate_mul_compr₂_trace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Trace/Nondegenerate.html#LinearMap.nondegenerate_mul_compr₂_trace)).
- **Eigenspace projections of a semisimple endomorphism** — they are polynomials in the endomorphism, which is their eigenvalue-weighted sum. This identifies the two descriptions of U ([`Module.End.IsSemisimple.scalarOn_mem_adjoin_singleton`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Decomposition.html#Module.End.IsSemisimple.scalarOn_mem_adjoin_singleton)).

### Roadmap coverage

Layer 1 is partial. In §1.3, the equivalences between U = 0, spanning and the trace condition on simple submodules are proved over an algebraically closed field. Still missing from §1.3 are the descent from a finite field k (U_k ⊗ k̄ = U), a definition of near adequacy and its identification with relaxed adequacy. §1.1 (Λ-coefficient polarized deformation problems), §1.2 (Thorne's complex and Taylor–Wiles presentations over Λ) and §1.4 (the unavoidable dyadic dual Selmer class) have not started. Layers 2 to 6 are untouched: the ordinary Hecke algebras at p = 2, the ordinary global problem, the dyadic R = T theorem, GSp₄ deformation problems and the symplectic R = T theorem.

## The frontier

- **Near adequacy (§1.3)** — what remains is to descend the equivalences from k̄ to a finite field k that contains the eigenvalues, define near adequacy as weak adequacy plus H¹(H, k) = 0 and H¹(H, ad) = 0, and show it is relaxed adequacy. The comparison depends on relaxed adequacy from PotentialAutomorphyInfrastructurePartII §5.4.
- **The unavoidable dyadic dual Selmer class (§1.4)** — the scalar class from F⁺K⁺_m/F⁺ survives every Taylor–Wiles datum and is nonzero under near adequacy. It needs Galois groups G_{F,S}, local Tate pairings and dual Selmer groups, which the README says are absent at the pins.
- **Polarized deformation problems over Λ (§§1.1–1.2)** — these are blocked on the O-coefficient contract gap:two-adic-polarized-presentation from GlobalGaloisDeformations and on deformation-ring carriers for 𝒢_n-valued representations.
- **Ordinary Hecke algebras at p = 2 (Layer 2)** — this needs algebraic modular forms and Hecke operators from AutomorphicFormsOnReductiveGroups §§7.4–7.5 and the definite unitary group from PotentialAutomorphyInfrastructurePartII §3.
- **The two R = T theorems (4.7–4.8, 6.3–6.4)** — neither theorem can yet be stated: they need deformation rings, ordinary automorphic representations and Hida–Hecke algebras, which no supplier currently provides.
