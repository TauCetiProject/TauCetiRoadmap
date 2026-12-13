<!--tauceti-status:v1 {"roadmap":"DecisionTreeComplexity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"representing polynomials, uniqueness of the multilinear representative, and deg(f) ≤ D(f)","state":"untouched"},{"id":"Layer 3","remaining":"Nisan's bound C ≤ s·bs, D ≤ C^(b)·bs, and the corollaries D ≤ bs³ and D ≤ C^(0)·C^(1)","state":"untouched"},{"id":"Layer 4","remaining":"symmetrization, the integer-point lemma (needs Markov's inequality), Nisan–Szegedy and Nisan–Smolensky","state":"untouched"},{"id":"Layer 5","remaining":"Huang's theorem on the cube, deg ≤ s², and bs ≤ 2 s⁴","state":"untouched"}],"readme_sha":"f9f967c9162e98fd3c260a2ca2cf3e25db59106f27d96ab66e768a064acc4676","roadmap":"DecisionTreeComplexity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: DecisionTreeComplexity

This file documents the status of the DecisionTreeComplexity roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: decision trees, certificates, sensitivity and block sensitivity are defined and the chain s(f) ≤ bs(f) ≤ C(f) ≤ D(f) is proved. Nothing has landed for the degree (Layer 2), Nisan's bound and the depth bounds (Layer 3), the polynomial method (Layer 4) or Huang's sensitivity theorem (Layer 5).

### Named results

- **Sensitivity is at most block sensitivity** — single sensitive variables are disjoint sensitive blocks, so s(f) ≤ bs(f) ([`sensitivity_le_blockSensitivity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.sensitivity_le_blockSensitivity)).
- **Block sensitivity is at most certificate complexity** — a certificate meets every sensitive block, and disjoint blocks meet it in distinct variables, so bs(f) ≤ C(f) ([`blockSensitivity_le_certComplexity`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.blockSensitivity_le_certComplexity)).
- **Certificate complexity is at most depth** — the variables a decision tree queries on the path of an input certify the value there, so C(f) ≤ D(f) ([`certComplexity_le_decisionTreeDepth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.certComplexity_le_decisionTreeDepth), via [`isCertificate_queriedVars`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.DecisionTree.isCertificate_queriedVars)).
- **The trivial upper bound** — every Boolean function on n variables is computed by the tree that queries all variables in order, so D(f) ≤ n and the least depth is always attained ([`exists_eval_eq_and_depth_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Basic.html#TauCeti.DecisionTree.exists_eval_eq_and_depth_eq)).

### Notable definitions and infrastructure

- **Decision trees and their complexity** — [`DecisionTree`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Basic.html#TauCeti.DecisionTree) with evaluation and depth, and [`decisionTreeDepth`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Basic.html#TauCeti.decisionTreeDepth) as the least depth of a computing tree; the `queryList` construction, which queries a list of variables and then hands over to a continuation, fits the trees of Layer 3.2, which first read a certificate.
- **Certificate complexity on each value** — [`certComplexityOn`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.certComplexityOn), the C^(b)(f) of the roadmap, with C(f) the larger of the two values; this is the quantity in the depth bound D(f) ≤ C^(b)(f) · bs(f) and in D(f) ≤ C^(0)(f) · C^(1)(f).
- **Block flips and block sensitivity** — [`flipBlock`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.flipBlock) and [`blockSensitivityAt`](https://taucetiproject.org/docs/TauCeti/Combinatorics/DecisionTree/Sensitivity.html#TauCeti.blockSensitivityAt), characterised by bounds on families of disjoint sensitive blocks; `flipBlock` is also all that Huang's theorem in Layer 5.1 needs from this roadmap.

### Roadmap coverage

Layer 1 (sections 1.1–1.4) is done; its worked checks on OR, majority, parity and the four-variable function with s < bs were not seen among the declarations available here. Layers 2, 3, 4 and 5 are untouched.

## The frontier

- **Nisan's bound and the depth bounds (Layer 3)** — C(f) ≤ s(f) · bs(f), D(f) ≤ C^(b)(f) · bs(f), and the corollaries D(f) ≤ bs(f)³ and D(f) ≤ C^(0)(f) · C^(1)(f). Everything they need is now in place in Layer 1.
- **The degree (Layer 2)** — define representing polynomials and deg(f), prove the multilinear representative is unique, and prove deg(f) ≤ D(f) by induction on trees. Depends only on Layer 1 and Mathlib's multivariate polynomials.
- **Huang's theorem (Layer 5.1)** — every set of more than half the vertices of the cube contains a vertex with at least √n neighbours in it. Needs only `flipBlock` from this roadmap, so it can start now, though the sensitivity theorem deg(f) ≤ s(f)² after it also needs Layer 2.
- **Symmetrization (Layer 4.1)** — the Minsky–Papert reduction of a multivariate polynomial to a univariate one of no larger degree; needs Layer 2's `boolVec`.
- **The Nisan–Szegedy inequality (Layer 4.2–4.3)** — bs(f) ≤ 2 deg(f)²; the integer-point lemma rests on Markov's inequality from the PolynomialInterpolationAndBestApproximation roadmap, whose status is not established here.
