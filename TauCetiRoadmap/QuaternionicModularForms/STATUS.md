<!--tauceti-status:v1 {"roadmap":"QuaternionicModularForms","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reduced-norm positivity, GL_1(D) structure and local models, levels and norm character (§0.2), S_v and Σ₀/Σ₁ monoids, quaternionic class-set specialisation","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"}],"readme_sha":"7b4c3314f5d43976599ddf79b3d016baa8f2b2796e9a69902d1359c28a000670","roadmap":"QuaternionicModularForms","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: QuaternionicModularForms

This file documents the status of the QuaternionicModularForms roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All of the work recorded so far is in Layer 0. The division theorem for totally definite algebras, the GL₂ double-coset certificates behind `U_v` and `T_v`, and the group-theoretic class-set refinement of §0.3 are proved. Positivity of the reduced norm, the structure of GL₁(D), local integral models, levels and the norm character (§0.2), and the local monoids are still open. The supplied evidence does not show whether anything in Layers 1–5 has been built.

### Named results

- **Totally definite quaternion algebras are division algebras** — over a totally real field, a quaternion algebra that becomes Hamilton's quaternions at every real embedding [has no zero divisors](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.isDomain_of_isTotallyDefinite), because it embeds into ℍ. It therefore carries a [division ring structure](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.divisionRingOfIsTotallyDefinite), supplied as a definition rather than a global instance.
- **The refined class number formula** — if U′ has finite index in U, then [#(Γ\G/U′) is the sum of #(Γ_x\U/U′)](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Refinement.html#DoubleCoset.natCard_quotient_eq_finsum) over representatives x of Γ\G/U, where Γ_x = U ∩ x⁻¹Γx. When every Γ_x lies in the normal core of U′, this reduces to [#(Γ\G/U′) = [U : U′] · #(Γ\G/U)](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Refinement.html#DoubleCoset.natCard_quotient_eq_relIndex_mul).
- **The `U_v` certificate at levels K₀ and K₁** — when ϖ divides ρ, the double coset of diag(π, 1) is the [union of the right cosets](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep) of the matrices with entries π, 0, ρα, 1, with α running over residues modulo ϖ. These cosets are [pairwise disjoint](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K0.pairwise_disjoint_rightCoset_lowerTriRep), and the [K₁ analogue](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.html#TauCeti.GL2K1.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep) also holds.
- **The good-prime `T_v` certificate** — at full level, the double coset of diag(π, 1) is [the residue cosets together with the coset of diag(1, π)](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.html#TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset). This gives the #k_v + 1 cosets that the roadmap asks for.

### Notable definitions and infrastructure

- [Total definiteness](https://taucetiproject.org/docs/TauCeti/NumberTheory/Quaternion/Definite.html#TauCeti.QuaternionAlgebra.IsTotallyDefinite) packages the hypothesis of Layers 3–5: a totally real base field with a real embedding, at each of which the algebra becomes Hamilton's quaternions.
- The [refinement fibre bijection](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/Refinement.html#DoubleCoset.quotientEquivFiberQuotientMapOfLERight) identifies the fibre of Γ\G/U′ → Γ\G/U over ΓxU with Γ_x\U/U′. It is what will compute #Cl(U′) from Cl(U) once it is specialised to Dˣ inside D_fˣ.
- A general [right-coset decomposition criterion](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/RightCoset.html#DoubleCoset.doubleCoset_eq_iUnion_rightCosets_of_forall_exists) splits a double coset into right cosets once every product factors through a fixed family of representatives. It is the template for the remaining certificates.

### Roadmap coverage

Layer 0 is partial. §0.1 has the division theorem, but positivity of the reduced norm at real places, the structure of GL₁(D) as an inner form of GL₂, and the local integral models have not landed. Nothing from §0.2 appears in the evidence: the levels U₀(𝔫) and U₁(𝔫) with their indices and reduction quotients, and the norm character, are missing. §0.3 is done in its group-theoretic form, apart from the description of the fibre for normal U′ as a quotient of U/U′. It has not been specialised to quaternionic class sets. §0.4 has the `U_v` decompositions at K₀ and K₁ and the good-prime `T_v` decomposition for GL₂. It still lacks the central `S_v` coset, independence of the residue section, the monoids Σ₀(t) and Σ₁(t), and the transfer to quaternionic levels. Layers 1–5 are unassessed: the supplied material has no evidence about them.

## The frontier

- **Positivity of the reduced norm** — this is the second half of §0.1's division statement: a nonzero element of a totally definite algebra has positive reduced norm at every real embedding. It depends on AdelicAlgebraicGroups §4.6's local image at a ramified real place.
- **Levels and the norm character (§0.2)** — the local and adelic levels U₀(𝔫) and U₁(𝔫), with their indices, normality and reduction quotients, and the finite idelic norm |nrd|_f. The Σ-monoids of §0.4 depend on this section.
- **Completing the §0.4 certificates** — the one-coset decomposition for central `S_v`, independence of the residue section, and the monoids Σ₀(t) and Σ₁(t) with their Möbius action on 𝒪_L. After these come the quaternionic versions at U₀(π^t) and U₁(π^t).
- **Refinement for quaternionic class sets** — apply the fibre bijection and counting formulas with G = D_fˣ and Γ = Dˣ to compute #Cl(U′) from Cl(U), and add the description of the fibre for normal U′. This uses AdelicAlgebraicGroups §5.3's finite class sets.
- **The local split model of GL₁(D)** — the local component maps D_fˣ → GL₂(F_v) and the identification of integral units with GL₂(𝒪_v). This lets the GL₂ certificates act on quaternionic forms. It needs AdelicAlgebraicGroups §5.3.
