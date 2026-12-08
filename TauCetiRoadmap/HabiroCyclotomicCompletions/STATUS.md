<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: the presentation by (q^m-1)^k and the theorem that no ideal-adic completion recovers R[q]^S","state":"partial"},{"id":"Layer 2","remaining":"digit multiplication with finite normalization (§2.2), the inverse of q and the Laurent presentation (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"the exponential Taylor coordinate, naturality and q to q^a power maps, close-root re-expansion","state":"partial"},{"id":"Layer 4","remaining":"everything except the finite-extension separation transfer: order adjacency, monic separation, Taylor rigidity and beyond","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"3a34643b4472678ed6dc1bc956200038cb8e607246482ef8e3b09ae91d93968a","roadmap":"HabiroCyclotomicCompletions","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The completions `R[q]^S` are built with their topology, universal property, finite quotients and changes of presentation. The full ring has its factorial digits and arbitrary factorial series, and the elementary q-series toolkit is now essentially complete. Layers 1–3 are each partial, with what remains mostly in §1.4, §§2.2–2.3 and §§3.2–3.3. Rigidity has one supporting lemma. Modules, components and the reference calculations (Layers 5–6) have not begun.

### Named results

- **The universal property of the cyclotomic completion** — a ring map from `R[q]` to a complete Hausdorff ring that sends some cyclotomic ideal into every neighbourhood of zero extends uniquely to a continuous map on `R[q]^S` ([existsUnique_continuous_comp_fromPoly_eq](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Topology.html#TauCeti.CycloCompletion.existsUnique_continuous_comp_fromPoly_eq)).
- **The normalized factorial expansion** — every element of the full Habiro ring is uniquely `Σ a_n(q) P_n(q)` with `deg a_n ≤ n` ([existsUnique_factorialExpansion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/FactorialExpansion.html#TauCeti.CycloCompletion.existsUnique_factorialExpansion)), and is the factorial series of these digits ([factorialSeries_factorialDigit](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Series.html#TauCeti.CycloCompletion.factorialSeries_factorialDigit)).
- **The digits of Kontsevich's element** — `F = Σ (q;q)_n` has every normalized digit equal to one ([factorialDigit_kontsevich](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Series.html#TauCeti.CycloCompletion.factorialDigit_kontsevich)).
- **The q-binomial theorem** — `E_q(at)U_q(t) = Σ (a;q)_n tⁿ/(q;q)_n` whenever every `1-qⁿ` is a unit ([rescale_qPochhammerSeries_mul_qPochhammerInvSeries](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Series.html#TauCeti.rescale_qPochhammerSeries_mul_qPochhammerInvSeries)). Euler's reciprocal identity `E_q U_q = 1` is a separate theorem ([qPochhammerSeries_mul_qPochhammerInvSeries](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Series.html#TauCeti.qPochhammerSeries_mul_qPochhammerInvSeries)).
- **Integrality of the plethystic exponential** — for `F` with integral Laurent coefficients, `PE(F)` lies in the image of `ℤ((q))[[t]]`, and that lift is unique ([exists_map_eq_plethysticExp](https://taucetiproject.org/docs/TauCeti/RingTheory/QCalculus/Plethystic/Basic.html#PowerSeries.exists_map_eq_plethysticExp)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) is indexed by the monoid of actual cyclotomic products, which keeps characteristic two honest. Polynomial-family limits and [cofinal equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/FamilyLimit.html#TauCeti.PolyFamilyLimit.cofinalEquiv) handle every change of presentation.
- **Factorial series** ([factorialSeries](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Factorial/Series.html#TauCeti.CycloCompletion.factorialSeries)) sum `Σ b_n P_n` for any polynomial coefficients. A [summability criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Topology.html#TauCeti.CycloCompletion.summable_iff_forall_eventually_proj_eq_zero) (eventual vanishing modulo each index) supports them, and they are what §2.3's series for `q⁻¹` will be written in.
- **Root evaluation and the additive Taylor map** ([taylorAt](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor.html#TauCeti.CycloCompletion.taylorAt)) expand an element at a root of `Φ_n` in any coefficient algebra. These are the inputs to Layer 4's rigidity.

### Roadmap coverage

Layer 1 is partial. §1.1 now has the series Jackson derivatives, the Jackson exponential with uniqueness, `E_q`, `U_q`, the q-binomial series and the logarithm of `E_q`. It also has the integral infinite Pochhammer product, the plethystic exponential with integrality, and Euler's raw identity. §§1.2, 1.3 and 1.5 were already done. §1.4 still lacks the presentation by `(q^m-1)^k` and the theorem that no ideal-adic completion recovers `R[q]^S`. Layer 2 is partial: §2.1 is done, but digit multiplication (§2.2) and the inverse of `q` (§2.3) are untouched. Layer 3 is partial: §3.1 is done apart from the exponential coordinate, while §3.2 and §3.3 are untouched. Layer 4 is partial only nominally. §4.3's finite-extension separation transfer is [proved](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Finite.html#IsHausdorff.of_finite_of_isTorsionFree), but none of its theorems are. Layers 5 and 6 are untouched.

## The frontier

- **The unit `q` and the Laurent presentation** — prove `q⁻¹ = Σ qⁿ P_n` from `q Σ_{n<N} qⁿ P_n = 1 - P_N`, and check that its digits are `qⁿ` (§2.3). Factorial series are now in place for this.
- **Digit arithmetic** — multiplication followed by finite normalization with upward carries, tested on the digits of `F²` (§2.2).
- **The `(q^m-1)^k` presentation** — finish §1.4 with this cofinal presentation and the theorem that no ideal-adic completion recovers `R[q]^S`.
- **Naturality, power maps and close-root re-expansion** — functoriality of evaluation and Taylor maps, the maps `q ↦ q^a`, and convergent p-adic re-expansion between close roots (§§3.2–3.3). These are the last prerequisites for rigidity.
- **Taylor rigidity** — Layer 4's summit, injectivity of the Taylor expansion on connected order sets. Order adjacency (§4.1), monic separation (§4.2) and §3.3 must come first.
