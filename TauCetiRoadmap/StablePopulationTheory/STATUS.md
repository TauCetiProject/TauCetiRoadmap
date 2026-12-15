<!--tauceti-status:v1 {"roadmap":"StablePopulationTheory","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: complex roots have modulus at most ρ, and those of modulus ρ are exactly the z with zᵈ = ρᵈ","state":"partial"},{"id":"Layer 2","remaining":"2.1 renewalSeq and its limit d/μ via the lattice renewal theorem; 2.2 the discrete Lotka theorem","state":"untouched"},{"id":"Layer 3","remaining":"3.2 peripheral spectrum, 3.3 reproductive value, 3.4 period, 3.5 births renewal equation, 3.6 asymptotics of Lᵗ x","state":"partial"}],"readme_sha":"b7104439a9f164a37f2801f700b48ab8696b0bd328c104902a01e67daab82d63","roadmap":"StablePopulationTheory","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: StablePopulationTheory

This file documents the status of the StablePopulationTheory roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's three layers have started. In Layer 1 the Euler–Lotka root is in place, with its existence, uniqueness and comparison with `R₀`, but its complex roots are not. In Layer 3 the Leslie matrix and its characteristic polynomial are in place, but nothing about its spectrum, reproductive value, period or long-run behaviour has landed. Layer 2, with renewal sequences and Lotka's theorem, has not begun.

### Named results

- **Existence and uniqueness of the Euler–Lotka root.** [`existsUnique_eulerLotka_root`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka.html#TauCeti.existsUnique_eulerLotka_root): for a nonnegative net maternity with `k 0 = 0` whose series `∑ k(s) z⁻ˢ` converges to at least one at some `z > 0`, the equation `∑ k(s) ρ⁻ˢ = 1` has exactly one positive root. This is roadmap target 1.1.
- **The root and the net reproductive number.** [`eulerLotka_root_compare`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka.html#TauCeti.eulerLotka_root_compare): for summable `k`, the root `ρ` and `R₀ = ∑ k(s)` lie on the same side of one, with strict inequalities between them when some age at least two is fertile. This is target 1.2.
- **The characteristic polynomial of a Leslie matrix.** [`charpoly_leslie`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.charpoly_leslie): the polynomial is `Xⁿ − ∑ f_a ℓ_a X^(n−1−a)` over any commutative ring. The [net-maternity form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.charpoly_leslie_eq_sub_sum_leslieMaternity) is the version that 3.2 will apply. This is target 3.1.

### Notable definitions and infrastructure

- **Leslie matrices with survivorship and net maternity.** [`leslie`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.leslie), [`survivorship`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.survivorship) and [`leslieMaternity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.leslieMaternity) follow the roadmap's conventions, so that every later Layer 3 target can turn a statement about the matrix into one about the net maternity `k`.
- **Inverse-power series.** The series `∑ k(s) z⁻ˢ` stays summable as `z` grows, is [strictly decreasing](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/InvPowSeries.html#TauCeti.strictAntiOn_tsum_mul_inv_pow) and continuous there, and tends to `k 0` at infinity. Target 1.3 needs the same monotonicity to rule out complex roots of modulus greater than `ρ`.

### Roadmap coverage

Layer 1 is partial: 1.1 and 1.2 are proved, but 1.3 is not, and the tree index has no declaration describing the complex roots of the Euler–Lotka equation. Layer 2 is untouched: the index has neither `renewalSeq` nor a discrete Lotka theorem. Its supplier, Tau Ceti's lattice renewal theorem [`IsLatticeSpan.tendsto_renewalMeasure_real_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Lattice/Blackwell.html#MeasureTheory.Measure.IsLatticeSpan.tendsto_renewalMeasure_real_mul), is present. Layer 3 is partial: 3.1 is proved, but 3.2–3.6 are not. The index has no peripheral-spectrum theorem, no reproductive value, no period of a Leslie matrix, no `leslieForcing` and no asymptotics for `Lᵗ x`.

## The frontier

- **The complex Euler–Lotka roots (1.3).** Every complex root has modulus at most `ρ`, and those of modulus `ρ` are exactly the `z` with `zᵈ = ρᵈ`, where `d` is the gcd of the fertile ages. Only Mathlib facts are needed beyond 1.1. Target 3.2 depends on this result.
- **The renewal theorem for renewal sequences (2.1).** This means defining `renewalSeq` and proving `u (d n) → d/μ` by identifying `u` with the atoms of the renewal measure of `∑ p(s) δ_s`. The lattice renewal theorem it uses is already in Tau Ceti.
- **Fisher's reproductive value (3.3).** This needs only 3.1. It is a left eigenvector whose pairing with the stable vector is the discounted mean age of childbearing. Target 3.5 also uses it.
- **The period of a Leslie matrix (3.4).** This needs irreducibility with a fertile last class and the period as the gcd of the fertile ages. Tau Ceti already has [`Matrix.period`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period) and [`Matrix.isPrimitive_iff_period_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.isPrimitive_iff_period_eq_one). A search of the tree index under that name did not find the cycle-length gcd lemma `period_eq_setGcd_cycleLengths` that the roadmap routes through.
- **The peripheral spectrum (3.2) and the discrete Lotka theorem (2.2).** These wait on 1.3 and 2.1 respectively. Target 3.6, the asymptotics of every Leslie population, waits on both chains.
