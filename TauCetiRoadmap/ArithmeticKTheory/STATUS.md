<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3: tr₀ in rank–Steinitz coordinates with the factor c_B, the K₁ restriction and transfer formulas, S-enlargement compatibility","state":"partial"},{"id":"Layer 2","remaining":"§2.1 localization sequence, K-theoretic identification of the §2.2 rows, the higher-degree §2.3 boundary square, §2.4 even injectivity","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 fixed twists, §4.2 exponents, the dyadic formula for w_i^(2)(F) in §4.3, §4.4 rational values","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.2 étale comparison, K-theoretic parts of §§6.6, 6.14, Bott descent and eigenspace comparison of §6.15, and §§6.1, 6.3–6.5, 6.7–6.13, 6.16","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"done"}],"readme_sha":"d5f4024b0577e11f5a6b3c6261d6adc89f711b096d9216acd167b6f716ee7be3","roadmap":"ArithmeticKTheory","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: ArithmeticKTheory

This file documents the status of the ArithmeticKTheory roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 9, Gabber's bound for torsion in the homology of based complexes, is done, and so is the ring-theoretic part of Layer 1. Layers 2, 4 and 6 have their classical arithmetic pieces and conventions, but no higher K-group appears yet. Layers 3, 5, 7 and 8 have not begun.

### Named results

- **Gabber's lemma** — in a complex of free abelian groups with chosen bases, if every boundary of a basis element has Euclidean norm at most b ≥ 1, the torsion of the homology has at most b^a elements, with a the smaller adjacent rank ([`HomologicalComplex.natCard_torsion_homology_le_pow`](<https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/TorsionBound.html#HomologicalComplex.natCard_torsion_homology_le_pow>)). The bound is attained by ℤ/b and by [a 2×2 example of order 5](<https://taucetiproject.org/docs/TauCeti/Examples/Algebra/Homology/ModuleCat/TorsionBound.html#TauCeti.Examples.TorsionBound.natCard_torsion_homology_two_by_two>).
- **The unit and class-group exact sequence** — for the S-integers O of a Dedekind domain A, 0 → A× → O× → ⊕_(v∈S) ℤ → Cl(A) is exact, in the sign conventions the K₁ and K₀ boundaries will need ([`Set.exact_unitOrd_invDivisorClass`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Unit/ClassGroup.html#Set.exact_unitOrd_invDivisorClass>)).
- **The localization criterion for S-integers** — for arbitrary S, the S-integers are the localization of A at M exactly when every element of M is a unit away from S and every prime of S meets M. No principality assumption is needed ([`IsDedekindDomain.integer_isLocalization_iff`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/Localization.html#IsDedekindDomain.integer_isLocalization_iff>)).
- **The signature defect as a class-group gap** — for the ring of integers, the codimension of the sign image of the Selmer group F⟮∅,2⟯ is the narrow 2-rank minus the ordinary one ([`TauCeti.signatureDefect_ringOfIntegers`](<https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/SignatureDefect/NarrowClassGroup.html#TauCeti.signatureDefect_ringOfIntegers>)).
- **The totally real criterion for exceptional fields** — a number field's two-power cyclotomic Galois groups are eventually noncyclic exactly when its intersection with ℚ(μ_{2^∞}) is totally real ([`TauCeti.IsExceptional.iff_inf_cyclotomic_isTotallyReal`](<https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Exceptional.html#TauCeti.IsExceptional.iff_inf_cyclotomic_isTotallyReal>)).

### Notable definitions and infrastructure

- **Ramification-weighted residue pullback** — [`TauCeti.ramifiedResiduePullback`](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/RamifiedResiduePullback.html#TauCeti.ramifiedResiduePullback>) has w-coordinate e(w/v)·res(x_v). It already carries principal divisors to principal divisors, which is the degree-one case of the §2.3 boundary square.
- **Elements divisible by every integer** — [`TauCeti.AddCommGroup.divisibleSubgroup`](<https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/DivisibleSubgroup.html#TauCeti.AddCommGroup.divisibleSubgroup>) is the subgroup that §6.6 needs to identify the coefficient kernels of even K-groups.
- **The Adams-sign slot** — [`TauCeti.adamsSignSlot`](<https://taucetiproject.org/docs/TauCeti/NumberTheory/KTheory/AdamsSignSlot.html#TauCeti.adamsSignSlot>) fixes the indexing of Bott degrees that §6.15's eigenspace comparison will use, negative degrees included.

### Roadmap coverage

Layer 9 is done: Gabber's lemma, the sharp cokernel bound behind it ([`Set.exists_natCard_torsion_quotient_span_le_prod_norm`](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Torsion/Cokernel.html#Set.exists_natCard_torsion_quotient_span_le_prod_norm>)) and both of its checks are proved. Layer 1 is partial. §1.1 and §1.2 are done, including [S-integers in finite extensions](<https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/SInteger/IntegralClosure.html#IsDedekindDomain.finrank_integer_primesAbove>). In §1.3 the unit rank has landed, and so has the general K₀ transfer after restriction. The arithmetic transfer with the Steinitz class c_B, the K₁ formulas and the S-enlargement compatibility are still missing. Layer 2 is partial. The classical rows of §2.2 and the degree-one square of §2.3 are in place; §2.1, the K-theoretic reading of §§2.2–2.3 and §2.4 are missing. Layer 4 is partial. Exceptional fields (§4.3) are done, but the dyadic formula for w_i^(2)(F) and §§4.1, 4.2 and 4.4 are not. Layer 6 is partial. §6.2 is done apart from its étale interpretation, the group-theoretic halves of §§6.6 and 6.14 are in place, and so is the numerical convention of §6.15; the rest is untouched. Layers 3, 5, 7 and 8 are untouched. Searches of the tree for Tits buildings, w-invariants, tame kernels, wild kernels and regular primes found nothing.

## The frontier

- **Low-degree transfer in coordinates (§1.3)** — specialise the existing K₀ transfer to S-integer extensions in rank–Picard coordinates, tr₀(n, c′) = (dn, Norm(c′)·c_B^n), and add tr₁ = N_(E/F) on units, compatibly with enlarging S.
- **Arithmetic localization sequence (§2.1)** — index the Dedekind localization sequence by the primes outside S with finite support, then identify the §2.2 rows and the full §2.3 square. This depends on SchemeKTheoryOperations §§3.6–3.7.
- **Fixed twists and the dyadic formula (§§4.1, 4.3)** — define w_i(F) and its primary parts, then prove the four-case table for w_i^(2)(F), which can use the exceptional-field case split that already exists.
- **Bott degrees and the eigenspace comparison (§6.15)** — build the étale descent for Bott-inverted K-theory and identify the Adams-sign slot with the actual ψ^(−1) eigenspace. No part of the descent spectral sequence exists yet.
- **Quillen finite generation (Layer 3)** — the rank filtration of the Q-construction and the Solomon–Tits Steinberg modules. This waits on the localization machinery of Layer 2.
