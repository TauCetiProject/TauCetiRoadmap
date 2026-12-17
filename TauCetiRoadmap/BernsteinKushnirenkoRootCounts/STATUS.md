<!--tauceti-status:v1 {"roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Minkowski's theorem (1.2), multiadditivity and nonnegativity of the mixed volume (1.3), and the IsNonemptyPolytope predicate","state":"partial"},{"id":"Layer 2","remaining":"everything, starting with the 2.0 definitions: torus multiplicity, root counts, initial forms, branches, non-degeneracy","state":"untouched"},{"id":"Layer 3","remaining":"all root counts: finiteness, genericity, Bernstein's bound and theorem, the non-degeneracy criterion, Kushnirenko","state":"untouched"}],"readme_sha":"841b8b6f9b38df52b650e54d233964d6ccec13a647a4e01d701aeb20fa5c63fc","roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: BernsteinKushnirenkoRootCounts

This file documents the status of the BernsteinKushnirenkoRootCounts roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is about half done. The mixed volume is defined, and its diagonal value, its symmetry and the polarization identity are proved. Minkowski's theorem, multiadditivity and nonnegativity are still open. Nothing has begun on Layer 2 (Laurent systems, branches, multiplicities) or Layer 3 (Bernstein's and Kushnirenko's root counts).

### Named results

- **The diagonal of the mixed volume.** For a nonempty convex set `P`, `MV(P, …, P) = n! · vol P`. This fixes the roadmap's normalization, in which the root counts are `MV` itself. It is stated with `volume.real`, so it reads as the volume when `P` is bounded. ([`mixedVolume_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume_const))
- **Symmetry of the mixed volume.** Permuting the arguments leaves the mixed volume unchanged, for every family of sets. ([`mixedVolume_comp_perm`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume_comp_perm))
- **Polarization for maps additive in each argument.** Take a function `ρ` of `ι` arguments in a commutative monoid, with values in any additive commutative group, additive in each argument and invariant under permuting `h`. Then `(#ι)! · ρ(h)` is the alternating sum of the diagonal values `ρ(s_I, …, s_I)` over the partial sums `s_I`. This is the roadmap's 1.1 with a more general codomain. ([`factorial_nsmul_eq_sum_neg_one_pow_zsmul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Multilinear/Polarization.html#TauCeti.factorial_nsmul_eq_sum_neg_one_pow_zsmul))
- **Polarization for multilinear maps.** The alternating sum of a multilinear map's diagonal values on the complementary partial sums is its full symmetrization. So the diagonal determines every symmetrization. ([`MultilinearMap.sum_neg_one_pow_card_smul_apply_sum_compl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Multilinear/Polarization.html#MultilinearMap.sum_neg_one_pow_card_smul_apply_sum_compl))

### Notable definitions and infrastructure

- **The mixed volume.** For `n` subsets of `Fin n → ℝ`, it is the inclusion–exclusion sum `∑_I (−1)^(n+|I|) vol(∑_{i∈I} Pᵢ)`, with the empty Minkowski sum read as `{0}`, so that the empty family has mixed volume 1. It is defined for all sets, on the same carrier as Newton polytopes. Its mixed-volume properties are meant for nonempty polytopes. ([`mixedVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume), [`mixedVolume_fin_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume_fin_zero))
- **Minkowski multiples of a convex set.** The sum of `k` copies of a nonempty convex set is its `k`-fold dilation. This turns diagonal mixed volumes into dilated volumes, and it will do the same work in the multiadditivity argument. ([`Convex.nsmul_eq_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#Convex.nsmul_eq_smul))

### Roadmap coverage

**Layer 1** is partial:
- 1.0 has the mixed volume and its `n = 0` value, but no `IsNonemptyPolytope` predicate.
- 1.1 (polarization) is done, in greater generality.
- 1.2 (Minkowski's theorem, `factorial_mul_volume_sum_smul`) is untouched.
- 1.3 has the diagonal and symmetry; multiadditivity and nonnegativity are missing.

**Layers 2 and 3** are untouched. A search of the tree finds none of the roadmap's torus definitions: no `torusMultiplicity`, `torusRootCount`, `initialForm` on the Laurent ring, `IsBKKNondegenerate` or `sparseSystem`, and none of the root-count theorems. Some suppliers the README cites do exist elsewhere in Tau Ceti, notably the [Laurent expansion at a place](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Expansion/Laurent/Basic.html#TauCeti.Place.laurentSeriesExpansion) used in the route of 2.2.

## The frontier

- **Minkowski's theorem (1.2).** Show that `n! · vol(c₁P₁ + ⋯ + cₛPₛ)` is the polynomial in the `cᵢ` whose coefficients are mixed volumes. The route needs Mondal's polynomiality of volume (Theorem D.8, by the facet formula). Polarization is already in place to identify the coefficients with `mixedVolume`.
- **Multiadditivity and nonnegativity (1.3).** Both follow from 1.2: multiadditivity by comparing the coefficients of two expansions, and nonnegativity by reading off a coefficient. Once Minkowski's theorem is in, Layer 1 closes.
- **Layer 2.0 definitions.** Lattice points, torus evaluation and its maximal ideal, the multiplicity as a length, root counts, initial forms, branches and BKK non-degeneracy, all on `AddMonoidAlgebra k (Fin n →₀ ℤ)`. These have no dependency on Layer 1 and can start now.
- **Multiplicities (2.3).** Prove the vanishing and finiteness criteria and the expression of lengths through orders on curves. The README routes these through Cohen–Macaulay local rings and places of function fields.
- **Layer 3 root counts.** Bernstein's bound, the non-degeneracy criterion, Bernstein's theorem and Kushnirenko's theorem all wait on Layer 2 and on Minkowski's theorem.
