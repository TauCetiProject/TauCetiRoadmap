<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"A0.3: the relative Picard sheaf, Pic^0 and Hom schemes; pi_*O = O beyond locally Noetherian bases","state":"partial"},{"id":"Layer A1","remaining":"the cube theorem of A1.5 (A1.5, A1.7 hold only given trivial cube class); rigidified seesaw; A1.2 over any base; A1.3, A1.6, A1.8","state":"partial"},{"id":"Layer A2","remaining":"the dual abelian scheme and Poincare bundle; A2.4 Riemann-Roch; polarizations; A2.10 Mumford map to the dual and invariance of rho","state":"partial"},{"id":"Layer A3","remaining":"rank of [n] and torsion density (A3.2); quotients A3.3; theta groups; A3.5, A3.7 to A3.13; A3.4 for p-divisibility","state":"partial"},{"id":"Layer A4","remaining":"A4.1 rank 2g, base version and dual pairing; A4.2 onward untouched","state":"partial"},{"id":"Layer A5","remaining":"the Siegel family and its levels (A5.8), AbelianLattice, Appell-Humbert, A5.4 parts (2)-(3), A5.5 to A5.7","state":"partial"},{"id":"Layer A6","remaining":"deg [n], duality and degRat (A6.1); A6.2 injectivity; Hom0 between simples (A6.4); A6.5 to A6.8, A6.10 onward beyond A6.15 pieces","state":"partial"}],"readme_sha":"786c7686cc07388e19e2c8d41a666451f4771fe5e1a5ce391ff92a72007cd5bd","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Images of homomorphisms (A6.3), the two polynomial lemmas (A6.9) and isogenies over a base (A3.1) are complete, and torsion detects divisibility over a field. The ℓ-adic Tate module has opened Layer A4. Every layer is partial; the cube theorem, the dual abelian scheme and the rank computations are the main gaps.

### Named results

- **Torsion detects divisibility**: over a field, for `n` nonzero in `K`, a homomorphism is `n` times a unique homomorphism exactly when it kills the torsion subgroup scheme `A[n]` ([`existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Divisibility.html#TauCeti.AlgebraicGeometry.AbelianVariety.existsUnique_comp_mulBy_eq_iff_torsionι_comp_eq_one_of_ne_zero)).
- **The degree of an isogeny over a base**: the degree is locally constant on the base, multiplicative and computed on fibres. It equals the rank of the underlying morphism ([`IsIsogeny.isLocallyConstant_degree`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny/Degree.html#TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny.isLocallyConstant_degree)).
- **Images of homomorphisms**: over a field, the scheme-theoretic image of a homomorphism is the smallest abelian subvariety through which it factors, and it commutes with field extension ([`AbelianVariety.existsUnique_image_factor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Image.html#TauCeti.AlgebraicGeometry.AbelianVariety.existsUnique_image_factor)).
- **Frobenius' theorem**: every finite-dimensional associative real division algebra is `ℝ`, `ℂ` or `ℍ` ([`nonempty_algEquiv_real_or_complex_or_quaternion`](https://taucetiproject.org/docs/TauCeti/Algebra/CentralSimple/Real.html#TauCeti.nonempty_algEquiv_real_or_complex_or_quaternion)).
- **The principal polarization of the Siegel fibres**: for each `Ω` in the Siegel space, the standard alternating form is a Riemann form on `ℂ^g/(ℤ^g + Ωℤ^g)` ([`SiegelUpperHalfSpace.isRiemannForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Polarization.html#TauCeti.SiegelUpperHalfSpace.isRiemannForm)). For `N ≥ 3`, `Γ_g(N)` [acts freely](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SiegelUpperHalfSpace/Stabilizer.html#TauCeti.SiegelUpperHalfSpace.eq_one_of_smul_eq_self_of_map_eq_one).

### Notable definitions and infrastructure

- The [integral Tate module](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Basic.html#TauCeti.AlgebraicGeometry.AbelianVariety.tateModule) over a field carries a [continuous Galois representation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/TateModule/Galois.html#TauCeti.AlgebraicGeometry.AbelianVariety.tateModuleGaloisRepresentation). Its levels are the scheme-theoretic torsion `A[ℓ^n]`, so Tate maps detect divisibility.
- The Néron–Severi group now has its [real form](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/NeronSeveri/Tensor.html#TauCeti.AlgebraicGeometry.AbelianVariety.RealNeronSeveri), its [ample cone](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/NeronSeveri/Tensor.html#TauCeti.AlgebraicGeometry.AbelianVariety.NeronSeveri.ampleCone), and the geometric [Picard number](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/NeronSeveri/Tensor.html#TauCeti.AlgebraicGeometry.AbelianVariety.picardNumber).
- [Strongly alternating pairings](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Cartesian/StronglyAlternating.html#TauCeti.CategoryTheory.IsStronglyAlternating) are now defined, together with the kernel `K(L)` of the pairing of a line-bundle class. Theta groups (A3.6) are to be stated in these terms.

### Roadmap coverage

**A0** is done except for the Picard inputs of A0.3. `π_*𝒪 = 𝒪` holds for proper flat families with geometrically reduced, connected fibres over [locally Noetherian bases](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Proper/StructureSheaf.html#AlgebraicGeometry.Scheme.Hom.isIso_app_of_flat_of_geometricallyReduced_of_geometricallyConnected). The relative Picard sheaf, `Pic⁰` and Hom schemes are missing.

**A1** has A1.1. The seesaw (A1.4) holds over [reduced locally Noetherian bases](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Seesaw.html#TauCeti.AlgebraicGeometry.LineBundleClass.pullback_ι_eq_one_of_isAffineOpen), but not in its rigidified Picard form. The `[n]^*` formula (A1.5) and the torsion restrictions (A1.7) hold only under a trivial-cube-class hypothesis. A1.2 is partial, A1.9 has kernels of ideals `A[𝔞]`, and A1.3, A1.6 and A1.8 are open.

**A2** has no complete milestone and no dual or Poincaré bundle. A2.10 lacks the Mumford map to `A^∨`, the invariance of `ρ`, and `[n]^* = n²` without a cube hypothesis.

**A3**: A3.1 is done. A3.2 has `[n]` finite, flat and surjective away from the residue characteristics dividing `n`, but not its rank. A3.4 is done over a field for `n` prime to the characteristic. A3.6 has no theta group. A3.3, A3.5 and A3.7–A3.13 are open.

**A4** has A4.1 over a field without the rank, the base version or the dual pairing. The rest of A4 is untouched.

**A5**: A5.8 has fibrewise polarizations, the `Sp_{2g}(ℤ)` action and free `Γ_g(N)` actions, but no family. A5.1 and A5.3 are missing.

**A6** has A6.3 and A6.9. A6.1 lacks `deg [n]`, duality and `degRat`. A6.4 has `End⁰` of a simple variety a division ring when it is nontrivial, which is proved in characteristic zero; `Hom⁰` between simple varieties is still open. A6.15 has Rosati-positive square roots and Frobenius' theorem. A6.2 has its divisibility clause.

## The frontier

- **The theorem of the cube (A1.5)**: the theorem of the square, the parallelogram law, the torsion restrictions and `[n]` being an isogeny in every characteristic are all [proved given a trivial cube class](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Ample.html#TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_mulBy_of_isAmple). What remains is to show that the cube class vanishes for rigidified bundles. This needs the rigidified Picard sheaf (A0.3).
- **Ranks: `deg [n] = |n|^{2g}` and `T_ℓ A ≅ ℤ_ℓ^{2g}` (A3.2, A4.1, A6.1)**: `[n]` is finite flat away from bad characteristics, but its rank is not computed. This needs Riemann–Roch for `φ_L` (A2.4).
- **Faithfulness on Tate modules and Hom of finite rank (A6.2, A6.7)**: Tate maps detect divisibility. Injectivity needs ℓ-power torsion density (A3.2(2)). The [lattice](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/BoundedAwayFromZero.html#Submodule.fg_of_forall_le_norm) and [`ℤ_p`-saturation](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/LiftBaseChange.html#LinearMap.injective_liftBaseChange_padicInt) tools for A6.7 are in place; A6.7 also needs A6.6.
- **The dual abelian scheme (A2.1–A2.2)**: nothing yet. It blocks `φ_L : A → A^∨`, dual isogenies and Weil pairings (A3.5), and the rest of A6.4.
- **The Siegel universal family (A5.8)**: the fibres, the action and freeness at level `N ≥ 3` are proved. The family `(H_g × ℂ^g)/ℤ^{2g}` and its level structures are not built. This needs ComplexTori Milestones 2–3 and A3.7–A3.8.
