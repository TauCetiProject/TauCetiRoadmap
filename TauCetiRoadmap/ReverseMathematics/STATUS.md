<!--tauceti-status:v1 {"roadmap":"ReverseMathematics","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"RT, SRT² and IPHP problems; compositional product; TJ ≤_sW KL, KL ≡_ω TJ, KL ≰_c TJ; COH–WKL separations; general ω-separation theorem","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a66b385a8af5289271756d88a0ab94c66d29e34ddf2d7989374937bc4c271954","roadmap":"ReverseMathematics","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: ReverseMathematics

This file documents the status of the ReverseMathematics roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the external framework of problems and reducibilities, is well advanced: weak König's lemma is fully placed in it, including Dzhafarov and Mummert's multi-application closure. Still missing are the Ramsey-type problems, the compositional product, and the comparisons that need them or `COH`. Layers 1–4, the internal reversals over `RCA₀` and their syntheses, have not begun.

### Named results

- **Multi-application closure for weak König's lemma** — anything computably reducible to finitely many adaptive applications of `WKL` reduces to a single one ([`computableReducible_wkl_of_computableReducibleIter`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.computableReducible_wkl_of_computableReducibleIter), Dzhafarov–Mummert Prop. 4.5.5). As a consequence, König's lemma reduces to no finite number of applications of `WKL` ([`not_computableReducibleIter_kl_wkl`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.not_computableReducibleIter_kl_wkl)).
- **The universal characterization of weak König's lemma** — a problem computably reduces to `WKL` exactly when it admits solutions in every PA degree ([`admitsPASolutions_iff_computableReducible_wkl`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.admitsPASolutions_iff_computableReducible_wkl)), and `WKL` reduces to it exactly when it codes PA degrees ([`codesPA_iff_wkl_computableReducible`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.codesPA_iff_wkl_computableReducible)).
- **Low and cone-avoiding solutions for weak König's lemma** — the relativized low basis and cone-avoidance basis theorems, stated as properties of the problem ([`wkl_admitsLowSolutions`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.Problem.wkl_admitsLowSolutions), [`wkl_admitsConeAvoidance`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/WeakKonigLemma.html#TauCeti.ReverseMathematics.Problem.wkl_admitsConeAvoidance)).
- **König's lemma codes the jump** — relative to any set, a computable finitely branching tree built from a matrix enumerating the jump has only paths that compute it ([`kl_codesJump`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/KonigLemma.html#TauCeti.ReverseMathematics.Problem.kl_codesJump), Dzhafarov–Mummert Prop. 3.6.10).
- **ω-models of the benchmark problems** — the Turing ideals satisfying `WKL` are exactly the Scott sets ([`isScottSet_iff_modelsProblem_wkl`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/ScottSet.html#TauCeti.ReverseMathematics.isScottSet_iff_modelsProblem_wkl)), and those satisfying the jump problem are exactly the jump ideals ([`isJumpIdeal_iff_modelsProblem_tj`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/JumpIdeal.html#TauCeti.ReverseMathematics.isJumpIdeal_iff_modelsProblem_tj)).

### Notable definitions and infrastructure

- **Instance–solution problems and their invariants.** A [problem](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem) is packaged extensionally. Admitting computable, low, cone-avoiding or PA solutions, and coding the jump or PA degrees, are the invariants that every separation preserves or violates.
- **The five reducibilities.** Strong and plain [Weihrauch](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Reducibility.html#TauCeti.ReverseMathematics.WeihrauchReducible), strong and plain [computable](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Reducibility.html#TauCeti.ReverseMathematics.ComputableReducible), and [ω-model reducibility](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Reducibility.html#TauCeti.ReverseMathematics.OmegaModelReducible) come with notation, preorder instances and mixed transitivity. That allows chains across the hierarchy.
- **Adaptive finite-application reducibility.** [`ComputableReducibleIter`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Iteration.html#TauCeti.ReverseMathematics.ComputableReducibleIter) counts adaptive queries to a problem and composes counts multiplicatively. It is what lets the closure theorem be stated, and what an argument excluding `COH` from finitely many `WKL` calls would use.

### Roadmap coverage

**Layer 0 is partial.** In §0.1, the identity, jump, cohesiveness, `WKL` and `KL` problems exist with their totality, along with all the complexity predicates. So do the targets for `WKL` (low and cone-avoiding solutions) and for `KL` (it codes the jump, hence PA degrees). The Ramsey problems `RT^n_k`, `SRT²_k` and `IPHP` are not in the tree index.

In §0.2, the five reducibilities, their implications, and the identity, jump and `WKL` characterizations are done. So are the multi-application closure and its consequence for `KL`. Missing:

- the compositional product and the two-call Weihrauch characterization;
- `TJ ≤_sW KL`, `KL ≡_sW WKL * TJ`, `KL ≰_c TJ` and `KL ≡_ω TJ`;
- both `COH`–`WKL` non-reductions;
- the general ω-model separation theorem, of which only the Scott-set case ([`exists_isScottSet_mem_subset`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/ScottSet.html#TauCeti.SecondOrderArithmetic.exists_isScottSet_mem_subset)) exists.

**Layers 1, 2, 3 and 4 are untouched.** The index has no internal principles such as `ModelsKL`, `ModelsRT` or `ModelsPrimeIdeal`. Their supplier has moved, though. SecondOrderArithmetic now provides second-order models, `RCA₀` and `ACA₀` with their ω-model characterizations (for example [`models_RCA0_iff_isTuringIdeal`](https://taucetiproject.org/docs/TauCeti/SecondOrderArithmetic/OmegaModels/Characterization.html#TauCeti.SecondOrderArithmetic.models_RCA0_iff_isTuringIdeal)), coded sets and coded trees. A search of the index found no `WKL₀` and no coded reals.

## The frontier

- **König's lemma against the jump.** `TJ ≤_c KL` follows from `kl_codesJump` together with `codesJump_iff_tj_computableReducible`. What remains is the uniform `TJ ≤_sW KL`, the ω-equivalence `KL ≡_ω TJ` through leftmost paths in jump ideals, and `KL ≰_c TJ`. The last needs a computable finitely branching tree with no `∅'`-computable path.
- **Ramsey and pigeonhole problems.** Define `Problem.rt n k`, `Problem.srt2 k` and `IPHP` with totality proofs. This finishes §0.1 and unblocks the color-count separations of §1.2 and all of §1.4.
- **`COH` versus `WKL`.** The finite-application machinery and PA-degree density are in place for `COH ≰_c WKL`. `WKL ≰_c COH` and the ω-model incomparability still need `COH`'s PA avoidance and the Jockusch–Stephan characterization.
- **Compositional product.** Define `Problem.compProd` and the two-call characterization, then prove `KL ≡_sW WKL * TJ`.
- **Internal König's lemma (§1.1).** `RCA₀`, `ACA₀` and coded finitely branching trees exist, so `ModelsKL` and its equivalence with `ACA₀` are the nearest internal reversal. The `WKL₀` reversals of Layers 2–3 and all of real analysis wait on SecondOrderArithmetic supplying `WKL₀` and coded reals.
