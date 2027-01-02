<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheory","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.4–0.6 crystalline, maximal and semistable periods not checked against the tree; B_HT and B_dR fixed fields are in","state":"partial"},{"id":"Layer 1","remaining":"phi and gamma_a on annulus and Robba rings, their action on log(1 + t), compatibility with the derivation, nabla, localization maps, log of the coordinate","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"tensor and symmetric power admissibility, the determinant, sections 3.2-3.8","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","remaining":"base change and Q_2 example for the twisted Tate theorem, Kummer representations and Tate normal form, good-reduction criteria, section 9.4","state":"partial"}],"readme_sha":"8f417e0aad3601f60c2463c7e2e78a7724a5a96a9ddc2cadf7ebe05485716786","roadmap":"PadicHodgeTheory","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: PadicHodgeTheory

This file documents the status of the PadicHodgeTheory roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 9's elliptic-curve summit is proved: a curve with non-integral j-invariant is a twisted Tate curve, and the twisting character determines its reduction type. Layer 3 has most of Fontaine's abstract admissibility formalism, and `B_HT` and the almost de Rham ring `B_pdR` now satisfy its hypotheses. Layers 0, 1, 3 and 9 are partial; Layers 2 and 4–8 are not established by the reports so far.

### Named results

- **The twisted Tate classification** — over a nonarchimedean local field of characteristic other than 2, an elliptic curve with `|j| > 1` has a unique Tate parameter `q` with `|q| < 1`, and it is the twist of `E_q` by a unique continuous quadratic character η. Its reduction is multiplicative, split, nonsplit or additive exactly as η is unramified, trivial, unramified but nontrivial, or ramified, in every residue characteristic ([`existsUnique_tateTwist_and_reduction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/TateCurve/PotentiallyMultiplicative.html#WeierstrassCurve.existsUnique_tateTwist_and_reduction)).
- **Fontaine's dimension criterion** — for a regular period ring `B` with field of invariants `E`, the comparison map `B ⊗_E D_B(V) → B ⊗_F V` is always injective. It is bijective exactly when `dim_E D_B(V) = dim_F V` ([`periodComparison_bijective_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodComparison_bijective_iff)).
- **Admissibility passes to duals, subobjects and exterior powers** — this holds for [duals](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Dual.html#Representation.periodComparison_bijective_dual) and for [anything embedding equivariantly into an admissible representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Subrepresentation.html#Representation.periodComparison_bijective_of_injective). For exterior powers it holds with `⋀ⁿ D_B(V) ≅ D_B(⋀ⁿ V)` ([`periodInvariantsExteriorPower_bijective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/ExteriorPower.html#Representation.periodInvariantsExteriorPower_bijective)).
- **The almost de Rham ring is a regular period ring** — for `K` finite over ℚ_p, `B_pdR = B_dR[log t]`, with `σ(log t) = log t + log χ(σ)`, has Galois invariants exactly `K` and is regular ([`BPdR.isRegularPeriodRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/BPdR.html#TauCeti.BPdR.isRegularPeriodRing)). Its monodromy `ν`, with `ν(log t) = −1`, has [kernel `B_dR`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/BPdR.html#TauCeti.BPdR.monodromy_eq_zero_iff).
- **`B_HT` is a regular period ring** — the Laurent realization of the Hodge–Tate ring is regular with invariant field `K` ([`isRegularPeriodRing_laurent`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/HodgeTate/Laurent.html#IntermediateField.isRegularPeriodRing_laurent)).

### Notable definitions and infrastructure

- **Regular period rings.** [`IsRegularPeriodRing`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Regular.html#TauCeti.IsRegularPeriodRing) and [`periodInvariants`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/Admissible.html#Representation.periodInvariants) are stated for arbitrary `F`, `G` and `B`, so every ring shown to be regular inherits the whole admissibility theory.
- **Adjoining a logarithm.** [This criterion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/PeriodRing/AdjoinLogarithm.html#TauCeti.IsRegularPeriodRing.of_bijective_aeval) makes `B[ℓ]` regular when `B` is a characteristic-zero period field, `g ℓ = ℓ + c(g)` and `c` is not a coboundary. It is how `B_pdR` was obtained from `B_dR`.
- **Twist by a character.** [`IsQuadraticTwistBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Character.html#WeierstrassCurve.IsQuadraticTwistBy) gives the roadmap's `IsTateTwist` shape.

### Roadmap coverage

Layers 0, 1, 3 and 9 are partial; Layers 2 and 4–8 are unassessed.

- **Layer 9.** In §9.3 the twisted Tate classification is done, together with split multiplicative reduction of the Tate curve itself. Missing are the base-change clause for the twist, the ℚ₂ example, both good-reduction criteria, §§9.1–9.2 and §9.4.
- **Layer 3.** §3.1 has regularity, the dimension criterion, duals, subobjects, exterior powers, quotients, finite products, finite-index descent, exactness on admissible objects and now the application to `B_HT`. Tensor products have only surjectivity along a filter, and I found no symmetric-power or determinant statement. Towards §3.3, Hodge–Tate jumps over ℂ_p [equal the dimensions of twisted invariants](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/HodgeTate/Weight/Multiplicity.html#PadicComplex.hodgeTateJump_eq_finrank_hodgeTateTwistInvariants) when a Hodge–Tate basis exists. §§3.2–3.8 are otherwise not established.
- **Layer 0.** §0.3's Laurent `B_HT` now has fixed field `K`, and `B_dR` has [Galois invariants `K`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/BDeRham/Galois/Invariants.html#TauCeti.PadicComplexInt.forall_smul_bDeRham_eq_iff). [`log χ` is not a coboundary](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/LogCyclotomic/Basic.html#PadicComplex.not_eventually_smul_sub_eq_padicUnitLog) in ℂ_p. I have not checked §§0.4–0.6 against the tree.
- **Layer 1.** Layer 1 has the cyclotomic Frobenius and γ_a on 𝒪⟦X⟧, and from §1.5 the Robba logarithm and ∂ with its one-dimensional cokernel. On annulus and Robba rings only the coefficient Frobenius exists, not the cyclotomic φ and γ_a.

## The frontier

- **Tensor structure of admissibility (§3.1).** What remains is bijectivity of the comparison map for tensor products and symmetric powers, and the statement that `D_B` takes the determinant to the determinant.
- **Completing the twisted Tate theorem.** The Tate curve's own base change is in the tree, but the twist statement over finite `K'/K`, with a newly minimal equation, is not. Neither is the ℚ₂ example, additive but split multiplicative over `ℚ₂(i)`.
- **Cyclotomic operations on annuli (§1.4).** φ and γ_a have to be extended from 𝒪⟦X⟧ to annulus and Robba rings, with `|φ f|_ρ = |f|_(ρ^p)`. That unlocks the rest of §1.5.
- **Kummer and Tate periods (§§9.1–9.2).** Nothing has landed for `V(q)`, the period `u_q` or the semistable normal form of `V_p(E_q)`. `Suggested.lean` notes that this needs the arithmetic semistable period ring, absent from the pinned libraries.
- **Good-reduction criteria (§9.3).** Grothendieck's and the crystalline criterion need p-divisible groups over `𝒪_K` and abelian period realizations from supplier roadmaps.
