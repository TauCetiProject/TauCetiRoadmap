<!--tauceti-status:v1 {"roadmap":"QuaternionicModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reduced-norm positivity, GL_1(D) structure and local models, levels and norm character (§0.2), refinement fibres (§0.3), S_v and Σ₀/Σ₁ monoids","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"2ced27b2ef5fc96faa01ccd7c16c011e85774eaa00e99832e8e521c9875934c2","roadmap":"QuaternionicModularForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: QuaternionicModularForms

This file documents the status of the QuaternionicModularForms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report. The evidence covers only the latest work, which falls in Layer 0. There, the division theorem for totally definite algebras and the local GL₂ double-coset decompositions behind `U_v` and `T_v` are proved. The rest of Layer 0 is open. This material does not show whether anything in Layers 1–5 has been built.

### Named results

- **Totally definite quaternion algebras are division algebras** — over a totally real field, a quaternion algebra that becomes Hamilton's quaternions at every real embedding [has no zero divisors](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isDomain_of_isTotallyDefinite), because it embeds into ℍ. It therefore carries a [division ring structure](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.divisionRingOfIsTotallyDefinite), supplied as a definition rather than a global instance.
- **The `U_v` certificate at levels K₀ and K₁** — when ϖ divides ρ, the double coset of diag(π, 1) is the [union of the right cosets](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep) of the matrices with entries π, 0, ρα, 1, with α running over residues modulo ϖ. The cosets are [pairwise disjoint](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.pairwise_disjoint_rightCoset_lowerTriRep) for distinct residues. The [K₁ analogue](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K1.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep) also holds. This is the decomposition of §0.4, with ρ in place of π^t.
- **The good-prime `T_v` certificate** — at full level, when ϖ generates a maximal ideal, the double coset of diag(π, 1) is [those residue cosets plus the coset of diag(1, π)](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.html#TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset). The extra coset is [disjoint from the rest](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.html#TauCeti.disjoint_rightCoset_lowerTriRep_rightCoset_diagGL), giving the #k_v + 1 cosets the roadmap asks for.

### Notable definitions and infrastructure

- [Total definiteness](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsTotallyDefinite) packages the hypothesis of Layers 3–5: a totally real base field with a real embedding, and the [Hamilton condition](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsHamiltonAtAllRealEmbeddings) at every real embedding.
- A general [right-coset decomposition criterion](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/RightCoset.html#DoubleCoset.doubleCoset_eq_iUnion_rightCosets_of_forall_exists) splits a double coset into right cosets once every product factors through a fixed family of representatives. Paired with a [disjointness test](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/RightCoset.html#Subgroup.pairwise_disjoint_rightCoset), it is the template for any further certificates.

### Roadmap coverage

Layer 0 is partial. In §0.1, the division theorem is done, but the following have not landed: positivity of the reduced norm at real places, the structure of GL₁(D) as an inner form of GL₂, and the local integral models. In §0.4, the `U_v` decompositions at K₀ and K₁ and the good-prime `T_v` decomposition exist for GL₂. Still missing there are the single central `S_v` coset, the monoids Σ₀(t) and Σ₁(t), and the transfer of these decompositions to quaternionic levels. Nothing for §0.2 (adelic levels, the norm character) or §0.3 (class-set refinement fibres) appears in the evidence. Layers 1–5 (weight actions, form spaces, Hecke operators and compactness, Fredholm theory, theta maps and classicality) are unassessed: this report has no evidence about work that landed before the current window.

## The frontier

- **Positivity of the reduced norm** — the second half of §0.1's division statement: a nonzero element of a totally definite algebra has positive reduced norm at every real embedding. It depends on AdelicAlgebraicGroups §4.6's local image at a ramified real place.
- **Completing the §0.4 certificates** — the one-coset decomposition for central `S_v`, independence of the residue section, and the monoids Σ₀(t), Σ₁(t) with their Möbius action on 𝒪_L. Then the GL₂ decompositions can be connected to the roadmap's quaternionic levels U₀(π^t) and U₁(π^t).
- **Levels and the norm character (§0.2)** — the local and adelic levels U₀(𝔫), U₁(𝔫), their indices and reduction quotients, and the finite idelic norm |nrd|_f, together with the character c used over ℚ in Layer 5.
- **Class-set refinement fibres (§0.3)** — the purely group-theoretic bijection between refinement fibres and orbit sets Γ_x\U/U′, with its counting formula. It needs no topology or definiteness.
- **The local split model of GL₁(D)** — the local component maps D_fˣ → GL₂(F_v) and the identification of integral units with GL₂(𝒪_v). This is the bridge that lets the GL₂ certificates above act on quaternionic forms. It depends on AdelicAlgebraicGroups §5.3.
