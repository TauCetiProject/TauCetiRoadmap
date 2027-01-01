<!--tauceti-status:v1 {"roadmap":"SemiringSchemes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer G","remaining":"the full CommMon (Mod C A.X) ≌ Under A, CommMon limits/colimits, the semiring dictionary, scalar extension, abstract descent, relative sites","state":"partial"},{"id":"Layer 0","remaining":"SemimoduleCat limits, colimits and tensor adjunction (§0.2); finite products and descent transfers for §0.4; §0.1's coequalizer and initial-object checks","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"change of monoidal context (§5.0), group completion of Zariski data (§5.2), base change and Mathlib comparison (§§5.3–5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"24df7513314414bb062cef18ace5cb3c2a893a62c734f20f26241ddd32ac9912","roadmap":"SemiringSchemes","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: SemiringSchemes

This file documents the status of the SemiringSchemes roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra underneath the roadmap is largely done. Layer 1's dictionary of congruences, ideals, primes and localization is complete. Commutative semirings have all small colimits, a full theory of epimorphisms and congruence finite presentation. Group completion from semirings to rings (§5.1) is done. Still partial are semimodule limits and colimits (§0.2), a few Layer 0 checks, and Layer G's internal algebra. Flatness and the geometric Layers 2–4 and 6 have not begun.

### Named results

- **Colimits of commutative semirings** — every small diagram of commutative semirings has a colimit ([`CommSemiRingCat.hasColimits`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/Colimits.html#CommSemiRingCat.hasColimits)). Pushouts are tensor products and coequalizers are quotients by the least congruence identifying the two maps.
- **The epimorphism criterion** — an algebra map of commutative semirings is an epimorphism exactly when the algebra is epi, that is, when the codiagonal `A ⊗[R] A → A` is bijective ([`CommSemiRingCat.epi_iff_isEpi`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/Epi.html#CommSemiRingCat.epi_iff_isEpi)). The regular epimorphisms are exactly the surjections.
- **Congruence finite presentation is categorical finite presentation** — an algebra is a finitely generated polynomial algebra modulo a finitely generated congruence exactly when it is finitely presentable among commutative `R`-algebras, Toën–Vaquié's Definition 2.9(3) in concrete form ([`Algebra.congrFinitePresentation_iff_isFinitelyPresentable`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/CongrFinitePresentation.html#Algebra.congrFinitePresentation_iff_isFinitelyPresentable)). Over rings it is Mathlib's finite presentation.
- **Group completion of semirings** — `A ↦ ℤ ⊗[ℕ] A` is left adjoint to the forgetful functor from rings, which has no right adjoint ([`CommSemiRingCat.groupCompletionAdj`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/GroupCompletion.html#CommSemiRingCat.groupCompletionAdj)). A semiring is a ring exactly when its tensor product with the Boolean semifield vanishes.
- **The spectrum of a quotient** — the spectrum of `R` modulo a congruence is homeomorphic to the subspace of primes saturated for it ([`RingCon.primeSpectrumQuotientHomeomorph`](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/PrimeSpectrum.html#RingCon.primeSpectrumQuotientHomeomorph)). Unlike for rings, the image of a surjection need not be closed.

### Notable definitions and infrastructure

- **The Bourne congruence and the zero class** ([`Ideal.toRingCon`](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/Ideal.html#Ideal.toRingCon), [`RingCon.zeroIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/Ideal.html#RingCon.zeroIdeal)) form a Galois connection. It restricts to [an order isomorphism with the subtractive ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/Subtractive.html#RingCon.zeroIdealOrderIso). This is the dictionary that the closed subschemes of §4.5 and §6.5 will use.
- **Localized congruences** ([`RingCon.localization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/Localization.html#RingCon.localization)) correspond to the congruences saturated for the submonoid, and their quotients are localizations of the original quotients.
- **Matching families of a semimodule diagram** ([`SemimoduleCat.sectionsSubmodule`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/SemimoduleCat/Sections.html#SemimoduleCat.sectionsSubmodule)) are the carrier on which §0.2's limit cone is to be built.

### Roadmap coverage

- **Layer 1** is done, §1.5 included. That covers the kernel statement, [`IsLocalization.ringConKer_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Congruence/Localization.html#IsLocalization.ringConKer_map).
- **Layer 0** is partial.
  - §0.3 is done.
  - §0.1 is done except for two checks. The tree index holds no statement that `𝔹` is the coequalizer of `x ↦ 1, 2`, and none that the forgetful functor from rings fails to preserve the initial object. The check `ℤ ⊗[ℕ] 𝔹 = 0` is proved.
  - §0.4 is done except for finite products and the Borger–Jun descent transfers. The transfers wait on §2.4.
  - §0.2 has only the matching-family submodule. The tree shows no Tau Ceti limit or colimit instance for `SemimoduleCat` and no tensor–hom adjunction.
- **Layer 5** is partial: §5.1 is done, while §§5.0 and 5.2–5.4 have nothing in the tree.
- **Layer G** is partial. Only the forward half of `CommMon (Mod C A.X) ≌ Under A` exists.
- **Layers 2, 3, 4 and 6** are untouched.

## The frontier

- **Limits and colimits in `SemimoduleCat` (§0.2).** Build the limit cone on the matching-family submodule and the colimits as `ModuleCon` quotients, then make tensoring a left adjoint. Lazard's theorem in §2.1 is stated in terms of finite limits in this category, and Layer G's semiring instance consumes them.
- **Equational flatness (§2.1).** Define `Module.LimitFlat`, prove its checks, and then prove Lazard's theorem once §0.2 is in place. This opens Layer 2, and §0.4's descent transfers and §5.2 both wait on it.
- **The remaining Layer 0 items.** Prove the coequalizer description of `𝔹`, state explicitly that the forgetful functor from rings does not preserve the initial object, and prove that congruence finite presentation is stable under finite products (Borger–Jun, Proposition 6.6).
- **Internal algebra and scalar extension (§§G.0–G.1).** Complete the equivalence with `Under A`, build limits and colimits in `CommMon C` and the semiring dictionary, and then extension of scalars. This gates descent, both relative sites and §5.0.
- **Group completion and Zariski data (§5.2).** Show that group completion preserves flat, epimorphic, finitely presented and Zariski open maps. The flatness part needs Layer 2.
