<!--tauceti-status:v1 {"roadmap":"DeligneLusztigTheory","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 as varieties (smoothness, dimension ℓ(w)); §§1.2–1.11, blocked on compactly supported ℓ-adic cohomology and Lefschetz numbers","state":"partial"},{"id":"Layer 2","remaining":"Green classification beyond squarefree labels; general class parametrisation and counts (§§2.1, 2.10); §§2.2, 2.5, 2.6, 2.8, 2.9, 2.11; Shintani lifting §2.12 (d)","state":"partial"}],"readme_sha":"4bcd20ffe7074e8afef78914225fbcc65413ae5abf1c8cbe071d488854a66afd","roadmap":"DeligneLusztigTheory","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: DeligneLusztigTheory

This file documents the status of the DeligneLusztigTheory roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 (`GL_n(𝔽_q)`) is genuinely partial. Its cuspidal theory is now complete in Hall-algebra form: Green's cuspidal characters with their values, irreducibility, exhaustion and count. Alongside it are the degree formula, irreducibility for squarefree labels, the semisimple class count and most of Shintani descent. Green's full classification and the general class parametrisation are not there. Layer 1 (Deligne–Lusztig induction) has only a set-level model of the varieties of §1.1. Everything after §1.1 waits on compactly supported `ℓ`-adic cohomology.

### Named results

- **Classification of the cuspidal characters of `GL_n(𝔽_q)`** — Green's functions `τ_P`, for `P` monic irreducible of degree `n`, [map bijectively onto the irreducible cuspidal characters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Cuspidal/Exhaustion.html#TauCeti.HallAlgebra.bijOn_toClassFunction_greenTau). So [there are as many](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Cuspidal/Exhaustion.html#TauCeti.HallAlgebra.ncard_cuspidal_irreducibleCharacters) as there are such polynomials other than `X` (§2.7's cuspidal statement, §2.10's cuspidal count).
- **Irreducibility of Green's label characters** — for squarefree `c` with `c(0) ≠ 0`, [`Ξ_c` is an irreducible character](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Irreducible.html#TauCeti.HallAlgebra.toClassFunction_labelChar_mem_irreducibleCharacters) of `GL_n(𝔽_q)`, and [Green's degree formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Degree/Basic.html#TauCeti.HallAlgebra.toClassFunction_labelChar_one_mul_prod) gives its degree when `c` splits over the coefficient field. This is the multiplicity-free part of Green's parametrisation.
- **Green's values of the cuspidal characters** — at `su` with `u` unipotent commuting with `s`, [`τ_P` takes the value of §2.4](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/GreenTau/Values.html#TauCeti.HallAlgebra.greenTau_ofEnd_mul_of_isNilpotent_sub_one). This is deduced from [Green's formula](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Cuspidal/Values.html#TauCeti.HallAlgebra.greenCuspidal_ofEnd_of_isNilpotent_aeval) for cuspidal functions at classes where `f(g)` is nilpotent.
- **Semisimple classes of `GL_n`** — over a perfect field, [semisimple classes are their characteristic polynomials](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Semisimple.html#TauCeti.semisimpleConjClassesEquivCharpoly). Over `𝔽_q` there are [`q^n − q^{n−1}` of them](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Semisimple.html#TauCeti.card_semisimple_conjClasses_GL), which gives the [lower bound](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Conjugacy/Semisimple.html#TauCeti.card_pow_sub_card_pow_le_card_conjClasses_GL) of §2.10.
- **Shintani descent commutes with parabolic induction** — on `GL_n(F′) ⋊ Gal(F′/F)`, [descent commutes with induction from parabolic subgroups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Induction/ShintaniDescent.html#MonoidHom.IsTwistedRoot.descendsOnCoset_indClassFun) (§2.12 (c)). With the [isometry of the lift](https://taucetiproject.org/docs/TauCeti/GroupTheory/SemidirectProduct/TwistedRoot.html#MonoidHom.IsTwistedRoot.inv_card_mul_sum_star_mul_eq) and the norm-class bijection, this gives §2.12 (a)–(b).

### Notable definitions and infrastructure

- [Green's class function `Ξ_c`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/LabelChar/Basic.html#TauCeti.HallAlgebra.labelChar) is the Hall-algebra product of Green's [cuspidal functions](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/HallAlgebra/Basic.html#TauCeti.HallAlgebra.greenCuspidal). This construction realises Green's characters without Deligne–Lusztig induction.
- The [Deligne–Lusztig point locus](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.deligneLusztigPoints) `{gU : g⁻¹F(g) ∈ U·F(U)}` with its `G^F`-action. Points [lift along `Y_U → X_B`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.surjOn_deligneLusztigPoints), with fixed elements [acting simply transitively on the fibres](https://taucetiproject.org/docs/TauCeti/GroupTheory/FixedSubgroup/DeligneLusztig.html#MonoidHom.quotientMapOfLE_eq_iff_existsUnique_fixed_smul). This is the set-level torsor.
- The [Gelfand–Graev representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/CharacterTable/GLn/GelfandGraev.html#TauCeti.gelfandGraev) of `GL_{n+1}(𝔽_q)`, the input for §2.9's genericity statements.

### Roadmap coverage

**Layer 1 is partial, and only at §1.1.** It has the points of `Y_U`, the torsor property on points and the `U ∩ F(U)`-fibres of `Ỹ → Y_U`. There is no variety structure, smoothness or dimension, and §§1.2–1.11 have not begun. **Layer 2 is partial.** In place:

- §2.4 in Hall-algebra form, including the values;
- from §2.7, the cuspidal classification, the degree formula and squarefree irreducibility;
- from §2.10, the cuspidal count and the lower bound;
- the semisimple part of §2.1;
- §2.12 (a)–(c);
- the Gelfand–Graev representation and a Steinberg class function.

Searched for and not found:

- the general class parametrisation, the generating function and the upper bound `c_n(q) ≤ q^n` (§§2.1, 2.10);
- the mirabolic derivatives (§2.2) and the Hecke algebras (§2.5);
- Kondo's Gauss sums (§2.11);
- the generic-character count;
- Shintani's lifting theorem (§2.12 (d)).

§§2.6 and 2.8 need Layer 1.

## The frontier

- **Green's classification beyond squarefree labels** — what remains is irreducibility of `χ_λ` for Green data with non-trivial partitions, and their exhausting the irreducible characters. The cuspidal case, orthonormality and the degree formula are in place.
- **Conjugacy classes of `GL_n(𝔽_q)` in general** — the semisimple classes and the lower bound exist. What remains is the parametrisation by partition-valued functions on irreducible polynomials, the generating function `∏(1 − t^i)/(1 − qt^i)`, and the upper bound `c_n(q) ≤ q^n`.
- **Shintani's lifting theorem (§2.12 (d))** — parts (a)–(c), the norm-class correspondence and the lifting relation exist, but the correspondence of characters itself is not proved.
- **Mirabolic derivatives and Hecke algebras (§§2.2, 2.5)** — only `GL₂`'s mirabolic subgroup exists, and nothing for the Hecke algebras of Harish-Chandra induced cuspidals was found.
- **Deligne–Lusztig varieties as varieties (§1.1)** — the point locus still needs to be made a smooth variety of dimension `ℓ(w)`. Everything from §1.2 on is blocked on compactly supported `ℓ`-adic cohomology with finite group actions.
