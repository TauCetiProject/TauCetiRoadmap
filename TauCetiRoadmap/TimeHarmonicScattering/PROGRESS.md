# Progress log: TimeHarmonicScattering

An append-only record of what landed on the TimeHarmonicScattering roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"bc187ea265e6d679d96f9438cf4c014d604bfc54","prs":[60035],"roadmap":"TimeHarmonicScattering","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
## TimeHarmonicScattering: 2026-12-15 to 2026-12-16 (`bc187ea` to `ec0b239`)

The roadmap's first result is the fundamental solution of the Helmholtz equation in every dimension (TauCeti#60035). The [Helmholtz kernel](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel) is `Φ_k(x) = (i/4)(k/(2π|x|))^ν H⁽¹⁾_ν(k|x|)` with Bessel order [ν = (d − 2)/2](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.besselIndex), set to `0` at the origin. For `k > 0` it [solves ΔΦ_k + k²Φ_k = 0 away from the origin](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.laplacian_helmholtzKernel) and is [real analytic there](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.contDiffAt_helmholtzKernel). It also reduces to the classical closed forms: [e^{ik|x|}/(4π|x|) in space](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel_of_finrank_eq_three) and [(i/4)H⁽¹⁾_0(k|x|) in the plane](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Helmholtz/Kernel.html#TauCeti.helmholtzKernel_of_finrank_eq_two).

The proof follows the roadmap's route through two general tools. One is the [radial Laplacian](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/NormPow.html#ContDiffAt.laplacian_comp_norm') `F″ + ((d − 1)/r)F′` for vector-valued radial functions. The other is the [transformed Bessel equation](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/Hankel.html#Complex.cpow_neg_mul_hankelH1_const_mul_ode) (DLMF 10.13.4) for `z^{−ν}H⁽¹⁾_ν(kz)`, which comes with its derivative and analyticity on the slit plane.

The kernel's behaviour at the origin has not landed yet, and neither have the comparison with the Newtonian kernel or the distributional equation `∫Φ_k(Δφ + k²φ) = −φ(0)`. So the point source is not yet visible in Lean. Nothing has started on Green's formulas, radiation or far fields.
