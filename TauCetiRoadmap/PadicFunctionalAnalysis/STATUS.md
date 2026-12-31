<!--tauceti-status:v1 {"roadmap":"PadicFunctionalAnalysis","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Comparison of the logarithmic gauge with NewtonPolygons Layer 1, and the Q_p^2 gauge check with the pseudo-uniformiser outside A0.","state":"partial"},{"id":"Layer 1","remaining":"The normed bridge: finite Banach modules over a Noetherian Banach-Tate ring carry the canonical module topology.","state":"partial"},{"id":"Layer 2","remaining":"The 2.6 matrix adapters (transpose, reindexing, diagonal invertibility) and the stated checks are not evidenced.","state":"partial"},{"id":"Layer 3","remaining":"The 3.2 operator-norm bound for multiplication by a continuous function, and the stated checks.","state":"partial"},{"id":"Layer 4","remaining":"Comparison of analytic stages with RestrictedPowerSeries carriers, and agreement of exp and log with the local-field ones.","state":"partial"},{"id":"Layer 5","remaining":"Z_p[[Z_p^x]] in coordinates, the adic universal character, specialisation of measure functions, scalar factors of kappa(cz+d), and H[Delta].","state":"partial"}],"readme_sha":"faa2300260c22455398bec27dacafe9f1904c6ce3256740d03818449631bebe7","roadmap":"PadicFunctionalAnalysis","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PadicFunctionalAnalysis

This file documents the status of the PadicFunctionalAnalysis roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The central theorems are proved: Serre's theorem, strict splitting in countable type, Amice's basis theorem, and the Amice correspondence for distributions, which is now an algebra isomorphism under convolution. Layer 5 has its annular coefficient ring with gauge, evaluations and injectivity. No layer is certified complete. The main open items are the completed group algebra of ℤ_pˣ in coordinates, scalar automorphy factors, comparison with RestrictedPowerSeries, and a number of stated checks.

### Named results

- **Serre's orthonormalisation theorem** — When norms take values in powers of a multiplicative pseudo-uniformiser, a unit-ball family is an orthonormal basis exactly when its residues form a basis ([`TauCeti.ResidueModule.isOrthonormalBasis_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Bases/ResidueBasis.html#TauCeti.ResidueModule.isOrthonormalBasis_iff)).
- **Strict splitting in countable type** — Over any complete nontrivially normed ultrametric field, a strict short exact sequence of Banach spaces whose middle term has countable type splits continuously ([`TauCeti.exists_continuousLinearEquiv_prod_of_countableType`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Bases/Splitting.html#TauCeti.exists_continuousLinearEquiv_prod_of_countableType)).
- **Amice's basis theorem** — The polynomials ⌊n/pʰ⌋!·binom(x,n) give an isometry from null sequences onto the analytic stage LA_h ([`TauCeti.AnalyticStage.amiceEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Isometry.html#TauCeti.AnalyticStage.amiceEquiv)). As a consequence, a function is analytic at level h exactly when its Mahler coefficients satisfy ‖a_n‖/‖⌊n/pʰ⌋!‖ → 0.
- **Amice's theorem for distributions, with convolution** — The Amice transform is a K-algebra isomorphism from locally analytic distributions under additive convolution onto power series that converge on the open unit disc ([`TauCeti.LocallyAnalyticDistribution.amiceTransformAlgEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Convolution.html#TauCeti.LocallyAnalyticDistribution.amiceTransformAlgEquiv)). The stage seminorm is sup ‖b_n‖‖⌊n/pʰ⌋!‖.
- **The annulus detects TU = p** — Over an algebraically closed complete field, a two-variable series Σ a_ij T^i U^j vanishes at every point of p⁻¹ < |t| < 1 exactly when it is a multiple of TU − p ([`TauCeti.AnnularRing.mem_span_iff_forall_eval_annulus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/AnnularRing/Eval/Field.html#TauCeti.AnnularRing.mem_span_iff_forall_eval_annulus)).

### Notable definitions and infrastructure

- **Normed models of Tate gauges.** A nonzero Hausdorff Tate ring with chosen gauge data gets a compatible ultrametric norm ([`TauCeti.Huber.tateNormedCommRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TateGauge/Normed.html#TauCeti.Huber.tateNormedCommRing)) that is complete exactly when the original ring is. The π-adic gauge on A₀[1/π] ([`TauCeti.Huber.awayNormedCommRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/TateGauge/Away.html#TauCeti.Huber.awayNormedCommRing)) is what makes H[1/T] a Banach–Tate ring with unit ball H.
- **The p-adic exponential and logarithm on Banach ℚ_p-algebras.** On the disc of radius p^(−1/(p−1)), the two maps are mutually inverse and satisfy their functional equations. They also give (1+t)^x = exp(x·log(1+t)) ([`TauCeti.addChar_of_value_at_one_eq_exp_smul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Exp/Disc.html#TauCeti.addChar_of_value_at_one_eq_exp_smul_log)), which is the input for extending weights analytically.
- **Weights of ℤ_pˣ in coordinates.** Weights are parametrised by a finite character and T_κ = κ(γ)−1 ([`TauCeti.weightSpaceEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/WeightSpace/Basic.html#TauCeti.weightSpaceEquiv)). In these coordinates, weights separate ℂ_p-valued measures ([`TauCeti.measurePairing_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Measure/Units/WeightIntegral.html#TauCeti.measurePairing_injective)).

### Roadmap coverage

Every layer is partial. Layers 0–3 lack only peripheral targets and checks:
- Layer 0: the comparison with NewtonPolygons' additive normalisation and the ℚ_p² gauge check with ϖ outside A₀ are not evidenced.
- Layer 1: the orthogonal-basis theorem over discretely valued fields is in, but the normed bridge for finite Banach modules over Noetherian Banach–Tate rings is not.
- Layer 2: orthonormal projections now exist, but the §2.6 matrix adapters and the stated checks are not evidenced.
- Layer 3: the §3.2 bound for multiplication by a continuous function is not evidenced.

Layer 4 has everything through convolution, character integration, and exp/log on Banach algebras. It lacks the comparison with RestrictedPowerSeries carriers (§§4.1–4.2) and agreement with the local-field exponential (§4.5). Layer 5 has §§5.1, 5.2 and 5.4, plus measure functions, separation by weights and the Amice-coordinate comparison of §5.3. It also has most of §5.6. The completed group algebra of ℤ_pˣ, the adic universal character, specialisation of measure functions, §5.5 and H[Δ] remain.

## The frontier

- **The completed group algebra of ℤ_pˣ.** Prove ℤ_p[[ℤ_pˣ]] ≅ ℤ_p[Δ]⟦T⟧ with T = [γ]−1 by extending the procyclic coordinate across the finite factor. The comparison on ℤ_p and on the principal units is already done. This unblocks the adic universal character and specialisation of measure functions.
- **The finite factor of the annular ring.** Adjoin Δ as H[Δ], compare it with the halo coefficient ring ℤ_p⟦T,pT⁻¹⟧⊗ℤ_p[Δ], and track the ideal (p,T) = (T). The presentation, gauge and evaluations of H are in place.
- **Scalar analytic factors.** Expand κ(cz+d) on the closed unit disc with Gauss norm one, and prove the radius bounds of §5.5. The analytic-level criterion for weights and the Banach-algebra exponential and logarithm now supply the inputs. Composition still needs RestrictedPowerSeries substitution.
- **Stages as restricted series.** Identify LA_h(E) isometrically with tuples of RestrictedPowerSeries restricted series and match translation and evaluation. A native stage translation already exists.
- **Finite Banach modules.** State the normed bridge: over a Noetherian Banach–Tate ring, a finite module with any Banach norm carries the canonical module topology.
