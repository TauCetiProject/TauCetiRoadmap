<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheory","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"phi and gamma_a on annulus and Robba rings, their action on log(1 + t), compatibility with the derivation, nabla, localization maps, log of the coordinate","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"tensor, exterior/symmetric power and determinant admissibility, application to B_HT, sections 3.2-3.8","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","remaining":"base change and Q_2 example for the twisted Tate theorem, Kummer representations and Tate normal form, good-reduction criteria, section 9.4","state":"partial"}],"readme_sha":"a03352814387831d1335ba5b4a4c56e0363634975628650483dbf496eab01608","roadmap":"PadicHodgeTheory","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: PadicHodgeTheory

This file documents the status of the PadicHodgeTheory roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's elliptic-curve summit in Layer 9 is proved: curves with non-integral j-invariant are twisted Tate curves, and the twisting character determines their reduction type. The rest of Layer 9 is open. Layer 3 has most of Fontaine's abstract admissibility formalism, and Layer 1 has the Robba logarithm and derivation. The state of Layers 0, 2 and 4–8 is not established by the reports so far.

### Named results

- **The twisted Tate classification.** Over a nonarchimedean local field of characteristic other than 2, an elliptic curve with `|j| > 1` has a unique Tate parameter `q` with `|q| < 1`, and it is the twist of `E_q` by a unique continuous quadratic character η. The curve's reduction is multiplicative, split, nonsplit or additive exactly as η is unramified, trivial, unramified and nontrivial, or ramified. This holds in every residue characteristic ([`existsUnique_tateTwist_and_reduction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/PotentiallyMultiplicative.html#WeierstrassCurve.existsUnique_tateTwist_and_reduction)).
- **Fontaine's dimension criterion.** For a regular period ring `B` with field of invariants `E`, the comparison map `B ⊗_E D_B(V) → B ⊗_F V` is always injective, and it is bijective exactly when `dim_E D_B(V) = dim_F V` ([`periodComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodComparison_bijective_iff)).
- **Admissibility passes to duals and subobjects.** The dual of a finite-dimensional `B`-admissible representation is admissible ([`periodComparison_bijective_dual`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Dual.html#Representation.periodComparison_bijective_dual)). So is anything that embeds equivariantly into one ([`periodComparison_bijective_of_injective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Subrepresentation.html#Representation.periodComparison_bijective_of_injective)).
- **The cokernel of ∂ on the Robba ring.** Over a field of characteristic zero, every Robba series is uniquely a multiple of `(1 + t) t⁻¹` plus a value of `∂ = (1 + t) d/dt` ([`existsUnique_eq_smul_add_mahlerDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/MahlerDerivation.html#TauCeti.RobbaRing.existsUnique_eq_smul_add_mahlerDerivation)).
- **log(1 + t) as a p-adic limit.** In every Gauss norm, `((1 + t)^(p^m) − 1)/p^m` converges in the Robba ring to `log(1 + t)` ([`tendsto_laurentGaussNorm_one_add_pow_sub_log`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Log.html#TauCeti.RobbaRing.tendsto_laurentGaussNorm_one_add_pow_sub_log)).

### Notable definitions and infrastructure

- **Twist by a character.** [`IsQuadraticTwistBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Character.html#WeierstrassCurve.IsQuadraticTwistBy) is the roadmap's `IsTateTwist` shape. It packages a unit `d`, a square root of `d` on which Galois acts through η, and a change of variables over `K`.
- **Regular period rings.** [`IsRegularPeriodRing`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Regular.html#TauCeti.IsRegularPeriodRing) and [`periodInvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodInvariants) are stated for arbitrary `F`, `G` and `B`. Any concrete period ring shown to be regular inherits the whole admissibility theory.
- **Cyclotomic operations on 𝒪⟦X⟧.** The [cyclotomic Frobenius](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/CyclotomicPowerSeries.html#TauCeti.cyclotomicFrobenius) and the substitutions γ_a commute and reduce to the p-th power map mod p.

### Roadmap coverage

Layers 1, 3 and 9 are partial.

- **Layer 9.** In §9.3 the twisted Tate classification is done, together with split multiplicative reduction of the Tate curve itself. Still missing are the theorem's base-change clause, the ℚ₂ example, Grothendieck's p-divisible good-reduction criterion, the crystalline criterion for abelian varieties, the Kummer representations and Tate normal form of §§9.1–9.2, and §9.4.
- **Layer 3.** §3.1 has regularity, the dimension criterion, duals, subobjects, surjectivity of the comparison map for quotients, a [rank identity along exact sequences](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Subrepresentation.html#Representation.finrank_range_periodInvariants_map_add), finite products and descent to finite-index subgroups. Tensor products appear only as surjectivity along a filter. I found no exterior or symmetric powers and no determinant, and the formalism has not been applied to `B_HT`. §§3.2–3.8 are not established.
- **Layer 1.** Layer 1 has the cyclotomic operations on 𝒪⟦X⟧, and from §1.5 the logarithm and ∂. It lacks φ and γ_a on annulus and Robba rings, together with everything in §1.5 that depends on them.
- **Other layers.** Layers 0, 2 and 4–8 are unassessed.

## The frontier

- **Completing the twisted Tate theorem.** The base-change statement over finite extensions `K'/K`, with a newly minimal equation, still has to be recorded. So does the ℚ₂ example: the twist of `E_2` by the character of `ℚ₂(i)` is additive but becomes split multiplicative over `ℚ₂(i)`.
- **Tensor structure of admissibility (§3.1).** Remaining are bijectivity of the comparison map for tensor products, exterior and symmetric powers and the determinant, and exactness of `D_B` in full. The formalism then has to be applied to §0.3's realization of `B_HT`.
- **Cyclotomic operations on annuli (§1.4).** φ and γ_a have to be extended from 𝒪⟦X⟧ to annulus and Robba rings, with `|φ f|_ρ = |f|_(ρ^p)`. This unlocks the scaling of `log(1 + t)`, the identities `∂φ = pφ∂` and `∂γ_a = aγ_a∂`, and then `∇`, the maps `ι_n` and `ℓ = log t`.
- **Kummer and Tate periods (§§9.1–9.2).** Nothing has landed for `V(q)`, the period `u_q` or the semistable normal form of `V_p(E_q)`. `Suggested.lean` notes that this needs the arithmetic semistable period ring, which is absent from the pinned libraries.
- **Good-reduction criteria (§9.3).** Grothendieck's criterion and the crystalline criterion for abelian varieties need p-divisible groups over `𝒪_K` and abelian period realizations, which come from supplier roadmaps.
