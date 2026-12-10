<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the comparison of martinValue with g⁺(N) (1.3) and Martin's bound 12g⁺(N) ≤ N + 1 with its equality cases (1.4)","state":"partial"},{"id":"Layer 2","remaining":"the upper half of the norm bound if not already present, deletionLevel and removed_prime_bound (2.2)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"a061d2a7846d78cae568b6ec8a3b54847aceeb13f0acb606d0f91e84f71ad3ed","roadmap":"EllipticCurveModularityPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurveModularityPartII

This file documents the status of the EllipticCurveModularityPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is mostly done. Kraus's thresholds F♯, G♯ and H♯ are defined against the actual newspace dimension and compared with Bennett and Siksek's majorants. Martin's dimension expression is defined, but neither its identification with g⁺(N) nor Martin's bound is proved. Layer 2 has its torsion representation and the lower half of the norm bound. Layers 3–6 (Kraus's realization theorems, uniform irreducibility, Mazur–Kenku and Lemos) have not begun.

### Named results

- **Kraus's thresholds lie below Bennett and Siksek's** — for every positive level N, H♯(N) is at most max(F, G), where F and G are the cruder Bennett–Siksek bounds, and the same holds for F♯ and G♯ separately. So realization above Kraus's thresholds is genuinely stronger: at level 11 the threshold is 13 + 4√3 instead of 169. ([`sharpH_le_max`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/KrausThreshold.html#TauCeti.sharpH_le_max))
- **Vanishing of cusp forms of small weight and index** — for a finite-index subgroup Γ of SL₂(ℤ), if k·[SL₂(ℤ) : Γ] < 12 then every weight-k cusp form for Γ is zero. ([`CuspForm.eq_zero_of_mul_index_lt_twelve`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/SturmBound.html#CuspForm.eq_zero_of_mul_index_lt_twelve))
- **No weight-two newforms at index below six** — g⁺(N) = 0 whenever [SL₂(ℤ) : Γ₀(N)] < 6, so the thresholds collapse correctly at levels 1, 2 and 3. ([`newDimension_eq_zero_of_index_lt_six`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Dimension.html#TauCeti.newDimension_eq_zero_of_index_lt_six))
- **The n-torsion of an elliptic curve has rank two** — over a separably closed field in which N is invertible, E[N] is free of rank two over ZMod N. ([`finrank_torsionBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/Torsion/Structure.html#WeierstrassCurve.finrank_torsionBy))
- **The congruence norm bound, lower half** — a nonzero algebraic integer in a prime above ℓ has norm at least ℓ in absolute value. This is the step that turns a congruence into a bound on ℓ. ([`Ideal.norm_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Ideal/CongruenceBound.html#Ideal.norm_bound))

### Notable definitions and infrastructure

- **Kraus's thresholds** [F♯](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/KrausThreshold.html#TauCeti.sharpF), [G♯](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/KrausThreshold.html#TauCeti.sharpG) and [H♯](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/KrausThreshold.html#TauCeti.sharpH) are built from the native Γ₀ index and the [trivial-character weight-two newspace dimension](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Dimension.html#TauCeti.newDimension), not from a supplied number. They are the hypotheses ℓ > F♯(N) and ℓ > H♯(N) of every realization theorem in Layers 3–5.
- **Martin's dimension expression** [`martinValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/MartinValue.html#TauCeti.martinValue) is a multiplicative five-product formula built from a prime-power correction table. It takes the roadmap's check values at levels 1, 11, 30 and 35, and at primes p ≡ 11 mod 12 it equals (p + 1)/12. This makes it ready to be compared with g⁺(N).
- **The mod n Galois representation** [`torsionGaloisRepresentation`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Galois/Representation.html#WeierstrassCurve.torsionGaloisRepresentation) reads the coordinate Galois action on points killed by n as a ZMod n-linear representation, with no choice of basis. A worked example on y² = x³ − 2 confirms that the action is nontrivial and that composition is in the right order.

### Roadmap coverage

Layer 1 is partial. §§1.1–1.2 (Martin's table and expression) and §§1.5–1.8 (the three thresholds and their majorants) are in place. §1.3, the comparison of `martinValue` with g⁺(N), and §1.4, Martin's bound with its equality cases, remain. Layer 2 is partial. The §2.0 representation has landed under the name `torsionGaloisRepresentation`, but it is not established whether the README's ℚ̄-specific carriers `GeometricTorsion` and `torsionModule` exist as named. §2.1 is evidenced only for its lower bound. §2.2, the deletion level and the removed-prime bound, is untouched. Layers 3, 4, 5 and 6 are untouched.

## The frontier

- **Martin's dimension formula (§1.3)** — prove that `martinValue` equals the actual dimension g⁺(N) for N > 0. This needs the old/new decomposition and the exact dimension formulas of ModularForms §10C; the arithmetic side is finished.
- **Martin's bound (§1.4)** — 12g⁺(N) ≤ N + 1, with equality exactly at N = 35 and at primes N ≡ 11 mod 12. This follows from §1.3 together with Martin's local estimates; the equality value at those primes is already computed for the arithmetic expression.
- **Upper half of the norm bound (§2.1)** — |Norm(x)| ≤ B^d when every embedding of x is bounded by B. It may already be part of `norm_bound`, but the supplied material does not show it.
- **Deletion level and the removed-prime bound (§2.2)** — define M₀ from the conductor and the minimal discriminant, then prove ℓ ≤ (√p + 1)^((M₀+1)/6). This needs §1.4, the level-lowering contract of SerreWeightAndLevelOptimisation, and Ogg's formula.
- **Rationality from small prime coefficients (§3.1)** — the first Layer 3 target. Per the README, Tau Ceti already supplies the Hecke recurrences, coefficient integrality and the characteristic-zero Sturm comparison; it also needs ModularForms §8.2 for Galois conjugates of newforms.
