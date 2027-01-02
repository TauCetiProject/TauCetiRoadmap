<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral-point descent (0.9), Néron–Popescu (0.15), Nagata ⇒ universally Japanese (0.20), G-ring permanence (0.21), 0.23a away from char p, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"small étale site functoriality (1.10), QCoh on spaces (1.11), Artin's bootstrap (1.14a), unramified diagonal ⇒ DM (1.19), Galois gerbs, Keel–Mori","state":"partial"},{"id":"Layer 2","remaining":"rest of 2.10, Lf^* on D_QCoh and compact ⇒ perfect (2.18), upper shriek (2.19), left-completeness (2.17), rest of 2.21, Br(X) (2.22)","state":"partial"},{"id":"Layer 3","remaining":"Serre duality on Cohen–Macaulay curves (3.3), general norm pullback (3.5), Picard stacks (3.7), Ω ≅ f^*e^*Ω and Abel–Jacobi forms (3.8)","state":"partial"},{"id":"Layer 4","remaining":"formal smoothness beyond affine maps (4.1), Schlessinger (4.4), formal functions and Stein (4.9), Grothendieck existence (4.10), flattening (4.12), nc_to_snc","state":"partial"},{"id":"Layer 5","remaining":"Segre and Chern classes (5.4), deformation to the normal cone and Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"a50204424ecfa257e5901e4c008126121cd91e2746e282e8c66ab485de54a3f9","roadmap":"SchemeAndStackFoundations","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial. §1.6, §1.9, §5.2, §5.3 and the complete-local targets of §0.20 are done. Riemann–Roch for vector bundles holds on curves, `D_QCoh` has a perfect generator, and global duality holds for `a_f`. Keel–Mori, upper shriek, Schlessinger's theorem, formal functions and Segre and Chern classes are open.

### Named results

- **The étale quotient theorem**: [the quotient of a scheme by an étale equivalence relation is an algebraic space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/QuotientSheaf/Space.html#TauCeti.AlgebraicGeometry.Spaces.quotientSpace.isAlgebraicSpace), and [every algebraic space is such a quotient](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Presentation.html#TauCeti.AlgebraicGeometry.Spaces.isAlgebraicSpace_iff_exists_quotientSpace) (§1.6).
- **Riemann–Roch for vector bundles**: [`χ(E) = deg E + r(1 − g)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/RiemannRoch.html#TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.eulerCharBelow_eq_vectorBundleDegree_add_mul_one_sub_genus_of_surjective) for every bundle of constant rank `r` on a scheme over `k` with `H⁰(𝒪) = k` and finite-dimensional `H¹(𝒪)`, singular curves included (§3.3).
- **Global duality**: for `L ∈ D_QCoh(X)` and `K ∈ D_QCoh(Y)`, the trace [induces `RHom_X(L, a_f K) ≅ RHom_Y(Rf_* L, K)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/PushforwardRightAdjoint/GlobalDuality.html#AlgebraicGeometry.Scheme.Hom.globalDuality) (§2.19).
- **Commutativity of first Chern classes**: on any scheme locally of finite type over a field, [`c₁(L) ∩ (c₁(M) ∩ α) = c₁(M) ∩ (c₁(L) ∩ α)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/FirstChernClass/ChowGroup.html#TauCeti.AlgebraicGeometry.Chow.c1_comm) (Fulton 2.5 (b)), without normality.
- **The local-length formula on surfaces**: for properly meeting effective Cartier divisors on a proper surface over `k`, [`C · D = Σ_P [κ(P) : k] · length 𝒪_{X,P}/(I_P + J_P)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/ProperIntersection.html#TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber_inv_mk_toInvertibleSheaf_eq_finsum_residueDegree_mul_length) (Hartshorne V.1.1; §5.9).

### Notable definitions and infrastructure

- **Algebraic and Deligne–Mumford stacks.** [A stack in groupoids is algebraic](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Algebraic.html#TauCeti.AlgebraicGeometry.IsAlgebraicStack) when its diagonal is representable by algebraic spaces and it has a smooth atlas from a scheme. It is [Deligne–Mumford](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/DeligneMumford.html#TauCeti.AlgebraicGeometry.IsDeligneMumford) when the atlas can be taken étale, and then [its diagonal is unramified](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/DeligneMumford/Diagonal.html#TauCeti.AlgebraicGeometry.IsDeligneMumford.unramifiedSpace_diagonal).
- **The derived functors of a morphism.** [Derived pullback is left adjoint to total direct image](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/Pullback.html#AlgebraicGeometry.Scheme.Hom.derivedPullbackTotalDirectImageAdjunction). For quasi-compact quasi-separated morphisms, [`Rf_*` on `D_QCoh` has a right adjoint `a_f`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/PushforwardRightAdjoint.html#AlgebraicGeometry.Scheme.Hom.pushforwardRightAdjointAdjunction), compatible with composition and traces.
- **Dualizing complexes over a ring.** [A dualizing complex](https://taucetiproject.org/docs/TauCeti/RingTheory/DualizingComplex.html#TauCeti.DualizingComplex) has finite injective dimension, finite cohomology, and a quasi-isomorphic homothety `A → RHom_A(ω, ω)`.

### Roadmap coverage

All six layers are partial.

- **Layer 0** has relative Proj, Hartogs, Noetherian approximation, henselization, Elkik, étale slices, the rank of the relative Frobenius (§0.29), and Nagata for complete local rings. Open: integral-point descent (§0.9), Néron–Popescu (§0.15), Nagata ⇒ universally Japanese (§0.20), G-ring permanence (§0.21), §0.23a away from characteristic `p`, and §§0.25–0.26.
- **Layer 1** has fpqc and fppf descent, the étale quotient theorem, all of §1.9, unramified morphisms of spaces, the small étale site, stackification, quotient stacks, and algebraic and Deligne–Mumford stacks. Open: base change and localisation of the small étale site (§1.10), quasi-coherent modules on spaces (§1.11), Artin's bootstrap (§1.14a), the converse of §1.19's unramified-diagonal criterion, Galois gerbs, and Keel–Mori.
- **Layer 2** has Leray, Grothendieck and Serre vanishing, Hilbert 90, the Kummer sequences, the quasi-coherent topology comparison, perfect generation, `Lf^* ⊣ Rf_*`, Azumaya sheaves, `a_f` with global duality, and dualizing complexes over rings. Open: the rest of §2.10, `Lf^*` on `D_QCoh` and compact ⇒ perfect (§2.18), upper shriek (§2.19), left-completeness (§2.17), the rest of §2.21 and `Br(X)` (§2.22).
- **Layer 3** has §3.1, Riemann–Roch for bundles, period and index in genera zero and one, and norms. Open: Serre duality on Cohen–Macaulay curves (§3.3), the general norm pullback (§3.5), Picard stacks (§3.7), and `Ω_{G/S} ≅ f^*e^*Ω_{G/S}` with the Abel–Jacobi comparison (§3.8).
- **Layer 4** has thickenings, `Spf`, coherent formal modules, generic flatness and the deformation-functor conditions. Open: §4.1 beyond affine maps, Schlessinger's theorem (§4.4), formal functions and Stein factorisation (§4.9), Grothendieck existence (§4.10), flattening (§4.12) and `nc_to_snc`.
- **Layer 5** has §5.2, §5.3, powers of `c₁`, projective bundles, normal cones, and surface intersection numbers with the local-length formula. Open: Segre and Chern classes (§5.4), deformation to the normal cone and Gysin maps (§5.5) onward, and Hodge index.

## The frontier

- **Segre and Chern classes (§5.4).** Powers of `c₁` and [the vanishing of `p_*(c₁(𝒪(1))^i ∩ p^*α)` for `i < e`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/ProjectiveBundle.html#TauCeti.AlgebraicGeometry.Chow.properPushforward_c1Pow_twistingSheaf_flatPullback_eq_zero) are proved. What remains is the case `i = e`, then Segre classes, `c(E)` and `CH_*(ℙ(E))`.
- **Upper shriek (§2.19).** With `a_f` and global duality in place, what remains is the lci notion and the Čech-pasted `f^!`.
- **Dualizing complexes (§2.21).** For a general `ω`, biduality is proved only on `A[0]`. What remains is biduality on `D^b_Coh(A)`, localisation, normalised complexes and the scheme version.
- **The unramified-diagonal criterion (§1.19).** What remains is the converse direction: an algebraic stack with unramified diagonal is Deligne–Mumford (Stacks 06N3).
- **The theorem on formal functions (§4.9).** In degree zero the comparison is injective for coherent modules. What remains is `H^p(X, F)^∧ ≅ lim H^p(X, F/IⁿF)` in all degrees and Stein factorisation.
