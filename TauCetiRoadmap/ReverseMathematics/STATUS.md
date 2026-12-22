<!--tauceti-status:v1 {"roadmap":"ReverseMathematics","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"WKL, KL, RT, SRT² and IPHP problems; PA predicates; WKL low/cone-avoidance and KL codes-jump; all five reducibilities of §0.2","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a66b385a8af5289271756d88a0ab94c66d29e34ddf2d7989374937bc4c271954","roadmap":"ReverseMathematics","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ReverseMathematics

This file documents the status of the ReverseMathematics roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first target has been started. §0.1, the external framework of instance–solution problems, exists for the identity, Turing jump and cohesiveness problems, together with ω-model satisfaction and the basic complexity predicates. The reducibilities of §0.2 have not begun. Neither have the internal reversals over `RCA₀` (Layers 1–3) or the Big Three and zoo syntheses (Layer 4). The tree index holds none of the second-order arithmetic models they consume.

### Named results

- **Existence of cohesive sets.** Every sequence of sets of naturals has an infinite set that, for each set in the sequence, is either almost contained in it or almost disjoint from it. This makes the cohesiveness problem total ([`Set.exists_isCohesive`](https://taucetiproject.org/docs/TauCeti/Computability/Cohesive.html#Set.exists_isCohesive), [`Problem.coh_isTotal`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.coh_isTotal)).
- **Jump coding blocks cone avoidance and low solutions.** A problem that codes the jump admits neither cone avoidance nor low solutions ([`CodesJump.not_admitsConeAvoidance`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.CodesJump.not_admitsConeAvoidance), [`CodesJump.not_admitsLowSolutions`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.CodesJump.not_admitsLowSolutions)). The jump problem is the first instance ([`tj_not_admitsConeAvoidance`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.tj_not_admitsConeAvoidance)).
- **ω-models of the jump problem.** An ω-model satisfies the jump problem exactly when it is closed under the jump ([`modelsProblem_tj_iff`](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.modelsProblem_tj_iff)).

### Notable definitions and infrastructure

- **Instance–solution problems.** A [problem](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem) is packaged extensionally, with no solutions off its instances, and [ω-model satisfaction](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.ModelsProblem) is defined on top of it. Every later reducibility and separation is stated in these terms.
- **Separating predicates.** [Admitting cone avoidance](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.AdmitsConeAvoidance), [admitting low solutions](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.AdmitsLowSolutions) and [coding the jump](https://taucetiproject.org/docs/TauCeti/Computability/Problem/Basic.html#TauCeti.ReverseMathematics.Problem.CodesJump) are the invariants that Seetapun's theorem and the zoo separations will preserve or violate.

### Roadmap coverage

Layer 0 is partial. In §0.1 the problem structure, `Problem.of`, totality, `Problem.id`, `Problem.tj`, `Problem.coh` and the ω-model, computable-solution, low-solution, cone-avoidance and jump-coding predicates are all done, and so are the identity-problem targets. Still missing from §0.1:

- the problems `WKL`, `KL`, `RT^n_k`, `SRT²_k` and `IPHP`;
- the predicates for PA-degree coding and admitting solutions in PA;
- the theorems that `WKL` admits low solutions and cone avoidance, and that `KL` codes the jump.

§0.2 has not begun: none of `≤_c`, `≤_sc`, `≤_W`, `≤_sW`, `≤_ω` or the compositional product is in the tree index.

Layers 1, 2, 3 and 4 are untouched. The index has no models of `RCA₀`, no coded sets and no internal principles such as `ModelsKL`. Results proved elsewhere in Tau Ceti, such as the infinite Ramsey theorem and König's lemma for locally finite trees, are classical rather than reverse-mathematical. They do not discharge any of these targets.

## The frontier

- **Tree and Ramsey benchmark problems.** Define `Problem.wkl`, `Problem.kl`, `Problem.rt n k`, `Problem.srt2 k` and `IPHP`, with their totality proofs, to finish the list of problems in §0.1.
- **`KL` codes the jump.** The `CodesJump` predicate is ready, so this is the next §0.1 target. It needs only `Problem.kl` and a tree coding of the jump.
- **Low basis and cone avoidance for `WKL`.** This needs the low basis and cone-avoidance basis theorems, which the README takes from SecondOrderArithmetic §3.2. The tree index does not have them yet.
- **The five reducibilities.** Define `≤_c`, `≤_sc`, `≤_W`, `≤_sW` and `≤_ω` with their preorder laws. Then prove the characterisation `P.AdmitsComputableSolutions ↔ P ≤_c Problem.id` and that `Problem.tj ≤_c P` exactly when `P` codes the jump. The definitions for the computable-solution and jump-coding sides are already in place.
- **Internal framework for Layers 1–4.** Every reversal over `RCA₀` is blocked on the SecondOrderArithmetic roadmap. It must first supply second-order models, `RCA₀`, `WKL₀` and `ACA₀`, and coded sets and trees, none of which appear in the tree index.
