<!--tauceti-status:v1 {"roadmap":"TopologicalMirrorSymmetryForHitchinSystems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 realizations, §0.2 scissor-ring construction, Katz comparisons §§0.3–0.5, stringy and gerbe-twisted invariants §§0.6–0.8; only root transport at q = p is done","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"676c97774bd97563d816c9c12a8ae8f68f2e066a92c86daafbed130c319c70c7","roadmap":"TopologicalMirrorSymmetryForHitchinSystems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: TopologicalMirrorSymmetryForHitchinSystems

This file documents the status of the TopologicalMirrorSymmetryForHitchinSystems roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. The only result so far is one arithmetic ingredient of Layer 0, the root-choice transport at prime residue fields used in §0.2. No realization, stringy invariant, gerbe, abstract Hitchin system or Higgs moduli space exists yet. The roadmap's own target-signature file says none of its headline theorems can yet be stated, because the geometric carriers they need are missing.

### Named results

- **Irreducibility of Xⁿ − p over cyclotomic fields** — over a cyclotomic field whose level is prime to p, every positive-degree binomial Xⁿ − p is irreducible. This is the Eisenstein step in the §0.2 proof route ([`irreducible_X_pow_sub_C_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Radicals.html#IsCyclotomicExtension.Rat.irreducible_X_pow_sub_C_of_not_dvd)).
- **Galois transport of compatible roots of a prime** — any two compatible systems of roots of p are related by one automorphism over the cyclotomic field, so they fix the character values ([`exists_algEquiv_compatibleRoots_of_not_dvd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Radicals.html#IsCyclotomicExtension.Rat.exists_algEquiv_compatibleRoots_of_not_dvd)).
- **Only the first power has root-independent relations** — among the positive powers of p, only p itself makes every equality between fractional expressions independent of the chosen roots. This is the precise reason fractional comparisons are transported only at q = p ([`forall_apply_eq_iff_apply_eq_iff_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/FractionalPowers.html#IsCyclotomicExtension.Rat.forall_apply_eq_iff_apply_eq_iff_eq_one)).

### Notable definitions and infrastructure

- **Compatible systems of roots** — the group of families z with z(mn)^m = z(n), which models the root systems s_r of §0.2. It comes with surjectivity of evaluation at any single level in a divisible group, and the equivalence between conjugacy level by level and conjugacy by a single automorphism ([`compatibleRoots`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/CompatibleRoots.html#TauCeti.compatibleRoots)). Its points are identified with those of the slope protorus, the group algebra of ℚ, and that group algebra is the natural home for evaluating fractional exponents.

### Roadmap coverage

Layer 0 is partial in only a thin sense. The arithmetic half of the last §0.2 API item is proved, which is Galois transport of root systems at prime residue fields. Still absent: the character E-polynomials and weighted counts (§0.1), fractional Lefschetz powers on the equivariant scissor ring with their realizations (§0.2), the equivariant and fractional Katz comparisons (§§0.3, 0.5), the finite-denominator Tate roots (§0.4), and the stringy and gerbe-twisted stringy invariants (§§0.6–0.8). A search of the tree found no scissor ring of varieties, no stringy invariant and no Hodge-polynomial realization. Layers 1 to 5 are untouched: arithmetic gerbes and their principal splittings, abstract dual Hitchin systems and local integrals, stable SLn and PGLn Higgs moduli with spectral Pryms, degree independence with the Hausel–Thaddeus gerbes, and the mirror-symmetry theorems themselves. Some general gerbe and banding infrastructure exists elsewhere in the library, but none of it yet provides this roadmap's relative splitting torsors or Brauer evaluation on abelian varieties over local fields.

## The frontier

- **Fractional Lefschetz evaluation (§0.2)** — the most immediately reachable target. Adjoin compatible roots of ℒ and define the additive evaluation [X]ℒ^(a/N) ↦ #χ(X)·s_N^a, with independence of the denominator refinement. The scalar side can be built now from compatible root systems and the slope-protorus group algebra. The full statement needs the equivariant scissor ring (gap:equivariant-grothendieck), which does not exist yet.
- **Character E-polynomials and weighted counts (§0.1)** — blocked on geometric compactly supported cohomology with its mixed Hodge realization (gap:geometric-compact-mhs) and on the finite-quotient stack trace formula.
- **Stringy invariants of finite quotient stacks (§0.6)** — need quotient-stack inertia with tangent ages, which come from the orbifold/transgression supplier contract. The checks (BC₂, [A¹/C₂], BS₃) are small enough to serve as early tests once a realization exists.
- **Arithmetic gerbes and principal splittings (Layer 1)** — need Brauer groups and gerbes on schemes, beyond the Brauer group of a field, together with local Tate duality for abelian varieties.
- **Stable fixed-determinant Higgs moduli (Layer 3)** — depend on the GLn Higgs moduli from CountingBundlesAndHallAlgebrasOfCurves and on the spectral covers from EndoscopicTransferAndUnitaryTraceComparison. Nothing for Higgs moduli appears in the tree yet.
