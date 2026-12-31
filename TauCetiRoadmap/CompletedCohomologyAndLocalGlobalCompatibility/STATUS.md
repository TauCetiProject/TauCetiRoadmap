<!--tauceti-status:v1 {"roadmap":"CompletedCohomologyAndLocalGlobalCompatibility","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 dualities, completed tensors, Ord_B and Jacquet; §0.7 unitary group, level forms and tame Hecke algebra; §§0.2–0.6","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"053f862dca0dd2185a18c52f6ad2264b8bb5e8e09926e4a2b49b25b31d999179","roadmap":"CompletedCohomologyAndLocalGlobalCompatibility","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: CompletedCohomologyAndLocalGlobalCompatibility

This file documents the status of the CompletedCohomologyAndLocalGlobalCompatibility roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is the only layer under way. Within it, the §0.1 integral-isomorphism criterion is now proved for Emerton's ϖ-adically admissible representations. Its three admissible categories exist, and so does the local split-place Hecke algebra of §0.7. The global half of §0.7 has not begun, nor have ordinary parts and §§0.2–0.6. No completed cohomology, completed Hecke algebra or patched module exists yet, so Layers 1–6 are untouched.

### Named results

- **Emerton's integral-isomorphism criterion** — take an equivariant map between uniformizer-torsion-free ϖ-adically admissible representations that becomes bijective once ϖ is inverted. It is an isomorphism exactly when its map on residual socles (Π/ϖΠ)[m] is injective. This is §0.1's corrected form of EM11 Lemma 3.1.6 ([`TauCeti.UniformizerAdicallyAdmissibleRep.isIso_iff_injective_residualSocle_map`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Adic/UniformizerAdmissible.html#TauCeti.UniformizerAdicallyAdmissibleRep.isIso_iff_injective_residualSocle_map)).
- **Flatness of orthonormalizable modules** — over a noetherian ring, orthonormalizable modules are flat, and so is the I-adic completion of a free module. This is the flatness half of Emerton's Lemma B.6 ([`TauCeti.IsOrthonormalizable.flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Orthonormalizable.html#TauCeti.IsOrthonormalizable.flat)). It comes from the criterion that an adically complete module is flat iff every M/IⁿM is flat over R/Iⁿ ([`Module.flat_iff_forall_flat_quotient_pow_of_isAdicComplete`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/AdicComplete.html#Module.flat_iff_forall_flat_quotient_pow_of_isAdicComplete)).
- **The quadratic relation for split-place Hecke operators** — in the spherical Hecke ring of GL_n over a discrete valuation ring with residue field of q elements, (T⁽¹⁾)² = [K diag(π², 1, …, 1) K] + (q + 1)T⁽²⁾ for n ≥ 2 ([`HeckeRing.GLn.single_minusculeCoset_one_mul_single_minusculeCoset_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/QuadraticRelation.html#HeckeRing.GLn.single_minusculeCoset_one_mul_single_minusculeCoset_one)).
- **The coset count of K η_j K** — the double coset of diag(π, …, π, 1, …, 1), with j entries π, is a union of [n choose j]_q left cosets ([`HeckeRing.GLn.degree_minusculeCoset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Minuscule.html#HeckeRing.GLn.degree_minusculeCoset)).
- **The inversion formula** — T⁽ⁿ⁾[K η_j⁻¹ K] = T⁽ⁿ⁻ʲ⁾. The central coset is a unit, so the slash operators become the weighted sums §0.7 uses ([`HeckeRing.GLn.single_minusculeCoset_self_mul_single_inv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Inversion.html#HeckeRing.GLn.single_minusculeCoset_self_mul_single_inv)).

### Notable definitions and infrastructure

- **The three admissible categories of §0.1.** These are the ϖ-adically admissible category with its residual-socle functor ([`TauCeti.UniformizerAdicallyAdmissibleRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Adic/UniformizerAdmissible.html#TauCeti.UniformizerAdicallyAdmissibleRep)), the m-adically admissible category ([`TauCeti.AdicallyAdmissibleRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Adic/Admissible.html#TauCeti.AdicallyAdmissibleRep)) and the orthonormalizable admissible category, which embeds fully faithfully in the m-adic one ([`TauCeti.OrthonormalizableAdmissibleRep`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Adic/Orthonormalizable.html#TauCeti.OrthonormalizableAdmissibleRep)). Over a base whose maximal ideal is (ϖ), the first two agree on torsion-free objects.
- **Orthonormalizable modules as completed free modules.** A module is orthonormalizable exactly when it is the completion of a free module ([`TauCeti.isOrthonormalizable_iff_exists_linearEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Orthonormalizable.html#TauCeti.isOrthonormalizable_iff_exists_linearEquiv)). This is the coefficient domain for Emerton's dualities and completed tensors.
- **The commutative local Hecke ring.** The spherical Hecke ring of GL_n over a DVR is commutative over every coefficient semiring ([`HeckeRing.GLn.mul_comm_integralGLHeckeRing`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GLn/DiscreteValuationRing/Commutativity.html#HeckeRing.GLn.mul_comm_integralGLHeckeRing)). This is the ring that must act on unitary forms.

### Roadmap coverage

Layer 0 is partial.

- **§0.1.** The three categories, their comparison and the integral-isomorphism criterion are done, as is the flatness part of Lemma B.6. Still missing are the dualities of Proposition 3.1.12, the completed tensors of Lemmas 3.1.16–3.1.17, B.6's Hom and tensor comparisons, Ord_B and the locally analytic Jacquet functor J_B.
- **§0.7.** The local items are done: commutativity, the coset counts, the quadratic relation and inversion. The unitary group G̃, its level forms S(U,A), the transport of the local ring to End S(U,A), commutation at distinct places, the tame Hecke algebra, the Hecke-polynomial transport and Iwahori-level operators have not started.
- **§§0.2–0.6.** Nothing realising these was found in the tree.

Layers 1–6 are untouched. The index has no completed cohomology, completed Hecke algebra, locally algebraic vectors, multiplicity module or patched module.

## The frontier

- **Dualities and completed tensors for orthonormalizable admissible representations.** Prove EM11 Proposition 3.1.12 and Lemmas 3.1.16–3.1.17, together with the finite-module Hom/tensor half of Lemma B.6. The categories and flatness are now in place. The prerequisites are PadicLocalLanglandsForGL2Qp §§0.1, 0.3 and CompletedCohomologyPartII §§3.13–3.16.
- **Definite unitary forms (§0.7).** Construct G̃ and S(U,A) with finiteness, level maps and norms, then let the local Hecke ring act. Distinct places, the tame Hecke algebra and the transport of the integral GL_n Hecke polynomial follow from that action. The polynomial itself exists in the tree. This needs AutomorphicFormsOnReductiveGroups §§7.4–7.5.
- **Ordinary parts and Jacquet modules.** Construct Ord_B with its adjunction to induction from the opposite Borel, and specialise the locally analytic Jacquet functor to GL₂(ℚ_p). These rest on SmoothRepresentationsOfLocalGroups SR.0–SR.2 and OverconvergentAutomorphicForms §0.6.
- **Completed cohomology of the modular tower (§1.1).** Every theorem from Layer 1 onward needs this carrier. It has not begun.
