<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"phi and gamma_a on annulus and Robba rings, their action on log(1 + t), compatibility with the derivation, nabla, localization maps, log of the coordinate","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"tensor and symmetric power admissibility, the determinant, application to B_HT, sections 3.2-3.8","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","remaining":"base change and Q_2 example for the twisted Tate theorem, Kummer representations and Tate normal form, good-reduction criteria, section 9.4","state":"partial"}],"readme_sha":"036014f8ccb507b8bc9db1d329e53dbac0e1dec23e1e8eb431d38b85bab6c78a","roadmap":"PadicHodgeTheory","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: PadicHodgeTheory

This file documents the status of the PadicHodgeTheory roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 9's elliptic-curve summit is proved: a curve with non-integral j-invariant is a twisted Tate curve, and the twisting character determines its reduction type. The rest of Layer 9 is open. Layer 3 has most of Fontaine's abstract admissibility formalism, now including exterior powers. Layer 1 has the Robba logarithm and derivation. The reports so far do not establish the state of Layers 0, 2 and 4–8.

### Named results

- **The twisted Tate classification** — over a nonarchimedean local field of characteristic other than 2, an elliptic curve with `|j| > 1` has a unique Tate parameter `q` with `|q| < 1`, and it is the twist of `E_q` by a unique continuous quadratic character η. Its reduction is multiplicative, split, nonsplit or additive exactly as η is unramified, trivial, unramified but nontrivial, or ramified. This holds in every residue characteristic ([`existsUnique_tateTwist_and_reduction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/PotentiallyMultiplicative.html#WeierstrassCurve.existsUnique_tateTwist_and_reduction)).
- **Fontaine's dimension criterion** — for a regular period ring `B` with field of invariants `E`, the comparison map `B ⊗_E D_B(V) → B ⊗_F V` is always injective. It is bijective exactly when `dim_E D_B(V) = dim_F V` ([`periodComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodComparison_bijective_iff)).
- **Admissibility passes to duals, subobjects and exterior powers** — admissibility passes to the dual of a finite-dimensional `B`-admissible representation ([`periodComparison_bijective_dual`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Dual.html#Representation.periodComparison_bijective_dual)), to anything embedding equivariantly into one ([`periodComparison_bijective_of_injective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Subrepresentation.html#Representation.periodComparison_bijective_of_injective)), and to its exterior powers, with `⋀ⁿ D_B(V) ≅ D_B(⋀ⁿ V)` ([`periodInvariantsExteriorPower_bijective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/ExteriorPower.html#Representation.periodInvariantsExteriorPower_bijective)).
- **The cokernel of ∂ on the Robba ring** — over a field of characteristic zero, every Robba series is uniquely a multiple of `(1 + t) t⁻¹` plus a value of `∂ = (1 + t) d/dt` ([`existsUnique_eq_smul_add_mahlerDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/MahlerDerivation.html#TauCeti.RobbaRing.existsUnique_eq_smul_add_mahlerDerivation)).
- **log(1 + t) as a p-adic limit** — in every Gauss norm, `((1 + t)^(p^m) − 1)/p^m` converges in the Robba ring to `log(1 + t)` ([`tendsto_laurentGaussNorm_one_add_pow_sub_log`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Log.html#TauCeti.RobbaRing.tendsto_laurentGaussNorm_one_add_pow_sub_log)).

### Notable definitions and infrastructure

- **Twist by a character.** [`IsQuadraticTwistBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Character.html#WeierstrassCurve.IsQuadraticTwistBy) gives the roadmap's `IsTateTwist` shape. It packages a unit `d`, a square root of `d` on which Galois acts through η, and a change of variables over `K`.
- **Regular period rings.** [`IsRegularPeriodRing`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Regular.html#TauCeti.IsRegularPeriodRing) and [`periodInvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodInvariants) are stated for arbitrary `F`, `G` and `B`. Any concrete period ring shown to be regular inherits the whole admissibility theory.

### Roadmap coverage

Layers 1, 3 and 9 are partial, and Layers 0, 2 and 4–8 are unassessed.

- **Layer 9.** In §9.3 the twisted Tate classification is done, together with split multiplicative reduction of the Tate curve itself. Missing are the base-change clause, the ℚ₂ example, both good-reduction criteria, §§9.1–9.2 and §9.4.
- **Layer 3.** §3.1 has regularity, the dimension criterion, duals, subobjects, exterior powers, quotients, finite products, finite-index descent, and both halves of exactness on admissible objects: left exactness and [surjectivity on quotients](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Subrepresentation.html#Representation.periodInvariants.map_surjective_of_periodComparison_bijective). Tensor products have only surjectivity along a filter. I found no symmetric powers or determinant statement, and no application to `B_HT`. Hodge–Tate jumps over ℂ_p elsewhere in the tree have [finite support](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/HodgeTate/Finite.html#PadicComplex.finite_support_hodgeTateJump) and total multiplicity at most the rank, close to part of §3.3, though it is unclear whether they serve this roadmap. §§3.2–3.8 are otherwise not established.
- **Layer 1.** Layer 1 has the [cyclotomic Frobenius](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/CyclotomicPowerSeries.html#TauCeti.cyclotomicFrobenius) and γ_a on 𝒪⟦X⟧, and from §1.5 the logarithm and ∂. It lacks φ and γ_a on annulus and Robba rings, and everything in §1.5 that depends on them.

## The frontier

- **Tensor structure of admissibility (§3.1).** Bijectivity of the comparison map for tensor products and symmetric powers remains, along with the statement that `D_B` takes the determinant to the determinant. The formalism then has to be applied to §0.3's realization of `B_HT`.
- **Completing the twisted Tate theorem.** Two statements still have to be recorded. One is base change to finite extensions `K'/K`, with a newly minimal equation. The other is the ℚ₂ example: the twist of `E_2` by the character of `ℚ₂(i)` is additive but becomes split multiplicative over `ℚ₂(i)`.
- **Cyclotomic operations on annuli (§1.4).** φ and γ_a have to be extended from 𝒪⟦X⟧ to annulus and Robba rings, with `|φ f|_ρ = |f|_(ρ^p)`. That unlocks `∂φ = pφ∂`, `∂γ_a = aγ_a∂`, `∇`, the maps `ι_n` and `ℓ = log t`.
- **Kummer and Tate periods (§§9.1–9.2).** Nothing has landed for `V(q)`, the period `u_q` or the semistable normal form of `V_p(E_q)`. `Suggested.lean` notes that this needs the arithmetic semistable period ring, which is absent from the pinned libraries.
- **Good-reduction criteria (§9.3).** Grothendieck's criterion and the crystalline criterion for abelian varieties need p-divisible groups over `𝒪_K` and abelian period realizations. Both come from supplier roadmaps.
