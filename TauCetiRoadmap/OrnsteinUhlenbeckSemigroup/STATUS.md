<!--tauceti-status:v1 {"roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Mehler's kernel as a density with its Hermite series (1.2); reversibility and the L² symmetry of P_t (1.3)","state":"partial"},{"id":"Layer 2","remaining":"the generator, backward equation, Dirichlet form, gradient commutation and Hermite eigenfunctions","state":"untouched"},{"id":"Layer 3","remaining":"variance and entropy decay, Nelson's hypercontractivity and its sharpness","state":"untouched"}],"readme_sha":"25c2025da7839f42ec64e889010eb70f8484e02e4c85e644d36fa880bc7a551e","roadmap":"OrnsteinUhlenbeckSemigroup","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: OrnsteinUhlenbeckSemigroup

This file documents the status of the OrnsteinUhlenbeckSemigroup roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The kernels, the semigroup on functions, the semigroup law, Mehler's integral form, Gaussian invariance and the L^p contraction are proved. That covers most of Layer 1, but Mehler's kernel and reversibility are still open. The generator, its eigenfunctions, the decay estimates and Nelson's hypercontractivity (Layers 2 and 3) have not begun.

### Named results

- **The semigroup law** — running the Ornstein–Uhlenbeck kernel for time t and then for time s is running it for time s + t ([`ouKernel_comp`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouKernel_comp)). On functions, the same law holds as P_t(P_s f) = P_(s+t) f wherever f is integrable against the kernel ([`ouSemigroup_ouSemigroup`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouSemigroup_ouSemigroup)).
- **Mehler's form of the semigroup** — P_t f(x) is the mean of f(e^(−t)x + √(1 − e^(−2t))z) for z standard Gaussian ([`ouSemigroup_eq_integral_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouSemigroup_eq_integral_stdGaussian)).
- **Invariance of the Gaussian** — for t ≥ 0 the standard Gaussian law is invariant under the Ornstein–Uhlenbeck kernel ([`invariant_ouKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.invariant_ouKernel)), so the semigroup preserves Gaussian means.
- **The L^p contraction** — for t ≥ 0 the semigroup is a contraction of L^p of the Gaussian for every 1 ≤ p ≤ ∞ ([`eLpNorm_ouSemigroup_le_eLpNorm`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm)). This includes the p = ∞ case, which the roadmap did not ask for.
- **Linear eigenfunctions** — the semigroup scales a linear function ⟪v, ·⟫ by e^(−t) at every real time ([`ouSemigroup_inner`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouSemigroup_inner)). This is the degree-one instance of the Hermite eigenfunction statement that Layer 2 asks for.

### Notable definitions and infrastructure

- **The Ornstein–Uhlenbeck kernel** ([`ouKernel`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouKernel)) is defined as the noising kernel with signal level e^(−2t). This gives the semigroup law and the Markov property directly from the noising kernel's composition law. It also lets later layers move freely between the kernel picture and the explicit Gaussian picture.
- **The semigroup on functions** ([`ouSemigroup`](https://taucetiproject.org/docs/TauCeti/Probability/OrnsteinUhlenbeck/Basic.html#TauCeti.Probability.ouSemigroup)) comes with positivity, order preservation, fixing of constants and linearity on integrable functions. The generator and the decay estimates will be stated against this API.
- **Contraction under an invariant kernel** ([`Kernel.Invariant.eLpNorm_integral_le_eLpNorm`](https://taucetiproject.org/docs/TauCeti/Probability/Kernel/Invariance.html#ProbabilityTheory.Kernel.Invariant.eLpNorm_integral_le_eLpNorm)) is a general fact: averaging against a Markov kernel contracts L^p of any invariant measure. It does not depend on the Ornstein–Uhlenbeck setting.

### Roadmap coverage

Layer 1 is partial. Section 1.1 (kernels, semigroup, Mehler form, constants, order, L^p contraction) is done, and so is the invariance consequence in 1.3. Section 1.2 (Mehler's kernel as a density with respect to the Gaussian, and the Hermite series) has not landed. Neither has the rest of 1.3: reversibility, the L² symmetry of P_t, and the transport of densities. Layer 2 (generator, backward equation, Dirichlet form, gradient commutation, Hermite eigenfunctions) is untouched, apart from the degree-one eigenfunction check above. Layer 3 (variance and entropy decay, Nelson's theorem and its sharpness) is untouched.

## The frontier

- **Mehler's kernel** — show that for t > 0 the kernel has the explicit Mehler density with respect to the Gaussian, and prove the multi-index Hermite series for that density. The roadmap's route compares the Lebesgue densities of the two Gaussians it cites from Tau Ceti.
- **Reversibility** — prove that the kernel is reversible for the Gaussian when t ≥ 0. The roadmap derives this from the symmetry of Mehler's kernel, so it waits on the item above. Once it lands, the L² symmetry of P_t and the transport of densities follow.
- **The generator and the backward equation** — define L f = Δf − ⟪x, ∇f⟫ and show that the time derivative of P_t f is P_t(Lf) for C² functions of polynomial growth. The roadmap's prerequisite is Gaussian integration by parts from RandomMatrices or MathematicalStatisticsFoundations.
- **Hermite eigenfunctions** — prove L H_α = −|α| H_α and P_t H_α = e^(−|α|t) H_α for every multi-index. Only the linear case exists so far.
- **Decay estimates and Nelson's theorem** — prove the variance decay through the Hermite basis, then the entropy decay and hypercontractivity from the Gaussian logarithmic Sobolev inequality. The L^p contraction proved so far is only the case q = p.
