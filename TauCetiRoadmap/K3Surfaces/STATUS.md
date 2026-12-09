<!--tauceti-status:v1 {"roadmap":"K3Surfaces","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"p-closed vector fields, the K3 surface API of §0.1, the unirationality reduction, Picard number 22 and the vanishing theorem","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2 fixed-locus formula and geometric involutions; §7.3 period domain of T, free and nodal loci and their classification","state":"partial"}],"readme_sha":"0f855ff11cd87849229c02ec80ba96db3e18985b97f496900fa43bc8c75ec349","roadmap":"K3Surfaces","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: K3Surfaces

This file documents the status of the K3Surfaces roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The integral lattice theory of §7.1 is complete. It includes the K3 lattice with its Enriques involution, the extension criterion for glued lattices, and discriminant surjectivity for both eigenlattices, including O⁺(T). Layer 0 has begun with the restricted Lie algebra of vector fields, but its three acceptance theorems are still open. The geometric parts of Layer 7 and all of Layers 1 to 6 have not started.

### Named results

- **The extension criterion for glued lattices** — when two even nondegenerate lattices are glued along an anti-isometry of their discriminant forms, a pair of isometries of the pieces extends to the glued lattice, and then uniquely, exactly when its discriminant actions intertwine the gluing ([`existsUnique_glueAlongDiscriminant_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Graph.html#TauCeti.IntegralLattice.Isometry.existsUnique_glueAlongDiscriminant_iff)).
- **Discriminant surjectivity for U(2) ⊕ E₈(−2)** — every isometry of the discriminant quadratic form of S = U(2) ⊕ E₈(−2) is induced by an integral isometry ([`discriminantOrthogonalHom_surjective_of_isometry_scale_two`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Surjectivity.html#TauCeti.IntegralLattice.discriminantOrthogonalHom_surjective_of_isometry_scale_two)). The proof reduces modulo two and uses Dieudonné's theorem that orthogonal transvections generate orthogonal groups in characteristic two ([`subgroup_eq_top_of_reflection_mem_of_nondegenerate_polarBilin`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/CartanDieudonne/CharTwo.html#TauCeti.QuadraticMap.subgroup_eq_top_of_reflection_mem_of_nondegenerate_polarBilin)).
- **Discriminant surjectivity for T and O⁺(T)** — for T = U ⊕ U(2) ⊕ E₈(−2), every isometry of the discriminant form comes from an [integral isometry](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Surjectivity.html#TauCeti.IntegralLattice.discriminantOrthogonalHom_surjective_of_isometry_hyperbolicPlane_orthogonalSum_scale_two), and can be chosen [of real spinor norm one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Surjectivity.html#TauCeti.IntegralLattice.map_realSpinorKernel_eq_top_of_isometry_hyperbolicPlane_orthogonalSum_scale_two).
- **The K3 lattice as a glued lattice** — under the rational eigenspace splitting of the Enriques involution, the K3 lattice is the lattice glued from S and T along their discriminant forms ([`exists_transport_k3Lattice_eq_glueAlongDiscriminant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Basic.html#TauCeti.IntegralLattice.exists_transport_k3Lattice_eq_glueAlongDiscriminant)).
- **Isometries commuting with the Enriques involution** — an isometry of the K3 lattice commutes with ι exactly when it acts diagonally on S and T ([`commute_k3EnriquesInvolution_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Centralizer.html#TauCeti.IntegralLattice.commute_k3EnriquesInvolution_iff)). Every integral isometry of T [extends to one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Centralizer.html#TauCeti.IntegralLattice.exists_commute_k3EnriquesInvolution_apply_k3EnriquesAntiInvariantMap).

### Notable definitions and infrastructure

- **The K3 lattice and its Enriques involution.** The [K3 lattice](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Basic.html#TauCeti.IntegralLattice.k3Lattice) is modelled as U ⊕ M ⊕ M with M = U ⊕ E₈(−1). It is even and unimodular of signature (3, 19). The [involution](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Basic.html#TauCeti.IntegralLattice.k3EnriquesInvolution) negates U and swaps the two copies of M, and its primitive eigenlattices are S and T.
- **The real spinor norm and O⁺.** The [real spinor norm](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Sign.html#CliffordAlgebra.realSpinorNorm) takes the sign of the spinor norm twisted by the determinant. Its kernel on a lattice is [O⁺(L)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/IntegralLattice/Isometry/SpinorNorm.html#TauCeti.IntegralLattice.realSpinorKernel). The roadmap defines O⁺(T) as the stabiliser of a period component. The two definitions have not been shown to agree, because the period domain has not been built.
- **The restricted Lie algebra of vector fields.** In characteristic p, [global vector fields](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/VectorField.html#AlgebraicGeometry.Scheme.VectorField) on a scheme form a [restricted Lie algebra](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/VectorField.html#AlgebraicGeometry.Scheme.VectorField.instRestrictedLieAlgebra) under the openwise p-th power, with [Jacobson's formula](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/VectorField.html#AlgebraicGeometry.Scheme.VectorField.pPow_add) and [Hochschild's formula](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Differentials/VectorField.html#AlgebraicGeometry.Scheme.VectorField.pPow_smul).

### Roadmap coverage

**Layer 7** is partial:

- §7.1 is done as far as the record shows: the integral model, its eigenlattices and gluing identification, the extension criterion, and surjectivity onto O(q) for S, T and O⁺(T).
- In §7.3 only the lattice preliminaries exist, namely the commuting isometries and the discriminant kernels. The period domain of T, the free and nodal loci and their classification have not begun.
- §7.2, the clean fixed-locus formula and geometric involutions, has not begun.

**Layer 0** is partial:

- The restricted structure on vector fields in §0.2 is in place.
- Not established: finite-dimensionality on proper schemes, the existence of a p-closed field, the K3 predicate and surface API of §0.1, the unirationality reduction, Picard number 22 and the vanishing theorem.

**Layers 1 to 6** are untouched.

## The frontier

- **p-closed vector fields** — finite-dimensionality of global vector fields on a proper scheme, which comes from JacobianChallenge Layer B. Given that, if a nonzero field exists, find one with D^[p] = 0 or D^[p] = D.
- **The K3 surface API of §0.1** — the `IsAlgebraicK3` predicate, contraction T_X ≃ Ω¹_X, χ(O) = 2 and c₂ = 24. It needs surface Riemann–Roch from SchemeAndStackFoundations. The Fermat quartic in characteristic three has only its partial-derivative computation so far.
- **The free and nodal period loci (§7.3)** — define Ω⁺_T and its −2 and −4 hyperplane arrangements, and connect the spinor-norm O⁺(T) to the stabiliser of Ω⁺_T. The lattice side of the marking changes is ready. The classification of free pairs waits on global Torelli in Layer 6.
- **The unirationality reduction and the vanishing theorem** — the surface-resolution adapter, the pencil and fibre analysis, and the c₂ count. They depend on StableReduction, NeronModels and EtaleCohomologyFoundations inputs.
- **The clean fixed-locus formula (§7.2)** — L(g) = χ(Fix g) for finite-order diffeomorphisms. It is purely topological but depends on MorseNovikov N5–N7.
