<!--tauceti-status:v1 {"roadmap":"GanGrossPrasadUnitaryGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"split-form comparison and base change in 1.1; Bessel subgroups and characters (1.2); transport of Bessel data (1.3)","state":"partial"},{"id":"Layer 2","remaining":"only the algebraic scalar-line model checks of 2.1 are done; the actual local Bessel model, descent, multiplicity one and tempered integrability remain","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"d4863a031be895aa595f12856502e91a5bd8db3021297b5b7e1c30c17aea1b8b","roadmap":"GanGrossPrasadUnitaryGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: GanGrossPrasadUnitaryGroups

This file documents the status of the GanGrossPrasadUnitaryGroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Part of Layer 1 is in: relevant Hermitian pairs, their frames and the field-form comparison. The algebraic scalar-character computations of §2.1 are also in. The Bessel subgroup, every local analytic theorem and all of the global theory (Layers 3 to 7) have not started.

### Named results

- **Relevance is the existence of a frame** — over a field, with W finite-dimensional, an embedding W → V is a relevant pair of codimension 2r + 1 exactly when a hyperbolic basis and a line vector span the orthogonal complement of W ([`isRelevantPair_iff_nonempty_relevantFrame`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/RelevantPair.html#TauCeti.SignedHermitianSpace.isRelevantPair_iff_nonempty_relevantFrame)).
- **The rank of a relevant pair** — dim V = dim W + 2r + 1 ([`IsRelevantPair.finrank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/RelevantPair.html#TauCeti.SignedHermitianSpace.IsRelevantPair.finrank_eq)).
- **Relevance from the complement** — an isometric embedding is relevant exactly when the form restricted to the complement of its image is nondegenerate and isometric to some H^r ⊥ ⟨a⟩ ([`isRelevantPair_iff_exists_isometryEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/RelevantPair.html#TauCeti.SignedHermitianSpace.isRelevantPair_iff_exists_isometryEquiv)).
- **The dimension of a scalar Bessel model** — over a commutative domain, Hom_G(χ₁ ⊗ χ₂, ψ) has dimension 1 if χ₁χ₂ = ψ and 0 otherwise ([`finrank_intertwiningMap_ofLinearCharacter_tprod`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Intertwining.html#Representation.finrank_intertwiningMap_ofLinearCharacter_tprod)). The roadmap's circle-group check, in which weights 1 and −1 pair invariantly and weights 1 and 1 do not, is formalised as an example ([`finrank_intertwiningMap_toUnits_tprod_toUnits_inv`](https://taucetiproject.org/docs/TauCeti/Examples/RepresentationTheory/LinearCharacter/CircleWeights.html#TauCeti.Examples.CircleWeights.finrank_intertwiningMap_toUnits_tprod_toUnits_inv)).

### Notable definitions and infrastructure

- **Relevant pairs and frames** ([`IsRelevantPair`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/RelevantPair.html#TauCeti.SignedHermitianSpace.IsRelevantPair), [`RelevantFrame`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/RelevantPair.html#TauCeti.SignedHermitianSpace.RelevantFrame)). A frame identifies V with the model W ⊥ (H^r ⊥ ⟨a⟩) and transports along isometries, compatibly with identities and composites. This is the data from which the flag, the unipotent radical and the Bessel character of §1.2 are built.
- **The slot-exchange comparison** ([`flipEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/LinearFirst.html#TauCeti.SignedHermitianSpace.flipEquiv)). It moves conjugate-first signed Hermitian spaces to the roadmap's linear-first convention, and isometries, orthogonal complements and adjoints agree on both sides. This fixes the sign conventions that every later Bessel computation depends on.
- **Intertwiners out of tensor products** ([`curryEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Tprod.html#Representation.IntertwiningMap.curryEquiv), [`tprodLift`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Intertwining/Tprod.html#Representation.IntertwiningMap.tprodLift)). These lift equivariant bilinear maps, curry into Hom(σ, τ), and determine maps by their values on pure tensors. They are the algebraic shape of the §2.1 model space and of its r = 0 currying.

### Roadmap coverage

Layer 1 is partial. In §1.1, the definition of relevance, frames, the rank formula, the constructor from a complement isometry, frame transport and uniqueness, and the nonsplit field-form comparison are all done. Still to come in §1.1 are the split-form comparison on the MetaplecticAutomorphicForms carrier and base change under scalar extension. §1.2 (Bessel subgroups and characters) and §1.3 (transport of Bessel data) have not started. Layer 2 is partial only in a narrow sense: the algebraic scalar-line computations from the §2.1 Checks are done. The actual local Bessel model, with continuity at archimedean places, has not landed, and §§2.1a–2.7 have not started. Layers 3 through 7 have not started.

## The frontier

- **Bessel subgroups and their characters (§1.2)** — still needed are the flag parabolic of a frame, its unipotent radical N, the embedding of H = N ⋊ U(W) into U(V) × U(W), and the additive, U(W)-invariant map b with ν = ψ ∘ b. The prerequisites are the ReductiveGroups parabolic and unipotent-radical contracts.
- **The rest of §1.1** — the split comparison for E = F × F with h(v, w) = k(w, v) and its GL(A) action, and base change of relevant pairs, including splitting E. The split carrier comes from MetaplecticAutomorphicForms §3.2a.
- **Transport of Bessel data (§1.3)** — frame transport is already in place. Still needed are the induced isomorphisms of (H, ν), conjugacy under change of flag or additive data, and the rescaling by a ∈ F× that exchanges the real line signs. This depends on §1.2.
- **The local Bessel model (§2.1)** — Hom_H(π_V ⊗ π_W, ν) with continuous functionals on completed projective tensors at infinity, plus the linear-first pairing on complex inner-product spaces. This waits on the local-categories and archimedean-globalization contract gaps.
- **Adjacent multiplicity one (§§2.1a–2.3)** — Harish-Chandra descent, the Gelfand–Kazhdan criterion and adjacent distribution symmetry. These are the first deep analytic theorems of the roadmap, and nothing towards them has landed.
