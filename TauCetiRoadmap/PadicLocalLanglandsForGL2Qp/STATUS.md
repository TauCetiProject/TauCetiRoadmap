<!--tauceti-status:v1 {"roadmap":"PadicLocalLanglandsForGL2Qp","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Hilbert-Samuel polynomial without the rationality hypothesis, multiplicities, specialization, flat and power-series pullback; sections 0.1-0.4","state":"partial"},{"id":"Layer 1","remaining":"Tate dual and psi-lattices (1.3-1.4), weight of a character, restriction calculus and measure identification (1.5), trianguline parameters (1.6-1.7)","state":"partial"},{"id":"Layer 2","remaining":"completeness of the Serre weight classification, Iwahori and normaliser irreducibles, and sections 2.1-2.7","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"88a6af214e1849c6ab9b614781914f2832664c1c8f188f48885a4553acfb26a9","roadmap":"PadicLocalLanglandsForGL2Qp","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PadicLocalLanglandsForGL2Qp

This file documents the status of the PadicLocalLanglandsForGL2Qp roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only foundations have landed so far: Colmez's group-theoretic and character-theoretic coordinates (Layer 1), the Serre weights of `GL₂(ℤ_ℓ)` (Layer 2, §2.8), and module cycles with a conditional Hilbert–Samuel polynomial (Layer 0, §0.5). None of the representation theory proper has begun: the Montreal functor, the correspondence, locally algebraic vectors, blocks and Breuil–Mézard (Layers 3–6) are all untouched.

### Named results

- **Irreducibility of Serre weights.** For `n < ℓ`, `Symⁿ k² ⊗ detᵐ` is an irreducible representation of `GL₂(ℤ_ℓ)` over every field of characteristic `ℓ` ([`isIrreducible_serreWeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/SerreWeight.html#TauCeti.isIrreducible_serreWeight)). It rests on a characteristic-free irreducibility criterion for binary forms of degree `d` when `d!` is invertible (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/3458).
- **Isomorphism classification of Serre weights.** For `n < ℓ`, the weights `σ_{n,m}` and `σ_{n′,m′}` are isomorphic exactly when `n = n′` and `m ≡ m′` mod `ℓ − 1` ([`nonempty_equiv_serreWeight_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/SerreWeight.html#TauCeti.nonempty_equiv_serreWeight_iff)).
- **Characters of `ℚ_p^×` as Galois characters.** In Colmez's geometric normalisation, continuous characters of `ℚ_p^×` with values in a profinite commutative group correspond multiplicatively and bijectively to continuous characters of `G_{ℚ_p}^ab` ([`padicGaloisCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/GaloisCharacter.html#TauCeti.ClassFieldTheory.padicGaloisCharacterEquiv)). Under this correspondence `x|x|` goes to the cyclotomic character.
- **Generation of `GL₂` by the mirabolic, the centre and `w`.** Over a field, the centre and the mirabolic subgroup generate the Borel subgroup, which together with the Weyl element generates `GL₂` ([`closure_insert_gl2WeylElement_eq_top`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.html#TauCeti.GL2Mirabolic.closure_insert_gl2WeylElement_eq_top)). This is what lets an action of `P`, a central character and `w` define an action of `G`.
- **Additivity of module cycles.** In a short exact sequence of finite modules, the cycle of the middle term is the sum of the outer cycles ([`moduleCycle_eq_add_of_exact`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/ModuleCycle.html#TauCeti.AlgebraicGeometry.Chow.moduleCycle_eq_add_of_exact)).

### Notable definitions and infrastructure

- **Colmez's `M ⊠ ℚ_p`.** From a [`(P(ℤ_p), ψ)`-module](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MirabolicPsiModule.html#TauCeti.MirabolicPsiModule), the module of `ψ`-compatible sequences carries a [`P(ℚ_p)`-action](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/MirabolicPsiModule.html#TauCeti.MirabolicPsiModule.boxtimesRep), which is continuous when `ψ` and the `P(ℤ_p)`-action are. This construction is the first step towards `D ⊠ ℙ¹`. For measures on `ℤ_p` it moves Dirac masses by the affine action, as Colmez's dictionary predicts.
- **Colmez's mirabolic monoid.** The roadmap's [`P⁺`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/GeneralLinearGroup/FinTwo.html#TauCeti.GL2MirabolicPlus) comes with its units, which form `P(ℤ_p)`, and with generation of `P(ℚ_p)` by `P⁺` and `φ⁻¹`. These are the coordinates in which an étale `(φ,Γ)`-module becomes a `P⁺`-module.
- **Module cycles.** A finite module of support dimension at most `d` over a noetherian ring has a [cycle](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/ModuleCycle.html#TauCeti.AlgebraicGeometry.Chow.moduleCycle) on `Spec R`. Its coefficients are local lengths, and it is compatible with affine closed immersions and localization. This is the carrier for the Breuil–Mézard cycles of Layers 5–6.

### Roadmap coverage

Layer 0 is partial. In §0.5 the module cycle and its basic properties are done, and the Hilbert–Samuel series is defined. The Hilbert–Samuel polynomial is proved only given a rational form of the graded length series, and multiplicities, specialization and flat or power-series pullback are missing. Nothing from §§0.1–0.4 is in the evidence. Layer 1 is partial. Most of §1.1's group theory is in place: `P`, `P⁺`, `P(ℤ_p)`, `K` open and compact, and both generation statements. §1.2's character dictionary is there for profinite coefficients, without the weight `w(δ)`. §1.5 is done algebraically, without the `(P(ℤ_p),φ,ψ)` restriction calculus or the full measure identification. §§1.3, 1.4, 1.6 and 1.7 have not started. Layer 2 is partial: only §2.8's Serre weights, with their irreducibility and isomorphisms, have landed. Layers 3, 4, 5 and 6 are untouched.

## The frontier

- **Complete §2.8.** Show that every irreducible smooth mod `ℓ` representation of `GL₂(ℤ_ℓ)` is a Serre weight, which gives the `ℓ(ℓ−1)` classes. Then classify the irreducibles of the Iwahori `U₀(ℓ)` and its normaliser, keeping the scalar parameter `a`.
- **Finish §1.5.** Build the restriction operators `Res_U` for `(P(ℤ_p),φ,ψ)`-modules and identify `D⁰(ℤ_p) ⊠ ℚ_p` with measures on `ℚ_p`. So far only Dirac masses have been checked.
- **An unconditional Hilbert–Samuel polynomial.** The roadmap's `exists_hilbertSamuel_polynomial` needs the graded length series to be rational, which is the Hilbert–Serre step. Multiplicities, the associativity formula and specialization depend on it.
- **The ψ-lattices of §§1.3–1.4.** The Tate dual `Ď`, the rank-two twist and the lattices `D^♮ ⊂ D^♯` all need the `ψ` operator from PhiGammaModulesAndIwasawaCohomology.
- **Weights and trianguline parameters.** The weight `w(δ)` of a character of `ℚ_p^×` is still missing, and it is needed for §1.6's parameter space.
