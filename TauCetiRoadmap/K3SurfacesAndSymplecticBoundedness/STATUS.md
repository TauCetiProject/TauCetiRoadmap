<!--tauceti-status:v1 {"roadmap":"K3SurfacesAndSymplecticBoundedness","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"projectivity, h2(O), chi and Riemann-Roch, contraction, numerical kernel of Pic, smooth quartics","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"field-extension law for symplecticity, symplectic polarized stabilizer, finite etale automorphism schemes, Wehler surface","state":"partial"},{"id":"Layer 6","remaining":"geometric tame-quotient input for the cyclic table, p = 2 Artin bound, genus-one pencils, wild bounds, universal subgroup bound","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"2d6758a474b98ba759b84b2a8a0e424c312ea4fbdf212e67f1b1b966dd9b7e39","roadmap":"K3SurfacesAndSymplecticBoundedness","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: K3SurfacesAndSymplecticBoundedness

This file documents the status of the K3SurfacesAndSymplecticBoundedness roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The K3 predicate exists and its field-extension invariance is proved, but the rest of Layer 1 is still open: projectivity, the coherent invariants beyond `h⁰`, Picard torsion-freeness and quartics. Layers 5 and 6 have begun: Layer 5 has the symplectic subgroup and line-bundle stabilizers, and Layer 6 has the arithmetic and lattice-theoretic halves of the cyclic fixed-point table and of the Artin-invariant bound. Picard spaces, étale cohomology, Picard lattices and moduli (Layers 2–4, 7–8) have not started.

### Named results

- **Field-extension invariance of the K3 condition**: a scheme over k is a K3 surface exactly when its base change to any extension K is, purely inseparable extensions included ([`isK3_fieldExtension_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/BaseChange.html#TauCeti.AlgebraicGeometry.isK3_fieldExtension_iff)).
- **The one-form test for symplecticity**: on a K3 surface, an automorphism is symplectic as soon as it fixes a single nonzero global two-form, because those forms are one-dimensional ([`IsK3.mem_symplecticAut_iff_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/Symplectic.html#TauCeti.AlgebraicGeometry.IsK3.mem_symplecticAut_iff_of_ne_zero)).
- **Nikulin's candidate orders**: if a cyclic group's orbit counts satisfy the K3 orbit relations and the exceptional root lattice has rank at most 21, the order lies in {1, …, 8, 11, 14, 15} ([`IsK3CyclicOrbitData.mem_candidates`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/Cyclic/OrbitArithmetic.html#TauCeti.IsK3CyclicOrbitData.mem_candidates)).
- **The element-order and fixed-point table**: adding the hypothesis that a rank-20 exceptional lattice has nonsquare determinant excludes 11, 14 and 15, whose lattices have determinants 121, 196 and 225. The remaining pairs (order, fixed points) are (2, 8), (3, 6), (4, 4), (5, 4), (6, 2), (7, 3) and (8, 2) ([`IsK3CyclicOrbitData.mem_fixedPointTable`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/Cyclic/RootLattice.html#TauCeti.IsK3CyclicOrbitData.mem_fixedPointTable)). This is a statement about numerical orbit data, not yet about actions on surfaces.
- **The Artin-invariant bound for supersingular K3 lattices**: an even lattice of signature (1, 21) whose discriminant group is p-elementary of order `p^{2σ}` has 1 ≤ σ ≤ 10 when p is odd ([`IsSupersingularK3Lattice.le_ten_of_odd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/SupersingularK3.html#TauCeti.IntegralLattice.IsSupersingularK3Lattice.le_ten_of_odd)). The case σ = 11 is ruled out by Milgram's congruence.

### Notable definitions and infrastructure

- [`IsK3`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/Basic.html#TauCeti.AlgebraicGeometry.IsK3) is the unpolarized predicate: no chosen trivialization, polarization or embedding. It is built on the sheaf of relative [differential p-forms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/Forms/Basic.html#TauCeti.AlgebraicGeometry.differentialForms) that also underlies the symplectic representation.
- The [stabilizer of a line-bundle class](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Stabilizer.html#AlgebraicGeometry.Scheme.Hom.autStabilizer) in the automorphism group is the carrier for the polarized automorphism groups of §5.2, the finiteness theorem of §5.3 and the polarized moduli of Layers 7–8.
- [`IsK3CyclicOrbitData`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/K3Surface/Cyclic/OrbitArithmetic.html#TauCeti.IsK3CyclicOrbitData) packages the Euler-characteristic orbit relations of a cyclic symplectic action. It is the interface through which a future tame-quotient theorem would feed the fixed-point table.

### Roadmap coverage

Layer 1 is partial. Done: the predicate and its five-condition characterization, the exterior powers of the differential sheaf, triviality of the canonical class, invariance under isomorphism and field extension, and `h⁰(𝒪) = 1`. Missing: projectivity (§1.3), `h²(𝒪)`, χ, Riemann–Roch and contraction (§1.4), the numerical kernel (§1.5) and quartics (§1.6). Layer 5 is partial: the §5.1 symplectic subgroup exists without its field-extension law, and the §5.2 class stabilizer exists. Finiteness (§5.3) and the Wehler surface (§5.4) are absent. Layer 6 is partial and purely arithmetic or lattice-theoretic so far: the lattice half of §6.0 (odd p, with p = 2 only under a level hypothesis), the cyclic arithmetic of §6.1a, the table of §6.2 conditional on orbit data, and affine root lattices toward §6.0b. Layers 2, 3, 4, 7 and 8 are untouched.

## The frontier

- **Geometric input to the fixed-point table** (§6.1): produce `IsK3CyclicOrbitData`, the rank bound and the nonsquare determinant from an actual tame symplectic action. This is blocked on `gap:surface-quotient-resolutions`, `gap:tame-quotient-singularities` and `gap:tame-lefschetz`.
- **Coherent invariants of Layer 1** (§§1.4–1.5): `h²(𝒪) = 1`, `χ(𝒪) = 2`, the integer Riemann–Roch formula `2χ(L) = 4 + L²` and torsion-freeness of Pic. These need Serre duality and surface Riemann–Roch from SchemeAndStackFoundations §§5.8–5.10.
- **Remaining Layer 5 interface laws**: invariance of symplecticity under field extension, and the symplectic polarized stabilizer as an intersection of subgroups.
- **Projectivity over the ground field** (§1.3): this waits on the supplier theorem `gap:surface-projectivity`.
- **The supersingular lattice at p = 2 and its geometric source** (§6.0): the 2-adic level condition needs the crystalline parity input, and identifying the rank-22 Picard lattice with a supersingular K3 lattice needs Layer 4 §§4.2–4.4 and `gap:artin-discriminant`.
