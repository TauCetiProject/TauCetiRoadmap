<!--tauceti-status:v1 {"roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"tame inertial types, genericity and orientation, depth loss, and Jordan–Hölder weights of σ(τ)","state":"untouched"},{"id":"Layer 1","remaining":"normalized Frobenius matrices, shapes, and existence of gauge bases","state":"untouched"},{"id":"Layer 2","remaining":"monodromy derivation, monodromy condition, and explicit jet equations with remainders","state":"untouched"},{"id":"Layer 3","remaining":"monomial étale φ-modules, the tame classification, restriction to G_{K∞}, and its framed ring","state":"untouched"},{"id":"Layer 4","remaining":"admissible types, semisimple residual Kisin modules, and the weight–shape matching","state":"untouched"},{"id":"Layer 5","remaining":"unconditional crossing primality, the charts of 5.2, the Jacobian bound, effective approximation, and the comparisons of 5.6–5.8","state":"partial"},{"id":"Layer 6","remaining":"single-type presentation, Hodge-labelled components, and reduced special fibres","state":"untouched"},{"id":"Layer 7","remaining":"common charts, multiple-type presentation, and the integral membership of p","state":"untouched"}],"readme_sha":"67977c0f7ae1ca4807a88cda04a9142e23ee7e6933f6b0746087caa3c21c67c2","roadmap":"LocalGaloisDeformationRingsPartII","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: LocalGaloisDeformationRingsPartII

This file documents the status of the LocalGaloisDeformationRingsPartII roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One part of one section has landed: the crossing lemma of §5.3, which is the commutative-algebra input to the two-component charts of Layer 5. Irreducibility is fully proved, and primality is proved assuming the power-series ring is factorial. Nothing has begun on Layers 0–4, on the rest of Layer 5, or on the single-type and multiple-type theorems of Layers 6 and 7.

### Named results

- **The irreducible crossing lemma** — over any domain, with ϖ prime, `d > 0`, u a unit and two distinct variables, the element `X i * X j + C (ϖ ^ d) * u` of the power-series ring is irreducible (BHHMS23, Lemma 3.3.1). This is more general than the roadmap's setting, since it needs no completeness or valuation hypothesis ([`MvPowerSeries.irreducible_X_mul_X_add_C_pow_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.irreducible_X_mul_X_add_C_pow_mul)).
- **The prime crossing lemma** — the same element is prime once the power-series ring is known to be factorial. This is the form §5.3 asks for, but the factoriality is still a hypothesis here ([`MvPowerSeries.prime_X_mul_X_add_C_pow_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.prime_X_mul_X_add_C_pow_mul)).
- **Separation of crossing ideals** — over a local domain, two crossing elements with the same ϖ and d generate the same ideal exactly when the second divides the difference of the units. As a result, different residues of the units give different ideals, which is §5.3's residue test in a sharper iff form ([`MvPowerSeries.span_X_mul_X_add_C_pow_mul_eq_span_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.span_X_mul_X_add_C_pow_mul_eq_span_iff), [`MvPowerSeries.span_X_mul_X_add_C_pow_mul_ne_span_of_residue_ne`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.span_X_mul_X_add_C_pow_mul_ne_span_of_residue_ne)).
- **A crossing ideal is not a coordinate ideal** — the ideal of a crossing element is never the ideal of the variable `X i`, which is the second assertion of §5.3 ([`MvPowerSeries.span_X_mul_X_add_C_pow_mul_ne_span_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Crossing.html#MvPowerSeries.span_X_mul_X_add_C_pow_mul_ne_span_X)).

### Notable definitions and infrastructure

- **Primality of constants in power series** — a constant series `C r` is prime exactly when r is prime, in both several variables and one. This supports the prime crossing lemma ([`MvPowerSeries.prime_C_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Dvd.html#MvPowerSeries.prime_C_iff), [`PowerSeries.prime_C_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Ideal.html#PowerSeries.prime_C_iff)).

### Roadmap coverage

Layer 5 is partial. In §5.3 all three crossing assertions are proved, except that primality is conditional on factoriality. The Jacobian bound and Newton step of §5.3–5.5, the polynomial charts of §5.2, the small-Hodge quotient of §5.1 and the comparisons of §§5.6–5.8 have not been started. Layers 0–4 (tame types, Kisin gauge charts, monodromy jets, residual representations, and admissible types) and Layers 6–7 (the single-type and multiple-type presentations and the integral membership of p) are untouched.

## The frontier

- **Unconditional crossing primality** — remove the factoriality hypothesis from the prime crossing lemma for `𝒪⟦x₁, …, xₙ⟧` over a complete discrete valuation ring. The roadmap routes this through regularity of the power-series ring and the factoriality of regular local rings from `PurityForFlatCohomology` §7.4, so it is blocked on that supplier.
- **The effective Jacobian bound (§5.4)** — `p³ ∈ (G₁, …, G₅) + J₅` in each chart, and `p²` in the outer charts. It comes down to explicit polynomial identities in the eight chart parameters and needs no deformation theory, so it is the most self-contained remaining target. It depends on the chart equations of §5.2 being written down first.
- **Goodness of alcove presentations (§3.2)** — an elementary digit argument showing that every lowest-alcove pair `(s, μ)` passes the orbit-sum non-divisibility test. It depends only on the definition in §3.1.
- **Tame inertial types (§0.1)** — the Teichmüller-sum definition and its basic properties. This needs fundamental characters and their Artin normalization, which the roadmap records as gap:fundamental-character-artin.
- **The presentation theorems (Layers 6–7)** — the roadmap's own target file records that they are not yet statable. The project's pinned dependencies have no framed deformation ring of a residual `G_K`-representation and no potentially crystalline quotient of fixed type and Hodge weights, and Layer 7 additionally needs Serre-weight sets and the types `σ(τ)`.
