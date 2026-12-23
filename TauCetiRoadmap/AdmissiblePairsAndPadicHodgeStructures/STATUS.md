<!--tauceti-status:v1 {"roadmap":"AdmissiblePairsAndPadicHodgeStructures","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the bilattice exact category of §0.1 (strictness, tensor, duals), good G-bilattices, specialization dominance, the exactness criterion and BB recovery (§§0.2–0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"f1d205c62198f7f90fa3c08e3ce8d00fa663c28477aabf3ee3a45a898c5d5360","roadmap":"AdmissiblePairsAndPadicHodgeStructures","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: AdmissiblePairsAndPadicHodgeStructures

This file documents the status of the AdmissiblePairsAndPadicHodgeStructures roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the vector-lattice part of Layer 0 exists. It covers the elementary divisors of two lattices over a complete DVR, the trace filtration they control, and the worked unipotent example on which the trace filtration fails to be exact. The bilattice exact category, good G-bilattices, the exactness criterion and every later layer, from non-reductive isocrystals to Ax–Lindemann and density, have not begun.

### Named results

- **The elementary divisor theorem for a pair of lattices** — for any uniformizer t, two full lattices admit [adapted bases](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.exists_basis_latticeElementaryDivisors>) b and tᵃʲbⱼ, and the [nondecreasing exponent vector is unique](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.existsUnique_monotone_basis_zpow_smul>).
- **Jumps of the trace filtration** — [the dimension of trFilⁱ over the residue field is the number of elementary divisors at most −i](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.finrank_traceFiltration>), which fixes the sign convention that the jumps are the negated divisors.
- **Inexactness of the trace filtration on the unipotent extension** — the lattice R e₀ + R(e₁ + t⁻ⁿe₀) has [type {−n, n}](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/Unipotent.html#TauCeti.latticeElementaryDivisors_unipotentLattice>) against R², while the bilattices it induces on the line and the quotient both have type {0}. For −n < i ≤ n its trace filtration [has dimension different from the sum](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/Unipotent.html#TauCeti.finrank_traceFiltration_unipotentLattice_ne_add>) of the dimensions on the sub and quotient. This is the §0.1 check and the G_a non-example computation.
- **Ramified base change of types** — under a local extension of DVRs of ramification index e, [extending both lattices multiplies every elementary divisor by e](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.latticeElementaryDivisors_span_image>).
- **Tate twist of the trace filtration** — replacing L₂ by tⁿL₂ [shifts the filtration by n](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.traceFiltration_zpow_smul>).

### Notable definitions and infrastructure

- [The elementary-divisor type](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/ElementaryDivisors.html#Submodule.latticeElementaryDivisors>) of two lattices, as a multiset of integers. It is invariant under linear equivalences, negated by swapping the lattices, and all zero exactly when the lattices coincide.
- [The trace filtration](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/TraceFiltration.html#Submodule.traceFiltration>), defined in the order the roadmap insists on: intersect L₁ with tⁱL₂, then take the image in L₁/𝔪L₁. It does not depend on the uniformizer and feeds the Bialynicki–Birula filtrations of §0.4 and Layer 4.
- [The unipotent lattice](<https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/Unipotent.html#TauCeti.unipotentLattice>), the image of R² under an upper unipotent matrix. Its type, its induced sub and quotient lattices and its trace filtration are computed explicitly, so it can serve as the test case for strictness and goodness once those notions are defined.

### Roadmap coverage

Layer 0 is partial. In §0.1, the elementary-divisor type, the trace filtration, the listed laws (monotonicity, swap, invariance under isomorphism, ramification scaling) and the check over k((t)) with type {−1, 1} are now in place. The bilattice category is not: a search of the tree finds no bilattice morphisms, strict morphisms, exact structure, or tensor products and duals. The non-strict multiplication-by-t check is therefore also absent. §§0.2–0.5 (good G-bilattices, specialization dominance, the exactness criterion and recovery from a filtration) are untouched. The vector-level trace computation for the G_a example exists, but goodness itself does not. Layers 1–12 show no work. The tree holds vector isocrystals from other roadmaps, but no connected-linear-group G-isocrystals, admissible pairs or p-adic Hodge structures. [Suggested.lean](Suggested.lean) records that most of the headline statements of these layers cannot yet be stated on the pinned carriers.

## The frontier

- **Bilattices as an exact category (§0.1)** — define bilattices and their morphisms, strictness, exactness tested on both lattice sequences, and tensor products and duals. Then add the non-strict multiplication-by-t example on (K, R, R). The unipotent lattice already supplies a sub/quotient sequence to test exactness on.
- **Good G-bilattices (§0.2)** — the cocharacter double-coset definition of goodness of type [μ], independent of trivialization, with BB1 of type [μ⁻¹] and BB2 of type [μ]. Then conclude the G_a non-example from the existing trace computation. This needs ReductiveGroups Layer 1 and the splitting-and-type theorem for exact tensor filtrations from HodgeTateAndCanonicalSubgroups §2.14.
- **Specialization dominance and the exactness criterion (§§0.3–0.4)** — goodness is equivalent to exactness of either trace-filtered functor. Suggested.lean notes that the exact tensor category of G-bilattices does not yet exist to state it in, and the criterion also needs ReductiveGroups Layers 5 and 6A.
- **Recovery from a filtration (§0.5)** — bijectivity of the BB map when all adjoint weights are at most 1, and the Galois-fixed-lattice statement. This waits on de Rham Grassmannian good cells and PadicPeriodRings §§1.1–1.2, 1.9, 3.1–3.3 and 7.1.
- **G-isocrystals for connected linear groups (Layer 1)** — basic classes, Levi invariance of B(G) and the σ-centralizer. These depend on the reductive theory in BunGAndNewtonStrata and on a connected-linear-group isocrystal category, which does not exist yet.
