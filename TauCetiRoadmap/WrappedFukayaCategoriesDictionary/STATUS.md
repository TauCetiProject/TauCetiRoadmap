<!--tauceti-status:v1 {"roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"skeleton, ideal contact boundary, alpha-linear functions, positive isotopies, mostly Legendrian subsets","state":"untouched"},{"id":"Layer 2","remaining":"Weinstein manifolds and the skeleton as a union of isotropic stable manifolds; handles, cocores, open books","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Leray comparison in §9.4; sections with supports, microsupport, Sh_Λ(M) and microstalks (§§9.1–9.3, 9.5)","state":"partial"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"11ef3ee90625fecdbb4b88482fc0b829110f4b2f436024c71189a452c3795895","roadmap":"WrappedFukayaCategoriesDictionary","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: WrappedFukayaCategoriesDictionary

This file documents the status of the WrappedFukayaCategoriesDictionary roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The inertia index of three Lagrangians (§9.4) is the only part established so far, and it is done except for the comparison with the Leray form. The rest of Layer 9 has not begun, and neither has anything in the Floer strand (Layers 1–8) or in microsheaves (Layer 10).

### Named results

- **Parity of the inertia index**: for Lagrangian subspaces of a real symplectic vector space of dimension 2n, τ(L₁, L₂, L₃) ≡ n + dim(L₁ ∩ L₂) + dim(L₂ ∩ L₃) + dim(L₃ ∩ L₁) mod 2. This is the fact §9.5 uses to make the microstalk shift an integer ([`inertiaIndex_modEq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/InertiaIndex.html#TauCeti.SymplecticForm.inertiaIndex_modEq)).
- **The radical of the inertia form**: for Lagrangian L₁, L₂, L₃ the map (a, b, c) ↦ (b + c, a + c, a + b) identifies the pairwise intersections with the radical, so its dimension is the sum of their dimensions ([`finrank_radical_inertiaForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/InertiaIndex.html#TauCeti.SymplecticForm.finrank_radical_inertiaForm)).
- **Additivity of the inertia index**: τ is additive under direct sums of symplectic vector spaces. Together with the one-dimensional witness τ(ℝe₀, ℝe₁, ℝ(e₀ + e₁)) = −1, this is the computation §9.5 needs on the zero section ([`inertiaIndex_prod`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/InertiaIndex.html#TauCeti.SymplecticForm.inertiaIndex_prod)).

### Notable definitions and infrastructure

- **The inertia form and inertia index**: the quadratic form σ(x₁, x₂) + σ(x₂, x₃) + σ(x₃, x₁) on L₁ × L₂ × L₃ ([`inertiaForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/InertiaIndex.html#TauCeti.SymplecticForm.inertiaForm)) and its signature ([`inertiaIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Lagrangian/InertiaIndex.html#TauCeti.SymplecticForm.inertiaIndex)). Both are defined for arbitrary subspaces, as the README asks. The basic theory is in place: invariance under linear symplectomorphisms, a sign change with σ, alternation in the three entries, and vanishing when two entries agree.

### Roadmap coverage

Layer 9 is partial. §9.4 is done apart from the identification of τ with the signature of the Leray form when L₁ and L₃ are transverse. Sections with supports on unbounded complexes (§9.1), microsupport (§9.2), the categories `Sh_Λ(M)` (§9.3) and microstalks (§9.5) are untouched. Layers 1–8 and Layer 10 are untouched. The tree index has nothing for the roadmap's own targets there: no skeleton, ideal contact boundary or mostly Legendrian subsets, no Weinstein structures, sectors, stops, Maslov data or Lagrangian Grassmannian, no wrapped category, Künneth functor or Lefschetz fibrations, and no Kashiwara–Schapira stack. Tau Ceti's Liouville domains and completions, which those layers build on, are library material that the README cites, not targets of this roadmap.

## The frontier

- **The Leray comparison** (`inertiaIndex_eq_signature_lerayForm`): when L₁ and L₃ are transverse, τ(L₁, L₂, L₃) should equal the signature of Tau Ceti's [Leray form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.html#LinearMap.BilinForm.lerayForm). This closes §9.4, and the README gives the route, a substitution that splits off a hyperbolic pairing of L₃ with L₁.
- **Mostly Legendrian and mostly Lagrangian subsets** (§1.5): the largest decomposition and the statement that isotropically stratified sets qualify. This is self-contained point-set and differential topology, and §9.5's cited facts and stop removal both rely on it.
- **The Liouville skeleton** (§1.1): `liouvilleSkeleton`, its compactness and its independence from the domain, built on Tau Ceti's [`IsLiouvilleCompletion`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/Completion.html#TauCeti.IsLiouvilleCompletion) and [`flowOf`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Flow/Basic.html#TauCeti.flowOf). Layer 2's description of the Weinstein skeleton waits on it.
- **Sections with supports and microsupport** (§§9.1–9.3): RΓ_Z as a fibre in the enhanced derived category, its agreement with Tau Ceti's supported `Ext` groups, then microsupport and its triangle inequality. The prerequisite is EnhancedDerivedSheaves E1.3–E1.4.
- **Microstalks** (§9.5): the definition and the integrality of its shift. The parity formula is now in place, so what blocks this is §§9.1–9.2.
