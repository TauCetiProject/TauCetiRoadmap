<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: K0 and K1 restriction and transfer formulas with the Steinitz class, towers and S-enlargement","state":"partial"},{"id":"Layer 2","remaining":"§2.1 localization sequence, K-theoretic identification of the §2.2 rows, the higher-degree §2.3 boundary square, §2.4 even injectivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 fixed twists, §4.2 exponents, the dyadic formula for w_i^(2)(F) in §4.3, §4.4 rational values","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.2 étale comparison, K-theoretic parts of §6.6 and §6.14, and §§6.1, 6.3–6.5, 6.7–6.13, 6.15–6.16","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"45df32d706cf2b6782d32d5c1bd6cca9c647ed73c0bb79b8c462a3674134d9b1","roadmap":"ArithmeticKTheory","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: ArithmeticKTheory

This file documents the status of the ArithmeticKTheory roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ring-theoretic part of Layer 1 is done. Layers 2, 4 and 6 have classical arithmetic pieces: the unit and class-group sequence, the ramification-weighted residue pullback, exceptional fields and the signature defect. No K-group appears yet, and Layers 3, 5, 7 and 8 have not begun.

### Named results

- **The unit and class-group exact sequence** — for the S-integers O of a Dedekind domain A, 0 → A× → O× → ⊕_(v∈S) ℤ → Cl(A) is exact, in the sign conventions the K₁ and K₀ boundaries will need ([`Set.exact_unitOrd_invDivisorClass`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.exact_unitOrd_invDivisorClass>)).
- **The localization criterion for S-integers** — for arbitrary S, the S-integers are the localization of A at M exactly when every element of M is a unit away from S and every prime of S meets M, with no principality assumption ([`IsDedekindDomain.integer_isLocalization_iff`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Localization.html#IsDedekindDomain.integer_isLocalization_iff>)).
- **S-integers in a finite extension** — the integers of L outside the primes above S are the integral closure of the S-integers of K, and for a separable extension finite projective of rank [L : K] ([`IsDedekindDomain.finrank_integer_primesAbove`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/IntegralClosure.html#IsDedekindDomain.finrank_integer_primesAbove>)).
- **The signature defect as a class-group gap** — for the ring of integers, the codimension j of the sign image of the Selmer group F⟮∅,2⟯ equals u − t, the narrow 2-rank minus the ordinary one ([`TauCeti.signatureDefect_ringOfIntegers`](<https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SignatureDefect/NarrowClassGroup.html#TauCeti.signatureDefect_ringOfIntegers>)). For general finite S it is [eventually zero](<https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SignatureDefect/Basic.html#TauCeti.signatureDefect_eventually_eq_zero>).
- **The totally real criterion for exceptional fields** — the Galois groups of a number field's two-power cyclotomic extensions are eventually noncyclic exactly when its intersection with ℚ(μ_{2^∞}) is totally real ([`TauCeti.IsExceptional.iff_inf_cyclotomic_isTotallyReal`](<https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Exceptional.html#TauCeti.IsExceptional.iff_inf_cyclotomic_isTotallyReal>)). So ℚ(√−7) is exceptional and ℚ(√−2) is not.

### Notable definitions and infrastructure

- **Ramification-weighted residue pullback** — [`TauCeti.ramifiedResiduePullback`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/RamifiedResiduePullback.html#TauCeti.ramifiedResiduePullback>) has w-coordinate e(w/v)·res(x_v) and multiplies ramification indices in towers. It already carries principal divisors to principal divisors, the degree-one case of the §2.3 boundary square.
- **Elements divisible by every integer** — [`TauCeti.AddCommGroup.divisibleSubgroup`](<https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/DivisibleSubgroup.html#TauCeti.AddCommGroup.divisibleSubgroup>) is div A = ⋂ mA; with the eventual multiplication-intersection theorem it is what §6.6 needs to identify coefficient kernels of even K-groups.
- **Matched finite presentations** — [`TauCeti.MatchedFinitePresentation`](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Presentation/Matched.html#TauCeti.MatchedFinitePresentation>) turns generators, relations and an independent quotient of the same order into a proved presentation, the format Layer 8's computations will use.

### Roadmap coverage

Layer 1 is partial: §1.1 and §1.2 are done, and from §1.3 only the fact that F× is not finitely generated has landed. The K₀ and K₁ restriction and transfer formulas with the Steinitz correction are missing. Layer 2 is partial: the classical rows of §2.2 and the §2.3 coordinate map with its degree-one square are in place; §2.1, the K-theoretic reading of §§2.2–2.3 and §2.4 are missing. Layer 4 is partial: exceptional fields and their number-field characterisations (§4.3) are done; the dyadic formula for w_i^(2)(F) and §§4.1, 4.2, 4.4 are untouched. Layer 6 is partial: §6.2 is done apart from its étale interpretation, and the group-theoretic halves of §6.6 and §6.14 are in place; the rest is untouched. Layers 3, 5, 7 and 8 are untouched.

## The frontier

- **Low-degree transfer (§1.3)** — the rank–Picard formulas for restriction and transfer on K₀ and K₁, including tr₀res₀ = multiplication by (d, c_B). This needs KTheoryLowDegrees §5.5.
- **Arithmetic localization sequence (§2.1)** — index the Dedekind localization sequence by the primes outside S with finite support, then identify the §2.2 rows and the full §2.3 square with its boundaries. It depends on SchemeKTheoryOperations §§3.6–3.7.
- **The dyadic formula (§4.3)** — the four-case table for w_i^(2)(F) in terms of the dyadic root level of F(i), now that the exceptional case split exists. It also needs the fixed twists of §4.1.
- **K-theoretic halves of §6.6 and §6.14** — the coefficient-kernel stabilization for even K-groups and the cohomological matched presentation. Both need K-groups with finite coefficients and the primary orders of §6.1 or §6.3.
- **Quillen finite generation (Layer 3)** — the rank filtration of the Q-construction and the Solomon–Tits Steinberg modules. It waits on the localization machinery of Layer 2.
