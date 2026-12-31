<!--tauceti-status:v1 {"roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Checks only: ∂∞T*Q = S*Q stated directly with cotangent fibres at infinity, and positive isotopies on the cosphere bundle of ℝ","state":"partial"},{"id":"Layer 2","remaining":"coupled handles (§2.2); Liouville pairs, sutured domains and open books (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"symplectic boundary and open sectors (§3.1); sectorial hypersurfaces, products and convex completion (§§3.3–3.5)","state":"partial"},{"id":"Layer 4","remaining":"stopped sectors and their inclusions (§4.1); the ∂∞(X × Y) decomposition and product stop formula beyond vector spaces (§4.3)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"sections with supports, microsupport, Sh_Λ(M) (§§9.1–9.3) and the microstalk itself (§9.5)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"978aa86d482ff9e64dfcd249914e1329ceb3460b05a2f2a1c0a43e587b6f87dc","roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: WrappedFukayaCategoriesDictionary

This file documents the status of the WrappedFukayaCategoriesDictionary roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every "Prove" target of Layer 1 (Liouville geometry at infinity) is proved, leaving only two Checks, and §§2.1–2.2 of Weinstein structures and §9.4 of the sheaf strand are complete. Liouville sectors (Layer 3), Liouville hypersurfaces (§2.3), stops (Layer 4) and microstalks (§9.5) are partial. Gradings, the wrapped category and everything downstream of it have not begun, and neither has microsupport.

### Named results

- **Linear functions are contact vector fields at infinity** — the Hamiltonian field of a function linear at infinity projects to a unique contact vector field on ∂∞X, every contact vector field arises this way ([`exists_projectsAtInfinity_openMk`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Contact/VectorField.html#TauCeti.IsLiouvilleSection.exists_projectsAtInfinity_openMk)), and the function is [determined outside a compact set](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Contact/VectorField.html#TauCeti.IsHomogeneousAtInfinity.eventuallyEq_of_projectsAtInfinity_openMk) by that field.
- **Positivity at infinity is Legendrian positivity** — an isotopy of cylindrical Lagrangians is positive at infinity exactly when its boundary at infinity, which is Legendrian, moves positively ([`isPositiveAtInfinity_iff_isPositiveLegendrian`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/LagrangianIsotopy/Boundary.html#TauCeti.IsLiouvilleSection.isPositiveAtInfinity_iff_isPositiveLegendrian)). This is the notion of wrapping that §6 will use.
- **The ideal contact boundary is a contact manifold** — restricting the Liouville form to any section of the flow gives a contact form on ∂∞X, and neither the smooth nor the cooriented contact structure depends on the section ([`isContactForm_idealContactForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Contact.html#TauCeti.IsLiouvilleSection.isContactForm_idealContactForm)).
- **The Weinstein skeleton is mostly Lagrangian** — for a continuous metric, with the cocores of the index-n zeros closed ([`isMostlyLagrangian_liouvilleSkeleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Weinstein/MostlyLagrangian.html#TauCeti.IsWeinstein.isMostlyLagrangian_liouvilleSkeleton)). It rests on a global stable manifold theorem for hyperbolic zeros.
- **Parity of the inertia index** — in dimension 2n, τ(L₁, L₂, L₃) ≡ n + the three pairwise intersection dimensions mod 2 ([`inertiaIndex_modEq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/Inertia/Index.html#TauCeti.SymplecticForm.inertiaIndex_modEq)), which makes the microstalk shift an integer.

### Notable definitions and infrastructure

- **The ideal contact boundary** ([`IdealContactBoundary`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/IdealBoundary/Basic.html#TauCeti.IdealContactBoundary)), the orbit space of the flow off the skeleton, is compact and Hausdorff. Stops, boundaries at infinity of subsets and positivity of isotopies are all stated on it.
- **Liouville sectors** ([`IsLiouvilleSector`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Sector/Basic.html#TauCeti.IsLiouvilleSector)) and [their inclusions](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Sector/Inclusion.html#TauCeti.IsLiouvilleSectorInclusion) are the objects and morphisms of the wrapped category's functoriality. Inclusions compose, restrict to exact embeddings of domains, and arise from codimension-zero embeddings of cotangent bundles.
- **The relative skeleton** of a stop ([`relativeLiouvilleSkeleton`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/RelativeSkeleton.html#TauCeti.relativeLiouvilleSkeleton)), with stops taken on the boundary of a chosen domain. It is multiplicative for products of stopped Liouville manifolds.

### Roadmap coverage

- **Layer 1** is partial only because of two Checks. All of its "Prove" targets are done: §1.3's correspondence and §1.4's positivity and stop avoidance landed most recently. The tree index has the pieces of ∂∞T\*Q = S\*Q (the codisc bundle as a domain with completion T\*Q, and its boundary as S\*Q), but no single result stating it. It also has nothing on cotangent fibres at infinity, and no check for the cosphere bundle of ℝ.
- **Layer 2** is partial. §§2.1–2.2 are done except for coupled handles. §2.3 has Liouville hypersurfaces and the Legendrian codisc check. Liouville pairs, sutured domains and open books are not there.
- **Layer 3** is partial. §3.1's two "Prove" targets and its half-plane check are done, as is §3.2. The symplectic boundary, open sectors and the T\*Q sector check are missing, and §§3.3–3.5 are untouched.
- **Layer 4** is partial. §4.2 is done. §4.3 has the relative skeleton of a product in general, but the decomposition of ∂∞(X × Y) and the stop formula exist only in the radial model of vector spaces. §4.1 is untouched.
- **Layer 9** is partial. §9.4 is done and §9.5 has the shift with its checks. §§9.1–9.3 and the microstalk itself are untouched.
- **Layers 5–8 and 10** are untouched.

## The frontier

- **Stopped sectors** (§4.1): stop removal and composition of inclusions of stopped sectors. Sectors and their inclusions now exist, so nothing blocks this.
- **Product stops in general** (§4.3): the decomposition of ∂∞(X × Y) and the formula (𝔣 × 𝔠_Y) ∪ (𝔣 × 𝔤 × ℝ) ∪ (𝔠_X × 𝔤) beyond vector spaces. The relative-skeleton half is done.
- **The rest of Layer 3**: the symplectic boundary and open sectors (§3.1), then sectorial hypersurfaces, products and stabilization, and convex completion (§§3.3–3.5). Convex completion also needs §2.3's Liouville pairs.
- **Open books and sutured domains** (§2.3), along with coupled handles (§2.2), which are what remains of Layer 2.
- **Sections with supports and microsupport** (§§9.1–9.3), which are blocked on EnhancedDerivedSheaves E1.3–E1.4. The microstalk of §9.5 waits behind them.
