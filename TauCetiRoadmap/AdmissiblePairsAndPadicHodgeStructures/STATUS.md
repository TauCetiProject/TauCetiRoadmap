<!--tauceti-status:v1 {"roadmap":"AdmissiblePairsAndPadicHodgeStructures","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the bilattice exact category of §0.1, good G-bilattices, specialization dominance, the exactness criterion and BB recovery (§§0.2–0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"000c5b4e70a332aee71c979927693f5faff46787e27f91985c49055461922b7d","roadmap":"AdmissiblePairsAndPadicHodgeStructures","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: AdmissiblePairsAndPadicHodgeStructures

This file documents the status of the AdmissiblePairsAndPadicHodgeStructures roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 0 has been built: the elementary divisors of a pair of lattices over a complete DVR and the trace filtration they control. Good G-bilattices, the exactness criterion and every later layer, from non-reductive isocrystals to the Ax–Lindemann and density theorems, have not begun.

### Named results

- **The elementary divisor theorem for a pair of lattices** — for any uniformizer t, two full lattices admit [adapted bases](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.exists_basis_latticeElementaryDivisors>) b and tᵃʲbⱼ, and the [nondecreasing exponent vector is unique](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.existsUnique_monotone_basis_zpow_smul>).
- **Jumps of the trace filtration** — [the dimension of trFilⁱ over the residue field is the number of elementary divisors at most −i](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.finrank_traceFiltration>), which fixes the sign convention that the jumps are the negated divisors.
- **Ramified base change of types** — under a local extension of DVRs of ramification index e, [extending both lattices multiplies every elementary divisor by e](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.latticeElementaryDivisors_span_image>).
- **Tate twist of the trace filtration** — replacing L₂ by tⁿL₂ [shifts the filtration by n](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.traceFiltration_zpow_smul>).

### Notable definitions and infrastructure

- [The elementary-divisor type](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.latticeElementaryDivisors>) of two lattices, as a multiset of integers. It is invariant under linear equivalences, negated by swapping the lattices, and all zero exactly when the lattices coincide. It is the vector-bilattice case of the type [μ] that good G-bilattices will carry.
- [The trace filtration](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.traceFiltration>), defined in the order the roadmap insists on: intersect L₁ with tⁱL₂, then take the image in L₁/𝔪L₁. It is independent of the uniformizer, and it is the raw material for the Bialynicki–Birula filtrations that §0.4 and Layer 4 use.
- [Integral bases of scalar-extended lattices](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/BaseChange.html#Module.Basis.baseChangeOfIsFullLattice>), which make the base-change comparison of types possible.

### Roadmap coverage

Layer 0 is partial. In §0.1 the elementary-divisor type, the trace filtration and the listed laws are in place: monotonicity, swap, invariance under isomorphism and ramification scaling. The bilattice category is not. That means morphisms preserving both lattices, strict morphisms, the exact structure on complexes, and tensor products and duals; the §0.1 check over k((t)) with type {−1,1} is also absent. §§0.2–0.5 (good G-bilattices, specialization dominance, the exactness criterion and recovery from a filtration) are untouched. No work for Layers 1–12 appears in the available evidence. That covers non-reductive isocrystals and Bun_G, the pointwise Tannakian categories and the CM criterion, families, Grassmannians and period domains, the infinite-level space, and Ax–Lindemann. [Suggested.lean](Suggested.lean) records that most of their headline statements cannot yet be stated on the pinned carriers.

## The frontier

- **Bilattices as an exact category (§0.1)** — define bilattices and their morphisms, strictness, exactness tested on both lattice sequences, and tensor products and duals. Then add the k((t)) check showing that a type-{−1,1} bilattice has sub and quotient of type {0}, and the non-strict multiplication-by-t example.
- **Good G-bilattices (§0.2)** — the cocharacter double-coset definition of goodness of type [μ], independent of trivialization, with BB1 of type [μ⁻¹] and BB2 of type [μ], and the G_a non-example. This needs ReductiveGroups Layer 1 and the splitting-and-type theorem for exact tensor filtrations from HodgeTateAndCanonicalSubgroups §2.14.
- **Specialization dominance and the exactness criterion (§§0.3–0.4)** — goodness is equivalent to exactness of either trace-filtered functor. Suggested.lean notes that the exact tensor category of G-bilattices is not yet available to state it, and it also needs ReductiveGroups Layers 5 and 6A.
- **Recovery from a filtration (§0.5)** — bijectivity of the BB map when all adjoint weights are at most 1, and the Galois-fixed-lattice statement. This waits on de Rham Grassmannian good cells and PadicPeriodRings §§2, 4.1 and 4.3.
- **G-isocrystals for connected linear groups (Layer 1)** — basic classes, Levi invariance of B(G) and the σ-centralizer. These depend on the reductive theory in BunGAndNewtonStrata and on a connected-linear-group isocrystal category that is not yet in place.
