<!--tauceti-status:v1 {"roadmap":"EllipticFunctionsLiouvilleTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"ellipticSubalgebra and closure under inversion, translation, reflection; period parallelograms (§1.2); the period group and lattice (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"be1fee7766a0f809b0c1e1f1ce46ffe09ba455bd61a2b9ab9d33b416370610ed","roadmap":"EllipticFunctionsLiouvilleTheory","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: EllipticFunctionsLiouvilleTheory

This file documents the status of the EllipticFunctionsLiouvilleTheory roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's basic object now exists: elliptic functions for a lattice are defined, and the derivative of an elliptic function is elliptic. The rest of Layer 1 is open, and Liouville's theorems, Hermite's decomposition, Abel's theorem and the field `ℂ(℘, ℘′)` have not been started.

### Notable definitions and infrastructure

- **Elliptic functions** ([`PeriodPair.IsEllipticFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Function.html#PeriodPair.IsEllipticFunction)) — a function `ℂ → ℂ` is elliptic for a period pair when it is meromorphic on `ℂ` and periodic at every point under every lattice vector. This is the hypothesis that every later headline of the roadmap is stated under. An [unfolding lemma](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Function.html#PeriodPair.isEllipticFunction_iff) goes with it.
- **The derivative is elliptic** ([`PeriodPair.IsEllipticFunction.deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Elliptic/Function.html#PeriodPair.IsEllipticFunction.deriv)) — this is one of the closure properties §1.1 asks for. The order-of-the-derivative bound in §2.3 and the identities in `℘′` in Layer 4 both depend on it.

### Roadmap coverage

Layer 1 is partial. In §1.1 the definition and closure under differentiation are proved. Still missing from §1.1 are the subalgebra `ellipticSubalgebra` and closure under inversion, translation and reflection. Nothing from §1.2 (period parallelograms, finiteness of zeros and poles, independence of the corner) or §1.3 (the period group, its discreteness, the period lattice) has landed. Layers 2, 3 and 4 are untouched: Liouville's first, second and third theorems, Abel's condition, Hermite's decomposition, Abel's theorem, the description of even elliptic functions, `R(℘) + ℘′ S(℘)`, the addition theorems and the torus function field.

## The frontier

- **Finish §1.1** — the elliptic functions form a `ℂ`-subalgebra and are closed under inversion, translation and reflection. According to the README, this needs only Mathlib's closure lemmas for meromorphic and periodic functions.
- **Period parallelograms (§1.2)** — define the half-open parallelogram and prove two facts about it. A meromorphic function has finitely many zeros and poles in it, and the finsum of a periodic quantity over it does not depend on the corner. Every count in Layer 2 rests on these.
- **Periods (§1.3)** — the periods of a meromorphic function that is not constant form a discrete subgroup, and those of a non-constant elliptic function form the lattice of a period pair.
- **Liouville's first theorem without poles (§2.1)** — an elliptic function with no poles is constant off a discrete set. Once §1.1 is in place, this mainly needs the entire case from Mathlib and the removal of removable singularities.
- **Liouville's second theorem (§2.2)** — the residues in a period parallelogram sum to zero. It needs §1.2 and Tau Ceti's residue theorem on a parallelogram boundary that avoids the poles.
