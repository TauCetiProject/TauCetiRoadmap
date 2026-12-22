<!--tauceti-status:v1 {"roadmap":"ArithmeticGaloisRepresentations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"continuous composition factors, descent from Qbar_l, residual semisimplification, uniqueness of lattices, sections 1.15-1.17","state":"partial"},{"id":"Layer 2","remaining":"chi_p = omega\u003cchi_p\u003e on G_F, tame-character factorisation, fundamental characters, Weil-Deligne adapter, local factors, purity","state":"partial"},{"id":"Layer 3","remaining":"perfect-residue ramification, breaks, Swan and Artin conductors of representations and their integrality, conductor-discriminant formula","state":"untouched"},{"id":"Layer 4","remaining":"totally odd characters, Cartan subgroups and transvection generation in 4.2, Sylow analysis of PSL2, Dickson classification, dihedral images, large image","state":"partial"},{"id":"Layer 5","remaining":"descent obstruction, rest of 5.7, Haar-measure Chebotarev, Carayol's lemma, potentially abelian reps, function fields","state":"partial"},{"id":"Layer 6","remaining":"Tate-module ContinuousRep adapter, residual rep, abelian Weil pairing, Euler factors, Serre wild bound","state":"partial"},{"id":"Layer 7","remaining":"exterior-power ranks and duality, tensor powers, tensor induction, adjoints, similitude groups, polarised reps, adequate and enormous images","state":"partial"}],"readme_sha":"4c04c3c214471e698111bc884be6fe7ef979b15d94ce150b6c81f0b75322a15d","roadmap":"ArithmeticGaloisRepresentations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ArithmeticGaloisRepresentations

This file documents the status of the ArithmeticGaloisRepresentations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Layer 5's summit is proved: continuous representations are recognised, up to semisimplification, by their Frobenius polynomials. Layer 4 has Serre's oddness criterion and the unipotent part of §4.2. Layers 1, 2, 4, 5, 6 and 7 are partial. This roadmap's own conductor targets (Layer 3) have not begun.

### Named results

- **Recognition by Frobenius polynomials**: two continuous representations of `G_F` that are unramified on a set of places of Dirichlet density one, with the same Frobenius polynomials there, [have isomorphic semisimplifications over a common Hausdorff field](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/FrobeniusRecognition.html#TauCeti.ContinuousRep.nonempty_equiv_semisimplification_baseChange_of_frobenius_charpoly_eq). In rank two, [traces and determinants suffice](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/FrobeniusRecognition/RankTwo.html#TauCeti.ContinuousRep.nonempty_equiv_semisimplification_of_frobenius_trace_eq_of_det_eq).
- **The Brauer–Nesbitt theorem**: over any field, finite-dimensional representations of a monoid [have isomorphic semisimplifications exactly when their characteristic polynomials agree everywhere](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/BrauerNesbitt.html#Representation.nonempty_equiv_semisimplification_iff_charpoly_eq).
- **Serre's oddness criterion**: an irreducible two-dimensional representation of `G_F` that is odd at a real place [is absolutely irreducible](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Odd.html#TauCeti.ContinuousRep.isAbsolutelyIrreducible_of_isOddAt). In characteristic two it is enough that complex conjugation acts nontrivially.
- **Characters of `G_ℚ` are Dirichlet characters**: by Kronecker–Weber, [every character of `G_ℚ` with open kernel is the Galois character of a primitive Dirichlet character](https://taucetiproject.org/docs/TauCeti/NumberTheory/DirichletCharacter/GaloisCharacter/KroneckerWeber.html#DirichletCharacter.exists_isPrimitive_toGalois_eq).
- **Normal Sylow subgroups and stable lines**: a faithful action on a plane in characteristic `p` [preserves a line exactly when a nontrivial Sylow `p`-subgroup is normal](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Unipotent/FinTwo.html#Representation.sylow_normal_iff_exists_stable_line). Serre uses it to show such groups are reducible.

### Notable definitions and infrastructure

- **Semisimplification.** The [semisimplification of a continuous representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Semisimplification.html#TauCeti.ContinuousRep.semisimplification) is built from Jordan–Hölder factors and preserves characteristic polynomials.
- **Absolute irreducibility.** It is defined in Burnside's form, where the image spans all endomorphisms, both [for plain representations](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/Absolute.html#Representation.IsAbsolutelyIrreducible) and now [for continuous ones](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/ContinuousRep/AbsolutelyIrreducible.html#TauCeti.ContinuousRep.IsAbsolutelyIrreducible). The two agree on finite-dimensional carriers.
- **The determinant line `Dρ`.** The [determinant line representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Determinant/Line.html#TauCeti.ContinuousRep.detLineRep) acts on the invertible determinant module of a finite projective carrier. Layer 7's exterior duality is stated with it, because over a ring like `ℤ[√−5]` it need not be the character line of `det ρ`.

### Roadmap coverage

- **Layer 5 is partial.** §§5.1–5.5, §5.8 and §5.11 are done, and §5.7 is partial. Missing: the descent obstruction (§5.6), Haar-measure Chebotarev (§5.9), Carayol's lemma (§5.10), potentially abelian representations (§5.12) and function fields (§5.13).
- **Layer 4 is partial.** Most of §4.1 is done. In §4.2 the unipotent part is done: elementary abelian `p`-subgroups, their unique fixed line, and the `q + 1` Sylow subgroups of `GL₂(F_q)`. The Cartan subgroups and transvection generation are missing, and §§4.3–4.7 are untouched.
- **Layer 1 is partial.** §§1.3–1.4, §1.8, §1.9's reduction, §1.10 and §1.12 are done, and so are the determinant line and continuous absolute irreducibility. §1.11 has only the `GL_n` conjugation case. Missing: composition factors of continuous representations (§1.7), descent from `ℚ̄_ℓ` (§1.5), residual semisimplification, uniqueness of lattices and §§1.15–1.17.
- **Layer 2 is partial.** §§2.1–2.2 are done, and so is most of §2.3's cyclotomic and Dirichlet part. Missing: the tame character's universal property, fundamental characters and §§2.4–2.7.
- **Layers 6 and 7 are partial.** Layer 6 has Tate-curve facts and `T_p A / p^n ≅ A[p^n]`. The tree has elliptic `ℓ`-adic representations, but not as `ContinuousRep`s. Layer 7 has continuous symmetric and exterior powers, without their ranks or duality.
- **Layer 3 is untouched.** Swan conductors, breaks and §3.2's `a(V)` were not found in the tree.

## The frontier

- **Cartan subgroups (§4.2).** The tree has the non-split torus of `GL₂(F_q)` and the order `2(q² − 1)` of its normaliser. Still missing: split and half-split Cartans, the unique Cartan containing a regular semisimple element, Serre's Proposition 14, generation of `SL₂(F_ℓ)` by transvections, and the fixed point on `P¹` for `PGL₂(k̄)`. Dickson's classification (§4.4) also needs §4.3.
- **Exterior-power API (§7.1).** Missing: ranks `binom(n, d)`, `∧^d ρ = 0` for `d > n`, the duality `∧^d ρ ≅ (∧^{n−d} ρ)^∨ ⊗ Dρ`, and `ρ ⊗ ρ ≅ Sym² ρ ⊕ ∧² ρ` when `2` is invertible.
- **The rest of §4.1.** Missing: totally odd characters and invariance of oddness under restriction to a totally real subextension. The tree has oddness in rank two as complex conjugation having characteristic polynomial `X² − 1`, but no explicit `diag(1, −1)` conjugacy statement was found.
- **The rest of §2.3.** No statement `χ_p = ω · ⟨χ_p⟩` on `G_F` was found. Also missing: the factorisation of `ℓ`-group quotients of inertia through `t_ℓ`, and fundamental characters.
- **The Weil–Deligne adapter (§2.4).** Weil–Deligne parameters form a category with base change, but nothing yet passes from `ℓ`-adic representations to them. Layer 3's Weil–Deligne conductors depend on it.
