<!--tauceti-status:v1 {"roadmap":"ImplicitAtlases","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"closed-subset duality with a boundary submanifold N, the identification G ≅ H^0 in pure gluing (A.8.2), the product total map (A.7.5)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the orientation-line identification of the deformation spaces D_(I,J,B)","state":"partial"},{"id":"Layer 3","remaining":"the virtual orientation sheaf o_X, purity of the partial complexes with H^0, the suspension isomorphism, the Čech comparison","state":"partial"},{"id":"Layer 4","remaining":"the virtual class Φ_B and its independence of the finite subatlas, both waiting on the Čech comparison","state":"partial"},{"id":"Layer 5","remaining":"the boundary triangle and every law of the class; only shrinkings, subatlases and disjoint unions exist, as atlas constructions","state":"partial"},{"id":"Layer 6","remaining":"normal lines, the stratified virtual complex, the Čech Künneth map and the product class","state":"partial"},{"id":"Layer 7","remaining":"the deformation-pair inclusion, the supported Gysin map, the fiber-product identity and the application interface","state":"partial"}],"readme_sha":"f79e2fa2d27cff3aba58a7aa3f525d33e6d26324240564a9cf3d4c06489cc9d4","roadmap":"ImplicitAtlases","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: ImplicitAtlases

This file documents the status of the ImplicitAtlases roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 0 is nearly done, and Layer 2 is done except for the orientation line of the deformation spaces. Searching the index shows that the purity formula and the finite-quotient and extension-by-zero lemmas are in, although earlier reports listed them as missing. Neither main theorem has begun: there is no virtual orientation sheaf, no partial purity, no Čech comparison and no virtual class. Layers 5–7 have only their atlas constructions.

### Named results

- **The purity formula** — for a pure homotopy K-sheaf F on a compact Hausdorff space, H^•F(X) ≅ Ȟ^•(X; H^0F), with a version for finite totals (Pardon, Proposition A.5.4; [`homologyIsoCompactCoverCechCohomology`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/KSheaf/Pure/Cech.html#TopCat.KPresheaf.IsPure.homologyIsoCompactCoverCechCohomology)).
- **Closed-subset duality** — for a closed subset Z of a manifold, local homology along Z in complementary degrees is compactly supported Čech cohomology of Z with orientation coefficients. Only the case with no boundary submanifold N is proved (Lemma A.6.4; [`localHomologyIsoCompactSupportCechCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/Duality.html#TauCeti.localHomologyIsoCompactSupportCechCohomology)).
- **Global sections compute Čech hypercohomology** — under the first two homotopy K-sheaf axioms on a compact Hausdorff space (Proposition A.4.14; [`isIso_compactCoverCechHypercohomologyAugmentation`](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/KSheaf/Cech/GlobalSections.html#TopCat.KPresheaf.isIso_compactCoverCechHypercohomologyAugmentation)). The stalk criterion, Corollary A.4.19, comes with it.
- **The virtual cochain complex is a homotopy K-sheaf** — for a finite subatlas B, the flag total of the weighted partial virtual complexes satisfies all three axioms ([`isHomotopyKSheaf_virtualComplex`](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/VirtualComplex/Basic.html#TauCeti.ImplicitAtlas.Core.isHomotopyKSheaf_virtualComplex)).
- **The trace map τ_B** — the weighted obstruction pushforward induces a map from degree-d virtual cohomology to H^0 of the obstruction complex ([`globalTraceHomology`](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Trace/Basic.html#TauCeti.ImplicitAtlas.Core.globalTraceHomology)).

### Notable definitions and infrastructure

- **[Implicit atlases](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/Basic.html#TauCeti.ImplicitAtlas)** come with the adapters that later comparisons go through: subatlases, disjoint unions, boundary atlases, products, cell-like stratifications and fiber products. Locally orientable atlases also have [lift transports](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/LocallyOrientable/Transport.html#TauCeti.ImplicitAtlas.liftTransport) between the regular lifts of a footprint point, which are the gluing data a virtual orientation sheaf would need.
- **[Partial virtual complexes](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/PartialComplex/Basic.html#TauCeti.ImplicitAtlas.Core.partialVirtualComplex)** are homotopy K-sheaves with the [uniform lower bound](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/PartialComplex/LowerBound.html#TauCeti.ImplicitAtlasWithBoundary.exactAt_partialVirtualComplex_obj). For atlases with boundary there are absolute versions and the [restriction from the relative to the absolute virtual complex](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/VirtualComplex/Absolute.html#TauCeti.ImplicitAtlasWithBoundary.virtualComplexToAbsolute).
- **[The support quotient](https://taucetiproject.org/docs/TauCeti/Topology/ImplicitAtlas/DeformationSpace/SupportQuotient.html#TauCeti.ImplicitAtlas.Core.deformationSupportQuotientHomeomorph)** identifies Z_K/Γ_B with the locus of parameters and footprint points through a proper map with finite fibres, which lets the finite-quotient lemmas of §0.9 apply to the supports.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 0** is partial, with three gaps:
  - closed-subset duality with a boundary submanifold N ⊆ ∂M;
  - the identification G ≅ H^0 in pure gluing (Lemma A.8.2), whose purity half is in;
  - the product total map of Definition A.7.5.

  Everything else in the layer is done, including:
  - Lemma A.4.7 for [extension by zero](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/ExtensionByZero.html#TopologicalSpace.Opens.isIso_compactSupportCechCohomologyExtendByZero);
  - the [finite-quotient comparison](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/FiniteQuotient.html#TauCeti.Topology.cechCohomologyIsoLimitPullbackAction) of Lemma A.4.9, with and without compact supports;
  - the [compactly supported half of Lemma A.4.8](https://taucetiproject.org/docs/TauCeti/Topology/Sheaves/Cech/Supports/Pullback.html#TauCeti.Topology.compactSupportCechCohomologyPushforwardIsoOfIsProperMapOfFiniteFibers);
  - the manifold [orientation K-sheaf](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/KSheaf.html#TauCeti.orientationKSheaf);
  - Lemmas A.7.3, A.7.4 and A.8.1.
- **Layer 2** is done except for identifying the orientation line of D_(I,J,B).
- **Layer 3** is partial. It has local orientability, the footprint conditions, the homotopy K-sheaf property and lower bound for the partial complexes, and the support quotient. Still missing are the sheaf o_X, purity of the partial complexes with its H^0, the suspension isomorphism and the global comparison.
- **Layer 4** has the obstruction complex and τ_B. It does not have Φ_B.
- **Layers 5–7** have only their atlas constructions: shrinkings, products, cell-like and restricted atlases, and fiber-product atlases. They have no boundary triangle, stratified complex, Čech Künneth map, Gysin map or law of the class.

## The frontier

- **The virtual orientation sheaf (§3.1)**: build o_X for a locally orientable atlas from the lift transports, with its identifications over the regular zero sets.
- **Partial purity (§3.2)**: identify H^0 of the partial complexes with j_! j^* o_X and prove the suspension isomorphism. Duality without N, the finite-quotient lemmas and the support quotient are in place. The boundary case needs duality with N.
- **Pure gluing and the Čech comparison (§0.11, §3.4)**: the G ≅ H^0 half of Lemma A.8.2, then H_vir^q(X; B) ≅ Čech^q(X; o_X) by way of the purity formula.
- **The virtual class (§4.3)**: Φ_B = ε_B ∘ τ_B ∘ κ_B⁻¹ and its independence of B. Both wait on the comparison.
- **The orientation line of D (§2.1)**: this is the last Layer 2 gap, and the boundary triangle of §5.1 needs it.
