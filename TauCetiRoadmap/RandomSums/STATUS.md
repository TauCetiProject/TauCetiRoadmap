<!--tauceti-status:v1 {"roadmap":"RandomSums","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 polar law, random-summand contractions, noise deletion and tail comparison; all of §1.2 (Sidon bounds, Riesz products) and §1.3 (Pisier's comparison)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"46627af8638740611979b180e218888db2a2e4ddef6580ac719bd12b7c7917f8","roadmap":"RandomSums","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: RandomSums

This file documents the status of the RandomSums roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The joint-law randomization identity at the start of §1.1 is proved. Nothing from the rest of Layer 1 has landed, and Layers 2–4 have not begun: the finite coefficient norms, the tail and convergence theorems, and the completed coefficient spaces.

### Named results

- **Randomization of independent symmetric summands** — multiplying a countable independent family of field-symmetric vectors by independent random unit scalars leaves the joint law unchanged. The units may be correlated with one another and have any law, so deterministic units, a common phase and independent Haar phases are all covered ([`randomize_joint`](https://taucetiproject.org/docs/TauCeti/Probability/RandomSums/Symmetry.html#ProbabilityTheory.iIndepFun.randomize_joint)). A version that keeps the multipliers in the joint law is [`randomize_joint_with_multipliers`](https://taucetiproject.org/docs/TauCeti/Probability/RandomSums/Symmetry.html#ProbabilityTheory.iIndepFun.randomize_joint_with_multipliers).

### Notable definitions and infrastructure

- **Field symmetry** — [`SymmetricLaw`](https://taucetiproject.org/docs/TauCeti/Probability/RandomSums/Symmetry.html#TauCeti.SymmetricLaw) says that every unit scalar preserves the law of a random vector. Over ℝ it is exactly a.e. measurability plus invariance under negation ([`symmetricLaw_real_iff`](https://taucetiproject.org/docs/TauCeti/Probability/RandomSums/Symmetry.html#TauCeti.symmetricLaw_real_iff)). Every later comparison of random sums is stated for this class of summands.
- **Randomizing by an independent transformation** — [`IndepFun.identDistrib_prodMk_of_map_eq`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Randomization.html#ProbabilityTheory.IndepFun.identDistrib_prodMk_of_map_eq) is a general independence lemma: an independent random transformation that preserves the law of X also preserves the joint law of X with the transformation's parameter. It turns fixed-tuple invariance into the random statement above.

### Roadmap coverage

Layer 1 is partial. Of §1.1, only the randomization identity is in place. The polar law, the contraction estimates for random summands (including the exceptional-summand forms), deletion of symmetric noise and the tail comparison with factor two have no realization in the tree. §1.2 (harmonic Sidon bounds, Riesz products, lacunary and dyadic Sidon sets) and §1.3 (Pisier's comparison) are untouched. The tree's `Finset.IsSidon` is the additive notion, which the README separates from the harmonic one. Layers 2, 3 and 4 are untouched. Several suppliers the README names already exist elsewhere in Tau Ceti: the real-sign Kahane inequality and contraction principle, scalar Bonami, Bessaga–Pełczyński's c₀ criterion, and an Itô–Nisio theorem for martingales. None of them is a milestone of this roadmap. The Itô–Nisio theorem for sums of independent symmetric vectors in §3.2 is still absent.

## The frontier

- **The rest of §1.1** — the next step is the contraction ‖Σ aⱼZⱼ‖ₚ ≤ M‖Σ Zⱼ‖ₚ for independent field-symmetric summands, together with the polar law and noise deletion. Each now follows from the randomization identity and the deterministic contractions in BanachValuedMartingales §7.2.
- **The tail comparison with factor two** (`contraction_tail`) — this also needs Lévy's maximal inequality from EntropyMethodAndProductConcentration §7.2.
- **Harmonic Sidon bounds and Riesz products (§1.2)** — `SidonBound`, the interpolation characterization and the lacunary bound have not been started. They depend on the representation of the dual of C(K;ℂ) by measures in BanachSpaceTheory §5.4.
- **Comparing signs, phases and Gaussians (§2.1)** — this needs the polar law and the random-summand contraction from §1.1 before `compare_moduli` can start.
