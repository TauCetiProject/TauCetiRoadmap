<!--tauceti-status:v1 {"roadmap":"StablePopulationTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 renewalSeq and u(dn) → d/μ via the lattice renewal theorem; 2.2 the discrete Lotka theorem","state":"untouched"},{"id":"Layer 3","remaining":"3.2 peripheral spectrum, 3.3 reproductive value, 3.4 period, 3.5 births renewal equation, 3.6 asymptotics of Lᵗ x","state":"partial"}],"readme_sha":"b7104439a9f164a37f2801f700b48ab8696b0bd328c104902a01e67daab82d63","roadmap":"StablePopulationTheory","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: StablePopulationTheory

This file documents the status of the StablePopulationTheory roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the discrete Euler–Lotka equation, is done: the positive root, its comparison with `R₀` and the full description of the complex roots are all proved. In Layer 3 only the Leslie matrix and its characteristic polynomial are in place. Layer 2, renewal sequences and Lotka's theorem, has not begun.

### Named results

- **Existence and uniqueness of the Euler–Lotka root** — for a nonnegative net maternity with `k 0 = 0` whose series `∑ k(s) z⁻ˢ` reaches at least one at some `z > 0`, the equation `∑ k(s) ρ⁻ˢ = 1` has exactly one positive root ([`existsUnique_eulerLotka_root`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka/Basic.html#TauCeti.existsUnique_eulerLotka_root), target 1.1).
- **The root and the net reproductive number** — for summable `k`, `ρ` and `R₀ = ∑ k(s)` lie on the same side of one, and the inequality between them is strict once some age of at least two is fertile ([`eulerLotka_root_compare`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka/Basic.html#TauCeti.eulerLotka_root_compare), target 1.2).
- **The complex Euler–Lotka roots** — every complex root has modulus at most `ρ`, and the roots of modulus `ρ` are exactly the `z` with `zᵈ = ρᵈ`, where `d` is the gcd of the fertile ages ([`eulerLotka_complex_roots`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka/Complex.html#TauCeti.eulerLotka_complex_roots), target 1.3). In the aperiodic case `ρ` [strictly dominates every other root](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/EulerLotka/Complex.html#TauCeti.norm_lt_of_eulerLotka_complex_root_ne).
- **The characteristic polynomial of a Leslie matrix** — over any commutative ring it is `Xⁿ − ∑ f_a ℓ_a X^(n−1−a)` ([`charpoly_leslie`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.charpoly_leslie), target 3.1). The [net-maternity form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.charpoly_leslie_eq_sub_sum_leslieMaternity) is the version that links eigenvalues to Euler–Lotka roots.

### Notable definitions and infrastructure

- **Leslie matrices with survivorship and net maternity.** [`leslie`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.leslie) and [`leslieMaternity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Leslie.html#TauCeti.leslieMaternity) follow the roadmap's conventions. Every later Layer 3 target can therefore turn a statement about the matrix into one about a net maternity `k`.
- **Inverse-power series.** The series `∑ k(s) z⁻ˢ` stays summable as `z` grows, and it is continuous and [strictly decreasing](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/InvPowSeries.html#TauCeti.strictAntiOn_tsum_mul_inv_pow) there. This monotonicity drives all three Layer 1 theorems.
- **Bézout for the gcd of a set.** A monoid element [has power one for `Nat.setGcd` of a set exactly when it does for every member](https://taucetiproject.org/docs/TauCeti/NumberTheory/FrobeniusNumber.html#Nat.pow_setGcd_eq_one_iff). This turns "a root of modulus `ρ` satisfies `zˢ = ρˢ` at every fertile age `s`" into `zᵈ = ρᵈ`.

### Roadmap coverage

Layer 1 is done: 1.1, 1.2 and 1.3 are all in the tree index. Layer 2 is untouched. The index has neither `renewalSeq` nor a discrete Lotka theorem, though its supplier, Tau Ceti's lattice renewal theorem [`IsLatticeSpan.tendsto_renewalMeasure_real_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Renewal/Lattice/Blackwell.html#MeasureTheory.Measure.IsLatticeSpan.tendsto_renewalMeasure_real_mul), is present. Layer 3 is partial: 3.1 is proved, but searches of the index find no peripheral-spectrum theorem for Leslie matrices, no reproductive value, no period of a Leslie matrix, no `leslieForcing` and no asymptotics for `Lᵗ x`, so 3.2–3.6 remain.

## The frontier

- **The peripheral spectrum of a Leslie matrix (3.2).** Both inputs are now in place: the characteristic polynomial (3.1) and the complex Euler–Lotka roots (1.3). What remains is the stable vector `w`, the transfer of 1.3 to eigenvalues through the charpoly, and simplicity via `λ P′(λ) = λⁿ ∑ s k(s) ρ⁻ˢ ≠ 0`.
- **The renewal theorem for renewal sequences (2.1).** This means defining `renewalSeq` and proving `u (d n) → d/μ`, by identifying `u` with the atoms of the renewal measure of `∑ p(s) δ_s`. The lattice renewal theorem it routes through is already in Tau Ceti.
- **Fisher's reproductive value (3.3).** This needs only 3.1. The reproductive value is a left eigenvector whose pairing with the stable vector is the discounted mean age of childbearing. Target 3.5 also uses it.
- **The period of a Leslie matrix (3.4).** This means irreducibility with a fertile last class, plus the period as the gcd of the fertile ages. Tau Ceti has [`Matrix.period`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period), its return-length API and [`Matrix.isPrimitive_iff_period_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.isPrimitive_iff_period_eq_one). The index has no lemma under the roadmap's name `period_eq_setGcd_cycleLengths`, so the cycle-length step may have to be built from the return lengths.
- **The discrete Lotka theorem (2.2) and Leslie asymptotics (3.6).** 2.2 waits on 2.1. 3.6 waits on 2.2 and on the births renewal equation (3.5).
