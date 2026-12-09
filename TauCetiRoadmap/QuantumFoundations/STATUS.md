<!--tauceti-status:v1 {"roadmap":"QuantumFoundations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the fundamental theorem of projective geometry, both Kakutani–Mackey theorems, quaternionic logics, and normability of products","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"606fdeeef825ca140cf6ead6da06bb668c4dd01d914e4f16782f32f46e752be9","roadmap":"QuantumFoundations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: QuantumFoundations

This file documents the status of the QuantumFoundations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nothing headline has landed. Layer 0 has the definitions and the easy direction of the fundamental theorem of projective geometry, plus the density of finitely supported vectors in Hilbert sums. The fundamental theorem itself and both Kakutani–Mackey theorems are not established here. This is the first report on this roadmap and its evidence covers only that Layer 0 work, so Layers 1–9 are not assessed.

### Notable definitions and infrastructure

- **Line-preserving maps of projective spaces** — [`Projectivization.PreservesLines`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.PreservesLines) is the roadmap's hypothesis for the fundamental theorem: a point lies on the line through two others exactly when its image lies on the line through their images, coincident points included. A [representative-free criterion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_iff) states it as an inclusion of one-dimensional submodules, which is the form the incidence arguments of §§0.2–0.3 will want.
- **Semilinear maps preserve lines** — the [projective map of an injective semilinear map](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_map) over a surjective scalar homomorphism preserves lines, and so does the [projective equivalence of a semilinear equivalence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_mapProjectivization). This is the converse half of §0.1, without the composition and inverse laws.
- **Density of finitely supported vectors in ℓᵖ** — [finitely supported families are dense](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Basic.html#lp.dense_setOf_finite_support) in `lp E p` for 1 ≤ p < ∞. This covers the density part of §0.5 for Hilbert sums (p = 2) and does more than that section asks.

### Roadmap coverage

Layer 0 is partial. §0.1 has its definition and the direction "semilinear implies line-preserving", but neither the fundamental theorem nor uniqueness up to a scalar. §0.5 has only the density statement for ℓ². No work on §0.2 (complex Kakutani–Mackey), §0.3 (real Kakutani–Mackey) or §0.4 (quaternionic Hilbert logics) appears in the evidence. Layers 1–9 (operational systems, measurements and dilation, projection logics, observables and dynamics, von Neumann models, composite and Fock systems, ray symmetries, and particle models) are unassessed. Nothing in the supplied material shows work on them, but the material does not establish that nothing has landed either.

## The frontier

- **The fundamental theorem of projective geometry** — prove that a line-preserving bijection between projective spaces of rank at least three is induced by a bijective semilinear map with a unique field automorphism. Also prove that the inducing map is unique up to a nonzero scalar (rank two suffices) and that the automorphism is the identity over ℝ. The definition this theorem needs is now in place. Everything in §§0.2–0.3 waits on it.
- **Composition and inverse laws for induced collineations** — this is the small piece of the §0.1 converse that is still missing, now that line preservation is proved for semilinear maps.
- **The closed-hyperplane automatic-continuity lemma** — a bijective semilinear map between infinite-dimensional complex Banach spaces that sends closed hyperplanes to closed hyperplanes has automorphism `id` or `conj` and is bounded with bounded inverse. Its inputs are Hahn–Banach and the closed graph theorem, not §0.1, so it can be done in parallel and feeds the complex Kakutani–Mackey theorem.
- **Products and Hilbert sums** — the remaining §0.5 statements need only Mathlib: a product of Banach spaces is normable exactly when finitely many factors are nonzero, it is Hilbertizable exactly when in addition each factor is, and the ℓ² topology is strictly finer than the product topology once infinitely many factors are nonzero.
- **Quaternionic Hilbert logics** — §0.4 depends only on Mathlib. It asks for the orthomodular lattice of closed right subspaces, strong sums of orthogonal projections, and countable additivity of unit-vector outcome laws.
