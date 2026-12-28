<!--tauceti-status:v1 {"roadmap":"DeligneLusztigTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 as varieties (smoothness, dimension ℓ(w)); §§1.2–1.11, blocked on compactly supported ℓ-adic cohomology and Lefschetz numbers","state":"partial"},{"id":"Layer 2","remaining":"full Green classification and exhaustion; §2.1 classes for general n; §2.2 derivatives; §2.5 Hecke algebras; §§2.6, 2.8–2.11; Shintani lifting §2.12 (d)","state":"partial"}],"readme_sha":"4bcd20ffe7074e8afef78914225fbcc65413ae5abf1c8cbe071d488854a66afd","roadmap":"DeligneLusztigTheory","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: DeligneLusztigTheory

This file documents the status of the DeligneLusztigTheory roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Deligne–Lusztig induction) has only a set-level model of the varieties of §1.1. Its characters, Green functions and every formula after §1.1 wait on compactly supported `ℓ`-adic cohomology, which the roadmap's own `Suggested.lean` reports is not available. Layer 2 (`GL_n(𝔽_q)`) is genuinely partial. It is developed in Tau Ceti through a Hall-algebra approach that gives Green's cuspidal class functions, the degree formula and irreducibility for squarefree labels, and most of Shintani descent. The full classification, the class counts, the Hecke algebras and everything that needs Deligne–Lusztig characters are not there.

### Named results

- **Green's degree formula** — [`toClassFunction_labelChar_one_mul_prod`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Degree/Basic.html#TauCeti.HallAlgebra.toClassFunction_labelChar_one_mul_prod) gives the degree of Green's class function `Ξ_c` attached to a polynomial `c` that splits over the coefficient field.
- **Irreducibility of Green's label characters** — for squarefree `c` with `c(0) ≠ 0`, [`Ξ_c` is an irreducible character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Irreducible.html#TauCeti.HallAlgebra.toClassFunction_labelChar_mem_irreducibleCharacters) of `GL_n(𝔽_q)`. This is the multiplicity-free part of Green's parametrisation.
- **Orthonormality of Green's cuspidal functions** — the [cuspidal functions `τ_P`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/GreenTau/Basic.html#TauCeti.HallAlgebra.rankInner_greenTau) attached to monic irreducibles are orthonormal, and the underlying functions are [cuspidal](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Cuspidal/Basic.html#TauCeti.HallAlgebra.isCuspidal_greenCuspidal).
- **Shintani descent commutes with parabolic induction** — on `GL_n(F′) ⋊ Gal(F′/F)`, [descent commutes with induction from parabolic subgroups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Induction/ShintaniDescent.html#MonoidHom.IsTwistedRoot.descendsOnCoset_indClassFun) (§2.12 (c)). The [isometry of the Shintani lift](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/TwistedRoot.html#MonoidHom.IsTwistedRoot.inv_card_mul_sum_star_mul_eq) and the norm-class bijection give §2.12 (a)–(b).
- **The Deligne–Lusztig locus is a torsor on points** — if the Lang map covers an `F`-stable `T` normalising `U`, then points for `T ⊔ U` [lift to points for `U`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.surjOn_deligneLusztigPoints), and fixed elements act [simply transitively on the fibres](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.quotientMapOfLE_eq_iff_existsUnique_fixed_smul). This is the set-level shadow of `Y_U → X_B` being a `T^F`-torsor.

### Notable definitions and infrastructure

- The [Deligne–Lusztig point locus](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.deligneLusztigPoints) `{gU : g⁻¹F(g) ∈ U·F(U)}` with its `G^F`-action. It is the object that §1.1's variety structure and §1.2's Lefschetz numbers would sit on.
- [Green's class function `Ξ_c`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Basic.html#TauCeti.HallAlgebra.labelChar) is the Hall-algebra product of Green's [cuspidal functions](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Basic.html#TauCeti.HallAlgebra.greenCuspidal). This construction realises Green's characters without Deligne–Lusztig induction.
- The [Gelfand–Graev representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/GelfandGraev.html#TauCeti.gelfandGraev) of `GL_{n+1}(𝔽_q)`, with its degree `|G|_{p′}`. It is the input for the §2.9 genericity statements.

### Roadmap coverage

**Layer 1 is partial, and only at its first step.** For §1.1 there are the points of `Y_U`, the `T^F`-torsor property on points and the `U ∩ F(U)`-fibres of `Ỹ → Y_U`. There is no variety structure, smoothness or dimension. §§1.2–1.11 have not begun, since they are defined through Lefschetz numbers on `ℓ`-adic cohomology. **Layer 2 is partial.** The following are in place:

- §2.4 in Hall-algebra form;
- the degree formula and the squarefree case of irreducibility from §2.7;
- §2.12 (a)–(c);
- the Gelfand–Graev representation;
- a Steinberg class function.

The following were searched for and not found:

- for general `n`, the class parametrisation and counts of §2.1 (only `GL₂` has them);
- the mirabolic derivatives of §2.2 (only `GL₂`'s mirabolic subgroup exists);
- the Hecke algebras of §2.5;
- Kondo's Gauss sums of §2.11;
- the counts of §2.10;
- Shintani's lifting theorem §2.12 (d).

The characteristic maps and uniformity of §§2.6 and 2.8 need Layer 1.

## The frontier

- **Green's classification beyond squarefree labels** — irreducibility of `χ_λ` for Green data with non-trivial partitions, and the fact that these characters exhaust the irreducible characters of `GL_n(𝔽_q)`. The Hall-algebra degree formula and orthonormality are already in place.
- **Cuspidal characters are exactly Green's** — §2.7's statement that every irreducible cuspidal character is some `σ_θ`, and the count of cuspidal characters in §2.10.
- **Conjugacy classes of `GL_n(𝔽_q)`** — the parametrisation, the count `q^n − q^{n−1}` of semisimple classes and the generating function of §2.1. None of these was found beyond `GL₂`.
- **Shintani's lifting theorem (§2.12 (d))** — parts (a)–(c) and torus-induced lifts exist, but the correspondence itself is not stated as proved.
- **Deligne–Lusztig varieties as varieties (§1.1)** — making the point locus into a smooth quasi-projective variety of dimension `ℓ(w)` needs the Bruhat cells and the étale Lang preimage. Everything from §1.2 on is blocked on compactly supported `ℓ`-adic cohomology with finite group actions.
