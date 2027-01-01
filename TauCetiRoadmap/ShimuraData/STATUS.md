<!--tauceti-status:v1 {"roadmap":"ShimuraData","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"real Lie group isomorphisms for G(ℝ), G*(ℝ) and the ℚ(√2) checks (§0.1)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"variations (§§3.1–3.6); compact duals (§§3.8–3.9); integral Bruhat, Schubert and Hodge-locus results (§§3.14–3.19); GSp check of §3.7","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"GSp₄ Iwahori neatness (§5.21); Siegel compact dual and Hilbert data (§§5.2–5.4); genus-two CG/Pilloni comparisons (§§5.9–5.18)","state":"partial"}],"readme_sha":"3cdeb6dfd64ee8000a39cd85b3095e64ec72ee84a8ebfbc948321bd28700f72a","roadmap":"ShimuraData","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: ShimuraData

This file documents the status of the ShimuraData roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. In Layer 3, the Kostant block (§§3.10–3.13) and the parabolic of the Hodge filtration (§3.7) are done. Layer 0 is done except for the Lie-group form of the real points. Variations, compact duals and integral flags in Layer 3, the GSp₄ neatness theorem and the Hilbert and Siegel data of Layer 5 are open, and Layers 2 and 4 are untouched.

### Named results

- **Hodge genericity and its invariance** — a polarized rational Hodge structure of odd weight is [Hodge generic](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/HodgeGeneric.html#TauCeti.Hodge.Polarization.IsHodgeGeneric) when its Mumford–Tate group is the full similitude group. This is independent of the polarization and invariant under isogeny. For complex abelian schemes it [forces every endomorphism to be multiplication by an integer](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.IsHodgeGeneric.exists_toOverHom_eq_mulBy).
- **The elliptic Mumford–Tate classification** — for ℂ/(ℤ + ℤτ), [the Mumford–Tate group is GL₂ exactly when there is no complex multiplication](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/NoComplexMultiplication.html#TauCeti.DeligneTorus.mumfordTateHopfIdeal_comoduleDeligneHom_eq_bot_iff), and with CM it is [the torus Res_{ℚ(α)/ℚ} G_m](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/MumfordTate/ComplexMultiplication.html#TauCeti.DeligneTorus.mumfordTateHopfIdeal_comoduleDeligneHom_eq_centralizerHopfIdeal).
- **Reductivity of a polarizable Mumford–Tate group** — for a polarizable rational Hodge structure V, [MT(V) is reductive](https://taucetiproject.org/docs/TauCeti/Geometry/Hodge/MumfordTate/Reductive.html#TauCeti.Hodge.HodgeStructureOn.reductiveCommHopfAlgProperty_quotient_mumfordTateHopfIdeal).
- **The parabolic of the Hodge filtration** — P(μ_h⁻¹) is [the stabilizer of the Hodge filtration](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/FiltrationParabolic.html#TauCeti.DeligneTorus.toIdeal_filtrationParabolic_le_ker_iff_mapsTo_baseChange_hodgeFiltration) in every faithful representation. Its Lie algebra is [F⁰𝔤_ℂ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DeligneTorus/FiltrationParabolic/Lie.html#TauCeti.DeligneTorus.lieSubalgebra_filtrationParabolic_toSubmodule), its Levi is the centralizer of μ_h, and under SV1 the Lie algebra is 𝔤^{0,0} ⊕ 𝔤^{1,−1}.
- **Kostant sequences as intersection dimensions** — for x = p·n·b in Sp₂ₘ, [x⁻¹L₀ meets the i-th step of the Siegel flag in dimension a_i(w)](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/DiagonalTorus/Siegel/RelativePosition.html#TauCeti.Symplectic.finrank_comap_mulVecLin_mul_mul_inf_siegelFlag). This is stated in matrix form, not on Bruhat cells.

### Notable definitions and infrastructure

- [The finite-adelic scalar-determinant Hilbert group](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Level.html#TauCeti.HilbertModular.finiteAdelicStar) G*(𝔸_f) is a closed subgroup of GL₂(𝔸_{F,f}). [Its compact open levels are exactly traces](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertModular/Level.html#TauCeti.HilbertModular.isCompact_isOpen_iff_exists_comap) of compact open subgroups of GL₂(𝔸_{F,f}).
- [Adelic neatness](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Neat.html#TauCeti.AdelicPoints.IsAdelicallyNeat) in the sense of Boxer–Calegari–Gee–Pilloni. It can be tested in one faithful representation, and it is the predicate that the §5.21 criterion concludes.
- The Boxer–Pilloni [Siegel base](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/DiagonalTorus/Siegel/Base.html#TauCeti.Symplectic.siegelRootBase), with Kostant representatives encoded by [Kostant sequences](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/DiagonalTorus/Siegel/KostantSequence.html#TauCeti.Symplectic.siegelKostantSequence), fixing the genus-two conventions.

### Roadmap coverage

- **Layer 1** is done: §§1.1–1.5 and every check. Genericity is stated for polarized rational Hodge structures and for complex abelian schemes.
- **Layer 3** is partial.
  - §§3.10–3.13 are done, including [Kostant's cone criterion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/Kostant.html#TauCeti.weylChamber_subset_leviDominantChamber_iff).
  - §3.7 is done, with its torus and GL₂ unipotent checks. Its GSp₂g Lagrangian-stabilizer check was not found.
  - No declarations were found for variations (§§3.1–3.6), compact duals (§§3.8–3.9), Schubert loci or Hodge loci (§§3.15–3.19).
  - Bruhat cells exist for Chevalley groups over fields, but not as a stratification of P\G (§3.14).
- **Layer 0** is partial.
  - §0.2 is done in substance: G(𝔸_f) ≅ GL₂(𝔸_{F,f}) with its diagonal, the closed subgroup G*(𝔸_f), G*(ℚ) as the matrices of rational determinant, and the compact-open correspondence.
  - In §0.1, the component counts 2^d and two hold as topological groups, given a splitting of F ⊗ ℝ.
  - The real Lie group isomorphisms and the ℚ(√2) checks were not found.
- **Layer 5** is partial. §5.1, §§5.5–5.8 and the GLₘ eigenvalue bounds of §§5.19–5.20 are done. Not found: §5.21, the Siegel compact dual and Hilbert data (§§5.2–5.4), and the genus-two CG/Pilloni comparisons (§§5.9–5.18).
- **Layers 2 and 4** are untouched. SV1's adjoint Hodge decomposition and the orbit tangent space exist, but neither the Hermitian group datum nor any preabelian-type statement does.

## The frontier

- **Compact dual (§§3.8–3.9)** — define G_ℂ/P_h now that the filtration parabolic exists, and prove the Borel embedding and its descent to the reflex field. This also unblocks the Siegel compact dual LG(g, 2g) of §5.2, which still needs §3.7's GSp₂g check.
- **Unipotent Iwahori neatness for GSp₄ (§5.21)** — adelic neatness, the GLₘ pro-ℓ Iwahori eigenvalue bounds and an [Iwahori level of GSp](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Borel/IwahoriLevel.html#TauCeti.GSp.iwahoriLevel) all exist. What remains is the passage to the faithful representation of Res_{F/ℚ} GSp₄ at every place above ℓ, and rational neatness of GSp₄(F) ∩ gKg⁻¹.
- **Hilbert data (§§5.3–5.4) and real Lie groups (§0.1)** — the point-level groundwork is in place. The two data themselves remain, as does upgrading the real comparisons to Lie group isomorphisms.
- **The Hermitian group of a pure datum (§2.2)** — the Lie-algebra identification it needs, F⁰𝔤_ℂ = 𝔤^{0,0} ⊕ 𝔤^{1,−1} under SV1, has landed. The datum on G(ℝ), compactness of K^h/A_h and the product comparisons remain. Uniqueness of the complex structure (§2.1) and preabelian type (§4.1) are the other entry points to Layers 2 and 4.
- **Integral Bruhat stratification (§3.14)** — this blocks §§3.15–3.18 and the cell-theoretic form of §5.8.
