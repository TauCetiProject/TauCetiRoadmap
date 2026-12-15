<!--tauceti-status:v1 {"roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cramér's decomposition theorem: X + Y normal with X, Y independent forces both normal","state":"untouched"},{"id":"Layer 2","remaining":"2.2 moments from C^(2k) characteristic functions, 2.3 exponential moments from analyticity, 2.4 Marcinkiewicz's theorem","state":"partial"},{"id":"Layer 3","remaining":"Pólya's theorem and the Herschel–Maxwell theorem","state":"untouched"},{"id":"Layer 4","remaining":"the Darmois–Skitovich theorem and the Kac–Bernstein theorem","state":"untouched"},{"id":"Layer 5","remaining":"independence of sample mean and sum of squared deviations; Lukacs' gamma characterization (forward direction)","state":"untouched"}],"readme_sha":"10c7a661831500912bddbc13b31a0dcbef7a92c76172d5397c7fbd509674eb03","roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: CharacterizationsOfTheNormalLaw

This file documents the status of the CharacterizationsOfTheNormalLaw roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one milestone is in: the tail-recursion moment criterion of §2.1, so Layer 2 is partial. None of the headline characterizations has been proved. Cramér's decomposition theorem, Marcinkiewicz's theorem, Pólya's and Herschel–Maxwell's theorems, the Darmois–Skitovich and Kac–Bernstein theorems, the sample-mean characterization and Lukacs' gamma characterization are all still open.

### Named results

- **A tail recursion gives all moments**: if the tail `N(x) = P(|X| ≥ x)` satisfies `N(Cx) ≤ q N(x)` for all large `x`, for every `q ∈ (0, 1)`, then `X` lies in `Lᵖ` for every finite `p` ([`memLp_of_tail_le_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.memLp_of_tail_le_mul)). It is stated for a.e. measurable functions on any finite measure space, which is more general than the README's probability law on `ℝ`. The intermediate polynomial decay `N(x) = O(x^(-a))` for every `a` is also available ([`isBigO_measureReal_le_abs_of_tail_le_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.isBigO_measureReal_le_abs_of_tail_le_mul)).

### Notable definitions and infrastructure

- **Holomorphic logarithms on convex domains.** Two results are already in place for step 3 of Cramér's route, writing a zero-free entire moment generating function as `exp` of an entire function. The first is that convex sets are simply connected ([`Convex.isSimplyConnected`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SimplyConnected.html#Convex.isSimplyConnected)). The second is the holomorphic branch of `log ∘ g` on a simply connected domain ([`exists_differentiableOn_eqOn_exp_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/BranchLogRoot.html#TauCeti.exists_differentiableOn_eqOn_exp_comp)).
- **Gamma laws.** The converse direction of Lukacs' theorem is already in place: for independent gamma variables with a common rate, the ratio and the sum are independent ([`indepFun_div_add_of_hasLaw_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gamma/Beta.html#TauCeti.Probability.indepFun_div_add_of_hasLaw_gammaMeasure)). The gamma moment generating function needed for the identification step is also there ([`mgf_id_gammaMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gamma/Basic.html#TauCeti.Probability.mgf_id_gammaMeasure)).

### Roadmap coverage

Layer 2 is partial: §2.1 is done. The other three milestones have not been found in the tree:

- §2.2, even derivatives of a characteristic function give even moments;
- §2.3, analytic characteristic functions have exponential moments;
- §2.4, Marcinkiewicz's theorem.

Layers 1, 3, 4 and 5 are untouched. The tree has no declarations realising any of these:

- Layer 1: Cramér's theorem;
- Layer 3: Pólya's theorem or the Herschel–Maxwell theorem;
- Layer 4: the Darmois–Skitovich theorem or the Kac–Bernstein theorem;
- Layer 5: the sample-mean–sum-of-squares characterization or Lukacs' theorem.

## The frontier

- **Cramér's decomposition theorem (§1.1).** The whole proof remains. That covers Gaussian tails passing to the summands, an entire zero-free moment generating function, a logarithm of degree at most two, and the identification. Its complex-analytic suppliers (the branch logarithm and simple connectivity of convex sets) are already in the tree. Pólya's theorem and the last step of Darmois–Skitovich both depend on it.
- **Even derivatives give even moments (§2.2).** A Fatou argument on second differences of the characteristic function. It has no prerequisite inside the roadmap and unlocks §2.3.
- **Exponential moments from analyticity, then Marcinkiewicz (§2.3–2.4).** Cauchy estimates turn holomorphy of the characteristic function on a disc into exponential moments. Then comes the ridge-inequality argument showing that `exp` of a polynomial of degree at least three is never a characteristic function. These depend on §2.2.
- **Lukacs' gamma characterization (§5.2).** This one is independent of every other layer. The backward direction and the gamma Laplace transforms are already in the tree. What remains is the forward direction: the two differential equations for the Laplace transforms, the non-degeneracy argument, and the identification.
- **Sample mean versus sum of squared deviations (§5.1).** §2.1 now supplies the moment step. What remains is the tail estimate for the maximum, the characteristic-function equation `(φ'/φ)' = −σ²`, and its solution on the whole line.
