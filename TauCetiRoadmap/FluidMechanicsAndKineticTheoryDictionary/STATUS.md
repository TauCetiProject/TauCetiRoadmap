<!--tauceti-status:v1 {"roadmap":"FluidMechanicsAndKineticTheoryDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"all of §§1.1–1.7, starting with axisymmetric fields and the elliptic form of the axisymmetric Biot–Savart kernel","state":"untouched"},{"id":"Layer 2","remaining":"all of §§2.1–2.6, including Kelvin–Stuart vortices solving the Liouville equation","state":"untouched"},{"id":"Layer 3","remaining":"all of §§3.1–3.6, from Sobolev norms on lattice tori to the Batchelor law","state":"untouched"},{"id":"Layer 4","remaining":"the Rayleigh and Prandtl numbers, Rayleigh–Bénard convection, horizontal averages and the Nusselt number","state":"untouched"},{"id":"Layer 5","remaining":"the L² distance on the volume-preserving diffeomorphism group","state":"untouched"},{"id":"Layer 6","remaining":"§§6.1–6.3 and 6.5–6.8: Boltzmann kernels and operator, pairing-kernel bound, linearized, Boltzmann–Langevin, tilted and Landau equations","state":"partial"}],"readme_sha":"154be144b1b102f59b6ac5a1309e7cb2c167979280ab06bb5a3aa3c177023e47","roadmap":"FluidMechanicsAndKineticTheoryDictionary","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: FluidMechanicsAndKineticTheoryDictionary

This file documents the status of the FluidMechanicsAndKineticTheoryDictionary roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One section of the dictionary is finished: the Landau collision kernel (§6.4), with its headline divergence identity and all of its Checks. Layer 6 is otherwise unbegun. The tree index shows nothing yet for Layers 1–5: no axisymmetric fields, point vortices, steady Euler flows, MHD, passive scalars on flat tori, Rayleigh–Bénard convection or L² distance on volume-preserving diffeomorphisms.

### Named results

- **The divergence of the Landau kernel**: at `z ≠ 0`, with the weight α differentiable at `|z|`, the rows of `a(z) = α(|z|)(|z|² I − z ⊗ z)` have divergence `−(d − 1) α(|z|) z_i` in every dimension `d`. This is one of the four headline facts of the roadmap's acceptance file ([`sum_fderiv_landauKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kinetic/LandauKernel.html#TauCeti.sum_fderiv_landauKernel)).
- **The Coulomb divergence**: in dimension three, with `α(r) = r⁻³`, the divergence is `−2z/|z|³`. This is the vector field `b` whose distributional divergence produces the `8πf²` term of the Coulomb Landau operator ([`sum_fderiv_landauKernel_coulomb`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kinetic/LandauKernel.html#TauCeti.sum_fderiv_landauKernel_coulomb)).
- **The Landau kernel as a scaled projection**: `a(z)` is `α(|z|)|z|²` times the orthogonal projection onto `z^⊥`. It is therefore positive semidefinite for nonnegative weights and has rank `d − 1` away from the origin where α does not vanish ([`toEuclideanLin_landauKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kinetic/LandauKernel.html#TauCeti.toEuclideanLin_landauKernel), [`posSemidef_landauKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kinetic/LandauKernel.html#TauCeti.posSemidef_landauKernel)).

### Notable definitions and infrastructure

- **The Landau collision kernel** [`landauKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kinetic/LandauKernel.html#TauCeti.landauKernel), defined for every real weight α as a `d × d` real matrix field. Its Checks are proved: trace `(d − 1) α(|z|)|z|²`, homogeneity of degree `γ + 2` for power laws, and `a(Rz) = R a(z) Rᵀ` for orthogonal `R`. These are the algebraic facts the weak form of the Landau operator and its conservation laws (§6.8) rely on.

### Roadmap coverage

Layer 6 is partial: §6.4 is done. Nothing in the tree index realises §6.1 (collision kernels in the σ-representation, the bilinear collision operator, the pairing kernel and its bound by the half-angle moment), §6.2 (the space-homogeneous Boltzmann equation), §6.3 (the momentum-transfer condition), §§6.5–6.7 (the linearized, Boltzmann–Langevin and tilted equations) or §6.8 (the Landau equation). Layers 1–5 are untouched. Searches for axisymmetric fields, the swirl, the Stokes stream function, point vortices, vortex filaments, the Kelvin–Saffman speed, Kelvin–Stuart vortices, locally radial flows, the Rayleigh operator, inviscid damping, lattice-torus Sobolev norms, advection–diffusion, mixing, the Batchelor law, the Rayleigh, Prandtl and Nusselt numbers and the L² distance on diffeomorphisms turn up only supplier material (the whole-space Biot–Savart law, circular flows, Lamb–Oseen, hard-sphere kernels) and nothing of this roadmap's.

## The frontier

- **The Landau equation (§6.8)**: §6.4, its only prerequisite inside the roadmap, is done. What remains is the collision operator `Q_L` in strong and weak form, the equation itself, and the Checks: Maxwellians are equilibria, mass, momentum and energy are conserved, Galilean invariance, and the Coulomb normalisation `div b = −8πδ₀`. It also needs the Maxwellians of HardSphereDynamicsAndKineticLimits §§9.1 and 9.7.
- **The pairing-kernel bound (§6.1)**: this is the second Layer 6 headline of the acceptance file and has not begun. It needs collision kernels in the σ-representation and the half-angle moment `Λ`, and it is what defines the non-cutoff collision operator in weak form.
- **The elliptic form of the axisymmetric Biot–Savart kernel (§1.4)**: this is the Layer 1 headline, `F(s) = (2/k − k)K(k) − (2/k)E(k)` with `k = 2/√(4 + s)`. It needs the Legendre integrals of EllipticIntegrals, which the roadmap names as `TauCeti.Real.legendreK` and `TauCeti.Real.legendreEc`. Layer 1's lower sections (§§1.1–1.3) have not begun either.
- **Kelvin–Stuart vortices solve the Liouville equation (§2.3)**: this is the Layer 2 headline, `−Δψ_ε = −e^(−2ψ_ε)` for `0 ≤ ε < 1`. It is a self-contained computation, but the roadmap's §§2.1–2.2 vocabulary of steady Euler flows and MHD equilibria, which give it its meaning, has not begun.
- **Layers 3–5**: Sobolev norms of every order on lattice tori (§3.1) are the entry point to the passive-scalar and Navier–Stokes sections. Layer 4 starts from the Rayleigh and Prandtl numbers, and Layer 5 is the single definition of the L² distance on volume-preserving diffeomorphisms.
