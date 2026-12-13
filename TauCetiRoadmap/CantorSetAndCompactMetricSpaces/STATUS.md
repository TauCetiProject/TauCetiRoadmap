<!--tauceti-status:v1 {"roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.1 embeddings in Cantor space, 1.2 closed embeddings of zero-dimensional Polish spaces in Baire space, 1.3 bijective images","state":"untouched"},{"id":"Layer 2","remaining":"2.2: subsets of the real line homeomorphic to Cantor space (nonempty, compact, perfect, empty interior)","state":"partial"},{"id":"Layer 3","remaining":"3.1 Alexandrov–Urysohn, 3.2 the irrationals, 3.3 sequences with infinitely many ones","state":"untouched"},{"id":"Layer 4","remaining":"4.1 Sierpiński's theorem; needs 1.1","state":"untouched"}],"readme_sha":"fd7df499de1f31f1d6492d1491cf9b3508624fd600884cf1e57ac4d7cc3fbdff","roadmap":"CantorSetAndCompactMetricSpaces","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: CantorSetAndCompactMetricSpaces

This file documents the status of the CantorSetAndCompactMetricSpaces roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Brouwer's theorem, the first of the roadmap's four headline characterisations, is proved, so Layer 2 is half done; its real-line form is still missing. Nothing has landed yet for Layer 1 (embeddings of zero-dimensional spaces), Layer 3 (Alexandrov–Urysohn and the irrationals) or Layer 4 (Sierpiński's theorem for `ℚ`).

### Named results

- **Brouwer's characterisation of Cantor space** — a topological space is homeomorphic to `ℕ → Bool` if and only if it is nonempty, compact, metrizable, totally disconnected and has no isolated points ([`nonempty_homeomorph_cantor_iff`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor_iff)).
- **Brouwer's theorem, sufficiency direction** — a nonempty compact Hausdorff second countable totally disconnected space with no isolated points is homeomorphic to Cantor space. For compact spaces these hypotheses amount to the metrizable ones, so this form is convenient when a metric is not already at hand ([`nonempty_homeomorph_cantor`](https://taucetiproject.org/docs/TauCeti/Topology/Instances/CantorSpace/Characterization.html#TauCeti.nonempty_homeomorph_cantor)).

### Roadmap coverage

Layer 2 is partial: milestone 2.1 (Brouwer's theorem) is done, and 2.2, which characterises the subsets of `ℝ` homeomorphic to Cantor space as the nonempty compact perfect sets with empty interior, remains. Layers 1, 3 and 4 are untouched: none of the embedding theorems 1.1–1.3, the Alexandrov–Urysohn theorem and its two applications (3.1–3.3), or Sierpiński's theorem (4.1) has landed.

## The frontier

- **Cantor sets in the real line (2.2)** — derive `nonempty_homeomorph_cantor_iff_of_real` from Brouwer's theorem. The only new ingredient is that a compact subset of `ℝ` with empty interior is totally disconnected, because preconnected subsets of `ℝ` are intervals. This finishes Layer 2.
- **Embeddings in Cantor space (1.1)** — a space embeds in `ℕ → Bool` exactly when it is T0, second countable and zero-dimensional, by coding points by membership in a countable clopen basis. It needs only Mathlib, and together with Brouwer's theorem it is all that Sierpiński's theorem needs from earlier layers.
- **Sequences with infinitely many ones (3.3)** — the run-length homeomorphism from Baire space onto the sequences in `ℕ → Bool` with infinitely many `true` values. It is self-contained and uses only the cylinder basis.
- **The Alexandrov–Urysohn theorem (3.1, then 3.2)** — build the infinitely branching clopen scheme on a zero-dimensional Polish space in which compact sets have empty interior. Applying it to the irrationals (3.2) is then short.
- **Sierpiński's characterisation of `ℚ` (4.1)** — blocked on 1.1. Once that is in, the route is to embed with dense range in Cantor space via Brouwer's theorem, translate away from the eventually constant sequences, map into `(0, 1)` by binary expansion and finish with Cantor's back-and-forth theorem.
