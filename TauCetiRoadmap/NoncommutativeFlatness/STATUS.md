<!--tauceti-status:v1 {"roadmap":"NoncommutativeFlatness","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ring isMoritaEquivalent_tfae with invertible R-central bimodules; check eA ⊗_A Af ≅ eAf","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"globalDimension refactor (3.2); wgldim of k[ε] and T₂(k); Pierce's and Jategaonkar's rings","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 4 checks","remaining":"ℤ not semiperfect, T₂(k) and k[ε] two-sided perfect, non-Noetherian semiprimary k[x₀, x₁, …] ⧸ (xᵢxⱼ)","state":"partial"}],"readme_sha":"adbcd0bc5a68cdee679c142835151f1c836a30ec58af9c9fc786dd6bea4f3579","roadmap":"NoncommutativeFlatness","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: NoncommutativeFlatness

This file documents the status of the NoncommutativeFlatness roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Bass's Theorem P, the summit, is proved for preadditive categories and for rings. Layers 1, 2 and 4 are done, and the homological dimension theory is in place for categories and rings alike. What remains is the ring form of the Morita theorem, one refactor of the ring global dimension, and a handful of worked examples in Layer 3 and the Layer 4 checks.

### Named results

- **Bass's Theorem P** — a ring is left perfect exactly when every left module has a projective cover, exactly when it is semilocal and every nonzero left module has a maximal submodule, and exactly when every flat left module is projective. This ring form ([`isLeftPerfectRing_tfae`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/LeftPerfect/SingleObj.html#TauCeti.isLeftPerfectRing_tfae)) specializes Simson's theorem for preadditive categories ([`isLeftPerfectCategory_tfae`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/LeftPerfect/TheoremP.html#TauCeti.isLeftPerfectCategory_tfae)).
- **Auslander's theorem** — over a left Noetherian ring, the global dimension equals the weak global dimension ([`globalDimension_eq_weakGlobalDimension`](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension/Noetherian.html#TauCeti.globalDimension_eq_weakGlobalDimension)). Over a left perfect ring the same equality holds [with no Noetherian hypothesis](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension/LeftPerfect.html#TauCeti.globalDimension_eq_weakGlobalDimension_of_isLeftPerfectRing).
- **The `R`-linear Morita theorem** — two `R`-linear categories have `R`-linearly equivalent module categories exactly when their finitely generated projectives are `R`-linearly equivalent, and exactly when invertible `R`-central bimodules connect them ([`linear_morita_tfae`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Morita.html#TauCeti.ModCat.linear_morita_tfae)). It rests on the [Eilenberg–Watts theorem](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/EilenbergWatts.html#TauCeti.ModCat.Bimod.tensorLeftEilenbergWattsIso).
- **The Lazard–Govorov theorem with purity** — a module is flat exactly when it is a filtered colimit of finite free modules, and exactly when every epimorphism onto it is pure ([`flat_lazard_tfae`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Flat/Pure.html#TauCeti.ModCat.flat_lazard_tfae), with the ring form [`balancedFlat_lazard_tfae`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Balanced/Lazard.html#TauCeti.Module.balancedFlat_lazard_tfae)).
- **Von Neumann regular rings** — a ring is von Neumann regular exactly when every left module is flat, and exactly when its weak global dimension is zero ([`isVonNeumannRegularRing_tfae`](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension/Weak.html#TauCeti.isVonNeumannRegularRing_tfae)).

### Notable definitions and infrastructure

- **Equational flatness** ([`ModCat.Flat`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Flat/Basic.html#TauCeti.ModCat.Flat)) — a module is flat when every relation in it is trivial. The `Tor` test, Lambek's criterion and Lazard's theorem match it with every other notion of flatness used here, and equivalences of module categories [preserve it](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Flat/Pure.html#CategoryTheory.Equivalence.flat_functor_obj_iff).
- **Ring weak global dimension** ([`weakGlobalDimension`](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension/Weak.html#TauCeti.weakGlobalDimension)) — the supremum of flat dimensions. It is symmetric under `Aᵐᵒᵖ` and is now [a Morita invariant](https://taucetiproject.org/docs/TauCeti/RingTheory/GlobalDimension/Weak.html#TauCeti.weakGlobalDimension_eq_of_equivalence).
- **`R`-central bimodules** ([`Bimod.IsCentral`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/Central.html#TauCeti.ModCat.Bimod.IsCentral)) — bimodules on which the scalars act the same way from both sides. They are closed under tensor product, and the Eilenberg–Watts bimodule of an `R`-linear functor is central. This lets Morita theory see `R`-linearity.

### Roadmap coverage

**Layers 1, 2 and 4 are done.** Layer 2 gained its last closure checks: `ℚ` not projective over `ℤ`, `ℤ ⧸ n` not flat, and the projective and non-flat summands of `T₂ ⧸ J`. **Layers 0 and 3 and the Layer 4 checks are partial.**

- **Layer 0** has the categorical Morita theorem in both its plain and `R`-linear forms, the ring outer-bimodule functors, and its matrix, corner and Krull–Schmidt checks. It lacks the ring Morita theorem `isMoritaEquivalent_tfae`, and the check `eA ⊗_A Af ≅ eAf` was not found in the tree.
- **Layer 3** has Auslander's equality, von Neumann regularity and the `A_∞`, Dedekind and semisimple checks. Small's triangular ring is now in: it is right hereditary with weak global dimension one, but neither left hereditary nor left Noetherian. Layer 3 lacks the 3.2 refactor, the weak global dimensions of `k[ε]` and `T₂(k)`, and Pierce's and Jategaonkar's rings.
- **The Layer 4 checks** include Bass's ring, Lam's ring and linear `A_∞`. They lack `ℤ` not semiperfect, `T₂(k)` and `k[ε]` two-sided perfect, and the non-Noetherian semiprimary ring.

## The frontier

- **The ring Morita theorem (0.10)** — what remains is `isMoritaEquivalent_tfae`, which adds a clause on invertible `R`-central ring bimodules. The `R`-linear categorical theorem, the [characterization through finitely generated projectives](https://taucetiproject.org/docs/TauCeti/RingTheory/Morita/FiniteProjective/Basic.html#TauCeti.exists_linear_finiteProjectiveModules_equivalence_iff_isMoritaEquivalent) and the identification of [`R`-central bimodules with modules over `A ⊗[R] Bᵐᵒᵖ`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/ModCat/Bimod/SingleObj.html#TauCeti.ModCat.LinearBimod.singleObjEquiv) are all in place and should make it mostly transport.
- **Weak global dimension examples (3.5)** — `wgldim k[ε] = ⊤` and `wgldim T₂(k) = 1` are not in the tree. `Tor_n(k, k) ≅ k` over the dual numbers is proved in every degree, which should give the first.
- **Small perfect-ring checks** — `T₂(k)` and `k[ε]` two-sided perfect, `ℤ` not semiperfect, and the semiprimary ring `k[x₀, x₁, …] ⧸ (xᵢxⱼ)`. [Semiprimary rings are already left perfect](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Preadditive/LeftPerfect.html#TauCeti.IsLeftPerfectRing.of_isSemiprimaryRing), which should shorten the first.
- **The `globalDimension` refactor (3.2)** — the ring global dimension is still defined directly on `ModuleCat A` rather than as `Abelian.globalDimension (ModuleCat A)`. The two already agree, so this is a cleanup.
- **Pierce's and Jategaonkar's rings (3.5)** — neither is in the tree. Pierce's free Boolean ring on `ℵ₂` generators, with weak global dimension zero but global dimension three, looks like the heaviest remaining check.
