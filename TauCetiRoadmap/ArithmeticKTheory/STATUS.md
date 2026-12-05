<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: K0 and K1 restriction and transfer formulas with the Steinitz class, towers and S-enlargement","state":"partial"},{"id":"Layer 2","remaining":"§2.1 arithmetic localization sequence, K-theoretic boundary comparison in §2.2, §2.3 ramified residue pullback, §2.4 even injectivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"45df32d706cf2b6782d32d5c1bd6cca9c647ed73c0bb79b8c462a3674134d9b1","roadmap":"ArithmeticKTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticKTheory

This file documents the status of the ArithmeticKTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ring-theoretic part of Layer 1 is done: S-integers have denominator presentations, enlarging S is a localization, and S-integers in a finite extension form the integral closure. The classical unit and class-group sequence of Layer 2 is proved, so far without its K-theoretic interpretation. No K-group appears anywhere yet. The low-degree transfer formulas of Layer 1, the localization sequence of Layer 2, and Layers 3 to 8 have not begun.

### Named results

- **The unit and class-group exact sequence** — for the S-integers O of a Dedekind domain A, the sequence 0 → A× → O× → ⊕_(v∈S) ℤ → Cl(A) is exact, with positive orders on the lattice and inverse divisor classes into Cl(A), the signs the K₀ row will need ([`Set.exact_unitOrd_invDivisorClass`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.exact_unitOrd_invDivisorClass>), [`Set.exact_invDivisorClass_extendedHom`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.exact_invDivisorClass_extendedHom>), [`Set.exact_unitOfUnits_unitOrd`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.exact_unitOfUnits_unitOrd>)).
- **The localization criterion for S-integers** — for arbitrary S, the S-integers are the localization of A at a submonoid M exactly when every element of M is a unit away from S and every prime of S meets M. No prime needs to be principal ([`IsDedekindDomain.integer_isLocalization_iff`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Localization.html#IsDedekindDomain.integer_isLocalization_iff>)).
- **One denominator for finite S** — when the class group is torsion and S is finite, the S-integers are A[1/s] for a single s ([`IsDedekindDomain.exists_integer_isLocalization_away`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Localization.html#IsDedekindDomain.exists_integer_isLocalization_away>)).
- **Enlarging S is a localization** — for S ⊆ S′ the inclusion of S-integers is a localization, and a prime of the smaller ring becomes the unit ideal exactly when it lies over a prime of S′ ([`IsDedekindDomain.integer_isLocalization_algebraMapSubmonoid`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Inclusion.html#IsDedekindDomain.integer_isLocalization_algebraMapSubmonoid>), [`IsDedekindDomain.map_inclusion_asIdeal_eq_top_iff`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Inclusion.html#IsDedekindDomain.map_inclusion_asIdeal_eq_top_iff>)).
- **S-integers in a finite extension** — the integers of L outside the primes above S are the integral closure of the S-integers of K, of rank [L : K], and finite projective over them for a separable extension ([`IsDedekindDomain.mem_integer_primesAbove_iff`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/IntegralClosure.html#IsDedekindDomain.mem_integer_primesAbove_iff>), [`IsDedekindDomain.finrank_integer_primesAbove`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/IntegralClosure.html#IsDedekindDomain.finrank_integer_primesAbove>)).

### Notable definitions and infrastructure

- **Positive order on S-units** — [`Set.unitOrd`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.unitOrd>) sends an S-unit to its orders at the primes of S, normalized so a uniformizer has order 1, the negative of the native valuation exponent. This is the README's convention for the K₁ boundary, already compatible with enlarging S.
- **Inverse divisor classes** — [`Set.invDivisorClass`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.invDivisorClass>) sends (n_v) to ∏[v]^(−n_v), matching [O/v] = [O] − [v] in K₀.
- **The upper S-integers as an algebra** — [`IsDedekindDomain.integerAlgebraIntegerPrimesAbove`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/IntegralClosure.html#IsDedekindDomain.integerAlgebraIntegerPrimesAbove>) makes the S-integers of L an algebra over those of K, compatible with enlarging S. It is the ring extension that transfer and ramified pullback will act along.

### Roadmap coverage

Layer 1 is partial: the denominator presentations of §1.1 and the S-enlargement and field-extension results of §1.2 are done. §1.3, the K₀ and K₁ restriction and transfer formulas with the Steinitz correction, is untouched. Layer 2 is partial: only the classical unit and class-group sequence of §2.2 is in place. Its identification with the K₁ and K₀ localization boundaries is missing, as are the arithmetic localization sequence (§2.1), residue transfer and ramification-weighted pullback (§2.3), and even injectivity (§2.4). Layers 3 to 8 are untouched.

## The frontier

- **Low-degree transfer (§1.3)** — the rank–Picard formulas for restriction and transfer on K₀ and K₁, including tr₀res₀ = multiplication by (d, c_B). The ring extension is now available; this needs KTheoryLowDegrees §5.5.
- **Boundary comparison (§2.2)** — identify the positive-order map with the K₁ localization boundary and the inverse divisor-class map with the K₀ row. This needs §2.1.
- **Arithmetic localization sequence (§2.1)** — index the Dedekind localization sequence by the primes outside S, with finite support, plus its ℤ/m-coefficient version and Bockstein sign. It depends on SchemeKTheoryOperations §§3.6–3.7.
- **Ramified residue pullback (§2.3)** — the e(w/v)-weighted map on residue direct sums and its boundary square, building on the finite-extension results above.
- **Quillen finite generation (Layer 3)** — the rank filtration of the Q-construction and the Solomon–Tits Steinberg modules. Nothing for this layer has started, and it waits on the localization machinery of Layer 2.
