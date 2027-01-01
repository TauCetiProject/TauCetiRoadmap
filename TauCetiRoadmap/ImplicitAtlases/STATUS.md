<!--tauceti-status:v1 {"roadmap":"ImplicitAtlases","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"closed-subset duality with a boundary submanifold N ⊆ ∂M, and the product total map of Definition A.7.5","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the orientation-line identification of the deformation spaces D_(I,J,B)","state":"partial"},{"id":"Layer 3","remaining":"the virtual orientation sheaf o_X, partial purity with its H^0, the suspension isomorphism, the Čech comparison","state":"partial"},{"id":"Layer 4","remaining":"the virtual class Φ_B and its independence of the finite subatlas, both waiting on the Čech comparison","state":"partial"},{"id":"Layer 5","remaining":"the Čech comparison of the boundary short exact sequence, and every law of the class","state":"partial"},{"id":"Layer 6","remaining":"normal lines, the stratified virtual complex, the global product map, the Čech Künneth map and the product class","state":"partial"},{"id":"Layer 7","remaining":"the supported Gysin map, the fiber-product identity and the application interface","state":"partial"}],"readme_sha":"f79e2fa2d27cff3aba58a7aa3f525d33e6d26324240564a9cf3d4c06489cc9d4","roadmap":"ImplicitAtlases","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: ImplicitAtlases

This file documents the status of the ImplicitAtlases roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. All of the sheaf theory in Layer 0 is in, pure gluing included, except closed-subset duality with a boundary submanifold and the product total map. Layer 2 is done apart from the orientation line of the deformation spaces. Neither main theorem has begun: there is no virtual orientation sheaf, no partial purity, no Čech comparison and no virtual class. Layers 5–7 have atlas constructions and some chain-level maps, but no law of the class.

### Named results

- **The purity formula**: for a pure homotopy K-sheaf F on a compact Hausdorff space, H^•F(X) ≅ Ȟ^•(X; H^0F) (Pardon, Proposition A.5.4; [`homologyIsoCompactCoverCechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/KSheaf/Pure/Cech.html#TopCat.KPresheaf.IsPure.homologyIsoCompactCoverCechCohomology)).
- **Pure gluing**: the total of an interval diagram of pure homotopy K-sheaves over an open cover is pure, and a unique isomorphism identifies the glued sheaf G with its H^0 (Pardon, Lemma A.8.2; [`pureGluingIso`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/KSheaf/Pure/Gluing.html#TopCat.KPresheaf.pureGluingIso)).
- **The virtual cochain complex is a homotopy K-sheaf**: for a finite subatlas B, it satisfies all three axioms ([`isHomotopyKSheaf_virtualComplex`](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/VirtualComplex/Basic.html#TauCeti.ImplicitAtlas.Core.isHomotopyKSheaf_virtualComplex)).
- **The boundary short exact sequence**: for an atlas with boundary, the relative virtual complex is the kernel of an epimorphism from the absolute complex onto the pushforward of the boundary atlas's complex in dimension d − 1 ([`shortExact_virtualComplexToAbsolute`](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/VirtualComplex/Boundary.html#TauCeti.ImplicitAtlasWithBoundary.shortExact_virtualComplexToAbsolute)).
- **The trace map τ_B**: the weighted obstruction pushforward induces a map from degree-d virtual cohomology to H^0 of the obstruction complex ([`globalTraceHomology`](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Trace/Basic.html#TauCeti.ImplicitAtlas.Core.globalTraceHomology)).

### Notable definitions and infrastructure

- **[Implicit atlases](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Basic.html#TauCeti.ImplicitAtlas)** come with their adapters: subatlases, disjoint unions, boundary atlases, products, cell-like stratifications and [transverse cuts](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/FiberProduct.html#TauCeti.ImplicitAtlas.Core.transverseCut), and the fiber-product atlas is built as a transverse cut of the product atlas.
- **[Partial virtual complexes](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/PartialComplex/Basic.html#TauCeti.ImplicitAtlas.Core.partialVirtualComplex)** are homotopy K-sheaves with a uniform lower bound. With boundary they have absolute versions, and the boundary partial complex is [compared with the signed shift](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Boundary/Shift.html#TauCeti.ImplicitAtlasWithBoundary.boundaryPartialVirtualComplexShiftIso) of the physical boundary chains, as §2.2 asks.
- **Orientation gluing data.** A virtual orientation sheaf would be glued from the [lift transports](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/LocallyOrientable/Transport.html#TauCeti.ImplicitAtlas.liftTransport) between regular lifts of a footprint point and the [normal orientations](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/LocallyOrientable/NormalOrientation.html#TauCeti.normalOrientation) o_IJ with o_IJ × ω_I = ω_J, which form a cocycle, as do the coordinate changes along them.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 0** is partial, with two gaps:
  - closed-subset duality with a boundary submanifold N ⊆ ∂M (the [case without N](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/Duality.html#TauCeti.localHomologyIsoCompactSupportCechCohomology) is in);
  - the product total map of Definition A.7.5.

  Everything else, pure gluing (A.8.2) included, is in.
- **Layer 2** is done except for identifying the orientation line of D_(I,J,B).
- **Layer 3** is partial. It has:
  - local orientability and the footprint conditions;
  - the homotopy K-sheaf property and lower bound of the partial complexes;
  - the support quotient and the orientation gluing data above.

  Still missing are the sheaf o_X, partial purity with its H^0, the suspension isomorphism and the global comparison.
- **Layer 4** has the obstruction complex and τ_B, but not Φ_B.
- **Layer 5** has shrinkings, subatlases, disjoint unions and the chain-level boundary short exact sequence. Missing are its comparison with the Čech sequence and every law of the class.
- **Layer 6** has product and cell-like atlases, restricted atlases and the shuffle product of partial complexes. Missing are normal lines, the stratified complex, the global product map, the Čech Künneth map and the product class.
- **Layer 7** has the fiber-product atlases and their local orientability. It also has the [inclusion along a transverse cut commuting with the global traces](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Trace/Codimension.html#TauCeti.ImplicitAtlas.Core.virtualComplexReindexInclusionTop_comp_globalTrace), the general form of the §7.2 deformation-pair inclusion. Missing are the supported Gysin map, the fiber-product identity and the application interface.

## The frontier

- **The virtual orientation sheaf (§3.1)**: build o_X from the lift transports and the normal-orientation cocycle, with its identifications over the regular zero sets.
- **Partial purity (§3.2)**: identify H^0 of the partial complexes with j_! j^* o_X and prove the suspension isomorphism. The boundary case needs duality with N.
- **The Čech comparison (§3.4)**: H_vir^q(X; B) ≅ Čech^q(X; o_X). Pure gluing and the purity formula are both in, so what remains is §3.1 and §3.2.
- **The virtual class and the boundary triangle (§4.3, §5.1)**: define Φ_B = ε_B ∘ τ_B ∘ κ_B⁻¹ and prove it independent of B, then compare the boundary short exact sequence with the Čech sequence. Both wait on the comparison.
- **The remaining Layer 0–2 inputs**: duality with N (§0.10), the orientation line of D (§2.1) and the product total map (A.7.5). The product class of Layer 6 needs the last of these.
