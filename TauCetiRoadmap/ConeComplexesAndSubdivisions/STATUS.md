<!--tauceti-status:v1 {"roadmap":"ConeComplexesAndSubdivisions","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1: bundled cones with integral structure and general (non-face) morphisms with identities and composition","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"53c7b0d26c21d550f44c81daa65f63f0d2722986898514094021e88e2846b7c4","roadmap":"ConeComplexesAndSubdivisions","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: ConeComplexesAndSubdivisions

This file documents the status of the ConeComplexesAndSubdivisions roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is almost done. Face morphisms (0.1) and the whole of 0.2 (barycentres, simplicial and regular cones) are in place, but there is still no bundled cone with integral structure and no general morphisms. Layers 1–11 have not begun: cone complexes, subdivisions, projective subdivisions, normal fans, lattice polytopal complexes and the Knudsen–Mumford–Waterman theorem for complexes. None of the four headline theorems is stated in the library yet.

### Named results

- **Face lattices under a face morphism** — a face morphism identifies the faces of its source cone with the faces of the target lying below the image face, preserving dimension ([`TauCeti.Toric.IsFaceMorphism.faceOrderIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.faceOrderIso)).
- **Uniqueness of face parametrizations** — two face morphisms with the same image face differ by a unique lattice isomorphism carrying one source cone onto the other ([`TauCeti.Toric.IsFaceMorphism.existsUnique_addEquiv_of_map_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.existsUnique_addEquiv_of_map_eq)). This is what will make the axioms of a cone complex rigid in 1.1.
- **The barycentre lies in the relative interior** — the only face of a toric cone containing the sum of its primitive ray generators is the cone itself ([`TauCeti.Toric.eq_of_isFaceOf_of_barycenter_mem`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Barycenter.html#TauCeti.Toric.eq_of_isFaceOf_of_barycenter_mem)). Face morphisms also [carry barycentres to barycentres](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Barycenter.html#TauCeti.Toric.IsFaceMorphism.map_barycenter).
- **The simplicial criterion** — a toric cone is simplicial exactly when its primitive generators are linearly independent ([`TauCeti.Toric.IsToricCone.isSimplicial_iff_linearIndependent`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Ray/Face.html#TauCeti.Toric.IsToricCone.isSimplicial_iff_linearIndependent)). For a spanning cone this means it has as many rays as the rank of the lattice.
- **The regularity criterion** — a spanning toric cone is regular exactly when its primitive generators form a basis of the lattice ([`TauCeti.Toric.IsToricCone.isRegularCone_iff_exists_basis`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Ray/Face.html#TauCeti.Toric.IsToricCone.isRegularCone_iff_exists_basis)).

### Notable definitions and infrastructure

- **Face morphisms** ([`TauCeti.Toric.IsFaceMorphism`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism)): injective lattice maps carrying a cone onto a face, whose image is the full lattice of that face. They are closed under identities and composition, and they include the inclusion of a face with [its own lattice](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.isFaceMorphism_coneSublattice_subtype). These will be the gluing maps of Layer 1.
- **The barycentre** ([`TauCeti.Toric.barycenter`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Barycenter.html#TauCeti.Toric.barycenter)), the sum of the primitive ray generators. It is the centre of barycentric subdivisions (Layer 5). Tau Ceti's star subdivision of a fan along a cone already [uses it for its new ray](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/StarSubdivision.html#TauCeti.Toric.Fan.coe_toCone_starSubdivisionAlongRay).
- **The primitive-generator basis of a regular cone** ([`TauCeti.Toric.IsRegularCone.primitiveGeneratorBasis`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Ray/Face.html#TauCeti.Toric.IsRegularCone.primitiveGeneratorBasis)). It gives regular cells coordinates, which the regularity statements of Layers 1.4, 3 and 8 need.

### Roadmap coverage

Layer 0 is partial. Section 0.2 is done, including its checks: the cone spanned by `(1,0)` and `(1,2)` is [simplicial but not regular](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Examples/MultiplicityTwoCone.html#TauCeti.Toric.not_isRegularCone_multiplicityTwoCone) with a non-primitive barycentre, and the cone over the square is [not simplicial](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Examples/SquareCone.html#TauCeti.Toric.not_isSimplicial_squareCone). In 0.1 the face-morphism API is in place, but the index shows no bundled cone with integral structure, no general (non-face) morphisms, and nothing for the `stdLattice`/`stdExtend` presentation of `Suggested.lean`. Layers 1–11 are untouched. The library's other "cone complexes" belong to branch complexes. Its rational-normal polyhedra come from the supplier roadmap and have no normal fans attached.

## The frontier

- **Finish Layer 0.1** — bundle a spanning toric cone with its lattice, and define general morphisms with their identities and composition. The real-extension facts this needs, such as [`TauCeti.Toric.IsIntegralLattice.extend_comp`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.html#TauCeti.Toric.IsIntegralLattice.extend_comp), already exist.
- **Layer 3.1: multiplicity and box points** — define the multiplicity of a simplicial cone as the index of the subgroup generated by its primitive generators, and its box points. Then show that multiplicity 1 means regular. This needs only 0.2, which is now in place, and the `(1,0)`, `(1,2)` cone is ready as the multiplicity-2 witness.
- **Layer 1.1: cone complexes** — the `ConeComplex` structure of `Suggested.lean`, with the order isomorphism from the cells below a cell onto its faces and uniqueness of the zero cell. The face-morphism results above are its main input.
- **Layer 1.4: the complex of a fan** — realizes Tau Ceti's fans as cone complexes. It is the main source of examples for everything later.
