<!--tauceti-status:v1 {"roadmap":"NonordinaryCMSpecialValues","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"existence of central values for φρ and deletion comparison (§0.3); §0.1 type-(1,0) characters, §0.2 family, §0.4 period, §§0.5–0.6 auxiliaries","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"d82dcbb5d3046eaca391e77edbc6782807a95c67c39a9f361c5fc72b792d31ae","roadmap":"NonordinaryCMSpecialValues","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: NonordinaryCMSpecialValues

This file documents the status of the NonordinaryCMSpecialValues roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first piece of Layer 0 has been established: the Euler factors and central-value predicate of §0.3, which come with uniqueness and convergence. No summit result has landed: neither the forced zeros, nor Finis's divisibility theorem, nor the unit theorem, nor the parity dichotomy. This is the roadmap's first report, so earlier work on the other layers has not been surveyed and is not established here.

### Notable definitions and infrastructure

- **Primitive Euler factors** — [`eulerFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.eulerFactor) is `(1 − η(ϖ_v) N(v)^{−s})⁻¹` at unramified places and `1` at ramified ones. It is independent of the uniformizer, and at primes away from the conductor it is expressed through the ideal character. In the half-plane determined by the character's shift, the product [converges](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.hasProd_eulerFactor) to a nonzero limit. This is the carrier on which every later statement about `L(η, 1)` is phrased.
- **Central values** — [`HasCentralValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.HasCentralValue) says that some entire function agrees with the Euler product on `Re s > 3/2` and takes the value `z` at `1`. Such a value is [unique](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.HasCentralValue.unique) and [does not depend on the uniformizers](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.hasCentralValue_congr). This lets the roadmap's statements that central values vanish or are units be made without first building analytic continuation into the definition.
- **Finite components at uniformizers** — at an unramified place, a Hecke character's local component [depends only on the valuation](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/FiniteComponent.html#TauCeti.GlobalNumberFields.HeckeCharacter.finiteComponent_eq_of_valued_eq). At a uniformizer it [equals](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/FiniteComponent.html#TauCeti.GlobalNumberFields.HeckeCharacter.coe_finiteComponent_eq_unitaryPart_mul_cpow) the unitary part times `N(v)^{−σ}`. This is what controls the size of the Euler factors.

### Roadmap coverage

Layer 0 is partial. §0.3 has its definitions, uniqueness, uniformizer independence and convergence. Still missing from §0.3 are the existence of the central value for `φρ` (the value at `1` of the analytic continuation of `L(φρ, s)`), the comparison between deleted and primitive values, and `conductorModulus`. That last one is not in the evidence. The equivariant type-(1,0) characters of §0.1, the `p`-anticyclotomic family of §0.2, the integral period of §0.4 and the auxiliary prime and characters of §§0.5–0.6 are not established here. Layers 1–6 are unassessed, from root numbers and forced zeros through Kato's reciprocity law, the Lubin–Tate comparison, Finis's theorem, the unit theorem and the parity dichotomy. None of them received work in this window, and no earlier report exists to say whether anything landed for them before.

## The frontier

- **Existence of central values (§0.3)** — show that `φρ` has a central value, namely the value at `1` of the entire continuation of `L(φρ, s)`, and that deleting finitely many Euler factors multiplies it by a nonzero constant. The prerequisite is the entire completed `L`-function of AnalyticNumberTheoryPartI §2.3a.
- **Equivariant type-(1,0) characters (§0.1)** — the predicate, the rational-principal law `φ((n)) = κ_K(n) n`, the norm relation `φφ̄ = N`, and stability under anticyclotomic twists. These feed the root numbers of Layer 1.
- **The `p`-anticyclotomic family (§0.2)** — anticyclotomic characters, the conductor formula `c = n + 1` for `p ∤ h_K`, and infinitely many characters of each conductor parity. This needs the ring class field tower of ClassFieldTheory Layer 13.
- **Forced central zeros (Layer 1)** — the canonical root number `(2/D)`, the local Fröhlich–Queyrut theorem, and vanishing of wrong-sign central values. These need only Layer 0 and the local factors.
- **Rohrlich's lattice-point count (§6.1)** — this is part of the Lean acceptance test. It is a statement about integer points and `p`-adic divisibility that does not wait on the analytic layers.
