<!--tauceti-status:v1 {"roadmap":"AsymptoticSpectra","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"asymptotic spectrum, Zorn/totality steps and the duality theorem (1.2); compactness, asymptotic rank and subrank (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"26bce2a2cd5236794048b80c8b634d7a440fad5fbd6e56697dc6cdd1aae43396","roadmap":"AsymptoticSpectra","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: AsymptoticSpectra

This file documents the status of the AsymptoticSpectra roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 1 are in place. Strassen preorders and the asymptotic preorder are defined, and the asymptotic preorder is known to be a closed Strassen preorder with Strassen's cancellation laws. The asymptotic spectrum, the duality theorem and asymptotic rank and subrank have not begun, and neither have the graph and tensor instances (Layers 2 and 3).

### Named results

- **The asymptotic preorder is a closed Strassen preorder** — for any Strassen preorder, `a ≲ b` (meaning `aⁿ ≤ 2^(o(n)) bⁿ`) is again a Strassen preorder containing `≤`, and its own asymptotic preorder is itself ([`isStrassenPreorder_asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.isStrassenPreorder_asympLE), [`asympLE_asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.asympLE_asympLE)).
- **Strassen's cancellation laws** — in the asymptotic preorder, `a + c ≲ b + c` gives `a ≲ b`; `a·c ≲ b·c` gives `a ≲ b` when `c` is not below `0`; and `n·a ≲ n·b + c` for every `n` gives `a ≲ b` ([`asympLE_cancel`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Cancellation.html#TauCeti.asympLE_cancel)).
- **The one-step extension lemma** — a closed Strassen preorder in which `b` is not below `a` can be enlarged to a Strassen preorder in which `a ≤ b`. This is the step that the Zorn argument for duality iterates ([`isStrassenPreorder_extendLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/Extension.html#TauCeti.isStrassenPreorder_extendLE)).
- **Ordered semirings are Strassen preorders** — the order of an Archimedean ordered commutative semiring of characteristic zero whose elements are all nonnegative, such as ℕ, ℚ≥0 or ℝ≥0, is a Strassen preorder ([`isStrassenPreorder_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.isStrassenPreorder_le)).

### Notable definitions and infrastructure

- **Strassen preorders** ([`IsStrassenPreorder`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder)) ask for the semiring laws only up to `a ≤ b ≤ a`. That is what will later let graphs and tensors be instances without passing to isomorphism classes.
- **The class semiring** ([`IsStrassenPreorder.Classes`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.html#TauCeti.IsStrassenPreorder.Classes)): the equivalence classes form an honest ordered commutative semiring of characteristic zero, so arguments can use ordinary algebra and then be pulled back to the preorder.
- **The asymptotic preorder** ([`asympLE`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.asympLE)), together with a criterion that it is enough to find, for each `ε > 0`, one exponent `N` with `aᴺ ≤ 2^(εN) bᴺ` ([`asympLE_of_forall_exists_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/AsymptoticSpectrum/AsymptoticPreorder.html#TauCeti.asympLE_of_forall_exists_le)).

### Roadmap coverage

Layer 1 is partial. Milestone 1.1 is done except for the second half of the ordered-semiring statement, the identification of the spectrum with order ring homomorphisms to ℝ, which cannot be stated until the spectrum is defined. Of 1.2, only the one-step extension (Lemma B) has landed. Milestone 1.3 is untouched. Layers 2 (graphs) and 3 (tensors) are untouched. Both are built on the Strassen-preorder interface, which did not exist before this work.

## The frontier

- **The asymptotic spectrum and Strassen's duality theorem** (1.2) — define `asymptoticSpectrum` and prove that `a ≲ b` exactly when every spectral point has `φ a ≤ φ b`. Closedness, cancellation and the extension lemma are all available. What remains is the Zorn step, the proof that maximal Strassen preorders are total, and the inf/sup construction of a spectral point from a total preorder.
- **The spectrum of an ordered semiring** (1.1) — show that the spectrum of an ordered semiring is its set of order ring homomorphisms to ℝ. This becomes a short addition as soon as the spectrum is defined.
- **Asymptotic rank and subrank** (1.3) — the spectrum's compactness, and rank and subrank as the largest and least spectral values via Fekete's lemma. These depend on duality.
- **Graphs and Zuiddam's theorem** (Layer 2) — `FinGraph`, the cohomomorphism preorder, and the Shannon capacity as an asymptotic subrank. It needs Layer 1's duality and the strong product and theta function from the supplier roadmap LovaszThetaFunction.
- **Tensors and the exponent ω** (Layer 3) — `CoordTensor`, restriction as a Strassen preorder, flattening ranks as spectral points and `2 ≤ ω ≤ log₂ 7`. None of it has started.
