<!--tauceti-status:v1 {"roadmap":"ConeComplexesAndSubdivisions","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"bundled cones with integral structure and general morphisms (0.1); barycentres and the simplicial and regular characterizations (0.2)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"643a7c031a562ebf10084c4e6e10fe1693ce00a92255b6433b8d5100d82d0369","roadmap":"ConeComplexesAndSubdivisions","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: ConeComplexesAndSubdivisions

This file documents the status of the ConeComplexesAndSubdivisions roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first part of Layer 0, face morphisms between cones with integral structure, has landed. The rest of Layer 0 is open, and Layers 1–11 have not begun: cone complexes, subdivisions, projective subdivisions, normal fans of rational-normal polyhedra, lattice polytopal complexes, and the Knudsen–Mumford–Waterman theorem for complexes. None of the four headline theorems is stated in the library yet.

### Named results

- **Face lattices under a face morphism** — a face morphism identifies the faces of its source cone with the faces of the target lying below the image face, preserving dimension ([`TauCeti.Toric.IsFaceMorphism.faceOrderIso`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.faceOrderIso), [dimension](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.finrank_span_faceOrderIso)).
- **Uniqueness of face parametrizations** — two face morphisms with the same image face differ by a unique lattice isomorphism carrying one source cone onto the other ([`TauCeti.Toric.IsFaceMorphism.existsUnique_addEquiv_of_map_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.existsUnique_addEquiv_of_map_eq)). This is the fact that makes the axioms of a cone complex rigid in 1.1.
- **Primitive generators are preserved** — a face morphism sends the primitive generator of each ray to the primitive generator of the image ray ([`TauCeti.Toric.IsFaceMorphism.map_primitiveGenerator`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism.map_primitiveGenerator)). The proof uses the fact that an injective map with saturated range [preserves primitive vectors](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Primitive/Basic.html#TauCeti.IsPrimitive.map_of_saturated).

### Notable definitions and infrastructure

- **Face morphisms** ([`TauCeti.Toric.IsFaceMorphism`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.IsFaceMorphism)): injective lattice maps carrying a cone onto a face, with image the full lattice of that face. Identities, composites and the inclusion of a face with [its own lattice](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/FaceMorphism.html#TauCeti.Toric.isFaceMorphism_coneSublattice_subtype) are all face morphisms. These are the gluing maps of the cone complexes of Layer 1.
- **A face as a cone in its own right**: a rational cone's sublattice is an [integral lattice in the cone's real span](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Sublattice.html#TauCeti.Toric.IsLatticeRational.isIntegralLattice_coneSublatticeMap), and a [toric cone stays toric there](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Cone/Sublattice.html#TauCeti.Toric.IsToricCone.comap_span_subtype). Together these let any face be taken as a cell of its own.

### Roadmap coverage

Layer 0 is partial. Most of the 0.1 face-morphism API is in place. That includes injectivity of real extensions ([`TauCeti.Toric.IsIntegralLattice.extend_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.html#TauCeti.Toric.IsIntegralLattice.extend_injective)). The index shows no bundled cone with integral structure, and nothing for general (non-face) morphisms or for the `stdLattice`/`stdExtend` presentation of `Suggested.lean`. Section 0.2 is open. There is no barycentre, and no characterization of simplicial cones by linearly independent primitive generators or of regular cones by a basis. Only supplier facts exist, such as [regular cones being simplicial](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Ray/Generation.html#TauCeti.Toric.IsRegularCone.isSimplicial). Layers 1–11 are untouched. The library's other "cone complexes" belong to branch complexes and log Calabi–Yau cycles, not to this roadmap. Its normal fans are those of Delzant polytopes, not the rational-normal polyhedra of Layer 7.

## The frontier

- **Finish Layer 0.1** — bundle a cone with integral structure (a spanning toric cone with its lattice) and define general morphisms with their identities and composition. The face-morphism half is already there.
- **Layer 0.2: barycentres and simplicial and regular cones** — define the barycentre as the sum of primitive ray generators and show it lies in the relative interior and is preserved by face morphisms. Characterize simplicial cones by linearly independent generators and regular ones by a lattice basis. The supplier facts [`TauCeti.Toric.IsToricCone.le_of_isFaceOf_of_sum_primitiveGenerator_mem`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Ray/Generation.html#TauCeti.Toric.IsToricCone.le_of_isFaceOf_of_sum_primitiveGenerator_mem) and the primitive-generator API are in place.
- **Layer 1.1: cone complexes** — the `ConeComplex` structure of `Suggested.lean`, with the order isomorphism from the cells below a cell onto its faces and uniqueness of the zero cell. This needs only 0.1.
- **Layer 1.4: the complex of a fan** — this realizes Tau Ceti's fans as cone complexes and is the main source of examples for everything later.
