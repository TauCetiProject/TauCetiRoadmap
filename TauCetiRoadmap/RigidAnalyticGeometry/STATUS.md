<!--tauceti-status:v1 {"roadmap":"RigidAnalyticGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"excellence (G-ring and J-2 halves) and the complete-field-extension contract of §1.3","state":"partial"},{"id":"Layer 2","remaining":"BGR 3.8.3/7 in its general torsion-free form and the complete supremum-norm model","state":"partial"},{"id":"Layer 3","remaining":"closed subspaces, connected components, finite morphisms and fibre products of affinoid spaces","state":"partial"},{"id":"Layer 4","remaining":"Gerritzen-Grauert, rational refinement of covers, Kisin's lemma, open Runge immersions are Weierstrass, locality of reducedness","state":"partial"},{"id":"Layer 5","remaining":"gluing and higher Cech exactness for general finite covers, Cech-to-derived comparison, excellence of analytic stalks","state":"partial"},{"id":"Layer 6","remaining":"structure sheaf on the strong site, rigid spaces with gluing and fibre products, Kiehl properness and the rest of §6.3","state":"partial"},{"id":"Layer 7","remaining":"the identity principle of §7.3","state":"partial"},{"id":"Layer 8","remaining":"constructible density, constructible closure in Spv A with ACVF quantifier elimination, analytification, normal and Cohen-Macaulay loci (§8.5)","state":"partial"}],"readme_sha":"f2fa1c60ddc3a5c22bc1469f64f3ebfe8c495da33d34753b20b87b519a7a7483","roadmap":"RigidAnalyticGeometry","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: RigidAnalyticGeometry

This file documents the status of the RigidAnalyticGeometry roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layers 1–2 still lack excellence, the complete field extension and the general form of BGR 3.8.3/7. The geometry has stalks, most of Bosch's §4.2 immersion theory, Tate acyclicity for standard rational covers and the strong G-topology. Gerritzen–Grauert, the sheaf condition, rigid spaces, the identity principle and analytification have not landed.

### Named results

- **Weak stability of the Gauss fraction field**: in every characteristic, linear functionals on finite extensions of `Frac(Tₙ)` with its extended Gauss norm are bounded by the spectral norm. This holds although that field is incomplete ([`isWeaklyStable_gaussFractionField`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeaklyStable.html#TauCeti.MvPowerSeries.isWeaklyStable_gaussFractionField)).
- **Affinoid algebras are Japanese and Nagata**: in every characteristic, the integral closure of an affinoid domain in any finite extension of its fraction field is finite ([`isJapanese`](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/Japanese.html#TauCeti.IsAffinoidAlgebra.isJapanese)), and every affinoid algebra is [Nagata](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/Japanese.html#TauCeti.IsAffinoidAlgebra.isNagata).
- **The Banach function algebra theorem**: on a reduced affinoid algebra, every complete algebra norm is bounded by a multiple of the supremum seminorm ([`exists_norm_le_mul_supSeminorm`](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/FunctionAlgebra.html#TauCeti.IsAffinoidAlgebra.exists_norm_le_mul_supSeminorm)), so reduced affinoids are [uniform](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/FunctionAlgebra.html#TauCeti.IsAffinoidAlgebra.isUniform).
- **Tate acyclicity for standard rational covers**: for finitely many functions generating the unit ideal, the augmented Čech complex of the cover they define is exact ([`quasiIso_cechAugmentation_of_span_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/StandardCover.html#TauCeti.AffinoidSubdomain.quasiIso_cechAugmentation_of_span_eq_top)).
- **Open and closed immersions are Weierstrass domains**: a morphism of affinoid spaces that is both an open and a closed immersion has Zariski-clopen image and is the inclusion of a Weierstrass domain `D(e)` for an idempotent `e` (Bosch §4.2, Proposition 4; [`exists_isAffinoidSubdomainMap_laurentDomain`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Immersion.html#AlgHom.IsAffinoidOpenImmersion.exists_isAffinoidSubdomainMap_laurentDomain)).

### Notable definitions and infrastructure

- The [analytic stalk](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Stalk.html#TauCeti.AffinoidSubdomain.stalk) at a classical point is a [noetherian](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Stalk.html#TauCeti.AffinoidSubdomain.instIsNoetherianRingStalk) local ring with the [same completion as `A`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Stalk.html#TauCeti.AffinoidSubdomain.completionRingEquiv). It is [regular exactly when the algebraic local ring is](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Regular.html#TauCeti.AffinoidSubdomain.isRegularLocalRing_stalk_iff).
- [Open](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Immersion.html#AlgHom.IsAffinoidOpenImmersion), locally closed and [Runge immersions](https://taucetiproject.org/docs/TauCeti/RingTheory/Affinoid/Runge.html#TauCeti.IsRungeImmersion) are the language of Gerritzen–Grauert. They compose, restrict over affinoid subdomains, and are [local on the target](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Immersion.html#AlgHom.isAffinoidLocallyClosedImmersion_iff_forall_comapSections). A finite locally closed immersion is [a closed immersion](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Immersion.html#AlgHom.IsAffinoidLocallyClosedImmersion.surjective_of_finite).
- The [strong G-topology](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/StrongSite/Basic.html#TauCeti.StrongAdmissibleOpen.strongGTopology) on `Sp A` comes with [unique extension of sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/StrongSite/Basic.html#TauCeti.StrongAdmissibleOpen.sheafEquivWeakStrong) from the weak site.

### Roadmap coverage

**Layer 0** is done. **Layers 1 to 8** are all partial.

- **Layer 1**: Japanese, Nagata and the polyradius criterion are proved. Excellence (the G-ring and J-2 halves) and the complete field extension of §1.3 are not.
- **Layer 2**: the supremum-seminorm theory, the Banach function algebra theorem, BGR 6.3.1/6 and Grauert–Remmert finiteness are in place. The general torsion-free BGR 3.8.3/7 and the complete supremum-norm model are not established here.
- **Layer 3**: the affinoid pushout is the completed tensor product. Closed subspaces, connected components, finite morphisms and fibre products are missing.
- **Layer 4**: §§4.1–4.2 are done, including the subdisc-and-annulus cover of the unit disc. The §4.3 immersion results are in place except the open Runge immersion clause. Gerritzen–Grauert, rational refinement, Kisin's lemma and the locality of reducedness (§4.4) are missing.
- **Layer 5**: acyclicity holds for Laurent and standard rational covers, and the coordinate presheaf is [separated on finite affinoid covers](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Rigid/Affinoid/Separated.html#TauCeti.AffinoidSubdomain.isSeparatedFor_of_finite_cover). Gluing, higher Čech exactness for general covers, the derived comparison and §5.3 are missing.
- **Layer 6**: the strong site and inner subdomains are in place; the structure sheaf, rigid spaces and properness are not.
- **Layer 7**: the slope interfaces are in place; the identity principle is not.
- **Layer 8**: every nonempty rational subset of `Spa(A,A°)` meets the classical points. Constructible density, ACVF quantifier elimination, analytification and the normal and Cohen–Macaulay loci of §8.5 are missing.

## The frontier

- **Gerritzen–Grauert (§4.3)**: induct on affinoid generators to cover `Sp A` by rational domains over which a locally closed immersion becomes Runge. Then derive `exists_eq_iUnion_rationalDomain`, rational refinement of covers and Kisin's lemma. The preliminary immersion results are in place, except that an open Runge immersion is a Weierstrass domain.
- **The sheaf condition (§5.1)**: what remains is gluing (`isSheaf_affinoidSubdomain_presheaf`) and higher Čech exactness for every finite affinoid cover. Both reduce to the rational refinement above.
- **Rigid spaces (§6.2)**: once the weak sheaf condition holds, transport the structure sheaf to the strong site and build rigid spaces with gluing and fibre products. Kiehl properness (§6.3), the identity principle (§7.3) and §8.5(c) wait on this.
- **Excellence and complete field extension (§§1.2–1.3)**: show that `Tₙ(L) ↠ A_L` presents the base change and that `A → A ⊗̂_K L` is faithfully flat. Then prove the G-ring and J-2 halves of Kiehl's theorem.
- **Constructible density (§8.2)**: extend the rational-subset statement to density in the constructible topology of `Spa(A,A°)`. Then prove the constructible closure in `Spv A`, which needs quantifier elimination for ACVF.
