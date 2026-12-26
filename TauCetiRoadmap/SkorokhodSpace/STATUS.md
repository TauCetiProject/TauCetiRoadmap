<!--tauceti-status:v1 {"roadmap":"SkorokhodSpace","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"tightness criterion (2.5), restriction criterion for laws (2.6), Aldous's tightness conclusion (2.7), Kurtz (2.8), test functions (2.9), martingale approximations (2.10)","state":"partial"},{"id":"Layer 3","remaining":"measurable largest jump and [0,1] extrema (3.1); first passage (3.2), composition (3.3), Vervaat transform (3.4)","state":"partial"},{"id":"Layer 4","remaining":"Donsker's theorem in D (4.2), random-walk and Lévy limits (4.3–4.5)","state":"partial"}],"readme_sha":"40f28af4598ce5ed239cc30429b15cca06a22b5aeb5758872158db5f5cda31cc","roadmap":"SkorokhodSpace","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SkorokhodSpace

This file documents the status of the SkorokhodSpace roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the half-line and unit-interval Skorokhod spaces, their topology, their Borel structure, restrictions, shifts and concatenation. Layer 2 has relative compactness and convergence in law from tightness, but not the tightness criterion. Layer 3 has the running supremum and the continuous-limit theorem, and Layer 4 has only its step paths.

### Named results

- **Polishness of the Skorokhod space** — for complete separable `E` the half-line J1 space is [Polish](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Complete.html#TauCeti.Cadlag.polishSpace) (Ethier–Kurtz, Theorem 5.6), and its J1 metric is complete whenever `E` is.
- **Relative compactness in `D`** — for complete `E`, a set of paths has [compact closure](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Compact.html#TauCeti.Cadlag.isCompact_closure_iff) exactly when it satisfies compact containment on bounded horizons and its modulus `w'` is uniformly small (Ethier–Kurtz, Theorem 6.3).
- **Convergence in law from tightness and finite-dimensional laws** — random paths with tight laws whose finite-dimensional laws converge at the times of a dense set [converge in law](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/FiniteDimensional.html#TauCeti.Cadlag.tendstoInDistribution_of_isTight). Conversely, finite-dimensional laws converge [at the times where the limit almost surely does not jump](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/FiniteDimensional.html#MeasureTheory.TendstoInDistribution.cadlag_eval) (Ethier–Kurtz, Theorem 7.8).
- **Continuous limits in law** — a limit in law [has almost surely continuous paths exactly when the jump functionals tend to zero](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/JumpFunctional.html#MeasureTheory.TendstoInDistribution.ae_continuous_iff_tendstoInDistribution_jumpFunctional). At such limits, [every Borel functional continuous for locally uniform convergence passes to the limit](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/JumpFunctional.html#MeasureTheory.TendstoInDistribution.cadlag_comp_of_ae_continuous) (Ethier–Kurtz, Theorem 10.2).
- **Skorokhod's representation theorem** — on a metrizable second-countable standard Borel space, weakly convergent laws are realised by random elements on `[0,1]` that [converge almost surely](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/ProbabilityMeasure/Skorokhod/Representation.html#MeasureTheory.ProbabilityMeasure.exists_tendsto_ae_of_tendsto).

### Notable definitions and infrastructure

- **The Ethier–Kurtz J1 metric** [`Cadlag.j1EDist`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/J1EDist.html#TauCeti.Cadlag.j1EDist) is itself complete. Convergence is characterised by [time changes with vanishing displacement](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Convergence.html#TauCeti.Cadlag.tendsto_iff_exists_orderIso), and this criterion is how every continuity statement in the roadmap is proved.
- **The càdlàg modulus `w'`** [`cadlagModulus`](https://taucetiproject.org/docs/TauCeti/Topology/Order/Cadlag/Modulus.html#TauCeti.cadlagModulus) is upper semicontinuous along J1 convergence and Borel. It is the quantity that the compactness theorem, Aldous's condition and the future tightness criterion all control.
- **The unit-interval space** [`CadlagUnit`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/Basic.html#TauCeti.CadlagUnit), with Billingsley's metric, and the Borel [rescaled restrictions](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Unit/Restriction.html#TauCeti.Cadlag.restrictUnit) from the half-line. J1 convergence is equivalent to convergence of the restrictions at continuity times of the limit. This is what the `[0,1]` statements of Layers 3 and 4 work through.

### Roadmap coverage

- **Layer 1 is done.** It includes the unit interval (1.3), the countability of a law's fixed jump times and the `[0,1]` evaluation theory (1.4), and shift, stopping and concatenation (1.5).
- **Layer 2 is partial.**
  - Items 2.1–2.4 are done.
  - Item 2.6 is done except for the criterion through restrictions (`tendsto_iff_tendsto_map_restrictUnit`).
  - Item 2.7 has its modulus estimate, but not the tightness conclusion, which needs 2.5.
  - Items 2.5 and 2.8–2.10 are untouched: the tightness criterion, Kurtz's criterion, test functions with the one-point compactification, and martingale approximations.
- **Layer 3 is partial.**
  - Item 3.1 is done on the half-line. The Borel measurability of the largest jump and the extrema on `[0,1]` are missing.
  - Item 3.5 is done.
  - Items 3.2–3.4 are untouched: first passage, composition, and the Vervaat transform.
- **Layer 4 is partial.** Item 4.1 is done: step paths, their measurability, and the comparison with polygonal paths in probability and in law. Items 4.2–4.5 are untouched.

## The frontier

- **The tightness criterion (2.5)**: relative compactness (2.4) is proved, so what remains is the transfer to laws through Prokhorov's theorem, together with the variant using tightness at the times of a dense set. Aldous's criterion (2.7) then follows from the modulus control already proved, and 2.9 also depends on 2.5.
- **Convergence through restrictions (2.6)**: show that laws converge on the half-line exactly when their images under `restrictUnit t` do, for every `t` at which the limit almost surely does not jump. Its inputs are all in place: the pathwise restriction criterion, measurability of restrictions, fixed-jump countability and the mapping theorem.
- **Extrema on `[0,1]` and the largest jump (3.1)**: these are now unblocked by the unit-interval space and Borel restrictions. Still needed are the continuity of the supremum, infimum and largest jump on `D([0,1];ℝ)`, and from it the Borel measurability of the half-line largest jump.
- **Donsker's theorem in `D` (4.2)**: 4.1 is done. Besides 4.1, the README's route needs the restriction criterion of 2.6 and StochasticCalculus §1.5's convergence of polygonal paths.
- **First-passage times (3.2)**: none of it is defined yet. The continuity of the supremum at continuity times, which its continuity proof uses, is proved.
