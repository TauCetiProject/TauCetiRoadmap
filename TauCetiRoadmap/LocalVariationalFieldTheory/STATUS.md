<!--tauceti-status:v1 {"roadmap":"LocalVariationalFieldTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the glued bundle JʳE with prolongation and contact ideal, smooth finite-stage forms and their sheaf, the D_H⁰ sign comparison and completion","state":"partial"},{"id":"Layer 2","remaining":"the density-valued Euler source on bundles, Lepage equivalents, horizontal homotopies, source-form uniqueness and §2.3","state":"partial"},{"id":"Layer 3","remaining":"bundle transposes and Hermitian adjoint, §§3.2–3.9, and the Dirac density, currents and Grassmann extension","state":"partial"},{"id":"Layer 4","remaining":"the Noether I current and its divergence identity, the improvement law, gauge superpotentials and the Yang–Mills comparison","state":"partial"},{"id":"Layer 5","remaining":"the bundle form of §5.1 with support and compact-support converse, and §§5.2–5.7","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"47fedc4f340766bccae038b6f9bf231e7eef12e8f2da6b9acfa2d082eee6ae47","roadmap":"LocalVariationalFieldTheory","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: LocalVariationalFieldTheory

This file documents the status of the LocalVariationalFieldTheory roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic core of the variational calculus is in place on the polynomial jet model: the variational bicomplex, the Euler operator with its first variation formula, the null-Lagrangian theorem and Noether's second theorem. The matrix and Spin side of the finite Dirac model and real descent (§1.2) are complete. Nothing yet lives on a smooth bundle: the glued jet bundle, the locally finite-order sheaf, global variational cohomology, most of Layer 3's models and all of Layer 6 are missing.

### Named results

- **Noether's second theorem (polynomial jets)**: for a gauge generator G linear and homogeneous in the parameter jets, the identity Gᵗ(E(L)) = 0 holds [exactly when the gauge variation of L is a total divergence](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/NoetherSecond.html#TauCeti.PolynomialJet.forall_generatorTranspose_euler_eq_zero_iff_exists_eq_totalDivergence). The n = 0 case [has no current](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/NoetherSecond.html#TauCeti.PolynomialJet.evolutionaryDeriv_eq_sum_mul_generatorTranspose).
- **Null Lagrangians are total divergences**: over a ℚ-algebra with at least one base direction, every Euler expression of L vanishes [exactly when L is a total divergence](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/NullLagrangian.html#TauCeti.PolynomialJet.forall_euler_eq_zero_iff_mem_range_totalDivergence).
- **The first variation formula**: for every characteristic Q, [pr Q(L) = Σ Qᵃ E_a(L) + Σ D_iΘⁱ](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Euler.html#TauCeti.PolynomialJet.exists_evolutionaryDeriv_eq_finsum_mul_euler_add_totalDivergence), and the Euler expression of an order-r Lagrangian [has order at most 2r](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Euler.html#TauCeti.PolynomialJet.euler_mem_stage).
- **The Dirac Clifford–Spin comparison**: the real Clifford representation of Cl(3,1) on ℂ⁴, sending v to −iC(v), [restricts on Spin(3,1) to the Weyl action](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Dirac/ThreeOne.html#TauCeti.diracClifford_spinGroup) diag(A, (A†)⁻¹), an acceptance headline.
- **Lorentz covariance of the Dirac matrices**: [Σ_μ (Λ⁻¹)^ν_μ Γ^μ ρ_W(s) = ρ_W(s)Γ^ν](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Dirac/Covariance.html#TauCeti.sum_smul_diracGamma_mul_diracWeyl), the identity behind ψ′(x) = ρ_W(A)ψ(Λ⁻¹x).

### Notable definitions and infrastructure

- The polynomial variational bicomplex: [contact forms](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Bicomplex.html#TauCeti.PolynomialJet.contactForm) θᵃ_I and the [horizontal differential](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Bicomplex.html#TauCeti.PolynomialJet.horizontalDiff) d_H, with d_H² = d_V² = d_Hd_V + d_Vd_H = 0. It rests on an [algebraic de Rham DG algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/Basic.html#TauCeti.KaehlerDeRham.isDGAlgebra), which also supplies §1.4's d_alg.
- [`JetAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Jet/Higher.html#TauCeti.JetAt) together with the higher-order Faà di Bruno coordinate changes. These satisfy a [cocycle law](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Jet/HigherOrder.html#TauCeti.jetCoordChange_comp), are [smooth on chart domains](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Jet/HigherOrder.html#TauCeti.contDiffOn_jetCoordChange) and are [affine at top order](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Jet/HigherOrder.html#TauCeti.jetCoordChange_last_sub).
- The [transposed linearization](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Euler.html#TauCeti.PolynomialJet.linearizationTranspose) ℓ_gᵗ, behind the Euler operator, the [Euler chain rule](https://taucetiproject.org/docs/TauCeti/Geometry/Variational/PolynomialJet/Substitution.html#TauCeti.PolynomialJet.euler_substitution) for differential substitutions (order at most 2r + 2s) and Noether II's generator transpose.

### Roadmap coverage

**Layer 1** is partial. §1.2 is done, both the categorical equivalence and its polynomial-jet transport. §1.1 has jets of every order in a chart, with smooth Faà di Bruno transitions, the top-order affine law and realisation by global smooth sections. The glued bundle JʳE, holonomic prolongation, the contact ideal, connection splittings and the P1.0 comparison are absent. In §1.3 the polynomial bicomplex is done, but smooth finite-stage forms, sheafification and the map to smooth contact forms are not. In §1.4 only d_alg² = 0 exists; the signed d_H = (−1)^q D_H⁰ comparison and the zero-section completion do not.

**Layer 2** is partial. On polynomial jets, §2.1's Euler operator, first variation and 2r bound, §2.2's local converse and §2.4's two qualifications are proved, and the bundle fundamental lemma is in place. The density-valued Euler source on bundles, the global boundary form and Lepage equivalents, the horizontal homotopies, source-form uniqueness and all of §2.3 remain.

**Layer 3** is partial: the §3.10 matrix side and the polynomial part of §3.1 are done. Bundle transposes, the Hermitian adjoint, §§3.2–3.9 and the Dirac density are missing.

**Layers 4 and 5** are partial only narrowly: the polynomial evolutionary prolongation and polynomial Noether II (§5.1) exist, but the Noether I current and §§5.2–5.7 do not.

**Layer 6** is untouched.

## The frontier

- **Noether I (Layer 4)**: the prolongation pr Q and the first variation formula are in place, so the polynomial current Θ − K with divergence −⟨E(L), Q⟩ is close. The improvement law, gauge superpotentials and the Yang–Mills comparison remain.
- **The global jet bundle JʳE (§1.1)**: glue the chartwise jets using the smooth transitions and cocycle law that now exist. Then prove the global affine structure over Jʳ⁻¹E and define holonomic prolongation and the contact ideal.
- **From polynomial to smooth forms (§§1.3–1.4)**: build the smooth finite-stage contact forms and the locally finite-order sheaf, map the polynomial bicomplex into them, and prove the source sign comparison d_H = (−1)^q D_H⁰.
- **The bundle Euler source and source-form uniqueness (§§2.1–2.2)**: carry the polynomial first variation over to density-valued sections. Uniqueness now has both of its inputs, jet realisation and the bundle fundamental lemma. This needs the jet bundle.
- **Noether II on bundles and the gauge identities (§§5.1–5.2)**: prove that the current is supported in supp ε, prove the compact-support converse, and then derive the Maxwell, scalar-electrodynamics and Yang–Mills identities. This waits on the bundle Euler source.
